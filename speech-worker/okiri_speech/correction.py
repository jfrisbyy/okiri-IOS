"""Optional correction pass over recognised segments.

A corrector proposes a corrected text for a segment. `apply_correction` diffs
it against the heard words and rebuilds the segment so that:

- unchanged words keep source="heard", their acoustic times and confidences;
- every changed or inserted word gets source="corrected", the heard text it
  replaced, and timing "aligned" (if an aligner is given) or "interpolated";
- each changed span is listed in `Segment.corrections`, and
  `Segment.heard_text` still gives the recogniser's own words.

So a corrected word can never be mistaken for a heard one: pronunciation
scoring, learner credit and training labels read `source`.

The LLM corrector is a stub behind the `Corrector` interface: it builds the
prompt and parses the reply, but the call itself is an injected function the
owner wires to a provider. Without one it does nothing.
"""
from __future__ import annotations

import difflib
import json
from typing import Callable, Optional, Protocol, Sequence

from .config import CorrectionConfig
from .text import normalize
from .types import Correction, Segment, Word


class Corrector(Protocol):
    name: str

    def propose(self, segment: Segment, lang: str, context: Sequence[str] = ()) -> Optional[str]:
        """Return a corrected text for the segment, or None to leave it."""
        ...


class NullCorrector:
    name = "none"

    def propose(self, segment, lang, context=()):
        return None


PROMPT = """You correct automatic speech recognition output in {lang_name}.
The recogniser spells words phonetically and sometimes splits or joins words.
Fix only clear recognition errors (spelling, word boundaries). Do not
paraphrase, translate, add punctuation or change the meaning. If unsure, keep
the original word. Words marked with * had low recogniser confidence.

Previous segments (context, do not correct):
{context}

Segment to correct:
{marked}

Reply with JSON only: {{"text": "<corrected segment>"}}"""

LANG_NAMES = {"ln": "Lingala", "fr": "French", "en": "English", "sw": "Swahili"}


class LlmCorrector:
    """Stub LLM corrector. `complete(prompt) -> str` is injected by the owner."""

    def __init__(self, cfg: CorrectionConfig, complete: Callable[[str], str] | None = None):
        self.cfg = cfg
        self.complete = complete
        self.name = f"llm:{cfg.llm_model or 'unset'}"

    def build_prompt(self, segment: Segment, lang: str, context: Sequence[str] = ()) -> str:
        marked = " ".join(f"{w.text}*" if w.low_confidence else w.text for w in segment.words)
        return PROMPT.format(lang_name=LANG_NAMES.get(lang, lang), marked=marked,
                             context="\n".join(context[-3:]) or "(none)")

    def propose(self, segment, lang, context=()):
        if self.complete is None:
            return None
        conf = segment.confidence
        if conf is not None and conf > self.cfg.max_confidence_to_correct:
            return None
        reply = self.complete(self.build_prompt(segment, lang, context))
        try:
            text = json.loads(reply.strip().removeprefix("```json").removesuffix("```"))["text"]
        except (ValueError, KeyError, TypeError):
            return None
        return text if isinstance(text, str) and text.strip() else None


def edit_ratio(a: Sequence[str], b: Sequence[str]) -> float:
    sm = difflib.SequenceMatcher(a=a, b=b, autojunk=False)
    same = sum(bl.size for bl in sm.get_matching_blocks())
    return 1 - same / max(len(a), len(b), 1)


Aligner = Callable[[float, float, str], list[Word]]


def apply_correction(segment: Segment, corrected_text: str, by: str,
                     max_edit_ratio: float = 1.0,
                     aligner: Aligner | None = None) -> Segment:
    """Return a new segment with the correction applied and marked.

    `aligner(start_s, end_s, text)` may force-align the corrected words of a
    span to the audio between start_s and end_s, for better timing.
    Corrections changing more than `max_edit_ratio` of the words are rejected
    (the segment is returned unchanged): a large rewrite is a hallucination
    risk, not a correction.
    """
    heard = segment.words
    new_tokens = corrected_text.split()
    a = [normalize(w.text) for w in heard]
    b = [normalize(t) for t in new_tokens]
    if a == b:
        return segment
    if edit_ratio(a, b) > max_edit_ratio:
        return segment
    sm = difflib.SequenceMatcher(a=a, b=b, autojunk=False)
    words: list[Word] = []
    corrections: list[Correction] = []
    for op, i1, i2, j1, j2 in sm.get_opcodes():
        if op == "equal":
            # keep heard words (their original spelling/punctuation)
            words.extend(heard[i1:i2])
            continue
        heard_span = heard[i1:i2]
        heard_txt = " ".join(w.text for w in heard_span)
        new_txt = new_tokens[j1:j2]
        prev_end = words[-1].end if words else segment.start
        next_start = heard[i2].start if i2 < len(heard) else segment.end
        start = heard_span[0].start if heard_span else prev_end
        end = heard_span[-1].end if heard_span else max(prev_end, next_start)
        first = len(words)
        if new_txt:
            placed = None
            if aligner is not None and end > start:
                try:
                    placed = aligner(start, end, " ".join(new_txt))
                except Exception:
                    placed = None
            if placed and len(placed) == len(new_txt):
                for w in placed:
                    w.source = "corrected"
                    w.timing = "aligned"
                    w.lang = w.lang or segment.lang
            else:
                step = (end - start) / len(new_txt)
                placed = [Word(t, start + k * step, start + (k + 1) * step, None, segment.lang,
                               timing="interpolated") for k, t in enumerate(new_txt)]
            for k, w in enumerate(placed):
                w.source = "corrected"
                w.heard = heard_txt if k == 0 else ""
                w.confidence = None  # a corrected word has no recogniser confidence
                w.low_confidence = False
                words.append(w)
        corrections.append(Correction(first, len(words), heard_txt, " ".join(new_txt), by,
                                      start, end))
    return Segment(segment.start, segment.end, words, segment.lang,
                   list(segment.corrections) + corrections)


def correct_segments(segments: list[Segment], corrector: Corrector, cfg: CorrectionConfig,
                     lang: str, aligner: Aligner | None = None) -> list[Segment]:
    out: list[Segment] = []
    context: list[str] = []
    for seg in segments:
        proposal = corrector.propose(seg, lang, context)
        if proposal:
            seg = apply_correction(seg, proposal, corrector.name, cfg.max_edit_ratio, aligner)
        out.append(seg)
        context.append(seg.text)
    return out
