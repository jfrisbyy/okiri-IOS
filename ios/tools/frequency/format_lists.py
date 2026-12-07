import sys, csv, collections
OUT = sys.argv[1]
VULGAR = {"merde", "foutre", "putain", "cul", "con", "bordel", "pute", "connerie", "gueule", "baiser"}
ARTEFACT = {"jack": "given name", "tom": "given name", "max": "given name",
            "parfaire": "mis-lemmatised parfait", "laisse": "likely mis-tagged form of laisser"}
POS = {"NOM": "nouns", "VER": "verbs", "ADJ": "adjectives", "ADV": "adverbs", "ONO": "interjections"}
rows = [l.rstrip("\n").split("\t") for l in open(f"{OUT}/missing_top1000_anywhere.tsv", encoding="utf-8")]
art = [r for r in rows if r[1] in ARTEFACT]
rows = [r for r in rows if r[1] not in ARTEFACT]
def fmt(r):
    rank, lem, cg, sw, br = r
    mark = ""
    if lem in VULGAR: mark += "†"
    if sw: mark += "‡"
    if br in ("None", "") or int(br) > 1000: mark += "°"
    return f"{lem}{mark}"
for lo, hi in ((1, 500), (501, 1000)):
    band = [r for r in rows if lo <= int(r[0]) <= hi]
    print(f"\n### Ranks {lo}–{hi}: {len(band)} lemmas\n")
    groups = collections.defaultdict(list)
    for r in band:
        groups[POS.get(r[2], "function words and other")].append(r)
    for g in ("nouns", "verbs", "adjectives", "adverbs", "function words and other", "interjections"):
        if groups[g]:
            print(f"- **{g.capitalize()} ({len(groups[g])}):** " + ", ".join(fmt(r) for r in groups[g]) + ".")
print("\nArtefacts left out:", ", ".join(f"{r[1]} ({ARTEFACT[r[1]]}, rank {r[0]})" for r in art))
print("counts: total", len(rows), "top500", sum(1 for r in rows if int(r[0]) <= 500),
      "vulgar", sum(1 for r in rows if r[1] in VULGAR), "in swift", sum(1 for r in rows if r[3]),
      "not in swift", sum(1 for r in rows if not r[3]), "not in swift top500", sum(1 for r in rows if not r[3] and int(r[0]) <= 500),
      "blend>1000", sum(1 for r in rows if r[4] in ("None","") or int(r[4]) > 1000))
