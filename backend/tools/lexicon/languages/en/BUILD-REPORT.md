# en lexicon build

[V-doc] Curriculum source and requested morphology at the pinned revision. [Frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/e88933bdc7e328dbf73e7a464f3a3d930e5593fa/docs/curriculum/frequency/en.md)

[V] Reviewed source declarations and digest pins on 2026-12-09. Edition **2018 / UD r2.15**.

**BUILT**. [V] `12,630` lemmas and `16,919` form–lemma rows from FrequencyWords 2018 + English-EWT.

[V] Observed CoNLL-U lemma readings joined to the stated FrequencyWords counts. Unknown surfaces stay in the coverage denominator. This bootstrap measures only source-attested mappings; full planned morphological analysis remains open.

[V-doc] Preferred mapping in the curriculum: spaCy en_core_web_sm 3.7.1 (MIT, [V] model card 2026-12-09) for contextual recounts; LemmInflect (MIT, [V] LICENSE 2026-12-09) for the context-free form list; NGSL 1.2 "lemmatized for research" form table (CC BY-SA 4.0, [V] 2026-12-09) as the checked map for its 2,809 headwords.

[I] Interpretation and release limit: Unmatched subtitle surfaces have no attested reading in this treebank. The source register remains subtitle dialogue.


| Top ranks | Share of source mass |
|---:|---:|
| 100 | 61.84% |
| 500 | 78.55% |
| 1,000 | 83.42% |
| 2,000 | 87.32% |
| 5,000 | 90.68% |


[V] Rank edges 500, 1000, 2000, 3000, 5000, 8000, 12000. Source mass 734,777,659, assigned mass 672,676,193. Where the edition uses binned frequencies this is relative weight, otherwise it is observed or weighted token count.

[V] First 20 ranked keys: be, i, you, the, to, a, it, that, and, have, of, 's, he, do, we, in, what, this, get, for. The list is a diagnostic for register, tokenization and grammatical words. It has no editorial approval.

[V] Script check: {'LATIN': 12630}. Excluded candidate mass outside the target writing system: 0. The runtime checks every alphabetic character before ranking. Histogram groups by the first alphabetic character.

[V] Unicode NFC and lowercase with source spellings retained. Unassigned and ambiguous readings follow the documented source-specific adapter policy.

Replay from a full checkout with Python 3.11 or later:

```sh
python3 -I backend/tools/lexicon/build_lexicon.py en --out /tmp/lex-en --dry-run
```


## Inputs and grants

| Input | Type | SHA-256 | Edition |
|---|---|---|---|
| frequencies | data | `7fea67ab954e2c01df6c608c9826e594cf36f8823b3243554f88245fb75dc506` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/content/2018/en/en_full.txt) |
| frequency_declaration | evidence | `a92fcc50e27f7b2d5860ec1c1ce794dc4c892d945bfa4c8c3136cdfd213ee710` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md) |
| frequency_terms | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |
| morphology_declaration | evidence | `fc0c5d1344f56442af1501c8c2c850c002924ab6fe20f7de6f8667c1ebc46a79` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_English-EWT/r2.15/README.md) |
| morphology_license | terms | `b3d1b0f4c6ae151f7eb78738f46ebd5ee140f8a7f76501ba26af123140d35ae7` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_English-EWT/r2.15/LICENSE.txt) |
| morph0 | data | `14a82ce2c4c4648c3e7c4efc76872c85c5f4c39643fcb7f9c91a45a58157a270` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_English-EWT/r2.15/en_ewt-ud-dev.conllu) |
| morph1 | data | `0612e45914359e4b36d187ef2bfeaf66fc8933210925be985c5fbf6a9e311036` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_English-EWT/r2.15/en_ewt-ud-test.conllu) |
| morph2 | data | `a049fc40822e21593ff89ccd0a4b081443f09fae71b61f813c624aa598f6c566` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_English-EWT/r2.15/en_ewt-ud-train.conllu) |

[V] **CC-BY-SA-4.0** — Hermit Dave, FrequencyWords 2018 (OPUS OpenSubtitles 2018). “CC-by-sa-4.0 for content.” Attribute the source and changes; share adapted frequency database under CC BY-SA 4.0. [Declaration](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md)

[V] **CC-BY-SA-4.0** — Universal Dependencies English-EWT r2.15; original treebank authors and contributors credited in the linked README. “License: CC BY-SA 4.0” Retain attribution and change notice; redistribute adaptation under CC BY-SA 4.0 when required. [Declaration](https://raw.githubusercontent.com/UniversalDependencies/UD_English-EWT/r2.15/README.md)

The manifest maps each grant to its individual data inputs and the terms included in the local output.
