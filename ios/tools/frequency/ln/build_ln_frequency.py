#!/usr/bin/env python3 -I
"""Build the Lingala word-frequency resource (docs/lingala-frequency.md).

Inputs are all arguments; nothing is read from the working directory:
  --raw DIR       folder with waxal_<split>_<offset>.json (HF datasets-server /rows pages of
                  google/WaxalNLP lin_asr), fleurs_<split>.tsv (google/fleurs ln_cd) and,
                  optionally, fw_<split>_<offset>.json (HuggingFaceFW/fineweb-2 lin_Latn)
  --lexique FILE  Lexique 4.15 text file (French word forms; CC BY-SA 4.0)
  --out DIR       output folder (small TSV/JSON files)
  --radio DIR     optional: folder with radio_transcripts*.jsonl.gz (ASR transcripts of Lingala radio,
                  see ios/tools/frequency/ln/radio/); adds radio_*.tsv, balanced_v2 and a "radio"
                  block in summary.json. Without it the outputs are unchanged.

Run with:  python3 -I ios/tools/frequency/ln/build_ln_frequency.py --raw R --lexique L --out O
The downloads are untrusted data: this script only parses them as JSON/TSV text.
"""
import argparse
import collections
import glob
import hashlib
import json
import math
import os
import re
import sys
from urllib.parse import urlparse

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lntext  # noqa: E402
import ln_resources as R  # noqa: E402

CUTS = [50, 100, 250, 500, 1000, 2000, 3000]
RELIGIOUS_DOMAINS = (
    "jw.org", "lds.org", "churchofjesuschrist.org", "bible.com", "biblegateway.com",
    "wol.jw.org", "jw-cdn.org", "ebible.org", "bibleforchildren.org", "bible.is",
    "faithcomesbyhearing.com", "globalrecordings.net", "wycliffe.org", "scripture",
    "eglise", "church", "gospel", "missions", "mission",
)
FR_FUNCTION = set("le la les des du un une et est que qui pour dans pas sur avec par au aux cette "
                  "sont ont plus mais nous vous ils elles je tu il elle leur leurs".split())
SUBJ = ["na", "o", "a", "e", "to", "bo", "ba"]
TENSE = ["", "ko", "zo", "zoko", "ka"]
SUFFIX = ["aki", "aka", "ake", "a", "i", "e"]


# ---------------------------------------------------------------- loading
def load_waxal(raw):
    seen, rows = set(), []
    for f in sorted(glob.glob(os.path.join(raw, "waxal_*.json"))):
        split = os.path.basename(f).split("_")[1]
        for r in json.load(open(f, encoding="utf-8"))["rows"]:
            x = r["row"]
            t = (x.get("transcription") or "").strip()
            if x["id"] in seen or not t or t.lower().endswith(".wav"):
                continue
            seen.add(x["id"])
            rows.append({"id": x["id"], "speaker": x.get("speaker_id", ""), "text": t, "split": split})
    return rows


def load_fleurs(raw):
    seen, rows = set(), []
    for split in ("train", "dev", "test"):
        p = os.path.join(raw, "fleurs_%s.tsv" % split)
        if not os.path.exists(p):
            continue
        for line in open(p, encoding="utf-8"):
            c = line.rstrip("\n").split("\t")
            if len(c) < 3 or c[0] in seen:
                continue
            seen.add(c[0])  # one sentence is read by several speakers: count it once
            rows.append({"id": c[0], "text": c[2], "split": split})
    return rows


def domain(url):
    try:
        h = urlparse(url).netloc.lower()
    except Exception:
        return ""
    return h[4:] if h.startswith("www.") else h


def load_web(raw):
    docs = []
    for f in sorted(glob.glob(os.path.join(raw, "fw_*.json"))):
        for r in json.load(open(f, encoding="utf-8"))["rows"]:
            x = r["row"]
            docs.append({"url": x.get("url", ""), "text": x.get("text", "")})
    return docs


def is_religious(url):
    u = url.lower()
    d = domain(url)
    return any(k in d or ("/" + k) in u for k in RELIGIOUS_DOMAINS)


