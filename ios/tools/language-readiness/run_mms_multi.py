"""MMS-1b-all with a per-language adapter on a FLEURS sample, scored with WER and CER.
Usage: python -I run_mms_multi.py <model_dir> <work_dir> <out_dir> Name1 Name2 ...
model_dir holds the base files plus adapter.<code>.safetensors for every requested language.
CPU only, greedy CTC decoding. Normalisation as in run_mms.py (NFC, lowercase, strip punctuation)."""
import json, os, re, sys, time, unicodedata
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import soundfile as sf, torch, jiwer
from transformers import Wav2Vec2ForCTC, AutoProcessor
from african_langs import LANGS

model_dir, work, out_dir, names = sys.argv[1], sys.argv[2], sys.argv[3], sys.argv[4:]
torch.set_num_threads(4)

def norm(t):
    t = unicodedata.normalize("NFC", t).lower().replace("’", "'").replace("‘", "'")
    t = re.sub(r"[^\w\s']", " ", t).replace("'", " ")
    return re.sub(r"\s+", " ", t).strip()

proc = AutoProcessor.from_pretrained(model_dir, target_lang="eng")
model = Wav2Vec2ForCTC.from_pretrained(model_dir, target_lang="eng", ignore_mismatched_sizes=True).eval()
os.makedirs(out_dir, exist_ok=True)
for name in names:
    fdir, code, _ = LANGS[name]
    sample = json.load(open(os.path.join(work, fdir, "sample.json")))
    proc.tokenizer.set_target_lang(code)
    model.load_adapter(code)
    refs, hyps, rows = [], [], []
    t0 = time.time(); audio_s = 0
    for r in sample:
        a, sr = sf.read(os.path.join(work, fdir, "test", r["file"]), dtype="float32")
        assert sr == 16000
        if a.ndim > 1: a = a.mean(1)
        audio_s += len(a) / sr
        inp = proc(a, sampling_rate=16000, return_tensors="pt")
        with torch.no_grad():
            ids = torch.argmax(model(**inp).logits, dim=-1)[0]
        hyp = proc.decode(ids)
        refs.append(norm(r["raw"])); hyps.append(norm(hyp) or "<empty>")
        rows.append(dict(sid=r["sid"], ref=r["raw"], hyp=hyp))
    res = dict(model="mms-1b-all", language=name, adapter=code, fleurs=fdir, n=len(sample),
               wer=jiwer.wer(refs, hyps), cer=jiwer.cer(refs, hyps), audio_seconds=audio_s,
               seconds=time.time() - t0, rows=rows)
    json.dump(res, open(os.path.join(out_dir, f"mms_{code}.json"), "w"), ensure_ascii=False, indent=1)
    print(name, code, "n=%d WER %.3f CER %.3f" % (res["n"], res["wer"], res["cer"]), flush=True)
