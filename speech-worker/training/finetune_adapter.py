"""Fine-tune an MMS language adapter (or, for the commercial swap, a whole
XLS-R / w2v-BERT CTC model) on Okiri's accumulated data.

Follows Hugging Face's MMS adapter recipe ("Fine-tuning MMS Adapter Models for
Multi-Lingual ASR", von Platen 2023): load mms-1b-all, freeze the base model,
train only the adapter layers and the output head (~2.5M parameters), save
`adapter.<iso>.safetensors`. Two adapter starts:

  --init existing   continue from MMS's own adapter and vocabulary for the
                    language (Lingala: "lin"). Best when our data is small.
  --init new        fresh adapter and a vocabulary built from our transcripts
                    (for a language MMS lacks, or a new spelling convention).

Commercial swap (`--mode full`): the same CTC training, all layers, from a
commercially licensed base such as facebook/wav2vec2-xls-r-300m (Apache-2.0)
or facebook/w2v-bert-2.0 (MIT). See docs/speech-worker.md.

Typical GPU run (A100 40 GB / L4 24 GB):

  python -I training/finetune_adapter.py --lang-iso lin \
      --train manifests/okiri_ln_train.jsonl manifests/fleurs_ln_train.jsonl \
      --eval manifests/okiri_ln_heldout.jsonl \
      --out runs/lin-adapter-v1 --epochs 4 --batch-size 16 --lr 1e-3 --fp16

The output folder (adapter.lin.safetensors + vocab.json) plugs into the worker
with `[asr.languages] ln = { adapter = "lin", adapter_path = "runs/lin-adapter-v1" }`.

Inputs are JSONL manifests from training/prepare_manifest.py. Every row's
licence is recorded in the run's provenance.json, so a model's data lineage is
known when it is time to ship.
"""
from __future__ import annotations

import argparse
import json
import math
import os
import random
import sys
import time
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT))

import numpy as np  # noqa: E402

SPECIAL = {"<pad>": 0, "<s>": 1, "</s>": 2, "<unk>": 3, "|": 4}


def read_manifests(paths: list[str], max_seconds: float) -> list[dict]:
    rows = []
    for p in paths:
        with open(p, encoding="utf-8") as fh:
            for line in fh:
                if line.strip():
                    r = json.loads(line)
                    if r.get("duration_s") and r["duration_s"] > max_seconds:
                        continue
                    rows.append(r)
    return rows


def clean_text(t: str) -> str:
    """Lowercase, keep letters/apostrophes/hyphens, as MMS's training text was."""
    from okiri_speech.text import normalize
    return normalize(t)


def build_vocab(texts: list[str]) -> dict[str, int]:
    chars = Counter(ch for t in texts for ch in t if ch != " ")
    vocab = dict(SPECIAL)
    for ch, _ in sorted(chars.items()):
        vocab[ch] = len(vocab)
    return vocab


class Data:
    """Loads audio lazily; returns model inputs and CTC labels."""

    def __init__(self, rows, vocab, fe, sr=16000, max_seconds=20.0):
        self.rows, self.vocab, self.fe, self.sr, self.max_s = rows, vocab, fe, sr, max_seconds

    def __len__(self):
        return len(self.rows)

    def labels(self, text: str) -> list[int]:
        unk = self.vocab["<unk>"]
        return [self.vocab["|"] if ch == " " else self.vocab.get(ch, unk) for ch in text]

    def __getitem__(self, i):
        import soundfile as sf
        from okiri_speech.audio import resample, to_mono
        r = self.rows[i]
        audio, sr = sf.read(r["audio_path"], dtype="float32", always_2d=False)
        audio = resample(to_mono(audio), sr, self.sr)[: int(self.max_s * self.sr)]
        x = self.fe(audio, sampling_rate=self.sr).input_values[0]
        return {"input_values": x, "labels": self.labels(clean_text(r["text"]))}


def collate(batch, pad_id_audio=0.0):
    import torch
    n = max(len(b["input_values"]) for b in batch)
    x = torch.zeros(len(batch), n)
    mask = torch.zeros(len(batch), n, dtype=torch.long)
    m = max(len(b["labels"]) for b in batch)
    y = torch.full((len(batch), m), -100, dtype=torch.long)
    for i, b in enumerate(batch):
        x[i, : len(b["input_values"])] = torch.as_tensor(b["input_values"])
        mask[i, : len(b["input_values"])] = 1
        y[i, : len(b["labels"])] = torch.as_tensor(b["labels"])
    return {"input_values": x, "attention_mask": mask, "labels": y}


