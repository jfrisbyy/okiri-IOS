# Audit: codex-school-0912 (9 Dec 2026)

Branches: `origin/codex/okiri-20261209/{native-ui, school-services, live-class-projector, classroom-social}`.
Base: `origin/main` = a3355e0. Read-only pass. Four reviewer subagents worked in parallel in separate worktrees, and I spot-checked their key claims myself. I used the Supabase MCP for one SELECT only.

## 1. Summary

The four branches form **one stack, not four independent features**:
- school-services is s10 plus a squash of s08 and s11.
- native-ui is a squash of s01, s03, s04, s06, s07, s08, s10 and s12, plus native Home work.
- live-class-projector and classroom-social both fork from native-ui's 9th commit and each merge school-services separately.

They should be integrated as one stack: school-services first, then native-ui, then live-class-projector and classroom-social. **Merging them retires most of the 8 Dec s-branches.**

Test evidence:
- The backend and SQL security design is careful throughout: RLS on every table, actor taken from `auth.uid()`, MFA (aal2) for staff, hashed tokens, and in-code auth on every `verify_jwt=false` function.
- Backend unit tests pass on every branch (711–763 tests, 0 failures).
- The Linux Swift harness passes or shows only load-induced timing flakes.

**No branch is merge-ready.** Common problems:
- **Migration numbers collide.** There are two different `0058_*` files. 0056–0068 fall outside the reserved Wave 9 block.
- **Tuning constants are hard-coded everywhere** instead of living in `Tuning.swift` / `config.ts`.
- **None of the new SwiftUI views has been compiled with the school flag on**, and none has run on a device.
- **Much of the school backend is inert by design.** The age-scope view is empty, so join codes can never enroll anyone. No moderation scanner is wired, so every post or message is held. Class creation and assignments have no deployed endpoint.

The most dangerous single commit is **classroom-social 7465b98**. It turns `OKIRI_SCHOOL_WORKSPACES` on in the **Release** build of the only app target. Every consumer user would see a "Verify staff access" menu and failing classroom lookups, with no remote off switch.

The owner also needs to decide where the data of 13–17-year-olds in classrooms lives: the main backend (as the branches do) or the Kids backend (as launch-handoff §3 says).

Production (Supabase `ubclvjqvddglcsvgxlaz`) has 38 migration rows, the latest version 20261208235339, and **no school, class, roster or live tables**. None of this stack is deployed.

## 2. Items

### Lineage (verified with `merge-base --is-ancestor` and `rev-list`)

```
main a3355e0
 ├─ s10 37d68d2 (39 commits, based 2 behind main)
 │   └─ school-services 10a952a  (+f97b8dc squash of s08@d6a8a6e + s11@ba06138, +10a952a docs)  2 behind main
 └─ native-ui first 9 commits … 76ed969   (d320553 = s01 copy; a7a8eeb = 238-file squash of s03/s04/s06/s07/s08/s10/s12)
     ├─ native-ui tip 49922b2 (+6 commits)
     ├─ e73ed1e merge(school-services) → live-class-projector 5e7d910 (+19 unique)
     └─ 53903a3 merge(school-services) → classroom-social 69e0528 (+7 unique)
```

- **live-class-projector and classroom-social share 377 changed files.** Both resolved the same merge, and resolved it differently:
  - e73ed1e keeps `0058_native_classroom_directory.sql`. 53903a3 renames the same file, byte-identical, to `0059_`.
  - e73ed1e left a duplicate `[functions.classroom-progress]` table in `config.toml`, which is invalid TOML. 922649b fixed it later.
- **Files changed on native-ui that the other Codex branches also change:**

| Branch | Shared files |
|---|---|
| s04 | 70 |
| learning-loop | 45 |
| content-intake | 38 |
| voice-provider | 56 |
| s06 | 38 |
| s03 | 37 |
| s12 | 37 |
| script-language-runtime | 32 |

  Many of these files are byte-identical to the s-branch tips. 179 of a7a8eeb's 238 files are byte-identical to s03, s04, s06, s07, s08, s10 or s12.

### Branch verdicts

