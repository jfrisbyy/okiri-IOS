# Script target admission

The pinned iOS and backend feed registries contain French. Both iOS entry paths previously used configuration presence as approval, and the first picker could only render the six enum-backed languages. The add-language path could switch to another configured code while the saved pair still named French.

Both pickers now use `LanguageOffer.options`. A configured row carries the outcome of `TargetAdmission.check` and shows its first blocking reason. New enrollment requires a versioned profile, an identified content pack and ready evidence for placement, content, exact source selection, IME/tiles, grading, layout and review. Adding or removing an optional analyser, approved reading, licensed trace, or speech route affects the relevant surface. A configured, previously learned target can still restore its existing record. French still uses its bundled personal curriculum. Its full FE-21 feed requirement remains unmet.

## Profile and handoff

- S06 supplies the target config and pack versions, reviewed provenance, script language tag/direction, analyser ID, feed capabilities and version-specific surface observations. Backend `LanguageConfig.targetProfile` mirrors the Codable iOS profile. Existing named backend requests still resolve through `CONFIG.languages`. S06 must connect reviewed lesson inventory and cross-check the server's `languages.feed_ready` and approved channels.
- S01 can read `AppStore.firstLaunchTargetOptions(native:)`, `addLanguageOptions` and `targetAdmission(code:effectiveConfig:)`. New target pairs store their language code while old pairs retain their existing encoding. Both picker taps recheck admission at activation.
- S00 can consume each `TargetSurfaceAdmission` for target, surface, versions, measured status and reason, and the applicable FE-19 switch. The `Access` decision takes release selection and authority from their owners. Those two decisions and the effective switch remain separate from measured readiness. The test replay uses synthetic release and class decisions because S00 release selection and its combined authority consumer are unavailable here.
- The synthetic fixture targets `ko`, with `synthetic-config-v1` and `synthetic-pack-v1`. The shared engineering text is `é😀 한글`, item `synthetic-item`, cue `cue-1`, revision `synthetic-r1`, half-open logical UTF-16 range `[5,9)` and exact substring `한글`. Omitting the pack version disables both picker rows. Adding that version and ready fixture evidence enables the generic route under explicit test opt-in. The published registry contains no such row.
- The speech replay passes versioned FE-19 responses through the iOS decoder and channel resolver. Changing `speech` from true to false disables the synthetic Speak surface while keeping the measured result and learner record. The same ready row is denied under a synthetic unselected release or unauthorized class context.

## Real target inventory

All eight lack a shipped iOS target profile and reviewed pack at the audited base. They are absent from both pickers. Placement/probes, target content, normal capture and graded review are blocked for each by those dependencies. The columns below refine that result. **Blocked** means the pinned route or required product input is absent. **Unverified** means the target behavior has no device or qualified production replay. The analyser and trace candidates are from the language briefs and do not establish review or shipping permission.

