"""Interface for an external recogniser used as the learner's-own-language pass
in code-switch detection (Deepgram, AssemblyAI, Gemini, ...).

The worker never calls a paid provider on its own. A provider is wired by the
owner: implement `ProviderClient.transcribe` and pass it to
`ProviderRecognizer`. The app already talks to Deepgram directly for supported
target languages (docs/speaking-engine-design.md); this exists so the worker's
code-switch path can use the same provider for the native-language pass.
"""
from __future__ import annotations

from typing import Protocol

import numpy as np

from ..types import Word
from .base import RecognitionResult


class ProviderClient(Protocol):
    def transcribe(self, pcm16: bytes, sample_rate: int, lang: str) -> list[dict]:
        """Return words as dicts: {"word", "start", "end", "confidence"}."""
        ...


class ProviderNotConfigured(RuntimeError):
    pass


class ProviderRecognizer:
    name = "provider"

    def __init__(self, client: ProviderClient | None, sample_rate: int = 16000,
                 langs: list[str] | None = None):
        self.client = client
        self.sample_rate = sample_rate
        self._langs = langs or ["en", "fr"]

    def languages(self) -> list[str]:
        return list(self._langs)

    def recognize(self, audio: np.ndarray, lang: str, offset_s: float = 0.0,
                  keep_log_probs: bool = False) -> RecognitionResult:
        if self.client is None:
            raise ProviderNotConfigured(
                "codeswitch.native_recognizer = 'provider' but no ProviderClient is wired")
        pcm = (np.clip(audio, -1, 1) * 32767).astype("<i2").tobytes()
        raw = self.client.transcribe(pcm, self.sample_rate, lang)
        words = [Word(str(w["word"]), offset_s + float(w["start"]), offset_s + float(w["end"]),
                      float(w.get("confidence", 0.0)), lang) for w in raw]
        return RecognitionResult(words, lang, model="provider")