| Item | Status | Evidence | Conflicts / dependencies |
|---|---|---|---|
| **native-ui** (15 commits, 276 files) | needs-work | **Swift harness:** 1793 tests, 7 timing failures (SmartSearch, SpeakJournal, SpeakHintScheduler). Re-run alone, those suites passed 26/26: load flakes, though the waits are fragile (`SmartSearchTests.swift:556`, 100×5 ms).<br>**Backend:** node shim 711/0 (main 652/0).<br>**Lints:** import, foundation, language and privacy all clean.<br>**`sync_feed_fixtures.py --check` fails (new):** `discovery_matrix_v1`, `source-text-span-v1` and `typed_catalogue_v1` exist only in iOS.<br>**`swiftc -parse`:** all 124 changed Swift files parse.<br>**GitHub CI:** "Native UI candidate" is green on macos-26 (subset). "iOS simulator checks" last ran at ccaf158 and **failed**; not rerun at the tip.<br>**Closure ternaries:** `DeckView.swift:964` (confirmed), `ContentScreens.swift:1245`, `WatchPlayerView.swift:1435`.<br>**`import SwiftUI` in engine:** `Services/TalkCallAudio.swift:3`. | Contains all of s01: d320553 is byte-identical on 23/24 files, with one trivial conflict in `AppStore.swift` ~2456.<br>Also contains migrations 0036 and 0048–0051 (byte-identical to s08/s10/s12) and `0058_native_classroom_directory` (number clash). |
| ↳ a7a8eeb "Integrate the native Home feed…" | needs-work | 30,204 lines, no message body, and it did not compile on its own: ccaf158 and 44689e9 are its build fixes. | Squash of 7 s-branches. Do not also merge those branches' versions of the same files. |
| ↳ c659ec5, cd8f377, 76ed969, f4818c6 | evidence/CI only | Diagnostics, UI-test and workflow changes; no product code.<br>`native-ui-candidate.yml` triggers only on pushes to this branch name, so it is dead after a merge. | — |
| **school-services** (s10 + 2) | needs-work | **Swift harness:** 1622 tests passed. The new Swift is behind the flag and was not compiled.<br>**Backend:** node shim 713/0.<br>**Deno 2.5.6:** `deno check` on the 7 new entry points passed. `deno test` hit 3 TS errors in files the branch doesn't touch (`tests/apple_auth_test.ts:76`, `tests/support/fixtures.ts:37`), probably already on main; not confirmed.<br>**pg-checks (postgres:17):** classroom, join, gradebook, progress and activity all passed.<br>**Lints:** clean. | Foundation of the classroom stack.<br>**s10 alone is broken**: its 0049, 0051, 0056 and 0057 need 0048 and 0050, which it lacks. |
| ↳ f97b8dc "Bind classroom joins…" | needs-work | 66 files, ~12.1k lines: actually a squash of s08 and s11 (orgs, roster, media, export, moderation, five functions). | Overlaps s08 and s11 completely. |
| ↳ 10a952a | doc only | README "Record school services replay…". It admits the age provider, scanner and hosted smoke test were never verified. | — |
| ↳ class media (students' photos and video) | reject as built | `_shared/class_media.ts`, `class-media/authorization.ts:75-90` let 13–17-year-olds upload photo and video when the teacher allows it.<br>Dashboards spec §3.1: "no student photos"; files and video "not offered to anyone".<br>classroom-social later limits it to adult higher-ed classes (`class-discussion/policy.ts:17-21`). | Fix in school-services so the base itself is clean. |
| ↳ join codes / enrollment | stub (inert) | `school.personal_age_scope` is an empty view (`0050:350-366`, confirmed), so `enroll_classroom_join_student` (0058) always returns null.<br>`class_record_rollups_ready()` returns false, so student record reads raise. | Needs an age-provider adapter and the owner's decision on where minors' data lives. |
| ↳ class create / assignments / focus | stub | The `_shared/classroom_service.ts`, `classroom_management.ts`, `classroom_assignment_store.ts` and `classroom_steering_store.ts` libraries are imported only by `backend/tools`. No deployed endpoint uses them. | — |
| ↳ account deletion coverage | broken | Not swept when a student account is deleted:<br>- `classroom_activity_ledger.student_id` (0051:31, no FK)<br>- `classroom_assignments.target_id`<br>- `classroom_focus_plans.target_id`<br>- gradebook snapshots<br>The `user_data_registry_test.ts` regex doesn't match `student_id` or `target_id`, and its exemptions were widened. | Spec §5.6. Store-compliance (account deletion). |
| ↳ retention crons | missing | No `cron.schedule` for `clear_expired_classroom_gradebooks`, `purge_class_export_audit`, media disposal or moderation retention. `CLASS_MODERATION_CRON_SECRET` has no caller. | — |
| ↳ `ios/Okiri/State/WorkspaceNavigation.swift` | broken (dead) | Behind `#if OKIRI_SCHOOL_WORKSPACES`. It uses WorkspaceContext, WorkspaceGrant and WorkspaceOrigin, which exist only in s08's 91f5354, not an ancestor. | Breaks the build once the flag is on, unless a later branch supplies the types. Classroom-social turns the flag on, and the Linux harness doesn't define it, so this is unverified there. |
| **live-class-projector** (19 unique commits after e73ed1e, 35 files, +5952) | needs-work | **Backend:** node shim 763/0, including 5 `live_class_http_test`.<br>**Teacher web:** `node --test web/teacher/test.mjs` 3/3. **Public site:** `web/test.mjs` 7/7.<br>**Swift harness:** 1799 tests, 7 timing failures (same suites as native-ui, under 4× parallel load). LiveClassClientTests 7/7.<br>**Lints:** clean. **`sync_feed_fixtures`:** fails (inherited from native-ui). | Needs school-services, the reconciled 0058/0059 numbering and native-ui.<br>`AppHomeView.swift` conflicts with classroom-social (menu actions, feed overlay ~l.171). |
| ↳ 0061_live_class + `live-class` function | partial | **Built and solid:**<br>- 9 `school.live_class_*` tables reached only through the definer RPC `live_class_request`<br>- teacher aal2, projector pairing-token hash, server-authoritative timing with 1.5 s grace<br>- per-device shuffle (`LiveClassRoomModel.swift:222`)<br>- under-13 board limits, poll counts hidden below 2 voters, erase at reveal, 30-day prune with pg_cron, deletion registry updated<br>**Deviations from §1.6:**<br>- Transport is an SSE stream fed by **polling the database every 1 s** (~40 queries/s for a 40-student class) instead of Realtime broadcast/presence.<br>- No presence count on the host screen.<br>- Teams are two hashed colours, not teacher-set.<br>- A student sees their own last-place rank, against TD-D7's "never a bottom rank".<br>- No picture or audio questions for under-13s.<br>- No `projector_poll_answer` event. | — |
| ↳ `web/teacher/*` | partial | Loopback-only Node server with strict CSP. `okiri.app/teacher` isn't served and the public build excludes it, so there is no deploy path. | Web / store-compliance areas. |
| ↳ iOS `LiveClassEntry.swift`, `LiveClassRoom.swift` | unverified | Never compiled by Xcode (`docs/live-class-verification.md` admits it). No device, multi-device or VoiceOver run, and no Kids route. | — |
| ↳ 5e7d910, e10fca9, bc85d53, 83a2683, 579525a, 188fdfd | evidence/harness only | Docs and test harness. e10fca9 registers `live-class/index.ts` in `deno.json` before the file exists, so the history doesn't bisect cleanly. | — |
| **classroom-social** (7 unique commits after 53903a3) | needs-work | **Backend:** node shim 759/0. No unit test for `class-social`.<br>**Swift harness:** 1794 tests, 6 timing failures (same flaky suites). ClassroomSocialTests (2) and FeedClassroomTests pass.<br>**`foundation_lint` fails on 4 new files:** NativeClassroomComposer, NativeClassroomReview, NativeClassroomSocialActions, StaffVerification.<br>**`sync_feed_fixtures`:** fails (inherited). | Same base as live-class-projector. 0059 vs 0058 clash. |
| ↳ 7465b98 "Enable the verified classroom workspace entry in app builds" | reject | Adds `OKIRI_SCHOOL_WORKSPACES` to all 4 build configurations, **Release included** (confirmed in `project.pbxproj`). Every consumer user gets:<br>- 2 directory calls on each Home load, which fail against prod<br>- a "Retry classroom lookup" message<br>- a "Verify staff access" menu item that dead-ends | Revert, or move the flag to a separate school/internal configuration. |
| ↳ 8948cec `class-social` function + 0060/0062/0066/0068 | partial | **Built:** teacher↔student threads with quiet hours 07:00–21:00, polls, sends to a "Sent to you" shelf, parent copies, report/incident handling, purge on term end. Social is gated to adult grades by `school_adult_classroom_social_allowed` (0066).<br>**Problems:**<br>- `class-social/index.ts` calls `createSocialEndpoint()` with **no scanner** (confirmed), so every message is held.<br>- **No approve action for held messages**: staff can only remove them. The feature can't work once deployed.<br>- §3.7 marks messages as v1.1, so this is ahead of MVP scope. | — |
| ↳ 3de708c native classroom feed / composer / MFA sheet (~2.4k lines) | needs-work | Never compiled with the flag; the harness can't see views.<br>**iOS video upload always fails:** `NativeClassroomComposer.swift:221-226` sends no `captions`, and `_shared/class_media.ts:260` requires them.<br>The "Your teacher can see everything here" banner is missing.<br>Constants are hard-coded (`NativeClassroomComposer.swift:36,41`, `NativeClassroomMedia.swift:40,65,234`, `NativeClassroomReview.swift:11,145`, …). | — |
| ↳ 123ee30, 69e0528 `web/classroom-staff/` | partial | Deno staff web app with CSP and MFA. The caption "fix" sends one cue spanning the whole clip (`app.js`), which isn't real timed captions. | No deploy path, as with `web/teacher`. |

### Migration ledger (all 26 Codex branches scanned)

| No. | File | On branches | Problem |
|---|---|---|---|
| 0036 | source_catalogue_paging | s12, native-ui, lcp, cs | Byte-identical everywhere. Takes the Wave 6 slot (0036–0039). |
| 0048 / 0050 | school_organizations / school_roster | s08, ss, nui, lcp, cs | Identical everywhere. OK (Wave 9). |
| 0049 / 0051 | classrooms / assignments_activity | s10, ss, nui, lcp, cs | Identical everywhere. OK (Wave 9). |
| 0052 | class_discussion | s11, ss, lcp, cs | Identical. OK. |
| 0056, 0057 | join_codes, gradebook_delegation | s10, ss, lcp, cs | 0056 is Wave 10's slot; 0057 is Okiri HQ's. |
| **0058** | **classroom_join_enrollment *and* native_classroom_directory** | ss/lcp/cs and nui/lcp | **Two files share the number.** cs renames the second to 0059. |
| 0059–0068 | native dir, discussion_controls, live_class (0061), class_social, staff_dir (0066), media_review (0068) | cs, lcp | Outside every reserved range. Gaps at 0063–0065 and 0067. |

Production is at 0035, so nothing collides with production yet. But applying 0048+ before Waves 6–8 (0036–0047) are written makes the ledger order differ from the numbers.

## 3. Launch blockers (most severe first)

1. **classroom-social 7465b98 ships the school flag in Release.** If any part of the classroom stack merges as is, every consumer build exposes broken staff and classroom UI, with no kill switch. This blocks App Review for the 18+ app.
2. **No owner decision on where 13–17 classroom data lives.** The branches put minors' posts, media and activity in the main backend. Launch-handoff §3 and the Kids spec put under-18 classrooms in Okiri Kids on a separate backend. Every school merge depends on this.
3. **Account deletion misses school data:** the activity ledger, assignment and focus `target_id`, and gradebook snapshots. This breaks App Store account-deletion compliance and spec §5.6 if school tables ship.
4. **Student photo and video uploads exist in school-services**, against dashboards §3.1. This is a UGC and minors risk for App Review.
5. **Migration numbering collision (two 0058 files) and out-of-range numbers.** This must be fixed before any deploy, or the hosted ledger diverges.
6. **The school stack is inert even if deployed:**
   - the empty age-scope view means joins fail;
   - no scanner is wired, so everything is held;
   - there is no approve path for held messages;
   - there are no class-create or assignment endpoints;
   - there is no deploy path for `web/teacher` or `web/classroom-staff`.
   The teacher dashboard is not launch-ready from these branches.
7. **None of the new SwiftUI has been compiled with the school flag on, or run on a device.** The full "iOS simulator checks" workflow failed at ccaf158 and wasn't rerun.
8. **`sync_feed_fixtures.py --check` fails** on all three native-ui-based branches. This is a CI gate.

## 4. Owner decisions

1. **Where classroom data for 13–17-year-olds lives:** the main-backend `school` schema (as built; the schools spec allows it for 13+) or the Kids backend (launch-handoff §3, Kids spec).
2. **Is any school or teacher feature in the 18 Dec submission?**
   - Recommendation: no school UI in the consumer build. Merge the backend dark, behind the flag, in a non-Release configuration, and ship teachers later through the web.
   - Alternatively, scope it to adult or college classes only, which classroom-social's adult gate already supports.
3. **Live class transport:** accept the 1 s database-polling SSE (with a load budget) or require Supabase Realtime broadcast/presence as in §1.6.
4. **Spec deviations to accept or reject:**
   - teacher↔student messages built ahead of v1.1;
   - a student's own last-place rank shown;
   - hashed two-colour teams;
   - age bands `under_13/13_17/18_plus` instead of the spec's 4–6/7–9/10–12/13–17.
5. **Which moderation scanner and age provider** to wire. Without them, posts, messages and joins stay held or fail.
6. **Migration numbering policy:** amend the reserved blocks in launch-handoff §7, or renumber the classroom stack into 0048–0052 plus new reservations.
7. **Hosting for `web/teacher` and `web/classroom-staff`** (okiri.app/teacher).

## 5. Recommended work

| # | Title | Detail | Hours | Depends on | Files / dirs |
|---|---|---|---|---|---|
| 1 | Set the integration order and retire the s-branches | Integrate the stack as school-services → native-ui → live-class-projector → classroom-social on one integration branch. Treat s01, s08, s10 and s11 as **superseded** (fully contained), and s03, s04, s06, s07 and s12 as **mostly superseded**: merge only their non-overlapping remainder, diffed against native-ui. Coordinate with the merge-map session. | 4–6 | merge-map report | whole tree |
| 2 | Revert the Release flag | Revert 7465b98 or move `OKIRI_SCHOOL_WORKSPACES` to a dedicated school/internal configuration. Show "Verify staff access" only to users holding a staff grant. | 1 | decision 2 | `ios/Okiri.xcodeproj/project.pbxproj`, `ios/Okiri/Views/AppHomeView.swift` |
| 3 | Reconcile the migration ledger | One numbering for 0056–0068. Remove the duplicate 0058. Make the directory migration a single file in both live-class-projector and classroom-social. Update the handoff reservations. | 1–2 | decision 6 | `backend/migrations/`, `docs/launch-handoff.md` |
| 4 | Close the deletion gaps | Sweep or cascade `classroom_activity_ledger.student_id`, assignment and focus `target_id`, and gradebook snapshots. Extend the registry regex to `student_id` and `target_id`, and remove the blanket exemptions. | 3–4 | 3 | `backend/migrations/00xx_*`, `functions/tests/user_data_registry_test.ts`, `delete-account/` |
| 5 | Remove student photo and video uploads below adult classes | Keep teacher-only images as §3.1 says. Drop or gate the student media paths. | 2–3 | — | `_shared/class_media.ts`, `class-media/authorization.ts`, `class-discussion/policy.ts` |
| 6 | Schedule the retention crons | `cron.schedule` for gradebook expiry, export-audit purge, media disposal, moderation retention, `purge_class_social`, and the caller of `CLASS_MODERATION_CRON_SECRET`. | 2 | 3 | new migration |
| 7 | Move constants into Tuning and config | Move all hard-coded limits and timeouts:<br>- native-ui: SpeakHintScheduler, SpeakArchiveRecap, SpeakAnalysisClient, SpeakJournalRecognitionAdapter, `FeedView.swift:376`; backend `school_scope_api.ts`, `typed_search.ts`, `speak_contract.ts`<br>- school-services: class_media, classroom_activity, assignment_store, discussion, http, export/media runtime<br>- live-class: `handler.ts`, `LiveClassRoomModel`, `LiveClassClient`<br>- classroom-social: Native* views and `ClassroomSocialClient` | 3–4 | 1 | `ios/Okiri/**/Tuning.swift`, `backend/supabase/functions/_shared/config.ts` |
| 8 | Fix the rule and lint violations | - The 3 closure ternaries (`DeckView.swift:964`, `ContentScreens.swift:1245`, `WatchPlayerView.swift:1435`).<br>- Drop `import SwiftUI` from `TalkCallAudio.swift`.<br>- Add `import Foundation` to the 4 classroom-social files flagged by `foundation_lint`.<br>- Fix the misplaced doc comment at `FeedView.swift:77`. | 1–2 | 1 | `ios/Okiri/Views/*`, `ios/Okiri/Services/TalkCallAudio.swift` |
| 9 | Sync the feed fixtures | Add `discovery_matrix_v1`, `source-text-span-v1` and `typed_catalogue_v1` to the backend copy and MANIFESTs, or move them out of the synced folder. | 0.5 | — | `ios/OkiriTests/Fixtures/`, backend fixtures |
| 10 | Harden the flaky waits | Use deadline-based waits (~5 s) in SmartSearchTests, SpeakJournalTests and SpeakHintSchedulerTests. | 1 | — | `ios/OkiriTests/` |
| 11 | Resolve WorkspaceNavigation | Bring in s08's WorkspaceContext, WorkspaceGrant and WorkspaceOrigin (91f5354) or delete `WorkspaceNavigation.swift` and its tests. Add `-D OKIRI_SCHOOL_WORKSPACES` as a second harness run so flagged code gets compiled. | 2–3 | 1 | `ios/Okiri/State/`, `ios/tools/linuxbuild/` |
| 12 | Wire moderation for real | Plug the first-party scanner and safeguard into `class-social/index.ts` and `class-discussion`. Add a staff approve action for held messages. Add `class-social` unit tests. | 4–6 | decision 5 | `functions/class-social/`, `_shared/class_moderation_scan.ts` |
| 13 | Fix iOS video captions | Add a timed-caption editor to `NativeClassroomComposer` that sends `captions` on reserve. Make the web send real cues. Add the teacher-visibility banner. | 2–3 | 5 | `ios/Okiri/Views/NativeClassroom*.swift`, `web/classroom-staff/app.js` |
| 14 | Live class: address the spec gaps | Either move to Realtime broadcast/presence or document the polling budget. Add a joined/answered count on the host. Hide a last-place own rank. Add teacher-set teams or record the deviation. Merge `AppHomeView.swift` with classroom-social. | 6–9 | decision 3 | `functions/live-class/`, `0061_live_class.sql`, `ios/Okiri/Views/LiveClass*.swift`, `web/teacher/` |
| 15 | Wire the inert school endpoints | Deploy endpoints for class create, assignments and focus (or cut those libraries). Write an age-scope adapter. Document what stays dark. | 4–6 | decisions 1 and 5 | `functions/_shared/classroom_*.ts`, new function(s), 0050 adapter |
| 16 | Deploy path for teacher web | Serve `web/teacher` and `web/classroom-staff` behind okiri.app/teacher. | 2–3 | decision 7 | `web/` |
| 17 | Mac compile and device acceptance | Full simulator CI run at the integration tip with the flag on. Run the device, multi-device and VoiceOver list from `docs/live-class-verification.md`. | 2 agent hours + human/Mac | 1, 2, 11 | CI workflows. Also retarget `native-ui-candidate.yml` to main. |

**What can run in parallel:**
- Items 2, 3, 5, 9 and 10 are independent and can start at once.
- 4 and 6 follow 3.
- 7, 8 and 11 follow 1.
- 12–16 depend on owner decisions.

Four integrators can work in parallel after item 1 lands: backend privacy (4–6), iOS hygiene (7–11), social (12–13) and live class (14).

**Total:** about 40–55 AI-agent hours, plus a human or Mac pass. If the owner keeps school features out of the 18 Dec submission (recommended), the **critical path for launch is only items 1, 2, 3, 8, 9 and 10, about 9–13 hours**. Everything else can merge dark behind the non-Release flag.

## Not verified

- No Xcode or simulator build at any tip; the native-ui candidate CI was green on a subset only.
- None of the views were compiled with `OKIRI_SCHOOL_WORKSPACES` on.
- The GoTrue, PostgREST and Chromium journey scripts (signed-in, class-social, live-class replay) were not run.
- `deno test` type errors were not compared against main.
- Swift timing failures were re-run in isolation only for native-ui.
- Nothing hosted: aal2 MFA flows, stream load, the 40-student target.
- Supabase was checked read-only, one SELECT: the migration count and the absence of school tables.
