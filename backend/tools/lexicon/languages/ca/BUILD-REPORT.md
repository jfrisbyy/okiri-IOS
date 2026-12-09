# ca lexicon build

[V-doc] Curriculum source and requested morphology at the pinned revision. [Frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/a944b49147553693990e89ca92b7fe14ae762da1/docs/curriculum/frequency/ca.md)

[V] Reviewed source declarations and digest pins on 2026-12-09. Edition **2018 / UD r2.15**.

**BUILT**. [V] `11,794` lemmas and `19,614` form–lemma rows from FrequencyWords 2018 + Catalan-AnCora.

[V] Observed CoNLL-U lemma readings joined to the stated FrequencyWords counts. Unknown surfaces stay in the coverage denominator. This bootstrap measures only source-attested mappings; full planned morphological analysis remains open.

[V-doc] Preferred mapping in the curriculum: spaCy ca_core_news_md (BSC-trained), GPL-3.0 [V: Hugging Face model tag license:gpl-3.0, read 2026-12-09], run server-side only; fallback simplemma 2.0.0, MIT code [V: PyPI metadata and LICENSE read 2026-12-09], Catalan data from mixed sources (Měchura lemmatization lists, ODbL [V]; others [I]).

[I] Interpretation and release limit: Unmatched subtitle surfaces have no attested reading in this treebank. The source register remains subtitle dialogue.


| Top ranks | Share of source mass |
|---:|---:|
| 100 | 62.65% |
| 500 | 76.88% |
| 1,000 | 81.25% |
| 2,000 | 84.91% |
| 5,000 | 88.08% |


[V] Rank edges 500, 1000, 2000, 3000, 5000, 8000, 12000. Source mass 3,267,645, assigned mass 2,908,505. Where the edition uses binned frequencies this is relative weight, otherwise it is observed or weighted token count.

[V] First 20 ranked keys: el, que, ser, no, de, ell, un, haver, a, i, jo, anar, per, en, tu, d, estar, què, fer, poder. The list is a diagnostic for register, tokenization and grammatical words. It has no editorial approval.

[V] Script check: {'LATIN': 11794}. Excluded candidate mass outside the target writing system: 0. The runtime checks every alphabetic character before ranking. Histogram groups by the first alphabetic character.

[V] Unicode NFC and lowercase with source spellings retained. Unassigned and ambiguous readings follow the documented source-specific adapter policy.

Replay from a full checkout with Python 3.11 or later:

```sh
python3 -I backend/tools/lexicon/build_lexicon.py ca --out /tmp/lex-ca --dry-run
```


## Inputs and grants

| Input | Type | SHA-256 | Edition |
|---|---|---|---|
| frequencies | data | `af4cc4d9e44a3d40a5fe038d677003ae725aecc02d1fae37023f9264749c8c5f` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/content/2018/ca/ca_full.txt) |
| frequency_declaration | evidence | `a92fcc50e27f7b2d5860ec1c1ce794dc4c892d945bfa4c8c3136cdfd213ee710` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md) |
| frequency_terms | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |
| morphology_declaration | evidence | `655c2547a513087644b94315fca88a38a105ae11a1673f7f701d1659194ac1e3` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Catalan-AnCora/r2.15/README.md) |
| morphology_license | terms | `653702c7fdee69f7d7a439c9ba4c178c26e745479f6e6d2943bed1a9b9c7bf67` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Catalan-AnCora/r2.15/LICENSE.txt) |
| morph0 | data | `bfcb95de30b6ea0b250619386a281add3e2bbd153804a89da4dbe2938ad28199` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Catalan-AnCora/r2.15/ca_ancora-ud-dev.conllu) |
| morph1 | data | `f68ff102b9bf8bc197be3262a1caf25682683c4db4c648663c7a791bfbfa115f` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Catalan-AnCora/r2.15/ca_ancora-ud-test.conllu) |
| morph2 | data | `43e50ea30d09bd6d55c31f787c1b43cc36ca226f0168ec30f0e16c017f704dc8` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Catalan-AnCora/r2.15/ca_ancora-ud-train.conllu) |

[V] **CC-BY-SA-4.0** — Hermit Dave, FrequencyWords 2018 (OPUS OpenSubtitles 2018). “CC-by-sa-4.0 for content.” Attribute the source and changes; share adapted frequency database under CC BY-SA 4.0. [Declaration](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md)

[V] **CC-BY-4.0** — Universal Dependencies Catalan-AnCora r2.15; original treebank authors and contributors credited in the linked README. “License: CC BY 4.0” Retain attribution and change notice; redistribute adaptation under CC BY-SA 4.0 when required. [Declaration](https://raw.githubusercontent.com/UniversalDependencies/UD_Catalan-AnCora/r2.15/README.md)

The manifest maps each grant to its individual data inputs and the terms included in the local output.
