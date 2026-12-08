"""Trial-Reel variants: from one produced video script, derive 2-3 variants that each
change one axis (contracts/variant.schema.json). Axis values match ideas.trial.dimensions.

  hook    cold_open   open on 1.2-3 s of the key moment of the clip, then the normal video
          question / bold_claim   another hook line, from the copy sidecar
  cut     fast        tighter shot cadence (build_spec's shot lengths, per variants.cut_profiles)
  format  card_first  open on the key card or swap, then the normal video
          carousel    a 5-7 slide photo carousel of the same teaching moment (carousel.py)
          split_screen  not supported by template v2 (skipped, with the reason)
  ending  loop        no end card; the last beat returns to the first frame so it loops
          question    the end card asks the comment question from the copy sidecar

Every variant reuses the parent's narration take. Only new spoken lines (a hook or an ending
question with "voice") need a new take; they are listed in needs_voice. New text never comes
from this code: alternative hooks and questions come from the copy sidecar
(content/<lang>/<nn-type>/variants.json, written through prompts/variant_copy.md) and every
variant goes through the language gate like any item.
"""
import copy
import re

from checks.common import load_json, norm_words

VIDEO_AXES = ("hook", "cut", "format", "ending")
SPOILS = {"understand": {"card_first"}}  # the reveal is the point of the type


def _first_media(script):
    b = script["beats"][0]
    m = b.get("media")
    return copy.deepcopy(m[0] if isinstance(m, list) else m) if m else None


def _key_caption(script):
    tapped = [e.get("caption") for e in script.get("events", []) if e["type"] == "tap"]
    for b in script["beats"]:
        for c in b.get("captions", []):
            if c.get("id") in tapped or c.get("key"):
                return b, c
    return None, None


def _new_id(parent_id, axis, value):
    return f"{parent_id}~{axis}-{value}"


def _base(script, axis, value):
    s = copy.deepcopy(script)
    s["parent"] = script["id"]
    s["group"] = script.get("group", script["id"])
    s["id"] = _new_id(script["id"], axis, value)
    s["variant"] = {"axis": axis, "value": value}
    return s


def _add_voice_line(s, text):
    s["voice"]["lines"].append({"text": text})
    return len(s["voice"]["lines"]) - 1


def _endcard(s):
    return next((e for e in s.get("events", []) if e["type"] == "endcard"), None)


# ------------------------------------------------------------------ axes
def cold_open(script, cfg, copy_):
    b, cap = _key_caption(script)
    if b is None or "dur" not in b:
        return None, "no clip key line to open on"
    m = b.get("media")
    m = copy.deepcopy(m[0] if isinstance(m, list) else m)
    if not m or "from" not in m or "freeze" in m:
        return None, "the key line is not on a clip"
    co = cfg["cold_open"]
    t0, t1 = cap["t"]
    a = max(0.0, t0 - co["pre_s"])
    d = min(co["max_s"], (t1 - a) + co["post_s"])
    if d < co["min_s"]:
        return None, "key line too short to tease"
    s = _base(script, "hook", "cold_open")
    m["from"] = round(m.get("from", 0) + a, 3)
    m["volume"] = [[0, 1], [round(d - 0.15, 3), 1], [round(d, 3), 0]]
    m.pop("extend_to", None)
    tease_cap = {"t": [round(t0 - a, 3), round(min(t1 - a, d), 3)], "text": cap.get("text", cap.get("fr"))}
    if cap.get("sub", cap.get("en")):
        tease_cap["sub"] = cap.get("sub", cap.get("en"))
    s["beats"].insert(0, {"id": "tease", "dur": round(d, 3), "media": m, "captions": [tease_cap]})
    nxt = s["beats"][1].get("media")
    if isinstance(nxt, dict):
        nxt["transition"] = "flash"
    elif isinstance(nxt, list) and nxt:
        nxt[0]["transition"] = "flash"
    for e in s["events"]:  # the hook title waits for the teaser
        if e["type"] == "hook" and isinstance(e.get("start"), (int, float)) and e["start"] == 0:
            e["start"] = {"beat": script["beats"][0]["id"], "t": 0}
    return s, None


def alt_hook(script, cfg, copy_, value):
    h = (copy_.get("hooks") or {}).get(value)
    if not h or not h.get("text"):
        return None, f"no '{value}' hook in the copy sidecar"
    s = _base(script, "hook", value)
    hook = next((e for e in s["events"] if e["type"] == "hook"), None)
    if hook is None:
        return None, "parent has no hook event"
    hook["text"] = h["text"]
    if "sub" in h:
        hook["sub"] = h["sub"]
    needs = []
    if h.get("voice"):
        i = _add_voice_line(s, h["voice"])
        s["beats"].insert(0, {"id": "hook_line", "voice": [i, i], "pad": [0.3, 0.2], "media": _first_media(script)})
        needs.append({"line": i, "text": h["voice"], "chars": len(h["voice"])})
    return s, None if not needs else needs


