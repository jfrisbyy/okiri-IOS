#!/usr/bin/env python3
"""Our own audio cues, synthesised with ffmpeg (no samples, no third-party audio, nothing to license):

  python3 -I marketing/engine/sfx_synth.py [<out dir>]     (default: marketing/assets/sfx)

  sting.mp3   a soft two-note chime (0.9 s) for a card opening or a reveal
  riser.mp3   a short rising swell (1.2 s, loudest at the end) that lands on a reveal, the recap
              or the performance in a rhyme

The expressions below are the whole recipe: re-running the script rebuilds the same sounds.
Levels and spacing are set in engine/build_spec.py (SFX, CUE_GAP_S).
"""
import os
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(os.path.dirname(HERE), "assets", "sfx")

SOUNDS = {
    # two bell partials per note (E6 then A6), each decaying fast; the second note 0.11 s later
    "sting": (0.9, "0.42*sin(2*PI*1318.5*t)*exp(-7*t)+0.16*sin(2*PI*2637*t)*exp(-11*t)"
                   "+gt(t,0.11)*(0.46*sin(2*PI*1760*(t-0.11))*exp(-6*(t-0.11))+0.14*sin(2*PI*3520*(t-0.11))*exp(-10*(t-0.11)))",
              "highpass=f=300,afade=t=in:d=0.004,afade=t=out:st=0.7:d=0.2"),
    # a sine glide from ~180 Hz upward with a little filtered noise, swelling to the end
    "riser": (1.2, "0.30*sin(2*PI*(180*t+260*t*t))*pow(t/1.2,2)+0.10*(random(1)*2-1)*pow(t/1.2,3)",
              "lowpass=f=5000,highpass=f=120,afade=t=in:d=0.05,afade=t=out:st=1.14:d=0.06"),
}


def build(out_dir=OUT):
    os.makedirs(out_dir, exist_ok=True)
    for name, (dur, expr, filt) in SOUNDS.items():
        dst = os.path.join(out_dir, f"{name}.mp3")
        subprocess.run(["ffmpeg", "-v", "error", "-y", "-f", "lavfi", "-i", f"aevalsrc=exprs='{expr}':s=44100:d={dur}",
                        "-af", f"{filt},loudnorm=I=-20:TP=-3:LRA=7", "-ac", "1", "-ar", "44100", "-c:a", "libmp3lame",
                        "-b:a", "96k", dst], check=True)
        print(f"{name}: {dst} ({os.path.getsize(dst)} bytes)")


if __name__ == "__main__":
    build(sys.argv[1] if len(sys.argv) > 1 else OUT)
