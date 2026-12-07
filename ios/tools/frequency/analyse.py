"""Frequency analysis for the Okiri vocabulary plan.

Run with python3 -I. Arguments:
  analyse.py LEXIQUE4_TSV LEXIQUE383_TSV FW_FULL_TXT FOUNDATION_JSON TAXONOMY_SWIFT MODELS_DIR OUT_DIR

All downloaded inputs are treated as untrusted data: parsed as TSV/text only.
"""
import csv, json, re, sys, os, collections, unicodedata

LEX4, LEX3, FW, FOUND, TAX, MODELS, OUT = sys.argv[1:8]
os.makedirs(OUT, exist_ok=True)

# ---------------------------------------------------------------- lemma table
# Lexique keeps elided clitics as their own lemma ("c'", "l'"). Merge them into the
# full lemma so "c'" counts as "ce". A mechanical normalisation, not new French.
ELIDED = {"c'": "ce", "l'": "le", "j'": "je", "d'": "de", "qu'": "que", "n'": "ne",
          "m'": "me", "t'": "te", "s'": "se", "jusqu'": "jusque", "lorsqu'": "lorsque",
          "puisqu'": "puisque", "quoiqu'": "quoique", "quelqu'": "quelque", "presqu'": "presque",
          # Lexique quirks: a feminine indefinite or an unaccented spelling kept as its own lemma
          "parce qu'": "parce que", "toute": "tout", "aucune": "aucun", "nulle": "nul", "ca": "ça"}
# Tokeniser artefacts in the subtitle list (single letters), dropped from ranking.
ARTEFACT = lambda l: len(l) == 1 and l not in ("y", "à")

def norm(s):
    s = s.replace("’", "'").replace("œ", "oe").replace("Œ", "oe").replace("æ", "ae")
    return unicodedata.normalize("NFC", s).strip().lower()

def read_tsv(path):
    with open(path, encoding="utf-8") as f:
        r = csv.reader(f, delimiter="\t", quoting=csv.QUOTE_NONE)
        hdr = next(r)
        for row in r:
            if len(row) >= len(hdr) - 3:
                yield hdr, row

lemfreq = collections.Counter()
lemcg = collections.defaultdict(collections.Counter)
forms = collections.defaultdict(list)   # form -> [(lemma, cgram, freq)]
total4 = 0.0
for hdr, row in read_tsv(LEX4):
    H = {h.split("_", 1)[1]: i for i, h in enumerate(hdr)}
    break
# Lexique 4.15 data issue found here: for 163 forms with FreqOrtho > 10 the rows' FreqMot
# add up to under half of the form's FreqOrtho ("la": 67 vs 14,962; "ma": 0.7 vs 2,218).
# FreqOrtho is the form total, so it is re-split over the form's rows in proportion to
# FreqMot (equally when every FreqMot is 0). REPAIR=0 in the environment disables this.
REPAIR = os.environ.get("REPAIR", "1") == "1"
raw = collections.defaultdict(list); ortho = {}
for hdr, row in read_tsv(LEX4):
    mot = norm(row[H["Mot"]]); lem = ELIDED.get(norm(row[H["Lemme"]]), norm(row[H["Lemme"]])); cg = row[H["Cgram"]]
    try:
        fm = float(row[H["FreqMot"]] or 0); fo = float(row[H["FreqOrtho"]] or 0)
    except ValueError:
        continue
    raw[mot].append((lem, cg, fm)); ortho[mot] = max(ortho.get(mot, 0), fo)
for mot, rs in raw.items():
    sm = sum(r[2] for r in rs)
    for lem, cg, fm in rs:
        if REPAIR:
            fm = ortho[mot] * (fm / sm if sm > 0 else 1 / len(rs))
        total4 += fm
        lemfreq[lem] += fm
        lemcg[lem][cg] += fm
        forms[mot].append((lem, cg, fm))

ranked = [l for l, _ in lemfreq.most_common() if not ARTEFACT(l)]
rank = {l: i + 1 for i, l in enumerate(ranked)}
def main_cg(l):
    return lemcg[l].most_common(1)[0][0]

