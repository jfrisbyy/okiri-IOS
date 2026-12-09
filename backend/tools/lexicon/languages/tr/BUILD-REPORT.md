# tr lexicon build

[V-doc] Curriculum source and requested morphology at the pinned revision. [Frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/cd099a1da3b7ae549aa89448cc62e19ea8acbbcd/docs/curriculum/frequency/tr.md)

[V] Reviewed source declarations and digest pins on 2026-12-09. Edition **2018 / UD r2.15**.

**BUILT**. [V] `9,844` lemmas and `30,768` form–lemma rows from FrequencyWords 2018 + Turkish-BOUN.

[V] Observed CoNLL-U lemma readings joined to the stated FrequencyWords counts. Unknown surfaces stay in the coverage denominator. This bootstrap measures only source-attested mappings; full planned morphological analysis remains open.

[V-doc] Preferred mapping in the curriculum: Zemberek-NLP, Apache-2.0 (LICENSE re-read 2026-12-09 [V]); cross-check TRmorph, MIT-style notice [V, 9 Dec 2026]; ambiguous forms split by UD Turkish-BOUN proportions (CC BY-SA 4.0 [V, 2026-12-09]).

[I] Interpretation and release limit: Unmatched subtitle surfaces have no attested reading in this treebank. The source register remains subtitle dialogue.


| Top ranks | Share of source mass |
|---:|---:|
| 100 | 45.71% |
| 500 | 64.18% |
| 1,000 | 69.52% |
| 2,000 | 73.25% |
| 5,000 | 75.56% |


[V] Rank edges 1000, 2000, 3000, 5000, 8000, 12000. Source mass 224,163,257, assigned mass 169,941,724. Where the edition uses binned frequencies this is relative weight, otherwise it is observed or weighted token count.

[V] First 20 ranked keys: bir, ol, mi, bu, ben, o, ne, sen, ve, de, et, şey, için, yap, var, değil, çok, ama, evet, iste. The list is a diagnostic for register, tokenization and grammatical words. It has no editorial approval.

[V] Script check: {'LATIN': 9844}. Excluded candidate mass outside the target writing system: 0. The runtime checks every alphabetic character before ranking. Histogram groups by the first alphabetic character.

[V] Unicode NFC and lowercase with source spellings retained. Convert I to ı and İ to i before Unicode lowercase.

Replay from a full checkout with Python 3.11 or later:

```sh
python3 -I backend/tools/lexicon/build_lexicon.py tr --out /tmp/lex-tr --dry-run
```


## Inputs and grants

| Input | Type | SHA-256 | Edition |
|---|---|---|---|
| frequencies | data | `62fed3d295a3250920f8a151f597cb28208633b6ff6e7bff90faed51ee86a9a5` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/content/2018/tr/tr_full.txt) |
| frequency_declaration | evidence | `a92fcc50e27f7b2d5860ec1c1ce794dc4c892d945bfa4c8c3136cdfd213ee710` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md) |
| frequency_terms | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |
| morphology_declaration | evidence | `2be72cfe36f159584ad5c5fa378dd1a6bf9f74886b114a00f33617d61714c5dd` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Turkish-BOUN/r2.15/README.md) |
| morphology_license | terms | `899b1804a12ebc090b96339614eede1b64b686721b650a71430b55b5235f7f79` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Turkish-BOUN/r2.15/LICENSE.txt) |
| morph0 | data | `f6d1ed6e3b57b4e658177eb16089e9fb616bc68fb110eb0894c2b409e41b5c76` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Turkish-BOUN/r2.15/tr_boun-ud-dev.conllu) |
| morph1 | data | `4f74fc0f9efdd1285d781f3efd1e98cbf39cf4433df9eb4dc14162e8ed36773b` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Turkish-BOUN/r2.15/tr_boun-ud-test.conllu) |
| morph2 | data | `373fe39e3acdba3219521f54fa5ae768851fbb4bf9a31079ad1ca6590410650c` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Turkish-BOUN/r2.15/tr_boun-ud-train.conllu) |

[V] **CC-BY-SA-4.0** — Hermit Dave, FrequencyWords 2018 (OPUS OpenSubtitles 2018). “CC-by-sa-4.0 for content.” Attribute the source and changes; share adapted frequency database under CC BY-SA 4.0. [Declaration](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md)

[V] **CC-BY-SA-4.0** — Universal Dependencies Turkish-BOUN r2.15; original treebank authors and contributors credited in the linked README. “License: CC BY-SA 4.0” Retain attribution and change notice; redistribute adaptation under CC BY-SA 4.0 when required. [Declaration](https://raw.githubusercontent.com/UniversalDependencies/UD_Turkish-BOUN/r2.15/README.md)

The manifest maps each grant to its individual data inputs and the terms included in the local output.
