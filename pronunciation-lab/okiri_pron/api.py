"""Public API for the speech worker.

    from okiri_pron.api import PronunciationScorer
    scorer = PronunciationScorer(backend)          # backend: acoustic.MMSBackend or compatible
    result = scorer.score(audio_16k, "ọkọ́ mi dé", "yo", reference_audio=native_clip)
    result.to_dict()

The backend must provide: ``log_probs(audio, iso3) -> (T, V) ndarray``, ``vocab`` (dict) for the
currently selected language, ``blank`` (int) and ``greedy(log_probs) -> str``. Anything that
does (MMS-1b-all, a fine-tuned XLS-R, a phone model such as ZIPA with a phone vocabulary) works.
"""
from __future__ import annotations

from dataclasses import asdict, dataclass, field

import numpy as np

from . import gop, languages, prosody, text
from .feedback import Confidence, Thresholds, audio_gate, sound_message, tone_message, contour_message

FRAME_SEC = 0.02


@dataclass
class SyllableOut:
    text: str
    word: int
    tone: str | None
    start: float
    end: float
    pitch: float | None           # semitones re speaker median
    ref_pitch: float | None = None


@dataclass
class WordOut:
    word: str
    start: float
    end: float
    score: float                  # GOP-SF of the weakest sound (log prob, <= 0)
    band: str
    weakest: str | None
    heard_as: str | None
    message: str


@dataclass
class AttemptResult:
    lang: str
    text: str
    confidence: str
    notice: str | None
    heard: str
    words: list[WordOut] = field(default_factory=list)
    syllables: list[SyllableOut] = field(default_factory=list)
    pitch_line: list[float | None] = field(default_factory=list)       # 10 ms hop
    ref_pitch_line: list[float | None] = field(default_factory=list)
    tone: dict | None = None
    melody: dict | None = None
    rhythm: dict | None = None
    messages: list[str] = field(default_factory=list)
    counts_toward_level: bool = False   # always False until calibrated (D8)

    def to_dict(self) -> dict:
        return asdict(self)


def _nan_to_none(a):
    return [None if (x is None or x != x) else round(float(x), 2) for x in a]


class PronunciationScorer:
    def __init__(self, backend, f0_fn=None, thresholds: dict | None = None,
                 calibrated: dict | None = None):
        """thresholds/calibrated: per-language overrides, e.g. {"yo": Thresholds(...)},
        {"yo": Confidence.INDICATIVE}. Default confidence is PRACTICE everywhere."""
        self.backend = backend
        if f0_fn is None:
            from .acoustic import f0_semitones
            f0_fn = f0_semitones
        self.f0_fn = f0_fn
        self.thresholds = thresholds or {}
        self.calibrated = calibrated or {}

    def _analyse(self, audio, txt, lang):
        lp = self.backend.log_probs(audio, lang.mms)
        vocab = self.backend.vocab
        prep = text.prepare(txt, vocab)
        g = gop.score(lp, prep, vocab, lang, blank=self.backend.blank)
        sy = prosody.syllable_timings(prep, [(s.start, s.end) for s in g.segments], lang, FRAME_SEC)
        st, _ = self.f0_fn(audio)
        return lp, prep, g, sy, st, prosody.syllable_pitch(st, sy)

    def score(self, audio: np.ndarray, expected_text: str, lang_code: str,
              reference_audio: np.ndarray | None = None, snr_db: float | None = None,
              tone_text: str | None = None) -> AttemptResult:
        """Score one attempt. tone_text: the same line with tone marks, where everyday spelling
        has none (Lingala, Hausa, Igbo); its tones drive the tone check."""
        lang = languages.get(lang_code)
        th = self.thresholds.get(lang_code, Thresholds())
        conf = Confidence(self.calibrated.get(lang_code, Confidence.PRACTICE))
        res = AttemptResult(lang_code, expected_text, conf.value, None, "")
        try:
            lp, prep, g, sy, st, sp = self._analyse(audio, expected_text, lang)
        except ValueError:
            res.notice = "That was too short for the line. Try saying all of it."
            res.confidence = Confidence.NO_JUDGEMENT.value
            return res
        heard = self.backend.greedy(lp)
        res.heard = heard
        speech_sec = (g.segments[-1].end - g.segments[0].start) * FRAME_SEC if g.segments else 0.0
        cer = _cer(prep.text, heard)
        notice = audio_gate(snr_db, speech_sec, cer, th)
        if notice:
            res.notice = notice
            conf = Confidence.NO_JUDGEMENT
            res.confidence = conf.value
        for w in g.words:
            weak = next(t for t in g.tokens if t.index == w.weakest)
            fb = sound_message(weak.char, w.sf_min, weak.heard_as, conf, th)
            res.words.append(WordOut(w.word, w.start * FRAME_SEC, w.end * FRAME_SEC, round(w.sf_min, 3),
                                     fb.band, weak.char, weak.heard_as, fb.message))
        res.pitch_line = _nan_to_none(prosody.speaker_normalize(st))
        tones = [s.tone for s in sy]
        if tone_text:
            tw = [text.units(w) for w in text.normalize(tone_text).split(" ")]
            tlang_sy = [s for wi, us in enumerate(tw) for s in text.syllabify(us, lang, wi)]
            if len(tlang_sy) == len(sy):
                tones = [s.tone for s in tlang_sy]
        res.syllables = [SyllableOut(s.text, s.word, t, round(s.start, 3), round(s.end, 3),
                                     None if p != p else round(float(p), 2))
                         for s, t, p in zip(sy, tones, sp)]
        if lang.tonal and lang.tone_levels:
            tc = prosody.tone_target_check(sp, tones, lang.tone_levels)
            res.tone = {"pairs": tc.pairs, "agree": tc.agree, "score": tc.score,
                        "per_syllable": tc.per_syllable}
            sd = float(np.nanstd(sp)) if np.isfinite(sp).sum() > 2 else None
            res.messages.append(tone_message(tc.agree / tc.pairs if tc.pairs else 0.0, tc.pairs, conf, sd))
        if reference_audio is not None and conf != Confidence.NO_JUDGEMENT:
            try:
                _, _, _, rsy, rst, rsp = self._analyse(reference_audio, expected_text, lang)
            except ValueError:
                rsy = None
            if rsy is not None and len(rsy) == len(sy):
                res.ref_pitch_line = _nan_to_none(prosody.speaker_normalize(rst))
                for so, p in zip(res.syllables, rsp):
                    so.ref_pitch = None if p != p else round(float(p), 2)
                mel = prosody.syllable_contour_similarity(sp, rsp)
                res.melody = mel
                res.rhythm = prosody.rhythm_similarity(np.array([s.end - s.start for s in sy]),
                                                       np.array([s.end - s.start for s in rsy]))
                res.messages.append(contour_message(mel["corr"], mel["range_ratio"], conf))
        return res


def _cer(a: str, b: str) -> float:
    a, b = text.normalize(a), text.normalize(b)
    prev = list(range(len(b) + 1))
    for i, ca in enumerate(a, 1):
        cur = [i]
        for j, cb in enumerate(b, 1):
            cur.append(min(prev[j] + 1, cur[j - 1] + 1, prev[j - 1] + (ca != cb)))
        prev = cur
    return prev[-1] / max(len(a), 1)
