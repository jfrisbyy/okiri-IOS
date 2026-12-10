```gate
language: ru
reviewer_a: workflow reviewA:ru 2026-12-09 (linguistic accuracy)
reviewer_b: workflow reviewB:ru 2026-12-09 (pedagogy and completeness)
independent: yes
resolver: workflow resolver:ru 2026-12-09; migrated to STANDARD.md §2.6 by the session 8 migration agent 2026-12-09
findings_a: 19
findings_b: 13
applied: 27
rejected: 0
owner: 5
open: 0
evidence_pass: 2026-12-09
evidence_sources_fetched: 10
evidence_sources_unreachable: 2
evidence_tags_upgraded: 8
evidence_claims_corrected: 2
q2_check: 5 sampled, 0 errors, upgrades stand
```

# Russian (ru): reviews and disagreement log

**Status:** resolver's file, session 8 (languages B), 9 December 2026, migrated the same day to
the shared standard (`docs/languages/STANDARD.md` §2.6). Files reviewed and resolved:
`docs/curriculum/ru.md` (the map, then 245 concepts) and the interim
`docs/curriculum/notes/ru.md` (245 blocks), whose pronunciation and frequency sections are now
`docs/curriculum/phonology/ru.md` and `docs/curriculum/frequency/ru.md`. Changes made after the
reviews are listed at the end ("Post-review changes (migration)").

**Who reviewed.** Both reviewers and the resolver were AI. Each reviewer worked without seeing
the other's findings. Reviewer A checked linguistic accuracy; reviewer B checked learning design,
evidence and the frequency-source licence. **No native speaker checked any of this work, and
none is promised.** Every Russian form and every TRKI placement is still [I] unless a line says
otherwise. Where the AI passes could not settle a point, it is logged below with status `owner`
(an owner decision or a later check is needed) and added to the map's "Judgement calls to
verify", not hidden.

