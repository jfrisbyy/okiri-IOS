# hr lexicon build

[V-doc] Curriculum source and requested morphology at the pinned revision. [Frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/cd099a1da3b7ae549aa89448cc62e19ea8acbbcd/docs/curriculum/frequency/hr.md)

[V] Reviewed source declarations and digest pins on 2026-12-09. Edition **2018 / UD r2.15**.

**BUILT**. [V] `14,930` lemmas and `32,081` form–lemma rows from FrequencyWords 2018 + Croatian-SET.

[V] Observed CoNLL-U lemma readings joined to the stated FrequencyWords counts. Unknown surfaces stay in the coverage denominator. This bootstrap measures only source-attested mappings; full planned morphological analysis remains open.

[V-doc] Preferred mapping in the curriculum: CLASSLA (CLARIN.SI fork of Stanford Stanza), standard and non-standard Croatian pipelines; code Apache-2.0 [V, LICENSE read 2026-12-09 by the author]; model licence not yet read (CLARIN.SI returned HTTP 429), expected CC BY-SA 4.0 [I].

[I] Interpretation and release limit: Unmatched subtitle surfaces have no attested reading in this treebank. The source register remains subtitle dialogue.


| Top ranks | Share of source mass |
|---:|---:|
| 100 | 55.01% |
| 500 | 69.49% |
| 1,000 | 74.01% |
| 2,000 | 77.56% |
| 5,000 | 80.20% |


[V] Rank edges 500, 1000, 2000, 3000, 5000, 8000, 12000. Source mass 213,829,154, assigned mass 172,901,029. Where the edition uses binned frequencies this is relative weight, otherwise it is observed or weighted token count.

[V] First 20 ranked keys: biti, da, taj, sebe, ne, i, u, ja, htjeti, što, on, na, moći, sa, za, mi, li, znati, ovaj, imati. The list is a diagnostic for register, tokenization and grammatical words. It has no editorial approval.

[V] Script check: {'LATIN': 14930}. Excluded candidate mass outside the target writing system: 0. The runtime checks every alphabetic character before ranking. Histogram groups by the first alphabetic character.

[V] Unicode NFC and lowercase with source spellings retained. Unassigned and ambiguous readings follow the documented source-specific adapter policy.

Replay from a full checkout with Python 3.11 or later:

```sh
python3 -I backend/tools/lexicon/build_lexicon.py hr --out /tmp/lex-hr --dry-run
```


## Inputs and grants

| Input | Type | SHA-256 | Edition |
|---|---|---|---|
| frequencies | data | `da16b6f9931902d04c04a6446b808c0d5834b5ef257c253404337f253753dddb` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/content/2018/hr/hr_full.txt) |
| frequency_declaration | evidence | `a92fcc50e27f7b2d5860ec1c1ce794dc4c892d945bfa4c8c3136cdfd213ee710` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md) |
| frequency_terms | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |
| morphology_declaration | evidence | `2df84bca0ee6329f793c6fe47779441d65c90c5c9fb4e9f556d55dc53b678a74` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Croatian-SET/r2.15/README.md) |
| morphology_license | terms | `3e9b71e0ac7fc2fcbd088853da061f108e6b2d32b4e0b244ddcf7c907839c151` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Croatian-SET/r2.15/LICENSE.txt) |
| morph0 | data | `c0d3fef546efbfaa34bf5c34377a15f08b4b2f74bd3e0afcb54a9f463d9d1a12` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Croatian-SET/r2.15/hr_set-ud-dev.conllu) |
| morph1 | data | `78357fc28a5fe99f3c87eb90a014e6b5dd3770ee2d3530e70c3a78aea99384c1` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Croatian-SET/r2.15/hr_set-ud-test.conllu) |
| morph2 | data | `af0843a774c7d604789684a16934b0383f3e2950f343992d8ab16c9e08a1a44e` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Croatian-SET/r2.15/hr_set-ud-train.conllu) |

[V] **CC-BY-SA-4.0** — Hermit Dave, FrequencyWords 2018 (OPUS OpenSubtitles 2018). “CC-by-sa-4.0 for content.” Attribute the source and changes; share adapted frequency database under CC BY-SA 4.0. [Declaration](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md)

[V] **CC-BY-SA-4.0** — Universal Dependencies Croatian-SET r2.15; original treebank authors and contributors credited in the linked README. “License: CC BY-SA 4.0” Retain attribution and change notice; redistribute adaptation under CC BY-SA 4.0 when required. [Declaration](https://raw.githubusercontent.com/UniversalDependencies/UD_Croatian-SET/r2.15/README.md)

The manifest maps each grant to its individual data inputs and the terms included in the local output.
