# zu lexicon build

[V-doc] Curriculum source and requested morphology at the pinned revision. [Frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/cd099a1da3b7ae549aa89448cc62e19ea8acbbcd/docs/curriculum/frequency/zu.md)

[V] Reviewed source declarations and digest pins on 2026-12-09. Edition **FLEURS 70bb2e84b976b7e960aa89f1c648e09c59f894dd**.

**BUILT**. [V] `1,080` lemmas and `4,106` form–lemma rows from FLEURS + Wiktionary.

[V] Primary token counts joined to Wiktionary headwords and explicit inflection readings. Ambiguous or unattested forms remain in the coverage denominator. This is a bounded observed-mapping baseline; planned full morphology and register reweighting are separate.

[V-doc] Preferred mapping in the curriculum: ZulMorph 1.0.5 (PyPI zulmorph, Apache-2.0 as published, read 2026-12-09 by the author [V]) with Okiri's lemma rules; the NCHLT isiZulu Lemmatiser LemmaList (CC BY 2.5 ZA) as a cross-check only; the foma licence ZulMorph depends on is not yet read (owner row O5 in reviews/zu.md).

[I] Interpretation and release limit: This build falls below 5,000 lemmas. A single read-speech source and explicit dictionary entries leave noun and verb inflections unassigned.


| Top ranks | Share of source mass |
|---:|---:|
| 100 | 22.31% |
| 500 | 35.16% |
| 1,000 | 38.26% |
| 2,000 | 38.51% |
| 5,000 | 38.51% |


[V] Rank edges 500, 1000, 2000, 3000, 5000, 7000, 10000. Source mass 31,472, assigned mass 12,121. Where the edition uses binned frequencies this is relative weight, otherwise it is observed or weighted token count.

[V] First 20 ranked keys: futhi, kanye, indawo, umuntu, kakhulu, ningi, ba, izwe, lapho, isikhathi, enza, into, phakathi, ya, indlela, unyaka, nye, umhlaba, khulu, hlanganisa. The list is a diagnostic for register, tokenization and grammatical words. It has no editorial approval.

[V] Script check: {'LATIN': 1080}. Excluded candidate mass outside the target writing system: 0. The runtime checks every alphabetic character before ranking. Histogram groups by the first alphabetic character.

[V] Unicode NFC and lowercase with source spellings retained. Unassigned and ambiguous readings follow the documented source-specific adapter policy.

Replay from a full checkout with Python 3.11 or later:

```sh
python3 -I backend/tools/lexicon/build_lexicon.py zu --out /tmp/lex-zu --dry-run
```


## Inputs and grants

| Input | Type | SHA-256 | Edition |
|---|---|---|---|
| fleurs_train | data | `2571f6efab76fe80684c47220564f136523de5ebcd911596ed26b355cc097548` | [source](https://huggingface.co/datasets/google/fleurs/resolve/70bb2e84b976b7e960aa89f1c648e09c59f894dd/data/zu_za/train.tsv) |
| fleurs_dev | data | `40b74049b747d3dc568d10f161a9e685619e8f0595d9e5d415011ebc37068fe2` | [source](https://huggingface.co/datasets/google/fleurs/resolve/70bb2e84b976b7e960aa89f1c648e09c59f894dd/data/zu_za/dev.tsv) |
| fleurs_test | data | `7965e69f6c3980edcdf3799217ac8b685ce9db7f19b6f912212694fe461fbdd9` | [source](https://huggingface.co/datasets/google/fleurs/resolve/70bb2e84b976b7e960aa89f1c648e09c59f894dd/data/zu_za/test.tsv) |
| fleurs_declaration | evidence | `688f79f2a5c731af3796e9f683eb02f9b3f09d040decd8c5625d0f37098e71c6` | [source](https://huggingface.co/datasets/google/fleurs/resolve/70bb2e84b976b7e960aa89f1c648e09c59f894dd/README.md) |
| fleurs_terms | terms | `9ba9550ad48438d0836ddab3da480b3b69ffa0aac7b7878b5a0039e7ab429411` | [source](https://creativecommons.org/licenses/by/4.0/legalcode.txt) |
| flores_declaration | evidence | `0ba6a247bcc2a14825c8e69223c715276e44f9630bdb1bdbddbef9136acba7b5` | [source](https://raw.githubusercontent.com/facebookresearch/flores/main/README.md) |
| flores_terms | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |
| dictionary | data | `99b07326ff1823f2c58865661ee9a8a2e136daec162bfe81d7352bb3cec3326c` | [source](https://kaikki.org/dictionary/Zulu/kaikki.org-dictionary-Zulu.jsonl) |
| dictionary_declaration | evidence | `cf9de3055d71ac51596e43a998724fc8ee192177fc7720f7227b02205e4b9e67` | [source](https://kaikki.org/dictionary/) |
| dictionary_terms_pointer | evidence | `5baa4317d0a161c6f64e140e0c3e404bba8bf1f16ea9c08373e78ef7d45fddfb` | [source](https://en.wiktionary.org/wiki/Wiktionary:Copyrights) |
| dictionary_license | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |

[V] **CC-BY-4.0** — Google FLEURS, Conneau et al. “All datasets are licensed under the [Creative Commons license (CC-BY)](https://creativecommons.org/licenses/).” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://huggingface.co/datasets/google/fleurs/resolve/70bb2e84b976b7e960aa89f1c648e09c59f894dd/README.md)

[V] **CC-BY-SA-4.0** — FLORES-200 underlying transcript material, Meta AI and collaborators. “* FLORES-200: CC-BY-SA 4.0” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://raw.githubusercontent.com/facebookresearch/flores/main/README.md)

[V] **CC-BY-SA-4.0** — English Wiktionary contributors, Zulu entries; extracted by Wiktextract / kaikki.org. See individual page history on en.wiktionary.org for contributing authors. “This data is made available under the same licenses as Wiktionary - both CC-BY-SA and GFDL.” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://kaikki.org/dictionary/)

The manifest maps each grant to its individual data inputs and the terms included in the local output.
