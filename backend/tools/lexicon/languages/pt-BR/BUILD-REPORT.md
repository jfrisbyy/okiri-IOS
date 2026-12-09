# pt-BR lexicon build

[V-doc] Curriculum source and requested morphology at the pinned revision. [Frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/e88933bdc7e328dbf73e7a464f3a3d930e5593fa/docs/curriculum/frequency/pt-BR.md)

[V] Reviewed source declarations and digest pins on 2026-12-09. Edition **2018 / UD r2.15**.

**BUILT**. [V] `14,971` lemmas and `23,501` form–lemma rows from FrequencyWords 2018 + Portuguese-Bosque.

[V] Observed CoNLL-U lemma readings joined to the stated FrequencyWords counts. Unknown surfaces stay in the coverage denominator. This bootstrap measures only source-attested mappings; full planned morphological analysis remains open.

[V-doc] Preferred mapping in the curriculum: MorphoBr full-form lexicon (LR-POR, Apache-2.0, [V] README) for candidate lemmas, with ambiguous forms split by shares from spaCy pt_core_news (CC BY-SA 4.0, [V] model card) tagging a subtitle sample; simplemma (MIT code, [V] README) as fallback, restricted to its non-ODbL data sources (the README states CC BY 4.0 only for Wikinflection and states no licence for UniMorph, Kaikki, FreeLing or spaCy lookups; corrected in the 2026-12-09 evidence pass) until the owner decides on ODbL (review 2026-12-09).

[I] Interpretation and release limit: The frequency list is Brazilian. The Bosque treebank mixes varieties. Regional differentiation and the loader target predicate both require resolution before release.


| Top ranks | Share of source mass |
|---:|---:|
| 100 | 60.51% |
| 500 | 76.42% |
| 1,000 | 81.01% |
| 2,000 | 84.88% |
| 5,000 | 88.11% |


[V] Rank edges 500, 1000, 2000, 3000, 5000, 8000, 12000. Source mass 426,260,247, assigned mass 379,113,610. Where the edition uses binned frequencies this is relative weight, otherwise it is observed or weighted token count.

[V] First 20 ranked keys: o, ser, que, não, eu, de, um, estar, você, e, ele, ir, ter, para, se, com, seu, por, isso, meu. The list is a diagnostic for register, tokenization and grammatical words. It has no editorial approval.

[V] Script check: {'LATIN': 14971}. Excluded candidate mass outside the target writing system: 1. The runtime checks every alphabetic character before ranking. Histogram groups by the first alphabetic character.

[V] Unicode NFC and lowercase with source spellings retained. Unassigned and ambiguous readings follow the documented source-specific adapter policy.

Replay from a full checkout with Python 3.11 or later:

```sh
python3 -I backend/tools/lexicon/build_lexicon.py pt-BR --out /tmp/lex-pt-BR --dry-run
```


## Inputs and grants

| Input | Type | SHA-256 | Edition |
|---|---|---|---|
| frequencies | data | `533b3abaab3b1ea9cec7a150fc8aaf8d428c6f241979cc2224b7ee82f8a369b2` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/content/2018/pt_br/pt_br_full.txt) |
| frequency_declaration | evidence | `a92fcc50e27f7b2d5860ec1c1ce794dc4c892d945bfa4c8c3136cdfd213ee710` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md) |
| frequency_terms | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |
| morphology_declaration | evidence | `74951559e8aa9be4224c893c76ffeb1bcaea603f6ab0186115c360b0960d7d22` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Portuguese-Bosque/r2.15/README.md) |
| morphology_license | terms | `ab3a36080055dd29ad2b59162e43d1368c7f15643666bea982d4e103f546e025` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Portuguese-Bosque/r2.15/LICENSE.txt) |
| morph0 | data | `f8a67abae12fbab85a3995204a6459d1958c11065062d4ea5349d6b914e78f81` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Portuguese-Bosque/r2.15/pt_bosque-ud-dev.conllu) |
| morph1 | data | `9a824650b7a02cf411f6e09b39e8fb423c85e1a5fb3a55b87e7f4c0c2ea5b3bb` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Portuguese-Bosque/r2.15/pt_bosque-ud-test.conllu) |
| morph2 | data | `b56d7124af821e2968302c38298904ec67af342304a33ae8a9dc4fa57df89648` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Portuguese-Bosque/r2.15/pt_bosque-ud-train.conllu) |

[V] **CC-BY-SA-4.0** — Hermit Dave, FrequencyWords 2018 (OPUS OpenSubtitles 2018). “CC-by-sa-4.0 for content.” Attribute the source and changes; share adapted frequency database under CC BY-SA 4.0. [Declaration](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md)

[V] **CC-BY-SA-4.0** — Universal Dependencies Portuguese-Bosque r2.15; original treebank authors and contributors credited in the linked README. “License: CC BY-SA 4.0” Retain attribution and change notice; redistribute adaptation under CC BY-SA 4.0 when required. [Declaration](https://raw.githubusercontent.com/UniversalDependencies/UD_Portuguese-Bosque/r2.15/README.md)

The manifest maps each grant to its individual data inputs and the terms included in the local output.