def evaluate(model, data, device, batch_size, id2tok, limit=None):
    import torch
    from okiri_speech.text import cer, wer
    model.eval()
    refs, hyps = [], []
    idx = list(range(len(data)))[: limit or len(data)]
    with torch.inference_mode():
        for k in range(0, len(idx), batch_size):
            batch = [data[i] for i in idx[k:k + batch_size]]
            inp = collate(batch)
            logits = model(inp["input_values"].to(device),
                           attention_mask=inp["attention_mask"].to(device)).logits
            for j, ids in enumerate(logits.argmax(-1).cpu().numpy()):
                out, prev = [], -1
                for t in ids:
                    if t != prev and t != 0:
                        out.append(id2tok.get(int(t), ""))
                    prev = t
                hyps.append("".join(" " if c == "|" else ("" if c.startswith("<") else c) for c in out))
                refs.append(clean_text(data.rows[idx[k + j]]["text"]))
    model.train()
    return wer(refs, hyps), cer(refs, hyps)


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--base", default="facebook/mms-1b-all")
    ap.add_argument("--mode", choices=["adapter", "full"], default="adapter")
    ap.add_argument("--init", choices=["existing", "new"], default="existing")
    ap.add_argument("--lang-iso", required=True, help="ISO 639-3, e.g. lin")
    ap.add_argument("--train", nargs="+", required=True)
    ap.add_argument("--eval", nargs="*", default=[])
    ap.add_argument("--out", required=True)
    ap.add_argument("--epochs", type=float, default=4)
    ap.add_argument("--max-steps", type=int, default=0)
    ap.add_argument("--batch-size", type=int, default=16)
    ap.add_argument("--grad-accum", type=int, default=1)
    ap.add_argument("--lr", type=float, default=1e-3)
    ap.add_argument("--warmup-steps", type=int, default=100)
    ap.add_argument("--eval-every", type=int, default=200)
    ap.add_argument("--eval-limit", type=int, default=0)
    ap.add_argument("--max-seconds", type=float, default=20.0)
    ap.add_argument("--fp16", action="store_true")
    ap.add_argument("--grad-checkpointing", action="store_true")
    ap.add_argument("--seed", type=int, default=0)
    ap.add_argument("--allow-licence", nargs="*", default=None,
                    help="only train on rows whose licence is in this list")
    a = ap.parse_args()

    import torch
    from safetensors.torch import save_file
    from transformers import AutoFeatureExtractor, Wav2Vec2ForCTC, get_linear_schedule_with_warmup

    random.seed(a.seed); np.random.seed(a.seed); torch.manual_seed(a.seed)
    device = "cuda" if torch.cuda.is_available() else "cpu"
    out = Path(a.out)
    out.mkdir(parents=True, exist_ok=True)

    train_rows = read_manifests(a.train, a.max_seconds)
    if a.allow_licence is not None:
        train_rows = [r for r in train_rows if r.get("licence") in set(a.allow_licence)]
    eval_rows = read_manifests(a.eval, a.max_seconds) if a.eval else []
    train_ids = {r["clip_id"] for r in train_rows}
    leak = [r["clip_id"] for r in eval_rows if r["clip_id"] in train_ids]
    if leak:
        raise SystemExit(f"{len(leak)} eval clips are also in training data, e.g. {leak[:3]}")
    print(f"train {len(train_rows)} rows, eval {len(eval_rows)} rows on {device}", flush=True)

    # vocabulary
    if a.mode == "adapter" and a.init == "existing":
        from huggingface_hub import hf_hub_download
        vp = os.path.join(a.base, "vocab.json") if os.path.isdir(a.base) else hf_hub_download(a.base, "vocab.json")
        vocab = json.load(open(vp, encoding="utf-8"))[a.lang_iso]
    else:
        vocab = build_vocab([clean_text(r["text"]) for r in train_rows])
    id2tok = {i: t for t, i in vocab.items()}
    unk_chars = Counter(ch for r in train_rows for ch in clean_text(r["text"]) if ch != " " and ch not in vocab)
    if unk_chars:
        print("characters not in the vocabulary (mapped to <unk>):", dict(unk_chars.most_common(10)))

    fe = AutoFeatureExtractor.from_pretrained(a.base)
    kw = dict(attention_dropout=0.0, hidden_dropout=0.0, feat_proj_dropout=0.0, layerdrop=0.0,
              ctc_loss_reduction="mean", pad_token_id=vocab["<pad>"], vocab_size=len(vocab),
              ignore_mismatched_sizes=True)
    if a.mode == "adapter" and a.init == "existing":
        model = Wav2Vec2ForCTC.from_pretrained(a.base, target_lang=a.lang_iso, **kw)
    else:
        model = Wav2Vec2ForCTC.from_pretrained(a.base, **kw)
    if a.mode == "adapter":
        if a.init == "new":
            model.init_adapter_layers()
        model.freeze_base_model()
        params = model._get_adapters()
        for p in params.values():
            p.requires_grad = True
        trainable = list(params.values())
    else:
        model.freeze_feature_encoder()
        trainable = [p for p in model.parameters() if p.requires_grad]
    if a.grad_checkpointing:
        model.gradient_checkpointing_enable()
    model.to(device).train()
    print(f"trainable parameters: {sum(p.numel() for p in trainable):,}", flush=True)

    train = Data(train_rows, vocab, fe, max_seconds=a.max_seconds)
    evald = Data(eval_rows, vocab, fe, max_seconds=a.max_seconds) if eval_rows else None
    steps_per_epoch = math.ceil(len(train) / (a.batch_size * a.grad_accum))
    total = a.max_steps or int(steps_per_epoch * a.epochs)
    opt = torch.optim.AdamW(trainable, lr=a.lr)
    sched = get_linear_schedule_with_warmup(opt, min(a.warmup_steps, total // 10 + 1), total)
    scaler = torch.amp.GradScaler("cuda", enabled=a.fp16 and device == "cuda")

    log = []
    if evald:
        w, c = evaluate(model, evald, device, a.batch_size, id2tok, a.eval_limit or None)
        log.append({"step": 0, "eval_wer": w, "eval_cer": c})
        print(f"step 0 eval WER {w:.4f} CER {c:.4f}", flush=True)

    # length-sorted buckets keep padding low
    order = sorted(range(len(train)), key=lambda i: len(train_rows[i]["text"]))
    batches = [order[i:i + a.batch_size] for i in range(0, len(order), a.batch_size)]
    step, t0, best = 0, time.time(), None
    while step < total:
        random.shuffle(batches)
        for bi, b in enumerate(batches):
            inp = collate([train[i] for i in b])
            with torch.autocast(device_type=device, dtype=torch.float16, enabled=a.fp16 and device == "cuda"):
                loss = model(**{k: v.to(device) for k, v in inp.items()}).loss / a.grad_accum
            scaler.scale(loss).backward()
            if (bi + 1) % a.grad_accum:
                continue
            scaler.unscale_(opt)
            torch.nn.utils.clip_grad_norm_(trainable, 1.0)
            scaler.step(opt); scaler.update(); opt.zero_grad(set_to_none=True); sched.step()
            step += 1
            if step % 10 == 0 or step == total:
                print(f"step {step}/{total} loss {loss.item() * a.grad_accum:.4f} "
                      f"{(time.time() - t0) / step:.2f}s/step", flush=True)
            if evald and (step % a.eval_every == 0 or step == total):
                w, c = evaluate(model, evald, device, a.batch_size, id2tok, a.eval_limit or None)
                log.append({"step": step, "eval_wer": w, "eval_cer": c})
                print(f"step {step} eval WER {w:.4f} CER {c:.4f}", flush=True)
                if best is None or w < best:
                    best = w
                    save(model, a, out, vocab, save_file)
            if step >= total:
                break
    if not evald:
        save(model, a, out, vocab, save_file)
    licences = Counter(r.get("licence", "unknown") for r in train_rows)
    json.dump({"base": a.base, "base_licence": "CC-BY-NC-4.0" if "mms" in a.base else "see model card",
               "mode": a.mode, "init": a.init, "lang_iso": a.lang_iso, "train_manifests": a.train,
               "eval_manifests": a.eval, "train_rows": len(train_rows), "train_licences": licences,
               "steps": step, "seconds": round(time.time() - t0, 1), "log": log, "args": vars(a)},
              open(out / "provenance.json", "w"), indent=1, default=str)
    print("saved to", out)


def save(model, a, out: Path, vocab, save_file) -> None:
    if a.mode == "adapter":
        save_file({k: v.detach().cpu().contiguous() for k, v in model._get_adapters().items()},
                  str(out / f"adapter.{a.lang_iso}.safetensors"), metadata={"format": "pt"})
        json.dump({a.lang_iso: vocab}, open(out / "vocab.json", "w", encoding="utf-8"), ensure_ascii=False)
    else:
        model.save_pretrained(out / "model")
        json.dump(vocab, open(out / "model" / "vocab.json", "w", encoding="utf-8"), ensure_ascii=False)


if __name__ == "__main__":
    main()
