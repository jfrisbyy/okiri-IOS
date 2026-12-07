"""Finding where the learner switched to their own language.

No provider tags Lingala words with a language, so the worker runs two
recognition passes over the same audio:

- the **target pass** (MMS with the target-language adapter, e.g. Lingala);
- the **native pass** (MMS with the learner's-language adapter, Whisper, or a
  provider), e.g. French or English;

and decides per time span which language was spoken. Each target-pass word is
compared with the native-pass words overlapping it in time, on:

- **text evidence** (the main signal, `textlid.TextLid`): how much the target
  pass's word looks like the target language versus how much the native
  pass's words look like the native language, by per-language character
  n-gram models and word lists. Measured: MMS adapters transcribe any speech
  phonetically with high confidence, so only the text tells French from
  Lingala;
- recogniser confidence of each pass (weak on its own, kept as a tiebreak);
- optional word-list bonuses, and an optional acoustic language ID per span.

Native words the target pass produced nothing for become native units.

The output is the same run shape the app's `CodeSwitchSegmenter` produces
(target / native / unsure runs), so the speaking engine's bridge consumes it
unchanged (docs/speaking-engine-design.md §1.5–1.6). Smoothing follows rule 1
there: a one-word island between runs of at least `island_min_neighbours`
words is "unsure", not a switch.
"""
from __future__ import annotations

from dataclasses import dataclass, field
from pathlib import Path
from typing import Callable, Literal, Optional, Sequence

from .config import CodeSwitchConfig
from .text import normalize
from .textlid import TextLid
from .types import Word

RunKind = Literal["target", "native", "unsure"]

# lid(start_s, end_s) -> {lang: probability}
SpanLid = Callable[[float, float], dict[str, float]]


@dataclass
class Unit:
    start: float
    end: float
    kind: RunKind
    target: Optional[Word]
    native: list[Word]
    target_score: float
    native_score: float


@dataclass
class Run:
    kind: RunKind
    start: float
    end: float
    text: str
    words: list[Word]
    target_score: float
    native_score: float
    lid: dict[str, float] = field(default_factory=dict)

    def to_dict(self) -> dict:
        return {
            "kind": self.kind, "start": round(self.start, 3), "end": round(self.end, 3),
            "text": self.text, "target_score": round(self.target_score, 4),
            "native_score": round(self.native_score, 4),
            "lid": {k: round(v, 4) for k, v in self.lid.items()},
            "words": [w.to_dict() for w in self.words],
        }


def load_lexicon(lexicon_dir: str, lang: str) -> set[str]:
    if not lexicon_dir:
        return set()
    p = Path(lexicon_dir) / f"{lang}.txt"
    if not p.exists():
        return set()
    return {normalize(line.split("\t")[0]) for line in p.read_text(encoding="utf-8").splitlines()
            if line.strip()}


def _overlap(a0: float, a1: float, b0: float, b1: float) -> float:
    return max(0.0, min(a1, b1) - max(a0, b0))


def _conf(w: Word) -> float:
    return 0.0 if w.confidence is None else float(w.confidence)


def score_units(target_words: Sequence[Word], native_words: Sequence[Word],
                cfg: CodeSwitchConfig, target_lex: set[str] = frozenset(),
                native_lex: set[str] = frozenset(), textlid: TextLid | None = None,
                target_lang: str = "", native_lang: str = "") -> list[Unit]:
    use_text = (textlid is not None and textlid.has(target_lang) and textlid.has(native_lang)
                and cfg.text_weight > 0)
    units: list[Unit] = []
    used_native: set[int] = set()
    for tw in target_words:
        dur = max(tw.end - tw.start, 1e-3)
        overl = []
        for k, nw in enumerate(native_words):
            ov = _overlap(tw.start, tw.end, nw.start, nw.end)
            ndur = max(nw.end - nw.start, 1e-3)
            if ov > 0 and (ov / dur >= 0.3 or ov / ndur >= 0.5):
                overl.append((k, nw, ov))
        t_score = _conf(tw)
        if target_lex and normalize(tw.text) in target_lex:
            t_score += cfg.lexicon_weight
        if overl:
            tot = sum(ov for _, _, ov in overl)
            n_score = sum(_conf(nw) * ov for _, nw, ov in overl) / tot
            if native_lex and any(normalize(nw.text) in native_lex for _, nw, _ in overl):
                n_score += cfg.lexicon_weight
        else:
            n_score = 0.0
        if use_text:
            # Target evidence: the target pass's word, as target-language text.
            # Native evidence: the stronger of (a) the native pass's words as
            # native text and (b) the target pass's own word as native text.
            # (b) matters because each pass can fail where the other works:
            # measured, the French adapter smeared "samedi" into the next 4 s
            # of Lingala while the Lingala adapter wrote "marche du samedi".
            t_score += cfg.text_weight * textlid.score([tw.text], target_lang)
            own = textlid.score([tw.text], native_lang)
            other = textlid.score([nw.text for _, nw, _ in overl], native_lang) if overl else own
            n_score += cfg.text_weight * max(own, other)
            if not overl:
                n_score += _conf(tw)  # same acoustic evidence for both readings
        kind: RunKind = "native" if n_score - t_score > cfg.native_margin else "target"
        for k, _, _ in overl:
            used_native.add(k)
        units.append(Unit(tw.start, tw.end, kind, tw, [nw for _, nw, _ in overl], t_score, n_score))
    # native words with no target word under them: speech only the native pass heard
    for k, nw in enumerate(native_words):
        if k in used_native:
            continue
        n_score = _conf(nw) + (cfg.lexicon_weight if native_lex and normalize(nw.text) in native_lex else 0)
        t_score = 0.0
        if use_text:  # is this string more native-like than target-like?
            n_score += cfg.text_weight * textlid.score([nw.text], native_lang)
            t_score = _conf(nw) + cfg.text_weight * textlid.score([nw.text], target_lang)
            kind = "native" if n_score - t_score > cfg.native_margin else "unsure"
        else:
            kind = "native" if n_score > cfg.native_margin else "unsure"
        units.append(Unit(nw.start, nw.end, kind, None, [nw], t_score, n_score))
    units.sort(key=lambda u: (u.start, u.end))
    return units


