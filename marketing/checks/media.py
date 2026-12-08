"""ffprobe / ffmpeg measurements used by the technical gate. Local tools only; media
files are untrusted data that only ffmpeg reads."""
import json
import math
import re
import subprocess


class MediaProbe:
    def __init__(self, ffprobe="ffprobe", ffmpeg="ffmpeg"):
        self.ffprobe, self.ffmpeg = ffprobe, ffmpeg

    def probe(self, path):
        out = subprocess.run([self.ffprobe, "-v", "error", "-show_format", "-show_streams", "-of", "json", path],
                             capture_output=True, text=True, check=True)
        d = json.loads(out.stdout)
        v = next((s for s in d["streams"] if s["codec_type"] == "video"), {})
        a = next((s for s in d["streams"] if s["codec_type"] == "audio"), {})
        fps = None
        if v.get("r_frame_rate") and v["r_frame_rate"] != "0/0":
            n, k = v["r_frame_rate"].split("/")
            fps = float(n) / float(k)
        return {
            "duration": float(d["format"].get("duration") or v.get("duration") or 0),
            "bytes": int(d["format"].get("size", 0)),
            "format": d["format"].get("format_name", ""),
            "width": v.get("width"), "height": v.get("height"), "vcodec": v.get("codec_name"),
            "pix_fmt": v.get("pix_fmt"), "fps": fps,
            "acodec": a.get("codec_name"), "sample_rate": int(a["sample_rate"]) if a.get("sample_rate") else None,
        }

    def loudness(self, path):
        """Integrated loudness (LUFS), true peak (dBTP) and range, from ffmpeg's loudnorm analysis."""
        out = subprocess.run([self.ffmpeg, "-hide_banner", "-nostats", "-i", path, "-vn",
                              "-af", "loudnorm=I=-14:TP=-1.5:LRA=11:print_format=json", "-f", "null", "-"],
                             capture_output=True, text=True)
        m = re.search(r"\{[^{}]*\"input_i\"[^{}]*\}", out.stderr, flags=re.S)
        if not m:
            return None
        d = json.loads(m.group(0))
        f = lambda k: float(d[k]) if d.get(k) not in (None, "-inf", "inf") else -math.inf  # noqa: E731
        return {"i": f("input_i"), "tp": f("input_tp"), "lra": f("input_lra")}

    def frame_stats(self, path, t, w=54, h=96):
        """Mean and standard deviation of luma of one small greyscale frame at t seconds."""
        out = subprocess.run([self.ffmpeg, "-v", "error", "-ss", f"{t:.3f}", "-i", path, "-frames:v", "1",
                              "-vf", f"scale={w}:{h},format=gray", "-f", "rawvideo", "-"],
                             capture_output=True, check=True)
        px = out.stdout
        if not px:
            return None
        mean = sum(px) / len(px)
        std = math.sqrt(sum((p - mean) ** 2 for p in px) / len(px))
        return {"t": round(t, 2), "mean": round(mean, 1), "std": round(std, 1)}
