#!/usr/bin/env python3
"""Background music beds: choose, fetch, level and duck (engine step 7a, called by build_spec.py
and engine/series_spec.py).

  python3 -I marketing/engine/music.py fetch [<bed id> ...]
      downloads each bed of assets/music/beds.json into $DOWNLOADS/music/<id>.mp3 and checks
      its sha256 (downloaded audio is untrusted data: only ffmpeg reads it)
  python3 -I marketing/engine/music.py list

Policy (assets/music/beds.json):
  - types in `never` (viral, song, understand) get no bed: the clip has its own audio;
  - `by_type` picks the default bed; a script overrides it with "music": {"bed": id} or
    turns it off with "music": false;
  - only CC0 / public-domain beds are listed, each with its licence in assets/CREDITS.md.

Levels: the bed is rendered to <workdir>/music.m4a at (voice loudness + gap_db) LUFS, looped
with a crossfade when the video is longer than the track, trimmed and faded. The spec gets
volume keyframes: 1.0 in pauses, 10^((speech_db-gap_db)/20) under speech (narration words
and clip audio), so the bed sits about 24 dB below the voice while anyone talks.
"""
import hashlib
import json
import os
import re
import subprocess
import sys
import urllib.request

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
MANIFEST = os.path.join(ROOT, "assets", "music", "beds.json")


def manifest():
    with open(MANIFEST, encoding="utf-8") as f:
        return json.load(f)


def choose_bed(script, kind=None, man=None):
    """Bed id for a script, or None. kind overrides the script type (series_explainer, ...)."""
    man = man or manifest()
    m = script.get("music")
    if m is False or (isinstance(m, dict) and m.get("bed") is False):
        return None
    t = kind or script.get("type")
    if t in man["never"]:
        if isinstance(m, dict) and m.get("bed"):
            raise SystemExit(f"type {t} never gets a music bed (its clip has its own audio)")
        return None
    if isinstance(m, dict) and m.get("bed"):
        if m["bed"] not in man["beds"]:
            raise SystemExit(f"unknown music bed {m['bed']}")
        return m["bed"]
    return man["by_type"].get(t)


def bed_path(bed_id):
    d = os.environ.get("DOWNLOADS")
    if not d:
        return None
    return os.path.join(d, "music", f"{bed_id}.mp3")


