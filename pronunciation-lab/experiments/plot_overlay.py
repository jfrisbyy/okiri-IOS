"""Render the shadowing card's pitch-line overlay from real data, through the public API.

Usage: python3 -I experiments/plot_overlay.py FLEURS_DIR MODELS_DIR LANG SENTENCE_ID OUT.png OUT.json
Speaker A plays the learner (native, then the same audio flattened); speaker B is the reference.
"""
import csv
import json
import os
import sys

import numpy as np
import soundfile as sf

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from okiri_pron import acoustic, simulate  # noqa: E402
from okiri_pron.api import PronunciationScorer  # noqa: E402
from okiri_pron.feedback import Confidence  # noqa: E402

fleurs, models, lang, sid, out_png, out_json = sys.argv[1:7]
rows = [r for r in csv.reader(open(os.path.join(fleurs, "dev.tsv")), delimiter="\t", quoting=csv.QUOTE_NONE)
        if r[0] == sid]
A, _ = sf.read(os.path.join(fleurs, "dev", rows[0][1]), dtype="float32")
B, _ = sf.read(os.path.join(fleurs, "dev", rows[1][1]), dtype="float32")
txt = rows[0][2]
be = acoustic.MMSBackend(os.path.join(models, "mms-1b-all"), threads=4)
sc = PronunciationScorer(be, calibrated={lang: Confidence.INDICATIVE})
f0, sp, ap = simulate.world_analyse(A, 16000)
flat = simulate.world_synth(simulate.scale_pitch_range(f0, 0.0), sp, ap, 16000)
good = sc.score(A, txt, lang, reference_audio=B)
bad = sc.score(flat, txt, lang, reference_audio=B)
json.dump({"text": txt, "native_learner": good.to_dict(), "flattened_learner": bad.to_dict()},
          open(out_json, "w"), ensure_ascii=False, indent=1, default=float)

import matplotlib  # noqa: E402
matplotlib.use("Agg")
import matplotlib.pyplot as plt  # noqa: E402

fig, axes = plt.subplots(2, 1, figsize=(11, 5.6), sharex=True, sharey=True)
for ax, res, title in [(axes[0], good, "Learner = another native speaker"),
                       (axes[1], bad, "Learner = same audio, pitch flattened")]:
    n = min(len(res.syllables), 22)
    xs = np.arange(n)
    ref = [s.ref_pitch for s in res.syllables[:n]]
    lrn = [s.pitch for s in res.syllables[:n]]
    ax.plot(xs, [np.nan if v is None else v for v in ref], "-o", color="#2a6fdb", label="native", lw=2)
    ax.plot(xs, [np.nan if v is None else v for v in lrn], "-o", color="#e07a1f", label="you", lw=2)
    if res.tone and res.tone.get("per_syllable"):
        for x, s, ok in zip(xs, res.syllables[:n], res.tone["per_syllable"][:n]):
            ax.annotate(s.tone or "", (x, 4.2), ha="center", fontsize=8,
                        color="#2e8b57" if ok is not None and ok > 0.5 else "#999999")
    ax.set_xticks(xs, [s.text for s in res.syllables[:n]], fontsize=9)
    ax.axhline(0, color="#cccccc", lw=0.8)
    m = res.melody or {}
    ax.set_title(f"{title} — melody corr {m.get('corr', float('nan')):.2f}, range ratio "
                 f"{m.get('range_ratio', float('nan')):.2f}. “{res.messages[-1] if res.messages else ''}”", fontsize=9)
    ax.set_ylabel("semitones re speaker median")
    ax.set_ylim(-6, 5)
axes[0].legend(loc="lower right", fontsize=8)
fig.tight_layout()
fig.savefig(out_png, dpi=110)
print(good.messages, bad.messages)
