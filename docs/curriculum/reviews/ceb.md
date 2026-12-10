# Cebuano / Bisaya (ceb): reviews and disagreement log

```gate
language: ceb
reviewer_a: workflow reviewA:ceb 2026-12-09
reviewer_b: workflow reviewB:ceb 2026-12-09
resolver: workflow resolver:ceb 2026-12-09
migration: session 8 migration agent 2026-12-09 (format to STANDARD; see Post-review changes)
independent: yes
findings_a: 13
findings_b: 11
applied: 24
rejected: 0
owner: 0
open: 0
evidence_pass: 2026-12-09
evidence_sources_fetched: 11
evidence_sources_unreachable: 0
evidence_tags_upgraded: 35
evidence_claims_corrected: 5
q2_check: 5 sampled, 0 errors, upgrades stand
```

**Date:** 9 December 2026 (session 8, languages B). **What was reviewed:** the map
`docs/curriculum/ceb.md` and the interim notes (then one file holding the notes, the
completeness check, the pronunciation notes and the frequency plan), as the author left them:
208 concepts, 208 notes blocks, `validate.py` OK. Interim format: `docs/curriculum/notes/README.md`
§4. The same day the files were migrated to `docs/languages/STANDARD.md` (five files); the
reviewers did not see the migrated form (see "Post-review changes").

**AI only.** Both reviewers and the resolver are AI. **No native speaker checked any of this
work, and none is promised.** Claims about Cebuano that nobody opened at a source stay [I].