def load_lexique(path):
    best = {}
    with open(path, encoding="utf-8") as fh:
        head = fh.readline().rstrip("\n").split("\t")
        i_w = 0
        i_f = [i for i, h in enumerate(head) if h.endswith("FreqOrtho")][0]
        for line in fh:
            c = line.rstrip("\n").split("\t")
            if len(c) <= i_f:
                continue
            try:
                fr = float(c[i_f])
            except ValueError:
                continue
            w = lntext.strip_tones(c[i_w].lower())
            if w.isalpha() and fr > best.get(w, 0):
                best[w] = fr
    return best


# ---------------------------------------------------------------- stemming
class Stemmer:
    """Conservative rule stemmer. Verbs are analysed only when the citation form is attested
    as an infinitive ("ko" + X) 3+ times or is in the seed list; nouns are grouped only when
    singular and plural are both attested 3+ times. Everything else stays as its own stem."""

    def __init__(self, utterances, counts):
        self.counts = counts
        ko = collections.Counter()
        for toks in utterances:                       # "ko mona" written apart
            for i in range(len(toks) - 1):
                if toks[i] == "ko":
                    ko[toks[i + 1]] += 1
        for w, c in counts.items():                   # "komona" written joined
            if w.startswith("ko") and len(w) > 4:
                ko[w[2:]] += c
        self.ko = ko
        self.verbs = {x for x, c in ko.items() if c >= 3 and len(x) >= 3 and x[-1] in "aei"}
        self.verbs |= set(R.SEED_VERBS)
        self.cache = {}
        self.irreg = [(re.compile(p), c) for p, c in R.IRREGULAR]
        self.noun_groups = self._noun_groups()

    def verb_stem(self, w):
        for rx, c in self.irreg:
            if rx.match(w):
                return c, "irreg"
        cands = []
        for subj in SUBJ + [""]:
            if not w.startswith(subj):
                continue
            rest = w[len(subj):]
            for ten in TENSE:
                if not rest.startswith(ten):
                    continue
                r2 = rest[len(ten):]
                for suf in SUFFIX:
                    if not r2.endswith(suf) or len(r2) - len(suf) < 2:
                        continue
                    root = r2[: -len(suf)]
                    c = root + "a"
                    if c not in self.verbs:
                        continue
                    if subj == "" and ten == "":
                        if suf != "a" or r2 != c:        # bare form: only the citation form itself
                            if not (suf == "i" and len(root) >= 3):   # or its -i form
                                continue
                    if subj == "" and ten != "" and suf != "a":
                        continue
                    sc = (self.ko[c] + (5 if c in R.SEED_VERBS else 0), len(subj) + len(ten), len(c))
                    cands.append((sc, c, subj, ten, suf))
        if not cands:
            return None, ""
        cands.sort(reverse=True)
        return cands[0][1], "verb"

    def _noun_groups(self):
        """Plural -> singular, only when both are attested (plural 3+, singular 5+), remainder
        at least 4 letters. Also the supplementary ba- plural (ba + an attested noun 10+)."""
        counts = self.counts
        irregular = {"mwana": "bana", "moto": "bato", "mwasi": "basi"}
        pairs = [("mo", "ba"), ("mo", "mi"), ("mu", "mi"), ("li", "ma"), ("lo", "ma"), ("e", "bi")]
        best = {}
        for w, c in counts.items():
            if c < 5 or w in R.NO_STEM or w in R.FORCE_STEM:
                continue
            cand = []
            if w in irregular:
                cand.append(irregular[w])
            for s, p in pairs:
                if w.startswith(s) and len(w) - len(s) >= 4:
                    cand.append(p + w[len(s):])
            for p in cand:
                if counts.get(p, 0) >= 3 and p != w and p not in R.NO_STEM:
                    if p not in best or counts[best[p]] < c:
                        best[p] = w
        for w, c in counts.items():
            if (w.startswith("ba") and len(w) - 2 >= 4 and w not in best and w not in R.NO_STEM
                    and w not in R.FORCE_STEM and counts.get(w[2:], 0) >= 10):
                best[w] = w[2:]
        return best

    def stem(self, w):
        if w in self.cache:
            return self.cache[w]
        if w in R.FORCE_STEM:
            res = (R.FORCE_STEM[w], "noun")
        elif w in R.NO_STEM:
            res = (w, "")
        else:
            a = R.ALIASES.get(w, w)
            c, kind = self.verb_stem(a)
            if c:
                res = (c, kind)
            elif a in self.noun_groups:
                b = self.noun_groups[a]
                b = self.noun_groups.get(b, b)          # ba + mo-/mi- nouns: resolve once more
                res = (R.ALIASES.get(b, b), "noun")
            else:
                res = (a, "")
        self.cache[w] = res
        return res


