```gate
language: sw
reviewer_a: workflow reviewA:sw 2026-12-09 (linguistic accuracy, interim pass)
reviewer_b: workflow reviewB:sw 2026-12-09 (pedagogy and completeness, interim pass)
independent: yes
findings_a: 16
findings_b: 13
applied: 29
rejected: 0
open: 0
evidence_pass: 2026-12-09
evidence_sources_fetched: 9
evidence_sources_unreachable: 0
evidence_tags_upgraded: 11
evidence_claims_corrected: 3
q2_check: 5 sampled, 0 errors, upgrades stand
```

# Swahili (sw): reviews and disagreement log

**Status:** resolver's file, session 8 (languages B), 9 December 2026, migrated the same day to
`docs/languages/STANDARD.md` §2.6. The two reviews and the resolution were run on the interim
files (`docs/curriculum/sw.md` and the interim `docs/curriculum/notes/sw.md`, written to
`docs/curriculum/notes/README.md` §4). The migration moved their content into the five standard
files: map, `notes/sw.md`, `phonology/sw.md`, `frequency/sw.md` and this file. In the tables
below, "file" names where the finding applied at review time and, in brackets, where that text
lives now. Every original finding is kept with its wording; the interim resolution table is kept
in full under "Resolution detail".

**Reviewers.** Reviewer A (linguistic accuracy) and reviewer B (learning design and evidence)
were separate AI agent runs, each given the language's files and the cited references, never
the other's findings. The resolver was a third pass. Both reviewers were AI. Each worked without seeing the other's findings. **No
native speaker of Swahili and no Swahili linguist checked any of this work, and none is
promised.** Where the AI reviewers and the resolver could not settle a point, it is logged
below with status `owner`, not hidden ("open" in the interim file).

**What the resolver checked independently today** (so decisions do not rest on the reviewers'
word alone):
- `docs/curriculum/README.md` lines 87–89 (recognition-only convention: the description ends
  "recognition only"; grammar ones need the FE-21 exemption) and line 44 (the sw index row
  reads 51/40/39/36/28/17 = 211) [V-doc]. `ios/Okiri/Models/ConceptTaxonomy.swift` lines 36
  and 640 (`productive = !recognitionOnlyIds.contains(id)`) [V-doc]. B1 and B13 are accurate.
- `docs/curriculum-map.md` §8 (the proving-content checklist: two days, recognition and recall,
  one productive use for grammar, FEED PATH and EVIDENCE CHECK on both paths) [V-doc]: B3 is
  accurate.
- `docs/content-sources/by-language/african-creole.md` §1.1–1.2 [V-doc]: Steere 1870 is tales;
  Taylor 1891 and Velten 1907 are the proverb and text sources. B12(2) is accurate.
- The map and notes text quoted by every finding was located and read; the quotes are exact
  (A1–A16, B2–B13). The G16 claim of B4 was confirmed by grep: mara, tangu and duration
  occurred only in the §1 table cell.
- Swahili-language claims in A1–A16 were checked against the resolver's own knowledge [I]. No
  reference grammar (Ashton, Mohamed, Thompson & Schleicher, Maw & Kelly) was opened by anyone
  in this pass. The FineWeb-2, ODC-By and Common Crawl pages were not re-opened by the
  resolver; reviewer B re-opened them today (B9) and the author did earlier today.
- After the edits: `python3 docs/curriculum/validate.py docs/curriculum/sw.md` reports OK
  (220 concepts at review time; 51/46/41/37/28/17, unchanged) [V computed]. A script confirmed 220 notes
  blocks whose ids and order match the implementation list exactly, and 220 Evidence lines
  [V computed].

**What the resolver checked independently today** (so decisions do not rest on the reviewers'
word alone):
- `docs/curriculum/README.md` lines 87–89 (recognition-only convention: the description ends
  "recognition only"; grammar ones need the FE-21 exemption) and line 44 (the sw index row
  reads 51/40/39/36/28/17 = 211) [V-doc]. `ios/Okiri/Models/ConceptTaxonomy.swift` lines 36
  and 640 (`productive = !recognitionOnlyIds.contains(id)`) [V-doc]. B1 and B13 are accurate.
- `docs/curriculum-map.md` §8 (the proving-content checklist: two days, recognition and recall,
  one productive use for grammar, FEED PATH and EVIDENCE CHECK on both paths) [V-doc]: B3 is
  accurate.
- `docs/content-sources/by-language/african-creole.md` §1.1–1.2 [V-doc]: Steere 1870 is tales;
  Taylor 1891 and Velten 1907 are the proverb and text sources. B12(2) is accurate.
- The map and notes text quoted by every finding was located and read; the quotes are exact
  (A1–A16, B2–B13). The G16 claim of B4 was confirmed by grep: mara, tangu and duration
  occurred only in the §1 table cell.
- Swahili-language claims in A1–A16 were checked against the resolver's own knowledge [I]. No
  reference grammar (Ashton, Mohamed, Thompson & Schleicher, Maw & Kelly) was opened by anyone
  in this pass. The FineWeb-2, ODC-By and Common Crawl pages were not re-opened by the
  resolver; reviewer B re-opened them today (B9) and the author did earlier today.
- After the edits: `python3 docs/curriculum/validate.py docs/curriculum/sw.md` reports OK
  (220 concepts at review time; 51/46/41/37/28/17, unchanged) [V computed]. A script confirmed 220 notes
  blocks whose ids and order match the implementation list exactly, and 220 Evidence lines
  [V computed].

**Outcome counts.** 29 findings (A 16, B 13); all 29 applied (A2, A12 and B4 with an optional
new-concept variant declined, B1 with two of its listed concepts kept productive: log rows 1, 3,
4, 5); none rejected. Every point where a reviewer's option was declined, where the reviewers
or author disagreed, or where an item could not be closed inside these files is in the
disagreement log; items that need a decision outside these files have status `owner` and are
also in the map's §6 "Judgement calls to verify" (items 13–23). The interim review had **no
open blocker**: its only blocker (B1) was applied before the migration; no concept is pending.

