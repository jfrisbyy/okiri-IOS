"""Readers for the named source editions, using only the Python standard library."""
from collections import Counter, defaultdict
import csv
import io
import json
from pathlib import Path
import re
import shutil
import subprocess
import sys
import unicodedata
from zipfile import ZipFile

DEP_POS = {"ADP":"ADP","CCONJ":"CONJ","SCONJ":"CONJ","PROPN":"NOUN","PART":"X",
           "DET":"DET","AUX":"AUX","ADJ":"ADJ","NOUN":"NOUN","VERB":"VERB",
           "INTJ":"INTJ","ADV":"ADV","PRON":"PRON","NUM":"NUM","X":"X"}

def key(value, code):
    if code == "tr":
        value = value.replace("I", "ı").replace("İ", "i")
    return unicodedata.normalize("NFC", value.strip().lower())

def word(value):
    return (any(c.isalpha() for c in value)
            and all(unicodedata.category(c)[0] in "LM" or c in "-'’‐·" for c in value))

def annotated(inputs, code):
    for name, path in sorted(inputs.items()):
        if not re.fullmatch("morph[0-9]+", name):
            continue
        with path.open(encoding="utf-8-sig") as f:
            for n, line in enumerate(f, 1):
                if not line.strip() or line.startswith("#"):
                    continue
                columns = line.rstrip("\r\n").split("\t")
                if len(columns) != 10:
                    raise ValueError(f"{name}:{n}: expected ten CoNLL-U columns")
                if not columns[0].isdigit():  # ranges and empty nodes are not extra word tokens
                    continue
                form, lemma = [key(v, code) for v in columns[1:3]]
                pos = DEP_POS.get(columns[3])
                if pos and word(form) and word(lemma):
                    yield form, lemma, pos, 1

def frequencies(path):
    with path.open(encoding="utf-8-sig") as f:
        for no, line in enumerate(f, 1):
            if not line.strip():
                continue
            fields = line.rstrip().rsplit(None, 1)
            if len(fields) != 2 or not fields[1].isascii() or not fields[1].isdigit():
                raise ValueError(f"frequency line {no} has no unsigned count")
            count = int(fields[1])
            if count:
                yield fields[0], count

def join(inputs, manifest, stats, source_rows):
    lookup = defaultdict(Counter)
    for form, lemma, pos, n in annotated(inputs, manifest["language"]):
        lookup[form][(lemma, pos)] += n
    source_mass, unmatched, matched_types = 0, 0, 0
    for raw, count in source_rows:
        form = key(raw, manifest["language"])
        source_mass += count
        entries = lookup.get(form)
        if not entries:
            unmatched += count
            continue
        matched_types += 1
        denominator = sum(entries.values())
        for (lemma, pos), weight in entries.items():
            yield form, lemma, pos, count * weight / denominator
    stats.update(source_token_mass=source_mass, unmatched_weight=unmatched,
                 primary_rows_with_mapping=matched_types, observed_morphology_forms=len(lookup))

def observed(inputs, manifest, stats):
    yield from join(inputs, manifest, stats, frequencies(inputs["frequencies"]))

def conllu(inputs, manifest, stats):
    yield from annotated(inputs, manifest["language"])

def open_zip_text(path, member):
    archive = ZipFile(path)
    try:
        binary = archive.open(member)
    except BaseException:
        archive.close()
        raise
    # Owned by a context manager below, so the ZipFile is released with the text stream.
    return archive, io.TextIOWrapper(binary, encoding="utf-8-sig", newline="")

def french(inputs, manifest, stage, repo):
    archive = inputs["lexique"]
    with ZipFile(archive) as z:
        for name, dest in [("Lexique 415/Lexique4.15.txt","lexique.tsv"),
                           ("Lexique 415/CC.BY.SA.txt","source-license.txt")]:
            with z.open(name) as src, (archive.parent / dest).open("wb") as output:
                shutil.copyfileobj(src, output)
    proc = [sys.executable, "-I", str(repo / "ios/tools/build_frequency_resource.py"),
            "--language", "fr", "--source", "Lexique 4.15", "--lexique", str(archive.parent / "lexique.tsv"),
            "--licence", str(archive.parent / "source-license.txt"), "--flags-dir", str(repo / "ios/tools/frequency-flags"),
            "--syllables-column", "SyllNb", "--out", str(stage)]
    subprocess.run(proc, check=True)
    with (stage / "PROVENANCE.json").open(encoding="utf-8") as f:
        original = json.load(f)
    with (stage / "lemmas.tsv").open(encoding="utf-8") as f:
        top = sorted((int(x["rank"]),x["lemma"]) for x in csv.DictReader(f,delimiter="\t") if x["rank"])[:20]
    return {**original, "top20":[lemma for _,lemma in top], "legacy_provenance":original}
