# Indonesian (id): reviews, resolution and verdict

**Date:** 9 December 2026 (session 8, languages B). **Files reviewed:**
`docs/curriculum/id.md` (the map) and `docs/curriculum/notes/id.md` (the teaching notes), as the
author left them: 220 concepts, 220 notes blocks, `validate.py` OK. Format:
`docs/curriculum/notes/README.md` §4.

**AI only.** Both reviewers and the resolver are AI. **No native speaker checked any of this
work, and none is promised.** Claims about Indonesian that nobody opened at a source today are
still [I], and the open items below say which ones matter.

Each reviewer worked without seeing the other's findings. Reviewer A checked linguistic
accuracy. Reviewer B checked learning design, evidence and the frequency-source licence. The
resolver checked each finding on its merits. Where a source could be opened, the resolver
opened it: KBBI VI entries *dong*, *sih* and *deh*; the EYD V pages *Huruf Vokal* and
*Partikel*; the OPUS legacy OpenSubtitles 2018 page. The resolver also recomputed the
`ms.md` overlap and the prerequisite graph.

**Result after resolution:** the map has 221 concepts (one added), and the notes have 221
blocks, one per id with no duplicates, in map order. `python3 docs/curriculum/validate.py
docs/curriculum/id.md` reports OK. No id was renamed or deleted.

---

## 1. Reviewer A: linguistic accuracy

Reference inventory as the reviewer recalled it [I]: TBBBI, Sneddon et al. 2010 (SAD),
Sneddon 2006 (CJI), the EYD/PUEBI rules and the BIPA levels. Reviewer A opened no source today.

| # | Severity | Finding (summary) | Concept ids |
|---|---|---|---|
| A1 | major | The planned clitic splitter strips *-nya*, *-ku*, *-mu*, *-lah*, *-kah* and *-tah* with no lexical guard. That would corrupt the ranks of frequent roots that end in those letters (*sekolah*, *pemerintah*, *buku*, *ilmu*…) and of lexicalised *-nya* words (*sebenarnya*, *biasanya*…). | `nya-functions`, `pronoun-clitics-ku-mu`, `written-focus-particles` |
| A2 | major | *ku-*/*kau-* and *kau*/*engkau* are recognition-only at C1 and called "literary". They run through songs and captions, and *ku-* + bare verb is the standard first-person object-focus form in writing, so learners need them at B1. | `pronoun-clitics-ku-mu`, `object-focus`, `literary-forms-recognition`, `personal-pronouns` |
| A3 | major | The "too X" sense of *ke-...-an* on adjectives (too big, too expensive) is missing. It is everyday shop language from A2. | `ke-an-nouns`, `shopping-money-vocab` |
| A4 | major | Adverb formation is taught nowhere: *dengan*/*secara* + adjective, *se-...-nya*, and *ber-* + a doubled time word. | `se-prefix-uses`, `doubling-for-meaning`, `adjective-predicates` |
| A5 | minor | "*pun* after a question word is written apart" misses EYD's joined list, which includes *bagaimanapun*. | `juga-and-pun`, `written-focus-particles` |
| A6 | minor | *antar-* is listed as a borrowed affix but comes from native *antara*. No origin is given per affix. | `borrowed-affixes` |
| A7 | minor | Address terms lack *Om*/*Tante*. *Bang* is placed "elsewhere and in Sumatra" but is Betawi and everyday Jakarta usage, and neutral *Kak* in service settings is not mentioned. | `address-terms` |
| A8 | minor | Diacritics are incomplete: EYD gives *é*, *è* and *ê*, not *ê* alone, and the card should use *é* and *ê*. | `six-vowels`, `two-e-sounds` |
| A9 | minor | The KBBI labels for *dong*, *sih* and *deh* are inconsistent between the B1 table and the placement text. | `discourse-particles` |
| A10 | minor | The map's old-spelling list lacks *j* = *y*, *nj*, *sj* and *ch*, and so differs from the notes. | `old-spellings-and-classical-texts` |
| A11 | minor | `loanword-layers` omits Tamil and Persian. *seakan-akan* ("as if") is a comparison conjunction, not a hedge. | `loanword-layers`, `hedging-adverbs`, `formal-clause-linking` |
| A12 | minor | Four spoken and request features are missing: the *di-* polite request or offer, spoken *-lah*, Jakarta *-an* (*gedean*), and *ber-...-an* for many actors. | `polite-requests`, `discourse-particles`, `suffix-in-colloquial`, `reciprocal-and-rhyming-doubles` |
| A13 | minor | Four frames are clause-like rather than labels: "lihat nanti", "ada masalah", "belum tahu" and "dia bilang". | `invitations-and-arrangements`, `complaints-and-problems`, `informal-go-between` |
| A14 | minor | BIPA level contents were never read, and UKBI is not named. Frequent *ke-an* sign nouns could be recognised at A1–A2. The *setengah* rule is correct [I]. | `ke-an-nouns`, `numbers-time` |

