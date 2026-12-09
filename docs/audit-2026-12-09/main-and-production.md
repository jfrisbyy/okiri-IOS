# Audit: main and production (9 Dec 2026)

Area key: `main-and-production`. Read-only pass over `origin/main` = `a3355e0` (worktree `../wt-main`) and Supabase project `ubclvjqvddglcsvgxlaz`. The session **had** the Supabase MCP tools and used only SELECT queries, log reads and `get_edge_function` / `list_edge_functions`. Nothing was deployed or written, and no OpenRouter call was made.

## 1. Summary

- **pack_pregen root cause.** The brief's hypothesis was wrong. `getItem` returns `no_shared_item` as designed, and `resolveCorePack` resolves every pack.
  - The run reaches `generateItem`. Both LLM attempts for each pack then fail with **OpenRouter HTTP 402 (out of credits)**.
  - `generateItem` swallows that error as `llm_error`, which is why there are no `lesson_rejections` rows and the stats read `failed:24`.
  - The same 402 has been crashing `news_ingest` (every hour since 07:17 UTC) and `discover_agent` (12:37 UTC).
- **A second blocker sits behind the 402.** Topping up the credits alone will not fill the library.
  - `lesson_library` has **0 rows ever**.
  - On 8 Dec, while OpenRouter still worked, all 366 generated items were rejected: 365 by the rule checks, 1 unreadable reply.
  - The cause is a mismatch between the generation prompt and `lesson_checks.ts`. The model repeats the answer inside `accepted` (`accepted_duplicate`, about 300 rows) and leaves `prompt` empty on `tf` / `translate` questions (`q2.prompt:missing`, 259 rows).
  - Until this is fixed, nothing a guest can open in Learn has AI-made content, and core packs stay empty.
- **`CONFIG.languages.fr.lexiconVersion` is `null` while the database has `lexicon_version = 1`.**
  - Effect: `lexicon` answers `lexiconVersion: null`, `enrich` does not lemma-profile videos, and level versions and lesson items get no band profile.
  - It is not the pack_pregen cause, but it should be fixed in the same deploy.
- **Tests on main all pass except the Deno type check:**
  - iOS harness: 1622 tests passed.
  - Backend: 652/652 tests pass under the Node shim and under `deno test --no-check`. `deno task test` / `deno task check` stop on 3 TypeScript `BufferSource` errors.
  - Node smoke script: 1 stale expected value.
  - Lints and `sync_feed_fixtures.py --check`: pass.
- **Live health beyond OpenRouter:**
  - Supadata's 100-credit daily cap was spent by 07:31 UTC, so 3,808 French candidate videos are waiting and `captions` returned 503 187 times in the last 24h.
  - French `feed_ready` is `false`.
  - A leftover `tmp_lexicon_load` function and three legacy functions are still deployed.
- **A guest on today's main build** gets a working French feed and bundled lessons. Talk, Speak, Kiri, word-tap glosses and caption translation all fail with "not available in this build" instead of "sign in". With the 402, Kiri is also broken for signed-in users.

## 2. Items

