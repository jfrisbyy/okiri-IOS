"""chrF++ (sacrebleu, word_order=2) of one or more hypothesis files against a FLORES-200
devtest sample, with a 95% bootstrap interval over sentences (1000 draws, fixed seed), and for
Yoruba a tone-mark / diacritic agreement check.

Usage: python3 -I score_mt.py <flores_devtest_dir> <sample_ids.json> <lang e.g. yor_Latn> \
           <hyp_file> [<hyp_file> ...] [--json out.json]
With exactly two hyp files it also prints a paired bootstrap of chrF++(second) - chrF++(first).
Each hyp file has one line per sampled sentence, in sample order. References are read from the
FLORES directory (scratch only) and never written out.

Yoruba diacritics (--lang yor_Latn only):
- density: share of vowel letters (a e i o u, incl. dotted e/o) and syllabic n/m that carry a
  tone mark (acute or grave; mid tone is unmarked in standard orthography), hyp vs ref.
- word agreement: hyp and ref words are aligned on their diacritic-free lowercased forms
  (difflib, exact matches only); among aligned words, the share whose fully marked form is
  identical (tones and under-dots), and the share with identical under-dots only.
- Reported over all references and over references with a tone-mark share >= 0.45, because
  some FLORES-200 Yoruba references carry few or no tone marks."""
import difflib, json, random, sys, unicodedata
import sacrebleu
from sacrebleu.metrics import CHRF

a = sys.argv[1:]
out = None
if "--json" in a:
    i = a.index("--json"); out = a[i + 1]; del a[i:i + 2]
d, ids_f, lang, hyps = a[0], a[1], a[2], a[3:]
ids = json.load(open(ids_f))
allref = open(f"{d}/{lang}.devtest", encoding="utf-8").read().split("\n")
refs = [allref[i] for i in ids]
chrf = CHRF(word_order=2)

def score(h, r):
    return chrf.corpus_score(h, [r]).score

def boot(h, r, draws=1000, seed=13):
    rng = random.Random(seed); n = len(h); xs = []
    for _ in range(draws):
        s = [rng.randrange(n) for _ in range(n)]
        xs.append(score([h[k] for k in s], [r[k] for k in s]))
    xs.sort(); return xs[int(0.025 * draws)], xs[int(0.975 * draws) - 1]

TONES = {"́", "̀"}  # combining acute, grave
UNDERDOT = "̣"
def strip(w):
    return "".join(c for c in unicodedata.normalize("NFD", w) if not unicodedata.combining(c)).lower()
def words(t):
    import re
    return [w for w in re.findall(r"\w+", unicodedata.normalize("NFC", t))]
def density(t):
    nfd = unicodedata.normalize("NFD", t.lower()); tot = marked = 0
    for i, c in enumerate(nfd):
        if c in "aeioumn":
            j = i + 1; marks = set()
            while j < len(nfd) and unicodedata.combining(nfd[j]):
                marks.add(nfd[j]); j += 1
            if c in "mn":
                # syllabic nasal: count only if it carries a tone mark or stands alone
                if not marks & TONES:
                    continue
            tot += 1; marked += bool(marks & TONES)
    return marked, tot
def dots(w):
    return "".join(c for c in unicodedata.normalize("NFD", w.lower()) if c == UNDERDOT or not unicodedata.combining(c))
def yoruba(h, r, min_ref_density=0.0):
    hm = ht = rm = rt = 0; al = exact = dot_ok = 0; used = 0
    for x, y in zip(h, r):
        dm, dt = density(y)
        if dm / max(dt, 1) < min_ref_density:
            continue
        used += 1
        a1, b1 = density(x); hm += a1; ht += b1
        a2, b2 = density(y); rm += a2; rt += b2
        hw, rw = words(x), words(y)
        sm = difflib.SequenceMatcher(a=[strip(w) for w in hw], b=[strip(w) for w in rw], autojunk=False)
        for blk in sm.get_matching_blocks():
            for k in range(blk.size):
                p, q = hw[blk.a + k], rw[blk.b + k]
                if not any(ch.isalpha() for ch in p):
                    continue
                al += 1
                exact += unicodedata.normalize("NFC", p.lower()) == unicodedata.normalize("NFC", q.lower())
                dot_ok += dots(p) == dots(q)
    return dict(sentences=used, tone_marked_share_hyp=hm / max(ht, 1), tone_marked_share_ref=rm / max(rt, 1),
                aligned_words=al, exact_diacritics=exact / max(al, 1), underdots_match=dot_ok / max(al, 1))

res = []
for f in hyps:
    h = open(f, encoding="utf-8").read().rstrip("\n").split("\n")
    assert len(h) == len(refs), (f, len(h), len(refs))
    c = score(h, refs); lo, hi = boot(h, refs)
    m = dict(lang=lang, hyp=f.split("/")[-1], n=len(h), chrfpp=c, lo=lo, hi=hi,
             signature=str(chrf.get_signature()), sacrebleu=sacrebleu.__version__)
    if lang == "yor_Latn":
        m["yoruba"] = yoruba(h, refs)
        # FLORES-200 yor_Latn references are inconsistently marked (some carry no tone marks at
        # all), so agreement is also reported on references whose tone-mark share is >= 0.45.
        m["yoruba_marked_refs"] = yoruba(h, refs, 0.45)
        dens = [density(y) for y in refs]
        m["refs_unmarked"] = sum(1 for a_, b_ in dens if a_ / max(b_, 1) < 0.10)
        # reference against itself-stripped: what a tone-less output would score
        m["chrfpp_if_tones_stripped"] = score([strip(x) for x in h], refs)
    res.append(m)
    print("%-9s %-34s n=%d chrF++ %.1f [%.1f-%.1f]%s" % (lang, m["hyp"], m["n"], c, lo, hi,
          ("\n   all refs " + json.dumps({k: round(v, 3) if isinstance(v, float) else v for k, v in m["yoruba"].items()})
           + "\n   marked refs " + json.dumps({k: round(v, 3) if isinstance(v, float) else v for k, v in m["yoruba_marked_refs"].items()})
           + "\n   refs with <10%% tone marks: %d" % m["refs_unmarked"]) if "yoruba" in m else ""))
if len(hyps) == 2:
    # paired bootstrap of chrF++(second) - chrF++(first) on identical resampled sentences
    h1, h2 = [open(f, encoding="utf-8").read().rstrip("\n").split("\n") for f in hyps]
    rng = random.Random(13); n = len(refs); ds = []
    for _ in range(1000):
        s_ = [rng.randrange(n) for _ in range(n)]
        r_ = [refs[k] for k in s_]
        ds.append(score([h2[k] for k in s_], r_) - score([h1[k] for k in s_], r_))
    ds.sort()
    pd = dict(first=res[0]["hyp"], second=res[1]["hyp"], diff=res[1]["chrfpp"] - res[0]["chrfpp"], lo=ds[25], hi=ds[974])
    res.append(dict(paired=pd))
    print("   paired %s - %s: %+.1f [%+.1f, %+.1f]" % (pd["second"], pd["first"], pd["diff"], pd["lo"], pd["hi"]))
if out:
    json.dump(res, open(out, "w"), indent=1)
