# Somali (so): reviews and disagreement log

```gate
language: so
reviewer_a: workflow reviewA:so 2026-12-09 (linguistic accuracy)
reviewer_b: workflow reviewB:so 2026-12-09 (learning design, completeness and evidence)
resolver: workflow resolver:so 2026-12-09; migrated to STANDARD.md §2.6 by the session 8 migration agent 2026-12-09
independent: yes
findings_a: 14
findings_b: 10
applied: 23
rejected: 0
owner: 1
open: 0
evidence_pass: 2026-12-09
evidence_sources_fetched: 13
evidence_sources_unreachable: 0
evidence_tags_upgraded: 15
evidence_claims_corrected: 0
q2_check: 5 sampled, 0 errors, upgrades stand
```

**Status.** `docs/languages/STANDARD.md` §2.6. The two reviews and the resolution were run on
9 December 2026 in the interim format (`docs/curriculum/notes/README.md` §4) over the map
(`docs/curriculum/so.md`, 219 concepts) and the interim notes (219 blocks, which then also held
the pronunciation notes and the frequency plan now in `phonology/so.md` and `frequency/so.md`).
This file keeps every original finding with its original wording, severity and concept ids; the
migration on the same day re-laid them into the standard's tables, set each outcome to
`applied`, `rejected (see log)` or `owner`, turned every open item of the interim verdict into an
`owner` row of the disagreement log (each also added to the map's "Judgement calls to verify",
items 13–26), and added "Post-review changes (migration)".

**Who reviewed.** Two independent AI reviewers worked in separate runs without seeing each
other's findings: A on linguistic accuracy, B on learning design, evidence and the
frequency-source licence. The resolver, also AI, checked each finding on its merits. **No native
speaker of Somali and no Somali linguist checked any of this work, and none is promised.**
Saeed (1999, 1993) and Orwin (1995) were cited from memory [I] by both reviewers and by the
resolver; nobody opened a grammar of Somali.

**Verdict carried over.** Interim verdict: **PASS**, no blocker found by either reviewer, all
nine majors (A1–A3, B1–B6) applied. No blocker is outstanding, none ends as `owner`, and no
concept of the map is pending. Outcomes: 23 applied, 0 rejected, 1 owner (B10, the index row
outside session 8's files; its migration half is done by this migration). A12 is `applied` (the
recount and rewording); its uncounted remainder is log row 2.

**What was verified on 9 December 2026** [V unless marked]:
- Reviewer B: the FineWeb-2 card, ODC-By 1.0 and the Common Crawl terms; the FLEURS card and the
  FLoRes README; the `som_Latn` file sizes; the Leipzig API; FrequencyWords (404). B recounted
  both corpora [V computed]: coverage reproduced exactly; the FineWeb-2 token count came out at
  3,233,920 against 3,233,763 claimed.
- Resolver: the FLoRes README ("FLORES-200: CC-BY-SA 4.0"); the FLEURS card's statement that
  FLEURS uses the FLoRes dev and devtest sentences; a recount of the FineWeb-2 `som_Latn` test
  parquet with the regex `[a-z']+` (3,234,144 tokens) [V computed]: the *ayaa* family 54,002 and
  the *baa* family 2,604; *u baahan* 1,139 and *baahan* 1,831; *xaggee* 27 and *xagee* 34; *hal*
  1,770 and *kow* 72; *wada* 3,753 and *kala* 9,032; *ma aha* 444, *miyaa* 99, *kuma* 635,
  *tuma* 10; *waxa* 13,820 and *waxaa* 17,641; a check of `docs/languages/so.md` §2.1–2.2 and
  `ConceptTaxonomy.swift` (the `productive` flag is derived from `recognitionOnlyIds`).
- Migration: the CC BY-SA 4.0 legal code, the FLEURS card, the FLoRes README and the ODC-By 1.0
  page re-read with curl; the FLEURS commit and `so_so` file hashes; Wikipedia "Somali language",
  Phonology [V, secondary] (see Post-review changes).

## Reviewer A (linguistic accuracy)

