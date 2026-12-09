# S05 layout fixture evidence

Base: `d6bf5f4d550601e545f92c9a48456209caed1efd`. All examples are authored synthetic engineering fixtures, not reviewed content or language readiness evidence. The Linux fixture does not render a view, exercise a drag, or establish platform Unicode conformance.

## Sources and scope

The intended primary references are Unicode UAX [#29](https://www.unicode.org/reports/tr29/) (extended grapheme boundaries), [#9](https://www.unicode.org/reports/tr9/) (bidirectional algorithm) and [#15](https://www.unicode.org/reports/tr15/) (normalization). The Linux runner's request to unicode.org returned HTTP 403 from the network proxy; the reports and their revisions could not be consulted here. As supplementary primary data, the Unicode Consortium’s `unicodetools` GitHub repository at commit `dab2709cbea876ec702b6cb150921e8e611e4891` was accessible: the headers of `unicodetools/data/ucd/16.0.0/auxiliary/GraphemeBreakTest.txt`, `BidiTest.txt` and `NormalizationTest.txt` were inspected. They identify Unicode 16.0.0 and describe their test formats; none of their vectors were copied or executed. No official Unicode test vectors are used. The exact authored vectors are pinned as literals in `LanguagePlumbingLayoutTests.swift`; the implementation and Unicode data version are those of the test runner, not a claimed UAX revision.

## Linux checks

The requested `HARNESS_IMAGE=docker.io/library/swift:6.2-noble ios/tools/linuxbuild/run.sh --filter LanguagePlumbingLayoutTests --jobs 2` failed during compilation with `No space left on device`; no tests ran. The fixture cases below are intended checks, pending a successful run.

`LanguagePlumbingLayoutTests` checks a logical UTF-16 substring in `مرحبا 123 ABC عالم` at [14,18), a Hindi matra and conjunct, an Ethiopic combining mark, and Japanese/Chinese string and locale identifiers. These are logical string and locale checks; they do not check glyph shaping, language-tagged rendering, visual ordering or gesture hit testing. The shared fixture uses exact source `e\u0301😀 한글`, target/source `ko`, item `synthetic-item`, cue `cue-1`, revision `synthetic-r1`, UTF-16 [5,9), yielding `한글`. The original units remain intact even though NFC would change them. Graphemes are not dictionary words.

The reader at this base maps drag points to token IDs and constructs a selection from them (`ContentScreens.swift`); this fixture does not cover that implementation. On an iPhone or simulator, render the Arabic mixed string with source language and direction, drag across `عالم` and verify the highlight and saved logical substring, then inspect Hindi conjunct/matra, Japanese versus Chinese language-tagged glyphs, and Amharic clusters. No screenshot or iOS device result is available from this Linux run.

## Picker inspection at base

`LanguagePair.targetOptions` enumerates `AppLanguage` and marks a row available when a shipped config exists. `AppLanguage` contains English, French, Spanish, German, Italian and Portuguese; `TargetLanguageConfig.shipped` contains French alone. Thus Korean, Russian, Hindi, Greek, Japanese, Chinese, Arabic and Amharic are absent from the first-launch list, not coming-soon rows. `AddLanguageView` builds available rows from the registry and coming-soon rows from that same enum; with the shipped registry all eight are absent there too. French is selectable at first launch, and is addable only if not already learned and not the native language. These are code-inspection findings, not an observed iOS presentation or an S06 readiness-state replay. Adding a registry-only target can expose it in the add picker while first launch still omits it. Verify both paths against the same S06/S01 readiness state on iOS after integration.
