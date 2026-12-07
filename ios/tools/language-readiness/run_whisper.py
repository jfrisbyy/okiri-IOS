"""Transcribe the sample with faster-whisper and score WER/CER.
Usage: python -I run_whisper.py sample.json audio_root lang(ln|fr) model_dir out.json"""
import json, sys, os, time, re, unicodedata
from faster_whisper import WhisperModel
import jiwer

sample = json.load(open(sys.argv[1]))
root, lang, model_dir, out = sys.argv[2], sys.argv[3], sys.argv[4], sys.argv[5]
key = "ln" if lang == "ln" else "fr"

def norm(t):
    t = unicodedata.normalize("NFC", t).lower()
    t = t.replace("’", "'")
    t = re.sub(r"[^\w\s']", " ", t)
    t = t.replace("'", " ")
    return re.sub(r"\s+", " ", t).strip()

m = WhisperModel(model_dir, device="cpu", compute_type="int8", cpu_threads=4)
refs, hyps, rows = [], [], []
detected = {}
t0 = time.time()
for i, r in enumerate(sample):
    path = os.path.join(root, "test", r[key]["file"])
    segs, info = m.transcribe(path, language=lang, beam_size=5, vad_filter=False, temperature=0.0,
                              condition_on_previous_text=False, max_new_tokens=224)
    hyp = " ".join(s.text.strip() for s in segs)
    # language detection on the same clip (first 30 s), unforced
    if i < 10:
        _, info2 = m.transcribe(path, language=None, beam_size=1, temperature=0.0, max_new_tokens=1)
        detected[info2.language] = detected.get(info2.language, 0) + 1
    ref = r[key]["raw"]
    refs.append(norm(ref)); hyps.append(norm(hyp) or "<empty>")
    rows.append(dict(sid=r["sid"], ref=ref, hyp=hyp)); print(i, round(time.time()-t0), flush=True)
el = time.time() - t0
res = dict(model=os.path.basename(model_dir.rstrip("/")), lang=lang, n=len(sample),
           wer=jiwer.wer(refs, hyps), cer=jiwer.cer(refs, hyps), seconds=el,
           detected_language_first10=detected, rows=rows)
json.dump(res, open(out, "w"), ensure_ascii=False, indent=1)
print(res["model"], lang, "WER %.3f CER %.3f" % (res["wer"], res["cer"]), "time %.0fs" % el, detected)
