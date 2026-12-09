#!/usr/bin/env bash
# Invoked by the isolated signed-in HTTP replay after it seeds browser fixtures.
set -euo pipefail
root="$(cd "$(dirname "$0")/../../.." && pwd)"
cd "$root"
server_log="$(mktemp /tmp/okiri-live-web.XXXXXX)"
server_pid=
cleanup() {
  if [ -n "$server_pid" ]; then kill "$server_pid" 2>/dev/null || true; fi
  rm -f "$server_log"
}
trap cleanup EXIT
LIVE_WEB_HOST=127.0.0.1 LIVE_WEB_PORT=0 node web/teacher/server.mjs > "$server_log" 2>&1 &
server_pid=$!
server_url=
for _ in $(seq 1 60); do
  server_url="$(sed -n 's/^Teacher and projector routes ready at \(http:\/\/127\.0\.0\.1:[0-9]*\)\/teacher\/live$/\1/p' "$server_log")"
  if [ -n "$server_url" ]; then break; fi
  if ! kill -0 "$server_pid" 2>/dev/null; then break; fi
  sleep 0.2
done
if [ -z "$server_url" ]; then
  echo "Teacher web server did not become ready." >&2
  exit 1
fi
LIVE_BROWSER_URL="$server_url" node backend/tools/live-class-browser-check/smoke.mjs
