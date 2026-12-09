# Per-language concept maps (launch target languages)

**Status:** proposal for owner review, 7 December 2026. Eight launch languages were added on
8 December 2026, nineteen more (the second mapping round) later the same day, and five more
(round 3) after that. Documents only.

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
- **Nineteen more launch languages (second mapping round, 8 December 2026, full launch level):**
  - twelve Latin-script maps: `da.md` (Danish), `nb.md` (Norwegian Bokmål), `sv.md` (Swedish),
    `fi.md` (Finnish), `ro.md` (Romanian), `gl.md` (Galician), `hu.md` (Hungarian), `cs.md`
    (Czech), `hr.md` (Croatian), `sk.md` (Slovak), `ms.md` (Malay) and `af.md` (Afrikaans);
  - seven non-Latin maps, each with a script track inside A1 (ids starting `script-`): `ru.md`
    (Russian), `el.md` (Greek), `ko.md` (Korean), `hi.md` (Hindi), `ja.md` (Japanese), `zh.md`
    (Chinese, Mandarin) and `ar.md` (Arabic, Egyptian plus Modern Standard).

  Each has a launch readiness brief with the same code in `../languages/`. The shared engine for
  the seven scripts is specified in `../non-latin-foundation.md` (engine wave 6).
- **Five more launch languages (round 3, 8 December 2026, full launch level, frequency first):**
  `nl.md` (Dutch), `tr.md` (Turkish), `pl.md` (Polish), `id.md` (Indonesian) and `vi.md`
  (Vietnamese), all Latin script. Each has a launch readiness brief with the same code in
  `../languages/`. `id.md` shares 177 concept ids with `ms.md` (the 103 shared ids plus 74
  Malay ones); 25 ids are Indonesian-only.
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
| da (Standard Danish, RO 2024; stød feedback only) | 53 | 40 | 40 | 32 | 27 | 16 | 208 |
| nb (Bokmål, every official form graded; Eastern Norwegian speech) | 55 | 39 | 41 | 32 | 28 | 16 | 211 |
| sv (Central Standard Swedish, SAOL 14; Finland Swedish accepted) | 56 | 39 | 44 | 36 | 27 | 17 | 219 |
| fi (written and spoken Finnish side by side from A1) | 58 | 38 | 42 | 37 | 28 | 17 | 220 |
| ro (Standard Romanian, DOOM3; Moldovan forms accepted) | 54 | 41 | 39 | 28 | 23 | 16 | 201 |
| gl (RAG/ILG norm; reintegrationist spelling recognised at C1) | 54 | 41 | 34 | 24 | 22 | 16 | 191 |
| hu (Standard Hungarian, AkH 12) | 61 | 39 | 42 | 33 | 25 | 17 | 217 |
| cs (written standard plus Common Czech from A1/A2) | 59 | 40 | 42 | 32 | 24 | 17 | 214 |
| hr (Standard Croatian, ijekavian, IHJJ 2013) | 59 | 41 | 39 | 29 | 26 | 17 | 211 |
| sk (Standard Slovak, JÚĽŠ SAV norm) | 58 | 39 | 38 | 28 | 24 | 17 | 204 |
| ms (standard Malaysian Malay, DBP; Johor-Riau pronunciation) | 53 | 38 | 38 | 30 | 24 | 16 | 199 |
| af (standard Afrikaans, AWS 11; Kaaps accepted in speech from B1) | 51 | 36 | 36 | 30 | 24 | 16 | 193 |
| ru (Standard Russian, Cyrillic; 13 script-track concepts) | 67 | 44 | 40 | 34 | 26 | 17 | 228 |
| el (Standard Modern Greek, monotonic; 15 script-track concepts) | 69 | 39 | 38 | 32 | 25 | 17 | 220 |
| ko (Standard Seoul Korean, Hangul; 14 script-track concepts) | 67 | 46 | 37 | 30 | 23 | 16 | 219 |
| hi (Standard Hindi, Devanagari, Hinglish as a register; 17) | 66 | 38 | 33 | 27 | 21 | 16 | 201 |
| ja (Tokyo standard, Jōyō 2010; 18 script-track concepts) | 75 | 52 | 42 | 31 | 23 | 16 | 239 |
| zh (Putonghua, simplified, traditional accepted; 20) | 70 | 52 | 41 | 30 | 23 | 16 | 232 |
| ar (Egyptian for speaking, MSA for reading; 19) | 73 | 39 | 33 | 28 | 22 | 16 | 211 |
| nl (Netherlands standard, Taalunie spelling; Belgian Dutch accepted) | 56 | 40 | 41 | 35 | 27 | 17 | 216 |
| tr (Istanbul-based standard, TDK spelling; spoken forms from A1) | 64 | 41 | 43 | 34 | 25 | 17 | 224 |
| pl (Standard Polish as spoken, 2026 spelling rules; cases as chunks first) | 60 | 40 | 42 | 33 | 24 | 17 | 216 |
| id (baku plus Jakarta colloquial, EYD V, KBBI VI) | 53 | 39 | 40 | 30 | 24 | 16 | 202 |
| vi (Northern/Hanoi taught, Southern accepted; tones from A1) | 54 | 40 | 38 | 29 | 23 | 16 | 200 |

