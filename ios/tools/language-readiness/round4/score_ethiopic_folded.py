"""WER/CER for Ethiopic-script results after folding homophone letters, next to the plain score.

Usage: python3 -I score_ethiopic_folded.py <out.json> amh|tir <result.json> [...] [--limit N]
Plain normalisation is the one in ../omnilingual/score.py (NFC, lowercase, punctuation removed,
whitespace collapsed); Ethiopic word separators and full stops (U+1360-U+1368) are punctuation.
Folding (both directions are spelled interchangeably in everyday writing, so a learner-facing
grader should not count them as errors) [I: standard practice in Amharic ASR papers, to check]:
- amh: rows of ሐ, ኀ -> ሀ; ሠ -> ሰ; ዐ -> አ; ፀ -> ጸ; and the 4th-order (-a) form of ሀ and አ
  (ሃ, ኣ) -> 1st order, since these laryngeals are pronounced alike in Amharic.
- tir: only ሠ -> ሰ and ፀ -> ጸ (Tigrinya keeps ሀ/ሐ and አ/ዐ apart as distinct sounds).
Also reports CER with all spaces removed after folding ("nospace"), because word segmentation
of clitics (the ከ/የ/በ prefixes, the -ን suffix) differs between transcription conventions.
For amh it also reports WER after a crude clitic re-join of the hypothesis only (a standalone
የ በ ከ ለ እንደ ስለ እንዲ joined to the next word, a standalone ን to the previous one): a measure of
how much of the WER is segmentation convention rather than recognition [M heuristic, not a fix].
95% bootstrap interval over utterances (2000 draws, seed 13), as in score.py."""
import json, random, re, sys, unicodedata
import jiwer

a = sys.argv[1:]
limit = 0
if "--limit" in a:
    i = a.index("--limit"); limit = int(a[i + 1]); del a[i:i + 2]
out, lang, files = a[0], a[1], a[2:]
ROWS = {"amh": {0x1210: 0x1200, 0x1280: 0x1200, 0x1220: 0x1230, 0x12D0: 0x12A0, 0x1340: 0x1338},
        "tir": {0x1220: 0x1230, 0x1340: 0x1338}}[lang]

def fold(t):
    o = []
    for c in t:
        cp = ord(c); base = cp & ~7
        if base in ROWS:
            cp = ROWS[base] + (cp - base)
        if lang == "amh" and cp in (0x1203, 0x12A3):  # ሃ ኣ -> ሀ አ
            cp -= 3
        o.append(chr(cp))
    return "".join(o)

def norm(t):
    t = unicodedata.normalize("NFC", t).lower().replace("’", "'").replace("‘", "'")
    t = re.sub(r"[፠-፨]", " ", t)
    t = re.sub(r"[^\w\s']", " ", t).replace("'", " ")
    return re.sub(r"\s+", " ", t).strip()

def counts(rows, f):
    out = []
    for r in rows:
        ref, hyp = f(norm(r["ref"])), f(norm(r["hyp"])) or "<empty>"
        w = jiwer.process_words(ref, hyp); c = jiwer.process_characters(ref, hyp)
        out.append((w.substitutions + w.deletions + w.insertions, len(ref.split()),
                    c.substitutions + c.deletions + c.insertions, len(ref)))
    return out

def agg(cs):
    return (sum(x[0] for x in cs) / max(1, sum(x[1] for x in cs)), sum(x[2] for x in cs) / max(1, sum(x[3] for x in cs)))

def metrics(c):
    wer, cer = agg(c); rng = random.Random(13); ws, chs = [], []
    for _ in range(2000):
        s = [c[rng.randrange(len(c))] for _ in c]; w, ch = agg(s); ws.append(w); chs.append(ch)
    ws.sort(); chs.sort()
    return dict(wer=wer, wer_ci=[ws[49], ws[1949]], cer=cer, cer_ci=[chs[49], chs[1949]])

PRE = {"የ", "በ", "ከ", "ለ", "እንደ", "ስለ", "እንዲ"}
def rejoin(t):
    out = []
    for w in t.split():
        if w == "ን" and out:
            out[-1] += w
        elif out and out[-1] in PRE:
            out[-1] += w
        else:
            out.append(w)
    return " ".join(out)

def counts_hyp(rows, f):
    return counts([dict(ref=r["ref"], hyp=rejoin(norm(r["hyp"]))) for r in rows], f)

res = []
for f in files:
    d = json.load(open(f)); rows = d["rows"][:limit] if limit else d["rows"]
    m = dict(file=f.split("/")[-1], tag=d.get("tag"), dataset=d.get("dataset"), n=len(rows),
             plain=metrics(counts(rows, lambda x: x)), folded=metrics(counts(rows, fold)),
             nospace_cer=metrics(counts(rows, lambda x: fold(x).replace(" ", "") or "-"))["cer"])
    if lang == "amh":
        m["rejoined_folded"] = metrics(counts_hyp(rows, fold))
        print("   rejoined+folded WER %.1f [%.1f-%.1f]" % (100 * m["rejoined_folded"]["wer"], 100 * m["rejoined_folded"]["wer_ci"][0], 100 * m["rejoined_folded"]["wer_ci"][1]))
    res.append(m)
    p, q = m["plain"], m["folded"]
    print("%-8s %-10s n=%2d plain WER %.1f CER %.1f | folded WER %.1f [%.1f-%.1f] CER %.1f [%.1f-%.1f]" % (
        m["tag"], m["dataset"], m["n"], 100 * p["wer"], 100 * p["cer"], 100 * q["wer"], 100 * q["wer_ci"][0],
        100 * q["wer_ci"][1], 100 * q["cer"], 100 * q["cer_ci"][0], 100 * q["cer_ci"][1]) + " | no-space CER %.1f" % (100 * m["nospace_cer"]))
json.dump(res, open(out, "w"), indent=1)
