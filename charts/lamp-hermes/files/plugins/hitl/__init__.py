import asyncio
import json
import logging
import os
import re

logger = logging.getLogger(__name__)

PREFIX = "hitl"
MAX_WAIT_SECONDS = 300
MAX_TTL_SECONDS = 3600
MAX_TEXT_CHARS = 3500
MAX_ENTRIES = 20
_ID = re.compile(r"[0-9a-f]{8,32}")

_state = {"app": None}
_entries = {}


def _capture(native, _adapter):
    _state["app"] = native


def _chat_id():
    return os.environ.get("HITL_CHAT_ID") or os.environ.get("TELEGRAM_HOME_CHANNEL") or ""


def _response(status, payload):
    from hermes_sdk.platform import RouteResponse

    return RouteResponse(status=status, body=json.dumps(payload), content_type="application/json")


async def _mark(entry, status):
    try:
        await _state["app"].bot.edit_message_text(
            chat_id=entry["chat_id"], message_id=entry["message_id"], text=f"{entry['text']}\n\n{status}"
        )
    except Exception:
        logger.exception("hitl: failed to edit approval message %s", entry["id"])


async def _expire(entry, ttl):
    await asyncio.sleep(ttl)
    if _entries.pop(entry["id"], None) is None:
        return
    if entry["decision"] == "allow":
        await _mark(entry, "Approved, not used in time")
    elif entry["decision"] is None:
        await _mark(entry, "Expired")


def _parse(body, *required):
    try:
        data = json.loads(body)
    except ValueError:
        return None
    if not isinstance(data, dict) or not _ID.fullmatch(str(data.get("id", ""))):
        return None
    if any(name not in data for name in required):
        return None
    return data


async def ask(request):
    data = _parse(request.body, "text", "wait_seconds", "ttl_seconds")
    if data is None:
        return _response(400, {"error": "expected id, text, wait_seconds and ttl_seconds"})
    try:
        wait, ttl = int(data["wait_seconds"]), int(data["ttl_seconds"])
    except (ValueError, TypeError):
        return _response(400, {"error": "wait_seconds and ttl_seconds must be integers"})
    ask_id, text = data["id"], str(data["text"])
    if not 0 < wait <= MAX_WAIT_SECONDS or not wait <= ttl <= MAX_TTL_SECONDS:
        return _response(400, {"error": "invalid wait_seconds or ttl_seconds"})
    if not text or len(text) > MAX_TEXT_CHARS or ask_id in _entries:
        return _response(400, {"error": "invalid text or duplicate id"})
    if len(_entries) >= MAX_ENTRIES:
        return _response(429, {"error": "too many pending approvals"})
    app, chat_id = _state["app"], _chat_id()
    if app is None or not chat_id:
        return _response(503, {"error": "telegram is not connected or no chat is configured"})

    from telegram import InlineKeyboardButton, InlineKeyboardMarkup

    entry = {"id": ask_id, "text": text, "chat_id": chat_id, "decision": None,
             "waiting": True, "answered": asyncio.Event()}
    keyboard = InlineKeyboardMarkup([[
        InlineKeyboardButton("Approve", callback_data=f"{PREFIX}:a:{ask_id}"),
        InlineKeyboardButton("Deny", callback_data=f"{PREFIX}:d:{ask_id}"),
    ]])
    _entries[ask_id] = entry
    try:
        message = await app.bot.send_message(chat_id=chat_id, text=text, reply_markup=keyboard)
    except Exception:
        _entries.pop(ask_id, None)
        logger.exception("hitl: failed to send approval message %s", ask_id)
        return _response(502, {"error": "failed to send the approval message"})
    entry["message_id"] = message.message_id
    entry["timer"] = asyncio.create_task(_expire(entry, ttl))
    try:
        await asyncio.wait_for(entry["answered"].wait(), wait)
    except asyncio.TimeoutError:
        pass
    entry["waiting"] = False
    if entry["decision"] is None:
        return _response(200, {"decision": "pending"})
    _finish(entry)
    return _response(200, {"decision": entry["decision"]})


def _finish(entry):
    _entries.pop(entry["id"], None)
    entry["timer"].cancel()


async def result(request):
    data = _parse(request.body)
    if data is None:
        return _response(400, {"error": "expected id"})
    entry = _entries.get(data["id"])
    if entry is None:
        return _response(200, {"decision": "unknown"})
    if entry["decision"] is None:
        return _response(200, {"decision": "pending"})
    _finish(entry)
    if entry["decision"] == "allow":
        await _mark(entry, "Approved, used")
    return _response(200, {"decision": entry["decision"]})


async def tap(press):
    action, _, ask_id = press.payload.partition(":")
    if action not in ("a", "d"):
        return "Expired"
    entry = _entries.get(ask_id)
    if entry is None or entry["decision"] is not None or "message_id" not in entry:
        return "Expired"
    entry["decision"] = "allow" if action == "a" else "deny"
    entry["answered"].set()
    if action == "d":
        await _mark(entry, "Denied")
        return "Denied"
    await _mark(entry, "Approved" if entry["waiting"] else "Approved, waiting for the agent to retry")
    return "Approved"


def register(ctx):
    ctx.register_telegram_handler(_capture)
    ctx.register_sdk_button(PREFIX, tap)
    ctx.register_sdk_http_route("POST", "/ask", ask)
    ctx.register_sdk_http_route("POST", "/result", result)
