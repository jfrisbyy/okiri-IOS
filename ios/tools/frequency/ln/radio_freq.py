"""Radio-transcript source for the Lingala frequency build (called by build_ln_frequency.py --radio).

Reads radio_transcripts*.jsonl.gz (one JSON object per chunk, made by radio/transcribe_csrc.py and
radio/make_corpus.py), tokenises with lntext, and writes:
  radio_top500_forms.tsv          radio-only ranking with the other sources' counts beside it
  balanced_v2_top1000_forms.tsv   proposed core-words ranking (picture + news speech + web + read)
  radio_phrases_2gram_top200.tsv  frequent two-word chunks in the transcripts
  radio_vs_waxal_skew.tsv         forms far more frequent in one of the two speech sources
and adds a "radio" block to summary.json (curves, noise proxies, prompt-skew fall-out).

All inputs are untrusted text. The ASR transcripts carry roughly 12-30% word errors, which frequency
counts tolerate better than the text does: see docs/lingala-frequency.md section 8.
"""
import collections
import glob
import gzip
import json
import os

import lntext
from fr_in_ln import group_of  # the "French in Lingala" recognition group (owner, 8 December 2026, night)

CUTS = [50, 100, 250, 500, 1000]
# Source weights for the proposed balanced ranking (sum 1.0). Radio and web are both news register,
# so together they get 0.55; the picture-task speech gets 0.35; read FLEURS 0.10.
W = {"waxal": 0.30, "radio": 0.35, "web": 0.20, "fleurs": 0.15}
CAP = 4.0     # one source may count at most CAP x the best of the other sources (floor FLOOR pm)
FLOOR = 20.0


def load_radio(radio_dir, min_conf):
    rows = []
    for f in sorted(glob.glob(os.path.join(radio_dir, "radio_transcripts*.jsonl.gz"))):
        with gzip.open(f, "rt", encoding="utf-8") as fh:
            for line in fh:
                r = json.loads(line)
                if r.get("conf_mean", 0) >= min_conf and r.get("text"):
                    rows.append(r)
    return rows


def curve(counter, total, cuts=CUTS):
    items = counter.most_common()
    out, run, j = {}, 0, 0
    for n in cuts:
        while j < min(n, len(items)):
            run += items[j][1]
            j += 1
        out[n] = run / total if total else 0.0
    return out


def by_list(counter, ranked, cuts=CUTS):
    total = sum(counter.values())
    out, run, j = {}, 0, 0
    for n in cuts:
        while j < min(n, len(ranked)):
            run += counter.get(ranked[j], 0)
            j += 1
        out[n] = run / total if total else 0.0
    return out


def write_tsv(path, header, rows):
    with open(path, "w", encoding="utf-8") as fh:
        fh.write("\t".join(header) + "\n")
        for r in rows:
            fh.write("\t".join(str(x) for x in r) + "\n")


