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

def join(inputs, manifest, stats, source_rows, morphology=None):
    if morphology is None:
        morphology = annotated(inputs, manifest["language"])
    lookup = defaultdict(Counter)
    for form, lemma, pos, n in morphology:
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
            "--syllables-column", "SyllNb", "--built-at", "2026-12-09T00:00:00Z", "--out", str(stage)]
    subprocess.run(proc, check=True)
    with (stage / "PROVENANCE.json").open(encoding="utf-8") as f:
        original = json.load(f)
    with (stage / "lemmas.tsv").open(encoding="utf-8") as f:
        top = []
        scripts = Counter()
        mixed = 0
        for entry in csv.DictReader(f, delimiter="\t"):
            lemma = entry["lemma"]
            names = {unicodedata.name(c, "UNKNOWN").split()[0] for c in lemma if c.isalpha()}
            mixed += bool(names - {"LATIN"})
            scripts["+".join(sorted(names)) or "NONE"] += 1
            if entry["rank"]:
                top.append((int(entry["rank"]), lemma))
    return {**original, "top20":[lemma for _,lemma in sorted(top)[:20]],
            "script_histogram":dict(sorted(scripts.items())), "wrong_script_lemmas":mixed,
            "built_at_semantics":"Fixed reproducibility timestamp for the legacy builder.",
            "legacy_provenance":original}

def czech(inputs, manifest, stats):
    archive, text = open_zip_text(inputs["statistics"], "syn2015_lemma_utf8.tsv")
    mass = 0
    with archive, text:
        for row in csv.reader(text, delimiter="\t", quoting=csv.QUOTE_NONE):
            if len(row) < 7:
                raise ValueError("unexpected SYN2015 frequency columns")
            # CNC column three counts observed corpus tokens. The fourth is recalculated
            # for three equally weighted genres in a hypothetical 100M-token corpus.
            count = int(row[2])
            mass += count
            if count and word(row[1]):
                yield row[1], row[1], "X", count
    stats.update(source_token_mass=mass, form_scope="CNC citation forms only. Inflected readings require a separate licensed lookup.")

def swedish(inputs, manifest, stats):
    archive, text = open_zip_text(inputs["statistics"], "stats_twitter.csv")
    tags = {"NN":"NOUN","JJ":"ADJ","AB":"ADV","VB":"VERB","PN":"PRON","DT":"DET",
            "IE":"X","KN":"CONJ","SN":"CONJ","PP":"ADP","IN":"INTJ","RG":"NUM",
            "RO":"NUM","HD":"DET","HA":"ADV","HP":"PRON","HS":"PRON","PS":"PRON",
            "PC":"ADJ","PL":"X","UO":"X"}
    primary = 0
    with archive, text:
        rows = csv.DictReader(text, delimiter="\t", quoting=csv.QUOTE_NONE)
        if rows.fieldnames != ["token","POS","lemma","SALDO sense","lemgram","compound","count"]:
            raise ValueError("unknown Språkbanken statistics layout")
        for row in rows:
            count = int(row["count"])
            form, pos = row["token"], row["POS"].split(".",1)[0]
            if pos not in tags or not word(form):
                continue
            primary += count
            candidates = [x for x in row["lemgram"].strip("|").split("|") if x]
            if candidates:
                stem = candidates[0].split("..", 1)[0]
                if stem == "mången" and form.lower() == "många":
                    stem = "många"
                if word(stem):
                    yield form, stem, tags[pos], count
    stats.update(source_token_mass=primary, denominator="Alphabetic tagged words, excluding proper nouns and punctuation. Unlemmatized entries are included in this denominator.")

def tokens(string):
    current = []
    for char in unicodedata.normalize("NFC", string):
        if unicodedata.category(char)[0] in "LM" or char in "'’":
            current.append(char)
        elif current:
            yield "".join(current).strip("'’")
            current = []
    if current:
        yield "".join(current).strip("'’")

def fleurs_words(inputs, manifest, stats):
    seen = set()
    freq = Counter()
    for name in ("fleurs_train", "fleurs_dev", "fleurs_test"):
        with inputs[name].open(encoding="utf-8-sig", newline="") as f:
            for row in csv.reader(f, delimiter="\t", quoting=csv.QUOTE_NONE):
                if len(row) != 7:
                    raise ValueError("unexpected FLEURS row")
                sentence = unicodedata.normalize("NFC", row[2] if manifest["language"] == "kea" else row[3]).strip()
                identity = row[0] if manifest["language"] == "kea" else sentence
                if identity not in seen:
                    seen.add(identity)
                    freq.update(t for t in tokens(sentence) if t)
    stats["unique_sentences"] = len(seen)
    return freq.items()

