# Somali (so): reviews, resolution and verdict

**Date:** 9 December 2026 (session 8, languages B). **Files reviewed:**
`docs/curriculum/so.md` (the map) and `docs/curriculum/notes/so.md` (the teaching notes), as the
author left them: 219 concepts, 219 notes blocks, `validate.py` OK. Format:
`docs/curriculum/notes/README.md` §4 (the interim standard; migration to
`docs/languages/STANDARD.md` is an open item).

**AI only.** Both reviewers and the resolver are AI. **No native speaker checked any of this
work, and none is promised.** Somali forms that nobody opened at a source or counted today stay
[I], and the open items below say which ones matter.

Each reviewer worked without seeing the other's findings. Reviewer A checked linguistic
accuracy. Reviewer B checked learning design, evidence and the frequency-source licence. The
resolver checked each finding on its merits. What the resolver opened or computed today:
- the FLoRes repository README (https://raw.githubusercontent.com/facebookresearch/flores/main/README.md),
  which gives "FLORES-200: CC-BY-SA 4.0" [V];
- the FLEURS card's statement that FLEURS uses the FLoRes dev and devtest sentences (from the
  card copy the author downloaded today) [V];
- a recount of the FineWeb-2 `som_Latn` test parquet with the regex `[a-z']+` (3,234,144
  tokens) [V computed]:
  - the fused focus forms: *ayaa* family 54,002, *baa* family 2,604;
  - *u baahan* 1,139 and *baahan* 1,831;
  - *xaggee* 27 and *xagee* 34;
  - *hal* 1,770 and *kow* 72;
  - *wada* 3,753 and *kala* 9,032;
  - *ma aha* 444, *miyaa* 99, *kuma* 635, *tuma* 10;
  - *waxa* 13,820 and *waxaa* 17,641;
- a check of `docs/languages/so.md` §2.1–2.2 and `ConceptTaxonomy.swift` (the `productive`
  flag is derived from `recognitionOnlyIds`).

The resolver opened no grammar of Somali. Saeed (1999, 1993) and Orwin (1995) are cited from
memory [I] by both reviewers and by the resolver.

**Result after resolution:** the map still has **219 concepts**. Nothing was added, renamed,
deleted or re-levelled. 21 concepts were re-described in both the table row and the
implementation list. The notes have 219 blocks, one per id, and every block has a Mastery
line. `python3 docs/curriculum/validate.py docs/curriculum/so.md` reports OK, with counts
55/51/41/31/24/17.

---

## 1. Reviewer A: linguistic accuracy

There is no CEFR-style reference inventory for Somali. Reviewer A judged against Saeed (1999,
1993) and the teaching order of Orwin (1995), all from memory [I], and opened no source today.

