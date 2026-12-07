"""MMS-TTS (VITS) speech synthesis with a per-language model map.

Models are loaded on first use and cached. The map lives in config
[tts.languages]; each entry records its licence and whether it is dev-only, and
`/v1/tts` returns both in headers so nothing dev-only slips into a release
unnoticed.

Lingala note: Meta published no MMS-TTS model for Lingala. The configured
default is a third-party fine-tune (see config/worker.toml); Okiri's own voice
should replace it (docs/speech-worker.md, "TTS for Lingala").
"""
from __future__ import annotations

import threading
import unicodedata

import numpy as np

from .audio import resample
from .config import Config


class TtsError(ValueError):
    pass


class MmsTts:
    def __init__(self, cfg: Config):
        self.cfg = cfg
        self._models: dict[str, tuple] = {}
        self._lock = threading.Lock()

    def languages(self) -> dict[str, dict]:
        return {k: {"model": v.model, "licence": v.licence, "dev_only": v.dev_only}
                for k, v in self.cfg.tts.languages.items()}

    def _load(self, lang: str):
        spec = self.cfg.tts_language(lang)
        with self._lock:
            if lang not in self._models:
                import torch
                from transformers import AutoTokenizer, VitsModel
                torch.set_num_threads(self.cfg.asr.torch_threads)
                tok = AutoTokenizer.from_pretrained(spec.model)
                model = VitsModel.from_pretrained(spec.model).eval()
                self._models[lang] = (tok, model)
            return self._models[lang]

    def synthesize(self, text: str, lang: str, seed: int | None = 0) -> tuple[np.ndarray, int]:
        text = unicodedata.normalize("NFC", text).strip()
        if not text:
            raise TtsError("empty text")
        if len(text) > 1000:
            raise TtsError("text longer than 1000 characters; split it")
        import torch
        tok, model = self._load(lang)
        inputs = tok(text, return_tensors="pt")
        if inputs["input_ids"].shape[-1] == 0:
            raise TtsError("no characters of this text are in the voice's vocabulary")
        if seed is not None:
            torch.manual_seed(seed)  # VITS samples durations/noise: make output repeatable
        with torch.inference_mode():
            wav = model(**inputs).waveform[0].cpu().numpy()
        sr = model.config.sampling_rate
        out_sr = self.cfg.tts.sample_rate_out or sr
        return resample(wav, sr, out_sr), out_sr
