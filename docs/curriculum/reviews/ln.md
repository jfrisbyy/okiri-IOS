# Lingala (ln): reviews, resolution and verdict

**Status:** resolver pass, session 8 (languages B), 9 December 2026.
**Files reviewed:** `docs/curriculum/ln.md` (the map) and `docs/curriculum/notes/ln.md` (the
teaching notes), as written by the session 8 author (207 → 218 concepts, 11 added, 218 notes
blocks).
**Format:** `docs/curriculum/notes/README.md` §4. This is the interim format. `notes/README.md`
itself says that `docs/languages/STANDARD.md` (session 7) now supersedes it. This review was
checked against the interim format, and migration is an open item (O10).

**Both reviewers were AI.** No native speaker of Lingala checked the author's work, the reviews
or the resolution, and none is promised. Reviewer A (linguistic accuracy) and Reviewer B
(learning design and evidence) worked independently and did not see each other's findings. The
resolver checked each finding on its merits. "Verified" below means checked at a source opened
today [V], computed today from a named file [V computed], taken from an Okiri document or code
[V-doc], or the resolver's own knowledge [I]. At the resolver pass, APiCS examples 60-173 and
60-135 were re-read at the source (https://apics-online.info/sentences/60-173,
https://apics-online.info/sentences/60-135) [V]. No reference grammar (Meeuwis 2020, Bokamba &
Bokamba 2004) was opened in any of the three passes. There is no Lingala CEFR inventory, so
level placements rest on the CEFR can-dos, frequency ranks and judgement.

---

## 1. Reviewer A: linguistic accuracy

Reviewer A checked against APiCS Lingala online [V: contribution 60; sentences 60-173, 60-135,
60-109, 60-89; valuesets 60-77, 60-78]; everything else [I].

| # | Severity | Finding (summary) | Where |
|---|---|---|---|
| A1 | major | `that-clauses-and-reported-speech` gives the complementiser as *ete* and says it differs from *té* "by tone, not spelling", which contradicts itself. APiCS 60-135 glosses the complementiser as short *te*; only that form is homographic with the negator. | notes B1 block; map §10.2 |
| A2 | major | The tone pair "subjunctive vs -í" is described as prefix-tone-only. APiCS 60-173 shows ná-li-a against na-li-á: with a vowel-final root the -í surfaces as high final -á, so the pair differs at both ends, and with consonant-final roots it is not a tone pair. The prefix-only pair is subjunctive vs the unmarked form. `present-perfect-i` never says -í surfaces as -á. | map `grammatical-tone`, `present-perfect-i`, §10.2; notes same plus `subjunctive-hortative` |
| A3 | major | *yango* (rank 7, the inanimate free pronoun) has no named A1–A2 teaching: it appears only at B1 in `reference-tracking-yango`. The notes' "six free pronouns with an animate/inanimate split" miscounts. | map/notes `independent-pronouns`, `reference-tracking-yango` |
| A4 | minor | `future-ko` calls -ko- "the only tense marker before the root", but the contracted progressive -zo- sits in the same slot. | map/notes `future-ko` |
| A5 | minor | The detached 1sg prefix *na-* in informal writing is homographic with the preposition *na* (rank 2); no learner-facing concept names it, and the segmenter is not warned. | notes `alphabet-and-spelling-aloud`, `preposition-na`, §3, §4.3 |
| A6 | minor | `days-and-time-words` leaves the yesterday/tomorrow word unnamed; it is *lobí*, with *lelo* for today [I]. | map §6 row; notes block |
| A7 | minor | "Vowel harmony variants by root vowel" in `applicative-el` has no explanation; dictionaries and formal text show ɛ/ɔ harmony variants of the extensions that Kinshasa spelling neutralises. | notes `applicative-el`, `causative-is`, `reversive-ol` |
| A8 | minor | The notes header never says what reference inventory the levels follow. | notes header |

Reviewer A's overall view: forms and functions mostly accurate and hedged; no invented Lingala
sentences; phonology claims match APiCS; two errors (A1, A2) would teach something false.

## 2. Reviewer B: learning design and evidence