| # | Severity | Finding (summary) | Concept ids |
|---|---|---|---|
| A1 | major | `reduced-verb-paradigm` is misdescribed. It claims 3f merges with masculine; in fact 3f keeps *t-*, final *-aa* shortens to *-a*, and 2nd-person and plural agreement are neutralised. It is also sequenced at B1, yet A1 *yaa* and A2 subject focus already need it, and no chunk note covers that. | `reduced-verb-paradigm`, `question-words-so`, `focus-baa-ayaa`, `focus-baa-ayaa-intro` |
| A2 | major | The positive plural imperative is given as *-ina*, which is the negative plural. The positive plural is *-a*/*-ya*/*-ada* by verb class. | `imperative-so` |
| A3 | major | The pitch notes leave out the pitch–gender rule: high pitch on the penultimate mora for masculine, on the final mora for feminine. They also leave out the mora inventory and phrasal accent loss. "The bare noun rarely shows gender" is misleading for speech. | `noun-gender-so`, `pitch-accent-so`, `pitch-in-connected-speech` |
| A4 | minor | "The glottal stop is never word-initial" is true of spelling only. Vowel-initial words begin with an unwritten glottal onset, so the *c* contrast is really *c* against that glottal onset. | `glottal-stop-apostrophe`, `pharyngeals-c-x` |
| A5 | minor | *miyaa* is not a tag: it is *ma* + focus. The tag-like devices are *ma aha?* and *saw*. | `yes-no-questions-ma`, `discourse-particles-so` |
| A6 | minor | The negative present lists no person forms (*-tid*, *-taan*, *-aan*), and the negative progressive is never named. | `negation-ma-so`, `negative-paradigms-full` |
| A7 | minor | Lenition of intervocalic *b, d, g* to fricatives is missing. | `connected-speech-so`, `alphabet-and-spelling-aloud` |
| A8 | minor | The adverbials *wada* and *kala* are missing. The *kala* adverbial is conflated with the fusion *ka* + *la*, and the order of the verbal group is never described. | `directional-soo-sii`, `preposition-fusion`, `stacked-prepositions` |
| A9 | minor | Question words are incomplete: 'why' and *kuma*/*tuma* are missing, and the standard spelling *xaggee* is not given. | `question-words-so`, `location-joog-and-yaal` |
| A10 | minor | The counting 'one' *kow* is not distinguished from attributive *hal*, and the notes do not say that numerals from 2 up are feminine. | `numbers-with-nouns`, `numbers-time` |
| A11 | minor | Four example cells still hold invented clauses or chunks: *si aan u barto*, *Waxaan rabaa*, *ii sheeg* and *nin dheer*. | `purpose-si-u`, `waxaa-cleft`, `preposition-fusion`, `adjective-after-noun` |
| A12 | minor | The *ayaa* vs *baa* count compares free-standing forms only. | `focus-baa-ayaa` |
| A13 | minor | *waxa* and *waxaa* are folded as spelling variants, but *waxa* is also a relative head. | `waxaa-cleft`, `indirect-questions-so` |
| A14 | minor | The note says "seven" A1 pronunciation concepts where there are eight. *magacaygu* (subject case) is used at A1, but subject case is taught at A2. | `subject-case-ku-tu`, `introducing-yourself`, `diphthongs-so` |

**Reviewer A overall:** no blockers; three majors (A1–A3) that would teach something wrong.
Most of the core system is described correctly: articles, subject case, markers, clitics,
prepositions, tense endings, gender polarity and the alphabet.

## 2. Reviewer B: learning design and evidence

Reviewer B opened these today [V]:
- the FineWeb-2 card, ODC-By 1.0 and the Common Crawl terms;
- the FLEURS card and the FLoRes README;
- the `som_Latn` file sizes;
- the Leipzig API;
- FrequencyWords (404).

Reviewer B also recounted both corpora [V computed]. Coverage reproduced exactly. The
FineWeb-2 token count came out at 3,233,920, against 3,233,763 claimed.

| # | Severity | Finding (summary) | Concept ids |
|---|---|---|---|
| B1 | major | The notes say "neither carries share-alike". But FLEURS text comes from FLoRes, which is CC BY-SA 4.0. | `everyday-vocab` (§4) |
| B2 | major | §4 makes FineWeb-2 the primary v0 ranking source, which reverses `docs/languages/so.md` §2.1 ("Never the ranking source") without saying so. That would put news words into the A1 lists. | `everyday-vocab` |
| B3 | major | Mastery evidence is mostly generic: 189 of 219 blocks have no mastery wording, and 213 never mention the feed path. | `hopes-plans-ambitions`, `obligation-waa-in`, `potential-mood-show`, `question-words-so` and others |
| B4 | major | The notes and the map disagree on which concepts are recognition-only. `islamic-everyday-formulas` and `potential-mood-show` could never be mastered. `vowel-harmony-so` has no evidence path. | `islamic-everyday-formulas`, `potential-mood-show`, `pitch-accent-so`, `pitch-in-connected-speech`, `expressive-intonation`, `vowel-harmony-so` |
| B5 | major | Some A1 concepts need A2 or B1 forms with no chunking. *focus-baa-ayaa-intro* cannot be mastered at A1. *magacaygu* needs subject case. *yaa* questions need the reduced verb. | `focus-baa-ayaa-intro`, `introducing-yourself`, `question-words-so`, `subject-case-ku-tu`, `reduced-verb-paradigm`, `definite-article-ka-ta` |
| B6 | major | Leftover native-review gates in the map, and the notes' TTS line, contradict the AI-only rule. | `potential-mood-show`, map judgement calls 1, 2, 4 |
| B7 | minor | Invented clauses or frames remain: *si aan u barto*, *magacaygu waa …* and *waxaan rabaa in*. | `purpose-si-u`, `introducing-yourself`, `hopes-plans-ambitions` |
| B8 | minor | "*u baahan* 1,831" is the count for *baahan* alone (the bigram is 1,139). Readings the map made on 8 Dec are tagged [V] in the notes. | `need-and-permission-so`, `question-words-so` |
| B9 | minor | Before B1, typed items have no word-division tolerance for fused clitics. | `standard-spelling-and-word-division-so`, `subject-clitics-so` |
| B10 | minor | The notes follow the superseded interim standard, and the README index still says 206. | (none) |

**Reviewer B overall:** structure, counts and [V] evidence reproduce, and the FineWeb-2
licence reasoning is right. Six majors (B1–B6) should be resolved before PASS.

---

## 3. Resolution table

| Finding | Decision | What changed | Why |
|---|---|---|---|
| A1 | accepted | `reduced-verb-paradigm` re-described in the map and the notes: *-aa* → *-a*; 2nd-person *t-* and plural neutralised; 3f keeps *t-*; 1pl keeps *n-*; present-general person row given as labels; (verify per tense). `question-words-so`, `focus-baa-ayaa-intro` and `focus-baa-ayaa` now say subject focus takes the reduced verb: chunks with *yaa* at A1, produced for frequent persons at A2, full paradigm at B1. | Matches the resolver's knowledge of Saeed's reduced paradigm [I]. The author's "3f merges" claim was wrong. Re-levelling was not needed once the chunks were stated. |
| A2 | accepted | `imperative-so` (map and notes): positive plural *-a*/*-ya*/*-ada* by class; negative *ha* + *-in* (sg) / *-ina* (pl); *kaalay*/*kaalaya*. Added a typical error: using *-ina* for a positive plural. | Correct [I]. *-ina* belongs to the negative only. |
| A3 | accepted | `noun-gender-so` (map and notes): "written bare noun"; in speech, penultimate-mora high = masc., final = fem. (verify); *-e*/*-o* tendencies [I]. `pitch-accent-so` (map and notes), §3 Pitch and the map's inventory notes now state the mora rule, the gender pattern and phrasal shift or loss. | Correct as a generalisation [I]. It also gives the card a teachable rule. |
| A4 | accepted | `glottal-stop-apostrophe` (map and notes), §3 inventory and the map's inventory notes now say: never *written* word-initially; vowel-initial words have an unwritten glottal onset. `pharyngeals-c-x` describes the contrast as *c* against the glottal onset. | The rule describes spelling, not sound. |
| A5 | accepted | `yes-no-questions-ma` (map and notes), G10, the map's "Left out" note and §3 Intonation: *miyaa* = *ma* + focus; tag-like *ma aha?* (444 bigrams [V computed]) and *saw*/*sow*. `question-intonation` stays out (see D6). | Correct [I]. *ma aha* is frequent in text. |
| A6 | accepted | `negation-ma-so` lists *-o, -tid, -o, -to, -no, -taan, -aan* and names the negative progressive (chunks at A1). `negative-paradigms-full` gives the progressive person row. Both (verify). | Prevents the error the reviewer predicted for 'you don't bring'. |
| A7 | accepted | Lenition added to `connected-speech-so` (map and notes), §3 inventory and connected speech, the map's inventory notes, and the en and es rows of the hard-contrast table. | Correct [I]; matters for listening and ASR error analysis. |
| A8 | accepted | `directional-soo-sii` re-described to cover *wada* and *kala* as adverbials (id kept), with counts [V computed]. `preposition-fusion` separates *kala* = *ka* + *la* from the adverbial. `stacked-prepositions` states the verbal-group order (verify). | A real gap. *kala* is a top-40 form. |
| A9 | accepted | `question-words-so` adds 'why' (*maxaa*/*maxay* … *u*) and *kuma*/*tuma*. *xaggee* is given as the standard form and *xagee* as accepted (both attested: 27 and 34 [V computed]). `location-joog-and-yaal` follows. | Both spellings occur. The standard choice rests on the dictionary form [I]. |
| A10 | accepted | `numbers-with-nouns` (map and notes): *kow* (counting) vs *hal* (+ noun), with counts [V computed]; numerals from 2 up are feminine; feminine genitive *-ood* (verify). | Correct [I]. |
| A11 | accepted | Map cells replaced by labels: noun + adjective; *ii* (*i* + *u*) + imperative; *waxaan* + verb; *si* + clitic + *u* + subordinate verb. The notes blocks for `preposition-fusion` and `waxaa-cleft` and the map's A2 placement note were changed to match. | `can-do.md` §3: labels only (see D4). |
| A12 | partly | Recounted with the fused forms on both sides: 54,002 vs 2,604 (about 21:1) [V computed]. The wording in `focus-baa-ayaa` and §4 now gives the recount and its caveats (cliticised *baa* not counted; *Ayaan* is a name). | The recount confirms that written text leans strongly to *ayaa*. Only "overwhelmingly" was overstated (see D2). |
| A13 | accepted | Normaliser step 2 now keeps *waxa* and *waxaa* as separate keys, with a cleft-only equivalence tag. The `waxaa-cleft` error note and the §4 variant line were reworded. | Correct: *waxa* is also *wax* + *-a*. |
| A14 | accepted | The map A1 note now says "eight". The `subject-case-ku-tu` row and notes say *-gu* is met as a chunk at A1. `introducing-yourself` teaches the name frame as one unanalysed chunk. | Internal consistency (see D3). |
| B1 | accepted | §4 Decision, licence table (FLoRes row added, quoting the README), attribution section, verdict and §5 item 9: FLEURS text is treated as FLoRes-derived CC BY-SA 4.0. FLEURS counts are server-side only (case A); bundling one would mean releasing that file under BY-SA. | Verified today: FLORES-200 is CC BY-SA 4.0, and FLEURS reads FLoRes sentences [V]. |
| B2 | accepted | §4 Decision and Ranking paragraph rewritten to follow `docs/languages/so.md` §2.1–2.2. The pool transcripts are primary. The v0 list is FLEURS plus the first 300–500 pool videos. FineWeb-2 is lexicon, variants and comparison only, never ranking. News-domain lemmas are excluded from A1–A2, and A1–A2 lists are pinned by hand. `everyday-vocab` updated. | The brief is explicit, and the news skew is visible in the head list (see D1). |
| B3 | accepted | §2 preamble: "Evidence on the two paths". The lesson path gives recognition and production. The feed path gives recognition only, through tap-to-learn, caption-span comprehension and fused-form segmentation, and passive exposure is never evidence. Countable category defaults are defined. A Mastery line was added to the 183 blocks that lacked one (category default), and hand-written criteria to the blocks edited for other findings. | Countable and consistent. Refining each block by hand is content-authoring work (see D7). |
| B4 | accepted | Reconciled. `pitch-accent-so`, `pitch-in-connected-speech` and `expressive-intonation` were added to the map's recognition-only list and marked "Recognition only" (pronunciation; no level-up effect). `vowel-harmony-so` gets a listen-and-choose evidence path. `islamic-everyday-formulas` stays productive, with the salaam reply as its scored item. `potential-mood-show` stays productive through *show*, with the potential paradigm recognised at B2, so no extra FE-21 exemption is needed. The §2 preamble lists the 12 recognition-only ids. | Each concept now has an evidence path that can be met (see D5). |
| B5 | accepted | Applied with A1 and A14. Added an A1 mastery definition for `focus-baa-ayaa-intro` (recognition plus listed chunks), *yaa* + reduced-verb chunks in `question-words-so`, and an A1 rule in `definite-article-ka-ta` and `focus-baa-ayaa-intro`: productive items avoid definite non-focused subjects and subject-focus verbs except as listed chunks. | Same root cause as A1 and A14. |
| B6 | accepted | Map: header evidence line, dialect dh/r line, judgement calls 1, 2 and 4, and the `potential-mood-show` row were rewritten as gates the AI reviewer passes, caption attestation and learner reports can meet. Notes §3: a TTS voice must pass the AI listening check, and every TTS clip is flagged for learner reports. | The AI-only rule. A grep finds no remaining promise of native review. |
| B7 | accepted | Same edits as A11, plus `introducing-yourself` (label chunk) and `hopes-plans-ambitions` (*rab* + *in*, by label, in the notes and in the map row and implementation list). | `can-do.md` §3. |
| B8 | accepted | Corrected to "*baahan* 1,831; *u baahan* 1,139" (resolver recount agrees). All "[V, secondary …]", "[V-att, per map]" and "[V-att: X, per map]" tags in the notes were retagged as [V-doc: so.md …]. | Verified today [V computed]. |
| B9 | accepted | Map grading note 2: below B1, split clitics are accepted and flagged, never failed; from B1, formal items score word division. The `subject-clitics-so` notes block says the same. | Closes the gap at A1 and A2. |
| B10 | partly | Logged as open items: the migration to `docs/languages/STANDARD.md`, and the README index row (55/51/41/31/24/17 = 219). | Both are outside the files this task may touch (see D8). |

**Counts:** 24 findings: **22 accepted, 2 partly (A12, B10), 0 rejected.**

---

## 4. Disagreement log

| # | Topic | Positions | Outcome |
|---|---|---|---|
| D1 | FLEURS role (B1 vs B2) | **B2:** follow the brief, so FLEURS plus pool for the v0 rank. **B1:** FLEURS text is BY-SA, so a bundled FLEURS column would carry share-alike. **Author:** FineWeb-2 primary, FLEURS companion, no share-alike. | **Resolved.** FLEURS seeds the v0 order **server-side only** (case A, nothing to release), so B1 and B2 are both met. The author's FineWeb-2-primary decision is reversed. Whether FLEURS text inherits BY-SA is on the lawyer list (open item 2). |
| D2 | *ayaa*/*baa* ratio (A12) | **A:** the free-form count overstates the *ayaa* lean. **Author:** "overwhelmingly" *ayaa*. | **Partly.** The recount with fused forms gives about 21:1, so the direction stands and the strength is reworded. Cliticised *baa* (attached to the preceding word) is still uncounted. Open until the clip-pool counts exist. |
| D3 | A1 forms that depend on later concepts (A1, A14, B5) | A and B independently found the same issue: *yaa*, *magacaygu*, subject focus. | **Agreement; resolved by chunking**, not re-levelling. Ids and levels are unchanged. |
| D4 | Invented text (A11, B7) | A and B found overlapping cells. B accepts attested [V-att] fragments; A would keep those only if the rule's owner accepts attested phrases. | **Resolved:** every invented cell found was replaced by labels. Attested fragments (*ka soo*, *wuxuu*, *Ha wiiqin*, and *ka soo bixi kara* in the notes) were kept, following the map's existing policy. Whether attested multi-word fragments are allowed is for the `can-do.md` §3 owner (open item 7). |
| D5 | Recognition-only reconciliation (B4) | **B:** either add the five ids to the recognition-only list or give each a productive test. **Resolver:** split by type. The three pronunciation ids become recognition-only (they do not count for level-up). `islamic-everyday-formulas` and `potential-mood-show` get productive tests. | **Resolved** without asking FE-21 for more grammar exemptions. When Somali enters `ConceptTaxonomy.swift`, `recognitionOnlyIds` must carry the 12 ids listed in the notes §2 preamble (open item 6). |
| D6 | `question-intonation` (A5 vs the map's judgement call 6) | **A:** the omission partly rests on the *miyaa* mislabel. **Map/author:** questions are marked by *ma*, so intonation is not needed. | **Open.** The mislabel is fixed. The omission stays, because *ma*/*ma aha* marking does not depend on the *miyaa* label. It would be settled by counting intonation-only yes/no questions in clip-pool captions and audio. |
| D7 | Mastery criteria (B3): bespoke or default | **B:** one concrete criterion per block. **Resolver:** category defaults on 183 blocks, plus hand-written criteria where blocks were edited. | **Accepted with a method note.** The defaults are countable. Per-block refinement is content work, not an open major. |
| D8 | Format migration (B10) | **B:** queue the move to STANDARD.md and update the README. **Task scope:** only the three so files may be touched. | **Open.** Logged for the migration owner and the index owner. |

---

## 5. Verdict

**PASS.** No blocker or major finding is open. All nine majors (A1–A3, B1–B6) are fixed in
`docs/curriculum/so.md` and `docs/curriculum/notes/so.md`. The map has 219 concepts and the
notes 219 blocks, and `validate.py` reports OK. **Both reviewers were AI, and no native speaker
checked this work. None is promised.**

**Open items** (none is a major; they are logged so they are not hidden):
1. **[I] forms added during resolution.** These need attestation in pool captions or checking
   in a grammar read at the source before content is written on them:
   - the reduced paradigm per tense;
   - the plural imperative classes (*-ya*, *-ada*);
   - the pitch–gender rule and the *-e*/*-o* tendencies;
   - the negative present and progressive person forms;
   - *-ood*;
   - *kuma*/*tuma*, 'why' with *u*, *xaggee* as standard;
   - the order of the verbal group;
   - the glosses of *wada*/*kala*.

   The 13 author-added concepts carry the same need (notes §5 item 1).
2. **Legal:**
   - whether the FLEURS text inherits FLoRes's CC BY-SA 4.0 (treated as yes, so FLEURS stays
     server-side);
   - Common Crawl's advice to take counsel before commercial use;
   - whether the ODC-By notice is enough.
3. **Ranking source not yet available.** Pool and radio transcripts do not exist in volume.
   A1–A2 lists are hand-pinned until they do. The FineWeb-2 lemma yield is still to be computed
   once the analyser exists.
4. ***baa* in speech** and cliticised *baa* in writing are uncounted (D2).
5. **`question-intonation`** stays out pending clip-pool evidence (D6).
6. **Code follow-up (not in this task's files).** When Somali concepts are coded,
   `ConceptTaxonomy.recognitionOnlyIds` must include the 12 ids listed in the notes §2
   preamble. FE-21 still owes the exemption for the two recognition-only grammar concepts
   (`alliteration-and-verse-forms`, `maay-and-benaadir-recognition`).
7. **Attested multi-word fragments** in example cells: a ruling is needed from the
   `can-do.md` §3 owner (D4).
8. **Index and format (outside scope):**
   - `docs/curriculum/README.md` still lists so as 206 concepts; it should read
     55/51/41/31/24/17 = 219;
   - these files need migrating to `docs/languages/STANDARD.md` (D8).
9. **Mastery defaults (D7):** 183 blocks carry category-default criteria. Refining them per
   block is content-authoring work.
10. **Leipzig Somali corpus:** to be tried by ordinary means as a CC BY written cross-check.
    Never bypass the bot check.
