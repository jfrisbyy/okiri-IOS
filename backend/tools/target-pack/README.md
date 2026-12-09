# Target packs

A target pack is a directory containing `manifest.json` and the local asset files it names. One active revision serves a canonical target code at a time. Code and variety identify the configured target. Item, cue, sense, concept, probe and prompt IDs are stable within that target. Provider identifiers remain explicit in source origins and speaking routes.

## Stage and activate

Run from the repository root with Python 3.10 or later.

```sh
tool=backend/tools/target-pack/import_pack.py
python3 -B "$tool" dry-run /path/to/pack
python3 -B "$tool" stage /path/to/packs.sqlite /path/to/pack
python3 -B "$tool" activate /path/to/packs.sqlite LANGUAGE CONTENT_VERSION
python3 -B "$tool" export /path/to/packs.sqlite /path/to/active_target_packs.json
python3 -B "$tool" registration-sql /path/to/packs.sqlite /path/to/registration.sql
python3 -B "$tool" admission-profile /path/to/packs.sqlite LANGUAGE /path/to/target-profile.json
```

Dry-run checks the manifest, local joins, review claims and asset SHA-256 bytes without creating a store. Stage copies verified bytes and the immutable manifest into SQLite in one transaction. Activate changes one target's active pointer in a separate transaction. Repeating the same stage and activate commands returns `already_staged` and `already_active`. A different manifest at the same language and content version returns `VERSION_CONFLICT`. Errors go to stderr with a stable `code`, JSONPath `path` and human-readable `message`.

Increment the pack's `contentVersion` for a new snapshot. Increment an item's `revision` when editing that item or recording a withdrawal. Carry forward every previously active item ID. To withdraw an item, keep its source identity, set `readiness` and review status to `withdrawn`, record the withdrawal evidence, remove its assets and cues and drop applicable target refs. For source takedowns, set source rights to `withdrawn` and withdraw its playable items. Activation history preserves both revocations. The command `rollback STORE LANGUAGE CONTENT_VERSION` restores a previously active older version when a restore keeps all recorded item and source revocations effective.

The command `asset STORE SHA256 OUTPUT` exports bytes for a checksum present in an active manifest. The SQLite store retains historical blobs and manifests for audit access.

## Publish and consume

Apply `registration.sql` with `psql -v ON_ERROR_STOP=1 -f /path/to/registration.sql` against the intended database after migrations 0007 and 0010. The generated transaction upserts language metadata. The existing lexicon loader owns the database's `lexicon_version`. Set the pack's `target.registration.lexiconVersion` to the loaded version in the pack that you intend to publish. The database's `feed_ready` retains its existing rollout lifecycle.

Place the reviewed export at `backend/supabase/functions/_shared/active_target_packs.json` in the deployment source and bundle and deploy the affected Edge Functions. SQLite activation and JSON export are local operations. Existing deployments keep using their bundled snapshot until redeployed. Schedule the SQL registration and bundle from the same staged snapshot. The checked-in registry starts empty to preserve the built-in French setup.

- Feed requests and jobs use the pack's feed declaration and its configured language and variety through `CONFIG.languages`. The pack registers a target and enables its request path. A live feed still needs eligible rows and the existing feed readiness checks.
- The lesson starter accepts a registered pack target and takes its reviewed `conceptIds` by default. A caller who provides a subset supplies matching concept IDs and CEFR levels. The existing generation and review workflow runs after plan validation.
- The Foundation projection accepts optional `concepts[].teaching` with a `rule`, `examples`, `contrast`, and `commonMistake`. Each worked example uses the existing Foundation keys `fr` for target text and `en` for its translation, with optional `note` and `reviewedReading`. A reviewed reading inherits the concept's approval and binds to the pack target, the enclosing concept ID, and the exact example text, including its Unicode representation.
- Placement, speaking and other clients consume the same JSON export. Scope all ID lookups to one pack's `target.code` and `target.variety`. Start with `target.refs` and find the rows in the named arrays. Read the probe target and optional question from its linked prompt, then read its answer and options from the probe.
- The admission profile uses the iOS `TargetLanguageProfile` wire format. The active export also includes these records under `targetProfiles`. Feed registration exposes its matching profile to the backend. Its config version incorporates the target configuration hash. Its pack version is the active content version. The pack can supply optional `target.admission` with an `analyzerID`, declared engine `capabilities`, and measured `surfaces`. Each supplied surface records its `status`, user-facing `reason`, and review or verification `evidence`. Omitted observations stay unverified. Admission, release selection, and learner authority are separate decisions made by their consumers.
- A media consumer can join each playable item to its source origin, optional series ID, source rights, review, topic handles, and asset IDs. Withdrawal revisions expose the source and item IDs, revision and review evidence for downstream suppression. This tooling validates staged metadata and checksums. Production media readiness also requires the relevant decoder, alignment and language review.
- Rights and editorial review belong to this package. Kids eligibility is a separate downstream decision. Preserve the withdrawal revision and IDs when forwarding them to media and Kids consumers.

