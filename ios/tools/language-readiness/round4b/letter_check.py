"""Do special letters survive ASR? For each result file (rows with "ref"/"hyp", as written by
../omnilingual/run_omni_ctc.py and run_mms.py) and each letter, counts the letter in the
references and hypotheses and its aligned recall: the share of reference occurrences that a
character alignment (difflib on the normalised strings of ../omnilingual/score.py) maps onto the
same letter in the hypothesis. Also reports what the hypothesis has where the letter was expected
(most common substitutes), which shows e.g. b-hook -> b.

Usage: python3 -I letter_check.py <out.json> --letters "ɓɗƴŋñ" <result.json> [...] [--limit N]"""
import collections, difflib, json, re, sys, unicodedata

def norm(t):
    t = unicodedata.normalize("NFC", t).lower().replace("’", "'").replace("‘", "'")
    t = re.sub(r"[^\w\s']", " ", t).replace("'", " ")
    return re.sub(r"\s+", " ", t).strip()

a = sys.argv[1:]
out = a.pop(0)
i = a.index("--letters"); letters = a[i + 1]; del a[i:i + 2]
limit = None
if "--limit" in a:
    i = a.index("--limit"); limit = int(a[i + 1]); del a[i:i + 2]
res = []
for f in a:
    d = json.load(open(f)); rows = d["rows"][:limit] if limit else d["rows"]
    st = {L: dict(ref=0, hyp=0, kept=0, subs=collections.Counter()) for L in letters}
    for r in rows:
        ref, hyp = norm(r["ref"]), norm(r["hyp"])
        for L in letters:
            st[L]["ref"] += ref.count(L); st[L]["hyp"] += hyp.count(L)
        sm = difflib.SequenceMatcher(a=ref, b=hyp, autojunk=False)
        for op, i1, i2, j1, j2 in sm.get_opcodes():
            for k in range(i1, i2):
                L = ref[k]
                if L not in st:
                    continue
                if op == "equal":
                    st[L]["kept"] += 1
                elif op == "replace" and i2 - i1 == j2 - j1:
                    st[L]["subs"][hyp[j1 + k - i1]] += 1
                elif op == "replace":
                    st[L]["subs"]["(span)" ] += 1
                else:
                    st[L]["subs"]["(deleted)"] += 1
    m = dict(file=f.split("/")[-1], n=len(rows), letters={
        L: dict(ref=v["ref"], hyp=v["hyp"], recall=round(v["kept"] / v["ref"], 3) if v["ref"] else None,
                top_subs=v["subs"].most_common(3)) for L, v in st.items()})
    res.append(m)
    print(m["file"], "n=%d" % m["n"], " ".join("%s:ref%d/hyp%d/rec%s" % (L, v["ref"], v["hyp"], v["recall"]) for L, v in m["letters"].items()))
json.dump(res, open(out, "w"), ensure_ascii=False, indent=1)
