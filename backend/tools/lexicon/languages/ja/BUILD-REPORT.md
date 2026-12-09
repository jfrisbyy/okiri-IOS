# ja lexicon build

[V-doc] Curriculum source and requested morphology at the pinned revision. [Frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/d0240afd72cb5392cc55feb919c849fd847f1315/docs/curriculum/frequency/ja.md)

[V] Reviewed source declarations and digest pins on 2026-12-09. Edition **wordfreq 912caf64b657478d1dff1138efdc078947d54bb1**.

**BUILT**. [V] `15,732` lemmas and `17,987` form–lemma rows from wordfreq + Japanese-GSD.

[V] Binned wordfreq primary lexical frequencies, including total mass; Chinese primary segmented citation entries are identity keys with POS X. Other targets use observed CoNLL-U morphology and retain unmatched mass. Companion corpus reordering remains separate.

[V-doc] Preferred mapping in the curriculum: SudachiPy + SudachiDict (Apache-2.0, mode B normalised dictionary form) [V, licences read 9 Dec 2026]; fugashi + UniDic (modified BSD option of the GPL/LGPL/BSD triple licence) for readings [V].

[I] Interpretation and release limit: Treebank conventions surface citation spellings such as 為る. Ranking alone cannot select the preferred learner-facing spelling.


| Top ranks | Share of source mass |
|---:|---:|
| 100 | 54.28% |
| 500 | 65.23% |
| 1,000 | 70.34% |
| 2,000 | 75.57% |
| 5,000 | 81.45% |


[V] Rank edges 1000, 2000, 3500, 6000, 10000, 15000. Source mass 0.99022531, assigned mass 0.83470802. Where the edition uses binned frequencies this is relative weight, otherwise it is observed or weighted token count.

[V] First 20 ranked keys: の, だ, て, た, に, は, 為る, が, を, と, で, も, 居る, か, ます, ない, です, ず, 有る, から. The list is a diagnostic for register, tokenization and grammatical words. It has no editorial approval.

[V] Script check: {'CJK': 11939, 'HIRAGANA': 308, 'KATAKANA': 3485}. Excluded candidate mass outside the target writing system: 0.010970936. The runtime checks every alphabetic character before ranking. Histogram groups by the first alphabetic character.

[V] Unicode NFC and lowercase with source spellings retained. Frequency edition supplies segmented tokens. UD supplies only independently observed lemma readings.

Replay from a full checkout with Python 3.11 or later:

```sh
python3 -I backend/tools/lexicon/build_lexicon.py ja --out /tmp/lex-ja --dry-run
```


## Inputs and grants

| Input | Type | SHA-256 | Edition |
|---|---|---|---|
| wordfreq | data | `e6ab743b939c1802fc03791f1d58dee2861e822ceecdcdee3f0e05b863ef26d8` | [source](https://raw.githubusercontent.com/rspeer/wordfreq/912caf64b657478d1dff1138efdc078947d54bb1/wordfreq/data/large_ja.msgpack.gz) |
| frequency_declaration | evidence | `0f1db058e1df2e6bda2db5d0ea851a7111d2390ec16a9939d971ef53ea24f684` | [source](https://raw.githubusercontent.com/rspeer/wordfreq/912caf64b657478d1dff1138efdc078947d54bb1/README.md) |
| frequency_terms | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |
| data_notice | notice | `d9b104dafe63886af55e7cea7484824e32e12d4e1f57f319923dd643b36d6b15` | [source](https://raw.githubusercontent.com/rspeer/wordfreq/912caf64b657478d1dff1138efdc078947d54bb1/NOTICE.md) |
| morphology_declaration | evidence | `5256741c40fb99fc673967bcbc35c28d09666fb8cee992ee7c20d553a1c0b380` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Japanese-GSD/r2.17/README.md) |
| morphology_license | terms | `899b1804a12ebc090b96339614eede1b64b686721b650a71430b55b5235f7f79` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Japanese-GSD/r2.17/LICENSE.txt) |
| morph0 | data | `01a371062c5a1cf1ef6cb2c80e9ae53349354cad835ee7c3f3204edd86d18e80` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Japanese-GSD/r2.17/ja_gsd-ud-dev.conllu) |
| morph1 | data | `c65d2e7473493cfb3b918638885a4059aa1ffe6848fbe7fae39cd4f9a6fa03e7` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Japanese-GSD/r2.17/ja_gsd-ud-test.conllu) |
| morph2 | data | `ccc2ae8c190a33ca69dce2538c69eb28d9b8b4facb90d8b1e4aa6b077b9d1c23` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Japanese-GSD/r2.17/ja_gsd-ud-train.conllu) |

[V] **CC-BY-SA-4.0** — wordfreq, Robyn Speer and contributors; upstream attributions in pinned NOTICE.md. “redistributed under a Creative Commons Attribution-ShareAlike 4.0” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://raw.githubusercontent.com/rspeer/wordfreq/912caf64b657478d1dff1138efdc078947d54bb1/README.md)

[V] **CC-BY-SA-4.0** — Universal Dependencies Japanese-GSD r2.17; treebank authors and contributors named in the source README. “License: CC BY-SA 4.0” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://raw.githubusercontent.com/UniversalDependencies/UD_Japanese-GSD/r2.17/README.md)

The manifest maps each grant to its individual data inputs and the terms included in the local output.