def coverage(counter, total, ns):
    vals = sorted(counter.values(), reverse=True)
    out, acc, i = {}, 0.0, 0
    for n in sorted(ns):
        while i < n and i < len(vals):
            acc += vals[i]; i += 1
        out[n] = acc / total
    return out

NS = [100, 250, 500, 1000, 2000, 3000, 5000, 8000, 10000, 20000]
cov4 = coverage(lemfreq, total4, NS)

# Lexique 3.83: films (2007 subtitle corpus, ~50M words) and books (~15M words)
l3f = collections.Counter(); l3b = collections.Counter(); t3f = t3b = 0.0
for hdr, row in read_tsv(LEX3):
    H3 = {h: i for i, h in enumerate(hdr)}
    lem = ELIDED.get(norm(row[H3["lemme"]]), norm(row[H3["lemme"]]))
    try:
        ff = float(row[H3["freqfilms2"]] or 0); fb = float(row[H3["freqlivres"]] or 0)
    except ValueError:
        continue
    l3f[lem] += ff; l3b[lem] += fb; t3f += ff; t3b += fb
cov3f = coverage(l3f, t3f, NS); cov3b = coverage(l3b, t3b, NS)

# FrequencyWords (OpenSubtitles 2018, word FORMS, not lemmas, no cleaning)
fwc = collections.Counter(); fwt = 0
with open(FW, encoding="utf-8", errors="replace") as f:
    for line in f:
        parts = line.rstrip("\n").rsplit(" ", 1)
        if len(parts) != 2 or not parts[1].isdigit():
            continue
        c = int(parts[1]); fwt += c; fwc[parts[0]] += c
covfw = coverage(fwc, fwt, NS)
# Lexique 4 forms coverage for comparison
formfreq = collections.Counter({m: sum(x[2] for x in v) for m, v in forms.items()})
cov4forms = coverage(formfreq, total4, NS)

# rank agreement: overlap of Lexique 4 top-N lemmas with Lexique 3 films / books top-N
def topset(c, n): return set(l for l, _ in c.most_common(n))
overlap = {n: (len(topset(lemfreq, n) & topset(l3f, n)) / n, len(topset(lemfreq, n) & topset(l3b, n)) / n)
           for n in (500, 1000, 2000, 5000)}

# ---------------------------------------------------------------- tokenizer + lemmatizer
DETS = {"le", "la", "les", "l'", "un", "une", "des", "du", "au", "aux", "mon", "ma", "mes", "ton", "ta",
        "tes", "son", "sa", "ses", "notre", "nos", "votre", "vos", "leur", "leurs", "cet",
        "cette", "ces", "quel", "quelle", "quels", "quelles", "de", "d'"}
SUBJ = {"je", "j'", "tu", "il", "elle", "on", "nous", "vous", "ils", "elles", "ne", "n'", "se", "s'",
        "me", "m'", "te", "t'"}
ELISION_PREFIX = re.compile(r"^(l|d|j|n|s|c|t|m|qu|jusqu|lorsqu|puisqu|quoiqu|quelqu|presqu)'(.+)$")
TOKEN = re.compile(r"[A-Za-zÀ-ÖØ-öø-ÿŒœÆæ'\-]+")
MULTI = sorted([l for l in ranked[:20000] if " " in l], key=len, reverse=True)

def pick(form, prev):
    cands = forms.get(form)
    if not cands:
        return None
    top = max(c[2] for c in cands)
    if prev in DETS:
        nominal = [c for c in cands if c[1] in ("NOM", "ADJ") and c[2] >= 0.05 * top]
        if nominal:
            cands = nominal
    elif prev in SUBJ:
        verbal = [c for c in cands if c[1] in ("VER", "AUX") and c[2] >= 0.05 * top]
        if verbal:
            cands = verbal
    return max(cands, key=lambda c: c[2])[0]

