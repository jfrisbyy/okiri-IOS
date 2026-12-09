# ko lexicon build

[V-doc] Curriculum source and requested morphology at the pinned revision. [Frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/cd099a1da3b7ae549aa89448cc62e19ea8acbbcd/docs/curriculum/frequency/ko.md)

[V] Reviewed source declarations and digest pins on 2026-12-09. Edition **2018 / UD r2.15**.

**BUILT**. [V] `4,355` lemmas and `4,390` form–lemma rows from FrequencyWords 2018 + Korean-GSD.

[V] Observed CoNLL-U lemma readings joined to the stated FrequencyWords counts. Unknown surfaces stay in the coverage denominator. This bootstrap measures only source-attested mappings; full planned morphological analysis remains open.

[V-doc] Preferred mapping in the curriculum: Kiwi via kiwipiepy 0.25.1 (Apache-2.0) with kiwipiepy_model 0.25.0 (Apache-2.0) [V, PyPI dist-info metadata read 2026-12-09].

[I] Interpretation and release limit: This build falls below 5,000 lemmas. Joined only exact lexical readings. Unsegmented eojeol or compound lemma representations frequently fail the join.


| Top ranks | Share of source mass |
|---:|---:|
| 100 | 15.42% |
| 500 | 20.70% |
| 1,000 | 21.93% |
| 2,000 | 22.72% |
| 5,000 | 23.02% |


[V] Rank edges 1000, 2000, 3500, 6000, 9000, 12000. Source mass 6,330,920, assigned mass 1,457,298. Where the edition uses binned frequencies this is relative weight, otherwise it is observed or weighted token count.

[V] First 20 ranked keys: 그, 난, 내, 안, 수, 이, 네, 좀, 왜, 더, 그리고, 우리, 다, 무슨, 한, 하지만, 잘, 그냥, 정말, 그럼. The list is a diagnostic for register, tokenization and grammatical words. It has no editorial approval.

[V] Script check: {'HANGUL': 4355}. Excluded candidate mass outside the target writing system: 0. The runtime checks every alphabetic character before ranking. Histogram groups by the first alphabetic character.

[V] Unicode NFC and lowercase with source spellings retained. Subtitle whitespace forms are joined only against attested single-word treebank readings. Multi-morpheme eojeol without a compatible lexical key remain unassigned.

Replay from a full checkout with Python 3.11 or later:

```sh
python3 -I backend/tools/lexicon/build_lexicon.py ko --out /tmp/lex-ko --dry-run
```


## Inputs and grants

| Input | Type | SHA-256 | Edition |
|---|---|---|---|
| frequencies | data | `a6495622eb095d1d4cf6e934199a5cb674fbba7d8179525e273e9fcd0d4ac325` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/content/2018/ko/ko_full.txt) |
| frequency_declaration | evidence | `a92fcc50e27f7b2d5860ec1c1ce794dc4c892d945bfa4c8c3136cdfd213ee710` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md) |
| frequency_terms | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |
| morphology_declaration | evidence | `85c328058321055d1c18cb02e83251546c170dc136263a9a593692a948ee7ee5` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Korean-GSD/r2.15/README.md) |
| morphology_license | terms | `899b1804a12ebc090b96339614eede1b64b686721b650a71430b55b5235f7f79` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Korean-GSD/r2.15/LICENSE.txt) |
| morph0 | data | `8f7c4e24bbf6db2b0df8007068eb2d56d5ad8a5539360589d0f15a8c17034566` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Korean-GSD/r2.15/ko_gsd-ud-dev.conllu) |
| morph1 | data | `3d1df99bda4800235e14bcfd915baf706eafa1a3935a75ffd32420a51e57f5aa` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Korean-GSD/r2.15/ko_gsd-ud-test.conllu) |
| morph2 | data | `0bd96ceae934d1089ece599b8904b43b0074df75e41a8e07e4b72264337b39f8` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Korean-GSD/r2.15/ko_gsd-ud-train.conllu) |

[V] **CC-BY-SA-4.0** — Hermit Dave, FrequencyWords 2018 (OPUS OpenSubtitles 2018). “CC-by-sa-4.0 for content.” Attribute the source and changes; share adapted frequency database under CC BY-SA 4.0. [Declaration](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md)

[V] **CC-BY-SA-4.0** — Universal Dependencies Korean-GSD r2.15; original treebank authors and contributors credited in the linked README. “License: CC BY-SA 4.0” Retain attribution and change notice; redistribute adaptation under CC BY-SA 4.0 when required. [Declaration](https://raw.githubusercontent.com/UniversalDependencies/UD_Korean-GSD/r2.15/README.md)

The manifest maps each grant to its individual data inputs and the terms included in the local output.
