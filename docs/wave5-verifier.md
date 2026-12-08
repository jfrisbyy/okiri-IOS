# Wave 5 verifier result (run wf_096bc3d6-688)

Next session: verify the tree matches, commit, fast-forward main, deploy per the lists below, run post-deploy steps, tell the owner to rebuild.

## summary
I verified all of wave 5 together. Every check passes, and I fixed four integration issues. The lead's WIP checkpoints (up to b547ee7) already contain all my edits.

**Checks**
- **iOS harness:** 1,620 tests in 117 suites passed, 0 errors, 0 warnings. It ran twice, the second time after my fixes (run.OIA3ef).
- **Backend tests:**
  - The Node shim passes 646 tests, 0 failed (baseline 530).
  - `deno task check` passes.
  - `deno task test` passes 646.
- **Lints:** import, foundation, language and privacy-manifest are all clean; `sync_feed_fixtures --check` is in step.
- **Content validator:** `--full` reports 117 skills and 1,426 items. 117 taxonomy concepts are still unwritten, which is reported for information and still exits 0.
- **`swiftc -parse`:** clean on all 67 Views and Components files plus ContentView and OkiriApp.
- **Ternaries:** no closure-valued ternary in any view, so there was nothing to fix.
- **pg-checks:** all 17 package checks pass.
- **Full migration chain:** I added a new check that applies 0002 to 0035 in order on a fresh Postgres 17, then applies 0029 onwards a second time, and it passes.
  - It uses stub pg_cron and pg_net extensions, so the cron blocks really run.
  - It skips 0001, the owner-only 0024 and the optional 0006 (pgvector, which is not in the image and not live).
  - `user_data_coverage()` shows nothing uncovered, and 24 cron jobs are set up.
  - The job list now includes reverse, news_quality and pack_pregen. The live job list is the old one, so 0030 dropping and re-adding it is safe.
- **Migration numbers:** 0029 to 0035 are unique with no gap, so nothing was renumbered.

**Contracts between packages, all consistent**
- The ids a card sends when you tap a source name (channel, outlet domain, okiri.app, stories.okiri.app) are exactly what the `source` function accepts, and FeedView sets `onOpenSource`.
- `nativeHeadline` and `targetLine` are filled by `feed` from `original_lines` and read by the card.
- `original_tone_flags` (0029) still works after 0034 adds the `tone_ok` column.
- Remote-config switch names match on the device, in the server config and in the 0032 seed. The TTS flags default to on when absent.
- There are no duplicate types or Tuning/config name clashes (the build and the type check would have failed).
- The events catalogue is in step.

**Fixes I made**
1. **Store mode now pauses the reverse job's subtitles.** Before, the hourly `reverse` job kept fetching YouTube caption text through Supadata while store mode was on. It now reads store mode from `remote_config_snapshot` and treats an unreadable config as on; ingest still runs. Test added in `reverse_test.ts`.
2. **Source pages hide reverse videos when they are switched off.** While the `reverse_videos` switch is off or store mode is on, a source page lists none, as the feed composes none. Test added in `SourcePageTests`.
3. **Reverse subtitle lines are tagged with the feed's language** instead of defaulting to French. Test added.
4. **Account deletion now removes per-learner daily counters.** 0035's `delete_user_data` deletes `daily_counters` rows whose kind ends with the account id (`tts_chars:<uuid>`, the two new TTS kinds, `lesson_user:<uuid>`, `news_demand:<uuid>`). This is asserted in `privacy_check.sql`; the privacy and account-deletion pg-checks still pass.

**Review findings that needed no change**
- No invented target-language text, no French names in UI copy and no secrets in the diff.
- No force unwraps (`try!`, `as!`) or `fatalError` in the new Swift.
- Every new endpoint is capped or requires the scheduler secret, and every new function has a config.toml entry and a deno check entry.
- `starter_review_queue` runs with the caller's permissions and is service role only.
- `translation_cache` live has RLS on and no policies, so the device's writes fail harmlessly.

**FE-1 fast simulation vs wave 4**

