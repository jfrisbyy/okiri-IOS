"""The recogniser interface every backend implements (MMS, Whisper, providers)."""
from __future__ import annotations

from dataclasses import dataclass, field
from typing import Optional, Protocol

import numpy as np

from ..types import Word


@dataclass
class RecognitionResult:
    words: list[Word]
    lang: str
    # Per-frame log-probabilities, kept only by CTC backends that were asked
    # for them (forced alignment, code-switch scoring). [frames, vocab].
    log_probs: Optional[np.ndarray] = None
    frame_s: float = 0.02
    model: str = ""
    extra: dict = field(default_factory=dict)

    @property
    def text(self) -> str:
        return " ".join(w.text for w in self.words)


class Recognizer(Protocol):
    """Speech in, timed words out.

    `audio` is mono float32 at the configured sample rate. `offset_s` is added
    to every timestamp so windows of a long file come back in file time.
    """

    name: str

    def languages(self) -> list[str]: ...

    def recognize(self, audio: np.ndarray, lang: str, offset_s: float = 0.0,
                  keep_log_probs: bool = False) -> RecognitionResult: ...