| Target | Source selection and segmentation | Readings | IME and tiles | Grading | Tracing and licence | Layout | Configured Speak journal / calls with English native |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Korean `ko` | Unverified live Hangul selection. Blocked Kiwi integration | Blocked reviewed romanisation/pronunciation cues | Unverified marked Hangul composition and final-consonant tiles | Blocked reviewed native variants and meaningful vowel/final contrasts | Blocked audited Hangul Writer medians | Unverified jamo clusters on device | Unavailable / unavailable |
| Russian `ru` | Unverified live Cyrillic selection. Blocked pymorphy3 integration | Blocked reviewed stress and romanisation | Unverified Cyrillic keyboard and letter tiles | Blocked reviewed stress/ё rules | Blocked authored medians | Unverified combining stress on device | Tagged own pipeline / unavailable |
| Hindi `hi` | Unverified live conjunct selection. Blocked rule-based analyser and Stanza check | Blocked reviewed romanisation | Unverified Devanagari IME and akshara tiles | Blocked reviewed matra and conjunct variants | Blocked authored, licensed medians | Unverified conjunct/matra shaping on device | Tagged own pipeline / unavailable |
| Greek `el` | Unverified live Greek selection. Blocked reviewed lookup analyser | Blocked reviewed romanisation | Unverified Greek keyboard and accent tiles | Blocked reviewed tonos and diaeresis policy | Blocked authored medians | Unverified accented upper/lowercase on device | Unavailable / unavailable |
| Japanese `ja` | Unverified no-space device selection. Blocked Sudachi and reviewed dictionary | Blocked reviewed furigana and romaji | Unverified marked kana conversion and reading tiles | Blocked reviewed kana/kanji readings and variants | Blocked reviewed KanjiVG derivative and notices | Unverified Japanese language-tagged Han glyphs | Tagged own pipeline / unavailable |
| Chinese `zh` | Unverified no-space device selection. Blocked segmenter and learner dictionary | Blocked reviewed pinyin ruby | Unverified marked pinyin conversion and character tiles | Blocked reviewed reading and tone variants | Blocked approved Make Me a Hanzi/AnimCJK derivative and notices | Unverified Simplified Chinese language-tagged Han glyphs | Unavailable / unavailable |
| Arabic `ar` | Unverified logical RTL drag. Blocked CAMeL segmentation integration | Blocked reviewed harakat and transliterations | Unverified Arabic IME, joined tiles and numeric input | Blocked reviewed diacritic and letter distinctions | Blocked authored, licensed medians | Unverified Arabic/Latin/digit visual order and logical drag | Unavailable / unavailable |
| Amharic `am` | Unverified fidel selection. Blocked approved morphology integration | Blocked reviewed fidel and labialization readings | Unverified Amharic IME and fidel tiles | Blocked reviewed labialization and punctuation policy | Blocked commercially cleared stroke medians | Unverified Ethiopic clusters and punctuation on device | Unavailable / unavailable |

The Speak column comes from the existing route resolver and is independent of enrollment, the `speech` switch, and provider quality. French resolves to tagged own-pipeline journal and ElevenLabs agent calls. No live provider is measured here.

## Remaining registration

The native language catalogue and names/flags for legacy coming-soon rows remain enum-backed. The release registry still explicitly selects shipped profiles. French still has bundled placement, Foundation content and starter files keyed to its own authored-content code. A real non-Latin activation depends on importing its approved starter/probes and exposing them to the corresponding consumers. A neutral tokenizer ID only preserves generic fallback. Optional analyser, tracing and reading implementations still need their own registered and verified assets. Device rendering, actual marked IME and the signed-in placement journey require the iOS runner and the reviewed target.

## S06 compatibility and the capture handoff

S05's source selection accepts the exact display cue and a half-open UTF-16 range in logical
order. A consumer should take text from a permitted cue projection, preserve its exact UTF-16 code units,
and bind the revision to the producer's item revision, edition ID and cue revision. The
replay encoded those three fields as a JSON tuple within the opaque text revision. A new
edition or revision invalidates the old range, even when its numbers still fit.

In a disposable worktree, S05 `663e3c7acf0e7883b041f62eccb32bdefaebd96f` and S06
`0177a0d3aa077dd5a495e9d4e1705a06136d688e` passed
`bash backend/tools/target-pack/verify.sh` and 664 tests in the backend Node CI runner.
A native Deno replay passed the shared synthetic Korean cue through S06's
`projectPackMedia` and S05's `sourceSpanText`, recovered the original UTF-16 substring,
rejected a changed revision and refused a withdrawn cue. The importer used synthetic French
and Esperanto fixtures. The checked-in active pack export had zero targets.

S07 can pass the resulting `SourceTextSpan` and `SourceTextCue` to
`CaptureDraft(selection:in:gloss:sourceTab:sourceLevel:note:)` and save through
`AppStore.capture`. This draft expects target-language display text, since saving
other-language source requires an approved target-language headword. It preserves the exact
cue and selection on the card. The existing learner record owns the save, and a stale
target or a modified selection is rejected before writing. The normal reader's selection
and save UI still needs the S07 adapter and a published reviewed cue. S07
`5cba2d1a568f452f2b3c83ded79f7f1f6c302f09` adds Library review-set scheduling. S01 supplies durable learner
evidence and target restoration, and S00 supplies the selected release scope.

