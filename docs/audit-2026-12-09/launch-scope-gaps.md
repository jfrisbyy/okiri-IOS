# Launch-scope gaps: audit of 9 December 2026

Area key: `launch-scope-gaps`. This is a read-only audit. The reference is `origin/main` = `a3355e0`.

**What was searched:**
- all 38 remote branches (`git grep` across `git branch -r`);
- the scope in `docs/launch-handoff.md` §5–§12 and `docs/launch-roadmap.md` §0 and §1;
- the live Supabase project `ubclvjqvddglcsvgxlaz`, through the Supabase tools, with SELECT queries only.

**Tests run:**
- the marketing suites on an archive copy of main;
- the web tests on main and on `codex/okiri-website-redesign`, in a temporary worktree that has since been removed.

Nothing was deployed, written or sent.

## 1. Summary

The launch scope is far larger than what exists, and most of what exists sits on unmerged branches or runs dry-run only.

- **Languages:** only French is wired end to end (`CONFIG.languages` = {fr}; iOS `TargetLanguageConfig.shipped = [.french]`). All 44 languages have concept-map docs and content seeds, but no branch adds a working configuration for any of the other 43. No per-language acceptance suite exists anywhere.
- **Kids, teacher, parent and college:** nothing is on main. On unmerged Codex branches:
  - the teacher class feed and live projector/quiz are real, tested code;
  - parent and Kids exist only as backend libraries, with no migration or endpoint;
  - there is no Okiri Kids Xcode target on any branch;
  - worksheets, curriculum upload, the teacher AI assistant, portfolios and SSO have no code anywhere.
- **Okiri HQ, the inbox worker, the reliability layer, the own LiveKit voice pipeline, outreach, the teacher newsletter, the content library, Read and comics:** spec only.
- **Built on main but dry-run:** social posting is French only, with 0 renders and 0 `official_items`. The consumer newsletter is not connected to a provider.
- **Live:** only the okiri.app landing page. `/privacy`, `/terms`, `/kids` and `/teacher` all return 404.
- **Store mode:** built on main. It is forced on only when the App Store channel is detected. The live `store_mode` flag is false and `video_captions` holds 79 rows.
- **YouTube quota application:** a draft exists and has not been submitted; parts of its §6.1 checklist are stale.

**Size:** summing the four sub-audits gives about **1,650–2,300 AI-agent hours** of remaining work. One 24-hour window with 8–15 parallel agents delivers roughly 200–350 agent-hours. The full "everything launches together" scope cannot be ready by an 18 December submission. The owner has to cut scope (see §4).

## 2. Items

Status key:
- **main** = done on main;
- **branch** = on a Codex branch (named);
- **spec** = spec only;
- **nothing** = no code and no spec.

Where it matters, the status also says whether it is live or dry-run. Hours are remaining AI-agent hours to reach the launch bar in launch-handoff §5.

### 2.1 Launch-scope matrix

