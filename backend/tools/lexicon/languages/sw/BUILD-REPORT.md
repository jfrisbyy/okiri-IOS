# sw lexicon build

[V-doc] Curriculum source and requested morphology at the pinned revision. [Frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/cd099a1da3b7ae549aa89448cc62e19ea8acbbcd/docs/curriculum/frequency/sw.md)

[V] Reviewed source declarations and digest pins on 2026-12-09. Edition **Wikimedia 2026-12-01**.

**BUILT**. [V] `8,182` lemmas and `15,355` form–lemma rows from Wikimedia + Wiktionary.

[V] Primary token counts joined to Wiktionary headwords and explicit inflection readings. Ambiguous or unattested forms remain in the coverage denominator. This is a bounded observed-mapping baseline; planned full morphology and register reweighting are separate.

[V-doc] Preferred mapping in the curriculum: Okiri's own rule-based Swahili stripper (LX-8, not written yet; Okiri-owned code, no third-party licence).

[I] Interpretation and release limit: Article namespace from Swahili Wikipedia. Written topics and names bias the sample. Only unambiguous dictionary mappings enter.


| Top ranks | Share of source mass |
|---:|---:|
| 100 | 20.80% |
| 500 | 32.24% |
| 1,000 | 36.08% |
| 2,000 | 38.70% |
| 5,000 | 40.15% |


[V] Rank edges 500, 1000, 2000, 3000, 5000, 8000, 12000. Source mass 16,534,334, assigned mass 6,658,570. Where the edition uses binned frequencies this is relative weight, otherwise it is observed or weighted token count.

[V] First 20 ranked keys: na, mwaka, orodha, -wa, kama, marejeo, nchi, pia, mto, mji, kazi, -zaliwa, katikati, nje, lugha, mtu, mnamo, zaidi, kiungo, hadi. The list is a diagnostic for register, tokenization and grammatical words. It has no editorial approval.

[V] Script check: {'LATIN': 8182}. Excluded candidate mass outside the target writing system: 15. The runtime checks every alphabetic character before ranking. Histogram groups by the first alphabetic character.

[V] Unicode NFC and lowercase with source spellings retained. Unassigned and ambiguous readings follow the documented source-specific adapter policy.

Replay from a full checkout with Python 3.11 or later:

```sh
python3 -I backend/tools/lexicon/build_lexicon.py sw --out /tmp/lex-sw --dry-run
```


## Inputs and grants

| Input | Type | SHA-256 | Edition |
|---|---|---|---|
| dump | data | `430e1419804c64e8e494f4dfab3774669cf9203241d53559b4b4cc96041361ee` | [source](https://dumps.wikimedia.org/swwiki/20261201/swwiki-20261201-pages-articles.xml.bz2) |
| dump_declaration | evidence | `3c0d0485455a489af64983a5c13349970718a8f12e056479d40a15311ca7653e` | [source](https://dumps.wikimedia.org/legal.html) |
| dump_terms | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |
| dictionary | data | `f5859f14d739f12b1dd3c373bffead2a47920b746af436511cef4f2b8cea7320` | [source](https://kaikki.org/dictionary/Swahili/kaikki.org-dictionary-Swahili.jsonl) |
| dictionary_declaration | evidence | `cf9de3055d71ac51596e43a998724fc8ee192177fc7720f7227b02205e4b9e67` | [source](https://kaikki.org/dictionary/) |
| dictionary_terms_pointer | evidence | `5baa4317d0a161c6f64e140e0c3e404bba8bf1f16ea9c08373e78ef7d45fddfb` | [source](https://en.wiktionary.org/wiki/Wiktionary:Copyrights) |
| dictionary_license | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |

[V] **CC-BY-SA-4.0** — sw.wikipedia.org contributors, main namespace snapshot 2026-12-01. Attribution is available in page histories. “Creative Commons Attribution-Share-Alike 4.0 License” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://dumps.wikimedia.org/legal.html)

[V] **CC-BY-SA-4.0** — English Wiktionary contributors, Swahili entries; extracted by Wiktextract / kaikki.org. See individual page history on en.wiktionary.org for contributing authors. “This data is made available under the same licenses as Wiktionary - both CC-BY-SA and GFDL.” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://kaikki.org/dictionary/)

The manifest maps each grant to its individual data inputs and the terms included in the local output.
