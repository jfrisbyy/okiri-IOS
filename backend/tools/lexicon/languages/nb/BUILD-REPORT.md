# nb lexicon build

[V-doc] Curriculum source and requested morphology at the pinned revision. [Frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/e88933bdc7e328dbf73e7a464f3a3d930e5593fa/docs/curriculum/frequency/nb.md)

[V] Reviewed source declarations and digest pins on 2026-12-09. Edition **2018 / UD r2.15**.

**BUILT**. [V] `15,736` lemmas and `24,424` form–lemma rows from FrequencyWords 2018 + Norwegian-Bokmaal.

[V] Observed CoNLL-U lemma readings joined to the stated FrequencyWords counts. Unknown surfaces stay in the coverage denominator. This bootstrap measures only source-attested mappings; full planned morphological analysis remains open.

[V-doc] Preferred mapping in the curriculum: Norsk ordbank – bokmål 2005, full-form list 20260915_norsk_ordbank_nob.zip (CC-BY-4.0, Språkbanken catalogue entry oai-nb-no-sbr-110, read 2026-12-09 [V]) plus identity lemmas for uninflected words and the hand-pinned lists below; POS disambiguation by the Humit Tagger (MIT per the same catalogue [V]) or Stanza (Apache-2.0 [I]).

[I] Interpretation and release limit: The no subtitle pool is not a variety label. The mapping is constrained to Bokmål treebank keys. Actual subtitle variety remains mixed.


| Top ranks | Share of source mass |
|---:|---:|
| 100 | 63.61% |
| 500 | 79.90% |
| 1,000 | 84.54% |
| 2,000 | 87.96% |
| 5,000 | 90.58% |


[V] Rank edges 500, 1000, 2000, 3000, 5000, 8000, 12000. Source mass 52,728,967, assigned mass 48,155,931. Where the edition uses binned frequencies this is relative weight, otherwise it is observed or weighted token count.

[V] First 20 ranked keys: jeg, være, du, det, ikke, en, ha, vi, og, i, han, på, å, til, de, med, for, hva, kunne, ville. The list is a diagnostic for register, tokenization and grammatical words. It has no editorial approval.

[V] Script check: {'LATIN': 15736}. Excluded candidate mass outside the target writing system: 0. The runtime checks every alphabetic character before ranking. Histogram groups by the first alphabetic character.

[V] Unicode NFC and lowercase with source spellings retained. Unassigned and ambiguous readings follow the documented source-specific adapter policy.

Replay from a full checkout with Python 3.11 or later:

```sh
python3 -I backend/tools/lexicon/build_lexicon.py nb --out /tmp/lex-nb --dry-run
```


## Inputs and grants

| Input | Type | SHA-256 | Edition |
|---|---|---|---|
| frequencies | data | `28d797f331a7623d0655b725ba77a5e3bfd7cdde1c13ae0fba9c7608070f0ab2` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/content/2018/no/no_full.txt) |
| frequency_declaration | evidence | `a92fcc50e27f7b2d5860ec1c1ce794dc4c892d945bfa4c8c3136cdfd213ee710` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md) |
| frequency_terms | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |
| morphology_declaration | evidence | `0529bade31df6a4e3b98de5de7bf4ddc6241224e39273da7ffb18c09ff432cfd` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Norwegian-Bokmaal/r2.15/README.md) |
| morphology_license | terms | `e2e22c4319169c3fe5be5b9d6596a57f1d5a062620086103e1dc78ba5dde6741` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Norwegian-Bokmaal/r2.15/LICENSE.txt) |
| morph0 | data | `14cbaeb6f2b569496a0c2ada599070e49864bfe0e37b229ab1d1988435ccd82f` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Norwegian-Bokmaal/r2.15/no_bokmaal-ud-dev.conllu) |
| morph1 | data | `046f5415ce2ed498c5d188bcaf346e9e0d615faef8e0e3a36d133a86f649455b` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Norwegian-Bokmaal/r2.15/no_bokmaal-ud-test.conllu) |
| morph2 | data | `a9da2631b8d41c7d4d69d92cf03fb6ec166b1c1b263bcc52fd1e0642309a3b3f` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Norwegian-Bokmaal/r2.15/no_bokmaal-ud-train.conllu) |

[V] **CC-BY-SA-4.0** — Hermit Dave, FrequencyWords 2018 (OPUS OpenSubtitles 2018). “CC-by-sa-4.0 for content.” Attribute the source and changes; share adapted frequency database under CC BY-SA 4.0. [Declaration](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md)

[V] **CC-BY-SA-4.0** — Universal Dependencies Norwegian-Bokmaal r2.15; original treebank authors and contributors credited in the linked README. “License: CC BY-SA 4.0” Retain attribution and change notice; redistribute adaptation under CC BY-SA 4.0 when required. [Declaration](https://raw.githubusercontent.com/UniversalDependencies/UD_Norwegian-Bokmaal/r2.15/README.md)

The manifest maps each grant to its individual data inputs and the terms included in the local output.
