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
entries for Russian, Hindi, and Japanese. These are pronunciation-scoring
settings and do not supply lexical readings or contextual analysis.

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

## Inputs

- S05 `61cef413c5cb423ccaf7eb26cc9d5b26caecd858` provides the base, UTF-16 spans,
  target-specific grading and marked-text handling.
- S06 `0d19055578be35a8f4bad5be8c12d103cec221ca` provides the pack and rights
  projections used for the reviewed materializer.
- S07 `dd7c0c3d14d964b1d8ca7baa065537e68332122f` provides contextual Reader,
  Watch and Library capture behavior.
