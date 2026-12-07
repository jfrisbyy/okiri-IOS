"""Model-backed parts: MMS-1b-all CTC posteriors and F0 extraction. Heavy imports are lazy.

The speech worker can pass its own already-loaded model and processor to `MMSBackend` so the
1 B-parameter model is held in memory once.
"""
from __future__ import annotations

import numpy as np

SR = 16000
FRAME_SEC = 0.02  # wav2vec2 / MMS frame stride (320 samples at 16 kHz)


class MMSBackend:
    def __init__(self, model_dir: str = "facebook/mms-1b-all", model=None, processor=None,
                 threads: int | None = None):
        import torch
        from transformers import AutoProcessor, Wav2Vec2ForCTC
        if threads:
            torch.set_num_threads(threads)
        self._torch = torch
        self.processor = processor or AutoProcessor.from_pretrained(model_dir)
        self.model = model or Wav2Vec2ForCTC.from_pretrained(model_dir)
        self.model.eval()
        self.lang: str | None = None

    def set_language(self, iso3: str) -> None:
        if iso3 == self.lang:
            return
        self.processor.tokenizer.set_target_lang(iso3)
        self.model.load_adapter(iso3)
        self.lang = iso3

    @property
    def vocab(self) -> dict[str, int]:
        return self.processor.tokenizer.get_vocab()

    @property
    def blank(self) -> int:
        return self.processor.tokenizer.pad_token_id

    def log_probs(self, audio: np.ndarray, iso3: str) -> np.ndarray:
        """(T, V) log posteriors for 16 kHz mono float audio."""
        self.set_language(iso3)
        inp = self.processor(audio, sampling_rate=SR, return_tensors="pt")
        with self._torch.no_grad():
            logits = self.model(**inp).logits[0]
        return self._torch.log_softmax(logits.float(), dim=-1).numpy()

    def greedy(self, log_probs: np.ndarray) -> str:
        ids = log_probs.argmax(axis=-1)
        return self.processor.decode(ids)


def f0_semitones(audio: np.ndarray, sr: int = SR, hop_sec: float = 0.01,
                 fmin: float = 60.0, fmax: float = 400.0) -> tuple[np.ndarray, np.ndarray]:
    """pYIN F0 (librosa, ISC licence) -> (semitones re 100 Hz with NaN when unvoiced, voiced prob)."""
    import librosa
    hop = int(sr * hop_sec)
    f0, voiced, prob = librosa.pyin(audio, fmin=fmin, fmax=fmax, sr=sr, frame_length=1024,
                                    hop_length=hop)
    st = 12 * np.log2(f0 / 100.0)
    st[~voiced] = np.nan
    return st, prob
