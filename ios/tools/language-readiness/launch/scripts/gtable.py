import re, sys, html as H
t = open(sys.argv[1], encoding="utf-8").read()
rows = re.findall(r"<tr[^>]*>(.*?)</tr>", t, re.S)
out = []
for r in rows:
    cells = [H.unescape(re.sub(r"<[^>]+>", " ", c)).strip() for c in re.findall(r"<t[dh][^>]*>(.*?)</t[dh]>", r, re.S)]
    cells = [re.sub(r"\s+", " ", c) for c in cells]
    out.append(cells)
pat = re.compile(sys.argv[2], re.I)
for c in out:
    if any(pat.search(x) for x in c): print(" | ".join(c)[:300])
