# Croatian (hr): reviews, resolution and verdict

**Date:** 9 December 2026 (session 8, languages B). **Files reviewed:**
`docs/curriculum/hr.md` (the map) and `docs/curriculum/notes/hr.md` (the teaching notes), as the
author left them: 226 concepts, 226 notes blocks, `validate.py` OK. Format:
`docs/curriculum/notes/README.md` §4.

**AI only.** Both reviewers and the resolver are AI. **No native speaker checked any of this
work, and none is promised.** Claims about Croatian that nobody opened at a source today are still
[I], and the open items below say which ones matter.

Each reviewer worked without seeing the other's findings. Reviewer A checked linguistic accuracy.
Reviewer B checked learning design, evidence and the frequency-source licence. The resolver checked
each finding on its merits and opened what could be opened today:
- *Hrvatski pravopis* §8.7 *Zarez* at https://pravopis.hr/pravilo/zarez/60/ [V]. It confirms that
  no comma is written when the dependent clause follows the main clause, and that a comma follows a
  dependent clause placed first. Restrictive relatives take no comma; non-restrictive relatives take
  commas. A comma goes before *a*, *ali*, *nego*, *no* and *već*.
- `hr_full.txt` from FrequencyWords (HTTP 200). The resolver counted it [V computed].
- The readiness brief's MMS licence row [V-doc].
- `ConceptTaxonomy.swift`: `productive` comes from `recognitionOnlyIds`.
- The resolver recomputed the mastery-line and vocabulary-size counts that reviewer B reported.

**Result after resolution:**
- The map has 231 concepts (five added); 207 count for level-up. No id was renamed, deleted or
  re-levelled.
- The notes have 231 blocks: one per id, no duplicates, in map order. Every block has a Mastery line.
- `python3 docs/curriculum/validate.py docs/curriculum/hr.md` reports OK.

---

## 1. Reviewer A: linguistic accuracy

Reference inventory as the reviewer recalled it [I]: Barić et al., *Hrvatska gramatika* (HG); IHJJ,
*Hrvatski pravopis* (2013); Croatian-as-a-foreign-language course practice; *Hrvatski B1: opisni
okvir referentne razine B1*. Reviewer A opened no source today and edited no files.

