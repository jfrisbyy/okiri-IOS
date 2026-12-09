# Slovak (sk): reviews, resolution and verdict

**Status:** resolver's file, session 8 (languages B), 9 December 2026. Written to the standard in
`docs/curriculum/notes/README.md` §4. Files reviewed and resolved: `docs/curriculum/sk.md` (the
map) and `docs/curriculum/notes/sk.md` (the teaching notes).

**Who reviewed.** Both reviewers were AI. Each worked without seeing the other's findings. **No
native speaker of Slovak and no Slovak linguist checked any of this work, and none is promised.**
Where the AI reviewers and the resolver could not settle a point, it is logged below as open, not
hidden.

**What the resolver checked independently today** (so the decisions do not rest on the reviewers'
word alone):
- `ios/Okiri/Services/MasteryRule.swift`, `missingProof` [V-doc]: a concept with
  `productive == false` needs recognition only; otherwise recall and, for grammar and phrasing, a
  productive use are required. B1 is accurate.
- `docs/curriculum/README.md` line 119 ("da, nb and sk have none") and its sk row (204 concepts)
  [V-doc]: B1 is accurate; the file is outside this session's files (open item 6).
- `docs/vocabulary-frequency-plan.md` §1.2 row A (database right "Medium") and §1.3 item 6 ("Do not
  use … raw FrequencyWords (forms only, uncleaned)") [V-doc]; `docs/languages/sk.md` line 83 ("The
  list is server-side, never shown to …") [V-doc]: B6 is accurate.
- The FrequencyWords form ranks quoted in B7 (*no* 45, *teda* 204, *proste* 348) match the
  author's own [V computed] figures in notes §4; the resolver did not download the file again.
- The prerequisite chain quoted in B3 (`stem-alternations-and-mobile-vowels` ←
  `noun-declension-patterns` ← every A2 case) was read in the implementation list [V-doc].
- Slovak-language claims in A1–A12 were checked against the resolver's own knowledge [I]: the
  Slovak hard (*d, t, n, l, g, h, ch, k*), soft and ambivalent (*b, m, p, r, s, v, z*, *f*) consonant
  groups; the regular plural *ruky*; *by* before the auxiliary; *-vši* as obsolete; *prijať
  rozhodnutie* as the standard collocation. **No reference grammar, Kráľ, PSP or dialect atlas was
  opened by anyone in this pass.**
- After the edits: `python3 docs/curriculum/validate.py docs/curriculum/sk.md` reports OK (228
  concepts; 60/52/46/29/24/17; vocabulary 46); a script confirmed 228 notes blocks whose ids, levels,
  categories and order match the implementation list exactly.

---

## Reviewer A: linguistic accuracy

Reference inventory used: Slovake.eu and Studia Academica Slovaca course orders from memory [I],
not opened. Every claim is [I].

| # | Severity | Where | Finding |
|---|---|---|---|
| A1 | major | map and notes `i-y-spelling`; notes §3 P5(a) | The consonant set for *i*/*y* is the Czech one: it includes *l* and omits nothing else. In Slovak the ambivalent consonants are *b, m, p, r, s, v, z* (and *f*); *l* is hard. P5(a) says *i*/*y* always sound alike, contradicting (c). The hard/soft/ambivalent rule is needed for A1 endings but sits at B1. |
| A2 | major | map and notes `soft-consonants`, `reading-aloud-standard`; §3 | The softness rule has native exceptions (*ten*, *tento*, *jeden*, *teda*, *vtedy*, adjective *-é, -ého, -ému*); the notes give only a loanword exception list, and the A1 softness dot would mark these wrongly. |
| A3 | major | map `numbers-time`, `time-expressions`; notes | No concept teaches telling the time: *hodina*/*hodiny*/*hodín*, *o* + locative ordinal, forward-counted *pol*, *štvrť na*, *trištvrte na*. *o* + accusative and *o* + locative are never contrasted. |
| A4 | minor | map and notes `body-vocab` | "Irregular plural of hand" is Czech (*ruce*); Slovak *ruky* is regular. Only *oči* and *uši* are irregular. |
| A5 | minor | map and notes `present-conjugation-types`, `rhythmic-law` | The rhythmic-law example (*-ajú* against *-ú*) is wrong (the law shortens first-person *-ám*/*-ím*; *-ia* is an exception); third-plural *-ejú* and *-u* missing; irregular presents (*idem*, *jem*, *viem*, *chcem*) not named. |
| A6 | minor | notes `clitic-cluster-order`; §5 Q9 | The order treats *by* and the auxiliary as alternatives; it is *by*, auxiliary, *sa/si*, dative, accusative. The claimed difference from Czech does not exist. |
| A7 | minor | map and notes `dialect-pronunciation` | Missing the salient features: eastern speech has no phonemic length; western speech lacks the rhythmic law, *ä* and *ô*. |
| A8 | minor | map and notes `adverbial-participles` | The past form in *-vši* is practically obsolete; it should be recognition only and moved to `literary-and-archaic-forms`. |
| A9 | minor | map `numeral-groups` | *dvoje*, *troje* are generic numerals for plural-only nouns and sets; "for children" would lead learners to produce them with *deti*. |
| A10 | minor | map §5 Hindi; notes §3 | "*ť ď* close to Hindi palatal stops" pushes learners to the affricates च/ज, i.e. to *č*/*dž*. |
| A11 | minor | notes `accusative-singular`, `verb-noun-collocations` | (1) An invented two-word clause as an error example; (2) *urobiť rozhodnutie* presented as a usable collocation, though it is a calque; the standard is *prijať rozhodnutie*. |
| A12 | minor | map `letters-and-diacritics` | The *dve bodky* (*ä*) and *vokáň* (*ô*) are not named, nor the apostrophe-like print form of the *mäkčeň* on *ď, ť, ľ, Ľ*. |

**Reviewer A overall:** broadly accurate on the core Slovak system (cases, animacy, men's plural,
l-participle past, *boli ste* agreement, aspect, rhythmic law, diphthongs, syllabic *r/l*, initial
stress, voicing across word boundaries, the 46-letter alphabet, the twelve model nouns); placements
plausible. Three majors (A1–A3), mostly Czech carry-overs and a gap. PASS once A1–A3 are resolved.

---

## Reviewer B: learning design and evidence

Independent licence re-check at the source today: FrequencyWords README ("MIT License for
code.<br>CC-by-sa-4.0 for content."), LICENSE (MIT, Copyright (c) 2016 Hermit Dave), `sk_full.txt`
(750,446 lines, 50,858,874 tokens; every rank and coverage figure reproduced), the SNK lists and
corpora pages, the s-hovor-6.0 lemma file, the UD_Slovak-SNK licence, Stanza 1.15.1, the wordfreq
README and CC BY-SA 4.0 §3(b): all quotes accurate; Leipzig honestly marked not read. Mechanical
checks: `validate.py` OK; 60 can-dos all served; 227 blocks, one per id, in map order; 103 shared
ids present; no invented sentences found; no A1 concept depends above A1.

| # | Severity | Where | Finding |
|---|---|---|---|
| B1 | major | map header; notes | About 11 counted concepts have "recognition only" mastery in the notes but no recognition-only flag in the map, so under `MasteryRule` they could never be mastered (or learners would be pushed to produce swearing, Czech or dialect). The README index says "sk has none". |
| B2 | major | notes, ~121 of 227 mastery lines; B1–C2 phrasing blocks | Mastery lines are five words or fewer and restate the goal; no evidence kinds; the feed path is barely addressed; B1–C2 phrasing and register blocks name no Slovak frames. Several can-dos are served only by such blocks (`fine-modification`, `online-collaboration`, `managing-online-friction`). |
| B3 | major | map prerequisites; notes | `stem-alternations-and-mobile-vowels` comes at the end of A2 although A1 accusative/genitive chunks and A2 `plural-and-virile-forms` need it; `names-and-surnames` is gated behind every case although *-ová* is needed in A1–A2 introductions and address. |
| B4 | major | notes §4 and vocabulary blocks | Most of each level's cumulative lemma target belongs to no concept; `news-and-media-vocab` and `academic-lexicon` cite "the written list", which is SNK prim-11.0 and not cleared. |
| B5 | minor | notes, B1–C2 vocabulary blocks | The per-entry base fields (gender, animacy, aspect partner) drop out above A1. |
| B6 | minor | notes §4 | Licence reasoning loose in three places: (a) the database-right Medium caveat missing from the server-side case; (b) "the only sizeable list whose licence was read today" is wrong (wordfreq too); (c) the departure from `vocabulary-frequency-plan.md` §1.3(6) and from the brief's server-only plan is not acknowledged. |
| B7 | minor | notes `everyday-particles` | SNK spoken ranks (research-only) used as the teaching reason; the cleared list gives *no* 45, *teda* 204, *proste* 348. |
| B8 | minor | map feed paragraph; notes | Strong language appears in B2 feed media but is first taught at C1; no warning or strength label before. |
| B9 | minor | notes §1 | S3 marked N/A though a policy covers it; G27 credits a non-counted pronunciation concept; G9 credits `genitive-case` beyond its "set phrases" scope. |
| B10 | minor | notes `future-and-perfective` | A1 perfective future taught before aspect with no pinned verb set, so unseen verbs could be graded on aspect at A1. |

**Reviewer B overall:** structural checks pass and the licence claim is correct; four majors
(B1–B4) to resolve before a PASS. Notes that `docs/languages/STANDARD.md` now supersedes the interim
format and requires "what counts as one productive use", which makes B1 and B2 more pressing at
migration.

---

## Resolution table

| Finding | Decision | What changed | Why |
|---|---|---|---|
| A1 | accepted | Map and notes `i-y-spelling`: ambivalent *b, m, p, r, s, v, z* (and *f* in loans), *l* removed, scope narrowed to the *vybrané slová*. `adjective-agreement` (A1) re-described: hard or soft type chosen by the stem's last consonant (hard *d, t, n, l, g, h, ch, k* take *y*). `plural-and-virile-forms` (A2): men's *-i* against others' *-y* in spelling. Notes §3 vowels and P5(a): "except after *d, t, n, l*". Map placement note and judgement call 5 updated. | Correct [I]: *l* is a hard consonant in Slovak, and endings need the rule from A1. |
| A2 | accepted | Map `soft-consonants` re-described with the native exception list and adjective *-é, -ého, -ému*. Notes `soft-consonants` ("native exception list plus loans"), `reading-aloud-standard`, §3 P5(c), the softness reading aid (never on exceptions or loans) and the pronunciation card line. Tagged [I] with a Kráľ check left open (notes §5 item 15). | Correct as far as the resolver knows [I]; the old rule would mis-teach *ten* and *jeden* at A1. |
| A3 | accepted | **Added A1 vocabulary `telling-the-time`** (prerequisites `numbers-and-noun-forms`, `locative-place`; can-dos `cando.a1.listening`, `cando.a1.interaction`) with a notes block. `numbers-time` narrowed to the timetable clock; `time-expressions` contrasts *o* + accusative with *o* + locative ordinal and gains the prerequisite `telling-the-time`. Counts: 228 concepts, 205 counted; A1 60 (49 counted); vocabulary 46. Notes §1 G16 updated. | A core A1 can-do with a known trap (forward-counted *pol*); the resolver chose vocabulary, like `numbers-time` *(judgement)*. |
| A4 | accepted | Map and notes `body-vocab`: irregular plurals of eye and ear only; *ruky* removed. | Correct. |
| A5 | accepted | Map and notes `present-conjugation-types`: *-am*/*-im* after a long syllable, third plural *-ajú, -ia, -ú/-u, -ejú, -ujú*, irregulars *idem, jem, viem, chcem* as chunks; error line fixed. `rhythmic-law` families: first-person *-am/-im*, *-ia* as exception. | Correct [I]. |
| A6 | accepted | Notes `clitic-cluster-order` Form and errors: *by*, auxiliary, *sa/si*, dative, accusative; same as Czech. Notes §5 item 9 closed (still [I]). | Correct [I]. |
| A7 | accepted | Map and notes `dialect-pronunciation` re-described (eastern stress and no length; western without *ľ, ä, ô* or the rhythmic law; central closest to the standard); notes §3 stress line. | Correct [I]; features learners will hear from B2. |
| A8 | accepted | Map and notes `adverbial-participles`: *-úc/-iac* produced in formal writing; *-vši* recognition only. `literary-and-archaic-forms` now names *-vši*. | Correct [I]. |
| A9 | accepted | Map and notes `numeral-groups`: generic numerals for plural-only nouns and sets; children counted with *dve*, *tri*. | Correct [I]. |
| A10 | accepted | Map §5 Hindi and notes §3 hi row rephrased as the reviewer proposed. | Phonetically right; prevents the *ť/č* merger. |
| A11 | accepted | (1) `accusative-singular` error now a label ("animate masculine object left without *-a*"). (2) `verb-noun-collocations`: *prijať rozhodnutie* (not the calque *urobiť rozhodnutie*), *venovať pozornosť*, tagged [I]. | Labels-only rule; normative collocation. |
| A12 | accepted | Map `letters-and-diacritics` names the *mäkčeň* print form on *ď, ť, ľ, Ľ*, the *dve bodky* and the *vokáň*; `typing-slovak-diacritics` (map and notes): the stroke is never typed as an apostrophe. | Correct. |
| B1 | accepted | Map header: a **Recognition-only concepts** list (`everyday-slang-and-loans`, `czech-in-slovak-life`, `regional-lexical-variation`, `colloquial-lexicon`, `strong-language-awareness`, `dialect-awareness`, `language-contact`, `literary-and-archaic-forms`, `rare-and-literary-lexicon`, plus pronunciation `high-frequency-spoken-forms` (A1 part), `dialect-pronunciation`, `regional-accents`); each whole-concept row ends "recognition only". Partly recognition-only, with the productive part named: `adverbial-participles`, `attitude-particles`. Notes blocks aligned ("Mastery: recognition only"). Notes §5 item 12 and 16 ask the integrator to fix the README line and carry the flag into the bundle. | Matches `MasteryRule`; each decided on whether natives produce the form and whether a learner should. |
| B2 | partly | Notes §2 now opens with an **evidence convention** that maps every mastery shorthand onto `MasteryRule` evidence (recognition, recall, one productive use on distinct days) and names the lesson and feed items that supply each, plus how scene targets (A1–B1) and the AI rubric (B2–C2) grade the productive use. Rewritten with named Slovak frames (citation forms and connector labels only) and an explicit recognition/recall/productive path: `online-collaboration`, `structuring-an-argument`, `steering-a-discussion`, `idiomatic-fluency`, `synonym-precision`, `explaining-how-a-text-works`, `fine-modification`, `managing-online-friction`, `self-repair-and-restructuring`; also the A1 blocks touched by other findings. | One convention makes all 228 lines checkable at once and covers the three can-do sole servers first, as B asked; per-block rewrites of the remaining ~110 short lines are left to content authoring (open item 4). |
| B3 | accepted | `stem-alternations-and-mobile-vowels` now depends on `accusative-singular` and `genitive-case` (not `noun-declension-patterns`), taught early in A2 for recognition, and is a prerequisite of `plural-and-virile-forms`, whose notes now teach the *k/c, h/z, ch/s* changes. `accusative-singular` notes: the mobile-vowel trap and pinned A1 chunks. The nominative *-ová* moved into `introducing-yourself` and `titles-and-address`; `names-and-surnames` keeps the oblique forms. `validate.py` OK (no cycle). | Correct ordering; the reviewer's fix applied as written. |
| B4 | accepted | Notes §4: a "How the bands are delivered" paragraph: concepts own part of each band; the rest is the frequency stream (tap-to-learn, per-lemma spaced recall), counting toward the receptive lemma estimate, not level-up (D8). `news-and-media-vocab` and `academic-lexicon` now use FrequencyWords bands plus can-do pins and say no cleared written list exists. | The reviewer's second option *(judgement)*; the same answer as pl B13. Adding per-band concepts would add level-up items that are not concepts. |
| B5 | accepted | The §2 evidence convention states the base fields for every vocabulary entry at every level; the five named blocks (`business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab`, `synonym-precision`, `academic-lexicon`) and `news-and-media-vocab` now say "base fields plus …". | Consistent with `notes/README.md` §3. |
| B6 | accepted | Notes §4: (a) the Medium database-right caveat in the server-side bullet, with "band shares only, or treat as bundled"; (b) "the only sizeable, current, subtitle-based list", with why wordfreq is not used; (c) a "Departure from the plan, stated" bullet: §1.3(6), why the Stanza step and filters are the cleaning, FrequencyWords as the **interim** primary until pool captions reach ~2M words, and the bundled case marked as differing from the brief. New notes §5 item 14 (owner decision). | Re-read by the resolver; accurate. |
| B7 | accepted | Notes `everyday-particles` cites the FrequencyWords form ranks (45, 204, 348); the SNK ranks kept only as a labelled reference note. | The SNK list is research-only and must not set ranks. |
| B8 | accepted | Map feed paragraph and notes `everyday-slang-and-loans`: strong-language clips kept out of A1–B1 feeds; from B2 they carry a strength label from the C1 scale. | Both options combined *(judgement)*. |
| B9 | accepted | Notes §1: S3 "covered by policy (§3 aids, faded by B1); no concept id"; G27 marks `high-frequency-spoken-forms` as not counted; G9 marks the `genitive-case` entry "set phrases only, recognition". | Accurate. |
| B10 | accepted | Notes `future-and-perfective`: a pinned, reviewed set of about ten perfective verbs as chunks; mastery scored only on that set; open aspect choice first graded in `verbal-aspect-pairs`. | Prevents grading aspect before it is taught. |
| (resolver) | added | Map status line, evidence-tags paragraph and judgement calls 1, 6 and 7 no longer ask for native reviewers or a dialectologist; they name the documents an AI check would read. | AI-only rule of this session; not raised by either reviewer. |

Counts: 22 findings; 21 accepted, 1 partly (B2), 0 rejected.

---

## Disagreement log

1. **A8 against B1: is `adverbial-participles` recognition-only?** B listed it among concepts whose
   notes say recognition only. A wanted *-úc/-iac* still produced in formal writing at B2 and only
   *-vši* recognition. **Outcome:** partly recognition-only: the productive part is *-úc/-iac* in a
   formal written reply (AI rubric); *-vši* is recognition only and named in
   `literary-and-archaic-forms`. The concept stays counted and productive. Not open.
2. **A3 (add a concept at A1) against the author's A-level load concern (notes §5 item 7) and B's
   placement checks.** Adding `telling-the-time` makes A1 60 concepts. **Outcome:** added at A1;
   clock time is A1 survival content in every CEFR inventory the resolver knows [I]. **Open:**
   settled by the Slovake.eu A1 contents or the Comenius University certificate requirements.
3. **A1 (move the hard/soft rule to A1–A2) and B3 (move stem alternations earlier) both add load to
   A1–A2.** Neither reviewer objected to the other; the resolver kept both and added no new A2
   concept. **Open (minor):** whether A2 (52 concepts) is too heavy stays the author's notes §5 item 7.
4. **B2: per-block rewrite against a convention.** B asked for every "Teach and test" line in a fixed
   shape. **Outcome:** partly: one convention covers all 228 lines; the three can-do sole servers and
   six other named blocks were rewritten with named frames. **Open (minor):** the remaining short
   mastery lines get explicit item specifications when the content items are written.
5. **Author against B6: FrequencyWords as primary.** The author argued size, licence and
   speech-likeness; B showed the departure from the plan and the brief. **Outcome:** interim primary
   with an explicit deviation note. **Open:** owner decision (notes §5 item 14).
6. **Author's open question 9 against A6: does the clitic order differ from Czech?** **Outcome:** A
   is right [I]; closed. Still unverified in a reference grammar.
7. **A2, A5, A7, A9, A11(2): Slovak facts stated [I] by both the reviewer and the resolver.** No
   reference was opened. **Open:** settled by reading Kráľ (softness exceptions), MSJ or a current
   grammar (verb endings, generic numerals), a Slovak dialectology (dialect features) and the KSSJ or
   JÚĽŠ *jazyková poradňa* (*prijať rozhodnutie*).

No finding was rejected.

---

## Verdict

**PASS WITH OPEN ITEMS.**

Every major finding (A1–A3, B1, B3, B4) has been applied, and B2 is resolved in substance (one
evidence convention for all 228 mastery lines, plus rewrites of the can-do sole servers). The map
passes `validate.py`, and the notes have exactly one block per concept id in map order. The verdict
is not PASS because no Slovak reference was opened by anyone in this pass, the placements are AI
judgement only, and owner decisions remain.

**Open items:**
1. **Reference verification:** no one has opened Kráľ, PSP, MSJ, KSSJ or a dialectology. Verify the
   softness exceptions (A2), the verb endings (A5), the dialect features (A7), the generic numerals
   (A9), the clitic order (A6) and *prijať rozhodnutie* (A11) (notes §5 items 9, 10, 15).
2. **Placement verification:** Slovake.eu level contents and the Comenius University certificate were
   not read; check `telling-the-time` (A1), the 23 author-added concepts and the A2 load (notes §5
   items 7, 8).
3. **Owner decisions:** share-alike (bundle a CC BY-SA table or keep ranks server-side; §5 item 1),
   FrequencyWords as interim primary against the brief's order (§5 item 14), the lemma counting rule
   (§5 item 6), OpenSubtitles provenance (§5 item 4).
4. **Per-block mastery specifications** for the remaining short mastery lines, written with the content
   items (B2).
5. **Unread licences and sources:** SNK commercial terms (JÚĽŠ SAV), the Stanza Slovak model weights,
   Leipzig (§5 items 2, 3, 5).
6. **Integrator:** `docs/curriculum/README.md` still lists sk at 204 (58/39/38/28/24/17) and says sk
   has no recognition-only concepts. It should read 228 (60/52/46/29/24/17) and carry the sk
   recognition-only list from the map header, with `productive == false` in the bundle (B1). That file
   is outside this session's files.
7. **Category of typing concepts** across languages (pronunciation here): for
   `docs/languages/STANDARD.md` to settle (§5 item 11).
8. **Migration** to `docs/languages/STANDARD.md` (Reviewer B's note): its "one productive use" field
   per entry is what open item 4 delivers.

Both reviewers and the resolver are AI. No native speaker checked this work.
