# zh lexicon build

[V-doc] Curriculum source and requested morphology at the pinned revision. [Frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/cd099a1da3b7ae549aa89448cc62e19ea8acbbcd/docs/curriculum/frequency/zh.md)

[V] Reviewed source declarations and digest pins on 2026-12-09. Edition **wordfreq 912caf64b657478d1dff1138efdc078947d54bb1**.

**BUILT**. [V] `297,111` lemmas and `297,111` form–lemma rows from wordfreq.

[V] Binned wordfreq primary lexical frequencies, including total mass; Chinese primary segmented citation entries are identity keys with POS X. Other targets use observed CoNLL-U morphology and retain unmatched mass. Companion corpus reordering remains separate.

[V-doc] Preferred mapping in the curriculum: n/a for lemmas (Chinese has no inflection; the unit is the segmented word); segmenters jieba 0.42.1 (MIT) for counting and spacy-pkuseg (MIT) for display [V, licences read 9 Dec 2026].

[I] Interpretation and release limit: Wordfreq segmented written spellings are identity form→lemma keys, with POS X. Script varieties and full dictionary segmentation still require review.


| Top ranks | Share of source mass |
|---:|---:|
| 100 | 33.36% |
| 500 | 51.09% |
| 1,000 | 59.81% |
| 2,000 | 68.67% |
| 5,000 | 79.03% |


[V] Rank edges 300, 600, 1500, 3000, 5500, 8500, 11000. Source mass 0.98893898, assigned mass 0.94448482. Where the edition uses binned frequencies this is relative weight, otherwise it is observed or weighted token count.

[V] First 20 ranked keys: 的, 是, 在, 了, 我, 和, 有, 不, 人, 也, 你, 为, 他, 这, 中, 与, 年, 对, 就, 都. The list is a diagnostic for register, tokenization and grammatical words. It has no editorial approval.

[V] Script check: {'CJK': 297111}. Excluded candidate mass outside the target writing system: 0. The runtime checks every alphabetic character before ranking. Histogram groups by the first alphabetic character.

[V] Unicode NFC and lowercase with source spellings retained. Count supplied wordfreq segmentation. Preserve distinct written citation keys, with no conversion between simplified and traditional forms.

Replay from a full checkout with Python 3.11 or later:

```sh
python3 -I backend/tools/lexicon/build_lexicon.py zh --out /tmp/lex-zh --dry-run
```


## Inputs and grants

| Input | Type | SHA-256 | Edition |
|---|---|---|---|
| wordfreq | data | `e079d7aaff1cfb92874850cb3ffbc7b611af939d9d671c1cbda932d968467cdd` | [source](https://raw.githubusercontent.com/rspeer/wordfreq/912caf64b657478d1dff1138efdc078947d54bb1/wordfreq/data/large_zh.msgpack.gz) |
| frequency_declaration | evidence | `0f1db058e1df2e6bda2db5d0ea851a7111d2390ec16a9939d971ef53ea24f684` | [source](https://raw.githubusercontent.com/rspeer/wordfreq/912caf64b657478d1dff1138efdc078947d54bb1/README.md) |
| frequency_terms | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |
| data_notice | notice | `d9b104dafe63886af55e7cea7484824e32e12d4e1f57f319923dd643b36d6b15` | [source](https://raw.githubusercontent.com/rspeer/wordfreq/912caf64b657478d1dff1138efdc078947d54bb1/NOTICE.md) |

[V] **CC-BY-SA-4.0** — wordfreq, Robyn Speer and contributors; upstream attributions in pinned NOTICE.md. “redistributed under a Creative Commons Attribution-ShareAlike 4.0” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://raw.githubusercontent.com/rspeer/wordfreq/912caf64b657478d1dff1138efdc078947d54bb1/README.md)

The manifest maps each grant to its individual data inputs and the terms included in the local output.
