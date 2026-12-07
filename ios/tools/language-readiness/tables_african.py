"""Render markdown tables for docs/african-languages.md from results/african/*.json.
Usage: python -I tables_african.py results/african > results/african/tables.md"""
import json, sys, os
R = sys.argv[1]
L = lambda p: json.load(open(os.path.join(R, p)))
sc, tts, txt, dem, wiki, yt = L("scores.json"), L("research/tts.json"), L("research/text.json")["languages"], L("research/demand.json")["languages"], L("wikipedia.json"), L("yt_summary.json")
def p(x): return "–" if x is None else f"{x*100:.1f}"
def yn(x): return "yes" if x is True else "no" if x is False else "?"
print("## ASR (FLEURS test, 40 utts, CPU, WER/CER %)\n\n| Language | MMS-1b-all WER | CER | Whisper-lv3 WER | CER | audio s |\n|---|---|---|---|---|---|")
for n, s in sc.items():
    a = s.get("asr") or {}; m = a.get("mms"); w = a.get("whisper")
    if m: print(f"| {n} | {p(m['wer'])} | {p(m['cer'])} | {p(w['wer']) if w else '–'} | {p(w['cer']) if w else '–'} | {m['audio_s']} |")
print("\n## TTS\n\n| Language | MMS-TTS (NC) | ElevenLabs v3 | v4 | Azure | Google Cloud | Gemini TTS | open data / other |\n|---|---|---|---|---|---|---|---|")
for n, t in ((k, v) for k, v in tts.items() if isinstance(v, dict) and "iso3" in v):
    az = t.get("azure"); az = f"{len(az)} voices" if az else "no"
    print(f"| {n} | {yn(t.get('mms_tts'))} | {yn(t.get('eleven_v3'))} | {yn(t.get('eleven_v4'))} | {az} | {yn(t.get('google_cloud_tts'))} | {yn(t.get('google_gemini_tts'))} | {t.get('other') or ''} |")
print("\n## Text (FLORES-200 devtest chrF++, NLLB-200 54.5B) and corpora\n\n| Language | E→X | X→E | Wikipedia articles | FineWeb2 words (M) |\n|---|---|---|---|---|")
for n, t in txt.items():
    e = (t.get("nllb_eng_x_chrfpp") or {}).get("value"); x = (t.get("nllb_x_eng_chrfpp") or {}).get("value")
    w = wiki.get(n if n != "Twi/Akan" else "Twi") or {}
    fw = t.get("fineweb2_words"); fw = f"{fw/1e6:.1f}" if isinstance(fw, (int, float)) else "–"
    print(f"| {n} | {e if e is not None else '–'} | {x if x is not None else '–'} | {w.get('articles','–')} | {fw} |")
print("\n## YouTube sampling (5 native queries per language)\n\n| Language | median est. results | median first-page views | CC-badged | channels |\n|---|---|---|---|---|")
for n, y in yt.items():
    print(f"| {n} | {y.get('median_est','–')} | {y.get('median_views','–')} | {y.get('cc_badged','–')} | {y.get('channels','–')} |")
print("\n## Speakers and apps\n\n| Language | L1 (M) | L2 (M) | Duolingo | other apps |\n|---|---|---|---|---|")
for n, d in dem.items():
    print(f"| {n} | {d.get('l1_millions','–')} | {d.get('l2_millions','–')} | {str(d.get('duolingo',''))[:40]} | {', '.join(d.get('other_apps') or [])} |")
print("\n## Rubric scores (0–100)\n\n| Language | set | ASR v/o | LLM | TTS v/o | video | captions v/o | freq | CEFR | score vendor | score own-model |\n|---|---|---|---|---|---|---|---|---|---|---|")
for n, s in sorted(sc.items(), key=lambda kv: -(kv[1].get("score_own") or 0)):
    print(f"| {n} | {s['set']} | {s['asr_vendor']}/{s['asr_own']} | {s['llm']} | {s['tts_vendor']}/{s['tts_own']} | {s['video']} | {s['captions_vendor']}/{s['captions_own']} | {s['freq']} | {s['cefr']} | {s['score_vendor']} | {s['score_own']} |")
