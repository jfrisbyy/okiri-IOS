import sys, csv, collections, os
sys.argv = sys.argv  # paths
L4, L3 = sys.argv[1], sys.argv[2]
def lem4():
    raw = collections.defaultdict(list); ortho = {}
    with open(L4, encoding="utf-8") as f:
        r = csv.reader(f, delimiter="\t", quoting=csv.QUOTE_NONE); next(r)
        for row in r:
            try: fm = float(row[9] or 0); fo = float(row[10] or 0)
            except ValueError: continue
            raw[row[0].lower()].append((row[3].lower(), fm)); ortho[row[0].lower()] = fo
    c = collections.Counter()
    for m, rs in raw.items():
        s = sum(x[1] for x in rs)
        for l, fm in rs: c[l] += ortho[m] * (fm / s if s else 1 / len(rs))
    return c
def lem3(col):
    c = collections.Counter()
    with open(L3, encoding="utf-8") as f:
        r = csv.reader(f, delimiter="\t", quoting=csv.QUOTE_NONE); h = next(r); i = h.index(col)
        for row in r:
            try: c[row[2].lower()] += float(row[i] or 0)
            except ValueError: pass
    return c
for name, c in (("lexique4 subtitles", lem4()), ("lexique3 films", lem3("freqfilms2")), ("lexique3 books", lem3("freqlivres"))):
    vals = sorted(c.values(), reverse=True); tot = sum(vals); acc = 0; marks = [0.80, 0.90, 0.95, 0.98, 0.99]; out = {}
    for i, v in enumerate(vals, 1):
        acc += v
        while marks and acc / tot >= marks[0]: out[marks.pop(0)] = i
        if i in (12000, 15000): out[f"cov@{i}"] = round(acc / tot, 4)
    print(name, out)
