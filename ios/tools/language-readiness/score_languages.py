"""Score candidate languages on the readiness rubric.
Inputs: whisper_fleurs_largev2.json (Whisper paper Table 13), flores_eng_x.json
(Robinson et al. 2023 Table 11). Everything else is encoded below with its source.
Usage: python -I score_languages.py whisper.json flores.json out.md out.json"""
import json, sys

whisper = {k: (None if v == "nan" else float(v)) for k, v in json.load(open(sys.argv[1])).items()}
flores = json.load(open(sys.argv[2]))

# ElevenLabs Scribe v2 WER buckets (elevenlabs.io/docs/capabilities/speech-to-text, read 7 Dec 2026)
SCRIBE = {}
for b, names in {
    "excellent": "Belarusian Bosnian Bulgarian Catalan Croatian Czech Danish Dutch English Estonian Finnish French Galician German Greek Hungarian Icelandic Indonesian Italian Japanese Kannada Latvian Macedonian Malay Malayalam Norwegian Polish Portuguese Romanian Russian Slovak Spanish Swedish Turkish Ukrainian Vietnamese",
    "high": "Armenian Azerbaijani Bengali Cantonese Filipino Georgian Gujarati Hindi Kazakh Lithuanian Maltese Mandarin Marathi Nepali Odia Persian Serbian Slovenian Swahili Tamil Telugu",
    "good": "Afrikaans Arabic Assamese Asturian Burmese Hausa Hebrew Javanese Korean Kyrgyz Luxembourgish Maori Occitan Punjabi Tajik Thai Uzbek Welsh",
    "moderate": "Amharic Ganda Igbo Irish Khmer Kurdish Lao Mongolian Northern-Sotho Pashto Shona Sindhi Sinhala Somali Urdu Wolof Xhosa Yoruba Zulu",
}.items():
    for n in names.split():
        SCRIBE[n] = b
SCRIBE_LISTED_ONLY = {"Lingala", "Luo", "Umbundu", "Kabuverdianu", "Chichewa", "Fulah", "Cebuano"}

# ElevenLabs TTS (elevenlabs.io/docs/models.md, read 7 Dec 2026): v4 list plus v3-only extras
ELEVEN = set("""Afrikaans Amharic Arabic Armenian Assamese Asturian Azerbaijani Belarusian Bengali Bosnian Bulgarian Burmese
Cantonese Catalan Cebuano Croatian Czech Danish Dutch English Estonian Filipino Finnish French Fula Galician Georgian German Greek
Gujarati Hausa Hebrew Hindi Hungarian Icelandic Indonesian Italian Japanese Javanese Kamba Kannada Kazakh Korean Kyrgyz Lao Latvian
Lingala Lithuanian Luganda Luxembourgish Macedonian Malay Malayalam Maltese Mandarin Maori Marathi Mongolian Nepali Norwegian Occitan
Odia Pashto Persian Polish Portuguese Punjabi Romanian Russian Serbian Shona Sindhi Slovak Slovenian Somali Kurdish Spanish Swahili
Swedish Tajik Tamil Telugu Thai Turkish Ukrainian Urdu Uzbek Vietnamese Welsh Wolof Zulu Chichewa Irish Yoruba""".split())

# YouTube automatic captions (support.google.com/youtube/answer/6373554, read 7 Dec 2026)
YT_ASR = set("""Afrikaans Albanian Amharic Arabic Armenian Azerbaijani Basque Belarusian Bengali Bulgarian Burmese Cantonese Khmer
Mandarin Czech Danish Dutch English Estonian Persian Filipino Finnish French Galician Georgian German Greek Gujarati Hebrew Hindi
Hungarian Icelandic Indonesian Italian Japanese Javanese Kannada Korean Lao Latvian Lithuanian Macedonian Malay Malayalam Marathi
Mongolian Nepali Norwegian Polish Portuguese Punjabi Romanian Russian Sinhalese Slovak Spanish Sundanese Swahili Swedish Tamil
Telugu Thai Turkish Ukrainian Uzbek Vietnamese Zulu""".split())

