#!/usr/bin/env python3
"""Engine step 6b: time our own narration script word by word.

Usage:
  python3 -I marketing/engine/align.py <script.json> <narration transcript.json> <out words.json>

The script text is the truth (it passed the accuracy check); the recogniser only
supplies timings. We tokenise the script (dropping [audio tags]), tokenise the
transcript of the generated voice, match them with difflib and interpolate any
word the recogniser missed. Words inside « » are flagged fr=True so captions can
colour the target language.

Output: {"duration": s, "words": [{"w","start","end","fr","i"}]} where i is the
index of the token in the script text (used by build_spec.py to find beats).
"""
import difflib
import json
import re
import sys
import unicodedata

TAG = re.compile(r"\[[^\]]*\]")


def norm(s):
    s = unicodedata.normalize("NFD", s.lower())
    s = "".join(c for c in s if unicodedata.category(c) != "Mn")
    s = s.replace("’", "'")
    return re.sub(r"[^a-z0-9']+", "", s)


def tokenize_script(text):
    """Return display tokens with a French flag. « and » toggle French mode."""
    text = TAG.sub(" ", text)
    text = text.replace("«", " « ").replace("»", " » ")
    out, fr = [], False
    for raw in text.split():
        if raw == "«":
            fr = True
            continue
        if raw == "»":
            fr = False
            continue
        # punctuation-only tokens glue to the previous word ("?" "!" ":" "…")
        if not norm(raw) and out:
            out[-1]["w"] += raw
            continue
        out.append({"w": raw, "fr": fr})
    return out


def voice_text(script):
    """The exact text sent to the voice model: the voice lines joined by spaces."""
    return " ".join(ln["text"] for ln in script["voice"]["lines"])


def align_words(text, rec):
    """Script tokens of `text` timed from recogniser (or TTS) words [{w, start, end}].
    Returns (words, matched)."""
    toks = tokenize_script(text)
    words, matched = _align(toks, rec)
    return words, matched


def matched_mask(text, rec):
    """Which script tokens of `text` the recogniser matched exactly (difflib blocks)."""
    a = [norm(t["w"]) for t in tokenize_script(text)]
    b = [norm(w["w"]) for w in rec]
    mask = [False] * len(a)
    for blk in difflib.SequenceMatcher(a=a, b=b, autojunk=False).get_matching_blocks():
        for k in range(blk.size):
            mask[blk.a + k] = True
    return mask


def _align(toks, rec):
    # split recogniser words on apostrophes/hyphens the same way the script does
    a = [norm(t["w"]) for t in toks]
    b = [norm(w["w"]) for w in rec]
    sm = difflib.SequenceMatcher(a=a, b=b, autojunk=False)
    times = [None] * len(toks)
    for blk in sm.get_matching_blocks():
        for k in range(blk.size):
            r = rec[blk.b + k]
            times[blk.a + k] = (r["start"], r["end"])
    # second chance: fuzzy match unmatched tokens to the nearest unused recogniser word
    for op, i1, i2, j1, j2 in sm.get_opcodes():
        if op == "replace":
            span_t = rec[j1:j2]
            n = i2 - i1
            if not span_t:
                continue
            t0, t1 = span_t[0]["start"], span_t[-1]["end"]
            for k in range(n):
                times[i1 + k] = (t0 + (t1 - t0) * k / n, t0 + (t1 - t0) * (k + 1) / n)
    # interpolate the rest
    n = len(toks)
    for i in range(n):
        if times[i] is None:
            prev_i = next((j for j in range(i - 1, -1, -1) if times[j]), None)
            next_i = next((j for j in range(i + 1, n) if times[j]), None)
            t0 = times[prev_i][1] if prev_i is not None else 0.0
            t1 = times[next_i][0] if next_i is not None else t0 + 0.4
            gap = next_i - prev_i - 1 if (prev_i is not None and next_i is not None) else 1
            k = i - (prev_i if prev_i is not None else -1)
            times[i] = (t0 + (t1 - t0) * (k - 1) / max(gap, 1), t0 + (t1 - t0) * k / max(gap, 1))
    words = [{"w": t["w"], "fr": t["fr"], "i": i, "start": round(times[i][0], 3), "end": round(times[i][1], 3)}
             for i, t in enumerate(toks)]
    matched = sum(1 for blk in sm.get_matching_blocks() for _ in range(blk.size))
    return words, matched


def main():
    script_path, tr_path, out_path = sys.argv[1:4]
    script = json.load(open(script_path))
    tr = json.load(open(tr_path))
    toks = tokenize_script(voice_text(script))
    n = len(toks)
    rec = [w for s in tr["segments"] for w in s["words"]]
    words, matched = _align(toks, rec)
    dur = max((w["end"] for w in rec), default=0)
    json.dump({"duration": dur, "matched": matched, "total": n, "words": words},
              open(out_path, "w"), ensure_ascii=False, indent=1)
    print(f"aligned {matched}/{n} script words to the recogniser; duration {dur:.2f}s")


if __name__ == "__main__":
    main()
