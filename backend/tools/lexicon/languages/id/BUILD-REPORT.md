# id lexicon build

[V-doc] Curriculum source and requested morphology at the pinned revision. [Frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/cd099a1da3b7ae549aa89448cc62e19ea8acbbcd/docs/curriculum/frequency/id.md)

[V] Reviewed source declarations and digest pins on 2026-12-09. Edition **2018 / UD r2.15**.

**BUILT**. [V] `8,169` lemmas and `10,830` form–lemma rows from FrequencyWords 2018 + Indonesian-GSD.

[V] Observed CoNLL-U lemma readings joined to the stated FrequencyWords counts. Unknown surfaces stay in the coverage denominator. This bootstrap measures only source-attested mappings; full planned morphological analysis remains open.

[V-doc] Preferred mapping in the curriculum: nlp-id 0.1.24.0 (MIT, PyPI licence field read 2026-12-09 [V]) as lemmatiser of record, plus Okiri's own clitic splitter and pair-merge table; Stanza (Apache-2.0 code, models trained on CC BY-SA treebanks) only if the model-licence question is settled.

[I] Interpretation and release limit: Unmatched subtitle surfaces have no attested reading in this treebank. The source register remains subtitle dialogue.


| Top ranks | Share of source mass |
|---:|---:|
| 100 | 51.41% |
| 500 | 71.00% |
| 1,000 | 76.60% |
| 2,000 | 80.52% |
| 5,000 | 83.19% |


[V] Rank edges 1000, 2000, 3000, 5000, 8000, 12000. Source mass 54,684,802, assigned mass 45,693,426. Where the edition uses binned frequencies this is relative weight, otherwise it is observed or weighted token count.

[V] First 20 ranked keys: aku, yang, kau, tidak, ini, itu, dia, dan, apa, di, akan, kita, untuk, kamu, ada, bisa, tak, orang, mereka, anda. The list is a diagnostic for register, tokenization and grammatical words. It has no editorial approval.

[V] Script check: {'LATIN': 8169}. Excluded candidate mass outside the target writing system: 0. The runtime checks every alphabetic character before ranking. Histogram groups by the first alphabetic character.

[V] Unicode NFC and lowercase with source spellings retained. Unassigned and ambiguous readings follow the documented source-specific adapter policy.

Replay from a full checkout with Python 3.11 or later:

```sh
python3 -I backend/tools/lexicon/build_lexicon.py id --out /tmp/lex-id --dry-run
```


## Inputs and grants

| Input | Type | SHA-256 | Edition |
|---|---|---|---|
| frequencies | data | `f2eea0da9735b7040efbfa813f5f875ec931de5a0ec70a6f28213ea60a87bb38` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/content/2018/id/id_50k.txt) |
| frequency_declaration | evidence | `a92fcc50e27f7b2d5860ec1c1ce794dc4c892d945bfa4c8c3136cdfd213ee710` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md) |
| frequency_terms | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |
| morphology_declaration | evidence | `8afe0bb5936fde659f94bf074b9aa6ab87f87b2e380b085ac270990d5f25ca35` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Indonesian-GSD/r2.15/README.md) |
| morphology_license | terms | `899b1804a12ebc090b96339614eede1b64b686721b650a71430b55b5235f7f79` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Indonesian-GSD/r2.15/LICENSE.txt) |
| morph0 | data | `2a4483aeb6fd1376ca4ae49d17fc97d65776643e5c68dda54e7de537bf9710d9` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Indonesian-GSD/r2.15/id_gsd-ud-dev.conllu) |
| morph1 | data | `5b061c7912c59af2bd8cb07e744c3e1ac6ee5fd5fe0549154cb3cb55dc3bd1ed` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Indonesian-GSD/r2.15/id_gsd-ud-test.conllu) |
| morph2 | data | `9dfb9103a24f9f64f5a2a49759032d2d944d78c3c1a6f0779536078d88a919e4` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Indonesian-GSD/r2.15/id_gsd-ud-train.conllu) |

[V] **CC-BY-SA-4.0** — Hermit Dave, FrequencyWords 2018 (OPUS OpenSubtitles 2018). “CC-by-sa-4.0 for content.” Attribute the source and changes; share adapted frequency database under CC BY-SA 4.0. [Declaration](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md)

[V] **CC-BY-SA-4.0** — Universal Dependencies Indonesian-GSD r2.15; original treebank authors and contributors credited in the linked README. “License: CC BY-SA 4.0” Retain attribution and change notice; redistribute adaptation under CC BY-SA 4.0 when required. [Declaration](https://raw.githubusercontent.com/UniversalDependencies/UD_Indonesian-GSD/r2.15/README.md)

The manifest maps each grant to its individual data inputs and the terms included in the local output.