---

## Reviewer A (linguistic accuracy)

Reference inventory used: no CEFR-aligned inventory exists for Swahili; placements were checked
against the foreign-learner sequence of Mohamed 2001, Thompson & Schleicher 2001, Ashton 1944,
US university courses (ACTFL/NALRC guidelines) and the KICD/TIE syllabi, all from memory [I].
Nothing was opened.

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | map, notes | map and notes `nasal-concord-class-9-10` (also `adjective-concord`) | major | The class 9/10 nasal rule omits the exceptions that cover some of the most frequent adjectives and numerals: -*ema* gives nj- (not ny-), monosyllabic stems keep the nasal before voiceless consonants (the *mpya* type), w becomes mb (*mbili*), and -*ote* takes y- in class 9. As written, the rule generates wrong forms. | applied |
| A2 | map, notes | notes `negative-present-and-future`, `subjunctive`, `imperative-swahili`, `applicative-extension`, `passive-extension`; map A1 row | major | Verbs not ending in -*a* (mostly Arabic loans: the -*rudi*, -*jibu*, -*fikiri*, -*samehe* types) keep their final vowel: no -*i* in the negative present, no -*e* in the subjunctive, plural imperative -*ni*, extensions -*ia*/-*iwa*. The rules are stated without this exception; only a data flag in `common-verbs` mentions it. | applied |
| A3 | map, notes | map and notes `time-clauses` | major | The standard finite "before" construction is kabla + a negative -*ja*- verb (without *ya*); the notes treat it as a doubtful variant and offer "kabla ya + tensed clause", which is non-standard. | applied |
| A4 | map, notes (now also phonology) (now frequency) | `prenasalised-consonants`, `syllabic-m-n`, `penultimate-stress`; map §4; notes §3 | major | The class 9/10 nasal (and class 1/3 m-) is syllabic and stressed before a monosyllabic stem (the *mbwa*, *nchi*, *mtu* types). The rule "mb, nd … single onsets, word-initially too" would split and stress very frequent A1 nouns wrongly on the pronunciation card. | applied |
| A5 | map, notes (now also phonology) (now frequency) | `question-intonation`, `focus-intonation`; map §4; notes §3 | minor | "High or rising final melody" looks like English transfer; descriptions report raised pitch on the penultimate syllable followed by a fall (Ashton 1944; Maw & Kelly 1975 [I]). Keep it recognition-only until checked. | applied |
| A6 | map, notes | `conditional-nge`, `conditional-ngali` | minor | The usual standard negative is -*singe*- (and -*singali*-); ha- + -*nge*- is the secondary form. | applied |
| A7 | map, notes | `passive-extension` | minor | Allomorph conditioning: vowel-final Bantu roots take -*liwa*/-*lewa*; -*iwa*/-*ewa* belongs to monosyllabic roots and non-a-final loans. | applied |
| A8 | map, notes | `days-months-seasons` | minor | Thursday (*Alhamisi*) is also outside the Juma- + number series, not only Friday. | applied |
| A9 | notes | notes `numbers-time` | minor | *kumi* is Bantu, not Arabic; it is invariable but not Arabic. | applied |
| A10 | map, notes | `swahili-time` | minor | The count starts at dawn, about 6 a.m.; *saa moja* is 7 o'clock. "Counted from about 7 a.m." invites an off-by-one card. | applied |
| A11 | map, notes | `questions-and-question-words` | minor | *gani* (invariable) is missing; names are asked with *nani*, not *nini*. | applied |
| A12 | map, notes | `conditional-ngali`, `a-tense-and-literary-tam` | minor | The persistive -*ngali*- ("still") has no mention and will be misread as the conditional. | applied |
| A13 | map, notes | `locative-ni-suffix`, `kwa-preposition` | minor | -*ni* is not added to nouns for people and animates; "to/at someone" is kwa + noun. | applied |
| A14 | notes | notes `greetings-politeness` | minor | mambo/poa labelled "(young people, Kenya)"; the exchange is pan-East African and very common in Tanzania. | applied |
| A15 | notes | notes `word-building` vs `jobs-vocab` | minor | The agent suffix is given as -*ji*/-*i*; the productive agent nominaliser is -*aji* (plus lexical -*i*). | applied |
| A16 | notes | notes `ability-permission-possibility` | minor | "ku- retained or dropped: both heard" with no register label; ku- dropping after -*weza* is colloquial. | applied |

