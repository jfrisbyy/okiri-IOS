# Content-pack languages: how C2 content reaches the app, and what still gates each language

Codex integration session, 9 December 2026 (`claude/p24-codex-integration`). This page is the reference for the
per-language Foundation loader and for the steps that make a language learnable. **No language is switched on by
anything described here. French is unchanged.**

## The path from authored content to the app

```
content/foundation/<code>.json  +  content/foundation/_maps/<code>.md      (Codex C2: skills, items, probes; pinned map)
        │  content/foundation/tools/build_target_pack.py
        ▼
target-pack manifest (schema 1: concepts with items and teaching, probes, prompts, registration, admission evidence)
        │  backend/tools/target-pack/import_pack.py  dry-run → stage → activate → export / admission-profile
        ▼
active export (scratch only)                         admission profile (TargetLanguageProfile JSON)
        │  ios/tools/content-staging/import_foundation_pack.py
        ▼
ios/Okiri/Resources/FoundationContent.<code>.<variety>.json     (target-qualified: its own concept map per skill)
        │  FoundationContentLoader.file(for:)  →  LanguageCurriculum
        ▼
AppStore reads the active language's map, items, probes and placement bank from its pack
```

One command does the whole chain and one checks it:

```sh
python3 content/foundation/tools/bundle_pack.py es            # write the bundled file
python3 content/foundation/tools/bundle_pack.py es --check    # the bundled file and the Swift profile are in step
python3 content/foundation/tools/bundle_pack.py es --profile  # print the admission profile to copy into Swift
```

This is the script line's target-pack pipeline, not a new one: C2 packs are converted into its manifest format so
they are validated, staged and projected like any other pack. Differences from a media pack: no assets, sources,
cues or starter items; only `placement` is declared as a capability; probe ids lose their dot
(`noun-gender.p1` → `noun-gender-p1`) because table ids allow none (item ids keep theirs).

**Nothing is registered on the server.** `backend/supabase/functions/_shared/active_target_packs.json` stays
empty: writing a pack there registers the target with the Edge Functions, which is part of switching it on.

## Spanish B1 (Codex C6)

`content/foundation/es-b1.json` (49 skills, 490 items, 147 probes; Codex C6 at `d95f371`, SHA-256 `b49a6e3c…` as published; `1ac31fe2…` here after the Q4 corrections) is
loaded through the same path. `build_target_pack.py` appends a language's `<code>-b1.json` after its A1–A2 skills
when the language is named in `B1_PACKS` (Spanish only: the German and Italian B1 files are drafts and stay on the
Codex branch). It runs `validate_language_content.py … --level B1 --full`, which proves every B1 skill's A1/A2
foundations are authored in the sibling pack, and refuses a B1 skill whose map prerequisite has no authored
skill. The Spanish pack is content version 2: 152 concepts in the order A1, A2, B1; 42 of the 49 B1 concepts name
an A1 or A2 prerequisite directly and the other 7 reach one through another B1 concept. B1 concepts are in the
record and the placement bank; they are not in the first-run spine or the bridge seeded when reading opens
(both stop at A2, as for French). The pack profile's `packVersion` is `2`; nothing else about Spanish's gate changed.

## What changed in the app

- **`ios/Okiri/Services/LanguageCurriculum.swift`** (new): one language's concept map and content, built from a
  target-qualified file. Concept ids, levels, names, prerequisites are that language's; the A1 vocabulary and
  grammar concepts are its "basics"; a skill whose items are all `testable: false` is recognition-only.
- **`AppStore`** (hot file; one stored-state block and one extension, both under
  `MARK: - Codex integration: per-language curriculum`, plus one-line substitutions at the call sites): the
  active language's pack, when it has one, supplies the record's concepts, the seeding content, probes, skill
  cards, the placement identity and bank, the content refresh of seeded cards, and the tag lexicon. French takes
  the old path at every site. A language with no pack behaves exactly as before.
- **`LessonAssembler`, `FeedPractice`, `DeckView`, `RetentionView`**: skill cards come from
  `store.curriculumTeaching(for:)`.
- **`TargetLanguageConfig`**: Spanish declares `conceptMap` and carries its pack's admission profile; Polish,
  Turkish and Indonesian gain gated configs (`codexGated`), mirrored in `CONFIG.gatedLanguages`.
- **`ios/tools/languages/acceptance.py`**: R7 now also requires the bundled pack file behind a declared concept
  map; the parser reads `codexGated`.
