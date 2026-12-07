import json, sys, re, statistics
for f in sys.argv[1:]:
    d = json.load(open(f)); vids = {}; chans = set(); ratios = []
    for q, r in d.items():
        if r["est_all"]: ratios.append((q, r["est_all"], r["est_cc"], (r["est_cc"] or 0) / r["est_all"]))
        for v in r["videos"]:
            vids[v["id"]] = v; chans.add(v["channel"])
    def views(s):
        m = re.match(r"([\d,\.]+)\s*([KMB]?)", s.replace(" ", " ")); 
        if not m: return None
        n = float(m.group(1).replace(",", "")); return n * {"": 1, "K": 1e3, "M": 1e6, "B": 1e9}[m.group(2)]
    vs = [x for x in (views(v["views"]) for v in vids.values()) if x is not None]
    cc = sum("CC" in v["badges"] for v in vids.values())
    print(f, "unique videos", len(vids), "channels", len(chans), "median views", statistics.median(vs) if vs else None, "CC badge", cc)
    for q, a, c, r in ratios: print("   ", q, a, c, "%.2f%%" % (100 * r))
