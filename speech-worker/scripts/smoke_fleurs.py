"""CPU smoke run on a few FLEURS Lingala test utterances.

Measures, through the worker's own pipelines (not a bare model call):
  1. batch captioning: WER/CER and real-time factor (model load excluded);
  2. word timestamps: greedy CTC word times vs forced alignment of the reference;
  3. chunked near-real-time recognition: WER of the streamed text, compute per chunk;
  4. TTS: real-time factor, and intelligibility as ASR WER on the synthesised audio;
  5. code-switch: Lingala + French (MMS-TTS) + Lingala, does the native run land on the French?

Usage (downloads are untrusted data: keep them in their own folder, run with -I):
  python -I scripts/smoke_fleurs.py --fleurs-dir DL/fleurs --tsv DL/fleurs/test.tsv \
      --n 10 --out results/smoke_cpu.json [--config my.toml]

--fleurs-dir holds the extracted test/*.wav files. Model ids come from the config;
point them at local folders with OKIRI_SPEECH__ASR__BASE_MODEL etc.
"""
from __future__ import annotations

import argparse
import csv
import hashlib
import json
import os
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT))

import numpy as np  # noqa: E402
import soundfile as sf  # noqa: E402

from okiri_speech.audio import resample  # noqa: E402
from okiri_speech.config import load_config  # noqa: E402
from okiri_speech.engine import Engine  # noqa: E402
from okiri_speech.text import cer, normalize, wer  # noqa: E402

FR_SENTENCES = ["je ne sais pas comment dire", "le marché du samedi"]


def read_tsv(path: str) -> list[dict]:
    rows = []
    with open(path, encoding="utf-8") as fh:
        for r in csv.reader(fh, delimiter="\t", quoting=csv.QUOTE_NONE):
            if len(r) >= 3:
                rows.append({"sid": r[0], "file": r[1], "raw": r[2]})
    return rows


def pick(rows: list[dict], n: int, prefer: list[str]) -> list[dict]:
    """One recording per sentence; the sentences from the 7 Dec measurement first."""
    by_sid: dict[str, dict] = {}
    for r in rows:
        by_sid.setdefault(r["sid"], r)
    order = [s for s in prefer if s in by_sid]
    rest = sorted((s for s in by_sid if s not in order),
                  key=lambda s: hashlib.sha256(s.encode()).hexdigest())
    return [by_sid[s] for s in (order + rest)[:n]]


