# de lexicon build

[V-doc] Curriculum source and requested morphology at the pinned revision. [Frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/e88933bdc7e328dbf73e7a464f3a3d930e5593fa/docs/curriculum/frequency/de.md)

[V] Reviewed source declarations and digest pins on 2026-12-09. Edition **2018 / UD r2.15**.

**BUILT**. [V] `27,490` lemmas and `36,269` form–lemma rows from FrequencyWords 2018 + German-GSD.

[V] Observed CoNLL-U lemma readings joined to the stated FrequencyWords counts. Unknown surfaces stay in the coverage denominator. This bootstrap measures only source-attested mappings; full planned morphological analysis remains open.

[V-doc] Preferred mapping in the curriculum: simplemma (MIT code; lemma data from Měchura's lemmatization-lists ("Open Database License", version not stated in the README), Kaikki Wiktionary and others, per its README, read 2026-12-09 [V]) for the context-free form list, plus a hand ambiguity table; spaCy de_core_news_sm 3.7.0 (MIT, [V] model card 2026-12-09) for contextual recounts and separable-verb rejoining.

[I] Interpretation and release limit: Unmatched subtitle surfaces have no attested reading in this treebank. The source register remains subtitle dialogue.


| Top ranks | Share of source mass |
|---:|---:|
| 100 | 60.16% |
| 500 | 74.76% |
| 1,000 | 79.03% |
| 2,000 | 82.48% |
| 5,000 | 85.63% |


[V] Rank edges 500, 1000, 2000, 3000, 5000, 8000, 12000. Source mass 156,169,536, assigned mass 136,098,590. Where the edition uses binned frequencies this is relative weight, otherwise it is observed or weighted token count.

[V] First 20 ranked keys: der, ich, sein, sie, du, haben, ein, nicht, es, und, wir, er, was, zu, werden, in, mein, können, ihr, ja. The list is a diagnostic for register, tokenization and grammatical words. It has no editorial approval.

[V] Script check: {'LATIN': 27490}. Excluded candidate mass outside the target writing system: 1. The runtime checks every alphabetic character before ranking. Histogram groups by the first alphabetic character.

[V] Unicode NFC and lowercase with source spellings retained. Retain ß and umlauts when lowercasing.

Replay from a full checkout with Python 3.11 or later:

```sh
python3 -I backend/tools/lexicon/build_lexicon.py de --out /tmp/lex-de --dry-run
```


## Inputs and grants

| Input | Type | SHA-256 | Edition |
|---|---|---|---|
| frequencies | data | `a5fc13f4efaaf70fd9226d11295fd3cd4c2264852ee1fad22c0abaf64acec8dc` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/content/2018/de/de_full.txt) |
| frequency_declaration | evidence | `a92fcc50e27f7b2d5860ec1c1ce794dc4c892d945bfa4c8c3136cdfd213ee710` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md) |
| frequency_terms | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |
| morphology_declaration | evidence | `4f9b29ff1cb1d1b5453328ad6f4d31bc380a6de3728d8c95324b4bca520bd662` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_German-GSD/r2.15/README.md) |
| morphology_license | terms | `899b1804a12ebc090b96339614eede1b64b686721b650a71430b55b5235f7f79` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_German-GSD/r2.15/LICENSE.txt) |
| morph0 | data | `11bd2515df2b6487833f11c2d237b8f10318c4cd2643276600242b6b2666c185` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_German-GSD/r2.15/de_gsd-ud-dev.conllu) |
| morph1 | data | `9d6776ee3a9a4897bac0b015aa78533f577f19595fb0af66b91178d1f900465f` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_German-GSD/r2.15/de_gsd-ud-test.conllu) |
| morph2 | data | `cb1326edce0e4f61847416235611ae6a15d0fed9c8e403c355a1edd9a23b2c77` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_German-GSD/r2.15/de_gsd-ud-train.conllu) |

[V] **CC-BY-SA-4.0** — Hermit Dave, FrequencyWords 2018 (OPUS OpenSubtitles 2018). “CC-by-sa-4.0 for content.” Attribute the source and changes; share adapted frequency database under CC BY-SA 4.0. [Declaration](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md)

[V] **CC-BY-SA-4.0** — Universal Dependencies German-GSD r2.15; original treebank authors and contributors credited in the linked README. “License: CC BY-SA 4.0” Retain attribution and change notice; redistribute adaptation under CC BY-SA 4.0 when required. [Declaration](https://raw.githubusercontent.com/UniversalDependencies/UD_German-GSD/r2.15/README.md)

The manifest maps each grant to its individual data inputs and the terms included in the local output.