def fast_cut(script, cfg, copy_):
    s = _base(script, "cut", "fast")
    s["cut"] = "fast"
    return s, None


def card_first(script, cfg, copy_):
    if script["type"] in SPOILS and "card_first" in SPOILS[script["type"]]:
        return None, f"card_first would give away the {script['type']} answer"
    ev = next((e for e in script.get("events", []) if e["type"] == "card" and e.get("variant") != "reveal"), None) \
        or next((e for e in script.get("events", []) if e["type"] == "swap"), None)
    if ev is None:
        return None, "no card or swap to open on"
    s = _base(script, "format", "card_first")
    d = cfg["card_first"]["dur_s"]
    e = copy.deepcopy(ev)
    e.pop("origin_caption", None)
    e.pop("emphasis", None)
    e["start"] = {"beat": "card_first", "t": 0.15}
    e["end"] = {"beat": "card_first", "end": True, "dt": -0.1}
    for k, key in (("rows", "at"), ("items", "at"), ("notes", "at")):
        for j, r in enumerate(e.get(k, [])):
            r[key] = {"beat": "card_first", "t": round(0.35 + 0.35 * j, 2)}
            if "toAt" in r:
                r["toAt"] = {"beat": "card_first", "t": round(0.8 + 0.35 * j, 2)}
    if e.get("chip"):
        e["chip"]["at"] = {"beat": "card_first", "t": 0.6}
    if "enAt" in e:
        e["enAt"] = {"beat": "card_first", "t": 0.7}
    m = _first_media(script)
    if m is not None:
        m.pop("extend_to", None)
        if "volume" in m:
            m["volume"] = [[0, 0]]
    s["beats"].insert(0, {"id": "card_first", "dur": d, "media": m})
    s["events"].append(e)
    for h in s["events"]:
        if h["type"] == "hook" and isinstance(h.get("start"), (int, float)) and h["start"] == 0:
            h["start"] = {"beat": script["beats"][0]["id"], "t": 0}
    return s, None


def loop_ending(script, cfg, copy_):
    ec = _endcard(script)
    s = _base(script, "ending", "loop")
    credits = list(ec.get("credits", [])) if ec else []
    s["events"] = [e for e in s["events"] if e["type"] != "endcard"]
    used = set()
    for e in s["events"]:
        for v in e.values():
            if isinstance(v, dict) and "beat" in v:
                used.add(v["beat"])
    last = s["beats"][-1]
    if ec and "voice" not in last and last["id"] not in used and len(s["beats"]) > 1:
        s["beats"].pop()
    m = _first_media(script)
    if m is None:
        return None, "parent has no opening media to loop back to"
    m.pop("extend_to", None)
    m["transition"] = "cut"
    if "volume" in m:
        m["volume"] = [[0, 0]]
    s["beats"].append({"id": "loop", "dur": cfg["loop"]["tail_s"], "media": m})
    s["loop"] = True
    s["caption_credits"] = credits
    return s, None


def question_ending(script, cfg, copy_):
    q = copy_.get("ending_question") or {}
    if not q.get("text"):
        return None, "no ending question in the copy sidecar"
    s = _base(script, "ending", "question")
    ec = _endcard(s)
    if ec is None:
        return None, "parent has no end card"
    ec["text"] = q["text"]
    ec["cta"] = "comment"
    needs = []
    if q.get("voice"):
        i = _add_voice_line(s, q["voice"])
        last = s["beats"][-1]
        if "voice" not in last:
            last.pop("dur", None)
            last["voice"] = [i, i]
            last["pad"] = [0.3, 1.2]
        needs.append({"line": i, "text": q["voice"], "chars": len(q["voice"])})
    return s, (needs or None)


# ------------------------------------------------------------------ plan
def _apply(script, spec, cfg, copy_, lang_cfg):
    axis, value = next(iter(spec.items()))
    if value in cfg.get("unsupported", {}).get(axis, []):
        return None, f"{axis}={value} is not supported by template v2"
    if axis == "hook" and value == "cold_open":
        return cold_open(script, cfg, copy_)
    if axis == "hook":
        return alt_hook(script, cfg, copy_, value)
    if axis == "cut":
        return (fast_cut(script, cfg, copy_) if value in cfg["cut_profiles"] and value != "standard"
                else (None, f"cut={value} is the parent's cadence"))
    if axis == "format" and value == "card_first":
        return card_first(script, cfg, copy_)
    if axis == "format" and value == "carousel":
        from variants.carousel import build_deck
        size = cfg["carousel"]["sizes"][0]
        return build_deck(script, lang_cfg, size, cfg)
    if axis == "ending" and value == "loop":
        return loop_ending(script, cfg, copy_)
    if axis == "ending" and value == "question":
        return question_ending(script, cfg, copy_)
    return None, f"unknown variant {axis}={value}"


