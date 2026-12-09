# Target-language text runtime

## Reproduce the reviewed path

The existing `/lessons` entry accepts a versioned reviewed-script request.
The source key is the target language, source language, variety, active pack
version, item ID, source edition, cue ID, and cue revision. A successful
projection contains the exact display string, reviewed UTF-16 ranges, and
optional lemma, morphemes, reading, and answer forms. The cue must still be
eligible for annotation under the current pack and rights projection. The
endpoint returns an explicit unavailable reason when the key, approval,
rights, or analysis cannot be resolved. The automatic registry contains
French. Korean and Russian use the independently reviewed cue path.

From a checkout with Deno 2, run `fixture-ko-item` and `fixture-ru-item`
through the normal lesson operation's handler.

```sh
deno test backend/supabase/functions/tests/reviewed_script_lesson_test.ts
```

The handler accepts `POST /lessons` with this request body. With the published
empty active projection the reply is HTTP 200 and `inactive_pack`. The test
injects the fixture pack at the materializer boundary to exercise the
successful reply, byte preservation, policy denial, and withdrawal.

```json
{"v":1,"op":"reviewedScript","reference":{"targetLanguage":"ko","sourceLanguage":"ko","itemId":"fixture-ko-item","cueId":"fixture-ko-cue","textRevision":"3","variety":"standard","packVersion":"2","sourceEdition":"fixture-ko-edition-2"}}
```

In Reader and Watch, a host may bind a reviewed projection to an exact cue.
The annotation and any capture remain tied to that cue and its current rights.
Reading and authorized caption display can continue without contextual lookup.
A captured, reviewed typed lesson answer checks the current projection again
at commit. Cancelled or marked input, stale replies, and unavailable authority
produce no grade. Display strings and saved source spans retain the original
bytes.

The S06 starter projection provides a reviewed locator for an eligible cue.
The normal Reader and Watch Feed V2 consumers accept an optional first-party
locator. The current feed producer needs an explicit pack item, edition, cue
revision and, for Watch, an asset link before it can emit one. The active
source catalogue has no such linked records. S06 senses supply reviewed IDs
and probe references. An explanatory gloss requires separately reviewed text.

The fixture alternatives are engineering examples. For Korean, the explicit
`냥이` alternate for `고양이` is accepted while the changed vowel in `거양이`
is refused. For Russian, the fixture accepts the stressed form `подъе́зд` for
`подъезд` and refuses `подьезд`. These entries do not authorize editorial use.

## Target and surface inventory

The inspected active export at S06 `0d19055578be35a8f4bad5be8c12d103cec221ca`
has zero target packs and zero target profiles. The shipped iOS registry
at the S05 base has French only. The eight targets have no approved
production pack or device-qualified entry. S05 has dormant script profiles
and grading rules for synthetic tests. Speak configuration has live-tagged
entries for Russian, Hindi, and Japanese. These settings serve the
pronunciation-scoring pipeline.

| Target | Reader and Watch | Lesson and reading | Native acceptance still needed |
| --- | --- | --- | --- |
| `ko` | Reviewed cue adapter and deterministic Hangul fixture. Automatic analyzer unavailable. | Fixture lemma, morphemes, optional reading and answer variant. Approved pack absent. | Hangul IME commit and cancellation, glyph hit testing and saved source. |
| `ru` | Reviewed cue adapter and decomposed Cyrillic fixture. Automatic analyzer unavailable. | Fixture lemma, reading and answer variant. Hard and soft signs remain distinct. Approved pack absent. | Cyrillic IME, combining stress rendering and saved source. |
| `hi` | Generic exact-range display fallback. Contextual analyzer unavailable. | No approved contextual reading or answer data. | Matra and conjunct shaping, akshara selection and IME. |
| `el` | Generic exact-range display fallback. Contextual analyzer unavailable. | No approved contextual reading or answer data. | Accented text selection, tonos and dialytika input. |
| `ja` | No-space source fixture covers portable selection and save. Contextual analyzer unavailable. | No approved dictionary, furigana, or answer data. | Visual drag in both directions, Japanese-tagged Han and kana conversion. |
| `zh` | No-space source fixture covers portable selection and save. Contextual analyzer unavailable. | No approved segmenter, pinyin, or answer data. | Visual drag in both directions, Simplified Han and marked pinyin. |
| `ar` | Mixed Arabic, Latin, and digits covered by logical-range and ICU fixtures. Contextual analyzer unavailable. | No approved harakat, reading, or answer data. | RTL visual drag in both directions, joining, caret and numeric input. |
| `am` | Generic exact-range display fallback. Contextual analyzer unavailable. | No approved contextual reading or answer data. | Fidel text selection, punctuation, labialization and IME. |