All thirty-nine pass `validate.py` (re-run 8 December 2026, after round 3): ids are unique and kebab-case,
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

**Recognition-only grammar concepts in the second-round maps** (the same convention and the
same FE-21 exemption request):
- fi: `possessive-suffix-recognition` (produced later through its own B1 concept),
  `potential-mood-recognition`, `rare-cases-recognition`;
- ro: `perfect-simplu-recognition`, `regional-morphology-recognition`;
- gl: `future-subjunctive-recognition`;
- hu: `rare-cases-recognition`, `colloquial-grammar-recognition`;
- cs: `relative-jenz-recognition`, `transgressives-recognition`;
- hr: `aorist-recognition`, `pluperfect-recognition`, `literary-tenses-recognition`;
- ms: `pronoun-clitics-ku-mu`, `classical-sentence-markers`;
- af: `old-past-forms`;
- ru: `script-italic-and-handwritten-forms`, `cursive-handwriting-recognition`;
- el: `script-handwritten-forms`, `polytonic-and-older-orthography`;
- ko: `retrospective-deon-recognition`, `literary-grammar-recognition`;
- hi: `literary-hindi-recognition`;
- ja: `headline-grammar-recognition`, `classical-japanese-recognition`;
- zh: `classical-chinese-recognition`;
- ar: `msa-case-endings-recognition`, `msa-verb-moods-recognition`, `classical-arabic-recognition`.
- da, nb and sk have none. Several other concepts in the second-round maps have a
  recognition-only part, for example sv `subjunctive-remnants` and ms `zero-copula`. Each map's
  rows say which part is recognition-only.

**Recognition-only grammar concepts in the round-3 maps** (the same convention and the same
FE-21 exemption request):
- nl: `subjunctive-remnants-recognition`, `case-remnants-recognition`;
- tr: `colloquial-grammar-recognition`, `archaic-and-ottoman-forms-recognition`;
- pl: `mobile-person-endings-recognition`, `literary-forms-recognition`;
- id: `literary-forms-recognition`;
- vi: `literary-particles-recognition`, `headline-grammar`, `classical-vietnamese-reading`.
- Other recognition-only concepts in these maps are not grammar (for example vi
  `connected-speech-reductions`, nl tussentaal and straattaal, pl dialects and regional
  languages, the Malaysian Malay concept in id). `vi.md` uses 102 of the 103 shared ids: it
  leaves out `question-intonation`, because Vietnamese marks questions with particles
  (`final-particle-intonation` covers what intonation there is).

**Script-track concepts are filed differently** in the seven non-Latin maps:
- ru and el file them as grammar, so they count toward level-up;
- ko, hi, ja, zh and ar file them as pronunciation, so they do not count, and a reading-gate
  concept blocks the A1 level-up instead;
- zh's character sets are vocabulary.