def raw_tokens(text):
    text = text.replace("’", "'")
    out = []
    for i, t in enumerate(TOKEN.findall(text)):
        t = t.strip("'-")
        if not t:
            continue
        if i > 0 and t[0].isupper() and sum(c[2] for c in forms.get(norm(t), [])) < 50:
            out.append("?" + t); continue      # a capital mid-sentence is a name (Cuba, Lyon)
        low = norm(t)
        if low in ("est-ce", "qu'est-ce"):
            out += (["qu'"] if low.startswith("qu") else []) + ["est", "ce"]; continue
        if low in forms:
            out.append(low); continue
        m = ELISION_PREFIX.match(low)
        if m:
            out.append(m.group(1) + "'")
            rest = m.group(2)
            if rest in forms or "-" not in rest:
                out.append(rest); continue
            low = rest
        if "-" in low:
            for p in low.split("-"):
                if p and p != "t":
                    out.append(p)
        else:
            out.append(low)
    return out

LENIENT = set()

def lemmas(text):
    """Lemmas in a French string. Unknown tokens (names, typos) are returned with a '?' prefix."""
    res = []
    low = " " + norm(text) + " "
    for ml in MULTI:   # multiword lemmas such as "est-ce que", "parce que" if Lexique lists them
        if " " + ml + " " in low:
            res.append(ml)
    prev = None
    for tok in raw_tokens(text):
        if tok.startswith("?"):
            res.append(tok); prev = None; continue
        for c in forms.get(tok, []):   # every reading of the form: the lenient presence set
            LENIENT.add(ELIDED.get(c[0], c[0]))
        lem = pick(tok, prev)
        if lem is None and tok in ELIDED:
            lem = ELIDED[tok]
        res.append(ELIDED.get(lem, lem) if lem else "?" + tok)
        prev = tok
    return res

# ---------------------------------------------------------------- Okiri content
levels = {}
for m in re.finditer(r'c\("([a-z0-9\-]+)",\s*"[^"]*",\s*\.(\w+),\s*\.(A1|A2|B1|B2|C1|C2)', open(TAX, encoding="utf-8").read()):
    levels[m.group(1)] = (m.group(3), m.group(2))

content = json.load(open(FOUND, encoding="utf-8"))
headword = collections.defaultdict(set)     # lemma -> set of levels where it is an item headword
headword_items = []                          # (level, concept, category, fr, [lemmas])
anywhere = collections.Counter()             # lemma -> occurrences anywhere in French fields
anywhere_level = collections.defaultdict(set)
unknown = collections.Counter()
for sk in content["skills"]:
    lvl, cat = levels.get(sk["id"], ("?", sk.get("category", "?")))
    texts = []
    t = sk.get("teaching", {})
    for ex in t.get("examples", []) + t.get("contrast", []):
        texts.append(ex.get("fr", ""))
    for p in sk.get("probes", []):
        texts += [p.get("fr", ""), p.get("ex", "")]
    for it in sk.get("items", []):
        ls = [l for l in lemmas(it["fr"]) if not l.startswith("?")]
        headword_items.append((lvl, sk["id"], sk.get("category", cat), it["fr"], ls))
        for l in ls:
            headword[l].add(lvl)
        texts += [it.get("fr", ""), it.get("ex", "")] + list(it.get("alts", []))
    for tx in texts:
        for l in lemmas(tx):
            if l.startswith("?"):
                unknown[l[1:]] += 1
            else:
                anywhere[l] += 1; anywhere_level[l].add(lvl)
LENIENT_FOUND = set(LENIENT)

# Secondary: French string literals in bundled Swift model data (reading pieces, listening
# scripts, prompts, scenarios, idioms). Heuristic French detector.
FR_MARK = {"le", "la", "les", "de", "des", "du", "un", "une", "est", "et", "je", "tu", "il", "nous",
           "vous", "que", "qui", "pas", "ne", "à", "en", "au", "c'est", "j'ai", "suis", "avec", "pour", "dans"}
EN_MARK = {"the", "a", "an", "is", "and", "you", "to", "of", "it", "your", "this", "that", "with", "for",
           "in", "on", "are", "be", "what", "how", "i", "my"}
