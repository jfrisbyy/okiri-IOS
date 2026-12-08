#!/usr/bin/env bash
# Engine QA: probe a rendered video and tile frames at given times so a human (or
# Claude, via the Read tool) can look for clipped captions, overlaps and safe-zone
# problems. Draws the TikTok/Reels UI safe zone in translucent red.
#
#   marketing/engine/check.sh <video.mp4> <out.png> t1 t2 t3 ...
set -euo pipefail
v="$1"; out="$2"; shift 2
tmp="$(mktemp -d)"
ffprobe -v error -show_entries stream=codec_name,width,height,r_frame_rate,sample_rate -show_entries format=duration -of compact "$v"
i=0
for t in "$@"; do
  ffmpeg -v error -y -ss "$t" -i "$v" -frames:v 1 \
    -vf "drawbox=x=0:y=0:w=1080:h=220:color=red@0.18:t=fill,drawbox=x=0:y=1490:w=1080:h=430:color=red@0.18:t=fill,drawbox=x=948:y=220:w=132:h=1270:color=red@0.12:t=fill,scale=360:-1,drawtext=text='$t s':x=8:y=8:fontcolor=yellow:fontsize=22:box=1:boxcolor=black@0.6" \
    "$tmp/f$(printf %02d $i).png"
  i=$((i+1))
done
cols=$(( i < 5 ? i : 5 ))
ffmpeg -v error -y -pattern_type glob -i "$tmp/f*.png" -vf "tile=${cols}x$(( (i + cols - 1) / cols )):padding=6:color=white" -frames:v 1 "$out"
rm -rf "$tmp"
echo "sheet: $out"
