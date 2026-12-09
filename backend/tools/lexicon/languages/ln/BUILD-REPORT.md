# ln lexicon build

[V-doc] Curriculum source and requested morphology at the pinned revision. [Frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/cd099a1da3b7ae549aa89448cc62e19ea8acbbcd/docs/curriculum/frequency/ln.md)

[V] Reviewed source declarations and digest pins on 2026-12-09. Edition **WAXAL v2.0.0 5f4d8ca24f2b9d168b2ee545f1febaaff4b40580**.

**BUILT**. [V] `208` lemmas and `229` form–lemma rows from WAXAL + Wiktionary.

[V] Primary token counts joined to Wiktionary headwords and explicit inflection readings. Ambiguous or unattested forms remain in the coverage denominator. This is a bounded observed-mapping baseline; planned full morphology and register reweighting are separate.

[V-doc] Preferred mapping in the curriculum: Okiri's own conservative stemmer in ios/tools/frequency/ln/build_ln_frequency.py and segmenter ios/tools/frequency/ln/lntext.py (okiri-own code, no third-party licence); no public Lingala lemmatiser is known [I]; no Universal Dependencies treebank: [V Universal Dependencies treebank list, universaldependencies.org, read 2026-12-09: no Lingala entry on the front-page language list].

[I] Interpretation and release limit: This build falls below 5,000 lemmas. 300 WAXAL transcription rows, the first 100 of each split. Repeated image-description vocabulary can dominate the results. Full projection hit HTTP 429.


| Top ranks | Share of source mass |
|---:|---:|
| 100 | 48.04% |
| 500 | 50.18% |
| 1,000 | 50.18% |
| 2,000 | 50.18% |
| 5,000 | 50.18% |


[V] Rank edges 1000, 2000, 3000, 4500, 6000. Source mass 8,126, assigned mass 4,078. Where the edition uses binned frequencies this is relative weight, otherwise it is observed or weighted token count.

[V] First 20 ranked keys: ya, na, langi, awa, moko, pembe, kati, liboso, mona, ndako, mwana, likolo, kitoko, mibale, esika, biso, mobali, nde, -zala, balabala. The list is a diagnostic for register, tokenization and grammatical words. It has no editorial approval.

[V] Script check: {'LATIN': 208}. Excluded candidate mass outside the target writing system: 0. The runtime checks every alphabetic character before ranking. Histogram groups by the first alphabetic character.

[V] Unicode NFC and lowercase with source spellings retained. Preserve diacritics. The text projection is exactly 100 approved-format utterance rows per split.

Replay from a full checkout with Python 3.11 or later:

```sh
python3 -I backend/tools/lexicon/build_lexicon.py ln --out /tmp/lex-ln --dry-run
```


## Inputs and grants

| Input | Type | SHA-256 | Edition |
|---|---|---|---|
| transcript_train | data | `34ee73b95c3d4164e9fae41977deeabd1cc563f591eec274db84dc6108583b3d` | [source](https://datasets-server.huggingface.co/rows?dataset=google%2FWaxalNLP&config=lin_asr&split=train) |
| transcript_validation | data | `bf6d9a7e70257a97633b23c42bb617bae93c7beac84463ffe8abee75ef713daa` | [source](https://datasets-server.huggingface.co/rows?dataset=google%2FWaxalNLP&config=lin_asr&split=validation) |
| transcript_test | data | `7ad7cb5bd43a87cc59126408f10eff3c7d4b7cd9f902eabfb7a01516cde18fe2` | [source](https://datasets-server.huggingface.co/rows?dataset=google%2FWaxalNLP&config=lin_asr&split=test) |
| waxal_declaration | evidence | `60b3ffe00b11d23790e3176d42500f7ea83d8e6e663adef9f560ff438f5c475e` | [source](https://huggingface.co/datasets/google/WaxalNLP/raw/5f4d8ca24f2b9d168b2ee545f1febaaff4b40580/README.md) |
| waxal_terms | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |
| dictionary | data | `751aa3b649306d43b8432a4cc4446f14f244da542440ad977c37176f028bf930` | [source](https://kaikki.org/dictionary/Lingala/kaikki.org-dictionary-Lingala.jsonl) |
| dictionary_declaration | evidence | `cf9de3055d71ac51596e43a998724fc8ee192177fc7720f7227b02205e4b9e67` | [source](https://kaikki.org/dictionary/) |
| dictionary_terms_pointer | evidence | `5baa4317d0a161c6f64e140e0c3e404bba8bf1f16ea9c08373e78ef7d45fddfb` | [source](https://en.wiktionary.org/wiki/Wiktionary:Copyrights) |
| dictionary_license | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |

[V] **CC-BY-SA-4.0** — Digital Umuganda, Google Research, WAXAL v2.0.0 lin_asr. “Digital Umuganda    | Fula, Lingala, Shona, Malagasy, Amharic, Oromo, Sidama, Tigrinya, Wolaytta | `CC-BY-SA-4.0`” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://huggingface.co/datasets/google/WaxalNLP/raw/5f4d8ca24f2b9d168b2ee545f1febaaff4b40580/README.md)

[V] **CC-BY-SA-4.0** — English Wiktionary contributors, Lingala entries; extracted by Wiktextract / kaikki.org. See individual page history on en.wiktionary.org for contributing authors. “This data is made available under the same licenses as Wiktionary - both CC-BY-SA and GFDL.” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://kaikki.org/dictionary/)

The manifest maps each grant to its individual data inputs and the terms included in the local output.
