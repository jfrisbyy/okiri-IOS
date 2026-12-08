#!/usr/bin/env bash
# Contact sheet for a batch: one row per video, any number of frames per row.
#   marketing/engine/contact_sheet.sh <out.png> <video.mp4>[@t1,t2,t3] ...
# Without @times, frames are taken at 15%, 38%, 62% and 85% of the duration.
set -euo pipefail
out="$1"; shift
tmp="$(mktemp -d)"
r=0
for arg in "$@"; do
  v="${arg%@*}"
  if [[ "$arg" == *@* ]]; then IFS=, read -r -a ts <<< "${arg#*@}"; else
    d="$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$v")"
    ts=($(python3 -I -c "d=$d; print(*[f'{d*k:.2f}' for k in (0.15,0.38,0.62,0.85)])"))
  fi
  name="$(basename "$v" .mp4)"
  i=0
  for t in "${ts[@]}"; do
    ffmpeg -v error -y -ss "$t" -i "$v" -frames:v 1 \
      -vf "scale=300:-1,drawtext=text='$name  ${t}s':x=8:y=8:fontcolor=white:fontsize=18:box=1:boxcolor=black@0.65" \
      "$tmp/r${r}_${i}.png"
    i=$((i+1))
  done
  ins=(); for k in $(seq 0 $((i-1))); do ins+=(-i "$tmp/r${r}_$k.png"); done
  ffmpeg -v error -y "${ins[@]}" -filter_complex "hstack=inputs=$i" "$tmp/row$(printf %02d $r).png"
  r=$((r+1))
done
# rows with fewer frames are padded to the widest row (tile needs equal sizes)
w=0; for f in "$tmp"/row*.png; do rw="$(ffprobe -v error -show_entries stream=width -of csv=p=0 "$f")"; (( rw > w )) && w=$rw; done
for f in "$tmp"/row*.png; do ffmpeg -v error -y -i "$f" -vf "pad=$w:ih:0:0:color=0x0D0D0F" "$f.pad.png" && mv "$f.pad.png" "$f"; done
ffmpeg -v error -y -pattern_type glob -i "$tmp/row*.png" -vf "tile=2x$(( (r + 1) / 2 )):padding=10:color=0x0D0D0F" -frames:v 1 "$out"
rm -rf "$tmp"
echo "contact sheet: $out"
