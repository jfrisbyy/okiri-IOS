# hi lexicon build

[V-doc] Curriculum source and requested morphology at the pinned revision. [Frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/cd099a1da3b7ae549aa89448cc62e19ea8acbbcd/docs/curriculum/frequency/hi.md)

[V] Reviewed source declarations and digest pins on 2026-12-09. Edition **wordfreq**.

**BUILT**. [V] `8,201` lemmas and `12,396` form–lemma rows from wordfreq + Wiktionary.

[V] Primary token counts joined to Wiktionary headwords and explicit inflection readings. Ambiguous or unattested forms remain in the coverage denominator. This is a bounded observed-mapping baseline; planned full morphology and register reweighting are separate.

[V-doc] Preferred mapping in the curriculum: Okiri's own rule-based suffix stripper and Okiri-authored lexicon (okiri-own); Indic NLP Library 0.92 (MIT) for normalisation and tokenisation.

[I] Interpretation and release limit: Coverage is limited to unambiguous dictionary headwords or explicitly attested inflections.


| Top ranks | Share of source mass |
|---:|---:|
| 100 | 43.82% |
| 500 | 55.58% |
| 1,000 | 60.56% |
| 2,000 | 64.91% |
| 5,000 | 68.70% |


[V] Rank edges 1000, 2000, 3000, 5000, 7500, 10000. Source mass 0.96704544, assigned mass 0.67273373. Where the edition uses binned frequencies this is relative weight, otherwise it is observed or weighted token count.

[V] First 20 ranked keys: होना, में, और, को, का, करना, यह, जाना, लेना, पर, रहना, भी, वह, नहीं, एक, तो, ने, जो, कि, आप. The list is a diagnostic for register, tokenization and grammatical words. It has no editorial approval.

[V] Script check: {'DEVANAGARI': 8201}. Excluded candidate mass outside the target writing system: 0. The runtime checks every alphabetic character before ranking. Histogram groups by the first alphabetic character.

[V] Unicode NFC and lowercase with source spellings retained. Unassigned and ambiguous readings follow the documented source-specific adapter policy.

Replay from a full checkout with Python 3.11 or later:

```sh
python3 -I backend/tools/lexicon/build_lexicon.py hi --out /tmp/lex-hi --dry-run
```


## Inputs and grants

| Input | Type | SHA-256 | Edition |
|---|---|---|---|
| wordfreq | data | `92ccbf70297d28e97af55a2a517b95c3d8b599e4cc943fb6d4612a3d44a86992` | [source](https://raw.githubusercontent.com/rspeer/wordfreq/912caf64b657478d1dff1138efdc078947d54bb1/wordfreq/data/small_hi.msgpack.gz) |
| frequency_declaration | evidence | `0f1db058e1df2e6bda2db5d0ea851a7111d2390ec16a9939d971ef53ea24f684` | [source](https://raw.githubusercontent.com/rspeer/wordfreq/912caf64b657478d1dff1138efdc078947d54bb1/README.md) |
| frequency_terms | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |
| data_notice | notice | `d9b104dafe63886af55e7cea7484824e32e12d4e1f57f319923dd643b36d6b15` | [source](https://raw.githubusercontent.com/rspeer/wordfreq/912caf64b657478d1dff1138efdc078947d54bb1/NOTICE.md) |
| dictionary | data | `f4a417e93e7d494712a974e0ce167d071d01a75898917e194f4ca58ec7817e6c` | [source](https://kaikki.org/dictionary/Hindi/kaikki.org-dictionary-Hindi.jsonl) |
| dictionary_declaration | evidence | `cf9de3055d71ac51596e43a998724fc8ee192177fc7720f7227b02205e4b9e67` | [source](https://kaikki.org/dictionary/) |
| dictionary_terms_pointer | evidence | `5baa4317d0a161c6f64e140e0c3e404bba8bf1f16ea9c08373e78ef7d45fddfb` | [source](https://en.wiktionary.org/wiki/Wiktionary:Copyrights) |
| dictionary_license | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |

[V] **CC-BY-SA-4.0** — wordfreq, Robyn Speer and contributors; upstream attributions in pinned NOTICE.md. “redistributed under a Creative Commons Attribution-ShareAlike 4.0” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://raw.githubusercontent.com/rspeer/wordfreq/912caf64b657478d1dff1138efdc078947d54bb1/README.md)

[V] **CC-BY-SA-4.0** — English Wiktionary contributors, Hindi entries; extracted by Wiktextract / kaikki.org. See individual page history on en.wiktionary.org for contributing authors. “This data is made available under the same licenses as Wiktionary - both CC-BY-SA and GFDL.” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://kaikki.org/dictionary/)

The manifest maps each grant to its individual data inputs and the terms included in the local output.