**Reviewer A overall:** sound overall, with four major gaps (A1–A4). No wrong tone or stress
claims and no invented full sentences, apart from the four borderline frames in A13.

## 2. Reviewer B: learning design and evidence

Reviewer B re-opened today [V]: the FrequencyWords README and LICENSE, `id_50k.txt` (MD5,
counts, coverage and ranks all reproduce), the wordfreq README, the UD GSD and CSUI licences,
the PyPI licence fields, the Stanza and IndoCollex LICENSE files, the CC BY-SA 4.0 legal code
§3(b), the Leipzig anti-bot page, and the old and legacy OPUS pages.

| # | Severity | Finding (summary) | Concept ids |
|---|---|---|---|
| B1 | major | 137 of the 200 non-pronunciation blocks have no countable mastery criterion, and many Teach-and-test lines are bare item-type names. | 12 A1 vocabulary blocks, `likes-and-dislikes`, `quantifiers`, `nominal-style` and others |
| B2 | major | No mastery evidence is defined for the feed path; only 9 blocks mention the feed. | all |
| B3 | major | The prerequisite runs backwards: `numbers-time` needs `numeral-classifiers` (and through it reduplication). That locks numbers, days, transactions and ordinals behind classifiers. | `numbers-time`, `numeral-classifiers` |
| B4 | major | Map §6 and six notes blocks still promise native-speaker review, which breaks the AI-only rule. | `kalau-and-waktu`, `purpose-untuk-and-biar`, `informal-messages`, `reporting-bilang-and-bahwa`, `guessing-and-advice-words`, `hopes-plans-ambitions` |
| B5 | major | The G3 claim is false: pro-drop is not taught in `address-terms`, and only `ellipsis-in-speech` (C1) covers it. | `personal-pronouns`, `address-terms`, `ellipsis-in-speech` |
| B6 | minor | Recognition-only concepts are not all labelled, and there is no id list for `recognitionOnlyIds`. Old spellings are tested with a productive transliteration task. | recognition-only set |
| B7 | minor | *sehingga* is claimed under G18 but is absent from the map row of `formal-clause-linking`. | `formal-clause-linking` |
| B8 | minor | The S3 reading aid is assigned to `two-e-sounds` (A2) but is in use from A1. | `six-vowels`, `two-e-sounds` |
| B9 | minor | `complaints-and-problems` (a core B1 concept) requires the optional Jakarta accidental *ke-*. | `complaints-and-problems` |
| B10 | minor | The spelling rules that A1 writing needs (capitalised titles, hyphen in doubles) are taught only at B1. | `address-terms`, `no-plural-and-reduplication` |
| B11 | minor | Overlap counts are stale: 178 ids are shared with `ms.md` (not 177), because `yang-clefts-and-fronting` is in `ms.md` too. | header, §6 |
| B12 | minor | The OPUS URL in the notes is dead (404). The legacy page asks for an opensubtitles.org link and the Lison and Tiedemann 2016 citation, and neither is in the credits plan. "The only list" overstates the case, since wordfreq is CC BY-SA too. | §4 |
| B13 | minor | The share-alike reasoning omits the plan's medium-confidence database-right caveat, and does not say why it departs from plan §1.3 item 6. | §4.6 |
| B14 | minor | wordfreq cannot be the C2 fallback: Indonesian has no "Large" list, and only 26,248 forms reach 1 per million. | §4.5, §5 |
| B15 | minor | *nih*/*tuh* are pinned at B1, but the map produces them from A1. | §4.5 |

**Reviewer B overall:** the structure checks pass and every [V] tag checked held up. The main
weaknesses are the missing mastery evidence (B1, B2), the backwards prerequisite (B3), the
promise of native review (B4) and the false pro-drop claim (B5). Reviewer B would give PASS
WITH OPEN ITEMS at best while B1–B5 stay open.

---

## 3. Resolution table

| Finding | Decision | What changed | Why |
|---|---|---|---|
| A1 | accepted | Notes §4.3 and §4.4 rule 2: a clitic is split only if the whole form is not a KBBI headword and the stem is one. Added a list of roots that look like clitics and of lexicalised *-nya* words, plus a check comparing the top 2,000 forms before and after splitting. §5 item 11 tracks that check. | Correct: unguarded splitting would mis-rank *sekolah* and *pemerintah* [I]. |
| A2 | accepted | Re-described `pronoun-clitics-ku-mu` and `object-focus` so *ku-*/*kau-* + verb are recognised from B1. Added *kau*/*engkau* recognition to `personal-pronouns`. Narrowed `literary-forms-recognition` to literary markers and pronoun forms. Updated the map header and §6 item 7, and the notes blocks. | *kau* is rank 2 in the subtitle list [V computed by the author]. Songs and captions are A2–B1 feed material. |
| A3 | accepted | `ke-an-nouns` now covers too-X. `shopping-money-vocab` recognises the commonest too-X forms as whole words. Notes blocks updated. | Everyday shop language; recognising the forms as chunks at A2 comes ahead of the B1 affix lesson. |
| A4 | accepted | **Added** B1 grammar `adverbs-dengan-secara-and-se-nya` (prerequisites `adjective-predicates`, `se-prefix-uses`; can-dos b1.grammar and b1.writing), with a notes block. `se-prefix-uses` points to it. Counts are now 221 (grammar 84, B1 47, 201 for level-up). | A real gap (G26). A separate concept keeps `se-prefix-uses` small. |
| A5 | accepted | `juga-and-pun` and `written-focus-particles` (map and notes) now cite EYD V's joined list of fourteen, read today [V]: *adapun*, *andaipun*, *ataupun*, *bagaimanapun*, *biarpun*, *jikapun*, *kalaupun*, *kendatipun*, *maupun*, *meskipun*, *sekalipun*, *sementangpun*, *sungguhpun*, *walaupun*. | Verified at the source. |
| A6 | accepted | `borrowed-affixes` gives the origin of each affix and describes *antar-* as a native bound form taught beside the loans. The id and display name are unchanged. | Correct [I]. |
| A7 | accepted | `address-terms` adds *Om*, *Tante* and neutral *Kak*, and the regional note now places *Bang* in Betawi/Jakarta as well as Malay/Sumatran usage. | Plausible and low-risk; tagged [I] and left open for corpus checking. |
| A8 | **rejected** | No change to the EYD claim. The card keeps *ê* for the schwa, and the notes now say EYD V gives only *ê* [V]. An Okiri-only *é* badge for the mid vowel is kept on the card, labelled as a learner aid *(judgement)*. | EYD V *Huruf Vokal*, read today: "pada huruf e pepet dapat diberikan tanda diakritik (ê)". It gives no *é* or *è*. The reviewer was recalling older rules. |
| A9 | accepted | The B1 table source now reads "KBBI dong *cak*, sih *cak*, deh Jk (Melayu Jakarta) [V 9 Dec 2026]". The notes block was updated to match. The placement text already agreed. | Re-read today: *dong* and *sih* carry "Cakapan", and *deh* carries "Melayu Jakarta". |
| A10 | accepted | The map row now lists *oe*, *dj*, *tj*, *j*, *nj*, *sj*, *ch*, and the notes block matches it. | Map and notes now agree [I]. |
| A11 | accepted | Tamil and Persian added to `loanword-layers`. *seakan-akan* moved to `formal-clause-linking`, and *rupanya*, *tampaknya*, *agaknya* added to `hedging-adverbs`. | Correct [I]. |
| A12 | accepted | `polite-requests` gains the *di-* request or offer (and the prerequisite `di-passive`). Spoken *-lah* added to `discourse-particles`, Jakarta *-an* to `suffix-in-colloquial` (recognised), and *ber-...-an* to `reciprocal-and-rhyming-doubles` (recognised). | Small, real gaps. The new forms are recognition-weighted. |
| A13 | accepted | Replaced with labels: *nanti* as a non-committal deferral; *belum* + *tahu*; *ada* + the problem noun; *bilang* after a third-person subject. Updated in the map row and the notes. | The stricter reading of `can-do.md` §3 wins (see log D1). |
| A14 | partly | UKBI added to the map's reference list as to be read. *ke-an* sign nouns added to `places-town-vocab` for recognition. Map §6 item 5 now records the *setengah* rule as "confirmed [I] by AI reviewer A and the resolver; not checked at a source". | UKBI and the BIPA contents were not read today, so placement still rests on [I] (open item). |
| B1 | accepted | Every non-pronunciation block now has a countable criterion. The resolver added the category default to the 120 blocks that lacked one: grammar 8/10 + 4/5; vocabulary 80% recall + 8/10 clip taps; phrasing 4/5 with frame and register scored; register 8/10; recognition-only 7/10 comprehension. Hand-written criteria were added to the blocks edited for other findings. The §2 preamble states the defaults. | Category defaults are countable and consistent. Blocks can be refined by hand later *(judgement)*. |
| B2 | accepted | The §2 preamble defines feed-path evidence for each category. The 15 recognition-only and Jakarta-form blocks got a **Feed:** line. | As proposed. |
| B3 | accepted | `numbers-time` now has no prerequisite. `numeral-classifiers` needs `no-plural-and-reduplication` and `numbers-time`. Map rows, table cells and notes are updated, and validate.py reports no cycle. | Verified in the implementation list. |
| B4 | accepted | Map §6 now opens with an AI-only statement, and items 1, 2, 8 and 11 were rewritten to rely on AI reviewers plus corpus evidence. The six notes blocks now say "flagged for AI-reviewer and corpus check (§5 item 9)". | The AI-only rule. A grep finds no remaining promise of native review. |
| B5 | accepted | `personal-pronouns` (map and notes) now teaches subject and object omission from A1 (recognised and accepted, with a mastery item). `address-terms` points to it, and the §1 G3 row was corrected. | The claim was false as written. |
| B6 | accepted | §1 now has a list of recognition-only ids for `recognitionOnlyIds` (10 ids, including `titles-and-acronyms-in-the-news`), says `formal-copulas` is productive from B2, and adds "Recognition only" lines. The old-spellings test is now a multiple-choice match. Map §6 item 7 was reworded. | As proposed. |
| B7 | accepted | `formal-clause-linking` row now lists *sehingga* and *oleh karena itu*, and the G18 row was updated. | Verified: grep found no *sehingga* in the map. |
| B8 | accepted | `six-vowels` introduces the aid at A1 and `two-e-sounds` tests it. The S3 row was updated. | As proposed. |
| B9 | accepted | The `complaints-and-problems` prerequisite is now `ter-prefix` (A2) instead of `ke-accidental-colloquial`. The frame accepts accidental *ke-*. | A core can-do should not depend on an optional Jakarta form. |
| B10 | accepted | A1 spelling notes added to `address-terms` (capitals; also in the map row) and `no-plural-and-reduplication` (hyphen), graded as notes, not errors. | As proposed. |
| B11 | accepted | Map header, the "Relation to Malay" section, §6 item 6 and notes §5 item 6 now give 178 shared and 43 Indonesian-only out of 221. The resolver recomputed these today [V computed]. | Verified: `yang-clefts-and-fronting` is in `ms.md`. |
| B12 | accepted | The dead URL is noted and replaced by the legacy page, which the resolver read today [V]. The opensubtitles.org link and the Lison and Tiedemann 2016 citation were added to the credits plan, and "the only list" was reworded. | The resolver re-read the page today and confirmed the quoted request. |
| B13 | accepted | §4.6 now carries the high/medium confidence caveat and a sentence on why the plan departs from vocabulary-frequency-plan §1.3 item 6. | As proposed. |
| B14 | accepted | wordfreq dropped as the C2 fallback. The C2 band may stay under 12k lemmas until the pool captions or a cleared Leipzig corpus fill it (§4.5, §5 item 4). | The reviewer's [V] and [V computed] evidence was accepted; the resolver did not re-open it. |
| B15 | accepted | *nih* and *tuh* pinned at A1 with *ya* and *kan*. *sih*, *dong*, *kok*, *deh* and *lho* stay at B1. | Agrees with the map's variety section. |

**Counts:** 29 findings: 27 accepted, 1 partly (A14), 1 rejected (A8).

---

## 4. Disagreement log

| # | Topic | Positions | Outcome |
|---|---|---|---|
| D1 | Invented-text rule (A13 vs B) | **A:** four frames ("lihat nanti", "ada masalah", "belum tahu", "dia bilang") are full utterances, not labels. **B:** "no invented Indonesian sentences; only labels and short frames". | **Resolved for A.** Two-word clause frames are replaced by label descriptions (word + function). The stricter reading is safer under `can-do.md` §3. |
| D2 | EYD vowel diacritics (A8, rejected) | **A:** EYD gives *é*, *è* and *ê*; the card should use *é* and *ê*. **Resolver:** EYD V *Huruf Vokal* (read today) gives only *ê* for the schwa. | **Rejected on the source.** The card may still show an *é* badge, clearly labelled as an Okiri aid and not EYD *(judgement)*. |
| D3 | Where *ku-*/*kau-* sit (A2 vs the map's recognition policy, and B6) | **Author/map:** literary, C1 recognition only. **A:** needed at B1 for songs and object focus. **B (B6):** keeps `literary-forms-recognition` in the recognition-only list. | **Resolved.** *ku-*/*kau-* recognition moves to B1 inside productive concepts (`pronoun-clitics-ku-mu`, `object-focus`). `literary-forms-recognition` keeps only literary markers and stays recognition-only, so A and B are both satisfied. |
| D4 | Frequency evidence (A1 vs B12) | **B:** the author's ranks and coverage reproduce exactly. **A:** the planned clitic splitter would corrupt those ranks. | **No conflict.** B checked the raw-form figures and A the planned processing. Both stand: raw figures confirmed, splitter guarded. Open until the before/after comparison is run (open item 3). |
| D5 | Mastery criteria (B1): bespoke or default | **B:** one concrete criterion per block, following the better blocks. **Resolver:** category defaults for the 120 blocks that lacked one, and hand-written criteria where blocks were edited. | **Accepted with a method note.** The defaults are countable. Refining them per block is a content-authoring task, not an open major. |
| D6 | *setengah* rule (A14) | **Map §6:** to verify. **A:** correct [I]. **Resolver:** agrees [I]. | **Closed as "confirmed [I] by two AI readers, not at a source".** A grammar or BIPA text read at the source would settle it fully. |

---

## 5. Verdict

**PASS.** No blocker or major finding is open. All nine majors (A1–A4, B1–B5) are fixed in
`docs/curriculum/id.md` and `docs/curriculum/notes/id.md`. The map has 221 concepts and the
notes 221 blocks, and `validate.py` reports OK. Both reviewers were AI, and no native speaker
checked this work.

**Open items** (none is a major; they are logged so they are not hidden):
1. **Upstream rights:** OPUS gives no formal licence for the OpenSubtitles text behind
   FrequencyWords. This is a lawyer question, shared with French Lexique.
2. **Leipzig licence** not verified (anti-bot page; no licence file). **Stanza model
   share-alike** is unsettled; until it is, nlp-id (MIT) is the lemmatiser of record.
3. **Clitic-splitter guard:** the comparison of the top 2,000 forms before and after splitting
   has not been run, and the lemma yield after normalisation is not computed. The C2 band may
   stay under 12k lemmas.
4. **Unread references:** the UKBI and BIPA level contents have not been read, so level
   placement still rests on [I].
5. **KBBI/EYD checks still to do:** *telanjur*/*terlanjur*, the *ke-* hyphen with figures,
   *gabungan kata*, capitals and italics. The joined *pun* list and *ê* were verified today.
6. **[I] claims from the resolution** to check against pool captions when they exist: *Om*,
   *Tante*, *Bang* and *Kak* usage; the *di-* request form; Jakarta *-an*; affix origins
   (*antar-*, Tamil and Persian layers).
7. **Religious and SARA balance** (`everyday-religious-formulas`, `holidays-and-calendar-vocab`,
   `taboo-topics-and-sara`): the author asked both AI reviewers to check this, but neither
   reported on it. The content stays on the never-auto list, and a dedicated AI balance pass is
   still needed.
8. **Index files out of scope:** `docs/curriculum/README.md` (id row) and
   `docs/languages/id.md` still say 202 concepts; the map now has 221.
9. **Malay alignment:** `yang-clefts-and-fronting` is shared with `ms.md`, so the two
   descriptions must agree. The `ms` resolver should reuse the Indonesian-only ids, including
   `adverbs-dengan-secara-and-se-nya`, if it adds the same concepts.
10. **Mastery defaults (D5):** 120 blocks carry category-default criteria; refining them per
    block is content-authoring work.
