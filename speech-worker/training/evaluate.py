"""WER/CER of the worker's recogniser on evaluation manifests.

Runs the serving path (Engine.caption: silence windows, CTC greedy, word
grouping), so the number is what learners would get, not a bare model call.

  # FLEURS Lingala test split
  python -I training/prepare_manifest.py fleurs --tsv DL/ln_cd/test.tsv \
      --audio-dir DL/ln_cd/test --out manifests/fleurs_ln_test.jsonl
  # Okiri's held-out clips (hash-assigned in the store, never trained on)
  python -I training/prepare_manifest.py store --lang ln --split heldout \
      --out manifests/okiri_ln_heldout.jsonl
  # Baseline MMS adapter vs our fine-tuned one
  python -I training/evaluate.py --lang ln --name mms-lin \
      manifests/fleurs_ln_test.jsonl manifests/okiri_ln_heldout.jsonl
  python -I training/evaluate.py --lang ln --name okiri-lin-v1 --adapter-path runs/lin-adapter-v1 \
      manifests/fleurs_ln_test.jsonl manifests/okiri_ln_heldout.jsonl

Writes results/eval_<name>.json with corpus WER/CER per manifest, real-time
factor and per-utterance rows.
"""
from __future__ import annotations

import argparse
import json
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT))


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("manifests", nargs="+")
    ap.add_argument("--lang", required=True)
    ap.add_argument("--name", required=True)
    ap.add_argument("--adapter-path", default="")
    ap.add_argument("--config")
    ap.add_argument("--limit", type=int, default=0)
    ap.add_argument("--out", default="")
    a = ap.parse_args()

    import soundfile as sf

    from okiri_speech.audio import resample, to_mono
    from okiri_speech.config import load_config
    from okiri_speech.engine import Engine
    from okiri_speech.text import cer, wer

    overrides = {}
    if a.adapter_path:
        cfg0 = load_config(a.config)
        overrides[f"asr.languages.{a.lang}"] = {"adapter": cfg0.asr_language(a.lang).adapter,
                                                "adapter_path": a.adapter_path}
    cfg = load_config(a.config, overrides=overrides)
    eng = Engine(cfg)
    sr = cfg.asr.sample_rate
    report = {"name": a.name, "lang": a.lang, "model": cfg.asr.base_model,
              "adapter": cfg.asr_language(a.lang).adapter, "adapter_path": a.adapter_path, "sets": {}}
    for m in a.manifests:
        rows = [json.loads(line) for line in open(m, encoding="utf-8") if line.strip()]
        if a.limit:
            rows = rows[: a.limit]
        refs, hyps, out_rows, audio_s, comp = [], [], [], 0.0, 0.0
        for r in rows:
            audio, r_sr = sf.read(r["audio_path"], dtype="float32", always_2d=False)
            audio = resample(to_mono(audio), r_sr, sr)
            t0 = time.perf_counter()
            res = eng.caption(audio, a.lang)
            comp += time.perf_counter() - t0
            audio_s += len(audio) / sr
            hyp = " ".join(s.text for s in res.segments)
            refs.append(r["text"]); hyps.append(hyp)
            out_rows.append({"clip_id": r.get("clip_id"), "ref": r["text"], "hyp": hyp})
        report["sets"][Path(m).stem] = {
            "n": len(rows), "audio_s": round(audio_s, 1), "wer": round(wer(refs, hyps), 4),
            "cer": round(cer(refs, hyps), 4), "real_time_factor": round(comp / max(audio_s, 1e-9), 3),
            "rows": out_rows}
        print(f"{Path(m).stem}: n={len(rows)} WER {report['sets'][Path(m).stem]['wer']:.4f} "
              f"CER {report['sets'][Path(m).stem]['cer']:.4f}", flush=True)
    out = Path(a.out or ROOT / "results" / f"eval_{a.name}.json")
    out.parent.mkdir(parents=True, exist_ok=True)
    json.dump(report, open(out, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
    print("wrote", out)


if __name__ == "__main__":
    main()