## S05 verification

The Swift 6.2 Linux harness passed 328 Swift Testing cases in 15 suites and 3 layout
XCTest cases. The capture replay saves the exact original Korean fixture and its revision,
accepts committed `한글`, and rejects `헌글` and stale captures. The IME gate, reading-aid
lifecycle, optional tracing, generic picker model, and FE-19 switch decisions have
synthetic regression coverage. View parsing passed for the five changed SwiftUI files.
Actual marked-text composition, rendering, drag hit testing, placement and the signed-in
entry flow still require a reviewed target and an iPhone or simulator.

```sh
HARNESS_IMAGE=docker.io/library/swift:6.2-noble ios/tools/linuxbuild/run.sh \
  --scratch-path /tmp/okiri-swift-build --jobs 4 \
  --filter 'AnswerGraderTests|LanguagePlumbing|ReadCaptureTests|StrokeTracingTests|TargetAdmissionTests|MultiLanguageTests|Pass2RulesTests|PlacementFlowTests|NightDecisionsTests|LessonSessionTests|EntitlementResolverTests|FirstOpenTests|NotificationPlannerTests|ProfileAndProfilingTests'
```

## Producer checkpoint and policy replay

S06 `0ea5ea19ed77db5542b112ed0cb3a28c9e8b22a4` still exports zero active targets in
`active_target_packs.json` (schema version 1). S01 `77cf9c17296bea3dafedea6eeb8d80bfc79bbafc`
supplies target-scoped placement. S00 `c497ae7dea3fb4131562d04322ec1409d4257cf1`
adds the S12 simulator selection, with target release selection still pending.

A local Postgres 17 replay used S08 `9da8c1013c56924472624c730baf1d53ef3f6421`
with migration 0049 from S10 `8c64adaea65705ba666c6a84a1957a3c43df7608`. The command was
`PG_IMAGE=docker.io/library/postgres@sha256:97fb53376be3e4fb1a8a61421daa69dcc3bf2fa39bda3259f5245f9a455af1a9 bash backend/tools/pg-check/run_school_classroom_bridge_check.sh`
in a disposable export. The replay applied 0049 again after 0050, then appended three
`school_resolve_scope` checks to the producer's existing fixture with the authenticated
adult-student test actor. French was granted in active Class B, Korean in Class B returned
`OK403`, and French in archiving Class A returned `OK403`. This verifies the authority
input, separately from app enrollment and release selection.

On Deno, `handleRemoteConfig` returned HTTP 200 and contract v1 for synthetic snapshot
versions 3 and 4 with `speech` respectively true and false. The portable iOS test reads
the same responses through `RemoteConfigStore.refresh`. The signed-in portable route
test exercises the add-picker row, target switch, root placement choice, declared-beginner
action and return to the prior French level. Device display and a reviewed placement bank
remain separate gates.

## Overnight integration checkpoint

Reviewed producer tips for this replay were S01 `77cf9c17296bea3dafedea6eeb8d80bfc79bbafc`,
S06 `0ea5ea19ed77db5542b112ed0cb3a28c9e8b22a4`, and S07
`efc3e16e3ed3c40d6d17c8c12d16e73bd9d490ce`. S00 `c497ae7` selects S12's simulator
test and supplies no S05 release selection. The S06 active target export still has zero
entries.

- The shared Korean cue maps UTF-16 `[5,9)` to Swift Character `[3,5)`. The disposable
  adapter replay used the pinned S07 selection and validation implementation and
  round-tripped the exact decomposed units. It rejected an edited revision, normalized
  source bytes, another target or source, and replay into a different access scope. S07's
  Reader and Watch accept injected contextual sources. The product still needs a
  cue producer at those entry points. S07 owns that wiring and Library request and undo.
- The combined capture replay uses an isolated signed-in learner and S07's selection,
  attested gloss, save, and exact Library reopen. For the integration, keep S07's access
  and sense checks, stamp the contextual target on the saved card, and retain the original
  cue. Preserve S05 admission in the language switch and invalidate the S01 activation
  before changing targets. A legacy progress record without a saved learner language list
  inherits the legacy French scope.
