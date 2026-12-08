"""Rights gate: a rights tier per source, the item's tier (the riskiest source) and the
promotable flag.

Tiers (same names as ideas.rights): original < licensed < clip_commentary < copyrighted_music.
  original           our narration, our or generated visuals (no real people), cleared sound
  licensed           CC0 / CC BY / CC BY-SA / public domain with credit; commercial-library music
  clip_commentary    third-party footage or photos used for teaching and commentary, credited
  copyrighted_music  a commercial song is audible
A source that is none of these (no URL, not generated, no licence) fails the gate, and so
does any third-party source without a credit. Promotable = a promotable tier AND a type that
is not in never_promotable_types (music, news, dubs and sports are organic only:
docs/social-verification-and-promotion.md).
"""
from checks.gates.base import finish
from checks.item import sources


def source_tier(src, rc):
    lic = f" {str(src.get('license', '')).lower()} "
    what = str(src.get("what", "")).lower()
    if src.get("music"):
        if any(c in lic for c in rc["commercial_licenses"]) or src.get("music_library") == "commercial":
            return "licensed", None
        return "copyrighted_music", None
    if src.get("generator_job") or src.get("generated") or what.startswith("generated") or src.get("own"):
        return "original", None
    if lic.strip():
        if any(m in lic for m in rc["noncommercial_markers"]):
            return "clip_commentary", None
        if any(c in lic for c in rc["commercial_licenses"]):
            return "licensed", None if src.get("credit") or src.get("author") else "licensed source without credit"
        return "clip_commentary", None if src.get("credit") else "third-party source without credit"
    if src.get("url"):
        return "clip_commentary", None if src.get("credit") else "third-party source without credit"
    return None, "source with no URL, licence or generator record"


def run(ctx):
    rc = ctx.cfg["rights"]
    order = rc["tiers"]
    item = ctx.item
    reasons, per = [], []
    for src in sources(item):
        tier, problem = source_tier(src, rc)
        per.append({"id": src.get("id"), "tier": tier})
        if problem:
            reasons.append(f"{src.get('id', '?')}: {problem}")
    tiers = [p["tier"] for p in per if p["tier"]]
    parent_type = (item.get("deck_data") or {}).get("parent_type") or item.get("parent_type")
    types = {item["type"], parent_type} - {None}
    if types & set(rc["music_types"]):
        tiers.append("copyrighted_music")
    tier = max(tiers, key=order.index) if tiers else "original"
    if not per and item["format"] == "video" and not item.get("parent"):
        reasons.append("no sources recorded")
    blockers = sorted(types & set(rc["never_promotable_types"]))
    promotable = tier in rc["promotable_tiers"] and not blockers and not reasons
    why = [] if promotable else ([f"tier {tier}"] if tier not in rc["promotable_tiers"] else []) + [f"type {t} is organic only" for t in blockers]
    return finish("rights", reasons, rights_tier=tier, promotable=promotable, not_promotable_because=why, sources=per)
