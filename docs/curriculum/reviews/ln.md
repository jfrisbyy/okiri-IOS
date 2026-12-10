# Lingala (ln): reviews and disagreement log

```gate
language: ln
reviewer_a: workflow reviewA:ln 2026-12-09 (linguistic accuracy; AI)
reviewer_b: workflow reviewB:ln 2026-12-09 (pedagogy, evidence and completeness; AI)
independent: yes
findings_a: 8
findings_b: 12
applied: 17
rejected: 0
owner: 3
open: 0
evidence_pass: 2026-12-09
evidence_sources_fetched: 15
evidence_sources_unreachable: 1
evidence_tags_upgraded: 12
evidence_claims_corrected: 1
q2_check: 5 sampled, 0 errors, upgrades stand
```

**Status.** Two independent AI reviews of the Lingala map (`docs/curriculum/ln.md`) and the
teaching notes (then `docs/curriculum/notes/ln.md` in the interim format of
`docs/curriculum/notes/README.md` §4, which held the completeness check, the pronunciation notes
and the frequency plan), and a resolver pass, all on 9 December 2026 (session 8, languages B).
Migrated the same day to `docs/languages/STANDARD.md` §2.6: every original finding is kept
below with its interim decision; outcomes are mapped to `applied`, `rejected (see log)` or
`owner`; the disagreement log's open items are now `owner` rows, each also listed in the map's
"Judgement calls to verify". What the migration itself changed, which neither reviewer saw, is in
"Post-review changes (migration)".

**Independence.** Reviewer A (linguistic accuracy) and Reviewer B (learning design, evidence and
completeness) were separate agent runs, each given the language's files and the cited
references, not the other's findings. Both were AI. No native speaker of Lingala checked the
author's work, the reviews or the resolution, and none is promised.

**Evidence.** Reviewer A checked against APiCS Lingala online [V: contribution 60; sentences
60-173, 60-135, 60-109, 60-89; valuesets 60-77, 60-78]; everything else [I]. Reviewer B
re-checked the licences at the source (WAXAL, FLEURS, FineWeb-2, CSRC, MMS and omniASR cards,
HTTP 200 on 9 Dec 2026) [V], 26 rank claims against
`ios/tools/frequency/ln/data/balanced_v2_top1000_forms.tsv` [V computed] and the mastery rule in
`ios/Okiri/Services/MasteryRule.swift` [V-doc]. At the resolver pass APiCS examples 60-173 and
60-135 were re-read at https://apics-online.info/sentences/60-173 and …/60-135 [V]. No reference
grammar (Meeuwis 2020, Bokamba & Bokamba 2004) was opened in any pass. There is no Lingala CEFR
inventory, so level placements rest on the CEFR can-dos, frequency ranks and judgement.

**Outcome mapping (migration).** Interim "accepted" → `applied`. Interim "partly" → `applied`
where the part not taken is settled in the log (B2, B10), and `owner` where what remains needs an
owner decision (B4, B5, B9). No finding was rejected. No blocker was raised; the interim verdict
was **PASS WITH OPEN ITEMS**, so no blocker needed fixing at the migration.

---

