"""Pick 40 CMU Haitian Creole utterances: Haitian-born speakers only (region codes N/W/E/S),
ordered by SHA-1 of the utterance id, at most one per speaker.
Usage: python -I select_ht.py txt.done.data N out.json"""
import re, sys, json, hashlib
src, n, out = sys.argv[1], int(sys.argv[2]), sys.argv[3]
rows = []
for line in open(src, encoding="utf-8", errors="replace"):
    m = re.match(r'\(\s*(\S+)\s+"(.*)"\s*\)\s*$', line.strip())
    if not m: continue
    uid, text = m.group(1), m.group(2).strip()
    spk = uid.split("_")[0]
    if len(spk) == 4 and spk[2] in "MF" and spk[3] in "NWES":
        rows.append(dict(uid=uid, spk=spk, text=text))
rows.sort(key=lambda r: hashlib.sha1(r["uid"].encode()).hexdigest())
seen, pick = set(), []
for r in rows:
    if r["spk"] in seen: continue
    seen.add(r["spk"]); pick.append(r)
    if len(pick) == n: break
print("haitian-born utterances", len(rows), "speakers", len({r['spk'] for r in rows}), "picked", len(pick))
json.dump(pick, open(out, "w"), ensure_ascii=False, indent=1)
