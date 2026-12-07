#!/usr/bin/env python3 -I
"""Fetch the raw inputs build_ln_frequency.py reads, into an empty scratch folder (untrusted data).

  python3 -I fetch_raw.py RAW_DIR LEXIQUE_DIR

RAW_DIR gets waxal_<split>_<offset>.json (HF datasets-server pages of google/WaxalNLP lin_asr),
fleurs_<split>.tsv (google/fleurs ln_cd) and fw_<split>_<offset>.json (HuggingFaceFW/fineweb-2
lin_Latn). LEXIQUE_DIR gets Lexique415.zip's text file. Polite: one request at a time.
"""
import io, json, os, sys, time, urllib.parse, urllib.request, zipfile

raw, lexdir = sys.argv[1], sys.argv[2]
os.makedirs(raw, exist_ok=True); os.makedirs(lexdir, exist_ok=True)
H = {"User-Agent": "okiri-frequency-fetch/1.0"}

def get(url, tries=5):
    for i in range(tries):
        try:
            with urllib.request.urlopen(urllib.request.Request(url, headers=H), timeout=90) as r:
                return r.read()
        except Exception as e:
            print("retry", url[:90], e, file=sys.stderr); time.sleep(3 * (i + 1))
    raise SystemExit("failed " + url)

def pages(dataset, config, prefix):
    for split in ("train", "validation", "test"):
        off = 0
        while True:
            q = urllib.parse.urlencode(dict(dataset=dataset, config=config, split=split, offset=off, length=100))
            url = "https://datasets-server.huggingface.co/rows?" + q
            try:
                body = get(url, 3)
            except SystemExit:
                break
            d = json.loads(body)
            rows = d.get("rows", [])
            if not rows:
                break
            open(os.path.join(raw, "%s_%s_%d.json" % (prefix, split, off)), "wb").write(body)
            off += len(rows)
            if off >= d.get("num_rows_total", 0):
                break
            time.sleep(0.2)
        print(prefix, split, off, flush=True)

pages("google/WaxalNLP", "lin_asr", "waxal")
for s in ("train", "dev", "test"):
    open(os.path.join(raw, "fleurs_%s.tsv" % s), "wb").write(
        get("https://huggingface.co/datasets/google/fleurs/resolve/main/data/ln_cd/%s.tsv" % s))
pages("HuggingFaceFW/fineweb-2", "lin_Latn", "fw")
z = zipfile.ZipFile(io.BytesIO(get("https://www.lexique.org/databases/Lexique/Lexique415.zip")))
for n in z.namelist():
    if n.lower().endswith((".tsv", ".txt")) and "lexique" in n.lower() and "/" not in n.strip("/"):
        open(os.path.join(lexdir, os.path.basename(n)), "wb").write(z.read(n)); print("lexique", n)
