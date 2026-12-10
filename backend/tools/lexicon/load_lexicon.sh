#!/bin/bash
# FE-5: load one language's lexicon into `lemmas` / `lemma_forms` (migration 0010).
#
#   DATABASE_URL=postgres://… bash backend/tools/lexicon/load_lexicon.sh <language> <version> <dir>
#
# <dir> is the output of ios/tools/build_frequency_resource.py (lemmas.tsv, forms.tsv,
# PROVENANCE.json, LICENSE.txt) — built in a scratch folder from the owner's licensed
# download and NEVER committed. The load is one transaction: the TSVs are copied into the
# staging tables and `lexicon_apply(language, version, hold_bands)` upserts lemmas (ids are
# kept across versions), retires dropped lemmas, computes bands from `languages.band_edges`
# and teaching ranks, replaces the forms, and stamps `languages.lexicon_version`.
# Any failure rolls the whole load back.
#
# Afterwards set CONFIG.languages[<language>].lexiconVersion = <version> in
# backend/supabase/functions/_shared/config.ts and deploy: enrich then profiles new items and
# backfills ready ones (lexicon_backfill_queue), and the `lexicon` function answers.
#
# Environment:
#   DATABASE_URL  the database (the service role or postgres; clients cannot write the lexicon)
#   PSQL          the psql command (default: psql "$DATABASE_URL"); the pg-check passes `docker exec …`
#   HOLD_BANDS    bands a teaching_hold lemma moves down (default 1 = CONFIG.lexicon.teachingHoldBands)
set -euo pipefail

if [ $# -ne 3 ]; then
  echo "usage: load_lexicon.sh <language> <version> <dir>" >&2
  exit 2
fi
LANGUAGE="$1"; VERSION="$2"; DIR="$3"; HOLD="${HOLD_BANDS:-1}"
[[ "$LANGUAGE" =~ ^[a-z]{2,3}$ ]] || { echo "language must be an ISO 639 code" >&2; exit 2; }
[[ "$VERSION" =~ ^[1-9][0-9]{0,3}$ ]] || { echo "version must be a positive integer" >&2; exit 2; }
[[ "$HOLD" =~ ^[0-9]$ ]] || { echo "HOLD_BANDS must be 0…9" >&2; exit 2; }
for f in lemmas.tsv forms.tsv PROVENANCE.json LICENSE.txt; do
  [ -f "$DIR/$f" ] || { echo "missing $DIR/$f (run ios/tools/build_frequency_resource.py first)" >&2; exit 2; }
done
python3 -I - "$DIR/PROVENANCE.json" "$LANGUAGE" <<'PY'
import json
import sys

path, target = sys.argv[1:]
try:
    with open(path, encoding="utf-8") as source:
        provenance = json.load(source)
except (OSError, ValueError) as error:
    sys.exit(f"{path}: {error}")
language = provenance.get("language") if isinstance(provenance, dict) else None
if language != target:
    sys.exit(f"{path}: recorded language {language!r} does not match target {target!r}")
PY
[ "$(head -1 "$DIR/lemmas.tsv")" = "$(printf 'lemma\tpos\trank\tbook_rank\tflags\tsyllables')" ] \
  || { echo "lemmas.tsv: unexpected header" >&2; exit 2; }
[ "$(head -1 "$DIR/forms.tsv")" = "$(printf 'form\tlemma\tshare\tpos\tsyllables')" ] \
  || { echo "forms.tsv: unexpected header" >&2; exit 2; }
for f in lemmas.tsv forms.tsv; do
  [ -z "$(tail -c1 "$DIR/$f")" ] || { echo "$DIR/$f does not end with a newline" >&2; exit 2; }
done
# A line holding only "\." would end COPY early; the build tool never writes one.
if grep -qx '\\\.' "$DIR/lemmas.tsv" "$DIR/forms.tsv"; then echo "a data line is \\." >&2; exit 2; fi

if [ -n "${PSQL:-}" ]; then
  read -r -a PSQL_CMD <<< "$PSQL"
else
  : "${DATABASE_URL:?set DATABASE_URL (or PSQL)}"
  PSQL_CMD=(psql "$DATABASE_URL")
fi

# csv format with a quote character that never occurs: tab-separated, unquoted, empty = null.
OPTS="(format csv, delimiter E'\\t', header true, quote E'\\x01')"
{
  echo "\\set ON_ERROR_STOP 1"
  echo "begin;"
  # Serialise imports for this target before any staging or version checks.
  echo "select pg_advisory_xact_lock(hashtextextended('okiri:lexicon:$LANGUAGE', 0)) as acquired \\gset"
  echo "delete from public.lexicon_stage_lemmas where language = '$LANGUAGE';"
  echo "delete from public.lexicon_stage_forms where language = '$LANGUAGE';"
  echo "create temp table lexicon_load_lemmas (lemma text, pos text, rank integer, book_rank integer, flags text, syllables smallint) on commit drop;"
  echo "create temp table lexicon_load_forms (form text, lemma text, share real, pos text, syllables smallint) on commit drop;"
  echo "copy lexicon_load_lemmas from stdin with $OPTS;"
  cat "$DIR/lemmas.tsv"
  echo "\\."
  echo "copy lexicon_load_forms from stdin with $OPTS;"
  cat "$DIR/forms.tsv"
  echo "\\."
  echo "insert into public.lexicon_stage_lemmas (language, lemma, pos, rank, book_rank, flags, syllables)"
  echo "  select '$LANGUAGE', lemma, pos, rank, book_rank, flags, syllables from lexicon_load_lemmas;"
  echo "insert into public.lexicon_stage_forms (language, form, lemma, share, pos, syllables)"
  echo "  select '$LANGUAGE', form, lemma, share, pos, syllables from lexicon_load_forms;"
  echo "select public.lexicon_apply('$LANGUAGE', $VERSION::smallint, $HOLD);"
  echo "commit;"
} | "${PSQL_CMD[@]}" -v ON_ERROR_STOP=1 -q -X -t -A
echo "load_lexicon: $LANGUAGE v$VERSION loaded from $DIR"
