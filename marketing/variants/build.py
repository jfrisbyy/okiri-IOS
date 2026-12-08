"""Build a variant's render spec next to its parent's, without re-doing the parent's work.

The variant workdir links the parent workdir's prepared media (media.json, clips, stills,
sfx) and its narration take; engine/build_spec.py then runs unchanged on the variant script.
A "fast" cut sets build_spec's shot-length constants from variants.cut_profiles for that
one call. New spoken lines (needs_voice) are appended to the parent take: their own take is
aligned with engine/align.py, then the audio is joined after a short gap and the word
timings are shifted to match, so line indices keep working.

  spec_path = build_variant(variant, parent_workdir, out_workdir, cfg, new_take=None)
  new_take = {"mp3": path, "words": path to align.py output for the new lines only}
Render with: node marketing/engine/render.mjs <out_workdir> <out.mp4> (then the loudness
step of engine/run.sh), or run_render() below.
"""
import contextlib
import json
import os
import subprocess
import sys
import warnings

from checks.common import MARKETING

ENGINE = os.path.join(MARKETING, "engine")
OWN = {"spec.json", "raw.mp4", "check.png", "script.json", "voice.mp3", "voice.words.json", "voice.transcript.json", "variant.json"}


@contextlib.contextmanager
def _build_spec_module(profile):
    if ENGINE not in sys.path:
        sys.path.insert(0, ENGINE)
    import build_spec  # the engine module, unchanged
    saved = {k: getattr(build_spec, k) for k in profile}
    try:
        for k, v in profile.items():
            setattr(build_spec, k, v)
        yield build_spec
    finally:
        for k, v in saved.items():
            setattr(build_spec, k, v)


def run_build_spec(script_path, workdir, profile=None):
    with _build_spec_module(profile or {}) as bs:
        argv = sys.argv
        sys.argv = ["build_spec.py", script_path, workdir]
        try:
            with warnings.catch_warnings():
                warnings.simplefilter("ignore", ResourceWarning)  # the engine script's open() calls
                bs.main()
        finally:
            sys.argv = argv
    return os.path.join(workdir, "spec.json")


def link_parent(parent_workdir, out_workdir):
    os.makedirs(out_workdir, exist_ok=True)
    for name in os.listdir(parent_workdir):
        if name in OWN:
            continue
        dst = os.path.join(out_workdir, name)
        if os.path.lexists(dst):
            os.remove(dst)
        os.symlink(os.path.abspath(os.path.join(parent_workdir, name)), dst)


def audio_duration(path):
    out = subprocess.run(["ffprobe", "-v", "error", "-show_entries", "format=duration", "-of", "json", path],
                         capture_output=True, text=True, check=True)
    return float(json.loads(out.stdout)["format"]["duration"])


def merge_words(parent_words, take_words, offset):
    n = len(parent_words["words"])
    words = list(parent_words["words"])
    for w in take_words["words"]:
        words.append(dict(w, i=w.get("i", 0) + n, start=round(w["start"] + offset, 3), end=round(w["end"] + offset, 3)))
    return {"duration": round(offset + take_words.get("duration", words[-1]["end"] - offset), 3),
            "words": words, "merged_from": ["parent", "variant take"]}


def merge_voice(parent_workdir, out_workdir, new_take, gap):
    pv = os.path.join(parent_workdir, "voice.mp3")
    offset = round(audio_duration(pv) + gap, 3)
    subprocess.run(["ffmpeg", "-v", "error", "-y", "-i", pv, "-i", new_take["mp3"], "-filter_complex",
                    f"[0:a]apad=pad_dur={gap}[a0];[a0][1:a]concat=n=2:v=0:a=1[a]", "-map", "[a]",
                    "-c:a", "libmp3lame", "-q:a", "2", os.path.join(out_workdir, "voice.mp3")], check=True)
    with open(os.path.join(parent_workdir, "voice.words.json"), encoding="utf-8") as f:
        pw = json.load(f)
    with open(new_take["words"], encoding="utf-8") as f:
        tw = json.load(f)
    merged = merge_words(pw, tw, offset)
    with open(os.path.join(out_workdir, "voice.words.json"), "w", encoding="utf-8") as f:
        json.dump(merged, f, ensure_ascii=False, indent=1)
    return offset


def build_variant(variant, parent_workdir, out_workdir, cfg, new_take=None):
    if variant["kind"] != "video":
        raise ValueError("carousel variants are rendered by variants/carousel/render.mjs")
    link_parent(parent_workdir, out_workdir)
    if variant["needs_voice"]:
        if not new_take:
            raise ValueError(f"{variant['id']} needs a voice take for: " + " | ".join(x["text"] for x in variant["needs_voice"]))
        merge_voice(parent_workdir, out_workdir, new_take, cfg["voice"]["gap_s"])
    else:
        for name in ("voice.mp3", "voice.words.json"):
            src = os.path.join(parent_workdir, name)
            dst = os.path.join(out_workdir, name)
            if os.path.exists(src) and not os.path.lexists(dst):
                os.symlink(os.path.abspath(src), dst)
    script_path = os.path.join(out_workdir, "script.json")
    with open(script_path, "w", encoding="utf-8") as f:
        json.dump(variant["script"], f, ensure_ascii=False, indent=1)
    meta = {k: v for k, v in variant.items() if k not in ("script", "deck")}
    with open(os.path.join(out_workdir, "variant.json"), "w", encoding="utf-8") as f:
        json.dump(meta, f, ensure_ascii=False, indent=1)
    profile = cfg["cut_profiles"].get(variant["script"].get("cut", "standard"), {})
    return run_build_spec(script_path, out_workdir, profile)


def item_descriptor(variant, out_workdir, video=None):
    """The check-item for a built variant (contracts/check-item.schema.json)."""
    d = {"id": variant["id"], "lang": variant["lang"], "type": variant["type"], "format": "video",
         "group": variant["group"], "parent": variant["parent"], "variant": {"axis": variant["axis"], "value": variant["value"]},
         "script": os.path.join(out_workdir, "script.json"), "workdir": out_workdir}
    if variant.get("review"):
        d["review"] = variant["review"]
    if variant.get("caption"):  # the copy sidecar's reviewed post caption, checked with the variant
        d["caption"] = variant["caption"]
    if video:
        d["video"] = video
    return d


def run_render(out_workdir, out_mp4):
    """Remotion render + the engine's loudness finish (same commands as engine/run.sh)."""
    raw = os.path.join(out_workdir, "raw.mp4")
    subprocess.run(["node", os.path.join(ENGINE, "render.mjs"), out_workdir, raw], check=True, cwd=MARKETING)
    # Remotion writes full-range yuvj420p; convert to limited-range yuv420p (what the technical gate and
    # the platforms expect), same as engine/run.sh
    subprocess.run(["ffmpeg", "-v", "error", "-y", "-i", raw, "-vf", "scale=out_range=tv,format=yuv420p",
                    "-c:v", "libx264", "-crf", "18", "-preset", "medium", "-color_range", "tv", "-af",
                    "acompressor=threshold=-26dB:ratio=3:attack=5:release=250:makeup=2,loudnorm=I=-14:TP=-1.5:LRA=9",
                    "-c:a", "aac", "-b:a", "192k", "-ar", "48000", "-movflags", "+faststart", out_mp4], check=True)
    return out_mp4
