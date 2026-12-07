"""Build the African-language tables and rubric scores from the raw results.
Inputs (all under results/african/): mms_*.json, whisper_large-v3_*.json, wikipedia.json, yt_summary.json,
research/{tts,text,demand}.json. Output: scores.json and tables.md (pasted into docs/african-languages.md).
Usage: python -I score_african.py results/african"""
import json, os, sys, glob, statistics

R = sys.argv[1]
J = lambda p: json.load(open(os.path.join(R, p)))
MEAS = ["Swahili","Yoruba","Hausa","Igbo","Zulu","Xhosa","Somali","Wolof","Lingala","Luganda","Nyanja","Shona","Northern Sotho","Oromo","Fula","Kamba","Luo","Umbundu","Afrikaans","Kabuverdianu"]
DOCS = ["Twi/Akan","Kinyarwanda","Kikuyu","Ewe","Bambara","Kongo","Tshiluba","Malagasy","Tswana","Sesotho"]
ALL = MEAS + DOCS
ALIAS = {"Nyanja":{"text":"Nyanja","demand":"Nyanja/Chichewa","tts":"Nyanja/Chichewa"},
         "Northern Sotho":{"demand":"Northern Sotho (Sepedi)"}, "Luo":{"demand":"Luo (Dholuo)"},
         "Tshiluba":{"text":"Tshiluba (Luba-Lulua)"}, "Kongo":{"demand":"Kongo (Kikongo)"}, "Tswana":{"demand":"Tswana (Setswana)"}}
def key(n, kind): return ALIAS.get(n, {}).get(kind, n)

tts = J("research/tts.json"); text = J("research/text.json")["languages"]; dem = J("research/demand.json")["languages"]
wiki = J("wikipedia.json")
asr = {}
for f in glob.glob(os.path.join(R, "mms_*.json")):
    d = json.load(open(f)); asr.setdefault(d["language"], {})["mms"] = dict(wer=d["wer"], cer=d["cer"], n=d["n"], audio_s=round(d["audio_seconds"]))
for f in glob.glob(os.path.join(R, "whisper_large-v3_*.json")):
    d = json.load(open(f)); asr.setdefault(d["language"], {})["whisper"] = dict(wer=d["wer"], cer=d["cer"], n=d["n"])
yt = J("yt_summary.json") if os.path.exists(os.path.join(R, "yt_summary.json")) else {}

# ElevenLabs Scribe v2 buckets, copied from score_languages.py (read 7 Dec 2026 on elevenlabs.io STT docs)
SCRIBE = {"Swahili":"high","Afrikaans":"good","Hausa":"good","Igbo":"moderate","Luganda":"moderate","Northern Sotho":"moderate","Shona":"moderate",
 "Somali":"moderate","Wolof":"moderate","Xhosa":"moderate","Yoruba":"moderate","Zulu":"moderate","Lingala":"listed","Luo":"listed","Umbundu":"listed",
 "Kabuverdianu":"listed","Nyanja":"listed","Fula":"listed"}
SC = {"excellent":3,"high":3,"good":2,"moderate":1,"listed":1}
YT_AUTO = {"Swahili","Afrikaans","Zulu"}   # YouTube automatic-caption list (support.google.com/youtube/answer/6373554): of our 30 only these
# Judgement [I]: CEFR/syllabus score 0-3 (3 official RLD + exams; 2 national curricula/exams; 1 university/government courses; 0 nothing usable)
CEFR = {"Swahili":2,"Yoruba":2,"Hausa":2,"Igbo":2,"Zulu":2,"Xhosa":2,"Somali":1,"Wolof":1,"Lingala":0,"Luganda":1,"Nyanja":2,"Shona":2,
 "Northern Sotho":2,"Oromo":1,"Fula":0,"Kamba":0,"Luo":0,"Umbundu":0,"Afrikaans":2,"Kabuverdianu":1,"Twi/Akan":1,"Kinyarwanda":2,"Kikuyu":0,
 "Ewe":1,"Bambara":0,"Kongo":0,"Tshiluba":0,"Malagasy":2,"Tswana":2,"Sesotho":2}
# commercially usable open single-speaker TTS data found by the TTS research (WAXAL CC-BY-SA, BibleTTS CC-BY-SA)
OPEN_TTS_DATA = {"Swahili","Yoruba","Hausa","Igbo","Luganda","Fula","Kikuyu","Luo","Wolof","Bambara","Ewe","Twi/Akan","Lingala"}

def band(w):  # WER -> 0..3 per rubric
    return 3 if w <= .10 else 2 if w <= .20 else 1 if w <= .50 else 0

def llm_ratio(n):
    t = text[key(n, "text")]
    mt = max([x for x in [t["nllb_eng_x_chrfpp"]["value"], (t.get("google_eng_x") or {}).get("value")] if x])
    llm = [x["value"] for x in t.get("newer_llm", []) if x.get("direction", "").startswith("eng") and x.get("value")]
    return (max(llm) / mt) if llm else None, mt, (max(llm) if llm else None)

