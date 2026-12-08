"""Duplicate gate: the same clip, or the same taught phrase, within N days on the same
language and format (checks.duplicates.scope).

Fingerprints of items that passed are kept in the store (checks/fingerprints). Items of the
same group (an idea's variants, its carousel and pin: one teaching moment, many uses) never
count as duplicates of each other.
"""
import datetime as dt

from checks.common import iso, parse_time
from checks.gates.base import finish
from checks.item import clip_ranges, phrase_keys

COLLECTION = "checks/fingerprints"


def fingerprint(item, now):
    return {"id": item["id"], "lang": item["lang"], "format": item["format"], "type": item["type"],
            "group": item.get("group") or item["id"], "ts": iso(now),
            "clips": [[u, round(a, 2), round(b, 2)] for u, a, b in clip_ranges(item)],
            "phrases": phrase_keys(item)}


def run(ctx):
    dc = ctx.cfg["duplicates"]
    me = fingerprint(ctx.item, ctx.now)
    horizon = ctx.now - dt.timedelta(days=max(dc["clip_days"], dc["phrase_days"]))
    reasons, hits = [], []
    for fp in ctx.store.read(COLLECTION, since=horizon):
        if fp["id"] == me["id"] or fp.get("group") == me["group"]:
            continue
        if any(fp.get(k) != me.get(k) for k in dc["scope"]):
            continue
        age = (ctx.now - parse_time(fp["ts"])).total_seconds() / 86400
        if age <= dc["clip_days"]:
            for u, a, b in me["clips"]:
                for u2, a2, b2 in fp.get("clips", []):
                    if u == u2 and min(b, b2) - max(a, a2) >= dc["min_overlap_s"]:
                        reasons.append(f"same clip as {fp['id']} {age:.0f} days ago ({u} {max(a, a2):.0f}-{min(b, b2):.0f}s)")
                        hits.append(fp["id"])
                        break
        if age <= dc["phrase_days"]:
            shared = sorted(set(me["phrases"]) & set(fp.get("phrases", [])))
            if shared:
                reasons.append(f"same phrase as {fp['id']} {age:.0f} days ago: {', '.join(shared)}")
                hits.append(fp["id"])
    return finish("duplicates", list(dict.fromkeys(reasons)), duplicates=sorted(set(hits)),
                  phrases=me["phrases"], clips=len(me["clips"]))


def record(store, item, now):
    store.append(COLLECTION, fingerprint(item, now))
