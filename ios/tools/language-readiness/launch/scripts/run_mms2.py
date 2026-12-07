"""Usage: python -I run_mms2.py scripts_dir lang(sw|ht) sample.json audio_root model_dir out.json"""
import sys; sys.path.insert(0, sys.argv[1])
import json, time
from items import norm, items
import soundfile as sf, torch, jiwer
from transformers import Wav2Vec2ForCTC, AutoProcessor
lang, sample, root, model_dir, out = sys.argv[2:7]
iso3 = {"sw": "swh", "ht": "hat"}[lang]
torch.set_num_threads(4)
proc = AutoProcessor.from_pretrained(model_dir, target_lang=iso3)
model = Wav2Vec2ForCTC.from_pretrained(model_dir, target_lang=iso3, ignore_mismatched_sizes=True).eval()
refs, hyps, rows = [], [], []
t0 = time.time()
for uid, path, ref in items(lang, sample, root):
    a, sr = sf.read(path, dtype="float32")
    if a.ndim > 1: a = a.mean(axis=1)
    assert sr == 16000
    with torch.no_grad():
        ids = torch.argmax(model(**proc(a, sampling_rate=16000, return_tensors="pt")).logits, dim=-1)[0]
    hyp = proc.decode(ids)
    refs.append(norm(ref)); hyps.append(norm(hyp) or "<empty>"); rows.append(dict(id=uid, ref=ref, hyp=hyp))
res = dict(model="mms-1b-all", lang=lang, n=len(rows), wer=jiwer.wer(refs, hyps), cer=jiwer.cer(refs, hyps),
           seconds=time.time() - t0, rows=rows)
json.dump(res, open(out, "w"), ensure_ascii=False, indent=1)
print("mms-1b-all", lang, "WER %.3f CER %.3f" % (res["wer"], res["cer"]), "time %.0fs" % res["seconds"])
