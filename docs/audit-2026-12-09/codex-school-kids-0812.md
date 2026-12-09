# Audit: codex-school-kids-0812 (s06–s11), 9 Dec 2026

Scope: `origin/codex/okiri-20261208/s06` … `s11`. Checked against `docs/okiri-kids-spec.md`, `docs/teacher-parent-dashboards-spec.md`, `docs/schools-and-age-bands-spec.md`, `docs/read-and-library-spec.md` and `docs/launch-handoff.md`.

This pass was read-only. Each branch was reviewed in its own worktree by a separate subagent, and I spot-checked the key claims myself.

## 1. Summary

None of the six branches is ready to merge as it stands.

**Lineage.** All six fork from `d6bf5f4`, 2 commits behind `origin/main` (`a3355e0`). Those 2 commits touch only the website. The branches don't contain each other.

**Superseded work.** s10 is already an ancestor of the three 9 Dec school branches (`live-class-projector`, `classroom-social`, `school-services`). s06 is an ancestor of `content-intake`. The 9 Dec branches also carry s08's migrations 0048/0050 and `school-scope`, unchanged, and most of s11 (35 of its 48 files are identical in `school-services`), with no shared commits. So **s10 should never be merged separately, and s11 / s08's school half are effectively superseded by the 0912 school branches**. What exists only in the 0812 branches:
- s06 (unless `content-intake` lands)
- s07
- s08's family/Kids-consent half (`family/*`, `_shared/family_*`) and its iOS `WorkspaceContext` / `WorkspaceScopeClient`
- s09

**Kids work is library code with nothing calling it.**
- s09 (Kids catalogue, controls, device) and s08's family/consent code are TypeScript modules behind injected ports, tested only against in-memory stores.
- There are no tables, no `index.ts`, no `config.toml` entry and no iOS Kids target. Nothing a Kids user or a parent could touch exists.
- The Kids spec (§6.4) also asks for a *separate* backend project, but this code sits in the main project's `_shared/`.

**School backend.** The s08/s10/s11 backend is careful and fails closed:
- RLS is on everywhere, with grants revoked.
- SECURITY DEFINER functions set `search_path=''`.
- Staff calls require aal2.
- Audit is append-only.

But much of it has no production caller:
- s10's class management, assignments, activity and gradebook services are imported only by tests and tools.
- Join codes never enrol anyone, because `school.enroll_classroom_join_student` is never created.
- s11 holds every post (no scanner is wired).

There is **no teacher, parent or Kids UI on any of these branches**.

**Migration order.** The migrations must apply in the order 0048 (s08) → 0049 (s10) → 0050 (s08) → 0051/0056/0057 (s10) → 0052 (s11), and they are mutually dependent. Production is at **0035**, checked read-only with Supabase MCP `list_migrations` on `ubclvjqvddglcsvgxlaz`. Migrations 0037–0047 exist on no branch.

**Learner side.**
- **s07** (Library review sets, contextual capture): builds and passes, but most of it is switched off in the app, and it has 3 closure-ternary violations.
- **s06** (target packs, starter media rights): good backend logic, but it has an **iOS compile error on Apple platforms** that the Linux harness cannot catch.

**Scope.** The dashboards spec says the teacher and parent layer is "built **after launch**; the owner starts each build" (`teacher-parent-dashboards-spec.md:721`). `launch-handoff.md` says the owner overrides that and wants full teacher permissions at launch. Either way, nothing in this area is close to launch-ready.

## 2. Items

