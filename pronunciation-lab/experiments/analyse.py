"""AUC tables from experiments/results/eval_<lang>.json.

AUC = probability that a randomly chosen good item scores higher than a randomly chosen bad item
(1.0 perfect separation, 0.5 chance). Scores where lower is better are negated first.
Usage: python3 experiments/analyse.py results/eval_*.json > results/summary.md
"""
import json
import sys

import numpy as np


def auc(good, bad):
    g = np.array([x for x in good if x is not None and np.isfinite(x)], float)
    b = np.array([x for x in bad if x is not None and np.isfinite(x)], float)
    if len(g) == 0 or len(b) == 0:
        return float("nan"), 0, 0
    gt = (g[:, None] > b[None, :]).mean() + 0.5 * (g[:, None] == b[None, :]).mean()
    return float(gt), len(g), len(b)


def ci(good, bad, n_boot=500, seed=0):
    rng = np.random.default_rng(seed)
    g = np.array([x for x in good if x is not None and np.isfinite(x)], float)
    b = np.array([x for x in bad if x is not None and np.isfinite(x)], float)
    if len(g) < 3 or len(b) < 3:
        return float("nan"), float("nan")
    vals = [auc(rng.choice(g, len(g)), rng.choice(b, len(b)))[0] for _ in range(n_boot)]
    return float(np.percentile(vals, 2.5)), float(np.percentile(vals, 97.5))


def get(d, *path):
    for p in path:
        if d is None:
            return None
        d = d.get(p) if isinstance(d, dict) else None
    return d


rows = []
ops = []


def add(lang, group, measure, good, bad, note=""):
    a, ng, nb = auc(good, bad)
    lo, hi = ci(good, bad)
    rows.append(dict(lang=lang, group=group, measure=measure, auc=a, lo=lo, hi=hi, n_good=ng, n_bad=nb, note=note))


