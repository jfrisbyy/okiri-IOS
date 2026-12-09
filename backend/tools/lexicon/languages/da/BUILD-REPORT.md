# da lexicon build

[V-doc] Curriculum source and requested morphology at the pinned revision. [Frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/e88933bdc7e328dbf73e7a464f3a3d930e5593fa/docs/curriculum/frequency/da.md)

[V] Reviewed source declarations and digest pins on 2026-12-09. Edition **2018 / UD r2.15**.

**BUILT**. [V] `10,072` lemmas and `14,616` form–lemma rows from FrequencyWords 2018 + Danish-DDT.

[V] Observed CoNLL-U lemma readings joined to the stated FrequencyWords counts. Unknown surfaces stay in the coverage denominator. This bootstrap measures only source-attested mappings; full planned morphological analysis remains open.

[V-doc] Preferred mapping in the curriculum: COR1 1.5.1.0 full-form lexicon (Dansk Sprognævn; CC0 [I, inferred from the old-versions page, where "Licens: CC0" stands under the historical downloads [V] https://ordregister.dk/doc/Gamle-udgaver.html; the main page states no licence for COR1 1.5.1.0 [V] https://ordregister.dk, read 2026-12-09; to confirm with Dansk Sprognævn]) for lookup, with Stanza 1.15.1 (code Apache-2.0 [V] https://pypi.org/pypi/stanza/json) and its Danish model, trained on UD Danish-DDT [I] (treebank "License: CC BY-SA 4.0" [V] https://universaldependencies.org/treebanks/da_ddt/index.html; model-weights terms [I]) for unknown forms and homographs in running text; plus Okiri's own rules for spoken forms, ASCII spellings and compounds (okiri-own).

[I] Interpretation and release limit: Unmatched subtitle surfaces have no attested reading in this treebank. The source register remains subtitle dialogue.


| Top ranks | Share of source mass |
|---:|---:|
| 100 | 64.10% |
| 500 | 79.41% |
| 1,000 | 83.61% |
| 2,000 | 86.58% |
| 5,000 | 88.36% |


[V] Rank edges 500, 1000, 2000, 3000, 5000, 8000, 12000. Source mass 88,649,523, assigned mass 78,520,161. Where the edition uses binned frequencies this is relative weight, otherwise it is observed or weighted token count.

[V] First 20 ranked keys: være, jeg, du, det, den, en, ikke, have, i, at, vi, og, han, til, på, kunne, hvad, ville, med, for. The list is a diagnostic for register, tokenization and grammatical words. It has no editorial approval.

[V] Script check: {'LATIN': 10072}. Excluded candidate mass outside the target writing system: 0. The runtime checks every alphabetic character before ranking. Histogram groups by the first alphabetic character.

[V] Unicode NFC and lowercase with source spellings retained. Unassigned and ambiguous readings follow the documented source-specific adapter policy.

Replay from a full checkout with Python 3.11 or later:

```sh
python3 -I backend/tools/lexicon/build_lexicon.py da --out /tmp/lex-da --dry-run
```


## Inputs and grants

| Input | Type | SHA-256 | Edition |
|---|---|---|---|
| frequencies | data | `4a935f9edcb610082f71d5961e30fa8e147fd980c2dbfdf8c8d985c10ebe8115` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/content/2018/da/da_full.txt) |
| frequency_declaration | evidence | `a92fcc50e27f7b2d5860ec1c1ce794dc4c892d945bfa4c8c3136cdfd213ee710` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md) |
| frequency_terms | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |
| morphology_declaration | evidence | `9ffd03ed504ec6d499ae3d08aba7d86f0bd95c14c6d0f15b924fd9546db5bd59` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Danish-DDT/r2.15/README.md) |
| morphology_license | terms | `df653272772ee86b0098bfc640b0ab583f6ecf59bb6254b82feaba3aed3ed93c` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Danish-DDT/r2.15/LICENSE.txt) |
| morph0 | data | `d714b22776ad60fbdb6e4ffc15a5c3ffc162705617567d3cf2b09cc6b51e800a` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Danish-DDT/r2.15/da_ddt-ud-dev.conllu) |
| morph1 | data | `2232ee43dcd35dba32b476534d230edf1aa26d4bd830813f452fd829c276f737` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Danish-DDT/r2.15/da_ddt-ud-test.conllu) |
| morph2 | data | `65730e35b07d1e944ee9ae1d344b5c84746cf0aeadf5faf0550059b4ded86fb6` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Danish-DDT/r2.15/da_ddt-ud-train.conllu) |

[V] **CC-BY-SA-4.0** — Hermit Dave, FrequencyWords 2018 (OPUS OpenSubtitles 2018). “CC-by-sa-4.0 for content.” Attribute the source and changes; share adapted frequency database under CC BY-SA 4.0. [Declaration](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md)

[V] **CC-BY-SA-4.0** — Universal Dependencies Danish-DDT r2.15; original treebank authors and contributors credited in the linked README. “License: CC BY-SA 4.0” Retain attribution and change notice; redistribute adaptation under CC BY-SA 4.0 when required. [Declaration](https://raw.githubusercontent.com/UniversalDependencies/UD_Danish-DDT/r2.15/README.md)

The manifest maps each grant to its individual data inputs and the terms included in the local output.
