"""Sensitivity gate: topic classification with a never-auto list and a block list.

Blocked topics fail the item. Never-auto topics (deaths, tragedy, politics, crime, war,
violence by default) pass but set owner_review_required: such items are never auto-filled,
auto-approved or auto-posted; the owner approves them one by one (stage 2 included). A type
can be never-auto by itself (news).
"""
from checks.gates.base import result
from checks.item import collect_texts, english_context


def run(ctx):
    sc = ctx.cfg["sensitivity"]
    texts = collect_texts(ctx.item, ctx.lang_cfg)
    context = {"english": english_context(ctx.item, ctx.lang_cfg), "type": ctx.item["type"]}
    topics, evidence = [], {}
    for clf in ctx.judges["topics"]:
        r = clf.classify(texts, context)
        for t in r["topics"]:
            if t not in topics:
                topics.append(t)
                evidence[t] = r.get("evidence", {}).get(t, "")
    blocked = [t for t in topics if t in sc["block"]]
    never_auto = [t for t in topics if t in sc["never_auto"]]
    owner = bool(never_auto) or bool(ctx.type_cfg.get("never_auto"))
    reasons = [f"blocked topic: {t} ({evidence.get(t, '')})" for t in blocked]
    warnings = [f"never-auto topic: {t} ({evidence.get(t, '')}): owner approval required" for t in never_auto]
    if ctx.type_cfg.get("never_auto"):
        warnings.append(f"{ctx.item['type']} is never auto-approved")
    return result("sensitivity", "fail" if reasons else "pass", reasons, warnings,
                  topics=topics, evidence=evidence, never_auto=never_auto, owner_review_required=owner)