# ---------------------------------------------------------------- helpers
def cover_curve(counter, total, cuts=CUTS):
    items = counter.most_common()
    out, run, j = {}, 0, 0
    for n in cuts:
        while j < min(n, len(items)):
            run += items[j][1]
            j += 1
        out[n] = run / total if total else 0.0
    return out


def lingala_only_curve(counter, is_fr, cuts=CUTS):
    """Top-N Lingala units cover what share of (a) all tokens, (b) non-French tokens."""
    total = sum(counter.values())
    nonfr = sum(c for u, c in counter.items() if not is_fr(u))
    items = [(u, c) for u, c in counter.most_common() if not is_fr(u)]
    a, b, run, j = {}, {}, 0, 0
    for n in cuts:
        while j < min(n, len(items)):
            run += items[j][1]
            j += 1
        a[n] = run / total if total else 0.0
        b[n] = run / nonfr if nonfr else 0.0
    return a, b


def coverage_by_list(counter_eval, ranked_units, cuts=CUTS):
    total = sum(counter_eval.values())
    out, run, j = {}, 0, 0
    for n in cuts:
        while j < min(n, len(ranked_units)):
            run += counter_eval.get(ranked_units[j], 0)
            j += 1
        out[n] = run / total if total else 0.0
    return out


def hold(speaker):
    return int(hashlib.sha1(speaker.encode()).hexdigest(), 16) % 5 == 0   # ~20% of speakers


def write_tsv(path, header, rows):
    with open(path, "w", encoding="utf-8") as fh:
        fh.write("\t".join(header) + "\n")
        for r in rows:
            fh.write("\t".join(str(x) for x in r) + "\n")


