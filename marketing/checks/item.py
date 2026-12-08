"""The thing a check runs on (contracts/check-item.schema.json), and what the gates read
from it: its texts, sources, claims, clip ranges and phrase keys.

An item is loaded from either
  - an authored video script (content/<lang>/<nn-type>/script.json, or a variant script),
  - a carousel deck (variants/carousel.py output: has "slides"),
  - or an item descriptor (anything else: id, lang, type, format plus paths).
Paths are resolved against the file they came from, then against marketing/.
"""
import os
import re

from checks.common import MARKETING, load_json, split_quoted, strip_marks, urls_in

FORMAT_OF = {"carousel": "carousel", "pin": "pin"}


def _resolve(p, base):
    if not p:
        return None
    p = os.path.expandvars(p)
    if os.path.isabs(p):
        return p
    for root in (base, MARKETING):
        q = os.path.normpath(os.path.join(root, p))
        if os.path.exists(q):
            return q
    return os.path.normpath(os.path.join(base, p))


def load_item(src, **extra):
    """src: a path or an already-parsed dict. extra: descriptor fields to set (spec=, video=...)."""
    base = MARKETING
    if isinstance(src, str):
        path = os.path.abspath(src)
        data = load_json(path)
        if data is None:
            raise FileNotFoundError(path)
        base = os.path.dirname(path)
    else:
        path, data = None, src
    if "beats" in data or "takes" in data:  # an authored script (short video, or a long-form series episode)
        item = {"id": data["id"], "lang": data["lang"], "type": data["type"], "format": "video",
                "script": path, "script_data": data}
    elif "slides" in data:  # a carousel deck
        item = {"id": data["id"], "lang": data["lang"], "type": "carousel", "format": "carousel",
                "deck": path, "deck_data": data, "group": data.get("group"), "parent": data.get("parent")}
        if data.get("review"):  # the parent's REVIEW.md: every slide line comes from the parent script
            item["review"] = _resolve(data["review"], base)
    else:
        item = dict(data)
    if path:
        item.setdefault("source_path", path)
    item.update({k: v for k, v in extra.items() if v is not None})
    for k in ("script", "spec", "video", "deck", "workdir", "review"):
        if isinstance(item.get(k), str):
            item[k] = _resolve(item[k], base)
    if item.get("slides") and isinstance(item["slides"], list):
        item["slides"] = [_resolve(s, base) for s in item["slides"]]
    if item.get("script") and "script_data" not in item:
        item["script_data"] = load_json(item["script"])
    if item.get("deck") and "deck_data" not in item:
        item["deck_data"] = load_json(item["deck"])
    if item.get("spec") and "spec_data" not in item:
        item["spec_data"] = load_json(item["spec"])
    s = item.get("script_data") or {}
    item.setdefault("lang", s.get("lang"))
    item.setdefault("type", s.get("type"))
    item.setdefault("format", FORMAT_OF.get(item["type"], "video"))
    item.setdefault("source_language", s.get("source_language", item["lang"]))
    item.setdefault("group", s.get("group") or s.get("parent") or s.get("id") or item["id"])
    item.setdefault("parent", s.get("parent"))
    if not item.get("review") and item.get("script"):
        r = os.path.join(os.path.dirname(item["script"]), "REVIEW.md")
        if os.path.exists(r):
            item["review"] = r
        elif s.get("review"):
            item["review"] = _resolve(s["review"], os.path.dirname(item["script"]))
    if item.get("workdir") and not item.get("spec"):
        sp = os.path.join(item["workdir"], "spec.json")
        if os.path.exists(sp):
            item["spec"] = sp
            item["spec_data"] = load_json(sp)
    for k in [k for k, v in item.items() if v is None]:
        del item[k]
    return item


# ------------------------------------------------------------------ texts
def narration_is_target(item, lang_cfg):
    """True when the narration of this type is in the target language (news, story),
    from languages/<code>.json narration_language."""
    nl = lang_cfg.get("narration_language", {})
    t, src = item["type"], item.get("source_language", item["lang"])
    v = nl.get(f"{t} (source_language {src})") if src != item["lang"] else None
    v = v or nl.get(t, "")
    return v.split(" ")[0].strip() == item["lang"]


