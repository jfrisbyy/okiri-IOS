"""A dry-run plan: walk dependencies forward, never from a work into sibling editions."""
from collections import defaultdict, deque


def plan(collection, editions, atoms, derivatives=(), item=None):
    matching = [e for e in editions if e["source"] == collection
                and (item is None or e["source_item"] == item)]
    affected_editions = sorted(e["id"] for e in matching)
    if not affected_editions:
        raise ValueError("unknown source or item")
    selected = set(affected_editions)
    initial = {a["id"]: a for a in atoms if a["edition_id"] in selected}
    followers = defaultdict(set)
    index = {}
    for d in derivatives:
        if d["id"] in index:
            raise ValueError("duplicate derivative")
        index[d["id"]] = d
        for edge in d["inputs"]:
            if edge["type"] not in ("atom", "derivative"):
                raise ValueError("unknown lineage input type")
            followers[edge["type"], edge["id"]].add(d["id"])
    queue = deque(("atom", i) for i in initial)
    visited = set()
    while queue:
        source = queue.popleft()
        for dependent in followers[source]:
            if dependent not in visited:
                visited.add(dependent)
                queue.append(("derivative", dependent))
    hashes = {a["content_hash"] for a in initial.values() if a.get("content_hash")}
    hashes.update(e["edition_version"] for e in matching if e.get("edition_version"))
    hashes.update(index[k]["content_hash"] for k in visited if index[k].get("content_hash"))
    return {"mode": "plan_only", "source": collection, "item": item, "editions": affected_editions,
            "atoms": sorted(initial), "derivatives": sorted(visited), "block_hashes": sorted(hashes),
            "downstream_reviews": sorted({index[k]["kind"] for k in visited})}
