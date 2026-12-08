"""GOP feasibility on Omnilingual vs MMS posteriors, with pronunciation-lab's scorer unchanged.

For each native utterance: forced alignment + word GOP-SF against the true text, then simulated
text-side errors (wrong letter, wrong vowel, wrong tone mark, wrong word; same generators and
per-sentence seeds as pronunciation-lab/experiments/run_eval.py). A scorer that works gives the
changed word a lower GOP than the same word under the true text: AUC(good > bad).
Also reports the native false-alarm rate (words with GOP-SF < -3) and how far the two models'
forced-aligned word boundaries are apart.

Usage (numpy only; -B keeps bytecode out of pronunciation-lab): python3 -I -B gop_feasibility.py <pronunciation-lab dir> <lang yo|sw|ln|fr> \
        <posteriors_dir_A> [<posteriors_dir_B> ...] --out result.json"""
import json, os, random, sys
import numpy as np

a = sys.argv[1:]
out = a[a.index("--out") + 1]; del a[a.index("--out"):a.index("--out") + 2]
lab, lang_code, dirs = a[0], a[1], a[2:]
sys.path.insert(0, lab)
from okiri_pron import gop, languages, simulate, text  # noqa: E402

lang = languages.get(lang_code)

def auc(good, bad):
    g = np.array([x for x in good if x is not None and np.isfinite(x)], float)
    b = np.array([x for x in bad if x is not None and np.isfinite(x)], float)
    if not len(g) or not len(b):
        return None
    return float((g[:, None] > b[None, :]).mean() + 0.5 * (g[:, None] == b[None, :]).mean())

def boot_ci(good, bad, n=500, seed=0):
    rng = np.random.default_rng(seed)
    g = np.array([x for x in good if np.isfinite(x)]); b = np.array([x for x in bad if np.isfinite(x)])
    if not len(g) or not len(b):
        return None
    v = sorted(auc(rng.choice(g, len(g)), rng.choice(b, len(b))) for _ in range(n))
    return [v[int(0.025 * n)], v[int(0.975 * n) - 1]]

report, spans = {}, {}
for d in dirs:
    meta = json.load(open(os.path.join(d, "meta.json")))
    vocab = json.load(open(os.path.join(d, "vocab.json")))
    blank = meta["blank"]
    items = meta["items"]
    corpus_words = sorted({w for it in items for w in text.normalize(it["text"]).split() if len(w) >= 3})
    pairs = {}
    native, flagged, dropped_chars = 0, 0, 0
    spans[d] = {}
    for it in items:
        lp = np.load(os.path.join(d, f"{it['sid']}.npy"))
        txt = it["text"]
        prep = text.prepare(txt, vocab)
        dropped_chars += len(prep.dropped)
        try:
            g = gop.score(lp, prep, vocab, lang, blank=blank)
        except ValueError:
            continue
        native += len(g.words); flagged += sum(1 for w in g.words if w.sf_min < -3)
        spans[d][it["sid"]] = [(w.index, w.start * 0.02, w.end * 0.02) for w in g.words]
        rng = random.Random(int(it["sid"]) if str(it["sid"]).isdigit() else 7)
        gens = [("char", lambda: simulate.char_substitution(txt, lang, rng)),
                ("char", lambda: simulate.char_substitution(txt, lang, rng)),
                ("vowel", lambda: simulate.char_substitution(txt, lang, rng, vowels_only=True)),
                ("word", lambda: simulate.word_substitution(txt, corpus_words, rng))]
        if lang.tonal and lang.tone_marked_in_everyday_text:
            gens += [("tone", lambda: simulate.tone_substitution(txt, lang, rng))] * 2
        for kind, gen in gens:
            m = gen()
            if not m:
                continue
            new_txt, wi, old, new = m
            try:
                g2 = gop.score(lp, text.prepare(new_txt, vocab), vocab, lang, blank=blank)
            except ValueError:
                continue
            w2 = next((w for w in g2.words if w.index == wi), None)
            w1 = next((w for w in g.words if w.index == wi), None)
            if w1 and w2:
                pairs.setdefault(kind, ([], []))
                pairs[kind][0].append(w1.sf_min); pairs[kind][1].append(w2.sf_min)
    r = dict(model=meta["model"], n_utts=len(items), native_words=native,
             native_false_alarm=flagged / max(1, native), dropped_chars=dropped_chars,
             posterior_seconds=meta["seconds"], audio_seconds=sum(i["audio_sec"] for i in items))
    for kind, (gd, bd) in pairs.items():
        r[kind] = dict(auc=auc(gd, bd), ci=boot_ci(gd, bd), n=len(gd))
    report[os.path.basename(d.rstrip("/"))] = r
    print(os.path.basename(d.rstrip("/")), json.dumps({k: (v if not isinstance(v, dict) else {kk: (round(vv, 3) if isinstance(vv, float) else vv) for kk, vv in v.items()}) for k, v in r.items()}, ensure_ascii=False))

if len(dirs) >= 2:
    A, B = spans[dirs[0]], spans[dirs[1]]
    diffs = []
    for sid in set(A) & set(B):
        bA = {i: (s, e) for i, s, e in A[sid]}; bB = {i: (s, e) for i, s, e in B[sid]}
        for i in set(bA) & set(bB):
            diffs += [abs(bA[i][0] - bB[i][0]), abs(bA[i][1] - bB[i][1])]
    if diffs:
        report["word_boundary_agreement"] = dict(pairs=len(diffs), median_sec=float(np.median(diffs)),
                                                  p90_sec=float(np.percentile(diffs, 90)),
                                                  within_100ms=float(np.mean(np.array(diffs) <= 0.1)))
        print("word boundaries", report["word_boundary_agreement"])
json.dump(report, open(out, "w"), indent=1, ensure_ascii=False)
