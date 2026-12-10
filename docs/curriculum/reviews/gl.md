# Galician (gl): reviews and disagreement log

```gate
language: gl
reviewer_a: reviewA:gl workflow agent 2026-12-09
reviewer_b: reviewB:gl workflow agent 2026-12-09
independent: yes
findings_a: 19
findings_b: 26
applied: 44
rejected: 0
owner: 1
open: 0
evidence_pass: 2026-12-09
evidence_sources_fetched: 10
evidence_sources_unreachable: 0
evidence_tags_upgraded: 42
evidence_claims_corrected: 1
q2_check: 5 sampled, 0 errors, upgrades stand
```

Two independent AI reviewers read the four Galician files: `docs/curriculum/gl.md`,
`notes/gl.md`, `phonology/gl.md` and `frequency/gl.md`. A third pass resolved their findings: the
resolver, a workflow agent, on 9 December 2026, following `docs/languages/STANDARD.md` §2.6.
- Reviewer A read for linguistic accuracy.
- Reviewer B read for pedagogy and completeness.
- Neither saw the other's findings.

This is AI-only work: no native speaker or Galician linguist has checked any of it. Concept ids
are unchanged and none was removed or added. Three concepts were re-levelled and two were
re-categorised; `validate.py` passes.

**What the resolver checked today (2026-12-09).**
- **RAG/ILG *Normas*, 2005 extract**
  (https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101) [V], read in
  text extraction. Confirmed:
  - ch. 5 "A diérese": ü only in güe, güi; ï in caïamos, traïamos, constituïamos;
  - §15.2: the respect possessive mi "acompaña a madre, padre, ocasionalmente a tío … (amo,
    señor)";
  - §9.15 and §12.1: folgazán / folgazana, mentirán / mentirana;
  - §9.16: león / leoa, patrón / patroa, against lambón / lambona and abusón / abusona;
  - §10.6: "desde América", "este amigo";
  - §14.1.1 (b) and (c): nó-los dous, ámbalas, tódolos, tralos, mailo;
  - §14.1.2.2: ca o / có, ca a / cá;
  - §15.1.1: del, dela, deles, delas;
  - §9.1: Galiza "unha forma lexitimamente galega";
  - §9.7: -ble or -bel, plural -bles or -beis;
  - §9.20: -aría (enxeñaría, panadaría, libraría);
  - §16.2: the ordinals;
  - §17.2.5.2: advertir, servir and fuxir, with sentir, seguir and subir in the lists;
  - §17.3.16 poñer and §17.3.27 ver;
  - the diacritic table: mas (me + as), mais (conx.).