def sha256(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def fetch(ids=None):
    man = manifest()
    d = os.environ.get("DOWNLOADS")
    if not d:
        raise SystemExit("set DOWNLOADS")
    os.makedirs(os.path.join(d, "music"), exist_ok=True)
    for bid, b in man["beds"].items():
        if ids and bid not in ids:
            continue
        p = bed_path(bid)
        if os.path.exists(p) and sha256(p) == b["sha256"]:
            print(f"{bid}: ok")
            continue
        req = urllib.request.Request(b["url"], headers={"User-Agent": "OkiriMarketing/1.0 (music bed fetch)"})
        tmp = p + ".part"
        with urllib.request.urlopen(req, timeout=120) as r, open(tmp, "wb") as f:
            f.write(r.read())
        got = sha256(tmp)
        if got != b["sha256"]:
            os.remove(tmp)
            raise SystemExit(f"{bid}: sha256 mismatch ({got}); the source changed, re-check its licence")
        os.replace(tmp, p)
        print(f"{bid}: fetched")


def loudness(path, start=None, dur=None):
    """Integrated loudness (LUFS) of a file or a window of it."""
    cmd = ["ffmpeg", "-hide_banner", "-nostats"]
    if start is not None:
        cmd += ["-ss", str(start)]
    if dur is not None:
        cmd += ["-t", str(dur)]
    cmd += ["-i", path, "-af", "ebur128=framelog=quiet", "-f", "null", "-"]
    r = subprocess.run(cmd, capture_output=True, text=True)
    m = re.findall(r"I:\s+(-?[0-9.]+) LUFS", r.stderr)
    if not m:
        raise SystemExit(f"could not measure loudness of {path}")
    return float(m[-1])


def probe_duration(path):
    r = subprocess.run(["ffprobe", "-v", "error", "-show_entries", "format=duration", "-of", "csv=p=0", path],
                       capture_output=True, text=True, check=True)
    return float(r.stdout.strip())


def render_bed(bed_id, work, duration, voice_lufs, cfg, man=None):
    """Writes <work>/music.m4a: the bed from start_s, looped with a 3 s crossfade if needed,
    gained to voice_lufs + gap_db, trimmed to duration. Cached by a key in music.json."""
    man = man or manifest()
    b = man["beds"][bed_id]
    src = bed_path(bed_id)
    if not src or not os.path.exists(src):
        raise SystemExit(f"music bed {bed_id} is not downloaded: run `python3 -I engine/music.py fetch {bed_id}` "
                         "with DOWNLOADS set, or set \"music\": false in the script")
    target = voice_lufs + cfg["gap_db"]
    key = f"{bed_id}|{b['sha256'][:16]}|{duration:.2f}|{target:.2f}"
    out = os.path.join(work, "music.m4a")
    meta_p = os.path.join(work, "music.json")
    if os.path.exists(out) and os.path.exists(meta_p):
        with open(meta_p) as f:
            if json.load(f).get("key") == key:
                return out
    start = b.get("start_s", 0)
    track = probe_duration(src) - start
    measured = loudness(src, start, min(track, 90))
    gain = target - measured
    xf = 3.0
    reps = 1
    while reps * track - (reps - 1) * xf < duration + 0.5:
        reps += 1
    inputs, filt = [], []
    for i in range(reps):
        inputs += ["-ss", str(start), "-i", src]
    if reps == 1:
        filt.append("[0:a]anull[m]")
    else:
        prev = "0:a"
        for i in range(1, reps):
            lab = f"x{i}"
            filt.append(f"[{prev}][{i}:a]acrossfade=d={xf}:c1=tri:c2=tri[{lab}]")
            prev = lab
        filt.append(f"[{prev}]anull[m]")
    fo = cfg["fade_out_s"]
    filt.append(f"[m]atrim=0:{duration:.3f},asetpts=N/SR/TB,volume={gain:.2f}dB,"
                f"afade=t=in:d={cfg['fade_in_s']},afade=t=out:st={max(0.0, duration - fo):.3f}:d={fo}[o]")
    cmd = ["ffmpeg", "-v", "error", "-y", *inputs, "-filter_complex", ";".join(filt), "-map", "[o]",
           "-ac", "2", "-ar", "48000", "-c:a", "aac", "-b:a", "160k", out]
    subprocess.run(cmd, check=True)
    with open(meta_p, "w") as f:
        json.dump({"key": key, "bed": bed_id, "gain_db": round(gain, 2), "target_lufs": round(target, 2),
                   "voice_lufs": round(voice_lufs, 2), "loops": reps}, f, indent=1)
    return out


def speech_intervals(words, clips=(), gap_s=0.9):
    """Merged [start, end] intervals where someone talks: narration words (timeline time) and
    clip audio windows ([start, end] of media segments with audible volume)."""
    iv = sorted([(w["start"], w["end"]) for w in words] + [tuple(c) for c in clips])
    out = []
    for a, b in iv:
        if out and a - out[-1][1] < gap_s:
            out[-1][1] = max(out[-1][1], b)
        else:
            out.append([a, b])
    return out


def duck_keys(intervals, duration, cfg):
    """Volume keyframes [[t, v], ...] (linear gain on the levelled bed)."""
    low = round(10 ** ((cfg["speech_db"] - cfg["gap_db"]) / 20), 4)
    att, rel = cfg["attack_s"], cfg["release_s"]
    keys = [[0.0, low if intervals and intervals[0][0] < att + 0.05 else 1.0]]
    for a, b in intervals:
        a0 = max(0.0, a - att)
        if a0 > keys[-1][0]:
            keys.append([round(a0, 3), keys[-1][1]])
        keys.append([round(max(a, keys[-1][0] + 0.001), 3), low])
        b1 = min(duration, b + rel)
        keys.append([round(max(b, keys[-1][0] + 0.001), 3), low])
        keys.append([round(max(b1, keys[-1][0] + 0.001), 3), 1.0])
    if keys[-1][0] < duration:
        keys.append([round(duration, 3), keys[-1][1]])
    return keys


def plan(script, work, duration, words, clips=(), kind=None, voice_file="voice.mp3"):
    """Everything build_spec needs: the spec's `music` block, or None (with the reason printed)."""
    man = manifest()
    bed = choose_bed(script, kind=kind, man=man)
    if not bed:
        return None
    vp = os.path.join(work, voice_file)
    if not os.path.exists(vp):
        print("music: no narration take, no bed")
        return None
    src = bed_path(bed)
    if (not src or not os.path.exists(src)) and os.environ.get("OKIRI_OFFLINE") == "1":
        # the offline rehearsal builds variant specs without downloads; the live Studio fails instead
        print(f"music: bed {bed} not downloaded (offline rehearsal): spec marked music_missing", file=sys.stderr)
        return {"missing": bed}
    cfg = man["duck"]
    vl = loudness(vp)
    render_bed(bed, work, duration, vl, cfg, man=man)
    iv = speech_intervals(words, clips, cfg["gap_s"])
    b = man["beds"][bed]
    return {"src": "music.m4a", "bed": bed, "keys": duck_keys(iv, duration, cfg),
            "speech_db": cfg["speech_db"], "gap_db": cfg["gap_db"],
            "credit": f"{b['title']} by {b['artist']} ({b['license']})",
            "license": b["license"], "url": b["page"]}


def main(argv):
    if not argv or argv[0] not in ("fetch", "list"):
        print(__doc__)
        return 2
    if argv[0] == "fetch":
        fetch(argv[1:] or None)
    else:
        man = manifest()
        for bid, b in man["beds"].items():
            types = [t for t, x in man["by_type"].items() if x == bid]
            print(f"{bid}: {b['title']} by {b['artist']} ({b['license']}) for {', '.join(types) or '-'}")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