| Metric | Wave 4 | Now |
|---|---|---|
| A1–B1 comfort | 70.5% | 68.2% (below floor 0.3%) |
| Session success | 84.9% | 85.7% (placed learners 80.3–91.9%) |
| True beginner | 62.6% | 69.2% |
| Taste recall, session 1 | 6.0% | 6.0% |
| Taste recall, from session 3 | 11.1% | 14.0% |

- Other numbers: lowest media share 74.4%, learning share 18.2%, news share 16.3%, 12.9 topics per 20 cards, worst creator Gini 0.31.
- **Gates that pass:** G1, G2, G3a, G4 (component), G6, G7, G9, G10, G11a, G12, G14, G15, G16, G17, and G11b in ProfilingGateTests (17 of 18 runs).
- **G13** is checked only in the release build.
- **Still pending:** G3, G4 (absolute), G5, G8 and G17b.
- The 2.3-point comfort drop comes from the first-open mix. The true beginner's comfort share is 57.9%.

An integration appendix is at the end of `docs/feed-engine-build-plan.md`.

## filesChanged
- /home/user/okiri-IOS/backend/supabase/functions/_shared/reverse_job.ts
- /home/user/okiri-IOS/backend/supabase/functions/_shared/reverse_store.ts
- /home/user/okiri-IOS/backend/supabase/functions/tests/reverse_test.ts
- /home/user/okiri-IOS/backend/migrations/0035_privacy_retention.sql
- /home/user/okiri-IOS/backend/tools/pg-check/privacy_check.sql
- /home/user/okiri-IOS/backend/tools/pg-check/run_full_chain_check.sh (new)
- /home/user/okiri-IOS/backend/tools/pg-check/ext_stubs/pg_cron.control (new)
- /home/user/okiri-IOS/backend/tools/pg-check/ext_stubs/pg_cron--1.0.sql (new)
- /home/user/okiri-IOS/backend/tools/pg-check/ext_stubs/pg_net.control (new)
- /home/user/okiri-IOS/backend/tools/pg-check/ext_stubs/pg_net--1.0.sql (new)
- /home/user/okiri-IOS/backend/tools/pg-check/ext_stubs/vault_stub.sql (new)
- /home/user/okiri-IOS/ios/Okiri/Services/SourcePage.swift
- /home/user/okiri-IOS/ios/Okiri/Services/FeedModel+SourcePage.swift
- /home/user/okiri-IOS/ios/Okiri/Views/SourcePageView.swift
- /home/user/okiri-IOS/ios/Okiri/Services/ReverseVideos.swift
- /home/user/okiri-IOS/ios/OkiriTests/SourcePageTests.swift
- /home/user/okiri-IOS/ios/OkiriTests/ReverseVideoTests.swift
- /home/user/okiri-IOS/docs/feed-engine-build-plan.md

## migrations
- Apply in this order: 0029_first_open.sql, 0030_reverse_videos.sql, 0031_source_pages.sql (needs 0030), 0032_remote_config.sql (needs 0023), 0033_tts_shared_cache.sql, then 0034_news_quality.sql (needs 0029, 0030 and 0033), then 0035_privacy_retention.sql (needs 0028 and 0022).
- All seven are additive and re-runnable. Do not apply 0024 (owner approval only).
- 0035 was changed during integration: delete_user_data now also deletes the per-learner daily_counters rows whose kind ends in ':<user uuid>'.
- Whole chain checked on a fresh Postgres 17: bash backend/tools/pg-check/run_full_chain_check.sh. The per-package checks are the run_*_check.sh scripts in the same folder (17, all passing).

