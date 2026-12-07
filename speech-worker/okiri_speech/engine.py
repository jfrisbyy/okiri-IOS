"""The worker's pipelines: batch captioning, chunked recognition, alignment,
code-switch detection and TTS, over pluggable recognisers.

`Engine` holds lazily-loaded models. Tests construct it with fake recognisers.
"""
from __future__ import annotations

import time
from dataclasses import dataclass, replace
from pathlib import Path
from typing import Optional

import numpy as np

from . import codeswitch, segmenting
from .asr.base import Recognizer
from .config import Config
from .correction import Corrector, LlmCorrector, NullCorrector, correct_segments
from .streaming import SessionManager, StreamSession
from .types import Segment, Word

ROOT = Path(__file__).resolve().parent.parent  # speech-worker/


@dataclass
class CaptionResult:
    lang: str
    duration_s: float
    segments: list[Segment]
    model: str
    compute_s: float
    corrected_by: Optional[str] = None

    @property
    def rtf(self) -> float:
        return self.compute_s / max(self.duration_s, 1e-9)

    def to_dict(self) -> dict:
        return {
            "lang": self.lang,
            "duration_s": round(self.duration_s, 3),
            "model": self.model,
            "corrected_by": self.corrected_by,
            "compute_s": round(self.compute_s, 3),
            "real_time_factor": round(self.rtf, 4),
            "text": " ".join(s.text for s in self.segments),
            "heard_text": " ".join(s.heard_text for s in self.segments),
            "segments": [s.to_dict() for s in self.segments],
        }