# ---------------------------------------------------------------- main
def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--raw", required=True)
    ap.add_argument("--lexique", required=True)
    ap.add_argument("--out", required=True)
    ap.add_argument("--radio", help="folder with radio_transcripts*.jsonl.gz (optional; adds the radio source)")
    ap.add_argument("--radio-min-conf", type=float, default=0.0, help="drop radio chunks below this conf_mean")
    ap.add_argument("--fr-min", type=float, default=0.3, help="min Lexique FreqOrtho per million")
    ap.add_argument("--fr-open-min", type=float, default=5.0,
                    help="min Lexique frequency for forms that look like Lingala (open syllables)")
    a = ap.parse_args()
    os.makedirs(a.out, exist_ok=True)
    summary = {}

    wax = load_waxal(a.raw)
    fle = load_fleurs(a.raw)
    web_all = load_web(a.raw)
    lex = load_lexique(a.lexique)

    stat_total = collections.Counter()

    def tok_all(rows, key="text"):
        res = []
        for r in rows:
            t, st = lntext.tokenise(r[key])
            stat_total.update(st)
            res.append(t)
        return res

    wax_tok = tok_all(wax)
    fle_tok = tok_all(fle)
    wax_n = [[n for _, n in t] for t in wax_tok]
    fle_n = [[n for _, n in t] for t in fle_tok]
    spoken_utts = wax_n + fle_n

    cw, cf = collections.Counter(), collections.Counter()
    for u in wax_n:
        cw.update(u)
    for u in fle_n:
        cf.update(u)
    spoken = cw + cf
    N_sp = sum(spoken.values())
    summary["corpus"] = {
        "waxal_utterances": len(wax), "waxal_tokens": sum(cw.values()), "waxal_types": len(cw),
        "waxal_speakers": len({r["speaker"] for r in wax}),
        "fleurs_sentences": len(fle), "fleurs_tokens": sum(cf.values()), "fleurs_types": len(cf),
        "spoken_tokens": N_sp, "spoken_types": len(spoken),
        "tokeniser_events": dict(stat_total),
    }

    # surface variants per normalised form
    variants = collections.defaultdict(collections.Counter)
    for toks in wax_tok + fle_tok:
        for s, n in toks:
            variants[n][s] += 1

    # ---- stems
    stemmer = Stemmer(spoken_utts, spoken)
    stem_of = {w: stemmer.stem(w) for w in spoken}
    stem_count = collections.Counter()
    for w, c in spoken.items():
        stem_count[stem_of[w][0]] += c
    kinds = collections.Counter()
    for w, c in spoken.items():
        kinds[stem_of[w][1] or "none"] += c
    summary["stemming"] = {
        "types": len(spoken), "stems": len(stem_count),
        "tokens_by_analysis": dict(kinds),
        "verb_lexicon_size": len(stemmer.verbs),
        "verb_lexicon_from_corpus": len(stemmer.verbs - set(R.SEED_VERBS)),
        "noun_pairs": len(stemmer.noun_groups),
    }

    # ---- French loans
    def is_fr_form(w):
        """French loan = in Lexique AND (spelled un-Lingala-like, or frequent in French).
        Open-syllable forms (pondu, sima, tata, bati...) collide with Lingala words, so they need
        a Lexique frequency of fr_open_min per million; the top of the list is also reviewed by
        hand (FR_EXCLUDE)."""
        if len(w) < 3 or w in R.FR_EXCLUDE:
            return False
        if stem_of.get(w, ("", ""))[1] in ("verb", "irreg"):
            return False
        f = lex.get(w, 0)
        if f < a.fr_min:
            return False
        if lntext.lingala_like(w):
            return f >= a.fr_open_min
        return True

    fr_forms = {w for w in spoken if is_fr_form(w)}
    fr_stem = collections.defaultdict(int)
    for w in spoken:
        fr_stem[stem_of[w][0]] |= 1 if w in fr_forms else 0
    is_fr_stem = lambda s: bool(fr_stem.get(s, 0))   # noqa: E731

    def fr_tokens(counter):
        return sum(c for w, c in counter.items() if w in fr_forms)

    utt_with_fr = sum(1 for u in wax_n if any(w in fr_forms for w in u))
    summary["french"] = {
        "lexique_min_per_million": a.fr_min,
        "fr_types": len(fr_forms),
        "fr_tokens_spoken": fr_tokens(spoken),
        "fr_share_spoken": fr_tokens(spoken) / N_sp,
        "fr_share_waxal": fr_tokens(cw) / sum(cw.values()),
        "fr_share_fleurs": fr_tokens(cf) / sum(cf.values()),
        "waxal_utterances_with_fr": utt_with_fr / len(wax_n),
    }

    # ---- coverage curves
    curves = {}
    curves["forms_all"] = cover_curve(spoken, N_sp)
    curves["stems_all"] = cover_curve(stem_count, N_sp)
    fa, fb = lingala_only_curve(spoken, lambda w: w in fr_forms)
    sa, sb = lingala_only_curve(stem_count, is_fr_stem)
    curves["forms_lingala_only_of_all_tokens"], curves["forms_lingala_only_of_nonfr_tokens"] = fa, fb
    curves["stems_lingala_only_of_all_tokens"], curves["stems_lingala_only_of_nonfr_tokens"] = sa, sb
    # French loans only: top N loans' share of all tokens
    frc = collections.Counter({w: c for w, c in spoken.items() if w in fr_forms})
    curves["fr_loans_only_of_all_tokens"] = cover_curve(frc, N_sp, [10, 25, 50, 100, 250, 500])

    # per-source and held-out checks
    def per(counter_src, label):
        ranked = [w for w, _ in spoken.most_common()]
        sranked = [s for s, _ in stem_count.most_common()]
        sc = collections.Counter()
        for w, c in counter_src.items():
            sc[stem_of.get(w, (w, ""))[0]] += c
        curves[label + "_forms_by_pooled_list"] = coverage_by_list(counter_src, ranked)
        curves[label + "_stems_by_pooled_list"] = coverage_by_list(sc, sranked)

    per(cw, "waxal")
    per(cf, "fleurs")
    # WAXAL list -> FLEURS (out-of-genre) and speaker-disjoint hold-out
    tr, ho = collections.Counter(), collections.Counter()
    for r, u in zip(wax, wax_n):
        (ho if hold(r["speaker"]) else tr).update(u)
    tr_ranked = [w for w, _ in tr.most_common()]
    curves["heldout_speakers_forms_train_list"] = coverage_by_list(ho, tr_ranked)
    curves["fleurs_forms_by_waxal_list"] = coverage_by_list(cf, [w for w, _ in cw.most_common()])
    curves["waxal_forms_by_fleurs_list"] = coverage_by_list(cw, [w for w, _ in cf.most_common()])
    summary["heldout"] = {"train_tokens": sum(tr.values()), "heldout_tokens": sum(ho.values()),
                          "heldout_speakers": len({r["speaker"] for r in wax if hold(r["speaker"])})}

    # vocabulary growth: singletons
    freq_of_freq = collections.Counter(spoken.values())
    summary["vocab"] = {
        "types_once": freq_of_freq[1], "types_5plus": sum(1 for c in spoken.values() if c >= 5),
        "types_10plus": sum(1 for c in spoken.values() if c >= 10),
        "stems_5plus": sum(1 for c in stem_count.values() if c >= 5),
    }

    # ---- web comparison
    cweb, Nw = collections.Counter(), 0
    c2w, c3w = collections.Counter(), collections.Counter()
    variants_web = collections.defaultdict(collections.Counter)
    if web_all:
        keep, rel, frdocs = [], [], []
        for d in web_all:
            if is_religious(d["url"]):
                rel.append(d)
                continue
            t, _ = lntext.tokenise(d["text"])
            d["toks"] = [n for _, n in t]
            d["surf"] = [s for s, _ in t]
            nf = sum(1 for n in d["toks"] if n in FR_FUNCTION)
            if d["toks"] and nf / len(d["toks"]) > 0.08:
                frdocs.append(d)
            else:
                keep.append(d)
        dom = collections.Counter(domain(d["url"]) for d in keep)
        cweb, crel = collections.Counter(), collections.Counter()
        top3000 = {w for w, _ in spoken.most_common(3000)}
        for d in keep:
            cweb.update(d["toks"])
            for s_, n_ in zip(d["surf"], d["toks"]):
                if n_ in top3000:
                    variants_web[n_][s_] += 1
            u = d["toks"]
            for i in range(len(u) - 1):
                c2w[(u[i], u[i + 1])] += 1
                if i + 2 < len(u):
                    c3w[(u[i], u[i + 1], u[i + 2])] += 1
        for d in rel:
            t, _ = lntext.tokenise(d["text"])
            crel.update(n for _, n in t)
        Nw = sum(cweb.values())
        summary["web"] = {
            "docs_total": len(web_all), "docs_kept": len(keep), "docs_religious_dropped": len(rel), "docs_french_dropped": len(frdocs),
            "religious_dropped_share_of_docs": len(rel) / len(web_all),
            "tokens_kept": Nw, "types_kept": len(cweb), "tokens_religious_dropped": sum(crel.values()),
            "top_domains": dom.most_common(15),
            "fr_share_web": sum(c for w, c in cweb.items() if is_fr_form(w) or (len(w) >= 3 and w not in R.FR_EXCLUDE and lex.get(w, 0) >= a.fr_min and not lntext.lingala_like(w))) / Nw,
        }
        wranked = [w for w, _ in cweb.most_common()]
        curves["web_forms"] = cover_curve(cweb, Nw)
        curves["spoken_forms_by_web_list"] = coverage_by_list(spoken, wranked)
        curves["web_forms_by_spoken_list"] = coverage_by_list(cweb, [w for w, _ in spoken.most_common()])
        top500s = {w for w, _ in spoken.most_common(500)}
        top500w = {w for w, _ in cweb.most_common(500)}
        summary["web"]["top500_overlap"] = len(top500s & top500w)
        # web list rows for the doc
        webrows = [(i + 1, w, c, "%.1f" % (1e6 * c / Nw), spoken.get(w, 0), "fr" if w in fr_forms else "")
                   for i, (w, c) in enumerate(cweb.most_common(300))]
        write_tsv(os.path.join(a.out, "web_top300_forms.tsv"),
                  ["rank", "form", "web_count", "web_per_million", "spoken_count", "fr_loan"], webrows)
        # words much more frequent on the web than in speech (church/news skew evidence)
        skew = []
        for w, c in cweb.most_common(1500):
            e = (c / Nw) / ((spoken.get(w, 0) + 0.5) / N_sp)
            skew.append((e, w, c, spoken.get(w, 0)))
        skew.sort(reverse=True)
        write_tsv(os.path.join(a.out, "web_skewed_forms.tsv"),
                  ["web_over_spoken_ratio", "form", "web_count", "spoken_count"],
                  [("%.1f" % e, w, c, s) for e, w, c, s in skew[:100]])

    # ---- top lists
    ranked_forms = spoken.most_common()
    Nw_ = Nw or 1
    Nc_w, Nc_f = sum(cw.values()), sum(cf.values())
    pm = lambda c, n: 1e6 * c / n   # noqa: E731

    def balanced_score(w):
        return 0.6 * pm(cw.get(w, 0), Nc_w) + 0.1 * pm(cf.get(w, 0), Nc_f) + 0.3 * pm(cweb.get(w, 0), Nw_)

    bal = sorted(set(cw) | set(cf) | set(cweb), key=lambda w: -balanced_score(w))[:5000] if cweb else []
    bal_rank = {w: i + 1 for i, w in enumerate(bal)}
    if cweb:
        for label, cnt, n in (("waxal", cw, Nc_w), ("fleurs", cf, Nc_f), ("web", cweb, Nw_)):
            curves["balanced_list_on_" + label] = coverage_by_list(cnt, bal)
    rows = []
    for i, (w, c) in enumerate(ranked_forms[:500]):
        st = stem_of[w][0]
        cefr = R.CEFR.get(w) or R.CEFR.get(st) or ("", "")
        other = max(pm(cf.get(w, 0), Nc_f), pm(cweb.get(w, 0), Nw_) if cweb else 0, 1.0)
        skew = pm(cw.get(w, 0), Nc_w) / other
        rows.append((i + 1, w, st, c, "%.0f" % pm(c, N_sp), stem_count[st],
                     "fr-loan" if w in fr_forms else "", cw.get(w, 0), cf.get(w, 0),
                     cweb.get(w, 0) if cweb else "", bal_rank.get(w, ""),
                     "prompt-skew" if skew >= 15 else "",
                     cefr[0], cefr[1], stem_of[w][1]))
    write_tsv(os.path.join(a.out, "top500_forms.tsv"),
              ["rank", "form", "stem", "count", "per_million", "stem_count", "fr_loan",
               "waxal_count", "fleurs_count", "web_count", "balanced_rank", "flag",
               "cefr", "cefr_concept", "stem_rule"], rows)
    if bal:
        write_tsv(os.path.join(a.out, "balanced_top1000_forms.tsv"),
                  ["balanced_rank", "form", "stem", "score_per_million", "waxal_count", "fleurs_count", "web_count", "fr_loan"],
                  [(i + 1, w, stem_of[w][0] if w in stem_of else w, "%.0f" % balanced_score(w), cw.get(w, 0),
                    cf.get(w, 0), cweb.get(w, 0), "fr-loan" if w in fr_forms else "") for i, w in enumerate(bal[:1000])])

    srows = []
    forms_of = collections.defaultdict(list)
    for w, c in ranked_forms:
        forms_of[stem_of[w][0]].append((c, w))
    for i, (s, c) in enumerate(stem_count.most_common(500)):
        fs = sorted(forms_of[s], reverse=True)
        cefr = R.CEFR.get(s) or ("", "")
        srows.append((i + 1, s, c, "%.0f" % (1e6 * c / N_sp), "fr-loan" if is_fr_stem(s) else "",
                      len(fs), " ".join("%s:%d" % (w, n) for n, w in fs[:6]), cefr[0], cefr[1]))
    write_tsv(os.path.join(a.out, "top500_stems.tsv"),
              ["rank", "stem", "count", "per_million", "fr_loan", "n_forms", "top_forms", "cefr", "cefr_concept"], srows)

    # ---- variant table: forms whose tone/case/open-vowel spellings differ
    vrows = []
    for w, c in ranked_forms[:3000]:
        v, vw = variants[w], variants_web.get(w, {})
        if len(v) > 1 or len(vw) > 1:
            vrows.append((w, c, len(v), " ".join("%s:%d" % kv for kv in v.most_common(6)),
                          " ".join("%s:%d" % kv for kv in collections.Counter(vw).most_common(6))))
    write_tsv(os.path.join(a.out, "variants_top3000.tsv"),
              ["form", "spoken_count", "n_spoken_spellings", "spoken_spellings", "web_spellings"], vrows)
    # alias / stem merges for the report
    merges = []
    for s, fs in forms_of.items():
        if len(fs) > 1 and stem_count[s] >= 300:
            merges.append((stem_count[s], s, " ".join("%s:%d" % (w, n) for n, w in sorted(fs, reverse=True)[:10])))
    merges.sort(reverse=True)
    write_tsv(os.path.join(a.out, "stem_groups_top.tsv"), ["stem_count", "stem", "forms"], merges[:150])

    # ---- phrases
    c2, c3 = collections.Counter(), collections.Counter()
    for u in spoken_utts:
        for i in range(len(u) - 1):
            c2[(u[i], u[i + 1])] += 1
            if i + 2 < len(u):
                c3[(u[i], u[i + 1], u[i + 2])] += 1
    def phr(counter, n, k, webc):
        out = []
        for g, c in counter.most_common(k):
            coh = c / min(spoken[t] for t in g)
            out.append((" ".join(g), c, "%.0f" % (1e6 * c / N_sp), "%.2f" % coh, webc.get(g, "") if webc else "",
                        "fr-loan" if any(t in fr_forms for t in g) else ""))
        return out
    hdr = ["phrase", "count", "per_million", "cohesion", "web_count", "fr_loan"]
    write_tsv(os.path.join(a.out, "phrases_2gram_top400.tsv"), hdr, phr(c2, 2, 400, c2w))
    write_tsv(os.path.join(a.out, "phrases_3gram_top300.tsv"), hdr, phr(c3, 3, 300, c3w))
    if c2w:
        def wphr(counter, k):
            # keep only chunks made of words that are also attested 5+ times in speech: this
            # drops page boilerplate ("share on facebook ...") and names
            rows_ = [(" ".join(g), c, "%.0f" % (1e6 * c / Nw), spoken_pair(g), "fr-loan" if any(t in fr_forms for t in g) else "")
                     for g, c in counter.most_common(k * 20) if all(spoken.get(t, 0) >= 5 for t in g)]
            return rows_[:k]
        spoken_pair = lambda g: (c2 if len(g) == 2 else c3).get(g, 0)   # noqa: E731
        whdr = ["phrase", "web_count", "web_per_million", "spoken_count", "fr_loan"]
        write_tsv(os.path.join(a.out, "web_phrases_2gram_top200.tsv"), whdr, wphr(c2w, 200))
        write_tsv(os.path.join(a.out, "web_phrases_3gram_top100.tsv"), whdr, wphr(c3w, 100))

    # ---- French loans list (top)
    frl = [(i + 1, w, c, "%.0f" % (1e6 * c / N_sp), "%.1f" % lex[w]) for i, (w, c) in
           enumerate([(w, c) for w, c in ranked_forms if w in fr_forms][:300])]
    write_tsv(os.path.join(a.out, "fr_loans_top300.tsv"), ["rank", "form", "count", "per_million", "lexique_freq_per_million"], frl)

    if a.radio:
        import radio_freq
        radio_freq.run(a.radio, a.radio_min_conf, a.out, cw, cf, cweb, stem_of, fr_forms, summary, curves)

    summary["curves"] = {k: {str(n): round(v, 4) for n, v in d.items()} for k, d in curves.items()}
    summary["tokens_in_top500_forms"] = sum(c for _, c in ranked_forms[:500]) / N_sp
    json.dump(summary, open(os.path.join(a.out, "summary.json"), "w"), indent=1, ensure_ascii=False)
    print(json.dumps(summary, indent=1, ensure_ascii=False)[:6000])


if __name__ == "__main__":
    main()