# Rows: name, whisper-table name, FLORES code, Duolingo learners from English (API, 7 Dec 2026; 0 = no course),
#   second TTS vendor (Azure/Google neural voice; [I] = inferred unless noted), Wikipedia articles (API, 7 Dec 2026),
#   OpenSubtitles corpus in OPUS (inferred from OPUS listing knowledge), video volume 0-3 (judgement),
#   CEFR/syllabus 0-3 (judgement), L1+L2 speakers (millions, Ethnologue-style rough figures, judgement)
L = [
 ("Spanish","Spanish","spa_Latn",41855199,1,2154622,1,3,3,560),
 ("French","French","fra_Latn",22558002,1,2793136,1,3,3,310),
 ("Japanese","Japanese","jpn_Jpan",17705834,1,1531819,1,3,3,125),
 ("German","German","deu_Latn",15857593,1,3170244,1,3,3,135),
 ("Hindi","Hindi","hin_Deva",13459016,1,172543,1,3,2,610),
 ("Korean","Korean","kor_Hang",11882685,1,776244,1,3,3,82),
 ("Italian","Italian","ita_Latn",10082376,1,1999335,1,3,3,68),
 ("Mandarin","Chinese","zho_Hans",9329463,1,1569450,1,3,3,1140),
 ("Russian","Russian","rus_Cyrl",8067629,1,2000000,1,3,3,255),
 ("Arabic (MSA)","Arabic","arb_Arab",6522382,1,1341801,1,3,2,380),
 ("Portuguese","Portuguese","por_Latn",4660588,1,1192287,1,3,3,265),
 ("Turkish","Turkish","tur_Latn",3990256,1,712629,1,3,2,90),
 ("Dutch","Dutch","nld_Latn",2700417,1,2233808,1,3,2,25),
 ("Greek","Greek","ell_Grek",2547684,1,275818,1,2,3,13),
 ("Polish","Polish","pol_Latn",2159108,1,1717046,1,3,2,40),
 ("Swedish","Swedish","swe_Latn",1898991,1,2631676,1,2,2,13),
 ("Vietnamese","Vietnamese","vie_Latn",1811701,1,1306749,1,3,1,86),
 ("Norwegian","Norwegian","nob_Latn",1636058,1,696990,1,2,2,5),
 ("Irish","Irish","gle_Latn",1499506,1,64750,0,1,2,2),
 ("Hebrew","Hebrew","heb_Hebr",1300546,1,410474,1,2,2,9),
 ("Indonesian","Indonesian","ind_Latn",1267516,1,806977,1,3,2,250),
 ("Ukrainian","Ukrainian","ukr_Cyrl",949626,1,1446102,1,3,2,39),
 ("Finnish","Finnish","fin_Latn",927304,1,629675,1,2,2,5),
 ("Danish","Danish","dan_Latn",909891,1,317110,1,2,2,6),
 ("Romanian","Romanian","ron_Latn",884967,1,551181,1,2,2,25),
 ("Czech","Czech","ces_Latn",773799,1,604012,1,2,3,11),
 ("Zulu","Zulu","zul_Latn",720728,1,13116,0,2,1,28),
 ("Hawaiian",None,None,700673,0,2901,0,0,1,0.03),
 ("Swahili","Swahili","swh_Latn",658809,1,140611,0,2,2,80),
 ("Welsh","Welsh","cym_Latn",609895,1,280000,0,1,2,0.9),
 ("Hungarian","Hungarian","hun_Latn",579542,1,577387,1,2,2,13),
 ("Scottish Gaelic",None,"gla_Latn",547210,0,15957,0,1,1,0.06),
 ("Haitian Creole",None,"hat_Latn",446536,0,72149,0,1,1,13),
 ("Navajo",None,None,281602,0,22668,0,0,1,0.17),
 ("Yiddish",None,"ydd_Hebr",280658,0,15860,0,1,1,0.6),
 ("Cantonese",None,"yue_Hant",0,1,154486,1,3,1,85),
 ("Catalan","Catalan","cat_Latn",0,1,809712,1,2,3,10),
 ("Tagalog","Tagalog","tgl_Latn",0,1,50915,0,3,1,83),
 ("Thai","Thai","tha_Thai",0,1,190556,1,3,2,61),
 ("Persian","Persian","pes_Arab",0,1,1121121,1,3,1,83),
 ("Bengali","Bengali","ben_Beng",0,1,193948,1,3,1,270),
 ("Urdu","Urdu","urd_Arab",0,1,737600,1,3,1,230),
 ("Tamil","Tamil","tam_Taml",0,1,192815,1,3,1,87),
 ("Yoruba","Yoruba","yor_Latn",0,0,41393,0,2,1,46),
 ("Igbo",None,"ibo_Latn",0,0,49363,0,1,1,31),
 ("Hausa","Hausa","hau_Latn",0,0,122445,0,2,1,94),
 ("Amharic","Amharic","amh_Ethi",0,1,15754,0,2,1,60),
 ("Lingala","Lingala","lin_Latn",0,0,5364,0,1,0,40),
 ("Wolof",None,"wol_Latn",0,0,1766,0,1,0,22),
 ("Twi (Akan)",None,"twi_Latn",0,0,4749,0,1,0,17),
 ("Somali","Somali","som_Latn",0,1,14198,0,2,1,22),
 ("Kinyarwanda",None,"kin_Latn",0,0,11416,0,1,1,15),
 ("Quechua",None,"quy_Latn",0,0,24773,0,0,1,8),
]
SCRIBE_NAME = {"Mandarin": "Mandarin", "Arabic (MSA)": "Arabic", "Tagalog": "Filipino", "Twi (Akan)": None}
ELEVEN_NAME = {"Arabic (MSA)": "Arabic", "Tagalog": "Filipino", "Twi (Akan)": "Twi"}
YT_NAME = {"Arabic (MSA)": "Arabic", "Tagalog": "Filipino", "Twi (Akan)": "Twi"}

