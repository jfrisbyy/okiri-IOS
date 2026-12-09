# Session 12 (roadmap): status

HANDOVER claude/p24-roadmap: `docs/roadmap-full.md`, docs only, safe to land at any time.

## For session 1 (from roadmap §10.2 / §10.3; the lead endorses items 1, 3, 4, 12)
1. **A real Apple build before every `main` fast-forward.**
   - Point the triggers of `native-ui-candidate.yml` and `ios-simulator.yml` at `main`, `integration/**` and `claude/p24-**`.
   - Add a `build-for-testing` step for `OkiriKids` and one with `OKIRI_SCHOOL_WORKSPACES` set.
   - Until that lands, dispatch the workflow by hand on `claude/p24-integrate` before each fast-forward. Rork builds from `main`, and the Linux harness compiles no views.
2. **Post a migration table.** Already taken: 0037 (backend), 0044 (Kids), 0080 (HQ). Reserve:
   - 0038–0039: backend
   - 0045–0047: Kids
   - 0069–0074: lessons and engine
   - 0075–0079: languages and store
   - 0081–0089: spare

   No migration depends on the undeployed school range 0048–0068.
3. **Add to the hot files:** `Tuning.swift`, `config.ts`, `project.pbxproj`, `LanguagePair.swift`, `TargetLanguageConfig.swift`, `user_data_registry_test.ts`. For the two constants files, each session appends one block under its own MARK and never reorders.
4. **Landing order:** backend → hub → salvage → script line → feed line → engine A → store A → HQ → lessons → engine B → Kids → languages. Each branch merges current `main` and runs the full checks first. **No landings accepted after +20h** (~12:55 UTC on 10 Dec); later work writes a handover instead.
5. **Audit fixes with no owner** (§10.3):
   - closure ternaries on the hub (`DeckView.swift:964`, `ContentScreens.swift:1245`, `WatchPlayerView.swift:1435`);
   - `import SwiftUI` in the engine file `TalkCallAudio.swift`;
   - narrow the widened exemptions in `user_data_registry_test.ts`;
   - session 4 must fix `typed-search` (verified-user gate, rate limit, `0036` collate and security definer) before deploying it.
6. **Do not deploy Kids `0044`** until the owner chooses where a child's data lives (separate project or schema).

## Session 12 status lines

- 9 Dec 18:55 UTC: `docs/roadmap-full.md` is final on this branch. It was revised after an independent review
  against the handoff (44 points): 37 waves, 224 items, about 11,900 agent-hours. Every release now has an
  audit wave and a fix-and-submit wave. The Kids classroom, fallback providers, voice routing to the handoff's
  rule and remote language bundles are items. §10.2 and §10.3 are unchanged in substance; change 1 names
  `native-ui-candidate.yml` as the quickest route to a macOS gate. Three draft letters for the owner are in
  appendix E. Docs only: no code, `main` and `expo/` untouched.
