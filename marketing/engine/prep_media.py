#!/usr/bin/env python3
"""Engine step 1b: normalise every source a script uses into the render workdir.

Usage:
  DOWNLOADS=/path/to/downloads python3 -I marketing/engine/prep_media.py <script.json> <workdir>

For each entry in script["sources"]:
  video -> <workdir>/src_<id>.mp4   (optional crop [x,y,w,h] in source px; scaled with lanczos
                                     + light sharpening to 1280 px tall, because template v2
                                     crops it full-bleed to 9:16; 30 fps, H.264 + AAC 48 kHz)
                                     and freeze frames as PNG
  image -> <workdir>/img_<id>.jpg   (longest side between 1600 and 2160)
Re-encodes only when the source or its crop/trim changed (key stored in media.json).
Keeps the focus data focus.py added when the file did not change.
Writes <workdir>/media.json with {id: {kind, file, width, height, freezes, credit}}.
Paths in script.json may use ${DOWNLOADS}; downloaded media is untrusted data, so
we only ever hand it to ffmpeg, never execute anything from that folder.
"""
import hashlib
import json
import os
import subprocess
import sys

VIDEO_H = 1280


def probe(path):
    out = subprocess.run(["ffprobe", "-v", "error", "-select_streams", "v:0", "-show_entries",
                          "stream=width,height", "-of", "json", path], capture_output=True, text=True, check=True)
    s = json.loads(out.stdout)["streams"][0]
    return s["width"], s["height"]


def main():
    script_path, work = sys.argv[1], sys.argv[2]
    os.makedirs(work, exist_ok=True)
    script = json.load(open(script_path))
    old_path = os.path.join(work, "media.json")
    old = json.load(open(old_path)) if os.path.exists(old_path) else {}
    meta = {}
    for sid, s in script["sources"].items():
        src = os.path.expandvars(s["file"])
        if not os.path.exists(src):
            raise SystemExit(f"missing source {sid}: {src}")
        if s["kind"] == "video":
            out = os.path.join(work, f"src_{sid}.mp4")
            vf = []
            if s.get("crop"):
                x, y, w, h = s["crop"]
                vf.append(f"crop={w}:{h}:{x}:{y}")
            vf += [f"scale=-2:{VIDEO_H}:flags=lanczos", "unsharp=5:5:0.55:5:5:0.0", "fps=30", "format=yuv420p"]
            cmd = ["ffmpeg", "-v", "error", "-y"]
            if s.get("trim"):
                cmd += ["-ss", str(s["trim"][0]), "-to", str(s["trim"][1])]
            cmd += ["-i", src, "-vf", ",".join(vf), "-c:v", "libx264", "-crf", "18", "-preset", "fast",
                    "-c:a", "aac", "-b:a", "192k", "-ar", "48000", "-ac", "2", out]
            key = hashlib.sha1(json.dumps([cmd, os.path.getsize(src)]).encode()).hexdigest()
            prev = old.get(sid, {})
            if not os.path.exists(out) or prev.get("key") != key:
                subprocess.run(cmd, check=True)
                prev = {}
            w, h = probe(out)
            freezes = {}
            for t in s.get("freezes", []):
                fp = os.path.join(work, f"freeze_{sid}_{t}.png")
                subprocess.run(["ffmpeg", "-v", "error", "-y", "-ss", str(t), "-i", out, "-frames:v", "1", fp],
                               check=True)
                freezes[str(t)] = os.path.basename(fp)
            meta[sid] = {"kind": "video", "file": os.path.basename(out), "width": w, "height": h,
                         "freezes": freezes, "credit": s.get("credit"), "key": key}
            if set(prev.get("freezes", {})) == set(freezes):
                for k in ("faces", "freezeFaces", "focus_stamp"):
                    if k in prev:
                        meta[sid][k] = prev[k]
        else:
            ext = ".png" if src.lower().endswith(".png") else ".jpg"
            out = os.path.join(work, f"img_{sid}{ext}")
            sw, sh = probe(src)
            target = min(2160, max(1600, max(sw, sh)))
            vf = (f"scale='if(gt(iw,ih),{target},-2)':'if(gt(iw,ih),-2,{target})':flags=lanczos"
                  + (",unsharp=5:5:0.5:5:5:0.0" if max(sw, sh) < 1600 else ""))
            if s.get("crop"):
                x, y, cw, ch = s["crop"]
                vf = f"crop={cw}:{ch}:{x}:{y}," + vf
            subprocess.run(["ffmpeg", "-v", "error", "-y", "-i", src, "-vf", vf, "-q:v", "2", out], check=True)
            w, h = probe(out)
            meta[sid] = {"kind": "image", "file": os.path.basename(out), "width": w, "height": h,
                         "credit": s.get("credit")}
            prev = old.get(sid, {})
            if prev.get("file") == meta[sid]["file"] and (prev.get("width"), prev.get("height")) == (w, h):
                for k in ("face", "focus_stamp"):
                    if k in prev:
                        meta[sid][k] = prev[k]
        print(f"{sid}: {meta[sid]['file']} {meta[sid]['width']}x{meta[sid]['height']}")
    json.dump(meta, open(os.path.join(work, "media.json"), "w"), indent=1)


if __name__ == "__main__":
    main()