def load(path: Path, sr: int) -> np.ndarray:
    a, r = sf.read(str(path), dtype="float32", always_2d=False)
    if a.ndim == 2:
        a = a.mean(axis=1)
    return resample(a, r, sr)


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--fleurs-dir", required=True)
    ap.add_argument("--tsv", required=True)
    ap.add_argument("--n", type=int, default=10)
    ap.add_argument("--prefer", default=str(ROOT.parent / "ios/tools/language-readiness/results/mms_ln.json"))
    ap.add_argument("--out", default=str(ROOT / "results/smoke_cpu.json"))
    ap.add_argument("--config", default=None)
    ap.add_argument("--skip", default="", help="comma list of: stream,tts,codeswitch,align")
    args = ap.parse_args()
    skip = set(filter(None, args.skip.split(",")))

    cfg = load_config(args.config)
    sr = cfg.asr.sample_rate
    eng = Engine(cfg)
    prefer = []
    if os.path.exists(args.prefer):
        prefer = [r["sid"] for r in json.load(open(args.prefer, encoding="utf-8"))["rows"]]
    sample = pick(read_tsv(args.tsv), args.n, prefer)
    audios = [load(Path(args.fleurs_dir) / "test" / r["file"], sr) for r in sample]
    total_audio = sum(len(a) for a in audios) / sr
    report: dict = {"config": {"asr": cfg.asr.base_model, "device": cfg.asr.device,
                               "threads": cfg.asr.torch_threads},
                    "n": len(sample), "audio_s": round(total_audio, 1), "cpu_count": os.cpu_count()}

    # 0. model load
    t0 = time.perf_counter()
    eng.recognizer.load()
    eng.recognizer.recognize(audios[0][: sr], "ln")  # warm-up + adapter load
    report["model_load_s"] = round(time.perf_counter() - t0, 1)
    print(f"model loaded in {report['model_load_s']} s", flush=True)

    # 1. captioning
    refs, hyps, rows, compute = [], [], [], 0.0
    for r, a in zip(sample, audios):
        res = eng.caption(a, "ln")
        compute += res.compute_s
        hyp = " ".join(s.text for s in res.segments)
        refs.append(r["raw"]); hyps.append(hyp)
        rows.append({"sid": r["sid"], "ref": r["raw"], "hyp": hyp,
                     "segments": len(res.segments), "rtf": round(res.rtf, 3)})
        print(f"  {r['sid']}: rtf {res.rtf:.2f}  {hyp[:70]}", flush=True)
    report["caption"] = {"wer": round(wer(refs, hyps), 4), "cer": round(cer(refs, hyps), 4),
                         "compute_s": round(compute, 1),
                         "real_time_factor": round(compute / total_audio, 3), "rows": rows}
    print("caption", {k: v for k, v in report["caption"].items() if k != "rows"}, flush=True)

    # 2. timestamps: greedy word times vs forced alignment of the reference text
    if "align" not in skip:
        import difflib
        diffs, n_cmp = [], 0
        for r, a in zip(sample, audios):
            al = eng.align(a, "ln", normalize(r["raw"]))
            got = eng.recognizer.recognize(a, "ln").words
            A = [w.text for w in al]
            B = [normalize(w.text) for w in got]
            sm = difflib.SequenceMatcher(a=A, b=B, autojunk=False)
            for blk in sm.get_matching_blocks():  # words recognised exactly, paired in order
                for i in range(blk.size):
                    x, y = al[blk.a + i], got[blk.b + i]
                    diffs += [abs(x.start - y.start), abs(x.end - y.end)]
                    n_cmp += 1
        report["timestamps"] = {"words_compared": n_cmp,
                                "mean_abs_boundary_diff_s": round(float(np.mean(diffs)), 3),
                                "p90_abs_boundary_diff_s": round(float(np.percentile(diffs, 90)), 3)}
        print("timestamps", report["timestamps"], flush=True)

    # 3. streaming in 0.5 s chunks
    if "stream" not in skip:
        chunk_s = 0.5
        s_refs, s_hyps, per_chunk, finals_lag = [], [], [], []
        for k, (r, a) in enumerate(zip(sample[:4], audios[:4])):
            sid = f"smoke-{k:04d}"
            words, step = [], int(chunk_s * sr)
            for i in range(0, len(a), step):
                last = i + step >= len(a)
                res = eng.stream_chunk(sid, "ln", a[i:i + step], final=last)
                per_chunk.append(res.compute_s)
                now = min(len(a), i + step) / sr
                for w in res.final:
                    finals_lag.append(now - w.end)
                words += res.final
            s_refs.append(r["raw"]); s_hyps.append(" ".join(w.text for w in words))
        report["streaming"] = {
            "chunk_s": chunk_s, "utterances": len(s_refs),
            "wer": round(wer(s_refs, s_hyps), 4), "cer": round(cer(s_refs, s_hyps), 4),
            "batch_wer_same_utts": round(wer(refs[:4], hyps[:4]), 4),
            "compute_per_chunk_mean_s": round(float(np.mean(per_chunk)), 3),
            "compute_per_chunk_p90_s": round(float(np.percentile(per_chunk, 90)), 3),
            "word_final_after_end_mean_s": round(float(np.mean(finals_lag)), 3),
            "commit_lag_s": cfg.streaming.commit_lag_s, "max_buffer_s": cfg.streaming.max_buffer_s,
        }
        print("streaming", report["streaming"], flush=True)

    # 4. TTS
    if "tts" not in skip:
        tts_rows, t_refs, t_hyps, t_audio, t_comp = [], [], [], 0.0, 0.0
        for r in sample[:5]:
            text = normalize(r["raw"])
            t0 = time.perf_counter()
            wav, out_sr = eng.tts.synthesize(text, "ln")
            dt = time.perf_counter() - t0
            if t_comp == 0.0:  # first call includes model load
                t0 = time.perf_counter(); wav, out_sr = eng.tts.synthesize(text, "ln")
                dt = time.perf_counter() - t0
            dur = len(wav) / out_sr
            t_audio += dur; t_comp += dt
            back = resample(wav, out_sr, sr)
            hyp = eng.caption(back, "ln").to_dict()["text"]
            t_refs.append(text); t_hyps.append(hyp)
            tts_rows.append({"sid": r["sid"], "text": text, "audio_s": round(dur, 2),
                             "compute_s": round(dt, 2), "asr_back": hyp})
        report["tts"] = {"model": cfg.tts_language("ln").model,
                         "licence": cfg.tts_language("ln").licence,
                         "real_time_factor": round(t_comp / t_audio, 3),
                         "asr_roundtrip_wer": round(wer(t_refs, t_hyps), 4),
                         "asr_roundtrip_cer": round(cer(t_refs, t_hyps), 4), "rows": tts_rows}
        print("tts", {k: v for k, v in report["tts"].items() if k != "rows"}, flush=True)

    # 5. code-switch: Lingala + French TTS + Lingala
    if "codeswitch" not in skip and "fr" in cfg.tts.languages:
        cs_rows = []
        for k in range(2):
            a1, a2 = audios[2 * k], audios[2 * k + 1]
            fr, fr_sr = eng.tts.synthesize(FR_SENTENCES[k], "fr")
            fr = resample(fr, fr_sr, sr)
            fr = fr / (np.abs(fr).max() + 1e-9) * (np.abs(a1).max() + 1e-9)  # match level
            gap = np.zeros(int(0.3 * sr), dtype=np.float32)
            mixed = np.concatenate([a1, gap, fr, gap, a2])
            fr_start = (len(a1) + len(gap)) / sr
            fr_end = fr_start + len(fr) / sr
            res = eng.codeswitch(mixed, "ln", "fr")
            native = [r_ for r_ in res["runs"] if r_["kind"] == "native"]
            ov = sum(max(0.0, min(r_["end"], fr_end) - max(r_["start"], fr_start)) for r_ in native)
            native_s = sum(r_["end"] - r_["start"] for r_ in native)
            cs_rows.append({
                "french_span": [round(fr_start, 2), round(fr_end, 2)], "french_text": FR_SENTENCES[k],
                "native_runs": [{k2: r_[k2] for k2 in ("start", "end", "text", "target_score", "native_score")}
                                for r_ in native],
                "runs": [(r_["kind"], r_["start"], r_["end"], r_["text"][:60]) for r_ in res["runs"]],
                "recall": round(ov / (fr_end - fr_start), 3),
                "precision": round(ov / native_s, 3) if native_s else None,
                "compute_s": res["compute_s"], "audio_s": res["duration_s"]})
            print("codeswitch", cs_rows[-1]["recall"], cs_rows[-1]["precision"], cs_rows[-1]["runs"], flush=True)
        report["codeswitch"] = {"native_recognizer": cfg.codeswitch.native_recognizer,
                                "lid": cfg.codeswitch.lid, "rows": cs_rows}

    Path(args.out).parent.mkdir(parents=True, exist_ok=True)
    json.dump(report, open(args.out, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
    print("wrote", args.out)


if __name__ == "__main__":
    main()
