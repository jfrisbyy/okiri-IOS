"""Dump CTC log-posteriors (T x V) for a prepared sample, for the GOP feasibility test.

Omnilingual (run in the omnilingual venv):
  FAIRSEQ2_USER_ASSET_DIR=<cards> python3 -I dump_posteriors.py omni <model_card> <work>/<dataset> <out_dir> [--n 30] [--threads 2] [--latin]
MMS (run in a transformers venv; CC-BY-NC, measurement only):
  python3 -I dump_posteriors.py mms <mms_model_dir>:<adapter> <work>/<dataset> <out_dir> [--n 30] [--threads 2]

Omnilingual's CTC head has one 10,288-symbol character vocabulary for every script, cased and
with punctuation and digits; blank is index 0 (<s>), the word separator is " ". To use the
pronunciation-lab scorer unchanged, the posteriors are folded into a compact vocabulary:
upper- and lower-case forms of a letter are summed (log-sum-exp) into the lower-case symbol,
" " becomes "|", blank stays 0, multi-character specials are dropped.
--latin keeps only blank, "|", the apostrophe, Latin letters and combining marks (482 of 10,018
folded symbols). Use it for Latin-script languages: pronunciation-lab's scorer loops over the
vocabulary for every scored letter, and with all scripts the Yoruba test did not finish in
30 minutes; with --latin it took about 2 minutes. Other scripts never compete in a Latin-script
line's restricted competitor set.
Writes <out_dir>/<sid>.npy (float32 log-probs), <out_dir>/vocab.json and <out_dir>/meta.json.
Sentences containing digits are skipped (as in pronunciation-lab/experiments/run_eval.py)."""
import json, os, re, sys, time
import numpy as np, soundfile as sf, torch

a = sys.argv[1:]
def opt(k, d):
    if k in a:
        i = a.index(k); v = a[i + 1]; del a[i:i + 2]; return v
    return d
n, threads = int(opt("--n", "30")), int(opt("--threads", "2"))
latin = "--latin" in a
if latin:
    a.remove("--latin")
kind, model_ref, d, out = a[:4]
torch.set_num_threads(threads)
os.makedirs(out, exist_ok=True)
sample = [r for r in json.load(open(os.path.join(d, "sample.json"))) if not re.search(r"\d", r["raw"])][:n]

if kind == "omni":
    from fairseq2.models.hub import load_model
    from fairseq2.data.tokenizers.hub import load_tokenizer
    from fairseq2.nn.batch_layout import BatchLayout
    from omnilingual_asr.datasets.utils.audio import postprocess_waveform
    model = load_model(model_ref, device=torch.device("cpu"), dtype=torch.float32, mmap=True).eval()
    sp = load_tokenizer(model_ref)._model
    V = sp.vocabulary_size
    groups = {}
    for i in range(V):
        p = sp.index_to_token(i)
        if i == 0:
            key = "<pad>"
        elif p == " ":
            key = "|"
        elif len(p) == 1:
            lo = p.lower()
            key = lo if len(lo) == 1 else p
        else:
            continue
        groups.setdefault(key, []).append(i)
    import unicodedata
    keys = ["<pad>"] + sorted(k for k in groups if k != "<pad>")
    if latin:
        keys = [k for k in keys if k in ("<pad>", "|", "'") or (len(k) == 1 and (
            unicodedata.combining(k) or "LATIN" in unicodedata.name(k, "")))]
    vocab = {k: j for j, k in enumerate(keys)}
    idx = [torch.tensor(groups[k]) for k in keys]
    def log_probs(wav):
        x = postprocess_waveform(torch.from_numpy(wav), normalize_audio=True, dtype=torch.float32,
                                 spec_aug_p=None, spec_aug_freq_mask_param=0, spec_aug_time_mask_param=0).unsqueeze(0)
        with torch.inference_mode():
            logits, _ = model(x, __import__("fairseq2.nn.batch_layout", fromlist=["BatchLayout"]).BatchLayout(x.shape, seq_lens=[x.shape[1]], device=x.device))
        lp = torch.log_softmax(logits[0].float(), -1)
        return torch.stack([torch.logsumexp(lp[:, g], -1) for g in idx], -1).numpy()
else:
    from transformers import Wav2Vec2ForCTC, AutoProcessor
    mdir, code = model_ref.rsplit(":", 1)
    proc = AutoProcessor.from_pretrained(mdir, target_lang=code)
    model = Wav2Vec2ForCTC.from_pretrained(mdir, target_lang=code, ignore_mismatched_sizes=True).eval()
    vocab = proc.tokenizer.get_vocab()
    def log_probs(wav):
        with torch.no_grad():
            lg = model(**proc(wav, sampling_rate=16000, return_tensors="pt")).logits[0]
        return torch.log_softmax(lg.float(), -1).numpy()

meta = []
t0 = time.time()
for r in sample:
    wav, sr = sf.read(os.path.join(d, "test", r["file"]), dtype="float32", always_2d=True)
    lp = log_probs(wav.mean(1))
    np.save(os.path.join(out, f"{r['sid']}.npy"), lp.astype(np.float32))
    meta.append(dict(sid=r["sid"], text=r["raw"], frames=int(lp.shape[0]), audio_sec=len(wav) / sr))
json.dump(vocab, open(os.path.join(out, "vocab.json"), "w"), ensure_ascii=False)
json.dump(dict(kind=kind, model=model_ref, blank=0 if kind == "omni" else proc.tokenizer.pad_token_id,
               seconds=time.time() - t0, items=meta), open(os.path.join(out, "meta.json"), "w"), ensure_ascii=False, indent=1)
print(kind, len(meta), "utterances, vocab", len(vocab), "%.0fs" % (time.time() - t0))