| # | Severity | Finding (summary) | Concept ids |
|---|---|---|---|
| A1 | major | The comma rule is wrong for Croatian. "Commas between clauses" and "commas around relative clauses" are not the norm. No comma is written when a dependent clause follows the main clause. A comma is written after a fronted dependent clause, around non-restrictive relatives, and before *a*, *ali* and *nego*. The `past-conditional` example has a comma the norm does not write. | `capitals-and-punctuation`, `relative-koji`, `past-conditional` |
| A2 | major | *između* is listed with the locative and instrumental, but it takes the genitive. *prema* takes the dative. | `locative-instrumental-full`, `spatial-prepositions`, `dative-case` |
| A3 | major | Jat alternations inside a paradigm are missing: the *vrijeme*/*vremena* and *dijete*/*djeca* types, *re* after a consonant plus *r*, and *lj*/*nj* by jotation. This is the most frequent ijekavian spelling problem. | `ije-je-spelling`, `sound-changes-in-endings`, `orthography-and-norm-points` |
| A4 | major | Placements rest only on Croaticum and courses [I]. No Croatian CEFR reference description is cited (*Hrvatski B1: opisni okvir*). Future II at A2 is early compared with B1 course practice [I]. | `future-ii-in-clauses` |
| A5 | major | The *dj* → *đ* mapping is unsafe. *dj* is correct in *gdje*, *djeca* and *vidjeti*, so a blanket mapping would corrupt top lemmas and mark correct spellings wrong. | `typing-croatian-letters`, `informal-messages` |
| A6 | major | There are invented target-language sentences and clauses: the past-conditional sentence pair, *jesam li dobro shvatio*, *što vi mislite* and capitalised *Imaš li*. | `past-conditional`, `checking-understanding`, `facilitating-a-discussion`, `yes-no-questions` |
| A7 | minor | "*je* dropped after *se*" is stated as fixed, but *se je* is common in Croatian. The *ju je* rule (accusative *je* becomes *ju* before auxiliary *je*) is missing. | `clitic-cluster-order`, `pronoun-case-forms` |
| A8 | minor | The S3 aid shows dictionary marks at A1–A2, but those marks encode pitch accent, which is listening-only from B1. The accent distribution rules are missing. The *pitch-accent-and-meaning* label families are wrong for feminines in -*a* (the *žena* type is nominative singular against genitive plural). | `stress-placement`, `pitch-accent-recognition`, `pitch-accent-and-meaning`, `proclitic-stress-shift` |
| A9 | minor | *ije* as one syllable is scored in map §4 but is feedback-only in notes §3. Two syllables is widespread native speech. | `ije-je-spelling`, `reading-aloud-standard` |
| A10 | minor | `kinship-terms` lists only the colloquial Germanisms *šogor* and *šogorica*. *zet*, *snaha* and the standard affinal set are missing. | `kinship-terms`, `family-vocab` |
| A11 | minor | (a) *ko* and *šta* are not Croatian standard doublets. (b) *unatoč* and *usprkos* are prepositions with the dative, not clause words. | `standard-doublets`, `concessive-clauses` |
| A12 | minor | Two aspect examples are wrong. *dati*/*davati* is not from a prefixed perfective. *uzimati*/*uzeti* is not suppletive; the suppletive type is *reći*/*govoriti*. | `secondary-imperfectives`, `verbal-aspect-pairs` |
| A13 | minor | "Phone numbers said in pairs" is unconfirmed for Croatian. The clock-time trap *pola* + the next hour is missing. | `numbers-time` |
| A14 | minor | The possessive dative and the posture/placement verbs (with the where versus where-to switch) are missing. *što* as the standard relative after *sve*, *ono* and *nešto* is shown as speech only. | `dative-case`, `spatial-prepositions`, `relative-koji` |
| A15 | minor | The dative clitic *si* is called "colloquial", but HG lists it as standard (northern-leaning). | `reflexive-pronoun-sebe` |
| A16 | minor | The map still promises native verification in its header and in §6 items 1, 2, 7 and 10. | — |

**Reviewer A overall:** the core descriptions are sound. A1, A2, A3, A5 and A6 should be fixed
before content generation. No blocker.

## 2. Reviewer B: learning design and evidence

Reviewer B re-opened today [V]: the FrequencyWords README and LICENSE, `hr_50k.txt` (SHA-256 and every
computed figure reproduce), the wordfreq README, the CLASSLA LICENSE and PyPI entry, the UD_Croatian-SET
licence, and ParlaSpeech-HR. B found no dishonest [V] tag and edited no files.