## functionsToDeploy
- Order: (1) apply migrations 0029 to 0033; (2) deploy every function below; (3) apply 0034, then 0035. 0034 must come after news_quality and feed are live, because once it is applied the feed serves only news that news_quality has judged.
- New functions (config.toml has verify_jwt = false and they are in deno.json's check task): source, remote-config, reverse, news_quality, pack_pregen.
- Bundles that changed through _shared/config.ts and other shared files: feed, captions, enrich, ingest, refresh, search, events, follows, lexicon, lessons, lesson_starter, level_versions, rewrite, originals, discover_agent, news_ingest, web-search, llm-proxy, tts-proxy, transcript-proxy, stt-proxy, speak-transcribe, speak-route, youtube-proxy, news-proxy, consent, entitlements, ai-report, delete-account, delete-install-data.
- Excluded as instructed: gemini-live-token (its bundle changed too). There is no converse or gemini-converse function in the tree.
- Deploy feed and events before shipping the wave 5 app build. The old feed rejects starterStage and reverseShare, and the old events function rejects source_page_open and the source_page follow surface.

## harness
iOS harness: 1,620 tests in 117 suites passed, 0 errors, 0 warnings, run twice (run.wNOgVi, then run.OIA3ef after my fixes). Node shim: 646 passed, 0 failed. deno task check: clean. deno task test: 646 passed. import_lint, foundation_lint, language_lint and privacy_manifest_lint all exit 0. sync_feed_fixtures --check: 5 fixtures in step. validate_foundation_content.py --full: OK, 117 skills and 1,426 items, exit 0 (117 concepts not yet written, reported for information). swiftc -parse on all 67 Views and Components files plus ContentView and OkiriApp: clean. All 17 pg-checks pass. The new run_full_chain_check.sh (0002 to 0035, wave 5 applied twice) passes with nothing uncovered. FE-1 fast suite: A1–B1 comfort 68.2% (wave 4: 70.5%); session success 85.7% (84.9%); true beginner 69.2% (62.6%); taste recall 6.0% in session 1 and 14.0% from session 3 (11.1%). G1, G2, G3a, G4 (component), G6, G7, G9, G10, G11a, G12, G14, G15, G16 and G17 pass; G11b passes in ProfilingGateTests; G13 is checked in the release build only; G3, G4 (absolute), G5, G8 and G17b are pending.

## openIssues
- G17b (the true beginner's session success) is still pending at 69.2% against a 75% floor. A1–B1 comfort fell 2.3 points to 68.2% because of the first-open mix, and the true beginner's comfort share is 57.9%. More beginner content beyond the starter set is needed.
- Nothing in the views is type-checked on Linux, only parsed. An Xcode or Rork build has to confirm the new views (FeedCardKit with AsyncImage phases and onLongPressGesture's onPressingChanged, StoreModeViews, SourcePageView, ReverseVideoViews), plus AVFoundation's DeviceVoices and the StoreKit check that decides whether a build is TestFlight or App Store.
- Checks that need a real device: playback with the new player origin (if YouTube errors 152/153 appear everywhere, set player_identity to legacy_origin remotely); store mode on an iPhone SE or mini (the 200 pt minimum, swipes, the CC button); the sign-up ask and the guest-to-account merge.
- The TTS shared tier can be abused by any signed-in account: it can have arbitrary text voiced on the quality model and stored in the public tts-cache bucket. Each account is limited by its existing 15,000 characters a day, but there is no separate per-user cap for shared misses, so about 20 accounts could use up the 300,000-character shared budget for the day. Not a regression against wave 4's caps, but a per-user cap on shared misses would be worth adding.
- When store mode is on, `captions` and `transcript-proxy` fail open: if the store-mode check cannot be read, the request is served. The reverse job I changed fails closed.
- Store mode still lets enrich use Supadata for pool analysis. Official Okiri videos get no Okiri subtitles when signed out. A clip_commentary official item is refused captions by the server.
- Opening a reverse video from a source page with store mode off goes through WatchPlayerView's normal caption path, not the AI subtitles (`variant=`), so the learner may see no Okiri subtitles there.
- Privacy: the shared translation_cache is still written by the device. Live it has RLS on and no policies, so the writes fail harmlessly and only 6 legacy rows exist. Conversation_messages holds 41 legacy conversation rows that the privacy policy contradicts (deleting them needs owner approval). The privacy policy needs lines for web-search going to Perplexity and for unplayable_reports.
- OpenRouter no-retention routing (data_collection deny) may refuse Perplexity sonar calls. After deploy, make one web-search and one discover_agent call. The escape hatch is the secret OPENROUTER_DATA_COLLECTION=allow, which weakens privacy policy §6.
- Content: there are no story originals live, no news image until news_quality runs, and the French lexicon is not loaded until seed_lexicon.sh runs. lexiconVersion for fr stays null on purpose.
- Not built: on-demand reverse subtitles for source pages; opening source pages from search or the Following list; podcast Listen mode; a pre-warmed TTS shared cache; chunking articles over 1,000 characters for TTS; transcript UI copy that still names French; nativeHeadline written for native languages other than English.
- The existing pg-checks stub pg_cron as a plain table. Only run_full_chain_check.sh runs the real guarded cron blocks against stub extensions.

## ownerDecisions
- ElevenLabs: the owner's notes say 'ElevenLabs voices on every plan', but TTS routing sends word taps and most learning cards to the device voice. To use stored ElevenLabs lines for word taps whatever the device voice, set ttsDeviceQualityForShortText to .premium.
- Approve deleting the 41 legacy conversation_messages rows, which contradict the privacy policy (a destructive change, so a separate OWNER_APPROVAL file).
- Decide the TTS shared tier policy: keep it open to every signed-in account, or add a per-user cap on shared misses.
- Approve news outlets (NEWS_QUALITY_CONFIG preferred and blocked domains, or news_sources.approved and blocked). Nothing is approved without the owner.
- Decide when to turn on remote_config.store_mode (App Store builds are forced into it whatever the server says) and whether to set player_identity to legacy_origin if playback fails on devices.
- For the beta, consider invite-only or CAPTCHA sign-up (security audit M5): every per-user cap is multiplied by cheap accounts.

## postDeployRuns
- 1. Apply 0029 to 0033. Then: select * from discover_candidates_v2('{"language":"fr","level":"A1","kinds":["discover","story"],"limit":10,"seed":1}'::jsonb); and select id, public, file_size_limit, allowed_mime_types from storage.buckets where id = 'tts-cache';
- 2. Deploy all the functions in the list. Then curl the remote-config function with the publishable key and expect v 1, storeMode false and playerIdentity honest.
- 3. Apply 0034, then 0035. Then: select * from public.user_data_coverage() where not covered; (expect no rows) and select jobname, schedule from cron.job order by 1; (expect reverse-videos, news-quality, okiri-prune-source-pages and the four new okiri-prune-* jobs).
- 4. POST news_quality?wait=1 with x-okiri-cron-secret and repeat until judged is 0. Then check verdicts: select page_kind, tone_ok, quality_ok, count(*) from originals where kind = 'news' group by 1, 2, 3;
- 5. POST reverse?wait=1 with x-okiri-cron-secret. Then: select * from ingest_runs where job = 'reverse' order by id desc limit 3; and read a sample of ready French rows in video_ai_subtitles before testers see them.
- 6. Load the French lexicon: DATABASE_URL=… bash backend/tools/lexicon/seed_lexicon.sh fr. Then POST pack_pregen?wait=1 with the body {"language":"fr","bands":[1,2],"packsPerBand":12,"natives":["en"]} and repeat until generated is 0.
- 7. POST level_versions?wait=1, then news_quality?wait=1 again so headline lines cover the new versions. Optionally POST discover_agent?wait=1 to get stories.
- 8. Smoke test source with the publishable key and an x-okiri-install header: GET source?kind=video&id=<approved UC channel>&lang=fr&level=A2. Expect 3 units of kind source_page in quota_ledger on the first open and 0 on a repeat.
- 9. Smoke test tts-proxy: a signed-in POST with tier 'shared' returns x-okiri-tts generated, then hit on repeat. A body with no tier still returns audio.
- 10. Make one Kiri call (llm-proxy), one web-search and one discover_agent run, and confirm there is no OpenRouter 404 about the data policy.
- 11. Tomorrow, check every daily cron job, including the new prune jobs, shows a succeeded run in cron.job_run_details.

## backendTests
Node shim: 646 passed, 0 failed. deno task test: 646 passed. That is baseline 530 plus every package's tests plus my new reverse store-mode test. deno task check is clean. pg-checks: the 17 package scripts pass (account_deletion, availability, entitlements, feed_v2, first_open, follows, lesson_library, lexicon, measurement, news_quality, official, privacy, remote_config, reverse, source_pages, topics, tts_cache), and privacy_check now also asserts the per-learner counters are deleted. The new run_full_chain_check.sh applies 0002 to 0035 and then wave 5 again, and passes.
