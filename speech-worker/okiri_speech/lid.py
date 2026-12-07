"""Optional acoustic span language ID with MMS-LID (facebook/mms-lid-126).

Enabled with [codeswitch] lid = "mms-lid". It loads a second 1B model, so it is
off by default; the two-pass score comparison usually suffices. CC-BY-NC 4.0,
like the rest of MMS.
"""
from __future__ import annotations

import threading

import numpy as np

from .config import Config

# Okiri language codes -> MMS-LID ISO 639-3 labels
ISO3 = {"ln": "lin", "fr": "fra", "en": "eng", "sw": "swh", "es": "spa", "pt": "por",
        "hi": "hin", "zh": "cmn"}


class MmsLid:
    def __init__(self, cfg: Config):
        self.cfg = cfg
        self._lock = threading.Lock()
        self._model = None
        self._fe = None

    def _load(self):
        with self._lock:
            if self._model is None:
                import torch
                from transformers import AutoFeatureExtractor, Wav2Vec2ForSequenceClassification
                torch.set_num_threads(self.cfg.asr.torch_threads)
                self._fe = AutoFeatureExtractor.from_pretrained(self.cfg.codeswitch.lid_model)
                self._model = Wav2Vec2ForSequenceClassification.from_pretrained(
                    self.cfg.codeswitch.lid_model).eval()
        return self._model, self._fe

    def span_probs(self, audio: np.ndarray, start: float, end: float, langs: list[str]) -> dict[str, float]:
        """Probabilities for `langs` on audio[start:end], renormalised over them."""
        import torch
        model, fe = self._load()
        sr = self.cfg.asr.sample_rate
        seg = audio[int(start * sr): int(end * sr)]
        if len(seg) < sr // 2:  # pad very short spans to 0.5 s
            seg = np.pad(seg, (0, sr // 2 - len(seg)))
        inp = fe(seg, sampling_rate=sr, return_tensors="pt")
        with torch.inference_mode():
            logits = model(**inp).logits[0]
        label2id = model.config.label2id
        ids = {lang: label2id.get(ISO3.get(lang, lang)) for lang in langs}
        vals = {k: float(logits[i]) for k, i in ids.items() if i is not None}
        if not vals:
            return {}
        m = max(vals.values())
        ex = {k: np.exp(v - m) for k, v in vals.items()}
        z = sum(ex.values())
        return {k: v / z for k, v in ex.items()}