extra = {}
for path in sys.argv[1:]:
    r = json.load(open(path))
    L = r["lang"]
    S = r["sentences"]
    native_words = [w["sf_min"] for s in S for w in s["gop_native"]]
    # ---- text-side errors on native audio
    kinds = sorted({e["kind"] for s in S for e in s["text_errors"]})
    for k in kinds:
        es = [e for s in S for e in s["text_errors"] if e["kind"] == k]
        add(L, f"text:{k}", "GOP-SF word min (paired)", [e["good_sf_min"] for e in es], [e["bad_sf_min"] for e in es])
        add(L, f"text:{k}", "GOP-SF word min (vs all native words)", native_words, [e["bad_sf_min"] for e in es])
        add(L, f"text:{k}", "LPR word mean (paired)", [e["good_lpr"] for e in es], [e["bad_lpr"] for e in es])
        # clean subset: the original word appears verbatim in MMS's free decode of the native audio
        # (a proxy for "the transcript's spelling and tone marks match what was said"; it also
        # favours words the model finds easy, so read it as an upper bound)
        clean = [e for s in S for e in s["text_errors"] if e["kind"] == k
                 and s["gop_native"][e["word"]]["w"] in set(s.get("greedy", "").split())] if all(
            len(s["gop_native"]) > max([e["word"] for e in s["text_errors"]] + [0]) for s in S) else []
        if clean:
            add(L, f"text:{k}", "GOP-SF word min (paired, clean-transcript words)",
                [e["good_sf_min"] for e in clean], [e["bad_sf_min"] for e in clean])
        bad = np.array([e["bad_sf_min"] for e in es])
        for thr in (-0.7, -3.0):
            ops.append(dict(lang=L, error=k, threshold=thr, detection=float((bad < thr).mean()),
                            native_false_alarm=float((np.array(native_words) < thr).mean())))
    # ---- TTS near-misses
    tp = r.get("tts_pairs", [])
    for k in sorted({p["kind"] for p in tp}):
        ps = [p for p in tp if p["kind"] == k]
        add(L, f"tts-word:{k}", "GOP-SF word min", [p["good_sf_min"] for p in ps], [p["bad_sf_min"] for p in ps],
            "isolated TTS words")
    sp = [p for s in S for p in s.get("tts_sentence_pairs", [])]
    for k in sorted({p["kind"] for p in sp}):
        ps = [p for p in sp if p["kind"] == k]
        add(L, f"tts-sent:{k}", "GOP-SF word min", [p["good_sf_min"] for p in ps], [p["bad_sf_min"] for p in ps],
            "TTS sentence with one changed letter")
    # ---- audio-side errors
    A = [s["audio"] for s in S if "audio" in s]
    for cond in ["flat", "compress", "rhythm"]:
        g = lambda *p: [get(a["good"], *p) for a in A]  # noqa: E731
        b = lambda *p: [get(a[cond], *p) for a in A]    # noqa: E731
        add(L, f"audio:{cond}", "GOP utterance mean", g("gop_utt"), b("gop_utt"))
        add(L, f"audio:{cond}", "pitch SD (no reference)", g("self", "pitch_sd"), b("self", "pitch_sd"))
        if any(get(a["good"], "self", "tone_score") is not None for a in A):
            add(L, f"audio:{cond}", "tone-target check (no reference)", g("self", "tone_score"), b("self", "tone_score"))
        for ref in ["vs_native", "vs_tts"]:
            tag = "native ref" if ref == "vs_native" else "TTS ref"
            add(L, f"audio:{cond}", f"syllable pitch corr ({tag})", g(ref, "syl", "corr"), b(ref, "syl", "corr"))
            add(L, f"audio:{cond}", f"DTW pitch corr ({tag})", g(ref, "dtw", "corr"), b(ref, "dtw", "corr"))
            rr = lambda xs: [None if x is None else -abs(np.log(max(x, 1e-3))) for x in xs]  # noqa: E731
            add(L, f"audio:{cond}", f"pitch range match ({tag})", rr(g(ref, "syl", "range_ratio")), rr(b(ref, "syl", "range_ratio")))
            add(L, f"audio:{cond}", f"rhythm corr ({tag})", g(ref, "rhythm", "corr"), b(ref, "rhythm", "corr"))
            nd = lambda xs, ys: [None if x is None or y is None else -abs(x - y) for x, y in zip(xs, ys)]  # noqa: E731
            add(L, f"audio:{cond}", f"nPVI match ({tag})",
                nd(g(ref, "rhythm", "npvi_learner"), g(ref, "rhythm", "npvi_ref")),
                nd(b(ref, "rhythm", "npvi_learner"), b(ref, "rhythm", "npvi_ref")))
    def mean(xs):
        xs = [x for x in xs if x is not None and np.isfinite(x)]
        return float(np.mean(xs)) if xs else float("nan")
    extra[L] = dict(
        sentences=len(S),
        cer_native=mean([s.get("cer_native") for s in S]),
        cer_tts=mean([s.get("cer_tts") for s in S]),
        native_word_sf_median=float(np.median(native_words)) if native_words else float("nan"),
        native_words_below_minus3=float(np.mean(np.array(native_words) < -3)) if native_words else float("nan"),
        good_vs_native_syl_corr=mean([get(a["good"], "vs_native", "syl", "corr") for a in A]),
        good_vs_tts_syl_corr=mean([get(a["good"], "vs_tts", "syl", "corr") for a in A]),
        good_vs_native_dtw_corr=mean([get(a["good"], "vs_native", "dtw", "corr") for a in A]),
        good_vs_native_rhythm_corr=mean([get(a["good"], "vs_native", "rhythm", "corr") for a in A]),
        good_vs_tts_rhythm_corr=mean([get(a["good"], "vs_tts", "rhythm", "corr") for a in A]),
        native_vs_tts_syl_corr=mean([get(s.get("native_vs_tts"), "syl", "corr") for s in S]),
        tone_agree_native=mean([get(a["good"], "self", "tone_agree") / get(a["good"], "self", "tone_pairs")
                                for a in A if get(a["good"], "self", "tone_pairs")]),
        tone_agree_tts=mean([s["ref_tts_self"]["tone_agree"] / s["ref_tts_self"]["tone_pairs"]
                             for s in S if get(s.get("ref_tts_self"), "tone_pairs")]),
        seconds=r.get("seconds"),
    )

print("| lang | error | measure | AUC | 95% CI | n good / bad |")
print("|---|---|---|---|---|---|")
for x in rows:
    print(f"| {x['lang']} | {x['group']} | {x['measure']} | {x['auc']:.2f} | {x['lo']:.2f}–{x['hi']:.2f} | {x['n_good']}/{x['n_bad']} |")
print()
print("| lang | " + " | ".join(next(iter(extra.values())).keys()) + " |")
print("|---|" + "---|" * len(next(iter(extra.values()))))
for L, e in extra.items():
    print(f"| {L} | " + " | ".join(f"{v:.3f}" if isinstance(v, float) else str(v) for v in e.values()) + " |")
print()
print("| lang | error | threshold (GOP-SF) | detection | native words flagged |")
print("|---|---|---|---|---|")
for o in ops:
    print(f"| {o['lang']} | {o['error']} | {o['threshold']} | {o['detection']:.2f} | {o['native_false_alarm']:.2f} |")
json.dump(dict(rows=rows, extra=extra, operating_points=ops), open(sys.argv[1].rsplit("/", 1)[0] + "/summary.json", "w"), indent=1)
