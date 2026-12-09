# sk lexicon build

[V-doc] Curriculum source and requested morphology at the pinned revision. [Frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/cd099a1da3b7ae549aa89448cc62e19ea8acbbcd/docs/curriculum/frequency/sk.md)

[V] Reviewed source declarations and digest pins on 2026-12-09. Edition **2018 / UD r2.15**.

**BUILT**. [V] `11,714` lemmas and `22,993` form–lemma rows from FrequencyWords 2018 + Slovak-SNK.

[V] Observed CoNLL-U lemma readings joined to the stated FrequencyWords counts. Unknown surfaces stay in the coverage denominator. This bootstrap measures only source-attested mappings; full planned morphological analysis remains open.

[V-doc] Preferred mapping in the curriculum: Stanza 1.15.1 (Stanford NLP, Apache License 2.0 [V, https://pypi.org/pypi/stanza/json read 2026-12-09]) with its Slovak model trained on UD_Slovak-SNK (CC BY-SA 4.0 [V UD_Slovak-SNK page, universaldependencies.org, read 2026-12-09]); model-weight terms not read, treated as CC BY-SA-derived.

[I] Interpretation and release limit: Unmatched subtitle surfaces have no attested reading in this treebank. The source register remains subtitle dialogue.


| Top ranks | Share of source mass |
|---:|---:|
| 100 | 54.38% |
| 500 | 70.20% |
| 1,000 | 74.49% |
| 2,000 | 77.54% |
| 5,000 | 79.64% |


[V] Rank edges 500, 1000, 2000, 3000, 5000, 8000, 12000. Source mass 50,858,874, assigned mass 40,684,828. Where the edition uses binned frequencies this is relative weight, otherwise it is observed or weighted token count.

[V] First 20 ranked keys: byť, to, sa, a, ja, na, že, si, mať, čo, ty, v, nie, on, ako, s, ten, vedieť, môcť, tak. The list is a diagnostic for register, tokenization and grammatical words. It has no editorial approval.

[V] Script check: {'LATIN': 11714}. Excluded candidate mass outside the target writing system: 0. The runtime checks every alphabetic character before ranking. Histogram groups by the first alphabetic character.

[V] Unicode NFC and lowercase with source spellings retained. Unassigned and ambiguous readings follow the documented source-specific adapter policy.

Replay from a full checkout with Python 3.11 or later:

```sh
python3 -I backend/tools/lexicon/build_lexicon.py sk --out /tmp/lex-sk --dry-run
```


## Inputs and grants

| Input | Type | SHA-256 | Edition |
|---|---|---|---|
| frequencies | data | `83e57bd891ba644afee82cddcb8cdc209df2b69bdb6c6771a83907f490348632` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/content/2018/sk/sk_full.txt) |
| frequency_declaration | evidence | `a92fcc50e27f7b2d5860ec1c1ce794dc4c892d945bfa4c8c3136cdfd213ee710` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md) |
| frequency_terms | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |
| morphology_declaration | evidence | `bab9451a3cab7108ca4d4d6b41a8abd9e4e0290f0883aae6ed0faebcb3048982` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Slovak-SNK/r2.15/README.md) |
| morphology_license | terms | `899b1804a12ebc090b96339614eede1b64b686721b650a71430b55b5235f7f79` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Slovak-SNK/r2.15/LICENSE.txt) |
| morph0 | data | `f3b4d37ac0c4baf08758aaa590f914c9dfbe3afbaa55b1a46c20caf52e11c2d4` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Slovak-SNK/r2.15/sk_snk-ud-dev.conllu) |
| morph1 | data | `ed843ed9dd26b22586fd7b550a807cf020320bb426c7225f4355195bc00caf3a` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Slovak-SNK/r2.15/sk_snk-ud-test.conllu) |
| morph2 | data | `886953abbb9eab9d807af619a6a138903bac6a2892c92e611ed33289e6e7c91f` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Slovak-SNK/r2.15/sk_snk-ud-train.conllu) |

[V] **CC-BY-SA-4.0** — Hermit Dave, FrequencyWords 2018 (OPUS OpenSubtitles 2018). “CC-by-sa-4.0 for content.” Attribute the source and changes; share adapted frequency database under CC BY-SA 4.0. [Declaration](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md)

[V] **CC-BY-SA-4.0** — Universal Dependencies Slovak-SNK r2.15; original treebank authors and contributors credited in the linked README. “License: CC BY-SA 4.0” Retain attribution and change notice; redistribute adaptation under CC BY-SA 4.0 when required. [Declaration](https://raw.githubusercontent.com/UniversalDependencies/UD_Slovak-SNK/r2.15/README.md)

The manifest maps each grant to its individual data inputs and the terms included in the local output.
