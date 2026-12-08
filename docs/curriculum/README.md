# Per-language concept maps (launch target languages)

**Status:** proposal for owner review, 7 December 2026; eight launch languages added 8 December
2026. Documents only.

- `can-do.md`: the shared, language-neutral CEFR can-do layer (60 ids), the shared
  communicative ids, the structure every map follows and the implementation-list format.
- One A1–C2 concept map per launch target language: `es.md`, `en.md`, `sw.md`, `pt-BR.md`,
  `de.md`, `it.md`, `ht.md`. Each map was written backwards from the can-dos for that
  language, not translated from the French map (`../curriculum-map.md`).
- **Eight more launch languages (owner decision, 8 December 2026: full launch level, no beta
  label):** `tl.md` (Tagalog), `jam.md` (Jamaican Patwa), `so.md` (Somali), `tw.md` (Twi),
  `pcm.md` (Nigerian Pidgin / Naija), `ca.md` (Catalan), `kea.md` (Cape Verdean Creole /
  Kriolu), `ceb.md` (Cebuano / Bisaya). Each has a launch readiness brief with the same code in
  `../languages/` (index: `../languages/README.md`).
- `ln.md`: the Lingala map (pilot, then first launch group). Its implementation list is in
  Swift blocks from its own generator, not in ```` ```concepts ```` blocks, so `validate.py`
  cannot read it yet (see the note under the table).
- `validate.py`: checks a map's graph and coverage. Run
  `python3 docs/curriculum/validate.py docs/curriculum/*.md` (skip `can-do.md` and this file).

## Concepts per level

| Map | A1 | A2 | B1 | B2 | C1 | C2 | Total |
|---|---|---|---|---|---|---|---|
| es (Latin American, Spain accepted) | 55 | 42 | 46 | 41 | 31 | 18 | 233 |
| en (target; GA taught, British accepted) | 53 | 41 | 48 | 42 | 32 | 17 | 233 |
| sw (standard, Kenyan accepted) | 51 | 40 | 39 | 36 | 28 | 17 | 211 |
| pt-BR | 50 | 43 | 45 | 40 | 31 | 18 | 227 |
| de (German Standard, AT/CH accepted) | 55 | 42 | 48 | 42 | 31 | 17 | 235 |
| it (neo-standard) | 51 | 41 | 45 | 39 | 32 | 17 | 225 |
| ht (Port-au-Prince, 1979 spelling) | 45 | 36 | 34 | 29 | 24 | 15 | 183 |
| tl (Manila Tagalog-based Filipino, KWF spelling, Taglish as a register) | 55 | 43 | 39 | 27 | 22 | 16 | 202 |
| jam (everyday urban Patwa, everyday spelling, JLU accepted) | 48 | 33 | 36 | 26 | 23 | 16 | 182 |
| so (Standard Northern-based Somali, Benaadir accepted) | 54 | 43 | 37 | 31 | 24 | 17 | 206 |
| tw (Asante Twi, Akuapem accepted, 1978 Unified Akan spelling) | 52 | 39 | 36 | 29 | 23 | 16 | 195 |
| pcm (urban Naija, BBC Pidgin spelling, SNO accepted) | 48 | 34 | 35 | 26 | 23 | 16 | 182 |
| ca (Central Catalan, IEC 2016; Valencian accepted) | 55 | 43 | 41 | 39 | 22 | 16 | 216 |
| kea (Santiago Kriolu, ALUPEC; São Vicente accepted) | 49 | 33 | 34 | 26 | 22 | 15 | 179 |
| ceb (Metro Cebu Cebuano, KWF 2022 guide, Bislish as a register) | 53 | 42 | 40 | 27 | 22 | 16 | 200 |

All fifteen pass `validate.py` (re-run 8 December 2026): ids are unique and kebab-case,
every prerequisite resolves and sits at or below its dependent's level, there are no cycles,
every concept cites a can-do id, all 60 can-dos are served, and the level bullets match the
implementation list.

**Recognition-only concepts in the eight new maps.** They follow the `ln.md` §12 convention
(the description ends "recognition only"). The grammar ones need the FE-21 owner's exemption
from the "one productive use" mastery rule, as `ln.md` asks:
- tl: `instrumental-ipang`, `deep-affixation-recognition`, `regional-tagalog-recognition`,
  `archaic-literary-forms`;
- jam: `anterior-en-wehn`, `progressive-de`, `deep-patwa-recognition`;
- so: `alliteration-and-verse-forms`, `maay-and-benaadir-recognition`;
- tw: `akuapem-variant-recognition`, `biblical-and-literary-forms-recognition`;
- pcm: `deep-naija-recognition`;
- ca: `literary-simple-past`, `archaic-and-literary-forms`, `northern-and-alguerese-recognition`;
- kea: none;
- ceb: `instrumental-ipang-ceb`, `deep-affixation-recognition-ceb`,
  `regional-cebuano-recognition`, `archaic-literary-forms-ceb`.

**Not in the table.**
- `ln.md` (207 concepts by its own count) fails `validate.py` only because its implementation
  list is in Swift blocks; converting it to ```` ```concepts ```` rows is a separate,
  format-only job.
- Other maps in this folder (`af`, `cs`, `da`, `fi`, `gl`, `hr`, `hu`, `ms`, `nb`, `ro`, `sk`,
  `sv`) belong to the second mapping round and are indexed by that round. All twelve pass
  `validate.py` today.

## How far the sources were checked

Every map cites its language's own reference description, but **none of them was read at
the inventory level in this pass**. Level placements attributed to the Plan curricular del
Instituto Cervantes, the English Grammar/Vocabulary Profile, Profile deutsch, the Profilo
della lingua italiana, QuaREPE/Celpe-Bras and the KICD/TIE Swahili syllabi are from the
author's knowledge, tagged [I]. Web checks confirmed only existence and bibliographic details,
plus a few figures, each tagged [V] in its file. Haitian Creole has no CEFR reference
description at all. Each map's "judgement calls to verify" section lists what to check first.

**The eight new maps** go further on evidence in places, and less far in others:
- **Grammar databases read:** jam, pcm and kea rest on the APiCS datasets, read today
  (Farquharson 2013; Faraclas 2013; Lang 2013 and Swolkien 2013). Their example forms are
  single words or markers tagged [V] or [M], and no invented sentences.
- **Corpus counts:** pcm's A1 order comes from a count of the UD_Naija-NSC spoken treebank
  (101,088 words); kea counted FLEURS and FineWeb-2, and tw sampled FineWeb-2.
- **Attested forms:** so tags a form [V-att] when it appears in a FLEURS `so_so` transcript or
  a Somali headline read today (the gloss stays [I]).
- **Spelling guides:** ceb's [V] forms come from the KWF 2022 guide; tw's attested spellings
  come from WAXAL transcripts and akannews.com.
- **Unverified:** every other example form is tagged [I]. **No map has been checked by a native
  speaker**, and every brief lists native review as its first launch step.