`../non-latin-foundation.md` §2.4 makes the engine work with either convention. Which one
becomes standard is an owner decision (§12 of that file).

**Not in the table.**
- `ln.md` (207 concepts by its own count) fails `validate.py` only because its implementation
  list is in Swift blocks; converting it to ```` ```concepts ```` rows is a separate,
  format-only job. It still fails on 8 December 2026 (re-run after round 3), for this
  reason only.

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

**The nineteen second-round maps:**
- **Level placements:** these rest on the authors' knowledge of each language's reference
  inventories, tagged [I]. Examples are the Danish adult-education tests, TRKI, the NIKL
  curriculum, the HSK 3.0 grammar list and the Celga syllabi.
- **What was checked:**
  - for da, the level mapping of the adult-education tests [V];
  - for zh, the HSK 3.0 grammar list, through the `hsk30` dataset [V];
  - letter, character and kanji frequencies, computed from open lists [V computed]: ru from
    FrequencyWords, ja from Tatoeba and kanji-frequency, zh from SUBTLEX-CH.
- **Not checked:** every example form is [I], and none has been checked by a native speaker.

**The five round-3 maps:**
- **Level placements:** the authors' knowledge, tagged [I]. Not read at inventory level: the
  Dutch NT2 profiles, the Turkish Maarif and Yedi İklim programmes, the Polish certificate
  standards, the BIPA seven-level standard (Permendikbud 27/2017) and the Vietnamese KNL
  framework.
- **What was checked:**
  - pl: frequency ranks of early forms, counted in the open OpenSubtitles list (CC BY-SA), and
    the spelling rules in force from 1 January 2026 [V];
  - id: the KBBI VI colloquial labels and the EYD V spelling points [V];
  - vi: the non-NFC share of the OpenSubtitles-based list (2,645 entries, 1.35% of tokens) and the
    two tone-mark placements in real use [V computed].
- **Not checked:** every other example form is [I], and none has been checked by a native
  speaker.


## Round 4: Amharic, Yoruba, Tigrinya, Hausa and Oromo

Five maps (8 December 2026) for languages under measured review, not yet on the launch list,
written for the owner's question about **full launch level**. Each has a brief with the same
code in `../languages/`. Owner summary with the round-4 measurements:
`../languages/round4-readiness.md`.

| Map | A1 | A2 | B1 | B2 | C1 | C2 | Total |
|---|---|---|---|---|---|---|---|
| am (Standard Addis Ababa Amharic, fidel; 19 script-track concepts) | 70 | 42 | 33 | 27 | 21 | 16 | 209 |
| yo (Standard Yoruba, 1966 orthography; tone marks shown from A1) | 54 | 40 | 38 | 30 | 24 | 17 | 203 |
| ti (one core, Eritrean or Tigray home variety; fidel; 19 script-track concepts) | 75 | 44 | 33 | 27 | 21 | 16 | 216 |
| ha (Kano-based standard, Boko with hooked letters; tone and length by ear) | 51 | 40 | 35 | 30 | 24 | 17 | 197 |
| om (West Central Oromo, standard Qubee; other varieties accepted) | 54 | 44 | 37 | 30 | 23 | 17 | 205 |

- **Validation:** all five pass `validate.py`, re-run 8 December 2026 by the round-4
  synthesizer. No format fixes were needed.
- **Shared ids:** `yo.md` uses 102 of the 103 shared ids (it leaves out `question-intonation`);
  the other four use all 103.
- **Script track:** am and ti file their `script-` concepts (plus `alphabet-and-spelling-aloud`)
  as pronunciation, outside level-up, with `script-reading-fluency` as the A1 reading gate, as
  ko, hi, ja, zh and ar do.
- **Recognition-only grammar concepts** (same convention; the same FE-21 exemption request):
  - am: `geez-and-archaic-forms-recognition`;
  - yo: `ifa-and-classical-verse-recognition`, `dialect-grammar-recognition-yo`;
  - ti: `geez-and-archaic-forms-recognition-ti`;
  - ha: `praise-epithet-and-verse-recognition`, `ajami-and-older-texts-recognition`;
  - om: `oral-poetry-structure-om`, `regional-grammar-recognition-om`,
    `ritual-and-archaic-language-recognition`.
- **Sources and example forms:**
  - am: letter order and many forms counted in the FineWeb-2 `amh_Ethi` test file; gemination in
    the romanisation from two CC BY 4.0 lexicons and HornMorpho, never from an LLM;
  - yo: [V-att] forms attested in Common Voice, FLEURS or BBC Yorùbá text; A1–A2 order from a
    first tone-marked frequency list (1.27M tokens);
  - ti: forms and spelling habits counted in the full FineWeb-2 `tir_Ethi` train split, split by
    Eritrean, Tigray and international sites;
  - ha: [V-att] forms attested in FLEURS `ha_ng` or in BBC, DW and Aminiya Hausa headlines;
  - om: forms checked against the FineWeb-2 `gaz_Latn` test split, FLEURS `om_et` and the BBC and
    VOA Afaan Oromoo front pages.
- **Not checked:** glosses, and every form without an attestation tag, are [I]. Each map's
  "judgement calls to verify" lists the doubtful ones.
- **Native review:** none of the maps has been checked by a native speaker. In place of a panel,
  the briefs propose one paid professional linguist per language, as a one-off owner decision.

## Round 4b: isiZulu, Kikongo and Fula

Three more maps (8 December 2026), written for the owner's question about **full launch level**.
Owner summary: `../languages/round4b-readiness.md`.

| Map | A1 | A2 | B1 | B2 | C1 | C2 | Total |
|---|---|---|---|---|---|---|---|
| zu (standard isiZulu, PanSALB 2023 spelling; urban Durban and Gauteng speech accepted) | 52 | 39 | 37 | 29 | 23 | 17 | 197 |
| kg (Kikongo ya Leta / Kituba, western DRC norm; Congo-Brazzaville forms accepted; Kongo languages recognition only) | 46 | 37 | 32 | 25 | 22 | 15 | 177 |
| ff (Pulaar, Fuuta Tooro; Pular accepted; Central and Eastern Fulfulde recognition only) | 56 | 42 | 37 | 31 | 24 | 17 | 207 |

- **Validation:** all three pass `validate.py`, re-run 8 December 2026 by the round-4b
  synthesizer. No format fixes were needed.
- **Shared ids:** `zu.md` uses all 103 shared ids.
- **Recognition-only grammar concepts** (same convention; the same FE-21 exemption request):
  - zu: `izibongo-and-poetic-language`, `archaic-and-literary-forms-zu`;
  - kg: `kongo-forms-recognition`, `church-register-recognition`;
  - ff: `pular-verb-forms-recognition`, `eastern-fulfulde-recognition`, `verse-and-epic-forms`,
    `central-fulfulde-recognition`.
- **Sources and example forms:**
  - zu tags as [V-att] about 60 forms attested in FLEURS `zu_za` transcripts or in Isolezwe and
    Ilanga headlines;
  - kg rests on the APiCS Kikongo-Kituba dataset (Mufwene 2013, 181 glossed examples);
  - ff tags as [V-att] forms counted in WAXAL, Omnilingual-corpus and FLEURS transcripts.
- **Not checked:** every other form is [I]. Each map's "judgement calls to verify" lists the
  doubtful ones.
- **Native review:** none of the maps has been checked by a native speaker. In place of a panel,
  the briefs propose one paid professional linguist per language, as a one-off owner decision.

## Session 7 (9 December 2026): the standard, and sixteen languages through the gate

`docs/languages/STANDARD.md` now defines what "fully scoped and reviewed" means for every language: the map plus
four companion files per language (`notes/`, `phonology/`, `frequency/`, `reviews/`), a completeness checklist
against 66 universal domains and the 103 shared ids (the map's new `## Completeness checklist` section), and the
readiness gate. `ios/tools/languages/acceptance.py` checks it for all 44 launch languages; the latest table is
`docs/languages/acceptance-report.md`.

