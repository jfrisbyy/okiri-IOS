# cs lexicon build

[V-doc] Curriculum source and requested morphology at the pinned revision. [Frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/cd099a1da3b7ae549aa89448cc62e19ea8acbbcd/docs/curriculum/frequency/cs.md)

[V] Reviewed source declarations and digest pins on 2026-12-09. Edition **SYN2015 2016 release**.

**BUILT**. [V] `122,139` lemmas and `122,139` form–lemma rows from CNC SYN2015 lemma list.

[V] CNC lemma frequency from the full ranked file. Citation-form mappings only.

[V-doc] Preferred mapping in the curriculum: n/a for the primary (lemmatised by the CNC); the subtitle companion and Okiri's captions are lemmatised server-side by Okiri's Common Czech normaliser, then a UD Czech-CAC model (data CC BY-SA 4.0 [V, 9 Dec 2026]) in Stanza or UDPipe, with Simplemma (MIT [V, 9 Dec 2026]) for unknown forms.

[I] Interpretation and release limit: CNC ranks on observed tokens (column 3). Only citation forms are mapped. Common Czech inflected forms and the spoken companion require separate admission.


| Top ranks | Share of source mass |
|---:|---:|
| 100 | 40.15% |
| 500 | 55.66% |
| 1,000 | 63.53% |
| 2,000 | 72.15% |
| 5,000 | 82.65% |


[V] Rank edges 500, 1000, 2000, 3000, 5000, 8000, 12000. Source mass 98,386,634, assigned mass 98,374,261. Where the edition uses binned frequencies this is relative weight, otherwise it is observed or weighted token count.

[V] First 20 ranked keys: být, a, se, v, na, ten, s, že, on, z, který, mít, do, o, i, ale, k, já, jako, moci. The list is a diagnostic for register, tokenization and grammatical words. It has no editorial approval.

[V] Script check: {'LATIN': 122139}. Excluded candidate mass outside the target writing system: 1,837. The runtime checks every alphabetic character before ranking. Histogram groups by the first alphabetic character.

[V] Unicode NFC and lowercase with source spellings retained. Only the pre-lemmatized CNC citation spellings are available as form keys.

Replay from a full checkout with Python 3.11 or later:

```sh
python3 -I backend/tools/lexicon/build_lexicon.py cs --out /tmp/lex-cs --dry-run
```


## Inputs and grants

| Input | Type | SHA-256 | Edition |
|---|---|---|---|
| statistics | data | `4536f9ac59b373f15eb002ae7befe9a4a6700a9c5b5c2b8aa80bbebd1c35fa4f` | [source](https://wiki.korpus.cz/lib/exe/fetch.php/seznamy:syn2015_lemma_utf8.zip) |
| primary_terms | terms | `9ba9550ad48438d0836ddab3da480b3b69ffa0aac7b7878b5a0039e7ab429411` | [source](https://creativecommons.org/licenses/by/4.0/legalcode.txt) |
| primary_declaration | evidence | `5deafb37c6cee5e5479b887f659cc289076c3379aa775ac90d822be8ab0adb59` | [source](https://wiki.korpus.cz/doku.php/seznamy:srovnavaci_seznamy) |

[V] **CC-BY-4.0** — Český národní korpus: Srovnávací frekvenční seznamy. Ústav Českého národního korpusu FF UK, Praha 2016. Michal Křen. “CC BY 4.0 International</a>” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://wiki.korpus.cz/doku.php/seznamy:srovnavaci_seznamy)

The manifest maps each grant to its individual data inputs and the terms included in the local output.
