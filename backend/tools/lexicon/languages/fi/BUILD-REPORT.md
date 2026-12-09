# fi lexicon build

[V-doc] Curriculum source and requested morphology at the pinned revision. [Frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/a944b49147553693990e89ca92b7fe14ae762da1/docs/curriculum/frequency/fi.md)

[V] Reviewed source declarations and digest pins on 2026-12-09. Edition **FrequencyWords 2018, ranked subset**.

**BUILT**. [V] `12,755` lemmas and `35,557` form–lemma rows from FrequencyWords 2018 + Finnish-TDT.

[V] Rank source-attested form/lemma observations against the pinned FrequencyWords counts. Report unmatched weight and unimplemented full morphology separately.

[V-doc] Preferred mapping in the curriculum: Stanza 1.15.1 (code Apache-2.0 [V] PyPI) with its Finnish model trained on UD Finnish-TDT (CC BY-SA 4.0 [V]); model-weights terms [I]; Omorfi (GPL-3.0 [V]) server-side only for compound segmentation; plus Okiri's own colloquial-to-standard normaliser and clitic rules (okiri-own).

[I] Interpretation and release limit: Unmatched subtitle surfaces have no attested reading in this treebank. The source register remains subtitle dialogue.


| Top ranks | Share of source mass |
|---:|---:|
| 100 | 48.94% |
| 500 | 65.05% |
| 1,000 | 70.32% |
| 2,000 | 74.16% |
| 5,000 | 76.53% |


[V] Rank edges 500, 1000, 2000, 3000, 5000, 8000, 12000. Source mass 131,792,369, assigned mass 101,375,029. Where the edition uses binned frequencies this is relative weight, otherwise it is observed or weighted token count.

[V] First 20 ranked keys: olla, ei, se, hän, minä, sinä, ja, mikä, tämä, että, voida, tehdä, tietää, niin, tulla, mutta, hyvä, haluta, pitää, saada. The list is a diagnostic for register, tokenization and grammatical words. It has no editorial approval.

[V] Script check: {'LATIN': 12755}. Excluded candidate mass outside the target writing system: 0. The runtime checks every alphabetic character before ranking. Histogram groups by the first alphabetic character.

[V] Unicode NFC and lowercase with source spellings retained. Unassigned and ambiguous readings follow the documented source-specific adapter policy.

Replay from a full checkout with Python 3.11 or later:

```sh
python3 -I backend/tools/lexicon/build_lexicon.py fi --out /tmp/lex-fi --dry-run
```


## Inputs and grants

| Input | Type | SHA-256 | Edition |
|---|---|---|---|
| frequencies | data | `d8c3cb8cef36a6c4c5a5059a04695725f95f7adb83ea6ab757a5414d3f2cf76c` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/content/2018/fi/fi_full.txt) |
| frequency_declaration | evidence | `a92fcc50e27f7b2d5860ec1c1ce794dc4c892d945bfa4c8c3136cdfd213ee710` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md) |
| frequency_terms | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |
| morphology_declaration | evidence | `29706c5d1a7d93ecaa361e6d0c1d5219643545312204e557cb85a8f0f587595f` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Finnish-TDT/r2.17/README.txt) |
| morphology_license | terms | `d59ddaa61ea7bef197ae6de9301a5f7dd3f107744766f9049bf9da516d30419b` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Finnish-TDT/r2.17/LICENSE.txt) |
| morph0 | data | `e4c0f4d3afc4a66b71a64756d62f900d1e4c3b58d9bc548dea330f12f15d89b0` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Finnish-TDT/r2.17/fi_tdt-ud-dev.conllu) |
| morph1 | data | `3317528f16ab74333dce44051971e1ed0d115c8ffa1359a20f3bddb8e63498ee` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Finnish-TDT/r2.17/fi_tdt-ud-test.conllu) |
| morph2 | data | `40ba7afc03560a71fcd05dfa7a2102d132315dacdeaec7f55f0f871e7f155299` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Finnish-TDT/r2.17/fi_tdt-ud-train.conllu) |

[V] **CC-BY-SA-4.0** — Hermit Dave, FrequencyWords 2018 (OPUS OpenSubtitles 2018). “CC-by-sa-4.0 for content.” Attribute the source and changes; share adapted frequency database under CC BY-SA 4.0. [Declaration](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md)

[V] **CC-BY-SA-4.0** — Universal Dependencies Finnish-TDT r2.17; treebank authors and contributors named in the source README. “License: CC BY-SA 4.0” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://raw.githubusercontent.com/UniversalDependencies/UD_Finnish-TDT/r2.17/README.txt)

The manifest maps each grant to its individual data inputs and the terms included in the local output.
