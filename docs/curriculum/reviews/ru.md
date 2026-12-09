# Russian (ru): reviews, resolution and verdict

**Date:** 9 December 2026 (session 8, languages B). **Files reviewed:** `docs/curriculum/ru.md`
(the map) and `docs/curriculum/notes/ru.md` (the teaching notes), as the author left them: 245
concepts (228 + 17 added), 245 notes blocks, `validate.py` OK. Format:
`docs/curriculum/notes/README.md` §4.

**AI only.** Both reviewers and the resolver are AI. **No native speaker checked any of this
work, and none is promised.** Every Russian form and every TRKI placement is still [I] unless a
line below says otherwise, and the open items say which of them matter.

Each reviewer worked without seeing the other's findings. Reviewer A checked linguistic
accuracy. Reviewer B checked learning design, evidence and the frequency-source licence. The
resolver checked each finding on its merits against the map, the notes,
`docs/non-latin-foundation.md` §2.4, `docs/curriculum/README.md` and
`ios/Okiri/Models/ConceptTaxonomy.swift` (`recognitionOnlyIds`). The resolver opened one
source today: FrequencyWords `content/2018/ru/ru_50k.txt`
(https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/ru/ru_50k.txt),
re-downloaded and used to compute letter shares weighted by form counts over 651,934,644
letters [V computed]: ь 2.32%, ы 2.08%, б 1.95%, з 1.59%, г 1.52%, э 0.77%, ю 0.69%, ё 0.25%,
ф 0.15%, ъ 0.02%. That settles the frequency part of A10. No grammar or TRKI reference was
opened by the resolver, so the resolver's judgements on A1–A19 are [I] too.