swift_fr = collections.Counter()
swift_files = collections.Counter()
for fn in sorted(os.listdir(MODELS)):
    if not fn.endswith(".swift") or fn in ("ConceptTaxonomy.swift", "FoundationCurriculum.swift"):
        continue
    src = open(os.path.join(MODELS, fn), encoding="utf-8").read()
    for s in re.findall(r'"((?:[^"\\]|\\.){12,})"', src):
        toks = [norm(t) for t in re.findall(r"[A-Za-zÀ-ÿŒœ']+", s)]
        if len(toks) < 3:
            continue
        fr = sum(1 for t in toks if t in FR_MARK or t.split("'")[0] + "'" in ("l'", "d'", "j'", "c'", "qu'", "n'", "s'"))
        en = sum(1 for t in toks if t in EN_MARK)
        known = sum(1 for t in toks if t in forms)
        if fr >= 2 and fr > en and known / len(toks) >= 0.7:
            swift_files[fn] += 1
            for l in lemmas(s):
                if not l.startswith("?"):
                    swift_fr[l] += 1

# ---------------------------------------------------------------- reports
def band(r):
    for lim in (500, 1000, 2000, 3000, 5000, 8000):
        if r <= lim:
            return lim
    return 99999

report = {}
report["lexique4_total_per_million"] = total4
report["lemma_count"] = len(ranked)
report["coverage"] = {"lexique4_subtitles_lemmas": cov4, "lexique383_films_lemmas": cov3f,
                      "lexique383_books_lemmas": cov3b, "frequencywords_forms": covfw,
                      "lexique4_forms": cov4forms}
report["overlap_top_n_lex4_vs_lex3films_lex3books"] = overlap

LENIENT_ALL = set(LENIENT)
STRICT = set(anywhere) | set(headword)
# "Present" = any reading of any token in a French field matches the lemma (lenient, so a
# lemma is never reported missing because of a tagging choice; the strict count is kept too).
anyset = STRICT | LENIENT_FOUND
report["top1000_present_strict"] = sum(1 for l in ranked[:1000] if l in STRICT)
report["top500_present_strict"] = sum(1 for l in ranked[:500] if l in STRICT)

# Blended rank: geometric mean of Lexique 4 subtitle and Lexique 3.83 book frequency
# (per million), damping the crime/police/profanity skew of a subtitle-only ranking.
import math
EPS = 0.01
blend = {l: math.sqrt((lemfreq.get(l, 0) + EPS) * (l3b.get(l, 0) + EPS)) for l in set(lemfreq) | set(l3b)}
branked = [l for l, _ in sorted(blend.items(), key=lambda kv: -kv[1]) if not ARTEFACT(l) and l in lemfreq]
brank = {l: i + 1 for i, l in enumerate(branked)}
for N in (500, 1000):
    report[f"blend_top{N}_missing_anywhere"] = sum(1 for l in branked[:N] if l not in anyset and l not in swift_fr)
    report[f"blend_top{N}_missing_foundation_only"] = sum(1 for l in branked[:N] if l not in anyset)
report["blend_vs_subtitle_top1000_overlap"] = len(set(branked[:1000]) & set(ranked[:1000]))
with open(os.path.join(OUT, "blend_missing_top1000.tsv"), "w", encoding="utf-8") as f:
    for l in branked[:1000]:
        if l not in anyset:
            f.write(f"{brank[l]}\t{l}\t{main_cg(l)}\t{rank.get(l)}\t{'swift' if l in swift_fr else ''}\n")
with open(os.path.join(OUT, "subtitle_only_top1000_dropped_by_blend.tsv"), "w", encoding="utf-8") as f:
    for l in ranked[:1000]:
        if brank.get(l, 10**6) > 1000:
            f.write(f"{rank[l]}\t{l}\t{brank.get(l)}\n")
for N in (100, 250, 500, 1000, 2000, 3000, 5000):
    top = ranked[:N]
    report[f"top{N}_taught_as_headword"] = sum(1 for l in top if l in headword)
    report[f"top{N}_present_anywhere_foundation"] = sum(1 for l in top if l in anyset)
    report[f"top{N}_present_foundation_or_swift"] = sum(1 for l in top if l in anyset or l in swift_fr or l in LENIENT_ALL)

