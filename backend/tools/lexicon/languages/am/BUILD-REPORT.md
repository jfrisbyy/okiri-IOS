# am lexicon build

[V-doc] Curriculum source and requested morphology at the pinned revision. [Frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/cd099a1da3b7ae549aa89448cc62e19ea8acbbcd/docs/curriculum/frequency/am.md)

[V] Reviewed source declarations and digest pins on 2026-12-09. Edition **70bb2e84b976b7e960aa89f1c648e09c59f894dd**.

**BUILT**. [V] `481` lemmas and `503` form–lemma rows from FLEURS + Amharic-ATT.

[V] Count lexical tokens in deduplicated primary FLEURS transcriptions and retain only independently observed surface/lemma readings. Label sparse or incomplete morphology explicitly.

[V-doc] Preferred mapping in the curriculum: HornMorpho (hltdi/HornMorpho v5.3.6; GPL-3.0 per docs/languages/am.md S17 [V-doc], licence file not opened; server-side only in lang-nlp, never on device), with Okiri's own clitic splitter as fallback (Okiri code, no third-party licence).

[I] Interpretation and release limit: This build falls below 5,000 lemmas. FLEURS read speech shares only a small lexical intersection with Amharic-ATT. Prefix and suffix segmentation remain outside this baseline.


| Top ranks | Share of source mass |
|---:|---:|
| 100 | 16.19% |
| 500 | 20.35% |
| 1,000 | 20.35% |
| 2,000 | 20.35% |
| 5,000 | 20.35% |


[V] Rank edges 500, 1000, 2000, 3000, 5000, 7500, 10000. Source mass 32,140, assigned mass 6,541. Where the edition uses binned frequencies this is relative weight, otherwise it is observed or weighted token count.

[V] First 20 ranked keys: ላይ, ውስጥ, ወደ, ጊዜ, በ, በጣም, ነበር, ጋር, ግን, እንደ, አንድ, ብዙ, ሰዎች, ይህ, ነገር, በኋላ, ከ, ሁኔታ, እስከ, መንገድ. The list is a diagnostic for register, tokenization and grammatical words. It has no editorial approval.

[V] Script check: {'ETHIOPIC': 481}. Excluded candidate mass outside the target writing system: 0. The runtime checks every alphabetic character before ranking. Histogram groups by the first alphabetic character.

[V] Unicode NFC and lowercase with source spellings retained. Unassigned and ambiguous readings follow the documented source-specific adapter policy.

Replay from a full checkout with Python 3.11 or later:

```sh
python3 -I backend/tools/lexicon/build_lexicon.py am --out /tmp/lex-am --dry-run
```


## Inputs and grants

| Input | Type | SHA-256 | Edition |
|---|---|---|---|
| fleurs_train | data | `8ed7f208e511a08be00bca686706368ced79c876a576ac5bba03308377c6e233` | [source](https://huggingface.co/datasets/google/fleurs/resolve/70bb2e84b976b7e960aa89f1c648e09c59f894dd/data/am_et/train.tsv) |
| fleurs_dev | data | `6e37bdc090862a810a4e28b5f2148e35ec838b642dbc01ee6ad9504848aa1569` | [source](https://huggingface.co/datasets/google/fleurs/resolve/70bb2e84b976b7e960aa89f1c648e09c59f894dd/data/am_et/dev.tsv) |
| fleurs_test | data | `92c5a8c1837a83d719e890946872dc69d164f5e41011919e49ea86984e8eca0d` | [source](https://huggingface.co/datasets/google/fleurs/resolve/70bb2e84b976b7e960aa89f1c648e09c59f894dd/data/am_et/test.tsv) |
| fleurs_declaration | evidence | `688f79f2a5c731af3796e9f683eb02f9b3f09d040decd8c5625d0f37098e71c6` | [source](https://huggingface.co/datasets/google/fleurs/resolve/70bb2e84b976b7e960aa89f1c648e09c59f894dd/README.md) |
| fleurs_terms | terms | `9ba9550ad48438d0836ddab3da480b3b69ffa0aac7b7878b5a0039e7ab429411` | [source](https://creativecommons.org/licenses/by/4.0/legalcode.txt) |
| flores_declaration | evidence | `0ba6a247bcc2a14825c8e69223c715276e44f9630bdb1bdbddbef9136acba7b5` | [source](https://raw.githubusercontent.com/facebookresearch/flores/main/README.md) |
| flores_terms | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |
| morphology_declaration | evidence | `807b3a58abcf84948fb31654906bf7b4e5a313cf5e47e8c332a95f7a7835a047` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Amharic-ATT/r2.17/README.md) |
| morphology_license | terms | `899b1804a12ebc090b96339614eede1b64b686721b650a71430b55b5235f7f79` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Amharic-ATT/r2.17/LICENSE.txt) |
| morph0 | data | `7960fde84b71012ee0aac89fc6a23fb13856f095b0186d48f220ab09115bc0c3` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Amharic-ATT/r2.17/am_att-ud-test.conllu) |

[V] **CC-BY-4.0** — Google FLEURS, Conneau et al. “All datasets are licensed under the [Creative Commons license (CC-BY)](https://creativecommons.org/licenses/).” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://huggingface.co/datasets/google/fleurs/resolve/70bb2e84b976b7e960aa89f1c648e09c59f894dd/README.md)

[V] **CC-BY-SA-4.0** — FLORES-200 underlying transcript material, Meta AI and collaborators. “* FLORES-200: CC-BY-SA 4.0” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://raw.githubusercontent.com/facebookresearch/flores/main/README.md)

[V] **CC-BY-SA-4.0** — Universal Dependencies Amharic-ATT r2.17; treebank authors and contributors named in the source README. “License: CC BY-SA 4.0” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://raw.githubusercontent.com/UniversalDependencies/UD_Amharic-ATT/r2.17/README.md)

The manifest maps each grant to its individual data inputs and the terms included in the local output.
