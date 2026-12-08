"""Photo carousels (5-7 slides, 1080x1350 for the Instagram grid, 1080x1920 for TikTok
photo mode) from the same teaching moment as a video, in the template v2 look
(contracts/carousel-deck.schema.json).

Every word on a slide comes from the parent script: the hook, the key line and its
subtitle, the swap, the cards (kicker, phrase, gloss, rows, notes), the kinetic examples,
the reveal and the end card. Nothing is written here, so the slides carry the parent's
REVIEW.md and still go through the language gate.

  deck, why = build_deck(script, lang_cfg, [1080, 1350], variants_cfg)
  python3 -I marketing/variants/cli.py carousel <script.json> --out <dir>   (deck json per size)
  node marketing/variants/carousel/render.mjs <deck.json> <outdir> [bgdir]    (JPEG per slide)
"""
import math

from checks.common import strip_marks


def _hook(script):
    return next((e for e in script.get("events", []) if e["type"] == "hook"), None)


def _slides_from_script(script, lang_cfg):
    """Ordered candidate slides: [{role, elements: [{role, text, lang, kind}]}]."""
    ev = script.get("events", [])
    out = []
    h = _hook(script)
    if h:
        els = [{"role": "hook", "text": h["text"], "kind": "title"}]
        if h.get("sub"):
            els.append({"role": "sub", "text": h["sub"], "kind": "small"})
        out.append({"role": "hook", "elements": els})
    # the key line: a tapped clip caption, a keyed target narration line, or the swap
    tapped = {e.get("caption") for e in ev if e["type"] == "tap"}
    key = None
    for b in script["beats"]:
        for c in b.get("captions", []):
            if c.get("id") in tapped and (c.get("text") or c.get("fr")):
                key = (c.get("text", c.get("fr")), c.get("sub", c.get("en")))
    if key is None:
        for ln in script.get("voice", {}).get("lines", []):
            if ln.get("key") and ln.get("caption") == "target":
                key = (ln.get("display", ln["text"]), ln.get("en"))
                break
    if key:
        els = [{"role": "phrase", "text": key[0], "kind": "phrase", "lang": "target"}]
        if key[1]:
            els.append({"role": "gloss", "text": key[1], "kind": "body"})
        out.append({"role": "moment", "elements": els})
    for e in ev:
        if e["type"] == "swap":
            els = []
            labels = e.get("label") or []
            for it in e.get("items", []):
                els.append({"role": "from", "text": it["from"], "kind": "strike", "lang": "target",
                            "label": labels[0] if labels else None})
                els.append({"role": "to", "text": it["to"], "kind": "hand", "lang": "target",
                            "label": labels[1] if len(labels) > 1 else None})
            out.append({"role": "swap", "elements": els})
        elif e["type"] == "card":
            els = []
            if e.get("kicker"):
                els.append({"role": "kicker", "text": e["kicker"], "kind": "chip"})
            if e.get("phrase"):
                els.append({"role": "phrase", "text": e["phrase"], "kind": "phrase", "lang": "mixed"})
            if e.get("en"):
                els.append({"role": "gloss", "text": e["en"], "kind": "body"})
            for r in e.get("rows", []):
                if r.get("from"):
                    els.append({"role": "from", "text": r["from"], "kind": "strike", "lang": "target"})
                if r.get("to"):
                    els.append({"role": "to", "text": r["to"], "kind": "body", "lang": "target"})
                if r.get("text"):
                    els.append({"role": "row", "text": r["text"], "kind": "body", "lang": "mixed"})
            for n in e.get("notes", []):
                els.append({"role": "note", "text": n.get("text", ""), "kind": "small"})
            out.append({"role": "reveal" if e.get("variant") == "reveal" else "explain", "elements": els})
        elif e["type"] == "kinetic" and e.get("items"):
            out.append({"role": "examples", "elements": [
                {"role": "example", "text": it["text"], "kind": "phrase", "lang": "mixed"} for it in e["items"]]})
        elif e["type"] in ("scribble", "number") and e.get("text"):
            txt = "\n".join(e["text"]) if isinstance(e["text"], list) else str(e["text"])
            out.append({"role": "scribble", "elements": [{"role": "hand", "text": txt, "kind": "hand", "lang": "mixed"}]})
    ec = next((e for e in ev if e["type"] == "endcard"), None)
    els = []
    if ec and ec.get("text"):
        els.append({"role": "cta", "text": ec["text"], "kind": "phrase"})
    els.append({"role": "handle", "text": lang_cfg.get("handle", script.get("handle", "")), "kind": "chip"})
    for c in (ec or {}).get("credits", []):
        els.append({"role": "credit", "text": c, "kind": "credit"})
    out.append({"role": "cta", "elements": els})
    # a card that repeats the key line replaces the plain key-line slide
    from checks.common import norm_words
    phr = lambda sl: next((norm_words(strip_marks(e["text"])) for e in sl["elements"] if e["role"] == "phrase"), None)  # noqa: E731
    moment = next((sl for sl in out if sl["role"] == "moment"), None)
    if moment and any(sl is not moment and phr(sl) == phr(moment) for sl in out):
        out.remove(moment)
    return out


