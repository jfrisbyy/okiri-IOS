"""Plain data types shared by recognition, alignment, correction and the API."""
from __future__ import annotations

from dataclasses import asdict, dataclass, field
from typing import Literal, Optional

# "heard": the recogniser produced this word from the audio.
# "corrected": a correction pass (LLM or a person) put it there. A corrected
# word was NOT heard by the recogniser and must never be scored, counted as
# learner output, or used as an ASR training label without review.
WordSource = Literal["heard", "corrected"]


@dataclass
class Word:
    text: str
    start: float
    end: float
    confidence: Optional[float]
    lang: str = ""
    source: WordSource = "heard"
    # For corrected words: what the recogniser had heard in this place ("" if
    # the correction inserted a word the recogniser missed).
    heard: Optional[str] = None
    # "acoustic" (from CTC frames), "aligned" (forced alignment of given text)
    # or "interpolated" (no acoustic evidence; time placed between neighbours).
    timing: str = "acoustic"
    low_confidence: bool = False

    def to_dict(self) -> dict:
        d = asdict(self)
        if d["confidence"] is not None:
            d["confidence"] = round(d["confidence"], 4)
        d["start"] = round(d["start"], 3)
        d["end"] = round(d["end"], 3)
        if self.source == "heard":
            d.pop("heard")
        return d


@dataclass
class Correction:
    """One corrected span inside a segment, kept next to the heard words."""
    word_start: int          # index into Segment.words (first corrected word)
    word_end: int            # exclusive
    heard: str               # what the recogniser produced for this span
    corrected: str           # what the corrector put there
    by: str                  # "llm:<model>", "learner", "reviewer:<id>"
    start: float
    end: float

    def to_dict(self) -> dict:
        d = asdict(self)
        d["start"] = round(d["start"], 3)
        d["end"] = round(d["end"], 3)
        return d


@dataclass
class Segment:
    start: float
    end: float
    words: list[Word]
    lang: str = ""
    corrections: list[Correction] = field(default_factory=list)

    @property
    def text(self) -> str:
        return " ".join(w.text for w in self.words)

    @property
    def heard_text(self) -> str:
        """The recogniser's own words for this segment, with corrections undone."""
        out: list[str] = []
        by_start: dict[int, list[Correction]] = {}
        for c in self.corrections:
            by_start.setdefault(c.word_start, []).append(c)
        i = 0
        n = len(self.words)
        while i <= n:
            advanced = False
            for c in by_start.get(i, []):
                if c.heard:
                    out.append(c.heard)
                if c.word_end > i:  # a replacement or insertion covering words
                    i = c.word_end
                    advanced = True
                    break
            if advanced:
                continue
            if i < n:
                out.append(self.words[i].text)
            i += 1
        return " ".join(out)

    @property
    def confidence(self) -> Optional[float]:
        vals = [w.confidence for w in self.words if w.source == "heard" and w.confidence is not None]
        return sum(vals) / len(vals) if vals else None

    def to_dict(self) -> dict:
        conf = self.confidence
        return {
            "start": round(self.start, 3),
            "end": round(self.end, 3),
            "lang": self.lang,
            "text": self.text,
            "heard_text": self.heard_text,
            "confidence": None if conf is None else round(conf, 4),
            "words": [w.to_dict() for w in self.words],
            "corrections": [c.to_dict() for c in self.corrections],
        }
