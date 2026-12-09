# Jamaican Patwa (jam): review record

**Status:** resolved, session 8 (languages B), 9 December 2026. Files reviewed:
`docs/curriculum/jam.md` (map) and `docs/curriculum/notes/jam.md` (teaching notes), as the
author left them (188 concepts, `validate.py` OK, 188 notes blocks).

**Who reviewed.** Both reviewers were **AI** (Claude), working independently: neither saw the
other's findings. The resolver is also AI. **No Jamaican speaker, Patwa linguist or Rastafari
community member checked any of this work, and none is assumed or promised.** What AI review
could not settle is listed under "Open items" below and in notes §5.

**What the resolver verified today (9 Dec 2026).** The APiCS CLDF export
(https://raw.githubusercontent.com/cldf-datasets/apics/master/cldf/{parameters,codes,values,examples}.csv)
was downloaded again and filtered for language 8; every APiCS feature and example that a finding
rests on was read [V]: features 13, 17, 19, 29, 52, 84, 85, 86, 90, 95, 96, 102, 103, 104, 105,
118, 120, 124 and examples 8-4, 8-5, 8-11, 8-14, 8-17, 8-22 to 8-26, 8-31, 8-35, 8-36, 8-44,
8-46, 8-47, 8-49, 8-53, 8-59, 8-64, 8-65, 8-67, 8-69, 8-78, 8-81, 8-98, 8-119, 8-133 to 8-136,
8-138 to 8-140, 8-144, 8-145, 8-150, 8-154 to 8-158, 8-182, 8-197. The ODC-By 1.0 text
(https://opendatacommons.org/licenses/by/1-0/, §1 "Convey", §4.2, §4.3, §4.4) and the Storybooks
Jamaica page (https://global-asp.github.io/storybooks-jamaica/, one site-level
creativecommons.org/licenses/by/4.0 link) were re-fetched [V]. `MasteryRule` wording was read in
`docs/curriculum-map.md` §8 and open problem 3, and the `productive` flag in
`ios/Okiri/Models/ConceptTaxonomy.swift` [V-doc]. The Storybooks licence split was read in
`docs/content-sources/by-language/african-creole.md` (summary table) [V-doc].

---

## Reviewer A: linguistic accuracy

Checked against APiCS language 8 (Farquharson 2013) through the CLDF export, read the same day.
No CEFR-aligned reference inventory exists for Patwa, so placement was judged against the APiCS
feature set and the can-dos. Reviewer A's verdict: PASS WITH OPEN ITEMS until A1–A3 are fixed.

| # | Severity | Finding | Concepts |
|---|---|---|---|
| A1 | major | Yes/no questions are described as intonation-only, citing F103, but F103 is split 50/50 between "only interrogative intonation" (ex 8-155) and "initial question particle" (ex 8-154, sentence-initial *a* glossed Q). The particle is never mentioned, and the "many *a*s" learners must tell apart is too short. | `questions-jam`, `question-intonation`, `progressive-a`, `focus-a-cleft` |
| A2 | major | The pronoun inventory misses *i/it* "it" (ex 8-140, 8-157) and mesolect object/possessive *ar* (F86 comment); "one form each" contradicts subject-only *ihn*, *dehn* (F17); the source cell credits a mesolect gender claim to F13, which is simply "no gender distinctions" (100%). | `pronouns-jam` |
| A3 | major | The notes have the grader flag English-leaning indefinite *a*, which APiCS attests (ex 8-150, INDF), against map decision 1; and the article/numeral note is vague where F29 says article *wahn* (nasal vowel) vs numeral *wan* (final *n*). | `determiners-di-wan` |
| A4 | minor | The compound interrogatives (F19: *wich-paat*, *wa-taim*, *wich-wie*, ex 8-23 to 8-25) are missing; fronted *a* + question word appears in A1 clips but is analysed only at B1. | `questions-jam`, `focus-a-cleft` |
| A5 | minor | The can/can't contrast is overstated: AP8 writes positive "can" *kyahn* too (ex 8-119), so nasality is not the cue; F120 comment says pitch, and "one (and the same) example", not "a few pairs"; "even rhythm" is asserted though the notes say rhythm type is not established; pitch-accent literature unmentioned. | `modals-waan-kyan`, `nasal-vowels-jam`, `stress-and-rhythm-jam` |
| A6 | minor | Segmental correspondences missing: *tr*/*dr* affrication (*chrii* in the map's own forms), *s* + obstruent + sonorant reduction (F118 comment), deep *v* → *b* [I], *w*-glide after *p* [I]. | `palatal-ky-gy`, `continuum-pronunciation`, `final-consonants-jam`, `vowel-system-jam` |
| A7 | minor | Negation inventory incomplete: the negative determiner *no* + noun in concord (ex 8-26, 8-144); fused *nehn*/*ehn* (ex 8-78, 8-67) missing from recognition; *naa* = NEG.PROG (ex 8-53) should replace the [I] for *nah*. | `negative-concord-jam`, `negation-with-markers`, `anterior-en-wehn` |
| A8 | minor | `complement-se`: *se* is absent after both *se* "say" and *piik* "speak" and required after all other speech verbs (F95 comment); zero after cognition verbs is the mesolect form (F96 comment, ex 8-197). | `complement-se`, `reported-speech-jam` |
| A9 | minor | The counterfactual is under-described: ex 8-67 has *ef* … *neva* in the if-clause and reduced *uda* + anterior *ehn* in the main clause. | `if-clauses`, `conditional-wuda`, `full-marker-system` |
| A10 | minor | Future/volitional *wi* "will" is missing and is homophonous with *wi* "we" [I; not in APiCS examples]. | `future-a-go` |
| A11 | minor | A1 gap: progressive and future are A1 but their negative *nah/naa* waits for A2; declining is a common A1 need. | `negation-no`, `negation-with-markers` |
| A12 | minor | JLU column has *kya kom*; *kya* is a spoken reduction (APiCS *kyar*, ex 8-145, 8-154). Comparative variant *dahn* (ex 8-64) unmentioned. | `serial-verbs-jam`, `comparatives-dan` |
| A13 | minor | Cross-linguistic notes: Romance pronoun possessors precede the noun (only noun possessors follow); Mandarin *-men* is human-only, while *dem* pluralises non-humans, so transfer is partial. | `possessive-pronoun-before-noun`, `plural-dem`, `associative-plural-dem` |
| A14 | minor | Invented multi-word strings near the line: *wa yu tink* (a clause), *mi buk*, *kya come* [I]. | `group-task-language`, `possessive-pronoun-before-noun`, `serial-verbs-jam` |
| A15 | minor | "Same markers" for adjectives hides that progressive + adjective is inchoative or "being X" (F52, ex 8-81), which A1 learners meet in clips. | `zero-copula-adjectives`, `aspect-nuance-jam` |

## Reviewer B: learning design and evidence

Checked completeness against notes README §5 and the can-dos, prerequisite order, mastery
evidence, the invented-text rule, evidence tags, and the frequency source's licence (re-checked
at the source). Reviewer B recomputed the FineWeb-2 counts (857 kept documents, 435,030 tokens:
the author's [V computed] figures reproduce within one document). Reviewer B's verdict: PASS WITH
OPEN ITEMS at best; B1–B5 before content is written.

| # | Severity | Finding | Concepts |
|---|---|---|---|
| B1 | major | §2 misstates the mastery rule as "one productive use plus recognition"; the rule is two different days, recognition and recall, plus one productive use for grammar. Ad-hoc "4 of 5" thresholds; no block says how the feed path proves anything; many phrasing/register blocks rest on scenes that do not exist. | `bare-verb-reading-jam`, `locative-de`, `steering-a-discussion`, `building-consensus`, `informal-go-between`, `facilitating-a-discussion` and others |
| B2 | major | 69 of 188 blocks are under the 3-line minimum (25 have one line); phrasing/register blocks lack Situation, Frame by label and Register boundary; vocabulary blocks give no frequency band. | 69 blocks |
| B3 | major | The notes call 12 concepts recognition-only in practice, but their map descriptions lack the "Recognition only." flag the `productive` flag and planner read, so the planner would ask for recall/production. | `strong-language-awareness`, `kiss-teeth-and-interjections`, `labrish-and-tracing`, `h-variation`, `patwa-and-english`, `word-origins-jam`, `regional-variety-recognition`, `regional-accents`, `fast-speech-reductions`, `sung-and-chanted-patwa`, `academic-lexicon`, `rare-and-literary-lexicon` |
| B4 | major | Licence quotes are accurate, but ODC-By §4.2(a) ("Do so only under the terms of this License"), §4.2(b) (licence URI in the database and documentation) and §4.4 (no sublicensing) are omitted, which rules out the "ship it under CC BY-SA 4.0" option. | §4 |
| B5 | major | Storybooks Jamaica is called CC BY 4.0 "attribution only", though the cited doc says 29/40 CC BY and 11 BY-NC to be filtered out; the page does carry a site-level CC BY 4.0 link. | §4 |
| B6 | major | AI-only rule broken: Rastafari content "checked with community members", "audio from a native-rated voice", and map judgement calls 1, 7, 12, 13 and the greetings source cell depend on Jamaican reviewers. | `rastafari-iyaric`, `greetings-politeness` |
| B7 | major | `deep-patwa-production` is judged "for consistency (no lect mixing)", which contradicts map decision 3 and is ungradable by AI; it is the only concept serving `cando.c2.grammar`. | `deep-patwa-production`, `continuum-shifting` |
| B8 | minor | [V] used for APiCS items outside the declared read list; F103's 50% misread as "half the cases"; `tag-questions-jam` cites "WO [V-doc map]" (circular); Wikipedia kept "[V, read today]" though not re-read 9 Dec. | several |
| B9 | minor | Nine prerequisite edges the notes name are missing in the map. | `tag-questions-jam`, `indefinite-pronouns-jam`, `introducing-yourself`, `fi-purpose`, `checking-understanding`, `cause-and-consequence`, `polite-disagreement`, `labrish-and-tracing`, `everyday-transactions` |
| B10 | minor | Focus *a* fronts question words in A1 clips but `focus-a-cleft` is B1; `questions-jam` gives no chunking instruction. | `questions-jam`, `focus-a-cleft`, `progressive-a` |
| B11 | minor | `historical-dialect-texts-recognition` is C1, but Jekyll is served at all levels and McKay for B2 recitation. | `historical-dialect-texts-recognition` |
| B12 | minor | Invented strings: *wa yu tink*; borderline *no true*, *hope se*. | `group-task-language`, `tag-questions-jam`, `hopes-plans-ambitions` |
| B13 | minor | G18 omits `everyday-connectors`; G28 spoken ellipsis/reference has no concrete item; `cando.a2.reading` served only by `informal-messages`; some can-dos served once. | `everyday-connectors`, `written-cohesion`, `topic-and-dislocation`, `informal-messages` |
| B14 | minor | Index row (README) and `docs/languages/jam.md` still say 182; table vs implementation descriptions differ for two ids; token totals differ without explanation; FineWeb-2 promoted from "comparison only" without an owner decision. | `indefinite-pronouns-jam`, `tag-questions-jam` |

---

## Resolution table

| Finding | Decision | What changed | Why |
|---|---|---|---|
| A1 | accepted | `questions-jam` and `question-intonation` re-described (rise **or** sentence-initial *a*, F103, ex 8-154/8-155); map "Shared ids" sentence corrected; notes G10 row, §3 intonation, and the full list of *a*s in `progressive-a` (copula, progressive/habitual, focus, "to/at", question *a*, indefinite *a*). | Verified: F103 = 50% intonation only + 50% initial question particle; ex 8-154 first word glossed Q [V]. Ex 8-154's translation ("Are you the one who…") also fits a focus reading, so the notes say it overlaps with focus *a* (open item 7). |
| A2 | accepted | `pronouns-jam` re-described: *mi, yu, im, shi, i/it, wi, unu, dem*, mostly one form, exceptions subject-only *ihn*/*dehn* and mesolect *ar*; source cell now credits F13 as "no gender distinctions, 100%" and *shi* to ex 8-17. | Verified: ex 8-140 *i* 3SG, F86 comment *ar* 3SG.OBJ.FEM, F17 comment "only used in subject position", F13 100% no gender [V]. |
| A3 | accepted | `determiners-di-wan` re-described (article *wahn*, numeral *wan*, English-leaning *a* accepted); the notes' "flagged, not accepted" judgement removed. | Verified: ex 8-150 *a* INDF, ex 8-46 *wahn* INDF, F29 comment [V]. Rejecting an attested mesolect form contradicted map decision 1. |
| A4 | accepted | Compound question words added to `questions-jam` (forms and notes); *a* + question word taught as an A1 recognition chunk, analysed in `focus-a-cleft`; A1 placement note updated. | Verified: F19 "three compound expressions" 100%, ex 8-23 to 8-25, ex 8-14 [V]. Same fix as B10. |
| A5 | accepted | `modals-waan-kyan`, `nasal-vowels-jam`, `stress-and-rhythm-jam` re-described: cue is pitch and length, nasality not reliable, one well-known pair; rhythm type [I]; pitch-accent literature named [I] in map pronunciation notes and notes §3; card cue changed to "listen for length and pitch". | Verified: ex 8-119 *kyahn* = "can"; F120 comment ("depending on the tone", "only one (and the same) example", value chosen "tentatively") [V]. The reviewer's "high, long on can't" is not in the comment, so the notes keep the pitch shape [I]. |
| A6 | partly | *tr*/*dr* affrication added to `palatal-ky-gy`; *s*-cluster reduction and *v*~*b* added to `continuum-pronunciation`; `final-consonants-jam` points to it; notes §3 gained an affrication/cluster line. The *p*-glide is noted [I] (verify) only. No new concept. | *chrii* "tree" (ex 8-140) and F118 comment verified [V]; *jr*, *v*→*b* and the *p*-glide are [I] and stay "verify" (open item 6). A new id was not needed: re-describing is allowed and cheaper than a count change. |
| A7 | accepted | `negative-concord-jam` adds the determiner *no* + noun; `anterior-en-wehn` adds *nehn*/*ehn* (recognition only); `negation-with-markers` cites *naa* NEG.PROG (ex 8-53) and *neva* NEG.PST (ex 8-197) in place of [I]. | Verified: ex 8-26, 8-144, 8-53, 8-67, 8-78, 8-153 [V]. |
| A8 | accepted | `complement-se` re-described: required after speech verbs except *se* and *piik*; optional after know/think with zero as the usual mesolect choice. | Verified: F95 and F96 comments, ex 8-145, 8-197 [V]. |
| A9 | accepted | `conditional-wuda` adds *uda*; `if-clauses` re-described with the counterfactual pattern from ex 8-67; `full-marker-system` notes cite it; mesolect *did* in the if-clause kept as [I] (verify). | Verified: ex 8-67 *ef* … *neva* … *uda ehn de* [V]. |
| A10 | accepted | `future-a-go` notes add *wi* "will" as accepted and recognised, tagged [I] (verify), with the *wi* "we"/"will" position trap. No map change. | Reviewer's own evidence is [I]; adding it as a verify-before-content note is the proportionate fix (open item 6). |
| A11 | accepted | `negation-no` re-described: *nah* (no + progressive *a*) met as an A1 recognition chunk, analysed at A2; A1 placement note updated. | Verified ex 8-53 [V]; no re-level needed. |
| A12 | accepted | `serial-verbs-jam` forms: *carry* + *come* (labels) / *kyar, kyari* + *kom*; *kya* kept only as a spoken everyday spelling in the notes. `comparatives-dan` adds *dahn*. | Verified ex 8-145, 8-154 *kyar*, ex 8-64 *dahn* [V]; *kyari* as JLU citation stays [I]. |
| A13 | accepted (evidence corrected) | Romance note limited to noun possessors; Mandarin notes rewritten as partial transfer in `plural-dem` and `associative-plural-dem`. | The reviewer's evidence ex 8-31 *pikni-dem* is human, so it does not show non-human *dem*; the resolver cites ex 8-35 *pus-dem* (cats) and ex 8-156 *lai dem* (lies) instead [V]. The Romance and Mandarin facts are [I]. |
| A14 | accepted | *wa yu tink* → a label (question word *wa* + *yu* + a verb of thinking); *mi buk* → "pronoun + noun (ex 8-65)"; *kya come* → morpheme labels. | Multi-word invented strings breach `can-do.md` §3. Same fix as B12. *wah gwaan* kept as a lexicalised greeting formula (citation form). |
| A15 | accepted | `zero-copula-adjectives` re-described (progressive + adjective = "getting X" / "being X"); notes cite F52 and ex 8-81. | Verified F52 comment and ex 8-81 "He is becoming tired" [V]. |
| B1 | partly | §2 preamble now states the rule exactly (two days; recognition and recall; one productive use for grammar; recognition-only concepts excepted), defines R/C/P, says scene-based items are lesson-path typed/Say-it items until scenes exist, and says the feed can supply recognition only today. The three "4 of 5" thresholds were removed. The 116 blocks rewritten in this pass name R/C/P explicitly. | The rule and the feed gap are as stated in `curriculum-map.md` §8 and open problem 3 [V-doc]. Writing an R/C/P/feed line into all 188 blocks would repeat the preamble 188 times; the remaining 72 blocks follow the preamble default. The feed path still cannot prove mastery: an app-engineering gap, open item 1. |
| B2 | accepted | All 69 thin blocks expanded to 3–5 lines (Situation, Frame by label, Register boundary, Teach and test with R/C/P for phrasing and register; Scope, Band, Entry data, Teach and test for vocabulary). Every vocabulary block now carries a **Band** line keyed to §4; §4 gained a "themed sets against the bands" check (≈730 / 310 / 270 / 400 items at A1–B2, inside each band). | README §3 requires 3–8 lines and these fields. Verified by script: every block now has 3–8 bullet lines. |
| B3 | partly | "Recognition only." added to 10 map descriptions (table and implementation list): `h-variation`, `word-origins-jam`, `regional-variety-recognition`, `fast-speech-reductions`, `academic-lexicon`, `sung-and-chanted-patwa`, `labrish-and-tracing`, `strong-language-awareness`, `rare-and-literary-lexicon`, `regional-accents`. Map decision 1 lists them; notes blocks say so. **Not flagged:** `kiss-teeth-and-interjections` and `patwa-and-english`, which now have recall items. | For the 10, the notes already ruled out production; the map flag is what the planner reads. `kiss-teeth-and-interjections` covers the interjections, which learners can recall and use (only the click is never drilled); `patwa-and-english` has a meaningful recall item (choose the language for a named setting), and non-grammar concepts need no production under the rule. None of the 10 is grammar, so the FE-21 list is unchanged. |
| B4 | accepted | Notes §4 share-alike text now quotes §4.2(a)–(d) and §4.4, says the licence URI goes in the file header and the credits, removes the "ship under CC BY-SA 4.0" option (build without jam.wikipedia hosts is the only bundled route), adds the Derivative-Database-vs-Produced-Work question for the lawyer list, and quotes the "Convey" definition that keeps server-only case A clear. | Re-read at the source today [V]: §4.2(a) "Do so only under the terms of this License"; §4.4 "You may not sublicense the Database"; "Conveying does not include interaction with a user through a computer network". |
| B5 | accepted | Storybooks Jamaica: "29/40 CC BY (20 BY 3.0, 9 BY 4.0); 11 BY-NC excluded from any reading list, shipped content or ranked table"; A1 reading list only after a per-story licence filter; "licence text not found" corrected to "site-level CC BY 4.0 link; per-story licences not verified"; §6 updated. | `african-creole.md` summary table [V-doc]; page re-fetched, one CC BY 4.0 link [V]. |
| B6 | accepted | Notes: Rastafari items = attested published forms, two AI reviewers, open item; card audio = "TTS or a licensed recording; no native rating is assumed". Map: judgement calls 1, 6, 7, 8, 12, 13, the greetings and Rastafari source cells and the header tag "[I] (needs native verification)" reworded to AI-only procedures plus open items. Notes §5 item 12 added. | The push is AI-only by rule; promising a reviewer who does not exist hides an open item. |
| B7 | accepted | `deep-patwa-production` proof is now recognition of deep markers, recall of their mesolect equivalents, and controlled production of labelled markers in a storytelling frame, checked against attested APiCS forms (form and slot only); "no lect mixing" dropped; map C2 placement note updated. A second concept for `cando.c2.grammar` was **not** added (open item 8). | Decision 3 makes lect mixing native behaviour. The optional second concept would need a new C2 grammar id or a can-do re-assignment the owner should decide. |
| B8 | accepted | Notes header now lists every APiCS feature and example the resolver read today, so the [V] tags rest on a declared reading; F103 rephrased ("a 50% share alongside the initial-particle strategy"); map `tag-questions-jam` source "WO [V 8 Dec]"; every W/WO citation in the map re-tagged "[V 8 Dec]" with the 9 Dec HTTP 429 noted. | The resolver re-read all the listed items today [V], so [V] is now honest; Wikipedia was last read 8 Dec. |
| B9 | accepted | All nine prerequisites added in both the tables and the implementation list. | All are at the same or a lower level; `validate.py` OK (no cycles, none above its dependent). |
| B10 | accepted | Merged with A4: A1 chunk instruction in `questions-jam`; the *a* discrimination sequence in `progressive-a` now includes the question-word *a*. | Same evidence as A4. |
| B11 | partly | Kept at C1. Map placement note and notes block now say Rhymes & tales items below C1 always show a modern everyday and JLU line and never prove this concept. | Reading old print fluently is a C1 skill; earlier items do not need it because the modern line carries the meaning. The reviewer offered this option. |
| B12 | accepted | *wa yu tink* (with A14), the tag *no true* → "tag built on *no* + *true*" (map and notes), *hope se* → "*hope* + complementiser *se*". | Invented-text rule. |
| B13 | partly | G18 row adds `everyday-connectors`; `topic-and-dislocation` notes add a spoken G28 reference-tracking item and the G28 row says so; `written-cohesion` has a reference item; `cando.a2.reading` added to `shopping-money-vocab` and `relaying-the-main-point`. No G28 concept added. | A concrete item in an existing B2 grammar concept covers spoken reference without a count change. Single-concept can-dos (`cando.b2.phonology`, `cando.c2.grammar`) are logged as open item 8. |
| B14 | partly | Table descriptions of `indefinite-pronouns-jam` and `tag-questions-jam` now match the implementation list (all 188 checked by script); §4 explains the 707,883 vs 709,405 difference (different tokenisation); notes §5 item 11 asks the owner to confirm the FineWeb-2 promotion. **Not changed:** the README index row and `docs/languages/jam.md`. | Those two files are outside this session's file set (hard rule: only the jam map, notes and review). Open item 2. |

---

## Disagreement log

Where the reviewers conflict with each other, or the resolver rejected or narrowed a finding.

1. **Severity of the AI-only and mastery issues (A vs B).** A passed the learning design
   implicitly (overall "linguistically sound", majors only in A1–A3). B rated B1–B7 major. They
   reviewed different layers, so this is not a contradiction. **Outcome:** B's majors were all
   acted on; B1's remaining part is the app's feed gap, which no document change can close.
2. **A13 evidence.** A cited ex 8-31 (*pikni-dem*) as proof that *dem* pluralises inanimates;
   *pikni* is "child". **Outcome:** finding accepted, evidence replaced with ex 8-35 and 8-156.
3. **A5 detail.** A wanted the cue described as "high, long on can't, per Cassidy"; the F120
   comment names pitch/tone but no pitch shape or length. **Outcome:** pitch [V] plus length
   (JLU spelling) stated; the pitch shape is left [I]. Open: Cassidy (1961: 29–32) or Devonish
   would settle it.
4. **A1 analysis.** A treats sentence-initial *a* as a question particle (as APiCS glosses it);
   ex 8-154's translation ("Are you the one who…") suggests focus *a*. **Outcome:** taught as a
   recognition chunk either way; analysis open (notes §5 item 14). Would settle: Farquharson's
   discussion of F103 or Durrleman-Tame (2008) on *a*.
5. **B3, two concepts not flagged.** B listed `kiss-teeth-and-interjections` and
   `patwa-and-english` as recognition-only in practice. **Resolver:** kept productive, with recall
   items, because interjections are usable and recall of the setting-to-language choice is real
   evidence; only the click is excluded. B's position (flag them) is defensible. **Outcome:**
   kept productive; owner can flip either with one description edit (open item 4).
6. **B1, per-block lines.** B asked every block to name R, C, P and the feed equivalent.
   **Resolver:** preamble default plus explicit R/C/P in the 116 rewritten blocks. B's position
   would add a repeated line to 72 more blocks. **Outcome:** partly; open only if the owner
   wants every block self-contained.
7. **B11 placement.** B offered re-levelling to B2 or a note; A did not raise it. **Outcome:**
   note chosen, concept stays C1.
8. **A6 and A10 forms with [I] evidence.** A proposed *p*-glide, deep *v* → *b*, *dr* → *jr* and
   *wi* "will" from knowledge only. **Outcome:** added as [I] (verify) notes, not as taught
   content; open until a published source (DJE, Cassidy 1961, Patrick 1999) is read.
9. **Index files (B14 and the author's own open question).** Both say the README row and
   `docs/languages/jam.md` must change to 188. **Outcome:** not changed by the resolver (outside
   the session's file set); open for the index owner.

No finding was rejected outright.

---

## Verdict: PASS WITH OPEN ITEMS

All three of Reviewer A's majors (A1–A3) and Reviewer B's majors B2 and B4–B7 are fixed in the
map and notes. B1 and B3 are partly accepted, and what remains of them is listed below. The map
validates: `python3 docs/curriculum/validate.py docs/curriculum/jam.md` → OK, 188 concepts (A1 48,
A2 36, B1 38, B2 26, C1 24, C2 16). The notes have exactly one block per id, in map order, at the
map's level and category, each 3–8 lines (script-checked). No invented Patwa sentences remain.
Both reviewers and the resolver are AI; no native speaker checked this work.

**Open items**
1. **(major, app-level, from B1)** The feed path cannot complete mastery of any jam concept today:
   it supplies recognition only, until concept-tagged recall checks, Say-it lines and scenes are
   built (`curriculum-map.md` open problem 3). Scene-based items are lesson-path typed/Say-it items
   until then.
2. `docs/curriculum/README.md` (jam row 48/33/36/26/23/16 = 182) and `docs/languages/jam.md`
   ("182 concepts") must be updated to 188 (48/36/38/26/24/16) by the index owner.
3. Owner decisions: `strong-language-awareness` at C1 vs an earlier awareness card; the JLU
   reading-aid fading schedule; FineWeb-2 promoted from "comparison only" to interim primary for
   the A1–A2 head.
4. Owner to confirm the 10 recognition-only flags added in this pass, and whether
   `kiss-teeth-and-interjections` and `patwa-and-english` should also be flagged.
5. Licence: whether a shipped rank table is a Derivative Database or a Produced Work under ODC-By
   (lawyer list, `vocabulary-frequency-plan.md` §1.5); per-story Storybooks licences to be checked
   before any reading list.
6. Unverified [I] forms and senses: *wi* "will", *p*-glide, *dr* → *jr*, deep *v* → *b*, the
   can/can't pitch shape, food/tea/town/foot/bad, *an dem*, softening *nuh*, the tag on
   *no* + *true*, *wan aneda* with *dem* in the mesolect, mesolect *did* in counterfactual
   if-clauses, obeah's legal status, nine-night.
7. Sentence-initial *a* (ex 8-154): question particle or focus *a*.
8. Single-concept can-dos: `cando.b2.phonology` (only `fast-speech-reductions`, now
   recognition-only) and `cando.c2.grammar` (only `deep-patwa-production`).
9. No native, community or teacher review exists: Rastafari items, greeting norms, the grader's
   English-leniency test set and the pronunciation target set stay AI-checked only.