def collect_texts(item, lang_cfg):
    """Every piece of text the viewer hears or reads, labelled:
      lang  "target" (the account's language), "en" (English glosses and narration),
            "source" (the clip's own language when it is not the target), "mixed"
      where a short pointer (voice:3, caption:clip, event:swap ...)."""
    out = []

    def add(text, lang, where):
        if text is None:
            return
        text = strip_marks(text).strip()
        if text:
            out.append({"text": text, "lang": lang, "where": where})

    s = item.get("script_data")
    if s:
        tgt_narr = narration_is_target(item, lang_cfg)
        src = item.get("source_language", item["lang"])
        used = set()
        for b in s.get("beats", []):
            if "voice" in b:
                used.update(range(b["voice"][0], b["voice"][1] + 1))
        for i, ln in enumerate(s.get("voice", {}).get("lines", [])):
            if used and i not in used:
                continue  # trimmed lines are never heard
            if ln.get("caption") == "target" or tgt_narr:
                spans, rest = split_quoted(ln["text"])
                add(" ".join(spans + [rest]) if spans else rest, "target", f"voice:{i}")
            else:
                spans, rest = split_quoted(ln["text"])
                for sp in spans:
                    add(sp, "target", f"voice:{i}")
                add(rest, "en", f"voice:{i}")
            if ln.get("display"):
                add(ln["display"], "target", f"voice:{i}:display")
            add(ln.get("en"), "en", f"voice:{i}:en")
        for b in s.get("beats", []):
            for c in b.get("captions", []):
                add(c.get("text", c.get("fr")), "target" if src == item["lang"] else "source", f"caption:{b['id']}")
                add(c.get("sub", c.get("en")), "en" if src == item["lang"] else "target", f"caption:{b['id']}:sub")
        for e in s.get("events", []):
            et = e["type"]
            for k in ("text", "phrase", "sub", "label"):
                v = e.get(k)
                if isinstance(v, list):
                    for x in v:
                        add(x, "mixed", f"event:{et}:{k}")
                else:
                    add(v, "mixed", f"event:{et}:{k}")
            add(e.get("en"), "en", f"event:{et}:en")
            for r in e.get("rows", []) + e.get("items", []):
                for k in ("from", "to", "text", "phrase"):
                    add(r.get(k), "mixed", f"event:{et}:{k}")
                add(r.get("en"), "en", f"event:{et}:en")
            for n in e.get("notes", []):
                add(n.get("text"), "mixed", f"event:{et}:note")
            if e.get("chip"):
                add(e["chip"].get("text"), "mixed", f"event:{et}:chip")
        if s.get("takes"):  # long-form series and rhymes: takes of a cast, each speaking their own language
            cast = s.get("cast", {})
            for tk in s.get("takes", []):
                tl = cast.get(tk.get("speaker"), {}).get("lang", "en")
                for j, ln in enumerate(tk.get("lines", [])):
                    where = f"voice:{tk['id']}:{j}"
                    if tl == item["lang"]:
                        add(ln["text"], "target", where)
                    elif tl == "en":
                        spans, rest = split_quoted(ln["text"])
                        for sp in spans:
                            add(sp, "target", where)
                        add(rest, "en", where)
                    else:  # a third language (e.g. Haitian Creole): its own reviewer, flagged in REVIEW.md
                        add(ln["text"], "source", where)
                    add(ln.get("en"), "en", f"{where}:en")
            for c in s.get("cards", []):
                add(c.get("phrase"), "mixed", "card:phrase")
                add(c.get("en"), "en", "card:en")
                for r in c.get("rows", []) + c.get("notes", []):
                    for k in ("from", "to", "text"):
                        add(r.get(k), "mixed", f"card:{k}")
                    add(r.get("en"), "en", "card:en")
            for fx in s.get("fx", []):
                add(fx.get("text"), "mixed", f"fx:{fx.get('type')}")
                add(fx.get("sub"), "mixed", f"fx:{fx.get('type')}:sub")
            for it in (s.get("recap") or {}).get("items", []):
                add(it.get("text"), "target", "recap")
                add(it.get("en"), "en", "recap:en")
            m = s.get("meaning") or {}  # rhymes: what it really means (English), shown on the meaning card
            if isinstance(m, dict):
                add(m.get("en"), "en", "meaning:en")
            elif m:
                add(m, "en", "meaning:en")
    d = item.get("deck_data")
    if d:
        for i, sl in enumerate(d.get("slides", [])):
            for el in sl.get("elements", []):
                add(el.get("text"), el.get("lang", "mixed"), f"slide:{i}:{el.get('role', 'text')}")
    p = item.get("pin")
    if p:
        for k in ("title", "description", "alt"):
            add(p.get(k), "mixed", f"pin:{k}")
    # the post caption (title, text, hashtags, alt) goes through the same two reviews as the item:
    # the publisher never writes or checks captions, so they must be part of the checked item
    cap = item.get("caption") or (s or {}).get("caption")
    if isinstance(cap, dict):
        for k in ("title", "text", "alt"):
            add(cap.get(k), "mixed", f"post:{k}")
        if cap.get("hashtags"):
            add(" ".join(cap["hashtags"]), "mixed", "post:hashtags")
    for t in item.get("texts", []):
        add(t.get("text"), t.get("lang", "mixed"), t.get("where", "extra"))
    return out