def _fit(slides, lo, hi):
    """5-7 slides: drop scribbles, then extra explain slides, keeping hook first and cta last."""
    if len(slides) > hi:
        for role in ("scribble", "examples", "explain", "swap"):
            while len(slides) > hi and any(s["role"] == role for s in slides[1:-1]):
                idx = max(i for i, s in enumerate(slides[1:-1], 1) if s["role"] == role)
                slides.pop(idx)
    return slides if lo <= len(slides) <= hi else None


def layout(slide, size, vc):
    """Stack the elements vertically, centred in the slide's safe area, shrinking text until
    it fits. Adds box = [x, y, w, h] and size (px) to every element."""
    w, h = size
    safe = vc["safe"][f"{w}x{h}"]
    tc = vc["text"]
    px_of = {"title": tc["title"], "phrase": tc["phrase"], "hand": tc["phrase"] + 20, "strike": tc["phrase"] - 10,
             "body": tc["body"], "small": tc["small"], "chip": tc["small"], "credit": int(tc["small"] * 0.8)}
    left, width = safe["left"], safe["right"] - safe["left"]
    top0, bottom0 = safe["top"] + 60, safe["bottom"] - 90  # room for the brand bug and the dots
    gap = 34
    scale = 1.0
    for _ in range(12):
        heights = []
        for el in slide["elements"]:
            px = max(22, int(px_of[el["kind"]] * scale))
            lines = max(1, math.ceil(len(strip_marks(el["text"])) * px * tc["char_w"] / width))
            heights.append((px, lines * px * tc["line_h"] + (px * 0.6 if el["kind"] == "chip" else 0)))
        total = sum(x[1] for x in heights) + gap * (len(heights) - 1)
        if total <= bottom0 - top0:
            break
        scale *= 0.88
    y = max(top0, (top0 + bottom0) / 2 - total / 2)
    for el, (px, eh) in zip(slide["elements"], heights):
        el["size"] = px
        el["box"] = [left, round(y), width, math.ceil(eh)]
        y += eh + gap
    return slide


def build_deck(script, lang_cfg, size, vc, bg=None, review=None):
    """(deck, None) or (None, why). bg: optional {slide_role: {"src": file in the render
    workdir, "focus": [x, y]}} background stills (freeze frames, the article photo)."""
    lo, hi = vc["carousel"]["slides"]["min"], vc["carousel"]["slides"]["max"]
    slides = _fit(_slides_from_script(script, lang_cfg), lo, hi)
    if slides is None:
        n = len(_slides_from_script(script, lang_cfg))
        return None, f"{n} slides from this script; carousels need {lo}-{hi}"
    from checks.item import load_item, phrase_keys
    keys = phrase_keys(load_item(script))
    for sl in slides:
        if bg and sl["role"] in bg:
            sl["bg"] = bg[sl["role"]]
        layout(sl, size, vc["carousel"])
    w, h = size
    deck = {
        "id": f"{script['id']}~carousel-{w}x{h}", "lang": script["lang"], "type": "carousel",
        "parent": script["id"], "parent_type": script["type"], "group": script.get("group", script["id"]),
        "variant": {"axis": "format", "value": "carousel"},
        "size": [w, h], "handle": lang_cfg.get("handle", script.get("handle")), "langLabel": lang_cfg.get("label", script["lang"].upper()),
        "title": script.get("title"), "teaching_moment": script.get("teaching_moment"),
        "phrase_keys": keys,
        "sources": {k: v for k, v in (script.get("sources") or {}).items() if bg and any(b.get("source") == k for b in bg.values())},
        "slides": slides,
    }
    if review:
        deck["review"] = review
    return deck, None