- Foundation decoding and micro-lesson construction now carry reviewed worked-example
  readings. At the pinned S06 revision, the staging validator rejects synthetic probes for
  `$.concepts[0]["teaching"]` and `$.target.registration["targetProfile"]` with
  `INVALID_FIELD`. S06 owns validating and exporting these fields or an agreed equivalent.
  The default feed composition still reads the French teaching file. The disposable
  feed adapter uses S06's target-qualified loader and yields no teaching if that target
  has no installed pack. The projected-file diagnostic uses synthetic data.
- Tracing binds reviewed glyph metadata to an exact local SHA-256 and target. The shipped
  pack still needs a trace reference plus editorial review, glyph digests, source version,
  licence and attribution. Run the approved alternate order in the real tracing surface
  and then remove that asset to check placement and review.
- For an iPhone simulator built at the S05 tip, run
  `-only-testing:OkiriTests/AnswerGraderTests/lessonStageChecksUIKitMarkedTextBeforeRecordingAReview`
  on the `Okiri` scheme. The test mounts the normal lesson practice stage with a synthetic
  target, requires a UIKit marked range, checks zero reviews from Check and Done while
  marked, then requires one correct review after commit. Native keyboard choice and actual
  candidate confirmation still need an iOS keyboard pass. The existing S12 workflow remains
  Session 00's coordination surface.

### S06 profile export arrived

At S06 `616c57de14abd604509449abcf9e189d7b3e8e32`, `target.admission` is the importer input
for measured profile data. The importer emits `targetProfiles` next to the active pack
array and also offers the `admission-profile` command for one target. This replaces the
previous proposed registration-field input. The profile export remains available to
admission consumers even when that target's feed is disabled. The checked-in export
contains zero targets and zero profiles, and the optional reviewed teaching field and
the real cue producer remain outstanding.

On disposable combined commit `d248ff0d9d718d61c4880810e0c3f7a18f03a2c9`,
`bash backend/tools/target-pack/verify.sh` observed HTTP 400 before activation, 200 during
activation and 400 after withdrawal for each of feed, starter, lesson track and lesson
pack. The backend CI shim passed 664 tests. Frozen Deno type-checked those handlers and
the pack and language modules, and passed eight focused span and media projection tests.

The same pack and handler replay passed after S06
`9678b01a891308c83d1ab239bf9a29a2c7ac92aa` added compatibility for exports with no
profile array. Combined backend pin `185a8b902be2ead10e7644e1f3b7015109cb433b` also passed
the frozen Deno handler checks. The standalone Swift 6.2 decoder and app store used the
S06-generated synthetic Esperanto profile with config
`1-980fedbed13ad8dc410eec1f58b805ad83bf64de79de2239aab3e2363277bf84` and pack version
`1`. Its feed is disabled, but its profile still exports. Both picker models blocked the
target even under test opt-in because the producer omitted IME, grading, layout, and
review observations. The attempted switch preserved French, and the absent analyser
selected the neutral fallback.

A second S06-generated profile used pack version `2` and config
`1-ccfa30a102ce2a41f857dd49ce81b4ead40ed17070d011f2b63e8120ba1b1a42`. Under the
normal provenance policy both picker models kept this synthetic profile gated. With
explicit test opt-in, both picker models offered it. The first-launch choice selected
Esperanto, the signed-in addition entered the root placement route, declared-beginner
set A1, and returning restored French B1. The decoder replay linked the app objects
from combined Swift pin `f288242883ef3335ba5723c4d12699f93f177c1d`. The feed stayed gated
and the analyser stayed neutral in that replay.

### S05 verified checkpoint

Linux Swift 6.2.4 at product pin `036929440c3eccf20dad885c2dd43d4c34b4d80a` passed
268 Swift Testing cases and four layout XCTest cases. The Russian fixture saved
`подъём`, accepted `подъе́м` and rejected `подьём`. Language, import, Foundation,
and privacy manifest lints passed. The standalone backend CI runner passed 655 tests.
Native focused Deno type checks and three span tests passed.

