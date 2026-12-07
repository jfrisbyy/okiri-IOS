"""Per-language configuration: orthography facts the scorer needs.

Facts here are orthographic conventions, not learned data. Every tone convention is written as
used in the standard orthography; where the everyday orthography does not mark tone (Lingala,
Hausa), tone checks need a tone-marked lexicon entry for the line (`tone_marked_text`).
"""
from __future__ import annotations

from dataclasses import dataclass, field

# Combining marks (NFD) by name, for readability.
ACUTE, GRAVE, CIRCUMFLEX, CARON, TILDE, MACRON = "́", "̀", "̂", "̌", "̃", "̄"
HOOK_ABOVE, DOT_BELOW, BREVE, HORN = "̉", "̣", "̆", "̛"


@dataclass(frozen=True)
class Language:
    code: str                       # BCP-47-ish code used by the app
    mms: str                        # MMS-1b-all adapter / ISO 639-3 code
    name: str
    vowels: str                     # base vowel letters (after stripping tone marks)
    syllabic_nasals: str = ""       # letters that carry a syllable when tone-marked or pre-consonantal
    merge_vowel_runs: bool = False  # True where vowel letters combine into one sound (French "eau")
    near_phonemic: bool = True      # letters map ~1:1 to sounds; CTC characters are usable as phones
    tonal: bool = False
    # Combining mark -> tone label. Marks not listed are vowel quality (Yoruba dot below) or ignored.
    tone_marks: dict = field(default_factory=dict)
    unmarked_tone: str | None = None   # tone label of a nucleus with no tone mark
    tone_levels: dict = field(default_factory=dict)  # label -> nominal level (for level-tone checks)
    tone_marked_in_everyday_text: bool = False
    # Letter classes a learner may confuse; used as restricted GOP competitors.
    confusions: tuple = ()


LANGS: dict[str, Language] = {}


def _add(lang: Language) -> None:
    LANGS[lang.code] = lang


_add(Language(
    code="sw", mms="swh", name="Swahili", vowels="aeiou",
    syllabic_nasals="mn",
    confusions=("aeiou", "pb", "td", "kg", "fv", "sz", "lr", "mn"),
))
_add(Language(
    code="yo", mms="yor", name="Yoruba", vowels="aeiouẹọ",
    syllabic_nasals="nm", tonal=True,
    tone_marks={ACUTE: "H", GRAVE: "L", MACRON: "M"}, unmarked_tone="M",
    tone_levels={"H": 1.0, "M": 0.0, "L": -1.0},
    tone_marked_in_everyday_text=True,
    confusions=("aeẹioọu", "sṣ", "pb", "td", "kg", "lr", "mn"),
))
_add(Language(
    code="ln", mms="lin", name="Lingala", vowels="aeiouɛɔ",
    syllabic_nasals="", tonal=True,
    tone_marks={ACUTE: "H", CIRCUMFLEX: "HL", CARON: "LH"}, unmarked_tone="L",
    tone_levels={"H": 1.0, "L": -1.0},
    tone_marked_in_everyday_text=False,
    confusions=("aeɛioɔu", "pb", "td", "kg", "lr", "mn", "sz"),
))
_add(Language(
    code="ig", mms="ibo", name="Igbo", vowels="aeiouịọụ",
    syllabic_nasals="mnṅ", tonal=True,
    tone_marks={ACUTE: "H", GRAVE: "L", MACRON: "!H"}, unmarked_tone="H",
    tone_levels={"H": 1.0, "!H": 0.5, "L": -1.0},
    tone_marked_in_everyday_text=False,
    confusions=("aeiịoọuụ",),
))
_add(Language(
    code="ha", mms="hau", name="Hausa", vowels="aeiou",
    tonal=True,
    tone_marks={GRAVE: "L", CIRCUMFLEX: "HL"}, unmarked_tone="H",
    tone_levels={"H": 1.0, "L": -1.0},
    tone_marked_in_everyday_text=False,
    confusions=("aeiou", "bɓ", "dɗ", "kƙ"),
))
_add(Language(
    code="vi", mms="vie", name="Vietnamese", vowels="aăâeêioôơuưy",
    merge_vowel_runs=True, tonal=True,
    # Vietnamese tones are contours, not levels: the check is shape-based (prosody.tone_shape).
    tone_marks={GRAVE: "huyen", ACUTE: "sac", HOOK_ABOVE: "hoi", TILDE: "nga", DOT_BELOW: "nang"},
    unmarked_tone="ngang",
    tone_marked_in_everyday_text=True,
))
_add(Language(
    code="fr", mms="fra", name="French", vowels="aeiouyéèêëàâîïôûùüœæ",
    merge_vowel_runs=True, near_phonemic=False,
    confusions=("aeiouyéèêàâîôûù", "pb", "td", "kg", "fv", "sz", "mn"),
))
_add(Language(
    code="ht", mms="hat", name="Haitian Creole", vowels="aeiouèò",
    merge_vowel_runs=True,  # digraphs ou, an, en, on
    confusions=("aeèioòu",),
))


def get(code: str) -> Language:
    try:
        return LANGS[code]
    except KeyError as e:
        raise KeyError(f"unsupported language {code!r}; known: {sorted(LANGS)}") from e
