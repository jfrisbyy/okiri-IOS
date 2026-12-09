"""Offline candidate classification. No result grants activation or delivery."""
import re

OPEN_SOURCES = {"african_storybook", "global_storybooks"}
# Match the exact declared rights basis for a known catalogue export. A changed
# declaration goes back through review, even when the bibliographic dates are old.
PD_DECLARATIONS = {
    "aozora_bunko": "Public domain in Japan (Aozora 作品著作権フラグ: なし); Aozora transcription free to reuse",
    "dbnl_pd": "Public domain; DBNL PD collection reusable 'voor elk doel'",
    "kalliope": "Public domain text (Kalliope transcription)",
    "kb_adl": "Public Domain Mark 1.0 (KB LOAR dataset)",
    "project_gutenberg": "PD-US (Gutenberg)",
    "standard_ebooks": "PD-US text; Standard Ebooks' own work CC0",
}
# Explicitly covered storefronts. Others receive the most restrictive answer (spec §6.3).
REVIEWED_STOREFRONTS = frozenset("US ES MX FR RU JP CA DE AT DK NL PL GB AU NZ BR IT".split())


def assess(row, year=2026):
    if year < 2026:
        raise ValueError("the source snapshot and rights policy start in 2026")
    licence = row["licence"].strip()
    blocks = set(row["storefront_blocks"])
    def outcome(state, reason, rule=None):
        return {"state": state, "reason": reason, "rule": rule,
                "storefront_blocks": sorted(blocks), "activation": "catalogue_only"}
    if row["tier"] == "X" or re.search(r"\b(?:NC|ND|noncommercial|no derivatives)\b", licence, re.I):
        return outcome("BLOCKED", "source_or_licence_restricted")
    if row["tier"] not in ("A", "B"):
        return outcome("UNKNOWN", "permission_evidence_required")
    if row["collection"] in OPEN_SOURCES:
        label = re.fullmatch(r"CC (BY(?:-SA)?) (3\.0|4\.0)|CC0 1\.0", licence)
        if not label:
            return outcome("UNKNOWN", "per_item_licence_or_version_missing")
        return outcome("OPEN_LICENSED", "catalogued_item_licence", licence)
    if not licence:
        return outcome("UNKNOWN", "licence_missing")
    if row["collection"] not in PD_DECLARATIONS:
        reasons = {"librivox": "underlying_text_translation_and_audio_evidence",
                   "hindawi": "per_item_colophon_required", "wolne_lektury": "edition_and_underlying_text_evidence"}
        return outcome("UNKNOWN", reasons.get(row["collection"], "unreviewed_source"))
    if licence != PD_DECLARATIONS[row["collection"]]:
        return outcome("UNKNOWN", "unrecognized_edition_licence")
    creators = row["creators"]
    deaths = [c["died"] for c in creators]
    publication = row["first_published"]
    if publication is not None and publication > year - 96:
        if row["collection"] == "kb_adl":
            return outcome("UNKNOWN", "edition_year_above_cutoff_first_publication_unknown")
        return outcome("BLOCKED", "first_publication_after_cutoff")
    if any(d is not None and d > year - 71 for d in deaths):
        return outcome("BLOCKED", "creator_death_after_cutoff")
    if not creators or None in deaths:
        return outcome("UNKNOWN", "creator_death_missing")
    if publication is None:
        return outcome("UNKNOWN", "first_publication_missing")
    # Neither an inherited strict_pd_pass flag nor a death-based publication inference suffices.
    if row.get("strict_pd_pass") is False:
        return outcome("UNKNOWN", "inconsistent_source_evidence")
    for d in deaths:
        if d > year - 81:
            blocks.add("ES")
        if d > year - 101:
            blocks.add("MX")
    # The catalogue does not include the curated wartime extension determinations.
    blocks.update(("FR", "RU"))
    return outcome("PUBLIC_DOMAIN", "catalogued_strict_dates", "strict_pd")


def available_in(decision, storefront):
    """Territorial eligibility of the candidate only; use-specific release review is separate."""
    if decision["state"] not in ("PUBLIC_DOMAIN", "OPEN_LICENSED"):
        return False
    blocks = decision["storefront_blocks"]
    if storefront not in REVIEWED_STOREFRONTS:
        return not blocks
    return storefront not in blocks
