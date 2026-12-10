# el lexicon build

[V-doc] Curriculum source and requested morphology at the pinned revision. [Frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/cd099a1da3b7ae549aa89448cc62e19ea8acbbcd/docs/curriculum/frequency/el.md)

[V] Reviewed source declarations and digest pins on 2026-12-09. Edition **FrequencyWords 2018, ranked subset**.

**BUILT**. [V] `2,601` lemmas and `4,474` form–lemma rows from FrequencyWords 2018 + Greek-GUD.

[V] Rank source-attested form/lemma observations against the pinned FrequencyWords counts. Report unmatched weight and unimplemented full morphology separately.

[V-doc] Preferred mapping in the curriculum: own lookup table from English-Wiktionary Greek inflection tables via kaikki.org (Wiktionary text CC BY-SA 4.0 [I]); fallback Simplemma (MIT [V, 9 Dec 2026]).

[I] Interpretation and release limit: This build falls below 5,000 lemmas. The Greek-GUD surface inventory limits mapping.


| Top ranks | Share of source mass |
|---:|---:|
| 100 | 58.09% |
| 500 | 68.25% |
| 1,000 | 70.27% |
| 2,000 | 70.88% |
| 5,000 | 70.90% |


[V] Rank edges 500, 1000, 2000, 3000, 5000, 8000, 12000. Source mass 262,792,963, assigned mass 1.863176e+08. Where the edition uses binned frequencies this is relative weight, otherwise it is observed or weighted token count.

[V] First 20 ranked keys: ο, εγώ, να, είμαι, δεν, και, θα, αυτός, για, ένας, έχω, σε, που, τι, με, από, λέω, κάνω, ότι, μπορώ. The list is a diagnostic for register, tokenization and grammatical words. It has no editorial approval.

[V] Script check: {'GREEK': 2601}. Excluded candidate mass outside the target writing system: 28,151.921. The runtime checks every alphabetic character before ranking. Histogram groups by the first alphabetic character.

[V] Unicode NFC and lowercase with source spellings retained. Unassigned and ambiguous readings follow the documented source-specific adapter policy.

Replay from a full checkout with Python 3.11 or later:

```sh
python3 -I backend/tools/lexicon/build_lexicon.py el --out /tmp/lex-el --dry-run
```


## Inputs and grants

| Input | Type | SHA-256 | Edition |
|---|---|---|---|
| frequencies | data | `7cad3ec81acd202137b6aa997e642b9456e353c3f27b29b6deffdad22ea5d6f5` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/content/2018/el/el_full.txt) |
| frequency_declaration | evidence | `a92fcc50e27f7b2d5860ec1c1ce794dc4c892d945bfa4c8c3136cdfd213ee710` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md) |
| frequency_terms | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |
| morphology_declaration | evidence | `aa8a3451c97d8d2af3a04c0e96731e4e7ef44a093d60eb8dae4193712173c33c` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Greek-GUD/r2.17/README.md) |
| morphology_license | terms | `899b1804a12ebc090b96339614eede1b64b686721b650a71430b55b5235f7f79` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Greek-GUD/r2.17/LICENSE.txt) |
| morph0 | data | `e66595e7522d83532bc0c0657dcd05cb8edaa94cd13c03118baeda0b99cacd9f` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Greek-GUD/r2.17/el_gud-ud-test.conllu) |
| morph1 | data | `4dc85099cde6dbfb8dc5c0eb1f3c2366e3478c1650d515289a899325a4ceb678` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Greek-GUD/r2.17/el_gud-ud-train.conllu) |

[V] **CC-BY-SA-4.0** — Hermit Dave, FrequencyWords 2018 (OPUS OpenSubtitles 2018). “CC-by-sa-4.0 for content.” Attribute the source and changes; share adapted frequency database under CC BY-SA 4.0. [Declaration](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md)

[V] **CC-BY-SA-4.0** — Universal Dependencies Greek-GUD r2.17; treebank authors and contributors named in the source README. “License: CC BY-SA 4.0” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://raw.githubusercontent.com/UniversalDependencies/UD_Greek-GUD/r2.17/README.md)

The manifest maps each grant to its individual data inputs and the terms included in the local output.