There is no CEFR-style reference inventory for Somali. Reviewer A judged against Saeed (1999,
1993) and the teaching order of Orwin (1995), all from memory [I], and opened no source.
Reviewer A overall: no blockers; three majors (A1–A3) that would teach something wrong; most of
the core system described correctly (articles, subject case, markers, clitics, prepositions,
tense endings, gender polarity, the alphabet).

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | so.md, notes | `reduced-verb-paradigm`, `question-words-so`, `focus-baa-ayaa`, `focus-baa-ayaa-intro` | major | `reduced-verb-paradigm` is misdescribed. It claims 3f merges with masculine; in fact 3f keeps *t-*, final *-aa* shortens to *-a*, and 2nd-person and plural agreement are neutralised. It is also sequenced at B1, yet A1 *yaa* and A2 subject focus already need it, and no chunk note covers that. | applied: re-described in map and notes (*-aa* → *-a*; 2nd-person *t-* and plural neutralised; 3f keeps *t-*; 1pl keeps *n-*; verify per tense); subject focus takes the reduced verb as *yaa* chunks at A1, produced for frequent persons at A2, full paradigm at B1 |
| A2 | so.md, notes | `imperative-so` | major | The positive plural imperative is given as *-ina*, which is the negative plural. The positive plural is *-a*/*-ya*/*-ada* by verb class. | applied: positive plural *-a*/*-ya*/*-ada* by class; negative *ha* + *-in* (sg) / *-ina* (pl); *kaalay*/*kaalaya*; the *-ina* error added to Pitfalls |
| A3 | so.md, notes | `noun-gender-so`, `pitch-accent-so`, `pitch-in-connected-speech` | major | The pitch notes leave out the pitch–gender rule: high pitch on the penultimate mora for masculine, on the final mora for feminine. They also leave out the mora inventory and phrasal accent loss. "The bare noun rarely shows gender" is misleading for speech. | applied: "written bare noun"; the mora rule, the gender pattern and phrasal shift or loss stated in the map, the notes and the pronunciation notes (verify) |
| A4 | so.md, notes | `glottal-stop-apostrophe`, `pharyngeals-c-x` | minor | "The glottal stop is never word-initial" is true of spelling only. Vowel-initial words begin with an unwritten glottal onset, so the *c* contrast is really *c* against that glottal onset. | applied: never *written* word-initially; unwritten glottal onset; *c* contrasted with that onset |
| A5 | so.md, notes | `yes-no-questions-ma`, `discourse-particles-so` | minor | *miyaa* is not a tag: it is *ma* + focus. The tag-like devices are *ma aha?* and *saw*. | applied: *miyaa* = *ma* + focus; tag-like *ma aha?* (444 bigrams [V computed]) and *saw*/*sow*; `question-intonation` stays out (log row 6) |
| A6 | so.md, notes | `negation-ma-so`, `negative-paradigms-full` | minor | The negative present lists no person forms (*-tid*, *-taan*, *-aan*), and the negative progressive is never named. | applied: *-o, -tid, -o, -to, -no, -taan, -aan*; negative progressive named (chunks at A1, person row in `negative-paradigms-full`), both (verify) |
| A7 | so.md, notes | `connected-speech-so`, `alphabet-and-spelling-aloud` | minor | Lenition of intervocalic *b, d, g* to fricatives is missing. | applied: lenition in `connected-speech-so`, the inventory notes and the en and es hard-contrast rows |
| A8 | so.md, notes | `directional-soo-sii`, `preposition-fusion`, `stacked-prepositions` | minor | The adverbials *wada* and *kala* are missing. The *kala* adverbial is conflated with the fusion *ka* + *la*, and the order of the verbal group is never described. | applied: `directional-soo-sii` covers *wada* and *kala* (id kept); `preposition-fusion` separates *kala* = *ka* + *la*; `stacked-prepositions` states the verbal-group order (verify) |
| A9 | so.md, notes | `question-words-so`, `location-joog-and-yaal` | minor | Question words are incomplete: 'why' and *kuma*/*tuma* are missing, and the standard spelling *xaggee* is not given. | applied: 'why' (*maxaa*/*maxay* … *u*), *kuma*/*tuma*; *xaggee* standard, *xagee* accepted (27 and 34 [V computed]) |
| A10 | so.md, notes | `numbers-with-nouns`, `numbers-time` | minor | The counting 'one' *kow* is not distinguished from attributive *hal*, and the notes do not say that numerals from 2 up are feminine. | applied: *kow* vs *hal* with counts [V computed]; numerals from 2 up feminine; *-ood* (verify) |
| A11 | so.md | `purpose-si-u`, `waxaa-cleft`, `preposition-fusion`, `adjective-after-noun` | minor | Four example cells still hold invented clauses or chunks: *si aan u barto*, *Waxaan rabaa*, *ii sheeg* and *nin dheer*. | applied: cells replaced by labels (noun + adjective; *ii* (*i* + *u*) + imperative; *waxaan* + verb; *si* + clitic + *u* + subordinate verb); notes and the A2 placement note matched |
| A12 | notes | `focus-baa-ayaa` | minor | The *ayaa* vs *baa* count compares free-standing forms only. | applied: recounted with fused forms on both sides, 54,002 vs 2,604 (about 21:1) [V computed], wording reworded with caveats; the uncounted remainder is log row 2 (owner) |
| A13 | notes | `waxaa-cleft`, `indirect-questions-so` | minor | *waxa* and *waxaa* are folded as spelling variants, but *waxa* is also a relative head. | applied: separate keys with a cleft-only equivalence tag (`frequency/so.md`, Build step 2) |
| A14 | so.md, notes | `subject-case-ku-tu`, `introducing-yourself`, `diphthongs-so` | minor | The note says "seven" A1 pronunciation concepts where there are eight. *magacaygu* (subject case) is used at A1, but subject case is taught at A2. | applied: "eight"; *-gu* met as a chunk at A1; the name frame taught as one unanalysed chunk |

## Reviewer B (pedagogy and completeness)

Reviewer B overall: structure, counts and [V] evidence reproduce, and the FineWeb-2 licence
reasoning is right; six majors (B1–B6) to resolve before PASS.

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| B1 | notes §4 (now frequency) | `everyday-vocab` (§4) | major | The notes say "neither carries share-alike". But FLEURS text comes from FLoRes, which is CC BY-SA 4.0. | applied: FLEURS text treated as FLoRes-derived CC BY-SA 4.0; FLEURS counts server-side only (case A); a bundled FLEURS column would be released under BY-SA (`frequency/so.md`, Licence obligations) |
| B2 | notes §4 (now frequency) | `everyday-vocab` | major | §4 makes FineWeb-2 the primary v0 ranking source, which reverses `docs/languages/so.md` §2.1 ("Never the ranking source") without saying so. That would put news words into the A1 lists. | applied: pool transcripts are the ranking source; v0 = FLEURS plus the first 300–500 pool videos; FineWeb-2 lexicon, variants and comparison only; news lemmas excluded from A1–A2; A1–A2 pinned by hand (log row 1) |
| B3 | notes | `hopes-plans-ambitions`, `obligation-waa-in`, `potential-mood-show`, `question-words-so` and others | major | Mastery evidence is mostly generic: 189 of 219 blocks have no mastery wording, and 213 never mention the feed path. | applied: "Evidence on the two paths" in the notes preamble (lesson path recognition and production; feed path recognition only; passive exposure never evidence); countable category defaults; a mastery line in every block (log row 7) |
| B4 | so.md, notes | `islamic-everyday-formulas`, `potential-mood-show`, `pitch-accent-so`, `pitch-in-connected-speech`, `expressive-intonation`, `vowel-harmony-so` | major | The notes and the map disagree on which concepts are recognition-only. `islamic-everyday-formulas` and `potential-mood-show` could never be mastered. `vowel-harmony-so` has no evidence path. | applied: three pronunciation ids added to the recognition-only list; `vowel-harmony-so` gets listen-and-choose; `islamic-everyday-formulas` scored on the salaam reply; `potential-mood-show` productive through *show*; 12 recognition-only ids listed (log row 5) |
| B5 | so.md, notes | `focus-baa-ayaa-intro`, `introducing-yourself`, `question-words-so`, `subject-case-ku-tu`, `reduced-verb-paradigm`, `definite-article-ka-ta` | major | Some A1 concepts need A2 or B1 forms with no chunking. *focus-baa-ayaa-intro* cannot be mastered at A1. *magacaygu* needs subject case. *yaa* questions need the reduced verb. | applied with A1 and A14: A1 mastery for `focus-baa-ayaa-intro` (recognition plus listed chunks); *yaa* + reduced-verb chunks; A1 productive items avoid definite non-focused subjects and subject-focus verbs except as listed chunks (log row 3) |
| B6 | so.md, notes | `potential-mood-show`, map judgement calls 1, 2, 4 | major | Leftover native-review gates in the map, and the notes' TTS line, contradict the AI-only rule. | applied: header evidence line, dialect dh/r line, judgement calls 1, 2 and 4 and the `potential-mood-show` row rewritten as gates AI review, caption attestation and learner reports can meet; TTS voices pass an AI listening check and clips are flagged for learner reports |
| B7 | so.md, notes | `purpose-si-u`, `introducing-yourself`, `hopes-plans-ambitions` | minor | Invented clauses or frames remain: *si aan u barto*, *magacaygu waa …* and *waxaan rabaa in*. | applied: same edits as A11, plus the label chunk in `introducing-yourself` and *rab* + *in* by label in `hopes-plans-ambitions` (log row 4) |
| B8 | notes | `need-and-permission-so`, `question-words-so` | minor | "*u baahan* 1,831" is the count for *baahan* alone (the bigram is 1,139). Readings the map made on 8 Dec are tagged [V] in the notes. | applied: "*baahan* 1,831; *u baahan* 1,139"; the 8 December readings retagged [V-doc: so.md …] |
| B9 | so.md, notes | `standard-spelling-and-word-division-so`, `subject-clitics-so` | minor | Before B1, typed items have no word-division tolerance for fused clitics. | applied: map grading note 2: below B1 split clitics accepted and flagged, never failed; from B1 formal items score word division |
| B10 | notes, README | (none) | minor | The notes follow the superseded interim standard, and the README index still says 206. | owner: the format half is done by this migration (log row 8, resolved); the `docs/curriculum/README.md` index row (55/51/41/31/24/17 = 219) is outside session 8's files (log row 9; map judgement call 21) |

## Disagreement log

Every point where the reviewers or the author disagreed, every finding resolved only in part,
and every item the interim verdict left open. There were no rejections. `owner` rows are also
map "Judgement calls to verify" items 13–26 (the call number is given in each row).

| # | topic | reviewer A | reviewer B | resolution | reason | status |
|---|---|---|---|---|---|---|
| 1 | FLEURS role (B1 vs B2; author: FineWeb-2 primary, FLEURS companion, no share-alike) | not raised | B2: follow the brief, FLEURS plus pool for v0; B1: FLEURS text is BY-SA | FLEURS seeds the v0 order server-side only (case A, nothing to release); the author's FineWeb-2-primary decision reversed | Meets both B1 and B2; the brief is explicit and the news skew is visible in the head list | resolved |
| 2 | *ayaa*/*baa* ratio (A12; author: "overwhelmingly" *ayaa*) | free-form count overstates the lean | not raised | Recount with fused forms, about 21:1; direction stands, strength reworded; cliticised *baa* and speech frequency still uncounted | Needs clip-pool counts; map judgement call 17 (see also call 3) | owner |
| 3 | A1 forms that depend on later concepts (A1, A14, B5) | *yaa*, *magacaygu* need later forms | same issue, found independently | Resolved by chunking, not re-levelling; ids and levels unchanged | Agreement | resolved |
| 4 | Invented text (A11, B7) and attested multi-word fragments | keep attested fragments only if the rule's owner accepts them | accepts attested [V-att] fragments | Every invented cell replaced by labels; attested fragments (*ka soo*, *wuxuu*, *Ha wiiqin*, *ka soo bixi kara*) kept per the map's policy | Whether attested multi-word fragments are allowed is for the `can-do.md` §3 owner; map judgement call 20 | owner |
| 5 | Recognition-only reconciliation (B4) | not raised | add five ids to the list or give each a productive test | Split by type: three pronunciation ids recognition-only; `islamic-everyday-formulas` and `potential-mood-show` productive tests | No extra FE-21 grammar exemption needed | resolved |
| 6 | `question-intonation` (A5 vs map judgement call 6) | the omission partly rests on the *miyaa* mislabel | not raised | Mislabel fixed; omission kept, because *ma*/*ma aha* marking does not depend on it; coverage row `shared:question-intonation \| n/a` | Settled only by counting intonation-only yes/no questions in clip-pool captions and audio; map judgement call 18 | owner |
| 7 | Mastery criteria (B3): bespoke or default | not raised | one concrete criterion per block | Category defaults on 183 blocks, hand-written criteria where blocks were edited | Defaults are countable; per-block refinement is content-authoring work (interim open item 9); map judgement call 22 | owner |
| 8 | Format migration (B10, first half) | not raised | queue the move to STANDARD.md | Done on 9 December 2026 by this migration (five files per §2) | No content dropped; see Post-review changes | resolved |
| 9 | `docs/curriculum/README.md` index row (B10, second half; interim open item 8) | not raised | still 206 | Should read 55/51/41/31/24/17 = 219 | Outside session 8's files; map judgement call 21 | owner |
| 10 | [I] forms added during resolution, and the forms of the 13 author-added concepts (interim open item 1; notes question 1) | — | — | Need caption attestation or a grammar read at the source before content is written on them: reduced paradigm per tense, plural imperative classes, pitch–gender rule and *-e*/*-o* tendencies, negative person forms, *-ood*, *kuma*/*tuma*, 'why' with *u*, *xaggee*, verbal-group order, *wada*/*kala* glosses | No source was opened for them; map judgement call 14 | owner |
| 11 | Legal (interim open item 2; notes question 9) | — | B1 raised the BY-SA question | FLEURS text treated as BY-SA (server-side only); Common Crawl's counsel advice and the sufficiency of the ODC-By notice go to the lawyer list | Map judgement call 15 | owner |
| 12 | Ranking source not yet available (interim open item 3) | — | B2 | A1–A2 hand-pinned until pool transcripts exist; FineWeb-2 lemma yield to be computed once the analyser exists | Map judgement call 16 | owner |
| 13 | Code follow-up (interim open item 6; notes question 8) | — | B4 | `recognitionOnlyIds` must carry the 12 ids when Somali is coded; FE-21 owes the exemption for `alliteration-and-verse-forms` and `maay-and-benaadir-recognition` | Not in session 8's files; map judgement call 19 | owner |
| 14 | Leipzig Somali corpus (interim open item 10; notes question 10) | — | B (API checked) | Try the download page by ordinary means as a CC BY cross-check; never bypass the bot check | Map judgement call 23 | owner |
| 15 | Pitch mark on cards (notes question 5) | — | — | Acute on the high-pitched vowel on cards only, or audio only | Pitch descriptions vary; each mark would need a reviewed source; map judgement call 24 | owner |
| 16 | Osmanya and Wadaad's writing (notes question 7) | — | — | Culture notes only (map decision), unless the owner wants a C2 recognition concept | Map judgement call 25 | owner |
| 17 | Frequency primary in the gate (migration) | — | — | FLEURS `so_so` (text CC BY-SA 4.0) named as the gate's primary; okiri-own pool transcripts replace it at about 1.5–2M words | The reviewed plan's ranking source does not exist yet and has no licence text to read; FLEURS is what orders the v0 list; map judgement call 26 | owner |
| 18 | Relative clauses after the domain's latest level (migration, coverage `g-relative-basic`) | — | — | `late:` with the map's B1 placement reason | The domain default is A2; the map's B1 placement (news and radio) was reviewed by both without objection; map judgement call 13 | owner |

