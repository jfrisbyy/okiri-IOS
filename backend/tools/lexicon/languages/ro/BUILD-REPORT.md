# ro lexicon build

[V-doc] Curriculum source and requested morphology at the pinned revision. [Frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/a944b49147553693990e89ca92b7fe14ae762da1/docs/curriculum/frequency/ro.md)

[V] Reviewed source declarations and digest pins on 2026-12-09. Edition **2018 / UD r2.15**.

**BUILT**. [V] `13,642` lemmas and `27,958` form–lemma rows from FrequencyWords 2018 + Romanian-RRT.

[V] Observed CoNLL-U lemma readings joined to the stated FrequencyWords counts. Unknown surfaces stay in the coverage denominator. This bootstrap measures only source-attested mappings; full planned morphological analysis remains open.

[V-doc] Preferred mapping in the curriculum: Stanza 1.10 (Stanford NLP), code Apache-2.0 [V: https://raw.githubusercontent.com/stanfordnlp/stanza/main/LICENSE read 2026-12-09], Romanian "rrt" models trained on UD_Romanian-RRT, treebank CC BY-SA 4.0 [V: https://raw.githubusercontent.com/UniversalDependencies/UD_Romanian-RRT/master/LICENSE.txt read 2026-12-09]; the model-weight licence is assumed to follow the treebank [I]; run server-side only. Fallback: spaCy ro_core_news_sm 3.8.0, CC BY-SA 4.0, trained on UD Romanian RRT v2.8 and RONEC (MIT) [V: spacy-models meta/ro_core_news_sm-3.8.0.json read 2026-12-09].

[I] Interpretation and release limit: Unmatched subtitle surfaces have no attested reading in this treebank. The source register remains subtitle dialogue.


| Top ranks | Share of source mass |
|---:|---:|
| 100 | 55.73% |
| 500 | 68.99% |
| 1,000 | 72.98% |
| 2,000 | 75.90% |
| 5,000 | 77.93% |


[V] Rank edges 500, 1000, 2000, 3000, 5000, 8000, 12000. Source mass 332,647,782, assigned mass 260,515,908. Where the edition uses binned frequencies this is relative weight, otherwise it is observed or weighted token count.

[V] First 20 ranked keys: fi, de, avea, nu, să, un, eu, tu, în, ce, că, vrea, şi, la, el, acesta, cu, pe, al, mai. The list is a diagnostic for register, tokenization and grammatical words. It has no editorial approval.

[V] Script check: {'LATIN': 13642}. Excluded candidate mass outside the target writing system: 1. The runtime checks every alphabetic character before ranking. Histogram groups by the first alphabetic character.

[V] Unicode NFC and lowercase with source spellings retained. Unassigned and ambiguous readings follow the documented source-specific adapter policy.

Replay from a full checkout with Python 3.11 or later:

```sh
python3 -I backend/tools/lexicon/build_lexicon.py ro --out /tmp/lex-ro --dry-run
```


## Inputs and grants

| Input | Type | SHA-256 | Edition |
|---|---|---|---|
| frequencies | data | `a0d0993701e251e91b9047753b6032be751217a5aaba36ed879163e020e33ded` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/content/2018/ro/ro_full.txt) |
| frequency_declaration | evidence | `a92fcc50e27f7b2d5860ec1c1ce794dc4c892d945bfa4c8c3136cdfd213ee710` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md) |
| frequency_terms | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |
| morphology_declaration | evidence | `d8b3e0b1a657b65ca3de92af69e95b6a542396e795b5d6caacbe70a56e5fccd8` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Romanian-RRT/r2.15/README.md) |
| morphology_license | terms | `d1bbbb997e7e0e5980b52f394d261fb8b1b367acb74d124adceaec3d57925f6a` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Romanian-RRT/r2.15/LICENSE.txt) |
| morph0 | data | `6e940a2dfd3c1ded9859f2fa5c9b1edb687cd0b4b9d99c6496f7cc729b8742d9` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Romanian-RRT/r2.15/ro_rrt-ud-dev.conllu) |
| morph1 | data | `9084ce9ae5f43d25ff39e66f42f3d2e41e85030891beccb1eb70fed444fbe3f4` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Romanian-RRT/r2.15/ro_rrt-ud-test.conllu) |
| morph2 | data | `a4d1b848cc813ebb1a75b8c51b6b85f41e08e8ca179785802028f311bb4d0a4b` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Romanian-RRT/r2.15/ro_rrt-ud-train.conllu) |

[V] **CC-BY-SA-4.0** — Hermit Dave, FrequencyWords 2018 (OPUS OpenSubtitles 2018). “CC-by-sa-4.0 for content.” Attribute the source and changes; share adapted frequency database under CC BY-SA 4.0. [Declaration](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md)

[V] **CC-BY-SA-4.0** — Universal Dependencies Romanian-RRT r2.15; original treebank authors and contributors credited in the linked README. “License: CC BY-SA 4.0” Retain attribution and change notice; redistribute adaptation under CC BY-SA 4.0 when required. [Declaration](https://raw.githubusercontent.com/UniversalDependencies/UD_Romanian-RRT/r2.15/README.md)

The manifest maps each grant to its individual data inputs and the terms included in the local output.
