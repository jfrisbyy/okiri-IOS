```gate
language: sk
reviewer_a: workflow reviewA:sk 2026-12-09 (linguistic accuracy)
reviewer_b: workflow reviewB:sk 2026-12-09 (pedagogy and completeness)
independent: yes
resolver: workflow resolver:sk 2026-12-09; migrated to STANDARD.md §2.6 by the session 8 migration agent 2026-12-09
findings_a: 12
findings_b: 10
applied: 22
rejected: 0
owner: 0
open: 0
```

# Slovak (sk): reviews and disagreement log

**Status:** resolver's file, session 8 (languages B), 9 December 2026, migrated the same day to
the shared standard (`docs/languages/STANDARD.md` §2.6). Files reviewed and resolved:
`docs/curriculum/sk.md` (the map) and the interim `docs/curriculum/notes/sk.md`, whose
pronunciation and frequency sections are now `docs/curriculum/phonology/sk.md` and
`docs/curriculum/frequency/sk.md`. Changes made after the reviews are listed at the end
("Post-review changes (migration)").

**Who reviewed.** Both reviewers were AI. Each worked without seeing the other's findings. **No
native speaker of Slovak and no Slovak linguist checked any of this work, and none is promised.**
Where the AI reviewers and the resolver could not settle a point, it is logged below with status
`owner` (an owner decision or a later check is needed), not hidden.

**What the resolver checked independently today** (so the decisions do not rest on the reviewers'
word alone):
- `ios/Okiri/Services/MasteryRule.swift`, `missingProof` [V-doc]: a concept with
  `productive == false` needs recognition only; otherwise recall and, for grammar and phrasing, a
  productive use are required. B1 is accurate.
- `docs/curriculum/README.md` line 119 ("da, nb and sk have none") and its sk row (204 concepts)
  [V-doc]: B1 is accurate; the file is outside this session's files (log row 10).