| Item | Status | Evidence | Conflicts / dependencies |
|---|---|---|---|
| iOS harness on main | done | `bash ios/tools/linuxbuild/run.sh`: `Build complete (206.95s)`, `1622 tests in 117 suites passed`, 0 errors, 0 warnings | — |
| Backend unit tests | partial | Node shim `backend/tools/node-test-shim/run.mjs`: **652 passed, 0 failed**. `deno test --no-check tests/`: 652 passed. `deno task test` and `deno task check` **FAIL** on Deno 2.9.9 and 2.5.6 with 3× TS2769/TS2345 `Uint8Array<ArrayBufferLike>` → `BufferSource` errors, at `_shared/apple_auth.ts:81`, `tests/apple_auth_test.ts:76` and `tests/support/fixtures.ts:37`. No Deno version is pinned. | Fix is about 0.5 h (cast to `Uint8Array<ArrayBuffer>` or `.buffer`) |
| Node smoke | broken (test only) | `smoke.mjs:136` expects `allowance` 6690 but gets 6090. The expected value is likely stale after a quota change (not confirmed). | — |
| Lints | done | `foundation_lint`: 0 files. `import_lint`: 0 violations. `language_lint`: clean (57 files, 5 baselined). `privacy_manifest_lint`: 0 problems. | — |
| `sync_feed_fixtures.py --check` | done | `5 fixtures in step (contract v2)` | — |
| Other verifier checks | done | `validate_foundation_content.py --full`: 117 skills, 1426 items. `swiftc -parse`: 69 files OK. All 18 `pg-check/run_*.sh` exit 0 on Postgres 17. | — |
| pack_pregen fr bands 1–2 | broken | See §3 and the root-cause section. `ingest_runs` 15:33:27: `{packs:24,present:0,generated:0,failed:24}`. Edge logs show 2× `try_reserve_llm_spend` per pack with no `settle_llm_spend`. `function_logs` show `openrouter 402`. | Needs OpenRouter credits **and** the lesson-rules fix |
| Lesson library (all types) | broken | `lesson_library`: 0 rows. `lesson_rejections`: 365 `rules` + 1 `parse`, all `micro_lesson`, 8 Dec 19:20–23:41. `lesson_starter`: 14 runs `partial`, last `{failed:15, generated:0}`. | — |
| OpenRouter account | broken | `news_ingest failed: LlmError: openrouter 402` ×9 (07:17–15:17 UTC). `discover_agent failed: … 402` at 12:37. Small calls still pass sometimes: one settle at 12:37, which fits OpenRouter's "can only afford N tokens" 402. Two `news_ingest` 401s on 8 Dec were "closed by hand". | Owner must top up credits or raise the key limit |
| `ingest_runs` statuses (24h) | partial | ok: ingest 24, level_versions 144, news_quality 98, reverse 17, refresh 2, discover_agent 3. **`news_ingest`: 9 rows with status NULL** (crashed on 402 and never closed). `discover_agent`: 1 NULL row. `enrich`: 152 `partial` with `creditsLeftAtStart 1`, `processed 0`. `lesson_starter` last ran 8 Dec. | Runners should close their run row on a throw |
| `cron.job_run_details` | done | 571 succeeded and **0 failed** in 24h across 24 jobs. Failures show up inside the functions instead: `pg_net` returns 202 before the function fails. | — |
| Function errors (24h) | partial | `captions` 503 ×187: Supadata `rate_limited` plus the daily cap. `enrich` 403 ×5, `ingest` 403 ×2, `refresh` 403 ×1 (unauthenticated callers, expected). `lesson_starter` 400 ×2. `entitlements` 401 ×1. `transcript-proxy` 401 ×1. `feed` 98/98 returned 200. | — |
| Content volume, videos | partial | fr: **188 ready** (short 98 native-transcript + 26 none; clip 58 native + 6 none). **3,808 fr candidates** waiting for enrich. en: 50 ready shorts (transcripts pending or retry). | Supadata cap of about 100/day |
| Content volume, originals | partial | All originals are English source text: news 113, discover 12. Plus es 2, id 1, ru 1. fr level versions: **139 ready**, 8 failed. No fr-source originals. | Further news and discover are blocked by the 402 |
| Content volume, captions | partial | `video_captions` fr native 79. `video_ai_subtitles` 0. | Supadata |
| Content volume, lexicon | done | fr: 65,141 lemmas, 181,223 forms. Bands 1–7 are teachable (500/500/1000/1000/2000/3000/4000); band 8 has 53,141. `languages.fr.lexicon_version = 1`, **`feed_ready = false`**. | `config.ts` has `lexiconVersion: null` (§3, item 3) |
| Content volume, lesson items | missing | 0 | §3, items 1 and 2 |
| `official_items` | missing | 0 rows | — |
| `remote_config` | done | `kiri_chat` true, `speech` true, `smart_search` true, `news` true, `reverse_videos` true, `captions_overlay` true, `store_mode` **false**, `player_identity` "honest", `features` `{}`. The app reads no `features` key. | `store_mode` must be on for review (owner) |
| Deployed functions | partial | 39 deployed against the 35 expected. The extras are `tmp_lexicon_load` (`verify_jwt` true, created today, temporary loader) and the legacy `converse`, `gemini-converse` and `gemini-live-token`. `pack_pregen` v2 is a hand bundle "wave 5, a481fea"; I diffed its pack and library logic against main and found no difference. | Delete the extras (owner, write op) |
| Signed-out first open | done | `AppEntry.swift:83-95`. English → French only (`LanguagePair.swift:95-100`). No placement for guests. Sign-up prompt after about 60 s. | — |
| Feed | partial | `feed` v2 is public and works. If the pool fails, guests fall back to youtube-proxy (needs a sign-in) and then an empty curated list (`WatchCatalog.swift:134`). Result: "Nothing to show right now". | — |
| Watch | partial | Guests get one "For you" shelf. Categories need youtube-proxy (sign-in). Caption translation needs llm-proxy. | — |
| Read | partial | Beginners see 3 bundled pieces (`ReadingContent.swift:248-265`). News via `feed` v2 and `rewrite` works for guests. Glosses need a sign-in. | — |
| Learn | partial | Bundled `FoundationContent.json` works. AI questions and core packs are empty (library 0 rows). | §3, items 1 and 2 |
| Talk / Speak | broken (guest) | stt-proxy and speak-transcribe return 401 to guests, and the copy says "Live AI features aren't available in this build" (`TalkSupport.swift:36`). | — |
| Kiri | broken | Guests: llm-proxy 401 with the "isn't included in this build" banner (`ConverseView.swift:125`). Signed-in users: same OpenRouter key, so 402 now. `FeatureGate` is never used here. | OpenRouter |

