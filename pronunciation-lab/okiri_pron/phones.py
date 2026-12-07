"""Phone-level path for languages whose spelling is far from pronunciation (French, English).

Text -> phones happens *offline at authoring time* with a G2P tool (eSpeak NG is GPL-3.0+: run it
as a separate program, store its output as data, never link or ship it; epitran (MIT) is the
runtime option where it covers the language). The phones are scored with a phone CTC model,
e.g. facebook/wav2vec2-xlsr-53-espeak-cv-ft (Apache-2.0, eSpeak phone vocabulary) or ZIPA
(CC BY 4.0 weights), using exactly the same GOP code as characters.
"""
from __future__ import annotations

import subprocess
import unicodedata

from .languages import Language
from .text import Prepared, Token, normalize

STRESS = "ˈˌ‿-"

# Phone confusion classes for French learners (eSpeak symbols).
FR_PHONE_CONFUSIONS = (
    ("i", "y", "u", "e", "ɛ", "ø", "œ", "ə", "o", "ɔ", "a", "ɑ"),
    ("ɑ̃", "ɔ̃", "ɛ̃", "œ̃", "o", "ɔ", "a", "ɛ", "ɑ"),
    ("ʁ", "r", "ɹ", "w", "l", "ɾ"),
    ("p", "b"), ("t", "d"), ("k", "ɡ"), ("f", "v"), ("s", "z"), ("ʃ", "ʒ"), ("ɥ", "w", "j"),
)

FR_PHONE = Language(code="fr-phone", mms="fra", name="French (phones)", vowels="",
                    near_phonemic=True, confusions=FR_PHONE_CONFUSIONS)


def espeak_ipa(word: str, voice: str) -> str:
    """eSpeak NG IPA for one word (authoring-time only; GPL program called as a subprocess)."""
    out = subprocess.run(["espeak-ng", "-v", voice, "-q", "--ipa", word], capture_output=True,
                         text=True, check=True).stdout
    return out.strip()


def tokenize_ipa(ipa: str, vocab: dict[str, int]) -> tuple[list[str], list[str]]:
    """Greedy longest match of an IPA string onto a phone vocabulary. Returns (phones, dropped)."""
    s = unicodedata.normalize("NFD", "".join(c for c in ipa if c not in STRESS and not c.isspace()))
    keys = sorted((unicodedata.normalize("NFD", k) for k in vocab if not k.startswith("<")), key=len, reverse=True)
    nfc = {unicodedata.normalize("NFD", k): k for k in vocab}
    out, dropped, i = [], [], 0
    while i < len(s):
        for k in keys:
            if s.startswith(k, i):
                out.append(nfc[k])
                i += len(k)
                break
        else:
            dropped.append(s[i])
            i += 1
    return out, dropped


def prepare_phones(text: str, vocab: dict[str, int], g2p, delimiter: str | None = None) -> Prepared:
    """Like text.prepare, but each word becomes its phones (unit = phone index)."""
    norm = normalize(text)
    words = norm.split(" ") if norm else []
    tokens, dropped, w_units = [], [], []
    for wi, w in enumerate(words):
        ph, dr = tokenize_ipa(g2p(w), vocab)
        dropped += dr
        w_units.append(ph)
        if wi > 0 and delimiter and delimiter in vocab:
            tokens.append(Token(vocab[delimiter], delimiter, -1, -1))
        for ui, p in enumerate(ph):
            tokens.append(Token(vocab[p], p, wi, ui))
    return Prepared(norm, words, w_units, tokens, dropped)
