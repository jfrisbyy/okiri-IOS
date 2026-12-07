import csv, sys, collections
rows = collections.defaultdict(list); ortho = {}
with open(sys.argv[1], encoding="utf-8") as f:
    r = csv.reader(f, delimiter="\t", quoting=csv.QUOTE_NONE); hdr = next(r)
    for row in r:
        rows[row[0]].append((row[3], row[4], float(row[9] or 0))); ortho[row[0]] = float(row[10] or 0)
tot_mot = sum(x[2] for v in rows.values() for x in v); tot_ortho = sum(ortho.values())
print("sum FreqMot", round(tot_mot), "sum FreqOrtho (unique forms)", round(tot_ortho))
bad = [(ortho[m] - sum(x[2] for x in v), m, round(ortho[m]), round(sum(x[2] for x in v), 1)) for m, v in rows.items()]
bad.sort(reverse=True)
print("forms with largest FreqOrtho - sum(FreqMot):")
for d, m, o, s in bad[:40]: print(f"  {m}: ortho {o}, sum mot {s}, missing {round(d)}")
print("forms where sum(FreqMot) < 50% of FreqOrtho and FreqOrtho > 10:", sum(1 for d, m, o, s in bad if o > 10 and s < 0.5 * o))