def run(radio_dir, min_conf, out, cw, cf, cweb, stem_of, fr_forms, summary, curves):
    rows = load_radio(radio_dir, min_conf)
    if not rows:
        print("no radio transcripts found in", radio_dir)
        return
    utts = []
    for r in rows:
        t, _ = lntext.tokenise(r["text"])
        utts.append([n for _, n in t])
    cr = collections.Counter()
    for u in utts:
        cr.update(u)
    Nr, Nw_, Nc_w, Nc_f = sum(cr.values()), sum(cweb.values()) or 1, sum(cw.values()), sum(cf.values())
    pm = lambda c, n: 1e6 * c / n   # noqa: E731
    hours = sum(r["dur"] for r in rows) / 3600
    others = lambda w: (pm(cf.get(w, 0), Nc_f), pm(cweb.get(w, 0), Nw_), pm(cr.get(w, 0), Nr))  # noqa: E731

    # ---- the prompt-skew words of the existing list (WAXAL+FLEURS ranking, flag as in top500_forms.tsv)
    spoken = cw + cf
    old_top500 = [w for w, _ in spoken.most_common(500)]
    old_skew = [w for w in old_top500
                if pm(cw.get(w, 0), Nc_w) / max(pm(cf.get(w, 0), Nc_f), pm(cweb.get(w, 0), Nw_) if cweb else 0, 1.0) >= 15]

    # ---- proposed balanced ranking
    def score(w):
        p = {"waxal": pm(cw.get(w, 0), Nc_w), "radio": pm(cr.get(w, 0), Nr),
             "web": pm(cweb.get(w, 0), Nw_), "fleurs": pm(cf.get(w, 0), Nc_f)}
        s = 0.0
        for k, v in p.items():
            oth = max(max(x for kk, x in p.items() if kk != k), FLOOR)
            s += W[k] * min(v, CAP * oth)
        return s

    vocab = set(cw) | set(cr) | set(cweb) | set(cf)
    # a form must occur in two or more sources, or 20+ times in one (drops ASR/typo singletons)
    def ok(w):
        n_src = sum(1 for c in (cw, cr, cweb, cf) if c.get(w, 0) > 0)
        return n_src >= 2 or max(c.get(w, 0) for c in (cw, cr, cweb, cf)) >= 20
    bal2 = sorted((w for w in vocab if ok(w)), key=lambda w: -score(w))[:5000]
    rank2 = {w: i + 1 for i, w in enumerate(bal2)}
    top500_2 = set(bal2[:500])

    # ---- curves: own list on own corpus, cross-list, balanced list on each corpus
    rc = {}
    rc["radio_own"] = curve(cr, Nr)
    rc["waxal_own"] = curve(cw, Nc_w)
    rc["fleurs_own"] = curve(cf, Nc_f)
    rc["web_own"] = curve(cweb, Nw_) if cweb else {}
    rc["combined_pooled_own"] = curve(cw + cr, Nc_w + Nr)
    rc["waxal_list_on_radio"] = by_list(cr, [w for w, _ in cw.most_common()])
    rc["radio_list_on_waxal"] = by_list(cw, [w for w, _ in cr.most_common()])
    rc["web_list_on_radio"] = by_list(cr, [w for w, _ in cweb.most_common()]) if cweb else {}
    rc["radio_list_on_web"] = by_list(cweb, [w for w, _ in cr.most_common()]) if cweb else {}
    rc["balanced_v2_on_waxal"] = by_list(cw, bal2)
    rc["balanced_v2_on_radio"] = by_list(cr, bal2)
    rc["balanced_v2_on_fleurs"] = by_list(cf, bal2)
    rc["balanced_v2_on_web"] = by_list(cweb, bal2) if cweb else {}
    rc["old_balanced_on_radio"] = {}
    old_bal = sorted(set(cw) | set(cf) | set(cweb),
                     key=lambda w: -(0.6 * pm(cw.get(w, 0), Nc_w) + 0.1 * pm(cf.get(w, 0), Nc_f) + 0.3 * pm(cweb.get(w, 0), Nw_)))[:3000]
    rc["old_balanced_on_radio"] = by_list(cr, old_bal)
    rc["old_balanced_on_waxal"] = by_list(cw, old_bal)
    rc["waxal_fleurs_list_on_radio"] = by_list(cr, [w for w, _ in spoken.most_common()])

    # ---- prompt-skew fall-out
    radio_top500 = {w for w, _ in cr.most_common(500)}
    waxal_top500 = {w for w, _ in cw.most_common(500)}
    comb_top500 = {w for w, _ in (cw + cr).most_common(500)}
    skew_set = set(old_skew)
    skew = {
        "old_prompt_skew_in_top500": len(old_skew),
        "still_in_radio_own_top500": len(skew_set & radio_top500),
        "still_in_waxal_own_top500": len(skew_set & waxal_top500),
        "still_in_pooled_waxal_radio_top500": len(skew_set & comb_top500),
        "still_in_balanced_v2_top500": len(skew_set & top500_2),
        "fall_out_balanced_v2": len(skew_set - top500_2),
        "old_top500_forms_still_in_balanced_v2_top500": len(set(old_top500) & top500_2),
        "balanced_v2_top500_overlap_radio_top500": len(top500_2 & radio_top500),
        "balanced_v2_top500_overlap_waxal_top500": len(top500_2 & waxal_top500),
    }

    # ---- noise proxies
    ffreq = collections.Counter(cr.values())
    seen_elsewhere = sum(c for w, c in cr.items() if cw.get(w, 0) or cf.get(w, 0) or cweb.get(w, 0))
    top1000_r = [w for w, _ in cr.most_common(1000)]
    radio_block = {
        "chunks": len(rows), "hours": round(hours, 2), "tokens": Nr, "types": len(cr),
        "types_once": ffreq[1], "types_once_share": round(ffreq[1] / len(cr), 3),
        "tokens_in_forms_seen_elsewhere": round(seen_elsewhere / Nr, 3),
        "types_5plus": sum(1 for c in cr.values() if c >= 5),
        "fr_share": round(sum(c for w, c in cr.items() if w in fr_forms) / Nr, 4),
        "mean_words_per_chunk": round(Nr / len(rows), 1),
        "sources": len({r["source_id"] for r in rows}),
        "date_min": min((r["date"] for r in rows if r.get("date")), default=""),
        "date_max": max((r["date"] for r in rows if r.get("date")), default=""),
        "min_conf_applied": min_conf,
        "weights": W, "cap": CAP, "floor_pm": FLOOR,
        "top1000_forms_in_other_sources": round(sum(1 for w in top1000_r if cw.get(w, 0) or cf.get(w, 0) or cweb.get(w, 0)) / 1000, 3),
        "prompt_skew": skew,
    }
    summary["radio"] = radio_block
    curves.update({"radio_" + k: v for k, v in rc.items()})
    summary["radio_curves"] = {k: {str(n): round(v, 4) for n, v in d.items()} for k, d in rc.items()}

    # ---- TSVs
    top = []
    for i, (w, c) in enumerate(cr.most_common(500)):
        st = stem_of[w][0] if w in stem_of else w
        top.append((i + 1, w, st, c, "%.0f" % pm(c, Nr), cw.get(w, 0), cf.get(w, 0), cweb.get(w, 0),
                    rank2.get(w, ""), "fr-loan" if w in fr_forms else ""))
    write_tsv(os.path.join(out, "radio_top500_forms.tsv"),
              ["rank", "form", "stem", "radio_count", "radio_per_million", "waxal_count", "fleurs_count",
               "web_count", "balanced_v2_rank", "fr_loan"], top)

    brows = []
    for i, w in enumerate(bal2[:1000]):
        p_w, p_r, p_web, p_f = pm(cw.get(w, 0), Nc_w), pm(cr.get(w, 0), Nr), pm(cweb.get(w, 0), Nw_), pm(cf.get(w, 0), Nc_f)
        pic = p_w / max(p_r, p_web, p_f, 1.0) >= 15
        news = (p_r + p_web) / 2 / max(p_w, p_f, 1.0) >= 15
        brows.append((i + 1, w, stem_of[w][0] if w in stem_of else w, "%.0f" % score(w), cw.get(w, 0), cr.get(w, 0),
                      cweb.get(w, 0), cf.get(w, 0), "picture-skew" if pic else ("news-skew" if news else ""),
                      "fr-loan" if w in fr_forms else "", "yes" if w in skew_set else "", group_of(w)))
    write_tsv(os.path.join(out, "balanced_v2_top1000_forms.tsv"),
              ["balanced_v2_rank", "form", "stem", "score_per_million", "waxal_count", "radio_count", "web_count",
               "fleurs_count", "skew", "fr_loan", "was_old_prompt_skew", "group"], brows)

    c2 = collections.Counter()
    for u in utts:
        for i in range(len(u) - 1):
            c2[(u[i], u[i + 1])] += 1
    write_tsv(os.path.join(out, "radio_phrases_2gram_top200.tsv"), ["phrase", "count", "per_million", "cohesion"],
              [(" ".join(g), c, "%.0f" % pm(c, Nr), "%.2f" % (c / min(cr[t] for t in g))) for g, c in c2.most_common(200)])

    sk = []
    for w in set(cr) | set(cw):
        a_, b_ = cr.get(w, 0), cw.get(w, 0)
        if a_ + b_ < 40:
            continue
        ratio = (pm(a_, Nr) + 1) / (pm(b_, Nc_w) + 1)
        sk.append((ratio, w, a_, b_))
    sk.sort(reverse=True)
    write_tsv(os.path.join(out, "radio_vs_waxal_skew.tsv"), ["radio_over_waxal_ratio", "form", "radio_count", "waxal_count"],
              [("%.1f" % r_, w, a_, b_) for r_, w, a_, b_ in sk[:100]] +
              [("%.3f" % r_, w, a_, b_) for r_, w, a_, b_ in sk[-100:]])
    print("radio:", json.dumps(radio_block, ensure_ascii=False))
