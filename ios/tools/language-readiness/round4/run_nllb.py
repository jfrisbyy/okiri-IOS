"""NLLB-200 (distilled 600M, CC-BY-NC-4.0: evaluation only) English->X on the FLORES-200 sample.

Usage: python3 -I run_nllb.py <model_dir> <src.eng.txt> <out_dir> LANG [LANG ...] [--threads 2] [--beams 4]
LANG is a FLORES-200 code (amh_Ethi, yor_Latn, tir_Ethi, hau_Latn, gaz_Latn). Writes
<out_dir>/hyp.nllb600m.<LANG>.txt (one line per source sentence) and prints seconds per language.
The model directory holds the files of facebook/nllb-200-distilled-600M; the checkpoint is a
pickle, which torch >= 2.6 loads with weights_only=True (no code execution)."""
import os, sys, time
import torch
from transformers import AutoModelForSeq2SeqLM, AutoTokenizer

a = sys.argv[1:]
def opt(k, default):
    if k in a:
        i = a.index(k); v = a[i + 1]; del a[i:i + 2]; return v
    return default
threads = int(opt("--threads", "2")); beams = int(opt("--beams", "4"))
model_dir, src_path, out_dir, langs = a[0], a[1], a[2], a[3:]
torch.set_num_threads(threads)
tok = AutoTokenizer.from_pretrained(model_dir, src_lang="eng_Latn")
model = AutoModelForSeq2SeqLM.from_pretrained(model_dir).eval()
src = [l.rstrip("\n") for l in open(src_path, encoding="utf-8") if l.strip()]
os.makedirs(out_dir, exist_ok=True)
for lang in langs:
    t = time.time(); out = []
    for i in range(0, len(src), 4):
        batch = tok(src[i:i + 4], return_tensors="pt", padding=True)
        with torch.inference_mode():
            gen = model.generate(**batch, forced_bos_token_id=tok.convert_tokens_to_ids(lang),
                                 num_beams=beams, max_new_tokens=256)
        out += tok.batch_decode(gen, skip_special_tokens=True)
    with open(os.path.join(out_dir, f"hyp.nllb600m.{lang}.txt"), "w", encoding="utf-8") as f:
        f.write("\n".join(o.replace("\n", " ") for o in out) + "\n")
    print(lang, len(out), "sentences in %.0fs" % (time.time() - t), flush=True)
