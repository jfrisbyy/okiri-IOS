"""Parent gate (Shorts, and anything re-posted from an earlier item): the parent's latest
check report must be a pass. A Short inherits its parent's language, facts, rights and
sensitivity verdicts; it adds only its own technical and duplicate checks."""
from checks.gates.base import finish

REPORTS = "checks/reports"


def latest_report(store, item_id):
    rows = [r for r in store.read(REPORTS) if r["id"] == item_id]
    return rows[-1] if rows else None


def run(ctx):
    pid = ctx.item.get("parent")
    if not pid:
        return finish("parent", ["no parent item"])
    rep = latest_report(ctx.store, pid)
    if rep is None:
        return finish("parent", [f"parent {pid} has no check report"])
    reasons = [] if rep["status"] == "pass" else [f"parent {pid} did not pass: {'; '.join(rep.get('reasons', [])[:3])}"]
    return finish("parent", reasons, parent=pid, rights_tier=rep.get("rights_tier"), promotable=rep.get("promotable"),
                  owner_review_required=rep.get("owner_review_required"), publishable=rep.get("publishable"))