| Branch / item | Status | Evidence | Conflicts / dependencies |
|---|---|---|---|
| **s06**: target packs, starter-media rights, lexicon scoping, placement qualification (12 commits, +3615) | **needs-work** | **Deno:** `--no-check --allow-all tests/` 661 passed / 0 failed (main 652/0). The full type-checked run fails on 3 TS errors in `apple_auth` / `fixtures.ts`, the same 3 as on main. `deno check` on all 11 changed TS files is clean.<br>**Tools:** `backend/tools/target-pack/verify.sh` and `--postgres` (postgres:17) exit 0; `verify-media.mjs` exit 0. The iOS lints are clean.<br>**iOS harness:** 0 warnings; 1708 tests passed before the run stalled under 5 parallel harnesses (main stalled at the same point).<br>**Blocker:** `ios/Okiri/Services/FoundationContentLoader.swift:236` has `url.lastPathComponent?.hasPrefix(…)`. On Darwin, `urls(forResourcesWithExtension:)` returns `[URL]?`, and `lastPathComponent` is non-optional, so this is a compile error. Linux returns `[NSURL]`, which is why the harness passes. I verified the line myself.<br>**No production caller:** `packedPlacementDecision` (dc21731), `readActiveStarterMediaExcerpt` (0d19055), and `FoundationContentLoader.file(for:)` / `gaps(targetLanguage:)`. Only tests and tools call them. `active_target_packs.json` is empty, so production behaviour is unchanged.<br>**Kids licence:** there is no CC-BY-only licence filter for `audience:"kids"` (Kids spec §4).<br>**Invented French:** `tests/support/starter_catalog_replay.ts` contains made-up French sentences. | Ancestor of `codex/okiri-20261209/content-intake`, so merge that or this, not both. Shares `_shared/config.ts` with s04/s05, `FoundationContentLoader.swift` with s05, `PlacementFlowTests.swift` with s01. |
| **s07**: Library review sets, contextual capture, exact Library opens, media return requests (7 commits, +2909, iOS only) | **needs-work** | **iOS harness:** 1648 tests / 121 suites passed, 0 issues, 0 warnings (main baseline: 1622 tests, 1 load-flaky failure in `MediaSurfaceTests.swift:645`). `swiftc -parse` passes on all changed views. All 4 iOS lints are clean.<br>**Live:** review sets and exact-reference opens.<br>**Off:** contextual capture, reviewed meanings and media returns. They are gated on `AppStore.maySaveContextualSelection` / `libraryMediaReturnPolicy`, which nothing sets (`AppStore.swift:68-72`). Nothing in the feed shows return requests.<br>**Closure ternaries (rule violation, verified):**<br>• `DeckView.swift:933`<br>• `ContentScreens.swift:1245`<br>• `WatchPlayerView.swift:1320`<br>**Other bugs:**<br>• `resetAllState` clears host policies.<br>• `MediaReturnStore` never prunes terminal records, which hold `account:<uid>`.<br>• `capture` now calls `addGap`, so the same word can get 2 cards while `hasGap` says one.<br>• Raw revision IDs are shown to learners in DeckView.<br>**Spec:** review sets and media returns are not in the read-and-library spec. | Not contained in any other branch. Conflicts with `AppStore.swift` (s01/s02/s05), `Gloss.swift` (s05, adjacent hunk), `WatchPlayerView.swift` (s12), `ProfileView.swift` (s04) and `engine-files.txt` (s03/s04/s05/s08/s10). |
| **s08 (school half)**: migrations 0048 and 0050, `school-scope` function, roster/grants/audit (16 commits total, +5427) | **needs-work (small)**; superseded by 0912 | **Deno:** `--no-check` 676 passed / 0 failed. **Node shim:** 676/0. `deno check` is clean on new files.<br>**Local checks, all pass:**<br>• `run_school_roster_check.sh`: 33 checks<br>• `run_school_audit_check.sh`: 16<br>• `run_privacy_check.sh`: 0002–0035 plus 0048/0050<br>• `run_school_enrollment_check.py`: 12 scenarios<br>• `run_school_scope_http_check.py`: real GoTrue + PostgREST + edge function, about 30 assertions<br>• Bridge check with s10's 0049 overlaid<br>**iOS harness:** 1627 tests passed, 0 warnings.<br>**Security:** under-13s are refused enrolment; `tx=rollback` is refused before the audit write.<br>**Issues:**<br>• `school.data_access_log` can never be pruned: the trigger blocks DELETE and TRUNCATE (`0050_school_roster.sql:399`).<br>• `school.personal_age_scope` is an empty stub, so Personal is always denied once the iOS client is wired (`WorkspaceScopeClient.swift:31`, `WorkspaceContext.swift:82`).<br>• Magic numbers in Swift and TS.<br>• OK428 maps to 403. | 0048/0050/`school-scope` are byte-identical in `codex/okiri-20261209/school-services`, `classroom-social`, `live-class-projector` and `native-ui`. 0050 needs s10's 0049 at runtime. s10 and s11 depend on it. Shares `config.toml` and `tests/user_data_registry_test.ts` with s10/s11. |
| **s08 (family/Kids half)**: family provisioning, versioned consent, Kids device pairing, revocation; iOS `WorkspaceContext` / `WorkspaceScopeClient` | **stub** (library only) | `family/handler.ts`, `service.ts` and `revocation.ts` and `_shared/family_*` have **no `index.ts` and no `config.toml` entry**. `family-local-check/run.sh` passes against synthetic Main and Kids Postgres.<br>**Consent methods:** it adds `email_plus` / `text_plus`, but Kids spec line 185 aims for "a v1 that needs no VPC".<br>The iOS types are view-free, and nothing in the app uses them. | Exists **only** on s08; missing from every 0912 branch. s09's `KidsParentAuthority` port expects this adapter. Its `child_summary` shape conflicts with s09's `parent_summary`. |
| **s09**: Kids catalogue, eligibility, parent controls, offline device leases (8 commits, +3568) | **stub** (library only) | **Deno:** `tests/kids_*` 39 passed. The full suite with `--no-check` gives 691/0 (+39 over main). Node shim 691/0. `deno check` and `deno lint` are clean.<br>**Not wired:** nothing imports the 5 `_shared/kids_*.ts` files. There are no tables, no function and no iOS code.<br>**Issues:**<br>• The stores are **synchronous** (`kids_parent_controls.ts:72-82`), so they can't be backed by Postgres without an interface change.<br>• The parent news, guided-talk and mic toggles are enforced only client-side (`kids_device.ts:356-361`), not in the server gate (`kids_service.ts:67-70`).<br>• A 15-minute offline lease (`kids_device.ts:2`) contradicts the spec's "this week's packs… work offline" (§5.9).<br>• Channel names disagree: `kids-home` vs `kids_home`.<br>• Many magic numbers outside `config.ts`.<br>• The summary counters have no write path.<br>`docs/kids-service-handoff.md` is largely a test-receipt narrative. | Exists only on s09. Pairs with s08's family authority. s10's `tools/classroom-check/school_assignment_policy_test.ts` imports `kids_eligibility.ts`, which gives TS2307 without s09. |
| **s10**: classrooms, assignments/activity, join codes, gradebook delegation, `classroom-progress` and `classroom-join` functions (39 commits, +9412) | **needs-work; do not merge separately** | **Deno:** `--no-check` 681/0. Node shim 681/0.<br>**pg-checks pass** (classroom, gradebook, progress, join, activity on postgres:17), but they use stand-ins for s08's authority.<br>**Evidence-only commits:** about 4.2k of the 9.4k lines are proof tooling. 12 commits are evidence only: 1925614, 2171758, def70f5, 8771479, bdb3ca9, b3874dd, 8b426f1, ba0c713, 6920b29, 9f05111, 86486f2, 2185013. Two more have fix-like titles but only edit scripts: 74fd068, d28967c.<br>**Not deployed:** `classroom_service`, `management`, `assignment_store`, `steering_store`, `activity` and `gradebook` are test- and tool-only, so production cannot create a class, assign, record activity or export.<br>**Join codes:**<br>• They never enrol anyone (`0056:162`: `school.enroll_classroom_join_student` is never created).<br>• One 64-hex code per learner, which needs the learner's UUID. The spec wants a short class code, link and QR (`dashboards-spec:80`).<br>**Web:** no CORS/OPTIONS, so a web dashboard can't call it.<br>**Privacy:**<br>• `classroom_activity_ledger.student_id` (`0051:31`) and student-targeted assignments survive account deletion.<br>• `clear_expired_classroom_gradebooks()` is never scheduled.<br>• There is no term-end purge.<br>**iOS:** the only iOS file, `WorkspaceNavigation.swift`, is compiled out (`#if OKIRI_SCHOOL_WORKSPACES`). The harness was not verified (it was killed under load). | **Ancestor of `0912/live-class-projector`, `classroom-social` and `school-services`.** Needs s08 (FKs to `school.class_memberships`, `roster_grants()`, `data_access_log`). |
| **s11**: class discussions, private media, moderation, exports; migration 0052; 4 functions (7 commits, +10603) | **needs-work; superseded by 0912** | **Deno:** `--no-check` 677/0. `class_*` tests type-checked: 25/0. `deno check` is clean. Node shim 677/0.<br>**Migration order on postgres:17:** 0052 fails alone (`schema "school" does not exist`) and fails without 0049; it applies after 0048→0052. Its header wrongly claims it needs 0051.<br>**Evidence-only commits:** 2836a42, b25241c. About 3.9k lines are harness. The journeys were not run (they need the Supabase CLI with TOTP and Storage).<br>**Issues:**<br>• No age-band guard of its own; it relies on s08's `roster_grants`.<br>• Students can upload photos and video, but the dashboards spec says "no student photos" (`:423`, `:477`).<br>• Account deletion cascades held and reported posts, against §3.6 (30-day moderation copy) and §3.4.<br>• No scanner or media processor is wired, so all posts are held.<br>• Mute, slow mode, pin, the PII detector and escalation are missing.<br>• Hand-rolled constant-time compares instead of `safeEqual`; class-media reuses `CLIP_POOL_CRON_SECRET`.<br>• Magic numbers.<br>• `docs/app-store-submission-kit.md:314` declares "User-generated content: No", which becomes false once this ships. | 35 of 48 files are identical in `0912/school-services`, and 12 differ (evolved there). Needs s08 and s10. |

