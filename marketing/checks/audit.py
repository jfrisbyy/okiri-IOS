"""Monthly deep audit: re-check a random sample of each language's published pieces in
depth, and tighten the checks wherever something slipped through.

Sample   up to checks.audit.sample_per_language items per language published in the month,
         from the publisher's records (store log "publisher/published", contracts/published-item.schema.json),
         or, before the publisher exists, from passing check reports. The draw is seeded by
         month and language, so a re-run picks the same items.
Re-check run_checks(deep=True): more frames, deep judges (live mode), source re-fetch.
Misses   a published item that now fails. Each gate with misses gets a tightening proposal;
         numeric ones (rubric bar, duplicate windows, loudness tolerance, softness) are
         applied within bounds to state/checks/overrides.json with --apply. Language, fact
         and sensitivity misses go to the owner: they mean a prompt or a rule needs work.
Output   state/checks/audits/<YYYY-MM>.json (compact) and a markdown report.
"""
import random

from checks.common import get_dotted, iso, load_config, now_utc, parse_time, set_dotted
from checks.item import load_item
from checks.run import run_checks
from checks.store import default_store

PUBLISHED = "publisher/published"
REPORTS = "checks/reports"
NUMERIC_GATES = {"rubric": ["rubric.pass_mean"], "duplicates": ["duplicates.clip_days", "duplicates.phrase_days"],
                 "technical": ["technical.loudness.tolerance_lu", "technical.softness.warn_upscale"]}


def in_month(ts, month):
    return iso(parse_time(ts))[:7] == month


def population(store, month):
    pub = [r for r in store.read(PUBLISHED) if in_month(r.get("published_at", r["ts"]), month)]
    if pub:
        return "published", pub
    rows = {}
    for r in store.read(REPORTS):
        if r.get("status") == "pass" and in_month(r["ts"], month) and r.get("item"):
            rows[r["id"]] = r
    return "reports", list(rows.values())


def sample(rows, month, lang, n):
    pool = sorted({r.get("item_id", r.get("id")): r for r in rows if r.get("lang") == lang}.values(),
                  key=lambda r: r.get("item_id", r.get("id")))
    rng = random.Random(f"{month}:{lang}")
    return rng.sample(pool, min(n, len(pool)))


def monthly_audit(month, langs=None, store=None, mode=None, apply=False, loader=None, now=None, **run_kw):
    """loader(record) -> item; default: load_item(record["item"]) (a descriptor or script path)."""
    store = store or default_store()
    cfg = load_config("checks", store=store)
    ac = cfg["audit"]
    source, rows = population(store, month)
    langs = langs or sorted({r.get("lang") for r in rows if r.get("lang")})
    loader = loader or (lambda rec: load_item(rec["item"]))
    out = {"month": month, "source": source, "ran_at": iso(now or now_utc()), "languages": {}, "misses": [],
           "gate_misses": {}, "proposals": [], "applied": []}
    for lang in langs:
        picked = sample(rows, month, lang, ac["sample_per_language"])
        res = []
        for rec in picked:
            rid = rec.get("item_id", rec.get("id"))
            try:
                item = loader(rec)
            except Exception as e:
                res.append({"id": rid, "status": "missing", "reasons": [f"item not reproducible: {e}"]})
                out["misses"].append({"id": rid, "lang": lang, "gates": ["reproducible"], "reasons": [str(e)]})
                continue
            rep = run_checks(item, cfg=cfg, store=store, mode=mode, deep=ac.get("deep", True), record=False,
                             now=now, **run_kw)
            failed = [g["gate"] for g in rep["gates"] if g["status"] == "fail"]
            res.append({"id": rid, "status": rep["status"], "failed": failed, "reasons": rep["reasons"][:8],
                        "scores": rep.get("scores")})
            if rep["status"] == "fail":
                out["misses"].append({"id": rid, "lang": lang, "gates": failed, "reasons": rep["reasons"][:8]})
                for g in failed:
                    out["gate_misses"][g] = out["gate_misses"].get(g, 0) + 1
        out["languages"][lang] = {"population": sum(1 for r in rows if r.get("lang") == lang),
                                  "sampled": len(picked), "missed": sum(1 for r in res if r["status"] != "pass"),
                                  "items": res}
    out["proposals"] = proposals(cfg, out["gate_misses"])
    if apply:
        out["applied"] = apply_tightening(store, cfg, out["proposals"], month)
    store.put_doc(f"checks/audits/{month}", {k: v for k, v in out.items()})
    return out