def fleurs(inputs, manifest, stats):
    yield from join(inputs, manifest, stats, fleurs_words(inputs, manifest, stats))

class CBPack:
    """The array, map, string and small integer primitives used by cBpack v1."""
    def __init__(self, stream):
        self.stream = stream

    def read(self, size):
        buf = self.stream.read(size)
        if len(buf) != size:
            raise ValueError("truncated cBpack")
        return buf

    def size(self, marker, base, limit, length_markers):
        if base <= marker < limit:
            return marker - base
        if marker not in length_markers:
            raise ValueError(f"unsupported cBpack marker {marker:#x}")
        return int.from_bytes(self.read(length_markers[marker]), "big")

    def array(self):
        return self.size(self.read(1)[0], 0x90, 0xa0, {0xdc:2, 0xdd:4})

    def string(self):
        length = self.size(self.read(1)[0], 0xa0, 0xc0, {0xd9:1, 0xda:2, 0xdb:4})
        return self.read(length).decode("utf-8")

    def frequencies(self):
        n = self.array()
        if self.read(1) != b"\x82":
            raise ValueError("unexpected cBpack header")
        header = {}
        for _ in range(2):
            name = self.string()
            if name not in {"format","version"}:
                raise ValueError("unknown cBpack header field")
            header[name] = self.string() if name == "format" else self.read(1)[0]
        if header != {"format":"cB","version":1}:
            raise ValueError("incompatible cBpack header")
        for i in range(n - 1):
            weight = 10 ** (-i/100)
            for _ in range(self.array()):
                yield self.string(), weight
        if self.stream.read(1):
            raise ValueError("trailing cBpack bytes")

def wordfreq(inputs, manifest, stats):
    import gzip
    with gzip.open(inputs["wordfreq"], "rb") as stream:
        freq = CBPack(stream).frequencies()
        if manifest["language"] != "zh":
            yield from join(inputs, manifest, stats, freq)
            return
        mass = 0.0
        for form, weight in freq:
            mass += weight
            if word(form) and all('CJK UNIFIED IDEOGRAPH' in unicodedata.name(c, '') or 'CJK COMPATIBILITY IDEOGRAPH' in unicodedata.name(c,'') for c in form):
                yield form, form, "X", weight
        stats["source_token_mass"] = mass

WIKI_POS = {"noun":"NOUN", "verb":"VERB", "adj":"ADJ", "adv":"ADV", "det":"DET",
            "article":"DET", "pron":"PRON","prep":"ADP","postp":"ADP","conj":"CONJ",
            "num":"NUM","intj":"INTJ","particle":"X"}

def dictionary_forms(inputs, manifest):
    # Only copy lexical keys for matching. Examples, citations, translations, audio and images
    # are irrelevant to this build and are never written to the results.
    allowed = {manifest["language"]}
    if manifest["language"] == "tw":
        allowed.add("ak")  # plan's WAXAL Akan primary; report the broad variety explicitly
    pairs = defaultdict(set)
    with inputs["dictionary"].open(encoding="utf-8") as f:
        for line in f:
            entry = json.loads(line)
            if entry.get("lang_code") not in allowed:
                continue
            raw_word = entry.get("word","")
            pos = WIKI_POS.get(entry.get("pos"))
            if not word(raw_word) or not pos:
                continue
            form = key(raw_word, manifest["language"])
            senses = entry.get("senses") or []
            lemma_sense = any("form-of" not in sense.get("tags",()) and not sense.get("form_of")
                             and not sense.get("alt_of") and "alt-of" not in sense.get("tags",())
                             for sense in senses)
            for sense in senses:
                for base in sense.get("form_of",[]):
                    lemma = key(base.get("word",""), manifest["language"])
                    if word(lemma):
                        pairs[form].add((lemma,pos))
            if not lemma_sense:
                continue
            pairs[form].add((form,pos))
            for variant in entry.get("forms",[]):
                surface = key(variant.get("form",""), manifest["language"])
                if (word(surface) and not set(variant.get("tags",())).intersection(
                        {"table-tags","class","romanization","transliteration","error-unknown-tag","template-generated"})):
                    pairs[surface].add((form,pos))
    return pairs

