# Indonesian (id): reviews and disagreement log

```gate
language: id
reviewer_a: workflow reviewA:id 2026-12-09 (linguistic accuracy)
reviewer_b: workflow reviewB:id 2026-12-09 (pedagogy, completeness, evidence and frequency licence)
independent: yes
findings_a: 14
findings_b: 15
applied: 28
rejected: 1
owner_rows: 13
open: 0
evidence_pass: 2026-12-09
evidence_sources_fetched: 16
evidence_sources_unreachable: 2
evidence_tags_upgraded: 18
evidence_claims_corrected: 3
q2_check: 5 sampled, 0 errors, upgrades stand
```

**Date:** 9 December 2026 (session 8, languages B). **Files reviewed:** `docs/curriculum/id.md`
(the map) and the interim `docs/curriculum/notes/id.md` (teaching notes, completeness table,
pronunciation section and frequency plan), as the author left them: 220 concepts, 220 notes
blocks, `validate.py` OK. The review was run in the interim format
(`docs/curriculum/notes/README.md` §4) and migrated the same day to
`docs/languages/STANDARD.md` §2.6. Where a finding was about a section that has since moved, the
file column names where it lives now: the old notes §3 is `phonology/id.md`, the old §4 is
`frequency/id.md`, the old §1 is the map's `## Completeness checklist`.

**AI only.** Both reviewers and the resolver are AI. No native speaker checked any of this work,
and none is promised. Claims nobody opened at a source are still [I].

**Independence.** Each reviewer was a separate agent run, given only the language's files and the
cited references, never the other's findings. Reviewer A checked linguistic accuracy and opened
no source. Reviewer B checked learning design, evidence and the frequency-source licence, and
re-opened [V]: the FrequencyWords README and LICENSE, `id_50k.txt` (MD5, counts, coverage and
ranks all reproduce), the wordfreq README, the UD GSD and CSUI licences, the PyPI licence fields,
the Stanza and IndoCollex LICENSE files, the CC BY-SA 4.0 legal code §3(b), the Leipzig anti-bot
page, and the old and legacy OPUS pages.

**Resolution.** A third pass (resolver) checked each finding on its merits and opened what could
be opened [V, 9 Dec 2026]: KBBI VI *dong*, *sih*, *deh*; the EYD V pages *Huruf Vokal* and
*Partikel*; the OPUS legacy OpenSubtitles 2018 page. It recomputed the `ms.md` overlap and the
prerequisite graph. Interim verdict: **PASS** (no blocker or major left open; all nine majors
fixed). No finding was a blocker. Counts: 29 findings, 28 applied (A14 in part, the rest moved to
an owner row), 1 rejected (A8). The interim "open items" are now owner rows (O1–O13) in the log
and items in the map's §6.

---

## Reviewer A (linguistic accuracy)

