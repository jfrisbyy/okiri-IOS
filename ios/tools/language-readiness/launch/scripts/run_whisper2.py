"""Usage: python -I run_whisper2.py scripts_dir lang(sw|ht) sample.json audio_root model_dir out.json"""
import sys; sys.path.insert(0, sys.argv[1])
import json, time, os
from items import norm, items
from faster_whisper import WhisperModel
import jiwer
lang, sample, root, model_dir, out = sys.argv[2:7]
its = items(lang, sample, root)
m = WhisperModel(model_dir, device="cpu", compute_type="int8", cpu_threads=4)
refs, hyps, rows, det = [], [], [], {}
t0 = time.time()
for i, (uid, path, ref) in enumerate(its):
    segs, _ = m.transcribe(path, language=lang, beam_size=5, vad_filter=False, temperature=0.0,
                           condition_on_previous_text=False, max_new_tokens=224)
    hyp = " ".join(s.text.strip() for s in segs)
    if i < 10:
        _, info2 = m.transcribe(path, language=None, beam_size=1, temperature=0.0, max_new_tokens=1)
        det[info2.language] = det.get(info2.language, 0) + 1
    refs.append(norm(ref)); hyps.append(norm(hyp) or "<empty>")
    rows.append(dict(id=uid, ref=ref, hyp=hyp))
res = dict(model=os.path.basename(model_dir.rstrip("/")), lang=lang, n=len(its), wer=jiwer.wer(refs, hyps),
           cer=jiwer.cer(refs, hyps), seconds=time.time() - t0, detected_language_first10=det, rows=rows)
json.dump(res, open(out, "w"), ensure_ascii=False, indent=1)
print(res["model"], lang, "WER %.3f CER %.3f" % (res["wer"], res["cer"]), "time %.0fs" % res["seconds"], det)
