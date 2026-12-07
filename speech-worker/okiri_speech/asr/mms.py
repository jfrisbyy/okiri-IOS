"""Meta MMS-1b-all recognition with per-language adapters.

One 1B-parameter base model is loaded once; each language is a ~9 MB adapter
(adapter layers + output head) and a character vocabulary. Adapters are kept in
an LRU cache of state dicts and swapped in under a lock, so any MMS-supported
language (1,162) is a config line, and Okiri's own fine-tuned adapters drop in
through `adapter_path` (a folder holding adapter.<iso>.safetensors and
vocab.json, as training/finetune_adapter.py writes).

LICENCE: MMS weights are CC-BY-NC 4.0 (development and testing only).
"""
from __future__ import annotations

import json
import os
import threading
from collections import OrderedDict
from pathlib import Path

import numpy as np

from ..alignment import align_words, greedy_words, log_softmax
from ..config import Config
from ..types import Word
from .base import RecognitionResult

SPECIAL = ("<s>", "</s>", "<unk>", "<pad>")


class MmsRecognizer:
    name = "mms"

    def __init__(self, cfg: Config):
        self.cfg = cfg
        self._lock = threading.RLock()
        self._model = None
        self._fe = None
        self._device = "cpu"
        self._dtype = None
        self._current: str | None = None  # iso code of the adapter now in the model
        self._adapters: OrderedDict[str, dict] = OrderedDict()
        self._vocabs: dict[str, dict[str, int]] = {}

    # ------------------------------------------------------------------ setup
    def languages(self) -> list[str]:
        return sorted(self.cfg.asr.languages)

    def _file(self, name: str, folder: str = "") -> str:
        if folder:
            p = Path(folder) / name
            if not p.exists():
                raise FileNotFoundError(p)
            return str(p)
        base = self.cfg.asr.base_model
        if os.path.isdir(base):
            return str(Path(base) / name)
        from huggingface_hub import hf_hub_download
        return hf_hub_download(base, name)

    def load(self) -> None:
        with self._lock:
            if self._model is not None:
                return
            import torch
            from transformers import AutoFeatureExtractor, Wav2Vec2ForCTC

            a = self.cfg.asr
            dev = a.device
            if dev == "auto":
                dev = "cuda" if torch.cuda.is_available() else "cpu"
            self._device = dev
            self._dtype = getattr(torch, a.dtype_gpu if dev == "cuda" else a.dtype_cpu)
            torch.set_num_threads(a.torch_threads)
            first = next(iter(a.languages.values())).adapter if a.languages else "eng"
            self._fe = AutoFeatureExtractor.from_pretrained(a.base_model)
            model = Wav2Vec2ForCTC.from_pretrained(
                a.base_model, target_lang=first, ignore_mismatched_sizes=True,
                torch_dtype=self._dtype)
            model.eval().to(dev)
            self._model = model
            self._current = None  # force our own adapter load on first use

    # --------------------------------------------------------------- adapters
    def _vocab(self, lang: str) -> dict[str, int]:
        if lang in self._vocabs:
            return self._vocabs[lang]
        spec = self.cfg.asr_language(lang)
        if spec.adapter_path:
            vocab = json.load(open(self._file("vocab.json", spec.adapter_path), encoding="utf-8"))
            vocab = vocab.get(spec.adapter, vocab)
        else:
            vocab = json.load(open(self._file("vocab.json"), encoding="utf-8"))[spec.adapter]
        self._vocabs[lang] = vocab
        return vocab

    def _adapter_state(self, lang: str) -> dict:
        spec = self.cfg.asr_language(lang)
        key = f"{spec.adapter}@{spec.adapter_path}"
        if key in self._adapters:
            self._adapters.move_to_end(key)
            return self._adapters[key]
        from safetensors.torch import load_file
        state = load_file(self._file(f"adapter.{spec.adapter}.safetensors", spec.adapter_path))
        self._adapters[key] = state
        while len(self._adapters) > self.cfg.asr.adapter_cache_size:
            self._adapters.popitem(last=False)
        return state

    def _use(self, lang: str) -> None:
        """Put `lang`'s adapter and head into the model (call under the lock)."""
        spec = self.cfg.asr_language(lang)
        key = f"{spec.adapter}@{spec.adapter_path}"
        if self._current == key:
            return
        import torch
        state = self._adapter_state(lang)
        model = self._model
        vocab_size = state["lm_head.weight"].shape[0]
        if model.lm_head.out_features != vocab_size:
            model.lm_head = torch.nn.Linear(state["lm_head.weight"].shape[1], vocab_size)
            model.config.vocab_size = vocab_size
        missing, unexpected = model.load_state_dict(state, strict=False)
        if unexpected:
            raise RuntimeError(f"adapter for {lang} has unexpected keys: {unexpected[:3]}")
        model.to(device=self._device, dtype=self._dtype)
        self._current = key

    # ------------------------------------------------------------ recognition
    def log_probs(self, audio: np.ndarray, lang: str) -> tuple[np.ndarray, dict[int, str]]:
        """Frame log-probabilities [frames, vocab] and the id -> token map."""
        import torch
        self.load()
        sr = self.cfg.asr.sample_rate
        if len(audio) < sr // 10:  # shorter than 100 ms: nothing to recognise
            audio = np.pad(audio, (0, sr // 10 - len(audio)))
        with self._lock:
            self._use(lang)
            inp = self._fe(audio, sampling_rate=sr, return_tensors="pt")
            x = inp["input_values"].to(device=self._device, dtype=self._dtype)
            with torch.inference_mode():
                logits = self._model(x).logits[0].float().cpu().numpy()
        vocab = self._vocab(lang)
        id_to_token = {i: t for t, i in vocab.items()}
        return log_softmax(logits), id_to_token

    def recognize(self, audio: np.ndarray, lang: str, offset_s: float = 0.0,
                  keep_log_probs: bool = False) -> RecognitionResult:
        lp, id_to_token = self.log_probs(audio, lang)
        vocab = self._vocab(lang)
        words = greedy_words(
            lp, id_to_token, blank=vocab.get("<pad>", 0), delimiter="|",
            frame_s=self.cfg.alignment.frame_s, offset_s=offset_s, lang=lang,
            low_confidence=self.cfg.alignment.low_confidence, skip_tokens=SPECIAL)
        return RecognitionResult(words, lang, lp if keep_log_probs else None,
                                 self.cfg.alignment.frame_s,
                                 model=f"{self.cfg.asr.base_model}:{self.cfg.asr_language(lang).adapter}")

    def align(self, audio: np.ndarray, lang: str, text: str, offset_s: float = 0.0,
              log_probs: np.ndarray | None = None, source: str = "heard") -> list[Word]:
        """Force-align known text to audio (word timestamps for given text)."""
        if log_probs is None:
            log_probs, _ = self.log_probs(audio, lang)
        vocab = self._vocab(lang)
        lower = {k.lower(): v for k, v in vocab.items() if k not in SPECIAL}

        def enc(ch: str):
            return vocab.get(ch, lower.get(ch.lower()))

        return align_words(log_probs, text, enc, blank=vocab.get("<pad>", 0),
                           delimiter_id=vocab.get("|"), frame_s=self.cfg.alignment.frame_s,
                           offset_s=offset_s, lang=lang, source=source,
                           low_confidence=self.cfg.alignment.low_confidence)