Reference inventory as the reviewer recalled it [I]: TBBBI, Sneddon et al. 2010 (SAD), Sneddon
2006 (CJI), the EYD/PUEBI rules and the BIPA levels.

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | frequency/id.md (old notes §4.3–4.4) | `nya-functions`, `pronoun-clitics-ku-mu`, `written-focus-particles`; Build | major | The planned clitic splitter strips *-nya*, *-ku*, *-mu*, *-lah*, *-kah*, *-tah* with no lexical guard, corrupting frequent roots (*sekolah*, *pemerintah*, *buku*, *ilmu*) and lexicalised *-nya* words. Fix: split only when the whole form is not a KBBI headword and the stem is one; exception lists; a before/after check of the top 2,000 forms (the check itself is owner row O3). | applied |
| A2 | id.md; notes/id.md | `pronoun-clitics-ku-mu`, `object-focus`, `literary-forms-recognition`, `personal-pronouns` | major | *ku-*/*kau-* and *kau*/*engkau* were C1 "literary" recognition only, but run through songs and captions, and *ku-* + bare verb is the standard first-person object-focus form in writing. Fix: recognised from B1 inside the productive concepts; *kau*/*engkau* recognised in `personal-pronouns`; `literary-forms-recognition` narrowed. | applied |
| A3 | id.md; notes/id.md | `ke-an-nouns`, `shopping-money-vocab` | major | The too-X sense of *ke-...-an* on adjectives is missing; it is everyday shop language from A2. Fix: `ke-an-nouns` covers it; `shopping-money-vocab` recognises the commonest forms as whole words. | applied |
| A4 | id.md; notes/id.md | `se-prefix-uses`, `doubling-for-meaning`, `adjective-predicates` | major | Adverb formation is taught nowhere (*dengan*/*secara* + adjective, *se-...-nya*, *ber-* + doubled time word). Fix: added B1 `adverbs-dengan-secara-and-se-nya`. | applied |
| A5 | id.md; notes/id.md | `juga-and-pun`, `written-focus-particles` | minor | "*pun* after a question word is written apart" misses EYD's joined list (*bagaimanapun* and others). Fix: the EYD V list of fourteen, read at the source [V]. | applied |
| A6 | id.md; notes/id.md | `borrowed-affixes` | minor | *antar-* is native (from *antara*), not borrowed; no origin per affix. Fix: origins given; *antar-* described as native. | applied |
| A7 | id.md; notes/id.md | `address-terms` | minor | *Om*/*Tante* missing; *Bang* placed only in Sumatra; neutral *Kak* in service settings not mentioned. Fix: added, tagged [I] (corpus check is owner row O6). | applied |
| A8 | notes/id.md; phonology/id.md | `six-vowels`, `two-e-sounds` | minor | EYD gives *é*, *è* and *ê*; the card should use *é* and *ê*. | rejected (see log) |
| A9 | id.md; notes/id.md | `discourse-particles` | minor | KBBI labels for *dong*, *sih*, *deh* inconsistent between the B1 table and the placement text. Fix: re-read [V]: *dong*, *sih* *cak*; *deh* Melayu Jakarta. | applied |
| A10 | id.md; notes/id.md | `old-spellings-and-classical-texts` | minor | The map's old-spelling list lacks *j* = *y*, *nj*, *sj*, *ch*. Fix: map and notes agree. | applied |
| A11 | id.md; notes/id.md | `loanword-layers`, `hedging-adverbs`, `formal-clause-linking` | minor | Tamil and Persian layers missing; *seakan-akan* is a comparison conjunction, not a hedge. Fix: added; moved. | applied |
| A12 | id.md; notes/id.md | `polite-requests`, `discourse-particles`, `suffix-in-colloquial`, `reciprocal-and-rhyming-doubles` | minor | Missing: the *di-* polite request or offer, spoken *-lah*, Jakarta *-an*, *ber-...-an* for many actors. Fix: added, recognition-weighted. | applied |
| A13 | id.md; notes/id.md | `invitations-and-arrangements`, `complaints-and-problems`, `informal-go-between` | minor | Four frames were clause-like rather than labels. Fix: replaced by word + function labels (log D1). | applied |
| A14 | id.md; notes/id.md | `ke-an-nouns`, `numbers-time`; references | minor | BIPA level contents never read; UKBI not named; frequent *ke-an* sign nouns could be recognised at A1–A2; the *setengah* rule is correct [I]. Fix: UKBI named; sign nouns added to `places-town-vocab`; *setengah* recorded as confirmed [I] (log D6). Reading UKBI and BIPA is owner row O4. | applied |

**Reviewer A overall:** sound, with four major gaps (A1–A4), all fixed. No wrong tone or stress
claims and no invented full sentences apart from the four borderline frames of A13.

## Reviewer B (pedagogy and completeness)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| B1 | notes/id.md | 137 of 200 non-pronunciation blocks (12 A1 vocabulary blocks, `likes-and-dislikes`, `quantifiers`, `nominal-style` and others) | major | No countable mastery criterion; many Teach-and-test lines are bare item-type names. Fix: category defaults stated in the header and added to the 120 blocks that lacked one; hand-written criteria where blocks were edited (log D5; per-block refinement is owner row O10). | applied |
| B2 | notes/id.md | all | major | No mastery evidence for the feed path. Fix: feed-path defaults per category in the header; a Feed sentence in the 15 recognition-only and Jakarta-form entries. | applied |
| B3 | id.md; notes/id.md | `numbers-time`, `numeral-classifiers` | major | The prerequisite ran backwards (`numbers-time` needed `numeral-classifiers`). Fix: reversed; `validate.py` reports no cycle. | applied |
| B4 | id.md; notes/id.md | map §6; `kalau-and-waktu`, `purpose-untuk-and-biar`, `informal-messages`, `reporting-bilang-and-bahwa`, `guessing-and-advice-words`, `hopes-plans-ambitions` | major | Map §6 and six blocks still promised native-speaker review, breaking the AI-only rule. Fix: rewritten to AI reviewers plus corpus evidence. | applied |
| B5 | id.md; notes/id.md; completeness | `personal-pronouns`, `address-terms`, `ellipsis-in-speech` | major | The G3 claim was false: pro-drop was not taught before C1. Fix: `personal-pronouns` teaches omission from A1 with a mastery item. | applied |
| B6 | notes/id.md | recognition-only set | minor | Recognition-only concepts not all labelled; no id list for `recognitionOnlyIds`; old spellings tested with a productive task. Fix: list in the notes header; labels; multiple-choice match. | applied |
| B7 | id.md | `formal-clause-linking` | minor | *sehingga* claimed under G18 but absent from the map row. Fix: added with *oleh karena itu*. | applied |
| B8 | notes/id.md; phonology/id.md | `six-vowels`, `two-e-sounds` | minor | The reading aid was assigned to A2 but used from A1. Fix: introduced in `six-vowels`, tested in `two-e-sounds`. | applied |
| B9 | id.md | `complaints-and-problems` | minor | A core B1 concept required the optional Jakarta accidental *ke-*. Fix: prerequisite is now `ter-prefix`. | applied |
| B10 | id.md; notes/id.md | `address-terms`, `no-plural-and-reduplication` | minor | Spelling needed for A1 writing (capitalised titles, hyphen in doubles) taught only at B1. Fix: A1 spelling notes, graded as notes. | applied |
| B11 | id.md | header, §6 | minor | Overlap stale: 178 ids shared with `ms.md`, not 177. Fix: recomputed [V computed]. | applied |
| B12 | frequency/id.md (old notes §4) | Sources | minor | Dead OPUS URL; the legacy page's opensubtitles.org link and Lison and Tiedemann citation missing from credits; "the only list" overstated. Fix: replaced, added, reworded. | applied |
| B13 | frequency/id.md (old notes §4.6) | Licence obligations | minor | Medium-confidence database-right caveat and the departure from plan §1.3 item 6 not stated. Fix: added. | applied |
| B14 | frequency/id.md (old notes §4.5) | Targets and bands | minor | wordfreq cannot be the C2 fallback (no "Large" list; 26,248 forms reach 1 per million). Fix: dropped; C2 band may stay short (owner row O3). | applied |
| B15 | frequency/id.md (old notes §4.5) | Targets and bands | minor | *nih*/*tuh* pinned at B1 but produced from A1. Fix: pinned at A1. | applied |