**Result after resolution:** the map still has 245 concepts: none added, renamed, removed or
re-levelled. The notes have 245 blocks, one per id, with no duplicates, in map order, and each
block's level and category match the map [V computed by script today]. `python3
docs/curriculum/validate.py docs/curriculum/ru.md` reports OK.

---

## 1. Reviewer A: linguistic accuracy

Reference inventory as the reviewer recalled it [I]: the TRKI state standards (Elementary,
Basic and First levels; the Andryushina–Kozlova lexical minimums), the Avanesov orthoepic
tradition, Bryzgunova's IK system and RG80. Reviewer A opened no source today.

| # | Severity | Finding (summary) | Concept ids |
|---|---|---|---|
| A1 | major | The map gives the numeral rule as "1 + nominative, 2–4 + genitive singular, 5 and up + genitive plural". That is false for compounds (21 and 31 take the nominative singular, 22–24 the genitive singular). The notes are right, but the map text is what loads into the app. | `numbers-with-nouns` |
| A2 | major | "Voiceless ones voice before voiced ones (not before в)" omits the sonorants. Applied as written, it makes learners voice с before н, л, м, р. Only voiced obstruents trigger voicing, and в itself devoices. | `devoicing-and-assimilation`, `prepositions-and-clitics-in-speech` |
| A3 | major | The script track says Е always softens the consonant before it. It does not after ж, ш, ц, and many frequent loans keep a hard consonant before е. This bites in `script-loanwords-and-names`, billed as the fastest early win. | `script-letters-familiar`, `script-vowel-letter-pairs`, `script-loanwords-and-names`, `spelling-pronunciation-exceptions` |
| A4 | major | TRKI Elementary (A1), as the reviewer knows it [I], already has basic aspect, both futures, с + instrumental and идти/ходить. The map puts them at A2 but attributes the placement to TRKI. The A1 past also meets perfectives with no account of them. | `aspect-pairs-intro`, `perfective-future`, `instrumental-case`, `motion-verbs-uni-multi`, `past-tense-by-gender` |
| A5 | minor | TRKI First (B1) [I] expects recognition of participles, short passives and verbal adverbs. The map has none before B2, and the deviation is not recorded. | `active-participles`, `passive-participles`, `verbal-adverbs`, `sya-passive` |
| A6 | minor | The reduction description is over-general. Post-tonic endings are [ə], not и. Reduction after ж, ш, ц (towards ы) is missing. The two degrees of akanye are hidden in the map. | `vowel-reduction`, `rhythm-and-reduction` |
| A7 | minor | ы is called "back" in map §4 and "central/back" in the notes; the inventory reads as six phonemes. It is a close central unrounded vowel. | `the-y-vowel` |
| A8 | minor | Hard consonants are called "plain". They are velarised, audibly in the dark hard л, which needs its own minimal-pair family. | `hard-and-soft-consonants` |
| A9 | minor | The exceptions list misses -тся/-ться, сч/зч/жч, the -чн- set, -лнц-/-рдц- and long consonants. "No phonemic length" should say vowels only. | `spelling-pronunciation-exceptions`, `consonant-clusters`, `reflexive-sya-verbs` |
| A10 | minor | Ы and Ь are not rare (about 2% of letters each), yet they sit in "signs and rare letters". The pair concept is a prerequisite of the concept that introduces Ю, Ы, Э. | `script-signs-and-rare-letters`, `script-vowel-letter-pairs`, `script-letters-new-frequent` |
| A11 | minor | Neuter -ё and the -мя neuters (name, time) are missing from gender. -и for feminine -ь nouns is missing from the prepositional. | `noun-gender-by-ending`, `prepositional-location` |
| A12 | minor | Study and meet are not -ся-only verbs: учить and встречать exist with other meanings. | `reflexive-sya-verbs`, `confusable-verb-sets` |
| A13 | minor | нужен agrees with the thing needed, with the person in the dative, so the speaker's gender is irrelevant. | `short-adjective-chunks`, `want-can-need` |
| A14 | minor | "en, zh, pt reject double negation" is wrong for pt: Portuguese, like es and fr, has negative concord. | `negation-ne-and-net`, `negative-pronouns` |
| A15 | minor | The pt-BR strong r is velar or glottal, not uvular. The pt-BR intervocalic tap is positive transfer. | `rolled-r` |
| A16 | minor | The standard ш pronunciation of что and the colloquial чё-type form are conflated. The latter is marked and regionally and socially coloured, not "common in all speech". | `everyday-spoken-forms`, `fast-speech-forms`, `informal-messages` |
| A17 | minor | "Intonation is the only marker of a yes/no question" overclaims, since ли, разве, неужели and tags also mark it. | `question-intonation`, `intonation-constructions` |
| A18 | minor | Map form lists are incomplete: -ащий/-ящий and -ший for active participles, and the perfective -я verbal adverbs of prefixed verbs. | `active-participles`, `verbal-adverbs` |
| A19 | minor | Three strings are clauses, not labels: the feminine past with я (map), and the agreement and "what do you think" frames (notes). | `past-tense-by-gender`, `group-task-language` |

**Reviewer A overall:** mostly accurate and well informed. The case, aspect, motion and
intonation descriptions, the register material and the script counts (33 letters: 10 vowel
letters, 21 consonant letters, 2 signs) are right. Four majors (A1–A4), the rest wording and
contrast-note fixes. Verdict from linguistic accuracy alone: FAIL until A1–A4 are resolved,
then PASS WITH OPEN ITEMS. Every TRKI claim in the review is [I].

## 2. Reviewer B: learning design and evidence

Reviewer B re-opened today [V]: the FrequencyWords README and LICENSE, wordfreq, the
pymorphy3-dicts README, the Leipzig archive (no licence file; anti-bot page) and the OpenCorpora
page (default server page). B reran the lemma coverage on `ru_50k.txt` [V computed].

| # | Severity | Finding (summary) | Concept ids |
|---|---|---|---|
| B1 | major | Mastery lines ignore the shared rule (two days, recognition and recall, one productive use) and never name a feed route. There are 0 mentions of "two days", "Say-it", "scene" or "feed" in §2. | `script-letters-familiar`, `irregular-frequent-verbs`, `everyday-transactions`, `numbers-time`, `aspect-in-context` (examples; all blocks) |
| B2 | major | The notes and the map disagree on recognition-only concepts. With `non-latin-foundation.md` A4, the A1 level-up can lock: `script-cyrillic-overview` has no evidence of its own, and `script-yo-and-stress-marks` is recognition only but counts for level-up. | `script-cyrillic-overview`, `script-yo-and-stress-marks`, `everyday-spoken-forms`, `older-and-church-slavonic-forms` |
| B3 | major | B2–C2 evidence is "rubric" with no rubric defined, and several blocks rely on formats that do not exist yet (AI-group discussion, negotiation, spontaneous dialogue, scenes). | `debate-and-persuasion`, `steering-a-discussion`, `written-cohesion`, `building-consensus`, `genre-conventions`, `self-repair-and-restructuring`, `register-switching` and others |
| B4 | major | `introducing-yourself` demands five case frames its prerequisites do not teach (numbers with год/лет, the работать + instrumental chunk), all in one scene. `everyday-transactions` uses дайте + accusative without `accusative-objects`. | `introducing-yourself`, `everyday-transactions`, `numbers-with-nouns`, `jobs-vocab`, `accusative-objects` |
| B5 | major | Imperative aspect is deferred to B2, but imperatives are produced from A1–A2. There is no default rule, and the G11 row claims `aspect-in-context` covers the negated imperative, which it does not. | `full-imperative`, `aspect-in-context`, `imperative-politeness-by-aspect`, `imperative-chunks`, `polite-requests` |
| B6 | major | The A1 grammar roots have no `script-` prerequisite but are tested by typing, so the engine can offer typed grammar before Cyrillic is readable. | `zero-copula-and-eto`, `personal-pronouns`, `conjunctions-i-a-no`, `present-tense-conjugations`, `script-typing-cyrillic` |
| B7 | major | 45 of the 46 vocabulary blocks have no size target, and 39 have no frequency band (required by notes/README §3). Concept-level mastery is undefined. | `everyday-vocab`, `food-drink-vocab`, `family-vocab`, `work-and-study-vocab`, `academic-lexicon` (all vocabulary) |
| B8 | minor | The files contradict each other on whether ё fades. The aids table and non-latin-foundation §4.1 say it never fades. | `script-yo-and-stress-marks` |
| B9 | minor | G10 cites `discourse-particles` for неужели, but the block lacks it. G11 cites the wrong block (see B5). | `discourse-particles`, `aspect-in-context` |
| B10 | minor | "13 script-track concepts" is the non-latin-foundation §2.1 definition (12 plus `alphabet-and-spelling-aloud`), not drift. The reversal of the brief's source ranking (FrequencyWords is "Check only" there) is not logged. | — |
| B11 | minor | The licence was confirmed at source (MIT for code, CC BY-SA 4.0 for content). The credit cites Lison & Tiedemann 2016 instead of the OpenSubtitles2018 paper, and §4.6 omits the "insubstantial portions add up" caveat for per-caption lemma payloads. | — |
| B12 | minor | Coverage figures reproduce closely but not exactly (B: 18,635 lemmas and 56.6…99.0%; author: 19,072 and 56.3…99.0%). The token filter and denominator are not stated. | — |
| B13 | minor | The file is in the interim format superseded by `docs/languages/STANDARD.md`: no gate block, no per-entry Sources line, and few evidence tags. | — |

**Reviewer B overall:** structurally sound: validator OK, 245 blocks in map order, all 103
shared ids, no dishonest [V] tags, no invented sentences, licence reasoning right. The weak
point is learning design (B1–B7). Not PASS as it stood.

---

## 3. Resolution table

| Finding | Decision | What changed | Why |
|---|---|---|---|
| A1 | accepted | `numbers-with-nouns` re-described in the map row and implementation list: compounds ending in 1 (except 11) take the nominative singular, those ending in 2–4 (except 12–14) the genitive singular, and the rest the genitive plural. | The rule is standard [I]. The map text is what loads, so it must be right. |
| A2 | accepted | `devoicing-and-assimilation` (map and notes): only б, г, д, ж, з trigger voicing; в (which itself devoices) and the sonorants never do. The same fix went into `prepositions-and-clitics-in-speech` and notes §3. | Correct [I]. The old text would teach a wrong [z] before sonorants. |
| A3 | accepted | The exceptions (hard after ж, ш, ц; hard-е loans learnt per word) were added to `script-letters-familiar` and `script-vowel-letter-pairs` (map and notes). A hard-before-е flag was added to the entry data of `script-loanwords-and-names` and `technology-internet-vocab`. The loan class was listed in `spelling-pronunciation-exceptions` and in §3 script–sound mapping. | Correct [I]. Loans are where the over-general rule fails first. |
| A4 | partly | Option (b): **no re-level**. The source cells of `aspect-pairs-intro`, `perfective-future`, `instrumental-case` and `motion-verbs-uni-multi` now say A2 is a *(judgement)* later than TRKI Elementary [I]. `past-tense-by-gender` (map and notes) now says the frequent perfective past forms are met as chunks, with aspect named at A2. The placement note was rewritten, and map judgement call 12 records the deviation. | The reviewer offered (b) as acceptable. Re-levelling aspect to A1 would add a large paradigm to the band that already carries the script track and the case chunks. The TRKI claim itself is unverified on both sides (log D2). |
| A5 | partly | No new concept. Map judgement call 13 records "participle recognition at B2, later than TRKI-1 [I]". The `short-form-adjectives` notes (B1) now start recognition of the short past passive of signs. | The reviewer offered this as an alternative. A new B1 concept would duplicate `passive-participles` recognition, and frequency-first is a stated policy. |
| A6 | accepted | `vowel-reduction` re-described (map, notes, map §4, notes §3): two degrees of akanye, ikanye only before the stress, the ы-ward reduction after ж, ш, ц, and schwa in unstressed endings. | Correct [I]. |
| A7 | accepted | Map §4: five phonemes; ы is the variant of и after hard consonants (a phoneme in the St Petersburg school), a close central unrounded vowel. Notes `the-y-vowel` and §3 updated. | Removes the internal inconsistency. |
| A8 | accepted | `hard-and-soft-consonants`: "velarised (hard) versus palatalised (soft)". The dark hard л is a named target, and the л/ль minimal-pair family was added by label. Notes §3 updated. | Correct [I]. It is a major accent marker. |
| A9 | accepted | -тся/-ться, сч/зч/жч, the -чн- set, -лнц-/-рдц-, and long consonants at prefix joins and in double letters were added to `spelling-pronunciation-exceptions` (map and notes) and `consonant-clusters` (notes). §3 now says "no phonemic vowel length; long consonants at morpheme boundaries and in double letters". | Correct [I], and very frequent (every reflexive infinitive). |
| A10 | accepted | `script-vowel-letter-pairs` now introduces Ю, Ё, Ы, Э. `script-signs-and-rare-letters` is now "Signs and less frequent letters: Ь, Ъ, Ф; Ы and Э in use" (display name and description), stating that Ь and Ы are frequent. The id is unchanged. | Verified today [V computed]: ь 2.32% and ы 2.08% outrank б, з, г. The prerequisite-order problem was real. |
| A11 | accepted | `noun-gender-by-ending`: neuter -ё; -мя nouns neuter, as chunks. `prepositional-location`: -и for feminine -ь nouns. Map and notes. | Correct [I]. |
| A12 | accepted | `reflexive-sya-verbs` (map and notes): -ся-only verbs (fear, laugh, smile) versus pairs where -ся changes the meaning (study/teach, meet/meet with). | Correct [I]. It also matches `confusable-verb-sets`. |
| A13 | accepted | `short-adjective-chunks` (map and notes): нужен agrees with the thing needed, with the person in the dative; contrasted with надо/нужно. | Correct [I]. A classic error source. |
| A14 | accepted | The `negation-ne-and-net` notes now read: en (and zh) avoid concord; es, pt and fr have concord (positive transfer). | Correct [I]. |
| A15 | accepted | The `rolled-r` notes and the §3 table now read: pt-BR strong r is velar or glottal and must not be used for р; the intervocalic tap is positive transfer. | Correct [I]. |
| A16 | accepted | The `everyday-spoken-forms` notes separate the standard ш pronunciation of что from the marked чё-type form (recognition only, not in neutral chat). The map row now says so, and map judgement call 6 was extended. | Correct register description [I]. |
| A17 | accepted | `question-intonation` (map and notes), the placement note, `questions-and-question-words` notes and §3 now read "in a yes/no question without ли, разве or a tag, IK-3 is the only marker". | Correct. The notes already teach tags at A1. |
| A18 | accepted | `active-participles` (map) adds -ащий/-ящий and -ший. `verbal-adverbs` (map and notes) adds perfective -ши and the -я of some prefixed verbs. | Correct [I]. |
| A19 | accepted | Map: "the feminine -ла goes with я when a woman speaks". Notes `group-task-language`: "думать in a ты/вы question; the short forms согласен/согласна". | The stricter reading of `can-do.md` §3 wins (log D1). |
| B1 | partly | The §2 preamble now states the **default mastery rule** for every block (two different days, recognition and recall, one productive use for non-recognition grammar, phrasing and register). Every "Mastery:" line is an extra condition on top of the rule, never a replacement. The preamble defines the **feed path** generically: a concept-tagged recall quick check, a Say-it line on the block's frame, and a scene target once scenes exist. The five example blocks were rewritten by hand. | The rule now binds every block. Writing a bespoke feed route into each of the 245 blocks is authoring work, and the generic route is derivable from each block's Form or Frame line *(judgement)*. Open item 2. |
| B2 | accepted | Map: "recognition only" appended to `script-cyrillic-overview`, `everyday-spoken-forms` and `older-and-church-slavonic-forms`. `script-cyrillic-overview` now has its own recognition items on two days. `script-yo-and-stress-marks` gets a productive item (typing without stress marks; a Say-it read-aloud) and is no longer recognition only, so it stays in the gate. Notes §1.3 now lists the recognition-only ids. Notes §5 item 12 logs the changes needed in files outside scope (README list, FE-21, `recognitionOnlyIds`, non-latin-foundation test A4). | Verified: `recognitionOnlyIds` holds only the French ids. README line 112 lists two ru ids. The §2.4 rule excludes recognition-only concepts, but test A4 excludes only the italic concept. |
| B3 | partly | The §2 preamble defines **rubric R** as D7 checks: the block's frames present by label (pattern match), an LLM check of register and stance, and no error in the target forms; two passes on different days. Lesson path: source text plus free response (step 0g). Feed path: a scene target. All 17 "mastery: rubric" lines and the three AI-group or role-play lines now point to it. Unbuilt formats are logged as blocking feed-path mastery (notes §5 item 11). | One shared rubric with per-block frames is concrete and checkable. A separate rubric per block adds little until scenes exist. The unbuilt formats are a product gap, not a map fault. Open item 3. |
| B4 | accepted | Prerequisites added: `numbers-with-nouns` and `jobs-vocab` to `introducing-yourself`; `accusative-objects` to `everyday-transactions` (map rows and implementation list). Case frames are stated as A1 chunks. Mastery is now each frame produced at least once (typed or Say-it) across two days; "all five in one exchange" is dropped. | Verified in the implementation list. validate.py finds no cycle and no prerequisite above its dependent. |
| B5 | accepted | `full-imperative` notes: the default aspect rule (one-off request perfective; negated usually imperfective; не + perfective as a warning). `aspect-in-context` notes: the negated imperative. G11 row corrected. | Correct [I]. A2 learners need a default before the B2 pragmatics. |
| B6 | accepted | `script-letters-new-frequent` added as a prerequisite of `zero-copula-and-eto`, `personal-pronouns` and `conjunctions-i-a-no` (rows and implementation list). Preamble: tiles, audio and Say-it replace typed items until `script-typing-cyrillic` is mastered. | Verified: the three roots had "—". After the fourth letter group the map says most words are readable. |
| B7 | accepted | Every one of the 46 vocabulary blocks now has a "Size and band" line: a lemma target and a rank band from §4.5, with off-band sets flagged. The preamble defines concept mastery (80% of the set recalled on two days) and gives the topic-set sums per level against the new lemmas each level adds. | As proposed. From C1 the open frequency queue carries most of the target, stated explicitly *(judgement)*. |
| B8 | accepted | Map header, the `script-yo-and-stress-marks` row and the notes header now say ё is always printed and only stress marks fade. | Matches the map's aids table and non-latin-foundation §4.1. |
| B9 | accepted | неужели added to the `discourse-particles` frame list. G11 fixed as in B5. | Verified. |
| B10 | accepted | Notes §5 item 4 now flags only the stale 228 count and explains the 13. New §5 item 13 logs FrequencyWords as the bootstrap primary against brief §2.1 *(judgement)*. | Verified against non-latin-foundation §2.1. |
| B11 | accepted | The credit and §6 now cite Lison, Tiedemann & Kouylekov 2018 (OpenSubtitles2018) [I]. The §4.6 server-only row carries the medium-confidence "insubstantial portions add up" caveat and a rule: no rank or band per caption segment. | As proposed. The licence finding itself agrees with the author. |
| B12 | partly | §4.1 states the author's token filter and denominator and records B's replication figures. The difference changes no band. | The author's scratch script is not in the repository, and the resolver did not install pymorphy3 to reproduce either figure. Open item 7. |
| B13 | partly | Not migrated. Logged as notes §5 item 14. | This resolver task follows `notes/README.md` and is limited to the three ru files. Migration to STANDARD.md is a separate pass. |

**Counts:** 32 findings: 26 accepted, 6 partly (A4, A5, B1, B3, B12, B13), 0 rejected.

---

## 4. Disagreement log

| # | Topic | Positions | Outcome |
|---|---|---|---|
| D1 | Invented-text rule (A19 vs B) | **A:** three strings are subject + predicate clauses, not labels. **B:** "No invented sentences were found. The multi-word Cyrillic strings are fixed frames or error labels." | **Resolved for A.** The two clause-like strings in the map and the notes are now label descriptions. The stricter reading of `can-do.md` §3 is safer, and the same call was made for id. |
| D2 | Aspect and the instrumental at A1 or A2 (A4) | **A:** TRKI Elementary has them at A1 [I]; either re-level or stop attributing A2 to TRKI. **Author:** A2, cited as "TRKI A2 [I]". **B:** no finding on level. B4 and B6 push in the other direction, asking for fewer unsupported demands at A1. | **Partly; open.** The attribution is corrected and the departure recorded as a judgement (map call 12); no re-level. Both TRKI claims are [I]. **What would settle it:** reading the published TRKI Elementary lexical-grammatical minimum (Zlatoust), then re-levelling with a note if A2 cannot be defended. |
| D3 | Participles at B1 or B2 (A5) | **A:** TRKI-1 expects recognition at B1 [I]; add a B1 recognition concept or record the deviation. **Author:** frequency first, B2 for reading. | **Partly; open.** The deviation is recorded (map call 13), and short past passive recognition starts in B1 `short-form-adjectives`. **What would settle it:** the TRKI First standard read at source, plus B1 feed material showing how often participles occur. |
| D4 | Recognition-only flags (B2) and Reviewer A's silence | **B:** the mismatch can lock A1. **A:** no finding; A treated `everyday-spoken-forms` as recognition (A16) without checking the flag. | **No conflict; resolved for B**, through the mixed fix described in the B2 row. The change needed outside scope is logged (open item 1). |
| D5 | Mastery rule granularity (B1) | **B:** two explicit routes in every block. **Resolver:** a binding preamble default with a generic feed route, plus hand edits to the named examples. | **Partly; open as a minor authoring task.** It is not left as a hidden major, because the rule now applies to every block by construction. |
| D6 | Rubric definition (B3) | **B:** a rubric per phrasing or register concept, and unbuilt formats logged. **Resolver:** one rubric R with per-block frames, and the unbuilt formats logged. | **Partly; open** until Talk/Text scenes and group formats are built (product gap). |
| D7 | Coverage figures (B12 vs author) | **B:** 18,635 lemmas, 56.6…99.0%. **Author:** 19,072 lemmas, 56.3…99.0%. | **Open (minor).** Both are within 0.3 points at every cut-off, and no band changes. **What would settle it:** commit the counting script and rerun it on `ru_full.txt` (notes §5 item 3). |
| D8 | Format standard (B13) | **B:** migrate to STANDARD.md. **Resolver task:** follow `notes/README.md`. | **Deferred** to the migration pass (notes §5 item 14). |

No finding was rejected.

---

## 5. Verdict

**PASS WITH OPEN ITEMS.** No blocker is open. Of the eleven majors, eight are fully resolved:
A1–A3, B2 and B4–B7. A4 is resolved in the form the reviewer offered (option b). Its TRKI
question stays open, but nothing false is taught. B1 and B3 are resolved in substance: a
binding default mastery rule and a defined rubric. Two parts of them remain open and are listed
below: per-block feed routes, and formats that do not exist yet. The map has 245 concepts and
the notes 245 blocks, and `validate.py` reports OK. **Both reviewers and the resolver were AI;
no native speaker checked this work, and none is promised.**

**Open items:**
1. **Outside-scope files (B2, B10):** `docs/curriculum/README.md` must add
   `script-cyrillic-overview`, `everyday-spoken-forms` and `older-and-church-slavonic-forms` to the
   ru recognition-only list and update the count to 245. FE-21 and
   `ConceptTaxonomy.recognitionOnlyIds` must add the same ids. `non-latin-foundation.md` test A4
   must also exclude `script-cyrillic-overview`. `docs/languages/ru.md` §2.1 still calls
   FrequencyWords "Repository MIT".
2. **Per-block feed routes (B1, open major, partly resolved):** the generic route in the §2
   preamble covers every block. Bespoke quick-check and Say-it targets per block are still to be
   authored.
3. **Unbuilt formats (B3, open major, partly resolved):** Talk/Text scenes, AI-group discussion,
   negotiation and spontaneous dialogue. Until they exist, rubric-R concepts can be proved only
   on the lesson path (notes §5 item 11).
4. **TRKI placements (A4, A5):** aspect, both futures, с + instrumental, uni/multi motion, and
   participle recognition. All [I] on both sides. Read the published Elementary and First
   standards (map judgement calls 12 and 13).
5. **Every Russian form and phonetic claim** in the map and the notes is [I], including the
   resolver's corrections A1–A19. Only AI reviewers have checked them.
6. **Licences:** the OpenCorpora data licence (behind pymorphy3-dicts-ru) and the Leipzig terms
   are not verified. The OpenSubtitles text itself carries no formal licence (counts only).
7. **Frequency figures (B12):** commit the counting script; rerun on `ru_full.txt`.
8. **Author's open questions** carried forward unchanged: кофе gender, address nouns for
   strangers, the spoken clock system, sensitive glosses under brief §6, and the script-concept
   category convention across the non-Latin maps.
9. **Migration to `docs/languages/STANDARD.md`** (B13): not done.