| # | Severity | Finding (summary) | Where |
|---|---|---|---|
| B1 | major | Mastery lines do not match `MasteryRule.swift` (two days; recognition and recall; productive use for grammar; recognition-only by flag). Ten concepts not on map §12's recognition-only list set recognition alone as mastery (grammar: `imminence-and-volition`, `iconic-reduplication`, `noun-derivation-and-class-shifts`, `french-verbs-in-lingala`, `unmarked-verb-form`, `extension-stacking`; others: `vocatives-clicks-and-interjections`, `ideophones-and-expressive-words`, `lingala-varieties-lexicon`, `everyday-vocab`). | notes §2; map §12 |
| B2 | major | The feed path is never addressed: no feed format is given for audio-only items or free responses, so a feed-only learner may be unable to prove large parts of the map. | notes §2; `curriculum-map.md` §2 gap 3 |
| B3 | major | About 25 C1–C2 blocks say only "rubric pass" with no rubric; `debate-and-persuasion` uses "two AI judges" (against map §12 item 3); two blocks give "experimental label" as evidence; two A1 criteria ("cooperative listener", "the reader understands") cannot be checked. | notes C1–C2 blocks, A1 phrasing |
| B4 | major | `two-level-tones` is a prerequisite of `subjunctive-hortative` and `question-intonation`; 40 concepts sit downstream. Prerequisites block until mastered (`AppStore.arePrerequisitesMet`), and tone items wait for native caption audio. Typed answers cannot tell the subjunctive from the unmarked form. | map edges; notes blocks |
| B5 | major | §4.2 calls balanced v2 not commercially clear, yet vocabulary blocks still take their order and size from it; the "radio-free ranking" was re-weighted inside v2's radio-chosen top 1,000, so it is not truly radio-free (overlaps reproduced: 117/150, 379/500). | notes vocab blocks, §4.2 |
| B6 | major | The V2 lemma targets are not owned by any concept: the vocabulary sizes sum to about 705 (A1), 1,005 (A2), 1,345 (B1), 1,875 (B2) against 1,000/2,000/3,000/4,500. | notes §4.6; map §9 |
| B7 | minor | False [V computed] claim: *ee* is rank 831 in `balanced_v2_top1000_forms.tsv`, not absent. 25 other rank claims re-check correctly. | notes `yes-no-answers-and-tags` |
| B8 | minor | Completeness table overclaims: R4 says `informal-messages` carries a words-to-avoid note (it does not); G12 says permission is covered but the row does not name it; S3 says the alphabet concept owns the reading aid and fade, which the map row does not say, and ties the fade to a pronunciation concept. | notes §1 |
| B9 | minor | Missing prerequisites (`subjunctive-hortative` → `ability-and-obligation`; `respectful-address` → `everyday-transactions`); frequent A1-band function words (yango, ete, nde, soki, kaka) get their concepts only at B1 with no note on early meeting. | map rows; notes `everyday-vocab` |
| B10 | minor | Thin can-do coverage: cando.a2.listening, cando.a2.reading, cando.c1.reading served by one or two concepts; cando.b1.phonology and cando.c2.phonology only by self-assessed concepts. | map implementation list |
| B11 | minor | A1 items (including the proposed reading-unlock base concept `yes-no-answers-and-tags`) depend on conversational captions that do not exist yet. | notes A1 blocks; map §13 item 3 |
| B12 | minor | Licences re-checked at the source today and all correct; but §4.7's "server-side triggers nothing" drops the plan's Medium-confidence caveat on the database right, and the MMS output restriction is stated as fact when it is uncertain. | notes §4.2, §4.7 |

Reviewer B confirmed: `validate.py` passes (218, 202 counted); 218 blocks in map order with
matching level and category; no invented Lingala sentences; WAXAL CC BY-SA 4.0 and the
companion licences correct at the source (WAXAL, FLEURS, FineWeb-2, CSRC, MMS, omniASR cards,
HTTP 200 today); share-alike reasoning broadly right.

---

## 3. Resolution table

