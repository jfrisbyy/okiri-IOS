# it lexicon build

[V-doc] Curriculum source and requested morphology at the pinned revision. [Frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/a944b49147553693990e89ca92b7fe14ae762da1/docs/curriculum/frequency/it.md)

[V] Reviewed source declarations and digest pins on 2026-12-09. Edition **FrequencyWords 2018, ranked subset**.

**BUILT**. [V] `3,823` lemmas and `5,257` form–lemma rows from FrequencyWords 2018 + Italian-TWITTIRO.

[V] Rank source-attested form/lemma observations against the pinned FrequencyWords counts. Report unmatched weight and unimplemented full morphology separately.

[V-doc] Preferred mapping in the curriculum: Morph-it! 0.4.8 (Baroni and Zanchetta, SSLMIT Bologna), a form-lemma-feature lexicon, dual-licensed CC BY-SA 2.0 and LGPL [V: https://docs.sslmit.unibo.it/doku.php?id=resources:morph-it and the README in the archive, read 2026-12-09], used as a server-side lookup with Okiri's clitic and accent rules (§Build); no NC-trained tagger model in the shipped path.

[I] Interpretation and release limit: This build falls below 5,000 lemmas. Italian-TWITTIRO has limited surface inventory. Higher coverage needs additional admitted inflectional evidence.


| Top ranks | Share of source mass |
|---:|---:|
| 100 | 56.16% |
| 500 | 70.46% |
| 1,000 | 73.64% |
| 2,000 | 75.19% |
| 5,000 | 75.44% |


[V] Rank edges 500, 1000, 2000, 3000, 5000, 8000, 12000. Source mass 247,073,874, assigned mass 186,390,932. Where the edition uses binned frequencies this is relative weight, otherwise it is observed or weighted token count.

[V] First 20 ranked keys: il, essere, e, avere, di, uno, non, che, a, per, fare, in, questo, mi, cosa, ci, si, ma, andare, mio. The list is a diagnostic for register, tokenization and grammatical words. It has no editorial approval.

[V] Script check: {'LATIN': 3823}. Excluded candidate mass outside the target writing system: 0. The runtime checks every alphabetic character before ranking. Histogram groups by the first alphabetic character.

[V] Unicode NFC and lowercase with source spellings retained. Unassigned and ambiguous readings follow the documented source-specific adapter policy.

Replay from a full checkout with Python 3.11 or later:

```sh
python3 -I backend/tools/lexicon/build_lexicon.py it --out /tmp/lex-it --dry-run
```


## Inputs and grants

| Input | Type | SHA-256 | Edition |
|---|---|---|---|
| frequencies | data | `b23b0c6a3f59c1da1c7caa667b9df5699e95323fee20a05f343c7d7dae73c4be` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/content/2018/it/it_full.txt) |
| frequency_declaration | evidence | `a92fcc50e27f7b2d5860ec1c1ce794dc4c892d945bfa4c8c3136cdfd213ee710` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md) |
| frequency_terms | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |
| morphology_declaration | evidence | `a701c4a8bdd3ac4fb9a6c9e7e4938f370e9c9184fcd045d4acf16ff44cf69d21` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Italian-TWITTIRO/r2.17/README.md) |
| morphology_license | terms | `899b1804a12ebc090b96339614eede1b64b686721b650a71430b55b5235f7f79` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Italian-TWITTIRO/r2.17/LICENSE.txt) |
| morph0 | data | `1f16040ae17395d2910784742e6b3344620a67937524d47ed96fd56f811a8c99` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Italian-TWITTIRO/r2.17/it_twittiro-ud-dev.conllu) |
| morph1 | data | `ae8560ce8471d20fda2e242dc45b3be7d2e0e8f0ccec323a7750fe7511f8b9d4` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Italian-TWITTIRO/r2.17/it_twittiro-ud-test.conllu) |
| morph2 | data | `a470b66a73d2d489113de4f0591b1c61cf3848c6a94cedf33a8379d7e39a24f2` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Italian-TWITTIRO/r2.17/it_twittiro-ud-train.conllu) |

[V] **CC-BY-SA-4.0** — Hermit Dave, FrequencyWords 2018 (OPUS OpenSubtitles 2018). “CC-by-sa-4.0 for content.” Attribute the source and changes; share adapted frequency database under CC BY-SA 4.0. [Declaration](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md)

[V] **CC-BY-SA-4.0** — Universal Dependencies Italian-TWITTIRO r2.17; treebank authors and contributors named in the source README. “License: CC BY-SA 4.0” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://raw.githubusercontent.com/UniversalDependencies/UD_Italian-TWITTIRO/r2.17/README.md)

The manifest maps each grant to its individual data inputs and the terms included in the local output.