def proposals(cfg, gate_misses):
    tight = cfg["audit"]["tightening"]
    out = []
    for gate, n in sorted(gate_misses.items()):
        keys = NUMERIC_GATES.get(gate, [])
        for k in keys:
            step, bound = tight[k]
            cur = get_dotted(cfg, k)
            new = cur + step
            new = min(new, bound) if step > 0 else max(new, bound)
            if new != cur:
                out.append({"gate": gate, "key": k, "from": cur, "to": round(new, 3), "misses": n, "auto": True})
            else:
                out.append({"gate": gate, "key": k, "from": cur, "to": cur, "misses": n, "auto": False,
                            "note": "at its bound: needs an owner decision"})
        if not keys:
            out.append({"gate": gate, "key": None, "misses": n, "auto": False,
                        "note": {"language": "tighten the reviewer prompts and add the missed lines to the golden set",
                                 "facts": "require the missed claim pattern to carry two sources earlier (scout/studio)",
                                 "sensitivity": "add the missed topic terms (English, or reviewed per-language sensitive_terms)",
                                 "rights": "record licence and credit at intake for this source kind",
                                 "type": "fix the type skill so the rule is followed when producing",
                                 "reproducible": "keep each published item's descriptor and script in git"}.get(gate, "review")})
    return out


def apply_tightening(store, cfg, props, month):
    doc = store.get_doc("checks/overrides", {"values": {}, "history": []})
    applied = []
    for p in props:
        if not p.get("auto") or p["key"] is None:
            continue
        doc["values"][p["key"]] = p["to"]
        doc["history"].append({"month": month, "key": p["key"], "from": p["from"], "to": p["to"], "misses": p["misses"]})
        applied.append(p["key"])
    doc["history"] = doc["history"][-50:]
    store.put_doc("checks/overrides", doc)
    return applied


def render_markdown(rep):
    lines = [f"# Quality audit, {rep['month']}", "",
             f"Sample source: {rep['source']}. Re-checked in depth on {rep['ran_at'][:10]}.", "",
             "| Language | Published | Sampled | Missed |", "|---|---|---|---|"]
    for lang, v in sorted(rep["languages"].items()):
        lines.append(f"| {lang} | {v['population']} | {v['sampled']} | {v['missed']} |")
    lines += ["", "## Misses", ""]
    if not rep["misses"]:
        lines.append("None: every sampled piece still passes.")
    for m in rep["misses"]:
        lines.append(f"- **{m['id']}** ({m['lang']}): failed {', '.join(m['gates'])}")
        for r in m["reasons"][:4]:
            lines.append(f"  - {r}")
    lines += ["", "## Tightening", ""]
    if not rep["proposals"]:
        lines.append("No change.")
    for p in rep["proposals"]:
        if p.get("key") and p.get("auto"):
            done = " (applied)" if p["key"] in rep.get("applied", []) else ""
            lines.append(f"- {p['gate']}: `{p['key']}` {p['from']} -> {p['to']} after {p['misses']} miss(es){done}")
        else:
            lines.append(f"- {p['gate']} ({p['misses']} miss(es)): {p.get('note')}")
    return "\n".join(lines) + "\n"


__all__ = ["monthly_audit", "render_markdown", "sample", "proposals", "apply_tightening", "set_dotted"]
