# Italian (it): reviews and disagreement log

```gate
language: it
reviewer_a: reviewA:it workflow agent 2026-12-09
reviewer_b: reviewB:it workflow agent 2026-12-09
independent: yes
findings_a: 19
findings_b: 24
applied: 40
rejected: 0
open: 0
evidence_pass: 2026-12-09
evidence_sources_fetched: 10
evidence_sources_unreachable: 3
evidence_tags_upgraded: 4
evidence_claims_corrected: 0
q2_check: 4 sampled, 0 errors, upgrades stand
```

Two independent AI reviews of the four Italian curriculum files (`docs/curriculum/it.md`,
`notes/it.md`, `phonology/it.md`, `frequency/it.md`) under `docs/languages/STANDARD.md` §2.6, and
the resolution pass (resolver workflow agent, 2026-12-09). Reviewer A read for linguistic
accuracy, Reviewer B for pedagogy and completeness. Neither saw the other's findings. AI only; no
native speaker has checked any file.

What the resolver checked today (2026-12-09):
- Treccani, *Enciclopedia dell'Italiano*, "Accento grafico"
  (https://www.treccani.it/enciclopedia/accento-grafico_(Enciclopedia-dell'Italiano)/): the accent
  is required on "monosillabi che, per il fatto di contenere un dittongo o di presentare una i
  diacritica (come più, già, giù), senza accento grafico potrebbero essere letti come parole
  piane" [V].
- Treccani, *Enciclopedia dell'Italiano*, "Raddoppiamento sintattico"
  (https://www.treccani.it/enciclopedia/raddoppiamento-sintattico_(Enciclopedia-dell'Italiano)/):
  "nel Meridione il vincolo accentuale sembra non giocare alcun ruolo" [V].
- De Mauro, "Il Nuovo vocabolario di base della lingua italiana", *Internazionale*, 23 December
  2016
  (https://www.internazionale.it/opinione/tullio-de-mauro/2016/12/23/il-nuovo-vocabolario-di-base-della-lingua-italiana):
  about 2,000 FO, about 3,000 AU, and AD words "circa 2.500 ... partendo dalla lista di 2.300 parole
  di alta disponibilità del vecchio VdB" [V].
- CC BY-SA 2.0 legal code §4(b) (https://creativecommons.org/licenses/by-sa/2.0/legalcode): a
  Derivative Work may be distributed under "a later version of this License with the same License
  Elements" [V]; the Morph-it page's summary says "a license identical to this one" [V].
- FrequencyWords `it_full.txt` (sha256 b23b0c6a…c4be, matches the gate block): form ranks of the
  setting words and discourse markers quoted in `frequency/it.md` §Build step 9 [V computed].

Outcome counts: 43 findings (19 + 24); 40 applied, 3 owner, 0 rejected. The three `owner`
findings (A17, A19, B1) had their text changes applied, but the decision is the owner's; each is a
log row with status `owner` and a numbered call in the map's "Judgement calls to verify" (§6,
calls 10–12). No concept id was renamed, removed or re-levelled; the map still has 233 concepts
and `validate.py` passes.

## Reviewer A (linguistic accuracy)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | phonology | Sound and spelling, Diacritics (monosyllables) | major | "Accent only to distinguish homographs" misrepresents the cited Treccani entry, which also requires it on *più*, *può*, *già*, *giù*, *ciò*. | applied (bullet rewritten with both conditions; resolver read the entry and quotes it [V]) |
| A2 | notes | `stress-and-written-accents` Form | major | Same error; contradicts the notes' own *può* pitfall. | applied (Form, Pitfalls and Sources; Treccani [V]) |
| A3 | map | §3 NVdB row, §1 summary, §7 Sources | major | NVdB sizes mix the 1980 VdB and the 2016 NVdB; AD is about 2,500, total about 7,500. | applied (resolver read De Mauro's *Internazionale* text [V]; §3 table replaced by a pointer with corrected sizes; §1 row and §7 corrected) |
| A4 | map | §5 French contrast, auxiliary-choice | major | French also uses être with all pronominal verbs, so reflexives are not a difference. | applied |
| A5 | map | `neostandard-vs-normative` (table and concepts block) | major | Lists *gli* for "to her" as neo-standard, against the header and the notes. | applied (moved to the flagged substandard list; header bullet added) |
| A6 | notes | `likes-and-dislikes`, `everyday-transactions`, `ne-partitive` | major | Invented Italian clauses (*mi piace la pizza*, *posso pagare con la carta?*, *ne ho mangiate tre*). | applied (labels and frames; grep pass found and replaced 21 further clause-like spans, see log row 1) |
| A7 | map, notes | `raddoppiamento-fonosintattico` row, §4, notes Use | minor | Stress-triggered type called standard in the South; sources say the South has mainly the word-triggered type. | applied (map row, concepts block, §4, notes; Treccani quote read today [V]) |
| A8 | map | `r-tap-and-trill` row | minor | "Tap for r, trill for rr" oversimplifies; r is a trill, often a tap between vowels. | applied (table and concepts block) |
| A9 | map | §2 A1 Placement | minor | "seven" pronunciation concepts should be eight. | applied |
| A10 | map | §5 Hindi stops | minor | Four-way contrast named with three categories. | applied ([I]) |
| A11 | map | §4 Regional variation | minor | Southern lengthening affects /b/ and /dʒ/, not /g/. | applied |
| A12 | notes | `imperfetto` Pitfalls | minor | Pitfall names the correct stress as the error. | applied (*parlavàno* as the error) |
| A13 | notes, phonology | `alphabet-and-spelling-aloud` | minor | The e/i swap holds for English, not French. | applied (both files) |
| A14 | notes | B2–C2 entries, Use and Pitfalls | major | Many untagged cross-linguistic and usage claims. | applied (164 B2–C2 Use and Pitfalls fields closed with "[I: every claim in this field not tagged otherwise]"; header tagging rule; see log row 2) |
| A15 | notes | `passato-prossimo-intro` Pitfalls | minor | "All learners except fr" is not in the map; tag over-claims. | applied ([V-doc] for en, es, pt-BR; [I] for zh-Hans, hi) |
| A16 | phonology | Main allophones, /n/ row | minor | Cross-word examples are from B&L 2005 p. 135, not JIPA. | applied |
| A17 | frequency | Licence obligations, Morph-it bullet | minor | CC BY-SA 2.0 later-version claim untested; Morph-it summary says "identical". | owner (resolver read and quoted §4(b) and the summary [V]; lemma-rank-band-only fallback made the default; lawyer question kept; map §6 call 12) |
| A18 | frequency | Sources NVdB row; Cross-checks | minor | Inherits the wrong NVdB size; AD words should not test subtitle ranks. | applied (~7,500 with layers; AD excluded from the cross-check) |
| A19 | map | §2 B1 grading policy vs notes; §6 item 3 | minor | Mood-by-register grading inconsistent across files. | owner (sentence added to "Variety accepted > Grammar" [I]; confirmation is map §6 call 11) |

## Reviewer B (pedagogy and completeness)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| B1 | map | 8 recognition-only concepts (1 B1, 4 C1, 3 C2) and 6 pronunciation rows | major | Notes say recognition only; map descriptions do not, and they count for level-up. | owner (14 descriptions now end "recognition only" in table and concepts block; sentence under the summary table; FE-21 is map §6 call 10) |
| B2 | notes | `pure-vowels`, `double-consonants`, `r-tap-and-trill`, `voiceless-stops-unaspirated`, `question-intonation`, `intonation-and-focus`, `alphabet-and-spelling-aloud` | major | Productive proofs that transcript matching cannot check. | applied (Teach and prove rewritten: feedback-only Say-it, proof by listening, dictation or tap; pointer to the phonology Scoring field and D8) |
| B3 | notes | Phrasing and B2 entries (invented clauses) | major | About 15 invented multi-word clauses. | applied (same pass as A6; lexicalised infinitives kept as single forms) |
| B4 | notes | B2–C2 Pitfalls and Use | major | Untagged claims from B2 onward. | applied (same fix as A14) |
| B5 | notes | `imperfetto`, `days-months-seasons`; partial cases | major | Two false [V-doc] tags and three over-broad ones. | applied (false ones retagged [I]; *ne*, question particles and adjective position split [V-doc]/[I]) |
| B6 | map, notes | modal auxiliary in compound tenses | major | Promised "B1" in the notes but no concept teaches it. | applied (added to `clitics-with-nonfinite` description and note with a proof item; no new concept, log row 8) |
| B7 | map, notes | `definite-article-forms` (article use) | major | Article use (not only form) has no concept. | applied (description, Teach and prove and coverage note widened; no new concept, log row 9) |
| B8 | frequency | Lessons and feed band rules vs setting words | major | Setting words rank 8k–70k and fall outside the level bands. | applied (setting pins per level; topic-word rule at every level with a 10% cap; register gap noted; ranks recomputed by the resolver) |
| B9 | frequency | Level to band ceiling | major | No band ceiling per CEFR level. | applied (table in Targets and bands; band 1 is first half of A1) |
| B10 | frequency | Build step 9 discourse-marker pins | minor | Markers taught at B1 (and *mica* at C1) pinned to A1 bands. | applied (removed from band pins; listening list only) |
| B11 | map | §1 frequency row, §3 candidate table, §6 item 7 | minor | Map still names NVdB as the spine. | applied (row points to `frequency/it.md` bands; §3 table replaced; §6 item 7 resolved for the primary) |
| B12 | map | A1 placement note | minor | "seven" should be eight. | applied (same as A9) |
| B13 | map, notes | `imperative-informal` vs `clitics-with-nonfinite` | minor | Commonest tu imperatives carry enclitics but the rule comes at B1. | applied (clitic chunks as fixed forms at A2 in description and note; no prerequisite change) |
| B14 | notes | `sequencing-a-story` | minor | Uses the B2 past infinitive. | applied (*dopo che* for production; *dopo aver/essere* + participle recognition chunk) |
| B15 | map, notes | `verb-preposition-infinitive` | minor | Preposition + infinitive (for en -ing) and verb government before nouns have no concept. | applied (description, Form, Pitfalls, Teach and prove widened) |
| B16 | map | `reported-speech-present` prerequisites | minor | Subjunctive prerequisite blocks a B1 mediation can-do for no reason. | applied (now `relaying-the-main-point`, `verb-preposition-infinitive`; validate.py passes) |
| B17 | map | `hopes-plans-ambitions` prerequisites | minor | Uses *vorrei*, *mi piacerebbe* without `condizionale-presente`. | applied |
| B18 | notes, map | *bel*/*buon* short forms at A1 and B2 | minor | Placed twice, inconsistently. | applied (A1: recognition-only chunks; production stays at B2, log row 10) |
| B19 | map, notes | `body-vocab` (A1) vs `irregular-noun-gender-and-plural` (A2) | minor | Irregular plurals proved before the concept that owns them. | applied (A1 proof regular plurals only; -a plurals and *mani* moved to the A2 description and note) |
| B20 | notes | `directions-vocab` | minor | A1 note pushes Lei imperatives (A2). | applied (A1 recognition, present tense for production) |
| B21 | notes, map | hi and zh-Hans pitfalls | minor | Five predictable transfers missing. | applied (notes for possessives, subject dropping, tu/Lei, piacere, negation; map hi and zh-Hans contrast notes; all [I]) |
| B22 | map, notes | coverage rows `g-possession`, `g-pronoun-system-extended` | minor | `avere-expressions` is not possession; pronoun ids not listed. | applied (rows corrected; `avere-expressions` in a `specific` row; pronoun use and proof item in the possessives note) |
| B23 | map | coverage row `g-future-near` | minor | `late:` reason contradicts itself. | applied (row lists `present-are-ere-ire, present-for-future`; no `late:`) |
| B24 | notes | `alphabet-and-spelling-aloud`, `double-consonants` vs phonology | minor | Notes and phonology give different proofs. | applied (same rewrite as B2) |

## Disagreement log

| # | topic | reviewer A | reviewer B | resolution | reason | status |
|---|---|---|---|---|---|---|
| 1 | Invented clauses (A6, B3) | Replace the three named clauses by labels, then grep | Replace about 15 by labels or cite them [V-att] from a corpus | Labels and "+" frames for all 24 spans found; no corpus quotations added; lexicalised infinitives (*farcela*, *andarsene*) and paradigm forms (*mi sono alzato*) kept | Labels need no source check; frames keep the teaching point | resolved |
| 2 | Untagged B2–C2 claims (A14, B4) | One [I] per claim or per field | Per claim, or one closing tag per field | Closing tag per field plus a header rule | Both offered the field-level fix; it is uniform and honest | resolved |
| 3 | NVdB (A3, A18, B11) | Correct the sizes (about 7,500) | Demote NVdB from spine to cross-check | Both: sizes corrected [V], map points to `frequency/it.md` | Compatible | resolved |
| 4 | Recognition-only concepts and level-up (B1) | (not raised) | Mark them and note FE-21 | Marked; counting is map §6 call 10 | FE-21 is an owner exemption | owner |
| 5 | Were any [V] tags false? | Two false [V] (monosyllable accents, NVdB sizes) | "I found no false [V]" | A is right: the resolver read both sources today and both claims are corrected | B checked other [V] claims, not these two | resolved |
| 6 | Mood-by-register grading (A19) | Add the sentence to the map | (not raised) | Sentence added [I]; confirmation is map §6 call 11, with call 3 | Grading policy is an owner decision | owner |
| 7 | Morph-it in a CC BY-SA 4.0 file (A17) | Quote §4(b) and the summary; keep the lawyer question and fallback | (not raised) | Done; fallback is the default; map §6 call 12 | The legal code allows it, but a licensing call is the owner's (lawyer) | owner |
| 8 | Modal auxiliary (B6) | (not raised) | Widen `clitics-with-nonfinite`, or add `modals-in-compound-tenses` | Widened | Keeps ids and counts stable; the rule depends on clitic position, which that concept owns | resolved |
| 9 | Article use (B7) | (not raised) | Add `definite-article-use` (A2), or widen `definite-article-forms` | Widened, with an article-or-no-article proof | Keeps counts stable; the note's Use field already held the content | resolved |
| 10 | *bel*/*buon* level (B18) | (not raised) | Production at A2, or A1 recognition chunks | A1 recognition chunks, production at B2 | No re-level needed; B2 row already owns the forms | resolved |
| 11 | "seven" A1 pronunciation concepts (A9, B12) | Change to eight | Change to eight | Changed | Same finding | resolved |

## Evidence pass (sources fetched)

Evidence pass of 2026-12-09 (one reviewer, fetching the cited sources). Earlier passes had already
verified most claims whose sources are online; the remaining [I] tags rest mainly on reference
grammars, the Profilo and L1-transfer judgements that no fetchable source states, so they stay [I].

| # | source | URL | result | claims checked | upgraded | corrected |
|---|---|---|---|---|---|---|
| 1 | Rogers & d'Arcangeli 2004, JIPA Illustration of Italian (full PDF) | https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0025100304001628 (via https://doi.org/10.1017/S0025100304001628) | fetched 2026-12-09 | 23 consonant symbols, 15 geminating phonemes, intrinsic geminates, 7 vowels, e/E o/O only stressed, no phonemic length, stress phonemic, word-initial /dz/, raddoppiamento absent in North, vowel reduction in speaker | 0 (already [V]) | 0 |
| 2 | FrequencyWords README (licence) | https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md | fetched 2026-12-09 | "MIT License for code. CC-by-sa-4.0 for content."; 2018 lists from OpenSubtitles2018 | 0 (already [V]) | 0 |
| 3 | CC BY-SA 4.0 legal code | https://creativecommons.org/licenses/by-sa/4.0/legalcode.en | fetched 2026-12-09 | 3(b) ShareAlike conditions; no stated commercial-use restriction | 0 (already [V]) | 0 |
| 4 | CC BY-SA 2.0 legal code | https://creativecommons.org/licenses/by-sa/2.0/legalcode | fetched 2026-12-09 | §4(b): later version with the same License Elements | 0 (already [V]) | 0 |
| 5 | Morph-it! page | https://docs.sslmit.unibo.it/doku.php?id=resources:morph-it | fetched 2026-12-09 | CC BY-SA 2.0 plus a GNU licence (heading LGPL, body text GPL v2); page states version 0.4.7, 504,906 entries, 34,968 lemmas (file pins archive 0.4.8, counts stay as in the archive README) | 0 | 0 |
| 6 | De Mauro, NVdB, Internazionale | https://www.internazionale.it/opinione/tullio-de-mauro/2016/12/23/il-nuovo-vocabolario-di-base-della-lingua-italiana | fetched 2026-12-09 | about 2,000 / 3,000 / 2,500 layers; no reuse licence ("Tutti i diritti riservati") | 0 (already [V]) | 0 |
| 7 | Treccani EI, Alfabeto | https://www.treccani.it/enciclopedia/alfabeto_(Enciclopedia-dell'Italiano)/ | fetched 2026-12-09 | c/g by context, gl+i, gn, q+u, cq, diacritic i | 3 (`phonology/it.md`, sound-and-spelling table: c,g + a,o,u; c,g + e,i; cq) | 0 |
| 8 | Treccani EI, Intonazione | https://www.treccani.it/enciclopedia/intonazione_(Enciclopedia-dell'Italiano)/ | fetched 2026-12-09 | intonation distinguishes yes/no question from assertion | 1 (`phonology/it.md`, melody marks yes/no questions; the word-order half stays [I]) | 0 |
| 9 | Treccani EI, Pronuncia | https://www.treccani.it/enciclopedia/pronuncia_(Enciclopedia-dell'Italiano)/ | fetched 2026-12-09 | loan graphemes, gn, acronyms, geminate length, Northern absence of length | 0 (already [V]) | 0 |
| 10 | Treccani EI, Raddoppiamento sintattico | https://www.treccani.it/enciclopedia/raddoppiamento-sintattico_(Enciclopedia-dell'Italiano)/ | fetched 2026-12-09 | two types, North absent, South without accent constraint, Rome vs Florence triggers | 0 (already [V]) | 0 |
| 11 | Bertinetto & Loporcaro 2005, JIPA | https://doi.org/10.1017/S0025100305002148 | unreachable: DOI redirects (302) to the publisher, full text not fetched in this pass; existing [V B&L 2005] tags left unchanged | 0 | 0 | 0 |
| 12 | RAI Dizionario d'ortografia e di pronunzia | http://www.dizionario.rai.it/ | unreachable: HTTP 403 | 0 | 0 | 0 |
| 13 | Profilo della lingua italiana (Spinelli & Parizzi 2010), Sillabo, CELI/CILS/PLIDA, Serianni, Salvi & Vanelli, Maiden & Robustelli, Canepari | no URL (commercial books or exam specifications, not fetchable) | unreachable: no online text; all "PLI An" and chapter tags stay [I] | 0 | 0 | 0 |

(Sources 11 to 13 are the three unreachable ones counted in the gate block; source 13 groups several works.)

### Corrections and downgrades

| # | file | concept or section | before | after | source |
|---|---|---|---|---|---|

No claim was contradicted by a fetched source.

## Q2 spot-check (Fable 5.1, 2026-12-09)

**Q2: 4 sampled, 0 errors, upgrades stand.** Claims upgraded by the evidence pass were listed by diff of the four content files between `9c2a7075` and the branch head (4 new `[V]`/`[V-att]` tags, duplicates on one line counted separately); sample = `random.Random("Q2-it-2026-12-09").sample`, at least 10 % and at least 5. Each cited source was re-fetched by the checker itself with curl (WebFetch was not available in the session); PDFs were read with pdftotext or rendered to images; Wikipedia pages as raw wikitext. Error = the fetched text does not state the tagged claim or the cited section. Gate: at most 5 % errors.

| # | file:line | tag (short) | result | what the source says |
|---|---|---|---|---|
| 0 | `phonology/it.md:142` | [V Treccani EI *Alfabeto*, https://www.treccani.it/enciclope… | hold | Treccani EI Alfabeto: /k/ cane, /g/ gusto |
| 1 | `phonology/it.md:143` | [V Treccani EI *Alfabeto*, https://www.treccani.it/enciclope… | hold | Treccani EI Alfabeto: /ʧ/ cesta, /ʤ/ angelo |
| 2 | `phonology/it.md:153` | [V Treccani EI *Alfabeto*, https://www.treccani.it/enciclope… | hold | Treccani EI Alfabeto: q 'raddoppiato con c: acqua' |
| 3 | `phonology/it.md:223` | [V Treccani EI *Intonazione*, https://www.treccani.it/encicl… | hold | Treccani EI Intonazione: assertion vs question distinctive; rising AT in central and northern varieties |
