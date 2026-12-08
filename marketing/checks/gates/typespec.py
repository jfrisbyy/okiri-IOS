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
rhyme       a public-domain text from a cited source, performed verbatim by our own voice; a
            literal gloss for every performed line, what it really means, its origin (two
            sources via the fact gate); a sung melody is public domain with our own arrangement;
            a violent or offensive origin sends it to the owner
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
    if s.get("takes"):  # takes-based (series, rhyme): archival visuals and the sourced text, credited on the end card
        third = [k for k, v in (s.get("visuals") or {}).items() if v.get("url") and not v.get("generated")]
        if s.get("text_source", {}).get("url"):
            third.append("text_source")
        if third and not (s.get("endcard") or {}).get("credits"):
            reasons.append("third-party material but no credits on the end card")
        return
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


RHYME_KINDS = ("nursery_rhyme", "song", "fable", "poem", "proverb", "folk_tale", "lullaby", "counting_rhyme")
PD_MARKERS = ("public domain", "domaine public", "cc0")


def _verbatim(x):
    """Verbatim comparison: audio tags dropped, typographic apostrophes and spacing unified;
    letters, case and punctuation must match the source."""
    x = re.sub(r"\[[^\]]*\]", " ", str(x)).replace("\u2019", "'").replace("\u00a0", " ").replace("\u202f", " ").replace("\ufeff", "")
    return re.sub(r"\s+", " ", x).strip()


def rhyme(ctx, s, reasons, warnings):
    data = {}
    if s.get("kind") not in RHYME_KINDS:
        warnings.append(f"kind {s.get('kind')!r} is not one of {', '.join(RHYME_KINDS)}")
    src = s.get("text_source") or {}
    if src.get("from_memory"):
        reasons.append("the text was written from memory: it must come from a cited public-domain source")
    for k in ("title", "author", "edition", "url", "license", "retrieved"):
        if not src.get(k):
            reasons.append(f"text_source.{k} missing")
    if src.get("url") and not str(src["url"]).startswith("https://"):
        reasons.append("text_source.url must be an https link to the source")
    lic = str(src.get("license", "")).lower()
    if lic and not any(m in lic for m in PD_MARKERS):
        reasons.append(f"text_source.license is {src.get('license')!r}: only public-domain (or CC0) texts")
    source_lines = [_verbatim(x) for x in src.get("text", []) if _verbatim(x)]
    if not source_lines:
        reasons.append("text_source.text is empty: paste the source text verbatim, line by line")
    perf = s.get("performance") or {}
    if perf.get("recording") != "ours":
        reasons.append("performance.recording must be \"ours\" (our own voice or recording; never a commercial recording)")
    mode = perf.get("mode")
    if mode not in ("recited", "chanted", "sung", "spoken"):
        reasons.append("performance.mode must be recited, chanted, sung or spoken")
    if mode == "sung":
        mel = s.get("melody") or {}
        if not any(m in str(mel.get("license", "")).lower() for m in PD_MARKERS):
            reasons.append("a sung performance needs melody.license public domain (a traditional tune, no copyrighted arrangement)")
        if not mel.get("url"):
            reasons.append("melody.url missing (the public-domain score or a source for the tune)")
        if mel.get("arrangement") != "ours":
            reasons.append("melody.arrangement must be \"ours\" (our own rendition, never someone's arrangement)")
    performed = [ln for tk in s.get("takes", []) for ln in tk.get("lines", []) if ln.get("perform") or tk.get("perform")]
    if not performed:
        reasons.append("no performed lines (perform: true): the piece itself must be heard")
    pos = 0
    for ln in performed:
        v = _verbatim(ln.get("text", ""))
        if ln.get("replay"):  # a line heard again (e.g. the moral, with its card): any source line
            if v not in source_lines:
                reasons.append(f"replayed line is not verbatim from the source: {v[:80]}")
        else:
            try:
                pos = source_lines.index(v, pos) + 1
            except ValueError:
                reasons.append(f"performed line is not verbatim from the source (or out of order): {v[:80]}")
        if not (ln.get("en") or "").strip():
            reasons.append(f"performed line has no literal gloss (en): {v[:60]}")
    first_pass = [ln for ln in performed if not ln.get("replay")]
    if first_pass and source_lines and len(first_pass) < len(source_lines) and not src.get("excerpt"):
        warnings.append(f"{len(first_pass)} of {len(source_lines)} source lines performed: mark text_source.excerpt if that is intended")
    m = s.get("meaning")
    if not ((m.get("en") if isinstance(m, dict) else m) or "").strip():
        reasons.append("meaning.en missing: what the piece really means")
    if not any(f.get("origin") for f in s.get("facts", [])):
        reasons.append("no origin fact (facts[] with origin: true, two sources, hedged where uncertain)")
    off = s.get("official") or {}
    if off.get("account", "stories") != "stories":
        warnings.append(f"official.account is {off.get('account')!r}; rhymes go to Okiri Stories (stories)")
    for k in ("title", "level"):
        if not off.get(k):
            warnings.append(f"official.{k} missing (the in-app item needs it)")
    sens = s.get("sensitivity") or {}
    if sens.get("origin_flag"):
        data["owner_review_required"] = True
        warnings.append(f"sensitive origin, owner review required: {sens.get('notes', '')[:120]}")
    return data


TYPE_RULES = {"viral": viral, "news": news, "story": story, "phrase": phrase, "song": song, "understand": understand,
              "dub": dub, "sports": sports, "pronunciation": pronunciation, "rhyme": rhyme}


def run(ctx):
    reasons, warnings, data = [], [], {}
    t = ctx.item["type"]
    if t == "carousel":
        carousel(ctx, reasons, warnings)
    elif t == "pin":
        pin(ctx, reasons, warnings)
    elif t in TYPE_RULES:
        s = ctx.item.get("script_data") or {}
        common_video(ctx.item, s, reasons, warnings)
        data = TYPE_RULES[t](ctx, s, reasons, warnings) or {}
    return finish("type", reasons, warnings, type=t, **data)
