#!/bin/bash
# Wave 5 (task #39): load a language's server lexicon from its pinned, licensed source in one command,
# idempotently (docs/news-quality.md, "Lexicon"). French today: Lexique 4.15 (New, Pallier et al.,
# lexique.org), CC BY-SA 4.0 — the source chosen and licence-checked in docs/vocabulary-frequency-plan.md §1.
#
#   DATABASE_URL=postgres://… bash backend/tools/lexicon/seed_lexicon.sh fr
#   DRY_RUN=1 bash backend/tools/lexicon/seed_lexicon.sh fr        # download, verify and build only
#
# Steps: download the pinned archive into a fresh scratch folder (never the repo) → refuse it unless its
# SHA-256 matches the pin → extract only the data file and the licence → build the load files with
# ios/tools/build_frequency_resource.py (licence check, the Lexique 4.15 repair, French normalisations,
# sanity checks; run with python3 -I) → unless the database already holds this version (FORCE=1 reloads),
# load them in ONE transaction with load_lexicon.sh (lemma ids are kept across loads; a re-load of the same
# version is an upsert, so running this twice changes nothing). Nothing is committed and no word list is
# written by hand: every lemma comes from the licensed source.
#
# Afterwards (printed at the end): the core-words track serves at once (`lessons` op "track" reads
# `lemmas` directly); run `pack_pregen` so the first packs exist for signed-out learners. Lexical profiles
# (enrich, the feed's `lex`, the `lexicon` function) start only when CONFIG.languages.<code>.lexiconVersion
# is set to the loaded version and those functions are deployed (an owner/lead decision: enrich then
# re-profiles ready items within its Supadata cap).
#
# Environment:
#   DATABASE_URL  the live database (service role or postgres); or PSQL (passed through to load_lexicon.sh)
#   WORKDIR       scratch folder (default: a new mktemp -d); the download is untrusted data
#   DRY_RUN=1     stop after the build; FORCE=1 reload even when this version is loaded
set -euo pipefail

if [ $# -ne 1 ]; then
  echo "usage: seed_lexicon.sh <language>" >&2
  exit 2
fi
LANGUAGE="$1"
HERE="$(cd "$(dirname "$0")" && pwd)"
REPO="$(cd "$HERE/../../.." && pwd)"

case "$LANGUAGE" in
  fr)
    SOURCE="Lexique 4.15"
    VERSION=1
    URL="https://www.lexique.org/databases/Lexique/Lexique415.zip"
    SHA256="4919964adc4e45ef17c93bdc816152bc8f0857e4c29654299b517e366fd93166"
    DATA="Lexique 415/Lexique4.15.txt"
    LICENCE="Lexique 415/CC.BY.SA.txt"
    SYLLABLES="SyllNb"
    ;;
  *)
    echo "seed_lexicon: no pinned licensed source for '$LANGUAGE' yet (docs/vocabulary-frequency-plan.md; each language needs its own licence check)" >&2
    exit 2
    ;;
esac

WORK="${WORKDIR:-$(mktemp -d)}"
mkdir -p "$WORK/download" "$WORK/extract"
ZIP="$WORK/download/$(basename "$URL")"
OUT="$WORK/lexicon-$LANGUAGE-v$VERSION"

if [ ! -f "$ZIP" ] || [ "$(sha256sum "$ZIP" | cut -d' ' -f1)" != "$SHA256" ]; then
  echo "seed_lexicon: downloading $SOURCE"
  curl -fsSL --retry 3 -o "$ZIP" "$URL"
fi
GOT="$(sha256sum "$ZIP" | cut -d' ' -f1)"
if [ "$GOT" != "$SHA256" ]; then
  echo "seed_lexicon: $ZIP has SHA-256 $GOT, not the pinned $SHA256 — refusing (a new release needs a new pin and version)" >&2
  exit 1
fi
unzip -o -q "$ZIP" "$DATA" "$LICENCE" -d "$WORK/extract"

python3 -I "$REPO/ios/tools/build_frequency_resource.py" --language "$LANGUAGE" --source "$SOURCE" \
  --lexique "$WORK/extract/$DATA" --licence "$WORK/extract/$LICENCE" --syllables-column "$SYLLABLES" \
  --flags-dir "$REPO/ios/tools/frequency-flags" --out "$OUT"

if [ "${DRY_RUN:-0}" = "1" ]; then
  echo "seed_lexicon: DRY_RUN — built $OUT, nothing loaded"
  exit 0
fi

if [ -n "${PSQL:-}" ]; then
  read -r -a PSQL_CMD <<< "$PSQL"
else
  : "${DATABASE_URL:?set DATABASE_URL (or PSQL)}"
  PSQL_CMD=(psql "$DATABASE_URL")
fi
LOADED="$("${PSQL_CMD[@]}" -v ON_ERROR_STOP=1 -q -X -t -A -c "select coalesce(lexicon_version, 0) from public.languages where code = '$LANGUAGE'" | tr -d '[:space:]')"
if [ -z "$LOADED" ]; then
  echo "seed_lexicon: '$LANGUAGE' is not in public.languages (apply migrations 0007/0010 first)" >&2
  exit 1
fi
if [ "$LOADED" -ge "$VERSION" ] && [ "${FORCE:-0}" != "1" ]; then
  echo "seed_lexicon: $LANGUAGE already holds lexicon v$LOADED (>= v$VERSION); nothing to do (FORCE=1 reloads)"
else
  bash "$HERE/load_lexicon.sh" "$LANGUAGE" "$VERSION" "$OUT"
fi

"${PSQL_CMD[@]}" -v ON_ERROR_STOP=1 -q -X -t -A -c \
  "select 'lemmas ' || count(*) filter (where retired_at is null) || ', taught ' || count(*) filter (where teaching_rank is not null and band <= 2) || ' in bands 1-2' from public.lemmas where language = '$LANGUAGE'"
cat <<EOF
seed_lexicon: done. Next:
  1. Pre-generate the first core packs (guests only reuse saved packs):
     curl -sS -X POST "\$SUPABASE_URL/functions/v1/pack_pregen?wait=1" -H "x-okiri-cron-secret: \$CLIP_POOL_CRON_SECRET" \\
          -H 'content-type: application/json' -d '{"language":"$LANGUAGE","bands":[1,2],"packsPerBand":12,"natives":["en"]}'
     (repeat until "generated" is 0: each run is capped by PACK_PREGEN_CONFIG.maxPerRun)
  2. Optional: lexical profiles — set CONFIG.languages.$LANGUAGE.lexiconVersion = $VERSION, deploy enrich, lexicon, feed, lessons.
  3. Keep $OUT/LICENSE.txt and PROVENANCE.json with the release records (attribution: Lexique, CC BY-SA 4.0).
EOF
