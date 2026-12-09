# ht lexicon build

[V-doc] Curriculum source and requested morphology at the pinned revision. [Frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/d0240afd72cb5392cc55feb919c849fd847f1315/docs/curriculum/frequency/ht.md)

[V] Reviewed source declarations and digest pins on 2026-12-09. Edition **VOA Haitian original reporting, two inspected editions**.

**BUILT**. [V] `73` lemmas and `73` form–lemma rows from VOA Kreyòl + Wiktionary.

[V] Two exclusively VOA-credited Haitian newsroom editions with on-page reporting credit; textual staff narration only. Reject wire credits, images, direct-quote paragraphs and mixed provenance. Only unambiguous source-observed dictionary mappings are ranked. Tiny first-party slice, not representative of general Kreyòl.

[V-doc] Preferred mapping in the curriculum: Okiri's own spelling and short-form folding code (no third-party licence; Build below); no released Kreyòl lemmatiser fits [I]; the UD Haitian Creole treebanks (CC BY-SA 4.0) are used only as a hand-check test set.

[I] Interpretation and release limit: This build falls below 5,000 lemmas. Two original credited newsroom editions and nine accepted narrative paragraphs. Tiny register-specific sample.


| Top ranks | Share of source mass |
|---:|---:|
| 100 | 51.53% |
| 500 | 51.53% |
| 1,000 | 51.53% |
| 2,000 | 51.53% |
| 5,000 | 51.53% |


[V] Rank edges 500, 1000, 2000, 3000, 5000, 7000, 10000. Source mass 262, assigned mass 135. Where the edition uses binned frequencies this is relative weight, otherwise it is observed or weighted token count.

[V] First 20 ranked keys: nan, ki, yo, la, sa, sou, li, pou, pral, an, va, yon, ameriken, bay, chèf, gwo, jeneral, pandan, prezidan, se. The list is a diagnostic for register, tokenization and grammatical words. It has no editorial approval.

[V] Script check: {'LATIN': 73}. Excluded candidate mass outside the target writing system: 0. The runtime checks every alphabetic character before ranking. Histogram groups by the first alphabetic character.

[V] Unicode NFC and lowercase with source spellings retained. Unassigned and ambiguous readings follow the documented source-specific adapter policy.

Replay from a full checkout with Python 3.11 or later:

```sh
python3 -I backend/tools/lexicon/build_lexicon.py ht --out /tmp/lex-ht --dry-run
```


## Inputs and grants

| Input | Type | SHA-256 | Edition |
|---|---|---|---|
| voa_notice | terms | `fc9ba322323059f16e470a47864a7ae42a82de818f8aedcc83b5cfc2b5dc9367` | [source](https://www.voanews.com/p/5338.html) |
| article0 | data | `01e364b712c15ff757a4a731588165dde711a3996f2bcfcfd2664621cdfc817f` | [source](https://www.voanouvel.com/a/7979620.html) |
| article1 | data | `74d8b01161dce0f2d7f07bf6c8a43e6d5b41681a0328ae04336b50694f282d0f` | [source](https://www.voanouvel.com/a/7999338.html) |
| dictionary | data | `77c5919f4cfc66e1ee3461d371167cf7a61f4b2e7f49d318d6390f85680ab02e` | [source](https://kaikki.org/dictionary/Haitian%20Creole/kaikki.org-dictionary-HaitianCreole.jsonl) |
| dictionary_declaration | evidence | `cf9de3055d71ac51596e43a998724fc8ee192177fc7720f7227b02205e4b9e67` | [source](https://kaikki.org/dictionary/) |
| dictionary_terms_pointer | evidence | `5baa4317d0a161c6f64e140e0c3e404bba8bf1f16ea9c08373e78ef7d45fddfb` | [source](https://en.wiktionary.org/wiki/Wiktionary:Copyrights) |
| dictionary_license | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |

[V] **public-domain** — VOA Kreyòl / Voice of America. Named reporting: Margaret Besheer and James Pierre. Original article URLs identify the editions. “All text, audio and video material produced exclusively by the Voice of America is in the public domain.” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://www.voanews.com/p/5338.html)

[V] **CC-BY-SA-4.0** — English Wiktionary contributors, Haitian Creole entries; extracted by Wiktextract / kaikki.org. See individual page history on en.wiktionary.org for contributing authors. “This data is made available under the same licenses as Wiktionary - both CC-BY-SA and GFDL.” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://kaikki.org/dictionary/)

The manifest maps each grant to its individual data inputs and the terms included in the local output.
