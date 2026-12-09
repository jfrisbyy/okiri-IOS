# Kids service handoff

The Kids request handler is `handleKidsRequest` in
`backend/supabase/functions/_shared/kids_service.ts`. It takes authenticated
parent and child authority providers plus a Kids catalogue store. The tests
exercise this entry point with two disposable content stores, synthetic
credentials, and a portable device consumer.

## Parent controls

Send a JSON POST with an authorization bearer token issued by the trusted
authentication provider. A parent read or summary takes the selected household
and child. A write retains the original scope, grant version, and controls
version returned by the read.

```json
{
  "action": "parent_update",
  "scope": {"workspaceId": "synthetic-home", "profileId": "synthetic-six"},
  "edit": {
    "scope": {"workspaceId": "synthetic-home", "profileId": "synthetic-six"},
    "authorityVersion": "grant-1",
    "expectedVersion": 0,
    "changes": {
      "quietHours": {"startMinute": 1200, "endMinute": 420},
      "microphone": true
    }
  }
}
```

A successful update returns `ok`, the incremented `snapshot.version`, its UTC
`effectiveAt`, the complete settings, and the current `authorityVersion`.
A competing update receives HTTP 409 with `version_conflict` and the current
version. A revoked grant receives HTTP 403. A `parent_summary` request returns
only that child's household totals. For example,
`{"ok":true,"summary":{"minutesToday":1,"daysActiveThisWeek":1,"wordsProven":2,"phrasesProven":0,"songsLearned":0,"storiesFinished":0}}`.
The settings screen can read the other child's independent snapshot after a
sibling switch.

## Discovery, assignment, and open

All Kids content operations call `evaluateKidsEligibility` with the verified
scope, current policy, age band, and the selected reviewed revision. Discovery
uses the approved Kids catalogue and the class discovery capability. Assignment
also requires the item to be assigned to the authenticated learner in that
class. The same news item can appear at Home and in Class B while Class A's
news-off policy removes it from discovery and device snapshots. An assignment
or direct open in Class A returns HTTP 404 with `item_unavailable`. Clients
should discard results from superseded profile and workspace requests.

The synthetic six-year-old can play `all-rhyme` and receives
`item_unavailable` for `older-story`. The synthetic eleven-year-old can open
the same story before withdrawal. The eligibility adapter returns
`maturity_ceiling` and `rights_unclear` to trusted callers when applicable.
The HTTP response uses a uniform unavailable outcome for protected items.
For the synthetic older profile, a successful open contains
`{"version":1,"safetyVersion":1,"row":{...}}`. A denied open returns
`{"code":"item_unavailable"}`. The row is the exact approved entry represented
in the sample below.

## Catalogue and offline use

The content-only transfer contract is `KidsCatalogueManifest` schema 1.
Each row contains an immutable Kids-local asset key, attribution, and a
revisioned item with rights, rating, and required review verdicts. A source
withdrawal updates the Kids store's safety state even if activation stops
before switching the active pack. Rollback remains subject to the latest
safety state. The service exposes both the active and safety versions. The
device pack label combines them, for example `1:2` when safety version 2 applies
to active pack 1. Replace the scoped snapshot on each successful refresh.

```json
{
  "schemaVersion": 1,
  "version": 1,
  "publishedAt": 1796731200000,
  "validUntil": 1796734800000,
  "withdrawnAssetRefs": [],
  "withdrawnItemIds": [],
  "blockedRevisions": [],
  "rows": [{
    "assetRef": "audio/older-story.opus",
    "attribution": "Synthetic studio",
    "item": {
      "id": "older-story",
      "revision": "cut-1",
      "language": "fr",
      "kind": "story",
      "level": "A1",
      "maturity": "10+",
      "flags": {},
      "appeal": {"little_kids": 0.25, "kids": 0.25, "tweens": 0.25, "teens": 0.25},
      "source": {"kind": "first_party", "channelId": "synthetic-studio"},
      "rights": {"status": "granted", "expiresAt": 1796734800000, "revision": "cut-1"},
      "review": {
        "status": "approved", "version": "review-1", "revision": "cut-1",
        "language": "passed", "suitability": "passed", "human": "passed"
      },
      "withdrawn": false
    }
  }]
}
```

The portable consumer uses `device_snapshot` for the selected actor, child,
workspace, channel, and language. Refresh on launch, reconnect, profile or
workspace change, policy update, and protected online open. An observed
revocation invalidates that scope immediately. Persist the state atomically
after mutations, stop playback at the consumer's deadline, and send any
permitted progress with its original scope and event ID. A `progress` POST
carries `scope` and the untouched queued `event`. The service verifies both
against the current authority before calling the origin store. Remove the
queue entry after `recorded` or `duplicate`. A changed event with a reused ID
returns HTTP 409 and a different workspace returns HTTP 403.

The provisional maximum offline lease is 900,000 milliseconds from snapshot
issuance, shortened by grant, policy, and pack expiry. Individual assets can
expire sooner. An offline device may replay already admitted content until
that deadline unless it learns of the withdrawal sooner. At expiry the
controller returns `{"allowed":false,"reason":"lease_expired"}` until an
authenticated refresh. Usage follows the
policy's IANA time zone, and playback stops at the next local midnight rather
than crossing into the next day's budget.

## Producer boundaries

- S06 starter lineage supplies stable excerpt IDs and withdrawal records at
  `9319c0b9ca98123aea48543497c881c2633a2f8e`. Its later target-pack
  registry at `0177a0d3aa077dd5a495e9d4e1705a06136d688e` carries versioned
  items, source rights and withdrawal evidence. A separate Kids approval
  must supply Kids distribution rights, age suitability, review verdicts,
  and a Kids-local copy of the approved asset.
- S08 family authorization at `fc2d1a166a35bbfbbfdc666be75d33053341e58b`
  checks the active parent seat and Kids consent. A deployed adapter must
  read the exact child's age band and current, expiring grant generation and
  recheck consent atomically with settings writes and summary reads.
- S10 at `21717586d4b9dab3c3b91c238e4b14707b3c839f` links S08's roster
  lifecycle view to active classrooms and supplies grade, maturity, blocked
  flags, news controls, and assignment logic. The pinned S08 roster RPC
  excludes under-13 students. A Kids deployment still needs an authoritative
  school child profile and consent mapping, the full class and district
  media policy, and verified assignment membership.
- S12 can call the same gate for Kids discovery and protected opens. The Kids
  handler does not use personal search providers.

The branch includes a request handler, storage ports and disposable store
adapters. The pinned iOS project has no native Kids target. Deployed identity,
origin persistence, protected asset delivery and production approval remain
integration prerequisites. No production migration is included.

From `backend/supabase/functions`, run the focused checks with Deno 2.9.6:

```sh
deno test --frozen --allow-read tests/kids_*_test.ts
deno check --frozen _shared/kids_service.ts
```
