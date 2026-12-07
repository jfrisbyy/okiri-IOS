"""Whisper via faster-whisper, used for the learner's own-language pass
(English, French, ...) in code-switch detection. faster-whisper gives a
probability per word, which the span scorer needs.

Whisper cannot recognise Lingala (74.7% WER for large-v3 on FLEURS,
docs/language-expansion.md §3.2); it is only ever the *native* pass here.
Weights: MIT code, Apache-2.0 / MIT weights, so commercially usable.
"""
from __future__ import annotations

import threading

import numpy as np

from ..config import Config
from ..types import Word
from .base import RecognitionResult


class WhisperRecognizer:
    name = "whisper"

    def __init__(self, cfg: Config, langs: list[str] | None = None):
        self.cfg = cfg
        self._model = None
        self._lock = threading.Lock()
        self._langs = langs or ["en", "fr", "es", "pt", "hi", "zh"]

    def languages(self) -> list[str]:
        return list(self._langs)

    def load(self):
        with self._lock:
            if self._model is None:
                from faster_whisper import WhisperModel  # optional dependency
                dev = self.cfg.asr.device
                dev = "cpu" if dev in ("auto", "mps") else dev
                self._model = WhisperModel(self.cfg.codeswitch.whisper_model, device=dev,
                                           compute_type=self.cfg.codeswitch.whisper_compute_type,
                                           cpu_threads=self.cfg.asr.torch_threads)
        return self._model

    def recognize(self, audio: np.ndarray, lang: str, offset_s: float = 0.0,
                  keep_log_probs: bool = False) -> RecognitionResult:
        model = self.load()
        segments, _info = model.transcribe(
            audio.astype(np.float32), language=lang, word_timestamps=True, beam_size=5,
            temperature=0.0, condition_on_previous_text=False, vad_filter=False)
        words = []
        for seg in segments:
            for w in seg.words or []:
                text = w.word.strip()
                if text:
                    words.append(Word(text, offset_s + w.start, offset_s + w.end,
                                      float(w.probability), lang))
        return RecognitionResult(words, lang, model=f"faster-whisper:{self.cfg.codeswitch.whisper_model}")
