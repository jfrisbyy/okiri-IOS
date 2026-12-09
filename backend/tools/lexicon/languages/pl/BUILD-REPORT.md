# pl lexicon build

[V-doc] Curriculum source and requested morphology at the pinned revision. [Frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/d0240afd72cb5392cc55feb919c849fd847f1315/docs/curriculum/frequency/pl.md)

[V] Reviewed source declarations and digest pins on 2026-12-09. Edition **FrequencyWords 2018, ranked subset**.

**BUILT**. [V] `4,556` lemmas and `7,136` form–lemma rows from FrequencyWords 2018 + Polish-PUD.

[V] Rank source-attested form/lemma observations against the pinned FrequencyWords counts. Report unmatched weight and unimplemented full morphology separately.

[V-doc] Preferred mapping in the curriculum: Morfeusz 2 with the SGJP/Polimorf inflection data (IPI PAN), two-clause BSD for the program and the inflection data [V, http://morfeusz.sgjp.pl/doc/license/ read 2026-12-09]; ambiguous forms split by NKJP 1M proportions (CC BY 4.0 [V]).

[I] Interpretation and release limit: This build falls below 5,000 lemmas. Only the relatively small Polish-PUD observations participate in this edition.


| Top ranks | Share of source mass |
|---:|---:|
| 100 | 45.59% |
| 500 | 54.38% |
| 1,000 | 56.27% |
| 2,000 | 57.28% |
| 5,000 | 57.55% |


[V] Rank edges 500, 1000, 2000, 3000, 5000, 8000, 12000. Source mass 237,307,833, assigned mass 136,576,147. Where the edition uses binned frequencies this is relative weight, otherwise it is observed or weighted token count.

[V] First 20 ranked keys: nie, to, być, się, on, w, ja, z, na, ten, i, że, co, mieć, do, tak, o, jak, ale, móc. The list is a diagnostic for register, tokenization and grammatical words. It has no editorial approval.

[V] Script check: {'LATIN': 4556}. Excluded candidate mass outside the target writing system: 0. The runtime checks every alphabetic character before ranking. Histogram groups by the first alphabetic character.

[V] Unicode NFC and lowercase with source spellings retained. Unassigned and ambiguous readings follow the documented source-specific adapter policy.

Replay from a full checkout with Python 3.11 or later:

```sh
python3 -I backend/tools/lexicon/build_lexicon.py pl --out /tmp/lex-pl --dry-run
```


## Inputs and grants

| Input | Type | SHA-256 | Edition |
|---|---|---|---|
| frequencies | data | `8b69a097e502a32a42db6ca37a74781f66ddc4027fe5d66b6d98b6467abae3cf` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/content/2018/pl/pl_full.txt) |
| frequency_declaration | evidence | `a92fcc50e27f7b2d5860ec1c1ce794dc4c892d945bfa4c8c3136cdfd213ee710` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md) |
| frequency_terms | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |
| morphology_declaration | evidence | `aa805b01eafd740b933855775854498431547284925f882ea8364d86a3f7b9fc` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Polish-PUD/r2.17/README.md) |
| morphology_license | terms | `e646e31fa73706dfecad49ae5c4f1948682cd6d49d43c6a2bade98b2b3250aa3` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Polish-PUD/r2.17/LICENSE.txt) |
| morph0 | data | `6dccca751cf1b701196d238b8f2a259afbddc07f45322839feb4acd99b7e90fb` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Polish-PUD/r2.17/pl_pud-ud-test.conllu) |

[V] **CC-BY-SA-4.0** — Hermit Dave, FrequencyWords 2018 (OPUS OpenSubtitles 2018). “CC-by-sa-4.0 for content.” Attribute the source and changes; share adapted frequency database under CC BY-SA 4.0. [Declaration](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md)

[V] **CC-BY-SA-4.0** — Universal Dependencies Polish-PUD r2.17; treebank authors and contributors named in the source README. “License: CC BY-SA 4.0” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://raw.githubusercontent.com/UniversalDependencies/UD_Polish-PUD/r2.17/README.md)

The manifest maps each grant to its individual data inputs and the terms included in the local output.