- **The same *Normas*, 23rd edition, 2012**
  (https://publicacions.academia.gal/index.php/rag/catalog/download/252/248/152?inline=1) [V]:
  - ch. 5: the same diaeresis rule, including the -uír forms;
  - §1.6: word-final n is velar before a vowel, and alveolar before o, a, os, as after a verb
    and after quen, alguén, ninguén, ben, non, tamén, sen, nin;
  - the §1 digraph table: gu "[g] (ou …)" and ll "[ʎ] (ou …)". The alternative symbols are
    font-encoded in the extraction, so the reviewer's reading of them as [ħ] and [ʝ] is kept.
- **DOG, Orde do 16 de xullo de 2007**
  (https://www.xunta.gal/dog/Publicados/2007/20070730/Anuncio2AF8E_gl.html) [V], art. 2. Celga 1
  "Correspóndese co nivel A2" and Celga 5 "Correspóndese co nivel C2 do MCERL e 5 de ALTE";
  Celga 2, 3 and 4 correspond to B1, B2 and C1.
- **Common Voice API** (https://commonvoice.mozilla.org/api/v1/stats/languages) [V]: `gl`
  validatedHours 335, speakersCount 6,904, lastFetched 2026-12-09.
- **FrequencyWords `gl_full.txt`**, re-downloaded; the sha256 matches the gate (9626900d…)
  [V computed]. Ranks:
  - contractions: del 435, deles 498, dela 668, nel 1,170, nela 1,524, có 6,146, cá 6,033, nolo
    4,955;
  - contact forms: bueno 1,200 (132 hits), pues 47,013 (1 hit);
  - verbs: ver 94, vexo 339, ves 363, dou 1,328, pon 692, poñer 779, vale 214;
  - the conjunction: mas 12,980, mais 74.

**Not re-read by the resolver.** Regueira 1996 (JIPA) is tagged [V] on the word of the phonology
author and reviewer A, who both read it today. The CorpusNÓS card is taken from reviewer A and
the frequency author.

**Counts.**
- 45 findings: 19 from A, 26 from B.
- 44 applied, 0 rejected, 1 sent to the owner (B21).
- Disagreement log: 7 rows, 2 of them with status `owner` (rows 5 and 7). No row is open.

---

## Reviewer A (linguistic accuracy)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | phonology | Sound and spelling, Diaeresis | major | False [V]. The rule is in ch. 5, not §2.5. Galician writes ü only in güe, güi (never qü), and ï in the 1st and 2nd plural imperfect of -aer, -oer, -aír, -oír and -uír verbs, which the file left out. | applied. Bullet rewritten with an S2 ch. 5 [V] citation (resolver checked both PDFs). The ï spelling pitfall was added to notes `imperfect`. |
| A2 | notes | possessives-with-article | major | Misreported [V]. The Normas give the respect possessive mi with madre and padre (also tío, amo, señor), not with nai and pai. | applied. Quoted as in §15.2 [V] and marked recognition only (resolver checked the text). |
| A3 | map, notes | adjective-agreement | major | The -ón rule was reversed. Non-suffixal -ón takes -oa (león, leoa) and only augmentative or pejorative -ón takes -ona. Pejorative -án takes -ana (folgazana, lacazana), so the pitfall "*-ana" would fail correct answers. | applied. Map table and concepts block rewritten, with the source upgraded to Normas §9.14–§9.16, §12.1 [V]. Notes Form rewritten; the pitfall is now limited to non-pejorative words and the grader accepts pejorative -ana. |
| A4 | notes, phonology | vowel-opening-in-forms; food-drink-vocab | minor | The nominal vowel-opening pairs (porco/porcos, ovo/ovos, novo/nova) are unsourced and inconsistent across files, and look like a European Portuguese pattern. | applied. Nominal pairs removed from the notes and phonology entries, and the untagged ovo pitfall removed from food-drink-vocab. Only the verified -er verb alternation is kept. The two files now agree. |
| A5 | notes | linking-and-contractions-in-speech | minor | The [V] example misquotes Normas §10.6: "de América" is given for "desde América". | applied. The note now quotes the Normas forms, desde América and este amigo. |
| A6 | map | Header CELGA; §1 table; §6 item 4 | minor | Celga 1 = A2 and Celga 5 = C2 are stated outright in the 2007 DOG order. | applied. Tagged [V 2026-12-09, DOG order art. 2] in the header and the §1 table. Judgement call 4 closed. The resolver read the order. |
| A7 | notes | letters-and-diacritics-history; word-building | minor | -bel (§9.7), -aría (§9.20) and Galiza are in the Normas already read, yet tagged "[I, to verify]". "-aría for shop names" is too narrow. | applied. Each now cites Normas §9.1, §9.7, §9.20 with [V], and -aría is broadened to the -ería suffix generally (enxeñaría, panadaría). |
| A8 | map, notes | nh-velar-nasal | minor | "final n is often velar" understates Normas §1.6 and leaves out the alveolar exception. | applied. Map description (table and block) and notes Form state the §1.6 rule and exception, tagged [V]. |
| A9 | notes | definite-articles | minor | The lo/la writing contexts are incomplete: §14.1.1 (b) nó-los dous and (c) tódolos, ámbalas, tralos, e mailo are missing. | applied. Both added to Form as recognition items with §14.1.1 [V]. |
| A10 | notes | article-contractions; comparatives-superlatives | minor | The contraction of comparative ca with the article (có, cá) is missing. | applied. Added to comparatives-superlatives with §14.1.2.2 [V], and cross-referenced from article-contractions. |
| A11 | frequency | Build step 3 | minor | The split list leaves out del, dela, deles, nel, nela, có, cá, and nolo, volo, llelo. The mas exclusion was wrongly explained as "also a conjunction". | applied. These forms are added to the split list with ranks [V computed, re-run by the resolver]. The mas reason is reworded: it is ambiguous with non-standard subtitle "mas", and the standard conjunction is mais [V, Normas diacritic table]. |
| A12 | frequency | Sources CorpusNÓS; Licence obligations | minor | "Only TED2020 is NC" is an inference. The translation genre mixes parallel sources whose licences are unlisted, and OSCAR's CC0 covers the packaging only. | applied. The whole "Translation corpora" genre is excluded until its component licences are read. OSCAR's CC0 is tagged [I] and treated as packaging-only. Only TED2020's NC-ND status is stated as [V]. |
| A13 | notes | managing-online-friction, checking-understanding, professional-writing-register, complaints-and-problems, building-consensus | minor | Full target-language clauses appear without a cited source. | applied. Cut to head words and labels: intención, razón (ter razón), repetir, querer dicir, entender, disposición, queixarse de, acordo (estar de acordo). |
| A14 | notes | question-words, Pitfalls | minor | The accent pitfall is wrong for Portuguese. | applied. The accent pitfall is now limited to Spanish. For pt-BR the note says quê/porquê against Galician que, por que (§2.7.4 [V]). |
| A15 | notes | clefts-and-dislocation, Pitfalls | minor | The "é aquí que" pattern is French-modelled, not Spanish. | applied. The error is now assigned to French speakers (c'est ici que). Spanish speakers mostly transfer the matching frame [I]. |
| A16 | notes | false-friends | minor | largo is a true cognate for French speakers (large = wide). | applied. Moved to a positive-transfer note for fr. No new fr pair was invented. |
| A17 | map | §3 Common Voice; §7 tags | minor | Common Voice now shows 335 hours, and §7 under-tags the primary PDFs read today. | applied. Changed to "about 335 validated hours (API, 9 Dec 2026)". §7 now tags Regueira 1996 and both Normas PDFs (with URLs) as [V 2026-12-09], and the header tags were upgraded to match. |
| A18 | phonology | Varieties /ʎ/ row; consonant table | minor | The S2 digraph table itself gives ll [ʎ] (or [ʝ]) and gu [g] (or [ħ]); this was not reported. | applied. Added to the /ʎ/ and /ɡ/ rows and to Varieties. [ʎ], [ʝ] and [ɟ] are all accepted in Graded. |
| A19 | notes | theta-and-seseo; gheada-awareness | minor | The areas are [I], and "central" for the gheada is unsupported. | applied. Both now cite S1 pp. 119–120 through the phonology file [V-doc]. The gheada area reads "chiefly the western half", matching phonology §Varieties. |

## Reviewer B (pedagogy and completeness)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| B1 | map | Recognition-only descriptions | major | Seven concepts that the notes call recognition only lack the "recognition only" ending, yet they count among the 183 level-up concepts. | applied. The seven descriptions (table and block) now end "recognition only", as do older-spellings and letters-and-diacritics-history after B22. The level-up count is 176. A header list was added, and the FE-21 decision was added to §6 as item 10 (log 5, owner). |
| B2 | map, notes | proclisis at A1 (likes-and-dislikes, introducing-yourself) | major | A1 needs the pronoun before the verb (non me gusta, asking a name), but proclisis-triggers is A2. | applied (option 1). negation-non is now a prerequisite of likes-and-dislikes. The negation-non and question-words notes teach the pronoun-before-verb chunk at A1, the map A1 placement note says so, and proclisis-triggers stays A2 (log 4). |
| B3 | map | spanish-galician-doublets, false-friends, confusable-verb-pairs | major | Contrast work for Spanish speakers comes too late (B1) for A1–A2 words. | applied. All three re-levelled to A2 with ids unchanged and can-do ids moved to the a2 equivalents. Bullets, summary table, frequency band rows and placement note updated; validate.py OK (log 2). |
| B4 | map | §1 Celga cells; §6 item 4 | minor | The DOG order states Celga 1 = A2 and Celga 5 = C2. | applied, together with A6. |
| B5 | notes, map | direct-object-pronouns; §5 es | major | There is no concept or pitfall for the Spanish personal a. | applied. A Spanish-speaker pitfall was added to direct-object-pronouns: the bare object is accepted [I, to verify in Álvarez and Xove before grading]. A line was added to map §5 es. |
| B6 | notes | present-regular | major | The -ir stem alternations of Normas §17.2.5.2 are missing. | applied. The alternations are in Form with §17.2.5.2 [V], checked by the resolver (advirto, sirvo, fuxo/foxe, subir in the list). The pitfall *sube and *siento [I] and an -ir fill-blank were added. |
| B7 | map, notes | irregular-present-frequent | minor | ver and poñer are missing from the A1 irregular verbs despite high ranks. | applied. ver and poñer (pór) were added to the map description and the notes Form, with §17.3.16 and §17.3.27 [V] and ranks [V computed]. The *veo and *pongo pitfalls were added. |
| B8 | notes, map | participle forms | minor | No note teaches participle formation. | applied. Added to the past-without-perfect note (A2): regular -ado and -ido, agreement, and the irregular list [I, to check before grading]. A Spanish pitfall and a transform item were added, and past-without-perfect and passive-and-impersonal-se joined the g-nonfinite-advanced coverage row. |
| B9 | notes, map | relaying-detailed-arguments; coverage g-reported-speech-full | minor | The coverage row claims reporting verbs the notes lacked. | applied. Reporting verbs and the backshift to the simple pluperfect were added to relaying-detailed-arguments, which is now listed in the g-reported-speech-full row. |
| B10 | map, notes | Header policy 4; future-simple; pluperfect-simple | minor | "Recognition-first" contradicts production targets in the notes. | applied. Policy 4 reworded: recognition items first, production only in written tasks, never required in speech. Both notes' Teach and prove now say the same. |
| B11 | notes, map | solidarity-pronoun | minor | "Production from C1" is promised, but no C1 note carries it. | applied (option 2). Marked recognition only in the map and notes, and "production from C1" removed. |
| B12 | frequency | Lessons and feed band table | major | The band table is shifted against vocabulary-frequency-plan §3.7 and has no level-to-band ceiling. | applied. A level-to-band table was added (A1 1–2, A2 3, B1 4, B2 5, C1 6, C2 7) with the feed ceiling. The concept rows were re-keyed (topic words one band up), and C1 now uses band 6 from the primary. |
| B13 | frequency | Build step 8; contact-forms-in-speech | major | Normative subtitles cannot rank contact forms. | applied. The contact-form listening list is now hand-pinned (step 9), with the limitation in Build step 8 and §Checks; ranks of bueno and pues are [V computed]. vale is left off because it is also a form of valer. |
| B14 | notes | vocabulary "top N" claims | minor | Untagged "top N" claims contradict the frequency plan. | applied. Every vocabulary Form now names its band from frequency/gl.md [V-doc], and the uncomputed "About N words" counts were dropped (31 entries). |
| B15 | map | §3 | minor | Map §3 is out of date against frequency/gl.md. | applied. §3 now summarises the primary, companion and later sources, points to frequency/gl.md as the build reference, keeps the D5 targets and folds in A17 (log 6). |
| B16 | map | §4 scoring | minor | §4 contradicts the phonology and notes files on th and open/closed vowels. | applied. The th sound and open/closed vowels are now feedback only. The scoreable items are x against j, the velar nasal and stress. |
| B17 | notes | A2–B1 hi and fr pitfalls | major | Hindi and French pitfalls are rare. | applied. Hindi and French pitfalls [I] were added to the seven entries named (direct-object-pronouns, proclisis-triggers, indirect-object-pronouns, reflexive-verbs, relative-que-onde, imperfect, if-clauses). The notes header now says explicitly that no specific transfer issue [I] is known where none is named (log 3). |
| B18 | notes | 22 entries with no [I] in Pitfalls or Sources | minor | Learner-error claims rest only on a Normas [V] source. | applied. "learner errors by native language [I]" was appended to Sources in all 22 entries. |
| B19 | notes | B2–C2 phrasing Teach and prove (9 entries) | major | The mastery criteria are not observable. | applied. Each of the nine now states an observable use: a Form marker, the required address form, one named LLM-rubric criterion, and a choose-the-move item. |
| B20 | notes | B2–C2 pragmatic pitfalls | minor | Pitfalls are only Spanish word swaps. | applied. One pragmatic pitfall [I], keyed to at least two non-Spanish groups, was added to each of the six entries named. |
| B21 | notes | idioms, proverbs-and-references, idiomatic-fluency | minor | These concepts cannot be authored before the clip pool exists, and no interim source is named. | owner. Interim candidates [I] (RAG dictionary phraseology, Galician Wiktionary, Wikiquote) and minimum seeds (30 idioms at B1, 30 proverbs at C1) were written into the notes. The choice depends on a licence the owner must accept, so it is map §6 item 11 (log 5). |
| B22 | map, phonology | older-spellings, letters-and-diacritics-history | minor | Reading concepts are filed under pronunciation. | applied. Both re-categorised to register with ids unchanged, and both marked recognition only. Phonology pronunciation_concepts is now 17: the two entries were removed and their facts kept in §Sound and spelling. Summary table, bullets and notes updated. |
| B23 | map, notes | Prerequisites | minor | Several prerequisites are wrong or missing. | applied. haber-de-future now needs irregular-present-frequent and hai-existential; indirect-speech adds conditional and preterite-vs-imperfect; introducing-yourself adds ter-expressions. The imperative and polite-requests notes say the vostede and conditional forms are taught as chunks first. |
| B24 | notes | numbers-time | minor | No ordinals. | applied. Ordinals 1st–10th with agreement were added from Normas §16.2 [V, checked by the resolver], with a date or floor item. |
| B25 | notes | clitic-placement-advanced | minor | Constructed multi-word strings without a source. | applied. Replaced with labels: pronoun on the infinitive or on the auxiliary; proclisis with an inflected infinitive after para. |
| B26 | notes | portuguese-continuum vs describing-people | minor | The two notes contradict each other on rapariga. | applied. rapaza/rapariga is dropped from the "words that differ" list. rapariga is stated as neutral in Galician and Portugal and vulgar in Brazil [I], consistent with describing-people and the new map §5 pt-BR line. |

## Disagreement log

| # | topic | reviewer A | reviewer B | resolution | reason | status |
|---|---|---|---|---|---|---|
| 1 | Honesty of [V] tags (respect possessive mi, §15.2) | Three [V] tags are false, including mi "with nai, pai", which the Normas give with madre, padre. | "I found no false [V] tag"; B spot-checked "§15.2 respect possessive mi" and judged it sound. | A's findings applied (A1, A2, A5). | The resolver read §15.2 today: "un posesivo de respecto, mi, que acompaña a madre, padre, ocasionalmente a tío e aínda a outros substantivos de tratamento (amo, señor)". B checked that the possessive existed, not which nouns it takes. | resolved |
| 2 | Level placement of the contrast vocabulary | "Concept levels look sound against the Celga mapping." | Re-level spanish-galician-doublets, false-friends and confusable-verb-pairs from B1 to A2. | Re-levelled to A2, ids unchanged (B3). | A's remark was a general check against Celga; B gave specific evidence: the word lists are A1–A2 vocabulary, and the A1 common-verbs note already uses coñecer, levar and traer. No prerequisite breaks, and validate.py passes. | resolved |
| 3 | Scope of the hi and fr pitfall additions (B17) | — | One hi and one fr pitfall, or an explicit "no specific transfer issue [I]", in every A2–B1 grammar entry. | Pitfalls added to the seven named entries, plus a header statement covering every other entry. | The suggested fix allowed the explicit "no issue" statement. A single header statement says the same for every entry without inventing transfer claims. | resolved |
| 4 | Pronoun before the verb at A1 (B2) | — | Teach chunks at A1, or re-level proclisis-triggers to A1. | Chunks at A1 in negation-non and question-words; negation-non is now a prerequisite of likes-and-dislikes; proclisis-triggers stays A2. | This keeps the A2 trigger list intact and fixes the A1 sequencing with the smallest map change. | resolved |
| 5 | Owner decisions raised by the review (B1, B21) | — | FE-21 exemption for recognition-only concepts; an interim citable source for idioms and proverbs. | Nine concepts are marked "recognition only" and excluded from the 176 level-up count until FE-21. Idiom and proverb items wait for an owner-chosen source whose licence has been read. | Both need an owner decision: FE-21 is the owner's exemption, and the source needs a licence acceptance. They are map §6 items 10 and 11. | owner |
| 6 | Map §3 frequency sources (A17 vs B15) | Correct the Common Voice figure (about 335 hours) and the §7 tags. | Replace the §3 table and ranking rule with a summary pointing to frequency/gl.md. | Both applied together: the new §3 summary carries the 335-hour figure [V API], and §7 is re-tagged. | The two findings overlap and are consistent with each other. | resolved |
| 7 | Interim idiom source licence (B21, detail of row 5) | — | Name an interim licensed source. | Candidates named [I]; no source adopted. | No candidate's licence was read today, so adopting one would be a false licence claim. | owner |
| 8 | Whether -ra forms can be subjunctive (evidence pass, pluperfect-simple and imperfect-subjunctive) | — | — | Notes and map corrected: -se is the norm's subjunctive preterite and -ra the indicative antepretérito, but the Normas §17.1 also let -ra serve as a subjunctive preterite in a few constructions and advise keeping the two apart. | The earlier text said only -se exists as a subjunctive; the 23rd edition (read 2026-12-09) says otherwise. The pitfall for Spanish speakers stays valid in the usual case. | resolved |

## Evidence pass (sources fetched)

Run 2026-12-09 by an evidence-pass agent. AI only; no native speaker. Every upgrade below rests on a passage read in the fetched text.

| # | source | URL | result | claims checked | upgraded | corrected |
|---|---|---|---|---|---|---|
| 1 | RAG/ILG Normas, 23rd ed. (2012) | https://publicacions.academia.gal/index.php/rag/catalog/download/252/248/152?inline=1 | fetched 2026-12-09 (PDF, text extracted) | 40 (paradigms §17.1, pronouns §15, articles §14, plural §11, numerals §16, comparatives §13, prepositions §19, negation §18.6, accents §2) | 41 | 1 |
| 2 | Regueira (1996), JIPA Illustration of Galician | https://www.cambridge.org/core/services/aop-cambridge-core/content/view/12F7CB857C4D8CD3B8634FBD250580CF/S0025100300006162a.pdf/galician.pdf | fetched 2026-12-09 | 3 (seven stressed vowels with example words, seseo, gheada) | 1 | 0 |
| 3 | DOG order of 16 July 2007 (Celga) | https://www.xunta.gal/dog/Publicados/2007/20070730/Anuncio2AF8E_gl.html | fetched 2026-12-09 | 5 (art. 2: Celga 1 to 5 = A2 to C2) | 0 (already [V]) | 0 |
| 4 | gl.wikipedia, Infinitivo conxugado | https://gl.wikipedia.org/wiki/Infinitivo_conxugado | fetched 2026-12-09 (wikitext) | 2 (endings, preposition use) | 0 (already [V]) | 0 |
| 5 | gl.wikipedia, Futuro de subxuntivo | https://gl.wikipedia.org/wiki/Futuro_de_subxuntivo | fetched 2026-12-09 (wikitext) | 1 | 0 | 0 |
| 6 | FrequencyWords README | https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md | fetched 2026-12-09 | 1 (MIT for code, CC-by-sa-4.0 for content) | 0 (already [V]) | 0 |
| 7 | Linguakit LICENSE | https://raw.githubusercontent.com/citiususc/Linguakit/master/LICENSE | fetched 2026-12-09 | 1 (GNU GPL version 3) | 0 (already [V]) | 0 |
| 8 | Common Voice language stats | https://commonvoice.mozilla.org/api/v1/stats/languages | fetched 2026-12-09 | 2 (gl: 335 validated hours, 6,904 speakers) | 0 (already [V]) | 0 |
| 9 | RAG/ILG Normas, 2005 extract (normative part only) | https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101 | fetched 2026-12-09; it is only the normative part and lacks the explanatory passage on -ra forms found in the 23rd edition | 1 | 0 | 0 |
| 10 | Cadernos de Lingua summary of the 2003 changes | https://publicacionsperiodicas.academia.gal/index.php/Cadernos/article/download/74/73 | fetched 2026-12-09; not used for any claim | 0 | 0 | 0 |

Not fetched: the CORILGA, CORGA, Leipzig and Proxecto Nós pages (not part of this pass's budget; their tags stay as they were), and the Hugging Face dataset cards.

### Corrections and downgrades

| # | file | concept or section | before | after | source |
|---|---|---|---|---|---|
| 1 | notes/gl.md | `imperfect-subjunctive` form line | "Only the -se form exists; the -ra form is the indicative pluperfect" | -se is the norm's subjunctive preterite; -ra is the indicative pluperfect but may also serve as a subjunctive preterite in a few constructions, and the norm advises keeping the two apart | Normas 23rd ed. §17.1 (the "Andase, andara" paragraph) |
| 2 | notes/gl.md | `imperfect-subjunctive` pitfalls | -ra "in Galician means had had" | normally the pluperfect, with the norm tolerating -ra as a subjunctive in a few constructions | same |
| 3 | gl.md | `pluperfect-simple` (concept table, machine block, §5 note) | "not a subjunctive, unlike Spanish" / "is an indicative pluperfect" | indicative antepretérito in the norm, with the same -ra caveat | same |

No downgrade of an existing [V] tag was needed.

### Upgrades in brief

- Map (`gl.md`): 34 concept rows had "RAG/ILG Normas [I]" in the source column; each now names the Normas section it was checked against and is tagged [V]. The scope is narrowed where the Normas cover only forms (for example `negation-non`: the forms non, nin, tampouco; the pronoun-pull is not claimed).
- Notes (`notes/gl.md`): 8 source lines upgraded (verb moods §17.1, plural §11, relatives §15.5, clitic allomorphs §15.1.2, diacritic accents §2.7.1 twice, future subjunctive §17.1, the JIPA vowel chart).
- Left [I] on purpose: learner-error claims by native language, spoken frequency, uses and placement rules, the GLG Gramática placements, and anything about vostede beyond the courtesy line.

## Q2 spot-check (Fable 5.1, 2026-12-09)

**Q2: 5 sampled, 0 errors, upgrades stand.** Claims upgraded by the evidence pass were listed by diff of the four content files between `9c2a7075` and the branch head (47 new `[V]`/`[V-att]` tags, duplicates on one line counted separately); sample = `random.Random("Q2-gl-2026-12-09").sample`, at least 10 % and at least 5. Each cited source was re-fetched by the checker itself with curl (WebFetch was not available in the session); PDFs were read with pdftotext or rendered to images; Wikipedia pages as raw wikitext. Error = the fetched text does not state the tagged claim or the cited section. Gate: at most 5 % errors.

| # | file:line | tag (short) | result | what the source says |
|---|---|---|---|---|
| 10 | `gl.md:181` | [V Normas 23rd ed., publicacions.academia.gal, read 2026-12-… | hold | Normas PDF: 15.3.1 paradigma dos demostrativos; 15.3.3 contraccións deste, neste |
| 14 | `gl.md:201` | [V Normas 23rd ed., publicacions.academia.gal, read 2026-12-… | hold | Normas PDF: 1.1 (b/v) to 1.9 (x) |
| 20 | `gl.md:247` | [V Normas 23rd ed., publicacions.academia.gal, read 2026-12-… | hold | Normas PDF 15.1.2: lo after -r/-s, no after a diphthong |
| 22 | `gl.md:251` | [V Normas 23rd ed., publicacions.academia.gal, read 2026-12-… | hold | Normas PDF 17.1: IMPERATIVO anda, andade |
| 30 | `gl.md:318` | [V Normas 23rd ed., publicacions.academia.gal, read 2026-12-… | hold | Normas 2013 PDF (the notes' URL): fixéralo example; 'recoméndase manter ben discriminados os usos dos dous tempos' |
