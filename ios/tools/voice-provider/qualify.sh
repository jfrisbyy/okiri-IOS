#!/usr/bin/env bash
set -euo pipefail

tools_dir="$(cd "$(dirname "$0")" && pwd)"
istools="$(cd "$tools_dir/.." && pwd)"
scratch="$(mktemp -d)"
fixture_pid=""
cleanup() {
  if [ -n "$fixture_pid" ]; then
    kill "$fixture_pid" 2>/dev/null || true
    wait "$fixture_pid" 2>/dev/null || true
  fi
  rm -rf "$scratch"
}
trap cleanup EXIT
for dependency in python3 ffmpeg curl docker; do
  if ! command -v "$dependency" >/dev/null; then
    echo "Qualification requires $dependency." >&2
    exit 1
  fi
done
if [ "$(uname -s)" != Linux ]; then
  echo "This qualification command uses Docker host loopback on Linux." >&2
  exit 1
fi
# Generate one entirely synthetic MP3, and establish that the exact object
# served by the fixture can be decoded before measuring its arrival at the sink.
ffmpeg -hide_banner -loglevel error -f lavfi -i 'sine=frequency=520:sample_rate=16000:duration=0.08' \
  -c:a libmp3lame "$scratch/reply.mp3"
ffmpeg -hide_banner -loglevel error -i "$scratch/reply.mp3" -f null -
python3 "$tools_dir/loopback.py" --reply-audio "$scratch/reply.mp3" --address-file "$scratch/endpoint" &
fixture_pid=$!
for _ in {1..100}; do
  if [ -s "$scratch/endpoint" ]; then break; fi
  kill -0 "$fixture_pid"
  sleep 0.05
done
export OKIRI_VOICE_QUALIFICATION_URL
OKIRI_VOICE_QUALIFICATION_URL="$(cat "$scratch/endpoint")"
export HARNESS_IMAGE="${HARNESS_IMAGE:-docker.io/library/swift:6.2-noble}"
result=0
"$istools/linuxbuild/run.sh" --filter "${VOICE_TEST_FILTER:-VoiceProviderQualificationTests|DeepgramStreamingClientTests|Talk|SpeakJournalRecognition|SpeakHintScheduler|CodeSwitchSegmenter}" --jobs "${VOICE_TEST_JOBS:-3}" > "$scratch/harness.log" 2>&1 || result=$?
sed -n '/^rm: /!p' "$scratch/harness.log"
swift_log="$(sed -n 's/^--- exit=[0-9]*  full log: //p' "$scratch/harness.log" | tail -1)"
if [ -n "$swift_log" ]; then
  grep '^VOICE_QUALIFICATION ' "$swift_log" || true
fi
printf 'VOICE_QUALIFICATION server '
curl --noproxy '*' --fail --silent --show-error "$OKIRI_VOICE_QUALIFICATION_URL/stats"
printf '\n'
exit "$result"
