# fr lexicon build

[V-doc] Curriculum source and requested morphology at the pinned revision. [Frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/a944b49147553693990e89ca92b7fe14ae762da1/docs/curriculum/frequency/fr.md)

[V] Reviewed source declarations and digest pins on 2026-12-09. Edition **4.15**.

**BUILT**. [V] `65,141` lemmas and `181,223` form–lemma rows from Lexique 4.15.

[V] Existing French Lexique pipeline and its original sanity gates.

[V-doc] Preferred mapping in the curriculum: n/a (Lexique gives a lemma per form and part of speech; Okiri applies only mechanical folds and the 4.15 frequency repair, ios/tools/build_frequency_resource.py).

[I] Interpretation and release limit: Uses the existing frequency builder, lexical flags and French sanity checks. Its fixed builtAt is a reproducibility label.


| Top ranks | Share of source mass |
|---:|---:|
| 100 | 66.63% |
| 500 | 83.24% |
| 1,000 | 88.45% |
| 2,000 | 92.80% |
| 5,000 | 96.95% |


[V] French coverage follows the denominator and precision of the existing Lexique builder.

[V] First 20 ranked keys: être, je, de, avoir, le, que, ce, pas, ne, la, vous, tu, et, à, un, il, aller, les, ça, en. The list is a diagnostic for register, tokenization and grammatical words. It has no editorial approval.

[V] Script check: {'LATIN': 65141}. Legacy table entries with non-Latin alphabetic characters: 0

[V] Unicode NFC and lowercase with source spellings retained. Delegate normalization, homographs and editorial flags to the pinned existing French builder.

Replay from a full checkout with Python 3.11 or later:

```sh
python3 -I backend/tools/lexicon/build_lexicon.py fr --out /tmp/lex-fr --dry-run
```


## Inputs and grants

| Input | Type | SHA-256 | Edition |
|---|---|---|---|
| lexique | data | `4919964adc4e45ef17c93bdc816152bc8f0857e4c29654299b517e366fd93166` | [source](https://www.lexique.org/databases/Lexique/Lexique415.zip) |
| primary_terms | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |

[V] **CC-BY-SA-4.0** — Lexique 4.15, New, Pallier et al., lexique.org; grant in Lexique 415/CC.BY.SA.txt in the pinned archive. “Attribution-ShareAlike 4.0 International” Retain attribution and CC BY-SA 4.0 on any distributed adapted table. [Declaration](https://www.lexique.org/databases/Lexique/Lexique415.zip)

The manifest maps each grant to its individual data inputs and the terms included in the local output.