- **Tests:** `ios/OkiriTests/LanguageCurriculumTests.swift` (the shipped Spanish pack, a synthetic pack through
  the store, French and pack-less languages untouched, language switching, content refresh, the gate).

**Still French-only in the engine** (not reached by a pack language's core loop, listed so nobody assumes
otherwise): `ConjugationCard`, `CodeSwitchSegmenter.bundled`, `HeuristicTagger.taxonomyIds`,
`GuestMigration` and `LearnerProfileStore` (seed and refresh with the French taxonomy), `GraderLanguageRules`
(French elision and accent rules), the bundled speaking prompts, `FoundationCurriculum.fallbackGaps`, and
`LanguageOffer.authoredContentLanguageCode` (Speak feedback gating reads it). The Kids pack is French.

## The three keys to a learnable language

1. **Runtime gate R1–R7 green** in `python3 ios/tools/languages/acceptance.py --lang <code>`.
2. **Admission evidence**: every surface in `TargetSurface.activationRequirements` (placement, content, source
   selection, keyboard, grading, layout, review) measured `ready` in the pack's profile. The profile written
   today says what is true: authored and AI-reviewed, nothing run on a device, so `TargetAdmission` returns
   `blocked` and the picker shows the language as coming soon even if someone adds it to the registry. Two of
   these cannot become `ready` from text alone under the target-pack rules: `content` needs starter items and
   `sourceSelection` needs reviewed cues.
3. **The owner's move**: the config goes from `gated` to `shipped` in `TargetLanguageConfig.swift` and from
   `gatedLanguages` to `languages` in `config.ts`, and the pack's export is written to `active_target_packs.json`.

## Where each C2 language stands (this tree, 9 December 2026)

| Language | R1 device | R2 server | R3 lexicon | R4 TTS | R5 STT | R6 seeds | R7 content | Pack bundled | Vocabulary gate | Admission | Learnable |
|---|---|---|---|---|---|---|---|---|---|---|---|
| fr | pass | pass | pass | pass | pass | pass | pass | bundled curriculum | n/a | available | **yes (shipped)** |
| es | pass | pass | **fail** | pass | pass | pass | pass | yes (A1–B1) | closed (Codex) | blocked: no ready evidence | no |
| de | pass | pass | **fail** | pass | pass | pass | **fail** | no | open: 274 flagged | no profile | no |
| it | pass | pass | **fail** | pass | pass | pass | **fail** | no | open: 250 flagged | no profile | no |
| pt-BR (`pt`) | pass | pass | **fail** | pass | pass | pass | **fail** | no | open: 204 flagged | no profile | no |
| nl | pass | pass | **fail** | pass | pass | pass | **fail** | no | open: 254 flagged | no profile | no |
| sv | pass | pass | **fail** | pass | pass | pass | **fail** | no | open: 349 flagged | no profile | no |
| pl | pass | pass | **fail** | pass | pass | pass | **fail** | no | open: 251 flagged | no profile | no |
| tr | pass | pass | **fail** | pass | pass | pass | **fail** | no | open: 165 flagged | no profile | no |
| id | pass | pass | **fail** | pass | pass | pass | **fail** | no | open: 194 flagged | no profile | no |

**Languages that pass the gate: French only.** Spanish is one check short on the runtime gate (R3: the lexicon
load, `docs/codex/lexicon-load-commands.md`) and then still blocked by admission evidence. The other eight packs
are not bundled: their vocabulary-level review has open rows (`docs/codex/C2-vocabulary-level-review.md`), and a
megabyte of unused content per language does not belong in the app. All eight convert and pass the pack
importer's dry run, so bundling one is `bundle_pack.py <code>` plus a profile and `capabilities: [.conceptMap]`
on its config.

## To promote Spanish (owner and lead decisions, in order)

1. Deploy steward loads the Spanish lexicon; set `lexiconVersion: 1` in `CONFIG.gatedLanguages.es` (R3).
2. Run Spanish on a device or simulator build with it added to a test registry: placement, a lesson, typed
   answers with accents and ñ, the review queue, layout. Record each result as `ready` (or not) in the
   `surfaces` block of `build_target_pack.py`, rebuild the pack as content version 2, and copy the new profile
   into `spanishPackProfile`.
3. Decide what `content` and `sourceSelection` mean for a language with no starter media yet: either supply
   starter items and cues, or change `TargetSurface.activationRequirements` for text-first languages (a product
   decision; not made here).
4. Move the config to `shipped` / `languages`, write the export to `active_target_packs.json`, add a tokenizer
   (`es-pending-v0` is a placeholder id), speech locales and feed sources.
