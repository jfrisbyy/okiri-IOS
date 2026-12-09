# so lexicon build

[V-doc] Curriculum source and requested morphology at the pinned revision. [Frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/d0240afd72cb5392cc55feb919c849fd847f1315/docs/curriculum/frequency/so.md)

[V] Reviewed source declarations and digest pins on 2026-12-09. Edition **FLEURS 70bb2e84b976b7e960aa89f1c648e09c59f894dd**.

**BUILT**. [V] `382` lemmas and `504` form–lemma rows from FLEURS + Wiktionary.

[V] Primary token counts joined to Wiktionary headwords and explicit inflection readings. Ambiguous or unattested forms remain in the coverage denominator. This is a bounded observed-mapping baseline; planned full morphology and register reweighting are separate.

[V-doc] Preferred mapping in the curriculum: Okiri's own rule-based Somali analyser (suffix stripping and clitic splitting against a closed lemma list, Okiri code, okiri-own; lexicon seeded from FineWeb-2 som_Latn counts, ODC-By 1.0); no open Somali lemmatiser or treebank exists [V, UD search 9 Dec 2026].

[I] Interpretation and release limit: This build falls below 5,000 lemmas. FLEURS read speech joined to explicit dictionary forms. Limited Somali surface and inflection coverage.


| Top ranks | Share of source mass |
|---:|---:|
| 100 | 15.66% |
| 500 | 17.51% |
| 1,000 | 17.51% |
| 2,000 | 17.51% |
| 5,000 | 17.51% |


[V] Rank edges 1000, 2000, 3000, 5000, 7000, 10000. Source mass 44,725, assigned mass 7,830. Where the edition uses binned frequencies this is relative weight, otherwise it is observed or weighted token count.

[V] First 20 ranked keys: ah, oo, iyo, waxa, waa, badhan, ama, mid, sida, dad, wax, marka, leh, yar, sii, meel, duwan, laba, qof, weyn. The list is a diagnostic for register, tokenization and grammatical words. It has no editorial approval.

[V] Script check: {'LATIN': 382}. Excluded candidate mass outside the target writing system: 0. The runtime checks every alphabetic character before ranking. Histogram groups by the first alphabetic character.

[V] Unicode NFC and lowercase with source spellings retained. Unassigned and ambiguous readings follow the documented source-specific adapter policy.

Replay from a full checkout with Python 3.11 or later:

```sh
python3 -I backend/tools/lexicon/build_lexicon.py so --out /tmp/lex-so --dry-run
```


## Inputs and grants

| Input | Type | SHA-256 | Edition |
|---|---|---|---|
| fleurs_train | data | `0f5e05fd66226e9c05ec71819f3a9b4256d35e151d4bbebe29f37aba3cc740cf` | [source](https://huggingface.co/datasets/google/fleurs/resolve/70bb2e84b976b7e960aa89f1c648e09c59f894dd/data/so_so/train.tsv) |
| fleurs_dev | data | `470cf31482c2879c7b5b73c10b8c38c6e45aa92dd569e6046ef09822e81a0f14` | [source](https://huggingface.co/datasets/google/fleurs/resolve/70bb2e84b976b7e960aa89f1c648e09c59f894dd/data/so_so/dev.tsv) |
| fleurs_test | data | `b93774f7f13a5f91b156bf6e59943a1eebbeef066ac4d40352cc6a3e67c170fe` | [source](https://huggingface.co/datasets/google/fleurs/resolve/70bb2e84b976b7e960aa89f1c648e09c59f894dd/data/so_so/test.tsv) |
| fleurs_declaration | evidence | `688f79f2a5c731af3796e9f683eb02f9b3f09d040decd8c5625d0f37098e71c6` | [source](https://huggingface.co/datasets/google/fleurs/resolve/70bb2e84b976b7e960aa89f1c648e09c59f894dd/README.md) |
| fleurs_terms | terms | `9ba9550ad48438d0836ddab3da480b3b69ffa0aac7b7878b5a0039e7ab429411` | [source](https://creativecommons.org/licenses/by/4.0/legalcode.txt) |
| flores_declaration | evidence | `0ba6a247bcc2a14825c8e69223c715276e44f9630bdb1bdbddbef9136acba7b5` | [source](https://raw.githubusercontent.com/facebookresearch/flores/main/README.md) |
| flores_terms | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |
| dictionary | data | `d43a2c5832edc974a409d3cbea9cdf8faef713f56c26ca672d1724d0b1335fdd` | [source](https://kaikki.org/dictionary/Somali/kaikki.org-dictionary-Somali.jsonl) |
| dictionary_declaration | evidence | `cf9de3055d71ac51596e43a998724fc8ee192177fc7720f7227b02205e4b9e67` | [source](https://kaikki.org/dictionary/) |
| dictionary_terms_pointer | evidence | `5baa4317d0a161c6f64e140e0c3e404bba8bf1f16ea9c08373e78ef7d45fddfb` | [source](https://en.wiktionary.org/wiki/Wiktionary:Copyrights) |
| dictionary_license | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |

[V] **CC-BY-4.0** — Google FLEURS, Conneau et al. “All datasets are licensed under the [Creative Commons license (CC-BY)](https://creativecommons.org/licenses/).” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://huggingface.co/datasets/google/fleurs/resolve/70bb2e84b976b7e960aa89f1c648e09c59f894dd/README.md)

[V] **CC-BY-SA-4.0** — FLORES-200 underlying transcript material, Meta AI and collaborators. “* FLORES-200: CC-BY-SA 4.0” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://raw.githubusercontent.com/facebookresearch/flores/main/README.md)

[V] **CC-BY-SA-4.0** — English Wiktionary contributors, Somali entries; extracted by Wiktextract / kaikki.org. See individual page history on en.wiktionary.org for contributing authors. “This data is made available under the same licenses as Wiktionary - both CC-BY-SA and GFDL.” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://kaikki.org/dictionary/)

The manifest maps each grant to its individual data inputs and the terms included in the local output.