## Reviewer A (linguistic accuracy)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | notes; map | `that-clauses-and-reported-speech`; map §10.2 | major | The complementiser was given as *ete* and said to differ from *té* "by tone, not spelling", which contradicts itself. APiCS 60-135 glosses the complementiser as short *te*; only that form is homographic with the negator. **Resolution:** notes Form gives short *te* (ex. 60-135 [V]) and full *ete* (rank 18); only short *te* is homographic with *té*; unaccented *te* (rank 8) pools both; typical error rewritten; map §10.2 row and `grammatical-tone` the same. | applied |
| A2 | map; notes | `grammatical-tone`, `present-perfect-i`, `subjunctive-hortative`, map §10.2 | major | The tone pair "subjunctive vs -í" was described as prefix-tone-only. APiCS 60-173 shows ná-li-a against na-li-á: with a vowel-final root the -í surfaces as high final -á, so the pair differs at both ends; with consonant-final roots it is not a tone pair. The prefix-only pair is subjunctive vs the unmarked form. **Resolution:** verified at the source [V]; `present-perfect-i` names the -á surface form; `grammatical-tone` has three families (subjunctive/unmarked; subjunctive/-í on vowel-final roots; *te*/*té*); `subjunctive-hortative` and map §10.2, §11 corrected. | applied |
| A3 | map; notes | `independent-pronouns`, `reference-tracking-yango` | major | *yango* (rank 7, the inanimate free pronoun) had no A1–A2 teaching; "six free pronouns with an animate/inanimate split" miscounted. **Resolution:** *yango* named in `independent-pronouns`, recognised from A1; count fixed; `reference-tracking-yango` re-described (id and level kept) to its discourse uses. Rank re-checked [V computed]. | applied |
| A4 | map; notes | `future-ko` | minor | -ko- called "the only tense marker before the root", but the contracted progressive -zo- sits in the same slot. **Resolution:** both rows name -zo-; -zo-/-ko- mishearing added as a typical error. | applied |
| A5 | notes | `alphabet-and-spelling-aloud`, `preposition-na`, old §3, old §4.3 | minor | The detached 1sg prefix *na-* in informal writing is homographic with the preposition *na* (rank 2); no learner-facing concept named it and the segmenter was not warned. **Resolution:** added to both entries, the script notes (now `phonology/ln.md`, Sound and spelling) and the segmenter caveat (now `frequency/ln.md`, Build) [I]. | applied |
| A6 | map; notes | `days-and-time-words` | minor | The yesterday/tomorrow word was unnamed; it is *lobí*, with *lelo* for today [I]. **Resolution:** named as citation labels [I]; *lelo* rank 100 [V computed]; the stemmer groups *lobi* under "say", so that rank is not used. | applied |
| A7 | notes | `applicative-el`, `causative-is`, `reversive-ol` | minor | "Vowel harmony variants by root vowel" was unexplained; dictionaries and formal text show ɛ/ɔ harmony variants that Kinshasa spelling neutralises. **Resolution:** one shape in Kinshasa spelling; ɛ/ɔ variants recognition only; grader folds ɛ→e, ɔ→o [I]; checking against Meeuwis 2020 ch. 6 is an owner item (log L10). | applied |
| A8 | notes | header | minor | The notes never said what reference inventory the levels follow. **Resolution:** header "Levels" paragraph added [V-doc map §2.3]. | applied |

Reviewer A's overall view: forms and functions mostly accurate and hedged; no invented Lingala
sentences; phonology claims match APiCS; two errors (A1, A2) would have taught something false,
and both are fixed.

## Reviewer B (pedagogy and completeness)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| B1 | notes; map | old notes §2; map §12 | major | Mastery lines did not match `MasteryRule.swift` (two days; recognition and recall; productive use for grammar; recognition-only by flag). Ten concepts not on the recognition-only list set recognition alone as mastery. **Resolution:** rule restated in the notes ("How the entries prove mastery") [V-doc]; option (a) recognition only for `unmarked-verb-form`, `vocatives-clicks-and-interjections`, `ideophones-and-expressive-words`, `lingala-varieties-lexicon` (map §12 item 1 now 15 ids); option (b) recall and productive items for the other six (log L4). | applied |
| B2 | notes | old notes §2 | major | The feed path was never addressed: no feed format for audio-only items or free responses. **Resolution:** one profile table (G, V, P, F, O, R) mapping item types to evidence on the lesson path and on the feed today, and the list of concepts provable on the lesson path only, raised as an engine dependency (log L5, L15). | applied |
| B3 | notes | C1–C2 entries; A1 phrasing | major | About 25 C1–C2 blocks said only "rubric pass"; `debate-and-persuasion` used "two AI judges"; "experimental label" given as evidence; two A1 criteria not checkable. **Resolution:** profile O defined (morpheme-matched target forms, tagged structural moves, attested forms only, length); no AI judge of Lingala quality; concrete criteria for `debate-and-persuasion`, `narrative-aspect-control`, `oral-storytelling-conventions`, `dual-grammar-control`; A1 criteria matcher-checked. | applied |
| B4 | map; notes | `two-level-tones` edges; `subjunctive-hortative`, `question-intonation` | major | `two-level-tones` gates 40 concepts downstream; tone items wait for native caption audio; typed answers cannot tell the subjunctive from the unmarked form. **Resolution (partly):** release gate written into `two-level-tones`; `subjunctive-hortative` proved productively only in context-forced frames, tone by audio in `grammatical-tone`; relaxing the edges is outside the add-only rule and goes to the owner (log L6). | owner |
| B5 | notes | vocabulary entries; old §4.2 (now `frequency/ln.md`) | major | Balanced v2 is called not commercially clear, yet vocabulary blocks took order and size from it; the "radio-free ranking" was re-weighted inside v2's radio-chosen top 1,000 (overlaps reproduced: 117/150, 379/500). **Resolution (partly):** every vocabulary entry orders by the radio-free ranking; news and science fields re-sourced; caveat written; the true rebuild needs per-source counts not in the repository (log L7). | owner |
| B6 | notes | old §4.6 (now `frequency/ln.md`, Lessons and feed) | major | The V2 lemma targets were owned by no concept (sizes sum to about 705 / 1,005 / 1,345 / 1,875 against 1,000 / 2,000 / 3,000 / 4,500). **Resolution:** sums stated and the remainder of each band assigned to the core-words track, proved per lemma, counted toward the lemma target [V computed]. | applied |
| B7 | notes; map | `yes-no-answers-and-tags` | minor | False [V computed] claim: *ee* is rank 831, not absent; 25 other rank claims correct. **Resolution:** *ee* rank 831 (meaning there unverified), *iyo* absent [V computed]. | applied |
| B8 | notes | old §1 R4, G12, S3 (now the map's coverage block) | minor | The completeness table overclaimed (words-to-avoid note, permission, reading aid). **Resolution:** words-to-avoid note added to `informal-messages`; `ability-and-obligation` names permission; `alphabet-and-spelling-aloud` row names the reading aid and its fade at the start of B1. | applied |
| B9 | map; notes | prerequisites; `everyday-vocab` | minor | Missing prerequisites (`subjunctive-hortative` → `ability-and-obligation`; `respectful-address` → `everyday-transactions`); A1-band function words met late. **Resolution (partly):** `respectful-address` edge added; function words glossed as chunks in `everyday-vocab`; the `subjunctive-hortative` edge not added because it would extend the tone chain of B4, so it waits on the owner's B4 decision (log L3). | owner |
| B10 | map | implementation list | minor | Thin can-do coverage for cando.a2.listening, cando.a2.reading, cando.c1.reading; phonology can-dos served only by self-assessed concepts. **Resolution (partly):** can-do ids added to five rows; scored audio-choice items for `tone-in-connected-speech`, `prosody-for-precision`, `emphatic-prosody`; substitutions against the proposal settled in log L8. | applied |
| B11 | notes; map | A1 entries; map §13 item 3 | minor | A1 items depend on conversational captions that do not exist yet. **Resolution:** interim attested sources named (FSI *Lingala Basic Course*, PD in the US [I]; African Storybook Lingala, CC BY 4.0 [V-doc]); `yes-no-answers-and-tags` joins the base set only with items on both paths. | applied |
| B12 | notes | old §4.2, §4.7 (now `frequency/ln.md`) | minor | Licences correct at the source, but the database-right caveat (Medium confidence) was dropped and the MMS output restriction stated as fact. **Resolution:** caveat restored, band shares not ranks in payloads; MMS restriction labelled a conservative judgement (log L12). | applied |

Reviewer B confirmed: `validate.py` passes (218, 202 counted); 218 blocks in map order with
matching level and category; no invented Lingala sentences; WAXAL CC BY-SA 4.0 and the companion
licences correct at the source; share-alike reasoning broadly right.

**Totals:** 20 findings (A 8, B 12): 17 applied, 3 owner (B4, B5, B9, all major or minor, none a
blocker), 0 rejected.

## Disagreement log

Every point where the two reviewers' findings interact, every place where the resolver did not
take a finding exactly as proposed, and every item the interim review left open. Interim log
rows D1–D12 are L1–L12; the interim verdict's open items O1–O11 are L13–L21 (or point to the row
that already holds them). Status is `resolved` or `owner`; every `owner` row is also in the map's
"Judgement calls to verify".

| # | topic | reviewer A | reviewer B | resolution | reason | status |
|---|---|---|---|---|---|---|
| L1 | Subjunctive evidence (A2 against B4; interim D1) | The subjunctive is spelt like the unmarked form, and like -í only with vowel-final roots | Typed answers cannot tell the subjunctive from the unmarked form | Both applied: productive evidence comes from frames where the subjunctive's spelling differs from -ko-, -í (consonant-final roots) and the infinitive; tone is proved by audio in `grammatical-tone` | The two findings are consistent; APiCS 60-173 re-read [V] | resolved |
| L2 | *yango* early (A3 against B9; D2) | Name *yango* in A1 `independent-pronouns` | Gloss A1-band function words as chunks in `everyday-vocab` | Both applied | No conflict | resolved |
| L3 | `ability-and-obligation` prerequisite (B9 against B4; D3; O2) | — | B9: add `subjunctive-hortative` as a prerequisite; B4: the tone chain already holds 40 concepts | Edge not added; the "must" frame is a chunk at A2 and its subjunctive is proved in `subjunctive-hortative` | Adding it would extend the tone chain; it can be added at no cost once the owner settles L6 | owner |
| L4 | B1 option per concept (D4) | — | (a) recognition only, or (b) recall and productive items | (a) for `unmarked-verb-form`, `vocatives-clicks-and-interjections`, `ideophones-and-expressive-words`, `lingala-varieties-lexicon`; (b) for the other six | Spelling or audio makes typed production meaningless for the four *(judgement)*; FE-21 for the third grammar id is L13 | resolved |
| L5 | Feed clause per entry (B2; D5) | — | A "Feed:" clause in each entry, or one table | One table plus per-category default profiles | Meets the gap without 218 bespoke clauses; per-concept feed formats are left to authoring | resolved |
| L6 | Tone-chain fix (B4; D6; O2) | — | Release gate, or relax the `two-level-tones` edges | Release gate written into the notes; edge relaxation needs the owner | The session could only add prerequisites; the owner chooses gate or relaxation | owner |
| L7 | True radio-free ranking (B5; D7; O4) | — | Recompute from full per-source counts | Wording and sourcing fixed; recompute not possible today | Raw per-source counts are not in the repository [V computed: `ios/tools/frequency/ln/data/` listing]; owner to rebuild with `build_ln_frequency.py` minus the radio input, or re-transcribe the radio with Omnilingual ASR after measuring its WER | owner |
| L8 | Can-do additions (B10; D8) | — | cando.a2.listening on `mobile-money-and-online-transactions`; cando.c1.reading on `political-speech-register` | Mobile money got cando.a2.reading (SMS and app text); cando.c1.reading went to `synthesis-of-sources` | Political speech is heard, not read *(judgement)* | resolved |
| L9 | Experimental concepts and level-up (B3; D9; O3) | — | Give concrete criteria, or keep `oral-storytelling-conventions` and `dual-grammar-control` out of level-up until native judgement exists | Concrete machine-checkable criteria written | Changing what counts for level-up is an engine and owner decision | owner |
| L10 | *lobí* / *lelo* and extension harmony (A6, A7; D10, D11; O7) | Name *lobí*/*lelo*; describe the ɛ/ɔ harmony variants | — | Named as citation labels and recognition-only notes [I] | No reference grammar was read; Meeuwis 2020 (about €150) or a dictionary read at the source would settle both | owner |
| L11 | *yango* "that is why" links and the *te*/*ete* split (A1, A3; notes open item 15) | — | — | Kept as [I] with APiCS where read | Meeuwis 2020 would settle them | owner |
| L12 | MMS outputs (B12; D12; O5) | — | Uncertain whether a weights licence binds outputs | Labelled a conservative judgement; radio counts kept out of the shipped ranking | A legal view is needed only if the v2 radio ranks are wanted commercially | owner |
| L13 | Recognition-only ids and FE-21 (B1; O1) | — | — | Map §12 item 1 lists 15 ids | The bundle's `recognitionOnlyIds` must carry them and FE-21 must exempt `past-distinctions`, `formal-morphology-recognition`, `unmarked-verb-form`; until then the engine asks recall | owner |
| L14 | Engine dependencies for the feed (B2, B3; O3) | — | — | Lesson-path-only list in the notes | Audio-choice quick checks, the mediation format (g) and Talk/Text scene cards are engine work | owner |
| L15 | `yes-no-answers-and-tags` (O6) | — | — | Yes words, tag *té?* and answers to negative questions kept as [I]; items wait for attested exchanges | No source read covers them | owner |
| L16 | Finer pasts and tone in connected speech (O7) | — | — | Held at B2 recognition and *(judgement)* | Meeuwis 1995 and 2020 not read; purchase is an owner decision | owner |
| L17 | TTS tone check (O8) | — | — | Tone items use caption audio only | Whether the ElevenLabs Lingala voice produces the subjunctive's high prefix is not measured | owner |
| L18 | `docs/curriculum/README.md` says `ln.md` fails `validate.py` (O9) | — | — | Not edited (outside this session's files) | It passes (218 concepts) [V computed]; the README's owner should correct it | owner |
| L19 | Migration to the standard (O10) | — | — | Done on 9 December 2026: five files per `docs/languages/STANDARD.md` | This file, `notes/ln.md`, `phonology/ln.md`, `frequency/ln.md` and the map's coverage block | resolved |
| L20 | No native review; attestation gate (O11) | — | — | Every Lingala label is [I] except where tagged; idiom, proverb, slang, collocation and false-friend items wait for the attestation gate (map §12 item 2) | AI-only rule; the gate is engine work | owner |
| L21 | Conversation data (notes open item 8) | — | — | Market and kin vocabulary ranks are placeholders; survival items taught at their concept's level | No corpus has conversation; Okiri captions are the only route | owner |

## Verdict

**PASS WITH OWNER ITEMS.** No blocker was raised. The two majors that would have taught
something false (A1, A2) are fixed after re-reading the APiCS examples at the source. The three
`owner` outcomes (B4, B5, B9) are majors or minors whose remaining part needs an owner decision
or engine work; none is a blocker and no concept is pending. The log has no `open` row.

## Post-review changes (migration)

Changes made at the migration to `docs/languages/STANDARD.md` (9 December 2026), which neither
reviewer saw:

1. **Map:** a `## Completeness checklist` section with one ```` ```coverage ```` block (every
   §3.3 domain, 24 `shared:` rows for the shared ids the map realises under Lingala-specific ids
   or leaves out, 5 `specific` rows), built from the old notes' §1 and the map. Domain
   placements that are new judgements, not in the old §1 table: `g-anteriority-past` marked
   `late:` (the past before the past is in `past-distinctions`, B2 recognition);
   `g-future-anteriority` mapped to `time-and-purpose-clauses` and `present-perfect-i` with "no
   future-perfect form in the sources read" [I]; `g-adverbs` mapped to `degree-words` and
   `duration-frequency-and-since` with "no adverb-forming morphology" [I]; `g-literary-forms`
   and `g-nonfinite-advanced` say "no literary tenses" and "no participles" [I];
   `g-core-irregular-verbs` says verb morphology is regular [I]; `shared:professional-writing-register`
   is `n/a` (as in the old V1 row). No concept was added: every domain has a concept or a true
   `n/a`.
2. **Map:** a `## Judgement calls to verify` section listing every `owner` row of the log above,
   and a header paragraph recording the migration. No concept id, level, category,
   prerequisite or description changed; `validate.py` still reports 218 concepts, OK.
3. **Notes (`notes/ln.md`):** re-cut to the five standard fields. Added content: a **Use** line
   for the 42 vocabulary and 16 pronunciation entries; a learner **Pitfalls** line for the 42
   vocabulary entries, the 16 pronunciation entries and 30 phrasing and register entries whose
   register boundary was thin ("none", "deference"); and a **Sources** field for all 218
   entries, built from the map §6 row's source column with evidence tags (APiCS rows as [V-doc
   map]; judgement-only and CEFR-only rows as [I]). All added Use and Pitfalls lines are [I]
   unless tagged; none adds a Lingala sentence (single forms only).
4. **Phonology (`phonology/ln.md`):** new file from the old notes §3, the 16 pronunciation
   blocks and map §10, with IPA tables citing APiCS; APiCS datapoints 60-118, 60-120, 60-121,
   60-122, 60-123 and 60-103 re-read at apics-online.info today [V]. Added: the speech technology
   notes on numbers, loanwords and spelling variation ("not measured" where unmeasured).
5. **Frequency (`frequency/ln.md`):** new file from the old notes §4. The WAXAL card and the CC
   BY-SA 4.0 legal code were re-read today with curl [V]; the primary (WAXAL, CC BY-SA 4.0) passes
   the licence rule and is kept; version pin added (HF commit `5f4d8ca2…`, card 2.0.0, README
   MD5). Added: proposed band edges `[1000, 2000, 3000, 4500, 6000]` *(judgement, from map §9)*
   and short Build and Lessons-and-feed paragraphs (language-specific tokenisation, hand-pinned
   lists, feed pre-teaching) drawn from `docs/lingala-frequency.md` [V-doc] and [I].
6. **This file:** re-cut to the standard tables; outcomes mapped as above; interim open items
   became `owner` rows L3, L6, L7, L9–L18, L20, L21.

## Post-migration check (reviewer C)

**Scope and method.** An independent third AI check (workflow reviewer C, 9 December 2026;
lens: linguistic accuracy and evidence honesty) of only the material listed in "Post-review
changes (migration)" above, which neither Reviewer A nor Reviewer B saw. Read: STANDARD §2
ground rules; the map's coverage block (all rows) and "Judgement calls to verify"; every
migration-added **Use** and **Pitfalls** line of `notes/ln.md` (42 vocabulary, 16
pronunciation, 30 phrasing and register entries: 118 lines, found by diffing against the
interim notes of commit `c5a1683`); the whole of `phonology/ln.md`; the whole of
`frequency/ln.md`. No reference grammar was opened; claims about Lingala were checked against
the map's own rows and APiCS citations [V-doc map] and reviewer C's knowledge [I]. No native
speaker was involved.

**What was confirmed without change.**
- **Frequency primary unchanged:** WAXAL `lin_asr` stays the primary. Re-checked with curl
  today: https://huggingface.co/datasets/google/WaxalNLP/raw/main/README.md HTTP 200, MD5
  `2a8ef87ced035e42e7e2560abb5a84eb` (identical to the pinned value), ASR provider row
  "Digital Umuganda | Fula, Lingala, … | `CC-BY-SA-4.0`", "Current Version: 2.0.0", "Last
  Updated: 03/2026"; HF API commit `5f4d8ca24f2b9d168b2ee545f1febaaff4b40580`, tags
  `license:cc-by-sa-4.0`, `license:cc-by-4.0`; CC BY-SA 4.0 legal code HTTP 200 [V,
  2026-12-09]. `commercial_use: yes` with `share_alike: yes` is accurate: CC BY-SA 4.0 has no
  NonCommercial element; the share-alike consequences in "Licence obligations" are stated, and
  the MMS NonCommercial question is honestly labelled a conservative judgement.
- **Phonology:** the vowel, consonant and tone tables agree with the APiCS values the file
  quotes (three heights, no nasal vowels, no schwa, only simple onsets, two-level tone with
  analysable contours, polar questions by intonation only). The file gives **no concrete
  minimal pair** other than APiCS ex. 60-173 (*ná-li-a* / *na-li-á*, re-read at the source by
  the resolver [V]); every other "minimal pair" line is a label ("HH, HL, LH, LL", "prefix-tone
  only", "variety pairs") with an attested-items-only rule, so nothing needed replacing.
- **Coverage block:** the new placements (`g-anteriority-past` late, `g-future-anteriority`,
  `g-adverbs`, `g-literary-forms`, `g-nonfinite-advanced`, `shared:professional-writing-register`
  n/a) are honest and tagged; no concept was added, so there is no new concept to level-check.
- **Spot-checked and correct** [I unless tagged]: numerals after the noun (`numbers-time`);
  one word for yesterday and tomorrow, tense decides (`days-and-time-words`); one word for
  hand/arm and finger/toe (`body-vocab`, APiCS F112–114 [V-doc map]); rain "falls/hits"
  (`weather-nature-vocab`, F65 [V-doc map]); state verbs in -í (`feelings-vocab`); habitual
  -aka for routines (`daily-routine-vocab`); one verb for hear/feel/smell (`common-verbs`);
  *elamba* cloth/clothes (`clothing-vocab`); *mwâ* before the noun (`word-building`); direction
  in the motion verb (`travel-directions-vocab`); sex-neutral kin terms (`family-vocab`); the
  16 pronunciation Use/Pitfalls lines other than `question-intonation`; the 30 phrasing and
  register Pitfalls other than the two below. None adds a Lingala sentence.

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| C1 | notes; phonology | `question-intonation` (Pitfalls; Common errors) | minor | Wrong native-language error claim: fr and es were said to expect inversion, do-support or a particle and miss melody-only questions, but spoken French and Spanish (and pt-BR) also mark yes/no questions by intonation. **Fix:** the claim is now en only; fr, es, pt-BR keep only the tone-override risk [I]. | applied |
| C2 | notes | `narrating-with-tense-shifts` (Pitfalls) | major | False claim about Lingala: said the unmarked form is "natural" where learners overuse -ákí in narrative, but the map defines the unmarked form as an unconditional future (B2, recognition only). **Fix:** rewritten from the map row: habitual or progressive for background, -í for results that matter now [V-doc map; I for the error]. | applied |
| C3 | notes | `sequencing-a-story` (Pitfalls) | minor | Unsupported claim that Lingala "chains clauses or uses juxtaposition" instead of "then" sequencers, attributed to en and fr learners; no source read supports it. **Fix:** replaced by a neutral pitfall (events without time links; random tense switching) [I]. | applied |
| C4 | notes | `health-vocab` (Pitfalls) | minor | Misleading: called "have" for pain an error, but Lingala "have" is "be with" and is a normal pain frame; the trap is missing the experiencer pattern. **Fix:** reworded to "using only the 'be with' frame and missing the experiencer pattern" [V-doc map; I for the error]. | applied |
| C5 | notes | `home-vocab` (Pitfalls) | minor | Native-language error mis-stated: French marks the spoken plural mainly on the article, so the French-native risk is leaving the loan unmarked (or writing -s), not saying an -s. **Fix:** reworded [I]. | applied |
| C6 | map | coverage `g-core-irregular-verbs` | minor | Overclaim: "verb morphology is regular" stated flatly. **Fix:** "largely regular (no irregular conjugation classes are claimed) [I]". | applied |
| C7 | frequency | Targets and bands; Lessons and feed | nit | Migration duplicated the "Cumulative receptive targets" lead-in and the sentence on level-up bands. **Fix:** duplicates removed; no content lost. | applied |
| C8 | frequency; notes | Sources (Leipzig rows); notes final source list | nit | Stale reference `notes/sw.md` §4.2: the Swahili notes were migrated and the Leipzig check now lives in `docs/curriculum/frequency/sw.md`, Sources table. **Fix:** references updated. | applied |

**Totals (reviewer C):** 8 findings (1 major, 5 minor, 2 nits): 8 applied, 0 owner, 0
rejected. No concept id, level, category or prerequisite changed; no new owner item, so the
map's "Judgement calls to verify" is unchanged. No owner row of the log asked for this check
(the migration itself is L19, already resolved), so no row needed closing.

## Evidence pass (sources fetched)

Evidence pass of 9 December 2026 (WebFetch and curl through the agent proxy). Only claims the
fetched text states were tagged; APiCS claims already tagged [V-doc map] (read through the CLDF
export) were left as they are. The APiCS value-set pages fetched were 60-17, 60-18, 60-43, 60-51,
60-90, 60-103, 60-118, 60-120, 60-121, 60-122, 60-123, 60-315, 60-321, 60-327, 60-328 and 60-333.

| # | source | URL | result | claims checked | upgraded | corrected |
|---|---|---|---|---|---|---|
| 1 | APiCS Online, Lingala contribution page | https://apics-online.info/contributions/60 | fetched 2026-12-09 | author, CC BY 4.0, variety, consonant and vowel chart (five vowels /i e a o u/ listed) | 0 | 0 |
| 2 | APiCS example 60-173 | https://apics-online.info/sentences/60-173 | fetched 2026-12-09 | subjunctive high tone on na- against -í (existing [V]) | 0 | 0 |
| 3 | APiCS example 60-135 | https://apics-online.info/sentences/60-135 | fetched 2026-12-09 | complementiser te (existing [V]) | 0 | 0 |
| 4 | APiCS value sets (16 pages) | https://apics-online.info/valuesets/60-51 and the others listed above | fetched 2026-12-09 | F103, F118, F120-F123 (existing [V]); F51, F315, F327, F328, F333 (new tags); F17, F18, F43, F90, F321 read, no new tag | 7 | 1 |
| 5 | WAXAL dataset card | https://huggingface.co/datasets/google/WaxalNLP/raw/main/README.md | fetched 2026-12-09 | licence metadata, Lingala provider row, version 2.0.0, "Last Updated: 03/2026" (existing [V], confirmed) | 0 | 0 |
| 6 | CC BY-SA 4.0 legal code | https://creativecommons.org/licenses/by-sa/4.0/legalcode.en | fetched 2026-12-09 | s3(b), s4, no NonCommercial element (existing [V], confirmed) | 0 | 0 |
| 7 | FLEURS card | https://huggingface.co/datasets/google/fleurs/raw/main/README.md | fetched 2026-12-09 | `license: cc-by-4.0`, ln_cd label (existing [V], confirmed) | 0 | 0 |
| 8 | FineWeb-2 card | https://huggingface.co/datasets/HuggingFaceFW/fineweb-2/raw/main/README.md | fetched 2026-12-09 | `license: odc-by`, ODC-By v1.0 plus CommonCrawl Terms of Use sentence, lin_Latn config (existing [V], confirmed) | 0 | 0 |
| 9 | ODC-By 1.0 | https://opendatacommons.org/licenses/by/1-0/ | fetched 2026-12-09 | s3.1 "explicitly include commercial use", s4.2, s4.3 (existing [V], confirmed) | 0 | 0 |
| 10 | CSRC card | https://huggingface.co/datasets/BantuLanguagesInitiative/CSRC/raw/main/README.md | fetched 2026-12-09 | CC BY 4.0 original and repackaged (existing [V], confirmed) | 0 | 0 |
| 11 | MMS model card | https://huggingface.co/facebook/mms-1b-all/raw/main/README.md | fetched 2026-12-09 | `cc-by-nc-4.0` (existing [V], confirmed) | 0 | 0 |
| 12 | Omnilingual ASR model card | https://huggingface.co/facebook/omniASR-CTC-1B/raw/main/README.md | fetched 2026-12-09 | Apache-2.0 model and code, CC-BY-4.0 corpus (existing [V], confirmed); Lingala support not stated on the page | 0 | 0 |
| 13 | omnilingual-asr GitHub LICENSE | https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/LICENSE | fetched 2026-12-09 (earlier HTTP 429 gone) | Apache License 2.0 text | 2 | 0 |
| 14 | FrequencyWords Lingala list | https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/ln/ln_50k.txt | fetched 2026-12-09: HTTP 404 (file does not exist, confirms the file's claim) | no Lingala list | 0 | 0 |
| 15 | Universal Dependencies front page | https://universaldependencies.org/ | fetched 2026-12-09 | no Lingala entry in the language list | 2 | 0 |
| 16 | Leipzig Corpora Collection (Lingala download page) | https://wortschatz.uni-leipzig.de/en/download/Lingala | unreachable: anti-bot challenge page ("Making sure you're not a bot") | licence not checked, stays [I] | 0 | 0 |

Upgrades (12 new `[V ...]` tags): `notes/ln.md` `present-perfect-i` Use (F51), `future-ko` Use
(F328), `variety-pronunciation` Form (F327 and F333, 2 tags), `broadcast-and-church-register` Use
(F315); `ln.md` §1 "The variety" paragraph (F327, F328 and F315, 2 tags, previously untagged);
`frequency/ln.md` UD treebank claim (2 places) and omnilingual-asr GitHub LICENSE (2 places,
previously "not read, HTTP 429"). The two LICENSE and two UD tags replace "not read" and [I] text.
No tag was downgraded; the existing [V] re-reads of APiCS 60-103, 60-118, 60-120 to 60-123, 60-135
and 60-173 and every [V] licence in the frequency file match the fetched text.

| # | file | concept or section | before | after | source |
|---|---|---|---|---|---|
| 1 | notes/ln.md | `future-ko` Use | "In formal Lingala -ko- also marks the present" | "In north-western Lingala -ko- also marks the present, under early-twentieth-century missionary prescriptions [V]"; reading that variety as the formal register of news, church and print stays [I] | APiCS F328, https://apics-online.info/valuesets/60-328 |

Note on 60-120: the phonology file's quoted "comment" is the feature description on the page; the
text is as quoted, so no tag changed.

## Q2 spot-check (Fable 5.1, 2026-12-09)

**Q2: 5 sampled, 0 errors, upgrades stand.** Claims upgraded by the evidence pass were listed by diff of the four content files between `d0240afd` and the branch head (10 new `[V]`/`[V-att]` tags, duplicates on one line counted separately); sample = `random.Random("Q2-ln-2026-12-09").sample`, at least 10 % and at least 5. Each cited source was re-fetched by the checker itself with curl (WebFetch was not available in the session); PDFs were read with pdftotext or rendered to images; Wikipedia pages as raw wikitext. Error = the fetched text does not state the tagged claim or the cited section. Gate: at most 5 % errors.

| # | file:line | tag (short) | result | what the source says |
|---|---|---|---|---|
| 0 | `ln.md:186` | [V, apics-online.info/valuesets/60-327 and 328, read 2026-12… | hold | APiCS valuesets 60-327/328 pages |
| 4 | `notes/ln.md:1192` | [V APiCS F327 for north-western Lingala: 7 vowel phonemes, l… | hold | 60-327: 'Northwestern Lingala has 7 vowel phonemes ... less tendency to shift the rounded mid vowel' |
| 5 | `notes/ln.md:1192` | [V APiCS F333 for social variation: the higher the social cl… | hold | 60-333: 'The higher the social class, the more the phonology tends towards French' |
| 7 | `frequency/ln.md:13` | [V Universal Dependencies treebank list, universaldependenci… | hold | universaldependencies.org front page: no Lingala |
| 9 | `frequency/ln.md:158` | [V Universal Dependencies treebank list, universaldependenci… | hold | as [7] |