## Resolution detail (kept from the interim record)

**Counts in the interim record:** 24 findings: 22 accepted, 2 partly (A12, B10), 0 rejected.
In this file A12 is `applied` with its remainder in log row 2, and B10 is `owner` (log rows 8
and 9). After resolution the map still had 219 concepts, nothing added, renamed, deleted or
re-levelled; 21 concepts were re-described in both the table row and the implementation list;
the notes had 219 blocks, each with a Mastery line; `validate.py` OK with counts
55/51/41/31/24/17.

**Why, per finding (resolver):** A1 matches the resolver's knowledge of Saeed's reduced paradigm
[I], the author's "3f merges" claim was wrong, and re-levelling was not needed once the chunks
were stated. A2: *-ina* belongs to the negative only [I]. A3: correct as a generalisation [I]
and gives the card a teachable rule. A4: the rule describes spelling, not sound. A5: correct
[I]; *ma aha* is frequent in text. A6: prevents the error the reviewer predicted for 'you don't
bring'. A7: correct [I]; matters for listening and ASR error analysis. A8: a real gap; *kala* is
a top-40 form. A9: both spellings occur; the standard choice rests on the dictionary form [I].
A10: correct [I]. A11 and B7: `can-do.md` §3, labels only. A12: the recount confirms that
written text leans strongly to *ayaa*; only "overwhelmingly" was overstated. A13: *waxa* is also
*wax* + *-a*. A14: internal consistency. B1: verified, FLORES-200 is CC BY-SA 4.0 and FLEURS
reads FLoRes sentences [V]. B2: the brief is explicit and the news skew is visible. B3:
countable and consistent. B4: each concept now has an evidence path that can be met. B5: same
root cause as A1 and A14. B6: the AI-only rule; a grep found no remaining promise of native
review. B8: verified [V computed]. B9: closes the gap at A1 and A2.

