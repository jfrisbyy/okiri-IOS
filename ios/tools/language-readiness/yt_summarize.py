"""Summarise yt_search.py outputs (one JSON per language) into yt_summary.json.
Usage: python -I yt_summarize.py <yt_dir> out.json
Per language: median estimatedResults over its queries, the Subtitles/CC share (sum of CC estimates / sum of all),
unique videos and channels on the first pages, median views, CC-badged videos."""
import json, os, re, statistics, sys
NAMES = {"swahili":"Swahili","yoruba":"Yoruba","hausa":"Hausa","igbo":"Igbo","zulu":"Zulu","xhosa":"Xhosa","somali":"Somali","wolof":"Wolof",
 "lingala":"Lingala","luganda":"Luganda","nyanja":"Nyanja","shona":"Shona","nso":"Northern Sotho","oromo":"Oromo","fula":"Fula","kamba":"Kamba",
 "luo":"Luo","umbundu":"Umbundu","afrikaans":"Afrikaans","kea":"Kabuverdianu","twi":"Twi/Akan","kinyarwanda":"Kinyarwanda","kikuyu":"Kikuyu",
 "ewe":"Ewe","bambara":"Bambara","kongo":"Kongo","tshiluba":"Tshiluba","malagasy":"Malagasy","tswana":"Tswana","sesotho":"Sesotho"}
def views(s):
    m = re.match(r"([\d.,]+)\s*([KMB]?)", s or "")
    if not m: return None
    v = float(m.group(1).replace(",", "")); return int(v * {"": 1, "K": 1e3, "M": 1e6, "B": 1e9}[m.group(2)])
out = {}
for f, n in NAMES.items():
    p = os.path.join(sys.argv[1], f + ".json")
    if not os.path.exists(p): continue
    d = json.load(open(p)); ests = []; cc = 0; allv = 0; vids = {}; q = {}
    for query, r in d.items():
        if r["est_all"] is not None: ests.append(r["est_all"])
        cc += r["est_cc"] or 0; allv += r["est_all"] or 0
        q[query] = dict(all=r["est_all"], cc=r["est_cc"])
        for v in r["videos"]: vids[v["id"]] = v
    vs = [views(v["views"]) for v in vids.values() if views(v["views"]) is not None]
    out[n] = dict(queries=q, median_est=int(statistics.median(ests)) if ests else 0, cc_share=round(cc / allv, 4) if allv else None,
                  unique_videos=len(vids), channels=len({v["channel"] for v in vids.values()}),
                  median_views=int(statistics.median(vs)) if vs else None, cc_badged=sum("CC" in v["badges"] for v in vids.values()))
json.dump(out, open(sys.argv[2], "w"), indent=1, ensure_ascii=False)
for n, r in out.items(): print(f"{n:<16}{r['median_est']:>10}  cc {r['cc_share']}  videos {r['unique_videos']} ch {r['channels']} medviews {r['median_views']} ccbadge {r['cc_badged']}")
