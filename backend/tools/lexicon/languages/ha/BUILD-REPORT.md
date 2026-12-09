# ha lexicon build

[V-doc] Curriculum source and requested morphology at the pinned revision. [Frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/cd099a1da3b7ae549aa89448cc62e19ea8acbbcd/docs/curriculum/frequency/ha.md)

[V] Reviewed source declarations and digest pins on 2026-12-09. Edition **70bb2e84b976b7e960aa89f1c648e09c59f894dd**.

**BUILT**. [V] `42` lemmas and `45` form–lemma rows from FLEURS + Hausa-NorthernAutogramm.

[V] Count lexical tokens in deduplicated primary FLEURS transcriptions and retain only independently observed surface/lemma readings. Label sparse or incomplete morphology explicitly.

[V-doc] Preferred mapping in the curriculum: Okiri's own rule-based Hausa lemmatiser (Okiri code, no third-party licence; to be built, readiness brief §2.2); no open commercial Hausa lemmatiser exists (MasakhaPOS data is CC BY-NC 4.0).

[I] Interpretation and release limit: This build falls below 5,000 lemmas. FLEURS and Hausa-NorthernAutogramm yield a particularly sparse lexical intersection. The corpus-to-treebank overlap is too small to support a teaching progression.


| Top ranks | Share of source mass |
|---:|---:|
| 100 | 12.05% |
| 500 | 12.05% |
| 1,000 | 12.05% |
| 2,000 | 12.05% |
| 5,000 | 12.05% |


[V] Rank edges 500, 1000, 2000, 3000, 5000, 7000, 10000. Source mass 48,116, assigned mass 5,796.4696. Where the edition uses binned frequencies this is relative weight, otherwise it is observed or weighted token count.

[V] First 20 ranked keys: ta, ba, kuma, wani, su, cikin, mai, yi, shi, don, ka, dukà, biyu, kai, ga, daban, sai, nan, ci, ita. The list is a diagnostic for register, tokenization and grammatical words. It has no editorial approval.

[V] Script check: {'LATIN': 42}. Excluded candidate mass outside the target writing system: 347.5304. The runtime checks every alphabetic character before ranking. Histogram groups by the first alphabetic character.

[V] Unicode NFC and lowercase with source spellings retained. Unassigned and ambiguous readings follow the documented source-specific adapter policy.

Replay from a full checkout with Python 3.11 or later:

```sh
python3 -I backend/tools/lexicon/build_lexicon.py ha --out /tmp/lex-ha --dry-run
```


## Inputs and grants

| Input | Type | SHA-256 | Edition |
|---|---|---|---|
| fleurs_train | data | `5d5dd8ea428b7a27b6ab7b81acfeb6924743914aeb69387c144daa4040b5868f` | [source](https://huggingface.co/datasets/google/fleurs/resolve/70bb2e84b976b7e960aa89f1c648e09c59f894dd/data/ha_ng/train.tsv) |
| fleurs_dev | data | `0c27752a248d418a3a96e4cbb5e57c548d0c99f17651080f51e893d4cd49b6b4` | [source](https://huggingface.co/datasets/google/fleurs/resolve/70bb2e84b976b7e960aa89f1c648e09c59f894dd/data/ha_ng/dev.tsv) |
| fleurs_test | data | `59592d7ca3a5b0d32161a4d3e023d7a62698f98507208679a02ad126ea6d2884` | [source](https://huggingface.co/datasets/google/fleurs/resolve/70bb2e84b976b7e960aa89f1c648e09c59f894dd/data/ha_ng/test.tsv) |
| fleurs_declaration | evidence | `688f79f2a5c731af3796e9f683eb02f9b3f09d040decd8c5625d0f37098e71c6` | [source](https://huggingface.co/datasets/google/fleurs/resolve/70bb2e84b976b7e960aa89f1c648e09c59f894dd/README.md) |
| fleurs_terms | terms | `9ba9550ad48438d0836ddab3da480b3b69ffa0aac7b7878b5a0039e7ab429411` | [source](https://creativecommons.org/licenses/by/4.0/legalcode.txt) |
| flores_declaration | evidence | `0ba6a247bcc2a14825c8e69223c715276e44f9630bdb1bdbddbef9136acba7b5` | [source](https://raw.githubusercontent.com/facebookresearch/flores/main/README.md) |
| flores_terms | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |
| morphology_declaration | evidence | `95056306f05a8a44873117939c3aa02fba64ff18b4df3043577843cf1882ebee` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Hausa-NorthernAutogramm/r2.17/README.md) |
| morphology_license | terms | `899b1804a12ebc090b96339614eede1b64b686721b650a71430b55b5235f7f79` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Hausa-NorthernAutogramm/r2.17/LICENSE.txt) |
| morph0 | data | `fa2d317f13268e65c29bc4fa20d51a363116261b20098437dc957431ce2ffa4a` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Hausa-NorthernAutogramm/r2.17/ha_northernautogramm-ud-test.conllu) |

[V] **CC-BY-4.0** — Google FLEURS, Conneau et al. “All datasets are licensed under the [Creative Commons license (CC-BY)](https://creativecommons.org/licenses/).” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://huggingface.co/datasets/google/fleurs/resolve/70bb2e84b976b7e960aa89f1c648e09c59f894dd/README.md)

[V] **CC-BY-SA-4.0** — FLORES-200 underlying transcript material, Meta AI and collaborators. “* FLORES-200: CC-BY-SA 4.0” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://raw.githubusercontent.com/facebookresearch/flores/main/README.md)

[V] **CC-BY-SA-4.0** — Universal Dependencies Hausa-NorthernAutogramm r2.17; treebank authors and contributors named in the source README. “License: CC BY-SA 4.0” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://raw.githubusercontent.com/UniversalDependencies/UD_Hausa-NorthernAutogramm/r2.17/README.md)

The manifest maps each grant to its individual data inputs and the terms included in the local output.
