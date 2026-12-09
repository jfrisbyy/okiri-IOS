# es lexicon build

[V-doc] Curriculum source and requested morphology at the pinned revision. [Frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/e88933bdc7e328dbf73e7a464f3a3d930e5593fa/docs/curriculum/frequency/es.md)

[V] Reviewed source declarations and digest pins on 2026-12-09. Edition **2018 / UD r2.15**.

**BUILT**. [V] `21,289` lemmas and `35,750` form–lemma rows from FrequencyWords 2018 + Spanish-AnCora.

[V] Observed CoNLL-U lemma readings joined to the stated FrequencyWords counts. Unknown surfaces stay in the coverage denominator. This bootstrap measures only source-attested mappings; full planned morphological analysis remains open.

[V-doc] Preferred mapping in the curriculum: Lemmatization lists, Spanish (Michal Měchura, lemmatization-es.txt, ODbL-1.0, licence file read 2026-12-09 [V]) plus Okiri's hand-pinned rules (§Build); simplemma (MIT code [V]; mixed-licence data) as a build-time fallback only.

[I] Interpretation and release limit: Unmatched subtitle surfaces have no attested reading in this treebank. The source register remains subtitle dialogue.


| Top ranks | Share of source mass |
|---:|---:|
| 100 | 61.61% |
| 500 | 75.59% |
| 1,000 | 80.39% |
| 2,000 | 84.53% |
| 5,000 | 88.32% |


[V] Rank edges 500, 1000, 2000, 3000, 5000, 8000, 12000. Source mass 423,290,924, assigned mass 380,714,135. Where the edition uses binned frequencies this is relative weight, otherwise it is observed or weighted token count.

[V] First 20 ranked keys: el, de, que, él, ser, no, uno, a, yo, y, estar, en, tú, haber, por, tener, qué, ir, este, poder. The list is a diagnostic for register, tokenization and grammatical words. It has no editorial approval.

[V] Script check: {'LATIN': 21289}. Excluded candidate mass outside the target writing system: 0. The runtime checks every alphabetic character before ranking. Histogram groups by the first alphabetic character.

[V] Unicode NFC and lowercase with source spellings retained. Unassigned and ambiguous readings follow the documented source-specific adapter policy.

Replay from a full checkout with Python 3.11 or later:

```sh
python3 -I backend/tools/lexicon/build_lexicon.py es --out /tmp/lex-es --dry-run
```


## Inputs and grants

| Input | Type | SHA-256 | Edition |
|---|---|---|---|
| frequencies | data | `b4794c425f3500c21a0ff9367175e36795a978c928a36670e9ad6ae206fb7728` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/content/2018/es/es_full.txt) |
| frequency_declaration | evidence | `a92fcc50e27f7b2d5860ec1c1ce794dc4c892d945bfa4c8c3136cdfd213ee710` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md) |
| frequency_terms | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |
| morphology_declaration | evidence | `94041e7d42b86a189fc7866799e1119eea1d32ce02444c26b251d518548a7c1c` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Spanish-AnCora/r2.15/README.md) |
| morphology_license | terms | `653702c7fdee69f7d7a439c9ba4c178c26e745479f6e6d2943bed1a9b9c7bf67` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Spanish-AnCora/r2.15/LICENSE.txt) |
| morph0 | data | `e257745f4c339be53d5158867a28a2bfbcb98d890db86faa324e5f45f0284afc` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Spanish-AnCora/r2.15/es_ancora-ud-dev.conllu) |
| morph1 | data | `2a24316503a56e171f07b38cf2ec13c22e3b62a337c6dbf2d9d1a54ada2b012b` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Spanish-AnCora/r2.15/es_ancora-ud-test.conllu) |
| morph2 | data | `e0d6b9d48da565000f774ce013ddd93db59a615e96a281853248f009f111a01e` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Spanish-AnCora/r2.15/es_ancora-ud-train.conllu) |

[V] **CC-BY-SA-4.0** — Hermit Dave, FrequencyWords 2018 (OPUS OpenSubtitles 2018). “CC-by-sa-4.0 for content.” Attribute the source and changes; share adapted frequency database under CC BY-SA 4.0. [Declaration](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md)

[V] **CC-BY-4.0** — Universal Dependencies Spanish-AnCora r2.15; original treebank authors and contributors credited in the linked README. “License: CC BY 4.0” Retain attribution and change notice; redistribute adaptation under CC BY-SA 4.0 when required. [Declaration](https://raw.githubusercontent.com/UniversalDependencies/UD_Spanish-AnCora/r2.15/README.md)

The manifest maps each grant to its individual data inputs and the terms included in the local output.
