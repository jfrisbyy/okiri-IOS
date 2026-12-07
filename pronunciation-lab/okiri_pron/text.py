"""Text side: normalisation, letter units, words, syllables and tone targets.

A *unit* is one base letter plus its combining marks (NFD), e.g. Yoruba "ọ́" = o + dot below +
acute. Units are what learners see; model tokens are what the CTC model emits. With MMS
character vocabularies a unit is usually one token (NFC precomposed) but may be two (a base
letter plus a combining tone mark that has no precomposed form, e.g. "ọ́").
"""
from __future__ import annotations

import re
import unicodedata
from dataclasses import dataclass, field

from .languages import Language

_COMBINING = re.compile("[\u0300-\u036f]")
# A nasal before these letters starts a prenasalised onset (mb, nd, ng', nj, nz), not a syllable.
_HOMORGANIC = {"m": "bpvfwy", "n": "dtgjzkcsyw'h"}


def normalize(text: str) -> str:
    """Lowercase, unify apostrophes, drop punctuation, collapse spaces. Keeps tone marks."""
    t = unicodedata.normalize("NFC", text).lower()
    t = t.replace("’", "'").replace("ʼ", "'").replace("`", "'")
    t = re.sub("[^\\w\\s'\u0300-\u036f-]", " ", t)
    t = t.replace("-", " ").replace("_", " ")
    t = re.sub(r"(?<!\w)'|'(?!\w)", " ", t)
    return re.sub(r"\s+", " ", t).strip()


def units(word: str) -> list[str]:
    """Split a word into letter units: base letter + following combining marks, NFC."""
    out: list[str] = []
    for ch in unicodedata.normalize("NFD", word):
        if _COMBINING.match(ch) and out:
            out[-1] += ch
        else:
            out.append(ch)
    return [unicodedata.normalize("NFC", u) for u in out]


def base_and_marks(unit: str) -> tuple[str, str]:
    d = unicodedata.normalize("NFD", unit)
    base = d[0]
    marks = d[1:]
    return base, marks


def strip_tone(unit: str, lang: Language) -> str:
    base, marks = base_and_marks(unit)
    keep = "".join(m for m in marks if m not in lang.tone_marks)
    return unicodedata.normalize("NFC", base + keep)


def tone_of(unit: str, lang: Language) -> str | None:
    if not lang.tonal:
        return None
    _, marks = base_and_marks(unit)
    for m in marks:
        if m in lang.tone_marks:
            return lang.tone_marks[m]
    return lang.unmarked_tone


def is_vowel(unit: str, lang: Language) -> bool:
    return strip_tone(unit, lang) in lang.vowels or base_and_marks(unit)[0] in lang.vowels


@dataclass
class Syllable:
    word: int            # word index
    units: list[int]     # indices into the word's unit list
    nucleus: int         # unit index of the nucleus
    tone: str | None = None

    def text(self, word_units: list[str]) -> str:
        return "".join(word_units[i] for i in self.units)


def syllabify(word_units: list[str], lang: Language, word_index: int = 0) -> list[Syllable]:
    """Onset-maximal open syllables: C*V, with trailing consonants on the last syllable.

    Good for Bantu languages and Yoruba (open syllables). A syllabic nasal is a nucleus when it
    carries a tone mark, or (in languages listing syllabic nasals) is followed by a consonant
    and not preceded by a vowel in the same word, e.g. Swahili "mtu", Yoruba "ń lọ".
    For French (merge_vowel_runs) adjacent vowel letters are one nucleus; this is spelling,
    not sound, and is only used for rough rhythm.
    """
    n = len(word_units)
    nuclei: list[int] = []
    i = 0
    while i < n:
        u = word_units[i]
        base, marks = base_and_marks(u)
        if is_vowel(u, lang):
            nuclei.append(i)
            if lang.merge_vowel_runs:
                while i + 1 < n and is_vowel(word_units[i + 1], lang):
                    i += 1
        elif base in lang.syllabic_nasals:
            tone_marked = any(m in lang.tone_marks for m in marks)
            next_is_cons = i + 1 < n and not is_vowel(word_units[i + 1], lang)
            prev_is_vowel = i > 0 and is_vowel(word_units[i - 1], lang)
            alone = n == 1
            nxt = base_and_marks(word_units[i + 1])[0] if i + 1 < n else ""
            prenasal = nxt in _HOMORGANIC.get(base, "")
            if tone_marked or alone or (next_is_cons and not prev_is_vowel and not prenasal):
                nuclei.append(i)
        i += 1
    if not nuclei:
        return [Syllable(word_index, list(range(n)), 0, None)] if n else []
    syls: list[Syllable] = []
    start = 0
    for k, nuc in enumerate(nuclei):
        if k + 1 < len(nuclei):
            # end after this nucleus (and any merged vowel run)
            end = nuc + 1
            while lang.merge_vowel_runs and end < nuclei[k + 1] and is_vowel(word_units[end], lang):
                end += 1
        else:
            end = n
        syls.append(Syllable(word_index, list(range(start, end)), nuc, tone_of(word_units[nuc], lang)))
        start = end
    return syls


@dataclass
class Token:
    id: int              # model vocabulary id
    char: str
    word: int            # word index, -1 for word delimiters
    unit: int            # unit index within the word, -1 for delimiters


@dataclass
class Prepared:
    text: str
    words: list[str]
    word_units: list[list[str]]
    tokens: list[Token]
    dropped: list[str] = field(default_factory=list)   # characters not in the model vocabulary

    @property
    def ids(self) -> list[int]:
        return [t.id for t in self.tokens]


def prepare(text: str, vocab: dict[str, int], word_delimiter: str | None = "|",
            nfd_marks: bool = False) -> Prepared:
    """Map normalised text onto model token ids, remembering word and unit positions.

    nfd_marks: emit combining marks as separate tokens even where a precomposed letter exists.
    """
    norm = normalize(text)
    words = norm.split(" ") if norm else []
    tokens: list[Token] = []
    dropped: list[str] = []
    w_units: list[list[str]] = []
    for wi, w in enumerate(words):
        us = units(w)
        w_units.append(us)
        if wi > 0 and word_delimiter is not None and word_delimiter in vocab:
            tokens.append(Token(vocab[word_delimiter], word_delimiter, -1, -1))
        for ui, u in enumerate(us):
            form = unicodedata.normalize("NFD" if nfd_marks else "NFC", u)
            for cp in form:
                if cp in vocab:
                    tokens.append(Token(vocab[cp], cp, wi, ui))
                    continue
                for c2 in unicodedata.normalize("NFD", cp):
                    if c2 in vocab:
                        tokens.append(Token(vocab[c2], c2, wi, ui))
                    else:
                        dropped.append(c2)
    return Prepared(norm, words, w_units, tokens, dropped)
