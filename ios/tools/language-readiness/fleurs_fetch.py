"""Pick a deterministic sample of FLEURS test utterances for one language and extract just those
audio files by streaming the test tarball (nothing else is kept).
Sampling: distinct sentence ids ordered by sha1(id); the first recording (by file name) of each id.
Usage: python -I fleurs_fetch.py <fleurs_dir e.g. sw_ke> N <work_dir>
Writes <work_dir>/<fleurs_dir>/sample.json and <work_dir>/<fleurs_dir>/test/*.wav
The tarball and TSV are untrusted data: only member names that exactly match sampled file names are
extracted, written under a fixed name, never executed."""
import hashlib, io, json, os, sys, tarfile, urllib.request

d, n, work = sys.argv[1], int(sys.argv[2]), sys.argv[3]
base = f"https://huggingface.co/datasets/google/fleurs/resolve/main/data/{d}"
out = os.path.join(work, d)
os.makedirs(os.path.join(out, "test"), exist_ok=True)

tsv = urllib.request.urlopen(base + "/test.tsv", timeout=60).read().decode("utf-8")
rows = {}
for line in tsv.splitlines():
    p = line.split("\t")
    if len(p) < 7:
        continue
    rows.setdefault(p[0], []).append(dict(sid=p[0], file=p[1], raw=p[2], norm=p[3], samples=int(p[5]) if p[5].isdigit() else 0, gender=p[6]))
ids = sorted(rows, key=lambda s: hashlib.sha1(s.encode()).hexdigest())[:n]
sample = [sorted(rows[i], key=lambda r: r["file"])[0] for i in ids]
want = {r["file"] for r in sample}
got = set()
with urllib.request.urlopen(base + "/audio/test.tar.gz", timeout=300) as resp:
    with tarfile.open(fileobj=resp, mode="r|gz") as tf:
        for m in tf:
            name = os.path.basename(m.name)
            if m.isfile() and name in want and name not in got:
                data = tf.extractfile(m).read()
                with open(os.path.join(out, "test", name), "wb") as f:
                    f.write(data)
                got.add(name)
                if got == want:
                    break
missing = want - got
sample = [r for r in sample if r["file"] in got]
json.dump(sample, open(os.path.join(out, "sample.json"), "w"), ensure_ascii=False, indent=1)
print(d, "sentences", len(rows), "sample", len(sample), "missing", len(missing),
      "audio_sec %.0f" % (sum(r["samples"] for r in sample) / 16000))
