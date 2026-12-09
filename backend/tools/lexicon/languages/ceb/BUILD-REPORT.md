# ceb lexicon build

[V-doc] Curriculum source and requested morphology at the pinned revision. [Frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/cd099a1da3b7ae549aa89448cc62e19ea8acbbcd/docs/curriculum/frequency/ceb.md)

[V] Reviewed source declarations and digest pins on 2026-12-09. Edition **70bb2e84b976b7e960aa89f1c648e09c59f894dd**.

**PRIMARY BLOCKED. COMPANION BUILT.** [V-doc] The revised plan chooses filtered FineWeb-2. Its Hugging Face edition declares “license: odc-by” and links to Common Crawl terms. ODC-By-1.0 §3.1 includes commercial use. The package lists CC0, CC BY, CC BY-SA, ODbL and public domain as allowed sources. Its list omits ODC-By. [Current dataset declaration](https://huggingface.co/datasets/HuggingFaceFW/fineweb-2/raw/af9c13333eb981300149d5ca60a8e9d659b276b9/README.md) · [ODC-By licence](https://opendatacommons.org/licenses/by/1-0/)

[V] FLEURS is a measured internal speech companion. Its corpus and the displayed scores below are separate from the current primary. [V] `229` lemmas and `263` form–lemma rows from FLEURS + Cebuano-GJA.

[V] Count lexical tokens in deduplicated primary FLEURS transcriptions and retain only independently observed surface/lemma readings. Label sparse or incomplete morphology explicitly.

[V-doc] Preferred mapping in the curriculum: Okiri's own Cebuano affix analyser on the Tagalog analyser engine (Okiri code, okiri-own; rules not derived from a licensed database).

[I] Interpretation and release limit: This build falls below 5,000 lemmas. Cebuano-GJA provides few compatible observed forms. The grammar sample and the read-speech source have different vocabulary.


| Top ranks | Share of source mass |
|---:|---:|
| 100 | 49.67% |
| 500 | 50.75% |
| 1,000 | 50.75% |
| 2,000 | 50.75% |
| 5,000 | 50.75% |


[V] Rank edges 1000, 2000, 3000, 5000, 7000, 10000. Source mass 49,424, assigned mass 25,085. Where the edition uses binned frequencies this is relative weight, otherwise it is observed or weighted token count.

[V] First 20 ranked keys: sa, nga, ang, mga, ug, ikaw, usa, kay, og, ka, kini, aduna, o, dili, kon, pa, si, na, gikan, alang. The list is a diagnostic for register, tokenization and grammatical words. It has no editorial approval.

[V] Script check: {'LATIN': 229}. Excluded candidate mass outside the target writing system: 0. The runtime checks every alphabetic character before ranking. Histogram groups by the first alphabetic character.

[V] Unicode NFC and lowercase with source spellings retained. Unassigned and ambiguous readings follow the documented source-specific adapter policy.

Replay from a full checkout with Python 3.11 or later:

```sh
python3 -I backend/tools/lexicon/build_lexicon.py ceb --out /tmp/lex-ceb-companion --companion --dry-run
```


## Inputs and grants

| Input | Type | SHA-256 | Edition |
|---|---|---|---|
| fleurs_train | data | `570f99a83a8d49257cd95dab359c3ee6f5d5e2110ea7c39d7f4e4d3235be4e72` | [source](https://huggingface.co/datasets/google/fleurs/resolve/70bb2e84b976b7e960aa89f1c648e09c59f894dd/data/ceb_ph/train.tsv) |
| fleurs_dev | data | `22e98fd67069aa88a61cd2115d576d2fd090ebe576fa421f351bfcec0ebe23ab` | [source](https://huggingface.co/datasets/google/fleurs/resolve/70bb2e84b976b7e960aa89f1c648e09c59f894dd/data/ceb_ph/dev.tsv) |
| fleurs_test | data | `ee76e701edf5bcd1761a855fea93abfdbd8b42d7961158ce13b777fcd25f0c75` | [source](https://huggingface.co/datasets/google/fleurs/resolve/70bb2e84b976b7e960aa89f1c648e09c59f894dd/data/ceb_ph/test.tsv) |
| fleurs_declaration | evidence | `688f79f2a5c731af3796e9f683eb02f9b3f09d040decd8c5625d0f37098e71c6` | [source](https://huggingface.co/datasets/google/fleurs/resolve/70bb2e84b976b7e960aa89f1c648e09c59f894dd/README.md) |
| fleurs_terms | terms | `9ba9550ad48438d0836ddab3da480b3b69ffa0aac7b7878b5a0039e7ab429411` | [source](https://creativecommons.org/licenses/by/4.0/legalcode.txt) |
| flores_declaration | evidence | `0ba6a247bcc2a14825c8e69223c715276e44f9630bdb1bdbddbef9136acba7b5` | [source](https://raw.githubusercontent.com/facebookresearch/flores/main/README.md) |
| flores_terms | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |
| morphology_declaration | evidence | `62708cacce7aa12f7be3301bb44f06e2134a6b1ab3f1d16359f2aba5b05cf7f2` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Cebuano-GJA/r2.17/README.md) |
| morphology_license | terms | `899b1804a12ebc090b96339614eede1b64b686721b650a71430b55b5235f7f79` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Cebuano-GJA/r2.17/LICENSE.txt) |
| morph0 | data | `da9fbfb8260d91d6a0bc14c44ac917fcd848c5b2f7f725d79c548ee27078a96c` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Cebuano-GJA/r2.17/ceb_gja-ud-test.conllu) |

[V] **CC-BY-4.0** — Google FLEURS, Conneau et al. “All datasets are licensed under the [Creative Commons license (CC-BY)](https://creativecommons.org/licenses/).” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://huggingface.co/datasets/google/fleurs/resolve/70bb2e84b976b7e960aa89f1c648e09c59f894dd/README.md)

[V] **CC-BY-SA-4.0** — FLORES-200 underlying transcript material, Meta AI and collaborators. “* FLORES-200: CC-BY-SA 4.0” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://raw.githubusercontent.com/facebookresearch/flores/main/README.md)

[V] **CC-BY-SA-4.0** — Universal Dependencies Cebuano-GJA r2.17; treebank authors and contributors named in the source README. “License: CC BY-SA 4.0” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://raw.githubusercontent.com/UniversalDependencies/UD_Cebuano-GJA/r2.17/README.md)

The companion manifest maps each grant to its individual data inputs and the terms included in the local output.