## 3. Launch blockers (most severe first)

1. **OpenRouter returns 402 (credits exhausted) since 07:17 UTC on 9 Dec.**
   - Every backend LLM path is stopped: lessons, pack_pregen, lesson_starter, news_ingest, discover_agent, rewrite and level versions for new text, plus llm-proxy (Kiri, glosses, caption translation) for signed-in users.
   - Evidence: `function_logs` (`news_ingest failed: LlmError: openrouter 402`, ×9, 07:17→15:17; `discover_agent … 402` at 12:37). `llm_ledger` 9 Dec shows `piece` at 64 calls but only 6,983 prompt tokens; on 8 Dec it was 382 calls and 254,168 tokens.
   - Fix: the owner tops up OpenRouter or raises the key's credit limit. Daily spend was about $0.70 on 8 Dec and about $0.58 on 9 Dec (`llm_ledger`), well under the $5 `llmDailyBudgetMicroUsd`.
2. **Lesson generation can never pass its own rule checks.**
   - `lesson_library` has 0 rows, and all 366 attempts on 8 Dec were rejected.
   - Top problems in `lesson_rejections`:

     | Problem | Count |
     |---|---|
     | `q4:accepted_duplicate` | 300 |
     | `q3:accepted_duplicate` | 296 |
     | `q2.prompt:missing` | 259 |
     | `q3:answer_in_intro_example` | 204 |
     | `q4:close_enough_duplicate` | 198 |
     | `q4.statement:missing` | 184 |

   - Sample candidate: a `tf` question with `"prompt":""` and only a `statement`, and a `fill_blank` with `"answer":"C'est","accepted":["C'est"]`.
   - The prompt (`_shared/lesson_prompts.ts:37-45`) never says that `prompt` is required for every kind, or that `accepted` / `closeEnough` must not repeat the answer. The checker (`_shared/lesson_checks.ts:98,132-147`) rejects both.
   - This blocks the core-words track for guests, AI lesson questions and `lesson_starter`. No `word_pack` has ever reached the rules stage, so pack-specific failures are still unknown.
3. **pack_pregen has not produced any packs.** It depends on items 1 and 2. Re-run it after both are fixed:

   ```
   POST pack_pregen?wait=1 {"language":"fr","bands":[1,2]}
   ```

   Expected result: `generated` > 0. `maxPerRun` is 24, so it needs about 1 run per 24 packs.
4. **Guests are shown AI surfaces that can only fail.** Talk, Speak, Kiri, feed scene cards, word-tap glosses and caption translation. The wording "not available in this build" also reads like a broken app to App Review. `hasKey` is `ProxyClient.isAvailable`, not "signed in".
5. **`deno task check` fails on main** (3 type errors). CI or the deploy gate would refuse it, and the wave-5 verifier's "check passes" is not reproducible today.
6. **French content throughput is limited by Supadata.** The 100-credit cap is spent by 07:31 UTC every day, leaving 188 ready videos against 3,808 waiting. `captions` returned 503 187 times today. Kids content and other launch languages will need far more.
7. **`news_ingest` and `discover_agent` leave `ingest_runs` rows open** (status NULL) when the LLM throws. That hides failures from any dashboard based on status.
8. **`tmp_lexicon_load` and the legacy `converse` / `gemini-*` functions are still deployed.** This is extra attack surface. `tmp_lexicon_load` does have `verify_jwt` on.

## Root cause in detail: `pack_pregen` `{packs:24, present:0, generated:0, failed:24}`

How each step of the run (15:33:27–15:33:37 UTC, `ingest_runs`) was established from edge logs (`source='edge_logs'`) and code:

