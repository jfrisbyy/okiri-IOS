# Video withdrawal rehearsal

Use this read-only inventory for one exact YouTube video ID on an approved local PostgreSQL copy. It checks all languages and pool roles, including rows that have expired or were withdrawn. It cannot block playback, remove content or prove an external service erased a copy.

## Local test

From the repository root, with the PostgreSQL 17 Docker image already present and Python 3 available, run

```bash
bash backend/tools/video-rights/check.sh
```

The test uses a disposable database with no network or host mounts. It loads synthetic data, checks optional tables before and after migrations 0071 and 0072, and exercises orphaned copies, partial withdrawals, older tracks, exact ID matching, invalid timestamps and restricted access. It never runs the owner-only 0024 migration.

## Trace one item

Use a dedicated read-only role on the local copy with full visibility of the relevant tables. Supply the original notice time in UTC, down to whole seconds. Use the same notice time for every follow-up. This example uses a synthetic ID and the standard local socket directory. Replace the example values and database name for your local copy.

```bash
psql -XqAt -h /var/run/postgresql -d okiri_local_copy \
  -v video_id='test_Vid-01' -v reported_at='2026-12-12T12:00:00Z' \
  -f backend/tools/video-rights/trace.sql
```

The script runs a repeatable-read, read-only transaction and rolls back. It returns one JSON object. Missing required tables or access, filtered visibility, malformed input, a future notice or a timeout stops the run. A failed run supplies no clearance. The core schema needs the catalogue, caption, source, lesson, event and news tables through 0034. It does not require 0036 or 0073.

- **Time.** `observedAt` is the database clock at query start. Record the copy’s actual capture timestamp separately. `pastDeadline` compares the observation with the 48-hour target. It says nothing about when a change occurred. Keep the case, ID mapping and dated snapshots privately. The ID hash is for correlation and can be matched against known videos.
- **Catalogue.** Treat a candidate, follower-only item or separate official listing as a possible source. A null kids flag on a pool row needs review. The day-27 and day-30 fields describe metadata age. A rejection row can expire and cannot guarantee durable suppression.
- **Copies.** Counts include failed and retired rows, every language and variant, negative transcript cache entries and expired searches. The age counts use fetch time for native and proxy tracks and update time for reverse tracks. They measure retained rows. A source-page count is a count of pages containing the ID. A null embedding, prior, feature, feed-response or training count means the corresponding optional relation was absent.
- **Possible links.** URL or ID matches in original provenance, images, canonical URLs or cached web results are leads. Follow the original ID to check level versions, headline lines, rewrites, judgments and lessons. Validate all leads manually. Text reuse without an ID and orphaned derivatives of a missing original need separate lineage records.
- **References.** Review exact ID references in playback reports, seen history, statistics, event fields, feed responses and training decisions under the applicable retention terms. Never use a content request to erase unrelated learner records. The trace omits raw text, queries, account IDs and install IDs.

## Acceptance within 48 hours

1. Use a permitted test item. Record a case reference, notice time, affected IDs and versions, reviewer, region, build, server revision, settings, baseline snapshot and an unrelated control item. Preserve the mapping before the original disappears.
2. Have the authorized operator rehearse withdrawal in an isolated environment. Check ingest, enrichment, scheduled refresh, translation, re-publication and retries for re-entry. Examine the signed-in transcript proxy separately. In integrated mode its store-mode check alone allows caption requests. The overlay switch alone cannot stop upstream work.
3. Check the feed, follows, search and cache hits, source pages, official items, Watch, exact links, captions, lessons and saved cards as guest and member. Include stale clients, offline reopen, reconnect, a new session and provider outages. Require the control item to remain usable.
4. Repeat the trace on fresh snapshots. Reconcile every retained match. Check provider copies, storage, backups and restore procedures, device caches, exports, generated audio, images, renders and any distributed or marketing copies outside these tables. Record which exceptions are justified and who verified them.
5. Capture the first verified suppression and removal times and recheck after the next processing cycle. Escalate unresolved copies or missing evidence before the deadline. No matching database rows alone can establish a complete withdrawal.

The [quota draft](../../../docs/youtube-quota-application.md) tracks player and permission evidence. The [French regional audit](../french-readiness/README.md) measures wider catalogue eligibility.