NATIVE = {"cut": "standard", "format": "clip_first"}  # what every produced video already is


def derive_one(script, spec, cfg, copy_, lang_cfg, soft=(), variant_id=None):
    """Apply every axis in spec ({"hook": "question", "ending": "loop", ...}) to the parent.
    Axes listed in soft may be infeasible: the parent's form is kept and noted (used for a
    trial control's inherited dims). Returns (variant, None) or (None, why)."""
    axes = [(k, v) for k, v in spec.items() if k in VIDEO_AXES and NATIVE.get(k) != v]
    axes.sort(key=lambda kv: kv == ("format", "carousel"))  # a carousel is built last, from the result
    cur, needs, notes, credits, deck = script, [], [], [], None
    for axis, value in axes:
        c = dict(copy_)
        if axis == "hook" and variant_id and (copy_.get("hooks") or {}).get(variant_id):
            c["hooks"] = dict(copy_["hooks"], **{value: copy_["hooks"][variant_id]})
        res, info = _apply(cur, {axis: value}, cfg, c, lang_cfg)
        if res is None:
            if axis in soft:
                notes.append(f"kept the parent's {axis}: {info}")
                continue
            return None, f"{axis}={value}: {info}"
        if "slides" in res:
            deck = res
            break
        needs += [dict(x, line=x["line"]) for x in (info or [])]
        credits += res.get("caption_credits", [])
        cur = res
    applied = {a: v for a, v in axes if not any(n.startswith(f"kept the parent's {a}") for n in notes)}
    tag = "+".join(f"{a}-{v}" for a, v in applied.items()) or "control"
    vid = variant_id or f"{script['id']}~{tag}"
    if deck is not None:
        deck["id"] = vid
        deck["variant"] = {"dims": applied}
    else:
        cur = copy.deepcopy(cur) if cur is script else cur
        cur["id"], cur["parent"] = vid, script["id"]
        cur["group"] = script.get("group", script["id"])
        cur["variant"] = {"dims": applied}
    first = next(iter(applied.items()), (None, None))
    return {
        "id": vid, "parent": script["id"], "group": script.get("group", script["id"]),
        "lang": script["lang"], "type": "carousel" if deck else script["type"],
        "axis": first[0], "value": first[1], "dims": applied, "notes": notes,
        "kind": "carousel" if deck else "video",
        "reuse_voice": True, "needs_voice": needs, "voice_chars": sum(x["chars"] for x in needs),
        "caption_credits": credits,
        **({"caption": copy_["caption"]} if copy_.get("caption") else {}),
        "script": None if deck else cur, "deck": deck,
    }, None


def derive_variants(script, cfg, lang_cfg, plan=None, n=None, copy_=None):
    """Returns {"parent", "variants": [...], "skipped": [{spec, why}]}.
    plan: ordered list of specs, each one variant: {"hook": "cold_open"} or several axes
    {"hook": "question", "ending": "loop"}; an optional "variant_id" names it, and an optional
    "soft" list names axes that may fall back to the parent. Default: variants.default_plan,
    taking the first n feasible (default variants.per_idea.max)."""
    plan = plan or cfg["default_plan"]
    n = n or cfg["per_idea"]["max"]
    copy_ = copy_ or {}
    out, skipped = [], []
    for spec in plan:
        if len(out) >= n:
            break
        axes = {k: v for k, v in spec.items() if k not in ("variant_id", "soft", "label")}
        unknown = [k for k in axes if k not in VIDEO_AXES]
        if unknown:
            skipped.append({"spec": axes, "why": f"unknown axis {unknown}"})
            continue
        v, why = derive_one(script, axes, cfg, copy_, lang_cfg, soft=spec.get("soft", ()), variant_id=spec.get("variant_id"))
        if v is None:
            skipped.append({"spec": axes, "why": why})
            continue
        if spec.get("label"):
            v["label"] = spec["label"]
        out.append(v)
    if len(out) < cfg["per_idea"]["min"]:
        skipped.append({"spec": None, "why": f"only {len(out)} feasible variant(s); trial Reels want {cfg['per_idea']['min']}"})
    return {"parent": script["id"], "variants": out, "skipped": skipped}


