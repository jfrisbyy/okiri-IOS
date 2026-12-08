"""Code-switch probe: native-language spans inside target-language audio.
Builds K mixed clips (target clip i + 0.3 s silence + other-language clip i + 0.3 s + target clip i+1)
from two prepared samples and transcribes them with an Omnilingual CTC model (no language id) or
MMS with the target adapter. Reports the hypothesis and the character error rate of the middle
(other-language) part, found by aligning the hypothesis against the concatenated references.

Usage: omni: FAIRSEQ2_USER_ASSET_DIR=<cards> python3 -I codeswitch_probe.py omni <card> <target_dir> <other_dir> <out.json> [--k 5]
       mms:  python3 -I codeswitch_probe.py mms <mms_dir>:<adapter> <target_dir> <other_dir> <out.json> [--k 5]"""
import json, os, sys
import numpy as np, soundfile as sf, torch
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from score import norm  # noqa: E402

a = sys.argv[1:]
k = 5
if "--k" in a:
    i = a.index("--k"); k = int(a[i + 1]); del a[i:i + 2]
kind, ref, tdir, odir, out = a[:5]
torch.set_num_threads(2)
ts, os_ = json.load(open(os.path.join(tdir, "sample.json"))), json.load(open(os.path.join(odir, "sample.json")))
def load(d, r):
    w, _ = sf.read(os.path.join(d, "test", r["file"]), dtype="float32", always_2d=True); return w.mean(1)
if kind == "omni":
    from fairseq2.models.hub import load_model
    from fairseq2.data.tokenizers.hub import load_tokenizer
    from fairseq2.nn.batch_layout import BatchLayout
    from omnilingual_asr.datasets.utils.audio import postprocess_waveform
    m = load_model(ref, device=torch.device("cpu"), dtype=torch.bfloat16, mmap=True).eval()
    dec = load_tokenizer(ref).create_decoder(skip_special_tokens=True)
    def asr(w):
        x = postprocess_waveform(torch.from_numpy(w), normalize_audio=True, dtype=torch.bfloat16, spec_aug_p=None,
                                 spec_aug_freq_mask_param=0, spec_aug_time_mask_param=0).unsqueeze(0)
        with torch.inference_mode():
            lg, _ = m(x, BatchLayout(x.shape, seq_lens=[x.shape[1]], device=x.device))
        ids = lg[0].argmax(-1); keep = torch.ones_like(ids, dtype=torch.bool); keep[1:] = ids[1:] != ids[:-1]
        return dec(ids[keep])
else:
    from transformers import Wav2Vec2ForCTC, AutoProcessor
    mdir, code = ref.rsplit(":", 1)
    proc = AutoProcessor.from_pretrained(mdir, target_lang=code)
    m = Wav2Vec2ForCTC.from_pretrained(mdir, target_lang=code, ignore_mismatched_sizes=True).eval()
    def asr(w):
        with torch.no_grad():
            return proc.decode(m(**proc(w, sampling_rate=16000, return_tensors="pt")).logits[0].argmax(-1))
import jiwer
gap = np.zeros(4800, dtype=np.float32)
res = []
for i in range(k):
    t1, o, t2 = ts[i], os_[i], ts[i + 1]
    w = np.concatenate([load(tdir, t1), gap, load(odir, o), gap, load(tdir, t2)])
    hyp = norm(asr(w))
    r1, ro, r2 = norm(t1["raw"]), norm(o["raw"]), norm(t2["raw"])
    # the middle part of the hypothesis: words between the best match of r1's end and r2's start
    hw = hyp.split(); n1, n2 = len(r1.split()), len(r2.split())
    mid = " ".join(hw[min(n1, len(hw)):max(min(n1, len(hw)), len(hw) - n2)])
    res.append(dict(target_ref=[t1["raw"], t2["raw"]], other_ref=o["raw"], hyp=hyp, middle_hyp=mid,
                    middle_cer=jiwer.cer(ro, mid or "<empty>"), full_cer=jiwer.cer(" ".join([r1, ro, r2]), hyp)))
    print(i, "middle CER %.2f full CER %.2f" % (res[-1]["middle_cer"], res[-1]["full_cer"]), "|", mid[:120], flush=True)
json.dump(dict(kind=kind, model=ref, mean_middle_cer=float(np.mean([r["middle_cer"] for r in res])),
               mean_full_cer=float(np.mean([r["full_cer"] for r in res])), items=res),
          open(out, "w"), ensure_ascii=False, indent=1)