def english_context(item, lang_cfg):
    """English text used by the keyword topic classifier: teaching moment, glosses,
    English narration, hook, fact claims."""
    s = item.get("script_data") or {}
    parts = [s.get("teaching_moment", ""), s.get("title", "")]
    parts += [t["text"] for t in collect_texts(item, lang_cfg) if t["lang"] in ("en", "mixed", "source")]
    for f in s.get("facts", []) + s.get("claims", []):
        parts.append(f.get("claim") or f.get("text") or "")
    art = s.get("article") or {}
    parts += art.get("facts_used", [])
    parts += [src.get("what", "") for src in (s.get("sources") or {}).values()]
    if item.get("deck_data"):
        parts.append(item["deck_data"].get("teaching_moment", ""))
    return "\n".join(p for p in parts if p)


# ------------------------------------------------------------------ claims, sources, keys
def claims(item):
    """[{text, sources: [url...]}] from facts[] / claims[] / article.facts_used."""
    s = item.get("script_data") or {}
    out = []
    for f in s.get("claims", []) + s.get("facts", []):
        srcs = f.get("sources") or []
        if isinstance(srcs, str):
            srcs = [srcs]
        srcs = [u for x in srcs for u in (urls_in(x) or [x])]
        srcs += urls_in(f.get("source", ""))
        out.append({"text": f.get("claim") or f.get("text", ""), "sources": list(dict.fromkeys(srcs))})
    art = s.get("article") or {}
    for fact in art.get("facts_used", []):
        extra = art.get("corroboration", {}).get(fact, [])
        out.append({"text": fact, "sources": list(dict.fromkeys(([art["url"]] if art.get("url") else []) + extra))})
    return out


def sources(item):
    s = item.get("script_data") or {}
    out = [dict(v, id=k) for k, v in (s.get("sources") or {}).items()]
    # long-form series: every still is a source (archival with author + licence, or generated)
    out += [dict(v, id=k, credit=v.get("credit") or v.get("author")) for k, v in (s.get("visuals") or {}).items()]
    # rhymes: the public-domain text and, when sung, the melody (each with its source and licence)
    for key in ("text_source", "melody"):
        v = s.get(key)
        if isinstance(v, dict) and (v.get("url") or v.get("license")):
            out.append(dict(v, id=key, credit=v.get("credit") or v.get("edition") or v.get("title")))
    d = item.get("deck_data") or {}
    out += [dict(v, id=k) for k, v in (d.get("sources") or {}).items()]
    out += [dict(v) for v in item.get("sources", [])] if isinstance(item.get("sources"), list) else []
    mus = (item.get("spec_data") or {}).get("music")
    if isinstance(mus, dict) and mus.get("bed"):  # the CC0 music bed engine/music.py mixed in
        out.append({"id": f"music:{mus['bed']}", "music": True, "license": mus.get("license", ""),
                    "credit": mus.get("credit"), "url": mus.get("url")})
    return out


def clip_ranges(item, default_dur=8.0):
    """[(url, start, end)] of third-party footage used, from the script beats."""
    s = item.get("script_data") or {}
    srcs = s.get("sources") or {}
    out = []
    for b in s.get("beats", []):
        ms = b.get("media")
        for mm in (ms if isinstance(ms, list) else [ms] if ms else []):
            src = srcs.get(mm.get("src"), {})
            if src.get("kind") != "video" or not src.get("url"):
                continue
            t0 = mm.get("from", mm.get("freeze", 0)) or 0
            dur = b.get("dur", default_dur) if "freeze" not in mm else 0.1
            out.append((canonical_url(src["url"]), float(t0), float(t0) + float(dur)))
    return out


def canonical_url(u):
    u = u.strip()
    m = re.search(r"[?&]v=([\w-]+)", u)
    base = re.sub(r"[?#].*$", "", u).rstrip("/").lower()
    base = re.sub(r"^https?://(www\.|m\.)?", "", base)
    return base + (f"?v={m.group(1)}" if m else "")


def phrase_keys(item):
    """The taught phrase(s), normalised: tapped caption keys, keyed narration lines, swap
    targets and an explicit teaching_key (card ** marks are emphasis, not keys). Duplicates are judged on these."""
    from checks.common import norm_words
    s = item.get("script_data") or {}
    keys = []
    if s.get("teaching_key"):
        keys.append(s["teaching_key"])
    for b in s.get("beats", []):
        for c in b.get("captions", []):
            if c.get("key"):
                keys.append(c["key"])
    for ln in s.get("voice", {}).get("lines", []):
        if ln.get("key"):
            keys.append(ln["key"])
    for e in s.get("events", []):
        if e["type"] == "swap":
            keys += [it.get("to", "") for it in e.get("items", [])]
    d = item.get("deck_data") or {}
    keys += d.get("phrase_keys", [])
    if item.get("pin", {}).get("phrase_key"):
        keys.append(item["pin"]["phrase_key"])
    return sorted({norm_words(k) for k in keys if norm_words(k)})