| # | Severity | Finding (summary) | Concept ids / place |
|---|---|---|---|
| B1 | major | Recognition-only concepts are not flagged so the app can read them: 0 of 226 descriptions end "recognition only". MasteryRule would therefore demand production of the aorist and recall of swear words. | aorist, pluperfect, literary tenses, colloquial syntax, archaic forms, strong language, neighbours, dialects, lexical recognition sets |
| B2 | major | Only 35 of 226 blocks state mastery evidence, and the feed path is almost never addressed. | all |
| B3 | major | V2 is claimed, but vocabulary sizes after A1 fall far short of the lemma targets, and ranks 1,001–12,000 outside the themed sets belong to no concept. 23 vocabulary blocks give no rank band. | vocabulary blocks, §4.5 |
| B4 | major | The licence verdict does not hold for the per-file OPUS rebuild the notes prefer. The chain of title (a CC BY-SA grant laid over an unlicensed upstream) is not stated. | §4.1, §4.4, §4.6, §5 Q1 |
| B5 | minor | The database-right caveat (medium confidence) is dropped. | §4.6 |
| B6 | major | `introducing-yourself` grades cases (*iz* + genitive, *u* + locative, age) before those concepts are prerequisites. | `introducing-yourself` |
| B7 | minor | Prerequisite order: `sound-changes-in-endings` comes after the dative and plural that already need it. `names-and-their-cases` lacks `locative-instrumental-full`, and `quantifiers-and-genitive` lacks `food-drink-vocab`. B suggests keeping `capitals-and-punctuation` and `names-and-their-cases` at A2. | A2 rows |
| B8 | minor | The G16, S3 and G18 claims rest on notes text only, not on the map rows. | `time-expressions`, `stress-placement`, `argument-connectors` |
| B9 | minor | The grading of spoken forms contradicts itself between "not accepted in writing" and acceptance in chat. | `high-frequency-spoken-forms`, `informal-messages`, `capitals-and-punctuation` |
| B10 | minor | Typing and spoken-forms concepts are categorised as pronunciation. This is a session-wide consistency question. | `typing-croatian-letters`, `high-frequency-spoken-forms` |
| B11 | minor | Two frames are full clauses: *jesam li dobro shvatio/shvatila* and *ne slažem se*. | `checking-understanding`, `expressing-opinion` |
| B12 | minor | Stale source statements: (1) `hr_full.txt` is reachable; (2) the map §3 table omits FrequencyWords; (3) the MMS CC BY-NC caveat is missing. | §4.1, map §3, notes §3 |
| B13 | minor | Five can-dos are served by only one concept each. | c2.phonology, c1.phonology, b2.online, c2.speaking |

**Reviewer B overall:** the structure is sound and the evidence is honest. The weaknesses are in
learning design. B's verdict was PASS WITH OPEN ITEMS until B1–B4 and B6 are resolved.

---

## 3. Resolution table

