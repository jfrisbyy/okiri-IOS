"""Tokenising and normalising Lingala text (shared by the frequency scripts).

Policy (see docs/lingala-frequency.md):
- NFC, lowercase.
- Tone marks (acute, grave, circumflex, caron, macron) are stripped for counting; the surface
  spelling with tones is kept in the variant table.
- Open vowels (epsilon U+025B, open o U+0254) are folded to e and o for counting, because
  transcribers use them inconsistently. This merges a few real pairs; the variant table
  records every fold.
- Apostrophes and hyphens split a token. A one-letter fragment left by an apostrophe is a French
  elision (l', d', j' ...) and is dropped from the counts; the number dropped is reported.
- Digit-only tokens are counted separately and kept out of the word counts.
"""
import re
import unicodedata

TONE_MARKS = {"̀", "́", "̂", "̌", "̄", "̃", "̈"}
FOLD = {"ɛ": "e", "ɔ": "o", "Ɛ": "e", "Ɔ": "o"}
# letters (any script letter), digits, apostrophes, hyphens, combining marks
TOKEN_RE = re.compile(r"[\ẁ-ͯ]+(?:['’ʼ‐-‒\-][\ẁ-ͯ]+)*", re.UNICODE)
SPLIT_RE = re.compile(r"['’ʼ‐-‒\-]")


def strip_tones(s):
    d = unicodedata.normalize("NFD", s)
    d = "".join(c for c in d if c not in TONE_MARKS)
    d = unicodedata.normalize("NFC", d)
    return "".join(FOLD.get(c, c) for c in d)


def tokenise(text):
    """Return (tokens, stats). Each token is (surface_lower_nfc, normalised)."""
    stats = {"digits": 0, "elided": 0, "hyphen_split": 0, "apos_split": 0, "junk": 0}
    out = []
    text = unicodedata.normalize("NFC", text).lower()
    for m in TOKEN_RE.finditer(text):
        raw = m.group(0)
        if "-" in raw or any(0x2010 <= ord(c) <= 0x2012 for c in raw):
            stats["hyphen_split"] += 1
        if "'" in raw or "’" in raw or "ʼ" in raw:
            stats["apos_split"] += 1
        parts = SPLIT_RE.split(raw)
        for p in parts:
            if not p:
                continue
            if p.replace("_", "").isdigit() or any(c.isdigit() for c in p):
                stats["digits"] += 1
                continue
            if "_" in p:
                p = p.replace("_", "")
            if len(parts) > 1 and len(p) == 1 and p in "ldjstcmn":
                stats["elided"] += 1
                continue
            n = strip_tones(p)
            if not n or not n.isalpha():
                stats["junk"] += 1
                continue
            out.append((p, n))
    return out, stats


# Consonant clusters that occur inside native Lingala words (prenasalised stops, labialised and
# palatalised consonants, kp/gb). Anything else, or a word-final consonant, is French-like.
_NATIVE_CL = {"mb", "mp", "mv", "mf", "nd", "nt", "ng", "nk", "ns", "nz", "nj", "ny", "nw", "mw",
              "kw", "gw", "bw", "dw", "sw", "tw", "zw", "lw", "ky", "gy", "by", "dy", "ty", "sy",
              "ts", "kp", "gb", "ndj", "ndw", "ngw", "nkw", "nsw", "ntw", "mbw", "mpw", "nzw",
              "nzy", "mby", "nsy", "nky", "ndy", "ndz", "tsw"}
_VOW = "aeiou"


def lingala_like(w):
    """True if the spelling fits Lingala syllable structure (open syllables, native clusters)."""
    if w[-1] not in _VOW:
        return False
    i, n = 0, len(w)
    while i < n:
        if w[i] in _VOW:
            i += 1
            continue
        j = i
        while j < n and w[j] not in _VOW:
            j += 1
        cl = w[i:j]
        if j == n:
            return False
        if i == 0 and len(cl) == 1:
            pass
        elif len(cl) > 1 and cl not in _NATIVE_CL:
            return False
        i = j
    return True