The schema-1 example is in [fixtures/eo-v1/manifest.json](fixtures/eo-v1/manifest.json). Its `assets` table binds a media type and relative file path to a SHA-256 digest. Its source records bind origin provider and ID to rights evidence. Playable items bind review evidence and assets to an item revision. Nested references join media to cues, senses and concepts, probes to prompts and concepts and speaking routes to prompts. Starter, placement, speaking and feed capability declarations carry the referenced data each path uses.

### Current placement eligibility

Capture `{ target, variety, contentVersion }` from the installed Foundation file when a quiz opens. At grading, call `packedPlacementDecision` against the latest authoritative registry before writing learner credit. Its version-1 response carries the exact pack reference and an eligibility decision. A denial reports `invalid_pack_ref`, `inactive_target`, `variety_mismatch`, `revision_mismatch`, `synthetic_pack`, or `placement_unavailable`.

The exact active revision must carry a placement declaration, probe and concept references, and ready placement evidence. Older schema-1 exports still serve feed and starter consumers. Placement stays unavailable when the required evidence is absent. Synthetic packs fail the production decision even if a fixture declares readiness. The isolated quiz replay supplies simulated authority in its own process.

Use the current activated export at the grading boundary. An installed copy identifies the historical content and may survive a withdrawal. Refresh the deployed registry on activation and withdrawal, and withhold pack grading whenever the current activation is unavailable. The decision qualifies the pack only. The grading consumer still checks the learner's authority and quiz identity.

### Current starter media

An optional `items[].media` bundles the reviewed item `evidence` and its revisioned `cues`. The importer binds the evidence to the same item and revision, canonical source and edition, exact asset SHA-256 and window, and top-level cue IDs and timing. Cue annotations use half-open UTF-16 bounds, reference a sense on the cue, and can reference reviewed examples of that sense's concept. Increment the item revision when changing any media evidence.

List `caption_overlay`, `annotation`, and `return` separately when the editor approves them. Each audience must have an explicit `audienceGrants` entry with a UTC epoch-millisecond expiry or `null` for a grant without an expiry. Supply source and item rights evidence, creator and publisher credits, review, playback verification and regional limits. An overlay-only caption carries no annotation or return affordance. A return locator carries the exact asset, window and cue identity without caption text.

Use `readActiveStarterMediaExcerpt` at the server-side read boundary with a verified audience. It checks the saved reference against the activated, reviewed registry and uses the server clock before returning any permitted use. A legacy item without media evidence, a synthetic artifact, a changed edition, an expired grant, or a withdrawal yields no excerpt. Recapture the locator when an approved edition changes.

## Isolated verification

```sh
bash backend/tools/target-pack/verify.sh
PG_IMAGE=postgres:17 bash backend/tools/target-pack/verify.sh --postgres
node --experimental-strip-types --no-warnings backend/tools/target-pack/verify-media.mjs
```

The replay uses synthetic French and Esperanto packs and a withdrawal. The Node Edge shim exercises the feed and lesson starter handlers against an isolated copy of the deployment bundle and a fake Supabase client. The optional Docker check uses the actual language migrations and generated registration transaction. The audio files are original CC0 300 ms PCM tones. Playback evidence covers decoding the synthetic fixture. Product content, an actual media feed, live speech providers and on-device app behavior require their own verification. Synthetic exports require the explicit `--allow-synthetic` flag.

