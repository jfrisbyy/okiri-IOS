# Swahili (sw): reviews, resolution and verdict

**Status:** resolver's file, session 8 (languages B), 9 December 2026. Written to the standard
in `docs/curriculum/notes/README.md` §4. Files reviewed and resolved:
`docs/curriculum/sw.md` (the map) and `docs/curriculum/notes/sw.md` (the teaching notes).

**Who reviewed.** Both reviewers were AI. Each worked without seeing the other's findings. **No
native speaker of Swahili and no Swahili linguist checked any of this work, and none is
promised.** Where the AI reviewers and the resolver could not settle a point, it is logged
below as open, not hidden.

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
  (220 concepts; 51/46/41/37/28/17, unchanged) [V computed]. A script confirmed 220 notes
  blocks whose ids and order match the implementation list exactly, and 220 Evidence lines
  [V computed].

---

## Reviewer A: linguistic accuracy

Reference inventory used: no CEFR-aligned inventory exists for Swahili; placements were checked
against the foreign-learner sequence of Mohamed 2001, Thompson & Schleicher 2001, Ashton 1944,
US university courses (ACTFL/NALRC guidelines) and the KICD/TIE syllabi, all from memory [I].
Nothing was opened.

| # | Severity | Where | Finding |
|---|---|---|---|
| A1 | major | map and notes `nasal-concord-class-9-10` (also `adjective-concord`) | The class 9/10 nasal rule omits the exceptions that cover some of the most frequent adjectives and numerals: -*ema* gives nj- (not ny-), monosyllabic stems keep the nasal before voiceless consonants (the *mpya* type), w becomes mb (*mbili*), and -*ote* takes y- in class 9. As written, the rule generates wrong forms. |
| A2 | major | notes `negative-present-and-future`, `subjunctive`, `imperative-swahili`, `applicative-extension`, `passive-extension`; map A1 row | Verbs not ending in -*a* (mostly Arabic loans: the -*rudi*, -*jibu*, -*fikiri*, -*samehe* types) keep their final vowel: no -*i* in the negative present, no -*e* in the subjunctive, plural imperative -*ni*, extensions -*ia*/-*iwa*. The rules are stated without this exception; only a data flag in `common-verbs` mentions it. |
| A3 | major | map and notes `time-clauses` | The standard finite "before" construction is kabla + a negative -*ja*- verb (without *ya*); the notes treat it as a doubtful variant and offer "kabla ya + tensed clause", which is non-standard. |
| A4 | major | `prenasalised-consonants`, `syllabic-m-n`, `penultimate-stress`; map §4; notes §3 | The class 9/10 nasal (and class 1/3 m-) is syllabic and stressed before a monosyllabic stem (the *mbwa*, *nchi*, *mtu* types). The rule "mb, nd … single onsets, word-initially too" would split and stress very frequent A1 nouns wrongly on the pronunciation card. |
| A5 | minor | `question-intonation`, `focus-intonation`; map §4; notes §3 | "High or rising final melody" looks like English transfer; descriptions report raised pitch on the penultimate syllable followed by a fall (Ashton 1944; Maw & Kelly 1975 [I]). Keep it recognition-only until checked. |
| A6 | minor | `conditional-nge`, `conditional-ngali` | The usual standard negative is -*singe*- (and -*singali*-); ha- + -*nge*- is the secondary form. |
| A7 | minor | `passive-extension` | Allomorph conditioning: vowel-final Bantu roots take -*liwa*/-*lewa*; -*iwa*/-*ewa* belongs to monosyllabic roots and non-a-final loans. |
| A8 | minor | `days-months-seasons` | Thursday (*Alhamisi*) is also outside the Juma- + number series, not only Friday. |
| A9 | minor | notes `numbers-time` | *kumi* is Bantu, not Arabic; it is invariable but not Arabic. |
| A10 | minor | `swahili-time` | The count starts at dawn, about 6 a.m.; *saa moja* is 7 o'clock. "Counted from about 7 a.m." invites an off-by-one card. |
| A11 | minor | `questions-and-question-words` | *gani* (invariable) is missing; names are asked with *nani*, not *nini*. |
| A12 | minor | `conditional-ngali`, `a-tense-and-literary-tam` | The persistive -*ngali*- ("still") has no mention and will be misread as the conditional. |
| A13 | minor | `locative-ni-suffix`, `kwa-preposition` | -*ni* is not added to nouns for people and animates; "to/at someone" is kwa + noun. |
| A14 | minor | notes `greetings-politeness` | mambo/poa labelled "(young people, Kenya)"; the exchange is pan-East African and very common in Tanzania. |
| A15 | minor | notes `word-building` vs `jobs-vocab` | The agent suffix is given as -*ji*/-*i*; the productive agent nominaliser is -*aji* (plus lexical -*i*). |
| A16 | minor | notes `ability-permission-possibility` | "ku- retained or dropped: both heard" with no register label; ku- dropping after -*weza* is colloquial. |

