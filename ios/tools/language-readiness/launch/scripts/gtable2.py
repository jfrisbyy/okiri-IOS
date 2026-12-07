import re, sys, html as H
t = open(sys.argv[1], encoding="utf-8").read()
pat = re.compile(sys.argv[2], re.I)
for ti, tab in enumerate(re.findall(r"<table[^>]*>(.*?)</table>", t, re.S)):
    rows = []
    for r in re.findall(r"<tr[^>]*>(.*?)</tr>", tab, re.S):
        cells = [re.sub(r"\s+", " ", H.unescape(re.sub(r"<[^>]+>", " ", c))).strip() for c in re.findall(r"<t[dh][^>]*>(.*?)</t[dh]>", r, re.S)]
        rows.append(cells)
    hits = [r for r in rows[1:] if any(pat.search(x) for x in r)]
    if hits:
        # nearest preceding heading
        pos = t.find(tab); hs = re.findall(r"<h[23][^>]*>(.*?)</h[23]>", t[:pos], re.S)
        print("## table", ti, "|", re.sub(r"<[^>]+>|\s+", " ", hs[-1]).strip() if hs else "", "| HEADER:", " | ".join(rows[0]))
        for h in hits: print("   ", " | ".join(h)[:250])
