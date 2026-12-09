# C7 script primer stopping point

The branch codex/p24-scripts contains seven authored inventories. Counts are authored records, including one cumulative reading per unit. Five primers have two resolved reviews. Two of the five pass strict qualification.

| Language | Units | Symbols | Drills | Example records | Symbols missing two distinct words | Review disposition |
|---|---:|---:|---:|---:|---:|---|
| ja | 42 | 217 | 476 | 386 | 32 | A/B resolved; lexical holds |
| ko | 9 | 51 | 111 | 85 | 9 | A/B resolved; lexical holds |
| ru | 6 | 33 | 72 | 66 | 0 | A/B resolved; strict pass |
| el | 4 | 24 | 52 | 48 | 0 | A/B resolved; strict pass |
| ar | 6 | 36 | 78 | 24 | 26 | A open; B pending; ordered-stroke source unverified |
| hi | 11 | 69 | 149 | 133 | 3 | B open; A pending; lexical holds |
| zh | 36 | 213 | 462 | 426 | 13 | A/B resolved; lexical holds |
| am | 0 | 0 | 0 | 0 | — | Source survey only |

## Verification and continuation

[V] Nine stdlib tests cover schema, NFC, duplicate symbols, complete bidirectional drills, taught-before-use and genuine local word evidence. Each of the seven authored inventories passes structural and lexical or frequency-plan evidence checking. Strict mode reports the corresponding holds. Japanese also passed a private JMdict exact word/reading/entry replay (233 distinct tuples); Mandarin includes a measured-character verifier. Native rendering, handwriting, actual audio and learner outcomes remain untested.

    python3 -B -m unittest discover -s content/scripts/tools/tests
    python3 content/scripts/tools/validate_primer.py content/scripts/ru/primer.json --lexicon /private/ru --strict
    python3 content/scripts/tools/validate_primer.py content/scripts/ar/primer.json --frequency-plan /private/frequency-ar.md

[V] Amharic stopped at source survey: 481 C1 lemmas, 298 dictionary matches, plus two gemination joins (77 and 466 rows, not unique words). The FSI writing-system appendix was located. The specific rights and ordered stroke resource remain unverified. The private survey manifest /tmp/c7-am-work/FROZEN-STOP.json has SHA-256 148aa10d6aca36d0263d301374cf9979171a94d75d3402b9ee580861f46cf181. No Amharic primer or assessed drills were authored. Restart with the 34 ordinary fidel families and their orders; distinguish sixth-order coda versus vowel, unwritten gemination and merged historical spellings.

Per-language licence declarations, checked terms and use boundaries appear in [Russian](../../content/scripts/ru/SOURCE.md), [Modern Greek](../../content/scripts/el/SOURCE.md), [Japanese](../../content/scripts/ja/SOURCE.md), [Korean](../../content/scripts/ko/SOURCE.md), [Chinese](../../content/scripts/zh/SOURCE.md), [Arabic](../../content/scripts/ar/SOURCE.md) and [Hindi](../../content/scripts/hi/SOURCE.md). The Arabic and Hindi review receipts identify the exact revisions required before release.
