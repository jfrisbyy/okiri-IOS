"""Fact gate (news, story, sports): every claim needs two independent sources.

Claims come from script.json `claims[]` / `facts[]` ({claim, source(s)}) and, for news,
`article.facts_used` (sourced by the article itself; a second source goes in
`article.corroboration[fact]`). Two links on the same site count as one source when
checks.facts.distinct_domains is on. With a fetcher (deep audit, live mode), every source
URL must also still resolve; without one that step is skipped and said so.
"""
from checks.common import domain_of
from checks.gates.base import finish, result
from checks.item import claims


def run(ctx):
    fc = ctx.cfg["facts"]
    cl = claims(ctx.item)
    if not cl:
        return result("facts", "fail", ["no claims listed: a fact-based type must list its claims with sources"])
    reasons, warnings, rows = [], [], []
    for c in cl:
        keys = {domain_of(u) for u in c["sources"]} if fc.get("distinct_domains", True) else set(c["sources"])
        rows.append({"claim": c["text"][:120], "sources": len(keys)})
        if len(keys) < fc["min_sources"]:
            reasons.append(f"claim has {len(keys)} independent source(s), needs {fc['min_sources']}: {c['text'][:90]}")
    if ctx.fetcher is not None and (fc.get("fetch_sources") or ctx.deep):
        for c in cl:
            for u in c["sources"]:
                ok, why = ctx.fetcher(u)
                if not ok:
                    reasons.append(f"source no longer resolves ({why}): {u}")
    elif ctx.deep:
        warnings.append("sources not re-fetched (no fetcher in this mode)")
    return finish("facts", reasons, warnings, claims=rows)
