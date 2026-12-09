#!/bin/bash
# Linux test harness for the Okiri Kids engine and its tests.
#
#   ios/tools/kidsbuild/run.sh                    # safety lint, then build + run every Kids test
#   ios/tools/kidsbuild/run.sh --filter Gate      # extra args go to `swift test`
#
# 1. Runs the Kids safety lint (ios/tools/kids_safety_lint.py) when it exists; a problem fails the run.
# 2. Checks Engine/ is Foundation-only (no SwiftUI/UIKit/AVFoundation/CryptoKit/... imports) and that
#    kids-engine-files.txt lists every Engine/ file.
# 3. Copies those files plus every ios/OkiriKidsTests/*.swift into a private scratch package under
#    runs/ and runs `swift test` in the Swift 6.2 Docker image (same settings as the Xcode targets).
# Nothing is shimmed: unlike ios/tools/linuxbuild, Engine/ must compile as it is.
set -u
H="$(cd "$(dirname "$0")" && pwd)"
IOS="$(cd "$H/../.." && pwd)"
SRC="$IOS/OkiriKids"
TESTS="$IOS/OkiriKidsTests"
IMAGE="${HARNESS_IMAGE:-mirror.gcr.io/library/swift:6.2-noble}"

if [ -f "$IOS/tools/kids_safety_lint.py" ]; then
  if ! python3 -I "$IOS/tools/kids_safety_lint.py"; then
    echo "--- exit=1  Kids safety lint failed (ios/tools/kids_safety_lint.py)"
    exit 1
  fi
fi

# Engine/ is Foundation-only by contract (docs/okiri-kids-v1-build.md §2).
bad_imports="$(grep -nE '^\s*(@testable\s+)?import\s+' "$SRC"/Engine/*.swift | grep -vE 'import\s+(Foundation|Dispatch)\s*$' || true)"
if [ -n "$bad_imports" ]; then
  echo "$bad_imports"
  echo "--- exit=1  Engine/ may import Foundation only"
  exit 1
fi
for f in "$SRC"/Engine/*.swift; do
  rel="Engine/$(basename "$f")"
  grep -qxF "$rel" "$H/kids-engine-files.txt" || { echo "--- exit=1  kids-engine-files.txt does not list $rel"; exit 1; }
done

mkdir -p "$H/runs"
T="$(mktemp -d "$H/runs/run.XXXXXX")"
mkdir -p "$T/Sources/OkiriKids" "$T/Tests/OkiriKidsTests"
cp "$H/Package.swift" "$T/Package.swift"

while IFS= read -r line; do
  f="${line%%#*}"; f="$(echo "$f" | xargs)"
  [ -z "$f" ] && continue
  [ -f "$SRC/$f" ] || { echo "harness: kids-engine-files.txt names a missing file: $SRC/$f" >&2; exit 2; }
  cp "$SRC/$f" "$T/Sources/OkiriKids/$(basename "$f")"
done < "$H/kids-engine-files.txt"
shopt -s nullglob
for f in "$TESTS"/*.swift "$TESTS"/*/*.swift; do
  cp "$f" "$T/Tests/OkiriKidsTests/$(basename "$f")"
done

# The shipped content packs: tests look for them at <cwd>/Resources/KidsContent-*.json (next to
# the test sources on the Mac), and validate every one with the real loader.
mkdir -p "$T/Resources"
cp "$SRC"/Resources/KidsContent-*.json "$T/Resources/" 2>/dev/null || true

docker run --rm -v "$T":/work -w /work "$IMAGE" swift test "$@" > "$T/log.txt" 2>&1
code=$?
grep -E "error:|warning:|✘|Test run with|Build complete|Fatal error" "$T/log.txt" | grep -v '^\s*|' | sort -u | head -80
echo "--- exit=$code  full log: $T/log.txt"
rm -rf "$T/.build" "$T/Sources" "$T/Tests" "$T/Resources"
exit $code
