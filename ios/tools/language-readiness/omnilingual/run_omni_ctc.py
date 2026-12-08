"""Omnilingual ASR CTC model (fairseq2) on prepared samples, greedy CTC decoding, CPU.

Usage: FAIRSEQ2_USER_ASSET_DIR=<cards_dir> python3 -I run_omni_ctc.py <model_card> <out_dir> \
           <work_dir>/<dataset> [<work_dir>/<dataset> ...] [--threads 2] [--dtype fp32|bf16] [--tag name] [--limit N]
- <model_card> is a fairseq2 asset name, e.g. omniASR_CTC_1B_v2 (downloads on first use) or a
  local card whose checkpoint is a file:// path (see README.md, "Local asset cards").
- Each dataset dir holds sample.json + test/*.wav (fetch_fleurs.py / fetch_hf_parquet.py).
- --limit N keeps the first N utterances of each sample (the earlier fixed sample is the prefix).
- --threads: keep threads <= free cores; oversubscribed OpenMP threads slow CPU inference badly.
- CTC models take no language id: one model transcribes every language.
- Preprocessing is the package's own: mono, 16 kHz, then the pipeline's layer-norm
  normalisation (omnilingual_asr.datasets.utils.audio.postprocess_waveform, normalize_audio=True).
Writes <out_dir>/<tag>_<dataset>.json with the hypotheses and timings; score with score.py."""
import json, os, resource, sys, time
import soundfile as sf, torch
from fairseq2.models.hub import load_model
from fairseq2.data.tokenizers.hub import load_tokenizer
from fairseq2.nn.batch_layout import BatchLayout
from omnilingual_asr.datasets.utils.audio import postprocess_waveform

a = sys.argv[1:]
def opt(k, default):
    if k in a:
        i = a.index(k); v = a[i + 1]; del a[i:i + 2]; return v
    return default
limit = int(opt("--limit", "0")); threads = int(opt("--threads", "2")); dtype_name = opt("--dtype", "fp32"); tag = opt("--tag", None)
card, out_dir, dirs = a[0], a[1], a[2:]
tag = tag or card.replace("okiri_", "")
torch.set_num_threads(threads)
dtype = {"fp32": torch.float32, "bf16": torch.bfloat16}[dtype_name]
dev = torch.device("cpu")
t0 = time.time()
model = load_model(card, device=dev, dtype=dtype, mmap=True).eval()  # mmap: lower peak RAM at load
tok = load_tokenizer(card)
decode = tok.create_decoder(skip_special_tokens=True)
print("loaded", card, "%.1fs" % (time.time() - t0), flush=True)
os.makedirs(out_dir, exist_ok=True)

@torch.inference_mode()
def transcribe(wav):
    x = postprocess_waveform(torch.from_numpy(wav), normalize_audio=True, dtype=dtype,
                             spec_aug_p=None, spec_aug_freq_mask_param=0, spec_aug_time_mask_param=0)
    x = x.unsqueeze(0)
    logits, bl = model(x, BatchLayout(x.shape, seq_lens=[x.shape[1]], device=dev))
    ids = logits[0].argmax(-1)
    keep = torch.ones_like(ids, dtype=torch.bool); keep[1:] = ids[1:] != ids[:-1]
    return decode(ids[keep])

# warm-up so the first utterance's time is not dominated by one-off allocation
import numpy as np
transcribe(np.zeros(16000, dtype=np.float32))
for d in dirs:
    name = os.path.basename(d.rstrip("/"))
    sample = json.load(open(os.path.join(d, "sample.json")))
    sample = sample[:limit] if limit else sample
    rows, tot_audio, tot_sec = [], 0.0, 0.0
    for r in sample:
        wav, sr = sf.read(os.path.join(d, "test", r["file"]), dtype="float32", always_2d=True)
        wav = wav.mean(1); assert sr == 16000
        t = time.time(); hyp = transcribe(wav); el = time.time() - t
        tot_audio += len(wav) / sr; tot_sec += el
        rows.append(dict(sid=r["sid"], ref=r["raw"], hyp=hyp, audio_sec=len(wav) / sr, sec=el))
    res = dict(model=card, tag=tag, dtype=dtype_name, threads=threads, dataset=name,
               source=sample[0].get("source", "") if sample else "", n=len(rows),
               audio_seconds=tot_audio, seconds=tot_sec, rtf=tot_sec / max(tot_audio, 1e-9),
               max_rss_mb=resource.getrusage(resource.RUSAGE_SELF).ru_maxrss / 1024, rows=rows)
    json.dump(res, open(os.path.join(out_dir, f"{tag}_{name}.json"), "w"), ensure_ascii=False, indent=1)
    print(tag, name, "n=%d audio=%.0fs RTF=%.3f" % (len(rows), tot_audio, res["rtf"]), flush=True)