1. `trackPage` read `lemmas` band 1 (`offset=0&limit=60`) and band 2. That gave 24 packs, `core:fr:1.2.3.4.5` and so on.
2. For each pack, `getItem` → `getCorePackItem`:
   - `GET lemmas?id=in.(1,2,3,4,5)`: `resolveCorePack` succeeded. If it had not, `getCorePackItem` would return `pack_not_found` before making any further request.
   - `POST rpc/lesson_candidates`: no saved item.
   - `generationAllowed(userId=null)` returns `no_shared_item` (`lesson_library.ts:271`), as designed.
3. Back in `runPackPregen`:
   - `GET lemmas?id=in.(…)`: the second `resolveCorePack`, which succeeds.
   - `rpc/consume_daily_counter`: `lesson_generate` returns true.
4. `generateItem` (`lesson_library.ts:204-215`) makes `maxAttempts` = 2 calls to `deps.llm.complete({task:"piece"})`.
   - Each call logs a `rpc/try_reserve_llm_spend` (true; otherwise the run stops with `budget`).
   - Each `OpenRouterClient.complete` then throws `LlmError("openrouter 402")` about 50–130 ms later.
   - `MeteredLlm` never calls `settle_llm_spend` (no settle rows in that minute, against 1:1 reserve/settle before 07:17).
   - `generateItem` catches the error as `problems=["llm_error"]` and records **no rejection and no log line**.
   - After 2 attempts it returns `generation_failed`, which `runPackPregen` counts as `failed`.

The 402 itself comes from the same client in the same window (`news_ingest`, `discover_agent` function_logs). OpenRouter answers 402 when the remaining credit cannot cover `max_tokens`. That explains why `piece` (1400 tokens) always fails while an occasional small call still settles.

The deployed `pack_pregen` (v2, hand bundle "wave 5, a481fea") has the same `runPackPregen`, `getCorePackItem`, `generationAllowed`, `resolveCorePack`, `SupabaseCorePacks` and `OpenRouterClient` as main. I checked this from the bundle text.

**Fix. Do not deploy from this audit; this is the recommended order:**
1. Owner: top up OpenRouter credits or raise the key limit. Then confirm with one `news_ingest` run: an `ingest_runs` row with status `ok`.
2. Code: the lesson-rules fix (item R2 in §5). Without it, packs will fail at the `rules` stage next.
3. Code: make failures visible. `generateItem` should record a rejection with stage `llm` (or log the `LlmError` status), and `PackPregenStats` should count the reasons.
4. Code: set `CONFIG.languages.fr.lexiconVersion: 1` (`_shared/config.ts:68`) to match `languages.lexicon_version = 1`, then redeploy `lexicon`, `enrich`, `feed`, `level_versions`, `rewrite`, `lessons`, `pack_pregen` and `lesson_starter`.
5. Re-run `pack_pregen` for fr bands 1–2, plus `natives` beyond `en` if wanted (each native multiplies the cost).

## 4. Owner decisions

1. **OpenRouter funding:** top up now, and set a credit floor or alert. The key has already failed twice: a 401 on 8 Dec and a 402 on 9 Dec.
2. **The writer model for lessons.** It is `openai/gpt-4o-mini` today. Even with the prompt fixed, a stronger writer such as `gpt-4o` or `claude-*` for `piece` may be needed to pass the judge. That is a cost decision. The `data_collection: "deny"` routing must still have an endpoint for the chosen model.
3. **A Supadata plan or cap.** The 100-credit daily cap makes 3,808 French candidates take more than 5 weeks to clear. Buy more credits, or rely on native YouTube captions only.
4. **Guest access to AI.** Either allow guests a small metered allowance through llm-proxy (glosses at least), or hide and replace every AI surface with a sign-in prompt for guests.
5. **Deleting the leftover functions:** `tmp_lexicon_load`, `converse`, `gemini-converse`, `gemini-live-token`.
6. **`store_mode`** is `false` live. Decide when to turn it on for App Review (`Tuning.storeModeForcedOnAppStore` is true in code).

## 5. Recommended work