## Independent S06 verification

The starting revision was `eab8d8c4bdc68c45e634d173a66e4fd24246bae9`. The checks below ran on Linux with Node 24.22.3, Python 3.12.14, and disposable Postgres 17. Deno 2.3.7 checked the touched Edge entry points with the frozen lockfile and ran nine focused media and starter cases. The existing Node CI suite passed 661 cases.

| Action and input | Expected and observed result | Replay |
| --- | --- | --- |
| Project synthetic Esperanto v1 into Foundation and open a test-side quiz. Activate v2 with placement disabled, then activate the withdrawal. | The installed quiz keeps `eo/standard/1`. The current authority refuses that revision in v2 and after withdrawal. It also refuses a new v2 quiz, a wrong variety, unmeasured legacy placement, and actual synthetic artifacts. The simulated v1 authority accepts exactly one positive-control grade. Stale and disabled requests write zero credit. | `verify.sh` runs `placement_replay.mjs` against actual CLI exports. Grading is an in-process test caller. |
| Contact the existing feed, starter, lesson track and pack-get handlers before activation, with active v1, and after withdrawal. | All four return 400, 200, then 400. The active lesson lookup stays scoped to its target and concept. French fallback and legacy Originals behavior remain available. | `verify.sh` calls the actual handlers with test Supabase ports. |
| Stage a broken reference, wrong checksum, unsupported schema, missing review or invalid worked-example annotation. Restore the original inputs and repeat stage and activate. | The CLI returns the named field path for each invalid case. Corrected input stages and activates. Both exact repeats report that the operation already happened. Ordinary rollback returns to v1. Withdrawal prevents rollback to the playable revision. | `verify.sh` uses a temporary SQLite database. |
| Interrupt activation of v2 after writing the pointer and history in the open transaction. Export the earlier Foundation pack and compare IDs. | The injected process exits with status 91. Reopening SQLite preserves both v1 pointers and leaves no v2 activation history. The Foundation CLI preserves `eo/standard/1`, `greetings`, `greet-probe` and `greetings-word-1`. | `verify.sh` uses a disposable fault-injected importer copy and the real Foundation CLI. |
| Apply the generated SQL twice to a clean Postgres database. | The language row is registered once. `feed_ready` stays false and `lexicon_version` remains unset until their own inputs are available. | `PG_IMAGE=docker.io/library/postgres:17 bash backend/tools/target-pack/verify.sh --postgres`. |
| Project `greet-cue` and `second-cue` on synthetic item `greet-item` through captions and the starter transform. Stage and export v1 with display permission and v2 with independent annotation and return permissions. Activate v3 withdrawal. | V1 stays display-only. On v2, both v1 locators are stale, and separate affordances work for the current exact revision until the audience expiry boundary. At expiry or after withdrawal both excerpts are withheld. Withdrawal also refuses asset export and rollback. Actual synthetic and missing-provenance exports fail the active media read. | `verify-media.mjs` uses the actual active reader with isolated, simulated review authority and calls the real SQLite CLI. |

## Editorial intake for a real second pack

The editor supplies the canonical target, variety, locale and direction, a new immutable content version, and the approved concept, probe and prompt IDs. Provide the exact cue text and reviewed answers, alternatives and examples. Use the same concept and example IDs in the cue associations and Foundation teaching. Attach reviewer identity and a durable decision reference. For a placement-ready claim, supply the qualified probe set and the version-specific placement observation.

For media, supply the canonical source and edition, exact asset file and SHA-256, cue and time range, attribution, permitted audiences and each permitted use. Record the review and rights evidence and the validity of the grant. Keep unspecified uses withheld. Withdraw the item or source revision through a new active pack without reusing its retired evidence.

The isolated replay launches the four service handlers and the test placement caller. It leaves real pack delivery and iOS curriculum selection gated. The editorial owner supplies the reviewed second pack and cleared item. After the product receives those inputs, verify that the exact approved cue opens through the native player and that placement, the first lesson, relaunch and withdrawal use the selected pack revision. Run those as candidate-device checks.
