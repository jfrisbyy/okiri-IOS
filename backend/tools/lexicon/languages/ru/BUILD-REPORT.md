# ru lexicon build

[V-doc] Curriculum source and requested morphology at the pinned revision. [Frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/cd099a1da3b7ae549aa89448cc62e19ea8acbbcd/docs/curriculum/frequency/ru.md)

[V] Reviewed source declarations and digest pins on 2026-12-09. Edition **2018 / UD r2.15**.

**BUILT**. [V] `12,840` lemmas and `23,781` form–lemma rows from FrequencyWords 2018 + Russian-GSD.

[V] Observed CoNLL-U lemma readings joined to the stated FrequencyWords counts. Unknown surfaces stay in the coverage denominator. This bootstrap measures only source-attested mappings; full planned morphological analysis remains open.

[V-doc] Preferred mapping in the curriculum: pymorphy3 2.0.6 (MIT) with pymorphy3-dicts-ru 2.4.417150.4580142 (package code MIT; dictionary data CC BY-SA 3.0 per its PyPI description; compiled from OpenCorpora data, whose own licence could not be read at source) [V PyPI metadata, pypi.org/pypi/pymorphy3-dicts-ru/json, read 2026-12-09].

[I] Interpretation and release limit: Unmatched subtitle surfaces have no attested reading in this treebank. The source register remains subtitle dialogue.


| Top ranks | Share of source mass |
|---:|---:|
| 100 | 48.76% |
| 500 | 61.74% |
| 1,000 | 65.39% |
| 2,000 | 68.10% |
| 5,000 | 69.88% |


[V] Rank edges 1000, 2000, 3000, 5000, 8000, 12000. Source mass 154,661,944, assigned mass 1.0851704e+08. Where the edition uses binned frequencies this is relative weight, otherwise it is observed or weighted token count.

[V] First 20 ranked keys: я, не, ты, что, в, и, быть, это, он, мы, вы, на, этот, с, как, да, она, весь, у, нет. The list is a diagnostic for register, tokenization and grammatical words. It has no editorial approval.

[V] Script check: {'CYRILLIC': 12840}. Excluded candidate mass outside the target writing system: 293,191.6. The runtime checks every alphabetic character before ranking. Histogram groups by the first alphabetic character.

[V] Unicode NFC and lowercase with source spellings retained. Unassigned and ambiguous readings follow the documented source-specific adapter policy.

Replay from a full checkout with Python 3.11 or later:

```sh
python3 -I backend/tools/lexicon/build_lexicon.py ru --out /tmp/lex-ru --dry-run
```


## Inputs and grants

| Input | Type | SHA-256 | Edition |
|---|---|---|---|
| frequencies | data | `32dfd94138aea2667ec455dcc8512029e39bd4b8ea70b09410d569b69d511a30` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/content/2018/ru/ru_full.txt) |
| frequency_declaration | evidence | `a92fcc50e27f7b2d5860ec1c1ce794dc4c892d945bfa4c8c3136cdfd213ee710` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md) |
| frequency_terms | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |
| morphology_declaration | evidence | `ce987382c18583f2dad0b39e5d42f1a5b924ac1bb89cc19d3be2799a1c8feafd` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Russian-GSD/r2.15/README.md) |
| morphology_license | terms | `899b1804a12ebc090b96339614eede1b64b686721b650a71430b55b5235f7f79` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Russian-GSD/r2.15/LICENSE.txt) |
| morph0 | data | `4d322830d74e8d35f4b93742718cb758a8d528d1029564f4598c08f76441f99f` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Russian-GSD/r2.15/ru_gsd-ud-dev.conllu) |
| morph1 | data | `fa3642959614db06fdab2d7464af8a0873c70d0a2b5758758231d0ef725821ea` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Russian-GSD/r2.15/ru_gsd-ud-test.conllu) |
| morph2 | data | `2e6aeb49f69455fdfa9ed948e21a3fb3783a653d5a6439268dc2cbcfcab70353` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Russian-GSD/r2.15/ru_gsd-ud-train.conllu) |

[V] **CC-BY-SA-4.0** — Hermit Dave, FrequencyWords 2018 (OPUS OpenSubtitles 2018). “CC-by-sa-4.0 for content.” Attribute the source and changes; share adapted frequency database under CC BY-SA 4.0. [Declaration](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md)

[V] **CC-BY-SA-4.0** — Universal Dependencies Russian-GSD r2.15; original treebank authors and contributors credited in the linked README. “License: CC BY-SA 4.0” Retain attribution and change notice; redistribute adaptation under CC BY-SA 4.0 when required. [Declaration](https://raw.githubusercontent.com/UniversalDependencies/UD_Russian-GSD/r2.15/README.md)

The manifest maps each grant to its individual data inputs and the terms included in the local output.
