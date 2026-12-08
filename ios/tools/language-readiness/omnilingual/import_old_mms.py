"""Convert an earlier MMS result file (../results/mms_fr.json, ../results/african/mms_<code>.json)
into this folder's row format, after checking that its sentence ids are exactly the first N
utterances of the new sample (so both models are scored on identical audio).

Usage: python3 -I import_old_mms.py <old.json> <work_dir>/<dataset> <out_dir>
Writes <out_dir>/mms_<dataset>.json with tag "mms" and rtf from the old run (CPU, 4 threads)."""
import json, os, sys
old_f, d, out_dir = sys.argv[1:4]
old = json.load(open(old_f))
name = os.path.basename(d.rstrip("/"))
sample = json.load(open(os.path.join(d, "sample.json")))
old_ids = [str(r.get("sid", r.get("id"))) for r in old["rows"]]
new_ids = [str(r["sid"]) for r in sample[:len(old_ids)]]
assert old_ids == new_ids, f"{name}: earlier sample is not a prefix of the new one"
for r, s in zip(old["rows"], sample):
    assert r["ref"] == s["raw"], f"{name}: reference text differs for {r.get('sid')}"
audio = old.get("audio_seconds") or sum(s["samples"] for s in sample[:len(old_ids)]) / 16000
rows = [dict(sid=str(r.get("sid", r.get("id"))), ref=r["ref"], hyp=r["hyp"]) for r in old["rows"]]
res = dict(model="facebook/mms-1b-all", tag="mms", adapter=old.get("adapter", old.get("lang")), dataset=name,
           source=f"earlier run: {old_f.split('language-readiness/')[-1]}", n=len(rows), audio_seconds=audio,
           seconds=old.get("seconds"), rtf=(old["seconds"] / audio) if old.get("seconds") else None, rows=rows)
os.makedirs(out_dir, exist_ok=True)
json.dump(res, open(os.path.join(out_dir, f"mms_{name}.json"), "w"), ensure_ascii=False, indent=1)
print(name, "imported", len(rows), "utterances; WER (old) %.3f" % old["wer"])
