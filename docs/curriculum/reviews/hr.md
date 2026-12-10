# Croatian (hr): reviews, resolution and the disagreement log

```gate
language: hr
reviewer_a: workflow reviewA:hr 2026-12-09 (linguistic accuracy; session 8 interim review pass)
reviewer_b: workflow reviewB:hr 2026-12-09 (pedagogy, completeness and evidence; session 8 interim review pass)
independent: yes
findings_a: 16
findings_b: 13
applied: 28
rejected: 0
owner: 1
open: 0
evidence_pass: 2026-12-09
evidence_sources_fetched: 17
evidence_sources_unreachable: 3
evidence_tags_upgraded: 10
evidence_claims_corrected: 5
q2_check: 5 sampled, 0 errors, upgrades stand
```

**Date:** 9 December 2026 (session 8, languages B). **Files reviewed:** `docs/curriculum/hr.md` (the map)
and `docs/curriculum/notes/hr.md` (the teaching notes, which then held the completeness check, the
pronunciation notes and the frequency plan), as the author left them: 226 concepts, 226 notes
blocks, `validate.py` OK. Interim format: `docs/curriculum/notes/README.md` §4. Migrated the same day
to `docs/languages/STANDARD.md` §2.6: the findings are unchanged; the tables now carry file, severity
and outcome columns, and every item the interim log left "open" is an `owner` row here and an item in
the map's "Judgement calls to verify" (11–18, plus 4).

**Independence.** Each reviewer was a separate agent run with only the language's files, the interim
standard and the cited references, and worked without seeing the other's findings. Reviewer A checked
linguistic accuracy; reviewer B checked learning design, evidence and the frequency-source licence.
The resolver (the author agent) checked each finding on its merits. The interim file did not record
run ids, so the reviewer labels above are workflow labels with the date.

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

**Outcome legend:** `applied` (the change is made; "residual" names an owner row for what these files
cannot settle), `rejected (see log)`, `owner`. No finding was rejected. No finding was a blocker: the
interim verdict was PASS WITH OPEN ITEMS (below), so no blocker had to be resolved in the migration.

## Reviewer A (linguistic accuracy)

Reference inventory as the reviewer recalled it [I]: Barić et al., *Hrvatska gramatika* (HG); IHJJ,
*Hrvatski pravopis* (2013); Croatian-as-a-foreign-language course practice; *Hrvatski B1: opisni
okvir referentne razine B1*. Reviewer A opened no source and edited no files.

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | hr.md, notes/hr.md | `capitals-and-punctuation`, `relative-koji`, `past-conditional` | major | The comma rule is wrong for Croatian. "Commas between clauses" and "commas around relative clauses" are not the norm. No comma is written when a dependent clause follows the main clause. A comma is written after a fronted dependent clause, around non-restrictive relatives, and before *a*, *ali* and *nego*. The `past-conditional` example has a comma the norm does not write. | applied |
| A2 | hr.md, notes/hr.md | `locative-instrumental-full`, `spatial-prepositions`, `dative-case` | major | *između* is listed with the locative and instrumental, but it takes the genitive. *prema* takes the dative. | applied |
| A3 | hr.md, notes/hr.md | `ije-je-spelling`, `sound-changes-in-endings`, `orthography-and-norm-points` | major | Jat alternations inside a paradigm are missing: the *vrijeme*/*vremena* and *dijete*/*djeca* types, *re* after a consonant plus *r*, and *lj*/*nj* by jotation. This is the most frequent ijekavian spelling problem. | applied |
| A4 | hr.md | `future-ii-in-clauses` | major | Placements rest only on Croaticum and courses [I]. No Croatian CEFR reference description is cited (*Hrvatski B1: opisni okvir*). Future II at A2 is early compared with B1 course practice [I]. | applied (residual: owner, log O1) |
| A5 | hr.md, notes/hr.md (now frequency/hr.md Build) | `typing-croatian-letters`, `informal-messages` | major | The *dj* → *đ* mapping is unsafe. *dj* is correct in *gdje*, *djeca* and *vidjeti*, so a blanket mapping would corrupt top lemmas and mark correct spellings wrong. | applied |
| A6 | hr.md, notes/hr.md | `past-conditional`, `checking-understanding`, `facilitating-a-discussion`, `yes-no-questions` | major | There are invented target-language sentences and clauses: the past-conditional sentence pair, *jesam li dobro shvatio*, *što vi mislite* and capitalised *Imaš li*. | applied |
| A7 | hr.md, notes/hr.md | `clitic-cluster-order`, `pronoun-case-forms` | minor | "*je* dropped after *se*" is stated as fixed, but *se je* is common in Croatian. The *ju je* rule (accusative *je* becomes *ju* before auxiliary *je*) is missing. | applied (residual: owner, log D10) |
| A8 | hr.md, notes/hr.md (now phonology/hr.md) | `stress-placement`, `pitch-accent-recognition`, `pitch-accent-and-meaning`, `proclitic-stress-shift` | minor | The S3 aid shows dictionary marks at A1–A2, but those marks encode pitch accent, which is listening-only from B1. The accent distribution rules are missing. The *pitch-accent-and-meaning* label families are wrong for feminines in -*a* (the *žena* type is nominative singular against genitive plural). | applied |
| A9 | hr.md, notes/hr.md (now phonology/hr.md) | `ije-je-spelling`, `reading-aloud-standard` | minor | *ije* as one syllable is scored in map §4 but is feedback-only in notes §3. Two syllables is widespread native speech. | applied |
| A10 | hr.md, notes/hr.md | `kinship-terms`, `family-vocab` | minor | `kinship-terms` lists only the colloquial Germanisms *šogor* and *šogorica*. *zet*, *snaha* and the standard affinal set are missing. | applied |
| A11 | hr.md, notes/hr.md | `standard-doublets`, `concessive-clauses` | minor | (a) *ko* and *šta* are not Croatian standard doublets. (b) *unatoč* and *usprkos* are prepositions with the dative, not clause words. | applied |
| A12 | hr.md, notes/hr.md | `secondary-imperfectives`, `verbal-aspect-pairs` | minor | Two aspect examples are wrong. *dati*/*davati* is not from a prefixed perfective. *uzimati*/*uzeti* is not suppletive; the suppletive type is *reći*/*govoriti*. | applied |
| A13 | hr.md, notes/hr.md | `numbers-time` | minor | "Phone numbers said in pairs" is unconfirmed for Croatian. The clock-time trap *pola* + the next hour is missing. | applied (residual: owner, log D8) |
| A14 | hr.md, notes/hr.md | `dative-case`, `spatial-prepositions`, `relative-koji` | minor | The possessive dative and the posture/placement verbs (with the where versus where-to switch) are missing. *što* as the standard relative after *sve*, *ono* and *nešto* is shown as speech only. | applied |
| A15 | notes/hr.md | `reflexive-pronoun-sebe` | minor | The dative clitic *si* is called "colloquial", but HG lists it as standard (northern-leaning). | applied (residual: owner, log D10) |
| A16 | hr.md | — | minor | The map still promises native verification in its header and in §6 items 1, 2, 7 and 10. | applied |

