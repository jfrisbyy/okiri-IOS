"""Meta MMS-1b-all (CTC + language adapter) on the same sample.
Usage: python -I run_mms.py sample.json audio_root lang(ln|fr) model_dir out.json"""
import json, sys, os, time, re, unicodedata
import soundfile as sf
import torch
from transformers import Wav2Vec2ForCTC, AutoProcessor
import jiwer

sample = json.load(open(sys.argv[1]))
root, lang, model_dir, out = sys.argv[2], sys.argv[3], sys.argv[4], sys.argv[5]
iso3 = {"ln": "lin", "fr": "fra"}[lang]
torch.set_num_threads(4)

def norm(t):
    t = unicodedata.normalize("NFC", t).lower().replace("’", "'")
    t = re.sub(r"[^\w\s']", " ", t).replace("'", " ")
    return re.sub(r"\s+", " ", t).strip()

proc = AutoProcessor.from_pretrained(model_dir, target_lang=iso3)
model = Wav2Vec2ForCTC.from_pretrained(model_dir, target_lang=iso3, ignore_mismatched_sizes=True)
model.eval()
refs, hyps, rows = [], [], []
t0 = time.time()
for r in sample:
    path = os.path.join(root, "test", r[lang]["file"])
    audio, sr = sf.read(path, dtype="float32")
    assert sr == 16000
    inp = proc(audio, sampling_rate=16000, return_tensors="pt")
    with torch.no_grad():
        logits = model(**inp).logits
    ids = torch.argmax(logits, dim=-1)[0]
    hyp = proc.decode(ids)
    refs.append(norm(r[lang]["raw"])); hyps.append(norm(hyp) or "<empty>")
    rows.append(dict(sid=r["sid"], ref=r[lang]["raw"], hyp=hyp))
el = time.time() - t0
res = dict(model="mms-1b-all", lang=lang, n=len(sample), wer=jiwer.wer(refs, hyps),
           cer=jiwer.cer(refs, hyps), seconds=el, rows=rows)
json.dump(res, open(out, "w"), ensure_ascii=False, indent=1)
print("mms-1b-all", lang, "WER %.3f CER %.3f" % (res["wer"], res["cer"]), "time %.0fs" % el)
