# nl lexicon build

[V-doc] Curriculum source and requested morphology at the pinned revision. [Frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/a944b49147553693990e89ca92b7fe14ae762da1/docs/curriculum/frequency/nl.md)

[V] Reviewed source declarations and digest pins on 2026-12-09. Edition **FrequencyWords 2018, ranked subset**.

**BUILT**. [V] `13,400` lemmas and `17,952` form–lemma rows from FrequencyWords 2018 + Dutch-Alpino.

[V] Rank source-attested form/lemma observations against the pinned FrequencyWords counts. Report unmatched weight and unimplemented full morphology separately.

[V-doc] Preferred mapping in the curriculum: Stanza 1.15.1 (code Apache-2.0 [V] https://pypi.org/pypi/stanza/json) with its Dutch model, trained on UD Dutch-Alpino [I] (treebank licence CC BY-SA 4.0 [V] https://universaldependencies.org/treebanks/nl_alpino/index.html); model-weights terms [I]; cross-check spaCy nl_core_news_sm 3.8.0 (CC BY-SA 4.0 [V] https://raw.githubusercontent.com/explosion/spacy-models/master/meta/nl_core_news_sm-3.8.0.json); plus Okiri's own rules for apostrophe clitics, compounds, diminutives and separable verbs (okiri-own).

[I] Interpretation and release limit: Unmatched subtitle surfaces have no attested reading in this treebank. The source register remains subtitle dialogue.


| Top ranks | Share of source mass |
|---:|---:|
| 100 | 62.96% |
| 500 | 79.18% |
| 1,000 | 83.54% |
| 2,000 | 86.79% |
| 5,000 | 89.35% |


[V] Rank edges 500, 1000, 2000, 3000, 5000, 8000, 12000. Source mass 263,017,508, assigned mass 236,536,986. Where the edition uses binned frequencies this is relative weight, otherwise it is observed or weighted token count.

[V] First 20 ranked keys: zijn, ik, je, het, de, dat, hebben, een, niet, en, van, wat, we, in, ze, met, hij, te, op, gaan. The list is a diagnostic for register, tokenization and grammatical words. It has no editorial approval.

[V] Script check: {'LATIN': 13400}. Excluded candidate mass outside the target writing system: 0. The runtime checks every alphabetic character before ranking. Histogram groups by the first alphabetic character.

[V] Unicode NFC and lowercase with source spellings retained. Unassigned and ambiguous readings follow the documented source-specific adapter policy.

Replay from a full checkout with Python 3.11 or later:

```sh
python3 -I backend/tools/lexicon/build_lexicon.py nl --out /tmp/lex-nl --dry-run
```


## Inputs and grants

| Input | Type | SHA-256 | Edition |
|---|---|---|---|
| frequencies | data | `50c9691c82d2eb267f6db4ab042cab8fe366f32da958ebae0a220764db1e0cf3` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/content/2018/nl/nl_full.txt) |
| frequency_declaration | evidence | `a92fcc50e27f7b2d5860ec1c1ce794dc4c892d945bfa4c8c3136cdfd213ee710` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md) |
| frequency_terms | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |
| morphology_declaration | evidence | `cb20b8bc9cdc5d1ed80f1892f61cab3bba3462532791094e2e02247031130b75` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Dutch-Alpino/r2.17/README.txt) |
| morphology_license | terms | `df653272772ee86b0098bfc640b0ab583f6ecf59bb6254b82feaba3aed3ed93c` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Dutch-Alpino/r2.17/LICENSE.txt) |
| morph0 | data | `0444fc2590d7f522b5f201473940a40f0f1790770fcb568450581f12bcbcffd9` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Dutch-Alpino/r2.17/nl_alpino-ud-dev.conllu) |
| morph1 | data | `20d0f718cdc73b51dbb2744386c9d4ecb1a9df6a076efa81b4c008ace3801fc0` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Dutch-Alpino/r2.17/nl_alpino-ud-test.conllu) |
| morph2 | data | `d6612a025ae77a8f58494458b987be6f39fdcaa40c94b5e2a5522e50c4166cfb` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Dutch-Alpino/r2.17/nl_alpino-ud-train.conllu) |

[V] **CC-BY-SA-4.0** — Hermit Dave, FrequencyWords 2018 (OPUS OpenSubtitles 2018). “CC-by-sa-4.0 for content.” Attribute the source and changes; share adapted frequency database under CC BY-SA 4.0. [Declaration](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md)

[V] **CC-BY-SA-4.0** — Universal Dependencies Dutch-Alpino r2.17; treebank authors and contributors named in the source README. “License: CC BY-SA 4.0” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://raw.githubusercontent.com/UniversalDependencies/UD_Dutch-Alpino/r2.17/README.txt)

The manifest maps each grant to its individual data inputs and the terms included in the local output.
