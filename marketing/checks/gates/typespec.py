"""Type gate: the rules each content type's skill states, checked on the item itself.

viral       a tap on the key line and a card; adaptation direction shows the target rendering
news        outlet, article URL and publish date shown; not older than max_age_h; narration
            does not copy the headline
story       2-3 tapped words; every photo and clip credited
phrase      no third-party clip; a swap or card carries the real version
song        at most N lyric lines captioned; a lyric check recorded
understand  prompt, countdown and reveal card; the key line has no subtitle before the reveal
dub         the original film and its dub recorded and credited
sports      every source credited (facts are the fact gate's job)
pronunciation  the trap word is in the narration
carousel    a hook slide first, the handle on the last, linked to its parent
pin         title, description and alt text within limits, link to an allowed host
short       nothing extra (the parent gate and the technical gate cover it)
Every video with third-party material needs credits on the end card.
"""
import re

from checks.common import norm_words, parse_time
from checks.gates.base import finish


def _events(s, kind):
    return [e for e in s.get("events", []) if e["type"] == kind]


def _clip_caps(s):
    return [c for b in s.get("beats", []) for c in b.get("captions", [])]


def common_video(item, s, reasons, warnings):
    third = [k for k, v in (s.get("sources") or {}).items() if v.get("url") and not v.get("generator_job")]
    if third:
        ec = _events(s, "endcard")
        # a loop-ending variant has no end card: variants/derive.py moves its credits to the
        # post caption (script caption_credits; the publisher appends them to the caption)
        if (not ec or not ec[0].get("credits")) and not s.get("caption_credits"):
            reasons.append("third-party material but no credits on the end card or in the caption")
        for k in third:
            if not s["sources"][k].get("credit"):
                reasons.append(f"source {k} has no credit line")


def viral(ctx, s, reasons, warnings):
    if not _events(s, "tap"):
        reasons.append("no tap on the key line")
    if not _events(s, "card"):
        reasons.append("no explanation card")
    if not _clip_caps(s):
        reasons.append("no clip captions")
    if ctx.item.get("source_language", ctx.item["lang"]) != ctx.item["lang"] and not (_events(s, "swap") or _events(s, "card")):
        reasons.append("adaptation direction without the target-language rendering on screen")


def news(ctx, s, reasons, warnings):
    art = s.get("article") or {}
    for k in ("outlet", "url", "published"):
        if not art.get(k):
            reasons.append(f"article.{k} missing")
    src = _events(s, "source")
    if not src:
        reasons.append("the outlet and publish date are not shown (no source event)")
    elif art.get("published_display") and art["published_display"] not in " ".join(str(e.get("text", "")) for e in src):
        warnings.append("the source pill does not show article.published_display")
    if art.get("published"):
        age_h = (ctx.now - parse_time(art["published"])).total_seconds() / 3600
        if age_h > ctx.type_cfg.get("max_age_h", 48):
            reasons.append(f"news is {age_h:.0f} h old (max {ctx.type_cfg.get('max_age_h', 48)} h)")
    title = norm_words(art.get("title", ""))
    for ln in s.get("voice", {}).get("lines", []):
        if title and len(title) > 25 and title in norm_words(ln["text"]):
            reasons.append("narration copies the headline; paraphrase it")


def story(ctx, s, reasons, warnings):
    lo, hi = ctx.type_cfg.get("taps", [2, 3])
    n = len(_events(s, "tap"))
    if not lo <= n <= hi:
        warnings.append(f"{n} tapped words; story has {lo}-{hi}")


def phrase(ctx, s, reasons, warnings):
    if any(v.get("kind") == "video" and v.get("url") for v in (s.get("sources") or {}).values()):
        reasons.append("phrase videos use no third-party clip")
    if not (_events(s, "swap") or _events(s, "card")):
        reasons.append("no swap or card with the real version")


def song(ctx, s, reasons, warnings):
    lines = {norm_words(c.get("text", c.get("fr", ""))) for c in _clip_caps(s)}
    mx = ctx.type_cfg.get("max_lyric_lines", 2)
    if len(lines) > mx:
        reasons.append(f"{len(lines)} lyric lines captioned; songs show at most {mx}")
    if not s.get("lyrics_check"):
        warnings.append("no lyrics_check recorded (second source for the lyric)")


def understand(ctx, s, reasons, warnings):
    for k in ("prompt", "countdown"):
        if not _events(s, k):
            reasons.append(f"no {k}")
    if not any(e.get("variant") == "reveal" for e in _events(s, "card")):
        reasons.append("no reveal card")
    tapped = {e.get("caption") for e in _events(s, "tap")}
    for c in _clip_caps(s):
        if c.get("id") in tapped and (c.get("sub") or c.get("en")):
            reasons.append("the key line shows a subtitle before the reveal")


def dub(ctx, s, reasons, warnings):
    if not any(v.get("dub_of") or v.get("original_language") for v in (s.get("sources") or {}).values()):
        reasons.append("no source records the original film (dub_of / original_language)")


def sports(ctx, s, reasons, warnings):
    pass  # credits are checked for every video; facts by the fact gate


def pronunciation(ctx, s, reasons, warnings):
    trap = s.get("trap") or {}
    if not trap.get("word"):
        reasons.append("no trap.word recorded")
    elif norm_words(trap["word"]) not in norm_words(" ".join(ln["text"] for ln in s.get("voice", {}).get("lines", []))):
        reasons.append("the trap word is never said in the narration")
    if not (_events(s, "replay") or trap.get("repeat")):
        warnings.append("no replay or slow repeat of the trap word")


def carousel(ctx, reasons, warnings):
    d = ctx.item.get("deck_data") or {}
    slides = d.get("slides", [])
    if not slides:
        reasons.append("empty deck")
        return
    if not any(e.get("role") == "hook" for e in slides[0].get("elements", [])):
        reasons.append("the first slide has no hook")
    if not any(e.get("role") in ("handle", "cta") for e in slides[-1].get("elements", [])):
        reasons.append("the last slide has no handle or call to action")
    if not d.get("parent"):
        warnings.append("deck not linked to a parent video")


def pin(ctx, reasons, warnings):
    pc, p = ctx.type_cfg, ctx.item.get("pin") or {}
    for k, mx in (("title", "title_max"), ("description", "description_max"), ("alt", "alt_max")):
        v = p.get(k) or ""
        if not v.strip():
            reasons.append(f"pin {k} missing")
        elif len(v) > pc[mx]:
            reasons.append(f"pin {k} is {len(v)} characters (max {pc[mx]})")
    link = p.get("link", "")
    m = re.match(r"https://([^/]+)/", link + "/")
    if not m or m.group(1).lower() not in pc["link_hosts"]:
        reasons.append(f"pin link must be https on {', '.join(pc['link_hosts'])}")


TYPE_RULES = {"viral": viral, "news": news, "story": story, "phrase": phrase, "song": song, "understand": understand,
              "dub": dub, "sports": sports, "pronunciation": pronunciation}


def run(ctx):
    reasons, warnings = [], []
    t = ctx.item["type"]
    if t == "carousel":
        carousel(ctx, reasons, warnings)
    elif t == "pin":
        pin(ctx, reasons, warnings)
    elif t in TYPE_RULES:
        s = ctx.item.get("script_data") or {}
        common_video(ctx.item, s, reasons, warnings)
        TYPE_RULES[t](ctx, s, reasons, warnings)
    return finish("type", reasons, warnings, type=t)
