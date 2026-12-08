"""Script and diacritic checks on ASR result files (run_omni_ctc.py / run_mms.py format).

Usage: python3 -I asr_script_check.py <out.json> <result.json> [<result.json> ...] [--limit N]
For every file:
- script: share of letters in the hypotheses that are Ethiopic (U+1200-U+139F, U+2D80-U+2DDF,
  U+AB00-U+AB2F), Latin, or other; the same for the references.
- Latin-script files: share of vowels and syllabic n/m carrying a tone mark (acute, grave,
  macron), and of letters carrying an under-dot, hypothesis vs reference; and, on words aligned
  by their diacritic-free lowercase form (difflib exact matches), the share whose fully marked
  lowercase form matches the reference, and whose under-dots alone match.
Diacritics are compared after NFD decomposition, so precomposed and combining forms count alike."""
import difflib, json, re, sys, unicodedata

a = sys.argv[1:]
limit = 0
if "--limit" in a:
    i = a.index("--limit"); limit = int(a[i + 1]); del a[i:i + 2]
out, files = a[0], a[1:]
TONES = {"́", "̀", "̄"}
DOT = "̣"

def is_ethiopic(c):
    o = ord(c)
    return 0x1200 <= o <= 0x139F or 0x2D80 <= o <= 0x2DDF or 0xAB00 <= o <= 0xAB2F

def script_shares(texts):
    eth = lat = oth = 0
    for t in texts:
        for c in t:
            if not c.isalpha():
                continue
            if is_ethiopic(c):
                eth += 1
            elif "LATIN" in unicodedata.name(c, ""):
                lat += 1
            else:
                oth += 1
    n = max(1, eth + lat + oth)
    return dict(ethiopic=eth / n, latin=lat / n, other=oth / n, letters=eth + lat + oth)

def marks(texts):
    v = vt = 0; letters = dotted = 0
    for t in texts:
        nfd = unicodedata.normalize("NFD", t.lower())
        for i, c in enumerate(nfd):
            if unicodedata.combining(c) or not c.isalpha():
                continue
            j = i + 1; ms = set()
            while j < len(nfd) and unicodedata.combining(nfd[j]):
                ms.add(nfd[j]); j += 1
            letters += 1; dotted += DOT in ms
            if c in "aeiou" or (c in "nm" and ms & TONES):
                v += 1; vt += bool(ms & TONES)
    return dict(tone_marked_vowel_share=vt / max(1, v), underdot_letter_share=dotted / max(1, letters))

def strip(w):
    return "".join(c for c in unicodedata.normalize("NFD", w.lower()) if not unicodedata.combining(c))

def dots(w):
    return "".join(c for c in unicodedata.normalize("NFD", w.lower()) if c == DOT or not unicodedata.combining(c))

def agreement(rows):
    al = exact = dot_ok = 0
    for r in rows:
        hw = re.findall(r"\w+", unicodedata.normalize("NFC", r["hyp"]))
        rw = re.findall(r"\w+", unicodedata.normalize("NFC", r["ref"]))
        sm = difflib.SequenceMatcher(a=[strip(w) for w in hw], b=[strip(w) for w in rw], autojunk=False)
        for b in sm.get_matching_blocks():
            for k in range(b.size):
                p, q = hw[b.a + k], rw[b.b + k]
                if not any(ch.isalpha() for ch in p):
                    continue
                al += 1
                exact += unicodedata.normalize("NFD", p.lower()) == unicodedata.normalize("NFD", q.lower())
                dot_ok += dots(p) == dots(q)
    return dict(aligned_words=al, exact_diacritics=exact / max(1, al), underdots_match=dot_ok / max(1, al))

res = []
for f in files:
    d = json.load(open(f))
    rows = d["rows"][:limit] if limit else d["rows"]
    m = dict(file=f.split("/")[-1], tag=d.get("tag"), dataset=d.get("dataset"), n=len(rows),
             hyp_script=script_shares(r["hyp"] for r in rows), ref_script=script_shares(r["ref"] for r in rows))
    if m["ref_script"]["latin"] > 0.5:
        m["hyp_marks"] = marks(r["hyp"] for r in rows)
        m["ref_marks"] = marks(r["ref"] for r in rows)
        m["word_agreement"] = agreement(rows)
    res.append(m)
    print(json.dumps(m, ensure_ascii=False))
json.dump(res, open(out, "w"), indent=1, ensure_ascii=False)
