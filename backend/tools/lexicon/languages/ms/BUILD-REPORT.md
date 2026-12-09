# ms lexicon build

[V-doc] Curriculum source and requested morphology at the pinned revision. [Frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/d0240afd72cb5392cc55feb919c849fd847f1315/docs/curriculum/frequency/ms.md)

[V] Reviewed source declarations and digest pins on 2026-12-09. Edition **FrequencyWords 2018**.

**BUILT**. [V] `5,407` lemmas and `6,024` form–lemma rows from FrequencyWords + Wiktionary.

[V] Primary token counts joined to Wiktionary headwords and explicit inflection readings. Ambiguous or unattested forms remain in the coverage denominator. This is a bounded observed-mapping baseline; planned full morphology and register reweighting are separate.

[V-doc] Preferred mapping in the curriculum: Malaya stemmer (MIT, https://github.com/huseinzol05/malaya, LICENSE read 2026-12-09 by the author [V]) plus Okiri clitic splitting and root-plus-affix rules; MALINDO Morph for evaluation only until its licence is confirmed.

[I] Interpretation and release limit: Coverage is limited to unambiguous dictionary headwords or explicitly attested inflections.


| Top ranks | Share of source mass |
|---:|---:|
| 100 | 41.84% |
| 500 | 58.81% |
| 1,000 | 63.53% |
| 2,000 | 66.47% |
| 5,000 | 67.57% |


[V] Rank edges 1000, 2000, 3000, 5000, 8000, 12000. Source mass 11,054,078, assigned mass 7,469,871. Where the edition uses binned frequencies this is relative weight, otherwise it is observed or weighted token count.

[V] First 20 ranked keys: saya, dia, awak, ini, di, dan, akan, tidak, kita, apa, kamu, untuk, ada, boleh, mereka, dengan, anda, tahu, ke, kami. The list is a diagnostic for register, tokenization and grammatical words. It has no editorial approval.

[V] Script check: {'LATIN': 5407}. Excluded candidate mass outside the target writing system: 0. The runtime checks every alphabetic character before ranking. Histogram groups by the first alphabetic character.

[V] Unicode NFC and lowercase with source spellings retained. Unassigned and ambiguous readings follow the documented source-specific adapter policy.

Replay from a full checkout with Python 3.11 or later:

```sh
python3 -I backend/tools/lexicon/build_lexicon.py ms --out /tmp/lex-ms --dry-run
```


## Inputs and grants

| Input | Type | SHA-256 | Edition |
|---|---|---|---|
| frequencies | data | `35e1840ab6d69bc7e1674261cf4250d6e30bed720b77a4fe9b957b4fa27554d0` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/content/2018/ms/ms_full.txt) |
| frequency_declaration | evidence | `a92fcc50e27f7b2d5860ec1c1ce794dc4c892d945bfa4c8c3136cdfd213ee710` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md) |
| frequency_terms | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |
| dictionary | data | `d4b211c01a2206ae4136a6b35ca0cd1412e053cf95bcb639837a4f4559d3c592` | [source](https://kaikki.org/dictionary/Malay/kaikki.org-dictionary-Malay.jsonl) |
| dictionary_declaration | evidence | `cf9de3055d71ac51596e43a998724fc8ee192177fc7720f7227b02205e4b9e67` | [source](https://kaikki.org/dictionary/) |
| dictionary_terms_pointer | evidence | `5baa4317d0a161c6f64e140e0c3e404bba8bf1f16ea9c08373e78ef7d45fddfb` | [source](https://en.wiktionary.org/wiki/Wiktionary:Copyrights) |
| dictionary_license | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |

[V] **CC-BY-SA-4.0** — Hermit Dave, FrequencyWords 2018 (OPUS OpenSubtitles 2018). “CC-by-sa-4.0 for content.” Attribute the source and changes; share adapted frequency database under CC BY-SA 4.0. [Declaration](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md)

[V] **CC-BY-SA-4.0** — English Wiktionary contributors, Malay entries; extracted by Wiktextract / kaikki.org. See individual page history on en.wiktionary.org for contributing authors. “This data is made available under the same licenses as Wiktionary - both CC-BY-SA and GFDL.” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://kaikki.org/dictionary/)

The manifest maps each grant to its individual data inputs and the terms included in the local output.