**Curriculum gate passed (C1–C6), all sixteen Romance and Germanic/Nordic languages plus English.** Each went
through one workflow: completeness pass on the map (concepts added where a domain or a known difficulty had none;
no id renamed or removed), notes for every concept, phonology, a frequency plan with its licence read on
9 December 2026, two independent AI reviews (A: linguistic accuracy; B: pedagogy and completeness), and a
resolution pass with a disagreement log. No native speaker checked any of it.

| Map | A1 | A2 | B1 | B2 | C1 | C2 | Total | Review findings (A / B) | Applied | Rejected | Primary frequency source (licence) |
|---|---|---|---|---|---|---|---|---|---|---|---|
| fr (new `fr.md`, identical to ConceptTaxonomy.swift) | 52 | 40 | 47 | 45 | 33 | 17 | 234 | 19 / 26 | 37 (+8 owner) | 0 | Lexique 4.15 (CC BY-SA 4.0) |
| es | 55 | 48 | 49 | 42 | 31 | 18 | 243 | 24 / 26 | 50 | 0 | FrequencyWords 2018 (CC BY-SA 4.0) |
| pt-BR | 51 | 49 | 46 | 39 | 31 | 18 | 234 | 22 / 20 | 40 | 0 | FrequencyWords 2018 (CC BY-SA 4.0) |
| it | 52 | 45 | 47 | 39 | 33 | 17 | 233 | 19 / 24 | 40 | 0 | FrequencyWords 2018 (CC BY-SA 4.0) |
| ca | 55 | 46 | 44 | 42 | 22 | 16 | 225 | 26 / 24 | 48 | 0 | FrequencyWords 2018 (CC BY-SA 4.0) |
| gl | 54 | 45 | 33 | 29 | 24 | 17 | 202 | 19 / 26 | 44 | 0 | FrequencyWords 2018 (CC BY-SA 4.0) |
| ro | 55 | 47 | 43 | 30 | 24 | 16 | 215 | 20 / 26 | 46 | 0 | FrequencyWords 2018 (CC BY-SA 4.0) |
| de | 55 | 47 | 52 | 44 | 31 | 17 | 246 | 22 / 22 | 44 | 0 | FrequencyWords 2018 (CC BY-SA 4.0) |
| nl | 56 | 47 | 43 | 36 | 27 | 17 | 226 | 18 / 25 | 40 | 0 | FrequencyWords 2018 (CC BY-SA 4.0) |
| en | 54 | 48 | 54 | 42 | 32 | 17 | 247 | 23 / 23 | 45 | 0 | FrequencyWords 2018 (CC BY-SA 4.0); NGSL 1.2 companion |
| sv | 58 | 47 | 45 | 38 | 27 | 17 | 232 | 27 / 22 | 49 | 0 | Språkbanken Twitter Mix statistics (CC BY 4.0) |
| nb | 57 | 48 | 41 | 34 | 28 | 16 | 224 | 17 / 25 | 42 | 0 | FrequencyWords 2018 (CC BY-SA 4.0) + Norsk Ordbank (CC BY 4.0) |
| da | 56 | 50 | 39 | 32 | 27 | 16 | 220 | 21 / 26 | 46 | 0 | FrequencyWords 2018 (CC BY-SA 4.0) + Dynaword spont (CC0) |
| fi | 59 | 43 | 44 | 37 | 28 | 17 | 228 | 23 / 26 | 48 | 0 | FrequencyWords 2018 (CC BY-SA 4.0) |
| af | 52 | 41 | 39 | 32 | 24 | 16 | 204 | 23 / 22 | 43 | 0 | FrequencyWords 2018 (CC BY-SA 4.0) |
| hu | 61 | 50 | 42 | 33 | 25 | 17 | 228 | 21 / 25 | 46 | 0 | FrequencyWords 2018 (CC BY-SA 4.0) |

The counts in the older tables above predate this pass. Owner decisions raised by the reviews are in each map's
"Judgement calls to verify" and each `reviews/<code>.md` disagreement log (status `owner`); the cross-language ones
are listed in `docs/plan-24h-status.md`.