| # | Item | Status | Evidence | Remaining h | Conflicts / dependencies |
|---|---|---|---|---|---|
| L | 44 languages (detail in §2.2) | **main: French only, partial.** Other 43: docs, seeds and concept maps only. | `_shared/config.ts` `CONFIG.languages`={fr}; `_shared/lang/` = fr.ts + neutral.ts; `ios/Okiri/Models/TargetLanguageConfig.swift:259` `shipped=[.french]`; live `languages` table: fr (enabled, `feed_ready=false`), en (disabled). Concept maps: `docs/curriculum/<code>.md` for all 44, 179–239 concepts each (the handoff's "maps for 40" is out of date). | 590–1,010 (central ~750) | Shared manifest and acceptance harness must come first. Script branches carry synthetic data only. |
| K | Okiri Kids app | **branch: backend libraries only.** No target, UI, games, fox, parental gate or kid-safe speech. | s09 `_shared/kids_{service,eligibility,catalogue,device,parent_controls}.ts` + 6 Deno tests, no migration, no `functions/kids/index.ts`; s08 consent and device pairing (`8b4d52d`, `6f9dfc6`). Every xcodeproj on every branch has only `app.rork.apgxcsnbqfp5hbx27xamf{,.tests,.uitests}`. native-ui `FeedKidsPreviews.swift` is a DEBUG preview. | 170–200 | Fox name and design (owner); verifiable-consent method (lawyer); age-band rules (T7). `docs/legal/privacy-policy.md` §13 says "not directed to children under 13", which contradicts Kids. |
| T1 | Teacher: class feed | **branch, working code** (classroom-social, 57 commits) | `functions/class-social/{messages,polls,shares,scope,runtime}.ts`; migrations 0060, 0062, 0066, 0068; `NativeClassroom*.swift`; `web/classroom-staff/`. Native social is limited to staff, 18+, and 13–17 when allowed. | 15–20 | Sibling of live-class-projector. A trial merge conflicts in 4 files (config.toml, deno.json, user_data_registry_test.ts, AppHomeView.swift). |
| T2 | Teacher: live class, projector, Kahoot-style quiz | **branch, working code, well verified** (live-class-projector) | `functions/live-class/*`, `0061_live_class.sql`, `web/teacher/{host,display,api,server,view}.mjs` + tests, `LiveClass*.swift`, `docs/live-class-verification.md` (40 concurrent streams, Chromium replay). Open gaps per its own doc: a physical multi-device and VoiceOver run, and the Kids route. | 10–15 | Two `0058_*` files on this branch. The same directory migration appears as 0059 on classroom-social. |
| T3 | Teacher: worksheets | **nothing** in the product. Only marketing-site teacher pages (`marketing/site/lib/render/types/teacher.mjs`). | — | 20 | Content atoms (library), assignment APIs |
| T4 | Teacher: messaging | **branch, partial** (classroom-social `class-social/messages.ts`) | Only staff can open a thread, and there is no school-admin review view. The spec says "two-way for all ages… visible to school admins". | 8 | T1 merge |
| T5 | Teacher: curriculum upload | **nothing** | — | 40 | Concept maps, LLM pipeline, no-training privacy terms |
| T6 | Teacher: assignments, focus sliders, analytics | **branch: backend only; not wired to the feed** | s10 → school-services: `0051_classroom_assignments_activity.sql`, `_shared/classroom_assignments.ts` (`compileClassSteering`), gradebook (0057). The feed composer never calls `compileClassSteering`. No heatmap, at-risk alerts or slider UI. | 40 | Feed-engine composer; web/teacher and web/classroom-staff must be unified |
| T7 | Age bands and maturity/appeal composer rules | **branch: rules only** | s09 `kids_eligibility.ts`; 0049 class `maturity_ceiling`. No content tagging, and nothing in the main composer. | 30 | Must land before Kids content and teacher steering |
| T8 | Teacher AI assistant | **nothing** | — | 30 | T6 APIs; pseudonymisation; zero-retention vendor |
| T9 | Portfolios | **nothing** (`class-export` is a gradebook export) | — | 20 | T6, T1 |
| T10 | Rosters, roles, SSO | **branch: rosters, roles, join codes and staff MFA. SSO: nothing.** | 0048, 0050, 0056, 0058; `school-scope` function. No Google, Clever or ClassLink SSO and no OneRoster/CSV import. | 30 | Clever/ClassLink partner applications (external lead time) |
| P | Parent dashboard | **branch: backend libraries only** (s08 16 commits, s09) | `functions/family/{handler,service,revocation}.ts`, `_shared/family_consent.ts`; no migration, no `[functions.family]` entry, no `web/parent`, no in-app screens, no family feed or digest | 60 | Kids app; consent vendor; family seats (paywall) |
| C | College class layer | **branch: foundation only** (native-ui, school-services, classroom-social) | Personal/class `WorkspaceContext`; `18_plus` tier; class-scoped audited progress reads. No crediting of an existing subscription, no end-of-term offer, no teen auto-settings. | 25 | Paywall/entitlements; T6 |
| S | School billing and sales-readiness documents (DPA, VPAT, security overview, student privacy) | **spec** | `pricing-family-classroom.md`; dashboards spec §7 | 36 | Owner entity, W-9, insurance, lawyer |
| HQ | Okiri HQ owner console (`okiri.app/hq`, `admin` function) | **spec** (launch-handoff §11 only) | No `admin` function, `web/hq` or audit/approval/alert tables on any branch or live; `/hq` → 404 | 40–60 | Health section needs R; Support/CRM need IB. Reserved migrations 0057–0058 are already used by the classroom branches. |
| IB | Inbox worker (`inbox_messages`, reply drafts) | **nothing** (spec §12) | No worker code and no table live. **Live MX for okiri.app is Google Workspace (`smtp.google.com`)**, so the planned Cloudflare Email Worker would never see mail. | 10–14, or 0 with a Gmail connector | Owner decision (§4) |
| EM | Email addresses | **main: partial** | `web/company.json` still has `{{SUPPORT_EMAIL}}`/`{{PRIVACY_EMAIL}}`. The docs also use beta@, copyright@ and review@, which are not in the §12 table. No outreach domain is recorded anywhere. | 1–2 | Owner creates the aliases in Workspace |
| V | Own voice pipeline (TALK-0..10) | **spec for LiveKit (zero code). Pieces on main and a branch.** | main: `speech-worker/` (MMS, CPU-tested, not deployed, `speechWorkerEnabled:false`, MMS weights CC-BY-NC) and `pronunciation-lab/` (research). Branch `codex/okiri-20261209/voice-provider` (`c53675d`, ~70 files): French Talk over device→Deepgram Nova-3 streaming, `speak-assist`, turn policy, tests; live route gated on release approval. | 130–170 | LiveKit, Deepgram and GPU hosting accounts |
| R | Reliability layer (standby keys, fallbacks, alerts, health table, hourly smoke) | **spec** (roadmap §4). Only the older pieces exist. | Kill switches (0032), LLM budget caps, feed circuit breaker, Apple on-device TTS/ASR fallback. None of the 24 live cron jobs is a smoke or health check. | 27–38 | Owner standby keys; Azure and Deepgram accounts |
| SO | Social posting in every language | **main: code done, dry-run, French only** | `marketing/publish/{uploadpost,publisher,planner,caps,guard,official}.mjs`. Only `marketing/languages/fr.json` exists. 0 rendered videos; live `official_items` = 0. **Tests:** ideas 50/50, publish+analytics 56/56, site+newsletter 65/65, review 8/8, engage 34/34, pipeline 13/13, variants 18/18, checks 110/111 (the failure is `test_rhyme`'s take list, the pending owner approval in §9). `daily.mjs --fast`: OK, 0 network calls, produced nothing because there are no renders. | 35–50 (+8–12 for the first renders) | Upload-Post account and key; social accounts per language; render credits |
| OR | Education outreach | **spec** (roadmap wave 9; handoff §6, §12) | No code on any branch | 25–35 | Outreach domain and warm-up; sending service; template approval |
| NL | Newsletters | **Consumer daily: main, dry-run.** **Teacher weekly: nothing.** | `marketing/newsletter/lib/provider.mjs` (DryRun default; Buttondown and Beehiiv only with `--live`). The dry-run compliance check fails on `postal_address` and `gated_content`. | 15–20 | Provider choice; postal address; DKIM |
| YT | YouTube quota application | **main: draft, not submitted** | `docs/youtube-quota-application.md`: "Nothing has been submitted". §6.1 rows #9–12 and #21–22 are out of date: the code now uses `YT.Player`, no custom UA and "Watch on YouTube" (`YouTubeEmbedView.swift`, `StoreModeViews.swift`). Still blocking: the Rork bundle ID, privacy/terms 404, live `video_captions` 79 rows, live `store_mode=false`. | 6–10 | Final bundle ID; legal pages live; captions decision |
| SM | Store mode | **main: done in code** (`e6ef720`, `de23255`) | `Tuning.storeModeDefault=false`, `storeModeForcedOnAppStore=true`; `StoreModeResolver` forces it on when `AppTransaction` reports the App Store. **Gaps:** (a) an unknown channel (e.g. `AppTransaction` fails offline) falls back to the server flag, which is false; (b) the server caption guard (`store_mode_allows_captions()`) follows only the DB flag, so App Store users would still receive Supadata captions. | 1–3 | Owner approves flipping the live `store_mode` to true |
| W1 | Web: okiri.app | **main: live, landing page only** (Cloudflare; `0abc9c2`, `a3355e0`) | HTTP 200 on `/`. Legal pages are built in code but the production build refuses to run until `web/company.json` is filled in. The redesign is on `codex/okiri-website-redesign` (`389141a`, `3bdd60f`; +269/−33, 5 files; tests 8/8; the landing build produces 7 pages): **merge-ready**, not deployed. | 1–2 (redesign) + 1–2 (legal) | Company details |
| W2 | Web: /kids (and a Kids privacy policy) | **nothing** (`/kids` → 404; no Kids privacy policy anywhere) | — | 4–6 + lawyer | Kids scope decision |
| W3 | Web: /teacher | **branch** (`web/teacher/*` projector host on live-class-projector; `web/classroom-staff/` on classroom-social; separate apps, not deployed); `/teacher` → 404 | — | 40–80 for the full dashboard (overlaps T1–T10) | School branch merges |
| W4 | Per-language marketing site | **main, French only, not deployed** (`marketing/site`, 19 seed pages, 0 published) | — | 6–10 deploy + per-language configs | — |
| CL | Content library (catalogue, rights gate, ingest, atoms, derived formats) | **spec.** The catalogue is metadata files only (`backend/seed/catalogue/*.jsonl`, 13 files, ~71.6k rows). | No library tables live. `codex/okiri-20261209/content-intake` (`5a8795b`) is French editorial-intake evidence plus a target-pack importer, with 0 verified items: not the LB pipeline. | 70–100 | Storage spend; lawyer on rights rules |
| RD | Read (excerpt cards, book page, My books, levelled chapters) | **spec** (RD-0..13). The `ReaderView` on main is the article/originals reader. | — | 80–120 | CL (LB-1, LB-4) |
| CO | Comics (Pepper&Carrot) | **spec** (RD-9) | — | 15–25 | CL; the author's reply |
| PW | Paywall (out of scope here; for reference) | **nothing** (entitlement plumbing only) | No `Product.products` or `Transaction.updates` on any branch | 16–24 | Pricing decision |
| HF | Hashtag/topic follows | **Topic follows on main** (0018). **Hashtag search on branch s12** (`7d202ae`, migration 0036). **Hashtag follow: nothing.** | — | 8–11 | 0036 collides with wave 6's range |
| KC | Kiri chat screen | **nothing.** `kiri_chat` gates ConverseView; `KiriMemory.swift` exists. | — | 10–14 | — |

### 2.2 The 44 languages

The canonical list is `docs/content-sources/by-language/README.md` §1. Status on main:

- **Concept map:** a doc exists for all 44; only fr is wired into the app.
- **Lexicon:** only fr has a pinned source in `seed_lexicon.sh`.
- **Enabled:** only fr.
- **Live DB:** fr has 65,141 lemmas and 181,223 forms, 3,996 videos (188 ready) and 79 captions. en has 50 ready videos and 125 originals. es has 2 originals; id and ru have 1 each. Every other language has 0 rows.

| Code | Seeds: channels / news / texts / catalogue | TTS (ElevenLabs models) | STT route | Script support | Note |
|---|---|---|---|---|---|
| fr | 14/12/12/4575 | v2 + Flash | liveTagged; Agents; MMS; Apple | n/a | **Lexicon loaded, but `CONFIG.languages.fr.lexiconVersion` is null on main and every branch, so 0 of 4,046 videos have lexical profiles** |
| es | 21/14/8/1516 | v2 + Flash | liveTagged; Agents | n/a | Picker shows "coming soon" |
| pt-BR | 18/12/9/765 | v2 + Flash | liveTagged (as `pt`); Agents | n/a | `languagePattern /^[a-z]{2,3}$/` rejects `pt-BR` |
| it | 17/11/8/1201 | v2 + Flash | liveTagged; Agents | n/a | |
| de | 7/15/10/3332 | v2 + Flash | liveTagged; Agents | n/a | |
| nl | 9/10/5/8779 | v2 + Flash | liveTagged; Agents | n/a | |
| en | 7/12/10/27893 | v2 + Flash | liveTagged; MMS | n/a | DB row is disabled |
| ca, gl, af | 4/2/7/109 · 3/3/6/3 · 4/7/5/279 | v3 only (unmeasured) | none (ca: Agents) | n/a | gl is thin |
| ro, sv, da, fi, pl, cs, sk, hr, tr | channels 2–19 each; catalogue 0 for sk and tr | v2 + Flash | none; Agents for most (sk, hr unchecked) | n/a | da has 2 channel seeds |
| nb, hu, vi | 3/8/6/87 · 3/8/6/656 · 3/8/4/0 | Flash only | none (Agents: hu, vi; nb only as `no`) | n/a | `no` vs `nb` code mismatch |
| id, ms | 6/10/6/1 · 4/8/4/0 | v2 + Flash | none (id: Agents) | n/a | |
| tl, ceb | 4/8/5/62 · 12/5/3/3 | v3 (tl listed as `fil`) | none (tl: Agents) | n/a | `fil` vs `tl` mismatch |
| ru | 14/10/6/90 | v2 + Flash | liveTagged | **branch** script-teaching / script-language-runtime: generic gates + **synthetic** Cyrillic data | |
| ko | 11/12/7/3 | v2 + Flash | none | **branch** (as for ru; synthetic Hangul pack) | |
| ja, zh, hi, el, ar, am | ja 14/9/10/4508; ar 7/10/8/1751; others thinner | v2 + Flash (am: v3) | ja, hi liveTagged; others none | **branch** s05 / script-language-runtime: gate rows "Blocked"; RTL fixture for ar only | No segmenters, readings, fonts or stroke data (KanjiVG and Make Me a Hanzi blocked on licence) |
| sw | 30/9/8/638 | v3 | liveTarget; Agents; MMS | n/a | |
| ln, ht | 20/2/6/26 · 23/4/6/29 | v3 | chunked; MMS (CC-BY-NC, worker disabled) | n/a | ln has frequency lists only |
| jam, pcm | 3/2/4/29 · 8/1/3/24 | v3 + accented-English plan | **none** (the handoff assigns the own recogniser; no MMS adapter) | n/a | |
| so, ha, zu | 6/3/3/100 · 5/2/6/139 · 4/3/6/392 | v3 | none; Agents | n/a | |
| tw | 5/3/5/156 | **no confirmed voice** | none | n/a | |
| kea | 4/1/5/5 | **no vendor voice anywhere** (own voice ≈ 4 weeks per `docs/languages/kea.md`) | none | n/a | Cannot meet the launch bar in time |

**Cross-cutting gaps:**
- There is no per-language voice mapping; the proxy allows 3 generic voice IDs.
- The STT routing table covers 13 of the 44 languages.
- The s06 target-pack pipeline (`0d19055`) ships with `active_target_packs.json` = `{"targets": []}` on every branch.
- Placement is French only. s01 and continuous-placement add language-generic code without probes for other languages.

### 2.3 Branch notes for this area

- `codex/okiri-website-redesign`: **merge-ready.** It is 0 behind main, adds 5 files, passes 8/8 tests and is dependency-free. It needs owner approval before deploy.
- The school stack (s10 → school-services → {classroom-social, live-class-projector}, each merged with native-ui): **needs-work.** classroom-social and live-class-projector are siblings with 4 conflicting files. Migrations must be renumbered: duplicate 0058, the same blob as 0059, and 0036 inside wave 6's range. The merge-map audit owns the details.
- s08 (family) and s09 (Kids): **needs-work.** They are libraries with no migration or entry point, so nothing in them is deployable.
- `codex/okiri-20261209/voice-provider`: **needs-work** (French only; the live route is gated). It is a client-side precursor, not the TALK pipeline.
- `codex/okiri-20261209/content-intake`: evidence and docs plus an importer. Zero verified items, so it does not satisfy the content library.
- The nine `origin/claude/*` branches (african-language-readiness, concept-maps-launch, content-b1-a1-authoring, discover-agent, lingala-radio-corpus, pronunciation-lab, scene-cards, server-key-proxies, speech-worker-mms) **have no merge base with main**. They come from the pre-rename `ios/FluentFrenchIOS` tree, and their content is already on main, except `_shared/article_extract.ts` and `_shared/rss.ts` (+429 lines) on discover-agent and lingala-radio-corpus. Treat them as obsolete.

## 3. Launch blockers (most severe first)

1. **The scope cannot be delivered by 18 December.** About 1,650–2,300 agent-hours remain against about 9 days and the stated rate of one usage window per day. Without an explicit cut, every lane ends half-done. (Owner decision D1.)
2. **There is no Okiri Kids app target.** Apple must review a second app, and nothing exists beyond backend libraries: no target, no Kids bundle ID, no parental gate, no Kids privacy policy. The live privacy policy says the service is "not directed to children under 13". Kids cannot be submitted by 18 December unless roughly 170–200 agent-hours run in parallel starting immediately, and the fox design, name and consent method are decided now.
3. **The legal pages are not live** (`/privacy` and `/terms` return 404) because `web/company.json` is unfilled. Both App Store submission and the YouTube quota application need them.
4. **The bundle ID is still Rork's** (`app.rork.apgxcsnbqfp5hbx27xamf`) on every branch. The YouTube application, App Store Connect and the Kids target all depend on the final IDs.
5. **The YouTube compliance gate fails in live data.** `video_captions` has 79 rows and `store_mode=false`. The server caption guard ignores the client's App Store channel. The quota application is still not submitted, and Google's review takes weeks.
6. **No acceptance suite or readiness gate exists** for any language. Under "launch with what passes", even French is not `feed_ready` (its lexicon is switched off in config.ts, and the starter set and outlet catalogue are missing).
7. **The school and Kids code is unmerged, with migration-number collisions** (0036, 0057, 0058 ×2, and the duplicate 0059). Teacher features cannot be in the reviewed build until it is merged and renumbered.
8. **There is no reliability layer** (standby keys, fallbacks, alerts, smoke test), which is part of the "week 1 live" bar.
9. **Marketing is dry-run only:** no social accounts beyond the French config, no Upload-Post key, no renders, no outreach code, no teacher newsletter. These are not app-review blockers, but they are launch-bar items.
10. **Email:** MX goes to Google Workspace, so the handoff §12 Cloudflare inbox-worker design cannot work as written. The support@ and privacy@ addresses that the store listing needs must exist before submission.

## 4. Owner decisions needed

- **D1: Cut scope for the 18 December submission.** Recommended:
  - Okiri 18+ with French (plus any language that passes the acceptance suite);
  - the teacher class feed and live class behind the school-workspace flag;
  - store mode on.

  Move to January:
  - Okiri Kids (or submit it later as its own app);
  - parent dashboard, curriculum upload, AI assistant, portfolios and SSO;
  - Read, the library and comics;
  - HQ beyond a minimal admin view;
  - TALK.

  The alternative is to name a list of day-1 languages and features.
- **D2: Which languages are day-1.** Agent hours are not the limit here. Native review, voices (kea has none; tw has none confirmed) and lexicon licences are.
- **D3: Kids now or later.** If now: the fox's name and design, the verifiable-consent method, and a lawyer on COPPA and the "not directed to children" clause.
- **D4: The final bundle IDs** for Okiri and Okiri Kids, and Apple enrolment as an individual or a company.
- **D5: Fill in `web/company.json`**, and approve merging and deploying the website redesign.
- **D6: The inbox design.** Google Workspace with a Gmail connector (0 build hours), or reroute mail to Cloudflare for the worker.
- **D7: Release behaviour.** Approve flipping the live `store_mode` to true, and decide whether to purge the 79 `video_captions` rows. Also decide whether an unknown distribution channel counts as App Store in Release builds.
- **D8: Accounts and keys:**
  - Upload-Post and the social accounts per language;
  - an outreach domain and sending service;
  - the newsletter provider and a postal address;
  - LiveKit and Deepgram;
  - standby keys and Azure Speech.
- **D9: Approvals:** render credits; the `test_rhyme` take-list rewrite; the templates before any outreach send.
- **D10:** Whether to set `CONFIG.languages.fr.lexiconVersion = 1` and redeploy enrich, feed and lexicon. This turns on lexical profiles; the deploy record calls it a lead decision.

## 5. Recommended work (next 24 hours, assuming D1 as recommended)

| # | Title | Detail | Hours | Depends on | Files / dirs |
|---|---|---|---|---|---|
| 1 | Language manifest + acceptance harness | One manifest that generates iOS `TargetLanguageConfig`, `CONFIG.languages`, recogniser/Agents/TTS entries and the `languages` rows. Fix the `nb`/`no`, `tl`/`fil` and `pt-BR` mismatches. Build a per-language acceptance suite that gates visibility. Serial: it touches shared files. | 30–45 (2–3 agents) | Merge of s05/s06 (merge-map) | `_shared/config.ts`, `_shared/lang/`, `ios/Okiri/Models/TargetLanguageConfig.swift`, `LanguagePair.swift`, new `backend/tools/acceptance/` |
| 2 | Make French `feed_ready` | Set lexiconVersion (after D10); build the starter set and outlet catalogue; run the acceptance suite on fr | 6–10 | 1, D10 | `config.ts`, `backend/tools/lexicon/` |
| 3 | Latin-language wave 1 | One agent per language: es, pt-BR, it, de, nl, en (v2 TTS + liveTagged STT + the richest seeds). Lexicon source pin, seed import, placement probes, packs from the concept map. | 6–10 each, 6 in parallel | 1 | `_shared/lang/<code>.ts`, `backend/tools/lexicon/`, seeds |
| 4 | School-stack integration | Merge native-ui → school-services → classroom-social → live-class-projector, renumber the migrations, keep it behind `OKIRI_SCHOOL_WORKSPACES` | 6–8 (1 agent) | merge-map plan | `backend/migrations/`, `config.toml`, `deno.json`, `AppHomeView.swift` |
| 5 | Teacher dashboard unification | Merge `web/teacher` and `web/classroom-staff` into `okiri.app/teacher`; assignment and slider UI over 0051; wire `compileClassSteering` into the composer behind a flag | 20–30 (2 agents) | 4 | `web/teacher/`, `_shared/classroom_assignments.ts`, the feed composer |
| 6 | Store-mode and YouTube fixes | Treat an unknown channel as App Store in Release; make the server caption guard honour the client channel; refresh §6.1 of the quota application; draft the final text | 4–6 | D4, D7 | `ios/Okiri/Models/RemoteConfig.swift`, `RemoteConfigLaunch.swift`, `functions/captions`, `transcript-proxy`, `docs/youtube-quota-application.md` |
| 7 | Web go-live prep | Merge the website redesign. Make the legal build pass once `company.json` arrives. Draft a Kids privacy page (for the lawyer). Reconcile the email addresses. | 6–10 | D5 | `web/` |
| 8 | Reliability layer v1 | Standby-key wrapper in `_shared/proxy.ts`; LLM model-B fallback; health table; alerts to alerts@; hourly smoke cron (drafted, deploy on approval) | 27–38 (2–3 agents) | Owner keys for the live part | `_shared/proxy.ts`, new migration (wave-6 range after renumbering), `functions/` |
| 9 | Kids app shell (only if D3 = now) | Kids target and bundle, Kids Category build settings, parental gate, "Today's adventure" bounded session, 2–3 games from engine items; persistence and endpoints for s09 | 60–80 of 170–200 (3–4 agents) | D3, D4, T7 rules | new `ios/OkiriKids/`, `ios/*.xcodeproj`, s09 `_shared/kids_*`, new migration |
| 10 | Social go-live wiring | Language configs for the day-1 languages; the Upload-Post webhook as an edge function; verify the official-item path; first pilot renders (on approval) | 15–25 (3 agents) | D8, D9 | `marketing/languages/`, `marketing/publish/`, `marketing/content/` |
| 11 | Newsletters | A weekly teacher issue builder; the consumer subscribe endpoint and double opt-in (dry-run until D8) | 15–20 | D8 | `marketing/newsletter/`, `marketing/site/endpoints/` |
| 12 | Minimal HQ | An `admin` function with audit log, owner allowlist and 2FA, Controls (remote_config writes) and Overview from existing tables | 16–20 | 4's renumbering (HQ migrations) | new `functions/admin/`, `web/hq/` |
| 13 | Kiri chat screen, hashtag follows | The chat UI over llm-proxy with the memory UI; a hashtag follow kind on top of s12's search | 18–25 | s12 merge | `ios/Okiri/Views/`, `_shared/follows.ts`, migration |

**What can run in parallel:**
- Items 4, 6, 7, 8 and 13 can start immediately, side by side.
- Item 1 must precede items 2 and 3.
- Item 5 follows item 4.
- Item 9 can start immediately on a new target if D3 says now.
- Items 10 and 11 can build in dry-run now and go live after D8.

That is about 12–15 agents' worth of lanes, roughly 230–330 agent-hours, which matches one heavy 24-hour window. **Deferred past this window:**
- languages beyond wave 1, especially the 8 non-Latin languages (25–40 h each) and kea, tw, jam and pcm;
- the parent dashboard, curriculum upload, the AI assistant, portfolios and SSO;
- the content library, Read and comics;
- outreach;
- TALK.

**Not verified:**
- No iOS harness run was made in this area; the main-and-production audit owns that.
- Per-branch Swift and Deno suites were run only where named above. Everything else relies on code reading and the branches' own evidence.
- Agents-language support marked "unchecked" in `live-talk-pipeline-spec.md` §2.2 was not re-tested.
- Hour estimates are AI-agent build hours only. They exclude human gates: native review, voices, licences, lawyer, Apple and Google review.
