# gl lexicon build

[V-doc] Curriculum source and requested morphology at the pinned revision. [Frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/e88933bdc7e328dbf73e7a464f3a3d930e5593fa/docs/curriculum/frequency/gl.md)

[V] Reviewed source declarations and digest pins on 2026-12-09. Edition **FrequencyWords 2018, ranked subset**.

**BUILT**. [V] `3,335` lemmas and `4,730` form–lemma rows from FrequencyWords 2018 + Galician-PUD.

[V] Rank source-attested form/lemma observations against the pinned FrequencyWords counts. Report unmatched weight and unimplemented full morphology separately.

[V-doc] Preferred mapping in the curriculum: Linguakit (CiTIUS, Universidade de Santiago de Compostela), GPL-3.0 [V: https://raw.githubusercontent.com/citiususc/Linguakit/master/LICENSE read 2026-12-09], run server-side only; Galician contraction splitting and lemmatisation [V: its README lists Galician for the tagger and lemmatiser].

[I] Interpretation and release limit: This build falls below 5,000 lemmas. Galician-PUD form coverage limits this edition.


| Top ranks | Share of source mass |
|---:|---:|
| 100 | 49.83% |
| 500 | 61.42% |
| 1,000 | 64.55% |
| 2,000 | 66.34% |
| 5,000 | 66.71% |


[V] Rank edges 500, 1000, 2000, 3000, 5000, 8000, 12000. Source mass 1,738,143, assigned mass 1,159,507. Where the edition uses binned frequencies this is relative weight, otherwise it is observed or weighted token count.

[V] First 20 ranked keys: o, que, ser, non, de, e, un, estar, a, ter, se, para, por, en, seu, todo, poder, meu, como, si. The list is a diagnostic for register, tokenization and grammatical words. It has no editorial approval.

[V] Script check: {'LATIN': 3335}. Excluded candidate mass outside the target writing system: 0. The runtime checks every alphabetic character before ranking. Histogram groups by the first alphabetic character.

[V] Unicode NFC and lowercase with source spellings retained. Unassigned and ambiguous readings follow the documented source-specific adapter policy.

Replay from a full checkout with Python 3.11 or later:

```sh
python3 -I backend/tools/lexicon/build_lexicon.py gl --out /tmp/lex-gl --dry-run
```


## Inputs and grants

| Input | Type | SHA-256 | Edition |
|---|---|---|---|
| frequencies | data | `9626900dafea823ac52cd6ee70159afc54486f732d3d1be0c4674d5c007a245a` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/content/2018/gl/gl_full.txt) |
| frequency_declaration | evidence | `a92fcc50e27f7b2d5860ec1c1ce794dc4c892d945bfa4c8c3136cdfd213ee710` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md) |
| frequency_terms | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |
| morphology_declaration | evidence | `5c7f9bf729c65f7ba72439d1481bad789560d7ab1c857400a039ef8ffb0c702b` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Galician-PUD/r2.17/README.md) |
| morphology_license | terms | `899b1804a12ebc090b96339614eede1b64b686721b650a71430b55b5235f7f79` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Galician-PUD/r2.17/LICENSE.txt) |
| morph0 | data | `4fc7406056b0445c2e0f368b0f9be507c3b096c85e2b5dfd108bb1e052bc7d41` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Galician-PUD/r2.17/gl_pud-ud-test.conllu) |

[V] **CC-BY-SA-4.0** — Hermit Dave, FrequencyWords 2018 (OPUS OpenSubtitles 2018). “CC-by-sa-4.0 for content.” Attribute the source and changes; share adapted frequency database under CC BY-SA 4.0. [Declaration](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md)

[V] **CC-BY-SA-4.0** — Universal Dependencies Galician-PUD r2.17; treebank authors and contributors named in the source README. “License: CC BY-SA 4.0” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://raw.githubusercontent.com/UniversalDependencies/UD_Galician-PUD/r2.17/README.md)

The manifest maps each grant to its individual data inputs and the terms included in the local output.