## Post-review changes (migration)

Made on 9 December 2026 by the session 8 migration agent. The reviewers did not see these.
No concept was added, renamed, deleted or re-levelled; the map still has 219 concepts and
passes `validate.py`.

1. **Map:** `## Completeness checklist` with the coverage block added before the implementation
   list (65 domain rows, one per STANDARD §3.3 domain, `shared:question-intonation | n/a`, three `specific` rows covering the
   15 Somali concepts named in no domain row). Two domains carry `late:`: `g-relative-basic`
   (relatives at B1) and `p-intonation` (intonation of focus and emphasis at B2–C1, questions
   marked by *ma*). Judgement calls 13–26 added (the owner rows above). A header revision note
   added.
2. **Notes:** re-laid into the five standard fields. Where an interim block had no text for a
   field, the migration filled it: **Use** from the map row's description in 65 entries
   (vocabulary and pronunciation blocks had no "Meaning and use"), **Form** from the map row in
   32 phrasing and register entries with no "Frame by label", **Pitfalls** with a marked
   category default in 127 entries (47 phrasing, 40 vocabulary, 20 register, 10 pronunciation,
   10 grammar) that had no "Typical errors" and no map contrast note. The map's per-language
   contrast notes were copied into Pitfalls for the ids they name, and the old hard-contrast
   rows into Pitfalls for pronunciation ids. Two entries without mastery wording now name their
   category default explicitly. Sources: the map row's source column plus the tags already in
   the block, with a [V-doc] tag to the map row.