**Reviewer A overall:** the map and notes are linguistically sound on the main systems (classes
and concords, TAM markers, object markers, extensions and their order, locatives, ndi-, relatives,
answer polarity, no lexical tone, five vowels, penultimate stress, loan consonants, ng'/ng).
Placements are defensible. Errors are concentrated in morphophonological descriptions that a
lesson or grader would apply literally (A1–A4). No invented sentences found. Verdict from A:
PASS WITH OPEN ITEMS until A1–A4 are fixed; A5 stays recognition-only until checked.

---

## Reviewer B (pedagogy and completeness)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| B1 | map | map implementation list | blocker | About 20 concepts are recognition-only in the notes, but no map row ends "recognition only", the convention that sets `productive = false`. B2–C2 level-up would then demand production of Sheng, strong language and recognition-only grammar, or the feed would generate Say-it lines for them. sw is also missing from the README's FE-21 exemption lists. Listed: `general-relative`, `positional-and-contactive-extensions`, `possessive-contractions`, `discourse-particles`, `classical-and-poetic-morphology`, `dialect-morphology-recognition`, `sheng-awareness`, `strong-language-awareness`, `urban-slang`, `informal-messages`, `kenyan-tanzanian-lexical-differences`, `code-switching-awareness`. | applied (10 of the 12 concepts B listed marked recognition only, plus `kenyan-tanzanian-variety-awareness`, `question-intonation`, `kenyan-pronunciation-features`, `regional-accents`: 14 rows; `discourse-particles` and `possessive-contractions` kept productive: log 1) |
| B2 | notes | notes `kenyan-tanzanian-variety-awareness` | major | An A1 counted concept whose mastery is "not assessed for production" and whose only test (which country is this clip from) is beyond an A1 listener; A1 level-up depends on unachievable evidence. | applied |
| B3 | notes | notes §2, all blocks | major | Mastery lines are not written to Okiri's rule (two days, recognition plus recall, one productive use for grammar, both paths). None names the feed path; many depend on lesson-only long tasks; most C1–C2 criteria are unmeasurable ("appropriate switching", "smooth repair", "calms a thread", "follows all", "reaches agreement" …). | applied |
| B4 | notes | notes §1 G16 | major | Frequency and duration are claimed as covered (kila, mara, kwa) but no row or block mentions mara, tangu or duration. | applied |
| B5 | map | map `introducing-yourself` | major | Its frame needs -*na*- present verbs (-toka, -ishi, -sema), which are not ancestors, while it is gated behind the whole class system through `locative-ni-suffix`, which self-introduction (place names, no -*ni*) barely needs [V computed ancestor walk]. | applied |
| B6 | map, notes | `everyday-transactions` | major | The A1 buying concept has no request frame: the give-me / I'd-like forms need A2 grammar, and nothing says they are taught as chunks at A1; the bare imperative is called rude to strangers. | applied |
| B7 | notes | notes `common-verbs`, `home-vocab`, `family-vocab`, `jobs-vocab`, `describing-people` | major | Vocabulary mastery criteria test grammar that is not a prerequisite (conjugating 50 verbs, a six-sentence description graded for concord, possessives). | applied |
| B8 | map | map prerequisites | minor | Gaps: `relaying-simple-information` lacks `copula-ni-si`, `locative-copula-po-ko-mo`; `checking-understanding` lacks `yes-no-answers-and-tags`; `hedging-and-nuance` lacks `ability-permission-possibility`; `relative-amba` lacks `noun-class-pairs`/`demonstrative-concord` [V computed]. | applied |
| B9 | notes (now frequency) | notes §4.7 | minor | Licence re-checked at the source today: the FineWeb-2 card, the ODC-By quotes and the Common Crawl ToU quotes match; shard recount 12,669 docs, 5.12M tokens, top-1,000 64.8%, apostrophes 2,198 / 2,477 / 4 [V, V computed]. Two overreaches: calling a bundled rank table a Derivative Database as fact (it may be a Produced Work), and presenting DRM-free publication as an ODC-By requirement (ODC-By has no such clause). | applied |
| B10 | notes (now also phonology) | notes `penultimate-stress`, `enclitic-stress-shift`, `syllabic-m-n`, `r-l-distinction` | minor | Production criteria scored "transcript-only" cannot be measured (transcripts carry no stress or syllabification; ASR may normalise r/l). | applied |
| B11 | notes | notes §1 | minor | G2 "added" lists an existing id; "seven" extensions where G22 lists nine ids (eight extensions); no disjunction (au/ama) anywhere although a tag uses "au siyo". | applied |
| B12 | map, notes (now frequency) | map header and §7; notes `proverbs-and-references`, §4.3 | minor | (1) [V] on 7-Dec catalogue claims with no URL; (2) proverbs attributed to Steere 1870 (tales) and no note on pre-standard spelling or currency; (3) "no lemmatiser found today [I]" mixes a claimed search with an [I] tag. | applied |
| B13 | notes | notes §5 item 2 | minor | The stale README row is misquoted (the README says 51/40/39/36/28/17; the notes quoted 46/40/…). | applied |

**Reviewer B overall:** structure passes (validator OK, 220 blocks in order, all can-dos and
shared ids served, no invented text; the licence verdict is right). Verdict from B: FAIL until B1
is fixed; PASS WITH OPEN ITEMS once B1–B7 are addressed.

---

## Disagreement log

| # | topic | reviewer A | reviewer B | resolution | reason | status |
|---|---|---|---|---|---|---|
| 1 | B1 scope: `discourse-particles` and `possessive-contractions` recognition-only? | no comment | both recognition-only ("identification only", "recognition of the common set") | both kept productive; mastery lines include a productive part (tu, hata, basi; the listed fused kin and home forms); eti and kumbe recognition-first inside the block | learners do produce these and the forms are easy to test; the map rows already said "recognition first, then use" and "used in writing" *(judgement)* | resolved |
| 2 | Can the feed's correct-use check judge particle stance (`discourse-particles`)? | no comment | raised through B1 | pilot on scene transcripts before the concept's productive check is trusted | cannot be settled in documents; former open item 4; map §6 item 16 | owner |
| 3 | A2 option: a new concept `non-a-final-verbs` | offered as optional | no comment | declined; the rule sits in the five paradigms it changes and in the `common-verbs` entry flag | a separate concept would add count without new teaching *(judgement)* | resolved |
| 4 | A12 option: a new concept `persistive-ngali` | offered | no comment | declined; recognition notes in `conditional-ngali` and `a-tense-and-literary-tam` | learners meet it in those two places only *(judgement)* | resolved |
| 5 | B4 option: a new concept `frequency-and-duration` | no comment | offered as second option | declined; content added to `quantifier-concord` and `kwa-preposition` (B's first option) | extending two rows covers it without a new id | resolved |
| 6 | Question intonation: author's "high or rising final melody" vs A's penultimate peak with final fall | penultimate peak, final fall | no comment | A's description adopted with a verify tag; concept made recognition-only | safer than an English-like contour; neither opened a source | resolved |
| 7 | Verify the yes/no contour (`question-intonation`) against Ashton 1944 or Maw & Kelly 1975, or by F0 on FLEURS `sw_ke` | asked for the check | no comment | stays recognition-only until checked; no pitch scoring before | needs a source read or a measurement; former open item 3; map §6 item 15 | owner |
| 8 | B3 depth: one compact two-path evidence clause per block | no comment | asked for per-block clauses | category-level clause on every block plus hand-written replacements for every criterion B named as unmeasurable | the per-concept proving checklist (`curriculum-map.md` §8) is filled at content time | resolved |
| 9 | Do owners want a per-concept clause naming the exact Say-it target? | no comment | implied by B3 | decide at content time | former open note on log 8; map §6 item 20 | owner |
| 10 | A4 wording: syllabic nasal "before voiceless consonants (the nchi type)" | as quoted | no comment | worded "before a monosyllabic stem whatever its first consonant" | the class 9/10 nasal is otherwise zero before voiceless consonants (A1's own rule) | resolved |
| 11 | README index row and FE-21 list for sw (B1, B13) | no comment | raised | `docs/curriculum/README.md` should read 51/46/42/37/28/17 = 221 and list the sw recognition-only grammar concepts; not edited by this session | file owned elsewhere; former open item 1; map §6 item 13 | owner |
| 12 | FE-21 exemption for `general-relative`, `positional-and-contactive-extensions`, `classical-and-poetic-morphology`, `dialect-morphology-recognition` | no comment | raised through B1 | requested | owner decision; former open item 2; map §6 item 14 | owner |
| 13 | Lawyer: FineWeb-2 lemma table as Derivative Database or Produced Work; Common Crawl ToU (B9) | no comment | raised | asked; only matters if FineWeb-2 returns as primary (log 20) | legal question; former open item 5; map §6 item 17 | owner |
| 14 | HCS 2.0: buy ELRA-W0119 or drop it | no comment | no comment (author's §5 item 3) | not used, not even internally, without the ELRA licence | owner purchase decision; former open item 6; map §6 item 18 | owner |
| 15 | LX-8 lemmatiser rules for extended verbs; lemma coverage per band before targets are enforced | no comment | no comment (author's map §6 item 9) | targets are planning numbers until measured | engineering; former open item 7; map §6 items 9 and 19 | owner |
| 16 | Transcript scoring at character or morpheme level; phoneme and prosody scoring before pronunciation production becomes a gate (B10) | no comment | raised | production is practice feedback until scoring exists | engineering; former open item 8; map §6 item 20 | owner |
| 17 | Leipzig licence (read at the source by a human) and Common Voice `sw` licence on Mozilla Data Collective | no comment | no comment (author's §5 items 7, 11) | both stay out of use until read | licence reading blocked (anti-bot page, moved dataset); former open item 9; map §6 item 20 | owner |
| 18 | All Swahili-language claims remain [I]; the map §6 judgement calls (-li-/-me- order, copula omission, Kenyan acceptance list, implosives and aspiration, conjoined-noun concord) | checked from memory only | checked from memory only | carried as judgement calls; the migration checked only the phoneme inventory against a secondary source (`phonology/sw.md`) | no reference grammar was opened by anyone; former open item 10; map §6 items 1–12 and 21 | owner |
| 19 | The 9 December additions: answer polarity in `yes-no-answers-and-tags`, B1 placement of `everyday-euphemisms-and-taboo` | not contested | not contested | kept; map §6 item 12 | the author asked for confirmation (old notes §5 item 1); neither reviewer objected | resolved |
| 20 | Frequency primary: ODC-By 1.0 (FineWeb-2) is not in `STANDARD.md` §2.4's allowed set (migration finding) | not reviewed (standard posted after the review) | B9 confirmed the ODC-By licence clears commercial use | primary switched to Swahili Wikipedia (CC BY-SA 4.0, server-side); FineWeb-2 kept as internal cross-check | the gate's licence rule cannot be met with ODC-By; asking session 7 / the owner to add ODC-By 1.0 to the allowed set, then restore FineWeb-2 as primary; map §6 item 23 | owner |
| 21 | Frequency primary after ODC-By-1.0 joined the allowed set (evidence pass; supersedes the premise of row 20) | not reviewed | not reviewed | FineWeb-2 card and ODC-By 1.0 legal text were read 2026-12-09 and both say ODC-By 1.0 (commercial use explicit, §3.1), and `STANDARD.md` §2.4 now lists ODC-By-1.0, so the licence bar in row 20 no longer holds. Primary stays Swahili Wikipedia: pin, counts and build are computed on it, and a switch needs a rebuild | licence obstacle removed; switching primary is a rebuild decision, recorded in map §6 item 23 | resolved |

---

## Resolution detail (interim, 9 Dec 2026)

The resolver's table as written before the migration (decisions and what changed). "accepted"
there is "applied" in the tables above.

| Finding | Decision | What changed | Why |
|---|---|---|---|
| A1 | accepted | Map row and implementation line of `nasal-concord-class-9-10` list the exceptions (-*ema* → nj-, monosyllabic stems, w → mb, -*ote* y-/z-, irregular 11→10 plurals); notes Form and mastery item updated; `noun-class-u-abstract` errors point to it. | Correct [I]; these are among the most frequent class 9/10 forms. |
| A2 | accepted (concept option declined) | Non-a-final rule added to the Form of `negative-present-and-future`, `subjunctive`, `imperative-swahili`, `applicative-extension`, `passive-extension`, and to the map rows of the first four plus passive; `common-verbs` links its flag to these rules. No new concept `non-a-final-verbs`. | Correct [I]. The rule is one line inside each paradigm and the `common-verbs` entry flag already marks the verbs, so a separate concept would add count without new teaching *(judgement)*. |
| A3 | accepted | `time-clauses` re-described in map and notes (kabla ya + infinitive; kabla + negative -*ja*- verb; baada ya + infinitive or kuwa/-*me*- clause; mpaka/hadi); prerequisite `negative-past-and-perfect` added; Typical errors replaced. | Correct [I]; the old text taught a non-standard form. |
| A4 | accepted | `prenasalised-consonants` and `syllabic-m-n` rows and notes; map §4; notes §3 inventory and "The pronunciation card must show" now mark the syllabic, stressed nasal before monosyllabic stems. | Correct [I]. The reviewer's "before voiceless consonants (the nchi type)" is covered by "before a monosyllabic stem whatever its first consonant", since the cited cases are monosyllabic. |
| A5 | accepted (with verify tag) | `question-intonation` re-described in map row, map §4, notes block and notes §3: penultimate peak with final fall; final rise not the reference; row ends "recognition only"; open item added. | Plausible and safer than an English-like contour; still [I] until Ashton or Maw & Kelly is read. |
| A6 | accepted | -*singe*- in `conditional-nge` (map and notes); -*singali*- in `conditional-ngali`. | Correct [I]. |
| A7 | accepted | Passive allomorphs re-described in map row, implementation line and notes. | Correct [I]. |
| A8 | accepted | `days-months-seasons` map row and notes; map §6 item 11 marked settled. | Correct [I]. |
| A9 | accepted | Notes `numbers-time`: kumi Bantu; origin tag noted in entry data. Map row already right. | Correct [I]. |
| A10 | accepted | `swahili-time` map row and notes: counted from dawn/dusk (about 6 a.m./p.m.), *saa moja* = 7 o'clock. | Correct [I]. |
| A11 | accepted | gani added (invariable, contrasted with -*pi*); names asked with *nani*; map row and notes. | Correct [I]. |
| A12 | accepted (as recognition notes, no new concept) | Persistive -*ngali*- added to `conditional-ngali` (map and notes) and `a-tense-and-literary-tam`. | Correct [I]; a recognition note in the two places learners meet it is enough *(judgement)*. |
| A13 | accepted | `locative-ni-suffix` (map and notes): no -*ni* on person/animate nouns; Typical errors extended; `kwa-preposition` covers kwa + person. | Correct [I]. |
| A14 | accepted | Notes `greetings-politeness`: casual, young and urban speech in both Tanzania and Kenya. | Correct [I]. |
| A15 | accepted | Notes `word-building` and `jobs-vocab`: -*aji* productive, -*i* lexical. | Correct [I]; removes an internal inconsistency. |
| A16 | accepted | `ability-permission-possibility` map row and notes: ku- required in the standard; dropped form recognised, accepted in chat-register grading, not taught. | Matches the variety policy (standard taught). |
| B1 | partly accepted | 14 map rows now end "recognition only" (listed in the map's resolution note and notes §1): grammar `general-relative` (production at C1 named), `positional-and-contactive-extensions`, `classical-and-poetic-morphology`, `dialect-morphology-recognition`; register/vocabulary `kenyan-tanzanian-variety-awareness`, `informal-messages`, `sheng-awareness`, `kenyan-tanzanian-lexical-differences`, `code-switching-awareness`, `urban-slang`, `strong-language-awareness`; pronunciation `question-intonation`, `kenyan-pronunciation-features`, `regional-accents`. Notes §1 lists them; §5 item 9 asks for the FE-21 exemption; README row and list routed to its owner (§5 item 2). **Not marked:** `possessive-contractions`, `discourse-particles` (mastery lines now include a productive part). | The blocker is real. But learners do produce tu, hata, basi and the common fused kin forms; marking them recognition-only would remove a production target that is easy to test *(judgement)*. See the disagreement log. |
| B2 | accepted | `kenyan-tanzanian-variety-awareness`: A1-level test (fixed set of labelled everyday pairs, matching on day 1, recall later), recognition only; accent identification deferred to B1. | The old evidence was unachievable at A1. |
| B3 | accepted | Notes §2 opens with the evidence rule and five evidence shapes (G, V, P, F, R); every one of the 220 blocks now ends with an **Evidence** line naming both paths; the named unmeasurable criteria (`past-li`, `concord-tracking-in-long-text`, `written-cohesion`, `fine-tam-choice`, `register-switching`, `online-tone-and-register`, `self-repair-and-restructuring`, `cross-cultural-mediation`, `managing-online-friction`, `regional-accents`, `building-consensus`, `religious-and-coastal-formulas`, `idiomatic-fluency`, `debate-and-persuasion`, `steering-a-discussion`, `synthesis-of-sources`, `allusion-and-wordplay`, `explaining-how-a-text-works`, `fine-modification`, `genre-conventions`, `social-meaning-of-variation`, `institutional-and-diplomatic-register`, `prosody-for-precision`) are replaced by counts over items or scene-rubric items; long writing is lesson-only practice. | The evidence lines are per category rather than hand-written per concept; the per-block "Teach and test" text keeps the concept-specific item types. Good enough for content authors; the per-concept proving checklist (`curriculum-map.md` §8) is filled when content is written. |
| B4 | accepted | `quantifier-concord` (mara + numeral, mara ngapi, kila + time noun) and `kwa-preposition` (kwa, kwa muda wa, tangu) re-described in map and notes; §1 G16 row corrected. | The claim was untrue against the rows. Extending two rows avoids a new concept *(judgement)*. |
| B5 | accepted | `introducing-yourself` prerequisites: `subject-prefixes-and-concord`, `present-na`, `copula-ni-si`, `greetings-politeness`; `locative-ni-suffix` dropped; row and notes say place names take no -*ni*. | Confirmed by reading the rows. |
| B6 | accepted | `everyday-transactions` (map and notes): naomba + noun and the give-me form as fixed A1 chunks, analysed at A2; `imperative-swahili` row and notes say the same. | Confirmed; A1 needs a request move. |
| B7 | accepted | Vocabulary Evidence tests the words only (recognition, recall with class pair, two days); the sentence-building criteria in `common-verbs`, `home-vocab`, `family-vocab`, `jobs-vocab`, `describing-people`, `food-drink-vocab` moved to "Practice" pointing at the phrasing or grammar concepts; the other vocabulary blocks' old mastery text is relabelled "Practice target (not the gate)". | Vocabulary mastery must not fail for grammar reasons. |
| B8 | accepted | Prerequisites added to `relaying-simple-information`, `checking-understanding`, `hedging-and-nuance`, `relative-amba`; notes point to them. Validator OK. | Confirmed against the notes' frames. |
| B9 | accepted | Notes §4.7: Derivative Database reading tagged *(judgement)*, the Produced Work reading stated and sent to the lawyer question (§5.4); DRM-free publication re-worded as optional. Reviewer B's recount recorded in §4.4. | B re-read ODC-By today; the resolver agrees the text has no technological-measures clause in the quoted parts and defers the classification to the lawyer. |
| B10 | accepted | `penultimate-stress`, `enclitic-stress-shift`, `syllabic-m-n`, `r-l-distinction`: production criteria marked practice feedback; listening discrimination is the measurable evidence now; the P evidence shape says the same. | Transcripts carry no stress or syllabification. |
| B11 | accepted | §1 G2 wording; extension count corrected (eight extension concepts, G22 also lists `impersonal-passive-formal`); au/ama added to `everyday-connectors` map row and notes; G17 note. | Confirmed. |
| B12 | accepted | (1) Map header, §3 table and §7: the 7-Dec catalogue claims retagged [I] with "seen 7 Dec 2026, no URL recorded". (2) `proverbs-and-references`: Taylor 1891 and Velten 1907 for proverbs, Steere for tales; respell to the standard and check currency in FineWeb-2 counts. (3) §4.3: "none known to me [I]; the only search today was one guessed UD URL [V]". | Confirmed against `african-creole.md` and the tagging rule. |
| B13 | accepted | Notes §5 item 2 quotes the README correctly (51/40/39/36/28/17) and routes the README edit and the recognition-only list to its owner. | Confirmed (README line 44). The reviewer's "A2 figure" wording is slightly off (the misquote was in the A1 position) but the substance is right. |

---

---

## Post-review changes (migration)

Substantive changes made on 9 December 2026 in the migration to `STANDARD.md`, which neither
reviewer saw:

1. **New concept `confusable-verbs`** (B1 vocabulary, prerequisite `common-verbs`, can-do
   `cando.b1.vocabulary`): the universal domain `v-confusable-verbs` had no concept and is not
   n/a for Swahili. Five pairs (-leta/-peleka, -ondoka/-acha, -sikia/-sikiliza,
   -ona/-tazama/-angalia, -jua/-fahamu), all [I]; map §6 item 22 asks for a check. Map counts
   now 51/46/42/37/28/17 = 221, 203 counted; `validate.py` OK [V computed].
2. **`compound-tenses-kuwa`** now names the future perfect (-ta-kuwa + -me-), which its form
   already allowed, so that `g-future-anteriority` is covered (map row, implementation line and
   notes Use) [I].
3. **Coverage block** added to the map (`## Completeness checklist`), built from the interim
   completeness table, which is kept below it verbatim. n/a: `g-case-system` only. Domain notes
   are [I] *(judgement)*.
4. **Notes rewritten** to the five-field entries. Field mapping is described in the notes
   header; for phrasing and register entries, **Pitfalls** is the old "Register boundary" text
   (no new error claims); for vocabulary, **Use** is the map row's situations; every
   **Sources** field is new and names the map's source keys as not read [I] plus the map row
   [V-doc].
5. **Phonology file** built from old notes §3, map §4 and the eighteen pronunciation blocks; the
   IPA tables were compared today with a secondary source (English Wikipedia "Swahili",
   Phonology section, citing Contini-Morava 1997 and Mohamed 2001) [V, secondary]; the
   implosive and aspiration remarks of map §4 are consistent with it. Common errors for ten
   concepts whose old block named no native language were written from old §3's hard contrasts
   or marked "no native-language pattern recorded" [I].
6. **Frequency primary switched** from FineWeb-2 (ODC-By 1.0) to Swahili Wikipedia (CC BY-SA
   4.0), log row 20; licence texts re-read today [V]; the 2026-12-01 dump downloaded, pinned by
   sha1 and counted [V computed]. Map §3 table rows for FineWeb-2 and Wikipedia updated.
7. **Owner items**: every former open item is now an `owner` log row (11–18, 2, 7, 9) and a map
   §6 item (13–21, 23).

---

## Post-migration check (reviewer C)

A third independent AI pass (reviewer C, 9 December 2026; lens: linguistic accuracy and evidence
honesty) over **only** the material the migration added, listed under "Post-review changes
(migration)" above. Reviewer C saw `STANDARD.md` §2, the five sw files and this file; it did not
open any reference grammar or dictionary (TUKI04, Mohamed 2001, Ashton 1944 were not available),
so Swahili claims stay [I] as before. No native speaker or Swahili linguist was involved.

**What was checked.**
- New concept `confusable-verbs` (map row, implementation line, coverage row, notes entry): B1
  level matches the §3.3 domain `v-confusable-verbs` (B1); prerequisite `common-verbs` is
  sensible; the five pairs and glosses agree with reviewer C's own knowledge [I]; the notes
  Pitfalls carried a false native-language claim (finding C1).
- `compound-tenses-kuwa` future perfect (-ta-kuwa + -me-): correct as a form [I]; B1 placement
  ahead of the B2 domain `g-future-anteriority` is fine.
- Coverage block: all rows read; no false claim found about Swahili (n/a only for
  `g-case-system`, which is right: no nominal case) [I].
- Notes: every Form / Use / Pitfalls line whose text is not in the interim notes (git `652f980`)
  was listed by script (255 lines: 47 Form, 136 Use, 72 Pitfalls) and at least 40 were read
  closely, grammar first (`compound-tenses-kuwa`, `confusable-verbs`, `numbers-time`,
  `swahili-time`, `days-months-seasons`, `colors-vocab`, `jobs-vocab`, `word-building`,
  `common-verbs`, `family-vocab`, `body-vocab`, `large-numbers-and-fractions`,
  `proverbs-and-references`, the 18 pronunciation Use lines, and the phrasing and register
  Pitfalls). Almost all are the interim text moved field by field (vocabulary Scope became Form,
  the map row became Use, the Register boundary became Pitfalls); no invented Swahili sentence
  was found. The only new error claim that was wrong is C1.
- Phonology: the IPA tables were re-compared today with the same secondary source (English
  Wikipedia "Swahili", Phonology, raw wikitext) [V, secondary]: every phoneme, the implosive
  variants, the bracketed loan fricatives and aspirates, and the no-tone statement match;
  findings C2–C4 make the file say exactly what the source says. Every Minimal pairs field was
  read: all are labels, none is a word pair; one label described a contrast that does not occur
  (C5). The ten migrated Common errors lines were read (C6, C7).
- Frequency: the primary did change (FineWeb-2 ODC-By 1.0 to Swahili Wikipedia CC BY-SA 4.0)
  and the reason is honest. Re-checked today with curl [V]: the licence URL
  https://creativecommons.org/licenses/by-sa/4.0/legalcode.en returns 200 and is the
  Attribution-ShareAlike 4.0 International legal code, with no NonCommercial or NoDerivatives
  term; the quoted §3(a) wording ("a notice that refers to this Public License") and §2(a)(5)(C)
  heading ("No downstream restrictions") are present; the Wikimedia Terms of Use name CC BY-SA 4.0
  and the unversioned GFDL; the dump URL answers 200 and its sha1 in `swwiki-20261201-sha1sums.txt`
  is `08cf92f5cc6f570b21b43b070a4835722e5e3130`, as pinned. `commercial_use: yes` and
  `share_alike: yes` are right. The word counts were not recomputed.
- No owner row in the disagreement log asked for this check, so none was closed. Map §6 item 22
  (check the `confusable-verbs` pairs against TUKI04 and a learner grammar) stays: reviewer C
  could not open either source (row C9).

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| C1 | notes | `confusable-verbs` Pitfalls | major | Said es, fr, pt-BR, zh-Hans and hi each have one verb for bring/take, leave and hear/listen. False for es (traer/llevar, oír/escuchar, salir/dejar), fr (apporter/emporter, entendre/écouter, partir/laisser), pt-BR (trazer/levar, ouvir/escutar, sair/deixar) and zh-Hans (带来/带走, 听/听见, 离开/留下); hi distinguishes bring and take (lana / le jana) [I]. | applied: en kept for leave, hi kept for hear/listen (sunna), the others marked "no transfer error recorded"; -acha's stop and let uses added |
| C2 | phonology | Inventory, consonant table | minor | Row header "Voiced stop (often implosive)": the cited source lists plosive and implosive as variants and gives no frequency; "often" was not sourced. | applied: "(plosive or implosive)" |
| C3 | phonology | Inventory, aspiration note | minor | The source lists breathy voiced aspirates /bʱ dʱ dʒʱ ɡʱ/ as well as /pʰ tʰ tʃʰ kʰ/; the note gave only the voiceless set while claiming to follow the source. | applied: both sets named, the breathy set marked as not in the table |
| C4 | phonology | Inventory, vowels | minor | "Agreeing with" the secondary source hid that the same article also reports Polomé 1967 on unstressed allophones and final [ə], and calls doubled vowels long. | applied: note added; teaching target unchanged |
| C5 | phonology | `palatal-and-velar-nasals` Minimal pairs | minor | "ny versus n + y across a syllable boundary" is not a contrast the standard spelling or syllable structure produces (ny is always one consonant). | applied: replaced by the label "ny versus n before the same vowel" |
| C6 | phonology | `palatal-and-velar-nasals` Common errors | minor | "en, zh-Hans have /ŋ/ only finally": English has medial /ŋ/ (the singer type); the point is that neither has it word-initially. | applied: "never word-initially" |
| C7 | phonology | `vowel-sequences-and-glides` Common errors | minor | "merging two identical vowels into ... a diphthong": identical vowels cannot form a diphthong. | applied: long vowel for identical vowels, diphthong for different ones |
| C8 | frequency | Sources, reason for the choice | minor | "the only Swahili text source in the allowed set" large enough was stated as fact; the search was not exhaustive. | applied: hedged to "found by this session (not an exhaustive search [I])" |
| C9 | map, notes | `confusable-verbs` pair list | minor | The five pairs and glosses are still unchecked against a dictionary; reviewer C agrees with them from knowledge only [I]. | owner (map §6 item 22, already listed) |

---

## Verdict

**PASS (curriculum gate C1–C6 after the migration).** The interim verdict was PASS WITH OPEN
ITEMS: the blocker (B1) and every major (A1–A4, B2–B7) were applied; nothing was rejected. No
blocker remains and no concept is pending. Items that need an owner, a lawyer, engineering or a
source read are `owner` rows above, never `open`. No native speaker or Swahili linguist checked
any of this work, and none is promised.

---

## Sources opened by the interim author (old notes §6, 9 December 2026) [V]

- FineWeb-2 dataset card: https://huggingface.co/datasets/HuggingFaceFW/fineweb-2 (raw
  `README.md`); shard https://huggingface.co/datasets/HuggingFaceFW/fineweb-2/resolve/main/data/swh_Latn/test/000_00000.parquet
- ODC-By 1.0: https://opendatacommons.org/licenses/by/1-0/
- Common Crawl Terms of Use: https://commoncrawl.org/terms-of-use
- FLEURS dataset card: https://huggingface.co/datasets/google/fleurs (raw `README.md`)
- Common Voice 17.0 card (notice of move to Mozilla Data Collective):
  https://huggingface.co/datasets/mozilla-foundation/common_voice_17_0
- Leipzig: https://wortschatz.uni-leipzig.de/en/download/Swahili (anti-bot page) and
  https://downloads.wortschatz-leipzig.de/corpora/swa_newscrawl_2011_10K.tar.gz
- FrequencyWords: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/sw/sw_50k.txt (404)
- wordfreq README: https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md
- UD guess: https://raw.githubusercontent.com/UniversalDependencies/UD_Swahili-Ref/master/README.md (404)

Reference grammars and dictionaries (not read, [I]; full entries in the map §7): Mohamed 2001;
Ashton 1944; Thompson & Schleicher 2001; Contini-Morava 1994; TUKI 2004; KICD, TIE and KNEC
syllabi; Steere 1870 (PD tales), Taylor 1891 and Velten 1907 (PD proverb and text sources);
Maw & Kelly 1975 (intonation, cited in review).

---

## Evidence pass (sources fetched)

Run 2026-12-09 on the five Swahili files. Every upgrade below traces to a passage read that day.

| # | source | URL | result | claims checked | upgraded | corrected |
|---|---|---|---|---|---|---|
| E1 | English Wikipedia "Swahili" (Phonology, Orthography, Grammar) | https://en.wikipedia.org/wiki/Swahili | fetched 2026-12-09 (raw wikitext) | vowel inventory, consonant table, aspiration, tone, digraphs, q/x/c, noun-class concord table | 9 | 1 |
| E2 | ODC-By 1.0 legal text | https://opendatacommons.org/licenses/by/1-0/ | fetched 2026-12-09 | version, §3.1 commercial use, §4.3 notice | 0 (tags already V, reformatted) | 1 |
| E3 | FineWeb-2 dataset card (raw README) | https://huggingface.co/datasets/HuggingFaceFW/fineweb-2 | fetched 2026-12-09 | `license: odc-by`, "ODC-By v1.0", swh_Latn row 569,542,024 words / 1,206,300 docs | 0 (already V) | 0 |
| E4 | CC BY-SA 4.0 legal code | https://creativecommons.org/licenses/by-sa/4.0/legalcode.en | fetched 2026-12-09 | version, no NC term in the grant, ShareAlike | 0 (already V) | 0 |
| E5 | WALS Swahili | https://wals.info/languoid/lect/wals_code_swa | fetched 2026-12-09; feature table came back empty, only metadata and references | none | 0 | 0 |
| E6 | PHOIBLE Swahili | https://phoible.org/languages/swah1253 | fetched 2026-12-09; lists inventories SPA 145 (36 segments) and AA 823 (37); the inventory page returned a full IPA chart, not usable | none (no claim rests on it) | 0 | 0 |
| E7 | Kielipankki, Helsinki Corpus of Swahili | https://www.kielipankki.fi/corpora/hcs/ | fetched 2026-12-09 | usage class, size, ELRA | 1 | 1 |
| E8 | FLEURS dataset card | https://huggingface.co/datasets/google/fleurs | fetched 2026-12-09 | `cc-by-4.0`, Swahili in language list | 0 (already V) | 0 |
| E9 | BAKITA homepage | https://www.bakita.go.tz/ | fetched 2026-12-09 | terminology and dictionary work | 1 | 0 |

Upgrades (11): `phonology/sw.md` digraph, q/x and c bullet (1); map §4 vowel and no-tone bullets (2); map §7 BAKITA entry (1); seven `notes/sw.md` Form checks (`noun-class-m-wa`, `noun-class-pairs`, `subject-prefixes-and-concord`, `noun-class-u-abstract`, `noun-class-15-infinitive`, `locative-classes-16-18`, `animate-noun-concord`), each limited to what the concord table states. Existing `[V, secondary]` tags in the phonology file were rewritten as full `[V English Wikipedia ...]` tags (format only, not counted). Downgrades: none. WALS and PHOIBLE were reachable but gave nothing usable; Ashton, Mohamed, Contini-Morava, Polomé, Lodhi, Thompson and Schleicher, TUKI04 and the CEFR companion volume were not opened and stay `[I]`.

### Corrections and downgrades

| # | file | concept or section | before | after | source |
|---|---|---|---|---|---|
| 1 | frequency, map | Helsinki Corpus of Swahili row; map §7 | annotated version "CLARIN ACA+NC; commercial only via ELRA-W0119" [I] | page shows "CLARIN RES +PLAN+BY+NC+LOC+NORED+ND"; no ELRA route and no word count on the page; status stays rejected | E7 |
| 2 | frequency, map | primary-source paragraph; map §4 sources table; map §6 item 23 | "ODC-By 1.0 is not in the standard's allowed set" | ODC-By-1.0 is in `STANDARD.md` §2.4; the card and licence page say ODC-By 1.0; Wikipedia stays primary, switch is an owner rebuild decision (log row 21) | E2, E3 |
| 3 | phonology | Inventory, notes on the table | prenasalised stops presented only as single onsets | added: the source says multiple studies classify prenasalisation as consonant clusters; the card's single-unit treatment is a teaching choice | E1 |

## Q2 spot-check (Fable 5.1, 2026-12-09)

**Q2: 5 sampled, 0 errors, upgrades stand.** Claims upgraded by the evidence pass were listed by diff of the four content files between `d0240afd` and the branch head (26 new `[V]`/`[V-att]` tags, duplicates on one line counted separately); sample = `random.Random("Q2-sw-2026-12-09").sample`, at least 10 % and at least 5. Each cited source was re-fetched by the checker itself with curl (WebFetch was not available in the session); PDFs were read with pdftotext or rendered to images; Wikipedia pages as raw wikitext. Error = the fetched text does not state the tagged claim or the cited section. Gate: at most 5 % errors.

| # | file:line | tag (short) | result | what the source says |
|---|---|---|---|---|
| 3 | `sw.md:830` | [V BAKITA homepage, www.bakita.go.tz, read 2026-12-09]… | hold | bakita.go.tz: 'Istilahi na Kamusi' section |
| 7 | `notes/sw.md:101` | [V English Wikipedia "Swahili", en.wikipedia.org/wiki/Swahil… | hold | Swahili raw: subject-prefix table ni-, tu-, u-, ... and class prefixes |
| 9 | `notes/sw.md:467` | [V English Wikipedia "Swahili", en.wikipedia.org/wiki/Swahil… | hold | raw: class 11 takes class 10 plural; class 14 abstractions with no plural |
| 11 | `notes/sw.md:481` | [V English Wikipedia "Swahili", en.wikipedia.org/wiki/Swahil… | hold | raw: classes 16-18 locatives; -ni nouns take 16-18 agreement; pa-/ku-/mu- senses |
| 16 | `phonology/sw.md:41` | [V English Wikipedia "Swahili", en.wikipedia.org/wiki/Swahil… | hold | raw consonant table cites Mohamed 2001 p. 4 |