**Reviewer A overall:** the core descriptions are sound. A1, A2, A3, A5 and A6 should be fixed
before content generation. No blocker.

## Reviewer B (pedagogy and completeness)

Reviewer B re-opened [V]: the FrequencyWords README and LICENSE, `hr_50k.txt` (SHA-256 and every
computed figure reproduce), the wordfreq README, the CLASSLA LICENSE and PyPI entry, the UD_Croatian-SET
licence, and ParlaSpeech-HR. B found no dishonest [V] tag and edited no files.

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| B1 | hr.md, notes/hr.md | aorist, pluperfect, literary tenses, colloquial syntax, archaic forms, strong language, neighbours, dialects, lexical recognition sets | major | Recognition-only concepts are not flagged so the app can read them: 0 of 226 descriptions end "recognition only". MasteryRule would therefore demand production of the aorist and recall of swear words. | applied (residual: owner, log O2) |
| B2 | notes/hr.md | all | major | Only 35 of 226 blocks state mastery evidence, and the feed path is almost never addressed. | applied |
| B3 | hr.md, notes/hr.md (now frequency/hr.md) | vocabulary blocks, §4.5 | major | V2 is claimed, but vocabulary sizes after A1 fall far short of the lemma targets, and ranks 1,001–12,000 outside the themed sets belong to no concept. 23 vocabulary blocks give no rank band. | applied |
| B4 | notes/hr.md (now frequency/hr.md) | §4.1, §4.4, §4.6, §5 Q1 | major | The licence verdict does not hold for the per-file OPUS rebuild the notes prefer. The chain of title (a CC BY-SA grant laid over an unlicensed upstream) is not stated. | applied (residual: owner, log O3) |
| B5 | notes/hr.md (now frequency/hr.md) | §4.6 | minor | The database-right caveat (medium confidence) is dropped. | applied |
| B6 | hr.md, notes/hr.md | `introducing-yourself` | major | `introducing-yourself` grades cases (*iz* + genitive, *u* + locative, age) before those concepts are prerequisites. | applied |
| B7 | hr.md | A2 rows | minor | Prerequisite order: `sound-changes-in-endings` comes after the dative and plural that already need it. `names-and-their-cases` lacks `locative-instrumental-full`, and `quantifiers-and-genitive` lacks `food-drink-vocab`. B suggests keeping `capitals-and-punctuation` and `names-and-their-cases` at A2. | applied (partly; variant, log D5) |
| B8 | hr.md | `time-expressions`, `stress-placement`, `argument-connectors` | minor | The G16, S3 and G18 claims rest on notes text only, not on the map rows. | applied |
| B9 | hr.md, notes/hr.md | `high-frequency-spoken-forms`, `informal-messages`, `capitals-and-punctuation` | minor | The grading of spoken forms contradicts itself between "not accepted in writing" and acceptance in chat. | applied |
| B10 | hr.md | `typing-croatian-letters`, `high-frequency-spoken-forms` | minor | Typing and spoken-forms concepts are categorised as pronunciation. This is a session-wide consistency question. | owner (log D11, O4) |
| B11 | hr.md, notes/hr.md | `checking-understanding`, `expressing-opinion` | minor | Two frames are full clauses: *jesam li dobro shvatio/shvatila* and *ne slažem se*. | applied |
| B12 | hr.md, notes/hr.md (now frequency/hr.md, phonology/hr.md) | §4.1, map §3, notes §3 | minor | Stale source statements: (1) `hr_full.txt` is reachable; (2) the map §3 table omits FrequencyWords; (3) the MMS CC BY-NC caveat is missing. | applied |
| B13 | hr.md | c2.phonology, c1.phonology, b2.online, c2.speaking | minor | Five can-dos are served by only one concept each. | applied (partly, log D7) |

