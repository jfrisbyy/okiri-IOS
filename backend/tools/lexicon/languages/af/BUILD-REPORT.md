# af lexicon build

[V-doc] Curriculum source and requested morphology at the pinned revision. [Frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/a944b49147553693990e89ca92b7fe14ae762da1/docs/curriculum/frequency/af.md)

[V] Reviewed source declarations and digest pins on 2026-12-09. Edition **FrequencyWords 2018, ranked subset**.

**BUILT**. [V] `2,315` lemmas and `2,807` form–lemma rows from FrequencyWords 2018 + Afrikaans-AfriBooms.

[V] Rank source-attested form/lemma observations against the pinned FrequencyWords counts. Report unmatched weight and unimplemented full morphology separately.

[V-doc] Preferred mapping in the curriculum: Stanza 1.15.1 (code Apache-2.0 [V] PyPI) with its Afrikaans model, trained on UD Afrikaans-AfriBooms [I] (treebank licence CC BY-SA 4.0 [V] https://universaldependencies.org/treebanks/af_afribooms/index.html); model-weights terms [I]; plus Okiri's own rules for apostrophe clitics, diminutives, ge- participles and separable verbs (okiri-own).

[I] Interpretation and release limit: This build falls below 5,000 lemmas. Only corpus-attested Afrikaans-AfriBooms readings match the subtitle inventory.


| Top ranks | Share of source mass |
|---:|---:|
| 100 | 60.83% |
| 500 | 73.32% |
| 1,000 | 75.97% |
| 2,000 | 77.17% |
| 5,000 | 77.27% |


[V] Rank edges 500, 1000, 2000, 3000, 5000, 8000, 12000. Source mass 338,484, assigned mass 261,531. Where the edition uses binned frequencies this is relative weight, otherwise it is observed or weighted token count.

[V] First 20 ranked keys: wees, die, nie, ek, het, jy, dit, my, en, ons, wat, jou, van, in, sal, te, kan, hy, vir, sy. The list is a diagnostic for register, tokenization and grammatical words. It has no editorial approval.

[V] Script check: {'LATIN': 2315}. Excluded candidate mass outside the target writing system: 0. The runtime checks every alphabetic character before ranking. Histogram groups by the first alphabetic character.

[V] Unicode NFC and lowercase with source spellings retained. Unassigned and ambiguous readings follow the documented source-specific adapter policy.

Replay from a full checkout with Python 3.11 or later:

```sh
python3 -I backend/tools/lexicon/build_lexicon.py af --out /tmp/lex-af --dry-run
```


## Inputs and grants

| Input | Type | SHA-256 | Edition |
|---|---|---|---|
| frequencies | data | `c3c0a0a2f3935deb9d2d418e9c94a4edc6a5ce96c668d80d14a133b75631cff9` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/content/2018/af/af_full.txt) |
| frequency_declaration | evidence | `a92fcc50e27f7b2d5860ec1c1ce794dc4c892d945bfa4c8c3136cdfd213ee710` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md) |
| frequency_terms | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |
| morphology_declaration | evidence | `a4a199ee75ba3e5d2471a43f0ba6753d372db70292fd8923dd0e4a770cfa27b8` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Afrikaans-AfriBooms/r2.17/README.txt) |
| morphology_license | terms | `899b1804a12ebc090b96339614eede1b64b686721b650a71430b55b5235f7f79` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Afrikaans-AfriBooms/r2.17/LICENSE.txt) |
| morph0 | data | `9be338cd501863631e03c123be2399e32b3d845d91347e5d6aa10c76254fbb49` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Afrikaans-AfriBooms/r2.17/af_afribooms-ud-dev.conllu) |
| morph1 | data | `e41f9111795ea733f91a93787e76a3191a088c213375c50f8ec6a9597a94e967` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Afrikaans-AfriBooms/r2.17/af_afribooms-ud-test.conllu) |
| morph2 | data | `5dfd07a87750b4b535eca5a4b4254352d2d40fbdd3fc1a9d332e62cec0f0c05f` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Afrikaans-AfriBooms/r2.17/af_afribooms-ud-train.conllu) |

[V] **CC-BY-SA-4.0** — Hermit Dave, FrequencyWords 2018 (OPUS OpenSubtitles 2018). “CC-by-sa-4.0 for content.” Attribute the source and changes; share adapted frequency database under CC BY-SA 4.0. [Declaration](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md)

[V] **CC-BY-SA-4.0** — Universal Dependencies Afrikaans-AfriBooms r2.17; treebank authors and contributors named in the source README. “License: CC BY-SA 4.0” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://raw.githubusercontent.com/UniversalDependencies/UD_Afrikaans-AfriBooms/r2.17/README.txt)

The manifest maps each grant to its individual data inputs and the terms included in the local output.
