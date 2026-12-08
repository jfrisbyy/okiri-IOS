"""English -> X with NLLB-200-distilled-600M (CC-BY-NC-4.0: evaluation only), CTranslate2 int8
conversion (community repo JustFrederik/nllb-200-distilled-600M-ct2-int8, made with
`ct2-transformers-converter --quantization int8`), beam 4, CPU, 2 threads.

Usage: python3 -I run_nllb_ct2.py <model_dir> <src.eng.txt> <out_prefix> LANG [LANG ...]
Writes <out_prefix>.<LANG>.txt, one line per source line, and prints seconds per language."""
import sys, time
import ctranslate2, sentencepiece as spm
mdir, src, outp, langs = sys.argv[1], sys.argv[2], sys.argv[3], sys.argv[4:]
sp = spm.SentencePieceProcessor(model_file=f"{mdir}/sentencepiece.bpe.model")
tr = ctranslate2.Translator(mdir, device="cpu", inter_threads=1, intra_threads=2, compute_type="int8")
lines = [l.rstrip("\n") for l in open(src, encoding="utf-8")]
toks = [sp.encode(l, out_type=str) + ["</s>", "eng_Latn"] for l in lines]
for lang in langs:
    t = time.time()
    res = tr.translate_batch(toks, target_prefix=[[lang]] * len(toks), beam_size=4, max_batch_size=8,
                             max_decoding_length=256)
    out = []
    for r in res:
        h = r.hypotheses[0]
        if h and h[0] == lang:
            h = h[1:]
        out.append(sp.decode(h))
    open(f"{outp}.{lang}.txt", "w", encoding="utf-8").write("\n".join(out) + "\n")
    print(lang, len(out), "sentences", round(time.time() - t, 1), "s", flush=True)