**Reviewer A overall:** the map and notes are linguistically sound on the main systems (classes
and concords, TAM markers, object markers, extensions and their order, locatives, ndi-, relatives,
answer polarity, no lexical tone, five vowels, penultimate stress, loan consonants, ng'/ng).
Placements are defensible. Errors are concentrated in morphophonological descriptions that a
lesson or grader would apply literally (A1–A4). No invented sentences found. Verdict from A:
PASS WITH OPEN ITEMS until A1–A4 are fixed; A5 stays recognition-only until checked.

---

## Reviewer B: learning design and evidence

| # | Severity | Where | Finding |
|---|---|---|---|
| B1 | blocker | map implementation list | About 20 concepts are recognition-only in the notes, but no map row ends "recognition only", the convention that sets `productive = false`. B2–C2 level-up would then demand production of Sheng, strong language and recognition-only grammar, or the feed would generate Say-it lines for them. sw is also missing from the README's FE-21 exemption lists. Listed: `general-relative`, `positional-and-contactive-extensions`, `possessive-contractions`, `discourse-particles`, `classical-and-poetic-morphology`, `dialect-morphology-recognition`, `sheng-awareness`, `strong-language-awareness`, `urban-slang`, `informal-messages`, `kenyan-tanzanian-lexical-differences`, `code-switching-awareness`. |
| B2 | major | notes `kenyan-tanzanian-variety-awareness` | An A1 counted concept whose mastery is "not assessed for production" and whose only test (which country is this clip from) is beyond an A1 listener; A1 level-up depends on unachievable evidence. |
| B3 | major | notes §2, all blocks | Mastery lines are not written to Okiri's rule (two days, recognition plus recall, one productive use for grammar, both paths). None names the feed path; many depend on lesson-only long tasks; most C1–C2 criteria are unmeasurable ("appropriate switching", "smooth repair", "calms a thread", "follows all", "reaches agreement" …). |
| B4 | major | notes §1 G16 | Frequency and duration are claimed as covered (kila, mara, kwa) but no row or block mentions mara, tangu or duration. |
| B5 | major | map `introducing-yourself` | Its frame needs -*na*- present verbs (-toka, -ishi, -sema), which are not ancestors, while it is gated behind the whole class system through `locative-ni-suffix`, which self-introduction (place names, no -*ni*) barely needs [V computed ancestor walk]. |
| B6 | major | `everyday-transactions` | The A1 buying concept has no request frame: the give-me / I'd-like forms need A2 grammar, and nothing says they are taught as chunks at A1; the bare imperative is called rude to strangers. |
| B7 | major | notes `common-verbs`, `home-vocab`, `family-vocab`, `jobs-vocab`, `describing-people` | Vocabulary mastery criteria test grammar that is not a prerequisite (conjugating 50 verbs, a six-sentence description graded for concord, possessives). |
| B8 | minor | map prerequisites | Gaps: `relaying-simple-information` lacks `copula-ni-si`, `locative-copula-po-ko-mo`; `checking-understanding` lacks `yes-no-answers-and-tags`; `hedging-and-nuance` lacks `ability-permission-possibility`; `relative-amba` lacks `noun-class-pairs`/`demonstrative-concord` [V computed]. |
| B9 | minor | notes §4.7 | Licence re-checked at the source today: the FineWeb-2 card, the ODC-By quotes and the Common Crawl ToU quotes match; shard recount 12,669 docs, 5.12M tokens, top-1,000 64.8%, apostrophes 2,198 / 2,477 / 4 [V, V computed]. Two overreaches: calling a bundled rank table a Derivative Database as fact (it may be a Produced Work), and presenting DRM-free publication as an ODC-By requirement (ODC-By has no such clause). |
| B10 | minor | notes `penultimate-stress`, `enclitic-stress-shift`, `syllabic-m-n`, `r-l-distinction` | Production criteria scored "transcript-only" cannot be measured (transcripts carry no stress or syllabification; ASR may normalise r/l). |
| B11 | minor | notes §1 | G2 "added" lists an existing id; "seven" extensions where G22 lists nine ids (eight extensions); no disjunction (au/ama) anywhere although a tag uses "au siyo". |
| B12 | minor | map header and §7; notes `proverbs-and-references`, §4.3 | (1) [V] on 7-Dec catalogue claims with no URL; (2) proverbs attributed to Steere 1870 (tales) and no note on pre-standard spelling or currency; (3) "no lemmatiser found today [I]" mixes a claimed search with an [I] tag. |
| B13 | minor | notes §5 item 2 | The stale README row is misquoted (the README says 51/40/39/36/28/17; the notes quoted 46/40/…). |

**Reviewer B overall:** structure passes (validator OK, 220 blocks in order, all can-dos and
shared ids served, no invented text; the licence verdict is right). Verdict from B: FAIL until B1
is fixed; PASS WITH OPEN ITEMS once B1–B7 are addressed.

---

## Resolution table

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

## Disagreement log

1. **B1 scope: `discourse-particles` and `possessive-contractions`.** Reviewer B lists both as
   recognition-only (B's reading of "identification only" and "recognition of the common set").
   The author's map row for `discourse-particles` says "recognition first, then use", and the
   `possessive-contractions` row says "heard in speech and used in writing". Reviewer A did not
   comment. **Outcome:** resolver keeps both productive and rewrites their mastery lines to
   include a productive part (tu, hata, basi; the listed fused kin and home forms), with eti and
   kumbe recognition-first inside the block. **Open:** whether the feed's correct-use check can
   judge particle stance reliably; a pilot on scene transcripts would settle it.
2. **A2 option: a new concept `non-a-final-verbs`.** Reviewer A offered it as optional.
   **Outcome:** declined; the rule sits in the five paradigms it changes and in the
   `common-verbs` entry flag. Not open.
3. **A12 option: a new concept `persistive-ngali`.** **Outcome:** declined in favour of
   recognition notes in `conditional-ngali` and `a-tense-and-literary-tam`. Not open.
4. **B4 option: a new concept `frequency-and-duration`.** **Outcome:** declined; the content was
   added to `quantifier-concord` and `kwa-preposition`, as B's first option proposed. Not open.
5. **A5 versus the original author on question intonation.** The author wrote "high or rising
   final melody"; A says penultimate peak with a final fall. Neither opened a source.
   **Outcome:** A's description adopted with a verify tag and the concept made recognition-only.
   **Open:** settled by reading Ashton 1944 (intonation chapters) or Maw & Kelly 1975, or by
   measuring F0 on FLEURS `sw_ke` yes/no questions.
6. **B3 depth.** B asked for "one compact two-path evidence clause" per block. **Outcome:** a
   category-level clause on every block plus hand-written replacements for every criterion B
   named as unmeasurable. **Open:** whether owners want a per-concept clause naming the exact
   Say-it target; that is the §8 proving checklist, filled at content time.
7. **A4 wording.** A said the nasal is syllabic "before voiceless consonants (the nchi type)" as
   well as before monosyllabic stems. **Outcome:** worded as "before a monosyllabic stem whatever
   its first consonant", because the class 9/10 nasal is otherwise zero before voiceless
   consonants (A1's own rule). Not open.

No finding was rejected outright. A and B did not contradict each other on any point; their
fixes to `kwa-preposition` (A13 kwa + person; B4 duration and since) were merged.

---

## Verdict

**PASS WITH OPEN ITEMS.** The blocker (B1) and every major (A1–A4, B2–B7) were accepted and
applied; no blocker or major remains open in the files. Validator OK; 220 concepts and 220 notes
blocks. Open items (none can be closed inside this session's files):

1. **README index row and recognition-only list** (B1, B13): `docs/curriculum/README.md` still
   shows 211 (51/40/39/36/28/17); should be 51/46/41/37/28/17 = 220; and the sw recognition-only
   grammar list must be added to its FE-21 list. Owner of that file.
2. **FE-21 exemption** for the four recognition-only grammar concepts (`general-relative`,
   `positional-and-contactive-extensions`, `classical-and-poetic-morphology`,
   `dialect-morphology-recognition`). Owner decision.
3. **Question intonation contour** (A5): verify against Ashton 1944 / Maw & Kelly 1975 or by F0
   measurement before any pitch scoring.
4. **Particle stance in scenes** (disagreement 1): check the correct-use check can judge
   `discourse-particles`.
5. **Lawyer:** is a bundled FineWeb-2 lemma table a Derivative Database or a Produced Work, and
   are ODC-By notices enough given Common Crawl's Terms of Use (B9)?
6. **HCS 2.0:** buy ELRA-W0119 or drop it (owner).
7. **LX-8 lemmatiser:** lemma rules for extended verbs, and lemma coverage per band, before level
   targets are enforced.
8. **Engineering:** transcript scoring at character or morpheme level; phoneme and prosody
   scoring before the pronunciation production criteria become gates (B10).
9. **Leipzig licence** (human read at the source) and **Common Voice `sw` licence** on Mozilla
   Data Collective.
10. **All Swahili-language claims remain [I]**: no reference grammar was opened by the author,
    either reviewer or the resolver. The map §6 judgement calls (-*li*-/-*me*- order, copula
    omission, Kenyan acceptance list, implosives and aspiration, conjoined-noun concord) stay
    open.
