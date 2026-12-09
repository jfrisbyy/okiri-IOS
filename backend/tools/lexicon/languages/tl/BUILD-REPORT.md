# tl lexicon build

[V-doc] Curriculum source and requested morphology at the pinned revision. [Frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/cd099a1da3b7ae549aa89448cc62e19ea8acbbcd/docs/curriculum/frequency/tl.md)

[V] Reviewed source declarations and digest pins on 2026-12-09. Edition **70bb2e84b976b7e960aa89f1c648e09c59f894dd**.

**BUILT**. [V] `112` lemmas and `134` form–lemma rows from FLEURS + Tagalog-TRG.

[V] Count lexical tokens in deduplicated primary FLEURS transcriptions and retain only independently observed surface/lemma readings. Label sparse or incomplete morphology explicitly.

[V-doc] Preferred mapping in the curriculum: Okiri's own Tagalog affix analyser (Okiri code, okiri-own; rules not derived from a licensed database), arbitrating calamanCy tl_calamancy_md 0.2.0 lemma proposals (MIT [V, read 9 Dec 2026 by the author]) server-side only.

[I] Interpretation and release limit: This build falls below 5,000 lemmas. Tagalog-TRG has limited surface observations. Voice and focus paradigms need wider admitted readings.


| Top ranks | Share of source mass |
|---:|---:|
| 100 | 39.81% |
| 500 | 39.83% |
| 1,000 | 39.83% |
| 2,000 | 39.83% |
| 5,000 | 39.83% |


[V] Rank edges 1000, 2000, 3000, 5000, 7000, 10000. Source mass 44,461, assigned mass 17,709. Where the edition uses binned frequencies this is relative weight, otherwise it is observed or weighted token count.

[V] First 20 ranked keys: ng, sa, ang, na, mga, nang, ito, para, hindi, may, siya, kung, si, tao, ni, pa, lahat, wala, ikaw, nasa. The list is a diagnostic for register, tokenization and grammatical words. It has no editorial approval.

[V] Script check: {'LATIN': 112}. Excluded candidate mass outside the target writing system: 0. The runtime checks every alphabetic character before ranking. Histogram groups by the first alphabetic character.

[V] Unicode NFC and lowercase with source spellings retained. Unassigned and ambiguous readings follow the documented source-specific adapter policy.

Replay from a full checkout with Python 3.11 or later:

```sh
python3 -I backend/tools/lexicon/build_lexicon.py tl --out /tmp/lex-tl --dry-run
```


## Inputs and grants

| Input | Type | SHA-256 | Edition |
|---|---|---|---|
| fleurs_train | data | `af55ce1e4bfa1e47b6675b9428d7268a53779e74144a956a844842c7210c529f` | [source](https://huggingface.co/datasets/google/fleurs/resolve/70bb2e84b976b7e960aa89f1c648e09c59f894dd/data/fil_ph/train.tsv) |
| fleurs_dev | data | `c91a86fbc6b62fb914787afb017a827efdea66931e2bc40489bca9257c1f5846` | [source](https://huggingface.co/datasets/google/fleurs/resolve/70bb2e84b976b7e960aa89f1c648e09c59f894dd/data/fil_ph/dev.tsv) |
| fleurs_test | data | `3e23f5be5ebf6ae133fb2f2c3a9f4ef21498fc2de0ce9161b02b94b3f2bb553b` | [source](https://huggingface.co/datasets/google/fleurs/resolve/70bb2e84b976b7e960aa89f1c648e09c59f894dd/data/fil_ph/test.tsv) |
| fleurs_declaration | evidence | `688f79f2a5c731af3796e9f683eb02f9b3f09d040decd8c5625d0f37098e71c6` | [source](https://huggingface.co/datasets/google/fleurs/resolve/70bb2e84b976b7e960aa89f1c648e09c59f894dd/README.md) |
| fleurs_terms | terms | `9ba9550ad48438d0836ddab3da480b3b69ffa0aac7b7878b5a0039e7ab429411` | [source](https://creativecommons.org/licenses/by/4.0/legalcode.txt) |
| flores_declaration | evidence | `0ba6a247bcc2a14825c8e69223c715276e44f9630bdb1bdbddbef9136acba7b5` | [source](https://raw.githubusercontent.com/facebookresearch/flores/main/README.md) |
| flores_terms | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |
| morphology_declaration | evidence | `43348ab35821c53005f31f41ad262ed50c89ad419250190d791bef7c4ed5920a` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Tagalog-TRG/r2.17/README.md) |
| morphology_license | terms | `899b1804a12ebc090b96339614eede1b64b686721b650a71430b55b5235f7f79` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Tagalog-TRG/r2.17/LICENSE.txt) |
| morph0 | data | `d21eb1072f6da530de2e0e3a9065a76ae36559efd43afc7c6d48264024afa8c1` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Tagalog-TRG/r2.17/tl_trg-ud-test.conllu) |

[V] **CC-BY-4.0** — Google FLEURS, Conneau et al. “All datasets are licensed under the [Creative Commons license (CC-BY)](https://creativecommons.org/licenses/).” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://huggingface.co/datasets/google/fleurs/resolve/70bb2e84b976b7e960aa89f1c648e09c59f894dd/README.md)

[V] **CC-BY-SA-4.0** — FLORES-200 underlying transcript material, Meta AI and collaborators. “* FLORES-200: CC-BY-SA 4.0” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://raw.githubusercontent.com/facebookresearch/flores/main/README.md)

[V] **CC-BY-SA-4.0** — Universal Dependencies Tagalog-TRG r2.17; treebank authors and contributors named in the source README. “License: CC BY-SA 4.0” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://raw.githubusercontent.com/UniversalDependencies/UD_Tagalog-TRG/r2.17/README.md)

The manifest maps each grant to its individual data inputs and the terms included in the local output.
