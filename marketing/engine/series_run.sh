#!/usr/bin/env bash
# One long-form series episode, end to end, after the script, REVIEW.md and the voice takes exist
# (skill: social-series):
#
#   DOWNLOADS=/abs/downloads OUT=/abs/out WORKROOT=/abs/render \
#     marketing/engine/series_run.sh content/fr/series/01-quatre-vingts/script.json 08-series-explainer
#
#   1. series_spec.py prep    visuals -> <work>/img/ (pre-cropped, pre-scaled)
#   2. series_spec.py build   takes + visuals -> spec.json, music.m4a, cuts.json
#   3. render.mjs             Remotion "Series" composition -> raw.mp4
#   4. ffmpeg                 limited-range yuv420p, loudness -> $OUT/<name>.mp4
#   5. series_cut.mjs         TikTok parts + trial-Reel cut -> $OUT/<name>-*.mp4
#   6. check.sh               QA frame sheet -> <work>/check.png
# Takes are imported first, one per take id: series_spec.py import-take <script> <work> <take> <mp3>.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
root="$(cd "$here/.." && pwd)"
script="$(cd "$(dirname "$1")" && pwd)/$(basename "$1")"
name="${2:?name, e.g. 08-series-explainer}"
: "${DOWNLOADS:?set DOWNLOADS}" "${OUT:?set OUT}" "${WORKROOT:?set WORKROOT}"
id="$(python3 -I -c 'import json,sys;print(json.load(open(sys.argv[1]))["id"])' "$script")"
work="$WORKROOT/$id"
mkdir -p "$work" "$OUT"
python3 -I "$here/series_spec.py" prep "$script" "$work"
mkdir -p "$work/sfx" && cp "$root/assets/sfx/"*.mp3 "$work/sfx/"
python3 -I "$here/series_spec.py" build "$script" "$work"
(cd "$root" && node engine/render.mjs "$work" "$work/raw.mp4")
ffmpeg -v error -y -i "$work/raw.mp4" -vf "scale=out_range=tv,format=yuv420p" -c:v libx264 -crf 20 -preset medium -color_range tv \
  -af "acompressor=threshold=-26dB:ratio=3:attack=5:release=250:makeup=2,loudnorm=I=-14:TP=-1.5:LRA=9" \
  -c:a aac -b:a 192k -ar 48000 -movflags +faststart "$OUT/$name.mp4"
(cd "$root" && node engine/series_cut.mjs "$work" "$OUT/$name.mp4" "$OUT" "$name")
dur="$(python3 -I -c 'import json,sys;print(json.load(open(sys.argv[1]))["duration"])' "$work/spec.json")"
times="$(python3 -I -c "d=$dur; print(' '.join(f'{d*k/13:.2f}' for k in range(1,13)))")"
# shellcheck disable=SC2086
"$here/check.sh" "$OUT/$name.mp4" "$work/check.png" $times
echo "done: $OUT/$name.mp4"