3. **Phonology** (new file from old §3 and the pronunciation blocks): IPA consonant and vowel
   tables added, checked against Wikipedia "Somali language", Phonology (citing Saeed 1999
   pp. 7–10 and Orwin 1994), read today [V, secondary]. That reading added facts the reviewers
   did not see: /ɖ/ is [ɽ] between vowels; /q/ is [χ] in coda; the geminable set is /b d ɖ ɡ ɢ
   m n r l/ (not /t k/ or fricatives); the (C)V(C) syllable and glide/glottal insertion; the
   tone vs pitch-accent debate (Andrzejewski 1954, Banti 1988). Minimal pairs added: *duul* /
   *du̘u̘l* and *keen* / *ke̘e̘n* (Orwin's harmony pairs, quoted [V, secondary]); *ínan* / *inán*
   (pitch–gender) and *dul* / *duul* (length) as [I, verify]. A "TTS risks" paragraph [I, not
   measured] added to Speech technology notes.
4. **Frequency** (new file from old §4): the gate names **FLEURS `so_so` (CC BY-SA 4.0)** as the
   primary instead of the interim's okiri-own pool transcripts, which do not exist yet (log row
   17); licence texts re-read with curl today; version pin = FLEURS commit and `so_so` file
   hashes [V computed]; band edges `[1000, 2000, 3000, 5000, 7000, 10000]` proposed from the
   map's targets *(judgement)*; "Lessons and feed" maps each vocabulary concept to a band.
5. **Reviews:** this file re-laid into the standard's tables; all 24 findings kept with their
   wording and severity; every interim open item and notes open question is an owner row.