def apply_dictionary(inputs, manifest, stats, rows):
    readings = dictionary_forms(inputs, manifest)
    total = assigned = 0.0
    for spelling, count in rows:
        total += count
        form = key(spelling, manifest["language"])
        candidates = readings.get(form)
        if not candidates:
            continue
        lemmas = {l for l,_ in candidates}
        if len(lemmas) != 1:
            continue  # No observed usage shares; never divide frequencies by a guess.
        lemma = next(iter(lemmas))
        pos = next(iter(candidates))[1] if len(candidates)==1 else "X"
        assigned += count
        yield form,lemma,pos,count
    stats.update(source_token_mass=total, unmatched_or_ambiguous_weight=total-assigned,
                 dictionary_surfaces=len(readings))

def wiki_words(path):
    import bz2
    import xml.etree.ElementTree as ET
    freq = Counter()
    with bz2.open(path, "rb") as f:
        for _, element in ET.iterparse(f, events=("end",)):
            if not element.tag.endswith("}page"):
                continue
            if element.findtext("{*}ns") == "0" and element.find("{*}redirect") is None:
                text = element.findtext("{*}revision/{*}text") or ""
                text = re.sub(r"<!--.*?-->|<ref\b[^>]*>.*?</ref\s*>|<ref\b[^>]*/>", " ", text, flags=re.S | re.I)
                text = re.sub(r"\{\|.*?\|\}", " ", text, flags=re.S)
                while True:
                    new, n = re.subn(r"\{\{[^{}]*\}\}", " ", text)
                    text = new
                    if not n: break
                text = re.sub(r"\[\[[^\[\]:]*:[^\[\]]*\]\]", " ", text)
                text = re.sub(r"\[\[([^|\[\]]*\|)?([^\[\]]*)\]\]", r" \2 ", text)
                text = re.sub(r"https?://\S+|<[^>]*>|&[a-zA-Z]+;", " ", text)
                freq.update(w.lower() for w in tokens(text) if w)
            element.clear()
    return freq.items()

def dictionary(inputs, manifest, stats):
    fmt = manifest["primary_format"]
    if fmt == "frequencywords":
        rows = frequencies(inputs["frequencies"])
    elif fmt == "wordfreq":
        import gzip
        with gzip.open(inputs["wordfreq"],"rb") as stream:
            yield from apply_dictionary(inputs, manifest, stats, CBPack(stream).frequencies())
        return
    elif fmt == "fleurs":
        rows = fleurs_words(inputs, manifest, stats)
    elif fmt == "wiki":
        rows = wiki_words(inputs["dump"])
    elif fmt == "voa":
        from voa import paragraphs
        freq = Counter()
        for article in manifest["articles"]:
            html = inputs[article["id"]].read_text(encoding="utf-8")
            for paragraph in paragraphs(html, article["authors"], article["credit"]):
                freq.update(w for w in tokens(paragraph) if w)
        rows = freq.items()
    elif fmt == "transcripts":
        freq = Counter()
        for name,p in inputs.items():
            if name.startswith("transcript_"):
                with p.open(encoding="utf-8") as f:
                    for line in f:
                        row = json.loads(line)
                        freq.update(w for w in tokens(row[1]) if w)
        rows = freq.items()
    else:
        raise ValueError("unknown dictionary primary format")
    yield from apply_dictionary(inputs, manifest, stats, rows)

def masc(inputs, manifest, stats):
    """Consume only exact MASC segments with a reviewed Egyptian decision and analysis."""
    from hashlib import sha256
    if "egyptian_readings" not in inputs:
        raise ValueError("missing Egyptian dialect decisions and token analyses")
    approved = defaultdict(list)
    with inputs["egyptian_readings"].open(encoding="utf-8",newline="") as f:
        for row in csv.DictReader(f,delimiter="\t"):
            if row["track"] == "egyptian":
                identity = row["video_id"],row["start"],row["end"],row["transcript_sha256"]
                approved[identity].append((row["form"],row["lemma"],row["pos"],int(row["count"])))
    used = set()
    for name,path in sorted(inputs.items()):
        if not name.startswith("transcript_"):
            continue
        with path.open(encoding="utf-8-sig",newline="") as f:
            for row in csv.DictReader(f):
                identity = row["video_id"],row["start"],row["end"],sha256(row["text"].encode()).hexdigest()
                if identity in approved and identity not in used:
                    used.add(identity)
                    yield from approved[identity]
    if used != set(approved):
        raise ValueError("approved MASC segment missing or transcript changed")
    stats["admitted_segments"] = len(used)
