# tw lexicon build

[V-doc] Curriculum source and requested morphology at the pinned revision. [Frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/d0240afd72cb5392cc55feb919c849fd847f1315/docs/curriculum/frequency/tw.md)

[V] Reviewed source declarations and digest pins on 2026-12-09. Edition **WAXAL v2.0.0 5f4d8ca24f2b9d168b2ee545f1febaaff4b40580**.

**BUILT**. [V] `267` lemmas and `292` form–lemma rows from WAXAL + Wiktionary.

[V] Primary token counts joined to Wiktionary headwords and explicit inflection readings. Ambiguous or unattested forms remain in the coverage denominator. This is a bounded observed-mapping baseline; planned full morphology and register reweighting are separate.

[V-doc] Preferred mapping in the curriculum: Okiri's own rule-based Twi prefix analyser (docs/languages/tw.md §2.2; not written yet; Okiri-owned code, no third-party licence).

[I] Interpretation and release limit: This build falls below 5,000 lemmas. 300 WAXAL transcription rows, the first 100 of each split. Domain and sample size constrain ranks. Full projection hit HTTP 429.


| Top ranks | Share of source mass |
|---:|---:|
| 100 | 45.83% |
| 500 | 48.62% |
| 1,000 | 48.62% |
| 2,000 | 48.62% |
| 5,000 | 48.62% |


[V] Rank edges 500, 900, 1800, 2800, 4500, 6500, 9000. Source mass 10,710, assigned mass 5,207. Where the edition uses binned frequencies this is relative weight, otherwise it is observed or weighted token count.

[V] First 20 ranked keys: a, bi, na, wɔn, ne, hɔ, wɔ, so, mu, baako, yɛ, gyina, si, ho, hyɛ, onipa, mmienu, ɔbaa, adeɛ, nkyɛn. The list is a diagnostic for register, tokenization and grammatical words. It has no editorial approval.

[V] Script check: {'LATIN': 267}. Excluded candidate mass outside the target writing system: 0. The runtime checks every alphabetic character before ranking. Histogram groups by the first alphabetic character.

[V] Unicode NFC and lowercase with source spellings retained. Preserve distinct ɛ and ɔ. The text projection is exactly 100 approved-format utterance rows per split.

Replay from a full checkout with Python 3.11 or later:

```sh
python3 -I backend/tools/lexicon/build_lexicon.py tw --out /tmp/lex-tw --dry-run
```


## Inputs and grants

| Input | Type | SHA-256 | Edition |
|---|---|---|---|
| transcript_train | data | `191af6dba9d03f223091260c1b588140b24056640d6f5d1d48f3b9513685edb5` | [source](https://datasets-server.huggingface.co/rows?dataset=google%2FWaxalNLP&config=aka_asr&split=train) |
| transcript_validation | data | `6a89f54344b9e083b83f867135e49af6bd6cfb4345b0a68d56592c425135ea8d` | [source](https://datasets-server.huggingface.co/rows?dataset=google%2FWaxalNLP&config=aka_asr&split=validation) |
| transcript_test | data | `2a28e38669d201b7a40e0ad3ff44c7f47a63bc3f1e98fe44ba6cef47cc3a2e51` | [source](https://datasets-server.huggingface.co/rows?dataset=google%2FWaxalNLP&config=aka_asr&split=test) |
| waxal_declaration | evidence | `60b3ffe00b11d23790e3176d42500f7ea83d8e6e663adef9f560ff438f5c475e` | [source](https://huggingface.co/datasets/google/WaxalNLP/raw/5f4d8ca24f2b9d168b2ee545f1febaaff4b40580/README.md) |
| waxal_terms | terms | `9ba9550ad48438d0836ddab3da480b3b69ffa0aac7b7878b5a0039e7ab429411` | [source](https://creativecommons.org/licenses/by/4.0/legalcode.txt) |
| dictionary | data | `6533ddaf93bb218757f3db683e185a6217369ab0d6f360c0ccaa13e713626d39` | [source](https://kaikki.org/dictionary/Akan/kaikki.org-dictionary-Akan.jsonl) |
| dictionary_declaration | evidence | `cf9de3055d71ac51596e43a998724fc8ee192177fc7720f7227b02205e4b9e67` | [source](https://kaikki.org/dictionary/) |
| dictionary_terms_pointer | evidence | `5baa4317d0a161c6f64e140e0c3e404bba8bf1f16ea9c08373e78ef7d45fddfb` | [source](https://en.wiktionary.org/wiki/Wiktionary:Copyrights) |
| dictionary_license | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |

[V] **CC-BY-4.0** — University of Ghana, Google Research, WAXAL v2.0.0 aka_asr. “University of Ghana | Akan, Ewe, Dagbani, Dagaare, Ikposo                                       | `CC-BY-4.0`” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://huggingface.co/datasets/google/WaxalNLP/raw/5f4d8ca24f2b9d168b2ee545f1febaaff4b40580/README.md)

[V] **CC-BY-SA-4.0** — English Wiktionary contributors, Akan entries; extracted by Wiktextract / kaikki.org. See individual page history on en.wiktionary.org for contributing authors. “This data is made available under the same licenses as Wiktionary - both CC-BY-SA and GFDL.” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://kaikki.org/dictionary/)

The manifest maps each grant to its individual data inputs and the terms included in the local output.