# ASR from other vendors where Scribe/Whisper tables are silent (verified lists: AWS Transcribe, Deepgram,
# Google STT V2 language table, Common Voice stats API, 7 Dec 2026); value = floor applied (judgement)
ASR_OTHER = {"Kinyarwanda": 2,   # AWS rw-RW, Google long/short, Deepgram Nova-3 rw, Common Voice 2,003 validated h
             "Haitian Creole": 1,  # AWS ht-HT
             "Twi (Akan)": 1,      # Deepgram Nova-3 Akan
             "Zulu": 1, "Wolof": 1, "Igbo": 1}

def asr_score(name, wname):
    b = SCRIBE.get(SCRIBE_NAME.get(name, name) or "")
    w = whisper.get(wname) if wname else None
    s = 0
    if b in ("excellent", "high") or (w is not None and w <= 10): s = 3
    elif b == "good" or (w is not None and w <= 20): s = 2
    elif b == "moderate" or (w is not None and w <= 50) or name in SCRIBE_LISTED_ONLY: s = 1
    s = max(s, ASR_OTHER.get(name, 0))
    return s, b, w

def llm_score(code):
    f = flores.get(code) if code else None
    if not f: return None, None, None
    llm = max(x for x in (f["chatgpt0_chrf"], f["chatgpt5_chrf"], f["gpt4_chrf"]) if x is not None)
    mt = max(x for x in (f["nllb_chrf"], f["google_chrf"]) if x is not None)
    r = llm / mt
    s = 3 if r >= 0.95 else 2 if r >= 0.75 else 1 if r >= 0.40 else 0
    return s, round(r, 2), round(mt, 1)

def tts_score(name, second):
    e = ELEVEN_NAME.get(name, name) in ELEVEN
    return (3 if e and second else 2 if (e or second) else 0), e

def freq_score(wiki, subs):
    return 3 if subs else 2 if wiki >= 100000 else 1 if wiki >= 5000 else 0

def cap_score(name):
    return 2 if YT_NAME.get(name, name) in YT_ASR else 0

W = dict(asr=15, llm=20, tts=10, video=20, captions=15, freq=10, cefr=10)
rows = []
for (name, wname, fcode, duo, tts2, wiki, subs, video, cefr, spk) in L:
    a, bucket, wer = asr_score(name, wname)
    l, ratio, mt = llm_score(fcode)
    if name == "Lingala":
        l = 2  # own 2026 check: chrF++ 52.7 en->lin on 20 sentences (see §3); 2023 ratio alone would give 0
    if l is None:
        l = 0
    t, eleven = tts_score(name, tts2)
    c = cap_score(name)
    # a language with strong commercial ASR can self-caption, so captions get +1 when ASR >= 2
    c_eff = min(3, c + (1 if a >= 2 else 0))
    fq = freq_score(wiki, subs)
    total = (a * W["asr"] + l * W["llm"] + t * W["tts"] + video * W["video"] + c_eff * W["captions"] + fq * W["freq"] + cefr * W["cefr"]) / 3
    tier = 1 if total >= 80 else 2 if total >= 60 else 3 if total >= 40 else 4
    rows.append(dict(name=name, duo=duo, speakers_m=spk, asr=a, scribe=bucket, whisper_v2=wer, llm=l, llm_ratio_2023=ratio,
                     best_mt_chrf=mt, tts=t, eleven=eleven, captions=c_eff, yt_auto=c == 2, video=video, freq=fq, wiki=wiki,
                     cefr=cefr, score=round(total), tier=tier))
rows.sort(key=lambda r: (-r["score"], -r["duo"]))
json.dump(rows, open(sys.argv[4], "w"), indent=1)
with open(sys.argv[3], "w") as f:
    f.write("| # | Language | Tier | Score | ASR | LLM | TTS | Video | Captions | Freq | CEFR | Duolingo learners (from English) | Evidence |\n")
    f.write("|---|---|---|---|---|---|---|---|---|---|---|---|---|\n")
    for i, r in enumerate(rows, 1):
        ev = []
        if r["whisper_v2"] is not None: ev.append(f"Whisper v2 FLEURS WER {r['whisper_v2']:g}")
        if r["scribe"]: ev.append(f"Scribe {r['scribe']}")
        if r["llm_ratio_2023"] is not None: ev.append(f"LLM/MT 2023 {r['llm_ratio_2023']:.2f}")
        ev.append("YT auto-captions" if r["yt_auto"] else "no YT auto-captions")
        ev.append(f"Wikipedia {r['wiki']:,}")
        duo = f"{r['duo']:,}" if r["duo"] else "no course"
        f.write(f"| {i} | {r['name']} | {r['tier']} | {r['score']} | {r['asr']} | {r['llm']} | {r['tts']} | {r['video']} | {r['captions']} | {r['freq']} | {r['cefr']} | {duo} | {'; '.join(ev)} |\n")
print(open(sys.argv[3]).read())
