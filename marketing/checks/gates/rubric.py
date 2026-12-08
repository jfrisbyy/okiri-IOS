"""Rubric gate: hook, clarity, accuracy and pacing, 1-5, judged against the golden set of
approved examples of the same type (checks/golden/<lang>.json).

Live mode asks the rubric judge (prompts/rubric.md) with up to N golden examples. Mock mode
scores from measurable signals: when the hook lands, words per second, the number of
teaching items, the language and fact gates, the longest hold and the duration against the
golden examples. Pass: mean >= pass_mean and every criterion >= pass_min.
"""
import os
import statistics

from checks.common import MARKETING, load_json, strip_marks
from checks.gates.base import finish
from checks.item import collect_texts


def golden_for(cfg, lang, type_, n):
    """Approved examples of this type: this language first, then any other language's
    (structure reference only)."""
    gdir = os.path.join(MARKETING, cfg["rubric"]["golden_dir"])
    own = (load_json(os.path.join(gdir, f"{lang}.json"), {}) or {}).get("examples", [])
    out = [g for g in own if g["type"] == type_]
    if len(out) < n and os.path.isdir(gdir):
        for f in sorted(os.listdir(gdir)):
            if f.endswith(".json") and f != f"{lang}.json":
                out += [g for g in (load_json(os.path.join(gdir, f), {}) or {}).get("examples", []) if g["type"] == type_]
    return out[:n]


def summary(ctx):
    item = ctx.item
    s = item.get("script_data") or {}
    spec = item.get("spec_data") or {}
    texts = collect_texts(item, ctx.lang_cfg)
    hook = next((e for e in s.get("events", []) if e["type"] == "hook"), None)
    deck = item.get("deck_data") or {}
    if deck and not hook:
        first = (deck.get("slides") or [{}])[0]
        hook = next(({"text": e.get("text"), "start": 0} for e in first.get("elements", []) if e.get("role") == "hook"), None)
    dur = spec.get("duration")
    narr_words = sum(len(w["words"]) for w in spec.get("voiceCaptions", []))
    narr_time = sum(w["end"] - w["start"] for w in spec.get("voiceCaptions", [])) or None
    tech = ctx.results.get("technical", {}).get("data", {})
    return {
        "type": item["type"], "teaching_moment": s.get("teaching_moment") or deck.get("teaching_moment"),
        "hook": strip_marks(hook["text"]) if hook else None,
        "hook_start_s": (hook.get("start") if isinstance(hook.get("start"), (int, float)) else 0) if hook else None,
        "texts": texts[:60],
        "events": [e["type"] for e in s.get("events", [])],
        "cards": sum(1 for e in s.get("events", []) if e["type"] == "card"),
        "slides": len(deck.get("slides", [])) if deck else None,
        "timing": {"duration_s": dur, "longest_hold_s": tech.get("longest_hold_s"),
                   "words_per_s": round(narr_words / narr_time, 2) if narr_time else None},
    }


def heuristic(ctx, summ, golden):
    rc = ctx.cfg["rubric"]
    notes = []
    # hook
    if summ["hook"] is None:
        hook = 2
        notes.append("hook: no hook")
    elif (summ["hook_start_s"] or 0) <= rc["hook_by_s"]:
        hook = 5 if len(summ["hook"]) <= 70 else 4
    else:
        hook = 3
        notes.append(f"hook: lands at {summ['hook_start_s']}s")
    # clarity
    clarity = 4 if summ["teaching_moment"] else 2
    wps = summ["timing"]["words_per_s"]
    if wps is not None:
        clarity += 1 if wps <= rc["max_words_per_s"] else -1
        if wps > rc["max_words_per_s"]:
            notes.append(f"clarity: {wps} words/s is fast")
    if summ["cards"] > 4:
        clarity -= 1
        notes.append(f"clarity: {summ['cards']} cards")
    # accuracy: from the language and fact gates
    lang = ctx.results.get("language", {})
    facts = ctx.results.get("facts")
    if lang.get("status") == "fail" or (facts and facts["status"] == "fail"):
        accuracy = 1
        notes.append("accuracy: a language or fact gate failed")
    else:
        accuracy = 5 if lang.get("data", {}).get("live") else 4
    # pacing
    hold = summ["timing"]["longest_hold_s"]
    if summ["slides"] is not None:
        vc = ctx.cfg_variants.get("carousel", {}).get("slides", {"min": 5, "max": 7})
        pacing = 4 if vc["min"] <= summ["slides"] <= vc["max"] else 2
    elif hold is None:
        pacing = 3
        notes.append("pacing: no render spec to measure")
    else:
        mh = rc["max_hold_s"]
        pacing = 5 if hold <= mh else 4 if hold <= mh + 1 else 3 if hold <= mh + 2 else 2
        if hold > mh:
            notes.append(f"pacing: longest hold {hold}s")
    dur = summ["timing"]["duration_s"]
    gd = [g["duration_s"] for g in golden if g.get("duration_s")]
    if dur and gd:
        med = statistics.median(gd)
        if abs(dur - med) / med > 0.5:
            pacing -= 1
            notes.append(f"pacing: {dur:.0f}s vs about {med:.0f}s for approved {summ['type']} items")
    clamp = lambda v: max(1, min(rc["scale"], v))  # noqa: E731
    return {"scores": {"hook": clamp(hook), "clarity": clamp(clarity), "accuracy": clamp(accuracy), "pacing": clamp(pacing)},
            "notes": notes, "live": False}


def run(ctx):
    rc = ctx.cfg["rubric"]
    summ = summary(ctx)
    golden = golden_for(ctx.cfg, ctx.item["lang"], ctx.item["type"] if ctx.item["type"] != "short" else "viral", rc["golden_examples"])
    judge = ctx.judges.get("rubric")
    if judge is not None:
        gate_view = {k: {"status": v["status"], "reasons": v["reasons"][:5]} for k, v in ctx.results.items()}
        fill = {"type": ctx.item["type"], "handle": ctx.lang_cfg.get("handle", ""), "lang_name": ctx.lang_cfg.get("name", "")}
        r = judge.score(summ, golden, gate_view, fill)
    else:
        r = heuristic(ctx, summ, golden)
    scores = {c: int(r["scores"].get(c, 0)) for c in rc["criteria"]}
    mean = sum(scores.values()) / len(scores)
    reasons = []
    if mean < rc["pass_mean"]:
        reasons.append(f"rubric mean {mean:.2f} < {rc['pass_mean']}")
    for c, v in scores.items():
        if v < rc["pass_min"]:
            reasons.append(f"rubric {c} {v} < {rc['pass_min']}")
    warnings = [] if golden else [f"no golden examples for {ctx.item['type']} yet"]
    warnings += r.get("notes", [])
    return finish("rubric", reasons, warnings, scores=scores, mean=round(mean, 2), live=r.get("live", False),
                  golden=[g["id"] for g in golden])
