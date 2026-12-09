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
