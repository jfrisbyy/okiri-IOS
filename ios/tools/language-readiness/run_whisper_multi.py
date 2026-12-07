"""Whisper large-v3 (faster-whisper, int8, CPU, beam 5) on the same FLEURS samples.
Only languages whose Whisper code is not None in african_langs.py.
Usage: python -I run_whisper_multi.py <model_dir> <work_dir> <out_dir> Name1 Name2 ..."""
import json, os, re, sys, time, unicodedata
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import jiwer, soundfile as sf
from faster_whisper import WhisperModel
from african_langs import LANGS

model_dir, work, out_dir, names = sys.argv[1], sys.argv[2], sys.argv[3], sys.argv[4:]

def norm(t):
    t = unicodedata.normalize("NFC", t).lower().replace("’", "'").replace("‘", "'")
    t = re.sub(r"[^\w\s']", " ", t).replace("'", " ")
    return re.sub(r"\s+", " ", t).strip()

m = WhisperModel(model_dir, device="cpu", compute_type="int8", cpu_threads=4)
os.makedirs(out_dir, exist_ok=True)
for name in names:
    fdir, code, wcode = LANGS[name]
    if wcode is None:
        continue
    sample = json.load(open(os.path.join(work, fdir, "sample.json")))
    refs, hyps, rows = [], [], []
    t0 = time.time()
    for r in sample:
        path = os.path.join(work, fdir, "test", r["file"])
        a, sr = sf.read(path, dtype="float32")  # decode here: the installed PyAV is incompatible with faster-whisper's file reader
        assert sr == 16000
        segs, _ = m.transcribe(a, language=wcode, beam_size=5, vad_filter=False, temperature=0.0,
                               condition_on_previous_text=False, max_new_tokens=224)
        hyp = " ".join(s.text.strip() for s in segs)
        refs.append(norm(r["raw"])); hyps.append(norm(hyp) or "<empty>")
        rows.append(dict(sid=r["sid"], ref=r["raw"], hyp=hyp))
    res = dict(model="whisper-large-v3", language=name, whisper_code=wcode, fleurs=fdir, n=len(sample),
               wer=jiwer.wer(refs, hyps), cer=jiwer.cer(refs, hyps), seconds=time.time() - t0, rows=rows)
    json.dump(res, open(os.path.join(out_dir, f"whisper_large-v3_{wcode}.json"), "w"), ensure_ascii=False, indent=1)
    print(name, wcode, "n=%d WER %.3f CER %.3f" % (res["n"], res["wer"], res["cer"]), flush=True)