**Reviewer B overall:** the structure is sound and the evidence is honest. The weaknesses are in
learning design. B's verdict was PASS WITH OPEN ITEMS until B1–B4 and B6 are resolved (all applied).

## Disagreement log

Every point where the reviewers disagreed or the resolver chose a variant (D1–D11), and every item
the interim verdict left open (O1–O9, O9 added in the migration). No finding was rejected, so no row
records a rejection. Status is `resolved` or `owner`; none is open.

| # | topic | reviewer A | reviewer B | resolution | reason | status |
|---|---|---|---|---|---|---|
| D1 | Invented-text rule (A6 and B11) | The past-conditional pair, *jesam li dobro shvatio*, *što vi mislite* and *Imaš li* are constructed; fixed formulas can stay | *jesam li dobro shvatio* and *ne slažem se* are borderline; open frames ending in *da* are fine | The union of both lists is turned into labels, including *slažem se* in the map and the *bio sam rekao* pluperfect form; fixed formulas (*drago mi je*, *žao mi je*, *laku noć*) and open frames (*mislim da*, *nadam se da*) stay as citation chunks | Both reviewers accept this split | resolved |
| D2 | A2 load (author Q4) | No position | Keep `capitals-and-punctuation` and `names-and-their-cases` at A2 (A2 writing and online can-dos; names recognition-first) | Both stay at A2; no re-levelling | Author had asked whether to move them to B1; B's reasons hold | resolved |
| D3 | The S3 reading aid (A8 and B8) | Dictionary marks encode tone, so not at A1–A2 | The S3 claim is in the notes only, not in the map row | No conflict; both applied: the map row names a neutral stress mark and macron at A1–A2, faded at B1; the dictionary marks start at B1 | The two findings are compatible | resolved |
| D4 | Frequency normalisation (A5 and B's reproduction) | The planned *dj* → *đ* step would corrupt lemmas | The author's raw-form figures all reproduce | No conflict: figures confirmed, diacritic recovery limited to lexicon look-up (`frequency/hr.md`, Build step 4) | B checked raw counts, A the planned processing | resolved |
| D5 | Where the sound-change rule sits (B7) | No position | Make it depend on `genitive-case` and `locative-instrumental-full`, and make `dative-case` depend on it | Resolver's variant: the rule depends only on A1 concepts and comes before the dative, locative and plural, introduced change by change (co-taught); validate reports no cycle | The locative singular and the vocative already need the rule, so B's order only moves the problem; a course-order source (the B1 reference description) could prefer otherwise, so the owner checks it with map judgement call 4 (was "open" in the interim log) | owner |
| D6 | Mastery criteria (B2): bespoke or default | No position | One concrete three-part line per block, after the 35 good ones | Category defaults for the 176 blocks with no criterion; hand-written lines kept or added where blocks were edited | The defaults are countable; refining per block is content-authoring work, not an open major | resolved |
| D7 | Can-do redundancy (B13) | No position | Also tag `online-tone-and-register` b2.online and storytelling concepts c2.speaking | Four same-level tags added; the two cross-level tags not added | A concept serving a can-do of another level would mislead; coverage already passes | resolved |
| D8 | Phone numbers (A13) | Unconfirmed; read in the written groups [I] | No position | Changed to A's wording, still [I] | An observation of Croatian service recordings or a style guide would settle it; map judgement call 15 (was "open") | owner |
| D9 | `future-ii-in-clauses` level (A4) | B1 in course practice [I] | No position | Stays at A2 until the *Hrvatski B1* reference description or Croaticum syllabi are read | Placement needs a read reference; map judgement call 4 (was "open") | owner |
| D10 | *se je* and *si* (A7, A15) | *se je* is common and *si* is standard in Croatian [I] | No position | Changed to A's position, still [I] (both readers from memory) | HG or HJP read at a source settles it; map judgement call 15 (was "open") | owner |
| D11 | Typing concept category (B10) | No position | Not about sounds; a consistency question across the session | No category change in one map alone | An owner decision across all maps; map judgement call 13 (was "open") | owner |
| O1 | Placements unchecked against a Croatian reference inventory (A4 residual; major) | Placements rest on Croaticum and courses [I] | No position | Fix applied (all placements tagged [I]; reference description listed as not read) | Read *Hrvatski B1: opisni okvir* and Croaticum syllabi; settles cases-in-chunks at A1, aspect at A2, `future-ii-in-clauses`; map judgement call 4 | owner |
| O2 | Recognition-only flag in the app (B1 residual) | No position | 0 of 226 descriptions ended "recognition only" | 16 descriptions now end "recognition only"; the Swift list and the FE-21 exemption are outside these files | Swift change and owner exemption; map judgement call 11 | owner |
| O3 | Frequency source decision (B4 residual) | No position | The licence verdict does not hold for the per-file OPUS rebuild | Licence basis stated per option; `frequency/hr.md` names option 1 (aggregate, CC BY-SA 4.0) as the primary for the gate, option 2 as an internal cross-check | Option choice, chain of title (lawyer question), CLASSLA model licence and Leipzig terms are the owner's; map judgement call 12 | owner |
| O4 | Category of typing concepts (B10) | No position | Typing and spoken forms are not pronunciation | Logged, no change (see D11) | Session-wide owner decision; map judgement call 13 | owner |
| O5 | Lemma yield of `hr_full.txt` (B12 residual) | No position | Stale source statements | `hr_full.txt` counted; lemma yield needs CLASSLA | Computed when CLASSLA runs; sizes of the `frequent-words-*` concepts fixed then; map judgement call 14 | owner |
| O6 | Points confirmed only from memory (A7, A13, A15, A10, A8, A11 residuals) | *se je*, *si*, possessive dative, *ko*/*šta*, phone grouping, affinal kinship set, *sela*/*žena* families, accent distribution [I] | No position | All applied as A stated, still [I] | A read of HG or HJP at a source settles each; map judgement call 15 | owner |
| O7 | Counts elsewhere | No position | No position | `docs/curriculum/README.md` and `docs/languages/hr.md` still say 211 concepts (now 232) | Files outside this task; map judgement call 16 | owner |
| O8 | TTS pitch accent | No position | No position | No native listener; AI listening checks plus vendor comparison stand in | Accepted risk pending the owner; map judgement call 17 | owner |
| O9 | `adverbs-from-adjectives` (migration) | Not reviewed | Not reviewed | Added in the migration for the `g-adverbs` domain (STANDARD §3.3); checked by the post-migration reviewer C (row C1 below): forms, prerequisites and A2 placement hold, no change | Reviewer C did the check this row asked for; the forms stay [I] (HG not opened); map judgement call 18 marked resolved | resolved |
| E1 | Stress "never final" and the proclitic shift (evidence pass) | Distribution taken from memory [I] | No position | Changed to "generally" and "rarely final" in the map, notes and phonology; the proclitic shift is kept as a recognition-only item and flagged as almost absent from Croatian idioms in the cited source | Wikipedia Serbo-Croatian phonology (tabulating Landau et al. 1999), read 2026-12-09: "rarely on the last syllable", falling tone "generally" on monosyllables and first syllables, proclitic shift "almost absent from Croatian Neo-Shtokavian idioms"; no concept id or level changed | resolved |

## Resolution table (interim, kept)

What the resolver changed for each finding, as recorded on 9 December 2026 (decisions: accepted /
partly / rejected). Section numbers refer to the interim notes: §1 is now the map's completeness
checklist, §3 `phonology/hr.md`, §4 `frequency/hr.md`.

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

## Verdict (interim, kept)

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

## Post-review changes (migration)

Substantive changes made in the migration to `docs/languages/STANDARD.md` on 9 December 2026, which
neither reviewer saw. Each is AI work, unreviewed, and listed so the next independent pass can check
it.

1. **New concept `adverbs-from-adjectives`** (A2 grammar; map row, implementation list, A2 bullets,
   counts 231 → 232 and 207 → 208 for level-up; notes entry). The universal domain `g-adverbs` of
   STANDARD §3.3 had no concept. Forms HG [I]. Owner row O9, map judgement call 18.
2. **Completeness checklist in the map:** the coverage block (every STANDARD §3.3 domain; `g-mood-full`
   and `g-causative` marked n/a with reasons; four `specific` rows) and the interim G/P/V/R/S table
   moved from the notes. No `late:` notes were needed.
3. **Notes in five fields:** Pitfalls written new for 138 concepts whose blocks had no "Typical
   errors" line (tagged "[I; written in the STANDARD migration]"); Use taken from the map description
   for 74 concepts and Form for 7 (tagged [V-doc]); Sources composed from each map row's source cell.
   Teach and prove keeps the reviewed Teach and test, Scoring and Mastery text unchanged.
4. **`phonology/hr.md`:** the IPA vowel and consonant tables, the allophone list, the pitch-accent
   description and the *ije* status note, all from a secondary source read today (Wikipedia
   "Serbo-Croatian phonology", citing Landau et al. 1999) [V, secondary]; a Minimal pairs field for
   all 24 pronunciation concepts (labels, single words from the map, or [I]); three "not measured"
   speech-technology bullets.
5. **`frequency/hr.md`:** the CC BY-SA 4.0 legal code and the FrequencyWords README re-read with curl
   today [V]; `hr_50k.txt` re-downloaded at the pinned commit and its hash confirmed [V computed];
   **build option 1 (the aggregate list, CC BY-SA 4.0) named as the primary**, because the per-file
   OPUS rebuild has no licence and cannot be a primary under the standard's licence rule; option 2
   kept as an internal cross-check and the choice left to the owner (O3); band edges proposed (the
   French edges); hand-pinned lists named.
6. **Map:** a migration revision note in the header; references to "notes §4" now point to
   `frequency/hr.md`; judgement calls 11–18 added for the owner rows.
7. **Log statuses:** D5, D8, D9, D10 and D11 were "open" or partly open in the interim log; they are
   `owner` rows now, with the same substance.

## Post-migration check (reviewer C)

**Who and what.** A third independent AI checker (workflow label "reviewer C", 9 December 2026;
lens: linguistic accuracy and evidence honesty) checked only the material listed under "Post-review
changes (migration)" above. It did not see the reviewer A or B runs; it read STANDARD §2, this
section and the five hr files. **AI only; no native speaker checked this.** What it checked:
- the new concept `adverbs-from-adjectives` (map row, implementation list, coverage row, notes entry);
- 138 migration-written Pitfalls read in full, with every grammar entry among them
  (`literary-and-archaic-forms`, `stylistic-word-order`, `orthography-and-norm-points`, plus the
  new concept) and at least 40 vocabulary, phrasing and register entries checked claim by claim;
  the 7 migration Form lines and a sample of the 74 map-copied Use lines (copies of the map, no new claims);
- `phonology/hr.md`: the vowel and consonant tables, allophones, pitch-accent statements and all 24
  Minimal pairs fields, re-checked against the cited secondary source (the Wikipedia
  "Serbo-Croatian phonology" wikitext, fetched with curl today [V, secondary]);
- `frequency/hr.md`: primary unchanged (FrequencyWords 2018, CC BY-SA 4.0 for content; the
  migration only named build option 1 explicitly). Re-checked today with curl [V]: the licence URL
  `https://creativecommons.org/licenses/by-sa/4.0/legalcode.en` returns HTTP 200, is the
  Attribution-ShareAlike 4.0 International legal code and contains no NonCommercial or NoDerivatives
  term, so `commercial_use: yes` and `share_alike: yes` are accurate for the declared grant (the
  upstream chain-of-title caveat stays, O3); the README "License" section still reads "CC-by-sa-4.0
  for content."; `hr_50k.txt` at the pinned commit has SHA-256 prefix `725f57e0bd122f46`, 50,000
  lines, 630,560 bytes; recomputed: 202,438,751 tokens, top 1,000 forms 72.1%, top 5,000 85.8%,
  19 Cyrillic forms, *hiljada*/*tisuća* 12.3%, *voz*/*vlak* 11.8% [V computed]; band edges equal
  the French `TargetLanguageConfig.swift` edges [V-doc].

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| C1 | hr.md, notes/hr.md | `adverbs-from-adjectives` | minor | Checked: adverb = neuter singular in -*o*/-*e* (*dobro*, *loše*), -*ski*/-*čki* adverbs equal to the adjective form (*hrvatski*), comparative adverbs (*bolje*, *više*, *brže*), *naj*- superlative, the *hladno je* predicate type: all correct [I]. Prerequisites `adjective-agreement` (A1) and `comparative-superlative` (A2) are sensible; A2 placement fits. Pitfalls (agreeing adjective for the adverb; *bolji* for *bolje*; suffix hunting by Romance speakers) are plausible and tagged [I]. No change; O9 resolved. | applied (no change needed) |
| C2 | notes/hr.md | `invitations-and-arrangements` (Pitfalls) | major | False claim: "u with the hour" was given as an error, but *u* + clock time (the *u osam* type) is the normal Croatian form. Rewritten: the place left in the nominative after *u*/*na*, and the clock-time noun after *u* in the wrong form. | applied |
| C3 | notes/hr.md | `body-vocab` (Pitfalls) | minor | *ruke* is the regular nominative plural of *ruka*; its irregularity is the genitive plural *ruku*. "Dative or accusative experiencer" for pain: the *boli me* frame takes the accusative. Both corrected. | applied |
| C4 | notes/hr.md | `expressing-opinion` (Pitfalls) | minor | Wrong native-language claim: es, pt-BR and fr use the indicative after an affirmative "I think that", so "subjunctive transfer after *mislim da*" was wrong. Rewritten to the negated opinion verb, where those languages use the subjunctive [I]. | applied |
| C5 | notes/hr.md | `professional-writing-register`, `formal-register` (Pitfalls) | minor | *Lijep pozdrav* was called an error in formal emails; it is a common close in work emails [I]. Narrowed to closing an official letter to an institution, where *S poštovanjem* is expected; *Bok*/*ćao* kept as the error. | applied |
| C6 | notes/hr.md | `spoken-fillers` (Pitfalls) | minor | *kaj* is the Kajkavian pronoun for *što*, not a filler. Reworded as a regional word. | applied |
| C7 | notes/hr.md | `introducing-yourself` (Pitfalls) | minor | "my name is" translated word for word was called wrong, but the literal frame is possible Croatian, only less usual than *zovem se* [I]. Softened. | applied |
| C8 | notes/hr.md | `word-building` (Pitfalls) | minor | -*ist* and -*ment* were given as wrongly transferred suffixes, but Croatian has many established loans in both. Replaced with en -*ness*, -*ity* as the analogy example. | applied |
| C9 | phonology/hr.md | `pitch-accent-recognition` (Minimal pairs) | minor | "The four accents on one word's forms" listed only three forms. Added the fourth from the same source, *lȍnācā* (genitive plural, short falling), and labelled each accent [V, secondary: re-read today]. | applied |
| C10 | phonology/hr.md | Inventory, allophones, Minimal pairs | minor | Checked against the source: 5 vowels with length, 25 consonants, the retroflex and alveolo-palatal series, the allophones (incl. "retracted" *š*/*ž* before *ć*/*đ*, the source's wording), the pitch-accent statements, *kȓv* as syllabic *r*, and the *grad* city/hail length pair [I]. Every Minimal pairs field is a label, an alternation inside one word, or a real single word; no field claims a minimal pair that is not one. No change. | applied (no change needed) |
| C11 | frequency/hr.md | gate, Sources | minor | Primary unchanged; licence and commercial-use claims accurate; pinned hash and figures reproduce (see above). No change. | applied (no change needed) |

**Other Pitfalls checked with no finding** (sample): `numbers-time` (*sat*/*sata*/*sati*, *pola* +
next hour), `food-drink-vocab` (genitive singular of mass nouns), `clothing-vocab` (*hlače*,
*naočale*), `places-town-vocab` (*na pošti*, *u ljekarni*), `days-months-seasons` (Latin month names
of the neighbours, ordinal full stop), `travel-transport-vocab` (bare instrumental, *voz*/*vlak*),
`health-vocab`, `leisure-sports-vocab` (accusative after *igrati*), `feelings-vocab` (dative *žao mi
je*), `nature-and-animals-vocab` (*na otoku*), `kinship-terms` (*stric*/*ujak*), `relaying-the-main-point`
and `relaying-detailed-arguments` (no backshift), `cause-and-consequence` (*zato*/*zato što*),
`hopes-plans-ambitions` (*volio*/*voljela bih*, *nadam se da*), `reformulating` (*odnosno*),
`society-politics-vocab` (unicameral Sabor), `dialect-pronunciation` (ikavian *mliko*, *dite*),
`literary-and-archaic-forms`, `stylistic-word-order`, `orthography-and-norm-points` (*neću*/*ne ću*).
All remain [I] (AI reader from memory).

**Counts.** 11 rows: 8 changes applied, 3 checks with no change; 0 rejected, 0 owner, 0 open. No id
renamed, deleted or re-levelled; no example sentence added. Changed blocks carry "corrected in the
post-migration check" in their tag. The gate block counts cover reviewers A and B and are unchanged.

## Evidence pass (sources fetched)

Evidence pass of 9 December 2026 (STANDARD §2.6). Tags were upgraded only where the passage was read; a
fetched page that did not state a claim left the tag at `[I]`. The Croatian Handbook illustration
(Landau et al. 1999) has no open copy, so its inventory is still checked through the Wikipedia page
that tabulates it.

| # | source | URL | result | claims checked | upgraded | corrected |
|---|---|---|---|---|---|---|
| 1 | Serbo-Croatian phonology (tabulates Landau, Lončarić, Horga & Škarić 1999) | https://en.wikipedia.org/wiki/Serbo-Croatian_phonology | fetched 2026-12-09 (three reads) | vowels and length, 25 consonants and IPA rows, allophones, *ije* dispute, pitch accent, syllabic *r*, *v* as sonorant, proclitic shift, Zagreb | 4 | 4 |
| 2 | JIPA "Croatian" illustration, Landau et al. 1995, JIPA 25(2) 83–86 | https://www.cambridge.org/core/journals/journal-of-the-international-phonetic-association/article/croatian/D65245886856A1E7DF49CB97A76C652E | unreachable: landing page only, full text behind access; no abstract | 0 | 0 | 0 |
| 3 | Landau et al. 1999, *Handbook of the IPA*, pp. 66–69 | no open URL found (Cambridge University Press, ISBN 978-0-521-65236-0) | unreachable: print book, no open copy | 0 | 0 | 0 |
| 4 | Hrvatski pravopis, home | https://pravopis.hr | fetched 2026-12-09 | publisher IHJJ, sections Pravila, Rječnik, Pojmovnik; no edition named on the page | 0 | 0 |
| 5 | Hrvatski pravopis §2 Slova | https://pravopis.hr/slova/ | fetched 2026-12-09 | 27 single letters and 3 digraphs (*dž*, *lj*, *nj*) = 30; Latin script | 4 | 0 |
| 6 | Hrvatski pravopis §3.2.1 Jednačenje po zvučnosti | https://pravopis.hr/pravilo/jednacenje-po-zvucnosti/6/ | fetched 2026-12-09 (two reads) | voicing assimilation and its listed unwritten cases; *sladak*/*slatka* not on the page | 1 | 0 |
| 7 | Hrvatski pravopis §3.3 Ije/je/e | https://pravopis.hr/pravilo/ije-je-e/9/ | fetched 2026-12-09 | long syllable *ije*, short *je*; *re*, *lj*, *nj*, *dje-* patterns not on the page | 1 | 0 |
| 8 | Hrvatski pravopis §3.1.4 *đ*, §3.1.2 *ć*, §3.1 index | https://pravopis.hr/pravilo/glas-dj/4/ ; https://pravopis.hr/pravilo/glas-c/2/ ; https://pravopis.hr/pravila/ | fetched 2026-12-09 | *dj*/*đ* typing rule and *č*/*ć* pronunciation: not stated on those pages | 0 | 0 |
| 9 | Hrvatski pravopis §8.7 Zarez | https://pravopis.hr/pravilo/zarez/60/ | fetched 2026-12-09 | existing `[V]` comma claims confirmed | 0 | 0 |
| 10 | FrequencyWords README | https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md | fetched 2026-12-09 | "MIT License for code", "CC-by-sa-4.0 for content", 2018 lists from OpenSubtitles2018; existing `[V]` confirmed | 0 | 0 |
| 11 | CC BY-SA 4.0 legal code | https://creativecommons.org/licenses/by-sa/4.0/legalcode.en | fetched 2026-12-09 | no NonCommercial or NoDerivatives term; ShareAlike §3(b); existing `[V]` confirmed | 0 | 0 |
| 12 | Croaticum home | https://croaticum.ffzg.unizg.hr | fetched 2026-12-09 | only A1.HR and A2.HR online courses named; no level contents, no CEFR text; placements stay `[I]` | 0 | 0 |
| 13 | Croaticum language tests | https://croaticum.ffzg.unizg.hr?page_id=1062 | fetched 2026-12-09 | tests follow CEFR levels, five sections; no per-level content; placements stay `[I]` | 0 | 0 |
| 14 | ParlaSpeech-HR 2.0 | https://www.clarin.si/repository/xmlui/handle/11356/1914 | fetched 2026-12-09 | 3,061 h, 922,679 segments, CC BY-SA 4.0; existing `[V]` confirmed | 0 | 0 |
| 15 | UD_Croatian-SET licence and treebank page | https://raw.githubusercontent.com/UniversalDependencies/UD_Croatian-SET/master/LICENSE.txt ; https://universaldependencies.org/treebanks/hr_set/index.html | fetched 2026-12-09 | CC BY-SA 4.0; existing `[V]` confirmed | 0 | 0 |
| 16 | CLASSLA LICENSE | https://raw.githubusercontent.com/clarinsi/classla/master/LICENSE | fetched 2026-12-09 | Apache-2.0 for code confirmed; the model licence is not in this file, stays `[I]` | 0 | 0 |
| 17 | wordfreq README | https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md | fetched 2026-12-09 | shared hr/bs/sr list, data CC BY-SA 4.0, "unlikely to be updated again"; existing `[V]` confirmed | 0 | 0 |
| 18 | Croatian Wikipedia statistics; FrequencyWords `content/2018/hr` listing | https://hr.wikipedia.org/w/api.php?action=query&meta=siteinfo&siprop=statistics ; https://github.com/hermitdave/FrequencyWords/tree/master/content/2018/hr | fetched 2026-12-09 | article count is a live figure (237,195 today against the dated 237,154 of 8 December), no correction; `hr_50k.txt`, `hr_full.txt`, `hr_ignored.txt` present | 0 | 0 |
| 19 | Zakon o hrvatskom jeziku, Narodne novine 14/2024 | https://narodne-novine.nn.hr/clanci/sluzbeni/2024_02_14_252.html | unreachable: HTTP 503 twice; existing `[V]` (read 8 December) left as is | 0 | 0 | 0 |

Counts in the gate block: 17 fetched (rows 1, 4–18), 3 unreachable (rows 2, 3, 19). Tags upgraded: 10
places, each counted once: the letter count (4: map row, notes block, two places in `phonology/hr.md`),
the accent distribution (4: Prosody, `stress-placement` and `pitch-accent-recognition` in phonology, the
notes `pitch-accent-recognition` line), voicing assimilation (1) and the *ije*/*je* spelling rule (1).

### Corrections and downgrades

| # | file | concept or section | before | after | source |
|---|---|---|---|---|---|
| 1 | phonology/hr.md | gate `inventory_source`, Inventory (three places) | Landau et al. 1999, pp. 66–68; allophones pp. 67–68 | pp. 66–69 | Wikipedia Serbo-Croatian phonology (References), read 2026-12-09 |
| 2 | phonology/hr.md | Pitch accent | "most speakers in Croatia do not distinguish short rising from short falling" | "most speakers in Serbia and Croatia" | same page |
| 3 | phonology/hr.md | Inventory, vowels | schwa "the glide around syllabic *r*" | schwa is allophonic; the glide around syllabic *r* is of indeterminate quality and not identified with any phoneme | same page |
| 4 | hr.md (map rows `stress-placement`), notes/hr.md, phonology/hr.md | `stress-placement`, `pitch-accent-recognition`, Prosody | stress "never" on the last syllable; falling accents "only", rising "never on the last" `[I]` | "rarely" and "generally", tagged `[V]` | same page: "rarely on the last syllable", falling tone "generally" on monosyllables and first syllables |
| 5 | phonology/hr.md | Prosody, `proclitic-stress-shift` | the shift follows from the accent distribution (stated as fact) | the shift is "almost absent from Croatian Neo-Shtokavian idioms" in the source; kept as recognition-only, never scored | same page |

No existing `[V]` tag was downgraded. No concept id, level or gate-block count was changed. Not
resolved: the Handbook itself (Landau et al. 1999) and the JIPA 1995 illustration were not read, so the
phoneme tables stay `[V, secondary]`; the *Hrvatski B1* description and the Croaticum level contents
stay unread, so level placements stay `[I]`; the CLASSLA model licence stays `[I]`.

## Q2 spot-check (Fable 5.1, 2026-12-09)

**Q2: 5 sampled, 0 errors, upgrades stand.** Claims upgraded by the evidence pass were listed by diff of the four content files between `d0240afd` and the branch head (15 new `[V]`/`[V-att]` tags, duplicates on one line counted separately); sample = `random.Random("Q2-hr-2026-12-09").sample`, at least 10 % and at least 5. Each cited source was re-fetched by the checker itself with curl (WebFetch was not available in the session); PDFs were read with pdftotext or rendered to images; Wikipedia pages as raw wikitext. Error = the fetched text does not state the tagged claim or the cited section. Gate: at most 5 % errors.

| # | file:line | tag (short) | result | what the source says |
|---|---|---|---|---|
| 1 | `notes/hr.md:384` | [V Hrvatski pravopis §2 Slova, pravopis.hr/slova/, read 2026… | hold | pravopis.hr/slova: 'Hrvatska latinica ima 27 jednoslova i 3 dvoslova (dž, lj, nj)' |
| 5 | `phonology/hr.md:54` | [V, secondary: en.wikipedia.org/wiki/Serbo-Croatian_phonolog… | hold | Serbo-Croatian phonology raw cites Landau et al. 1999 pp. 66-68 for the tables |
| 6 | `phonology/hr.md:77` | [V Hrvatski pravopis §2 Slova, pravopis.hr/slova/, read 2026… | hold | as [1] |
| 10 | `phonology/hr.md:150` | [V Hrvatski pravopis §2 Slova, pravopis.hr/slova/, read 2026… | hold | as [1] |
| 14 | `phonology/hr.md:265` | [V Wikipedia Serbo-Croatian phonology, en.wikipedia.org/wiki… | hold | raw: accent shift to proclitic 'is almost absent from Croatian Neo-Shtokavian idioms' |