**Reviewer B overall:** structure checks pass and every [V] tag checked held up. The main
weaknesses were B1–B5, all fixed.

## Disagreement log

Every rejected finding, every point where the two reviewers' positions differ, and every item that
needs the owner. Status is `resolved` or `owner`; owner items are also in the map's §6
("Judgement calls to verify", items 12–24).

| # | topic | reviewer A | reviewer B | resolution | reason | status |
|---|---|---|---|---|---|---|
| D1 | Invented-text rule (A13) | Four frames are full utterances, not labels | "No invented Indonesian sentences; only labels and short frames" | Clause-like frames replaced by word + function labels | The stricter reading of `can-do.md` §3 is safer | resolved |
| D2 | EYD vowel diacritics (A8, rejected) | EYD gives *é*, *è*, *ê*; the card should use *é* and *ê* | (not raised) | Rejected on the source: EYD V gives only *ê* for the schwa; the card keeps *ê* and an Okiri-only *é* badge, labelled as a learner aid | EYD V *Huruf Vokal*: "pada huruf e pepet dapat diberikan tanda diakritik (ê)", read by the resolver and again in the migration, 9 Dec 2026 [V] | resolved |
| D3 | Where *ku-*/*kau-* sit (A2 against B6) | Needed at B1 for songs and object focus | Keeps `literary-forms-recognition` in the recognition-only list | *ku-*/*kau-* recognised from B1 inside productive concepts; `literary-forms-recognition` keeps only literary markers and stays recognition-only | Satisfies both | resolved |
| D4 | Frequency evidence (A1 against B12) | The planned splitter would corrupt ranks | Raw ranks and coverage reproduce exactly | No conflict: raw figures confirmed, splitter guarded; the before/after run is O3 | Different objects (raw list against processing) | resolved |
| D5 | Mastery criteria (B1): bespoke or default | (not raised) | One concrete criterion per block | Category defaults for the 120 blocks that lacked one; hand-written where edited | Defaults are countable; per-block refinement is authoring work (O10) | resolved |
| D6 | *setengah* rule (A14) | Correct [I] | (not raised) | Recorded as "confirmed [I] by two AI readers, not at a source" | A grammar or BIPA text read at the source would settle it fully (O4) | resolved |
| D7 | *telanjur*/*terlanjur* spelling (owner row O5, part) | (not raised) | (not raised) | KBBI VI Daring marks *telanjur* non-standard and refers to *terlanjur*; the map and notes now give *terlanjur* as the form (concept id `aspect-telah-sempat-baru` unchanged) | Read at the source 2026-12-09, replacing the earlier "often spelt" wording | resolved |
| D8 | JIPA against the recalled phoneme table | (not raised) | (not raised) | `phonology/id.md`: /tʃ dʒ/ moved to a post-alveolar column, /ʔ/ bracketed, the glottal-stop environments restated as JIPA gives them | The Soderberg and Olson 2008 PDF was read 2026-12-09; the earlier table was from memory | resolved |
| D9 | BIPA levels (owner row O4, part) | BIPA contents never read (A14) | (not raised) | Permendikbud 27/2017 read: seven levels BIPA 1-7, adapted from CEFR with UKBI levelling, one-line descriptors only, no A1-C2 table; the placement against level contents stays an owner item | The regulation does not publish topic or grammar lists | resolved |
| O1 | Upstream subtitle rights | (not raised) | OPUS gives no formal licence for OpenSubtitles text (B12) | Okiri uses counts (facts), as for French Lexique | Lawyer question shared with French | owner |
| O2 | Leipzig licence and Stanza model share-alike | (not raised) | Leipzig licence not verified; Stanza models trained on CC BY-SA treebanks | Leipzig rejected until cleared; nlp-id (MIT) is lemmatiser of record | Needs a licence read at the source or written confirmation, and a legal view on model output | owner |
| O3 | Clitic guard check, lemma yield, C2 band | Splitter guard (A1) | wordfreq not a C2 fallback (B14) | Guard specified; the top-2,000 before/after comparison and the lemma yield are still to run; C2 band may stay under 12k | A computation not yet run | owner |
| O4 | UKBI and BIPA level contents | BIPA contents never read (A14) | (not raised) | UKBI named; placement still rests on TBBBI/SAD order as recalled [I] | Needs the documents read at the source | owner |
| O5 | KBBI/EYD spellings still [I] | (not raised) | (not raised; author's own list) | *telanjur*/*terlanjur*; the *ke-* hyphen with figures; *gabungan kata*; capitals and italics | Look-ups not done yet | owner |
| O6 | [I] claims from the resolution | *Om*, *Tante*, *Bang*, *Kak*; *di-* request; Jakarta *-an*; affix origins (A7, A12, A6, A11) | (not raised) | Applied and tagged [I] | To check against pool captions when they exist | owner |
| O7 | Religious and SARA balance | Not reported | Not reported | `everyday-religious-formulas`, `holidays-and-calendar-vocab`, `taboo-topics-and-sara` stay on the never-auto list | The author asked both reviewers to check balance; neither did; a dedicated AI balance pass is needed | owner |
| O8 | Index files out of scope | (not raised) | (not raised) | `docs/curriculum/README.md` and `docs/languages/id.md` still say 202 concepts; the map now has 222 | Outside this session's files | owner |
| O9 | Malay alignment | (not raised) | Overlap counts (B11) | `yang-clefts-and-fronting` is shared with `ms.md`, so both descriptions must agree; the `ms` resolver should reuse Indonesian ids if it adds the same concepts | Cross-language decision | owner |
| O10 | Mastery defaults per block | (not raised) | B1 (log D5) | 120 entries carry category-default criteria | Refining them per entry is content-authoring work | owner |
| O11 | Flagged colloquial forms | (not raised) | B4 | *pas*, *biar*, *mending*, *bilang*, *pengin* and the chat spellings remain [I] | Only AI reviewers and corpus evidence can check them | owner |
| O12 | Colloquial ranks and the pair table | (not raised) | (not raised; author's own item) | Colloquial forms inherit their partner's rank until pool captions reach ~3M tokens | Over-ranks Jakarta-only items; the top 500 pair table needs an AI check | owner |
| O13 | Migration additions not reviewed | (not seen) | (not seen) | See "Post-review changes (migration)" below: one new concept and new [I] Use/Pitfalls/Common-errors text | Done: reviewer C read them on 9 Dec 2026 and fixed what was wrong ("Post-migration check (reviewer C)" below) | resolved |

## Post-review changes (migration)

Substantive changes made on 9 December 2026 while migrating to `docs/languages/STANDARD.md`,
which neither reviewer saw (owner row O13):
1. **New concept** A2 vocabulary `tahu-kenal-and-confusable-verbs` (*tahu*/*kenal*,
   *pinjam*/*meminjamkan*, *membawa*, *pergi*/*berangkat*), because the universal domain
   `v-confusable-verbs` had no concept. Map 221 → 222 concepts (A2 46, vocabulary 45, 202 for
   level-up); `validate.py` OK; notes entry written; all [I].
2. **Completeness checklist** written in the map from the old notes §1 and the map: a row for
   every STANDARD §3.3 domain; `n/a` for `g-case-system`, `g-mood-intro` and `g-mood-full` (no
   case, no grammatical mood); six `specific` rows for the language-specific concepts.
3. **Notes fields renamed** to the standard's five. For the 45 vocabulary and 20 pronunciation
   entries the old blocks had no Use or Pitfalls field; these were written in the migration [I].
   Every entry's Sources now carries the map row's source with tags.
4. **Phonology file** built from the old §3 and the pronunciation blocks, plus: IPA vowel and
   consonant tables citing SAD and the JIPA Illustration as recalled [I]; EYD V pages *Huruf
   Vokal*, *Huruf Konsonan*, *Gabungan Huruf Vokal* and *Gabungan Huruf Konsonan* read today [V],
   which added the EYD minimal pairs *teras*/*têras*, *seri*/*sêri*, *seret*/*sêrêt*, the *eu*
   monophthong [ɘ] and the *q*/*x* rules; Common errors per concept drawn from the old
   per-language hard-contrast list [I].
5. **Frequency file:** the FrequencyWords README licence section and the CC BY-SA 4.0 legal code
   re-read today with curl [V]; `id_50k.txt` re-downloaded, MD5 unchanged [V computed]; band
   edges stated (D5 defaults) and a Lessons and feed section written from the notes entries
   *(judgement)*. The interim primary passes the licence rule and is kept.
6. **Map §6** gains items 12–24, one per owner row.

## Post-migration check (reviewer C)

**Who and what.** A third independent AI checker (lens: linguistic accuracy and evidence
honesty), 9 December 2026, given only the five files and STANDARD.md, never A's or B's working.
Scope: only the migration additions listed above (owner row O13). Read: the new concept in the
map and notes; the completeness checklist; all 45 vocabulary and 20 pronunciation Use and
Pitfalls fields written in the migration; 28 grammar entries spot-checked (every third grammar
entry in map order); the phonology file in full (IPA tables, minimal pairs, common errors); the
frequency file. Re-opened at the source with curl today [V]: EYD V *Huruf Vokal* (the *teras*/
*têras*, *seri*/*sêri*, *seret*/*sêrêt* pairs and "dilafalkan [ə]" hold), *Gabungan Huruf
Vokal* (*eu* [ɘ] with *eurih*, *seudati*, *sadeu*; diphthongs *ai*, *au*, *ei*, *oi*), *Huruf
Konsonan* (21 letters; *q*/*x* rule and *x* = [s] initially, [ks] elsewhere); the FrequencyWords
README "License" section ("MIT License for code." / "CC-by-sa-4.0 for content.", HTTP 200);
`id_50k.txt` (MD5 `6e15e6cb530ff762f72a1b069fe18b7f`, unchanged); the CC BY-SA 4.0 legal code
§3(b). The primary source did not change in the migration, and its commercial-use claim (CC BY-SA
4.0 permits it, with share-alike on a shared rank table) is accurate.

**Held up.** The new concept is correct for Indonesian, sensibly placed at A2 with
`common-verbs` (A1) and `suffix-kan` (A2) as prerequisites, and fills `v-confusable-verbs`; the
three `n/a` coverage rows (no case, no grammatical mood) are true; the IPA tables (six vowels,
no length or tone; /ʔ/, /ɲ/, /ŋ/, tapped or trilled /r/, loan phonemes bracketed) and every
minimal pair are real EYD pairs or honest labels; no invented Indonesian sentence was found.

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| C1 | notes/id.md; frequency/id.md | `tahu-kenal-and-confusable-verbs` (Form); Lessons and feed; Targets and bands | minor | "All in rank band 1–2,000" was false: computed on `id_50k.txt`, *tahu* 19, *pergi* 36, *membawa* 223, *bawa* 281, *kenal* 565, *berangkat* 993, but *meminjam* 3,394, *pinjam* 4,011, *meminjamkan* 7,189 [V computed]. Fix: ranks stated; the *pinjam*/*meminjamkan* pair pinned at A2. | applied |
| C2 | notes/id.md | `tahu-kenal-and-confusable-verbs` (Pitfalls) | minor | Listed es, fr, pt learners as making the *tahu*-for-a-person error while saying their own split helps (self-contradictory). Fix: the error is en's; es, pt, fr, zh and hi have a comparable split (positive transfer, boundaries not identical) [I]. | applied |
| C3 | notes/id.md | `food-drink-vocab` (Pitfalls, migration text) | minor | "*pedas* misread as just hot in temperature" had the error backwards (*pedas* never means hot in temperature). Fix: en learners say *panas* for spicy food where Indonesian uses *pedas* [I]. | applied |
| C4 | notes/id.md; phonology/id.md; id.md | `unaspirated-stops-and-final-h` (Form, Pitfalls, Common errors, card hint, map description) | minor | Wrong native-language claim: Hindi has unaspirated stops as phonemes, so hi learners do not add aspiration (positive transfer). Fix: en and zh only (zh via pinyin *p*, *t*, *k*); hi noted as positive; the map row's description changed from "English and Hindi speakers" to "English speakers" (ids and levels unchanged). | applied |
| C5 | notes/id.md; phonology/id.md | `r-sound` (Pitfalls, Common errors) | minor | "pt learners use a uvular *r*" is inaccurate for Brazilian Portuguese, which has a tap between vowels and an *h*-like *r* at the start and end of a word. Fix: reworded for pt-BR [I]. | applied |
| C6 | phonology/id.md | Inventory, vowel table | minor | The table wrote "*é* taling" as if *é* were an EYD letter; EYD V gives only *ê* (log D2). Fix: "*taling*; Okiri's *é* badge, not EYD". | applied |
| C7 | phonology/id.md | Inventory, diphthongs (*eu*) | minor | "Used in names and words from regional languages [V]" was more than the page says; it gives only the examples. Fix: the examples are [V]; their regional origin is [I]. | applied |
| C8 | notes/id.md | `frequency-and-habit-words` (Pitfalls; pre-migration text, seen in the spot-check) | minor | "en learners place the adverb after the verb" is unsupported: English frequency adverbs go before the main verb, as Indonesian ones do. Fix: the clause removed; no replacement claim invented. | applied |

**Verdict.** Pass: 8 minor findings, all applied, none open; no blocker or major. The Use and
Pitfalls text written in the migration stays [I] (AI only, no native speaker). Owner row O13 is
resolved; no new owner row.

## Evidence pass (sources fetched)

Run 2026-12-09 by the evidence reviewer. Every tag below was changed only after the passage was
read; AI only, no native speaker.

| # | source | URL | result | claims checked | upgraded | corrected |
|---|---|---|---|---|---|---|
| E1 | JIPA Illustration of the IPA: Indonesian (Soderberg and Olson 2008, 38(2), 209-213) | https://www.cambridge.org/core/services/aop-cambridge-core/content/view/AE405481B94A4E0B7234A8BBE9C6F5FD/S0025100308003320a.pdf/indonesian.pdf (DOI https://doi.org/10.1017/S0025100308003320) | fetched 2026-12-09 (PDF text extracted locally) | vowel list, e/schwa spelling, allophone lowering, consonant chart, loan phonemes, final stops, glottal stop, /r/, /h/, diphthongs, stress | 15 | 2 |
| E2 | JIPA article landing page | https://www.cambridge.org/core/journals/journal-of-the-international-phonetic-association/article/indonesian/0E8FA5E5CC8A1ED5C1B4E2D30FA7F8B7 | unreachable: HTTP 500 (the PDF in E1 was used) | 0 | 0 | 0 |
| E3 | FrequencyWords README (licence) | https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md | fetched 2026-12-09 | "MIT License for code. / CC-by-sa-4.0 for content." (existing [V]) | 0 | 0 |
| E4 | CC BY-SA 4.0 legal code | https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt | fetched 2026-12-09 | Section 3(b)(1) ShareAlike wording (existing [V]) | 0 | 0 |
| E5 | OPUS OpenSubtitles v2018 page | https://opus.nlpl.eu/legacy/OpenSubtitles-v2018.php | fetched 2026-12-09 (first 100,000 of 761,059 characters read) | link-to-opensubtitles.org and Lison and Tiedemann citation request (existing [V]); no licence statement in the part read | 0 | 0 |
| E6 | wordfreq README | https://github.com/rspeer/wordfreq/blob/master/README.md | fetched 2026-12-09 | Indonesian sources (Wikipedia, Subtitles, Twitter), no Large list, data CC BY-SA 4.0, code Apache, no-CSV advice (existing [V]) | 0 | 0 |
| E7 | UD Indonesian-GSD licence | https://raw.githubusercontent.com/UniversalDependencies/UD_Indonesian-GSD/master/LICENSE.txt | fetched 2026-12-09 | CC BY-SA 4.0 (existing [V]) | 0 | 0 |
| E8 | IndoCollex LICENSE | https://raw.githubusercontent.com/haryoa/indo-collex/master/LICENSE | fetched 2026-12-09 | MIT, "Copyright (c) 2021 Haryo Akbarianto Wibowo" (existing [V]) | 0 | 0 |
| E9 | MALINDO Morph dataset card | https://huggingface.co/datasets/SEACrowd/malindo_morph | fetched 2026-12-09 | licence tag cc-by-4.0 (existing [V, secondary]) | 0 | 0 |
| E10 | nlp-id on PyPI (JSON API) | https://pypi.org/pypi/nlp-id/json | fetched 2026-12-09 (the HTML page https://pypi.org/project/nlp-id/ did not render) | version 0.1.24.0, MIT, OSI MIT classifier (existing [V]) | 0 | 0 |
| E11 | PySastrawi on PyPI (JSON API) | https://pypi.org/pypi/PySastrawi/json | fetched 2026-12-09 | version 1.2.1, MIT (existing [V]) | 0 | 0 |
| E12 | EYD V: Huruf Vokal | https://ejaan.kemendikdasmen.go.id/eyd/penggunaan-huruf/huruf-vokal/ | fetched 2026-12-09 | five vowel letters; *ê* [ə]; teras/têras, seri/sêri, seret/sêrêt (existing [V]); the page gives no pronunciation for plain *e* | 0 | 0 |
| E13 | EYD V: Gabungan Huruf Vokal | https://ejaan.kemendikdasmen.go.id/eyd/penggunaan-huruf/gabungan-huruf-vokal/ | fetched 2026-12-09 | ai, au, ei, oi listed; *eu* [ɘ] with eurih, seudati, sadeu (existing [V]); the page gives no pronunciation for the diphthongs | 0 | 0 |
| E14 | KBBI VI Daring entries | https://kbbi.kemendikdasmen.go.id/entri/enggak, /telanjur, /gue, /udah, /ngapain | fetched 2026-12-09 | *enggak* (cak, variant *nggak*), *gue* (cak), *udah* (cak), *ngapain* not an entry (existing [V]); *telanjur* non-standard, refers to *terlanjur* | 0 | 1 |
| E15 | Permendikbud 27/2017 (BIPA standard), PDF copy | https://journal.uinjkt.ac.id/index.php/dialektika/article/download/24771/16779 | fetched 2026-12-09 (PDF text extracted locally) | seven levels BIPA 1-7; adapted from CEFR; levelling follows UKBI; no A1-C2 table | 3 | 0 |
| E16 | BIPA Daring portal and its info page | https://bipa.kemendikdasmen.go.id and https://bipa.kemendikdasmen.go.id/belajar_info.php?id=OTY%3D | fetched 2026-12-09 | portal description; BIPA named under Permendikbud 27/2017; no level contents | 0 | 0 |
| E17 | Permendikbud 27/2017, appbipa.or.id copy | https://appbipa.or.id/unduh/Permendikbud%20Nomor%2027%20Tahun%202017.pdf | unreachable: DNS failure (EAI_AGAIN); E15 used instead | 0 | 0 | 0 |

Not fetched (no URL in the files or no access): Alwi et al. TBBBI, Sneddon et al. grammar,
Sneddon CJI (books, tags stay [I]); EYD V consonant pages and the other KBBI entries (the existing
[V] tags on them stay as the author left them, not re-read here); Leipzig (still rejected); UKBI.

### Corrections and downgrades

| # | file | concept or section | before | after | source |
|---|---|---|---|---|---|
| X1 | phonology/id.md | Inventory, consonant table | /tʃ dʒ/ in a Palatal column; /ʔ/ listed as a plain phoneme | /tʃ dʒ/ post-alveolar, /ɲ/ palatal, (/ʔ/) bracketed as an allophone | E1 |
| X2 | phonology/id.md | Connected speech, glottal stop | "between identical vowels" | between a vowel-final prefix and a vowel-initial stem, between /a/ and /a/, in some Arabic loans, and as final /k/ | E1 |
| X3 | id.md, notes/id.md | `aspect-telah-sempat-baru` (id unchanged) | *telanjur* (often spelt *terlanjur*) | *terlanjur* as the form; *telanjur* is KBBI's non-standard form | E14 |

No existing [V] tag was downgraded: every [V] whose source was fetched above was supported
(*sy* by [s] and *kh* by [h] were never [V]; they stay [I], and JIPA's *kh* to /k/ is added).

## Q2 spot-check (Fable 5.1, 2026-12-09)

**Q2: 5 sampled, 0 errors, upgrades stand.** Claims upgraded by the evidence pass were listed by diff of the four content files between `d0240afd` and the branch head (27 new `[V]`/`[V-att]` tags, duplicates on one line counted separately); sample = `random.Random("Q2-id-2026-12-09").sample`, at least 10 % and at least 5. Each cited source was re-fetched by the checker itself with curl (WebFetch was not available in the session); PDFs were read with pdftotext or rendered to images; Wikipedia pages as raw wikitext. Error = the fetched text does not state the tagged claim or the cited section. Gate: at most 5 % errors.

| # | file:line | tag (short) | result | what the source says |
|---|---|---|---|---|
| 1 | `id.md:146` | [V, silent on a mapping]… | hold | Permendikbud 27/2017 PDF: BIPA 1 sampai dengan BIPA 7; 'diadaptasi dari CEFR'; UKBI |
| 16 | `phonology/id.md:65` | [V JIPA]… | hold | Soderberg & Olson 2008 PDF: consonants in parentheses found only in loan words |
| 22 | `phonology/id.md:154` | [V]… | hold | PDF reachable |
| 23 | `phonology/id.md:164` | [V JIPA, 2026-12-09]… | hold | PDF: /r/ normally a trill, sometimes a tap |
| 26 | `phonology/id.md:192` | [V JIPA, 2026-12-09]… | hold | PDF: /p t k/ unaspirated |
