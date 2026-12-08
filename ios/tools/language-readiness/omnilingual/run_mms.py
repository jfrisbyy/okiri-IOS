"""MMS-1b-all (CC-BY-NC; measurement only) with a language adapter on prepared samples.
Same decoding as ../run_mms_multi.py (greedy CTC, CPU) so the numbers match the earlier study.

Usage: python3 -I run_mms.py <mms_model_dir> <out_dir> <work_dir>/<dataset>:<adapter> [...] [--threads 2] [--limit N]
<mms_model_dir> holds facebook/mms-1b-all base files plus adapter.<code>.safetensors per adapter.
Writes <out_dir>/mms_<dataset>.json (same row format as run_omni_ctc.py); score with score.py."""
import json, os, resource, sys, time
import numpy as np, soundfile as sf, torch
from transformers import Wav2Vec2ForCTC, AutoProcessor

a = sys.argv[1:]
threads, limit = 2, 0
if "--threads" in a:
    i = a.index("--threads"); threads = int(a[i + 1]); del a[i:i + 2]
if "--limit" in a:
    i = a.index("--limit"); limit = int(a[i + 1]); del a[i:i + 2]
model_dir, out_dir, pairs = a[0], a[1], a[2:]
torch.set_num_threads(threads)
proc = AutoProcessor.from_pretrained(model_dir, target_lang="eng")
model = Wav2Vec2ForCTC.from_pretrained(model_dir, target_lang="eng", ignore_mismatched_sizes=True).eval()
os.makedirs(out_dir, exist_ok=True)
for p in pairs:
    d, code = p.rsplit(":", 1)
    name = os.path.basename(d.rstrip("/"))
    proc.tokenizer.set_target_lang(code)
    model.load_adapter(code)
    with torch.no_grad():
        model(**proc(np.zeros(16000, dtype=np.float32), sampling_rate=16000, return_tensors="pt"))
    sample = json.load(open(os.path.join(d, "sample.json")))
    sample = sample[:limit] if limit else sample
    rows, tot_audio, tot_sec = [], 0.0, 0.0
    for r in sample:
        wav, sr = sf.read(os.path.join(d, "test", r["file"]), dtype="float32", always_2d=True)
        wav = wav.mean(1); assert sr == 16000
        t = time.time()
        with torch.no_grad():
            ids = torch.argmax(model(**proc(wav, sampling_rate=16000, return_tensors="pt")).logits, dim=-1)[0]
        hyp = proc.decode(ids); el = time.time() - t
        tot_audio += len(wav) / sr; tot_sec += el
        rows.append(dict(sid=r["sid"], ref=r["raw"], hyp=hyp, audio_sec=len(wav) / sr, sec=el))
    res = dict(model="facebook/mms-1b-all", tag="mms", adapter=code, threads=threads, dataset=name,
               source=sample[0].get("source", "") if sample else "", n=len(rows),
               audio_seconds=tot_audio, seconds=tot_sec, rtf=tot_sec / max(tot_audio, 1e-9),
               max_rss_mb=resource.getrusage(resource.RUSAGE_SELF).ru_maxrss / 1024, rows=rows)
    json.dump(res, open(os.path.join(out_dir, f"mms_{name}.json"), "w"), ensure_ascii=False, indent=1)
    print("mms", code, name, "n=%d audio=%.0fs RTF=%.3f" % (len(rows), tot_audio, res["rtf"]), flush=True)
