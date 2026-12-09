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

## Isolated verification

```sh
bash backend/tools/target-pack/verify.sh
PG_IMAGE=postgres:17 bash backend/tools/target-pack/verify.sh --postgres
```

The replay uses synthetic French and Esperanto packs and a withdrawal. The Node Edge shim exercises the feed and lesson starter handlers against an isolated copy of the deployment bundle and a fake Supabase client. The optional Docker check uses the actual language migrations and generated registration transaction. The audio files are original CC0 300 ms PCM tones. Playback evidence covers decoding the synthetic fixture. Product content, an actual media feed, live speech providers and on-device app behavior require their own verification. Synthetic exports require the explicit `--allow-synthetic` flag.
