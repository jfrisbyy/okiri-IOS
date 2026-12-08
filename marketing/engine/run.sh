#!/usr/bin/env bash
# One video, end to end (after sourcing, scripting, the accuracy check and the
# voice take are done):
#
#   DOWNLOADS=/abs/downloads OUT=/abs/out WORKROOT=/abs/render \
#     marketing/engine/run.sh content/fr/01-viral/script.json /abs/voice/01-viral.mp3 01-viral
#
#   1. prep_media.py   normalise clips/images into $WORKROOT/<id>/
#   1c. focus.py       face track per clip, so the 9:16 crop follows the subject
#   2. transcribe.py   time the narration take
#   3. align.py        script words <- recogniser timings
#   4. build_spec.py   beats + anchors -> absolute spec.json
#   5. render.mjs      Remotion -> $WORKROOT/<id>/raw.mp4
#   6. ffmpeg          faststart copy -> $OUT/<name>.mp4
#   7. check.sh        QA frame sheet -> $WORKROOT/<id>/check.png
#   8. queue.py        add/refresh the entry in the review queue
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
root="$(cd "$here/.." && pwd)"
script="$(cd "$(dirname "$1")" && pwd)/$(basename "$1")"
voice="${2:-}"
name="${3:-$(basename "$(dirname "$script")")}"
: "${DOWNLOADS:?set DOWNLOADS to the folder holding downloaded sources}"
: "${OUT:?set OUT to the folder for finished mp4s}"
: "${WORKROOT:?set WORKROOT to a scratch folder for render workdirs}"
id="$(python3 -I -c 'import json,sys;print(json.load(open(sys.argv[1]))["id"])' "$script")"
work="$WORKROOT/$id"
mkdir -p "$work" "$OUT"

python3 -I "$here/prep_media.py" "$script" "$work"
python3 -I "$here/focus.py" "$work"
mkdir -p "$work/sfx" && cp "$root/assets/sfx/"*.mp3 "$work/sfx/"
if [ -n "$voice" ]; then
  if ! cmp -s "$voice" "$work/voice.mp3"; then
    cp "$voice" "$work/voice.mp3"
    rm -f "$work/voice.transcript.json"
  fi
  if [ ! -f "$work/voice.transcript.json" ]; then
    python3 -I "$here/transcribe.py" "$work/voice.mp3" "$work/voice.transcript.json"
  fi
  python3 -I "$here/align.py" "$script" "$work/voice.transcript.json" "$work/voice.words.json"
fi
python3 -I "$here/build_spec.py" "$script" "$work"
(cd "$root" && node engine/render.mjs "$work" "$work/raw.mp4")
# even out narration vs clip audio, then normalise to about -14 LUFS (TikTok/Reels). Remotion writes full-range
# yuvj420p; the video is converted to limited-range yuv420p, which the platforms and the technical gate expect.
ffmpeg -v error -y -i "$work/raw.mp4" -vf "scale=out_range=tv,format=yuv420p" -c:v libx264 -crf 18 -preset medium -color_range tv \
  -af "acompressor=threshold=-26dB:ratio=3:attack=5:release=250:makeup=2,loudnorm=I=-14:TP=-1.5:LRA=9" \
  -c:a aac -b:a 192k -ar 48000 -movflags +faststart "$OUT/$name.mp4"
dur="$(python3 -I -c 'import json,sys;print(json.load(open(sys.argv[1]))["duration"])' "$work/spec.json")"
times="$(python3 -I -c "d=$dur; print(' '.join(f'{d*k/11:.2f}' for k in range(1,11)))")"
# shellcheck disable=SC2086
"$here/check.sh" "$OUT/$name.mp4" "$work/check.png" $times
python3 -I "$here/queue.py" add "$script" "$OUT/$name.mp4" "$work/spec.json"
