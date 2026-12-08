#!/usr/bin/env python3
"""Engine step 2: word-level transcript of a clip (or of our own narration).

Usage:
  python3 -I marketing/engine/transcribe.py <media> <out.json> [--lang fr] [--model large-v3]
                                            [--start S] [--end E] [--prompt "names, slang"]

Writes {"language", "segments":[{"start","end","text","words":[{"w","start","end","p"}]}]}.

Used twice per video:
  * on the source clip, to find and time the real target-language line;
  * on the generated narration, to time captions and cards to the voice.

A machine transcript is a DRAFT. Any line that goes on screen as "what they said"
must be confirmed against a second source (official subtitles, a lyric sheet, a
quote on a reputable site) - see .claude/skills/social-engine/SKILL.md.
"""
import argparse
import json
import os
import subprocess
import tempfile


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("media")
    ap.add_argument("out")
    ap.add_argument("--lang", default=None)
    ap.add_argument("--model", default=os.environ.get("WHISPER_MODEL", "large-v3"))
    ap.add_argument("--start", type=float, default=None)
    ap.add_argument("--end", type=float, default=None)
    ap.add_argument("--prompt", default=None, help="initial prompt: names, slang, expected words")
    a = ap.parse_args()

    from faster_whisper import WhisperModel

    with tempfile.TemporaryDirectory() as td:
        wav = os.path.join(td, "a.wav")
        cmd = ["ffmpeg", "-v", "error", "-y"]
        if a.start is not None:
            cmd += ["-ss", str(a.start)]
        if a.end is not None:
            cmd += ["-to", str(a.end)]
        cmd += ["-i", a.media, "-ac", "1", "-ar", "16000", wav]
        subprocess.run(cmd, check=True)
        model = WhisperModel(a.model, device="cpu", compute_type="int8",
                             cpu_threads=os.cpu_count() or 4)
        segs, info = model.transcribe(wav, language=a.lang, word_timestamps=True,
                                      beam_size=5, initial_prompt=a.prompt)
        off = a.start or 0.0
        out = {"language": info.language, "source": os.path.basename(a.media),
               "offset": off, "segments": []}
        for s in segs:
            out["segments"].append({
                "start": round(s.start + off, 3),
                "end": round(s.end + off, 3),
                "text": s.text.strip(),
                "words": [{"w": w.word.strip(), "start": round(w.start + off, 3),
                           "end": round(w.end + off, 3), "p": round(w.probability, 3)}
                          for w in (s.words or [])],
            })
    with open(a.out, "w") as f:
        json.dump(out, f, ensure_ascii=False, indent=1)
    for s in out["segments"]:
        print(f'[{s["start"]:7.2f}-{s["end"]:7.2f}] {s["text"]}')


if __name__ == "__main__":
    main()