| Finding | Decision | What changed | Why |
|---|---|---|---|
| A1 | accepted | Notes `that-clauses-and-reported-speech` Form: short *te* (ex. 60-135 [V]) and full *ete* (rank 18); only short *te* is homographic with *té*; unaccented *te* (rank 8) pools both. Typical error rewritten. Map §10.2 row rewritten the same way; `grammatical-tone` (map and notes) names *te* vs *té*. | Verified at the source today: 60-135 glosses "te" as COMP [V]. |
| A2 | accepted | Map and notes `present-perfect-i`: -í surfaces as high final -á after vowel-final roots (ex. 60-173). Map and notes `grammatical-tone`: three families (subjunctive/unmarked: prefix tone only; subjunctive/-í on vowel-final roots: prefix and final tone; *te*/*té*); mastery over the three attested families. Map and notes `subjunctive-hortative`: "spelt like the unmarked form, and like the -í form of vowel-final roots". Map §10.2 and §11 row corrected. | Verified today [V]: 60-173 gives ná-li-a (1SG.SBJV-eat-FV) against na-li-á (1SG-eat-PRS.PRF), comment "the high toneme on the 1SG subject morpheme na- marks the subjunctive". The final -á is high in the -í form, so the reviewer is right that both ends differ. |
| A3 | accepted | Map and notes `independent-pronouns`: *yango* named as the inanimate third-person free pronoun, recognised from A1; count fixed (six persons plus inanimate *yango*). `reference-tracking-yango` re-described (id and level kept) to its discourse uses: anaphora, "that is why" links (*yango wana*, *yango ndé*, [I]), tracking reference. | Rank 7 re-checked [V computed]. A top-10 form needs an A1 home. |
| A4 | accepted | Map and notes `future-ko`: -zo- (aspect, from "be" + ko-) also sits in the slot; -zo-/-ko- mishearing added as a typical error. | Correct; the notes already contrasted the two in one slot. |
| A5 | accepted | Detached 1sg *na-* vs preposition *na* added to notes `alphabet-and-spelling-aloud` (Contrast), `preposition-na` (Typical errors), §3 (script–sound) and §4.3 (segmenter caveat). | Plausible [I] and cheap to flag; the frequency count for *na* may be inflated by it. |
| A6 | accepted | Map row and implementation line and notes `days-and-time-words`: *lobí* (yesterday/tomorrow, by tense) and *lelo* (today) as citation labels [I]; *lelo* rank 100 [V computed]. The stemmer groups *lobi* under "say" (rank 196), so that rank is not used [V computed]. | Standard A1 items [I]; single citation forms are allowed as labels (`can-do.md` §3). |
| A7 | accepted | Notes `applicative-el`, `causative-is`, `reversive-ol`: one shape in Kinshasa spelling; ɛ/ɔ harmony variants in dictionaries and formal text, recognition only, the grader folds ɛ→e, ɔ→o [I]; §5 item 13 to check against Meeuwis 2020 ch. 6. | The claim is [I] on both sides; flagged for checking rather than taught as fact. |
| A8 | accepted | Notes header: "Levels: no Lingala CEFR or exam inventory exists; placements follow CEFR can-dos, balanced v2 ranks and judgement; Bokamba & Bokamba 2004 named but not read [V-doc map §2.3]." | Correct. |
| B1 | accepted | Notes §2 preamble restates the rule [V-doc `MasteryRule.swift`, `ConceptTaxonomy.swift` l.36]. Option (a), recognition only, for `unmarked-verb-form`, `vocatives-clicks-and-interjections`, `ideophones-and-expressive-words`, `lingala-varieties-lexicon`: added to map §12 item 1 (now 15 ids; three grammar ids for FE-21), "Recognition only" in their map rows, profile R in the notes. Option (b), recall and productive items, for `imminence-and-volition`, `iconic-reduplication`, `noun-derivation-and-class-shifts`, `french-verbs-in-lingala`, `extension-stacking` (attested forms only) and recall for `everyday-vocab`. | Verified in code [V-doc]. Choice per concept is in D4. |
| B2 | partly | Notes §2 preamble: one profile table (G, V, P, F, O, R) mapping item types to evidence kinds on the lesson path and on the feed today, plus the list of concepts provable on the lesson path only (16 pronunciation concepts, three audio-only A1–A2 concepts, all profile-O concepts) raised as an engine dependency (§5 item 14). | The gap is real. One table plus per-category defaults meets it without a bespoke "Feed:" clause in 218 blocks (D5). |
| B3 | accepted | Profile O defined (target forms by morpheme matcher; structural moves; attested-forms-only check; length or time). "Any AI judge checks structure and target forms only, never Lingala naturalness." All 19 "rubric pass" lines now point to profile O; `debate-and-persuasion`, `narrative-aspect-control`, `oral-storytelling-conventions` and `dual-grammar-control` get concrete criteria; "experimental label" is stated as not evidence. A1 `introducing-yourself`, `simple-online-posts` (and `informal-messages`) use matcher-checked target forms. | Consistent with map §12 item 3 and `lingala-pilot.md` §5.3 [V-doc]. |
| B4 | partly | Notes `two-level-tones`: release gate (no ln A2 ships until it has native-audio items on the lesson path). Notes `subjunctive-hortative`: productive evidence only in context-forced frames ("let's", "so that", "want someone to"), typed answers cannot check tone, `grammatical-tone` carries the audio evidence. Map row says the same. Relaxing the edges logged as an owner decision (§5 item 10). | Descendant count re-computed today: 40 concepts (A1 2, A2 5, B1 5, B2 9, C1 10, C2 9) [V computed]; the reviewer's "A2–B1 spine" understated the spread. Removing a prerequisite is outside this session's add-only rule (D6). |
| B5 | partly | Every vocabulary block now orders by "the radio-free ranking (§4.2)"; `news-and-media-vocab` and `science-environment-vocab` re-sourced from the web and FLEURS columns. §4.2 caveat: the current re-weighting is a re-ordering of v2's radio-chosen candidates; the shipped list must be rebuilt from full per-source counts. | The rebuild needs the raw per-source counts, which are not in the repository (only top-N files are) [V computed: `ios/tools/frequency/ln/data/` listing], so it is open (O4, D7). |
| B6 | accepted | Notes §4.6: sums stated (about 700 / 1,000 / 1,350 / 1,900) and the remainder of each band assigned to the core-words track (`lingala-frequency.md` §6 [V-doc]), proved per lemma, counted toward the lemma target (bands up to B2), not gating concept mastery. | Resolver's own sums from the Size lines match B's within rounding [V computed]. |
| B7 | accepted | Notes block and map row: *ee* rank 831 (meaning there unverified, maybe interjection), *iyo* absent. | Re-checked [V computed: `ee` → 831, `iyo` absent]. |
| B8 | accepted | Words-to-avoid note added to `informal-messages` (with the A2 feed policy); R4 row corrected. `ability-and-obligation` re-described to name permission (map and notes); G12 row notes it. `alphabet-and-spelling-aloud` re-described (map) with the tone-marked aid and its fade at the start of B1, a level trigger; S3 row corrected. | All three overclaims confirmed by reading the rows. |
| B9 | partly | `respectful-address` added as a prerequisite of `everyday-transactions` (map table and implementation list; validate OK). `everyday-vocab` notes: yango 7, ete 18, ndé 28, soki 35, kaka 69 glossed as chunks at A1, grammar proved in their concepts. `subjunctive-hortative` was **not** added to `ability-and-obligation`; the "must" frame is a chunk at A2 instead. | The second edge would add `ability-and-obligation` and its dependents to the 40-concept tone chain of B4 (D3). |
| B10 | partly | Can-do ids added: cando.a2.listening to `travel-directions-vocab` and `bargaining`; cando.a2.reading to `mobile-money-and-online-transactions`; cando.c1.reading to `media-commentary` and `synthesis-of-sources`. `tone-in-connected-speech`, `prosody-for-precision` (and `emphatic-prosody`) now have scored audio-choice items on attested pairs. | Substitutions against the proposal are in D8. |
| B11 | accepted | Interim attested sources named in `yes-no-answers-and-tags` and `everyday-transactions`: FSI *Lingala Basic Course* (US government work, PD in the US [I], by analogy with FSI Swahili in `african-creole.md` §2.2) and African Storybook Lingala (CC BY 4.0 [V-doc `african-creole.md` §2.2]). Map §13 companion item 3: `yes-no-answers-and-tags` joins the base set only once it has items on both paths. | Both fixes the reviewer offered were taken. Storybooks are narrative, so FSI dialogues are the better fit for exchanges. |
| B12 | accepted | §4.7 carries the plan's Medium-confidence caveat for per-clip rank payloads [V-doc `vocabulary-frequency-plan.md` l.151] and advises band shares, not ranks, in payloads. The MMS output restriction is labelled "treated as blocking (conservative judgement)" in §4.2 and §4.7. The operational choice is unchanged. | Case A text confirmed: "High for copyright. Medium for the database right…" [V-doc]. |

**Totals:** 20 findings. 15 accepted, 5 partly (B2, B4, B5, B9, B10), 0 rejected.

**Checks after the resolution** [V computed, today]:
- `python3 docs/curriculum/validate.py docs/curriculum/ln.md` passes: 218 concepts (A1 47, A2 44, B1 37, B2 43, C1 29, C2 18), "ids unique, prerequisites resolve, none above its dependent, no cycles, can-dos covered, bullets match". Counts and level bullets are unchanged (no concept added or moved).
- The notes have 218 blocks, one per map id, in implementation-list order, with matching level and category.
- No id was renamed, removed or re-levelled. One prerequisite edge was added. No Lingala sentence was added; new labels are morphemes and single citation forms (*te*, *ete*, *yango*, *lobí*, *lelo*, ná-li-a / na-li-á from APiCS 60-173).

---

## 4. Disagreement log

The two reviewers did not contradict each other directly. The entries below cover where their
findings interact, and every point where the resolver did not take a finding exactly as
proposed.

| # | Topic | Positions | Outcome |
|---|---|---|---|
| D1 | Subjunctive evidence: A2 against B4 | A2: the subjunctive is spelt like the unmarked form, and like -í only with vowel-final roots. B4: typed answers cannot tell the subjunctive from the unmarked form. | Consistent: both applied. Productive evidence for the subjunctive comes from frames where its spelling beats -ko-, -í (consonant-final roots) and the infinitive; the tone is proved by audio in `grammatical-tone`. **Settled.** |
| D2 | *yango* early: A3 against B9 | A3: name *yango* in A1 `independent-pronouns`. B9: gloss A1-band function words as chunks in `everyday-vocab`. | Both applied; no conflict. **Settled.** |
| D3 | `ability-and-obligation` prerequisite: B9 against B4 | B9: add `subjunctive-hortative`. B4: the tone chain already holds 40 concepts. Resolver: edge not added; the "must" frame is a chunk at A2, and its subjunctive is proved in `subjunctive-hortative`. | **Open:** settled by the owner's B4 decision. If the tone edges are relaxed (or tone items ship), the edge can be added without cost. |
| D4 | B1 option per concept | B offered (a) recognition only or (b) recall and productive items. Resolver: (a) for `unmarked-verb-form` (spelt like the subjunctive, so typed production proves nothing; A2's analysis confirms), `vocatives-clicks-and-interjections` (clicks are audio), `ideophones-and-expressive-words` and `lingala-varieties-lexicon` (attested, receptive C1 items); (b) for the other six. | **Settled** *(judgement)*. `unmarked-verb-form` adds a third grammar id to the FE-21 request (O1). |
| D5 | Feed clause per block (B2, partly) | B: a "Feed:" clause in each Teach-and-test line, or one table. Resolver: one table and per-category default profiles. | **Settled.** Per-concept feed formats are left to authoring. |
| D6 | Tone-chain fix (B4, partly) | B: release gate, or ask the owner to relax the `two-level-tones` edges. Resolver: release gate written into the notes; edge relaxation is an owner decision (this session may only add prerequisites). | **Open:** the owner chooses the gate or the relaxation (O2). |
| D7 | Radio-free ranking (B5, partly) | B: recompute from full per-source counts. Resolver: wording and sourcing fixed; the recompute needs the raw counts, which are not in the repository. | **Open:** settled by re-running `build_ln_frequency.py` without the radio input (O4). |
| D8 | Can-do additions (B10, partly) | B: cando.a2.listening on `mobile-money-and-online-transactions`; cando.c1.reading on `political-speech-register`. Resolver: mobile money got cando.a2.reading (it is SMS and app text), and cando.c1.reading went to `synthesis-of-sources` (written sources) instead of political speech (heard, not read). | **Settled** *(judgement)*. |
| D9 | Experimental concepts (B3) | B: give a concrete criterion, or mark `oral-storytelling-conventions` and `dual-grammar-control` as not counted until native judgement exists. Resolver: concrete machine-checkable criteria (structural moves, register-specific forms by matcher), because changing what counts for level-up is an engine and owner decision. | **Settled** for the notes. **Open** whether the owner still wants them out of level-up (O3). |
| D10 | *lobí* / *lelo* (A6) | A: name them [I]. Map: the item was left open because no source read attests it. Resolver: named as citation labels [I]; *lelo* has a frequency rank, *lobí* does not (stemmer merges it with "say"). | **Open (low risk):** confirmed by Meeuwis 2020 or a dictionary read at the source (O7). |
| D11 | Extension harmony (A7) | A: describe the ɛ/ɔ variants. Neither side cited a source. | Applied as recognition-only [I]. **Open:** check against Meeuwis 2020 ch. 6 (O7). |
| D12 | MMS outputs (B12) | Author: "blocks commercial use". B: uncertain whether a weights licence binds outputs. Resolver: labelled a conservative judgement; operational choice unchanged. | **Settled** for wording. **Open:** a legal view if the owner wants to use the v2 radio ranks commercially (O5). |

---

## 5. Verdict

**PASS WITH OPEN ITEMS.**

No blocker was raised. The two majors that would have taught something false (A1, A2) are
fixed in both files after re-reading the APiCS examples at the source. A3 and B1, B3, B6 are
fixed in the files. B2, B4, B5 are resolved in the files as far as this session's scope allows,
and each leaves a residue that needs the owner or engine work, listed below.

**Open items:**
1. **O1 (B1, D4).** The bundle's `recognitionOnlyIds` must carry the 15 ids of map §12 item 1, and FE-21 must exempt the three grammar ids (`past-distinctions`, `formal-morphology-recognition`, `unmarked-verb-form`). Until then the engine asks recall, and productive use for those three.
2. **O2 (B4, D3, D6, major residue).** Owner decides: tone-audio items as a release gate for ln A2 (the notes' position), or relaxing the `two-level-tones` → `subjunctive-hortative` / `question-intonation` edges. The `ability-and-obligation` edge waits on this.
3. **O3 (B2, B3, major residue).** Engine dependencies: audio-choice quick checks, the mediation format (g) and Talk/Text scene cards. Until then the concepts listed in the notes' §2 preamble are provable on the lesson path only. Owner: whether `oral-storytelling-conventions` and `dual-grammar-control` stay counted for level-up.
4. **O4 (B5, D7, major residue).** Rebuild a true radio-free ranking from the full per-source counts and re-check the vocabulary bands, or re-transcribe the CSRC radio with Omnilingual ASR after measuring its Lingala error rate.
5. **O5 (B12, D12).** Legal view on whether the MMS model licence binds its transcripts, if the v2 radio ranks are ever wanted commercially.
6. **O6.** `yes-no-answers-and-tags`: the yes words, the tag *té?* and how negative questions are answered are all [I]. Items wait for attested exchanges (FSI dialogues, captions).
7. **O7 (D10, D11).** Meeuwis 2020 (about €150) would settle *lobí*/*lelo*, the extension harmony variants, the *yango* "that is why" links, tone in connected speech and the finer pasts.
8. **O8.** TTS tone check: whether the ElevenLabs Lingala voice produces the subjunctive's high prefix. Tone items use caption audio only until then.
9. **O9.** `docs/curriculum/README.md` still says `ln.md` fails `validate.py`; it passes (218). Outside this session's files.
10. **O10.** Migrate `notes/ln.md` and this review to `docs/languages/STANDARD.md`.
11. **O11.** No native review. Every Lingala label is [I] except where tagged otherwise; the attestation gate (map §12 item 2) must exist before any idiom, proverb, slang, collocation or false-friend item ships.