# missing lists
def miss(N, pool):
    return [(rank[l], l, main_cg(l)) for l in ranked[:N] if l not in pool]
missing1000_any = miss(1000, anyset)
missing1000_any_or_swift = miss(1000, anyset | set(swift_fr) | LENIENT_ALL)
missing500_head = miss(500, set(headword))
report["missing_top1000_anywhere"] = len(missing1000_any)
report["missing_top500_anywhere"] = sum(1 for r, _, _ in missing1000_any if r <= 500)
report["missing_top1000_anywhere_or_swift"] = len(missing1000_any_or_swift)
report["missing_top500_anywhere_or_swift"] = sum(1 for r, _, _ in missing1000_any_or_swift if r <= 500)
report["missing_top1000_as_headword"] = len(miss(1000, set(headword)))
report["missing_top500_as_headword"] = len(missing500_head)

# headword lemma band distribution per level
dist = collections.defaultdict(collections.Counter)
rare = collections.defaultdict(list)
level_lemmas = collections.defaultdict(set)
for lvl, cid, cat, fr, ls in headword_items:
    for l in ls:
        level_lemmas[lvl].add(l)
for lvl, ls in level_lemmas.items():
    for l in ls:
        r = rank.get(l, 10**6)
        dist[lvl][band(r)] += 1
rare_items = collections.defaultdict(list)
for lvl, cid, cat, fr, ls in headword_items:
    if lvl not in ("A1", "A2"):
        continue
    parts = {w for l in ls if " " in l for w in re.split(r"[ ']", l)}
    ls = [l for l in ls if " " not in l and "'" not in l and l not in parts]
    content_ls = [l for l in ls if l in rank and main_cg(l) in ("NOM", "VER", "ADJ", "ADV", "ONO")] or ls
    worst = max(content_ls, key=lambda l: rank.get(l, 10**6)) if content_ls else None
    if worst and rank.get(worst, 10**6) > 5000:
        rare_items[lvl].append((cid, cat, fr, worst, rank.get(worst)))
report["headword_lemmas_per_level"] = {k: len(v) for k, v in level_lemmas.items()}
report["headword_lemmas_A1_A2_union"] = len(level_lemmas["A1"] | level_lemmas["A2"])
report["headword_band_distribution"] = {k: dict(sorted(v.items())) for k, v in dist.items()}
report["rare_A1A2_items"] = {k: len(v) for k, v in rare_items.items()}
report["swift_french_strings_per_file"] = dict(swift_files)
report["unknown_tokens_top"] = unknown.most_common(40)

json.dump(report, open(os.path.join(OUT, "report.json"), "w", encoding="utf-8"), ensure_ascii=False, indent=1)
with open(os.path.join(OUT, "missing_top1000_anywhere.tsv"), "w", encoding="utf-8") as f:
    for r, l, cg in missing1000_any:
        f.write(f"{r}\t{l}\t{cg}\t{'swift' if (l in swift_fr or l in LENIENT_ALL) else ''}\t{brank.get(l)}\n")
with open(os.path.join(OUT, "missing_top500_headword.tsv"), "w", encoding="utf-8") as f:
    for r, l, cg in missing500_head:
        f.write(f"{r}\t{l}\t{cg}\t{'in-examples' if l in anyset else ''}\n")
with open(os.path.join(OUT, "rare_A1A2_items.tsv"), "w", encoding="utf-8") as f:
    for lvl in ("A1", "A2"):
        for cid, cat, fr, worst, r in sorted(rare_items[lvl], key=lambda x: -(x[4] or 10**6)):
            f.write(f"{lvl}\t{cid}\t{cat}\t{fr}\t{worst}\t{r}\n")
with open(os.path.join(OUT, "lemma_rank_top10000.tsv"), "w", encoding="utf-8") as f:
    for l in ranked[:10000]:
        f.write(f"{rank[l]}\t{l}\t{main_cg(l)}\t{lemfreq[l]:.3f}\n")
print(json.dumps({k: v for k, v in report.items() if k not in ("unknown_tokens_top",)}, ensure_ascii=False, indent=1))
