#!/usr/bin/env python3
"""Build one provenance-checked, server-side Okiri lexicon in a fresh directory."""
import argparse
from bisect import bisect_left
from collections import Counter, defaultdict
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import re
import shutil
import sys
import tempfile
import unicodedata
from urllib.request import urlopen

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
LANGUAGES = HERE / "languages"
EDGES = [500, 1000, 2000, 3000, 5000, 8000, 12000]
CUTOFFS = [100, 500, 1000, 2000, 5000]
POS = set("NOUN ADJ VERB AUX DET PRON ADP ADV CONJ NUM INTJ X".split())
# Licences supported by the release manifest. Every input also needs its own grant.
LICENCES = {"CC0-1.0", "CC-BY-3.0-PL", "CC-BY-4.0", "CC-BY-SA-2.0", "CC-BY-SA-4.0", "ODbL-1.0", "public-domain"}
LEMMA_HEADER = "lemma\tpos\trank\tbook_rank\tflags\tsyllables\n"
FORM_HEADER = "form\tlemma\tshare\tpos\tsyllables\n"

def read_adapter(path):
    spec = importlib.util.spec_from_file_location("target_adapter", path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module

def normalize(text, language):
    if language == "tr":
        text = text.replace("I", "ı").replace("İ", "i")
    value = unicodedata.normalize("NFC", text.lower().strip())
    if not value or any(unicodedata.category(c) in {"Cc", "Cs"} for c in value):
        raise ValueError("empty or control character in lexical field")
    return value

def in_target_script(text, language):
    # Count in the target writing system. A foreign spelling can still be a valid
    # loan, but a decision to teach a particular romanization belongs to the pack.
    scripts = {"am": ("ETHIOPIC",), "el": ("GREEK",), "ru": ("CYRILLIC",),
               "hi": ("DEVANAGARI",), "ar": ("ARABIC",),
               "ko": ("HANGUL", "CJK"), "zh": ("CJK",),
               "ja": ("CJK", "HIRAGANA", "KATAKANA", "IDEOGRAPHIC")}
    allowed = scripts.get(language, ("LATIN",))
    letters = [c for c in text if c.isalpha() and c not in {"ʼ","ʻ"}]
    return bool(letters) and all(unicodedata.name(c, "").startswith(allowed) for c in letters)

def band(rank, edges):
    return 1 + bisect_left(edges, rank)

def validate(m, code):
    if m["language"] != code:
        raise ValueError("manifest target mismatch")
    if m["status"] != "ready":
        raise ValueError(f"{code}: {m['status']}: {m['reason']}")
    edges = m.get("band_edges", EDGES)
    if (not isinstance(edges, list) or not 1 <= len(edges) <= 7
            or any(type(x) != int or x <= 0 for x in edges) or sorted(set(edges)) != edges):
        raise ValueError("expected one to seven increasing positive rank edges")
    ids = set()
    for resource in m["resources"]:
        key = resource["id"]
        if not re.fullmatch(r"[a-z0-9_]+", key) or key in ids:
            raise ValueError("duplicate or invalid resource id")
        ids.add(key)
        if not re.fullmatch(r"[a-f0-9]{64}", resource["sha256"]):
            raise ValueError(f"missing or invalid SHA-256 for {key}")
        if not resource["url"].startswith("https://"):
            raise ValueError("source URL must be HTTPS")
    if not m["grants"]:
        raise ValueError("no edition-specific grant")
    licensed = set()
    for grant in m["grants"]:
        if (grant["license"] not in LICENCES or not grant["quote"].strip()
                or not grant["attribution"].strip() or not grant["url"].startswith("https://")
                or grant["terms_resource"] not in ids or not grant["covers"]):
            raise ValueError("incomplete or unsupported source grant")
        if grant["license"] in {"ODbL-1.0", "CC-BY-SA-2.0", "CC-BY-SA-4.0"} and not grant.get("obligations"):
            raise ValueError("share-alike notice missing")
        licensed.update(grant["covers"])
    data = {r["id"] for r in m["resources"] if r.get("kind") == "data"}
    if not data or licensed != data:
        raise ValueError("each data input needs a source grant")

def fetch(resource, dest, cache):
    key = resource["sha256"]
    cached = cache / key if cache else None
    if cached and cached.is_file():
        with cached.open("rb") as source, dest.open("wb") as output:
            shutil.copyfileobj(source, output)
    elif resource.get("projection") == "waxal_transcripts":
        from waxal import copy_split
        with dest.open("wb") as output:
            copy_split(resource, output)
    else:
        with urlopen(resource["url"], timeout=90) as source, dest.open("wb") as output:
            shutil.copyfileobj(source, output)
    with dest.open("rb") as saved:
        actual = hashlib.file_digest(saved, "sha256").hexdigest()
    if actual != key:
        raise ValueError(f"{resource['id']}: SHA-256 mismatch")

def save_json(path, value):
    path.write_text(json.dumps(value, ensure_ascii=False, indent=2, allow_nan=False) + "\n", encoding="utf-8")

def write_tables(m, inputs, out, adapter):
    from math import isfinite
    language = m["language"]
    stats = {}
    forms = defaultdict(Counter)
    weights = defaultdict(Counter)
    rejected_script_weight = 0
    for form, lemma, pos, count in adapter.parse(inputs, m, stats):
        form, lemma = normalize(form, language), normalize(lemma, language)
        if pos not in POS or not isfinite(count) or count <= 0:
            raise ValueError("invalid POS or weight in adapter")
        if not in_target_script(lemma, language):
            rejected_script_weight += count
            continue
        forms[(form, lemma)][pos] += count
        weights[lemma][pos] += count
    if not weights:
        raise ValueError("no source-attested lemma rows")
    def major(counter):
        return min(counter, key=lambda key: (-counter[key], key))
    mass = {lemma: sum(v.values()) for lemma, v in weights.items()}
    ranked = sorted(mass, key=lambda lemma: (-mass[lemma], lemma))
    edges = m.get("band_edges", EDGES)
    band_counts = Counter()
    with (out / "lemmas.tsv").open("w", encoding="utf-8", newline="") as f:
        f.write(LEMMA_HEADER)
        for rank, lemma in enumerate(ranked, 1):
            band_counts[band(rank, edges)] += 1
            f.write(f"{lemma}\t{major(weights[lemma])}\t{rank}\t\t\t\n")
    totals = Counter()
    for (form, lemma), counter in forms.items():
        totals[form] += sum(counter.values())
    with (out / "forms.tsv").open("w", encoding="utf-8", newline="") as f:
        f.write(FORM_HEADER)
        for form, lemma in sorted(forms):
            counter = forms[(form, lemma)]
            f.write(f"{form}\t{lemma}\t{sum(counter.values()) / totals[form]:.12g}\t{major(counter)}\t\n")
    covered = sum(mass.values())
    stats["excluded_lemma_script_weight"] = rejected_script_weight
    total = stats.get("source_token_mass", covered + rejected_script_weight)
    if not isfinite(total) or total <= 0 or covered > total + max(1e-7, total * 1e-9):
        raise ValueError("invalid source-token denominator")
    return {"counts":{"lemmas":len(ranked),"form_lemma_pairs":len(forms),"distinct_forms":len(totals)},
            "source_token_mass":total,"assigned_token_mass":covered,
            "coverage":{str(n):sum(mass[k] for k in ranked[:n]) / total for n in CUTOFFS},
            "band_edges":edges,"lemmas_per_band":dict(sorted(band_counts.items())),
            "script_histogram":dict(sorted(Counter(next((unicodedata.name(c, "UNKNOWN").split()[0]
                for c in l if c.isalpha()), "NONE") for l in ranked).items())),
            "top20":ranked[:20],"adapter_measurements":stats}

def build(code, out, cache=None, languages=LANGUAGES, companion=False):
    if not re.fullmatch(r"[a-z]{2,3}(-[A-Z]{2})?", code):
        raise ValueError("invalid target code")
    path = languages / code / ("companion.json" if companion else "manifest.json")
    m = json.loads(path.read_text(encoding="utf-8"))
    if companion != (m.get("edition_role", "primary") == "companion"):
        raise ValueError("manifest role must agree with requested primary or companion mode")
    validate(m, code)
    out = out.resolve()
    if out.is_relative_to(ROOT) or out.exists():
        raise ValueError("output must be a fresh path outside the repository")
    out.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(prefix="okiri-lex-sources-") as inputs_dir, \
         tempfile.TemporaryDirectory(dir=out.parent, prefix=".okiri-lex-build-") as stage_dir:
        inputs = {}
        for r in m["resources"]:
            # Reviewer-captured web evidence has its own digest and quotation; mutable
            # presentation HTML is not an input to the lexical transformation.
            if r["kind"] == "evidence":
                continue
            inputs[r["id"]] = Path(inputs_dir) / r["id"]
            fetch(r, inputs[r["id"]], cache)
        stage = Path(stage_dir) / "result"
        stage.mkdir()
        adapter = read_adapter(languages / code / "adapter.py") if code != "fr" else None
        if code == "fr":
            from formats import french
            measure = french(inputs, m, stage, ROOT)
        else:
            measure = write_tables(m, inputs, stage, adapter)
        notices = []
        for grant in m["grants"]:
            terms = inputs[grant["terms_resource"]].read_text(encoding="utf-8-sig")
            notices.extend([grant["attribution"], grant["url"], grant["quote"], grant.get("obligations", ""), terms])
        for r in m["resources"]:
            if r["kind"] == "notice":
                notices.append(inputs[r["id"]].read_text(encoding="utf-8-sig"))
        (stage / "LICENSE.txt").write_text("\n\n".join(notices) + "\n", encoding="utf-8")
        save_json(stage / "PROVENANCE.json", {**measure, "language":code, "version":m["version"],
                  "method":m["method"],"resources":m["resources"],"grants":m["grants"],
                  "edition_role":m.get("edition_role","primary")})
        os.rename(stage, out)
    return measure

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("code")
    parser.add_argument("--out", type=Path, required=True)
    parser.add_argument("--dry-run", action="store_true", help="build and check all files without a database (also the default)")
    parser.add_argument("--companion", action="store_true", help="explicitly build a registered internal reference edition")
    parser.add_argument("--source-cache", type=Path, help="optional directory containing previously downloaded inputs named by SHA-256")
    args = parser.parse_args()
    try:
        result = build(args.code, args.out, args.source_cache, companion=args.companion)
    except (OSError, ValueError, KeyError) as e:
        parser.exit(1, f"build_lexicon: {e}\n")
    print(json.dumps(result["counts"], sort_keys=True))

sys.path.insert(0, str(LANGUAGES))
if __name__ == "__main__":
    main()