## Post-migration check (reviewer C)

A third independent AI pass (reviewer C, 9 December 2026; lens: linguistic accuracy and evidence
honesty) over **only** the material listed in "Post-review changes (migration)" above. Reviewer
C read `STANDARD.md` §2, that section and the five so files. It opened no grammar or dictionary
of Somali (Saeed, Orwin, Zorc and Osman were not available), so Somali claims it makes are [I].
No native speaker or Somali linguist was involved.

**What was checked.**
- **Map:** no concept was added, renamed, deleted or re-levelled (219, as stated). All 69 lines of
  the coverage block were read. Every referenced id exists. The two `late:` rows match STANDARD
  §3.3 (`g-relative-basic` A2, `p-intonation` B1). No false claim about Somali was found in the
  domain notes (zero copula with *waa* and a third-person noun predicate, object clitics with no
  third person, *ka*/*ugu* comparison, *ha* + *-o* optative, *aan* + *-no* let's, infinitive +
  *jir*/*doon*/*kar*, the four prefixing verbs, *is*/*isku*) [I]. One level slip (C10).
  Judgement calls 13–26 match the owner rows of the log.
- **Notes:** the 128 migration-default Pitfalls (5 texts, by category) and the 19 copied
  map-contrast Pitfalls were listed by script. At least 30 entries were read in full, grammar
  first: the 10 grammar defaults (`counterfactual-past`, `modifier-linkers-oo-ee`,
  `topic-and-word-order`, `potential-mood-show`, `reference-tracking-long-text`,
  `literary-word-order`, `impersonal-la-formal`, `alliteration-and-verse-forms`,
  `maay-and-benaadir-recognition`, `fine-aspect-mood-choice`), the 16 non-pronunciation
  map-contrast entries (`noun-gender-so`, `definite-article-ka-ta`, `waa-declarative`,
  `subject-clitics-so`, `verb-agreement-so`, `question-words-so`, `islamic-everyday-formulas`,
  `kin-and-address-terms`, `plural-gender-polarity`, `preverbal-prepositions`, `focus-baa-ayaa`,
  `loanword-layers`, `diaspora-english-mixing`, `relative-clauses-so`,
  `information-structure-choice`, `arabic-loan-layer`), and `days-months-seasons`,
  `common-adjectives`, `common-verbs`, `introducing-yourself`, `dh-r-variation`, plus the 32
  Form fields filled from map rows. No invented Somali sentence was found; the defaults are
  honestly marked. Where a default did not fit the concept, it was replaced (C1–C5).
- **Phonology:** the IPA tables were re-compared today with the same secondary source
  (Wikipedia "Somali language", raw wikitext, sections Vowels, Consonants, Tone, Phonotactics)
  [V, secondary]. All 22 consonants and their spellings, the lenition, [ɽ] and [χ] allophones,
  the geminable set (with the source's odd /ɢ/, flagged honestly), the syllable and vowel-hiatus
  facts, the tone vs pitch-accent debate and both of Orwin's harmony pairs (*duul* 'fly!' /
  *du̘u̘l* 'attack!'; *keen* 'bring!' / *ke̘e̘n* 'he brought') match the source word for word.
  Every Minimal pairs field was read. *ínan* 'boy' / *inán* 'girl' is the standard pitch–gender
  example and *dul* / *duul* are both real words [I]; both stay tagged [I, verify] (map judgement
  call 14). Everything else is labels, variant pairs marked as such, or "n/a". C8 and C9 make the
  file say what the source says. The R4 claim (Somali on the Eleven v4 list) matches
  `acceptance.py`.