```sh
HARNESS_IMAGE=docker.io/library/swift:6.2-noble ios/tools/linuxbuild/run.sh --scratch-path /tmp/okiri-s05-verified --jobs 2 --filter 'AnswerGraderTests|LanguagePlumbing|ReadCaptureTests|TargetAdmissionTests|RemoteConfigTests|StrokeTracingTests|FeedPassTwoTests|PlacementFlowTests|MultiLanguageTests|LessonSessionTests'
```

S07 `58842de150c37a85f3da07f587c0219b437802d1` supplies a reviewed-caption Watch hook.
Disposable replay `78dd058c2b1e0a700d512055124332bff1abc4ce` exercised it with the
S06 media policy and synthetic Korean projection. The hook accepted exact text and the
Korean target tag. Changed original bytes, another target or item, class scope or an
absent approved source each blocked that injection. A mismatched cue revision or
insufficient annotation rights prevented the bridge from supplying a source. The
host must refresh revisions before passing a track because the raw transcript line
carries timing and text, and the hook trusts matching host data. Injected captions
without segmentation currently yield no captions. S07 owns the host connection and
a display-only fallback. Its French simulator reader test selector is
`OkiriUITests/ReaderSelectionUITests/testTapAndForwardAndReversePhraseDragOpenTheirGlosses`.

### S06 reviewed-teaching validation arrived

S06 `eab8d8c4bdc68c45e634d173a66e4fd24246bae9` accepts the optional `concepts[].teaching`
field under the approved enclosing concept. At disposable backend pin
`702412a774b95671dd92e36f3bc3b56d890f161e`, the pack verifier preserved the exact
synthetic worked example and its reading through staging and Foundation projection.
It rejected a wrong target, a wrong concept, changed source units and an empty reading.
Feed, starter, track and lesson pack retained their 400 → 200 → 400 activation behavior.
This closes the earlier schema gap. S06's checked-in production export still has
zero active target and profile entries.

The projected synthetic Korean Foundation file had SHA-256
`db088ac95bfc8aa08f947e7785e05e28f7c8bf11ad02af5f041928ff982d21bb`. A Swift 6.2 replay
linked against the compiled app objects at `ca2a474b4a6ec6fda5a3d7a052fbe698288f2421`.
The default policy and a wrong target both refused the projection. Explicit synthetic
opt-in built four micro-lesson questions from five projected gaps and preserved
UTF-16 `1112 1161 11AB AE00`. Qualified S01 history faded the aid, invoking the local
reveal action left the history unchanged, and a slip returned the aid. Missing and stale readings preserved
the source. The live feed still needs a reviewed active curriculum and UIKit replay.

### Combined learner replay

Local integration pin `ca2a474b4a6ec6fda5a3d7a052fbe698288f2421` passed 309 Swift
Testing cases in 22 suites and four layout XCTest cases. The producer pins were
S01 `77cf9c17296bea3dafedea6eeb8d80bfc79bbafc`, S06
`9678b01a891308c83d1ab239bf9a29a2c7ac92aa`, and S07
`706446e818786b9d000ab27486496f4e7bf70b2c`. The later S06 teaching change affects
the importer and had the separate verified projection above.

The combined Korean replay exercised the signed-in picker, activation invalidation,
checked Watch caption admission, contextual selection, attested save, Library reopen
after relaunch, marked-input refusal, committed grading, and switch to French and back
to the same saved card. The replay used synthetic source and learner data. Combined
S06 Lesson Library and MicroPack fixtures and S07 Library return fixtures use explicit
synthetic opt-in. The reset merge retains both S01 activation invalidation and S07
personal return cleanup. The Library request, undo, and feed delivery ownership remains
with S07 and S02.

