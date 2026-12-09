# pcm lexicon build

[V-doc] Curriculum source and requested morphology at the pinned revision. [Frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/cd099a1da3b7ae549aa89448cc62e19ea8acbbcd/docs/curriculum/frequency/pcm.md)

[V] Reviewed source declarations and digest pins on 2026-12-09. Edition **NaijaSynCor 8877d801f1ad9e5e7eb52f509d83f25d6695c2e1**.

**BUILT**. [V] `4,074` lemmas and `4,671` form–lemma rows from NaijaSynCor.

[V] Observed form/lemma token occurrences from the NaijaSynCor lexical rows (plan orthographic-folding comparison remains separate).

[V-doc] Preferred mapping in the curriculum: n/a for ranking: Naija has no inflection, so ranks are of normalised forms (Okiri's own regex tokeniser and spelling fold table, Okiri code, no third-party licence); the UD LEMMA column (automatic, CC BY-SA 4.0) only seeds the fold table.

[I] Interpretation and release limit: This build falls below 5,000 lemmas. NaijaSynCor provides 4,074 observed citation keys. Its 100% coverage at 5,000 measures only accepted lexical tokens in this treebank.


| Top ranks | Share of source mass |
|---:|---:|
| 100 | 68.86% |
| 500 | 88.52% |
| 1,000 | 93.74% |
| 2,000 | 97.51% |
| 5,000 | 100.00% |


[V] Rank edges 500, 1000, 2000, 3000, 4500, 6500, 9000. Source mass 100,778, assigned mass 100,778. Where the edition uses binned frequencies this is relative weight, otherwise it is observed or weighted token count.

[V] First 20 ranked keys: dey, i, go, di, you, im, dem, na, no, for, sey, wey, we, con, am, be, so, make, dat, and. The list is a diagnostic for register, tokenization and grammatical words. It has no editorial approval.

[V] Script check: {'LATIN': 4074}. Excluded candidate mass outside the target writing system: 0. The runtime checks every alphabetic character before ranking. Histogram groups by the first alphabetic character.

[V] Unicode NFC and lowercase with source spellings retained. Unassigned and ambiguous readings follow the documented source-specific adapter policy.

Replay from a full checkout with Python 3.11 or later:

```sh
python3 -I backend/tools/lexicon/build_lexicon.py pcm --out /tmp/lex-pcm --dry-run
```


## Inputs and grants

| Input | Type | SHA-256 | Edition |
|---|---|---|---|
| morphology_declaration | evidence | `6ac6945b6a79735507ec579d382afee09cf224548eb0325c4acbddbd39ecdbf9` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Naija-NSC/8877d801f1ad9e5e7eb52f509d83f25d6695c2e1/README.md) |
| morphology_license | terms | `899b1804a12ebc090b96339614eede1b64b686721b650a71430b55b5235f7f79` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Naija-NSC/8877d801f1ad9e5e7eb52f509d83f25d6695c2e1/LICENSE.txt) |
| morph0 | data | `58464c52306947943e2481d78bd726ab10aafd7d33a41124b04a88c88de6138f` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Naija-NSC/8877d801f1ad9e5e7eb52f509d83f25d6695c2e1/pcm_nsc-ud-dev.conllu) |
| morph1 | data | `a34ab2014316f799ea64a898adf0cd4c7cc409db836d5e9e1e5a3fdd402f6f4c` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Naija-NSC/8877d801f1ad9e5e7eb52f509d83f25d6695c2e1/pcm_nsc-ud-test.conllu) |
| morph2 | data | `a0332cdd17c24e812739683cfbd7eaab4d6c8f1efcb94aa9bc886b1f7c25aa27` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Naija-NSC/8877d801f1ad9e5e7eb52f509d83f25d6695c2e1/pcm_nsc-ud-train.conllu) |

[V] **CC-BY-SA-4.0** — Universal Dependencies Naija-NSC 8877d801f1ad9e5e7eb52f509d83f25d6695c2e1; original treebank authors and contributors credited in the linked README. “License: CC BY-SA 4.0” Retain attribution and change notice; redistribute adaptation under CC BY-SA 4.0 when required. [Declaration](https://raw.githubusercontent.com/UniversalDependencies/UD_Naija-NSC/8877d801f1ad9e5e7eb52f509d83f25d6695c2e1/README.md)

The manifest maps each grant to its individual data inputs and the terms included in the local output.
