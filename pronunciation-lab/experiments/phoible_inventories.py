"""Extract PHOIBLE inventories for Okiri's languages into data/phoible_inventories.json.

Source: PHOIBLE 2.0 CLDF release (github.com/cldf-datasets/phoible, cldf/values.csv,
languages.csv, inventories.csv), licence CC BY 4.0 per its metadata. Cite: Moran, Steven &
McCloy, Daniel (eds.) 2019. PHOIBLE 2.0. Jena: MPI for the Science of Human History.
doi:10.5281/zenodo.2626687.
Usage: python3 experiments/phoible_inventories.py CLDF_DIR > data/phoible_inventories.json
"""
import csv
import json
import os
import sys

d = sys.argv[1]
# app code -> (ISO 639-3, chosen inventory id, reason)
CHOICE = {
    "sw": ("swh", "145", "Polomé 1967; only Swahili inventory with both e and o. Aspirates are dialectal, not taught."),
    "yo": ("yor", "848", "Includes the three level tones and oral/nasal vowels."),
    "ln": ("lin", "768", "Only Lingala inventory: 7 vowels (e/ɛ, o/ɔ). Tones (H, L) are not listed; added by Okiri."),
    "fr": ("fra", "2269", "Fougeron 1993, standard metropolitan French."),
    "ig": ("ibo", "2192", "Ikekeonwu 1991; includes H, L and downstep."),
    "ha": ("hau", "2188", "Schuh 1993; includes tones and ejectives/implosives."),
    "vi": ("vie", "2233", "Kirby 2011, Hanoi; includes six tones as contours."),
    "ht": ("hat", None, "Not in PHOIBLE's CLDF release at time of extraction."),
}
langs = {r["ID"]: r for r in csv.DictReader(open(os.path.join(d, "languages.csv")))}
invs = {r["ID"]: r for r in csv.DictReader(open(os.path.join(d, "inventories.csv")))}
by_inv = {}
for r in csv.DictReader(open(os.path.join(d, "values.csv"))):
    by_inv.setdefault(r["Inventory_ID"], []).append(r)
out = {"_source": "PHOIBLE 2.0 (CLDF), CC BY 4.0, Moran & McCloy 2019, doi:10.5281/zenodo.2626687",
       "_note": "Starting point only. The teaching list per language is authored in sound_drills.json "
                "and must be checked by a native speaker.", "languages": {}}
for code, (iso, inv_id, reason) in CHOICE.items():
    alts = sorted({r["Inventory_ID"] for rs in by_inv.values() for r in rs[:1]
                   if langs.get(r["Language_ID"], {}).get("ISO639P3code") == iso})
    entry = {"iso639_3": iso, "inventory_id": inv_id, "why": reason, "other_inventories": [a for a in alts if a != inv_id]}
    if inv_id:
        rs = by_inv[inv_id]
        entry["source"] = invs[inv_id]["Source"]
        entry["phonemes"] = [r["Value"] for r in rs]
        entry["allophones"] = {r["Value"]: r["Allophones"] for r in rs if r["Allophones"] and r["Allophones"] != r["Value"]}
        tone_chars = set("˥˦˧˨˩↓")
        entry["tones"] = [p for p in entry["phonemes"] if set(p) & tone_chars]
    out["languages"][code] = entry
json.dump(out, sys.stdout, ensure_ascii=False, indent=1)