**Test baseline:** origin/main iOS harness ran 1622 tests in 117 suites with 1 failure: `MediaSurfaceTests.theBatchCapLeavesTheRestEnglishAndSaysSo`, `.outOfTime`. It is load-dependent: it ran under 4 parallel harnesses and passed on s07. Deno type-checked runs fail on 3 TS errors that are already on main (`apple_auth.ts:81`, `tests/support/fixtures.ts:37`, Uint8Array → BufferSource), and that should be fixed on main. Deno 2.9.9 was installed locally from npm, and Docker / postgres:17 came from mirror.gcr.io.

**Not verified:**
- The Xcode/Darwin build of any branch; there is no macOS here.
- The s10 iOS harness run.
- The s10 GoTrue/PostgREST signed-in journeys.
- The s11 journeys.
- Any live Supabase behaviour (nothing here is deployed).

## 3. Launch blockers (for this area)

1. **There is no Okiri Kids app at all.** No iOS Kids target, no parental gate, no parent area, no Kids tables, no Kids functions. s08's family code and s09 are libraries with no caller. The launch goal ("Okiri Kids on the App Store, launched together") is not reachable from these branches; it needs the whole of Wave 8.
2. **The s06 Darwin compile error** (`FoundationContentLoader.swift:236`) would break the Xcode build if s06 or `content-intake` is merged.
3. **There is no teacher or parent UI.** Nothing on iOS or web uses any school endpoint, and the backend lacks CORS for a web dashboard. If school features are in launch scope, they are not deliverable from this work in 9 days without a large UI build.
4. **The migration chain is not shippable to production as is.** It relies on cross-branch order (s08↔s10↔s11), production is at 0035, 0037–0047 don't exist, and 0058 is duplicated across 0912 branches. School migrations must not reach production before an agreed numbering.
5. **Privacy gaps in the school data model** must be fixed before any school data is live:
   - Activity-ledger rows outlive account deletion (s10).
   - Moderation holds are cascaded away on deletion (s11).
   - The append-only `school.data_access_log` cannot be pruned (s08).
   - There are no retention jobs.