The branch adds synthetic fixture rows only. It distributes zero analyzer
dictionaries, reading datasets, and tracing medians.
The native reference `c659ec5a824692a2c707baefde1f8332d1f0323c`
contains a source selection entry through Reader and Watch. Simulator run
`48270732768` failed before the UI tests on a Foundation resource URL
type error. This branch starts from S05, whose Foundation loader lacks
the failing resource path. Native glyph placement, visual drag, and
keyboard behavior require simulator or device evidence.

## Verification commands

The tested implementation and fixture commit is
`c1aaf9dc6e4c04bd866942137de6766ba2613c57`. Swift 6.2 on Linux passed
124 Swift Testing cases across five selected suites and four XCTest layout
cases. Node 24 passed all 660 backend cases. Deno 2.9.6 passed the five
reviewed lesson cases and type-checked both Edge entry points. A loopback
`POST /lessons` returned HTTP 200 `inactive_pack` with the complete fixture
key and HTTP 400 `invalid_reviewed_script_ref` with an incomplete key.
The isolated Python and SQLite importer activated both synthetic packs,
rejected malformed ranges and a production export, then blocked rollback
after activating their withdrawals. Swift frontend parsing covered the
changed UI source. Native SDK type checking and device interaction are open.

```sh
node --experimental-strip-types --no-warnings backend/tools/node-test-shim/run.mjs backend/supabase/functions/tests
HARNESS_IMAGE=swift:6.2-noble ios/tools/linuxbuild/run.sh --jobs 4 --filter 'AnswerGraderTests|ScriptSelectionJourneyTests|ReviewedScriptMediaLocatorTests|SourceTextSpanTests|LanguagePlumbingLayoutTests|ReadCaptureTests'
python3 ios/tools/script_bidi_fixture.py
```

The Swift fixtures pass the bounds reached by each direction into the shared
selection and Library save path, reopen the saved card and compare the stored
source and selection as UTF-8. The synthetic cues are `私は食べました`,
`我喜欢中文`, and `é😀 مرحبا 123 ABC عالم`. ICU 76 independently reorders
the mixed-direction fixture and recovers the same `عالم` in both sweep
directions. The expanded fixture's ICU span is UTF-16 `[19,23)`.

The remaining acceptance run needs Claude's reviewed Korean and Russian
source, boundaries, optional glosses, readings and answer variants, each
cleared for the intended distribution. The first-party catalogue producer
needs to project the explicit source links to Reader and Watch. After those
inputs are available, the iOS runner can open the linked item from each
surface, select both ways, compare saved bytes, re-open the lesson, commit an
approved alternate and a wrong answer, cancel a marked composition, and
withdraw the cue while the surfaces are open. Japanese, Chinese and Arabic
also need controlled native fixtures to observe the visual drag itself.

## Inputs

- S05 `61cef413c5cb423ccaf7eb26cc9d5b26caecd858` provides the base, UTF-16 spans,
  target-specific grading and marked-text handling.
- S06 `0d19055578be35a8f4bad5be8c12d103cec221ca` provides the pack and rights
  projections used for the reviewed materializer.
- S07 `dd7c0c3d14d964b1d8ca7baa065537e68332122f` provides contextual Reader,
  Watch and Library capture behavior.
