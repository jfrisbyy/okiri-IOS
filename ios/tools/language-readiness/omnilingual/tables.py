"""Markdown tables for docs/omnilingual-vs-mms.md from score.py and paired_diff.py output.
Usage: python3 -I tables.py <scores.json> <paired.json> > tables.md"""
import json, sys

LANGS = [  # dataset, label, published Omnilingual 7B LLM-ASR CER (per_language_results_table_7B_llm_asr.csv)
    ("ln_cd", "Lingala (FLEURS)", "lin_Latn 3.9"), ("sw_ke", "Swahili (FLEURS)", "swh_Latn 2.8"),
    ("ha_ng", "Hausa (FLEURS)", "hau_Latn 3.5"), ("zu_za", "Zulu (FLEURS)", "zul_Latn 17.9"),
    ("yo_ng", "Yoruba (FLEURS)", "yor_Latn 9.0"), ("fr_fr", "French (FLEURS)", "fra_Latn 2.2"),
    ("so_so", "Somali (FLEURS)", "som_Latn 6.1"), ("kea_cv", "Kabuverdianu (FLEURS)", "kea_Latn 3.6"),
    ("ceb_ph", "Cebuano (FLEURS)", "ceb_Latn 2.0"), ("fil_ph", "Filipino (FLEURS)", "fil_Latn 1.6"),
    ("ca_es", "Catalan (FLEURS)", "cat_Latn 1.4"),
    ("pcm_nigpidgin", "Nigerian Pidgin (NP-ASR 1.0, read)", "pcm_Latn 4.6"),
    ("pcm_waxal", "Nigerian Pidgin (WAXAL TTS, read)", "pcm_Latn 4.6"),
    ("twi_waxal", "Twi (WAXAL TTS, read)", "twi_Latn 11.9 / aka_Latn 2.5"),
    ("aka_waxal", "Akan/Fante (WAXAL ASR, spontaneous)", "aka_Latn 2.5 / fat_Latn 22.4"),
    ("jam_bcj", "Jamaican Patwa (2 broadcast clips)", "jam_Latn 0.7"),
]
MODELS = [("mms", "MMS-1b-all"), ("omni300m", "Omni CTC 300M v2"), ("omni1b", "Omni CTC 1B v2")]
scores = {(s["tag"], s["dataset"]): s for s in json.load(open(sys.argv[1]))}
paired = {(p["other"], p["dataset"]): p for p in json.load(open(sys.argv[2]))}

def cell(s, k):
    if s["n"] < 10:  # a bootstrap over 2 utterances means nothing
        return "%.1f" % (100 * s[k])
    return "%.1f (%.1f–%.1f)" % (100 * s[k], 100 * s[k + "_lo"], 100 * s[k + "_hi"])

def dcell(p, k):
    if not p:
        return "–"
    if p["n"] < 10:
        return "%+.1f" % (100 * p[k])
    return "%+.1f (%+.1f, %+.1f)" % (100 * p[k], 100 * p[k + "_ci"][0], 100 * p[k + "_ci"][1])

print("### WER % (95% bootstrap interval)\n")
print("| Language (test set) | n | " + " | ".join(m for _, m in MODELS) + " | 1B − MMS (paired 95% CI) |")
print("|---|---|" + "---|" * (len(MODELS) + 1))
for ds, label, _ in LANGS:
    row = [scores.get((t, ds)) for t, _ in MODELS]
    if not any(row):
        continue
    n = next(s["n"] for s in row if s)
    p = paired.get(("omni1b", ds))
    d = dcell(p, "d_wer")
    print(f"| {label} | {n} | " + " | ".join(cell(s, "wer") if s else "–" for s in row) + f" | {d} |")
print("\n### CER % (95% bootstrap interval)\n")
print("| Language (test set) | " + " | ".join(m for _, m in MODELS) + " | 1B − MMS (paired 95% CI) | Meta's published CER (7B LLM-ASR, Meta's test sets; not comparable) |")
print("|---|" + "---|" * (len(MODELS) + 2))
for ds, label, pub in LANGS:
    row = [scores.get((t, ds)) for t, _ in MODELS]
    if not any(row):
        continue
    p = paired.get(("omni1b", ds))
    d = dcell(p, "d_cer")
    print(f"| {label} | " + " | ".join(cell(s, "cer") if s else "–" for s in row) + f" | {d} | {pub} |")
print("\n### Real-time factor during the runs (shared, overloaded 4-vCPU machine; see the controlled bench)\n")
print("MMS rows for the eight fixed samples come from the earlier run on a quieter machine. The 1B model\n"
      "ran in bf16, MMS and the 300M model in fp32. These columns are not comparable with each other.\n")
print("| Language (test set) | audio s | " + " | ".join(m for _, m in MODELS) + " |")
print("|---|---|" + "---|" * len(MODELS))
for ds, label, _ in LANGS:
    row = [scores.get((t, ds)) for t, _ in MODELS]
    if not any(row):
        continue
    au = next(s["audio_seconds"] for s in row if s)
    print(f"| {label} | {au:.0f} | " + " | ".join(("%.2f" % s["rtf"]) if s and s.get("rtf") else "–" for s in row) + " |")