6. **App Store declarations.** `app-store-submission-kit.md:314` says "UGC: No". Shipping s11/0912 class discussions would make that false (moderation, report and block declarations are needed).

## 4. Owner decisions needed

1. **Are school and teacher features in launch scope?** The dashboards spec says after launch; the handoff says full permissions at launch. Recommendation: launch without school features, and keep the 0812/0912 school backend dark.
2. **Will the Kids app launch on 1 Jan?** If yes, it needs a dedicated Wave 8 run starting now (see section 5). Also decide whether to use a **separate Kids Supabase project** (spec §6.4) or the main one.
3. **Kids consent:** a "no VPC" v1 (spec line 185) or s08's `email_plus` / `text_plus` VPC methods. This needs legal sign-off.
4. **Kids offline:** s09's 15-minute lease or the spec's weekly offline packs.
5. **Where 13–17 learners go:** the Main app in classrooms (s08/s10 allow `13_17`) or Okiri Kids only (`launch-handoff.md:43-46`).
6. **Student media in class discussions:** the spec says no student photos; the handoff says "as settings allow".
7. **Which s08/s10/s11 lineage to keep.** Recommendation: the 0912 school branches as canonical, with s08's family half cherry-picked only if Kids goes ahead.
8. **s07:** cloud-sync Library review sets, or keep them local (lost on reinstall)? Do media returns belong in the read-and-library spec?

## 5. Recommended work

