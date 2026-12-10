"""Offline candidate classification. No result grants activation or delivery."""
import re
from datetime import date
from urllib.parse import urlsplit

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
# ISO 3166-1 alpha-2 codes used in the catalogue (section 6.3).
COUNTRY_CODES = frozenset("""
AD AE AF AG AI AL AM AO AQ AR AS AT AU AW AX AZ BA BB BD BE BF BG BH BI BJ BL BM BN BO BQ
BR BS BT BV BW BY BZ CA CC CD CF CG CH CI CK CL CM CN CO CR CU CV CW CX CY CZ DE DJ DK DM
DO DZ EC EE EG EH ER ES ET FI FJ FK FM FO FR GA GB GD GE GF GG GH GI GL GM GN GP GQ GR GS
GT GU GW GY HK HM HN HR HT HU ID IE IL IM IN IO IQ IR IS IT JE JM JO JP KE KG KH KI KM KN
KP KR KW KY KZ LA LB LC LI LK LR LS LT LU LV LY MA MC MD ME MF MG MH MK ML MM MN MO MP MQ
MR MS MT MU MV MW MX MY MZ NA NC NE NF NG NI NL NO NP NR NU NZ OM PA PE PF PG PH PK PL PM
PN PR PS PT PW PY QA RE RO RS RU RW SA SB SC SD SE SG SH SI SJ SK SL SM SN SO SR SS ST SV
SX SY SZ TC TD TF TG TH TJ TK TL TM TN TO TR TT TV TW TZ UA UG UM US UY UZ VA VC VE VG VI
VN VU WF WS YE YT ZA ZM ZW
""".split())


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
    storefront = storefront.strip().upper() if isinstance(storefront, str) else None
    if storefront not in COUNTRY_CODES:
        return not blocks
    return storefront not in blocks


def apply_extension_evidence(source, decision, checks):
    """Apply item/row-specific FR/RU determinations without relaxing another explicit block."""
    if decision["state"] != "PUBLIC_DOMAIN":
        raise ValueError("territorial extension evidence requires a strict-date PD candidate")
    blocks = set(decision["storefront_blocks"])
    recorded = []
    for territory, check in sorted(checks.items()):
        if territory not in ("FR", "RU") or check["decision"] not in ("clear", "block"):
            raise ValueError("unsupported wartime-extension determination")
        if check["row_sha256"] != source.fingerprint:
            raise ValueError("stale territorial evidence")
        evidence = urlsplit(check["evidence_url"])
        if evidence.scheme not in ("http", "https") or not evidence.hostname:
            raise ValueError("territorial evidence needs a source URL")
        date.fromisoformat(check["checked_on"])
        if check["decision"] == "clear" and territory not in source.data["storefront_blocks"]:
            blocks.discard(territory)
        recorded.append(dict(check, storefront=territory))
    return dict(decision, storefront_blocks=sorted(blocks), extension_evidence=recorded)
