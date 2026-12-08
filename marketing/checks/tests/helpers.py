"""Shared test fixtures: synthetic render workdirs (no downloads, no voice credits), tiny
media made locally with ffmpeg, and the Spanish test language config."""
import json
import os
import subprocess
import sys

from checks.common import MARKETING

ENGINE = os.path.join(MARKETING, "engine")
FIXTURES = os.path.join(os.path.dirname(os.path.abspath(__file__)), "fixtures")
CONTENT_FR = os.path.join(MARKETING, "content", "fr")


def fr_script(name):
    return os.path.join(CONTENT_FR, name, "script.json")


def load(path):
    with open(path, encoding="utf-8") as f:
        return json.load(f)


def synth_workdir(script, workdir, word_s=0.32, gap_s=0.12):
    """media.json for every source (1280 px tall, as prep_media writes it) and evenly timed
    narration words, so engine/build_spec.py can run without media or a voice take."""
    if ENGINE not in sys.path:
        sys.path.insert(0, ENGINE)
    from align import tokenize_script, voice_text
    os.makedirs(workdir, exist_ok=True)
    media = {}
    for sid, s in (script.get("sources") or {}).items():
        kind = s.get("kind", "image")
        w = 2276 if kind == "video" else 1920
        m = {"kind": kind, "file": f"{sid}.{'mp4' if kind == 'video' else 'jpg'}", "width": w, "height": 1280,
             "credit": s.get("credit")}
        if kind == "video":
            m["freezes"] = {}
            m["faces"] = []
            for b in script["beats"]:
                ms = b.get("media")
                for mm in (ms if isinstance(ms, list) else [ms] if ms else []):
                    if mm.get("src") == sid and "freeze" in mm:
                        m["freezes"][str(mm["freeze"])] = f"{sid}_f{mm['freeze']}.jpg"
        media[sid] = m
    with open(os.path.join(workdir, "media.json"), "w") as f:
        json.dump(media, f)
    words, t = [], 0.2
    if script.get("voice", {}).get("lines"):
        for i, tok in enumerate(tokenize_script(voice_text(script))):
            words.append({"w": tok["w"], "fr": tok["fr"], "i": i, "start": round(t, 3), "end": round(t + word_s, 3)})
            t += word_s + gap_s
        with open(os.path.join(workdir, "voice.words.json"), "w") as f:
            json.dump({"duration": t, "words": words}, f, ensure_ascii=False)
    return workdir


def build_spec(script_path, workdir):
    out = subprocess.run([sys.executable, "-I", os.path.join(ENGINE, "build_spec.py"), script_path, workdir],
                         capture_output=True, text=True)
    if out.returncode:
        raise RuntimeError(out.stderr or out.stdout)
    return load(os.path.join(workdir, "spec.json"))


def ffmpeg(*args):
    subprocess.run(["ffmpeg", "-v", "error", "-y", *args], check=True)


def make_video(path, dur=2.0, w=1080, h=1920, fps=30, loud_lufs=-14.0, color="0x3a6ea5", audio=True):
    """A short test clip: moving test pattern (not flat) with a tone normalised to loud_lufs."""
    v = f"testsrc2=size={w}x{h}:rate={fps}:duration={dur}"
    if not audio:
        ffmpeg("-f", "lavfi", "-i", v, "-c:v", "libx264", "-pix_fmt", "yuv420p", "-preset", "ultrafast", path)
        return path
    a = f"sine=frequency=330:sample_rate=48000:duration={dur}"
    ffmpeg("-f", "lavfi", "-i", v, "-f", "lavfi", "-i", a, "-af", f"loudnorm=I={loud_lufs}:TP=-2:LRA=7",
           "-c:v", "libx264", "-pix_fmt", "yuv420p", "-preset", "ultrafast", "-c:a", "aac", "-ar", "48000",
           "-shortest", path)
    return path


def make_image(path, w, h):
    ffmpeg("-f", "lavfi", "-i", f"testsrc2=size={w}x{h}:duration=1", "-frames:v", "1", "-q:v", "3", path)
    return path


ES = os.path.join(FIXTURES, "languages")