- `docs/vocabulary-frequency-plan.md` §1.2 row A (database right "Medium") and §1.3 item 6 ("Do not
  use … raw FrequencyWords (forms only, uncleaned)") [V-doc]; `docs/languages/sk.md` line 83 ("The
  list is server-side, never shown to …") [V-doc]: B6 is accurate.
- The FrequencyWords form ranks quoted in B7 (*no* 45, *teda* 204, *proste* 348) match the
  author's own [V computed] figures in the interim notes §4 (now `frequency/sk.md`).
- The prerequisite chain quoted in B3 (`stem-alternations-and-mobile-vowels` ←
  `noun-declension-patterns` ← every A2 case) was read in the implementation list [V-doc].
- Slovak-language claims in A1–A12 were checked against the resolver's own knowledge [I]: the
  Slovak hard (*d, t, n, l, g, h, ch, k*), soft and ambivalent (*b, m, p, r, s, v, z*, *f*) consonant
  groups; the regular plural *ruky*; *by* before the auxiliary; *-vši* as obsolete; *prijať
  rozhodnutie* as the standard collocation. No reference grammar, Kráľ, PSP or dialect atlas was
  opened in the review pass. (At the migration, the JIPA illustration of Slovak was read: it
  confirms the eastern and western features of A7; see "Post-review changes (migration)".)
- After the edits: `python3 docs/curriculum/validate.py docs/curriculum/sk.md` reported OK (228
  concepts; 60/52/46/29/24/17; vocabulary 46); a script confirmed 228 notes blocks whose ids, levels,
  categories and order matched the implementation list exactly.

---

## Reviewer A (linguistic accuracy)

Reference inventory used: Slovake.eu and Studia Academica Slovaca course orders from memory [I],
not opened. Every claim is [I].

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | map, notes | `i-y-spelling`; notes §3 P5(a) (now phonology, Sound and spelling) | major | The consonant set for *i*/*y* is the Czech one: it includes *l* and omits nothing else. In Slovak the ambivalent consonants are *b, m, p, r, s, v, z* (and *f*); *l* is hard. P5(a) says *i*/*y* always sound alike, contradicting (c). The hard/soft/ambivalent rule is needed for A1 endings but sits at B1. | applied |
| A2 | map, notes | `soft-consonants`, `reading-aloud-standard`; §3 | major | The softness rule has native exceptions (*ten*, *tento*, *jeden*, *teda*, *vtedy*, adjective *-é, -ého, -ému*); the notes give only a loanword exception list, and the A1 softness dot would mark these wrongly. | applied |
| A3 | map, notes | `numbers-time`, `time-expressions` | major | No concept teaches telling the time: *hodina*/*hodiny*/*hodín*, *o* + locative ordinal, forward-counted *pol*, *štvrť na*, *trištvrte na*. *o* + accusative and *o* + locative are never contrasted. | applied |
| A4 | map, notes | `body-vocab` | minor | "Irregular plural of hand" is Czech (*ruce*); Slovak *ruky* is regular. Only *oči* and *uši* are irregular. | applied |
| A5 | map, notes | `present-conjugation-types`, `rhythmic-law` | minor | The rhythmic-law example (*-ajú* against *-ú*) is wrong (the law shortens first-person *-ám*/*-ím*; *-ia* is an exception); third-plural *-ejú* and *-u* missing; irregular presents (*idem*, *jem*, *viem*, *chcem*) not named. | applied |
| A6 | notes | `clitic-cluster-order`; interim §5 Q9 | minor | The order treats *by* and the auxiliary as alternatives; it is *by*, auxiliary, *sa/si*, dative, accusative. The claimed difference from Czech does not exist. | applied |
| A7 | map, notes | `dialect-pronunciation` | minor | Missing the salient features: eastern speech has no phonemic length; western speech lacks the rhythmic law, *ä* and *ô*. | applied |
| A8 | map, notes | `adverbial-participles` | minor | The past form in *-vši* is practically obsolete; it should be recognition only and moved to `literary-and-archaic-forms`. | applied |
| A9 | map | `numeral-groups` | minor | *dvoje*, *troje* are generic numerals for plural-only nouns and sets; "for children" would lead learners to produce them with *deti*. | applied |
| A10 | map, notes | map §5 Hindi; notes §3 (now phonology, Varieties) | minor | "*ť ď* close to Hindi palatal stops" pushes learners to the affricates च/ज, i.e. to *č*/*dž*. | applied |
| A11 | notes | `accusative-singular`, `verb-noun-collocations` | minor | (1) An invented two-word clause as an error example; (2) *urobiť rozhodnutie* presented as a usable collocation, though it is a calque; the standard is *prijať rozhodnutie*. | applied |
| A12 | map | `letters-and-diacritics` | minor | The *dve bodky* (*ä*) and *vokáň* (*ô*) are not named, nor the apostrophe-like print form of the *mäkčeň* on *ď, ť, ľ, Ľ*. | applied |

**Reviewer A overall:** broadly accurate on the core Slovak system (cases, animacy, men's plural,
l-participle past, *boli ste* agreement, aspect, rhythmic law, diphthongs, syllabic *r/l*, initial
stress, voicing across word boundaries, the 46-letter alphabet, the twelve model nouns); placements
plausible. Three majors (A1–A3), mostly Czech carry-overs and a gap. No blocker. PASS once A1–A3
are resolved.

---

## Reviewer B (pedagogy and completeness)

Independent licence re-check at the source on 9 December 2026: FrequencyWords README ("MIT License
for code.<br>CC-by-sa-4.0 for content."), LICENSE (MIT, Copyright (c) 2016 Hermit Dave),
`sk_full.txt` (750,446 lines, 50,858,874 tokens; every rank and coverage figure reproduced), the
SNK lists and corpora pages, the s-hovor-6.0 lemma file, the UD_Slovak-SNK licence, Stanza 1.15.1,
the wordfreq README and CC BY-SA 4.0 §3(b): all quotes accurate; Leipzig honestly marked not read.
Mechanical checks: `validate.py` OK; 60 can-dos all served; 227 blocks, one per id, in map order;
103 shared ids present; no invented sentences found; no A1 concept depends above A1.

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| B1 | map, notes | map header; recognition-only concepts | major | About 11 counted concepts have "recognition only" mastery in the notes but no recognition-only flag in the map, so under `MasteryRule` they could never be mastered (or learners would be pushed to produce swearing, Czech or dialect). The README index says "sk has none". | applied |
| B2 | notes | ~121 of 227 mastery lines; B1–C2 phrasing blocks | major | Mastery lines are five words or fewer and restate the goal; no evidence kinds; the feed path is barely addressed; B1–C2 phrasing and register blocks name no Slovak frames. Several can-dos are served only by such blocks (`fine-modification`, `online-collaboration`, `managing-online-friction`). | applied |
| B3 | map, notes | prerequisites of `stem-alternations-and-mobile-vowels`, `names-and-surnames` | major | `stem-alternations-and-mobile-vowels` comes at the end of A2 although A1 accusative/genitive chunks and A2 `plural-and-virile-forms` need it; `names-and-surnames` is gated behind every case although *-ová* is needed in A1–A2 introductions and address. | applied |
| B4 | notes | §4 (now frequency) and vocabulary blocks | major | Most of each level's cumulative lemma target belongs to no concept; `news-and-media-vocab` and `academic-lexicon` cite "the written list", which is SNK prim-11.0 and not cleared. | applied |
| B5 | notes | B1–C2 vocabulary blocks | minor | The per-entry base fields (gender, animacy, aspect partner) drop out above A1. | applied |
| B6 | notes | §4 (now frequency) | minor | Licence reasoning loose in three places: (a) the database-right Medium caveat missing from the server-side case; (b) "the only sizeable list whose licence was read today" is wrong (wordfreq too); (c) the departure from `vocabulary-frequency-plan.md` §1.3(6) and from the brief's server-only plan is not acknowledged. | applied |
| B7 | notes | `everyday-particles` | minor | SNK spoken ranks (research-only) used as the teaching reason; the cleared list gives *no* 45, *teda* 204, *proste* 348. | applied |
| B8 | map, notes | map feed paragraph; `everyday-slang-and-loans` | minor | Strong language appears in B2 feed media but is first taught at C1; no warning or strength label before. | applied |
| B9 | notes | §1 completeness table (now the map's checklist) | minor | S3 marked N/A though a policy covers it; G27 credits a non-counted pronunciation concept; G9 credits `genitive-case` beyond its "set phrases" scope. | applied |
| B10 | notes | `future-and-perfective` | minor | A1 perfective future taught before aspect with no pinned verb set, so unseen verbs could be graded on aspect at A1. | applied |

**Reviewer B overall:** structural checks pass and the licence claim is correct; four majors
(B1–B4) to resolve before a PASS. No blocker. Notes that `docs/languages/STANDARD.md` now
supersedes the interim format and requires "what counts as one productive use", which makes B1 and
B2 more pressing at migration.

---

## Disagreement log

Every rejected finding (none) and every point where the reviewers disagreed or the resolver left
something unsettled. Status `resolved` or `owner`; an `owner` row is also an item in the map's
"Judgement calls to verify" (numbers 10–19). The interim log had items marked open; at the migration
each became an `owner` row (2–5, 7), and the open items of the interim verdict were added as rows
8–12; row 13 records the concept added at the migration.

| # | topic | reviewer A | reviewer B | resolution | reason | status |
|---|---|---|---|---|---|---|
| 1 | Is `adverbial-participles` recognition-only? (A8, B1) | *-úc*/*-iac* still produced in formal writing at B2; only *-vši* recognition | listed it among concepts whose notes say recognition only | partly recognition-only: *-úc*/*-iac* produced in a formal written reply (AI rubric); *-vši* recognition only and named in `literary-and-archaic-forms`; the concept stays counted and productive | both readings are kept where each is right | resolved |
| 2 | `telling-the-time` at A1 (A3, against the author's A-level load concern and B's placement checks) | add a concept for clock time | placements unchecked against a syllabus | added at A1 as vocabulary; A1 has 60 concepts | clock time is A1 survival content in every CEFR inventory the resolver knows [I]; the Slovake.eu A1 contents or the Comenius University certificate settle it | owner (map judgement call 10) |
| 3 | A2 load after A1 (hard/soft rule earlier) and B3 (stem alternations earlier) | not raised | not raised | both kept; no new A2 concept from the review (one added at the migration, row 13) | whether A2 (53 concepts) is too heavy is a placement decision | owner (map judgement call 11) |
| 4 | B2: per-block rewrite against one convention | not raised | rewrite every mastery line in engine terms | one evidence convention maps every line onto `MasteryRule`; the three can-do sole servers and six other named blocks rewritten with named frames | the remaining short lines get explicit item specifications with the content items (session 6 owns lesson generation, STANDARD §4.3) | owner (map judgement call 12) |
| 5 | FrequencyWords as primary (author against B6) | not raised (author: size, licence, speech-likeness) | conflicts with the brief's order and `vocabulary-frequency-plan.md` §1.3(6) | interim primary with an explicit deviation note; roles swap when pool captions reach about 2M words | an owner decision against two Okiri documents | owner (map judgement call 13) |
| 6 | Does the clitic order differ from Czech? (author's question 9 against A6) | no: *by*, auxiliary, *sa/si*, dative, accusative, as in Czech | not raised | A applied; closed | correct as far as the resolver knows [I] | resolved |
| 7 | Slovak facts stated [I] by reviewer and resolver alike (A2, A5, A7, A9, A11(2)) | stated from knowledge | not raised | applied and tagged [I]; A7's eastern and western features confirmed at the migration in Hanulíková and Hamann (2010) [V] | the softness exceptions, verb endings, generic numerals and *prijať rozhodnutie* still need Kráľ, MSJ or a current grammar and the KSSJ or JÚĽŠ *jazyková poradňa* | owner (map judgement call 14) |
| 8 | Share-alike, lemma counting rule and OpenSubtitles provenance (interim verdict item 3) | not raised | B6: database-right caveat | caveat added; decisions left to the owner | licence and product choices | owner (map judgement call 13) |
| 9 | Unread licences: SNK commercial terms, Stanza Slovak weights, Leipzig (interim verdict item 5) | not raised | licence re-check | not used until read | licences must be read before use | owner (map judgement call 15) |
| 10 | Index `docs/curriculum/README.md` counts and the recognition-only line (interim verdict item 6) | not raised | B1 | left to the integrator; now 229 (60/53/46/29/24/17) | outside this session's files | owner (map judgement call 16) |
| 11 | Category of typing concepts across languages (interim verdict item 7) | not raised | not raised | pronunciation here, as pl and hr | `docs/languages/STANDARD.md` does not settle it | owner (map judgement call 17) |
| 12 | The recognition-only flag in the bundle and the FE-21 exemption (interim notes §5 item 16) | not raised | B1 | the flag is declared in the map header | the bundle loader and the FE-21 rule are owned elsewhere | owner (map judgement call 19) |
| 13 | `vediet-and-poznat` added at the migration | not seen | not seen | added at A2 for the domain `v-confusable-verbs`; the map row, prerequisites, notes entry and frequency ranks were checked after the migration by reviewer C (one native-language pitfall corrected, C1); the A2 placement is checked with every other placement under row 2 | the "not reviewed" concern is closed by the post-migration check; the remaining placement question is row 2's, not a separate one | resolved (reviewer C, 9 Dec 2026) |

No finding was rejected. No blocker was raised by either reviewer, so no concept is pending.

---

## Resolution detail (resolver, 9 Dec 2026)

| Finding | Decision | What changed | Why |
|---|---|---|---|
| A1 | accepted | Map and notes `i-y-spelling`: ambivalent *b, m, p, r, s, v, z* (and *f* in loans), *l* removed, scope narrowed to the *vybrané slová*. `adjective-agreement` (A1) re-described: hard or soft type chosen by the stem's last consonant (hard *d, t, n, l, g, h, ch, k* take *y*). `plural-and-virile-forms` (A2): men's *-i* against others' *-y* in spelling. Notes §3 vowels and P5(a): "except after *d, t, n, l*". Map placement note and judgement call 5 updated. | Correct [I]: *l* is a hard consonant in Slovak, and endings need the rule from A1. |
| A2 | accepted | Map `soft-consonants` re-described with the native exception list and adjective *-é, -ého, -ému*. Notes `soft-consonants` ("native exception list plus loans"), `reading-aloud-standard`, §3 P5(c), the softness reading aid (never on exceptions or loans) and the pronunciation card line. Tagged [I] with a Kráľ check left to the owner (log row 7). | Correct as far as the resolver knows [I]; the old rule would mis-teach *ten* and *jeden* at A1. |
| A3 | accepted | **Added A1 vocabulary `telling-the-time`** (prerequisites `numbers-and-noun-forms`, `locative-place`; can-dos `cando.a1.listening`, `cando.a1.interaction`) with a notes block. `numbers-time` narrowed to the timetable clock; `time-expressions` contrasts *o* + accusative with *o* + locative ordinal and gains the prerequisite `telling-the-time`. Counts: 228 concepts, 205 counted; A1 60 (49 counted); vocabulary 46. Notes §1 G16 updated. | A core A1 can-do with a known trap (forward-counted *pol*); the resolver chose vocabulary, like `numbers-time` *(judgement)*. |
| A4 | accepted | Map and notes `body-vocab`: irregular plurals of eye and ear only; *ruky* removed. | Correct. |
| A5 | accepted | Map and notes `present-conjugation-types`: *-am*/*-im* after a long syllable, third plural *-ajú, -ia, -ú/-u, -ejú, -ujú*, irregulars *idem, jem, viem, chcem* as chunks; error line fixed. `rhythmic-law` families: first-person *-am/-im*, *-ia* as exception. | Correct [I]. |
| A6 | accepted | Notes `clitic-cluster-order` Form and errors: *by*, auxiliary, *sa/si*, dative, accusative; same as Czech. Notes §5 item 9 closed (still [I]). | Correct [I]. |
| A7 | accepted | Map and notes `dialect-pronunciation` re-described (eastern stress and no length; western without *ľ, ä, ô* or the rhythmic law; central closest to the standard); notes §3 stress line. | Correct [I]; confirmed at the migration for eastern stress and quantity and the western rhythmic law and *ľ* (Hanulíková and Hamann 2010) [V]. |
| A8 | accepted | Map and notes `adverbial-participles`: *-úc/-iac* produced in formal writing; *-vši* recognition only. `literary-and-archaic-forms` now names *-vši*. | Correct [I]. |
| A9 | accepted | Map and notes `numeral-groups`: generic numerals for plural-only nouns and sets; children counted with *dve*, *tri*. | Correct [I]. |
| A10 | accepted | Map §5 Hindi and notes §3 hi row rephrased as the reviewer proposed. | Phonetically right; prevents the *ť/č* merger. |
| A11 | accepted | (1) `accusative-singular` error now a label ("animate masculine object left without *-a*"). (2) `verb-noun-collocations`: *prijať rozhodnutie* (not the calque *urobiť rozhodnutie*), *venovať pozornosť*, tagged [I]. | Labels-only rule; normative collocation. |
| A12 | accepted | Map `letters-and-diacritics` names the *mäkčeň* print form on *ď, ť, ľ, Ľ*, the *dve bodky* and the *vokáň*; `typing-slovak-diacritics` (map and notes): the stroke is never typed as an apostrophe. | Correct. |
| B1 | accepted | Map header: a **Recognition-only concepts** list (`everyday-slang-and-loans`, `czech-in-slovak-life`, `regional-lexical-variation`, `colloquial-lexicon`, `strong-language-awareness`, `dialect-awareness`, `language-contact`, `literary-and-archaic-forms`, `rare-and-literary-lexicon`, plus pronunciation `high-frequency-spoken-forms` (A1 part), `dialect-pronunciation`, `regional-accents`); each whole-concept row ends "recognition only". Partly recognition-only, with the productive part named: `adverbial-participles`, `attitude-particles`. Notes blocks aligned ("Mastery: recognition only"). The integrator is asked to fix the README line and carry the flag into the bundle (log rows 10, 12). | Matches `MasteryRule`; each decided on whether natives produce the form and whether a learner should. |
| B2 | partly (now applied, remainder owner) | Notes now open with an **evidence convention** that maps every mastery shorthand onto `MasteryRule` evidence (recognition, recall, one productive use on distinct days) and names the lesson and feed items that supply each, plus how scene targets (A1–B1) and the AI rubric (B2–C2) grade the productive use. Rewritten with named Slovak frames (citation forms and connector labels only) and an explicit recognition/recall/productive path: `online-collaboration`, `structuring-an-argument`, `steering-a-discussion`, `idiomatic-fluency`, `synonym-precision`, `explaining-how-a-text-works`, `fine-modification`, `managing-online-friction`, `self-repair-and-restructuring`; also the A1 blocks touched by other findings. | One convention makes every line checkable at once and covers the three can-do sole servers first, as B asked; per-block rewrites of the remaining ~110 short lines are left to content authoring (log row 4). |
| B3 | accepted | `stem-alternations-and-mobile-vowels` now depends on `accusative-singular` and `genitive-case` (not `noun-declension-patterns`), taught early in A2 for recognition, and is a prerequisite of `plural-and-virile-forms`, whose notes now teach the *k/c, h/z, ch/s* changes. `accusative-singular` notes: the mobile-vowel trap and pinned A1 chunks. The nominative *-ová* moved into `introducing-yourself` and `titles-and-address`; `names-and-surnames` keeps the oblique forms. `validate.py` OK (no cycle). | Correct ordering; the reviewer's fix applied as written. |
| B4 | accepted | Notes §4: a "How the bands are delivered" paragraph: concepts own part of each band; the rest is the frequency stream (tap-to-learn, per-lemma spaced recall), counting toward the receptive lemma estimate, not level-up (D8). `news-and-media-vocab` and `academic-lexicon` now use FrequencyWords bands plus can-do pins and say no cleared written list exists. | The reviewer's second option *(judgement)*; the same answer as pl B13. Adding per-band concepts would add level-up items that are not concepts. |
| B5 | accepted | The evidence convention states the base fields for every vocabulary entry at every level; the five named blocks (`business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab`, `synonym-precision`, `academic-lexicon`) and `news-and-media-vocab` now say "base fields plus …". | Consistent with `notes/README.md` §3. |
| B6 | accepted | Notes §4: (a) the Medium database-right caveat in the server-side bullet, with "band shares only, or treat as bundled"; (b) "the only sizeable, current, subtitle-based list", with why wordfreq is not used; (c) a "Departure from the plan, stated" bullet: §1.3(6), why the Stanza step and filters are the cleaning, FrequencyWords as the **interim** primary until pool captions reach ~2M words, and the bundled case marked as differing from the brief. Owner decision logged (row 5). | Re-read by the resolver; accurate. |
| B7 | accepted | Notes `everyday-particles` cites the FrequencyWords form ranks (45, 204, 348); the SNK ranks kept only as a labelled reference note. | The SNK list is research-only and must not set ranks. |
| B8 | accepted | Map feed paragraph and notes `everyday-slang-and-loans`: strong-language clips kept out of A1–B1 feeds; from B2 they carry a strength label from the C1 scale. | Both options combined *(judgement)*. |
| B9 | accepted | Notes §1: S3 "covered by policy (§3 aids, faded by B1); no concept id"; G27 marks `high-frequency-spoken-forms` as not counted; G9 marks the `genitive-case` entry "set phrases only, recognition". (Both now live in the map's `## Completeness checklist`.) | Accurate. |
| B10 | accepted | Notes `future-and-perfective`: a pinned, reviewed set of about ten perfective verbs as chunks; mastery scored only on that set; open aspect choice first graded in `verbal-aspect-pairs`. | Prevents grading aspect before it is taught. |
| (resolver) | added | Map status line, evidence-tags paragraph and judgement calls 1, 6 and 7 no longer ask for native reviewers or a dialectologist; they name the documents an AI check would read. | AI-only rule of this session; not raised by either reviewer. |

Counts: 22 findings; 21 accepted, 1 partly (B2), 0 rejected. In the standard's outcome column all
22 are `applied`; B2's remainder is the `owner` row 4 of the log.

---

## Post-review changes (migration)

Made at the migration to `docs/languages/STANDARD.md` on 9 December 2026 by the session 8
migration agent. **Neither reviewer saw these.** The interim verdict was PASS WITH OPEN ITEMS with
no blocker, so no blocker had to be resolved; nothing below reverses a reviewed decision.

1. **New concept `vediet-and-poznat`** (A2, vocabulary; prerequisites `modals-and-infinitive`,
   `accusative-singular`; can-dos `cando.a2.vocabulary`, `cando.a2.speaking`): *vedieť*, *poznať*
   and *môcť*. The universal domain `v-confusable-verbs` names know against know, and no Slovak
   concept taught *vedieť* against *poznať*. Map row, implementation list, level bullets, summary
   tables and header updated (229 concepts, 206 for level-up; A2 53, 50 counted; vocabulary 47);
   notes entry written; `validate.py` OK. Placement is AI judgement (log row 13, map judgement
   call 18).
2. **Map: `## Completeness checklist`** with the ```` ```coverage ```` block: a row for each of the
   65 domains of STANDARD §3.3 (none `n/a`; where Slovak lacks the French category, the row names
   the concepts that teach how Slovak does without it; none needs `late:`), six `specific` rows,
   no `shared:` rows (all 103 shared ids are in the map). The interim completeness table's
   language-specific needs and the reading-aids note moved with it. Judgement calls 10–19 added
   (the former open items).
3. **Notes reformatted to the five standard fields.** New text, all [I]: the Use line of every
   vocabulary (46) and pronunciation (23) entry; the Pitfalls line of the 45 vocabulary entries,
   23 pronunciation entries and 68 phrasing and register entries that had none; every Sources line
   (from the map's Source column, with tags). Existing lines were moved, not rewritten. The interim
   open questions (§5) became log rows and map judgement calls; the interim §6 sources moved to the
   frequency and phonology files.
4. **Phonology file** (from interim notes §3 and the pronunciation blocks). New: the inventory
   checked against Hanulíková and Hamann (2010), *JIPA* 40(3) 373–378, read today [V]: the IPA
   tables, unaspirated stops, alveolo-palatal *ť ď ň*, *r* mostly a tap, the realisations of *v*,
   *ä* rare and often merged with *e*, *ɔː* only in loans, final devoicing and voicing assimilation
   across word boundaries including before vowels (which confirms `assimilation-across-words`, [I]
   in the interim notes), stress on preposition phrases, the rhythmic law, eastern penultimate
   stress and no quantity, western breaking of the rhythmic law and neutralisation of *ľ*; Slovak
   words quoted from it as minimal-pair labels. The TTS risk list in "Speech technology notes" is
   new and [I] ("not measured"). Two length pairs (*pas*/*pás*, *sud*/*súd*) are [I] and marked for
   a KSSJ check.
5. **Frequency file** (from interim notes §4). The CC BY-SA 4.0 legal code and the FrequencyWords
   README and LICENSE were re-read today with curl [V]; `sk_full.txt` re-downloaded and pinned by
   sha256 (750,446 lines, 50,858,874 tokens, matching the author). The primary is unchanged and
   passes the licence rule. New and *(judgement)*: the consolidated source table, the clitic and
   *-že* tokenisation note, the hand-pinned lists, band edges (as French), the band-to-concept list
   and the credits wording.
6. **This file**: the findings tables were put in the standard columns; B2 (formerly "partly") is
   `applied` with its remainder logged as an `owner` row; the log took the standard columns and
   statuses, and every former open item is an `owner` row and a map judgement call.

---

## Post-migration check (reviewer C)

**Who and what.** An independent third AI checker (lens: linguistic accuracy and evidence
honesty), 9 December 2026, workflow run on branch `claude/p24-langs-b`. It saw only the material
listed in "Post-review changes (migration)" above, plus `docs/languages/STANDARD.md` §2, and none
of reviewer A's or B's working. No native speaker or Slovak linguist was involved.

**What was re-checked at the source today.**
- Hanulíková and Hamann (2010) was downloaded again from the Cambridge URL in
  `phonology/sk.md` and read as text [V]: the consonant and vowel tables, the tap *r*, the *v*
  realisations, *ä* merging with /ɛ/, /ɔː/ in loans only, the four rising diphthongs and their
  example words, the *dz* note (*dzekať*, *dziny*), the voicing examples (*stred*/*stret*, *hádka*,
  *z tela*, *včela*, *platba*, *k domu*, *sval*, *s vakom*, *vlak ide*, *kruh*), stress on
  preposition phrases (*na stole*), the rhythmic law (*biely*, *malý*), eastern penultimate stress,
  no eastern quantity, the western rhythmic-law breaking, western *ľ* neutralisation and western
  [n] for soft *ň* (*neviem*), and the speakers (Bratislava, Košice). All quoted as in the file,
  except the two items below (C5, C6).
- FrequencyWords `sk_full.txt` re-downloaded with curl [V computed]: sha256
  `83e57bd8…348632`, 750,446 lines and 50,858,874 tokens, matching `version_pin`; the ranks quoted
  in the migration text match (*viem* 76, *môžem* 117, *poznám* 532, *no* 45, *hej* 48, *teda* 204,
  *veď* 328, *proste* 348). The primary did **not** change at the migration (FrequencyWords 2018,
  interim primary, as reviewed).
- Licence: `licence_url` (CC BY-SA 4.0 legal code) re-read with curl [V]: §2(a)(1)(B) "produce,
  reproduce, and Share Adapted Material" with no non-commercial limit, §3(b) "a BY-SA Compatible
  License"; the FrequencyWords README still reads "MIT License for code." and "CC-by-sa-4.0 for
  content." [V]. `commercial_use: yes` and `share_alike: yes` are accurate.
- The new concept `vediet-and-poznat`: the meanings in the map row (*vedieť* fact and know-how,
  *poznať* acquaintance, *môcť* able or allowed) are right [I]; A2 with prerequisites
  `modals-and-infinitive` and `accusative-singular` (both A1) is sensible; the notes entry's Form
  is right; one Pitfalls claim was wrong (C1). The coverage block's 65 domain rows and six
  `specific` rows were read for false claims about Slovak; none found [I].
- Notes: 45 entries with Use or Pitfalls lines written at the migration were read in full
  (vocabulary, pronunciation, phrasing and register; grammar entries kept their reviewed lines).
  Three false claims found (C2–C4); no invented target-language sentence found (all Slovak is
  single forms or set frames).

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| C1 | notes | `vediet-and-poznat` (Pitfalls) | minor | "en, es, fr, pt-BR: one verb for every know" is false for es, fr and pt-BR, which split know (*saber*/*conocer*, *savoir*/*connaître*, *saber*/*conhecer*); the one-verb error is English's. | applied: en named for the one-verb error; es, fr, pt-BR noted as transferring the split, with their own *poder*/*pouvoir* risk; tagged [I] |
| C2 | notes | `expressing-opinion` (Pitfalls) | minor | "*myslím, že* without *si*" is listed as an error; both *myslím, že* and *myslím si, že* are standard [I]. | applied: claim removed; the comma pitfall kept |
| C3 | notes | `titles-and-address` (Pitfalls) | minor | "a first name with *pán* or *pani*" is listed as an error; *pani* or *pán* with a first name is a normal familiar, semi-formal use in Slovak [I]; the error is using it in formal letters or with strangers. | applied: reworded to the register error |
| C4 | notes | `colors-vocab` (Pitfalls) | minor | "the soft type (*-í*) given hard endings" is not a colour pitfall: the core colour adjectives are hard type [I]. | applied: replaced by the rhythmic-law trap with *biely*, *čierny* as labels |
| C5 | phonology | `dz-dz-and-ch` (Minimal pairs) | minor | "*chata* against *hady* (*ch* against *h*)" presents two HH 2010 word-list items as a contrast pair; they are not a minimal pair. | applied: labelled word-list items, not pairs; *ch*/*h*/*k* pairs left to a reviewed list [I] |
| C6 | phonology | Connected speech (voicing) | minor | *vrana* was given as a voiceless–voiced cluster voiced by assimilation; it has no voiceless consonant. HH 2010 does list it in that sentence, so the quote was faithful but misleading as a teaching example. | applied: removed from the example list, with a note on why |

**Outcome.** Six minor findings, all applied; no blocker, no major, no `owner` row. Log row 13 (the
concept "not seen by the reviewers") is now `resolved`; its placement question stays with row 2
(map judgement calls 3 and 10). `validate.py` and the acceptance suite were re-run after the edits
(see the session report).

---

## Interim verdict (before the migration)

Kept as written by the resolver, with its open items mapped. At the migration every open item
became an `owner` row of the disagreement log and a map judgement call; none is open.

**PASS WITH OPEN ITEMS.**

Every major finding (A1–A3, B1, B3, B4) has been applied, and B2 is resolved in substance (one
evidence convention for all mastery lines, plus rewrites of the can-do sole servers). The map passed
`validate.py`, and the notes had exactly one block per concept id in map order. The verdict was not
PASS because no Slovak reference was opened by anyone in the review pass, the placements are AI
judgement only, and owner decisions remain.

**Open items** (now owner rows):
1. **Reference verification** (log row 7): Kráľ, PSP, MSJ, KSSJ or a dialectology; the softness
   exceptions (A2), the verb endings (A5), the dialect features (A7, now confirmed in HH 2010), the
   generic numerals (A9), the clitic order (A6) and *prijať rozhodnutie* (A11).
2. **Placement verification** (log rows 2, 3): Slovake.eu level contents and the Comenius
   University certificate; `telling-the-time` (A1), the 23 author-added concepts and the A2 load.
3. **Owner decisions** (log rows 5, 8): share-alike, FrequencyWords as interim primary, the lemma
   counting rule, OpenSubtitles provenance.
4. **Per-block mastery specifications** (log row 4).
5. **Unread licences and sources** (log row 9): SNK commercial terms, Stanza Slovak weights, Leipzig.
6. **Integrator** (log row 10): `docs/curriculum/README.md` sk row and recognition-only line.
7. **Category of typing concepts** (log row 11).
8. **Migration** to `docs/languages/STANDARD.md`: done (this file, "Post-review changes").

Both reviewers and the resolver are AI. No native speaker checked this work.
