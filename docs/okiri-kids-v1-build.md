# Okiri Kids v1: the build (session 10, `claude/p24-kids`, 9–10 Dec 2026)

Scope comes from `docs/plan-24h.md` (Revision 1 row 10, §4 "Session 6: Okiri Kids v1"), built against
`docs/okiri-kids-spec.md`, `docs/kid-safe-voice-stack.md` and `docs/schools-and-age-bands-spec.md`.
This file is the contract the parallel work follows. The status and handover are in `docs/plan-24h-status.md`.

## 1. Hard rules (never break)

1. **No child data or audio to any third party.** Not ElevenLabs, not OpenRouter, not Google, not Apple's
   servers. Speech is recognised **on the device only** (`requiresOnDeviceRecognition = true`); where the
   device can't, the game falls back to taps. Audio is never recorded to disk or uploaded.
2. **No open AI chat and no free text from the child.** Every fox line is scripted and bundled. The only
   text fields in the app are in the parent area (behind the parental gate).
3. **No YouTube, no web views, no links, no search, no ads, no third-party SDKs** in Kids. Links,
   settings, purchases and the microphone permission sit behind the parental gate.
4. **Never invent target-language text.** Words and sentences come from the checked Foundation content
   (`ios/Okiri/Resources/FoundationContent.json`); rhymes are copied verbatim from a cited public-domain
   page. ElevenLabs may voice **our own pre-written text** server-side later; nothing child-related is sent.
5. **Bounded sessions.** Today's adventure is 6–10 steps, then the fox goes to sleep. No streaks, no
   streak loss, no countdowns, no "one more", no notifications to the child.
6. Never touch `expo/`, `main` or the 18+ app's hot files. Kids code lives in `ios/OkiriKids/`,
   `ios/OkiriKidsTests/`, `ios/tools/kidsbuild/`, `ios/tools/kids*`, `backend/supabase/functions/kids/`,
   `backend/supabase/functions/_shared/kids_*`/`family_*` and its own migration.

These are enforced by `ios/tools/kids_safety_lint.py` (runs with every Kids harness run).

## 2. Layout

```
ios/OkiriKids/
  Engine/      view-free, Foundation-only; compiled and tested on Linux by ios/tools/kidsbuild
  Platform/    iOS-only services: audio (bundled files + AVSpeechSynthesizer fallback), on-device speech,
               the @Observable app model, persistence location
  Views/       SwiftUI; thin. Views/Parent/ is the only place with TextField, Link or openURL
  Resources/   KidsContent-<lang>.json, PrivacyInfo.xcprivacy
  Assets.xcassets  AppIcon, FoxPoses (the old 12-pose sheet, placeholder until the owner approves a
               canonical sheet; decision K2)
ios/OkiriKidsTests/   Swift Testing suites for Engine/
ios/tools/kidsbuild/  the Kids Linux harness (run.sh, Package.swift, kids-engine-files.txt)
ios/tools/kids/       content build script (FoundationContent + Wikisource → KidsContent-fr.json)
```

The Xcode project gains two targets, `OkiriKids` and `OkiriKidsTests`, each on its own synchronized
folder. Bundle ID placeholder `app.rork.apgxcsnbqfp5hbx27xamf.kids` until the owner gives the real one.
The Kids target has **no package dependencies** (the lint checks the project file).

## 3. Engine API (Engine/)

| File | What it does |
|---|---|
| `KidsModels.swift` | Shared types (bands, content pack, profile, activities, adventure, evidence) |
| `KidsTuning.swift` | Every constant: adventure lengths per band, daily limits 15/20/25, mastery rule, gate settings |
| `KidsContentLoader.swift` | Decode + validate a pack (ids unique, sources present, band-fit, blocks rebuild the sentence) |
| `KidsMastery.swift` | Per-word evidence → state (new / seen / practising / proven). Proven = correct recognition AND correct recall on ≥ 2 distinct days. Due ordering for the composer |
| `AdventureComposer.swift` | Deterministic (profile + day seed) Today's adventure: band recipe, words due first, new words capped, a rhyme, a sleep ending. No taste ranking |
| `KidsGames.swift` | Pure round builders/state machines: listen-and-tap rounds, memory-match deck, sentence blocks, teach-the-fox, sing-along drop-outs, home hunt prompts |
| `KidsColouring.swift` | Colouring pages (4–9, practice): our own pages, region → pack word, which pages a pack/band can play, palette from the pack's colour words; drawing is in `Views/Games/ColouringView.swift` |
| `KidsSimonSays.swift` | Simon says (4–9, practice): rounds from the pack's optional `commands`, else body words in the pack; no lives, no timer, a wrong tap is a giggle |
| `KidsSpeechMatcher.swift` | Lenient closed-set match of an on-device transcript to the expected answer(s); never a score |
| `KidsSession.swift` | Session state machine: start → steps → sleep; time used; limit / quiet hours → sleep; extra play |
| `KidsTimeLimits.swift` | Parent controls: daily minutes by band, quiet hours, extra play, mic, guided talk, bedtime |
| `KidsRewards.swift` | Sticker book; "days we played this week" (fills up, quietly resets weekly; never shows a loss) |
| `ParentalGate.swift` | Adult-level challenge generator + verifier + short lockout; PIN set/verify (salted hash) |
| `KidsProgressStore.swift` | Codable family state (profiles, evidence, rewards, controls, minutes) + a file store protocol |
| `ParentSummary.swift` | What a parent sees: words proven, songs learned, stories finished, minutes per day |
| `KidsLearnTogether.swift` | Learn-together (spec §5.7): the session flag, the turn-taking state machine (`KidsTurns`: child first; a grown-up's answers are never recorded), the grown-up's hint line and heritage "use these at home" words from pack data, and a weekly count of starts |

## 4. Backend (main project, Kids-only schema, decision K1 noted)

- Migration `0044_kids_family.sql` (wave-8 reserved range 0044–0047; the integrator may renumber):
  schema `kids`, RLS on, grants revoked from anon/authenticated, service-role access only through the
  `kids` function; families, child profiles, controls, device pairings, consent records, daily progress
  aggregates (counts only), 90-day retention for per-day rows, deletion through `delete_user_data`.
- Function `kids` (`backend/supabase/functions/kids/index.ts`) wiring the s09 library
  (`_shared/kids_*.ts`) and s08's family half (`_shared/family_*.ts`, `functions/family/*`) with
  Postgres adapters. Parent calls need a signed-in adult. Devices pair with a short-lived code. Parent
  toggles are enforced server-side.
- K1 (separate Supabase project) stays an owner decision; the schema is self-contained so it can move.

## 5. Owner decisions this build assumes (reversible)

- **K1:** Kids-only schema in the main project for v1.
- **K2:** the fox stays nameless in the app ("the fox") and uses the old pose sheet until the owner
  picks a name and approves a canonical sheet.
- **K3:** v1 needs no verifiable parental consent: nothing personal leaves the device unless a parent
  signs in and pairs; the s08 consent records are wired but the pairing flow only needs a signed-in adult.
- Launch language: French first (the only language with checked Foundation content).
- Voices: v1 plays bundled audio when present, else the iPhone's on-device voice. No network TTS.
