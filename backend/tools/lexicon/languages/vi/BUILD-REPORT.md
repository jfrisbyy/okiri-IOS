# vi lexicon build

[V-doc] Curriculum source and requested morphology at the pinned revision. [Frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/cd099a1da3b7ae549aa89448cc62e19ea8acbbcd/docs/curriculum/frequency/vi.md)

[V] Reviewed source declarations and digest pins on 2026-12-09. Edition **2018 / UD r2.15**.

**BUILT**. [V] `2,082` lemmas and `2,083` form–lemma rows from FrequencyWords 2018 + Vietnamese-VTB.

[V] Observed CoNLL-U lemma readings joined to the stated FrequencyWords counts. Unknown surfaces stay in the coverage denominator. This bootstrap measures only source-attested mappings; full planned morphological analysis remains open.

[V-doc] Preferred mapping in the curriculum: none needed (Vietnamese does not inflect); the counting unit is the segmented word, from the pyvi segmenter (MIT, PyPI metadata read 2026-12-09 by the author [V]), with underthesea (Apache-2.0 [V]) as second candidate.

[I] Interpretation and release limit: This build falls below 5,000 lemmas. Only exact lexical keys join. Whitespace-separated source forms cannot represent the full Vietnamese multisyllabic lexicon in this edition.


| Top ranks | Share of source mass |
|---:|---:|
| 100 | 53.20% |
| 500 | 78.70% |
| 1,000 | 85.47% |
| 2,000 | 87.53% |
| 5,000 | 87.54% |


[V] Rank edges 500, 1000, 2000, 3000, 5000, 8000, 12000. Source mass 26,485,901, assigned mass 23,184,472. Where the edition uses binned frequencies this is relative weight, otherwise it is observed or weighted token count.

[V] First 20 ranked keys: tôi, không, là, có, anh, ta, của, đi, đã, đó, sẽ, chúng, gì, một, được, và, cô, làm, phải, rồi. The list is a diagnostic for register, tokenization and grammatical words. It has no editorial approval.

[V] Script check: {'LATIN': 2082}. Excluded candidate mass outside the target writing system: 0. The runtime checks every alphabetic character before ranking. Histogram groups by the first alphabetic character.

[V] Unicode NFC and lowercase with source spellings retained. Multi-syllable written words may span whitespace or include a treebank separator. This edition joins only attested exact lexical keys.

Replay from a full checkout with Python 3.11 or later:

```sh
python3 -I backend/tools/lexicon/build_lexicon.py vi --out /tmp/lex-vi --dry-run
```


## Inputs and grants

| Input | Type | SHA-256 | Edition |
|---|---|---|---|
| frequencies | data | `b9063a8ec6a40fb22db9a2f8f5f90a06784669f235a95b25d5f28ae093ebaf07` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/content/2018/vi/vi_full.txt) |
| frequency_declaration | evidence | `a92fcc50e27f7b2d5860ec1c1ce794dc4c892d945bfa4c8c3136cdfd213ee710` | [source](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md) |
| frequency_terms | terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [source](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |
| morphology_declaration | evidence | `209bbf526db8ad9947bcb0095272d420c100d715f128a27bea8d55a613fa4415` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Vietnamese-VTB/r2.15/README.md) |
| morphology_license | terms | `df653272772ee86b0098bfc640b0ab583f6ecf59bb6254b82feaba3aed3ed93c` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Vietnamese-VTB/r2.15/LICENSE.txt) |
| morph0 | data | `0b779257b9225575b3b30e15d64cc4ef9945a77f8cceb9f92d794b483a2752dd` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Vietnamese-VTB/r2.15/vi_vtb-ud-dev.conllu) |
| morph1 | data | `abc1b0ea98661bbb494a8c0da123ba2fe1a3ef71322c380fe66468884d9b4285` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Vietnamese-VTB/r2.15/vi_vtb-ud-test.conllu) |
| morph2 | data | `1df180722db99b724f7368aca50597133bee28606de3394cd8d12a57da89978d` | [source](https://raw.githubusercontent.com/UniversalDependencies/UD_Vietnamese-VTB/r2.15/vi_vtb-ud-train.conllu) |

[V] **CC-BY-SA-4.0** — Hermit Dave, FrequencyWords 2018 (OPUS OpenSubtitles 2018). “CC-by-sa-4.0 for content.” Attribute the source and changes; share adapted frequency database under CC BY-SA 4.0. [Declaration](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md)

[V] **CC-BY-SA-4.0** — Universal Dependencies Vietnamese-VTB r2.15; original treebank authors and contributors credited in the linked README. “License: CC BY-SA 4.0” Retain attribution and change notice; redistribute adaptation under CC BY-SA 4.0 when required. [Declaration](https://raw.githubusercontent.com/UniversalDependencies/UD_Vietnamese-VTB/r2.15/README.md)

The manifest maps each grant to its individual data inputs and the terms included in the local output.