| # | Title | Detail | Hours | Depends on | Files / dirs |
|---|---|---|---|---|---|
| R1 | Restore OpenRouter (owner) | Top up credits, then verify with one `news_ingest` run. | 0.2 (owner) | — | — |
| R2 | Make lesson generation pass its own rules | (a) `lesson_prompts.ts`: state that `prompt` is required for every kind (a short instruction in the learner's language for `tf` / `translate`), that `accepted` / `closeEnough` must never repeat `answer` or each other, that `closeEnough` must contain the answer, and that the intro example must not contain any question's answer. Add one valid JSON example per kind. (b) In `readGenerated`, a deterministic cleanup before the checks: drop `accepted` / `closeEnough` entries whose `normalizeAnswer` equals the answer or an earlier entry. This is safe, because it removes duplicates and invents no text. (c) Unit tests that replay the 8 Dec rejection shapes as fixtures. (d) Replay about 20 stored `lesson_rejections.candidate` rows through the new reader and checks offline to measure the pass rate. Bump `promptVersion`. | 4 | — | `backend/supabase/functions/_shared/lesson_prompts.ts`, `lesson_generate*.ts` / `readGenerated`, `lesson_checks.ts`, `tests/lesson_*` |
| R3 | Observability for LLM failures | `generateItem`: on an `LlmError`, `recordRejection({stage:"llm", problems:["llm_error:<status>"]})` or `console.error`. `pack_pregen` / `lesson_starter` stats: count failures by reason. `news_ingest` / `discover_agent`: `finishRun(…,"error",{error})` in a `catch` so rows never stay NULL. Optionally, a remote alert when `reserves - settles > N` per hour. | 2 | — | `_shared/lesson_library.ts`, `_shared/pack_pregen.ts`, `news_ingest/`, `discover_agent/`, `_shared/runtime.ts` |
| R4 | Set fr `lexiconVersion: 1` | `_shared/config.ts:68`. Check `lexicon_api` / `feed` tests with a version set. After deploy, backfill the video lexicon profile (the enrich path) and set `feed_ready` when the gate allows. | 1 | Deploy | `_shared/config.ts`, `tests/*lexicon*` |
| R5 | Deploy and re-run (lead) | Deploy R2–R4. Run `lesson_starter`, then `pack_pregen` fr bands 1–2 until `present = 24`. Spot-check items in the app. | 1.5 | R1–R4 | — (ops) |
| R6 | Fix the Deno type errors | Use `new Uint8Array(buf)` or an `as BufferSource` cast at the 3 sites. Pin the Deno version in `deno.json` / docs. | 0.5 | — | `_shared/apple_auth.ts`, `tests/apple_auth_test.ts`, `tests/support/fixtures.ts` |
| R7 | Fix the Node smoke expectation | Recompute the `allowance` expectation from config (6090) rather than a literal. | 0.3 | — | `backend/tools/node-test-shim/smoke.mjs` |
| R8 | Guest AI surfaces | Make `hasKey` mean "signed in, or a guest allowance exists". Route Talk, Speak, Kiri, scene cards, glosses and caption translate to `FeatureGate`'s account prompt. Replace the "not available in this build" copy with a sign-in call to action. Don't compose scene or Say-it cards for guests. | 4 | Owner decision 4 | `ios/Okiri/Services/TalkSupport.swift`, `Views/ConverseView.swift`, `Services/StoreMode.swift`, `Services/FeedModel.swift:509`, `Services/TranslationService.swift`, `Services/FeatureGate.swift` |
| R9 | Guest feed fallback | When `feed` v2 fails for a guest, retry it once and then show a bundled starter set of video ids instead of the empty `WatchCatalog`. | 2 | — | `ios/Okiri/Services/PoolFeedService.swift`, `Models/WatchCatalog.swift` |
| R10 | Remove leftover functions (owner or lead, write op) | Delete `tmp_lexicon_load`, `converse`, `gemini-converse`, `gemini-live-token` after confirming no client calls them (`grep` in `ios/`). | 0.3 | Owner decision 5 | — |
| R11 | Supadata throughput | Prefer native YouTube captions (already done for 79 videos). Raise the cap after the owner's decision. Order enrich by `starter_band` so the first-open pool fills first. | 2 | Owner decision 3 | `enrich/`, `_shared/config.ts` (`proxy.transcript`) |
| R12 | Check for key leakage in the Rork build | Confirm the Rork env holds no `EXPO_PUBLIC_*` provider keys, because `Config.swift:36-55` `allValues` would ship them. | 0.3 (owner) | — | `ios/Okiri/Config.swift` |

These can run in parallel:
- R2 + R3 + R4 + R6 + R7 (backend, one integrator, or two if R2 is split from the rest).
- R8 + R9 (iOS).
- R1 / R10 / R11 / R12 (owner).

R5 follows R1–R4.

## What I could not verify

- **The 402 body.** I made no OpenRouter call: no key here, and no spending allowed. The status comes from the function logs. The "can only afford N tokens" detail is an inference from the pattern of small calls still settling.
- **Whether a stronger prompt alone gets gpt-4o-mini items past the judge.** No item has ever reached the judge stage.
- **Word-pack-specific rule failures.** No `word_pack` reply has ever reached the rules stage.
- **The iOS user walkthrough.** It comes from code reading (subagent), not from running a device build.