```sh
HARNESS_IMAGE=docker.io/library/swift:6.2-noble ios/tools/linuxbuild/run.sh --scratch-path /tmp/okiri-overnight-build --jobs 4 --filter 'ScriptCaptureJourneyTests|AnswerGraderTests|LanguagePlumbing|ReadCaptureTests|ContextualLibraryFlowTests|ContextualSelectionTests|LibraryTests|TargetAdmissionTests|RemoteConfigTests|StrokeTracingTests|PlacementFlowTests|LearnerJourneyTests|ScopedLearnerHistoryReadsTests|ScopedMasteryRuleTests|ScopedCloudSyncCoordinationTests|MultiLanguageTests|FeedPassTwoTests|LibraryMediaReturnTests|MediaReturnStoreTests|MicroPackTests'
```

### Latest S07 caption and capture replay

S07 `a26a6346c61db91376f9b74754239d0fc959b56c` added a separate caption-only mode.
At disposable pin `90f02050888818058ed49602880089691b57d4ac` with S06
`eab8d8c4bdc68c45e634d173a66e4fd24246bae9`, four Deno tests and a focused Swift 6.2
replay passed. Overlay-only Korean displayed exact caption bytes and both Watch lookup
gates stayed off. Segmented reviewed fixture data reached contextual lookup. The exact
Watch predicate rejected byte-different item and cue identities. Selection validation
and the bridge rejected old or mixed revisions. One host refresh case is still open
with S07. The task load key can compare canonically equivalent but byte-different item
IDs equal, so check an in-place replacement against the native player at the next
device run.

### Remaining acceptance gates

- S06 and editorial review supply active Korean and Russian profiles, actual
  original cues with reviewed word ranges, teaching data, and approved trace
  medians with their licence and hashes.
- S07 connects the approved source to the normal Read and Watch hosts and owns
  mixed-direction paragraph layout and revision refresh. Reopen the exact card
  from Library after saving an original cue through that entry point.
- S00 supplies release selection and a native runner for the S05 acceptance
  checks. Exercise first launch and signed-in add-language placement, real IME
  composition through Check and Done, reading aid reveal and return, directional
  trace feedback and Arabic visual drag, and French restoration. Replay the
  effective FE-19 switch and class denial with that selected reviewed scope.

## Independent S05 acceptance

Started at `fb7bb0e49e8530860fcff761adbfbaf69556218d` in the existing S05 checkout.
The checks below use branch-local fixtures and the production S05 store, Library
projection, lesson model, admission rules, and feed mini-lesson builder.

| Action and fixture | Expected result | Local check |
| --- | --- | --- |
| Open both picker models with an incomplete or synthetic Korean profile | Missing core evidence disables selection and preserves the adult French B1 record. Missing optional Speak evidence denies Speak. A qualified synthetic profile needs explicit test opt-in. | `TargetAdmissionTests` |
| Resolve `synthetic-item/cue-1/synthetic-r1` and mixed Arabic/Latin `synthetic-cue-rtl` | Korean UTF-16 [5,9) yields exact decomposed `한글`. Arabic UTF-16 [19,23) in `é😀 مرحبا 123 ABC عالم` yields `عالم`. Mid-grapheme, reversed, superseded, and byte-different opaque identities fail. | `SourceTextSpanTests` and Deno `source_text_span_test.ts` |
| Save through a local reader supplying the currently displayed cue | Missing or replaced current cue rejects the old draft without a write. Exact retry returns the original card. The same visible selection from separately authorized `synthetic-r2` keeps its own revision and card identity. Library restores both card references and their original source after relaunch and keeps them scoped through a French round trip. | `ReadCaptureTests/revisionedScriptSelectionSavesAndGradesWithoutChangingSource` and `russianSelectionKeepsTheHardSignThroughCaptureAndGrading` |
| Decode the mixed-script example for `item-é/cue-1` and repeat under a new edition | Requires the source's `sourceReference` and the aid's `reference` to agree on target, source language, item, cue and revision. Concept and displayed bytes must agree. Absent or changed metadata retains readable original source. Fresh matching revision recovers the aid. Existing French examples continue as plain text. | `LanguagePlumbingReadingAidTests/authoredExamplePassesItsExactReadingThroughTheFeedBuilder` |
| Review the cue with one learner across targets and relaunch, then reveal, hide, and slip | Qualifying evidence fades the reading. Reveal and hide preserve source and evidence. A slip returns the aid for that target. The other target retains its own history. | Remaining `LanguagePlumbingReadingAidTests` |
| Mark, cancel, and commit Korean typed input | Marked or cancelled input yields zero reviews. Committed `헌글` logs one wrong-vowel miss against `한글`, duplicate attempts receive no credit, and decomposed approved `냥이` recovers on the next question. Russian accepts stress variation but preserves the hard sign distinction. | `AnswerGraderTests/koreanCancellationAndWrongVowelRecoverOnTheNextAnswer`, Russian/alternate grader tests and `ReadCaptureTests` |
| Trace `xx/strokes-synthetic/synthetic-1/U+E000` offline | Canonical and declared alternate order pass, reverse direction and stationary input on a directed stroke fail, explicit dot taps remain valid. Missing local or approved median data disables tracing. | `StrokeTracingTests` |
| Select logical source through Swift and inspect a mixed RTL paragraph map in ICU | Logical Arabic, Indic, Ethiopic, and CJK fixture checks hold. ICU 76 recovered exact original `عالم` from visual RTL positions. | `LanguagePlumbingLayoutTests`, `python3 ios/tools/script_bidi_fixture.py` |