| # | Title | Detail | Hours | Depends on | Files / dirs |
|---|---|---|---|---|---|
| 1 | Fix the s06 Darwin compile error | Iterate `[URL]`, drop the `?.` and `as URL`. Also check other Bundle URL APIs the Linux harness masks. | 0.5 | — | `ios/Okiri/Services/FoundationContentLoader.swift` |
| 2 | s06 tidy-up, then merge (or merge via `content-intake`) | Wire `packedPlacementDecision` and `readActiveStarterMediaExcerpt`, or remove the claims. Add a per-audience licence allowlist (Kids: CC BY only). Replace the invented French in test fixtures. Cut the README evidence table. Rebase on main. | 4–6 | #1; merge-map decision vs `content-intake` | `backend/supabase/functions/_shared/{starter_transforms,captions}.ts`, `tests/support/starter_catalog_replay.ts`, `backend/tools/target-pack/README.md`, `ios/Okiri/State/AppStore.swift` |
| 3 | Make s07 mergeable (review sets plus exact opens) | Remove the 3 closure ternaries. Either split out the inert contextual and media-return parts or wire a producer and feed consumer (+6–10 h). Prune terminal `MediaReturnStore` records. Keep policies across reset. Make `hasGap` and `existingCard` agree. Hide revision IDs. Move `LibraryReviewSetsView` out of ProfileView. Rebase through the s01/s02/s04/s05/s12 conflicts. | 3–5 | merge order of s01/s02/s05 | `ios/Okiri/Views/{DeckView,ContentScreens,WatchPlayerView,ProfileView}.swift`, `ios/Okiri/Services/MediaReturnStore.swift`, `ios/Okiri/State/AppStore.swift` |
| 4 | Retire s10 and s11 as standalone branches | Record that s10 is contained in the 0912 school branches and that s11 is superseded by `school-services`. Port only fixes that are still needed (below) onto the chosen 0912 lineage. | 0.5 | owner decision 7 | — |
| 5 | School privacy fixes on the canonical school lineage | **Deletion:** add `delete_user_data` / FK coverage for `classroom_activity_ledger.student_id` and student-targeted assignments; retain moderation copies before the cascade (s11).<br>**Retention:** a prune path for `school.data_access_log`; a term-end purge; schedule `clear_expired_classroom_gradebooks`. Extend `user_data_registry_test.ts` so it catches uuid columns without FKs. | 6–8 | #4 | `backend/migrations/00xx_*`, `backend/supabase/functions/tests/user_data_registry_test.ts`, `backend/tools/pg-check/` |
| 6 | School backend completeness (only if school is in launch scope) | Edge functions for class management, assignments, activity and gradebook. Create `school.enroll_classroom_join_student`. Replace per-learner codes with a class code, link and QR. CORS. Constants into `config.ts`. A personal-age provider for `school.personal_age_scope`. | 12–18 | #4, #5, owner decision 1 | `backend/supabase/functions/{classroom-*,school-scope}`, `_shared/classroom_*.ts`, `_shared/config.ts`, migrations |
| 7 | Settle migration numbering | One sequence from 0036 up across s12 and the 0812/0912 school branches. Fix the duplicate 0058 and the false "requires 0051" header in 0052. Coordinate with merge-map. | 2 | merge-map report | `backend/migrations/` |
| 8 | Kids backend for real (Wave 8) | A separate Kids project or schema with RLS. Postgres adapters for s09 (make the stores async first). Enforce parent toggles in the server gate. A `kids` + `kids-parent` edge function using s08's family authority. One parent-summary contract. A private asset bucket. Retention and deletion. Constants into `config.ts`. | 30–45 | owner decisions 2–4 | `backend/supabase/functions/_shared/kids_*.ts`, `family/`, new migrations, `config.toml` |
| 9 | Okiri Kids iOS target (Wave 8) | A second target on the shared engine (Kids bundle ID, Kids Category settings, no third-party SDKs). Parental gate. Bounded sessions. Parent area (limits, summary). Offline packs. A Swift port of `KidsDevice`. | 60–100+ | engine package split; #8 | `ios/` (new target), `ios/Okiri.xcodeproj` |
| 10 | Store and UGC declarations | If any class discussion ships, update the UGC answer, the moderation, report and block statement, and the privacy labels for both apps. | 1–2 | owner decision 1 | `docs/app-store-submission-kit.md`, `docs/launch-kit/app-privacy-labels.md` |
| 11 | Fix main's Deno type-check failures | Cast Uint8Array to BufferSource so `deno test` without `--no-check` goes green; CI then catches new type errors. | 0.5 | — | `backend/supabase/functions/_shared/apple_auth.ts`, `tests/support/fixtures.ts` |

**What can run in parallel:**
- #1–#3 and #11 are independent of each other and of the school work.
- #5 and #7 can run alongside #8.
- #9 is the long pole. It cannot finish by 18 Dec at the sizes above unless several agents split it (shell and gate, sessions and games, parent area, offline).