- **Frequency:** the primary did change (interim okiri-own pool transcripts → FLEURS `so_so`), and
  the reason is honest (log row 17). Re-checked today with curl [V]:
  https://creativecommons.org/licenses/by-sa/4.0/legalcode.en returned HTTP 200 and is the BY-SA
  4.0 legal code. The quoted §2(a)(1) wording is present, and the text contains no NonCommercial
  or NoDerivatives term, so `commercial_use: yes` and `share_alike: yes` are right. The FLEURS
  card (`license: cc-by-4.0`, the FLoRes dev/devtest sentence) and the FLoRes README ("FLORES-200:
  CC-BY-SA 4.0") were re-read. The Hugging Face API gives commit
  `70bb2e84b976b7e960aa89f1c648e09c59f894dd` (lastModified 2026-05-15T09:35:34Z). The three
  `so_so` TSV files downloaded at that commit match the pinned sha256 values and line counts.
  A recount with the file's tokeniser reproduced 1,996 unique sentences, 44,738 tokens, 12,352
  forms and *ayaa*/*baa* 693/11 [V computed]. No change needed.

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| C1 | notes | `common-verbs` | minor | The vocabulary migration default speaks only of nouns (article, gender, plural polarity), which is wrong for a verb list | applied: verb traps (citing a conjugated or infinitive form instead of the root; the usual preverbal preposition; vowel length; c/x/h) [I] |
| C2 | notes | `common-adjectives` | minor | Same noun-only default on an adjective list | applied: adjective traps (placement after the noun, predicate use with the copula form, length, c/x/h) [I] |
| C3 | notes, phonology | `dh-r-variation` | minor | The pronunciation default ("hear it as noise and do not reproduce it") misstates a concept where both variants are accepted and nothing has to be produced | applied in both files: treating *r* spellings as misspellings; reading *dh* as English *th* [I] |
| C4 | notes | `alliteration-and-verse-forms` | minor | The grammar default (sentence marker, k/t, vowel length in endings) is about production and does not fit a recognition-only verse concept | applied: end rhyme sought instead of alliteration; vowel-initial words not treated as alliterating together [I, verify] |
| C5 | notes | `maay-and-benaadir-recognition` | minor | Same unfitting grammar default on a recognition-only variety concept | applied: Maay forms taken for errors or for an accent; Benaadir confused with Maay [I] |
| C6 | notes | `subject-clitics-so` | minor | The migration put the map's "es: pro-drop transfers well" next to the notes' "es: treat the clitic as optional" without reconciling them | applied: a bracket explains that the map note is about the independent pronoun; the clitic stays near-obligatory [I] |
| C7 | notes | `focus-baa-ayaa`; `vowel-harmony-so`, `north-south-accent-recognition`, `clan-and-lineage-awareness`, `strong-language-awareness`, `religious-register-recognition`, `regional-accents` | minor | Migration artefacts: a stray "---" in Pitfalls; "recognition only **Recognition only.**." doubled in six Form or Use fills | applied: removed; wording otherwise unchanged |
| C8 | phonology | Inventory, Vowels; gate `inventory_source` | minor | The front/back monophthong table is credited to Orwin (1994), but in the source the Orwin-cited table is the five-vowel one; the monophthong table has no citation of its own, and the source says the difference between the two series is unclear | applied: attribution corrected in the text and the gate line; front series = Orwin's advanced variants [V, secondary] |
| C9 | phonology | Inventory allophones; Sound and spelling (*kh*) | minor | The source read in the migration says ⟨kh⟩ is rarely [x] in practice and is more often merged with /q/; the file gave only [x] | applied: noted under allophones and in the *kh* row [V, secondary] |
| C10 | so.md | Completeness checklist, `p-intonation` | minor | The `late:` note says the map teaches intonation "at B2 and C1", but `prosody-for-precision` is C2 | applied: "from B2 to C2", with the three ids and levels |

Reviewer C found no blocker or major finding and raised no owner row; the gate counts above
(findings A and B, applied, owner) are those of the two original reviews and were left as they
were, since the suite does not count reviewer C. No disagreement-log row was asked for this check, so
none was closed. `open` stays 0.

## Evidence pass (sources fetched)

Run 2026-12-09 by the evidence reviewer. No JIPA "Illustrations of the IPA" page for Somali is cited by any of the five files, so none was fetched. The four reference grammars (Saeed 1999 and 1993, Orwin 1995, Zorc and Osman 1993) have no cited online copy and stay [I].

| # | source | URL | result | claims checked | upgraded | corrected |
|---|---|---|---|---|---|---|
| 1 | Wikipedia, Somali language (Phonology, Orthography) | https://en.wikipedia.org/wiki/Somali_language | fetched 2026-12-09 (first 100,000 characters; Phonology and Orthography read) | 22-consonant table, allophones (lenition, [ɽ], [χ], kh), vowel analyses (Orwin, Saeed 1982, Gabbard), tone debate, phonotactics, gemination set, 1972 alphabet | 8 | 0 |
| 2 | Wikipedia, Somali phonology | https://en.wikipedia.org/wiki/Somali_phonology | fetched 2026-12-09 (its tone and phonotactics sections carry a no-sources notice) | one high mora on the final or penultimate mora, singular/plural, epenthetic glottal stop before word-initial vowels, lenition. It says 23 consonants against 22 in "Somali language"; the file keeps 22 | 6 | 0 |
| 3 | Wikipedia, Somali alphabet | https://en.wikipedia.org/wiki/Somali_alphabet | fetched 2026-12-09 | October 1972, no p, v, z, three digraphs, 21 consonants and five vowels, apostrophe not word-initial, tone not marked. It has no letter-sound table and does not say how long vowels are written | 1 | 0 |
| 4 | PHOIBLE, Somali | https://phoible.org/languages/soma1255 | fetched 2026-12-09 | lists SPA 127 (52 segments) and UPSID 552 (32 segments); no consonant/vowel split on the page | 0 | 0 |
| 5 | WALS, Somali | https://wals.info/languoid/lect/wals_code_som | fetched 2026-12-09 (feature table empty in the capture) | no feature values to check | 0 | 0 |
| 6 | Glottolog, Saeed 1999 | https://glottolog.org/resource/reference/id/14892 | fetched 2026-12-09 | Saeed, *Somali*, John Benjamins 1999, xv + 295 pp., LOALL 10: matches the map's bibliography line | 0 | 0 |
| 7 | FLEURS dataset card | https://huggingface.co/datasets/google/fleurs/raw/main/README.md | fetched 2026-12-09 (read in full with curl) | `license: cc-by-4.0`; "All datasets are licensed under the ... Creative Commons license (CC-BY)"; "2009 n-way parallel sentences from the FLoRes dev and devtest" | 0 (already [V]) | 0 |
| 8 | FLoRes README | https://raw.githubusercontent.com/facebookresearch/flores/main/README.md | fetched 2026-12-09 | "FLORES-200: CC-BY-SA 4.0" | 0 (already [V]) | 0 |
| 9 | CC BY-SA 4.0 legal code | https://creativecommons.org/licenses/by-sa/4.0/legalcode.en | fetched 2026-12-09 | licence elements Attribution and ShareAlike only; no NonCommercial or NoDerivatives term | 0 (already [V]) | 0 |
| 10 | ODC-By 1.0 | https://opendatacommons.org/licenses/by/1-0/ | fetched 2026-12-09 | notice for a publicly used Produced Work; individual Contents not covered; no share-alike clause for other works | 0 (already [V]) | 0 |
| 11 | FineWeb-2 dataset card | https://huggingface.co/datasets/HuggingFaceFW/fineweb-2/raw/main/README.md | fetched 2026-12-09 (read with curl) | `license: odc-by`; "released under the Open Data Commons Attribution License (ODC-By) v1.0 ... also subject to CommonCrawl's Terms of Use"; `som_Latn` has test and train splits | 0 (already [V]) | 0 |
| 12 | Common Crawl Terms of Use | https://commoncrawl.org/terms-of-use | fetched 2026-12-09 | "CC strongly recommends that you obtain the advice of legal counsel before making any use, including commercial use, of the Service and/or the Crawled Content" | 0 (already [V]) | 0 |
| 13 | Hugging Face API, google/fleurs | https://huggingface.co/api/datasets/google/fleurs | fetched 2026-12-09 | sha 70bb2e84b976b7e960aa89f1c648e09c59f894dd, lastModified 2026-05-15T09:35:34Z; the three `so_so` TSV sha256 values re-computed with curl match the gate's version_pin | 0 (already [V]) | 0 |

Upgrades (15), by file: `so.md` 7 (vowel qualities, c and x as pharyngeals, uvular q with coda [χ], retroflex dh, lenition of b d g, one high mora, c and x write the pharyngeals); `phonology/so.md` 7 (no p v z, one high mora per word on the final or penultimate mora, singular/plural by pitch, glottal onset twice, lenition in `connected-speech-so`, `pitch-accent-so` target); `notes/so.md` 1 (glottal onset). The pitch and glottal-onset upgrades rest on the "Somali phonology" article, whose tone and phonotactics sections cite no source, so the tags name that caveat. Every other claim in those sentences (long vowel counts two, masculine/feminine placement, intervocalic *d* like English *th*, loans adapting p and v, geminates being contrastive) stays [I].

### Corrections and downgrades

No claim was contradicted by a fetched source. No existing [V] tag was downgraded. Two notes with no change to the file: "Somali phonology" says 23 consonants and "Somali language" says 22 (kept: 22, Saeed 1999 as tabulated there); the map's "q varies between a stop and a voiced fricative between vowels" is not supported by the source, which gives only [χ] in coda, so that part stays [I] and is now marked as such.

| # | file | concept or section | before | after | source |
|---|---|---|---|---|---|
| — | — | — | — | — | — |

## Q2 spot-check (Fable 5.1, 2026-12-09)

**Q2: 5 sampled, 0 errors, upgrades stand.** Claims upgraded by the evidence pass were listed by diff of the four content files between `d0240afd` and the branch head (17 new `[V]`/`[V-att]` tags, duplicates on one line counted separately); sample = `random.Random("Q2-so-2026-12-09").sample`, at least 10 % and at least 5. Each cited source was re-fetched by the checker itself with curl (WebFetch was not available in the session); PDFs were read with pdftotext or rendered to images; Wikipedia pages as raw wikitext. Error = the fetched text does not state the tagged claim or the cited section. Gate: at most 5 % errors.

| # | file:line | tag (short) | result | what the source says |
|---|---|---|---|---|
| 0 | `so.md:103` | [V Wikipedia Somali language, en.wikipedia.org/wiki/Somali_l… | hold | Somali language raw: ħ ⟨x⟩, ʕ ⟨c⟩ in the pharyngeal column |
| 1 | `so.md:621` | [V Wikipedia Somali language, en.wikipedia.org/wiki/Somali_l… | hold | raw: five vowel articulations with vowel length |
| 7 | `so.md:862` | [V, secondary]… | hold | generic |
| 8 | `notes/so.md:714` | [V Wikipedia Somali phonology, en.wikipedia.org/wiki/Somali_… | hold | Somali phonology raw: epenthetic glottal stop before word-initial vowels |
| 9 | `notes/so.md:3168` | [V, read 2026-12-09; glottal onset before word-initial vowel… | hold | as [8] |
