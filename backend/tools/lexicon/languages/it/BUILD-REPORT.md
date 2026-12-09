# it frequency lexicon

**BUILT**. [V] 28,380 lemmas and 154,319 distinct form–lemma pairs at the recorded edition. The builder used the Python standard library and wrote four local artifacts.

[V] Match NFC lowercase FrequencyWords counts to Latin-1 Morph-it! analyses. For an ambiguous spelling, split across dictionary-licensed lemmas in proportion to their observed Italian-TWITTIRO readings. When no corpus reading matches, use the strongest unambiguous mass from other spellings of each candidate lemma, withholding ties. Keep unmatched mass in the denominator; log how much each method decided.

[V] The Latin-1 archive digest matches the curriculum pin. The archive has 505,074 analysis rows, including two whitespace-separated rows in the source. Most are inflectional readings, so duplicate analyses of the same lemma and POS count once. The selector split 31,095,294 ambiguous source tokens using observed TWITTIRO readings. It assigned 9,859,690 by the unambiguous-form prior, leaving 162,532 in tied analyses unassigned. Readings such as the noun libro and verb librare illustrate why a paradigm alone cannot disambiguate an attested spelling.

[V] The primary supplied 247,073,874 tokens, of which 234,259,608 carry an admitted reading. Source-script exclusions have mass 0.

| Top ranked lemmas | Fraction of total primary tokens covered |
|---:|---:|
| 100 | 58.37% |
| 500 | 77.60% |
| 1,000 | 83.29% |
| 2,000 | 88.02% |
| 5,000 | 92.39% |

[V] Rank edges 500, 1,000, 2,000, 3,000, 5,000, 8,000, 12,000. Script histogram {'LATIN': 28380}.

[V] Top twenty for the function-word and register check: essere, e, avere, non, di, che, il, la, un, a, fare, per, in, una, mi, cosa, andare, questo, stare, l'.

[I] Morph-it! covers many inflections. TWITTIRO corroborates ambiguous readings where available. Remaining unsupported clitic splits, elision and editorial band overrides can affect ranking. Local form tables are internal pending the Italian curriculum’s licensing decision. [Curriculum frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/e88933bdc7e328dbf73e7a464f3a3d930e5593fa/docs/curriculum/frequency/it.md)

## Inputs and grants

| Input | SHA-256 | Source |
|---|---|---|
| frequencies | `b23b0c6a3f59c1da1c7caa667b9df5699e95323fee20a05f343c7d7dae73c4be` | [data](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/content/2018/it/it_full.txt) |
| frequency_declaration | `a92fcc50e27f7b2d5860ec1c1ce794dc4c892d945bfa4c8c3136cdfd213ee710` | [evidence](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md) |
| frequency_terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [terms](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |
| morphit | `b137343dc095e038ebfaef7c743185e85ec35f5322a1b8629b600e6e898c7024` | [data](https://docs.sslmit.unibo.it/lib/exe/fetch.php?media=resources:morph-it.tgz) |
| dictionary_declaration | `d36f76ff248476a2e8e7bfa177c333d18c391987d35b85ec1842fb4c3955e8ef` | [evidence](https://docs.sslmit.unibo.it/doku.php?id=resources:morph-it) |
| dictionary_terms | `6d6b3bb586e5f4ae7e6a955556442fbfcc2a6cedb89be5e4e0492b2983e40760` | [terms](https://raw.githubusercontent.com/spdx/license-list-data/main/text/CC-BY-SA-2.0.txt) |
| morphology_declaration | `a701c4a8bdd3ac4fb9a6c9e7e4938f370e9c9184fcd045d4acf16ff44cf69d21` | [evidence](https://raw.githubusercontent.com/UniversalDependencies/UD_Italian-TWITTIRO/r2.17/README.md) |
| morphology_license | `899b1804a12ebc090b96339614eede1b64b686721b650a71430b55b5235f7f79` | [terms](https://raw.githubusercontent.com/UniversalDependencies/UD_Italian-TWITTIRO/r2.17/LICENSE.txt) |
| morph0 | `1f16040ae17395d2910784742e6b3344620a67937524d47ed96fd56f811a8c99` | [data](https://raw.githubusercontent.com/UniversalDependencies/UD_Italian-TWITTIRO/r2.17/it_twittiro-ud-dev.conllu) |
| morph1 | `ae8560ce8471d20fda2e242dc45b3be7d2e0e8f0ccec323a7750fe7511f8b9d4` | [data](https://raw.githubusercontent.com/UniversalDependencies/UD_Italian-TWITTIRO/r2.17/it_twittiro-ud-test.conllu) |
| morph2 | `a470b66a73d2d489113de4f0591b1c61cf3848c6a94cedf33a8379d7e39a24f2` | [data](https://raw.githubusercontent.com/UniversalDependencies/UD_Italian-TWITTIRO/r2.17/it_twittiro-ud-train.conllu) |

[V] **CC-BY-SA-4.0**. Hermit Dave, FrequencyWords 2018 (OPUS OpenSubtitles 2018). “CC-by-sa-4.0 for content.” Attribute the source and changes; share adapted frequency database under CC BY-SA 4.0. [Declaration](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md)

[V] **CC-BY-SA-2.0**. Marco Baroni and Eros Zanchetta, Morph-it! 0.4.8, SSLMIT, University of Bologna. “Morph-it! is licensed under the Creative Commons Attribution ShareAlike 2.0 License.” Attribute both sources and modifications. Retain share-alike and legal notices. The Okiri Italian plan limits release to rank, lemma and band pending a decision on distributing a combined form map. Keep generated forms for internal verification. [Declaration](https://docs.sslmit.unibo.it/doku.php?id=resources:morph-it)

[V] **CC-BY-SA-4.0**. Universal Dependencies Italian-TWITTIRO r2.17; treebank authors and contributors named in the source README. “License: CC BY-SA 4.0” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://raw.githubusercontent.com/UniversalDependencies/UD_Italian-TWITTIRO/r2.17/README.md)

[V-doc] The Italian curriculum reserves distribution of a combined form table for a separate licensing decision. Keep the form artifact internal. The original archive and distinct source terms remain in scratch and are never committed. [Italian frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/e88933bdc7e328dbf73e7a464f3a3d930e5593fa/docs/curriculum/frequency/it.md)

## Reproduce

```sh
python3 -I backend/tools/lexicon/build_lexicon.py it --out /tmp/lex-it --dry-run
```
