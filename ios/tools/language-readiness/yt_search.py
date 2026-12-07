"""YouTube search sampling without an API key (search pages only; watch pages are
bot-walled from this IP). For each query: estimatedResults with and without the
"Subtitles/CC" filter, and per-result metadata incl. the CC badge.
Usage: python -I yt_search.py out.json "q1" "q2" ...   (untrusted HTML: parsed only)"""
import json, re, sys, time, urllib.parse, urllib.request

out = sys.argv[1]
queries = sys.argv[2:]
UA = {"User-Agent": "Mozilla/5.0", "Accept-Language": "en-US,en;q=0.8"}
CC_FILTER = "EgIoAQ%3D%3D"  # search filter: Features -> Subtitles/CC

def get(url):
    req = urllib.request.Request(url, headers=UA)
    with urllib.request.urlopen(req, timeout=30) as r:
        return r.read().decode("utf-8", "replace")

def initial_data(html):
    m = re.search(r"var ytInitialData\s*=\s*(\{.+?\})\s*;\s*</script>", html, re.S)
    return json.loads(m.group(1)) if m else {}

def walk(o, key, acc):
    if isinstance(o, dict):
        for k, v in o.items():
            if k == key:
                acc.append(v)
            else:
                walk(v, key, acc)
    elif isinstance(o, list):
        for v in o:
            walk(v, key, acc)
    return acc

def text(x):
    if not x:
        return ""
    if "simpleText" in x:
        return x["simpleText"]
    return "".join(r.get("text", "") for r in x.get("runs", []))

def parse(html):
    est = re.search(r'"estimatedResults":"(\d+)"', html)
    vids = []
    for vr in walk(initial_data(html), "videoRenderer", []):
        badges = [b.get("metadataBadgeRenderer", {}).get("label") for b in vr.get("badges", [])]
        vids.append(dict(id=vr.get("videoId"), title=text(vr.get("title")), channel=text(vr.get("ownerText")),
                         views=text(vr.get("viewCountText")), length=text(vr.get("lengthText")),
                         published=text(vr.get("publishedTimeText")), badges=[b for b in badges if b]))
    return (int(est.group(1)) if est else None), vids

res = {}
for q in queries:
    base = "https://www.youtube.com/results?search_query=" + urllib.parse.quote_plus(q)
    e_all, v_all = parse(get(base)); time.sleep(1)
    e_cc, v_cc = parse(get(base + "&sp=" + CC_FILTER)); time.sleep(1)
    res[q] = dict(est_all=e_all, est_cc=e_cc, videos=v_all, cc_videos=v_cc)
    print(f"{q!r}: est_all={e_all} est_cc={e_cc} results={len(v_all)} cc_badge={sum('CC' in v['badges'] for v in v_all)} cc_filter_results={len(v_cc)}", flush=True)
json.dump(res, open(out, "w"), ensure_ascii=False, indent=1)
