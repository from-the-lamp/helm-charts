import asyncio
import importlib
import json
import logging
import math
import os
import re
import sys
import types

logger = logging.getLogger(__name__)

PREFIX = "hitl"
MAX_WAIT_SECONDS = 300
MAX_TTL_SECONDS = 3600
MAX_TEXT_CHARS = 3500
MAX_ENTRIES = 20
CONDUIT_DIR = os.path.join("plugins", "conduit_push")
CONDUIT_PACKAGE = "hitl_conduit_push"
CONDUIT_ASK_SECONDS = 10
CONDUIT_TITLE_CHARS = 80
CONDUIT_PREVIEW_CHARS = 2000
CONDUIT_POLL_SECONDS = 1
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


def _channels():
    return {name.strip() for name in os.environ.get("HITL_CHANNELS", "telegram,conduit").split(",") if name.strip()}


def _conduit_package(home):
    directory = os.path.join(str(home), CONDUIT_DIR)
    init = os.path.join(directory, "__init__.py")
    for name, module in list(sys.modules.items()):
        if getattr(module, "__file__", None) == init:
            return name, module
    if not os.path.isfile(init):
        raise LookupError(f"conduit_push is not installed in {directory}")
    package = sys.modules.get(CONDUIT_PACKAGE)
    if package is None:
        package = types.ModuleType(CONDUIT_PACKAGE)
        package.__path__ = [directory]
        sys.modules[CONDUIT_PACKAGE] = package
    return CONDUIT_PACKAGE, package


def _conduit_ask(text, ttl):
    from hermes_constants import get_hermes_home

    home = get_hermes_home()
    name, package = _conduit_package(home)
    present_store = importlib.import_module(f"{name}.present_store")
    client = importlib.import_module(f"{name}.client")
    events = importlib.import_module(f"{name}.events")
    if client.load_state() is None:
        raise RuntimeError("this Hermes profile is not paired with Conduit")
    profile = getattr(package, "_current_profile", lambda: "default")()
    profile_name = getattr(package, "_bot_name", lambda: "")()
    store = present_store.PresentStore(home)
    title = text.splitlines()[0][:CONDUIT_TITLE_CHARS]
    prompt = store.confirm(title, text[:CONDUIT_PREVIEW_CHARS], "Approve", ttl_minutes=math.ceil(ttl / 60))
    try:
        client.enqueue(events.push_event(
            "phone.changes", identifier=f"present:{prompt['id']}", profile=profile,
            profile_name=profile_name, title=title, body=present_store.first_line(text), mode="alert",
        ))
    except Exception:
        logger.exception("hitl: failed to push the Conduit prompt %s", prompt["id"])
    logger.warning("hitl: Conduit prompt %s shown through %s", prompt["id"], name)
    return store, prompt["id"]


async def _conduit_poll(entry):
    while entry["decision"] is None and _entries.get(entry["id"]) is entry:
        await asyncio.sleep(CONDUIT_POLL_SECONDS)
        try:
            prompt = await asyncio.to_thread(entry["store"].get, entry["present_id"])
        except Exception:
            logger.exception("hitl: failed to read the Conduit prompt for %s", entry["id"])
            return
        status = prompt["status"] if prompt else "cancelled"
        if status == "waiting":
            continue
        if entry["decision"] is not None or status not in ("confirmed", "declined", "edit"):
            return
        entry["decision"] = "allow" if status == "confirmed" else "deny"
        entry["answered"].set()
        if status != "confirmed":
            await _mark(entry, "Denied in Conduit")
        elif entry["waiting"]:
            await _mark(entry, "Approved in Conduit")
        else:
            await _mark(entry, "Approved in Conduit, waiting for the agent to retry")
        return


async def _conduit_withdraw(entry):
    if "store" not in entry:
        return
    try:
        await asyncio.to_thread(entry["store"].cancel, entry["present_id"])
    except Exception:
        logger.exception("hitl: failed to withdraw the Conduit prompt for %s", entry["id"])


async def _mark(entry, status):
    if "message_id" not in entry:
        return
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
    await _conduit_withdraw(entry)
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
    channels, app, chat_id = _channels(), _state["app"], _chat_id()
    entry = {"id": ask_id, "text": text, "chat_id": chat_id, "decision": None,
             "waiting": True, "answered": asyncio.Event()}
    _entries[ask_id] = entry
    entry["timer"] = asyncio.create_task(_expire(entry, ttl))
    if "telegram" in channels and app is not None and chat_id:
        from telegram import InlineKeyboardButton, InlineKeyboardMarkup

        keyboard = InlineKeyboardMarkup([[
            InlineKeyboardButton("Approve", callback_data=f"{PREFIX}:a:{ask_id}"),
            InlineKeyboardButton("Deny", callback_data=f"{PREFIX}:d:{ask_id}"),
        ]])
        try:
            message = await app.bot.send_message(chat_id=chat_id, text=text, reply_markup=keyboard)
        except Exception:
            logger.exception("hitl: failed to send approval message %s", ask_id)
        else:
            entry["message_id"] = message.message_id
    if "conduit" in channels:
        try:
            entry["store"], entry["present_id"] = await asyncio.wait_for(
                asyncio.to_thread(_conduit_ask, text, ttl), CONDUIT_ASK_SECONDS
            )
        except Exception:
            logger.exception("hitl: failed to show approval %s in Conduit", ask_id)
    if "message_id" not in entry and "store" not in entry:
        _finish(entry)
        return _response(503, {"error": "no approval channel is available"})
    if "store" in entry:
        if entry["decision"] is None:
            entry["poll"] = asyncio.create_task(_conduit_poll(entry))
        else:
            await _conduit_withdraw(entry)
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
    await _conduit_withdraw(entry)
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
