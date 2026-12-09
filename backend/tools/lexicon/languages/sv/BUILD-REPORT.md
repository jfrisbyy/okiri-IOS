# sv lexicon build

[V-doc] Curriculum source and requested morphology at the pinned revision. [Frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/a944b49147553693990e89ca92b7fe14ae762da1/docs/curriculum/frequency/sv.md)

[V] Reviewed source declarations and digest pins on 2026-12-09. Edition **Twitter Mix 2025-04-22**.

**BUILT**. [V] `75,702` lemmas and `249,564` form–lemma rows from Språkbanken Twitter Mix.

[V] Source-attested Sparv lexical form/lemma/POS/count rows. Unassigned filtered word tokens remain in the denominator.

[V-doc] Preferred mapping in the curriculum: n/a (the file already carries Sparv lemmas, SALDO lemgrams and compound analysis; Sparv is MIT [V], SALDO is CC-BY-4.0 [V]); the same Sparv pipeline is used for Okiri's own pool counts.

[I] Interpretation and release limit: Counts attested SALDO/Sparv lexical readings under the permitted POS prefixes. The first source lemgram supplies the reading when several exist.


| Top ranks | Share of source mass |
|---:|---:|
| 100 | 43.44% |
| 500 | 57.25% |
| 1,000 | 62.49% |
| 2,000 | 67.09% |
| 5,000 | 71.35% |


[V] Rank edges 500, 1000, 2000, 3000, 5000, 8000, 12000. Source mass 311,069,068, assigned mass 233,760,433. Where the edition uses binned frequencies this is relative weight, otherwise it is observed or weighted token count.

[V] First 20 ranked keys: den, vara, i, jag, på, att, en, och, ha, för, inte, med, om, du, vi, till, av, så, men, man. The list is a diagnostic for register, tokenization and grammatical words. It has no editorial approval.

[V] Script check: {'LATIN': 75702}. Excluded candidate mass outside the target writing system: 0. The runtime checks every alphabetic character before ranking. Histogram groups by the first alphabetic character.

[V] Unicode NFC and lowercase with source spellings retained. Unassigned and ambiguous readings follow the documented source-specific adapter policy.

Replay from a full checkout with Python 3.11 or later:

```sh
python3 -I backend/tools/lexicon/build_lexicon.py sv --out /tmp/lex-sv --dry-run
```


## Inputs and grants

| Input | Type | SHA-256 | Edition |
|---|---|---|---|
| statistics | data | `8a5dd889b9039532a2388806de5899eff94a76672e495e9300a32a0b84bf5926` | [source](https://svn.spraakbanken.gu.se/sb-arkiv/pub/frekvens/stats_twitter.csv.zip) |
| primary_terms | terms | `9ba9550ad48438d0836ddab3da480b3b69ffa0aac7b7878b5a0039e7ab429411` | [source](https://creativecommons.org/licenses/by/4.0/legalcode.txt) |
| primary_declaration | evidence | `a39290db74e2346f133b14eb7fd959ea561d2cd142ed855f8940fe4bb2b7ff66` | [source](https://sprakbanken.se/en/resources/twitter) |

[V] **CC-BY-4.0** — Språkbanken Text, Korp/Sparv Twitter Mix word statistics. “<span>CC-BY-4.0</span>” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://sprakbanken.se/en/resources/twitter)

The manifest maps each grant to its individual data inputs and the terms included in the local output.