def plan_from_order(trial):
    """The idea board's trial plan (contracts/production-order.schema.json, entry.trial) as
    specs for derive_variants. Changed axes must apply; axes inherited from the control are
    soft (the parent's form is kept when the copy for them is missing)."""
    plan = []
    for v in trial["variants"]:
        spec = dict(v["dims"])
        spec["variant_id"] = v["variant_id"]
        spec["label"] = v.get("label")
        spec["soft"] = [d for d in v["dims"] if d not in v.get("changes", [])]
        if "hook" not in v.get("changes", []):
            spec.pop("hook", None)  # the control's hook is the parent's own hook line
        plan.append(spec)
    return plan


COPY_MAX_CHARS = 70
TARGET_SPAN = re.compile(r"«\s*([^»]+?)\s*»")


def reviewed_corpus(script):
    """Normalised target-language text the author's review already covers: voice lines, clip
    captions, card phrases and rows, swaps, scribbles, the title."""
    parts = [script.get("title", "")]
    parts += [ln.get("text", "") + " " + ln.get("display", "") for ln in script.get("voice", {}).get("lines", [])]
    for b in script.get("beats", []):
        for c in b.get("captions", []):
            parts += [c.get("text", c.get("fr", "")) or "", c.get("sub", c.get("en", "")) or ""]
    for e in script.get("events", []):
        parts += [str(e.get(k, "")) for k in ("phrase", "text", "sub", "en")]
        for k in ("rows", "items", "notes"):
            for r in e.get(k, []) or []:
                parts += [str(r.get(x, "")) for x in ("text", "from", "to", "fr", "en", "phrase")]
    return " " + norm_words(" ".join(parts)) + " "


def copy_lines(copy_):
    """(where, text) of every line a sidecar adds."""
    out = []
    for k, h in (copy_.get("hooks") or {}).items():
        if isinstance(h, dict):
            out += [(f"hooks.{k}.text", h.get("text")), (f"hooks.{k}.sub", h.get("sub")), (f"hooks.{k}.voice", h.get("voice"))]
    q = copy_.get("ending_question") or {}
    out += [("ending_question.text", q.get("text")), ("ending_question.voice", q.get("voice"))]
    cap = copy_.get("caption") or {}
    out += [(f"caption.{k}", cap.get(k)) for k in ("title", "text", "alt")]
    out += [("caption.hashtags", " ".join(cap.get("hashtags") or []))]
    return [(w, t) for w, t in out if t]


def check_copy(script, copy_, review_text=""):
    """Problems with a copy sidecar (empty list = fine). Offline rules; the two language
    reviewers still read every line with each variant item:
      - on-screen hooks and the ending question: English, at most 70 characters, one **mark**;
      - every « target-language » span is copied from the script's reviewed lines;
      - the author's REVIEW.md has a 'Variant copy' section that lists each hook and question."""
    problems = []
    corpus = reviewed_corpus(script)
    rv = norm_words(review_text or "")
    has_section = "variant copy" in (review_text or "").lower()
    if copy_ and not has_section:
        problems.append("REVIEW.md has no 'Variant copy' section for this sidecar")
    for where, text in copy_lines(copy_):
        onscreen = where.endswith(".text") and not where.startswith("caption")
        if onscreen and len(text.replace("**", "")) > COPY_MAX_CHARS:
            problems.append(f"{where}: longer than {COPY_MAX_CHARS} characters")
        if text.count("**") > 2:
            problems.append(f"{where}: more than one **marked** word")
        for span in TARGET_SPAN.findall(text):
            n = norm_words(span.rstrip("…. "))
            if n and f" {n} " not in corpus:
                problems.append(f"{where}: « {span} » is not in the script's reviewed lines")
        if has_section and onscreen and norm_words(text) not in rv:
            problems.append(f"{where}: not listed in REVIEW.md 'Variant copy'")
    return problems


def load_copy(script_path, cfg, script=None):
    """The copy sidecar beside the script, or {} when there is none or it fails check_copy
    (then the hook/ending axes that need it are skipped with the reason)."""
    import os
    d = os.path.dirname(script_path)
    c = load_json(os.path.join(d, cfg["copy_sidecar"]), {}) or {}
    if not c or script is None:
        return c
    rp = os.path.join(d, "REVIEW.md")
    review = ""
    if os.path.exists(rp):
        with open(rp, encoding="utf-8") as f:
            review = f.read()
    problems = check_copy(script, c, review)
    if problems:
        import sys
        print("copy sidecar refused: " + "; ".join(problems[:4]), file=sys.stderr)
        return {}
    return c
