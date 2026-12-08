"""Fetch a deterministic FLEURS test sample for one language (audio + references).

Same rule as ../fleurs_fetch.py (the African study): distinct sentence ids ordered by
sha1(id), first recording (by file name) of each id. With --sids-from, the sentence ids of an
earlier result file come first, in their order, so the earlier fixed sample is an exact prefix
(this is how the French sample of the Lingala study is reproduced); the rest is filled in
sha1 order.

Usage: python3 -I fetch_fleurs.py <fleurs_dir e.g. sw_ke> N <work_dir> [--sids-from old.json]
Writes <work_dir>/<fleurs_dir>/sample.json and <work_dir>/<fleurs_dir>/test/*.wav.
The tarball and TSV are untrusted data: only members whose base name exactly matches a sampled
file name are extracted, under that fixed name; nothing is executed."""
import hashlib, json, os, sys, tarfile, urllib.request

args = sys.argv[1:]
first = []
if "--sids-from" in args:
    i = args.index("--sids-from")
    old = json.load(open(args[i + 1]))
    first = [str(r.get("sid", r.get("id"))) for r in old["rows"]]
    del args[i:i + 2]
d, n, work = args[0], int(args[1]), args[2]
base = f"https://huggingface.co/datasets/google/fleurs/resolve/main/data/{d}"
out = os.path.join(work, d)
os.makedirs(os.path.join(out, "test"), exist_ok=True)

tsv = urllib.request.urlopen(base + "/test.tsv", timeout=120).read().decode("utf-8")
rows = {}
for line in tsv.splitlines():
    p = line.split("\t")
    if len(p) < 7:
        continue
    rows.setdefault(p[0], []).append(dict(sid=p[0], file=p[1], raw=p[2], norm=p[3],
                                          samples=int(p[5]) if p[5].isdigit() else 0, gender=p[6]))
order = [s for s in first if s in rows]
order += [s for s in sorted(rows, key=lambda s: hashlib.sha1(s.encode()).hexdigest()) if s not in set(order)]
ids = order[:n]
sample = [sorted(rows[i], key=lambda r: r["file"])[0] for i in ids]
want = {r["file"] for r in sample}
got = set()
with urllib.request.urlopen(base + "/audio/test.tar.gz", timeout=600) as resp:
    with tarfile.open(fileobj=resp, mode="r|gz") as tf:
        for m in tf:
            name = os.path.basename(m.name)
            if m.isfile() and name in want and name not in got:
                with open(os.path.join(out, "test", name), "wb") as f:
                    f.write(tf.extractfile(m).read())
                got.add(name)
                if got == want:
                    break
sample = [r for r in sample if r["file"] in got]
for r in sample:
    r["source"] = f"google/fleurs {d} test"
json.dump(sample, open(os.path.join(out, "sample.json"), "w"), ensure_ascii=False, indent=1)
print(d, "sentences", len(rows), "sample", len(sample), "missing", len(want - got),
      "prefix_from_old", len([s for s in first if s in rows][:n]),
      "audio_sec %.0f" % (sum(r["samples"] for r in sample) / 16000))