| Finding | Decision | What changed | Why |
|---|---|---|---|
| A1 | accepted | Map `capitals-and-punctuation` (row and implementation list) now gives the comma rules as stated. Its source cell cites Pravopis §8.7 [V]. Notes `capitals-and-punctuation` and `relative-koji` give the restrictive/non-restrictive rule [V] and the comma-transfer error. The `past-conditional` sentence is gone (see A6). | Verified today at pravopis.hr §8.7. The reviewer was right on every point. |
| A2 | accepted | "*prema* and *između*" removed from `locative-instrumental-full`. *između* added to the genitive prepositions in `spatial-prepositions` (map and notes). *prema* stays with the dative in the notes. | Correct [I, both reviewer and resolver]. The map was wrong as written. |
| A3 | accepted | `sound-changes-in-endings` (map and notes) now names the jat alternation: *ije* → *je* (the *vrijeme*/*vremena*, *dijete*/*djeca*, *lijep*/*ljepši* types), *re* after consonant + *r*, and *lj*/*nj* by jotation. `ije-je-spelling` points to it, and `orthography-and-norm-points` links *pogreška*/*pogrješka* to the rule. `ije-je-spelling` is now a prerequisite of `sound-changes-in-endings`. | A real gap. Labels only. |
| A4 | accepted | The *Hrvatski B1* reference description is listed under map "Reference descriptions" and §7 as [I, not read]. All Croaticum and course placements are stated as [I] until it is read. "I know of no" was softened to "not checked". `future-ii-in-clauses` (A2 or B1) was added to map §6 item 4, the A2 placement note and notes §5 items 4 and 10. | The fix asked for is done. The substance, placements checked against a read reference, stays open (open item 1). |
| A5 | accepted | Notes §4.4 step 4: diacritic recovery is done only by lexicon look-up, never as a string rule, and the same applies to *c* and *s*. Notes `typing-croatian-letters` and map `typing-croatian-letters` accept *dj* for *đ* only where the target word has *đ*. | Correct: *gdje* and *djeca* are top lemmas. |
| A6 | accepted | Map: "*Imaš li*" became "the verb + li type". The `past-conditional` pair became labels (the *bio bih* + participle type; *da* + perfect). "*bio sam rekao*" became "the *bio sam* + l-participle type". `checking-understanding` uses a *li* question with the l-participle of *shvatiti*, and `expressing-opinion` uses the verb *slagati se*. Notes: the same in `checking-understanding`, `facilitating-a-discussion` (*misliti* with *Vi*) and `expressing-opinion`. | `can-do.md` §3, stricter reading. Fixed formulas (*drago mi je*, *žao mi je*) are kept as citation chunks (log D1). |
| A7 | accepted | `clitic-cluster-order` (map and notes): *je* may drop after *se*, *se je* is common in Croatian, and the *ju je* rule is added. `pronoun-case-forms` notes add *ju* before *je*. | Plausible and low-risk. Tagged [I], open item 6. |
| A8 | accepted | `stress-placement` (map and notes): the A1–A2 aid is a neutral stress mark plus a length macron, faded at B1. The four dictionary diacritics come only with `pitch-accent-recognition` (map and notes). The distribution rule (falling accents initial or on one-syllable words, rising never final) was added to `stress-placement`, `pitch-accent-recognition` and notes §3. `pitch-accent-and-meaning` label families were corrected (neuters: the *sela* type; feminines: the *žena* type). Notes §3 card spec updated. | Consistent with the map's tone policy. Corrections [I]. |
| A9 | accepted | *ije* syllable count is feedback-only in map §4, map `ije-je-spelling`, map and notes `reading-aloud-standard`, and notes §3 and `ije-je-spelling`. One syllable is stated as the orthoepic norm and two syllables as widespread. | The map and notes disagreed. Scoring native-like speech would be unfair. |
| A10 | accepted | `kinship-terms` (map and notes) adds *zet*, *snaha* and *šurjak*, *djever*, *zaova*, *svastika*, *svak*, *jetrva*. *šogor*/*šogorica* are tagged colloquial and widespread, for recognition. Size ~30. | Correct [I]. |
| A11 | accepted | `standard-doublets` (map and notes) is split into true standard doublets and standard-against-colloquial pairs. Map `concessive-clauses` now reads: *iako*, *premda*, *makar* for clauses; *unatoč* and *usprkos* + dative; *unatoč tome što*. | The notes were already right on *unatoč*; the map now agrees. |
| A12 | accepted | `secondary-imperfectives` uses the *prodati*/*prodavati* type, and the notes say *dati*/*davati* is a primary pair. `verbal-aspect-pairs` notes move *uzimati*/*uzeti* to stem change and give the *govoriti*/*reći* type as suppletive. | Correct. |
| A13 | accepted | `numbers-time` (map and notes): phone numbers are read in the groups they are written in, and the notes keep that [I]. Added *pola* + the next hour (the *pola osam* type) and *sat*/*sata*/*sati*. | "In pairs" looked like a transfer from French. The grouping is still [I] (open item 6). |
| A14 | accepted | Possessive dative added to `dative-experiencer` (map and notes). Posture and placement verbs (the *stajati*/*stati*/*staviti*, *sjediti*/*sjesti*, *ležati*/*leći* types) added to `spatial-prepositions` (map and notes), with the prerequisite `verbal-aspect-pairs`. *što* as the standard relative after *sve*/*ono*/*nešto* and clauses added to `relative-koji` (map and notes). | The reviewer allowed re-description instead of a new concept. A separate concept was not needed *(judgement)*. |
| A15 | accepted | Notes `reflexive-pronoun-sebe`: *si* is standard and more frequent in the north, and is accepted in writing [I]. | Avoids penalising a standard form. |
| A16 | accepted | Map header, the "Evidence tags" paragraph and §6 were rewritten. Each item now names the AI-review, source-read or corpus evidence that would settle it. A grep finds no promise of native review in either file. | AI-only rule. |
| B1 | accepted | Sixteen map descriptions now end "recognition only": five grammar, three vocabulary, three register and five pronunciation ids. Each matching notes block has a "**Recognition only.**" mastery line. Notes §1 lists the 16 ids for `recognitionOnlyIds`, and the five grammar ids are flagged as needing the FE-21 exemption (notes §5 item 11). | Verified: `ConceptTaxonomy.swift` sets `productive` from `recognitionOnlyIds`, which today holds only French ids. The Swift entry is outside this task (open item 2). |
| B2 | accepted | A §2 preamble defines the three-part mastery evidence (lesson path, feed path, productive use) and the vocabulary-set rule (80% of lemmas). The resolver added the category default to the 176 blocks with no criterion and a recognition-only line to 16. Every one of the 231 blocks now has a Mastery line. | Recomputed: 191 blocks lacked "mastery" (of which 15 were recognition-only). Defaults are countable; refining them per block is content work (log D6). |
| B3 | accepted | **Added** five vocabulary concepts: `frequent-words-a2`, `-b1`, `-b2`, `-c1`, `-c2`. Each carries its level's untheme'd rank band, with prerequisite chain `everyday-vocab` → a2 → … → c2, can-dos *level*.vocabulary plus listening or reading, and notes blocks. Notes §4.5 names the concept carrying each band. All 52 vocabulary blocks now have a rank band, and the 8 without a size got one *(judgement)*. Counts: 231 concepts, vocabulary 52, 207 for level-up. | Recomputed: the themed sizes after A1 reach only a fraction of the targets. The resolver counted 27 blocks with no rank band (the reviewer counted 23; the difference is in what counts as a band). |
| B4 | accepted | Notes §4.6 gives the licence basis of each option: (1) aggregate FrequencyWords, CC BY-SA 4.0 as declared by the compiler; (2) per-file OPUS rebuild, no licence and counts only. It adds a chain-of-title paragraph and rewords the verdict to "licence declared by the compiler; upstream corpus unlicensed". §4.1, §4.4 step 3 and §5 Q1 point to it. | Correct reading of the notes' own preferred option. |
| B5 | accepted | Notes §4.6 now copies the plan's case-A confidence: high for copyright, medium for database right. Clients receive band shares and "teach next" lists only. | Checked against `vocabulary-frequency-plan.md` §1.2 case A [V-doc]. |
| B6 | accepted | `introducing-yourself` now requires `locative-place`, `genitive-in-chunks`, `imati-and-nema` and `numbers-time` (all A1). The description and the notes say the case slots are taught chunks, graded on meaning first. | Both of B's options were applied. No cycle (validate OK). |
| B7 | partly | `sound-changes-in-endings` now requires `accusative-singular`, `vocative-everyday` and `ije-je-spelling` (A1), and is a prerequisite of `dative-case`, `plurals-and-cases` and `locative-instrumental-full`. The notes say each change is introduced with the case form that triggers it (co-taught). `names-and-their-cases` gained `locative-instrumental-full` and `quantifiers-and-genitive` gained `food-drink-vocab`. `capitals-and-punctuation` and `names-and-their-cases` stay at A2. | B's proposed prerequisites (`genitive-case`, `locative-instrumental-full`) would leave the same problem, because the locative singular also uses sibilarisation (log D5). |
| B8 | accepted | Map rows now name the frequency adverbs (`time-expressions`), the reading aid and its fading (`stress-placement`) and result *tako da* (`argument-connectors`). The §1 table notes this. | As proposed. |
| B9 | accepted | One rule: spoken forms are accepted in speech, chat-style and Talk/Text scene answers, and corrected with the standard form shown in formal-writing tasks. It is stated in map and notes `high-frequency-spoken-forms`, notes `informal-messages` and `standard-doublets`. | Removes the contradiction. |
| B10 | partly | No category change. Logged as a session-wide open item (notes §5 item 12; open item 4). | Changing one map alone would break consistency with cs, pl, sk, tr and vi. B itself asked only for it to be logged. |
| B11 | accepted | Both frames are now labels (see A6). | Same as A6. |
| B12 | accepted | (1) The resolver downloaded `hr_full.txt` (HTTP 200, SHA-256 prefix `da16b6f9931902d0`) and counted it [V computed]. It has 1,517,660 forms and 213,829,154 tokens. The top 8,000 forms cover 84.6%, the top 12,000 87.3%, and the top 50,000 94.7%. 183,938 forms occur at least 20 times, and 10,366 contain Cyrillic. Marker shares match the 50k file. These figures are in notes §4.1 and §4.5. (2) A FrequencyWords row was added to the map §3 table. (3) The MMS CC BY-NC and Omnilingual caveat was added to notes §3. | Fetched and verified today. Lemma yield needs CLASSLA (open item 5). |
| B13 | partly | Tags added: `regional-accents` +c2.phonology, `dialect-pronunciation` +c1.phonology, `polite-disagreement` +b2.online, `self-repair-and-restructuring` +c2.speaking. | `online-tone-and-register` (C1) was not tagged b2.online, and C1 `storytelling-and-anecdote` was not tagged c2.speaking: a concept serving a can-do of another level would be misleading (log D7). |

**Counts:** 29 findings: 26 accepted, 3 partly (B7, B10, B13), 0 rejected.

---

## 4. Disagreement log

| # | Topic | Positions | Outcome |
|---|---|---|---|
| D1 | Invented-text rule (A6 and B11) | **A:** the past-conditional pair, *jesam li dobro shvatio*, *što vi mislite* and *Imaš li* are constructed; fixed formulas can stay. **B:** *jesam li dobro shvatio* and *ne slažem se* are borderline; open frames ending in *da* are fine. | **Resolved:** the union of both lists is turned into labels, including *slažem se* in the map and the *bio sam rekao* pluperfect form. Fixed formulas (*drago mi je*, *žao mi je*, *laku noć*) and open frames (*mislim da*, *nadam se da*) stay as citation chunks. Both reviewers accept this split. |
| D2 | A2 load (author Q4) | **Author:** maybe move `capitals-and-punctuation` and `names-and-their-cases` to B1. **B:** keep both at A2 (A2 writing and online can-dos; names recognition-first). **A:** no position. | **Resolved for B:** both stay at A2. No re-levelling. |
| D3 | The S3 reading aid (A8 and B8) | **A:** dictionary marks encode tone, so not at A1–A2. **B:** the S3 claim is in the notes only, not in the map row. | **No conflict; both applied.** The map row now names a neutral stress mark and macron at A1–A2, faded at B1. The dictionary marks start at B1. |
| D4 | Frequency normalisation (A5 and B's reproduction) | **B:** the author's raw-form figures all reproduce. **A:** the planned *dj* → *đ* step would corrupt lemmas. | **No conflict.** B checked the raw counts and A the planned processing. Both stand: figures confirmed, recovery limited to lexicon look-up. |
| D5 | Where the sound-change rule sits (B7) | **B:** make it depend on `genitive-case` and `locative-instrumental-full`, and make `dative-case` depend on it. **Resolver:** the locative singular (the *ruci* type) and the vocative already need the rule, so that order only moves the problem. | **Resolver's variant:** the rule depends only on A1 concepts and comes before the dative, the locative and the plural, introduced change by change (co-taught). Validate reports no cycle. **Open** only in the sense that a course-order source (the B1 reference description) could prefer otherwise. |
| D6 | Mastery criteria (B2): bespoke or default | **B:** one concrete three-part line per block, after the 35 good ones. **Resolver:** category defaults for the 176 blocks with no criterion, and hand-written lines kept or added where blocks were edited. | **Accepted with a method note.** The defaults are countable. Refining per block is content-authoring work, not an open major. |
| D7 | Can-do redundancy (B13) | **B:** also tag `online-tone-and-register` b2.online and storytelling concepts c2.speaking. **Resolver:** those would cross levels. | **Partly applied.** Four same-level tags added. The two cross-level tags were not; coverage already passes. |
| D8 | Phone numbers (A13) | **Author:** said in pairs. **A:** unconfirmed; read in written groups [I]. | **Changed to A's wording, still [I].** Open: an observation of Croatian service recordings or a style guide would settle it (open item 6). |
| D9 | `future-ii-in-clauses` level (A4) | **Map:** A2. **A:** B1 in course practice [I]. **B:** no position. | **Open:** stays at A2 until the *Hrvatski B1* reference description or Croaticum syllabi are read (open item 1). |
| D10 | *se je* and *si* (A7, A15) | **Author:** *je* drops after *se*; *si* is colloquial. **A:** *se je* is common and *si* is standard in Croatian [I]. | **Changed to A's position, still [I]** (both readers from memory). Open: HG or HJP read at a source (open item 6). |
| D11 | Typing concept category (B10) | **Map:** pronunciation. **B:** not about sounds; consistency question across the session. | **Open:** an owner decision across all maps (open item 4). |

---

## 5. Verdict

**PASS WITH OPEN ITEMS.**
- Every finding was decided on its merits, and the file changes are made. Both reviewers were AI,
  and **no native speaker checked this work.**
- Every blocker and every major (A1–A6, B1–B4, B6) is fixed in `docs/curriculum/hr.md` and
  `docs/curriculum/notes/hr.md` as far as these two files can fix it.
- The map has 231 concepts, the notes have 231 blocks, and `validate.py` reports OK.
- Two items stay open because their substance lies outside these files or depends on a source not
  read today: the placement check behind A4, and the app-side flag behind B1. They are open items 1
  and 2.

**Open items:**
1. **Placements unchecked against a Croatian reference inventory** (A4 residual; major). Read
   *Hrvatski B1: opisni okvir referentne razine B1* and Croaticum syllabi. Settles the cases-in-chunks
   approach at A1, aspect at A2 and `future-ii-in-clauses` (A2 or B1).
2. **Recognition-only flag in the app** (B1 residual; major until done). Add the 16 ids of notes §1
   to `ConceptTaxonomy.recognitionOnlyIds`, and get the FE-21 owner exemption for the five grammar
   ids. This is Swift, outside this task.
3. **Frequency source decision** (owner). Choose between the subtracted aggregate FrequencyWords list
   (CC BY-SA 4.0 declared by the compiler) and a per-file OPUS rebuild (no licence; counts only).
   About 10% neighbour contamination is confirmed in both the 50k and full files [V computed].
   Upstream chain of title is a lawyer question. The CLASSLA model licence and the Leipzig terms are
   still unread.
4. **Category of typing concepts** across all maps (B10), a session-wide owner decision.
5. **Lemma yield** of `hr_full.txt` for the C2 band, computed when CLASSLA runs. Sizes of the five
   `frequent-words-*` concepts are fixed then.
6. **Points confirmed only from memory [I] by AI readers:** *se je* against dropped *je*; *si* as
   standard; the possessive dative; *ko*/*šta* status; phone-number grouping; the affinal kinship
   set; the *sela*/*žena* length families; the accent distribution rule. Reading HG or HJP at a
   source would settle each.
7. **Counts elsewhere:** `docs/curriculum/README.md` and `docs/languages/hr.md` still say 211
   concepts. The README's hr recognition-only list is now true for its three ids but incomplete
   (16 ids). Both files are outside this task.
8. **TTS pitch accent:** no native listener exists. AI listening checks plus vendor comparison stand
   in, and this is an accepted risk.
