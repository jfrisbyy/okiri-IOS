"""Sample YouTube search results (no API key) and inspect caption tracks.
Usage: python -I yt_sample.py out_dir out.json "query1" "query2" ...
Untrusted HTML is only parsed with regex/json; nothing is executed."""
import json, re, sys, time, urllib.parse, urllib.request, os, random

out_dir, out = sys.argv[1], sys.argv[2]
queries = sys.argv[3:]
UA = {"User-Agent": "Mozilla/5.0", "Accept-Language": "en-US,en;q=0.8"}

def get(url):
    req = urllib.request.Request(url, headers=UA)
    with urllib.request.urlopen(req, timeout=30) as r:
        return r.read().decode("utf-8", "replace")

def player_response(html):
    m = re.search(r"ytInitialPlayerResponse\s*=\s*(\{.+?\})\s*;\s*(?:var|</script>)", html, re.S)
    if not m:
        return None
    try:
        return json.loads(m.group(1))
    except Exception:
        return None

per_query = {}
vids = {}
for q in queries:
    html = get("https://www.youtube.com/results?search_query=" + urllib.parse.quote_plus(q))
    est = re.search(r'"estimatedResults":"(\d+)"', html)
    ids = []
    for v in re.findall(r'"videoRenderer":\{"videoId":"([A-Za-z0-9_-]{11})"', html):
        if v not in ids:
            ids.append(v)
    per_query[q] = dict(estimatedResults=int(est.group(1)) if est else None, ids=ids)
    for v in ids[:12]:
        vids.setdefault(v, q)
    time.sleep(1.0)

details = []
for v, q in list(vids.items()):
    try:
        pr = player_response(get("https://www.youtube.com/watch?v=" + v))
    except Exception as e:
        pr = None
    if not pr:
        details.append(dict(id=v, query=q, error="no player response"))
        continue
    vd = pr.get("videoDetails", {})
    mf = pr.get("microformat", {}).get("playerMicroformatRenderer", {})
    tracks = pr.get("captions", {}).get("playerCaptionsTracklistRenderer", {}).get("captionTracks", [])
    details.append(dict(
        id=v, query=q, title=vd.get("title"), author=vd.get("author"), channelId=vd.get("channelId"),
        lengthSeconds=int(vd.get("lengthSeconds") or 0), viewCount=int(vd.get("viewCount") or 0),
        publishDate=mf.get("publishDate"), category=mf.get("category"),
        isFamilySafe=mf.get("isFamilySafe"),
        tracks=[dict(lang=t.get("languageCode"), kind=t.get("kind", "manual"),
                     name=(t.get("name", {}).get("simpleText") or "".join(x.get("text", "") for x in t.get("name", {}).get("runs", []))))
                for t in tracks]))
    time.sleep(0.7)

json.dump(dict(per_query=per_query, videos=details), open(out, "w"), ensure_ascii=False, indent=1)
ok = [d for d in details if "error" not in d]
print("queries", len(queries), "videos", len(details), "parsed", len(ok))
print("any track", sum(1 for d in ok if d["tracks"]))
print("manual ln", sum(1 for d in ok if any(t["lang"] and t["lang"].startswith("ln") and t["kind"] != "asr" for t in d["tracks"])))
print("asr tracks by lang", {l: sum(1 for d in ok for t in d["tracks"] if t["kind"] == "asr" and t["lang"] == l) for l in set(t["lang"] for d in ok for t in d["tracks"] if t["kind"] == "asr")})
print("manual tracks by lang", {l: sum(1 for d in ok for t in d["tracks"] if t["kind"] != "asr" and t["lang"] == l) for l in set(t["lang"] for d in ok for t in d["tracks"] if t["kind"] != "asr")})