**What each pass opened.** Reviewer A opened no source; its reference inventory (the TRKI
standards and lexical minimums, the Avanesov orthoepic tradition, Bryzgunova's IK system, RG80)
is [I]. Reviewer B re-opened the FrequencyWords README and LICENSE, wordfreq, the
pymorphy3-dicts README, the Leipzig archive (no licence file; anti-bot page) and the OpenCorpora
page (default server page) [V], and reran the lemma coverage on `ru_50k.txt` [V computed]. The
resolver checked each finding against the map, the notes, `docs/non-latin-foundation.md` §2.4,
`docs/curriculum/README.md` and `ConceptTaxonomy.swift` (`recognitionOnlyIds`), and computed
letter shares from `ru_50k.txt` (651,934,644 letters: ь 2.32%, ы 2.08%, б 1.95%, з 1.59%, г
1.52%, э 0.77%, ю 0.69%, ё 0.25%, ф 0.15%, ъ 0.02%) [V computed], which settled the frequency
part of A10. No grammar or TRKI reference was opened by the resolver, so its judgements on A1–A19
are [I] too.

**Severity mapping.** The interim review used `major` and `minor`; no finding was a `blocker`.
The interim verdict was PASS WITH OPEN ITEMS, so no blocker had to be resolved in the migration.
Outcomes: `applied` (the interim "accepted"); `owner` for the interim "partly" decisions whose
remaining part needs an owner decision or a later check (A4, A5, B1, B3, B12; each has a log
row); B13 (migration) is applied by this pass. No finding was rejected.

---

## Reviewer A (linguistic accuracy)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | map | `numbers-with-nouns` | major | The numeral rule "1 + nominative, 2–4 + genitive singular, 5 and up + genitive plural" is false for compounds (21 and 31 take the nominative singular, 22–24 the genitive singular). The notes were right, but the map text is what loads into the app. | applied |
| A2 | map, notes | `devoicing-and-assimilation`, `prepositions-and-clitics-in-speech` | major | "Voiceless ones voice before voiced ones (not before в)" omits the sonorants; applied as written it makes learners voice с before н, л, м, р. Only voiced obstruents trigger voicing, and в itself devoices. | applied |
| A3 | map, notes | `script-letters-familiar`, `script-vowel-letter-pairs`, `script-loanwords-and-names`, `spelling-pronunciation-exceptions` | major | The script track says Е always softens the consonant before it. It does not after ж, ш, ц, and many frequent loans keep a hard consonant before е. | applied |
| A4 | map | `aspect-pairs-intro`, `perfective-future`, `instrumental-case`, `motion-verbs-uni-multi`, `past-tense-by-gender` | major | TRKI Elementary (A1), as the reviewer knows it [I], already has basic aspect, both futures, с + instrumental and идти/ходить; the map puts them at A2 but attributed the placement to TRKI. The A1 past also meets perfectives with no account of them. | owner |
| A5 | map | `active-participles`, `passive-participles`, `verbal-adverbs`, `sya-passive` | minor | TRKI First (B1) [I] expects recognition of participles, short passives and verbal adverbs; the map has none before B2, and the deviation was not recorded. | owner |
| A6 | map, notes | `vowel-reduction`, `rhythm-and-reduction` | minor | Reduction described too generally: post-tonic endings are [ə], not и; reduction after ж, ш, ц (towards ы) missing; the two degrees of akanye hidden. | applied |
| A7 | map §4, notes | `the-y-vowel` | minor | ы called "back" in map §4 and "central/back" in the notes; the inventory reads as six phonemes. It is a close central unrounded vowel. | applied |
| A8 | map, notes | `hard-and-soft-consonants` | minor | Hard consonants called "plain"; they are velarised, audibly in the dark hard л, which needs its own minimal-pair family. | applied |
| A9 | map, notes | `spelling-pronunciation-exceptions`, `consonant-clusters`, `reflexive-sya-verbs` | minor | The exceptions list misses -тся/-ться, сч/зч/жч, the -чн- set, -лнц-/-рдц- and long consonants; "no phonemic length" should say vowels only. | applied |
| A10 | map, notes | `script-signs-and-rare-letters`, `script-vowel-letter-pairs`, `script-letters-new-frequent` | minor | Ы and Ь are not rare (about 2% of letters each) yet sit in "signs and rare letters"; the pair concept is a prerequisite of the concept that introduced Ю, Ы, Э. | applied |
| A11 | map, notes | `noun-gender-by-ending`, `prepositional-location` | minor | Neuter -ё and the -мя neuters missing from gender; -и for feminine -ь nouns missing from the prepositional. | applied |
| A12 | map, notes | `reflexive-sya-verbs`, `confusable-verb-sets` | minor | Study and meet are not -ся-only verbs: учить and встречать exist with other meanings. | applied |
| A13 | map, notes | `short-adjective-chunks`, `want-can-need` | minor | нужен agrees with the thing needed, with the person in the dative, so the speaker's gender is irrelevant. | applied |
| A14 | notes | `negation-ne-and-net`, `negative-pronouns` | minor | "en, zh, pt reject double negation" is wrong for pt: Portuguese, like es and fr, has negative concord. | applied |
| A15 | notes | `rolled-r` | minor | The pt-BR strong r is velar or glottal, not uvular; the pt-BR intervocalic tap is positive transfer. | applied |
| A16 | map, notes | `everyday-spoken-forms`, `fast-speech-forms`, `informal-messages` | minor | The standard ш pronunciation of что and the colloquial чё-type form are conflated; the latter is marked and regionally and socially coloured. | applied |
| A17 | map, notes | `question-intonation`, `intonation-constructions` | minor | "Intonation is the only marker of a yes/no question" overclaims, since ли, разве, неужели and tags also mark it. | applied |
| A18 | map, notes | `active-participles`, `verbal-adverbs` | minor | Form lists incomplete: -ащий/-ящий and -ший for active participles, and the perfective -я verbal adverbs of prefixed verbs. | applied |
| A19 | map, notes | `past-tense-by-gender`, `group-task-language` | minor | Three strings are clauses, not labels: the feminine past with я (map), and the agreement and "what do you think" frames (notes). | applied |

**Reviewer A overall (interim):** mostly accurate and well informed; four majors (A1–A4), the
rest wording and contrast-note fixes. FAIL on accuracy alone until A1–A4 were resolved, then
PASS WITH OPEN ITEMS. Every TRKI claim in the review is [I].

## Reviewer B (pedagogy and completeness)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| B1 | notes | all entries (examples: `script-letters-familiar`, `irregular-frequent-verbs`, `everyday-transactions`, `numbers-time`, `aspect-in-context`) | major | Mastery lines ignore the shared rule (two days, recognition and recall, one productive use) and never name a feed route. | owner |
| B2 | map, notes | `script-cyrillic-overview`, `script-yo-and-stress-marks`, `everyday-spoken-forms`, `older-and-church-slavonic-forms` | major | The notes and the map disagree on recognition-only concepts; with `non-latin-foundation.md` test A4 the A1 level-up can lock. | applied |
| B3 | notes | `debate-and-persuasion`, `steering-a-discussion`, `written-cohesion`, `building-consensus`, `genre-conventions`, `self-repair-and-restructuring`, `register-switching` and others | major | B2–C2 evidence is "rubric" with no rubric defined, and several entries rely on formats that do not exist yet. | owner |
| B4 | map, notes | `introducing-yourself`, `everyday-transactions`, `numbers-with-nouns`, `jobs-vocab`, `accusative-objects` | major | `introducing-yourself` demands case frames its prerequisites do not teach; `everyday-transactions` uses дайте + accusative without `accusative-objects`. | applied |
| B5 | notes | `full-imperative`, `aspect-in-context`, `imperative-politeness-by-aspect`, `imperative-chunks`, `polite-requests` | major | Imperative aspect deferred to B2 although imperatives are produced from A1–A2; no default rule, and the G11 checklist row cited the wrong entry. | applied |
| B6 | map, notes | `zero-copula-and-eto`, `personal-pronouns`, `conjunctions-i-a-no`, `present-tense-conjugations`, `script-typing-cyrillic` | major | The A1 grammar roots had no `script-` prerequisite but are tested by typing. | applied |
| B7 | notes | all vocabulary entries (examples: `everyday-vocab`, `food-drink-vocab`, `family-vocab`, `work-and-study-vocab`, `academic-lexicon`) | major | 45 of 46 vocabulary entries had no size target and 39 no frequency band; concept-level mastery undefined. | applied |
| B8 | map, notes | `script-yo-and-stress-marks` | minor | The files contradict each other on whether ё fades. | applied |
| B9 | notes | `discourse-particles`, `aspect-in-context` | minor | The checklist cites `discourse-particles` for неужели, but the entry lacked it; G11 cited the wrong entry. | applied |
| B10 | notes, brief | — (frequency source ranking; script-track count) | minor | "13 script-track concepts" is the non-latin-foundation §2.1 definition, not drift; the reversal of the brief's source ranking (FrequencyWords "Check only") is not logged. | applied |
| B11 | notes §4 | — (frequency licence and credits) | minor | Licence confirmed at source; the credit cites the wrong OpenSubtitles paper, and the "insubstantial portions add up" caveat for per-caption lemma payloads is missing. | applied |
| B12 | notes §4 | — (coverage figures) | minor | Coverage figures reproduce closely but not exactly (B: 18,635 lemmas, 56.6…99.0%; author: 19,072, 56.3…99.0%); token filter and denominator not stated. | owner |
| B13 | notes | — (format) | minor | The file is in the interim format superseded by `docs/languages/STANDARD.md`: no gate block, no per-entry Sources line, few evidence tags. | applied |

**Reviewer B overall (interim):** structurally sound (validator OK, 245 blocks in map order, all
103 shared ids, no dishonest [V] tags, no invented sentences, licence reasoning right); the weak
point was learning design (B1–B7). Not PASS as it stood.

## Disagreement log

Every point where the reviewers disagreed or a finding was only partly applied, plus every item
the interim file left open. Status `owner` rows are also judgement calls in `ru.md` §6.

| # | topic | reviewer A | reviewer B | resolution | reason | status |
|---|---|---|---|---|---|---|
| D1 | Invented-text rule (A19) | Three strings are subject + predicate clauses, not labels | No invented sentences; the multi-word strings are fixed frames or error labels | Decided for A: the clause-like strings in the map and notes were rewritten as label descriptions | The stricter reading of `can-do.md` §3 is safer | resolved |
| D2 | Aspect, both futures, с + instrumental and uni/multi motion at A1 or A2 (A4) | TRKI Elementary has them at A1 [I]; re-level or stop attributing A2 to TRKI | No level finding; B4 and B6 push the other way (fewer unsupported A1 demands) | Option (b): attribution corrected, the departure recorded as a judgement (map call 12); `past-tense-by-gender` meets perfectives as chunks; no re-level | Both TRKI claims are [I]; settle by reading the published TRKI Elementary lexical-grammatical minimum, then re-level with a note if A2 cannot be defended | owner |
| D3 | Participle recognition at B1 or B2 (A5) | TRKI-1 expects recognition at B1 [I]; add a B1 concept or record the deviation | No finding | Deviation recorded (map call 13); short past passive recognition starts in B1 `short-form-adjectives` | Frequency first is a stated policy; settle with the TRKI First standard read at source and B1 feed counts | owner |
| D4 | Recognition-only flags (B2) | No finding; treated `everyday-spoken-forms` as recognition (A16) without checking the flag | The mismatch can lock A1 | Mixed fix in the B2 row; the outside-bundle changes go to D9 | No real conflict | resolved |
| D5 | Mastery rule granularity (B1) | No finding | Two explicit routes in every entry | A binding default rule and a generic feed route in the notes' Conventions; the named examples rewritten by hand; bespoke routes per concept still to author (map call 15) | The rule applies to every entry by construction; per-entry routes are authoring work | owner |
| D6 | Rubric definition and unbuilt formats (B3) | No finding | A rubric per phrasing or register concept; log the unbuilt formats | One rubric R with per-entry frames; unbuilt formats (Talk/Text scenes, AI-group discussion, negotiation, spontaneous dialogue) logged (map call 16) | A product gap, not a map fault; open until the formats exist | owner |
| D7 | Coverage figures (B12) | No finding | 18,635 lemmas, 56.6…99.0% | Author's filter and denominator stated; both runs recorded in `frequency/ru.md` Checks; commit the script and rerun on `ru_full.txt` (map call 17) | Within 0.3 points at every cut-off; no band changes | owner |
| D8 | Format standard (B13) | No finding | Migrate to STANDARD.md | Migrated on 9 Dec 2026 (this file, notes, phonology, frequency, the map's coverage block) | Done | resolved |
| D9 | Files outside the language bundle (B2, B10) | — | — | `docs/curriculum/README.md` (ru recognition-only list, count 245→246), FE-21, `ConceptTaxonomy.recognitionOnlyIds`, `non-latin-foundation.md` test A4 and `docs/languages/ru.md` §2.1 need their owners (map call 14) | Out of this pass's scope by instruction | owner |
| D10 | Every Russian form, phonetic claim and TRKI placement is [I] | — | — | Kept tagged [I]; the phonology file now checks the inventory facts against the JIPA Illustration [V], and records that it names five Bryzgunova contours where Okiri teaches seven IKs (map calls 1 and 9) | No native check is possible in an AI-only process | owner |
| D11 | OpenCorpora data licence behind `pymorphy3-dicts-ru` | — | Not readable at source | Believed CC BY-SA 3.0 [I]; would only add a credit to the same bundled file (map call 18) | Must be confirmed before any lemma table ships | owner |
| D12 | Leipzig Corpora Collection terms | — | Archive has no licence file; anti-bot page | Not used until cleared (map call 18) | Would replace wordfreq as a no-share-alike written companion | owner |
| D13 | кофе gender | — | — | Notes accept neuter with a note; owner to confirm or mark as error in formal tasks (map call 19) | A norm question, not a fact AI review can settle | owner |
| D14 | Address nouns for strangers (`addressing-strangers`) | — | — | Production versus recognition per noun left to the owner (map call 20) | Politeness varies by age and region | owner |
| D15 | Spoken clock system (`numbers-time`) | — | — | Recognised at A1, produced at A2; confirm or re-level (map call 21) | Placement judgement | owner |
| D16 | Sensitive vocabulary and glosses | — | — | Every gloss in `culture-bound-realia`, `society-politics-vocab`, `mixed-speech-and-code-switching`, `social-meaning-of-variation` passes the brief §6 editorial policy before authoring (map call 22) | Editorial policy, owner-owned | owner |
| D17 | Script-concept category across non-Latin maps | — | — | `grammar` here, `pronunciation` in `ko.md`; one convention is an owner decision (map call 11) | Cross-language consistency | owner |
| D18 | FrequencyWords as primary against brief §2.1 (B10) | — | Log the reversal | Bootstrap primary until pool and transcript counts exist, then a cross-check (map call 23) | Only licence-cleared list today | owner |
| D19 | `adverbs-from-adjectives` added in the migration | Not seen | Not seen | Added for domain `g-adverbs`; checked by post-migration reviewer C (row C1): level A2 and prerequisite kept, word-order wording corrected (map call 24 marked checked) | Neither reviewer saw it; the requested check is done; the forms stay [I] like every form in the map | resolved |
| D20 | `pymorphy3-dicts-ru` data licence (evidence pass) | — | — | The PyPI description of the package states the dictionary data is CC BY-SA 3.0, which contradicts the plain "MIT" in `frequency/ru.md`; corrected there. D11 stays owner: the OpenCorpora site itself is still unreadable | The package statement is read at source (PyPI), the upstream licence is not | resolved |

## Resolution detail (resolver, 9 Dec 2026)

The interim resolution table, kept so the reasons stay with the findings.

| Finding | Decision | What changed | Why |
|---|---|---|---|
| A1 | applied | `numbers-with-nouns` re-described in the map row and implementation list: compounds ending in 1 (except 11) take the nominative singular, those ending in 2–4 (except 12–14) the genitive singular, the rest the genitive plural. | The rule is standard [I]; the map text is what loads. |
| A2 | applied | `devoicing-and-assimilation` (map and notes): only б, г, д, ж, з trigger voicing; в (which itself devoices) and the sonorants never do. Same fix in `prepositions-and-clitics-in-speech` and the pronunciation notes. | Correct [I]; now also [V] in `phonology/ru.md` (JIPA). |
| A3 | applied | Exceptions (hard after ж, ш, ц; hard-е loans per word) added to `script-letters-familiar` and `script-vowel-letter-pairs`; a hard-before-е flag in `script-loanwords-and-names` and `technology-internet-vocab`; the loan class listed in `spelling-pronunciation-exceptions`. | Correct [I]. |
| A4 | owner (D2) | No re-level. Source cells say A2 is a *(judgement)* later than TRKI Elementary [I]; `past-tense-by-gender` meets perfectives as chunks; map call 12. | Re-levelling would overload A1; the TRKI claim is unverified on both sides. |
| A5 | owner (D3) | No new concept; map call 13; `short-form-adjectives` starts recognition of the short past passive of signs. | A new B1 concept would duplicate `passive-participles` recognition. |
| A6 | applied | `vowel-reduction` re-described: two degrees of akanye, ikanye only before the stress, ы-ward reduction after ж, ш, ц, schwa in unstressed endings. | Correct [I]; the two degrees now [V] (JIPA). |
| A7 | applied | Five phonemes with ы as the variant of и after hard consonants (a phoneme in the St Petersburg school), close central unrounded. | Removes the inconsistency; both views now [V] (JIPA). |
| A8 | applied | "Velarised (hard) versus palatalised (soft)"; the dark hard л a named target with its own minimal-pair family. | Correct [I]; velarisation now [V] (JIPA). |
| A9 | applied | -тся/-ться, сч/зч/жч, the -чн- set, -лнц-/-рдц-, long consonants added; "no phonemic vowel length". | Correct [I]. |
| A10 | applied | `script-vowel-letter-pairs` introduces Ю, Ё, Ы, Э; `script-signs-and-rare-letters` renamed in display only ("Signs and less frequent letters"); id unchanged. | Verified [V computed]: ь 2.32%, ы 2.08%. |
| A11 | applied | Neuter -ё and -мя nouns; -и for feminine -ь nouns in the prepositional. | Correct [I]. |
| A12 | applied | -ся-only verbs versus pairs where -ся changes the meaning. | Correct [I]. |
| A13 | applied | нужен agrees with the thing needed; the person in the dative. | Correct [I]. |
| A14 | applied | en (and zh) avoid concord; es, pt and fr have it. | Correct [I]. |
| A15 | applied | pt-BR strong r velar or glottal; the intervocalic tap positive transfer. | Correct [I]. |
| A16 | applied | Standard ш in что separated from the marked чё-type form (recognition only); map call 6 extended. | Correct register description [I]. |
| A17 | applied | "In a yes/no question without ли, разве or a tag, IK-3 is the only marker." | Correct; the yes/no rise-fall is now [V] (JIPA). |
| A18 | applied | -ащий/-ящий and -ший; perfective -ши and the -я of some prefixed verbs. | Correct [I]. |
| A19 | applied (D1) | Map: "the feminine -ла goes with я when a woman speaks"; notes `group-task-language` as labels. | Stricter reading of `can-do.md` §3. |
| B1 | owner (D5) | A binding default mastery rule and a generic feed route for every entry; the five example entries rewritten. | Bespoke routes per entry are authoring work. |
| B2 | applied | "recognition only" appended to `script-cyrillic-overview`, `everyday-spoken-forms`, `older-and-church-slavonic-forms`; `script-cyrillic-overview` has its own recognition items; `script-yo-and-stress-marks` gets a productive item and stays in the gate; outside-bundle changes logged (D9). | Verified against `recognitionOnlyIds` and README line 112. |
| B3 | owner (D6) | Rubric R defined as D7 checks; all rubric lines point to it; unbuilt formats logged. | One shared rubric is concrete; formats are a product gap. |
| B4 | applied | Prerequisites `numbers-with-nouns` and `jobs-vocab` on `introducing-yourself`, `accusative-objects` on `everyday-transactions`; mastery is each frame once across two days. | Verified; validate.py OK. |
| B5 | applied | `full-imperative` default aspect rule; `aspect-in-context` the negated imperative; G11 corrected. | Correct [I]. |
| B6 | applied | `script-letters-new-frequent` added as a prerequisite of three A1 roots; tiles, audio and Say-it replace typing until `script-typing-cyrillic` is mastered. | Verified. |
| B7 | applied | Every vocabulary entry has a lemma target and rank band; concept mastery defined (80% on two days); topic-set sums per level. | As proposed. |
| B8 | applied | ё always printed; only stress marks fade. | Matches the aids table and non-latin-foundation §4.1. |
| B9 | applied | неужели added to `discourse-particles`; G11 fixed. | Verified. |
| B10 | applied | Stale 228 count flagged (D9); FrequencyWords as bootstrap primary logged (D18). | Verified against non-latin-foundation §2.1. |
| B11 | applied | Credit to Lison, Tiedemann & Kouylekov 2018 (OpenSubtitles2018) [I]; the per-segment caveat and rule in Licence obligations. | As proposed. |
| B12 | owner (D7) | Filter and denominator stated; B's figures recorded. | Script not in the repository; rerun on `ru_full.txt`. |
| B13 | applied | Migrated to STANDARD.md on 9 Dec 2026 (D8). | This pass. |

**Counts:** 32 findings (A 19, B 13): 27 applied, 5 owner (A4, A5, B1, B3, B12), 0 rejected.
Disagreement log: 19 rows, 4 resolved, 15 owner, 0 open (D19 resolved by the post-migration check, below).

## Post-review changes (migration)

Made at the migration to `docs/languages/STANDARD.md` on 9 December 2026 by the session 8
migration agent. **Neither reviewer saw these.** The interim verdict was PASS WITH OPEN ITEMS
with no blocker, so no blocker had to be resolved; nothing below reverses a reviewed decision.

1. **New concept `adverbs-from-adjectives`** (A2, grammar; prerequisite
   `adjective-agreement-nominative`; can-dos `cando.a2.grammar`, `cando.a2.speaking`): adverbs in
   -о/-е from adjectives, по- + -ски, adverb versus long adjective after a verb, manner adverbs
   before the verb. The universal domain `g-adverbs` had no concept (only the -о predicates of
   `impersonal-states`). Map row, implementation list, A2 bullets and totals updated (246
   concepts, 225 for level-up; A2 53, grammar 108); notes entry written; `validate.py` OK. All
   [I]; map judgement call 24, log D19.
2. **Map: `## Completeness checklist`** with the ```` ```coverage ```` block before the
   implementation list: a row for each domain of STANDARD §3.3, three `n/a` with reasons
   (`g-determiners-definiteness`: no articles; `g-anteriority-past`: no pluperfect;
   `g-future-anteriority`: no future perfect), three `late:` rows (`g-future-near`,
   `g-relative-basic`, `g-literary-forms`),
   seven `specific` rows, no `shared:` rows (all 103 shared ids are in the map). The interim
   completeness table (G1–G30 …) and its Russian-specific and "considered and not added" lists
   moved there. Judgement calls 14–24 added (the former open items). A short pointer to
   `phonology/ru.md` added to map §4, and the frequency pointer in map §3 now names
   `frequency/ru.md`. A migration paragraph added to the map header.
3. **Notes reformatted to the five standard fields** (`notes/ru.md`). Existing lines were moved,
   not rewritten. New text, all [I] or [V-doc]: the **Pitfalls** line of the 71 phrasing and
   register entries (the interim blocks had no error line); the **Use** line of the 46 vocabulary
   entries (from the map row) and the 21 pronunciation entries (map row plus the interim scoring
   line); every **Sources** line (from the map's source column, with tags; "CEFR" tagged
   [V-doc: `can-do.md`]). The interim open questions were renumbered into owner rows (D9–D19)
   and kept in the notes with their log and map-call numbers.
4. **Phonology file** (`phonology/ru.md`, from interim notes §3 and the pronunciation blocks).
   New: the inventory checked against Yanushevskaya & Bunčić (2015), *JIPA* 45(2),
   doi:10.1017/S0025100314000395, full text read today [V]: IPA vowel and consonant tables (layout
   ours, the article's chart being an image), the two degrees of reduction ([ɐ]/[ʌ] then [ə]),
   velarisation, the voicing-assimilation trigger (voiced obstruents other than в), the yes/no
   rise-fall on the focus, and the non-standard softened ц, ш, ж. **One discrepancy found:** the
   article says Bryzgunova (1977) distinguishes five basic contours, while the map teaches seven
   IKs; kept as [I] and logged (D10). Minimal pairs per pronunciation concept are new and [I]
   (single words or labels). The TTS and ASR risk list is from the interim §3, with new [I] lines
   on numerals and initialisms ("not measured").
5. **Frequency file** (`frequency/ru.md`, from interim notes §4). The CC BY-SA 4.0 legal code
   and the FrequencyWords README and LICENSE were read again today [V]; the interim primary
   (FrequencyWords, CC-BY-SA-4.0) passes the licence rule and stays the primary.
   `ru_full.txt` was downloaded and pinned by sha256 (1,423,050 lines, 154,661,944 tokens)
   [V computed]; the top 50,000 forms hold 93.6% of its tokens, so the 50k coverage figures
   overstate full-list coverage (Checks). Band edges stated (1k/2k/3k/5k/8k/12k, the D5
   defaults); no ru config exists yet.
6. **This file** rewritten to the standard tables: severities kept (major, minor; no blocker),
   outcomes mapped (accepted → applied; partly → owner with a log row; B13 applied by this pass),
   and every former open item made an `owner` row.

## Interim verdict (before the migration)

**PASS WITH OPEN ITEMS.** No blocker was open. Of the eleven majors, eight were fully resolved
(A1–A3, B2, B4–B7); A4 was resolved in the form the reviewer offered (option b), with its TRKI
question left to the owner; B1 and B3 were resolved in substance (a binding default mastery
rule; a defined rubric), with per-entry feed routes and unbuilt formats left open. After the
migration every open item is an `owner` row above, and the suite's gate counts `open: 0`.
**Both reviewers and the resolver were AI; no native speaker checked this work, and none is
promised.**

## Post-migration check (reviewer C)

**Who and what.** A third, independent AI checker (workflow reviewer C, 9 December 2026; lens:
linguistic accuracy and evidence honesty) checked only the material listed under "Post-review
changes (migration)", which reviewers A and B never saw. It read `docs/languages/STANDARD.md` §2,
the new concept (map row, implementation list, coverage row, notes entry), all 71 migration-era
**Pitfalls** lines of the phrasing and register entries, a sample of the migration-era **Use**
lines (vocabulary and pronunciation entries), every IPA table, prosody statement and minimal pair
in `phonology/ru.md`, and `frequency/ru.md`. **Re-checked at source today [V]:** the CC BY-SA 4.0
legal code at the `licence_url` (curl, HTTP 200; the grant to "reproduce and Share the Licensed
Material, in whole or in part; and produce, reproduce, and Share Adapted Material" and §3(b)
ShareAlike text found; the word "NonCommercial" does not occur), and the FrequencyWords README
("MIT License for code." / "CC-by-sa-4.0 for content."). **Recomputed [V computed]:**
`ru_full.txt` downloaded again: sha256 `32dfd941…d511a30`, 28,999,417 bytes, 1,423,050 lines and
154,661,944 tokens all match `version_pin`; the top 50,000 lines hold 144,780,175 tokens (93.6%),
as stated. No grammar reference or TRKI standard was opened: every judgement on Russian forms
below is [I]. **No native speaker checked this pass.**

**Verdict.** The primary source did not change (FrequencyWords, CC-BY-SA-4.0, now pinned to
`ru_full.txt` instead of the `ru_50k.txt` sample); the licence and commercial-use claims are
accurate. The phonology tables and minimal pairs hold: every single-word pair checked is a real
pair of real words differing in the stated feature (мат/мать, брат/брать, угол/уголь, лук/люк;
был/бил, мыл/мил, быть/бить; луг/лук, код/кот, плод/плот; шёлк/щёлк, шил/сил; рад/лад, рак/лак,
рад/ряд; за́мок/замо́к, му́ка/мука́, пла́чу/плачу́; руки́/ру́ки; лиса/леса under ikanye), so none was
removed. The new concept is correctly placed. Four migration-era Pitfalls lines made false or
over-broad claims and were corrected; one native-language attribution was removed.

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| C1 | map, notes | `adverbs-from-adjectives` | minor | Level A2, category grammar and the prerequisite `adjective-agreement-nominative` are sensible, and the forms (-о/-е = neuter short form, по-…-ски, stress that can differ from the adjective) are right [I]. But the Use line said the adverb "follows" a verb while the same entry and the map row say manner adverbs stand before the verb; the по-…-ски language adverbs in fact normally follow a verb of speaking. Reworded in the notes entry and in both map descriptions (row and implementation list); log D19 resolved, map call 24 marked checked. | applied |
| C2 | notes | `cause-and-consequence` (Pitfalls) | major | False claim: the line made "потому что at the start, as an answer without a main clause" an error. A bare потому что answering почему is normal Russian; the real point is that before the main clause Russian prefers так как or поскольку. "так как used in casual speech" was also too strong (it is not wrong in speech). Rewritten. | applied |
| C3 | notes | `concession-and-opposition` (Pitfalls) | major | False error claim: хотя…, но in one sentence was listed as an error by en transfer. Russian accepts this pairing (unlike English); careful style often drops the но [I]. Rewritten as a note that it is not marked as an error; the other two pitfalls kept. | applied |
| C4 | notes | `expressing-opinion` (Pitfalls) | minor | "кажется used with a nominative person" would mark the correct parenthetical (я, кажется, …) as an error. Narrowed to the experiencer of мне кажется put in the nominative, with the parenthetical stated as correct. | applied |
| C5 | notes | `irony-and-understatement` (Pitfalls) | minor | Native-language attribution not supported: deadpan understatement read as hostility was tied to en, es, pt, although English speakers use understatement widely. Attribution removed ("not tied to one native language"); the pitfall kept [I]. | applied |
| C6 | phonology | Inventory, Concept notes (minimal pairs) | minor | Checked, no change: phoneme tables match the JIPA-tagged statements; every single-word minimal pair is a real pair of real words; label-only pairs are labels; no invented sentence. The pt-BR "palatalised t/d before i" as positive transfer is a simplification (pt-BR affricates them), left as written and [I]. | applied |
| C7 | frequency | gate block, Sources, Checks | minor | Checked, no change: the primary did not change; CC-BY-SA-4.0, `commercial_use: yes`, `share_alike: yes` are accurate against the legal code read again today [V]; checksum, line and token counts and the 93.6% share reproduce exactly [V computed]. | applied |

**Spot-check coverage.** Pitfalls lines checked against Russian usage [I] (all 71; the ones not
listed above were found accurate or harmless), including `introducing-yourself`,
`likes-and-dislikes`, `everyday-transactions`, `simple-online-posts`, `short-reactions`,
`greetings-politeness`, `ty-vs-vy` (the long adjective stays singular with polite вы: correct),
`everyday-connectors`, `invitations-and-arrangements`, `relaying-the-main-point`,
`group-task-language`, `telling-what-you-did`, `polite-requests`, `informal-messages`,
`names-and-patronymics`, `discourse-particles`, `hopes-plans-ambitions`,
`summarising-a-short-text`, `informal-go-between`, `formal-register`, `argument-connectors`,
`relaying-detailed-arguments`, `verb-noun-collocations`, `imperative-politeness-by-aspect`,
`written-cohesion`, `mixed-speech-and-code-switching`. Use lines sampled: 12 vocabulary and the
21 pronunciation entries (taken from the map rows; no false claim found).

**Counts.** Reviewer C: 7 rows, 7 applied, 0 owner, 0 rejected. No new owner row, so nothing new
goes to the map's "Judgement calls to verify"; call 24 is marked checked. The gate block's
`findings_a`, `findings_b`, `applied`, `rejected` and `owner` count reviewers A and B and are
unchanged; `open` stays 0.

## Evidence pass (sources fetched)

Run 2026-12-09 by an evidence-pass reviewer (AI). Each source was fetched with WebFetch; a fetch
returns a model-made answer to a question, not the raw page, so a claim was upgraded only where
the returned text states it.

| # | source | URL | result | claims checked | upgraded | corrected |
|---|---|---|---|---|---|---|
| 1 | JIPA Illustration of Russian (Yanushevskaya & Bunčić 2015) | https://doi.org/10.1017/S0025100314000395 | fetched 2026-12-09 (via cambridge.org; summary only, article text not reproduced) | 12 (hard/soft pairs, velarisation, final devoicing, assimilation, vowel reduction degrees, stress, intonation, five Bryzgunova contours) | 4 | 0 |
| 2 | CC BY-SA 4.0 legal code | https://creativecommons.org/licenses/by-sa/4.0/legalcode.en | fetched 2026-12-09 | 3 (grant, ShareAlike, no NonCommercial) | 0 (already [V]) | 0 |
| 3 | FrequencyWords README | https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md | fetched 2026-12-09 | 3 (licence lines, OPUS source, format) | 1 (traceable tag) | 0 |
| 4 | FrequencyWords LICENSE | https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/LICENSE | fetched 2026-12-09 | 1 (MIT, Hermit Dave 2016) | 0 | 0 |
| 5 | wordfreq README | https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md | fetched 2026-12-09 | 3 (licence, Russian sources, snapshot) | 1 | 1 |
| 6 | pymorphy3 on PyPI | https://pypi.org/pypi/pymorphy3/json | fetched 2026-12-09 | 2 (version, MIT) | 1 | 0 |
| 7 | pymorphy3-dicts-ru on PyPI | https://pypi.org/pypi/pymorphy3-dicts-ru/json | fetched 2026-12-09 | 2 (version, licence) | 0 | 1 |
| 8 | pymorphy3-dicts README | https://raw.githubusercontent.com/no-plagiarism/pymorphy3-dicts/master/README.rst | fetched 2026-12-09 | 2 (MIT scripts, OpenCorpora origin) | 0 | 0 |
| 9 | Russian National Corpus frequency tool page | https://ruscorpora.ru/en/page/tool-freq/ | fetched 2026-12-09 | 1 (no licence stated; terms link only) | 0 | 0 |
| 10 | Azure AI Speech language support | https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support | fetched 2026-12-09 (read in three parts) | 1 (ru-RU in the pronunciation assessment table) | 1 (traceable tag) | 0 |
| 11 | OpenCorpora downloads | https://opencorpora.org/?page=downloads | unreachable: served a default nginx page | 0 | 0 | 0 |
| 12 | Leipzig Corpora download | https://wortschatz.uni-leipzig.de/en/download | unreachable: anti-bot (proof-of-work) page | 0 | 0 | 0 |

Not located: the TRKI / ТРКИ lexical minimums (Zlatoust) and the Gramota.ru pages are cited without
a URL; no obvious URL exists, so they were not fetched and their tags stay as they were.

### Corrections and downgrades

| # | file | concept or section | before | after | source |
|---|---|---|---|---|---|
| 1 | `frequency/ru.md` | gate `lemmatiser` and Build | pymorphy3-dicts-ru "MIT" | package code MIT, dictionary data CC BY-SA 3.0 (log row D20) | PyPI, pypi.org/pypi/pymorphy3-dicts-ru/json |
| 2 | `frequency/ru.md` | Sources, wordfreq row | "Wikipedia, subtitles, news, web, social media" [I] | "Wikipedia, subtitles, news, books, Twitter" [V] | wordfreq README |

No existing [V] tag was downgraded. In `phonology/ru.md` four tags were split so that only the
clause the JIPA text covers is [V] (hard/soft pairs; final devoicing and regressive assimilation;
two degrees of vowel reduction; question-word questions fall) and the rest stays [I]; a Sources
section with the full URL was added.

## Q2 spot-check (Fable 5.1, 2026-12-09)

**Q2: 5 sampled, 0 errors, upgrades stand.** Claims upgraded by the evidence pass were listed by diff of the four content files between `d0240afd` and the branch head (11 new `[V]`/`[V-att]` tags, duplicates on one line counted separately); sample = `random.Random("Q2-ru-2026-12-09").sample`, at least 10 % and at least 5. Each cited source was re-fetched by the checker itself with curl (WebFetch was not available in the session); PDFs were read with pdftotext or rendered to images; Wikipedia pages as raw wikitext. Error = the fetched text does not state the tagged claim or the cited section. Gate: at most 5 % errors.

| # | file:line | tag (short) | result | what the source says |
|---|---|---|---|---|
| 1 | `ru.md:788` | [V PyPI, pypi.org/pypi/pymorphy3-dicts-ru/json, read 2026-12… | hold | PyPI JSON: 'The data is licensed under Creative Commons Attribution-Share Alike' (by-sa/3.0 link) |
| 4 | `phonology/ru.md:198` | [V JIPA Illustration of Russian (Yanushevskaya & Bunčić 2015… | hold | Yanushevskaya & Bunčić 2015 PDF: only voiceless obstruents word-finally; regressive voicing assimilation |
| 7 | `frequency/ru.md:48` | [V FrequencyWords README, raw.githubusercontent.com/hermitda… | hold | FrequencyWords README: CC-by-sa-4.0 content, MIT code |
| 8 | `frequency/ru.md:50` | [V wordfreq README, raw.githubusercontent.com/rspeer/wordfre… | hold | wordfreq README: Wikipedia, Subtitles, News, Books, Twitter sources |
| 9 | `frequency/ru.md:94` | [V PyPI metadata, https://pypi.org/pypi/pymorphy3/json, read… | hold | PyPI JSON: pymorphy3 2.0.6, MIT, uploaded 2025-10-09 |
