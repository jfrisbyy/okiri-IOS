# Cebuano / Bisaya (ceb): reviews, resolution and verdict

**Date:** 9 December 2026 (session 8, languages B). **Files reviewed:**
`docs/curriculum/ceb.md` (the map) and `docs/curriculum/notes/ceb.md` (the teaching notes), as
the author left them: 208 concepts, 208 notes blocks, `validate.py` OK. Format:
`docs/curriculum/notes/README.md` §4.

**AI only.** Both reviewers and the resolver are AI. **No native speaker checked any of this
work, and none is promised.** Claims about Cebuano that nobody opened at a source today stay
[I]; the open items in §5 say which ones matter.

Each reviewer worked without seeing the other's findings. Reviewer A checked linguistic
accuracy. Reviewer B checked learning design, evidence and the frequency-source licence. The
resolver checked each finding on its merits and opened two sources today:
- Wikipedia, "Cebuano grammar" (https://en.wikipedia.org/wiki/Cebuano_grammar) [V, secondary]:
  the demonstrative table (*kirí*, *dirí*, *ngarí*; *kiní*, *dinhi*, *nganhi*; *kanâ*,
  *dinhà*; *kadtó*, *didto*, *ngadto*); the imperatives (patient *-a*, circumstantial *-i*,
  instrumental *i-*, active bare stem "or optionally" *pag-*, with plural *pang-* marked as not
  grammatical); the verb forms after *walâ* (actor *mo-*/*mag-*, patient *-a* and also *gi-*,
  circumstantial *-i*, instrumental *i-*); the reciprocal *nag-* … *-in-* … *-ay*, "not in
  common use anymore"; *imnon*/*imna* as morphologically altered forms; *na* and *pa* "cannot
  be used in the same sentence". The page says nothing on the order of *na*/*pa* against the
  short pronouns.
- ODC-By 1.0 (https://opendatacommons.org/licenses/by/1-0/) [V]: §4.3 and the definition of
  "Publicly".

The resolver also re-ran `validate.py` and re-checked by script that the notes blocks match the
map's ids, levels and categories in order.

**Result after resolution:** the map has **210** concepts (two added:
`duration-and-until-ceb`, A2 grammar; `voice-and-focus-for-style-ceb`, C2 grammar), A1 54,
A2 48, B1 41, B2 28, C1 22, C2 17. The notes have 210 blocks, one per id, in map order.
`python3 docs/curriculum/validate.py docs/curriculum/ceb.md` reports OK. No id was renamed,
deleted or re-levelled.

---

## 1. Reviewer A: linguistic accuracy

Reference inventory as the reviewer recalled it [I]: Wolff 1966–72 (BC66, W72), Bunye & Yap
1971, the usual course order. Opened today: Wikipedia "Cebuano grammar" [V, secondary].

| # | Severity | Finding (summary) | Concept ids |
|---|---|---|---|
| A1 | major | Enclitic order stated the Tagalog way round: in Cebuano *na*/*pa* normally precede the short pronouns, with *man*, *ba* after; "particle before pronoun" listed as an error would mark natural Cebuano wrong. | `enclitic-order-ceb` |
| A2 | major | The verb form after *wala* is left open and under-described ("loses its completed prefix"); references give *mo-*/*mag-* (actor), *-a* (object), *-i* (locative). | `negation-dili-wala-ayaw`, `non-actor-imperatives` |
| A3 | major | Notes give wrong command forms: *-a* belongs to *-on* verbs only; conveyance keeps *i-*; locative takes *-i*. | `non-actor-imperatives` |
| A4 | major | The *pag-* imperative (command form of *mag-* verbs) is missing, and its three uses of *pag-* are not distinguished. | `imperatives-ceb`, `pag-nominalisation-ceb`, `time-clauses-pag-inig` |
| A5 | major | Reciprocal described as plain *mag-*/*nag-*; Cebuano marks it with *-ay*/*-anay* (and *-in-* … *-ay*). | `reciprocal-mag-ceb` |
| A6 | major | Instrumental mis-described as *ipang-*; the instrument topic is plain *i-* (same affix as conveyance and benefactive), so a common use is wrongly recognition-only. | `instrumental-ipang-ceb`, `conveyance-voice-i`, `benefactive-voice-ceb` |
| A7 | major | Syncope example *kaon* → *kan-on* is wrong (*kan-on* = cooked rice; the map itself prints *kaonon*). | `affix-sound-changes-ceb` |
| A8 | major | Demonstratives given as three-way; *kiri* and the very frequent *diri* are missing, as are *ania*/*anaa*/*atua*. | `demonstratives-ceb`, `existential-naa-wala` |
| A9 | minor | Points deferred to a native speaker, teacher or bilingual reviewer that do not exist; some are settled by references (ganahan/kabalo nominative, gusto genitive). | `pseudo-verbs-ganahan`, `oblique-pronouns-kanako`, `food-drink-vocab`, `enclitic-order-ceb` |
| A10 | minor | Full target-language sentences (KWF-quoted) and clause chunks remain in the Example column, against `can-do.md` §3. | `og-indefinite-marker`, `question-words-ceb`, `kon-if-when`, `time-clauses-pag-inig` |
| A11 | minor | *unsaon* (how, not yet done) missing beside *giunsa*; *man* in wh-questions only taught at B1. | `question-words-ceb` |
| A12 | minor | "Length: not phonemic" ignores W72's length notation; lexicon import would misread it. | §3 of the notes |
| A13 | minor | *kaysa sa* is not a Tagalog doubling error; it is common in Cebuano. | `comparatives-mas-ceb` |

## 2. Reviewer B: learning design and evidence

Re-checked at source today by the reviewer: the FineWeb-2 card and API metadata, ODC-By 1.0,
Common Crawl terms, FLEURS, UD Cebuano-GJA, kaikki.org, FrequencyWords (404), the Omnilingual
card, and the KWF 2022 PDF. The corpus counts reproduced (2,017 docs, 1,135,183 tokens;
filtered 1,083 docs vs the notes' 1,082). Licence verdict: correct, with one gap (B10).

| # | Severity | Finding (summary) | Concept ids |
|---|---|---|---|
| B1 | major | Teach-and-test lines rarely state mastery; 104 of 208 are under 45 characters with no item type or threshold. | e.g. `counterfactuals-ceb`, `rare-and-literary-lexicon`, `register-switching` |
| B2 | major | No block says how a concept is proved on the feed path (D6). | all |
| B3 | major | A1 blocks test forms whose concepts are not prerequisites (wala + verb; want/have + og; identity frames with *si*; polite request before imperatives); the app gates on listed prerequisites only. | `negation-dili-wala-ayaw`, `og-indefinite-marker`, `introducing-yourself`, `respect-without-po` |
| B4 | major | `cando.c2.grammar` is served only by two recognition-only concepts that still need the FE-21 exemption. | `regional-cebuano-recognition`, `archaic-literary-forms-ceb` |
| B5 | major | Content depends on native or bilingual review that does not exist (notes lines; map judgement calls 1, 3, 4, 13); call 3 is a gate that can never be met. | `enclitic-order-ceb`, `pseudo-verbs-ganahan`, `food-drink-vocab`, `tagalog-cebuano-false-friends` |
| B6 | minor | G16 lacks duration and *hangtod*; pro-drop placed only at B2. | `numbers-time`, `past-time-reference-ceb`, `nominative-pronouns-ceb` |
| B7 | minor | R4 only at C1 though strong language appears in A2–B1 feed media; the B1 false-friends list already holds a sexual-meaning item. | `strong-language-awareness`, `tagalog-cebuano-false-friends` |
| B8 | minor | `informal-messages` is gated on a pronunciation concept whose mastery is undefined. | `informal-messages`, `colloquial-contractions-ceb` |
| B9 | minor | Invented [I] multi-word chunks remain (*inig abot nimo*, *balay sa akong amigo*); the KWF-quoted phrases are attested and may stay. | `sa-marker-ceb`, `time-clauses-pag-inig`, `numeral-ka-counting`, `linker-nga` |
| B10 | minor | ODC-By §4.3 notice underplayed (only "if a table ships"); §4.1 calls FineWeb-2 "Primary source" while the owner decision is open. | notes §4 |
| B11 | minor | `docs/curriculum/README.md` still shows ceb at 200; the notes are still in the interim format superseded by `docs/languages/STANDARD.md`. | — |

---

## 3. Resolution table

| Finding | Decision | What changed | Why |
|---|---|---|---|
| A1 | accepted | Map row and implementation description of `enclitic-order-ceb` now: *na*/*pa*, then the short pronoun, then *man*, *ba*, *lang*, *gyud* (order of the last varies). Notes: "particle before pronoun" error removed; Tagalog-order transfer added; *na*/*pa* never co-occur [V, secondary]; tile items accept both orders of *lang*/*gyud*; order tagged [I] and must be attested before drills. | The KWF frame the map prints shows pronoun + *man*; common chunks such as *na* + *ta*, *pa* + *ko* fit A's order [I]. Wikipedia is silent on the order, so it stays [I] behind the attestation rule. |
| A2 | accepted | `negation-dili-wala-ayaw` re-described (map, implementation list, notes): after *wala*, actor *mo-*/*mag-*; object *-a*, locative *-i*, conveyance *i-*; *gi-* also attested. Prerequisite `actor-voice-mo-ni-nag` added (B3). A1 tests only the actor-voice half; the non-actor half is taught with `non-actor-imperatives` at A2 (no upward prerequisite, which the validator forbids). Judgement call 2 closed for the *wala* form; A1 placement text and en contrast note fixed. | Verified at Wikipedia today, which also lists *Walâ nakò giinóm* beside *Walâ nakò imna*, so the resolver adds *gi-* as attested rather than wrong. |
| A3 | accepted | `non-actor-imperatives` Form: *-a* for *-on* verbs, *-i* for *-an* verbs, *i-* kept for conveyance; Teach and test sorts roots by voice class first. Map description made explicit. | Verified at Wikipedia (Imna / Kuhai / Iabli). |
| A4 | accepted (one sub-point rejected) | *pag-* + root added to `imperatives-ceb` (map, implementation list, notes); the three uses of *pag-* cross-referenced in `imperatives-ceb`, `pag-nominalisation-ceb` and `time-clauses-pag-inig`. The optional *pang-* plural command was not added. | Wikipedia gives *pag-* as the optional active imperative; it marks the plural *Pangaon (kamo)* example as not grammatical, so the optional suggestion is rejected. |
| A5 | accepted | `reciprocal-mag-ceb` re-described: *mag-*/*nag-* + *-ay*/*-anay*, the older *-in-* … *-ay* pattern (partly lexicalised, *tinabangay*), *magka-*; "plain *mag-* is not reciprocal"; new error line and contrast test. | Wikipedia attests *nag-* … *-in-* … *-ay* and says it is no longer in common use; *-ay*/*-anay* stays [I]. |
| A6 | partly | `instrumental-ipang-ceb` re-described (id kept): instrument topic with plain *i-*/*gi-* (productive, practised under `conveyance-voice-i`), *ipang-*/*gipang-* for *mang-*/*pang-* roots, *ika-* for cause. Shared note "one affix, three topic roles" added to the three *i-* concepts; `benefactive-voice-ceb` gains the *-an*/*-i* benefactive [I]. B2 placement text rewritten. **Recognition-only status kept** for this concept, and it stays on the FE-21 list. | The description error is real (Wikipedia: instrumental imperative *Iabli … ang yawi*). But the productive instrument use is now owned by `conveyance-voice-i`; what remains in this concept (role recognition, *ipang-*, *ika-*) is fairly recognition-only. See disagreement log D2. |
| A7 | accepted | Example replaced in the map row, the "Counting" paragraph and the notes: *inom* → *imnon*, *imna* [V, secondary]; *dala* → *dad-on*, *sulod* → *sudlan* [I]; *kan-on* recorded as a separate noun lemma for the analyser. | Verified *imnon*/*imna* at Wikipedia; the contradiction with the map's own *kaonon* was real. |
| A8 | accepted | `demonstratives-ceb` re-described: three degrees taught, *kiri* recognised; *diri* and *dinhi*; *dinha*, *didto*; motion *ngari*, *nganhi*, *ngadto*; presentatives *ania*, *anaa*, *atua* [I]; grader accepts *diri* and *dinhi* alike. | Table verified at Wikipedia. The presentatives were put in this concept, not in `existential-naa-wala`, to keep the A1 existential test small *(judgement)*. |
| A9 | accepted | All native/teacher/bilingual deferrals reworded in both files (no such wording remains; checked by grep). `pseudo-verbs-ganahan`: *ganahan*, *kabalo* nominative, *gusto* genitive, *kinahanglan* both, tagged [I] and open until attested; map description updated. | Same issue as B5; the case split is standard in references as both A and the resolver recall them [I]. |
| A10 | accepted | The KWF-printed sentences and phrases (`og-indefinite-marker`, `question-words-ceb`, `kon-if-when`, `ug-og-kon-kun-spelling`, `ang-nominative-ceb`) are now labels that keep the KWF citation, e.g. "*ganahan* + *og* + noun (frame printed in KWF 2022 §14.1) [V]". | `can-do.md` §3 forbids example sentences, not only invented ones. See disagreement log D1. |
| A11 | accepted | `question-words-ceb`: *unsaon* vs *giunsa* added; *man* as an A1 chunk element in wh-questions (fuller meanings stay at B1). | [I], consistent with the KWF frame and with `invitations-and-arrangements`. |
| A12 | accepted | Notes §3 length line rewritten: stress (KWF) vs penultimate length (W72) as notational variants; convert W72 length marks on import. | [I]; a real import risk. |
| A13 | accepted | Error line rewritten: *kaysa*, *kay sa*, *kaysa sa* all accepted. | [I]; no reason to penalise a form common in Cebuano writing. |
| B1 | accepted | Every one of the 210 Teach-and-test lines now ends with a mastery criterion (14 already had one). Criteria follow the MasteryRule (`curriculum-map.md` §8: two different days, recognition and recall, one productive use for grammar), with counts per category: grammar 8 of 10 + one productive use; vocabulary 80% recognised / 60% recalled; phrasing 8 of 10 + 4 of 5 + one task; register 8 of 10 + one scene; recognition-only 8 of 10 on real clips; pronunciation practice only (D8). | The rule existed but was not stated per block. The criteria are category templates; per-concept tuning is left to authoring (open item 10). |
| B2 | accepted | Every block has a "Feed proof:" clause naming the feed items (micro lesson, recall quick checks, Say-it lines, scene prompt; tap-to-learn for recognition-only). Nine long written or source-based concepts are marked "lesson path only" so the level-up rule can exempt them; mediation concepts get a scene-based proof until the mediation format (step 0g) exists. | D6 requires both paths; the checklist in `curriculum-map.md` §8 names the item types. |
| B3 | accepted | Prerequisites added: `negation-dili-wala-ayaw` and `og-indefinite-marker` += `actor-voice-mo-ni-nag`; `introducing-yourself` += `nominative-pronouns-ceb`, `personal-markers-si-ni-kang`. For `respect-without-po` the reviewer's alternative was taken: mastery is now a greeting/title choice; the polite request is proved in `polite-requests` (A2). Validator: no cycles. | Verified the graph from the implementation list. Making `imperatives-ceb` a prerequisite would delay the first thing Tagalog knowers need *(judgement)*. |
| B4 | accepted | New productive concept `voice-and-focus-for-style-ceb` (C2 grammar; prerequisites `formal-syntax-control-ceb`, `nominalised-predicates-ceb`, `agentless-object-voice-ceb`; can-dos `cando.c2.grammar`, `cando.c2.writing`), with a notes block; bullets, both summary tables, the implementation heading and the "Proving content" note updated. | Gives C2 grammar a productive proof independent of FE-21. Its rewrite task is lesson-path heavy; that is stated in its block. |
| B5 | accepted | Map judgement calls 1, 3, 4, 6, 9, 13 and the evidence-tag paragraph reworded; call 3 is now an attestation rule (a cited reference or Okiri captions); notes lines reworded; §5 items 6 and 8 updated. | AI-only rule. |
| B6 | accepted | New A2 grammar concept `duration-and-until-ceb` (*sulod sa*, *hangtod*, *sukad*, *gikan … hangtod*, *dugay*, *kadiyot*, [I]); zero-topic recognition note added to `nominative-pronouns-ceb` at A1; §1 G3 and G16 rows updated. | A separate concept is clearer than overloading a shared id. |
| B7 | partly | No new concept. A content rule ("recognise, do not use" from A2; content note on tap; never drilled or used as a joke) added as map "Proving content" item 6, cited in `informal-messages` and `tagalog-cebuano-false-friends`; §1 R4 row updated. | The reviewer offered a clause as an alternative to a new concept; a policy rule covers it without a concept that has nothing to teach productively. See D5. |
| B8 | accepted | `informal-messages` += `basic-particles-ceb`; `colloquial-contractions-ceb` gets a recognition mastery rule (full/short matching on real clips, 8 of 10 on two days). | As proposed. |
| B9 | partly | All remaining [I] multi-word chunks in the Example column became pattern labels (*balay sa akong amigo*, *inig abot nimo*, *duha ka tawo*, *gamay nga balay*, *akong mama*, *si/kang Ana*, *mas barato*, *nindot kaayo*, *para kanimo*, *para nimo*, *gikaon nako*, *nakita nako*, *akong kaugalingon*, *walay bisan kinsa*, *alas tres*, *Salamat.*). The reviewer's "KWF phrases may stay" was not followed (A10 taken instead). | See D1. |
| B10 | accepted | Notes §4.6: the §4.3 notice goes in About → Credits in every case, with the licence text quoted [V, read today]; §4.1 relabelled "Proposed primary source, pending owner decision §5.1". | Verified ODC-By §4.3 and "Publicly" at the source. |
| B11 | partly | Not changed: `docs/curriculum/README.md` and `docs/languages/STANDARD.md` are outside this session's file set. Logged as open with the new numbers (210: 54/48/41/28/22/17). | Scope rule of the task. |

**Totals:** 24 findings: 20 accepted, 4 partly, 0 rejected outright (one sub-suggestion of A4
rejected).

---

## 4. Disagreement log

| # | Between | Position 1 | Position 2 | Outcome |
|---|---|---|---|---|
| D1 | A10 vs B9 | A: the KWF-quoted sentences (*Dili ko ganahan og isda.*, *Diin ka man gikan?*) are sentences and must go, keeping the citation. | B: they are attested in the KWF PDF (B re-checked them), so they are not invented and may stay; only [I] chunks must go. | **A's position adopted.** `can-do.md` §3 says "No example sentences in the target language", without an exemption for attested ones. Labels keep the KWF citation, so the [V] evidence is not lost. |
| D2 | A6 vs resolver | A: keep recognition-only for *ipang-*/*ika-* only, or drop it and remove the concept from the FE-21 list. | Resolver: the productive plain-*i-* instrument now belongs to `conveyance-voice-i`; the remaining content of this concept is recognition, so it stays recognition-only and on the FE-21 list. | **Resolver's position.** Open: caption frequency of *ipang-* and instrument *i-* would settle whether more of it should be productive (map judgement call 4). |
| D3 | A4 sub-point vs source | A: optionally mention *pang-* as a plural command form (recognition). | Wikipedia marks its plural *Pangaon (kamo)* example as not grammatical. | **Rejected.** Not added. |
| D4 | A2 vs source | A: after *wala*, object voice takes *-a*. | Wikipedia also lists *Walâ nakò giinóm* (a *gi-* form) beside *Walâ nakò imna*. | **Both recorded:** dependent *-a* taught; *gi-* accepted as attested. Open: which is more frequent in speech, to be settled by captions. |
| D5 | B7 vs resolver | B: add a short A2/B1 recognition-only register concept, or a clause in an existing concept. | Resolver: a content rule plus clauses in `informal-messages` and `tagalog-cebuano-false-friends`, no new concept. | **Clause option taken.** Open only if the owner wants R4 counted as a concept below C1. |
| D6 | B3 (`respect-without-po`) | B: add `imperatives-ceb` as prerequisite, or change the mastery criterion. | — | **Mastery criterion changed** (the reviewer's own alternative), to keep the concept early for Tagalog knowers. |
| D7 | A1 vs author | Author: one-syllable pronouns first, then *na*/*pa*. | A: *na*/*pa* first. | **A's order adopted, tagged [I].** Wikipedia (opened today) does not state the order. Open: attest in captions or B&Y71/T09 before drills are authored. |
| D8 | B1 template vs bespoke | B asked for a criterion per block "in the pattern used at A1". | Resolver used category templates tied to the MasteryRule thresholds, keeping the 14 bespoke criteria. | **Accepted as templates.** Open: per-concept tuning when items are authored. |
| D9 | B11 vs task scope | B: update `docs/curriculum/README.md` line 56 and migrate to STANDARD.md. | The resolver may touch only the three ceb files. | **Open:** index owner updates README to 210 (54/48/41/28/22/17); a later session migrates to STANDARD.md. |
| D10 | Author vs brief (raised by author, noted by B10) | Author: filtered FineWeb-2 as the licence-clear ranking base. | Readiness brief `docs/languages/ceb.md` §2.1: FineWeb-2 is "Never the ranking source". | **Open, owner decision** (notes §5.1). §4.1 is now labelled "proposed". |

---

## 5. Verdict

**PASS WITH OPEN ITEMS.** All eight of Reviewer A's majors and all five of Reviewer B's majors
are resolved in the files; no blocker was raised. The items below remain open. None of them
would teach something false as the files now stand, but items 1, 4 and 5 must be settled
before content is authored on the concepts named.

**Both reviewers were AI, and so is the resolver. No native speaker checked this work.**

Open items:
1. **Owner decision:** filtered FineWeb-2 as the proposed ranking base, against the brief's
   "never the ranking source" (notes §4.1, §5.1).
2. **Lawyer:** Common Crawl's third-party-copyright clause and word counts; whether a shipped
   ODC-By rank table plus the §4.3 credits notice is enough (notes §5.2).
3. **Leipzig** Cebuano corpus: retry from a normal browser (anti-bot page today); and confirm
   the `ceb.*` subdomain sites are machine-translated (notes §5.3–5.4).
4. **Enclitic order** (`enclitic-order-ceb`): *na*/*pa* before the short pronoun is [I];
   attest in captions or B&Y71/T09 before drills.
5. **[I] forms behind the attestation rule:** the case of the pronoun after
   `pseudo-verbs-ganahan` words (*kinahanglan* especially), *-ay*/*-anay* reciprocals,
   *ania*/*anaa*/*atua*, the duration frames, *ipang-*/*ika-*, and the forms of the 8
   author-added concepts.
6. **FE-21 recognition-only exemption** for four grammar concepts (`instrumental-ipang-ceb`,
   `deep-affixation-recognition-ceb`, `regional-cebuano-recognition`,
   `archaic-literary-forms-ceb`). `cando.c2.grammar` no longer depends on it.
7. **`docs/curriculum/README.md`** shows ceb at 200; it should read 210
   (54/48/41/28/22/17). Outside this file set.
8. **Migration to `docs/languages/STANDARD.md`** (five files, gate blocks); a later session.
9. **Frequency checks** carried in map judgement calls 1, 4, 5, 7 (placements, the
   recognition-only list, Bislish acceptance lists, the frequency claims) and *wala* + *-a*
   vs *gi-* frequency (D4).
10. **Mastery thresholds** are category templates (D8); tune per concept when items exist.
    The nine "lesson path only" concepts need the level-up exemption on the feed path.