class Engine:
    def __init__(self, cfg: Config, recognizer: Recognizer | None = None,
                 native_recognizer: Recognizer | None = None, corrector: Corrector | None = None,
                 tts=None, lid=None):
        self.cfg = cfg
        self._recognizer = recognizer
        self._native = native_recognizer
        self.corrector = corrector or (LlmCorrector(cfg.correction) if cfg.correction.mode == "llm"
                                       else NullCorrector())
        self._tts = tts
        self._lid = lid
        self.sessions = SessionManager(cfg.streaming)

    # ------------------------------------------------------------- components
    @property
    def recognizer(self) -> Recognizer:
        if self._recognizer is None:
            from .asr.mms import MmsRecognizer
            self._recognizer = MmsRecognizer(self.cfg)
        return self._recognizer

    @property
    def native_recognizer(self) -> Recognizer:
        if self._native is None:
            kind = self.cfg.codeswitch.native_recognizer
            if kind == "mms":
                self._native = self.recognizer  # same model, other adapter
            elif kind == "whisper":
                from .asr.whisper import WhisperRecognizer
                self._native = WhisperRecognizer(self.cfg)
            else:
                from .asr.provider import ProviderRecognizer
                self._native = ProviderRecognizer(None, self.cfg.asr.sample_rate)
        return self._native

    @property
    def tts(self):
        if self._tts is None:
            from .tts import MmsTts
            self._tts = MmsTts(self.cfg)
        return self._tts

    # ------------------------------------------------------------- captioning
    def windows(self, audio: np.ndarray, max_window_s: float | None = None) -> list[tuple[float, float]]:
        sr = self.cfg.asr.sample_rate
        dur = len(audio) / sr
        seg_cfg = self.cfg.segmenting
        if max_window_s:
            seg_cfg = replace(seg_cfg, max_window_s=max_window_s,
                              min_window_s=min(seg_cfg.min_window_s, max_window_s / 2))
        sil = segmenting.silent_runs(audio, sr, seg_cfg)
        wins = segmenting.plan_windows(dur, sil, seg_cfg)
        return [segmenting.trim_silence_edges(w, sil) for w in wins]

    def recognize_long(self, audio: np.ndarray, lang: str,
                       max_window_s: float | None = None) -> tuple[list[Word], str]:
        sr = self.cfg.asr.sample_rate
        words: list[Word] = []
        model = ""
        for s, e in self.windows(audio, max_window_s):
            chunk = audio[int(s * sr): int(e * sr)]
            if len(chunk) < sr // 10:
                continue
            res = self.recognizer.recognize(chunk, lang, offset_s=s)
            words.extend(res.words)
            model = res.model
        return words, model

    def caption(self, audio: np.ndarray, lang: str, correct: bool = False) -> CaptionResult:
        sr = self.cfg.asr.sample_rate
        dur = len(audio) / sr
        if dur > self.cfg.service.max_audio_seconds:
            raise ValueError("audio longer than service.max_audio_seconds")
        t0 = time.perf_counter()
        words, model = self.recognize_long(audio, lang)
        segs = segmenting.words_to_segments(words, self.cfg.segmenting, lang)
        corrected_by = None
        if correct and not isinstance(self.corrector, NullCorrector):
            aligner = self._span_aligner(audio, lang)
            segs = correct_segments(segs, self.corrector, self.cfg.correction, lang, aligner)
            if any(s.corrections for s in segs):
                corrected_by = self.corrector.name
        return CaptionResult(lang, dur, segs, model, time.perf_counter() - t0, corrected_by)

    def _span_aligner(self, audio: np.ndarray, lang: str):
        rec = self.recognizer
        if not hasattr(rec, "align"):
            return None
        sr = self.cfg.asr.sample_rate

        def aligner(start: float, end: float, text: str) -> list[Word]:
            pad = 0.1
            s, e = max(0.0, start - pad), min(len(audio) / sr, end + pad)
            return rec.align(audio[int(s * sr): int(e * sr)], lang, text, offset_s=s,
                             source="corrected")
        return aligner

    def align(self, audio: np.ndarray, lang: str, text: str) -> list[Word]:
        rec = self.recognizer
        if not hasattr(rec, "align"):
            raise ValueError("the configured recogniser cannot force-align")
        return rec.align(audio, lang, text)

    # -------------------------------------------------------------- streaming
    def stream_chunk(self, session_id: str, lang: str, chunk: np.ndarray, final: bool = False):
        self.cfg.asr_language(lang)  # validates the language

        def factory():
            return StreamSession(
                lang=lang, cfg=self.cfg.streaming, sample_rate=self.cfg.asr.sample_rate,
                recognize=lambda a, off: self.recognizer.recognize(a, lang, offset_s=off).words)

        sess = self.sessions.get_or_create(session_id, factory)
        if sess.lang != lang:
            raise ValueError("a streaming session keeps one language")
        res = sess.add(chunk, final=final)
        if final:
            self.sessions.close(session_id)
        return res

    # ------------------------------------------------------------ code-switch
    def codeswitch(self, audio: np.ndarray, target_lang: str, native_lang: str) -> dict:
        t0 = time.perf_counter()
        # Short windows: measured, MMS-1B drops a short switch (1.2 s of English)
        # at the end of a 24 s window that it recognises perfectly on its own.
        win = self.cfg.codeswitch.max_window_s
        target_words, target_model = self.recognize_long(audio, target_lang, win)
        native = self.native_recognizer
        sr = self.cfg.asr.sample_rate
        native_words: list[Word] = []
        native_model = ""
        for s, e in self.windows(audio, win):
            chunk = audio[int(s * sr): int(e * sr)]
            if len(chunk) < sr // 10:
                continue
            res = native.recognize(chunk, native_lang, offset_s=s)
            native_words.extend(res.words)
            native_model = res.model
        cs = self.cfg.codeswitch
        lid = None
        if cs.lid == "mms-lid":
            lid_model = self._lid_model()
            lid = lambda a, b: lid_model.span_probs(audio, a, b, [target_lang, native_lang])  # noqa: E731
        runs = codeswitch.detect(
            target_words, native_words, cs, target_lang, native_lang, lid,
            codeswitch.load_lexicon(self._lexicon_dir(), target_lang),
            codeswitch.load_lexicon(self._lexicon_dir(), native_lang),
            self._textlid(target_lang, native_lang))
        return {
            "target_lang": target_lang, "native_lang": native_lang,
            "duration_s": round(len(audio) / sr, 3),
            "models": {"target": target_model, "native": native_model,
                       "lid": cs.lid_model if cs.lid == "mms-lid" else "scores"},
            "compute_s": round(time.perf_counter() - t0, 3),
            "runs": [r.to_dict() for r in runs],
        }

    def _textlid(self, *langs: str):
        from .textlid import TextLid
        key = tuple(sorted(langs))
        cache = self.__dict__.setdefault("_textlid_cache", {})
        if key not in cache:
            cache[key] = TextLid.from_dir(self._lexicon_dir(), langs,
                                          self.cfg.codeswitch.text_lexicon_bonus)
        return cache[key]

    def _lexicon_dir(self) -> str:
        d = self.cfg.codeswitch.lexicon_dir
        if d and not Path(d).is_absolute():
            d = str(ROOT / d)
        return d

    def _lid_model(self):
        if self._lid is None:
            from .lid import MmsLid
            self._lid = MmsLid(self.cfg)
        return self._lid