**Independence.** Two separate agent runs, each given only the language's files, the format
and the cited references, never the other's findings. Reviewer A: linguistic accuracy.
Reviewer B: pedagogy, completeness, evidence and the frequency-source licence. The resolver
checked each finding on its merits and opened two sources:
- Wikipedia, "Cebuano grammar" (https://en.wikipedia.org/wiki/Cebuano_grammar) [V, secondary]:
  the demonstrative table (*kirí*, *dirí*, *ngarí*; *kiní*, *dinhi*, *nganhi*; *kanâ*, *dinhà*;
  *kadtó*, *didto*, *ngadto*); the imperatives (patient *-a*, circumstantial *-i*, instrumental
  *i-*, active bare stem "or optionally" *pag-*, with plural *pang-* marked as not grammatical);
  the verb forms after *walâ* (actor *mo-*/*mag-*, patient *-a* and also *gi-*, circumstantial
  *-i*, instrumental *i-*); the reciprocal *nag-* … *-in-* … *-ay*, "not in common use
  anymore"; *imnon*/*imna* as morphologically altered forms; *na* and *pa* "cannot be used in
  the same sentence". The page says nothing on the order of *na*/*pa* against the short
  pronouns.
- ODC-By 1.0 (https://opendatacommons.org/licenses/by/1-0/) [V]: §4.3 and the definition of
  "Publicly".

**Result after resolution:** 210 concepts (two added: `duration-and-until-ceb`, A2 grammar;
`voice-and-focus-for-style-ceb`, C2 grammar), A1 54, A2 48, B1 41, B2 28, C1 22, C2 17; one
notes entry per id; `validate.py` OK. No id was renamed, deleted or re-levelled. No blocker
was raised by either reviewer; the interim verdict was **PASS WITH OPEN ITEMS**. Every open
item is now an owner row in the log below and a map judgement call (14–20, plus calls 3 and 4).

**Outcome column.** `applied`: the change is in the files. A finding marked "partly" in the
interim resolution is `applied` here, with the part not taken logged. `rejected (see log)`: not
applied, reason in the log. `owner`: an owner decision is needed.

---

## Reviewer A (linguistic accuracy)

Reference inventory as the reviewer recalled it [I]: Wolff 1966–72 (BC66, W72), Bunye & Yap
1971, the usual course order. Opened: Wikipedia "Cebuano grammar" [V, secondary].

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | map, notes | `enclitic-order-ceb` | major | Enclitic order stated the Tagalog way round: in Cebuano *na*/*pa* normally precede the short pronouns, with *man*, *ba* after; "particle before pronoun" listed as an error would mark natural Cebuano wrong. | applied (order adopted, tagged [I]; attestation is owner row D7) |
| A2 | map, notes | `negation-dili-wala-ayaw`, `non-actor-imperatives` | major | The verb form after *wala* is left open and under-described; references give *mo-*/*mag-* (actor), *-a* (object), *-i* (locative). | applied (re-described; *gi-* also attested, log D4) |
| A3 | notes | `non-actor-imperatives` | major | Wrong command forms: *-a* belongs to *-on* verbs only; conveyance keeps *i-*; locative takes *-i*. | applied |
| A4 | map, notes | `imperatives-ceb`, `pag-nominalisation-ceb`, `time-clauses-pag-inig` | major | The *pag-* imperative is missing, and the three uses of *pag-* are not distinguished. | applied (optional *pang-* plural command not added, log D3) |
| A5 | map, notes | `reciprocal-mag-ceb` | major | Reciprocal described as plain *mag-*/*nag-*; Cebuano marks it with *-ay*/*-anay* (and *-in-* … *-ay*). | applied |
| A6 | map, notes | `instrumental-ipang-ceb`, `conveyance-voice-i`, `benefactive-voice-ceb` | major | Instrumental mis-described as *ipang-*; the instrument topic is plain *i-*, so a common use is wrongly recognition-only. | applied (re-described; recognition-only status kept, log D2) |
| A7 | map, notes | `affix-sound-changes-ceb` | major | Syncope example *kaon* → *kan-on* is wrong (*kan-on* = cooked rice; the map itself prints *kaonon*). | applied |
| A8 | map, notes | `demonstratives-ceb`, `existential-naa-wala` | major | Demonstratives given as three-way; *kiri* and the very frequent *diri* are missing, as are *ania*/*anaa*/*atua*. | applied |
| A9 | map, notes | `pseudo-verbs-ganahan`, `oblique-pronouns-kanako`, `food-drink-vocab`, `enclitic-order-ceb` | minor | Points deferred to a native speaker, teacher or bilingual reviewer who does not exist; some are settled by references. | applied |
| A10 | map | `og-indefinite-marker`, `question-words-ceb`, `kon-if-when`, `time-clauses-pag-inig` | minor | Full target-language sentences (KWF-quoted) and clause chunks remain in the Example column, against `can-do.md` §3. | applied (log D1) |
| A11 | map, notes | `question-words-ceb` | minor | *unsaon* missing beside *giunsa*; *man* in wh-questions only taught at B1. | applied |
| A12 | notes §3 (now phonology) | Length | minor | "Length: not phonemic" ignores W72's length notation; lexicon import would misread it. | applied |
| A13 | notes | `comparatives-mas-ceb` | minor | *kaysa sa* is not a Tagalog doubling error; it is common in Cebuano. | applied |

**Resolution detail (interim resolver, kept).**
- **A1:** map row and implementation description now: *na*/*pa*, then the short pronoun, then
  *man*, *ba*, *lang*, *gyud* (order of the last varies). Notes: "particle before pronoun"
  error removed; Tagalog-order transfer added; *na*/*pa* never co-occur [V, secondary]; tile
  items accept both orders of *lang*/*gyud*. Why: the KWF frame the map prints shows pronoun +
  *man*; common chunks fit A's order [I]; Wikipedia is silent on the order.
- **A2:** after *wala*, actor *mo-*/*mag-*; object *-a*, locative *-i*, conveyance *i-*; *gi-*
  also attested. Prerequisite `actor-voice-mo-ni-nag` added (B3). A1 tests only the
  actor-voice half; the non-actor half is taught with `non-actor-imperatives` at A2. Judgement
  call 2 closed for the *wala* form. Verified at Wikipedia, which also lists a *gi-* form after
  *wala*.
- **A3:** verified at Wikipedia (*-a* / *-i* / *i-* imperatives). Teach and prove sorts roots by
  voice class first.
- **A4:** *pag-* + root added to `imperatives-ceb`; the three uses of *pag-* cross-referenced.
- **A5:** *mag-*/*nag-* + *-ay*/*-anay*, the older *-in-* … *-ay* (partly lexicalised,
  *tinabangay*), *magka-*; "plain *mag-* is not reciprocal". *-in-* … *-ay* verified at
  Wikipedia; *-ay*/*-anay* stays [I].
- **A6:** instrument topic with plain *i-*/*gi-* (productive, practised under
  `conveyance-voice-i`), *ipang-*/*gipang-* for *mang-*/*pang-* roots, *ika-* for cause;
  "one affix, three topic roles" note on the three *i-* concepts; `benefactive-voice-ceb` gains
  the *-an*/*-i* benefactive [I].
- **A7:** *inom* → *imnon*, *imna* [V, secondary]; *dala* → *dad-on*, *sulod* → *sudlan* [I];
  *kan-on* recorded as a separate noun lemma for the analyser.
- **A8:** three degrees taught, *kiri* recognised; *diri* and *dinhi*; *dinha*, *didto*; motion
  *ngari*, *nganhi*, *ngadto*; presentatives *ania*, *anaa*, *atua* [I]; grader accepts *diri*
  and *dinhi* alike. Presentatives put in `demonstratives-ceb` to keep the A1 existential test
  small *(judgement)*.
- **A9:** all such deferrals reworded in both files (checked by grep). `pseudo-verbs-ganahan`:
  *ganahan*, *kabalo* nominative, *gusto* genitive, *kinahanglan* both, [I] behind the
  attestation rule.
- **A10:** the KWF-printed sentences and phrases are labels that keep the KWF citation.
- **A11:** *unsaon* vs *giunsa* added; *man* as an A1 chunk element.
- **A12:** stress (KWF) vs penultimate length (W72) as notational variants; convert W72 marks on
  import (now in `docs/curriculum/phonology/ceb.md`, Inventory, and the frequency Build).
- **A13:** *kaysa*, *kay sa*, *kaysa sa* all accepted.

## Reviewer B (pedagogy and completeness)

Re-checked at source by the reviewer: the FineWeb-2 card and API metadata, ODC-By 1.0, Common
Crawl terms, FLEURS, UD Cebuano-GJA, kaikki.org, FrequencyWords (404), the Omnilingual card,
and the KWF 2022 PDF. The corpus counts reproduced (2,017 docs, 1,135,183 tokens; filtered
1,083 docs vs the notes' 1,082).

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| B1 | notes | all (e.g. `counterfactuals-ceb`, `rare-and-literary-lexicon`, `register-switching`) | major | Teach-and-test lines rarely state mastery; 104 of 208 are under 45 characters with no item type or threshold. | applied (category templates, log D8) |
| B2 | notes | all | major | No block says how a concept is proved on the feed path (D6). | applied |
| B3 | map, notes | `negation-dili-wala-ayaw`, `og-indefinite-marker`, `introducing-yourself`, `respect-without-po` | major | A1 blocks test forms whose concepts are not prerequisites; the app gates on listed prerequisites only. | applied (log D6) |
| B4 | map, notes | `regional-cebuano-recognition`, `archaic-literary-forms-ceb` | major | `cando.c2.grammar` is served only by two recognition-only concepts that still need the FE-21 exemption. | applied |
| B5 | map, notes | `enclitic-order-ceb`, `pseudo-verbs-ganahan`, `food-drink-vocab`, `tagalog-cebuano-false-friends` | major | Content depends on native or bilingual review that does not exist; judgement call 3 is a gate that can never be met. | applied |
| B6 | map, notes | `numbers-time`, `past-time-reference-ceb`, `nominative-pronouns-ceb` | minor | G16 lacks duration and *hangtod*; pro-drop placed only at B2. | applied |
| B7 | map, notes | `strong-language-awareness`, `tagalog-cebuano-false-friends` | minor | R4 only at C1 though strong language appears in A2–B1 feed media; the false-friends list holds a sexual-meaning item. | applied (content rule, no new concept; log D5) |
| B8 | map, notes | `informal-messages`, `colloquial-contractions-ceb` | minor | `informal-messages` is gated on a pronunciation concept whose mastery is undefined. | applied |
| B9 | map | `sa-marker-ceb`, `time-clauses-pag-inig`, `numeral-ka-counting`, `linker-nga` | minor | Invented [I] multi-word chunks remain; the KWF-quoted phrases are attested and may stay. | applied (all chunks became labels, KWF ones too; log D1) |
| B10 | notes §4 (now frequency) | frequency plan | minor | ODC-By §4.3 notice underplayed; §4.1 calls FineWeb-2 "Primary source" while the owner decision is open. | applied (then superseded in the migration, log D10) |
| B11 | other | `docs/curriculum/README.md`, format | minor | `docs/curriculum/README.md` still shows ceb at 200; the notes are still in the interim format superseded by `docs/languages/STANDARD.md`. | applied (migration done 9 Dec 2026; README count is an owner row, log D9) |

**Resolution detail (interim resolver, kept).**
- **B1:** every Teach-and-test line ends with a mastery criterion following the MasteryRule
  (`curriculum-map.md` §8): grammar 8 of 10 + one productive use; vocabulary 80% recognised /
  60% recalled; phrasing 8 of 10 + 4 of 5 + one task; register 8 of 10 + one scene;
  recognition-only 8 of 10 on real clips; pronunciation practice only (D8).
- **B2:** every entry has a "Feed proof:" clause; nine long written or source-based concepts
  are "lesson path only"; mediation concepts get a scene-based proof until the mediation format
  (step 0g) exists.
- **B3:** prerequisites added: `negation-dili-wala-ayaw` and `og-indefinite-marker` +=
  `actor-voice-mo-ni-nag`; `introducing-yourself` += `nominative-pronouns-ceb`,
  `personal-markers-si-ni-kang`. For `respect-without-po`, mastery is a greeting/title choice;
  the polite request is proved in `polite-requests` (A2). No cycles.
- **B4:** new productive concept `voice-and-focus-for-style-ceb` (C2 grammar; prerequisites
  `formal-syntax-control-ceb`, `nominalised-predicates-ceb`, `agentless-object-voice-ceb`;
  can-dos `cando.c2.grammar`, `cando.c2.writing`).
- **B5:** map judgement calls 1, 3, 4, 6, 9, 13 reworded; call 3 is an attestation rule (a cited
  reference or Okiri captions).
- **B6:** new A2 grammar concept `duration-and-until-ceb`; zero-topic recognition note in
  `nominative-pronouns-ceb` at A1.
- **B7:** "Proving content" item 6 ("recognise, do not use" from A2), cited in
  `informal-messages` and `tagalog-cebuano-false-friends`.
- **B8:** `informal-messages` += `basic-particles-ceb`; `colloquial-contractions-ceb` gets a
  recognition mastery rule.
- **B9:** all remaining [I] multi-word chunks in the Example column became pattern labels.
- **B10:** the ODC-By §4.3 notice in every case; §4.1 relabelled "proposed". In the migration
  FineWeb-2 stopped being the primary at all (log D10).
- **B11:** the migration to STANDARD is done (this file set); `docs/curriculum/README.md` is
  outside this session's files.

## Disagreement log

| # | topic | reviewer A | reviewer B | resolution | reason | status |
|---|---|---|---|---|---|---|
| D1 | KWF-quoted sentences in the Example column (A10 vs B9) | They are sentences and must go, keeping the citation. | They are attested in the KWF PDF, so they may stay; only [I] chunks must go. | A's position: labels that keep the KWF citation. | `can-do.md` §3 forbids example sentences without an exemption for attested ones; the [V] evidence survives in the label. | resolved |
| D2 | Recognition-only status of `instrumental-ipang-ceb` (A6) | Keep recognition-only for *ipang-*/*ika-* only, or drop it from the FE-21 list. | — | Resolver: productive plain-*i-* instrument belongs to `conveyance-voice-i`; the rest stays recognition-only on the FE-21 list. | What remains is fairly recognition-only; caption frequency could move more to production. Map judgement calls 4 and 17. | owner |
| D3 | Optional *pang-* plural command (A4 sub-point) | Mention *pang-* as a plural command (recognition). | — | Rejected: not added. | Wikipedia marks its plural *Pangaon (kamo)* example as not grammatical. | resolved |
| D4 | Object form after *wala* (A2) | After *wala*, object voice takes *-a*. | — | Both recorded: dependent *-a* taught; *gi-* accepted as attested. | Wikipedia lists a *gi-* form beside the *-a* form; which is more frequent in speech needs captions. Map judgement call 15. | owner |
| D5 | Strong language below C1 (B7) | — | Add an A2/B1 recognition-only register concept, or a clause in an existing concept. | Clause option: content rule ("Proving content" item 6) plus clauses in `informal-messages` and `tagalog-cebuano-false-friends`. | A policy rule covers it without a concept that has nothing to teach productively; a concept below C1 is the owner's call. Map judgement call 16. | owner |
| D6 | Mastery of `respect-without-po` (B3) | — | Add `imperatives-ceb` as prerequisite, or change the mastery criterion. | Mastery criterion changed (B's own alternative). | Keeps the concept early for Tagalog knowers. | resolved |
| D7 | Enclitic order (A1 vs author) | *na*/*pa* first, then the short pronoun. | — (author: pronoun first) | A's order adopted, tagged [I]. | Wikipedia does not state the order; attest in captions or B&Y71/T09 before drills. Map judgement call 14. | owner |
| D8 | Mastery criteria: templates vs bespoke (B1) | — | A criterion per block "in the pattern used at A1". | Category templates tied to the MasteryRule thresholds; the 14 bespoke criteria kept. | Per-concept tuning is authoring work when items exist (session 6), not a curriculum decision. | resolved |
| D9 | `docs/curriculum/README.md` count and the migration (B11) | — | Update the index and migrate to STANDARD.md. | Migration done 9 Dec 2026; the README is outside this session's files. | Index owner updates ceb to 210 (54/48/41/28/22/17). Map judgement call 20. | owner |
| D10 | Primary frequency source (author vs brief; B10) | — | ODC-By notice underplayed; "primary" while the decision is open. | Migration: primary is now FLEURS `ceb_ph` (CC BY 4.0) with caption counts as re-ranker; FineWeb-2 (ODC-By 1.0) is an internal cross-check. | ODC-By 1.0 is not in the STANDARD §2.4 allowed set; the brief also says FineWeb-2 is "never the ranking source". Whether ODC-By joins the allowed set, and the lawyer question on Common Crawl's third-party-copyright clause, are owner items. Map judgement call 18. | owner |
| D11 | Leipzig corpus and machine-translated web text (interim open item 3) | — | — | Not settled: Leipzig served an anti-bot page; the `ceb.*` subdomain sites are only inferred to be machine translation [I]. | Needs a retry from a normal browser and a classifier. Map judgement call 19. | owner |
| D12 | FE-21 recognition-only exemption for four grammar concepts (interim open item 6) | — | (B4) `cando.c2.grammar` must not depend on it. | `voice-and-focus-for-style-ceb` added (B4); the exemption is still needed for `instrumental-ipang-ceb`, `deep-affixation-recognition-ceb`, `regional-cebuano-recognition`, `archaic-literary-forms-ceb`. | The FE-21 exemption is the owner's decision (map "Proving content" item 1, judgement call 4). | owner |
| D13 | [I] forms behind the attestation rule (interim open item 5) | — | (B5) no gate that can never be met. | Map judgement call 3 is an attestation rule: a form not tagged [V] is used in content only once attested in a cited reference or Okiri's captions. | A rule, not a pending decision; it applies to the *ganahan*-type pronoun cases, *-ay*/*-anay*, *ania*/*anaa*/*atua*, the duration frames, *ipang-*/*ika-* and the forms of the added concepts. | resolved |
| D14 | Upstream licence of the FLEURS transcript text (post-migration check C3) | — | — | Gate keeps the card's CC BY 4.0 (allowed); the plan treats a shipped FLEURS-derived rank file as CC BY-SA 4.0 (share-alike) until decided. | FLEURS text is FLoRes sentences; the FLoRes README lists FLORES-200 as CC BY-SA 4.0 [V]; FLoRes-101 terms not opened [I]. Whether word counts are an adaptation is an owner/lawyer question. Map judgement call 21. | owner |
| D15 | Primary frequency source restored (evidence pass; supersedes D10) | — | — | FineWeb-2 `ceb_Latn` (ODC-By 1.0) is primary again, FLEURS is the companion cross-check. | ODC-By-1.0 is now in the STANDARD §2.4 allowed set; the FineWeb-2 card ("License: Open Data Commons Attribution License (ODC-By) v1.0") and the ODC-By 1.0 text (§3.1 commercial use explicit) were read on 2026-12-09. The Common Crawl Terms of Use question stays an owner item (map call 18). | resolved |

## Verdict

**PASS (curriculum documents), with owner items.** All eight of Reviewer A's majors and all five
of Reviewer B's majors are applied; no blocker was raised; no concept is pending. Owner items
D2, D4, D5, D7, D9, D10, D11, D12 are map judgement calls 4 and 14–20. None of them would teach
something false as the files stand, but D7, D13 (the attestation rule) and D10 must be settled
before content is authored on the concepts or ranks they name.

**Both reviewers were AI, and so is the resolver. No native speaker checked this work.**

## Post-review changes (migration)

Made on 9 December 2026 by the session 8 migration agent, after the two reviews and the
resolution; **the reviewers did not see these**:
1. **Format.** The interim notes file was split into the five STANDARD files: map (with a new
   `## Completeness checklist` coverage block), notes (`### \`id\`` entries with Form / Use /
   Pitfalls / Teach and prove / Sources), phonology, frequency plan and this review file. No
   concept was added, renamed, removed or re-levelled.
2. **Primary frequency source changed** from filtered FineWeb-2 (ODC-By 1.0) to FLEURS
   `ceb_ph` (CC BY 4.0), because ODC-By 1.0 is not in the STANDARD §2.4 allowed licence set.
   The CC BY 4.0 legal code, the FLEURS card and API metadata, and ODC-By 1.0 were re-read with
   curl on 9 December 2026 [V]; `licence_checked: 2026-12-09 [V]`. FineWeb-2 is now an
   internal cross-check (log D10).
3. **New text not reviewed:** the coverage block's domain and `specific` rows and their notes;
   the per-entry **Sources** field in the notes (built from the map's source column); the
   **Pitfalls** of the 16 pronunciation entries and the phonology **Common errors** (written
   from the map's contrast notes, tagged [V-doc] or [I]); phrasing and register **Pitfalls**,
   which are the former "Register boundary" text; the phonology IPA tables and its Speech
   technology notes (TTS: `ceb` on the ElevenLabs list per the acceptance suite's table, quality
   not measured); the frequency plan's proposed band edges `[1000, 2000, 3000, 5000, 7000,
   10000]` and its "Lessons and feed" section.
4. **Map:** a migration note in the header; judgement calls 14–20 added (every former open
   item); the two references to the interim notes' §1 and §4 repointed.

## Post-migration check (reviewer C)

**Who and what.** 9 December 2026, an independent third AI checker (workflow run, lens:
linguistic accuracy and evidence honesty), given STANDARD §2, this file and the five ceb files,
never the earlier reviewers' working. Scope: only the migration material listed under
"Post-review changes" above. To find it, the migrated notes were compared field by field with
the reviewed interim file (git `652f980`, `docs/curriculum/notes/ceb.md`). **AI only; no native
speaker checked this pass either.**

**What was checked.**
- No concept was added, renamed, removed or re-levelled in the migration (the map's implementation
  list and the notes headings are still 210 ids, one entry each), so there was no new concept to
  check for level or prerequisites.
- The coverage block: all 73 domain and `specific` rows read against the concepts they name.
  No false claim found.
- Notes text that is new or re-worded in the migration: all 16 pronunciation entries (Use and
  Pitfalls), all 33 vocabulary Use lines, the 65 phrasing and register Use/Pitfalls fields (the
  Pitfalls are the reviewed "Register boundary" text, relabelled), the two grammar Use lines that
  changed tag form (`mao-identification-ceb`, `formal-connectors-ceb`; both were in the interim
  file), and the 28 Sources fields that carry a [V] tag. The first 30 grammar Pitfalls were also
  read, though they predate the migration. No invented target-language sentence was found; the
  new text uses single forms and labels only.
- Phonology: the IPA vowel and consonant tables, the hard-contrasts table, the 16 concept notes
  and the speech-technology notes. The tables match the KWF guide and the secondary sources:
  three native vowels with [e]/[o] variation and loan /e o/; /p b t d k g ʔ m n ŋ s h l ɾ w j/,
  with loan /f v z/; no tone. The minimal-pair fields are all labels (families or "n/a"), with no
  pair given as a word pair, so none is a non-pair or a non-word. The KWF 2022 PDF was re-read
  with curl and `pdftotext` (85 pages): §1.1 (alphabet, 20 native letters plus Cc, Ff, Jj, Ññ,
  Qq, Vv, Xx, Zz, letter names *ey, bi, key* …), §7.1 (*gún-ob*, *tulón*) and §9 (four marks:
  acute, grave, circumflex, macron; *dápit* 'imbita' vs *dapìt* 'lugar') [V, 9 Dec 2026]. The
  ElevenLabs claim matches `ios/tools/languages/acceptance.py` `TTS_LANGUAGES` [V-doc].
- Frequency: the primary did change (FineWeb-2 to FLEURS `ceb_ph`). Re-checked with curl on
  9 December 2026: the CC BY 4.0 legal code at `licence_url` (HTTP 200; §2(a)(1) grant and §3(a)
  attribution quoted correctly, no NC or ND term) [V]; the FLEURS card (`license: cc-by-4.0`, "All
  datasets are licensed under the Creative Commons license (CC-BY)", `ceb_ph` is label 11) and the
  Hugging Face API (sha `70bb2e84b976b7e960aa89f1c648e09c59f894dd`, last modified
  2026-05-15T09:35:34Z, `cardData.license` `cc-by-4.0`) [V]. `commercial_use: yes` is right.
  The FLoRes upstream licence was not mentioned (C3).

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| C1 | notes | `youth-slang-recognition-ceb` | minor | The migrated Use line was garbled ("never graded as production recognition only"). | applied |
| C2 | notes | `cause-and-consequence` | minor | The migrated Use line repeated the Form list and said nothing about use. It now gives the cause and consequence roles and glosses of *kay*, *tungod kay*, *mao nga* and *busa* (single forms, [I]), and notes that *busa* is the more formal. | applied |
| C3 | frequency, map | gate block, Licence obligations, judgement calls | major | The FLEURS card states CC BY 4.0, but its transcripts are FLoRes sentences, and the FLoRes README lists CC BY-SA 4.0 (FLORES-200 [V]; FLoRes-101 [I]). The plan claimed attribution only, with no share-alike. Fixed: the upstream licence is recorded in the licence check and the `share_alike` line, and a shipped FLEURS-derived rank file is now treated as CC BY-SA 4.0 until the owner decides. The gate is unaffected, because both licences are in the allowed set and allow commercial use. | owner (log D14, map judgement call 21) |
| C4 | notes | `inclusive-exclusive-we-ceb` | minor | "All six native languages lack the split" is false for zh-Hans: colloquial and northern Mandarin has inclusive *zánmen*. This is pre-migration text, found while sampling. Reworded per language. | applied |
| C5 | notes, phonology | `alphabet-and-spelling-aloud` | minor | "Okiri teaches English-style letter names" was tagged [I], but the KWF 2022 §1.1 alphabet table prints those names. The tag is now [V] for the names; the learner-error claim stays [I]. | applied |
| C6 | phonology | Inventory, Length/stress | minor | The four accent marks and the *dápit*/*dapìt* pair rested on the map only. Re-read at KWF §9 and the tag extended (the grave on a closed final syllable marks final stress, so the pair is a stress pair as stated). | applied |

**Result.** Six findings: five applied, one owner (C3, log D14, map call 21). No blocker. The
migration did not add an invented sentence, a wrong phoneme or a false minimal pair. The
licence and commercial-use claims for the primary are accurate as far as the FLEURS card goes.
The upstream share-alike question is now explicit. The gate block counts above are those of
reviewers A and B; the suite does not count reviewer C rows, so they are left unchanged.
`open` stays 0. No earlier owner row asked for this check, so none is closed here. Item 3 of
"Post-review changes" has now been checked by this pass.


## Lead note (9 Dec 2026): FLEURS licence made consistent

Reviewer C for Hausa found that FLEURS transcripts are FLORES-200 sentences, and the FLORES README says "FLORES-200: CC-BY-SA 4.0" (re-read with curl by the lead today [V]). For consistency across languages, `frequency/ceb.md` now declares `CC-BY-SA-4.0` with `share_alike: yes`. Commercial use is unaffected. Counsel decides which licence governs (owner item, as for ha).

## Evidence pass (sources fetched)

Run 2026-12-09 by an evidence-pass agent (AI only). Tags added have the form
`[V <source>, <host>, read 2026-12-09]`; the full URLs are in the Sources sections of the map,
notes and phonology files and the source table of the frequency plan. Only claims the fetched
text states were upgraded; neighbouring `[I]` statements stayed `[I]`.

| # | source | URL | result | claims checked | upgraded | corrected |
|---|---|---|---|---|---|---|
| 1 | Wikipedia, Cebuano language | https://en.wikipedia.org/wiki/Cebuano_language | fetched 2026-12-09 (first 100,000 of 155,036 characters read) | vowels, consonants, unaspirated stops, initial /ŋ/, /dʒ/, phonemic stress, dialects, naming, Bislish, Davao Tagalog, Boholano [dʒ], name objection | 6 | 2 |
| 2 | Wikipedia, Cebuano grammar | https://en.wikipedia.org/wiki/Cebuano_grammar | fetched 2026-12-09 (also raw wikitext, to check imnon/imna, na/pa, reciprocal, gi- after wala) | pronoun table, markers, *nga*, *ka*, affix tables, negators, existentials, aspect, *mas*, *kaayo*, *mang-* | 27 | 1 |
| 3 | Wikipedia, Cebuano Wikipedia | https://en.wikipedia.org/wiki/Cebuano_Wikipedia | fetched 2026-12-09 | article count, Lsjbot start, bot share | 1 | 2 |
| 4 | KWF 2022 guide (PDF, read as text) | https://kwfwikaatkultura.ph/wp-content/uploads/2024/03/Sebwano.pdf | fetched 2026-12-09 | ISBNs and partner universities, §1.1 alphabet and three historical vowels, §1.2 and Tandaan (accents not used in writing), §9 *dápit*/*dapìt*, §11, §12, §14, §15 (*kung* is Filipino) | 0 (all existing [V] tags confirmed) | 0 |
| 5 | FLEURS dataset card | https://huggingface.co/datasets/google/fleurs | fetched 2026-12-09 (raw README and API via curl; WebFetch showed navigation only) | licence cc-by-4.0, `ceb_ph` configuration, commit 70bb2e84…, last modified 2026-05-15T09:35:34Z | 0 (existing [V] confirmed) | 0 |
| 6 | FLoRes repository README | https://github.com/facebookresearch/flores | fetched 2026-12-09 | "FLORES-200: CC-BY-SA 4.0" present; no FLoRes-101 licence entry | 0 (existing [V] confirmed) | 0 |
| 7 | ODC-By 1.0 | https://opendatacommons.org/licenses/by/1-0/ | fetched 2026-12-09 | title, §3.1 commercial use, attribution | licence_checked basis for the restored primary | 0 |
| 8 | FineWeb-2 dataset card | https://huggingface.co/datasets/HuggingFaceFW/fineweb-2 | fetched 2026-12-09 (raw README and API via curl) | `license: odc-by`, ODC-By v1.0 text, Common Crawl Terms of Use, `ceb_Latn` config, commit af9c1333…, last modified 2025-10-27T18:32:07Z | version pin and licence for the primary | 0 |
| 9 | CC BY-SA 4.0 legal code | https://creativecommons.org/licenses/by-sa/4.0/legalcode.en | fetched 2026-12-09 | §2(a)(1) grant, no NC/ND term, §3(b) ShareAlike | 0 (existing [V] confirmed) | 0 |
| 10 | WALS, Cebuano | https://wals.info/languoid/lect/wals_code_ceb | fetched 2026-12-09; feature table empty in the fetched page | none usable (genus Greater Central Philippine only) | 0 | 0 |
| 11 | PHOIBLE, Cebuano | https://phoible.org/languages/cebu1242 | fetched 2026-12-09; inventories GM 1692 (21 segments) and EA 2430 (19 segments); segment lists did not render as text | counts only; no phoneme claim | 0 | 0 |

Not fetched: the Azure Speech language-support page and the Superbalita Cebu page (tags that
rest on them were not changed); Wolff 1972, Bunye & Yap 1971 and Tanangkingsing 2009 have no
URL and stay `[I]`. Upgrades by file: notes 27, map 5 (three form columns, the Cebuano Wikipedia
sentence, the 6.1 million statement), phonology 3 (consonant inventory block counted as 3 claims
and stress as 2; one tag), frequency 0 (licence and pins were already [V]; the primary change
below is a restoration, not an upgrade).

### Corrections and downgrades

| # | file | concept or section | before | after | source |
|---|---|---|---|---|---|
| 1 | `ceb.md` (Sources) and `frequency/ceb.md` (source table) | Cebuano Wikipedia size and bot share | "6,116,383 articles, nearly all created by bots, Lsjbot from December 2012" | 6,116,371 on the page read today (live counter); most articles made by automated programs, Lsjbot from December 2012; about 99 % of the 1.4 million articles of end 2015 bot-made. "Nearly all" is no longer claimed as a present-day share | Wikipedia, Cebuano Wikipedia |
| 2 | `phonology/ceb.md` | Inventory, consonant table | no affricate | row added: /dʒ/ (⟨j, dy⟩, loans, as in *dyip*), listed as a phoneme by the source; /j/ stays with the Boholano [dʒ] note | Wikipedia, Cebuano language |
| 3 | `phonology/ceb.md` | Inventory, vowels | loan vowel written /e/ with no source variant | note that the source transcribes ⟨e⟩ as /ɛ/ and lists four diphthongs /aj uj aw iw/; table symbols left unchanged | Wikipedia, Cebuano language |
| 4 | `notes/ceb.md` | `nominative-pronouns-ceb` | "*siya* has no short form" | *siya* has no short form among the enclitics, but the source's table lists a reduced spoken *sya* as its short form | Wikipedia, Cebuano grammar |
| 5 | `frequency/ceb.md` and `ceb.md` call 18 | primary source | FLEURS `ceb_ph` primary; FineWeb-2 internal cross-check because ODC-By was not allowed | FineWeb-2 primary (ODC-By-1.0, card and licence text read), FLEURS companion; `licence_checked` re-dated on the ODC-By text; version pin moved to the FineWeb-2 commit | FineWeb-2 card; ODC-By 1.0 |

No `[V]` tag citing a fetched source was downgraded: every KWF, FLEURS, FLoRes, CC BY-SA and
Wikipedia grammar tag checked (*imnon*/*imna*, *na* and *pa* never together, the reciprocal
*-in-* pattern "not in common use anymore", *gi-* after *wala*, *-a*/*-i* imperatives) matched the
fetched text.

## Q2 spot-check (Fable 5.1, 2026-12-09)

**Q2: 5 sampled, 0 errors, upgrades stand.** Claims upgraded by the evidence pass were listed by diff of the four content files between `d0240afd` and the branch head (47 new `[V]`/`[V-att]` tags, duplicates on one line counted separately); sample = `random.Random("Q2-ceb-2026-12-09").sample`, at least 10 % and at least 5. Each cited source was re-fetched by the checker itself with curl (WebFetch was not available in the session); PDFs were read with pdftotext or rendered to images; Wikipedia pages as raw wikitext. Error = the fetched text does not state the tagged claim or the cited section. Gate: at most 5 % errors.

| # | file:line | tag (short) | result | what the source says |
|---|---|---|---|---|
| 0 | `ceb.md:86` | [V Wikipedia Cebuano language, en.wikipedia.org/wiki/Cebuano… | hold | Cebuano language raw: Sialo Cebuano dialect; 'Urban Cebuano' |
| 15 | `notes/ceb.md:91` | [V Wikipedia Cebuano grammar, en.wikipedia.org/wiki/Cebuano_… | hold | Cebuano grammar raw: short pronouns ko, ka, mi, ta, mo |
| 24 | `notes/ceb.md:196` | [V Wikipedia Cebuano grammar, en.wikipedia.org/wiki/Cebuano_… | hold | raw: na 'now, already' |
| 29 | `notes/ceb.md:473` | [V Wikipedia Cebuano grammar, en.wikipedia.org/wiki/Cebuano_… | hold | raw: naka-/maka-, na-/ma- tables |
| 42 | `phonology/ceb.md:264` | [V]… | hold | generic |
