"""Run every gate an item's content type lists, and write one pass/fail report with reasons
(contracts/check-report.schema.json).

  report = run_checks(load_item("content/fr/04-phrase/script.json", spec=..., video=...))

status        pass only if every gate passed
publishable   status pass AND the language reviews were live (mock reviews never publish)
owner_review_required  a never-auto topic or type: the owner approves it one by one
promotable / rights_tier  from the rights gate (a Short inherits its parent's)
Passing items leave a fingerprint for the duplicate gate; every run appends a compact
row to the store (checks/reports).
"""
from checks.common import iso, load_config, load_language, now_utc
from checks.item import claims as item_claims
from checks.gates import duplicates, facts, language, pacing, parent, rights, rubric, sensitivity, technical, typespec
from checks.gates.base import Ctx, result
from checks.judges import judge_mode, make_judges
from checks.media import MediaProbe
from checks.store import default_store

GATES = {"language": language.run, "facts": facts.run, "sensitivity": sensitivity.run, "rights": rights.run,
         "technical": technical.run, "duplicates": duplicates.run, "type": typespec.run, "parent": parent.run,
         "rubric": rubric.run, "pacing": pacing.run}
LAST = ("rubric",)  # the rubric reads the other gates
REPORTS = "checks/reports"


def run_checks(item, cfg=None, store=None, judges=None, mode=None, deep=False, now=None, pre_render=False,
               record=True, media=None, fetcher=None, lang_cfg=None, cfg_variants=None):
    if store is None:  # mock judges never write committed state (see store.DryRunStore)
        store = default_store(dry_run=judge_mode(cfg or load_config("checks"), mode) == "mock" and judges is None)
    cfg = cfg or load_config("checks", store=store)
    cfg_variants = cfg_variants or load_config("variants")
    lang_cfg = lang_cfg or load_language(item["lang"])
    now = now or now_utc()
    tcfg = cfg["content_types"].get(item["type"])
    if tcfg is None:
        raise ValueError(f"unknown content type {item['type']!r}; add it to checks.content_types")
    judges = judges or make_judges(cfg, lang_cfg, mode=mode, deep=deep)
    ctx = Ctx(item, cfg, lang_cfg, judges, store, now, deep=deep, pre_render=pre_render,
              media=media or MediaProbe(), fetcher=fetcher, cfg_variants=cfg_variants)
    gates_for_type = list(tcfg["gates"])
    # a type that is not fact-based still has its facts checked when the item lists claims
    # (e.g. an English-source viral clip that says who said it and when)
    if "facts" not in gates_for_type and "language" in gates_for_type and item_claims(item):
        gates_for_type.insert(gates_for_type.index("language") + 1, "facts")
    # a type without its own language gate (a Short) still gets one when the item carries new text,
    # such as a post caption: nothing target-language goes out without the two reviews
    if "language" not in gates_for_type and (item.get("caption") or item.get("texts")):
        gates_for_type.insert(0, "language")
    order = [g for g in gates_for_type if g not in LAST] + [g for g in gates_for_type if g in LAST]
    for g in order:
        try:
            ctx.results[g] = GATES[g](ctx)
        except Exception as e:  # a gate that crashes is a failed gate, never a silent pass
            ctx.results[g] = result(g, "fail", [f"gate error: {type(e).__name__}: {e}"])
    gates = [ctx.results[g] for g in order]
    status = "pass" if all(r["status"] in ("pass", "skip") for r in gates) else "fail"
    lang_live = ctx.results.get("language", {}).get("data", {}).get("live")
    par = ctx.results.get("parent", {}).get("data", {})
    rd = ctx.results.get("rights", {}).get("data", {}) or par
    sd = ctx.results.get("sensitivity", {}).get("data", {})
    td = ctx.results.get("type", {}).get("data", {})  # e.g. a rhyme whose origin is violent or offensive
    require_live = cfg["judges"].get("require_live_to_publish", True)
    if "language" in ctx.results:
        publishable = status == "pass" and (bool(lang_live) or not require_live)
    else:
        publishable = status == "pass" and bool(par.get("publishable", not require_live))
    report = {
        "id": item["id"], "lang": item["lang"], "type": item["type"], "format": item["format"],
        "group": item.get("group"), "parent": item.get("parent"), "account": lang_cfg.get("handle"),
        "variant": item.get("variant"), "item": item.get("source_path"),
        "checked_at": iso(now), "mode": judges.get("mode", "custom"), "deep": deep, "pre_render": pre_render,
        "status": status, "publishable": publishable,
        "owner_review_required": bool(sd.get("owner_review_required") or par.get("owner_review_required")
                                      or td.get("owner_review_required") or tcfg.get("never_auto")),
        "promotable": bool(rd.get("promotable")) and status == "pass",
        "rights_tier": rd.get("rights_tier"),
        "topics": sd.get("topics", []),
        "scores": ctx.results.get("rubric", {}).get("data", {}).get("scores"),
        "reasons": [f"{r['gate']}: {x}" for r in gates for x in r["reasons"]],
        "warnings": [f"{r['gate']}: {x}" for r in gates for x in r["warnings"]],
        "gates": gates,
    }
    if record:
        store.append(REPORTS, compact(report))
        if status == "pass" and "duplicates" in ctx.results:
            duplicates.record(store, item, now)
    return report


def compact(report):
    """The row kept in the store: verdicts and reasons, no gate data."""
    keep = ("id", "lang", "type", "format", "group", "parent", "account", "variant", "item", "checked_at", "mode", "deep",
            "status", "publishable", "owner_review_required", "promotable", "rights_tier", "topics", "scores")
    row = {k: report[k] for k in keep if report.get(k) is not None}
    row["reasons"] = report["reasons"][:12]
    row["gates"] = {g["gate"]: g["status"] for g in report["gates"]}
    row["ts"] = report["checked_at"]
    return row


def format_report(report):
    """A short plain-text view for the terminal and the review page."""
    flag = "PASS" if report["status"] == "pass" else "FAIL"
    lines = [f"{flag}  {report['id']}  ({report['type']}, {report['lang']}, {report['format']}, judges: {report['mode']})",
             f"  publishable: {report['publishable']}  owner review: {report['owner_review_required']}  "
             f"promotable: {report['promotable']}  rights: {report['rights_tier']}"]
    for g in report["gates"]:
        lines.append(f"  [{g['status']:>4}] {g['gate']}")
        for r in g["reasons"]:
            lines.append(f"         - {r}")
        for w in g["warnings"][:6]:
            lines.append(f"         ~ {w}")
        if len(g["warnings"]) > 6:
            lines.append(f"         ~ (+{len(g['warnings']) - 6} more warnings)")
    return "\n".join(lines)