rows = {}
for n in ALL:
    r = {"set": "measured" if n in MEAS else "docs-only"}
    a = asr.get(n, {})
    # ASR
    scribe = SC.get(SCRIBE.get(n), 0)
    wh = band(a["whisper"]["wer"]) if "whisper" in a else None
    r["asr_vendor"] = max(scribe, wh or 0)
    r["asr_own"] = band(a["mms"]["wer"]) if "mms" in a else (1 if n in DOCS and n not in ("Kongo","Tshiluba","Tswana","Sesotho") else 0)
    # LLM
    ratio, mt, llm = llm_ratio(n)
    r["llm_ratio"] = None if ratio is None else round(ratio, 2)
    if ratio is None:   # no newer-LLM figure: fall back to the 2023 ChatGPT ratio, as in language-expansion.md
        cg = text[key(n, "text")]["chatgpt_eng_x"].get("gpt35_5shot")
        ratio = (cg / mt) if cg else 0
    r["llm"] = 3 if ratio >= .95 else 2 if ratio >= .75 else 1 if ratio >= .40 else 0
    # TTS
    t = tts[key(n, "tts")]
    commercial = [bool(t.get("eleven_v3") or t.get("eleven_v4")), bool(t.get("azure")), bool(t.get("google_cloud_tts"))]
    r["tts_vendor"] = 3 if commercial[0] and (commercial[1] or commercial[2]) else 2 if any(commercial) else 1 if t.get("mms_tts") else 0
    r["tts_own"] = max(r["tts_vendor"], 2 if n in OPEN_TTS_DATA else 1 if t.get("mms_tts") else 0)
    # Video (measured: median estimatedResults over the 5 queries)
    y = yt.get(n)
    r["video_median_est"] = y["median_est"] if y else None
    r["video_median_views"] = y["median_views"] if y else None
    # Rule on measured first-page data. estimatedResults is loose and undercounts languages whose queries match few titles,
    # so the views and channel counts can lift a score but nothing lowers it.
    if y:
        e, mv = y["median_est"], y["median_views"] or 0
        r["video"] = 3 if e >= 1_000_000 else 2 if (e >= 100_000 or mv >= 50_000) else 1 if (e >= 10_000 or mv >= 5_000) else 0
    else:
        r["video"] = None
    # Captions
    strong = r["asr_own"] >= 2
    r["captions_vendor"] = 2 if n in YT_AUTO else (2 if r["asr_vendor"] >= 2 else 1 if r["asr_vendor"] >= 1 else 0)
    r["captions_own"] = 3 if (n in YT_AUTO and strong) else 2 if (n in YT_AUTO or strong) else 1 if r["asr_own"] >= 1 else 0
    # Frequency
    w = wiki.get(n if n != "Twi/Akan" else "Twi") or {}
    arts = w.get("articles") or 0
    fw = text[key(n, "text")].get("fineweb2_words") or 0
    try: bible = float((text[key(n, "text")].get("fineweb2_detail") or {}).get("bible_ratio") or 0)
    except (TypeError, ValueError): bible = 0.0
    if not isinstance(fw, (int, float)): fw = 0
    f = 2 if arts >= 100_000 else 1 if (arts >= 5_000 or fw >= 50_000_000) else 0
    if bible > .5 and f: f -= 1
    r["freq"] = f; r["wiki_articles"] = arts or None; r["fineweb2_words"] = fw or None
    r["cefr"] = CEFR[n]
    W = dict(asr=15, llm=20, tts=10, video=20, captions=15, freq=10, cefr=10)
    def score(asr, tts_, cap):
        if r["video"] is None: return None
        return round(sum(v * W[k] for k, v in dict(asr=asr, llm=r["llm"], tts=tts_, video=r["video"], captions=cap, freq=r["freq"], cefr=r["cefr"]).items()) / 3)
    r["score_vendor"] = score(r["asr_vendor"], r["tts_vendor"], r["captions_vendor"])
    r["score_own"] = score(r["asr_own"], r["tts_own"], r["captions_own"])
    r["asr"] = a
    rows[n] = r
json.dump(rows, open(os.path.join(R, "scores.json"), "w"), indent=1, ensure_ascii=False)
print("{:<16}{:>8}{:>8}{:>8}{:>6}{:>6}{:>6}{:>6}{:>6}{:>6}{:>6}".format("lang", "mmsWER", "whWER", "llm", "ttsV", "ttsO", "vid", "cap", "freq", "sV", "sO"))
for n, r in rows.items():
    a = r["asr"]; f = lambda x: "-" if x is None else "%.1f" % (100 * x)
    print("{:<16}{:>8}{:>8}{:>8}{:>6}{:>6}{:>6}{:>6}{:>6}{:>6}{:>6}".format(n, f(a.get("mms", {}).get("wer")), f(a.get("whisper", {}).get("wer")), r["llm"], r["tts_vendor"], r["tts_own"], r["video"], r["captions_own"], r["freq"], r["score_vendor"], r["score_own"]))
