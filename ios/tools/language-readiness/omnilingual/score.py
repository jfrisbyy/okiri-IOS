"""Score result files from run_omni_ctc.py / run_mms.py: corpus WER and CER with 95% bootstrap
intervals (utterances resampled with replacement, 2000 draws, fixed seed), plus real-time factor.

Normalisation is the one used by the earlier studies (../run_mms_multi.py, ../run_mms.py):
NFC, lowercase, curly apostrophes to straight, punctuation removed, apostrophes split words,
whitespace collapsed. An empty hypothesis is scored as "<empty>", as before.

Usage: python3 -I score.py <out.json> <result.json> [<result.json> ...] [--limit N] [--prefix N]
--limit N scores only the first N utterances of every file (all models on the same audio).
--prefix N additionally scores the first N utterances (the earlier fixed sample, which
fetch_fleurs.py --sids-from puts first)."""
import json, random, re, sys, unicodedata
import jiwer

def norm(t):
    t = unicodedata.normalize("NFC", t).lower().replace("’", "'").replace("‘", "'")
    t = re.sub(r"[^\w\s']", " ", t).replace("'", " ")
    return re.sub(r"\s+", " ", t).strip()

def counts(rows):
    out = []
    for r in rows:
        ref, hyp = norm(r["ref"]), norm(r["hyp"]) or "<empty>"
        w = jiwer.process_words(ref, hyp)
        c = jiwer.process_characters(ref, hyp)
        we = w.substitutions + w.deletions + w.insertions
        ce = c.substitutions + c.deletions + c.insertions
        out.append((we, len(ref.split()), ce, len(ref)))
    return out

def metrics(rows, draws=2000, seed=13):
    c = counts(rows)
    def agg(cs):
        return (sum(x[0] for x in cs) / max(1, sum(x[1] for x in cs)),
                sum(x[2] for x in cs) / max(1, sum(x[3] for x in cs)))
    wer, cer = agg(c)
    rng = random.Random(seed); ws, cs_ = [], []
    for _ in range(draws):
        s = [c[rng.randrange(len(c))] for _ in c]
        w, ch = agg(s); ws.append(w); cs_.append(ch)
    ws.sort(); cs_.sort()
    lo, hi = int(0.025 * draws), int(0.975 * draws) - 1
    return dict(n=len(rows), wer=wer, wer_lo=ws[lo], wer_hi=ws[hi], cer=cer, cer_lo=cs_[lo], cer_hi=cs_[hi],
                ref_words=sum(x[1] for x in c))

def main():
    args = sys.argv[1:]
    prefix, limit = None, None
    if "--limit" in args:
        i = args.index("--limit"); limit = int(args[i + 1]); del args[i:i + 2]
    if "--prefix" in args:
        i = args.index("--prefix"); prefix = int(args[i + 1]); del args[i:i + 2]
    out, files = args[0], args[1:]
    table = []
    for f in files:
        d = json.load(open(f))
        if limit and len(d["rows"]) > limit:
            d["rows"] = d["rows"][:limit]
            d["audio_seconds"] = sum(r["audio_sec"] for r in d["rows"])
            d["seconds"] = sum(r["sec"] for r in d["rows"])
            d["rtf"] = d["seconds"] / d["audio_seconds"]
        m = metrics(d["rows"])
        m.update(tag=d["tag"], dataset=d["dataset"], source=d.get("source", ""), rtf=d.get("rtf"),
                 audio_seconds=d.get("audio_seconds"), seconds=d.get("seconds"), file=f.split("/")[-1])
        if prefix and len(d["rows"]) > prefix:
            p = metrics(d["rows"][:prefix]); m["prefix"] = {k: p[k] for k in ("n", "wer", "wer_lo", "wer_hi", "cer", "cer_lo", "cer_hi")}
        table.append(m)
        print("%-10s %-16s n=%3d WER %5.1f [%5.1f-%5.1f] CER %5.1f [%5.1f-%5.1f] RTF %s" % (
            m["tag"], m["dataset"], m["n"], 100 * m["wer"], 100 * m["wer_lo"], 100 * m["wer_hi"],
            100 * m["cer"], 100 * m["cer_lo"], 100 * m["cer_hi"], "%.3f" % m["rtf"] if m["rtf"] else "-"))
    json.dump(table, open(out, "w"), indent=1, ensure_ascii=False)


if __name__ == "__main__":
    main()
