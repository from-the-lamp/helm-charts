import asyncio
import json
import logging
import os
import re

logger = logging.getLogger(__name__)

PREFIX = "hitl"
MAX_TTL_SECONDS = 300
_ID = re.compile(r"[0-9a-f]{8,32}")

_state = {"app": None}
_pending = {}


def _capture(native, _adapter):
    _state["app"] = native


def _chat_id():
    return os.environ.get("HITL_CHAT_ID") or os.environ.get("TELEGRAM_HOME_CHANNEL") or ""


def _response(status, payload):
    from hermes_sdk.platform import RouteResponse

    return RouteResponse(status=status, body=json.dumps(payload), content_type="application/json")


def _text(entry, verdict=""):
    lines = ["Tool call needs approval", entry["resource"], f"caller: {entry['subject']}"]
    if verdict:
        lines.append(verdict)
    return "\n".join(lines)


async def _close(entry, verdict):
    try:
        await _state["app"].bot.edit_message_text(
            chat_id=entry["chat_id"], message_id=entry["message_id"], text=_text(entry, verdict)
        )
    except Exception:
        logger.exception("hitl: failed to edit approval message %s", entry["id"])


async def ask(request):
    try:
        data = json.loads(request.body)
        ask_id, resource, subject = str(data["id"]), str(data["resource"]), str(data.get("subject", "unknown"))
        ttl = int(data["ttl_seconds"])
    except (ValueError, KeyError, TypeError):
        return _response(400, {"error": "expected id, resource and ttl_seconds"})
    if not _ID.fullmatch(ask_id) or not 0 < ttl <= MAX_TTL_SECONDS or ask_id in _pending:
        return _response(400, {"error": "invalid id or ttl_seconds"})
    app, chat_id = _state["app"], _chat_id()
    if app is None or not chat_id:
        return _response(503, {"error": "telegram is not connected or no chat is configured"})

    from telegram import InlineKeyboardButton, InlineKeyboardMarkup

    entry = {"id": ask_id, "resource": resource, "subject": subject, "chat_id": chat_id,
             "decision": None, "answered": asyncio.Event()}
    keyboard = InlineKeyboardMarkup([[
        InlineKeyboardButton("Approve", callback_data=f"{PREFIX}:a:{ask_id}"),
        InlineKeyboardButton("Deny", callback_data=f"{PREFIX}:d:{ask_id}"),
    ]])
    try:
        message = await app.bot.send_message(chat_id=chat_id, text=_text(entry), reply_markup=keyboard)
    except Exception:
        logger.exception("hitl: failed to send approval message %s", ask_id)
        return _response(502, {"error": "failed to send the approval message"})
    entry["message_id"] = message.message_id
    _pending[ask_id] = entry
    try:
        await asyncio.wait_for(entry["answered"].wait(), ttl)
    except asyncio.TimeoutError:
        pass
    finally:
        _pending.pop(ask_id, None)
    if entry["decision"] is None:
        await _close(entry, "Expired")
        return _response(200, {"decision": "expired"})
    return _response(200, {"decision": entry["decision"]})


async def tap(press):
    action, _, ask_id = press.payload.partition(":")
    if action not in ("a", "d"):
        return "Expired"
    entry = _pending.pop(ask_id, None)
    if entry is None:
        return "Expired"
    entry["decision"] = "allow" if action == "a" else "deny"
    entry["answered"].set()
    verdict = "Approved" if action == "a" else "Denied"
    await _close(entry, verdict)
    return verdict


def register(ctx):
    ctx.register_telegram_handler(_capture)
    ctx.register_sdk_button(PREFIX, tap)
    ctx.register_sdk_http_route("POST", "/ask", ask)