### Native and reviewed-material checks

- In the `Okiri` scheme run
  `-only-testing:OkiriTests/AnswerGraderTests/lessonStageChecksUIKitMarkedTextBeforeRecordingAReview`.
  With the Korean keyboard, begin composing the answer for `synthetic-item/cue-1/synthetic-r1`,
  press Check and Done while marked, cancel the candidate, and confirm zero reviews. Commit
  `헌글` through Check, confirm one miss against the original answer, then advance and
  commit the next accepted answer through Done. Confirm a superseded field callback cannot
  trigger the new review. Swift syntax parsing covers the hosted test on Linux. Runtime
  verification requires an iPhone or simulator.
- Enter a reviewed Read item with the Arabic fixture structure. At
  `synthetic-cue-rtl/synthetic-r1` drag across the displayed `عالم` in both directions and
  verify the highlight and saved UTF-16 [19,23) against the original cue. Repeat with an
  intervening no-break space. The layout note records the shorter ICU oracle cue and its
  separate [14,18) bounds.
- In an iOS tracing surface with a reviewed asset, trace the canonical and declared
  alternate order, reverse the first directed stroke, tap its midpoint, and remove the
  asset before reopening offline. The synthetic glyph U+E000 uses asset `strokes-synthetic`
  revision `synthetic-1`. A production exercise ID, audited licence, and reviewed glyph
  inventory are needed for the native replay. Claude retains language-content approval.

### Observed independent results

S05 product revision `73b8b18775467ddc3ea916c4db73ff5cb229d321` passed
202 Swift Testing cases in 11 suites and four layout XCTest cases on Linux Swift 6.2.4.
Every local behavior in the table above passed its named check. The ICU 76 fixture
separately passed its visual-to-logical map check. Deno 2.9.6 passed three frozen-lockfile
source-span cases. Language, import, Foundation, and privacy manifest lints passed.
The changed SwiftUI files and hosted IME test passed frontend syntax parsing with
the iOS simulator target. Native runtime and editorial approval remain open.

```sh
HARNESS_IMAGE=docker.io/library/swift:6.2-noble ios/tools/linuxbuild/run.sh --scratch-path /tmp/okiri-s05-independent --jobs 4 --filter 'SourceTextSpanTests|LanguagePlumbingReadingAidTests|AnswerGraderTests|StrokeTracingTests|TargetAdmissionTests|ReadCaptureTests|LanguagePlumbingLayoutTests|LanguagePlumbingTests|FeedPassTwoTests|LibraryTests|MultiLanguageTests'
python3 ios/tools/script_bidi_fixture.py
cd backend/supabase/functions
deno test --frozen-lockfile --allow-read tests/source_text_span_test.ts
```
