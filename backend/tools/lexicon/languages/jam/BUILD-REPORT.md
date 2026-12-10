# jam lexicon build

[V-doc] Curriculum source and requested morphology at the pinned revision. [Frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/cd099a1da3b7ae549aa89448cc62e19ea8acbbcd/docs/curriculum/frequency/jam.md)

[V] Reviewed source declarations and digest pins on 2026-12-09. Edition **Wikimedia 2026-12-01**.

**BUILT**. [V] `509` lemmas and `541` form–lemma rows from Wikimedia + Wiktionary.

[V] Primary token counts joined to Wiktionary headwords and explicit inflection readings. Ambiguous or unattested forms remain in the coverage denominator. This is a bounded observed-mapping baseline; planned full morphology and register reweighting are separate.

[V-doc] Preferred mapping in the curriculum: none needed (Patwa has no inflection); Okiri's own normalisation table (to build) folds spelling variants; tokeniser is Python standard-library re (PSF licence).

[I] Interpretation and release limit: This build falls below 5,000 lemmas. Article namespace from Jamaican Wikipedia. Source and reference dictionary overlap only partly, and variant spellings remain distinct.


| Top ranks | Share of source mass |
|---:|---:|
| 100 | 31.53% |
| 500 | 35.02% |
| 1,000 | 35.03% |
| 2,000 | 35.03% |
| 5,000 | 35.03% |


[V] Rank edges 500, 1000, 2000, 3000, 4500, 6500, 9000. Source mass 168,006, assigned mass 58,852. Where the edition uses binned frequencies this is relative weight, otherwise it is observed or weighted token count.

[V] First 20 ranked keys: di, a, ina, fi, we, tu, ar, wan, wid, bai, im, nof, konchri, se, piipl, no, muos, ischri, yuuz, fos. The list is a diagnostic for register, tokenization and grammatical words. It has no editorial approval.

[V] Script check: {'LATIN': 509}. Excluded candidate mass outside the target writing system: 0. The runtime checks every alphabetic character before ranking. Histogram groups by the first alphabetic character.

[V] Unicode NFC and lowercase with source spellings retained. Unassigned and ambiguous readings follow the documented source-specific adapter policy.

Replay from a full checkout with Python 3.11 or later:

```sh
python3 -I backend/tools/lexicon/build_lexicon.py jam --out /tmp/lex-jam --dry-run
```


## Inputs and grants

| Input | Type | SHA-256 | Edition |
|---|---|---|---|
| dump | data | `1de7a624e73e37f22b5e327804732ddc84520fe43b41ec69cc274bccc7f41271` | [source](https://dumps.wikimedia.your.org/jamwiki/20261201/jamwiki-20261201-pages-articles.xml.bz2) |
| dump_declaration | evidence | `3c0d0485455a489af64983a5c13349970718a8f12e056479d40a15311ca7653e` | [source](https://dumps.wikimedia.org/legal.html) |
| dump_terms | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |
| dictionary | data | `128e983990824725ff107a52163b90e128f55cc9f4887d6cc7e1bc6c3f3770ae` | [source](https://kaikki.org/dictionary/Jamaican%20Creole/kaikki.org-dictionary-JamaicanCreole.jsonl) |
| dictionary_declaration | evidence | `cf9de3055d71ac51596e43a998724fc8ee192177fc7720f7227b02205e4b9e67` | [source](https://kaikki.org/dictionary/) |
| dictionary_terms_pointer | evidence | `5baa4317d0a161c6f64e140e0c3e404bba8bf1f16ea9c08373e78ef7d45fddfb` | [source](https://en.wiktionary.org/wiki/Wiktionary:Copyrights) |
| dictionary_license | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |

[V] **CC-BY-SA-4.0** — jam.wikipedia.org contributors, main namespace snapshot 2026-12-01. Attribution is available in page histories. “Creative Commons Attribution-Share-Alike 4.0 License” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://dumps.wikimedia.org/legal.html)

[V] **CC-BY-SA-4.0** — English Wiktionary contributors, Jamaican Creole entries; extracted by Wiktextract / kaikki.org. See individual page history on en.wiktionary.org for contributing authors. “This data is made available under the same licenses as Wiktionary - both CC-BY-SA and GFDL.” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://kaikki.org/dictionary/)

The manifest maps each grant to its individual data inputs and the terms included in the local output.
