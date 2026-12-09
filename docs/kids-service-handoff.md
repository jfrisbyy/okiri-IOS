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
version. Send `changes.blockedItems` as an array of catalogue IDs to block
those items across the selected child's Home feed, direct open and device pack.
An empty array clears the blocks. Older settings omit the field. A revoked
or replaced grant receives HTTP 403, including during a write or summary
lookup. A `parent_summary` request returns
only that child's household totals. For example,
`{"ok":true,"summary":{"minutesToday":1,"daysActiveThisWeek":1,"wordsProven":2,"phrasesProven":0,"songsLearned":0,"storiesFinished":0}}`.
The settings screen can read the other child's independent snapshot after a
sibling switch.

## Discovery, assignment, and open

All Kids content operations call `evaluateKidsEligibility` with the verified
scope, current policy, age band, and the selected reviewed revision. Discovery
uses the approved Kids catalogue and the class discovery capability. Assignment
also requires the item to be assigned to the authenticated learner in that
class. Send the exact `itemId` and `revision` on open, assignment and asset
requests. The same news item can appear at Home and in Class B while Class A's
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
in the sample below. An authorized empty feed returns HTTP 200 with
`rows: []`. Unresolved authority returns HTTP 403. An unavailable catalogue
returns HTTP 503.

To fetch bytes, send `action: "asset"` with the same authenticated scope,
the item's `itemId`, and its `revision`. The handler reads the private asset
using the catalogue's key and rechecks consent, workspace policy, and current
publication after the read. A valid request returns the media body with its
content type and `Cache-Control: no-store`. An old revision or withdrawn item
receives HTTP 404. The deployed service must provide a private asset reader.

## Catalogue and offline use

The content-only transfer contract is `KidsCatalogueManifest` schema 1.
Each row contains a reviewed title, immutable Kids-local asset key,
attribution, and a revisioned item with rights, rating, and required review
verdicts. The title and asset key are immutable for each `item.id` and
`item.revision` pair. Missing title metadata excludes the row from export.
The feed and open responses return the reviewed row. Device packs carry its
title with the same item and revision. A source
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
  "rows": [{
    "assetRef": "audio/older-story.opus",
    "title": "Older story",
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
origin persistence, private asset storage and production approval remain
integration prerequisites. No production migration is included.

From `backend/supabase/functions`, run the focused checks with Deno 2.9.6:

```sh
deno test --frozen --allow-read tests/kids_*_test.ts
deno check --frozen _shared/kids_service.ts
```

## Independent branch verification

Starting point `fa490c5944e6ff08c8557364df0c9eb9d2aeb485`. Run the commands
above from this receipt's commit. The focused Deno run passed 39 tests, and the full backend CI-compatible
Node runner passed 691 tests. The named handlers below use synthetic
bearer decisions and disposable stores.

| Action and fixture | Expected and observed | Test suite |
| --- | --- | --- |
| Open the reviewed `older-story` as the 11-year-old, request the wrong revision, then present an untitled or 16+ item to Kids Home | Reviewed title and revision returned with 200. Wrong revision, missing metadata and college-only maturity returned 404. College channel selection returned 400 and a mismatched workspace returned 403. A missing catalogue returned 503. | `kids_service_test.ts`, `kids_catalogue_test.ts`, `kids_eligibility_test.ts` |
| Request assigned `same-news` in Classes A and B and request the matching asset | A returned 404. B returned 200 and the selected private fixture bytes. Wrong revision, withdrawn content and revoked grants withheld the bytes. | `kids_service_test.ts` |
| Pause a younger child's open, block `all-rhyme` through a versioned parent edit, then resume | The in-flight request returned 403. The refreshed feed returned 200 with no rows, a new open returned 404, a restored snapshot denied playback, and the sibling's feed and open retained access. | `kids_service_test.ts` |
| Pause the parent authority lookup during a write and summary. Withdraw consent or reissue the grant before releasing it | Both stale requests were denied before store access. A fresh request used the reissued grant and the stored settings stayed unchanged. | `kids_parent_controls_test.ts` |
| Download an approved fixture, interrupt the next activation after staging a withdrawal, restore from the journal and roll back | Download returned 200 before withdrawal. Restored active v1 and safety v2 denied the withdrawn asset and the staged-only asset. Activating v2 allowed the new asset. Restoring rollback to v1 at safety v3 kept the withdrawal in force even though the old bytes still existed. | `kids_restart_test.ts` |
| Replay within and at the earliest expiry and reconnect with an original-scope progress event | Playback stopped at the first grant, policy, pack, asset or 900,000 ms deadline. A fresh snapshot removed withdrawn content. The first original-scope submission recorded once, a duplicate reused that result, and a different scope was denied. | `kids_device_test.ts`, `kids_service_test.ts` |

Hosted checks require the Kids identity, consent, and storage adapters.
Verify real school-approved rights and content using the school mapping,
then exercise native Kids playback and restart once the target is available.
The serialized journal check recreates the handler and catalogue in the
test process. It does not exercise hosted persistence or a native restart.
