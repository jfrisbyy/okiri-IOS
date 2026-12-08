"""Sample N utterances from one Hugging Face parquet file (audio + transcript) into the same
layout as fetch_fleurs.py, so the runners and the scorer treat every corpus alike.

Usage: python3 -I fetch_hf_parquet.py <parquet_url> <dl_dir> <work_dir> <name> N \
           --text COL [--id COL] [--audio COL] [--source LABEL] [--max-sec 30]
- <dl_dir> is a fresh, empty directory that holds only the downloaded parquet (untrusted data).
- Rows are ordered by sha1(id) (or sha1 of the row index when there is no id column); the first
  N with 1-30 s of audio and a non-empty transcript are kept.
- Audio bytes are decoded with soundfile, mixed to mono and resampled to 16 kHz (torchaudio).
Writes <work_dir>/<name>/sample.json and <work_dir>/<name>/test/<n>.wav."""
import hashlib, io, json, os, sys, urllib.request
import numpy as np, pyarrow.parquet as pq, soundfile as sf

a = sys.argv[1:]
def opt(k, default=None):
    return a[a.index(k) + 1] if k in a else default
url, dl, work, name, n = a[0], a[1], a[2], a[3], int(a[4])
text_col, id_col, audio_col = opt("--text"), opt("--id"), opt("--audio", "audio")
source, max_sec = opt("--source", url), float(opt("--max-sec", "30"))
os.makedirs(dl, exist_ok=True)
pq_path = os.path.join(dl, "data.parquet")
if not os.path.exists(pq_path):
    req = urllib.request.Request(url, headers={"User-Agent": "okiri-asr-eval"})
    with urllib.request.urlopen(req, timeout=1200) as r, open(pq_path + ".part", "wb") as f:
        while True:
            b = r.read(1 << 20)
            if not b:
                break
            f.write(b)
    os.rename(pq_path + ".part", pq_path)

cols = [c for c in (text_col, id_col) if c]
meta = pq.read_table(pq_path, columns=cols).to_pylist()
def key(i):
    rid = str(meta[i][id_col]) if id_col else str(i)
    return hashlib.sha1(rid.encode()).hexdigest()
order = sorted(range(len(meta)), key=key)
tbl = pq.ParquetFile(pq_path)
audio_tbl = tbl.read(columns=[audio_col]).column(audio_col).to_pylist()

out = os.path.join(work, name)
os.makedirs(os.path.join(out, "test"), exist_ok=True)
sample = []
for i in order:
    if len(sample) >= n:
        break
    ref = meta[i][text_col]
    if isinstance(ref, list):
        ref = " ".join(ref)
    ref = (ref or "").strip()
    au = audio_tbl[i]
    if not ref or not au or not au.get("bytes"):
        continue
    wav, sr = sf.read(io.BytesIO(au["bytes"]), dtype="float32", always_2d=True)
    wav = wav.mean(1)
    if sr != 16000:
        import torch, torchaudio.functional as F
        wav = F.resample(torch.from_numpy(wav), sr, 16000).numpy()
    sec = len(wav) / 16000
    if not (1.0 <= sec <= max_sec):
        continue
    rid = str(meta[i][id_col]) if id_col else str(i)
    fn = f"{len(sample):04d}.wav"
    sf.write(os.path.join(out, "test", fn), wav.astype(np.float32), 16000, subtype="PCM_16")
    sample.append(dict(sid=rid, file=fn, raw=ref, samples=len(wav), source=source))
json.dump(sample, open(os.path.join(out, "sample.json"), "w"), ensure_ascii=False, indent=1)
print(name, "rows", len(meta), "sample", len(sample), "audio_sec %.0f" % (sum(r["samples"] for r in sample) / 16000))