def smooth(units: list[Unit], min_neighbours: int) -> list[Unit]:
    """Rule 1: a single-unit island between two runs of >= N units of the
    other kind becomes 'unsure'."""
    kinds = [u.kind for u in units]
    n = len(units)
    for i in range(n):
        if kinds[i] == "unsure":
            continue
        if (i > 0 and kinds[i - 1] == kinds[i]) or (i + 1 < n and kinds[i + 1] == kinds[i]):
            continue  # not an island
        left = right = 0
        j = i - 1
        while j >= 0 and kinds[j] not in (kinds[i], "unsure"):
            left += 1
            j -= 1
        j = i + 1
        while j < n and kinds[j] not in (kinds[i], "unsure"):
            right += 1
            j += 1
        if left >= min_neighbours and right >= min_neighbours:
            units[i].kind = "unsure"
    return units


def _dedupe(words: list[Word]) -> list[Word]:
    seen, out = set(), []
    for w in words:
        if id(w) not in seen:
            seen.add(id(w))
            out.append(w)
    return out


def to_runs(units: Sequence[Unit]) -> list[Run]:
    runs: list[Run] = []
    for u in units:
        if runs and runs[-1].kind == u.kind:
            r = runs[-1]
            r.end = max(r.end, u.end)
            r._units.append(u)  # type: ignore[attr-defined]
        else:
            r = Run(u.kind, u.start, u.end, "", [], 0, 0)
            r._units = [u]  # type: ignore[attr-defined]
            runs.append(r)
    for r in runs:
        us = r._units  # type: ignore[attr-defined]
        if r.kind == "native":
            words = _dedupe([w for u in us for w in u.native])
        elif r.kind == "target":
            words = [u.target for u in us if u.target is not None]
        else:  # unsure: show what each pass heard, target first
            words = [u.target for u in us if u.target is not None] or _dedupe(
                [w for u in us for w in u.native])
        r.words = words
        r.text = " ".join(w.text for w in words)
        r.target_score = sum(u.target_score for u in us) / len(us)
        r.native_score = sum(u.native_score for u in us) / len(us)
        del r._units  # type: ignore[attr-defined]
    return runs


def apply_lid(runs: list[Run], lid: SpanLid, target_lang: str, native_lang: str,
              cfg: CodeSwitchConfig) -> list[Run]:
    """Acoustic language ID per non-target run: confirm or veto switches."""
    for r in runs:
        if r.kind == "target" or r.end - r.start < cfg.min_native_span_s:
            continue
        probs = lid(r.start, r.end)
        r.lid = probs
        pt, pn = probs.get(target_lang, 0.0), probs.get(native_lang, 0.0)
        if r.kind == "native" and pt > pn + cfg.native_margin:
            r.kind = "unsure"
        elif r.kind == "unsure" and pn > pt + cfg.native_margin:
            r.kind = "native"
    return runs


def detect(target_words: Sequence[Word], native_words: Sequence[Word], cfg: CodeSwitchConfig,
           target_lang: str = "", native_lang: str = "", lid: SpanLid | None = None,
           target_lex: set[str] = frozenset(), native_lex: set[str] = frozenset(),
           textlid: TextLid | None = None) -> list[Run]:
    units = score_units(target_words, native_words, cfg, target_lex, native_lex, textlid,
                        target_lang, native_lang)
    units = smooth(units, cfg.island_min_neighbours)
    runs = to_runs(units)
    # very short native runs are not reliable switches
    for r in runs:
        if r.kind == "native" and r.end - r.start < cfg.min_native_span_s:
            r.kind = "unsure"
    if lid is not None:
        runs = apply_lid(runs, lid, target_lang, native_lang, cfg)
    runs = _join_unsure(runs, cfg.unsure_join_gap_s)
    return _merge_adjacent(runs)


def _join_unsure(runs: list[Run], gap: float) -> list[Run]:
    """An unsure run touching a native run, whose own evidence leans native,
    is part of that switch (e.g. "je ne sai" + native "pas comment dire")."""
    for i, r in enumerate(runs):
        if r.kind != "unsure" or r.native_score < r.target_score:
            continue
        prev_native = i > 0 and runs[i - 1].kind == "native" and r.start - runs[i - 1].end <= gap
        next_native = i + 1 < len(runs) and runs[i + 1].kind == "native" and runs[i + 1].start - r.end <= gap
        if prev_native or next_native:
            r.kind = "native"
    return runs


def _merge_adjacent(runs: list[Run]) -> list[Run]:
    out: list[Run] = []
    for r in runs:
        if out and out[-1].kind == r.kind:
            p = out[-1]
            n_p, n_r = max(len(p.words), 1), max(len(r.words), 1)
            p.target_score = (p.target_score * n_p + r.target_score * n_r) / (n_p + n_r)
            p.native_score = (p.native_score * n_p + r.native_score * n_r) / (n_p + n_r)
            p.end = max(p.end, r.end)
            p.words = p.words + r.words
            p.text = " ".join(w.text for w in p.words)
        else:
            out.append(r)
    return out
