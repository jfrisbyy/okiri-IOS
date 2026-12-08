#!/usr/bin/env python3
"""Engine step 1b: normalise every source a script uses into the render workdir.

Usage:
  DOWNLOADS=/path/to/downloads python3 -I marketing/engine/prep_media.py <script.json> <workdir>

For each entry in script["sources"]:
  video -> <workdir>/src_<id>.mp4   (optional crop [x,y,w,h] in source px, scaled to 1080 wide,
                                     30 fps, H.264 + AAC 48 kHz) and freeze frames as PNG
  image -> <workdir>/img_<id>.jpg   (longest side <= 2160)
Writes <workdir>/media.json with {id: {kind, file, width, height, freezes, credit}}.
Paths in script.json may use ${DOWNLOADS}; downloaded media is untrusted data, so
we only ever hand it to ffmpeg, never execute anything from that folder.
"""
import json
import os
import subprocess
import sys


def probe(path):
    out = subprocess.run(["ffprobe", "-v", "error", "-select_streams", "v:0", "-show_entries",
                          "stream=width,height", "-of", "json", path], capture_output=True, text=True, check=True)
    s = json.loads(out.stdout)["streams"][0]
    return s["width"], s["height"]


def main():
    script_path, work = sys.argv[1], sys.argv[2]
    os.makedirs(work, exist_ok=True)
    script = json.load(open(script_path))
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
            vf += ["scale=1080:-2:flags=lanczos", "fps=30", "format=yuv420p"]
            cmd = ["ffmpeg", "-v", "error", "-y"]
            if s.get("trim"):
                cmd += ["-ss", str(s["trim"][0]), "-to", str(s["trim"][1])]
            cmd += ["-i", src, "-vf", ",".join(vf), "-c:v", "libx264", "-crf", "17", "-preset", "medium",
                    "-c:a", "aac", "-b:a", "192k", "-ar", "48000", "-ac", "2", out]
            if not os.path.exists(out) or os.path.getmtime(out) < os.path.getmtime(script_path):
                subprocess.run(cmd, check=True)
            w, h = probe(out)
            freezes = {}
            for t in s.get("freezes", []):
                fp = os.path.join(work, f"freeze_{sid}_{t}.png")
                subprocess.run(["ffmpeg", "-v", "error", "-y", "-ss", str(t), "-i", out, "-frames:v", "1", fp],
                               check=True)
                freezes[str(t)] = os.path.basename(fp)
            meta[sid] = {"kind": "video", "file": os.path.basename(out), "width": w, "height": h,
                         "freezes": freezes, "credit": s.get("credit")}
        else:
            ext = ".png" if src.lower().endswith(".png") else ".jpg"
            out = os.path.join(work, f"img_{sid}{ext}")
            vf = "scale='if(gt(iw,ih),min(2160,iw),-2)':'if(gt(iw,ih),-2,min(2160,ih))'"
            subprocess.run(["ffmpeg", "-v", "error", "-y", "-i", src, "-vf", vf, "-q:v", "2", out], check=True)
            w, h = probe(out)
            meta[sid] = {"kind": "image", "file": os.path.basename(out), "width": w, "height": h,
                         "credit": s.get("credit")}
        print(f"{sid}: {meta[sid]['file']} {meta[sid]['width']}x{meta[sid]['height']}")
    json.dump(meta, open(os.path.join(work, "media.json"), "w"), indent=1)


if __name__ == "__main__":
    main()
