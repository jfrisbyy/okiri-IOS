# Lingala (ln) concept map: A1 to C2

**Status:** the complete concept map for Lingala, December 2026. It follows the owner's
decision that **Lingala is in the first launch group** (wave A, `redesign-pass3-notes.md`,
"Owner decisions (8 December 2026, late)"), which names this file as Lingala's A1–C2 map. It
replaces the A1–B1 draft in `lingala-pilot.md` §2 as the source of truth. That draft stays as the
record of how the map started.

**Revision (9 Dec 2026, session 8).** A completeness check against
`docs/curriculum/notes/README.md` §5 (checklist G1–G30, P1–P6, V1–V4, R1–R4, S1–S3) added **11
concepts** (207 → 218). No id was renamed, removed or re-levelled.
- A1: `locative-relational-nouns` (G15), `yes-no-answers-and-tags` (G10), `clothing-vocab`
  (V1), `alphabet-and-spelling-aloud` (P5, S1–S3).
- A2: `quantifiers-and-distributives` (G14), `superlative-and-equality` (G13),
  `duration-frequency-and-since` (G16).
- B1: `reference-tracking-yango` (G28), `false-friends` (V1).
- B2: `science-environment-vocab` (V1), `verb-noun-collocations` (V1, V3).
- Re-described: `everyday-connectors` now names "or" (G17).
- The Implementation list was already in ```` ```concepts ```` blocks and passed
  `validate.py`; §13's stale mention of Swift lines is corrected. The teaching notes for every
  concept are in `docs/curriculum/notes/ln.md`. The §2.3 evidence table and §7 still count the
  207 concepts of 8 December; the 11 additions rest on the frequency counts and judgement named
  in their rows.

**Resolver pass (9 Dec 2026, session 8).** Two AI reviews (`docs/curriculum/reviews/ln.md`).
No concept added, renamed, removed or re-levelled. Re-described: `present-perfect-i` (high
final *-á* on vowel-final roots, APiCS ex. 60-173 re-read), `grammatical-tone`,
`subjunctive-hortative` and §10.2 (the tone pairs as ex. 60-173 shows them; short
complementiser *te*, ex. 60-135), `independent-pronouns` (*yango*), `reference-tracking-yango`
(discourse uses only), `future-ko` (*-zo-* shares the slot), `days-and-time-words` (*lobí*,
*lelo*), `ability-and-obligation` (permission), `alphabet-and-spelling-aloud` (reading aid and
its fade), and four rows now marked recognition only (§12). Prerequisite added:
`respectful-address` → `everyday-transactions`. Can-do ids added to five rows.

**Migration (9 Dec 2026, session 8).** Moved to `docs/languages/STANDARD.md`: this map gains
"Judgement calls to verify" (the owner rows of the review log) and "Completeness checklist" (the
```` ```coverage ```` block, from the notes' old completeness table). The notes are now
`docs/curriculum/notes/ln.md` (one entry per concept, five fields), with the pronunciation notes in
`docs/curriculum/phonology/ln.md` and the frequency plan in `docs/curriculum/frequency/ln.md`. No
concept was added, renamed, removed, re-levelled or re-described; the coverage notes and their
tags are listed in the review file's "Post-review changes (migration)".

**What this is.** For each CEFR level: what a learner can do (with Kinshasa settings), the
concepts that level needs, and for each concept its id, category, description,
prerequisites and source. Then the vocabulary targets, the pronunciation inventory for the
pronunciation card, contrast notes for English and French natives, the validation of the
graph, and the Implementation list.

**What this is not.**
- **It is not a translation of the French map.** It was worked out from Lingala's own grammar
  and usage (`launch-languages.md` §3.1). Where a communicative target is identical, the
  French id is reused so that analytics compare like with like (`introducing-yourself`,
  `numbers-time`, `debate-and-persuasion`). Grammar and pronunciation ids are Lingala's own.
- **It contains no Lingala content.** Morphemes and particles (*ko-*, *-ákí*, *té*, *ya*,
  *ndé*) appear only as grammar labels, as the French taxonomy names *ne… pas*. There are no
  Lingala example sentences. Where an example would help, the row cites an APiCS example
  number instead.
- **It has not been checked by a Lingala speaker or linguist, and none is planned for now**
  (owner decision: no native or volunteer reviewers). I am not a Lingala speaker. Every
  Lingala-specific claim is tied to a source in its row or marked *(judgement)*.

**How to read it.**

| Section | What it holds | Time |
|---|---|---|
| §0 | Summary: counts, what changed in A1–B1, weakest areas | 5 min |
| §1 | The basis: decisions followed, variety, ids, where the map lives | 3 min |
| §2 | Sources, this map's own evidence, and how strong each level is | 5 min |
| §3 | Can-do (CEFR, language-neutral) | 2 min |
| §4 | Summary across levels | 2 min |
| §5 | Changes from the pilot draft, including every "(verify)" row | 5 min |
| §6 | Level by level: can-do in Kinshasa settings, concepts, tables | reference |
| §7 | Where each B2–C2 theme lives (focus, extensions, aspect, register, proverbs, discourse, argument, media, mediation, code-switching) | 3 min |
| §8 | Code-switching with French: when it is natural and when it is not | 3 min |
| §9 | Vocabulary targets, and the corpus limits behind them | 4 min |
| §10 | Pronunciation inventory for the pronunciation card | 5 min |
| §11 | Contrast notes for English and French natives | 5 min |
| §12 | Proving content and grading notes specific to this map | 2 min |
| §13 | Validation of the graph | 1 min |
| §14 | Sources | reference |
| Late | Judgement calls to verify; Completeness checklist (coverage block) | reference |
| Last | Implementation list | reference |

---

## 0. Summary

**218 concepts** (207 before the session-8 revision): 47 at A1, 44 at A2, 37 at B1, 43 at
B2, 29 at C1 and 18 at C2. All five `GapCategory` values and the `Concept` schema are used unchanged.

**A1–B1 refined, not rewritten.** The pilot draft's 108 concepts are all kept except one,
which is split. The refinement, from sources read for this map (§2.2):
- **11 concepts added** where APiCS or the WAXAL transcripts show something learners need
  early: possessives with pronouns (which take *na*, not *ya*), the associative *ba-*, degree
  words, "we with Marie" for "Marie and I", open and close *e* and *o*,
  the contractions of everyday speech, vocatives and clicks, "also" focus, reduplication,
  experiencer constructions, and fillers.
- **Errors fixed.** The draft would have taught *ya* for pronoun possessors, where the default
  is *na*; it did not say that *na* never joins clauses; it described the
  prohibitive vaguely; it named only *ndé* as a highlighter; and it listed formal object
  prefixes that no source read here supports. All are corrected (§5).
- **Of the draft's 15 "(verify)" points, 6 are resolved from APiCS examples or WAXAL counts,
  6 are partly resolved, 2 stay open and 1 is withdrawn** (§5.1). The open parts are now
  marked *(judgement)*. The withdrawn claim, formal object prefixes, is no longer taught.
- `focus-nde-and-verb-doubling` is split into `focus-nde` (B1) and `verb-doubling-focus`
  (B2). No content used the old id.

**B2–C2 are new: 41 + 29 + 18 concepts.** They cover:
- complex clauses and focus;
- extension stacking and lexicalised extensions;
- aspect nuance;
- register: broadcast and church Lingala against Kinshasa street Lingala, youth registers
  including Indoubil;
- proverbs and idioms as a graded category;
- discourse and narrative;
- argumentation;
- news Lingala;
- mediation, including French-to-Lingala go-between work;
- code-switching norms.

§7 maps each theme to its concepts.

**Sources.**
- **Read for this map:**
  - the APiCS Lingala dataset (Meeuwis's feature values, comments and 205 glossed examples
    for Kinshasa Lingala), via the CLDF export;
  - a 1,600-utterance sample of WAXAL's spontaneous Kinshasa-style transcripts (43,693
    tokens), for usage counts [M].
- **Named but not read:**
  - Meeuwis 2020 (chapter topics only, via Kunzmann 2022);
  - Meeuwis 1995, 1997 and 2001;
  - Bokamba 1988;
  - Meeuwis & Blommaert 1994, 1998;
  - Guthrie & Carrington 1988;
  - the FSI course;
  - the youth-language literature.
- **Everything else is marked *(judgement)*.**

**Weakest areas, honestly** (§2.3 has the counts):
1. **C1 and C2 rest mostly on judgement.** 30 of 47 concepts at C1–C2 have no source
   beyond my judgement or a CEFR target. Proverbs, idioms, ideophones, humour, the
   language of songs, ceremony speech and political speech have **no source read at all**.
   I found no published Lingala CEFR description to check against.
2. **Youth language (Indoubil and its successors)** is documented in the sociolinguistic
   literature I can cite only from memory. No lexicon is available to Okiri. It is placed
   at C1 as recognition only, and generated items must use attested forms only (§12).
3. **The finer tense system** (recent and remote past, past habitual, the tonal tense
   distinctions) is in Meeuwis 1995, which was not read. It is held at B2 as recognition.
4. **Formal-register morphology** (the full class concord of news and church Lingala) is
   attested as existing (APiCS F328), but no source for its forms was read (Guthrie &
   Carrington would be one). B2 is recognition; production waits for C1.
5. **Time words, "must", "never" and "no longer"** at A1–A2 are still judgement: no
   source read covers them, and WAXAL's picture descriptions do not use them.
6. **Vocabulary above about 5,000 lemmas cannot be ranked from today's corpora** (§9). The
   C1 and C2 targets are planning numbers only.

The cheapest fix for weaknesses 3, 4 and 5 is still **Meeuwis 2020** (about €150,
`lingala-pilot.md` §1, owner decision 4). Weaknesses 1 and 2 need native judgement, which
the owner has ruled out for now. Until either exists, everything above B1 is labelled
experimental, as `lingala-pilot.md` §5.3 requires.

---

## 1. The basis

**Decisions this map follows**
- **Concept maps are not translations of French** (`launch-languages.md` §3.1). Each concept is
  derived from a Lingala form or a communicative need. A shared id is used only where the
  target is the same.
- **Lessons are generated per concept and pass automatic checks** (`redesign-pass3-notes.md`,
  "Lessons are generated, not hand-built per language"). The map is the only fixed backbone.
  Each description therefore has to be precise enough to generate from, and each grammar
  concept needs a morpheme-level matcher (`lingala-pilot.md` §8.2).
- **No native or volunteer reviewers for now.** Quality comes from automatic checks, learner
  reports and the improvement loop. So every claim carries its source, and teaching cards
  cite the source they rest on (`lingala-pilot.md` §2.8).
- **The target is everyday Kinshasa Lingala, with tone taught through audio.**
  - Spelling has no tone marks. Tone is never tested by typing; tone concepts are proved by
    listening.
  - The formal register of news, church and print is B1 recognition. It becomes B2
    comprehension and is produced only at C1–C2, in prepared texts.
- **Pronunciation concepts stay outside the level-up rule (D8),** as in French.

**The variety.** Kinshasa (south-western) Lingala, as covered by Meeuwis 2020 and the APiCS
dataset. The north-western, missionary-influenced variety differs in having seven vowels,
fuller class concord and *-ko-* for the present (APiCS F327, F328 [V, apics-online.info/valuesets/60-327 and 328, read 2026-12-09]). Broadcast news "mostly"
uses that other variety (APiCS F315 [V, apics-online.info/valuesets/60-315, read 2026-12-09]). The grader accepts both forms wherever they differ
(`lingala-pilot.md` §8.1).

**Ids.**
- Kebab-case, unique within `ln`, permanent once content uses them.
- 80 ids are shared with the French map because the communicative target is identical
  (the list is in the Implementation list, companion change 6). A shared id can sit at a
  different level, with different prerequisites, in each language. Stores are keyed by
  language (`LanguageKeyed`), so a shared id never mixes two languages' evidence.
- Grammar ids are Lingala-specific (`negation-te`, `possessive-na-pronoun`).

**Where it lives.**
- A per-language bundle loaded by language code (`language-expansion.md` §4.4, "Curriculum
  data"), not `ConceptTaxonomy.swift`.
- `capabilities.conceptMap` stays false for Lingala until A1 has proving content.

---

## 2. Sources and evidence

### 2.1 Source keys

| Key | Source | Status for this map |
|---|---|---|
| **APiCS Fn** / **ex. 60-n** | Meeuwis 2013, APiCS Lingala dataset 60: feature *n*; glossed example 60-*n* | **Read** for this map: feature values and comments from `values.csv`, and all 205 Lingala examples from `examples.csv` of the CLDF export |
| **B&M09** | Brisard & Meeuwis 2009, the *-í* form | Argument read as summarised in APiCS F51 and example 60-67 |
| **WAXAL sample [M]** | 1,600 `lin_asr` train transcripts from WAXAL (Diack et al. 2026), fetched through the Hugging Face datasets-server rows API, 43,693 tokens | **Measured** for this map: counts of forms, by regular expression over lower-cased text |
| **M20 ch. n** | Meeuwis 2020, chapter *n* | Topic known from Kunzmann 2022's review; **content not read** |
| **M95, M97, M01** | Meeuwis 1995 (tenses), 1997 (imminence and volition), 2001 (tense and aspect) | Not read |
| **M&B94, M&B98** | Meeuwis & Blommaert 1994, 1998 (code-switching) | Not read |
| **Bok88** | Bokamba 1988 (code-mixing) | Not read |
| **G&C88** | Guthrie & Carrington 1988 (north-western orientation likely) | Not read |
| **FSI** | *Lingala Basic Course*, 1963 | Catalogue and front matter only |
| **K&M04, Nas14, Nas15, Ses90** | Youth-language studies (§14) | Citations recalled, not read |
| **CEFR** | A CEFR communicative target, as in the French map | — |
| **lingala-pilot §n** | Measurements and decisions in `lingala-pilot.md` | As stated there |
| **(judgement)** | My judgement | Unsupported by any source read |

### 2.2 What this map checked that the draft could not

**APiCS examples.** The draft cited APiCS feature values. This map also read the 205 glossed
examples and Meeuwis's comments on them. They settle several "(verify)" points (§5.1) and
add points the draft lacked:
- the high tone on the subject prefix that marks the subjunctive;
- tone minimal pairs;
- *na* before pronoun possessors;
- *ya* not changing with noun class;
- how colours are named;
- the past progressive;
- the prohibitive;
- the noun highlighter;
- verb doubling;
- "also" focus;
- the inclusory "we with Marie";
- the associative *ba-*;
- reduplication;
- the unmarked verb form's future reading.

**WAXAL usage counts [M].** In the 1,600-utterance sample:

| Observation | Count | Used in |
|---|---|---|
| Short copula against the full form (third person singular inanimate) | 1,865 vs 651 | `copula-to-be`, `spoken-contractions` |
| Contracted progressive (subject prefix + *-zo-*) | 802 | `progressive-be-ko` |
| Short against full "and/also" | 735 vs 46 | `spoken-contractions`, `formal-register` |
| Short against full "because/for" | 52 vs 7 | `spoken-contractions`, `formal-register` |
| Noun + *na* + pronoun against *ya* + pronoun | 443 vs 5 | `possessive-na-pronoun` |
| *ndé* highlighter | 161 | `focus-nde`, `clefts-and-highlighters` |
| *nanu* ("still, yet") | 12, of which 7 have *té* within six words ("not yet") | `indefinites-and-negation`, `aspectual-auxiliaries` |
| *mwâ*, most often before a noun | 187 | `degree-words`, `word-building` |
| *sókí* ("if", "whether") | 82 | `if-clauses`, `reported-questions-and-commands` |
| French *mais* against Lingala "but" | 20 vs 366 | `everyday-connectors`, `argument-connectors` |
| Habitual *-aka* verb forms | 362, of which 74 are "they call it …" | `habitual-aka` |
| A reversive "open" verb | 11 | `reversive-ol` |

Picture descriptions are a narrow genre: present tense, few time words, no past narrative. So
WAXAL can attest forms, but not their absence.

### 2.3 How strong each level is

| Strongest evidence | A1 | A2 | B1 | B2 | C1 | C2 | Total |
|---|---|---|---|---|---|---|---|
| Cites a source read for this map (APiCS values or examples, B&M09 via APiCS) or a WAXAL count [M]. Above B1 this usually supports the phenomenon, not its placement | 31 | 28 | 20 | 26 | 9 | 4 | 118 |
| Rests on a named source whose content was not read (Meeuwis 2020 chapter topics, M95, M97, Bok88, M&B, FSI, youth-language studies) | 1 | 1 | 2 | 2 | 4 | 0 | 10 |
| A CEFR communicative target with no Lingala-specific claim | 6 | 7 | 10 | 4 | 1 | 1 | 29 |
| My judgement only | 5 | 5 | 3 | 9 | 15 | 13 | 50 |
| *Any part marked (judgement)* | 12 | 9 | 9 | 29 | 27 | 16 | 102 |

**Reading the table.**
- A1–B1 rest mostly on sources read for this map.
- From B2 up, the share resting on judgement rises steeply. At C1 and C2 most concepts are
  judgement or CEFR targets with Lingala settings.
- Where a C1 or C2 row cites APiCS, the citation shows the phenomenon exists (formal concord,
  social variation). It does not support the level or the teaching description.
- No Lingala-specific CEFR description, exam or functional syllabus was read. Bokamba &
  Bokamba 2004 has one, but it was not obtained.
- **C1/C2 generated content must not be labelled C1/C2-quality** until a native speaker has
  judged a sample (`lingala-pilot.md` §5.3). This map does not change that.

---

## 3. Can-do (CEFR, language-neutral)

**The shared can-do layer is `docs/curriculum/can-do.md`.** It is being written in parallel
and was not in the tree when this map was written. That catalogue governs; this section only
summarises the levels, so the map can be read on its own. Settings are adapted to Kinshasa
(a market, a taxi, a call-in show), never the can-do itself.

| Level | In a few lines |
|---|---|
| **A1** | Understands and uses familiar everyday expressions and very basic phrases for concrete needs. Introduces self and others; asks and answers simple personal questions. Copes only if the other person speaks slowly and helps |
| **A2** | Understands frequent expressions about personal and family information, shopping, the local area and work. Handles simple, routine exchanges. Describes background, surroundings and immediate needs in simple terms. Passes on the main point of a short message |
| **B1** | Understands the main points of clear speech on familiar matters. Deals with most everyday situations. Produces simple connected text. Describes experiences, events, hopes and plans, and gives brief reasons for opinions. Summarises a short text and acts as an informal go-between |
| **B2** | Understands the main ideas of complex text and extended speech, including technical discussion in own field. Interacts with fluency and spontaneity. Explains a viewpoint with advantages and disadvantages. Relays detailed arguments and facilitates discussion |
| **C1** | Understands long, demanding texts and implicit meaning. Expresses self fluently without obvious searching. Uses language flexibly for social, academic and professional ends, and adapts register. Synthesises sources, steers discussion and explains cultural references |
| **C2** | Understands virtually everything heard or read with ease. Summarises and reconstructs arguments from several sources. Conveys fine shades of meaning precisely. Explains how a text works and mediates between communities |

---

## 4. Summary across levels

| | A1 | A2 | B1 | B2 | C1 | C2 | Total |
|---|---|---|---|---|---|---|---|
| **Concepts** | **47** | **44** | **37** | **43** | **29** | **18** | **218** |
| Grammar | 20 | 23 | 16 | 13 | 5 | 2 | 79 |
| Vocabulary | 13 | 8 | 7 | 7 | 5 | 2 | 42 |
| Pronunciation | 6 | 3 | 1 | 3 | 2 | 1 | 16 |
| Phrasing | 5 | 6 | 10 | 16 | 11 | 8 | 56 |
| Register | 3 | 4 | 3 | 4 | 6 | 5 | 25 |
| **Counted for level-up** (pronunciation excluded, D8) | 41 | 41 | 36 | 40 | 27 | 17 | 202 |

| | A1 | A2 | B1 | B2 | C1 | C2 |
|---|---|---|---|---|---|---|
| **In one line** | Greetings, the market, a taxi, self and family, with help | Routine tasks; the past, habits and plans; the first verb extensions | Independent on familiar topics; stories and opinions; follows talk radio and theatre; recognises the news register | Follows news, call-ins and talk shows; argues a point; handles extension stacking and focus; understands broadcast and church Lingala | Switches register at will; uses proverbs and figurative speech; follows street and youth talk; speaks at ceremonies | Controls both grammars (street and formal); allusion and wordplay; writes for broadcast; mediates between varieties and communities |
| **Receptive Lingala lemmas, cumulative** (§9) | ~1,000 | ~2,000 | ~3,000 | ~4,500 | ~6,000 | ~7,500+ |
| **French-in-Kinshasa layer** (§9) | ~150 | ~300 | ~500 | ~800 | ~1,200 | open |
| **Feed media** | Learner-directed Lingala, children's songs and stories, slow vlogs with strong visuals | Cooking, vlogs, interviews, simple sketches | Talk radio, *théâtre congolais*, interviews, news (recognition) | News bulletins, call-in shows, sermons, documentaries, most theatre | Fast talk shows, comedy, youth vlogs, political speeches, song lyrics with help | Anything Lingala media carries, including dense theatre and rallies |
| **Realistic with Okiri alone** (`lingala-pilot.md` §7.4) | Yes | Yes | After about a year of the caption flywheel | Listening only, with licensed broadcast audio and better captions | **No**: needs immersion and native conversation | **No** |

---

## 5. Changes from the pilot draft (A1–B1)

### 5.1 The "(verify)" rows

| Draft row | What was uncertain | Resolution | Evidence |
|---|---|---|---|
| `connective-ya` | Whether *ya* changes for noun class in Kinshasa | **Resolved:** invariant. Also found that pronoun possessors take *na*, which the draft omitted; this became `possessive-na-pronoun` | APiCS examples with nouns of several classes; F37, F39; WAXAL [M] |
| `colors-vocab` | How colours are named | **Partly:** the mechanism is resolved (*ya* phrases and French loans); the inventory of basic terms stays judgement | APiCS F116; ex. 60-166, 60-167 |
| `days-and-time-words` | One word for "yesterday" and "tomorrow" | **Open.** No source read covers it, and WAXAL cannot attest it | (judgement) |
| `lexical-tone-pairs` | Which pairs to use | **Resolved:** the attested pairs | APiCS ex. 60-171–175 |
| `likes-wants-needs` | One verb for like, love and want | **Partly:** resolved for "like" and "want"; "love" and "need" stay judgement | APiCS ex. 60-94, 60-139 |
| `past-aki` | Exact semantics | **Resolved for the core:** the general past, contrasted with *-í*'s present result. Finer distinctions moved to B2 `past-distinctions` (open) | APiCS F45, F51; B&M09 |
| `habitual-aka` | Other uses of *-aka* | **Partly:** the continuous-versus-discontinuous contrast and naming use are attested; past habitual moved to B2 (open) | APiCS F47, F48; WAXAL [M] |
| `past-progressive` | The past form of the periphrasis | **Resolved** | APiCS ex. 60-69, 60-90 |
| `subjunctive-hortative` | The tone detail | **Resolved:** a high tone on the subject prefix | APiCS ex. 60-140, 60-143, 60-173 |
| `ability-and-obligation` | "Must" | **Open** | (judgement) |
| `indefinites-and-negation` | "Not yet", "no longer" | **Partly:** "not yet" is resolved (*nanu* … *té*); "never" and "no longer" stay open | WAXAL [M]; APiCS F102 |
| `grammatical-tone` | Examples | **Resolved:** subjunctive against *-í* | APiCS ex. 60-173 |
| `reversive-ol` | Whether the extension exists in Kinshasa | **Partly:** reversive verbs exist and are frequent; productivity unknown, so it is taught as lexical pairs | APiCS ex. 60-74; WAXAL [M] |
| `if-clauses` | The forms | **Partly:** *sókí* attested; hypothetical forms open | WAXAL [M] |
| `formal-register` (and §2.2 of the pilot) | Object prefixes in the formal register | **Withdrawn from teaching.** No source read supports them. Kinshasa has none (APiCS F17). The prerequisite `objects-after-the-verb` was removed with them | APiCS F17; G&C88 not read |

### 5.2 Descriptions corrected

- `prohibitive`: "a special imperative construction" → **the infinitive followed by *té***
  (ex. 60-78).
- `focus-nde` (was `focus-nde-and-verb-doubling`):
  - a noun can also serve as the highlighter (ex. 60-149, 60-150);
  - a focused subject stays in place, while a focused object moves to the front (F104);
  - verb doubling moves to B2 `verb-doubling-focus`, with its restriction (F99).
- `preposition-na`:
  - **it never joins clauses** (F72, ex. 60-102), an error to expect from English and French
    natives;
  - it is optional with motion verbs;
  - there is no "into" or "out of" (F81–83).
- `everyday-connectors`: clauses are joined by juxtaposition or *pé*.
- `demonstratives-lingala`: the position before the noun marks contrast (F5); it is not free
  variation.
- `copula-to-be`, `progressive-be-ko`: the contracted forms are the everyday norm (WAXAL
  [M]).
- `vowels-and-open-syllables`: no nasal vowels, schwa or long vowels (F122, F123, F274–291).
- `two-level-tones`: compound tones never contrast with simple ones (F120 comment).
- `objects-after-the-verb`: states that Kinshasa has no object prefixes.
- `introducing-yourself` now requires `possessive-na-pronoun` ("my name").
- `independent-pronouns`, `supplementary-ba-plural`, `causative-is`, `habitual-aka`,
  `degree-words`: usage notes from WAXAL [M].

### 5.3 Concepts added to A1–B1

| Id | Level | Why |
|---|---|---|
| `possessive-na-pronoun` | A1 | Possession with pronouns uses *na*, not *ya*; needed for "my name" |
| `associative-plural-ba` | A2 | *ba-* + name for "X and co." (F24) |
| `degree-words` | A2 | Degree words follow the adjective, except *mwâ* (F8), which is very frequent in speech |
| `inclusory-conjunction` | A2 | "Marie and I" as "we with Marie" (F20), a calque trap for English and French natives |
| `open-and-close-e-o` | A2 | Five vowels against seven; the learner meets both (F327) |
| `spoken-contractions` | A2 | The contracted forms dominate everyday speech [M] |
| `vocatives-clicks-and-interjections` | A2 | The vocative and the two meaningful clicks (F107, F108) |
| `additive-focus-pe` | B1 | "Also" focus and its subject restriction (F106) |
| `iconic-reduplication` | B1 | Reduplication's only functions (F26) |
| `experiencer-constructions` | B1 | Two ways to say "like" and "hurt" (F66–68) |
| `spoken-fillers` | B1 | The discourse words of Kinshasa talk [M] |

**A1–B1 after refinement:** 119 concepts (43 + 41 + 35), up from 108: 11 added and one split.
The split adds `verb-doubling-focus` at B2, not B1.

---

## 6. Level by level

### A1: Breakthrough

**Can do, in Kinshasa settings:**
- greets with the right respect forms and asks after family;
- says who they are and where they live;
- buys at a market and takes a taxi, with help;
- understands prices and times, said in French or Lingala;
- passes on a price, time or place.

**Concepts (47)**
- Grammar (20): `noun-classes-and-plurals`, `subject-markers`, `independent-pronouns`, `infinitive-ko`, `copula-to-be`, `having-and-there-is`, `present-perfect-i`, `progressive-be-ko`, `future-ko`, `negation-te`, `questions-lingala`, `connective-ya`, `possessive-na-pronoun`, `demonstratives-lingala`, `adjectives-after-noun`, `preposition-na`, `no-articles-specific-reference`, `imperative-lingala`, `locative-relational-nouns`, `yes-no-answers-and-tags`.
- Vocabulary (13): `everyday-vocab`, `numbers-time`, `family-vocab`, `food-drink-vocab`, `home-vocab`, `body-vocab`, `colors-vocab`, `market-money-vocab`, `places-transport-vocab`, `days-and-time-words`, `common-verbs`, `quality-words`, `clothing-vocab`.
- Pronunciation (6): `two-level-tones`, `lexical-tone-pairs`, `vowels-and-open-syllables`, `prenasalised-consonants`, `question-intonation`, `alphabet-and-spelling-aloud`.
- Phrasing (5): `introducing-yourself`, `likes-wants-needs`, `everyday-transactions`, `simple-online-posts`, `relaying-simple-information`.
- Register (3): `greetings-politeness`, `respectful-address`, `french-in-lingala-awareness`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `noun-classes-and-plurals` | grammar | Nouns belong to classes marked by a prefix, and each class pairs a singular prefix with a plural one (*mo-/ba-*, *mo-/mi-*, *li-/ma-*, *lo-/ma-*, *e-/bi-* and others). The plural prefixes are *ba-*, *mi-*, *ma-* and *bi-*. Class 9/10 nouns have no singular/plural distinction. | — | M20 ch. 3; APiCS F22, F23, F25; ex. 60-32–40 |
| `subject-markers` | grammar | The subject prefix on every verb, by person and number. In the third person, animate and inanimate subjects take different prefixes. A pronoun subject is normally just the prefix. | — | APiCS F13, F62; ex. 60-21; M20 ch. 6 |
| `independent-pronouns` | grammar | The free pronouns, used for emphasis, after *na* and as objects. The third person splits animate and inanimate; the inanimate free pronoun *yango* (rank 7 in the frequency list) is recognised from A1, and its discourse uses are B1 (`reference-tracking-yango`). There is no polite "you": the plural is only rarely used to address one person. Short forms of "I" and "it" are frequent in fast speech. | `subject-markers` | APiCS F13, F17, F18; ex. 60-20; short forms: WAXAL sample [M] |
| `infinitive-ko` | grammar | The infinitive (*ko-* + root + final vowel): the dictionary form, and the form after "want to", "go to" and the auxiliaries. | — | APiCS F43; ex. 60-39, 60-139; M20 ch. 6 |
| `copula-to-be` | grammar | One verb "to be" for identity, description and location. It can be left out only in the present. In everyday speech it is usually contracted (the short *-za* forms). | `subject-markers` | APiCS F73–76; ex. 60-104–108; contraction: WAXAL sample [M] |
| `having-and-there-is` | grammar | "Have" is "be with": there is no verb for owning. What exists is stated with no dummy subject. | `copula-to-be`, `preposition-na` | APiCS F64, F77, F78; ex. 60-89, 60-109 |
| `present-perfect-i` | grammar | The high-tone *-í* form. On a verb of state it gives the present state ("I know", "I am afraid"); on an action verb, a past action whose result holds now, with the present result in the foreground. Taught as the central everyday form. After a vowel-final root the -í surfaces as a high final *-á* (APiCS ex. 60-173). | `subject-markers` | B&M09 (as summarised in APiCS F51); APiCS F48, F51; ex. 60-67, 60-96; ex. 60-173 re-read 9 Dec 2026 [V] |
| `progressive-be-ko` | grammar | "Is doing": "be" + infinitive, and its contracted *-zo-* form, which dominates in spontaneous speech. | `copula-to-be`, `infinitive-ko` | APiCS F43, F46, F47; ex. 60-61–64; frequency: WAXAL sample [M] |
| `future-ko` | grammar | The future with *-ko-* before the root: the only tense marker before the root in Kinshasa Lingala. The contracted progressive *-zo-* (an aspect form, from "be" + *ko-*) also sits in that slot. (The formal register also uses it for the present; that is B1 recognition.) | `subject-markers` | APiCS F43, F328; ex. 60-59, 60-71 |
| `negation-te` | grammar | Negating with the particle *té* after the verb and its object. The tense form stays the same in the negative. | `present-perfect-i` | APiCS F50, F100, F101; ex. 60-15–18, 60-70, 60-71 |
| `questions-lingala` | grammar | Yes/no questions by intonation alone. Question words for who, what, where, when, how, how many and why, at the start of the sentence or in place. "When" and "how" are built on nouns meaning "moment" and "manner"; "how" also has a one-word form. | `subject-markers` | APiCS F12, F19, F103; ex. 60-13, 60-14, 60-24–27, 60-148 |
| `connective-ya` | grammar | "Of" phrases with the owned thing first: noun + *ya* + noun. In Kinshasa Lingala *ya* does not change for noun class. The same pattern builds descriptions (a colour, the sex of an animal). | `noun-classes-and-plurals` | M20 ch. 5; APiCS F2, F38, F117; ex. 60-2, 60-52, 60-166–169; invariance: APiCS examples with nouns of several classes (ex. 60-166; the F28 and F42 comments) |
| `possessive-na-pronoun` | grammar | "My", "your", "our": noun + *na* + independent pronoun, the default. *ya* + pronoun is used for a stand-alone "mine" or "ours", and before the noun for contrast. | `connective-ya`, `independent-pronouns` | APiCS F37, F39; ex. 60-50, 60-51, 60-53, 60-54; WAXAL sample [M]: noun + *na* + pronoun 443 times (mostly possessive, some "with"), *ya* + pronoun 5 times |
| `demonstratives-lingala` | grammar | A two-way contrast. The demonstrative follows the noun; placed before it, it marks contrast ("this one, not that one"). The same stems serve as pronouns, with a plural prefix. | `noun-classes-and-plurals` | APiCS F5, F32, F33; ex. 60-5, 60-6, 60-41–44 |
| `adjectives-after-noun` | grammar | Adjectives follow the noun. Some change for plural; none changes for noun class in Kinshasa Lingala. Many qualities are said with verbs or *ya* phrases instead. | `noun-classes-and-plurals` | APiCS F3, F40; ex. 60-3; "many qualities" (judgement) |
| `preposition-na` | grammar | The all-purpose *na*: "with", "and" between nouns (never between clauses), "at/in/to/from" and "by" (the agent). It is optional after verbs of motion. There is no separate "into" or "out of": the verb carries the direction. | — | M20 ch. 5; APiCS F70–72, F79–83; ex. 60-97–102, 60-110–120 |
| `no-articles-specific-reference` | grammar | There are no articles. "One" and "other" after a noun mark "a certain"; context supplies definiteness. | `noun-classes-and-plurals` | APiCS F9, F10, F28 (comment); ex. 60-30, 60-31 |
| `imperative-lingala` | grammar | Telling someone to do something: the bare imperative, the plural form, and softening it. | `subject-markers` | APiCS ex. 60-76; FSI; plural and softening (judgement) |
| `locative-relational-nouns` | grammar | Location with relational nouns + ya (inside, on top of, under, in front of, behind, beside) after na, and the place adverbs here, there and over there. There are no locative noun classes in Kinshasa Lingala. | `connective-ya`, `preposition-na` | Added 9 Dec 2026 (session 8). Relational nouns kati, likoló, nsé, liboso, sima, pembeni and adverbs awa, wana, kuna: ranks 15, 37, 451, 22, 188, 260, 27, 17, 70 in balanced v2 [V computed, `ios/tools/frequency/ln/data/balanced_v2_top1000_forms.tsv`]; no locative classes (judgement, [I]) |
| `yes-no-answers-and-tags` | grammar | Answering yes/no questions (the yes words, té as "no"), echo questions, and the tag té? ("isn't it?") at the end of a statement. | `questions-lingala`, `negation-te` | Added 9 Dec 2026 (session 8). (judgement, [I]): of the yes words, ee is rank 831 in balanced v2 (possibly as an interjection; its meaning there is unverified) and iyo is absent from the top 1,000 [V computed, corrected at the resolver pass] |
| `everyday-vocab` | vocabulary | Core words for daily life, people and things. | — | CEFR |
| `numbers-time` | vocabulary | Lingala numbers, which follow the noun, and the French numbers Kinshasa speakers use for prices, times, dates and phone numbers. | — | APiCS F6; ex. 60-7, 60-47; French numbers (judgement; to be measured on the "French in Kinshasa speech" list) |
| `family-vocab` | vocabulary | Family and extended-kin terms, including those also used as respectful titles. | — | CEFR; titles (judgement) |
| `food-drink-vocab` | vocabulary | Everyday Congolese foods, drinks and meals. | — | CEFR |
| `home-vocab` | vocabulary | The house, the compound and everyday objects. | — | CEFR |
| `body-vocab` | vocabulary | Body parts. One word covers "hand" and "arm", one "finger" and "toe" (disambiguated with *ya* when needed), and one "body hair" and "feather". | — | APiCS F112–114; ex. 60-161–164, 60-176 |
| `colors-vocab` | vocabulary | A few basic colour terms. Most other colours are named with a *ya* phrase ("the colour of …") or a French loan. | `connective-ya` | APiCS F116; ex. 60-166, 60-167; the basic-term inventory (judgement) |
| `market-money-vocab` | vocabulary | Market goods, prices, money and quantities. | `numbers-time` | CEFR; (judgement) |
| `places-transport-vocab` | vocabulary | Places in town, getting about by taxi, bus and motorbike, and directions. | — | CEFR; (judgement) |
| `days-and-time-words` | vocabulary | Days, parts of the day and time words. One word, *lobí*, serves for both "yesterday" and "tomorrow", and the verb's tense tells which; *lelo* is "today". | `numbers-time` | *lobí*, *lelo*: [I], named at the resolver pass (Reviewer A6); *lelo* is rank 100 in balanced v2 [V computed]. (judgement): widely taught, but not found in a source read here, and not attestable in the WAXAL sample, whose picture descriptions carry no time reference |
| `common-verbs` | vocabulary | The most frequent verbs, learnt in the infinitive. Some cover two English or French meanings (one verb for "hear" and "smell"). | `infinitive-ko` | CEFR; APiCS F115; ex. 60-165; frequency list (lingala-pilot §3.2) |
| `quality-words` | vocabulary | The small set of true adjectives, and the frequent words used to describe people and things. | `adjectives-after-noun` | APiCS F40; (judgement) |
| `clothing-vocab` | vocabulary | Clothes, cloth (the pagne) and shoes; many items are French loans with the ba- plural. | — | Added 9 Dec 2026 (session 8): shared id (`can-do.md` §2). WAXAL head is rich in clothing words and French clothing loans [V-doc `lingala-frequency.md` §3.1] |
| `two-level-tones` | pronunciation | Lingala has a high and a low tone, used for both word meaning and grammar. Falling and rising tones are combinations of the two and never contrast with them. Everyday writing does not mark tone, so it is learnt by ear. | — | APiCS F120; M20 ch. 2 |
| `lexical-tone-pairs` | pronunciation | Hearing and saying words that differ only in tone, starting from the attested pairs. | `two-level-tones` | APiCS F120; ex. 60-171–175 (the pairs to use); M20 ch. 2 |
| `vowels-and-open-syllables` | pronunciation | Five pure vowels in Kinshasa Lingala, with no nasal vowels, no schwa and no long vowels. Syllables are consonant + vowel units, with no final consonants and no clusters. | — | APiCS F118, F119, F121–123, F252–259, F274–291 |
| `prenasalised-consonants` | pronunciation | The prenasalised *mb*, *nd*, *ng* and (less often) *nz*, each one sound at the start of a syllable. | `vowels-and-open-syllables` | APiCS F118, F129, F231, F232, F235, F243 |
| `question-intonation` | pronunciation | The melody that turns a statement into a yes/no question, since there is no question particle. | `questions-lingala`, `two-level-tones` | APiCS F103; ex. 60-148 |
| `alphabet-and-spelling-aloud` | pronunciation | How Lingala is spelt: letters and sounds, no tone marks in everyday writing (accents and ɛ, ɔ in dictionaries and courses), common spelling variants, and spelling a name or address aloud. Tone-marked spellings are shown with audio as a reading aid at A1–A2 and faded from the start of B1. | `vowels-and-open-syllables` | Added 9 Dec 2026 (session 8): shared id (`can-do.md` §2), widened to the orthography (checklist S1–S3). Spelling variation: `lingala-frequency.md` §1.2, §7 [V-doc]; letter names said aloud (judgement) |
| `introducing-yourself` | phrasing | Name, origin, where you live, family and the languages you speak. | `subject-markers`, `copula-to-be`, `possessive-na-pronoun`, `greetings-politeness` | CEFR (as French D3) |
| `likes-wants-needs` | phrasing | Saying what you like, want and need. One frequent verb covers "like" and "want" (and "love"); "want to" takes the infinitive. | `infinitive-ko`, `present-perfect-i` | APiCS F67, F97; ex. 60-94, 60-139; "love" and "need" (judgement) |
| `everyday-transactions` | phrasing | Buying at the market or a shop, paying, and taking a taxi. | `market-money-vocab`, `questions-lingala`, `respectful-address` | CEFR; (judgement) |
| `simple-online-posts` | phrasing | A short post, greeting or reaction in a group chat, and a simple form. | `introducing-yourself` | CEFR (as French D9) |
| `relaying-simple-information` | phrasing | Passing on a price, time, name or place from a sign or another person. | `numbers-time` | CEFR (as French D9) |
| `greetings-politeness` | register | Greetings, asking after someone's health and family, thanks and leave-taking. | — | FSI; CEFR |
| `respectful-address` | register | With no polite pronoun, respect comes from kinship titles and terms for elders and strangers, and from how one greets and asks. | `greetings-politeness`, `family-vocab` | APiCS F18 (no pronoun distinction); titles (judgement) |
| `french-in-lingala-awareness` | register | Recognising that French words, numbers and phrases inside Lingala speech are normal in Kinshasa, and that their share varies with the speaker and setting. | — | M20 ch. 10; APiCS F326, F333–335; Bok88; M&B98; lingala-pilot §7.3 [M] |

### A2: Waystage

**Can do, in Kinshasa settings:**
- talks about routine, the past and habits;
- bargains;
- makes and answers invitations;
- uses mobile money;
- follows a slow cooking clip or vlog with French insertions;
- passes on the main point of a short announcement, including one heard in French.

**Concepts (44)**
- Grammar (23): `past-aki`, `habitual-aka`, `past-progressive`, `subjunctive-hortative`, `prohibitive`, `objects-after-the-verb`, `supplementary-ba-plural`, `associative-plural-ba`, `relative-clauses-lingala`, `comparison-surpass`, `ability-and-obligation`, `reflexive-mi`, `applicative-el`, `causative-is`, `reciprocal-an`, `indefinites-and-negation`, `ordinals-and-dates`, `french-nouns-in-lingala`, `degree-words`, `inclusory-conjunction`, `quantifiers-and-distributives`, `superlative-and-equality`, `duration-frequency-and-since`.
- Vocabulary (8): `health-vocab`, `daily-routine-vocab`, `travel-directions-vocab`, `describing-people`, `feelings-vocab`, `leisure-music-sport-vocab`, `jobs-vocab`, `weather-nature-vocab`.
- Pronunciation (3): `grammatical-tone`, `french-sounds-in-loanwords`, `open-and-close-e-o`.
- Phrasing (6): `everyday-connectors`, `invitations-and-arrangements`, `bargaining`, `mobile-money-and-online-transactions`, `relaying-the-main-point`, `group-task-language`.
- Register (4): `polite-requests`, `informal-messages`, `spoken-contractions`, `vocatives-clicks-and-interjections`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `past-aki` | grammar | The past form *-ákí* for completed events, as against *-í*, which puts the present result in the foreground. Extensions sit between the root and the past marker. Finer past distinctions are left to B2. | `present-perfect-i` | APiCS F45, F51; ex. 60-1, 60-22, 60-60, 60-70; B&M09; M95 |
| `habitual-aka` | grammar | The habitual *-aka*: repeated, discontinuous habits and states (as against the continuous state of *-í*), and how things are usually called or done. A habit limited in time can take the progressive. | `present-perfect-i`, `progressive-be-ko` | APiCS F47, F48; ex. 60-11, 60-65, 60-66; naming use: WAXAL sample [M] |
| `past-progressive` | grammar | "Was doing": "be" in the past + infinitive. | `past-aki`, `progressive-be-ko` | APiCS F46; ex. 60-69, 60-90, 60-101 |
| `subjunctive-hortative` | grammar | The form for "let's", "so that", wishes, soft commands and "want someone to". It is spelt like the unmarked verb form and differs from it only by a high tone on the subject prefix; with vowel-final roots it is also spelt like the *-í* form, which has a high final vowel instead (APiCS ex. 60-173). So it is taught with audio, and a typed answer proves it only in a frame where nothing else fits ("let's", "so that"). After "want" with the same subject, the infinitive or the subjunctive. | `imperative-lingala`, `two-level-tones` | APiCS F97; ex. 60-140, 60-143, 60-144, 60-173 (comments: high tone on the subject prefix marks the subjunctive) |
| `prohibitive` | grammar | Prohibitions: the infinitive followed by *té*. | `imperative-lingala`, `negation-te` | APiCS F56; ex. 60-78 |
| `objects-after-the-verb` | grammar | Objects as nouns or independent pronouns after the verb (Kinshasa Lingala has no object prefixes), and both orders of recipient and thing after "give". | `independent-pronouns` | APiCS F17, F57, F60, F61; ex. 60-84–87 |
| `supplementary-ba-plural` | grammar | Adding *ba-* to a singular or plural noun for a specific or definite plural, never for "any". Not added to nouns whose own prefix is already *ba-*. Very frequent with French loans. | `noun-classes-and-plurals`, `no-articles-specific-reference` | APiCS F28 (comment); loans: WAXAL sample [M] |
| `associative-plural-ba` | grammar | *ba-* before a person's name for "that person and their group". | `supplementary-ba-plural` | APiCS F24; ex. 60-36 |
| `relative-clauses-lingala` | grammar | Relative clauses after the noun, introduced by a particle identical to "this" or by nothing, with a gap for subjects and objects and a resumptive pronoun with *na* for instruments. | `demonstratives-lingala` | M20 ch. 5; APiCS F7, F92–94; ex. 60-8, 60-129–134 |
| `comparison-surpass` | grammar | Comparing with the verb "surpass": as the main verb, or as an infinitive after the adjective (preferred when the phrases are long). The adjective itself does not change. | `adjectives-after-noun` | M20 ch. 7; APiCS F41, F42; ex. 60-55–57 |
| `ability-and-obligation` | grammar | Two verbs for "can": ability from circumstances (also "may, might" and permission) versus knowing how. "Must / have to" with an impersonal "it is necessary" and the subjunctive, and the French *faut* heard in speech. | `infinitive-ko` | APiCS F55; ex. 60-74, 60-75; "must" (judgement) |
| `reflexive-mi` | grammar | The reflexive prefix *-mí-* before the root ("oneself"), distinct from the intensifier "himself". | `subject-markers` | APiCS F87, F88; ex. 60-121, 60-123, 60-125 |
| `applicative-el` | grammar | The *-el-* extension: doing something for or to someone, at or on a place, or for a purpose; rarely with an instrument. | `infinitive-ko`, `objects-after-the-verb` | M20 ch. 6; APiCS F69, F91; ex. 60-127, 60-128 |
| `causative-is` | grammar | The *-is-* extension: making or letting someone do something. Many frequent verbs are causatives whose meaning has drifted. | `infinitive-ko` | M20 ch. 6; APiCS ex. 60-80, 60-95; lexicalised causatives: WAXAL sample [M] |
| `reciprocal-an` | grammar | The *-an-* extension for "each other". | `infinitive-ko` | M20 ch. 6; APiCS F89; ex. 60-124 |
| `indefinites-and-negation` | grammar | "Someone" and "something" are a generic noun + "one"; with *té* they mean "nobody" and "nothing". "Not yet" with *nanu* … *té*; "never" and "no longer". | `negation-te`, `no-articles-specific-reference` | APiCS F21, F102; ex. 60-30, 60-31, 60-147; *nanu* … *té*: WAXAL sample [M]; "never", "no longer" (judgement) |
| `ordinals-and-dates` | grammar | Ordinals as *ya* + cardinal, with "first" special; and dates. | `connective-ya`, `numbers-time` | APiCS F35; ex. 60-45–48; dates (judgement) |
| `french-nouns-in-lingala` | grammar | French nouns inside Lingala: the *ba-* plural, Lingala modifiers after them, and their pronunciation. | `supplementary-ba-plural`, `french-in-lingala-awareness` | M20 ch. 10; Bok88; WAXAL sample [M] |
| `degree-words` | grammar | Degree words follow the adjective, except *mwâ* ("a bit"), which comes before it. In speech *mwâ* also comes before nouns, meaning "a little, a small". | `adjectives-after-noun` | APiCS F8; ex. 60-9, 60-10; *mwâ* before nouns: WAXAL sample [M] |
| `inclusory-conjunction` | grammar | Joining a pronoun and a noun: a plural pronoun + *na* + the other person ("we with Marie" for "Marie and I"), alongside the plain pronoun-and-noun pattern. | `independent-pronouns`, `preposition-na` | APiCS F20; ex. 60-28, 60-29 |
| `quantifiers-and-distributives` | grammar | Quantity words after the noun (all, many/much, few/a little, other/some) and the repeated numeral for "one by one", "each" and distribution. | `numbers-time`, `adjectives-after-noun` | Added 9 Dec 2026 (session 8). nyonso, mingi, moke, mosusu: ranks 49, 26, 93, 34 in balanced v2 [V computed]; distributive repetition (judgement, [I]) |
| `superlative-and-equality` | grammar | The superlative as "surpass all" (or "surpass everyone"), and equality and likeness with lokola ("like, as") and "the same". | `comparison-surpass` | Added 9 Dec 2026 (session 8). lokola rank 75 in balanced v2 [V computed]; superlative with "surpass" extends APiCS F42 (judgement) |
| `duration-frequency-and-since` | grammar | Counting times with mbala ("once", "often"), how long something lasts, "since" and "from … until"; French time phrases in speech. | `days-and-time-words`, `preposition-na` | Added 9 Dec 2026 (session 8). mbala rank 77, banda rank 320 in balanced v2 [V computed]; the rest (judgement) |
| `health-vocab` | vocabulary | Illness, the doctor and the pharmacy. | `body-vocab` | CEFR |
| `daily-routine-vocab` | vocabulary | The day's routine and household tasks. | `common-verbs` | CEFR |
| `travel-directions-vocab` | vocabulary | Travel in and out of town, directions and landmarks. | `places-transport-vocab` | CEFR |
| `describing-people` | vocabulary | Appearance and character. | `quality-words` | CEFR |
| `feelings-vocab` | vocabulary | Emotions and states, many of them verbs of state in the *-í* form. | `present-perfect-i` | CEFR; APiCS ex. 60-96 |
| `leisure-music-sport-vocab` | vocabulary | Music, dance, football and going out. | — | CEFR; (judgement) |
| `jobs-vocab` | vocabulary | Jobs and workplaces, many of them French words. | — | CEFR; (judgement) |
| `weather-nature-vocab` | vocabulary | Weather, the rainy and dry seasons, the river and animals. Rain "falls" or "hits"; the sex of an animal is given with a *ya* phrase. | — | APiCS F65, F117; ex. 60-90, 60-168–170; CEFR |
| `grammatical-tone` | pronunciation | Hearing and keeping apart forms that tone tells apart: the subjunctive against the unmarked verb form (same spelling; only the subject prefix's tone differs; the unmarked form itself is B2), the subjunctive against the *-í* form of vowel-final roots (prefix tone and final tone both differ, APiCS ex. 60-173), and the short complementiser *te* against the negator *té*. | `two-level-tones`, `subjunctive-hortative` | APiCS F120; ex. 60-173; M20 ch. 2 |
| `french-sounds-in-loanwords` | pronunciation | Sounds found only in loans and names (the trilled or French *r*, *sh*, *zh*), and the social meaning of a more French-like pronunciation. | `vowels-and-open-syllables` | APiCS F125, F183, F195, F196, F333 |
| `open-and-close-e-o` | pronunciation | Kinshasa Lingala has five vowels; north-western and formal Lingala, and dictionaries, add open *ɛ* and *ɔ*. Recognising both systems, and the Kinshasa tendency to raise close *o* towards *u*. | `vowels-and-open-syllables` | APiCS F121, F253, F254, F258, F259, F327 |
| `everyday-connectors` | phrasing | "And", "or", "but", "because", "so", "then" and "when". Clauses are joined by juxtaposition or *pé*, never by *na*. The French *mais* and *donc* are frequent in speech. | `negation-te`, `preposition-na` | M20 ch. 8; APiCS F72; ex. 60-102, 60-103; French connectors: WAXAL sample [M] |
| `invitations-and-arrangements` | phrasing | Suggesting, accepting, declining, and fixing a time and place. | `subjunctive-hortative`, `future-ko`, `days-and-time-words` | CEFR |
| `bargaining` | phrasing | Haggling at the market: offers, counter-offers, and closing the deal politely. | `everyday-transactions`, `comparison-surpass` | (judgement) |
| `mobile-money-and-online-transactions` | phrasing | Paying, transferring and ordering by phone or online. | `everyday-transactions` | CEFR (as French D9); (judgement) |
| `relaying-the-main-point` | phrasing | Passing on the main point of a short text or announcement, including one heard in French. | `relaying-simple-information`, `everyday-connectors` | CEFR (as French D9) |
| `group-task-language` | phrasing | Asking what others think, suggesting and agreeing in a shared task. | `invitations-and-arrangements` | CEFR (as French D9) |
| `polite-requests` | register | Softening a request with the subjunctive, titles and courtesy phrases. | `subjunctive-hortative`, `respectful-address` | (judgement) |
| `informal-messages` | register | Texting conventions: spelling variation, abbreviations, French mixed in. | `simple-online-posts` | M20 ch. 2 (orthographic variation); (judgement) |
| `spoken-contractions` | register | Recognising and using the contractions of everyday Kinshasa speech: the short copula, *-zo-*, the short pronouns, and the short forms of "and, also" and "because". In the WAXAL sample the short copula outnumbers the full one about three to one. | `copula-to-be`, `progressive-be-ko`, `independent-pronouns` | WAXAL sample [M]; M20 ch. 2 (contractions written or not) |
| `vocatives-clicks-and-interjections` | register | Calling someone with the optional vocative particle after the name; the dental click (disapproval, "no") and the bilabial click (to get attention). Recognition only (§12). | `greetings-politeness` | APiCS F107, F108; ex. 60-155–158 |

### B1: Threshold

**Can do, in Kinshasa settings:**
- tells a story and explains a problem;
- gives reasons for an opinion;
- follows the main points of talk radio and *théâtre congolais* on familiar topics;
- recognises the news and church register;
- acts as an informal go-between, Lingala ↔ French.

**Concepts (37)**
- Grammar (16): `passive-am`, `agentless-neuter`, `impersonal-they`, `reversive-ol`, `combined-extensions`, `focus-nde`, `additive-focus-pe`, `if-clauses`, `that-clauses-and-reported-speech`, `time-and-purpose-clauses`, `imminence-and-volition`, `noun-derivation-and-class-shifts`, `french-verbs-in-lingala`, `iconic-reduplication`, `experiencer-constructions`, `reference-tracking-yango`.
- Vocabulary (7): `work-and-study-vocab`, `technology-phone-vocab`, `news-and-public-life-vocab`, `music-and-lyrics-vocab`, `church-and-religion-vocab`, `housing-and-admin-vocab`, `false-friends`.
- Pronunciation (1): `tone-in-connected-speech`.
- Phrasing (10): `expressing-opinion`, `sequencing-a-story`, `cause-and-consequence`, `complaints-and-problems`, `hopes-plans-ambitions`, `online-comments-and-replies`, `summarising-a-short-text`, `checking-understanding`, `informal-go-between`, `spoken-fillers`.
- Register (3): `formal-register`, `spoken-vs-written-lingala`, `code-switching-norms`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `passive-am` | grammar | The passive extension *-am-*, with the agent introduced by *na*. Some passives are everyday words ("be born"). | `applicative-el`, `preposition-na` | M20 ch. 6; APiCS F90; ex. 60-4, 60-126 |
| `agentless-neuter` | grammar | The neuter use of *-an-*: the subject is affected and no agent can be named ("be known", "be visible"). Same form as the reciprocal. | `passive-am`, `reciprocal-an` | APiCS F90 (comment); M20 ch. 6; WAXAL sample [M] |
| `impersonal-they` | grammar | The non-promotional passive: an active verb with the third-person plural "they" (people in general), the agent introduced by *na*. | `passive-am` | APiCS F90 (comment); M20 ch. 6 |
| `reversive-ol` | grammar | Verbs that undo another verb's action (open from close, and similar pairs), learnt as lexical pairs rather than as a productive rule. | `causative-is` | APiCS ex. 60-74 (a reversive verb); WAXAL sample [M]; productivity (judgement) |
| `combined-extensions` | grammar | Two extensions on one verb and their order; reflexive + causative for "get oneself …-ed"; the passive inside the progressive. | `applicative-el`, `causative-is`, `reflexive-mi`, `passive-am` | M20 ch. 6 ("single or combined root extensions"); APiCS F90, F42 (comments) |
| `focus-nde` | grammar | Putting a noun phrase in focus with a highlighter after it (*ndé*, or a noun used as a highlighter). A focused subject stays in place; a focused object moves to the front. | `relative-clauses-lingala` | M20 ch. 9; APiCS F104; ex. 60-149, 60-150; *ndé*: WAXAL sample [M] |
| `additive-focus-pe` | grammar | "Also" and "too" with *pé* before or after the word in focus. To put "also" on the subject, the subject must be said as a pronoun. | `focus-nde`, `independent-pronouns` | APiCS F106; ex. 60-152–154 |
| `if-clauses` | grammar | Real conditions with *sókí* (also "whether"), and hypothetical ones; French *si* in speech. | `future-ko`, `past-aki` | M20 ch. 8; *sókí*: WAXAL sample [M]; hypothetical forms (judgement) |
| `that-clauses-and-reported-speech` | grammar | Reporting what someone said, thought or knows, with the complementiser or without it; direct quotation is common; no tense shift in reporting. "Seem" is said with "think". | `everyday-connectors` | M20 ch. 8; APiCS F63, F95–98; ex. 60-103, 60-135–144 |
| `time-and-purpose-clauses` | grammar | "When", "before", "after", "until"; "so that" with the subjunctive. | `subjunctive-hortative`, `everyday-connectors` | M20 ch. 8; APiCS F28 (comment: purpose), F99; the time-clause forms (judgement) |
| `imminence-and-volition` | grammar | "About to", "nearly" and "on the point of", and how they overlap with "want". | `future-ko`, `likes-wants-needs` | M97 (title and APiCS bibliography only); the forms (judgement until M97 is read) |
| `noun-derivation-and-class-shifts` | grammar | Making nouns from verbs with class prefixes (agent, abstract, instrument), and the shifts of meaning when a noun moves class. | `noun-classes-and-plurals`, `applicative-el` | M20 ch. 3 |
| `french-verbs-in-lingala` | grammar | French verbs inside Lingala verb frames: which tense and aspect forms carry them, and how. | `french-nouns-in-lingala`, `past-aki` | M20 ch. 10; Bok88; APiCS F334 |
| `iconic-reduplication` | grammar | Repeating a word or root for intensity or repetition ("be very drunk"); reduplication has only these iconic uses. | `common-verbs` | APiCS F26; ex. 60-39 |
| `experiencer-constructions` | grammar | Who is the subject of feelings and pain: "I like X" or "X pleases me" (a causative); "I feel pain in the head" or "the head hurts me". | `causative-is`, `health-vocab`, `likes-wants-needs` | APiCS F66–68; ex. 60-91–95 |
| `reference-tracking-yango` | grammar | The discourse uses of yango, the inanimate free pronoun met from A1 in `independent-pronouns`: pointing back across sentences to the thing or situation just mentioned, the fixed links for "that is why", and keeping track of who and what across sentences with pronouns, demonstratives and repetition. | `independent-pronouns`, `demonstratives-lingala` | Added 9 Dec 2026 (session 8). yango rank 7 in balanced v2 [V computed]; its discourse uses (judgement, [I]) |
| `work-and-study-vocab` | vocabulary | Work, school and university. | `jobs-vocab` | CEFR |
| `technology-phone-vocab` | vocabulary | Phones, the internet and social media, much of it French. | — | CEFR; (judgement) |
| `news-and-public-life-vocab` | vocabulary | Politics, society and events as named in news broadcasts. | `formal-register` | CEFR; APiCS F315 |
| `music-and-lyrics-vocab` | vocabulary | The vocabulary of rumba and gospel songs. | `leisure-music-sport-vocab` | (judgement) |
| `church-and-religion-vocab` | vocabulary | Church vocabulary, for recognition: much public and broadcast Lingala is religious. | — | lingala-pilot §5.1 [M] (religious share of web text); (judgement) |
| `housing-and-admin-vocab` | vocabulary | Renting, services, offices and simple forms. | `home-vocab` | CEFR |
| `false-friends` | vocabulary | French words used in Kinshasa Lingala with a shifted or narrower meaning, keyed by native language (French natives first). Only meanings attested in Okiri's captions are taught. | `french-nouns-in-lingala` | Added 9 Dec 2026 (session 8): shared id (`can-do.md` §2). Content gated by attestation (§12) (judgement) |
| `tone-in-connected-speech` | pronunciation | How tones spread and stay stable across words in fast speech. | `grammatical-tone` | M20 ch. 2 (tone spreading and stability) |
| `expressing-opinion` | phrasing | Giving and asking for opinions, agreeing and disagreeing. | `that-clauses-and-reported-speech` | CEFR |
| `sequencing-a-story` | phrasing | Telling events in order, with time links. | `past-aki`, `time-and-purpose-clauses` | CEFR |
| `cause-and-consequence` | phrasing | Reasons and results beyond the basic connectors. | `everyday-connectors` | CEFR |
| `complaints-and-problems` | phrasing | Explaining what is wrong and asking for it to be put right. | `polite-requests`, `past-aki` | CEFR |
| `hopes-plans-ambitions` | phrasing | Wishes, intentions and plans. | `future-ko`, `if-clauses` | CEFR |
| `online-comments-and-replies` | phrasing | Commenting on posts and replying in some detail. | `expressing-opinion`, `informal-messages` | CEFR (as French D9) |
| `summarising-a-short-text` | phrasing | Passing on the information in a clear text on a familiar subject. | `relaying-the-main-point`, `that-clauses-and-reported-speech` | CEFR (as French D9) |
| `checking-understanding` | phrasing | Repeating back, asking for clarification, confirming. | `questions-lingala`, `group-task-language` | CEFR (as French D9) |
| `informal-go-between` | phrasing | Passing on, in Lingala, what someone said in French or another language, for a listener who could not follow it. | `that-clauses-and-reported-speech` | CEFR (as French D9); (judgement: a common Kinshasa situation) |
| `spoken-fillers` | phrasing | The fillers and discourse words of Kinshasa talk ("like this", "so", "only", "really", and French *bon* and *donc*) and what each does. | `spoken-contractions` | WAXAL sample [M] (counts of the Lingala items); the French items and their functions (judgement) |
| `formal-register` | register | Recognising the formal register of news, church and print: fuller noun-class concord, *-ko-* for the present as well as the future, full rather than contracted forms, and formal word choice. | `noun-classes-and-plurals`, `future-ko`, `spoken-contractions` | APiCS F315, F328; full and short forms: WAXAL sample [M] |
| `spoken-vs-written-lingala` | register | How the written language varies: spelling variants, no tone marks, contractions written or not. | `informal-messages`, `spoken-contractions` | M20 ch. 2 (orthography); language-expansion §3.1 [M] |
| `code-switching-norms` | register | When mixing French in is natural, when it is marked, and how it signals social position and closeness. | `french-verbs-in-lingala` | M&B94; M&B98; APiCS F333–335 |

### B2: Vantage

**Can do, in Kinshasa settings:**
- follows a news bulletin and a call-in show at normal speed;
- calls in and makes a point on air;
- argues for and against;
- understands a sermon;
- recognises proverbs when they are used;
- passes on official or medical information from French in Lingala a listener can follow.

**Concepts (43)**
- Grammar (13): `verb-doubling-focus`, `clefts-and-highlighters`, `topic-fronting`, `advanced-relative-clauses`, `counterfactual-conditions`, `reported-questions-and-commands`, `extension-stacking`, `aspect-choice-present`, `past-distinctions`, `unmarked-verb-form`, `aspectual-auxiliaries`, `infinitives-as-nouns`, `formal-morphology-recognition`.
- Vocabulary (7): `news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `word-building`, `lexicalised-extensions`, `arts-culture-vocab`, `science-environment-vocab`.
- Pronunciation (3): `spoken-reductions`, `emphatic-prosody`, `variety-pronunciation`.
- Phrasing (16): `argument-connectors`, `structuring-an-argument`, `hedging-and-nuance`, `polite-disagreement`, `concession-and-opposition`, `narrating-with-tense-shifts`, `reformulating`, `following-news-broadcasts`, `call-in-and-talk-show-talk`, `everyday-idioms`, `proverbs-recognition`, `relaying-detailed-arguments`, `facilitating-a-discussion`, `online-collaboration`, `french-to-lingala-mediation`, `verb-noun-collocations`.
- Register (4): `broadcast-and-church-register`, `kinshasa-street-register`, `code-switching-in-practice`, `respect-and-indirectness`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `verb-doubling-focus` | grammar | Contrastive focus on the action: the verb repeated as an infinitive ("she LENT it, she didn't GIVE it"). Not possible in time clauses. | `focus-nde`, `infinitive-ko` | M20 ch. 9; APiCS F99, F105; ex. 60-151 |
| `clefts-and-highlighters` | grammar | The full focus system: subject and object clefts, the "it is … that" pattern built on the inanimate pronoun + *ndé*, and choosing between highlighters. | `focus-nde`, `relative-clauses-lingala` | APiCS F104; M20 ch. 9; the pronoun + *ndé* pattern: WAXAL sample [M]; the choice between highlighters (judgement) |
| `topic-fronting` | grammar | Moving a topic to the front and leaving a pronoun in its place, as distinct from focus; the contrastive pronoun-first possessive. | `focus-nde`, `objects-after-the-verb` | APiCS F2, F37 (contrastive order); fronting with a resumptive pronoun (judgement; check M20 ch. 9) |
| `advanced-relative-clauses` | grammar | Relatives on instruments, places and times (a resumptive *na* + pronoun, or an applicative verb), headless relatives ("the one who", "what"), and relatives inside relatives. | `relative-clauses-lingala`, `applicative-el` | APiCS F91 (comment), F94; ex. 60-133, 60-134; headless and stacked relatives (judgement) |
| `counterfactual-conditions` | grammar | Unreal and past-unreal conditions ("if I had known …") and "even if" with *ata*. | `if-clauses`, `past-aki` | M20 ch. 8 (to check); *ata*: WAXAL sample [M]; the forms (judgement) |
| `reported-questions-and-commands` | grammar | Indirect questions (with *sókí* "whether" or a question word) and reported commands and requests with the subjunctive. | `that-clauses-and-reported-speech`, `subjunctive-hortative` | APiCS F97; ex. 60-143, 60-144; *sókí* "whether": WAXAL sample [M] |
| `extension-stacking` | grammar | Combinations and what they mean together: applicative + passive (the beneficiary as subject), causative + applicative, reciprocal + applicative, causative + passive; which orders occur. | `combined-extensions`, `passive-am`, `reciprocal-an` | M20 ch. 6; APiCS F90 (comment); the specific combinations (judgement; to check with the segmenter on WAXAL and captions) |
| `aspect-choice-present` | grammar | Choosing among *-í*, *-aka* and the progressive for present reference: continuous state, discontinuous habit, or a habit limited in time, and what each says about the speaker's view. | `habitual-aka`, `progressive-be-ko`, `present-perfect-i` | APiCS F47, F48, F51; B&M09 |
| `past-distinctions` | grammar | Recognising the finer past distinctions speakers and grammars make: a past habitual ("used to"), recent versus remote past, and a past before the past, some carried by tone. Recognition only. | `past-aki`, `habitual-aka` | M95, M01 (not read); (judgement) |
| `unmarked-verb-form` | grammar | The unmarked verb form with no tense marker, which signals an unconditional future, and how it differs from *-ko-* and from the subjunctive. Recognition only (§12): it is spelt like the subjunctive, so no typed answer can show it was meant. | `future-ko`, `subjunctive-hortative` | APiCS F51 (comment); B&M09 |
| `aspectual-auxiliaries` | grammar | Aspect with auxiliary verbs + infinitive: begin, finish ("have finished", "not finished yet"), keep on; "still" and "already". | `infinitive-ko`, `indefinites-and-negation` | "finish" + *té* and *nanu*: WAXAL sample [M]; the rest (judgement) |
| `infinitives-as-nouns` | grammar | The infinitive as a noun (subject, object, after *ya*), and verb-derived abstract nouns in argument. | `infinitive-ko`, `noun-derivation-and-class-shifts` | M20 ch. 3 and ch. 6 (expected); (judgement) |
| `formal-morphology-recognition` | grammar | Understanding news and church Lingala without being thrown by class concord on adjectives, connectives and demonstratives, or by *-ko-* for the present. | `formal-register`, `combined-extensions` | APiCS F315, F328; the concord forms: G&C88 (not read; judgement) |
| `news-and-media-vocab` | vocabulary | The vocabulary of news bulletins: politics, security, health campaigns, the economy, sport results; much of it French in a Lingala frame. | `news-and-public-life-vocab` | APiCS F315; Radio Okapi Lingala journal (lingala-pilot §3.1, existence); (judgement) |
| `society-politics-vocab` | vocabulary | Government, elections, rights, the churches in public life, and social questions. | `news-and-public-life-vocab` | (judgement) |
| `business-and-economy-vocab` | vocabulary | Trade, prices, wages, the informal economy and mobile money at a discussion level. | `market-money-vocab`, `work-and-study-vocab` | (judgement) |
| `word-building` | vocabulary | Class prefixes as a word-building system (abstract, agent, place and manner nouns, the diminutive *mwâ*), and guessing a new word from root + prefix. | `noun-derivation-and-class-shifts` | M20 ch. 3; APiCS F8; WAXAL sample [M] |
| `lexicalised-extensions` | vocabulary | Extended verbs whose meaning has drifted from the base, learnt as lemmas linked to it. | `combined-extensions` | WAXAL sample [M] (lexicalised causatives among the most frequent verbs); lingala-pilot §3.2 (lemma decision); the meanings (judgement) |
| `arts-culture-vocab` | vocabulary | Rumba and gospel, theatre, dance, fashion and the *sape*, film and TV. | `music-and-lyrics-vocab` | (judgement) |
| `science-environment-vocab` | vocabulary | Public-health campaigns, the river and forest, floods and erosion, climate and basic science as discussed in Lingala media; mostly French terms in a Lingala frame. | `news-and-public-life-vocab`, `weather-nature-vocab` | Added 9 Dec 2026 (session 8): shared id (`can-do.md` §2). News skew of the radio list [V-doc `lingala-frequency.md` §8.5]; contents (judgement) |
| `spoken-reductions` | pronunciation | Fast Kinshasa speech: contractions, dropped syllables and vowels merging across words, as heard in talk shows and theatre. | `tone-in-connected-speech`, `spoken-contractions` | WAXAL sample [M] (contractions); the rest (judgement) |
| `emphatic-prosody` | pronunciation | Stress and pitch for emphasis and contrast (as in verb-doubling focus) while keeping lexical tones distinct. | `tone-in-connected-speech` | APiCS ex. 60-151 (comment: stress marks contrast); the interaction with tone (judgement) |
| `variety-pronunciation` | pronunciation | Hearing Brazzaville, north-western and formal pronunciations: seven vowels, less raising of close *o*, and the more French-like phonology of educated speakers. | `open-and-close-e-o` | APiCS F327, F330, F333 |
| `argument-connectors` | phrasing | Linking an argument (in addition, however, therefore, on the other hand, finally), with both Lingala connectors and the French ones Kinshasa speakers use. | `cause-and-consequence`, `expressing-opinion` | WAXAL sample [M] (French connectors in speech); (judgement) |
| `structuring-an-argument` | phrasing | Building an argument: claim, reasons, example, conclusion. | `argument-connectors` | CEFR; (judgement) |
| `hedging-and-nuance` | phrasing | Softening claims: "I think that …" (there is no "seem"), the ability verb for "may, might", "a bit" and "maybe". | `that-clauses-and-reported-speech`, `ability-and-obligation` | APiCS F55, F63; (judgement) |
| `polite-disagreement` | phrasing | Disagreeing without giving offence, especially with older or senior people. | `hedging-and-nuance`, `respectful-address` | (judgement) |
| `concession-and-opposition` | phrasing | Conceding a point and contrasting two ideas: "even if", "although", "whereas", "however". | `argument-connectors`, `counterfactual-conditions` | (judgement) |
| `narrating-with-tense-shifts` | phrasing | Keeping a story's time frame: the past for events, habitual and progressive for background, *-í* for results that matter now; quoting speech directly. | `sequencing-a-story`, `aspect-choice-present` | B&M09; APiCS F95; (judgement) |
| `reformulating` | phrasing | Saying something again in other words, to clarify or simplify. | `checking-understanding` | CEFR |
| `following-news-broadcasts` | phrasing | How a Lingala news bulletin is built (headlines, reports, quoted officials, French sound bites), and following its main points at broadcast speed. | `news-and-media-vocab`, `formal-morphology-recognition` | APiCS F315; Radio Okapi Lingala journal (existence); (judgement) |
| `call-in-and-talk-show-talk` | phrasing | Taking part in radio and TV call-ins and talk shows: greeting the host, taking and holding the floor, making a point on air. | `expressing-opinion`, `spoken-fillers` | APiCS F316 (call-ins: widespread); (judgement) |
| `everyday-idioms` | phrasing | Figurative expressions of daily talk, many built on body parts (heart, stomach, head, eyes) and on "eat", "see" and "hear". | `feelings-vocab`, `body-vocab` | (judgement) |
| `proverbs-recognition` | phrasing | Noticing that a proverb is being used, the formulas that introduce one, and getting its gist. Proverbs as a category of Lingala speech. | `everyday-idioms` | (judgement; no proverb collection was found or read) |
| `relaying-detailed-arguments` | phrasing | Passing on the detailed information and arguments of a longer text or talk. | `summarising-a-short-text`, `reformulating` | CEFR (as French D9) |
| `facilitating-a-discussion` | phrasing | Inviting reactions, asking people to expand, building on their ideas and keeping a disagreement civil. | `checking-understanding`, `polite-disagreement` | CEFR (as French D9) |
| `online-collaboration` | phrasing | Coordinating a group task in a chat thread: linking to others' contributions and sorting out misunderstandings. | `online-comments-and-replies`, `polite-disagreement` | CEFR (as French D9) |
| `french-to-lingala-mediation` | phrasing | Passing on official, medical or administrative information heard or read in French, in Lingala a listener can follow: an everyday Kinshasa go-between task. | `informal-go-between`, `news-and-media-vocab` | APiCS F321, F322 (comment: switching to Lingala to ensure comprehension); (judgement) |
| `verb-noun-collocations` | phrasing | Fixed verb + noun pairs built on a few light verbs (hit, do, take, give, eat), learnt as units, where English and French use a different verb. | `common-verbs`, `lexicalised-extensions` | Added 9 Dec 2026 (session 8): shared id (`can-do.md` §2), checklist V3. Which pairs: attested items only (§12) (judgement) |
| `broadcast-and-church-register` | register | Understanding formal Lingala in news, sermons and announcements (full forms, concord, Bible-derived vocabulary, careful pronunciation) and how it differs from street Lingala. | `formal-register`, `church-and-religion-vocab` | APiCS F315, F328; WAXAL sample [M] (full against short forms); lingala-pilot §5.1 |
| `kinshasa-street-register` | register | Following fast, informal Kinshasa talk: dense French insertion, contractions, nicknames and the commonest slang words. | `spoken-contractions`, `code-switching-norms` | APiCS F333–335; WAXAL sample [M]; slang (judgement) |
| `code-switching-in-practice` | register | When French insertion is unmarked (numbers, times, technical, school and work topics, discourse words) and when it is marked: whole French clauses with an elder in an informal setting, or in a rural or church setting, can sound distant or showy. | `code-switching-norms` | M&B94; M&B98; Bok88; APiCS F333–335; the specific settings (judgement) |
| `respect-and-indirectness` | register | Deference to elders, in-laws and authorities through indirectness, titles and the subjunctive; refusing and criticising without loss of face. | `polite-requests`, `respectful-address` | (judgement) |

**Placement notes.**
- **Formal grammar is comprehension at B2.** `formal-morphology-recognition` and
  `broadcast-and-church-register` let the learner follow news and sermons. Production of
  formal concord is C1 (`formal-concord-production`), and its items should not be generated
  until the concord forms are sourced (Meeuwis 2020 or Guthrie & Carrington).
- **`past-distinctions` is recognition only.** It stays so until Meeuwis 1995 is read.
- **Proverbs start at B2 as recognition.** Using them is C1; playing on them is C2.

### C1: Effective operational proficiency

**Can do, in Kinshasa settings:**
- moves between street, neutral and formal Lingala in one conversation;
- uses proverbs appropriately;
- follows youth talk and comedy;
- speaks at a wedding or mourning gathering;
- discusses the news;
- writes a coherent longer post or letter;
- explains a proverb or song reference to an outsider.

**Concepts (29)**
- Grammar (5): `narrative-aspect-control`, `information-structure-control`, `formal-concord-production`, `clause-chaining`, `modality-nuance`.
- Vocabulary (5): `ideophones-and-expressive-words`, `kinshasa-slang-lexicon`, `lingala-varieties-lexicon`, `synonym-precision`, `academic-and-administrative-lingala`.
- Pronunciation (2): `expressive-intonation`, `french-accented-lingala`.
- Phrasing (11): `proverbs-in-use`, `figurative-language-of-songs`, `oral-storytelling-conventions`, `debate-and-persuasion`, `wordplay-and-humour`, `media-commentary`, `public-speaking-and-ceremony`, `written-cohesion`, `synthesis-of-sources`, `steering-a-discussion`, `explaining-cultural-references`.
- Register (6): `register-switching`, `youth-language-awareness`, `code-switching-as-strategy`, `strong-language-awareness`, `online-tone-and-register`, `political-speech-register`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `narrative-aspect-control` | grammar | Controlling tense and aspect across a long narrative: foreground and background, flashbacks, present forms used for vividness. | `narrating-with-tense-shifts`, `past-distinctions` | B&M09; (judgement) |
| `information-structure-control` | grammar | Choosing word order, topic, focus and verb doubling to steer emphasis across extended speech. | `clefts-and-highlighters`, `topic-fronting`, `verb-doubling-focus` | M20 ch. 9; (judgement) |
| `formal-concord-production` | grammar | Producing formal concord and *-ko-* for the present in prepared text (a speech, an announcement, a letter) when the setting calls for it. | `formal-morphology-recognition` | APiCS F328; (judgement) |
| `clause-chaining` | grammar | Long sentences in speech: consecutive verbs with no connector (take … and give), juxtaposed clauses, and embedded relative and purpose clauses. | `time-and-purpose-clauses`, `advanced-relative-clauses` | APiCS F72, F85 (comment); (judgement) |
| `modality-nuance` | grammar | Degrees of certainty and obligation: the epistemic use of the ability verb, necessity, the unconditional future, wishes with the subjunctive. | `hedging-and-nuance`, `unmarked-verb-form` | APiCS F51, F55; (judgement) |
| `ideophones-and-expressive-words` | vocabulary | Ideophones and expressive adverbs that paint sound, manner and intensity; recognising them and their register. Recognition only (§12). | `everyday-idioms` | (judgement; not covered by APiCS or by the summaries read) |
| `kinshasa-slang-lexicon` | vocabulary | Common slang of Kinshasa streets and youth: the words, their sources (French, English, other Congolese languages, inversion) and how fast they date. Recognition, sparing use. | `kinshasa-street-register` | K&M04; Nas15 (recalled citations, not read); (judgement) |
| `lingala-varieties-lexicon` | vocabulary | Lexical differences between Kinshasa, Brazzaville and north-western Lingala. Recognition only (§12). | `variety-pronunciation` | APiCS F329, F332; (judgement) |
| `synonym-precision` | vocabulary | Near-synonyms and Lingala/French doublets: choosing the word for precision and effect. | `word-building`, `lexicalised-extensions` | (judgement) |
| `academic-and-administrative-lingala` | vocabulary | The thin Lingala of school, health, courts and administration: mostly French terms in a Lingala frame, plus the Lingala coinages that exist. | `news-and-media-vocab`, `society-politics-vocab` | APiCS F321, F322, F324; (judgement) |
| `expressive-intonation` | pronunciation | Intonation for irony, surprise, anger, teasing and the storyteller's voice, without losing tone contrasts. | `emphatic-prosody` | (judgement) |
| `french-accented-lingala` | pronunciation | How educated and francophone speakers' Lingala sounds (French *r*, vowel quality, French stress) and how it is read socially; recognising it without copying it. | `french-sounds-in-loanwords`, `variety-pronunciation` | APiCS F183, F333 |
| `proverbs-in-use` | phrasing | Using a proverb to advise, rebuke or close an argument; quoting only its first half; who may use proverbs with whom. | `proverbs-recognition`, `respect-and-indirectness` | (judgement) |
| `figurative-language-of-songs` | phrasing | The figurative language of rumba and gospel lyrics and *libanga* (names called out in songs): following them, and quoting lyrics in talk. | `music-and-lyrics-vocab`, `everyday-idioms` | lingala-pilot §2.7 (candidate); (judgement) |
| `oral-storytelling-conventions` | phrasing | Telling a tale or anecdote the Kinshasa way: openings and closings, audience participation, voices for characters, repetition for effect. | `narrating-with-tense-shifts`, `spoken-fillers` | (judgement) |
| `debate-and-persuasion` | phrasing | Arguing a case at length, rebutting and persuading. | `structuring-an-argument`, `polite-disagreement` | CEFR; (judgement) |
| `wordplay-and-humour` | phrasing | Teasing, banter, puns and the comic styles of *théâtre populaire*. | `everyday-idioms`, `kinshasa-street-register` | (judgement) |
| `media-commentary` | phrasing | Discussing the news: summarising a report, separating fact from opinion, comparing how a Lingala and a French outlet told it. | `following-news-broadcasts`, `debate-and-persuasion` | (judgement) |
| `public-speaking-and-ceremony` | phrasing | Speaking at weddings, mourning gatherings, church and community meetings: forms of address, openings, thanks and closings. | `respect-and-indirectness`, `structuring-an-argument` | (judgement) |
| `written-cohesion` | phrasing | Writing a longer Lingala text (a post, letter or article) that hangs together, with consistent spelling choices. Long written Lingala is rare, so models are few. | `structuring-an-argument`, `spoken-vs-written-lingala` | APiCS F318, F319; (judgement) |
| `synthesis-of-sources` | phrasing | Combining several sources (in Lingala and French) into one coherent account in Lingala. | `relaying-detailed-arguments`, `written-cohesion` | CEFR (as French D9); (judgement) |
| `steering-a-discussion` | phrasing | Weighing viewpoints, summarising and tactfully steering a group towards a conclusion. | `facilitating-a-discussion`, `debate-and-persuasion` | CEFR (as French D9) |
| `explaining-cultural-references` | phrasing | Explaining a proverb, a song reference or a Kinshasa custom to an outsider, and heading off a misunderstanding. | `proverbs-recognition`, `facilitating-a-discussion` | CEFR (as French D9); (judgement) |
| `register-switching` | register | Moving between street, neutral and formal Lingala within one conversation as the audience or topic changes. | `broadcast-and-church-register`, `kinshasa-street-register` | (judgement) |
| `youth-language-awareness` | register | Indoubil and the later Kinshasa youth registers (Langila, Yabacrâne): origins, who uses them, their typical processes (inversion, borrowing, shifts of meaning). Recognition only. | `kinshasa-slang-lexicon` | K&M04; Nas14; Nas15; Ses90 (recalled citations, none read); (judgement) |
| `code-switching-as-strategy` | register | Switching to French for authority, quotation, precision, emphasis or distance, and back to Lingala for solidarity and humour; reading these moves in others. | `code-switching-in-practice` | M&B94; M&B98; Bok88; (judgement) |
| `strong-language-awareness` | register | Insults and taboo words, euphemism around death, sex and illness, and how strong each is. Recognition, and when not to use them. | `kinshasa-street-register` | (judgement) |
| `online-tone-and-register` | register | Lingala online: spelling choices, Lingala/French mixing in comments, and reading the tone of a message. | `online-collaboration`, `register-switching` | (judgement) |
| `political-speech-register` | register | The register of political speeches and rallies: slogans, call and response, proverbs and religious allusion. | `broadcast-and-church-register`, `debate-and-persuasion` | lingala-pilot §2.7 (candidate); (judgement) |

**Placement notes.**
- **Youth language is recognition only:** `kinshasa-slang-lexicon` and
  `youth-language-awareness`. Slang dates fast, varies by neighbourhood, and cannot be
  checked without native input. Generated items may use only forms attested in Okiri's
  captions (§12).
- **Written Lingala at length is rare** (APiCS F318, F319). `written-cohesion` is about
  posts, letters and short articles, not essays.

### C2: Mastery

**Can do, in Kinshasa settings:**
- controls street and formal grammar without mixing them by accident;
- catches and makes allusions to songs, proverbs and politics;
- writes a news item for broadcast;
- explains a report's or sermon's slant;
- mediates between Kinshasa Lingala, other varieties and French-speaking or foreign
  audiences;
- inserts French as a Kinshasa speaker would.

**Concepts (18)**
- Grammar (2): `dual-grammar-control`, `headline-and-announcement-style`.
- Vocabulary (2): `connotation-and-nuance`, `archaic-and-religious-lexicon`.
- Pronunciation (1): `prosody-for-precision`.
- Phrasing (8): `allusion-and-wordplay`, `fine-modification`, `self-repair-and-restructuring`, `genre-conventions`, `writing-for-broadcast`, `explaining-how-a-text-works`, `building-consensus`, `managing-online-friction`.
- Register (5): `social-meaning-of-variation`, `institutional-and-diplomatic-register`, `cross-cultural-mediation`, `mediating-between-varieties`, `code-switching-native-control`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `dual-grammar-control` | grammar | Consistent control of both systems (Kinshasa reduced concord and formal concord), switching between them without mixing them by accident, even while attention is on content. | `formal-concord-production`, `information-structure-control` | APiCS F328; (judgement) |
| `headline-and-announcement-style` | grammar | The compressed, noun-heavy style of headlines, captions and announcements in Lingala media. | `infinitives-as-nouns`, `following-news-broadcasts` | (judgement) |
| `connotation-and-nuance` | vocabulary | The social and emotional charge of near-synonyms and Lingala/French doublets: respectful, blunt, dated, churchly, street. | `synonym-precision` | (judgement) |
| `archaic-and-religious-lexicon` | vocabulary | Older missionary and Bible vocabulary met in hymns, sermons and older print; recognised, not produced. | `broadcast-and-church-register` | lingala-pilot §3.2 (Bible text, excluded from ranking); (judgement) |
| `prosody-for-precision` | pronunciation | Using tone, pitch and rhythm together to make fine points of meaning clear. | `expressive-intonation` | (judgement) |
| `allusion-and-wordplay` | phrasing | Twisted proverbs, allusions to songs, sermons and politics, and jokes that need shared Kinshasa references. | `proverbs-in-use`, `wordplay-and-humour`, `figurative-language-of-songs` | (judgement) |
| `fine-modification` | phrasing | Degree words, limiting clauses and modal nuance that pin a claim down exactly. | `hedging-and-nuance`, `modality-nuance` | (judgement) |
| `self-repair-and-restructuring` | phrasing | Backtracking and rebuilding a sentence around a difficulty so smoothly that the listener hardly notices. | `reformulating`, `spoken-fillers` | CEFR; (judgement) |
| `genre-conventions` | phrasing | How a sermon, a news bulletin, a mourning speech, a song dedication and a theatre scene are built, and producing those a non-professional would. | `public-speaking-and-ceremony`, `written-cohesion` | (judgement) |
| `writing-for-broadcast` | phrasing | Writing a news item, announcement or communiqué in broadcast Lingala. | `genre-conventions`, `formal-concord-production`, `media-commentary` | (judgement) |
| `explaining-how-a-text-works` | phrasing | Explaining how a report, sermon or speech presents its facts and arguments: its slant, register, understatement and irony. | `synthesis-of-sources`, `media-commentary` | CEFR (as French D9); (judgement) |
| `building-consensus` | phrasing | Guiding a discussion of complex topics towards agreement, linking and weighing contributions. | `steering-a-discussion` | CEFR (as French D9) |
| `managing-online-friction` | phrasing | Anticipating and defusing misunderstandings, friction and emotional reactions online. | `online-tone-and-register` | CEFR (as French D9); (judgement) |
| `social-meaning-of-variation` | register | What French share, contractions, vowel quality and slang signal about a speaker's class, age, origin and attitude. | `register-switching`, `code-switching-as-strategy` | APiCS F333–335; M&B98 |
| `institutional-and-diplomatic-register` | register | The language of official statements, communiqués and formal public addresses in Lingala, euphemism included. | `political-speech-register`, `formal-concord-production` | (judgement) |
| `cross-cultural-mediation` | register | Mediating between Lingala speakers and people from another community, allowing for sociocultural and sociolinguistic differences. | `explaining-cultural-references`, `social-meaning-of-variation` | CEFR (as French D9); (judgement) |
| `mediating-between-varieties` | register | Mediating between Kinshasa Lingala and other varieties (Brazzaville, north-western, formal written) and their audiences. | `lingala-varieties-lexicon`, `register-switching` | APiCS F327–332; (judgement) |
| `code-switching-native-control` | register | Matching how much French, and what kind, to the listener and setting as a Kinshasa speaker would, including knowing when not to switch at all. | `code-switching-as-strategy`, `social-meaning-of-variation` | M&B98; APiCS F333–335; (judgement) |

**Why C2 is short.** As in French (`curriculum-map.md`, C2), the C2 descriptors describe
range, precision, ease and control more than new forms. Lingala adds a further reason: the
written and literary range that fills French C2 barely exists (APiCS F318). 16 of the 18 C2 concepts
carry a *(judgement)* mark. Where a C2 row cites APiCS, the citation shows only that the
phenomenon exists.

---

## 7. Where each B2–C2 theme lives

| Theme | B1 and below (foundation) | B2 | C1 | C2 |
|---|---|---|---|---|
| **Complex clauses and focus** | `relative-clauses-lingala`, `focus-nde`, `additive-focus-pe`, `if-clauses`, `that-clauses-and-reported-speech`, `time-and-purpose-clauses` | `verb-doubling-focus`, `clefts-and-highlighters`, `topic-fronting`, `advanced-relative-clauses`, `counterfactual-conditions`, `reported-questions-and-commands`, `infinitives-as-nouns` | `information-structure-control`, `clause-chaining` | `headline-and-announcement-style` |
| **Verb extensions and their combinations** | `applicative-el`, `causative-is`, `reciprocal-an`, `reflexive-mi`, `passive-am`, `agentless-neuter`, `impersonal-they`, `reversive-ol`, `combined-extensions` | `extension-stacking`, `lexicalised-extensions` | `synonym-precision` | — |
| **Aspect nuance** | `present-perfect-i`, `habitual-aka`, `past-aki`, `past-progressive`, `imminence-and-volition` | `aspect-choice-present`, `past-distinctions`, `unmarked-verb-form`, `aspectual-auxiliaries` | `narrative-aspect-control`, `modality-nuance` | `fine-modification` |
| **Register** | `formal-register`, `spoken-contractions`, `spoken-vs-written-lingala` | `broadcast-and-church-register`, `kinshasa-street-register`, `formal-morphology-recognition`, `respect-and-indirectness` | `register-switching`, `formal-concord-production`, `youth-language-awareness` (Indoubil), `kinshasa-slang-lexicon`, `strong-language-awareness`, `political-speech-register`, `online-tone-and-register` | `dual-grammar-control`, `social-meaning-of-variation`, `institutional-and-diplomatic-register`, `archaic-and-religious-lexicon` |
| **Proverbs and idioms** | — | `everyday-idioms`, `proverbs-recognition` | `proverbs-in-use`, `figurative-language-of-songs`, `ideophones-and-expressive-words` | `allusion-and-wordplay`, `connotation-and-nuance` |
| **Discourse and narrative** | `sequencing-a-story`, `spoken-fillers` | `narrating-with-tense-shifts`, `reformulating` | `oral-storytelling-conventions`, `narrative-aspect-control`, `written-cohesion`, `wordplay-and-humour` | `genre-conventions`, `self-repair-and-restructuring` |
| **Argumentation** | `expressing-opinion`, `cause-and-consequence` | `argument-connectors`, `structuring-an-argument`, `hedging-and-nuance`, `polite-disagreement`, `concession-and-opposition` | `debate-and-persuasion` | `fine-modification` |
| **Media and news Lingala** | `news-and-public-life-vocab` | `news-and-media-vocab`, `society-politics-vocab`, `following-news-broadcasts`, `call-in-and-talk-show-talk` | `media-commentary`, `academic-and-administrative-lingala` | `writing-for-broadcast`, `explaining-how-a-text-works` |
| **Mediation** | `relaying-simple-information`, `relaying-the-main-point`, `group-task-language`, `summarising-a-short-text`, `checking-understanding`, `informal-go-between` | `relaying-detailed-arguments`, `facilitating-a-discussion`, `french-to-lingala-mediation` | `synthesis-of-sources`, `steering-a-discussion`, `explaining-cultural-references` | `explaining-how-a-text-works`, `building-consensus`, `cross-cultural-mediation`, `mediating-between-varieties` |
| **Code-switching with French** | `french-in-lingala-awareness`, `french-nouns-in-lingala`, `french-verbs-in-lingala`, `code-switching-norms` | `code-switching-in-practice` | `code-switching-as-strategy` | `code-switching-native-control` |

---

## 8. Code-switching with French: when it is natural and when it is not

This is what the code-switching concepts teach, and what the grader and scene judge assume
(`lingala-pilot.md` §8.3).

**Natural (unmarked) in Kinshasa** [sources as marked]:
- **Numbers, prices, times, dates and phone numbers** in French (judgement; to be measured on
  the "French in Kinshasa speech" list, `lingala-pilot.md` §3.2).
- **Nouns for modern, technical, school, work and administrative things**, with the Lingala
  *ba-* plural and Lingala modifiers (M20 ch. 10; WAXAL [M]).
  - 44% of WAXAL utterances contain at least one French word; about 3% of tokens are French
    (`lingala-pilot.md` §7.3 [M]).
- **French discourse words** (*mais*, *donc*, *bon*) alongside Lingala ones (WAXAL [M]).
- **French verbs inside Lingala verb frames** (M20 ch. 10; Bok88).
- **More French with more education and higher social class,** even into morphology
  (APiCS F333–335).

**Marked: it means something, or it grates.** All judgement, framed by Meeuwis & Blommaert's
view of switching as socially meaningful, which was not read:
- **Whole French sentences** in a Lingala exchange with an older, less schooled or rural
  listener sound distant or showy.
- **French with elders in family and ritual settings** (greetings, mourning, marriage talk),
  where respect is done in Lingala.
- **Full French clauses in broadcast or church Lingala**, where French content words are
  common but whole French clauses appear mostly as quotation.
- **Switching to French to avoid a Lingala word a learner should know.** For a French-native
  learner this is a soft vocabulary target, not an error (`lingala-pilot.md` §8.3).
- **English or another own language.** This is always a switch: a gap, not a code-switch
  (`lingala-pilot.md` §8.3). English words in youth talk and music are a separate, attested
  youth-register feature (K&M04, recalled).

**By level:**
- **A1:** recognise French inside Lingala.
- **A2–B1:** fit French nouns and verbs into Lingala frames, and know the basic norms.
- **B2:** know when switching is unmarked and when it is marked.
- **C1:** switch on purpose (quotation, authority, emphasis, distance) and read others' switches.
- **C2:** match the amount and kind of French to the listener as a Kinshasa speaker would,
  including not switching at all.

---

## 9. Vocabulary targets, and the corpus limits behind them

| Level | Receptive Lingala lemmas, cumulative | French-in-Kinshasa layer | Domains added | Can today's corpora rank this band? |
|---|---|---|---|---|
| A1 | ~1,000 | ~150 (numbers, times, prices, common nouns) | Self, family, food, home, body, market, transport, time | **Yes**, with spoken and web text |
| A2 | ~2,000 | ~300 | Health, routine, travel, people, feelings, leisure, jobs, weather and nature | **Yes** |
| B1 | ~3,000 | ~500 | Work and study, phones, news basics, music, church, housing and admin | **Mostly**; spoken ranks thin out |
| B2 | ~4,500 | ~800 | News and politics, economy, arts and culture, word building, lexicalised extensions | **Partly**; web-weighted, so formal and religious skew |
| C1 | ~6,000 | ~1,200 | Slang (recognition), varieties, ideophones, administrative Lingala, near-synonyms | **No**: beyond about 5,000 lemmas the ranks are noise |
| C2 | ~7,500+ | Open | Archaic and religious (recognition), connotation | **No** |

**These are planning numbers *(judgement)*, not research findings.** No measured per-level
Lingala vocabulary figures exist that I found. A1–B1 copy the French planning numbers
(`curriculum-map.md` §9), as the pilot draft did. B2–C2 are set below French's 5,000,
8,000 and 12,000 for three reasons:
1. **Much of the higher-register vocabulary Kinshasa speakers use is French.** It is counted
   in the separate French-in-Kinshasa layer, not as Lingala lemmas (`lingala-pilot.md` §3.2).
2. **Lingala's written range is narrow.** Literature and editorials are "limited" (APiCS
   F318, F319), so there is no literary long tail of the kind that drives French C2.
3. **The frequency list cannot rank that far** (below).

**The French-in-Kinshasa layer** counts as known for French-native learners and is taught to
everyone else (`lingala-pilot.md` §8.3). Its sizes are judgement. They must be replaced by
counts once the list exists.

**Counting rule.** Extended verbs (applicative, causative and so on) count as their own
lemmas, linked to the base (`lingala-pilot.md` §3.2). That inflates Lingala lemma counts
compared with a dictionary's headwords, which partly offsets the lower B2–C2 numbers.

**The corpus limits, measured where possible:**
- **Spoken text is about 0.5 million words** (WAXAL) plus Okiri's own captions as they grow.
  Web text is about 10–20 million distinct words after deduplication, about a fifth of it
  religious (`lingala-pilot.md` §5.1).
- **In this map's WAXAL sample** of 43,693 tokens [M]:
  - 4,099 distinct word forms, of which 2,467 occur once and only 678 occur five times or
    more;
  - the top 1,000 forms cover 91.3% of tokens, and the top 2,000 cover 95.2%.

  This is a narrow genre (picture description), so coverage is higher than in open talk.
  Scaled to all of WAXAL (about 11 times the sample), roughly 4,000–5,000 forms would occur
  five or more times *(judgement)*. That is word forms, not lemmas, so fewer lemmas.
- **What follows.** Spoken ranks are reliable to about the B1 band. B2 ranks come mainly from
  web text, with its formal and religious skew (filtered as `lingala-pilot.md` §3.2 says).
  Above about 5,000 lemmas, nothing available today ranks reliably. The caption flywheel
  (about 7–8 million words per 1,000 video hours, `lingala-pilot.md` §5.4) is the only route
  to C1/C2 ranks. **Until then the C1 and C2 targets are not checkable,** and the level-up
  rule's "proven high-frequency words" part should use only bands up to B2 for Lingala.

---

## 10. Pronunciation inventory (for the pronunciation card)

For the pronunciation card (`redesign-pass3-notes.md`, "Pronunciation and cadence are taught
in every language"): sounds, tones, rhythm and intonation, with feedback once calibrated. Not
counted for level-up (D8). Reference audio comes from native clips cut by caption
timestamps, and from the ElevenLabs Lingala voice, never stitched from words.

### 10.1 Vowels

| Item | Kinshasa Lingala (taught) | Formal / north-western (recognised) | Source | Card treatment |
|---|---|---|---|---|
| Inventory | Five vowels, three heights: *i, e, a, o, u* | Seven: adds open *ɛ* and *ɔ* | APiCS F121, F252–259, F327 | Listen-and-repeat for the five; recognition pairs for *e/ɛ* and *o/ɔ* in north-western and formal audio |
| Open and close *e*, *o* (`open-and-close-e-o`) | Not contrastive. Open-sounding vowels may be heard, but the distinction is not taught as meaningful *(judgement on the phonetics)* | Contrastive (APiCS F327); written *ɛ*, *ɔ* in dictionaries, many courses and some formal print *(judgement)* | APiCS F254, F259, F327 | Recognition only; the grader folds *ɛ→e* and *ɔ→o* (`lingala-pilot.md` §8.1) |
| Close *o* raising | Close *o* tends upward towards *u* in Kinshasa | Less raising | APiCS F327 | Listening note; both accepted |
| Nasal vowels | None | None | APiCS F122, F285–291 | Contrast drill for French natives (§11) |
| Schwa | None: every vowel is full | — | APiCS F123 | Contrast drill: no reduction in unstressed positions |
| Length | No long vowels | — | APiCS F274–282 | Vowel sequences across morpheme boundaries are separate vowels *(judgement)* |
| Quality | Pure, no glides | — | APiCS inventory (no diphthongs listed) | Contrast drill for English natives (§11) |

### 10.2 Tone

| Item | What to teach | Source | Card treatment |
|---|---|---|---|
| Two level tones | High and low, for word meaning and for grammar | APiCS F120; M20 ch. 2 | Pitch-contour view against native audio |
| Contour tones | Falling = high + low, rising = low + high, on one syllable; always analysable, never contrasting with level tones. APiCS writes them with a circumflex (*-zô-*, *mwâ*) | APiCS F120 (comment); F43; F8 | Hear and imitate the fall on single syllables |
| Lexical tone pairs (`lexical-tone-pairs`) | Words that differ only in tone | APiCS ex. 60-171–175 | Two recordings, pick one; never typed |
| Grammatical tone (`grammatical-tone`) | The subjunctive's high tone on the subject prefix. Against the unmarked form (same spelling) only the prefix tone differs. Against the *-í* form of a vowel-final root (which surfaces as a high final *-á*) both the prefix tone and the final tone differ; with consonant-final roots the two are spelt differently, so they are no tone pair (ex. 60-173, re-read 9 Dec 2026 [V]). The past *-ákí* and *-í* are both high | APiCS ex. 60-140, 60-143, 60-173; glosses throughout | Minimal-pair listening; scene judge never scores tone (`lingala-pilot.md` §8.2) |
| Complementiser against negator | The short complementiser *te* (ex. 60-135, re-read 9 Dec 2026 [V]) and the negator *té* are written alike in everyday spelling and differ by tone. The full complementiser *ete* is spelt differently | APiCS ex. 60-135, 60-137 vs 60-15, 60-146 (written with and without the accent) | Listening contrast; a reading note in `that-clauses-and-reported-speech` |
| Tone in connected speech (`tone-in-connected-speech`) | Spreading and stability across words | M20 ch. 2 (topic only) | Phrase-level imitation; details *(judgement)* until M20 is read |
| Downdrift and phrase pitch | Pitch lowering across a statement | *(judgement)*: common in tone languages, not in any source read | Contour view only, no scoring |
| Emphasis over tone (`emphatic-prosody`) | Stress and pitch for contrast, keeping tones distinct | APiCS ex. 60-151 (comment) | B2 imitation |
| Tone patterns for drills | Two-syllable words in the four combinations (high-high, high-low, low-high, low-low), then three-syllable words; frequency of each pattern to be counted from a tone-marked word list | *(judgement)* | Progression from single words to phrases |

### 10.3 Consonants

| Item | Detail | Source | Card treatment |
|---|---|---|---|
| Prenasalised stops (`prenasalised-consonants`) | *mb*, *nd*, *ng* [ŋg]: major; *nz*: minor. Each is one onset (only simple onsets exist) | APiCS F118, F129, F231, F232, F235, F243 | Word-initial drills: one sound, not "em-b" with a vowel |
| Voiceless nasal clusters | *mp*, *nt*, *nk*, *ns* in spelling; some words are written with or without the nasal | Spelling variation seen in APiCS ex. 60-26 against WAXAL [M] (9 with the nasal, 1 without); the inventory itself *(judgement)* | Recognition; both spellings accepted |
| Velar nasal | Only before *g* | APiCS F182; ex. 60-191 | Covered by *ng* |
| Palatal nasal | Not a phoneme; *ny* is *n* + *y* | APiCS F128, F181 | Note for French natives (*gn*) |
| *f, v, s, z* | Present | APiCS F124, F126, F189, F190, F193, F194 | — |
| *h* | Absent | APiCS F130, F205 | Note: French and English names lose it |
| *sh*, *zh* | Only in loans and names; some speakers say *s* or *z* | APiCS F125, F195, F196 | `french-sounds-in-loanwords` |
| *r* | Only in French loans: an alveolar trill for many speakers, uvular in more French-like speech | APiCS F183, F333 | Both accepted; social note |
| No affricates, aspirates, ejectives or implosives | — | APiCS F137–176 | English natives: no aspiration needed |
| Clicks (paralinguistic) | Dental: disapproval, "no". Bilabial: to get attention | APiCS F108; ex. 60-156–158 | `vocatives-clicks-and-interjections`; audio only |

### 10.4 Syllables, rhythm and intonation

| Item | Detail | Source |
|---|---|---|
| Syllable shape | Consonant + vowel; no codas, no clusters (prenasalised stops count as one consonant) | APiCS F118, F119 |
| Loanwords | French loans are fitted to open syllables by most speakers; more French-like with more education | APiCS F333; the fitting rules *(judgement)* |
| Yes/no questions | Intonation alone (`question-intonation`) | APiCS F103; ex. 60-148 |
| Rhythm | Syllable-timed, with no vowel reduction *(judgement)* | — |
| Social meaning | The higher the social class, the more French-like the phonology | APiCS F333 |

---

## 11. Contrast notes for English and French natives

Contrast notes attach to concepts by native language (`launch-languages.md` §3.1, step 3);
they are not concepts. Explanations come in the learner's language. Notes are *(judgement)*
on the learner side unless marked.

| Concept | English natives | French natives |
|---|---|---|
| `noun-classes-and-plurals` | Plural by prefix, not suffix; the singular prefix changes too | Classes are not gender: no masculine/feminine, and agreement in Kinshasa is light. Do not look for *le/la* logic |
| `subject-markers`, `independent-pronouns` | The third person splits animate and inanimate, not he/she/it | The *il/elle* split does not exist; animate/inanimate does. No *tu/vous* politeness (F18) |
| `no-articles-specific-reference`, `supplementary-ba-plural` | Fine without articles; *ba-* is the nearest thing to "the" with plurals | French natives over-mark definiteness. *ba-* is used for specific or definite plurals only, never "any" (F28) |
| `connective-ya`, `possessive-na-pronoun` | Owned thing first; "my X" is "X of me", with *na* | Order matches *la maison de l'homme*. But pronoun possessors come after, with *na*, unlike *mon/ma/mes*. Avoid *ya* + pronoun except "mine" |
| `adjectives-after-noun`, `degree-words` | Adjective after the noun; "very" after the adjective | Mostly like French order; but no agreement for class, and *mwâ* "a bit" comes first |
| `preposition-na`, `everyday-connectors` | *na* is "and" only between nouns: never join clauses with it (F72) | Same trap with *et*: clauses are juxtaposed or joined with *pé* |
| `having-and-there-is` | "Have" is "be with"; "there is" has no "there" | *avoir* has no equivalent; *il y a* has no *il* (F64, F77) |
| `negation-te` | One particle at the end of the clause, after the object | Like spoken French dropping *ne*, but *té* comes after the object, not after the verb |
| `questions-lingala` | Question words may stay in place; no "do"-support (F12) | Like spoken *tu vas où ?*; no *est-ce que* equivalent, and intonation only for yes/no (F103) |
| `present-perfect-i`, `past-aki` | *-í* is not just "have done": on verbs of state it is the present ("I know") (F51) | Not the *passé composé*: *-í* foregrounds the present result, *-ákí* tells the past event (B&M09) |
| `subjunctive-hortative` | Marked by tone on the subject prefix and spelt like the bare verb form: listen, do not look (ex. 60-140, 60-173) | Not triggered by conjunctions as in French; also used for "let's" and soft commands, and recognised only by ear |
| `that-clauses-and-reported-speech` | No backshift: the reported future stays future (ex. 60-135) | No *concordance des temps*; the complementiser is optional, unlike *que* (F95, F96) |
| `comparison-surpass` | "Taller than" is "tall surpassing" or "surpasses in tallness" (F42) | No *plus… que*: the verb "surpass" carries the comparison |
| `applicative-el` … `passive-am` | One verb with suffixes does what English does with "for", "make", "each other", "be -ed" | Same: no *se faire*, *pour*, *l'un l'autre* words; the verb changes |
| `inclusory-conjunction` | "Marie and I" is "we with Marie" (F20) | *Marie et moi* is *nous avec Marie* |
| `two-level-tones`, `lexical-tone-pairs` | Pitch changes word meaning; do not impose English stress patterns | Pitch changes meaning; French final-syllable prominence must not override tone |
| `vowels-and-open-syllables` | Pure vowels: no glide on *e* and *o*, no reduction to schwa | No nasal vowels: before *mb*, *nd* the vowel stays oral; no schwa; no *e/ɛ* contrast in Kinshasa (F122, F123) |
| `prenasalised-consonants` | *mb*, *nd* at the start of a word, one sound | Do not nasalise the preceding vowel (French reading of *an + b*) |
| `french-in-lingala-awareness`, `code-switching-norms` | French is part of Kinshasa speech: learn the French layer (numbers, times) as well | A head start: French words are free comprehension. But whole French clauses are marked (§8), and loans take Lingala plurals and pronunciation |
| `french-sounds-in-loanwords` | French loans have French sounds for some speakers, Lingala sounds for others | Pronouncing loans exactly as French signals education and class (F333); fitting them to Lingala is the unmarked choice in many settings |
| `respectful-address` | No polite pronoun; respect through titles, as in English | No *vous*: respect is done with kinship titles and greetings (F18) |
| `days-and-time-words` | One word for "yesterday" and "tomorrow": the tense decides | Same; and times and dates are often said in French |

---

## 12. Proving content and grading notes specific to this map

The French template (`curriculum-map.md` §8) and the pilot's additions (`lingala-pilot.md`
§2.8) apply unchanged:
- tone items are audio-only;
- grammar concepts need morpheme-level matchers;
- French-insertion items fix the French part;
- items record their native grounding and carry the beta label.

This map adds:

1. **Recognition-only concepts.** These concepts are proved by listening and multiple
   choice, never by typed or spoken production:
   - `formal-register`
   - `past-distinctions`
   - `formal-morphology-recognition`
   - `open-and-close-e-o`
   - `variety-pronunciation`
   - `french-accented-lingala`
   - `kinshasa-slang-lexicon`
   - `youth-language-awareness`
   - `strong-language-awareness`
   - `archaic-and-religious-lexicon`
   - `proverbs-recognition`
   - `unmarked-verb-form` (added at the resolver pass, 9 Dec 2026: spelt like the subjunctive)
   - `vocatives-clicks-and-interjections` (added at the resolver pass: clicks are audio-only)
   - `ideophones-and-expressive-words` (added at the resolver pass: attested items, recognition)
   - `lingala-varieties-lexicon` (added at the resolver pass: other varieties are recognised, not produced)

   Three of them are grammar (`past-distinctions`, `formal-morphology-recognition`,
   `unmarked-verb-form`), and the mastery rule wants one productive use for grammar. They need the same recognition-only
   exemption that French `passe-simple` (recognition, B2) needs. **This is a decision for
   the FE-21 owner.**
2. **Attestation gate for B2 and above.** With no native reviewer, every generated B2–C2
   item's Lingala must pass the attestation check (`lingala-pilot.md` §5.3):
   - every word form is attested in independent native text;
   - slang, proverb and idiom items use **only** expressions attested in Okiri's captions or
     WAXAL, never invented ones.

   An unattested proverb is worse than none.
3. **No C1/C2-quality label** on generated Lingala until a native judgement exists
   (`lingala-pilot.md` §5.3). The concepts can still be taught. Their items are labelled
   experimental.
4. **Register-tagged grading.** Where a concept teaches the formal register
   (`formal-concord-production`, `writing-for-broadcast`, `dual-grammar-control`), the grader
   expects formal forms. Everywhere else both forms are accepted, and the formal one is
   marked "also correct (formal)" (`lingala-pilot.md` §8.1).

---

## 13. Validation of the graph

**Script:**
`/tmp/claude-0/-home-user-okiri-IOS/8aae1715-e437-564e-8035-eab9af92861a/scratchpad/lnmap/validate.py`
(scratchpad; copy it into `ios/tools/` if it should be kept). Run it with
`python3 -I validate.py docs/curriculum/ln.md`.

**What it reads.** This file, in two independent renderings:
- the per-level concept tables in §6;
- the Implementation list (written as Swift lines when this section was first run; it has
  since been converted to ```` ```concepts ```` rows, and the Swift text is superseded).

**Current check (9 December 2026, session 8).** The repository's own validator,
`python3 docs/curriculum/validate.py docs/curriculum/ln.md`, reads the ```` ```concepts ````
blocks and the level-section bullets. It reports 218 concepts and OK after the session-8
additions. The scratchpad script and the result below are the 8 December record.

**What it checks:**
- ids are kebab-case and unique;
- categories and levels are valid;
- every prerequisite resolves within `ln`;
- no concept is its own prerequisite or repeats one;
- no prerequisite sits above its dependent's level;
- there are no cycles (Kahn's algorithm, with the cycle printed if one exists);
- the tables and the Implementation list agree on id, level, category and prerequisites;
- every row has a source or a *(judgement)* mark;
- the Implementation list's per-level headings match their line counts.

It was also run against deliberately broken copies (an unresolved prerequisite, a level
inversion, a cycle, a duplicate id, a non-kebab id) and failed on each.

**Result on this file:**

```
file: docs/curriculum/ln.md
concepts (tables): 207; (implementation list): 207
per level: A1 43, A2 41, B1 35, B2 41, C1 29, C2 18
per category: grammar 73, phrasing 55, pronunciation 15, register 25, vocabulary 39
prerequisite edges: 307; concepts with no prerequisite: 20; longest chain: 11 concepts
OK: ids unique and kebab-case; every prerequisite resolves; none above its dependent's level; no cycles; tables and Implementation list agree; every row has a source or (judgement)
```

---

## 14. Sources

**Evidence pass, read 2026-12-09 (web pages):** https://apics-online.info/contributions/60,
https://apics-online.info/valuesets/60-315, https://apics-online.info/valuesets/60-327,
https://apics-online.info/valuesets/60-328 (variety paragraph of §1); details in `reviews/ln.md`.

**Read for this map**
- Meeuwis, Michael. 2013. "Lingala structure dataset." In Michaelis, Maurer, Haspelmath &
  Huber (eds.), *Atlas of Pidgin and Creole Language Structures Online*, dataset 60.
  CC BY 4.0. Read through the CLDF export (`github.com/cldf-datasets/apics`, `cldf/values.csv`,
  `parameters.csv`, `examples.csv`) on 7 December 2026: Kinshasa-lect values and comments for
  the features cited, and all 205 Lingala examples (60-1 to 60-205).
- WAXAL (Diack et al. 2026, arXiv:2602.02734), dataset `google/WaxalNLP`, config `lin_asr`,
  CC-BY-SA 4.0. 1,600 train transcripts fetched through the Hugging Face datasets-server
  `rows` API on 7 December 2026, in 16 pages of 100 spread across the split, giving 43,693
  tokens. Counts by regular expression on lower-cased text [M].
- Kunzmann, Janika. 2022. Review of Meeuwis 2020. *Afrikanistik-Aegyptologie-Online*. Read in
  full for `lingala-pilot.md`; the source for M20's chapter topics.

**Named, not read** (full entries in `lingala-pilot.md` §9)
- Meeuwis 2020, *A Grammatical Overview of Lingála* (revised edition); Meeuwis 2021, French
  edition.
- Brisard & Meeuwis 2009 (the *-í* form; read only as summarised in APiCS).
- Meeuwis 1995 (tenses), 1997 (imminence and volition), 2001 (tense and aspect).
- Meeuwis & Blommaert 1994, 1998 (code-switching).
- Bokamba 1988 (code-mixing).
- Guthrie & Carrington 1988 (grammar and dictionary).
- Redden, Bongo et al. 1963, FSI *Lingala Basic Course*.
- Bokamba & Bokamba 2004, *Tósolola na Lingála* (functional-notional syllabus; not obtained).

**Youth language** (recalled citations, not read; details to confirm before citing on a
teaching card)
- **K&M04:** Kiessling, Roland & Maarten Mous. 2004. "Urban youth languages in Africa."
  *Anthropological Linguistics* 46(3).
- **Nas14:** Nassenstein, Nico. 2014. *A Grammatical Study of the Youth Language Yabacrâne.*
  Munich: LINCOM.
- **Nas15:** Nassenstein, Nico. 2015. "The emergence of Langila in Kinshasa (DR Congo)." In
  Nassenstein & Hollington (eds.), *Youth Language Practices in Africa and Beyond.* Berlin:
  De Gruyter Mouton.
- **Ses90:** Sesep N'Sial Bal-a-Nsien. 1990. Work on Indoubil, the Kinshasa youth language
  (title and venue to confirm).

**CEFR.** Council of Europe 2020, *CEFR Companion Volume*, as cited in `curriculum-map.md`
§11. The level summaries in §3 are my paraphrases.

**Repository documents relied on:**
- `docs/lingala-pilot.md`: §2 draft, §3.2, §5, §7, §8;
- `docs/launch-languages.md`: §3;
- `docs/curriculum-map.md`: §7, §8, §9 and the Implementation list;
- `docs/redesign-pass3-notes.md`: the decisions of 8 December 2026;
- `ios/Okiri/Models/ConceptTaxonomy.swift` and `Models.swift` (`GapCategory`,
  `CEFRLevel`).

---

## Judgement calls to verify

Owner decisions and unverified points carried from the reviews (`docs/curriculum/reviews/ln.md`,
disagreement log rows with status `owner`). Each needs the owner, engine work or a source not
read so far; none blocks the curriculum gate.

| Log | Judgement call | What would settle it |
|---|---|---|
| L6 | Tone chain: `two-level-tones` gates 40 concepts through `subjunctive-hortative` and `question-intonation`. Tone-audio items as a release gate for ln A2, or relax those edges | Owner decision |
| L3 | Whether `subjunctive-hortative` becomes a prerequisite of `ability-and-obligation` | Follows L6 |
| L7 | The shipped vocabulary order needs a true radio-free ranking | Rebuild from full per-source counts without the radio, or re-transcribe the CSRC radio with Omnilingual ASR after measuring its WER |
| L9 | Whether `oral-storytelling-conventions` and `dual-grammar-control` stay counted for level-up before any native judgement exists | Owner decision |
| L10 | *lobí*/*lelo* as the yesterday-tomorrow and today words; the ɛ/ɔ harmony variants of -el-, -is-, -ol- [I] | Meeuwis 2020 (about €150) or a dictionary read at the source |
| L11 | *yango* "that is why" links and the *te*/*ete* split [I, APiCS where read] | Meeuwis 2020 |
| L12 | Whether the MMS model's NonCommercial licence binds its transcripts | Legal view, only if the v2 radio ranks are wanted commercially |
| L13 | The bundle's `recognitionOnlyIds` must carry the 15 ids of §12 item 1; FE-21 must exempt `past-distinctions`, `formal-morphology-recognition`, `unmarked-verb-form` | Engine and owner |
| L14 | Audio-choice quick checks, the mediation format (g) and Talk/Text scene cards, without which the concepts listed in the notes are provable on the lesson path only | Engine work |
| L15 | The yes words, the tag *té?* and answers to negative questions (`yes-no-answers-and-tags`) [I] | Attested exchanges (FSI dialogues, captions) |
| L16 | The finer pasts (`past-distinctions`) and tone in connected speech | Meeuwis 1995 and Meeuwis 2020 ch. 2 |
| L17 | Whether the ElevenLabs Lingala voice produces the subjunctive's high prefix | A TTS tone check; caption audio only until then |
| L18 | `docs/curriculum/README.md` still says this map fails `validate.py` | The README's owner corrects it |
| L20 | No native review; idiom, proverb, slang, collocation and false-friend items wait for the attestation gate (§12 item 2) | Engine work; owner policy on native review |
| L21 | No corpus has conversation; market and kin vocabulary ranks are placeholders | Okiri captions |

---

## Completeness checklist

The coverage block of `docs/languages/STANDARD.md` §3.4, built at the migration (9 December
2026) from the completeness table that was in the notes (checklist G1–G30, P1–P6, V1–V4,
R1–R4, S1–S3) and this map. One row per universal domain of STANDARD §3.3; `shared:` rows for
the shared ids of `can-do.md` §2 that this map realises under a Lingala-specific id or leaves
out; `specific` rows for the Lingala concepts no domain or shared id covers. Notes that make a
claim about Lingala carry a tag or *(judgement)*; untagged structural notes restate this map.

```coverage
g-nominal-classification | noun-classes-and-plurals, noun-derivation-and-class-shifts | Noun classes marked by singular/plural prefix pairs; no grammatical gender; concord light in Kinshasa, full in the formal register (APiCS F22, F23, F25 [V-doc])
g-determiners-definiteness | no-articles-specific-reference | No articles; definiteness and specificity from context, demonstratives and word order
g-number | noun-classes-and-plurals, supplementary-ba-plural, associative-plural-ba | Plural by prefix swap; supplementary ba- on loans and kin; associative ba- + name
g-personal-reference | subject-markers, independent-pronouns | Pro-drop through the subject prefix, animate/inanimate split in the third person; free pronouns for emphasis; no polite pronoun
g-present-nonpast | present-perfect-i, progressive-be-ko, habitual-aka, aspect-choice-present | No single present: the -í form (states), the progressive and habitual -aka share it
g-core-irregular-verbs | copula-to-be, having-and-there-is, common-verbs | Verb morphology is largely regular (no irregular conjugation classes are claimed) [I]; the core verbs are "be" with its short forms, "have" as "be with", and the high-frequency verbs of common-verbs
g-copula-existential | copula-to-be, having-and-there-is | One "be" for identity, description and location; existence with no dummy subject
g-possession | connective-ya, possessive-na-pronoun, having-and-there-is | ya for nouns, na + pronoun for pronoun possessors, "have" = "be with"
g-negation-basic | negation-te, yes-no-answers-and-tags | Clause-final té after the object; short answers and tags
g-questions-basic | questions-lingala, yes-no-answers-and-tags | Yes/no by intonation alone (pronunciation side: question-intonation); question words in place or fronted
g-modification-basic | adjectives-after-noun, quality-words, degree-words | Few true adjectives, after the noun; many qualities are verbs or ya phrases
g-space-basic | preposition-na, locative-relational-nouns | One general preposition na; place by relational nouns + ya; direction in the motion verb
g-modality-basic | likes-wants-needs, ability-and-obligation | "Want" at A1 in likes-wants-needs; "can", "must" and permission at A2
g-future-near | future-ko, imminence-and-volition | -ko- future from A1; imminence ("about to") at B1
g-past-core | past-aki, present-perfect-i, past-progressive | General past -ákí against the -í present result
g-past-aspect | past-progressive, habitual-aka, past-distinctions, narrative-aspect-control | Past progressive and habitual contrasts; finer pasts B2 recognition
g-future-simple | future-ko, unmarked-verb-form | One future marker -ko- (same as the near future); the unmarked form's future reading at B2
g-object-reference | objects-after-the-verb, independent-pronouns | No object prefixes in Kinshasa (APiCS F17 [V-doc]); objects are free pronouns after the verb
g-reflexive-middle | reflexive-mi, agentless-neuter | Reflexive mí-; middle/neuter extension at B1
g-imperative | imperative-lingala, prohibitive, subjunctive-hortative | Bare imperative, infinitive + té prohibitive, subjunctive for "let's" and polite commands
g-comparison | comparison-surpass, superlative-and-equality | Comparison with a "surpass" verb; superlative and equality patterns
g-adverbs | degree-words, duration-frequency-and-since | No adverb-forming morphology [I]; adverbial meanings by separate words, degree words after the adjective or verb
g-time-relations | duration-frequency-and-since, progressive-be-ko, present-perfect-i | Since, for, ago, frequency; in progress by the progressive; "just done" by the -í form
g-deixis | demonstratives-lingala | Two-way demonstratives after the noun, before it for contrast
g-quantity | quantifiers-and-distributives, numbers-time | All, many, few, other, each; numerals after the noun; distributives
g-relative-basic | relative-clauses-lingala | Relatives after the noun, introduced by the demonstrative form or nothing
g-necessity-obligation | ability-and-obligation | "Must" and necessity frames (judgement, owner item)
g-word-order-clauses | adjectives-after-noun, negation-te, relative-clauses-lingala, focus-nde, topic-fronting | SVO in main and subordinate clauses, modifiers after the noun, negator clause-final; departures by focus and fronting
g-case-system | n/a | No case morphology on nouns (no case, no gender: notes old §1 G2; APiCS [V-doc map]); relations by word order, na, ya and relational nouns; pronoun forms are in g-personal-reference
g-conditional-hypothesis | if-clauses, counterfactual-conditions | sókí "if" attested [V-doc map, WAXAL count]; hypothetical forms open
g-mood-intro | subjunctive-hortative | The subjunctive, marked by a high tone on the subject prefix (APiCS ex. 60-173 [V])
g-anteriority-past | past-distinctions, narrating-with-tense-shifts | late: the past before the past is among the finer pasts of Meeuwis 1995 (not read), held at B2 as recognition (map §0 weakness 3); at B1 sequence is carried by -ákí with time words and sequencing-a-story
g-pronoun-system-extended | possessive-na-pronoun, demonstratives-lingala, questions-lingala, reference-tracking-yango | Stand-alone "mine" with ya + pronoun, demonstrative pronouns, question pronouns, yango as the discourse pronoun
g-relative-extended | relative-clauses-lingala, advanced-relative-clauses | The A2 relative already has the resumptive na + pronoun for instruments; place, time, headless and nested relatives at B2
g-nonfinite-basic | infinitive-ko, aspectual-auxiliaries, infinitives-as-nouns | The infinitive after want, go and auxiliaries from A1; no gerund
g-reported-speech-basic | that-clauses-and-reported-speech | Complementiser te/ete; no backshift
g-negation-extended | indefinites-and-negation, prohibitive | Not yet (nanu … té), nobody, nothing; never and no longer are judgement (owner item)
g-passive | passive-am, agentless-neuter, impersonal-they | Passive extension, neuter extension, impersonal "they"
g-counterfactual-past | counterfactual-conditions | Unreal conditions (forms judgement)
g-mood-full | subjunctive-hortative, time-and-purpose-clauses, modality-nuance | One irrealis mood, the subjunctive; its triggers ("so that", "want someone to") and nuance; no past subjunctive is claimed [I]
g-reported-speech-full | reported-questions-and-commands | sókí for "whether"; commands with the subjunctive
g-future-anteriority | time-and-purpose-clauses, present-perfect-i | No future-perfect form in the sources read [I]; anteriority in the future by "when/after" clauses and the -í form's completed reading [I]
g-causative | causative-is | Causative extension -is-
g-information-structure | focus-nde, additive-focus-pe, verb-doubling-focus, clefts-and-highlighters, topic-fronting, information-structure-control | ndé highlighter, additive pé, verb doubling, clefts and fronting
g-nonfinite-advanced | infinitives-as-nouns, clause-chaining | No participles [I]; the infinitive as a noun and chained clauses
g-indefinites | indefinites-and-negation, quantifiers-and-distributives | Indefinite pronouns and determiners with and without negation
g-literary-forms | formal-morphology-recognition, archaic-and-religious-lexicon | No separate literary tenses [I]; the written formal register (full concord, -ko- present) and the older missionary print are what reading meets
g-sequence-of-tenses | narrating-with-tense-shifts, narrative-aspect-control | No backshift (old notes §1 G20); tense and aspect choice across clauses in narrative
g-formal-syntax | formal-register, formal-concord-production, headline-and-announcement-style | Formal and written Lingala: fuller concord, formal connectors, headline style
g-aspectual-periphrases | progressive-be-ko, past-progressive, aspectual-auxiliaries | "Be" + infinitive and the aspectual auxiliaries (finish, start, still)
g-nominal-style | noun-derivation-and-class-shifts, academic-and-administrative-lingala, headline-and-announcement-style | Nominalisation by class shift; administrative and headline style
p-segmental-inventory | vowels-and-open-syllables, prenasalised-consonants, open-and-close-e-o, french-sounds-in-loanwords | Five vowels, no nasal vowels or schwa; prenasalised stops; seven vowels recognised
p-sound-spelling | alphabet-and-spelling-aloud, spoken-vs-written-lingala | One letter one sound except digraphs; unmarked tone; spelling variants
p-alphabet-script | alphabet-and-spelling-aloud | Latin alphabet; letter names commonly French [I]
p-prosody-word | two-level-tones, lexical-tone-pairs, grammatical-tone | Two-level lexical and grammatical tone, no stress accent
p-intonation | question-intonation, emphatic-prosody, expressive-intonation, prosody-for-precision | Yes/no questions by intonation alone (APiCS F103 [V])
p-connected-speech | spoken-contractions, tone-in-connected-speech, spoken-reductions | Contracted copula, progressive and connectors dominate speech (WAXAL counts [V-doc map])
p-varieties | variety-pronunciation, french-accented-lingala, social-meaning-of-variation | North-western, Brazzaville, formal and French-accented pronunciations
r-address-system | greetings-politeness, respectful-address, vocatives-clicks-and-interjections | No T/V pronouns (APiCS F18 [V-doc]); respect by kin titles, greetings and vocatives
r-spoken-vs-written | spoken-contractions, informal-messages, spoken-vs-written-lingala | Contracted forms in speech, fuller forms in print
r-register-levels | formal-register, broadcast-and-church-register, kinshasa-street-register, register-switching | Formal (news, church, print) against Kinshasa street register
r-informal-and-youth | kinshasa-street-register, kinshasa-slang-lexicon, youth-language-awareness, strong-language-awareness | Street register, slang, Indoubil and successors (recognition)
v-variety-and-borrowing | french-in-lingala-awareness, french-nouns-in-lingala, french-verbs-in-lingala, lingala-varieties-lexicon | French insertion as normal Kinshasa speech; variety lexicon
v-confusable-verbs | likes-wants-needs, experiencer-constructions, false-friends | One verb for like and want; experiencer "like/hurt" patterns; French false friends
v-institutional-lexicon | housing-and-admin-vocab, academic-and-administrative-lingala, institutional-and-diplomatic-register | Offices and forms mostly in French in a Lingala frame
shared:academic-lexicon | academic-and-administrative-lingala | Lingala-specific id with the same target
shared:common-adjectives | quality-words | Few true adjectives; qualities as verbs and ya phrases
shared:days-months-seasons | days-and-time-words | Days, parts of the day and time words; seasons in weather-nature-vocab
shared:directions-vocab | travel-directions-vocab | Directions and travel in one concept
shared:everyday-admin-vocab | housing-and-admin-vocab | Housing and admin in one concept
shared:housing-vocab | housing-and-admin-vocab | Housing and admin in one concept
shared:idiomatic-fluency | proverbs-in-use, wordplay-and-humour, respect-and-indirectness | Idiomatic fluency is carried by proverbs, humour and indirectness (judgement)
shared:idioms | everyday-idioms | At B2, not B1: idioms need attestation (map §12)
shared:irony-and-understatement | wordplay-and-humour, respect-and-indirectness, expressive-intonation | Irony and understatement through humour, indirectness and intonation (judgement)
shared:leisure-sports-vocab | leisure-music-sport-vocab | Music and dance added to the leisure field
shared:likes-and-dislikes | likes-wants-needs | One verb for like and want; love and need with it
shared:literary-and-journalistic-register | broadcast-and-church-register, political-speech-register | The written and broadcast formal registers of Lingala
shared:nature-and-animals-vocab | weather-nature-vocab | Weather and nature in one concept
shared:online-transactions | mobile-money-and-online-transactions | Mobile money is the Kinshasa form of online transactions
shared:places-town-vocab | places-transport-vocab | Town places with transport
shared:professional-writing-register | n/a | Professional writing in Kinshasa is done in French; formal written Lingala is taught in formal-concord-production and institutional-and-diplomatic-register (judgement, old notes §1 V1)
shared:proverbs-and-references | proverbs-recognition, proverbs-in-use | Proverbs as a graded category, attested only
shared:rare-and-literary-lexicon | archaic-and-religious-lexicon | Older missionary and Bible vocabulary
shared:regional-accents | variety-pronunciation | Brazzaville, north-western and formal pronunciations
shared:shopping-money-vocab | market-money-vocab | The market is the setting
shared:storytelling-and-anecdote | oral-storytelling-conventions | Oral narrative conventions
shared:technology-internet-vocab | technology-phone-vocab | Phones are the main device
shared:travel-transport-vocab | travel-directions-vocab | Directions and travel in one concept
shared:weather-vocab | weather-nature-vocab | Weather and nature in one concept
specific | applicative-el, reciprocal-an, reversive-ol, combined-extensions, extension-stacking, lexicalised-extensions | The verb-extension system (applicative, reciprocal, reversive, their combinations and lexicalised forms); causative and passive are in their domains
specific | inclusory-conjunction, iconic-reduplication, ideophones-and-expressive-words, ordinals-and-dates | "We with Marie" for "Marie and I", reduplication, ideophones, ordinals with ya and French dates
specific | bargaining, music-and-lyrics-vocab, church-and-religion-vocab, news-and-public-life-vocab, figurative-language-of-songs, public-speaking-and-ceremony, respect-and-indirectness | Kinshasa settings and genres: the market, rumba and gospel, church, public life, ceremony speech, indirectness
specific | following-news-broadcasts, call-in-and-talk-show-talk, media-commentary, writing-for-broadcast | Media Lingala: news, call-ins, commentary, broadcast writing
specific | code-switching-norms, code-switching-in-practice, code-switching-as-strategy, code-switching-native-control, french-to-lingala-mediation, mediating-between-varieties, dual-grammar-control | French in Lingala and the two grammars (street and formal): switching norms, mediation between French, varieties and registers
```

---

## Implementation list

The `ln` concept list, one block per level in the `can-do.md` §4 format
(`id | name | category | level | prerequisites | can-do ids | description`). Each row maps
one-to-one onto `Concept(id:name:category:cefrLevel:prerequisites:description:)`; the can-do
ids are the extra field the per-language bundle needs.

**Where it goes.** All 218 concepts are new (207 from 8 December, 11 added 9 December). Lingala has no taxonomy in the tree, so
there are no level changes, renames or removals to apply. The lines belong in Lingala's
concept bundle, loaded by language code (`language-expansion.md` §4.4), **not** in the French
`ConceptTaxonomy.swift` array. Until a bundle format exists, a `LingalaConceptTaxonomy` enum
mirroring `ConceptTaxonomy.all` can take the rows unchanged through the same local `c(...)`
helper. Descriptions drop the Markdown italics used in the tables.

| | A1 | A2 | B1 | B2 | C1 | C2 | Total |
|---|---|---|---|---|---|---|---|
| **Concepts** | **47** | **44** | **37** | **43** | **29** | **18** | **218** |
| Grammar | 20 | 23 | 16 | 13 | 5 | 2 | 79 |
| Vocabulary | 13 | 8 | 7 | 7 | 5 | 2 | 42 |
| Pronunciation | 6 | 3 | 1 | 3 | 2 | 1 | 16 |
| Phrasing | 5 | 6 | 10 | 16 | 11 | 8 | 56 |
| Register | 3 | 4 | 3 | 4 | 6 | 5 | 25 |
| **Counted for level-up** (pronunciation excluded, D8) | 41 | 41 | 36 | 40 | 27 | 17 | 202 |

### A1 (47 concepts)

```concepts
noun-classes-and-plurals | Noun classes & plurals | grammar | A1 | - | cando.a1.grammar | Nouns belong to classes marked by a prefix, and each class pairs a singular prefix with a plural one (mo-/ba-, mo-/mi-, li-/ma-, lo-/ma-, e-/bi- and others). The plural prefixes are ba-, mi-, ma- and bi-. Class 9/10 nouns have no singular/plural distinction.
subject-markers | Subject prefixes | grammar | A1 | - | cando.a1.grammar | The subject prefix on every verb, by person and number. In the third person, animate and inanimate subjects take different prefixes. A pronoun subject is normally just the prefix.
independent-pronouns | Independent pronouns | grammar | A1 | subject-markers | cando.a1.grammar, cando.a1.speaking | The free pronouns, used for emphasis, after na and as objects. The third person splits animate and inanimate; the inanimate free pronoun yango (rank 7 in the frequency list) is recognised from A1, and its discourse uses are B1 (reference-tracking-yango). There is no polite "you": the plural is only rarely used to address one person. Short forms of "I" and "it" are frequent in fast speech.
infinitive-ko | Infinitive (ko-) | grammar | A1 | - | cando.a1.grammar | The infinitive (ko- + root + final vowel): the dictionary form, and the form after "want to", "go to" and the auxiliaries.
copula-to-be | "To be" | grammar | A1 | subject-markers | cando.a1.grammar | One verb "to be" for identity, description and location. It can be left out only in the present. In everyday speech it is usually contracted (the short -za forms).
having-and-there-is | Having & "there is" | grammar | A1 | copula-to-be, preposition-na | cando.a1.grammar | "Have" is "be with": there is no verb for owning. What exists is stated with no dummy subject.
present-perfect-i | The -í form (state now, result now) | grammar | A1 | subject-markers | cando.a1.grammar | The high-tone -í form. On a verb of state it gives the present state ("I know", "I am afraid"); on an action verb, a past action whose result holds now, with the present result in the foreground. Taught as the central everyday form. After a vowel-final root the -í surfaces as a high final -á (APiCS ex. 60-173).
progressive-be-ko | Progressive ("be" + infinitive, -zo-) | grammar | A1 | copula-to-be, infinitive-ko | cando.a1.grammar | "Is doing": "be" + infinitive, and its contracted -zo- form, which dominates in spontaneous speech.
future-ko | Future (-ko-) | grammar | A1 | subject-markers | cando.a1.grammar | The future with -ko- before the root: the only tense marker before the root in Kinshasa Lingala. The contracted progressive -zo- (an aspect form, from "be" + ko-) also sits in that slot. (The formal register also uses it for the present; that is B1 recognition.)
negation-te | Negation (té) | grammar | A1 | present-perfect-i | cando.a1.grammar | Negating with the particle té after the verb and its object. The tense form stays the same in the negative.
questions-lingala | Questions | grammar | A1 | subject-markers | cando.a1.grammar | Yes/no questions by intonation alone. Question words for who, what, where, when, how, how many and why, at the start of the sentence or in place. "When" and "how" are built on nouns meaning "moment" and "manner"; "how" also has a one-word form.
connective-ya | Connective ya ("of") | grammar | A1 | noun-classes-and-plurals | cando.a1.grammar | "Of" phrases with the owned thing first: noun + ya + noun. In Kinshasa Lingala ya does not change for noun class. The same pattern builds descriptions (a colour, the sex of an animal).
possessive-na-pronoun | Possessives with pronouns | grammar | A1 | connective-ya, independent-pronouns | cando.a1.grammar | "My", "your", "our": noun + na + independent pronoun, the default. ya + pronoun is used for a stand-alone "mine" or "ours", and before the noun for contrast.
demonstratives-lingala | This & that | grammar | A1 | noun-classes-and-plurals | cando.a1.grammar | A two-way contrast. The demonstrative follows the noun; placed before it, it marks contrast ("this one, not that one"). The same stems serve as pronouns, with a plural prefix.
adjectives-after-noun | Adjectives | grammar | A1 | noun-classes-and-plurals | cando.a1.grammar | Adjectives follow the noun. Some change for plural; none changes for noun class in Kinshasa Lingala. Many qualities are said with verbs or ya phrases instead.
preposition-na | The preposition na | grammar | A1 | - | cando.a1.grammar | The all-purpose na: "with", "and" between nouns (never between clauses), "at/in/to/from" and "by" (the agent). It is optional after verbs of motion. There is no separate "into" or "out of": the verb carries the direction.
no-articles-specific-reference | No articles | grammar | A1 | noun-classes-and-plurals | cando.a1.grammar | There are no articles. "One" and "other" after a noun mark "a certain"; context supplies definiteness.
imperative-lingala | Imperative | grammar | A1 | subject-markers | cando.a1.grammar | Telling someone to do something: the bare imperative, the plural form, and softening it.
locative-relational-nouns | Where things are: inside, on, under | grammar | A1 | connective-ya, preposition-na | cando.a1.grammar, cando.a1.speaking | Location with relational nouns + ya (inside, on top of, under, in front of, behind, beside) after na, and the place adverbs here, there and over there. There are no locative noun classes in Kinshasa Lingala.
yes-no-answers-and-tags | Yes, no & tag questions | grammar | A1 | questions-lingala, negation-te | cando.a1.interaction, cando.a1.grammar | Answering yes/no questions (the yes words, té as "no"), echo questions, and the tag té? ("isn't it?") at the end of a statement.
everyday-vocab | Everyday vocabulary | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.listening | Core words for daily life, people and things.
numbers-time | Numbers & time | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.listening, cando.a1.mediation | Lingala numbers, which follow the noun, and the French numbers Kinshasa speakers use for prices, times, dates and phone numbers.
family-vocab | Family | vocabulary | A1 | - | cando.a1.speaking, cando.a1.vocabulary | Family and extended-kin terms, including those also used as respectful titles.
food-drink-vocab | Food & drink | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.reading | Everyday Congolese foods, drinks and meals.
home-vocab | The home | vocabulary | A1 | - | cando.a1.vocabulary | The house, the compound and everyday objects.
body-vocab | The body | vocabulary | A1 | - | cando.a1.vocabulary | Body parts. One word covers "hand" and "arm", one "finger" and "toe" (disambiguated with ya when needed), and one "body hair" and "feather".
colors-vocab | Colours | vocabulary | A1 | connective-ya | cando.a1.vocabulary | A few basic colour terms. Most other colours are named with a ya phrase ("the colour of …") or a French loan.
market-money-vocab | Market & money | vocabulary | A1 | numbers-time | cando.a1.vocabulary | Market goods, prices, money and quantities.
places-transport-vocab | Places & transport | vocabulary | A1 | - | cando.a1.vocabulary | Places in town, getting about by taxi, bus and motorbike, and directions.
days-and-time-words | Days & time words | vocabulary | A1 | numbers-time | cando.a1.vocabulary | Days, parts of the day and time words. One word, lobí, serves for both "yesterday" and "tomorrow", and the verb's tense tells which; lelo is "today".
common-verbs | Common verbs | vocabulary | A1 | infinitive-ko | cando.a1.vocabulary | The most frequent verbs, learnt in the infinitive. Some cover two English or French meanings (one verb for "hear" and "smell").
quality-words | Describing words | vocabulary | A1 | adjectives-after-noun | cando.a1.vocabulary | The small set of true adjectives, and the frequent words used to describe people and things.
clothing-vocab | Clothes | vocabulary | A1 | - | cando.a1.vocabulary | Clothes, cloth (the pagne) and shoes; many items are French loans with the ba- plural.
two-level-tones | High & low tone | pronunciation | A1 | - | cando.a1.phonology, cando.a1.listening | Lingala has a high and a low tone, used for both word meaning and grammar. Falling and rising tones are combinations of the two and never contrast with them. Everyday writing does not mark tone, so it is learnt by ear.
lexical-tone-pairs | Words that differ by tone | pronunciation | A1 | two-level-tones | cando.a1.phonology | Hearing and saying words that differ only in tone, starting from the attested pairs.
vowels-and-open-syllables | Vowels & open syllables | pronunciation | A1 | - | cando.a1.phonology | Five pure vowels in Kinshasa Lingala, with no nasal vowels, no schwa and no long vowels. Syllables are consonant + vowel units, with no final consonants and no clusters.
prenasalised-consonants | mb, nd, ng, nz | pronunciation | A1 | vowels-and-open-syllables | cando.a1.phonology | The prenasalised mb, nd, ng and (less often) nz, each one sound at the start of a syllable.
question-intonation | Question intonation | pronunciation | A1 | questions-lingala, two-level-tones | cando.a1.phonology, cando.a1.interaction | The melody that turns a statement into a yes/no question, since there is no question particle.
alphabet-and-spelling-aloud | Letters, spelling & reading aloud | pronunciation | A1 | vowels-and-open-syllables | cando.a1.phonology, cando.a1.reading, cando.a1.writing | How Lingala is spelt: letters and sounds, no tone marks in everyday writing (accents and ɛ, ɔ in dictionaries and courses), common spelling variants, and spelling a name or address aloud. Tone-marked spellings are shown with audio as a reading aid at A1–A2 and faded from the start of B1.
introducing-yourself | Introducing yourself | phrasing | A1 | subject-markers, copula-to-be, possessive-na-pronoun, greetings-politeness | cando.a1.speaking, cando.a1.interaction | Name, origin, where you live, family and the languages you speak.
likes-wants-needs | Likes, wants & needs | phrasing | A1 | infinitive-ko, present-perfect-i | cando.a1.speaking, cando.a1.interaction | Saying what you like, want and need. One frequent verb covers "like" and "want" (and "love"); "want to" takes the infinitive.
everyday-transactions | Everyday transactions | phrasing | A1 | market-money-vocab, questions-lingala, respectful-address | cando.a1.interaction, cando.a1.listening | Buying at the market or a shop, paying, and taking a taxi.
simple-online-posts | Simple posts & forms | phrasing | A1 | introducing-yourself | cando.a1.online, cando.a1.writing | A short post, greeting or reaction in a group chat, and a simple form.
relaying-simple-information | Passing on simple information | phrasing | A1 | numbers-time | cando.a1.mediation, cando.a1.reading | Passing on a price, time, name or place from a sign or another person.
greetings-politeness | Greetings & politeness | register | A1 | - | cando.a1.interaction, cando.a1.listening | Greetings, asking after someone's health and family, thanks and leave-taking.
respectful-address | Respectful address | register | A1 | greetings-politeness, family-vocab | cando.a1.interaction | With no polite pronoun, respect comes from kinship titles and terms for elders and strangers, and from how one greets and asks.
french-in-lingala-awareness | French inside Lingala | register | A1 | - | cando.a1.listening, cando.a1.interaction | Recognising that French words, numbers and phrases inside Lingala speech are normal in Kinshasa, and that their share varies with the speaker and setting.
```

### A2 (44 concepts)

```concepts
past-aki | Past (-ákí) | grammar | A2 | present-perfect-i | cando.a2.grammar | The past form -ákí for completed events, as against -í, which puts the present result in the foreground. Extensions sit between the root and the past marker. Finer past distinctions are left to B2.
habitual-aka | Habitual (-aka) | grammar | A2 | present-perfect-i, progressive-be-ko | cando.a2.grammar | The habitual -aka: repeated, discontinuous habits and states (as against the continuous state of -í), and how things are usually called or done. A habit limited in time can take the progressive.
past-progressive | Past progressive | grammar | A2 | past-aki, progressive-be-ko | cando.a2.grammar | "Was doing": "be" in the past + infinitive.
subjunctive-hortative | Subjunctive | grammar | A2 | imperative-lingala, two-level-tones | cando.a2.grammar | The form for "let's", "so that", wishes, soft commands and "want someone to". It is spelt like the unmarked verb form and differs from it only by a high tone on the subject prefix; with vowel-final roots it is also spelt like the -í form, which has a high final vowel instead (APiCS ex. 60-173). So it is taught with audio, and a typed answer proves it only in a frame where nothing else fits ("let's", "so that"). After "want" with the same subject, the infinitive or the subjunctive.
prohibitive | "Don't …" | grammar | A2 | imperative-lingala, negation-te | cando.a2.grammar | Prohibitions: the infinitive followed by té.
objects-after-the-verb | Objects after the verb | grammar | A2 | independent-pronouns | cando.a2.grammar | Objects as nouns or independent pronouns after the verb (Kinshasa Lingala has no object prefixes), and both orders of recipient and thing after "give".
supplementary-ba-plural | Supplementary ba- (definite plural) | grammar | A2 | noun-classes-and-plurals, no-articles-specific-reference | cando.a2.grammar | Adding ba- to a singular or plural noun for a specific or definite plural, never for "any". Not added to nouns whose own prefix is already ba-. Very frequent with French loans.
associative-plural-ba | ba- + name ("X and co.") | grammar | A2 | supplementary-ba-plural | cando.a2.grammar | ba- before a person's name for "that person and their group".
relative-clauses-lingala | Relative clauses | grammar | A2 | demonstratives-lingala | cando.a2.grammar | Relative clauses after the noun, introduced by a particle identical to "this" or by nothing, with a gap for subjects and objects and a resumptive pronoun with na for instruments.
comparison-surpass | Comparing with "surpass" | grammar | A2 | adjectives-after-noun | cando.a2.grammar | Comparing with the verb "surpass": as the main verb, or as an infinitive after the adjective (preferred when the phrases are long). The adjective itself does not change.
ability-and-obligation | Can & must | grammar | A2 | infinitive-ko | cando.a2.grammar | Two verbs for "can": ability from circumstances (also "may, might" and permission) versus knowing how. "Must / have to" with an impersonal "it is necessary" and the subjunctive, and the French faut heard in speech.
reflexive-mi | Reflexive (-mí-) | grammar | A2 | subject-markers | cando.a2.grammar | The reflexive prefix -mí- before the root ("oneself"), distinct from the intensifier "himself".
applicative-el | Applicative (-el-) | grammar | A2 | infinitive-ko, objects-after-the-verb | cando.a2.grammar | The -el- extension: doing something for or to someone, at or on a place, or for a purpose; rarely with an instrument.
causative-is | Causative (-is-) | grammar | A2 | infinitive-ko | cando.a2.grammar | The -is- extension: making or letting someone do something. Many frequent verbs are causatives whose meaning has drifted.
reciprocal-an | Reciprocal (-an-) | grammar | A2 | infinitive-ko | cando.a2.grammar | The -an- extension for "each other".
indefinites-and-negation | Someone, nothing, not yet | grammar | A2 | negation-te, no-articles-specific-reference | cando.a2.grammar | "Someone" and "something" are a generic noun + "one"; with té they mean "nobody" and "nothing". "Not yet" with nanu … té; "never" and "no longer".
ordinals-and-dates | Ordinals & dates | grammar | A2 | connective-ya, numbers-time | cando.a2.grammar, cando.a2.reading, cando.a2.writing | Ordinals as ya + cardinal, with "first" special; and dates.
french-nouns-in-lingala | French nouns in Lingala | grammar | A2 | supplementary-ba-plural, french-in-lingala-awareness | cando.a2.grammar | French nouns inside Lingala: the ba- plural, Lingala modifiers after them, and their pronunciation.
degree-words | Very, too, a bit | grammar | A2 | adjectives-after-noun | cando.a2.grammar, cando.a2.speaking | Degree words follow the adjective, except mwâ ("a bit"), which comes before it. In speech mwâ also comes before nouns, meaning "a little, a small".
inclusory-conjunction | "Marie and I" as "we with Marie" | grammar | A2 | independent-pronouns, preposition-na | cando.a2.grammar | Joining a pronoun and a noun: a plural pronoun + na + the other person ("we with Marie" for "Marie and I"), alongside the plain pronoun-and-noun pattern.
quantifiers-and-distributives | All, many, some, each | grammar | A2 | numbers-time, adjectives-after-noun | cando.a2.grammar | Quantity words after the noun (all, many/much, few/a little, other/some) and the repeated numeral for "one by one", "each" and distribution.
superlative-and-equality | The most, as … as | grammar | A2 | comparison-surpass | cando.a2.grammar | The superlative as "surpass all" (or "surpass everyone"), and equality and likeness with lokola ("like, as") and "the same".
duration-frequency-and-since | How often, how long, since | grammar | A2 | days-and-time-words, preposition-na | cando.a2.grammar, cando.a2.speaking | Counting times with mbala ("once", "often"), how long something lasts, "since" and "from … until"; French time phrases in speech.
health-vocab | Health | vocabulary | A2 | body-vocab | cando.a2.vocabulary | Illness, the doctor and the pharmacy.
daily-routine-vocab | Daily routine | vocabulary | A2 | common-verbs | cando.a2.vocabulary, cando.a2.speaking | The day's routine and household tasks.
travel-directions-vocab | Travel & directions | vocabulary | A2 | places-transport-vocab | cando.a2.vocabulary, cando.a2.listening | Travel in and out of town, directions and landmarks.
describing-people | Describing people | vocabulary | A2 | quality-words | cando.a2.vocabulary, cando.a2.speaking | Appearance and character.
feelings-vocab | Feelings | vocabulary | A2 | present-perfect-i | cando.a2.vocabulary | Emotions and states, many of them verbs of state in the -í form.
leisure-music-sport-vocab | Music, sport & going out | vocabulary | A2 | - | cando.a2.vocabulary | Music, dance, football and going out.
jobs-vocab | Jobs | vocabulary | A2 | - | cando.a2.vocabulary | Jobs and workplaces, many of them French words.
weather-nature-vocab | Weather & nature | vocabulary | A2 | - | cando.a2.vocabulary | Weather, the rainy and dry seasons, the river and animals. Rain "falls" or "hits"; the sex of an animal is given with a ya phrase.
grammatical-tone | Tone that carries grammar | pronunciation | A2 | two-level-tones, subjunctive-hortative | cando.a2.phonology | Hearing and keeping apart forms that tone tells apart: the subjunctive against the unmarked verb form (same spelling; only the subject prefix's tone differs; the unmarked form itself is B2), the subjunctive against the -í form of vowel-final roots (prefix tone and final tone both differ, APiCS ex. 60-173), and the short complementiser te against the negator té.
french-sounds-in-loanwords | French sounds in loanwords | pronunciation | A2 | vowels-and-open-syllables | cando.a2.phonology | Sounds found only in loans and names (the trilled or French r, sh, zh), and the social meaning of a more French-like pronunciation.
open-and-close-e-o | Open & close e and o | pronunciation | A2 | vowels-and-open-syllables | cando.a2.phonology | Kinshasa Lingala has five vowels; north-western and formal Lingala, and dictionaries, add open ɛ and ɔ. Recognising both systems, and the Kinshasa tendency to raise close o towards u.
everyday-connectors | Everyday connectors | phrasing | A2 | negation-te, preposition-na | cando.a2.writing, cando.a2.speaking | "And", "or", "but", "because", "so", "then" and "when". Clauses are joined by juxtaposition or pé, never by na. The French mais and donc are frequent in speech.
invitations-and-arrangements | Invitations & arrangements | phrasing | A2 | subjunctive-hortative, future-ko, days-and-time-words | cando.a2.interaction, cando.a2.online | Suggesting, accepting, declining, and fixing a time and place.
bargaining | Bargaining | phrasing | A2 | everyday-transactions, comparison-surpass | cando.a2.interaction, cando.a2.listening | Haggling at the market: offers, counter-offers, and closing the deal politely.
mobile-money-and-online-transactions | Mobile money & online orders | phrasing | A2 | everyday-transactions | cando.a2.online, cando.a2.reading | Paying, transferring and ordering by phone or online.
relaying-the-main-point | Passing on the main point | phrasing | A2 | relaying-simple-information, everyday-connectors | cando.a2.mediation, cando.a2.reading | Passing on the main point of a short text or announcement, including one heard in French.
group-task-language | Working on a task together | phrasing | A2 | invitations-and-arrangements | cando.a2.mediation, cando.a2.online | Asking what others think, suggesting and agreeing in a shared task.
polite-requests | Polite requests | register | A2 | subjunctive-hortative, respectful-address | cando.a2.interaction | Softening a request with the subjunctive, titles and courtesy phrases.
informal-messages | Text messages | register | A2 | simple-online-posts | cando.a2.writing, cando.a2.online | Texting conventions: spelling variation, abbreviations, French mixed in.
spoken-contractions | Contractions of everyday speech | register | A2 | copula-to-be, progressive-be-ko, independent-pronouns | cando.a2.grammar, cando.a2.listening | Recognising and using the contractions of everyday Kinshasa speech: the short copula, -zo-, the short pronouns, and the short forms of "and, also" and "because". In the WAXAL sample the short copula outnumbers the full one about three to one.
vocatives-clicks-and-interjections | Calling, clicks & interjections | register | A2 | greetings-politeness | cando.a2.interaction | Calling someone with the optional vocative particle after the name; the dental click (disapproval, "no") and the bilabial click (to get attention). Recognition only.
```

### B1 (37 concepts)

```concepts
passive-am | Passive (-am-) | grammar | B1 | applicative-el, preposition-na | cando.b1.grammar | The passive extension -am-, with the agent introduced by na. Some passives are everyday words ("be born").
agentless-neuter | Neuter -an- (no agent) | grammar | B1 | passive-am, reciprocal-an | cando.b1.grammar | The neuter use of -an-: the subject is affected and no agent can be named ("be known", "be visible"). Same form as the reciprocal.
impersonal-they | Impersonal "they" | grammar | B1 | passive-am | cando.b1.grammar | The non-promotional passive: an active verb with the third-person plural "they" (people in general), the agent introduced by na.
reversive-ol | Reversive verbs (-ol-) | grammar | B1 | causative-is | cando.b1.grammar | Verbs that undo another verb's action (open from close, and similar pairs), learnt as lexical pairs rather than as a productive rule.
combined-extensions | Two extensions together | grammar | B1 | applicative-el, causative-is, reflexive-mi, passive-am | cando.b1.grammar | Two extensions on one verb and their order; reflexive + causative for "get oneself …-ed"; the passive inside the progressive.
focus-nde | Focus with a highlighter (ndé) | grammar | B1 | relative-clauses-lingala | cando.b1.grammar | Putting a noun phrase in focus with a highlighter after it (ndé, or a noun used as a highlighter). A focused subject stays in place; a focused object moves to the front.
additive-focus-pe | "Also, too" (pé) | grammar | B1 | focus-nde, independent-pronouns | cando.b1.grammar | "Also" and "too" with pé before or after the word in focus. To put "also" on the subject, the subject must be said as a pronoun.
if-clauses | If-clauses | grammar | B1 | future-ko, past-aki | cando.b1.grammar, cando.b1.speaking | Real conditions with sókí (also "whether"), and hypothetical ones; French si in speech.
that-clauses-and-reported-speech | Reported speech & that-clauses | grammar | B1 | everyday-connectors | cando.b1.grammar | Reporting what someone said, thought or knows, with the complementiser or without it; direct quotation is common; no tense shift in reporting. "Seem" is said with "think".
time-and-purpose-clauses | Time & purpose clauses | grammar | B1 | subjunctive-hortative, everyday-connectors | cando.b1.grammar | "When", "before", "after", "until"; "so that" with the subjunctive.
imminence-and-volition | About to & nearly | grammar | B1 | future-ko, likes-wants-needs | cando.b1.grammar | "About to", "nearly" and "on the point of", and how they overlap with "want".
noun-derivation-and-class-shifts | Nouns from verbs; class shifts | grammar | B1 | noun-classes-and-plurals, applicative-el | cando.b1.grammar | Making nouns from verbs with class prefixes (agent, abstract, instrument), and the shifts of meaning when a noun moves class.
french-verbs-in-lingala | French verbs in Lingala | grammar | B1 | french-nouns-in-lingala, past-aki | cando.b1.grammar | French verbs inside Lingala verb frames: which tense and aspect forms carry them, and how.
iconic-reduplication | Repeating for intensity | grammar | B1 | common-verbs | cando.b1.grammar | Repeating a word or root for intensity or repetition ("be very drunk"); reduplication has only these iconic uses.
experiencer-constructions | Liking & hurting: who is the subject | grammar | B1 | causative-is, health-vocab, likes-wants-needs | cando.b1.grammar | Who is the subject of feelings and pain: "I like X" or "X pleases me" (a causative); "I feel pain in the head" or "the head hurts me".
reference-tracking-yango | Pointing back with yango | grammar | B1 | independent-pronouns, demonstratives-lingala | cando.b1.grammar, cando.b1.writing | The discourse uses of yango, the inanimate free pronoun met from A1 in independent-pronouns: pointing back across sentences to the thing or situation just mentioned, the fixed links for "that is why", and keeping track of who and what across sentences with pronouns, demonstratives and repetition.
work-and-study-vocab | Work & study | vocabulary | B1 | jobs-vocab | cando.b1.vocabulary | Work, school and university.
technology-phone-vocab | Phones & the internet | vocabulary | B1 | - | cando.b1.vocabulary | Phones, the internet and social media, much of it French.
news-and-public-life-vocab | News & public life | vocabulary | B1 | formal-register | cando.b1.vocabulary, cando.b1.listening | Politics, society and events as named in news broadcasts.
music-and-lyrics-vocab | Music & lyrics | vocabulary | B1 | leisure-music-sport-vocab | cando.b1.vocabulary, cando.b1.listening | The vocabulary of rumba and gospel songs.
church-and-religion-vocab | Church & religion | vocabulary | B1 | - | cando.b1.vocabulary, cando.b1.listening | Church vocabulary, for recognition: much public and broadcast Lingala is religious.
housing-and-admin-vocab | Housing & admin | vocabulary | B1 | home-vocab | cando.b1.vocabulary | Renting, services, offices and simple forms.
false-friends | False friends from French | vocabulary | B1 | french-nouns-in-lingala | cando.b1.vocabulary | French words used in Kinshasa Lingala with a shifted or narrower meaning, keyed by native language (French natives first). Only meanings attested in Okiri's captions are taught.
tone-in-connected-speech | Tone in connected speech | pronunciation | B1 | grammatical-tone | cando.b1.phonology | How tones spread and stay stable across words in fast speech.
expressing-opinion | Giving opinions | phrasing | B1 | that-clauses-and-reported-speech | cando.b1.speaking, cando.b1.online | Giving and asking for opinions, agreeing and disagreeing.
sequencing-a-story | Telling events in order | phrasing | B1 | past-aki, time-and-purpose-clauses | cando.b1.speaking, cando.b1.writing | Telling events in order, with time links.
cause-and-consequence | Cause & consequence | phrasing | B1 | everyday-connectors | cando.b1.speaking, cando.b1.writing | Reasons and results beyond the basic connectors.
complaints-and-problems | Complaints & problems | phrasing | B1 | polite-requests, past-aki | cando.b1.interaction | Explaining what is wrong and asking for it to be put right.
hopes-plans-ambitions | Hopes, plans & ambitions | phrasing | B1 | future-ko, if-clauses | cando.b1.speaking | Wishes, intentions and plans.
online-comments-and-replies | Comments & replies online | phrasing | B1 | expressing-opinion, informal-messages | cando.b1.online | Commenting on posts and replying in some detail.
summarising-a-short-text | Summarising a short text | phrasing | B1 | relaying-the-main-point, that-clauses-and-reported-speech | cando.b1.mediation, cando.b1.reading | Passing on the information in a clear text on a familiar subject.
checking-understanding | Checking understanding | phrasing | B1 | questions-lingala, group-task-language | cando.b1.interaction, cando.b1.mediation | Repeating back, asking for clarification, confirming.
informal-go-between | Helping two people understand each other | phrasing | B1 | that-clauses-and-reported-speech | cando.b1.mediation | Passing on, in Lingala, what someone said in French or another language, for a listener who could not follow it.
spoken-fillers | Fillers & discourse words | phrasing | B1 | spoken-contractions | cando.b1.interaction | The fillers and discourse words of Kinshasa talk ("like this", "so", "only", "really", and French bon and donc) and what each does.
formal-register | Formal register (recognition) | register | B1 | noun-classes-and-plurals, future-ko, spoken-contractions | cando.b1.listening, cando.b1.reading | Recognising the formal register of news, church and print: fuller noun-class concord, -ko- for the present as well as the future, full rather than contracted forms, and formal word choice.
spoken-vs-written-lingala | Spoken & written Lingala | register | B1 | informal-messages, spoken-contractions | cando.b1.reading, cando.b1.writing | How the written language varies: spelling variants, no tone marks, contractions written or not.
code-switching-norms | French in Lingala: the basic norms | register | B1 | french-verbs-in-lingala | cando.b1.interaction, cando.b1.listening | When mixing French in is natural, when it is marked, and how it signals social position and closeness.
```

### B2 (43 concepts)

```concepts
verb-doubling-focus | Focus by repeating the verb | grammar | B2 | focus-nde, infinitive-ko | cando.b2.grammar | Contrastive focus on the action: the verb repeated as an infinitive ("she LENT it, she didn't GIVE it"). Not possible in time clauses.
clefts-and-highlighters | Clefts & highlighters | grammar | B2 | focus-nde, relative-clauses-lingala | cando.b2.grammar | The full focus system: subject and object clefts, the "it is … that" pattern built on the inanimate pronoun + ndé, and choosing between highlighters.
topic-fronting | Fronting a topic | grammar | B2 | focus-nde, objects-after-the-verb | cando.b2.grammar | Moving a topic to the front and leaving a pronoun in its place, as distinct from focus; the contrastive pronoun-first possessive.
advanced-relative-clauses | Relatives on instruments, places & times | grammar | B2 | relative-clauses-lingala, applicative-el | cando.b2.writing, cando.b2.grammar | Relatives on instruments, places and times (a resumptive na + pronoun, or an applicative verb), headless relatives ("the one who", "what"), and relatives inside relatives.
counterfactual-conditions | Unreal conditions & "even if" | grammar | B2 | if-clauses, past-aki | cando.b2.grammar | Unreal and past-unreal conditions ("if I had known …") and "even if" with ata.
reported-questions-and-commands | Reported questions & commands | grammar | B2 | that-clauses-and-reported-speech, subjunctive-hortative | cando.b2.grammar | Indirect questions (with sókí "whether" or a question word) and reported commands and requests with the subjunctive.
extension-stacking | Three extensions: meaning & order | grammar | B2 | combined-extensions, passive-am, reciprocal-an | cando.b2.grammar | Combinations and what they mean together: applicative + passive (the beneficiary as subject), causative + applicative, reciprocal + applicative, causative + passive; which orders occur.
aspect-choice-present | -í, -aka or progressive? | grammar | B2 | habitual-aka, progressive-be-ko, present-perfect-i | cando.b2.grammar | Choosing among -í, -aka and the progressive for present reference: continuous state, discontinuous habit, or a habit limited in time, and what each says about the speaker's view.
past-distinctions | Finer past distinctions | grammar | B2 | past-aki, habitual-aka | cando.b2.grammar | Recognising the finer past distinctions speakers and grammars make: a past habitual ("used to"), recent versus remote past, and a past before the past, some carried by tone. Recognition only.
unmarked-verb-form | The bare form: a certain future | grammar | B2 | future-ko, subjunctive-hortative | cando.b2.grammar | The unmarked verb form with no tense marker, which signals an unconditional future, and how it differs from -ko- and from the subjunctive. Recognition only: it is spelt like the subjunctive, so no typed answer can show it was meant.
aspectual-auxiliaries | Begin, finish, still, already | grammar | B2 | infinitive-ko, indefinites-and-negation | cando.b2.grammar | Aspect with auxiliary verbs + infinitive: begin, finish ("have finished", "not finished yet"), keep on; "still" and "already".
infinitives-as-nouns | Infinitives used as nouns | grammar | B2 | infinitive-ko, noun-derivation-and-class-shifts | cando.b2.grammar | The infinitive as a noun (subject, object, after ya), and verb-derived abstract nouns in argument.
formal-morphology-recognition | Following formal Lingala in full | grammar | B2 | formal-register, combined-extensions | cando.b2.grammar | Understanding news and church Lingala without being thrown by class concord on adjectives, connectives and demonstratives, or by -ko- for the present.
news-and-media-vocab | News & media | vocabulary | B2 | news-and-public-life-vocab | cando.b2.vocabulary, cando.b2.listening | The vocabulary of news bulletins: politics, security, health campaigns, the economy, sport results; much of it French in a Lingala frame.
society-politics-vocab | Society & politics | vocabulary | B2 | news-and-public-life-vocab | cando.b2.vocabulary, cando.b2.reading | Government, elections, rights, the churches in public life, and social questions.
business-and-economy-vocab | Business & economy | vocabulary | B2 | market-money-vocab, work-and-study-vocab | cando.b2.vocabulary | Trade, prices, wages, the informal economy and mobile money at a discussion level.
word-building | Word building with class prefixes | vocabulary | B2 | noun-derivation-and-class-shifts | cando.b2.vocabulary | Class prefixes as a word-building system (abstract, agent, place and manner nouns, the diminutive mwâ), and guessing a new word from root + prefix.
lexicalised-extensions | Extended verbs as words of their own | vocabulary | B2 | combined-extensions | cando.b2.vocabulary | Extended verbs whose meaning has drifted from the base, learnt as lemmas linked to it.
arts-culture-vocab | Arts & culture | vocabulary | B2 | music-and-lyrics-vocab | cando.b2.vocabulary | Rumba and gospel, theatre, dance, fashion and the sape, film and TV.
science-environment-vocab | Health campaigns, science & environment | vocabulary | B2 | news-and-public-life-vocab, weather-nature-vocab | cando.b2.vocabulary, cando.b2.reading | Public-health campaigns, the river and forest, floods and erosion, climate and basic science as discussed in Lingala media; mostly French terms in a Lingala frame.
spoken-reductions | Fast-speech reductions | pronunciation | B2 | tone-in-connected-speech, spoken-contractions | cando.b2.phonology | Fast Kinshasa speech: contractions, dropped syllables and vowels merging across words, as heard in talk shows and theatre.
emphatic-prosody | Emphasis on top of tone | pronunciation | B2 | tone-in-connected-speech | cando.b2.phonology | Stress and pitch for emphasis and contrast (as in verb-doubling focus) while keeping lexical tones distinct.
variety-pronunciation | Other varieties' pronunciation | pronunciation | B2 | open-and-close-e-o | cando.b2.phonology | Hearing Brazzaville, north-western and formal pronunciations: seven vowels, less raising of close o, and the more French-like phonology of educated speakers.
argument-connectors | Argument connectors | phrasing | B2 | cause-and-consequence, expressing-opinion | cando.b2.writing, cando.b2.speaking | Linking an argument (in addition, however, therefore, on the other hand, finally), with both Lingala connectors and the French ones Kinshasa speakers use.
structuring-an-argument | Structuring an argument | phrasing | B2 | argument-connectors | cando.b2.writing, cando.b2.speaking | Building an argument: claim, reasons, example, conclusion.
hedging-and-nuance | Hedging | phrasing | B2 | that-clauses-and-reported-speech, ability-and-obligation | cando.b2.speaking, cando.b2.interaction | Softening claims: "I think that …" (there is no "seem"), the ability verb for "may, might", "a bit" and "maybe".
polite-disagreement | Disagreeing politely | phrasing | B2 | hedging-and-nuance, respectful-address | cando.b2.interaction | Disagreeing without giving offence, especially with older or senior people.
concession-and-opposition | Conceding & contrasting | phrasing | B2 | argument-connectors, counterfactual-conditions | cando.b2.speaking, cando.b2.writing | Conceding a point and contrasting two ideas: "even if", "although", "whereas", "however".
narrating-with-tense-shifts | Keeping a story's time frame | phrasing | B2 | sequencing-a-story, aspect-choice-present | cando.b2.speaking | Keeping a story's time frame: the past for events, habitual and progressive for background, -í for results that matter now; quoting speech directly.
reformulating | Reformulating | phrasing | B2 | checking-understanding | cando.b2.interaction, cando.b2.mediation | Saying something again in other words, to clarify or simplify.
following-news-broadcasts | Following a news bulletin | phrasing | B2 | news-and-media-vocab, formal-morphology-recognition | cando.b2.listening | How a Lingala news bulletin is built (headlines, reports, quoted officials, French sound bites), and following its main points at broadcast speed.
call-in-and-talk-show-talk | Call-ins & talk shows | phrasing | B2 | expressing-opinion, spoken-fillers | cando.b2.interaction, cando.b2.listening | Taking part in radio and TV call-ins and talk shows: greeting the host, taking and holding the floor, making a point on air.
everyday-idioms | Everyday idioms | phrasing | B2 | feelings-vocab, body-vocab | cando.b2.listening, cando.b2.speaking | Figurative expressions of daily talk, many built on body parts (heart, stomach, head, eyes) and on "eat", "see" and "hear".
proverbs-recognition | Recognising proverbs | phrasing | B2 | everyday-idioms | cando.b2.listening, cando.b2.reading | Noticing that a proverb is being used, the formulas that introduce one, and getting its gist. Proverbs as a category of Lingala speech.
relaying-detailed-arguments | Relaying a text's arguments | phrasing | B2 | summarising-a-short-text, reformulating | cando.b2.mediation | Passing on the detailed information and arguments of a longer text or talk.
facilitating-a-discussion | Facilitating a discussion | phrasing | B2 | checking-understanding, polite-disagreement | cando.b2.mediation, cando.b2.interaction | Inviting reactions, asking people to expand, building on their ideas and keeping a disagreement civil.
online-collaboration | Collaborating online | phrasing | B2 | online-comments-and-replies, polite-disagreement | cando.b2.online | Coordinating a group task in a chat thread: linking to others' contributions and sorting out misunderstandings.
french-to-lingala-mediation | French information, passed on in Lingala | phrasing | B2 | informal-go-between, news-and-media-vocab | cando.b2.mediation | Passing on official, medical or administrative information heard or read in French, in Lingala a listener can follow: an everyday Kinshasa go-between task.
verb-noun-collocations | Verb + noun collocations | phrasing | B2 | common-verbs, lexicalised-extensions | cando.b2.vocabulary, cando.b2.speaking | Fixed verb + noun pairs built on a few light verbs (hit, do, take, give, eat), learnt as units, where English and French use a different verb.
broadcast-and-church-register | Broadcast & church Lingala | register | B2 | formal-register, church-and-religion-vocab | cando.b2.listening, cando.b2.reading | Understanding formal Lingala in news, sermons and announcements (full forms, concord, Bible-derived vocabulary, careful pronunciation) and how it differs from street Lingala.
kinshasa-street-register | Kinshasa street Lingala | register | B2 | spoken-contractions, code-switching-norms | cando.b2.listening, cando.b2.interaction | Following fast, informal Kinshasa talk: dense French insertion, contractions, nicknames and the commonest slang words.
code-switching-in-practice | When French is natural, when it is not | register | B2 | code-switching-norms | cando.b2.interaction | When French insertion is unmarked (numbers, times, technical, school and work topics, discourse words) and when it is marked: whole French clauses with an elder in an informal setting, or in a rural or church setting, can sound distant or showy.
respect-and-indirectness | Respect & indirectness | register | B2 | polite-requests, respectful-address | cando.b2.interaction | Deference to elders, in-laws and authorities through indirectness, titles and the subjunctive; refusing and criticising without loss of face.
```

### C1 (29 concepts)

```concepts
narrative-aspect-control | Tense & aspect across a narrative | grammar | C1 | narrating-with-tense-shifts, past-distinctions | cando.c1.grammar | Controlling tense and aspect across a long narrative: foreground and background, flashbacks, present forms used for vividness.
information-structure-control | Steering emphasis | grammar | C1 | clefts-and-highlighters, topic-fronting, verb-doubling-focus | cando.c1.grammar | Choosing word order, topic, focus and verb doubling to steer emphasis across extended speech.
formal-concord-production | Producing formal concord | grammar | C1 | formal-morphology-recognition | cando.c1.grammar | Producing formal concord and -ko- for the present in prepared text (a speech, an announcement, a letter) when the setting calls for it.
clause-chaining | Long sentences in speech | grammar | C1 | time-and-purpose-clauses, advanced-relative-clauses | cando.c1.grammar | Long sentences in speech: consecutive verbs with no connector (take … and give), juxtaposed clauses, and embedded relative and purpose clauses.
modality-nuance | Degrees of certainty & obligation | grammar | C1 | hedging-and-nuance, unmarked-verb-form | cando.c1.grammar | Degrees of certainty and obligation: the epistemic use of the ability verb, necessity, the unconditional future, wishes with the subjunctive.
ideophones-and-expressive-words | Ideophones & expressive words | vocabulary | C1 | everyday-idioms | cando.c1.vocabulary | Ideophones and expressive adverbs that paint sound, manner and intensity; recognising them and their register. Recognition only.
kinshasa-slang-lexicon | Kinshasa slang | vocabulary | C1 | kinshasa-street-register | cando.c1.vocabulary, cando.c1.listening | Common slang of Kinshasa streets and youth: the words, their sources (French, English, other Congolese languages, inversion) and how fast they date. Recognition, sparing use.
lingala-varieties-lexicon | Words that differ by variety | vocabulary | C1 | variety-pronunciation | cando.c1.vocabulary, cando.c1.listening | Lexical differences between Kinshasa, Brazzaville and north-western Lingala. Recognition only.
synonym-precision | Near-synonyms & doublets | vocabulary | C1 | word-building, lexicalised-extensions | cando.c1.vocabulary, cando.c1.writing | Near-synonyms and Lingala/French doublets: choosing the word for precision and effect.
academic-and-administrative-lingala | Lingala of school, health & offices | vocabulary | C1 | news-and-media-vocab, society-politics-vocab | cando.c1.vocabulary, cando.c1.reading | The thin Lingala of school, health, courts and administration: mostly French terms in a Lingala frame, plus the Lingala coinages that exist.
expressive-intonation | Expressive intonation | pronunciation | C1 | emphatic-prosody | cando.c1.phonology | Intonation for irony, surprise, anger, teasing and the storyteller's voice, without losing tone contrasts.
french-accented-lingala | Hearing French-accented Lingala | pronunciation | C1 | french-sounds-in-loanwords, variety-pronunciation | cando.c1.phonology | How educated and francophone speakers' Lingala sounds (French r, vowel quality, French stress) and how it is read socially; recognising it without copying it.
proverbs-in-use | Using proverbs | phrasing | C1 | proverbs-recognition, respect-and-indirectness | cando.c1.speaking, cando.c1.interaction | Using a proverb to advise, rebuke or close an argument; quoting only its first half; who may use proverbs with whom.
figurative-language-of-songs | The language of songs | phrasing | C1 | music-and-lyrics-vocab, everyday-idioms | cando.c1.listening, cando.c1.speaking | The figurative language of rumba and gospel lyrics and libanga (names called out in songs): following them, and quoting lyrics in talk.
oral-storytelling-conventions | Telling a tale | phrasing | C1 | narrating-with-tense-shifts, spoken-fillers | cando.c1.speaking | Telling a tale or anecdote the Kinshasa way: openings and closings, audience participation, voices for characters, repetition for effect.
debate-and-persuasion | Debating | phrasing | C1 | structuring-an-argument, polite-disagreement | cando.c1.speaking, cando.c1.interaction | Arguing a case at length, rebutting and persuading.
wordplay-and-humour | Banter & humour | phrasing | C1 | everyday-idioms, kinshasa-street-register | cando.c1.listening | Teasing, banter, puns and the comic styles of théâtre populaire.
media-commentary | Discussing the news | phrasing | C1 | following-news-broadcasts, debate-and-persuasion | cando.c1.speaking, cando.c1.mediation, cando.c1.reading | Discussing the news: summarising a report, separating fact from opinion, comparing how a Lingala and a French outlet told it.
public-speaking-and-ceremony | Speaking at ceremonies | phrasing | C1 | respect-and-indirectness, structuring-an-argument | cando.c1.speaking | Speaking at weddings, mourning gatherings, church and community meetings: forms of address, openings, thanks and closings.
written-cohesion | Writing longer Lingala texts | phrasing | C1 | structuring-an-argument, spoken-vs-written-lingala | cando.c1.writing | Writing a longer Lingala text (a post, letter or article) that hangs together, with consistent spelling choices. Long written Lingala is rare, so models are few.
synthesis-of-sources | Synthesising sources | phrasing | C1 | relaying-detailed-arguments, written-cohesion | cando.c1.writing, cando.c1.mediation, cando.c1.reading | Combining several sources (in Lingala and French) into one coherent account in Lingala.
steering-a-discussion | Steering a discussion | phrasing | C1 | facilitating-a-discussion, debate-and-persuasion | cando.c1.mediation | Weighing viewpoints, summarising and tactfully steering a group towards a conclusion.
explaining-cultural-references | Explaining cultural references | phrasing | C1 | proverbs-recognition, facilitating-a-discussion | cando.c1.mediation | Explaining a proverb, a song reference or a Kinshasa custom to an outsider, and heading off a misunderstanding.
register-switching | Switching register | register | C1 | broadcast-and-church-register, kinshasa-street-register | cando.c1.speaking, cando.c1.interaction | Moving between street, neutral and formal Lingala within one conversation as the audience or topic changes.
youth-language-awareness | Indoubil & youth registers | register | C1 | kinshasa-slang-lexicon | cando.c1.listening | Indoubil and the later Kinshasa youth registers (Langila, Yabacrâne): origins, who uses them, their typical processes (inversion, borrowing, shifts of meaning). Recognition only.
code-switching-as-strategy | Switching as a move | register | C1 | code-switching-in-practice | cando.c1.interaction | Switching to French for authority, quotation, precision, emphasis or distance, and back to Lingala for solidarity and humour; reading these moves in others.
strong-language-awareness | Strong language & euphemism | register | C1 | kinshasa-street-register | cando.c1.listening | Insults and taboo words, euphemism around death, sex and illness, and how strong each is. Recognition, and when not to use them.
online-tone-and-register | Tone online | register | C1 | online-collaboration, register-switching | cando.c1.online | Lingala online: spelling choices, Lingala/French mixing in comments, and reading the tone of a message.
political-speech-register | Political speech | register | C1 | broadcast-and-church-register, debate-and-persuasion | cando.c1.listening, cando.c1.speaking | The register of political speeches and rallies: slogans, call and response, proverbs and religious allusion.
```

### C2 (18 concepts)

```concepts
dual-grammar-control | Two grammars under control | grammar | C2 | formal-concord-production, information-structure-control | cando.c2.grammar | Consistent control of both systems (Kinshasa reduced concord and formal concord), switching between them without mixing them by accident, even while attention is on content.
headline-and-announcement-style | Headline & announcement style | grammar | C2 | infinitives-as-nouns, following-news-broadcasts | cando.c2.grammar | The compressed, noun-heavy style of headlines, captions and announcements in Lingala media.
connotation-and-nuance | Connotation | vocabulary | C2 | synonym-precision | cando.c2.vocabulary | The social and emotional charge of near-synonyms and Lingala/French doublets: respectful, blunt, dated, churchly, street.
archaic-and-religious-lexicon | Older & religious words | vocabulary | C2 | broadcast-and-church-register | cando.c2.vocabulary, cando.c2.reading | Older missionary and Bible vocabulary met in hymns, sermons and older print; recognised, not produced.
prosody-for-precision | Prosody for precision | pronunciation | C2 | expressive-intonation | cando.c2.phonology | Using tone, pitch and rhythm together to make fine points of meaning clear.
allusion-and-wordplay | Allusion & play on proverbs | phrasing | C2 | proverbs-in-use, wordplay-and-humour, figurative-language-of-songs | cando.c2.listening, cando.c2.reading | Twisted proverbs, allusions to songs, sermons and politics, and jokes that need shared Kinshasa references.
fine-modification | Finer shades of meaning | phrasing | C2 | hedging-and-nuance, modality-nuance | cando.c2.interaction, cando.c2.speaking | Degree words, limiting clauses and modal nuance that pin a claim down exactly.
self-repair-and-restructuring | Restructuring mid-sentence | phrasing | C2 | reformulating, spoken-fillers | cando.c2.interaction, cando.c2.speaking | Backtracking and rebuilding a sentence around a difficulty so smoothly that the listener hardly notices.
genre-conventions | Genres & their structure | phrasing | C2 | public-speaking-and-ceremony, written-cohesion | cando.c2.writing | How a sermon, a news bulletin, a mourning speech, a song dedication and a theatre scene are built, and producing those a non-professional would.
writing-for-broadcast | Writing for broadcast | phrasing | C2 | genre-conventions, formal-concord-production, media-commentary | cando.c2.writing | Writing a news item, announcement or communiqué in broadcast Lingala.
explaining-how-a-text-works | Explaining how a text works | phrasing | C2 | synthesis-of-sources, media-commentary | cando.c2.mediation | Explaining how a report, sermon or speech presents its facts and arguments: its slant, register, understatement and irony.
building-consensus | Building consensus | phrasing | C2 | steering-a-discussion | cando.c2.mediation | Guiding a discussion of complex topics towards agreement, linking and weighing contributions.
managing-online-friction | Handling friction online | phrasing | C2 | online-tone-and-register | cando.c2.online | Anticipating and defusing misunderstandings, friction and emotional reactions online.
social-meaning-of-variation | What speech says about the speaker | register | C2 | register-switching, code-switching-as-strategy | cando.c2.listening, cando.c2.mediation | What French share, contractions, vowel quality and slang signal about a speaker's class, age, origin and attitude.
institutional-and-diplomatic-register | Institutional language | register | C2 | political-speech-register, formal-concord-production | cando.c2.writing, cando.c2.online | The language of official statements, communiqués and formal public addresses in Lingala, euphemism included.
cross-cultural-mediation | Mediating between cultures | register | C2 | explaining-cultural-references, social-meaning-of-variation | cando.c2.mediation | Mediating between Lingala speakers and people from another community, allowing for sociocultural and sociolinguistic differences.
mediating-between-varieties | Mediating between varieties | register | C2 | lingala-varieties-lexicon, register-switching | cando.c2.mediation | Mediating between Kinshasa Lingala and other varieties (Brazzaville, north-western, formal written) and their audiences.
code-switching-native-control | French insertion like a Kinshasa speaker | register | C2 | code-switching-as-strategy, social-meaning-of-variation | cando.c2.interaction | Matching how much French, and what kind, to the listener and setting as a Kinshasa speaker would, including knowing when not to switch at all.
```

**Companion changes needed**
1. **Loader and capability.** Load the Lingala list by language code. Keep
   `capabilities.conceptMap` false for `ln` until A1 has proving content (`lingala-pilot.md`
   §2.1).
2. **Graph tests.** Add an `ln` case to the taxonomy graph tests:
   - unique ids;
   - prerequisites resolve within `ln`;
   - none above its dependent's level;
   - acyclic.

   They are the same checks as §13's script. Add a frozen-ids list once content uses the ids.
3. **Base concepts.** Lingala needs its own reading-unlock set, the equivalent of
   `baseConceptIds`. Proposed: the 20 A1 grammar concepts, the 13 A1 vocabulary concepts
   and `greetings-politeness`; `yes-no-answers-and-tags` joins the set only once it has
   attested items on both paths (resolver pass, Reviewer B11). Pronunciation is excluded, as in French.
4. **Matchers.** Each grammar concept needs a morpheme-level `SceneTarget` matcher
   (`lingala-pilot.md` §8.2). The three recognition-only grammar concepts (§12) need none.
5. **Recognition-only exemption.** Decide how the mastery rule treats `past-distinctions`,
   `formal-morphology-recognition` and `unmarked-verb-form` (§12, item 1).
6. **Shared ids.** 80 ids are shared with the French map (75, plus `alphabet-and-spelling-aloud`, `clothing-vocab`, `false-friends`, `science-environment-vocab` and `verb-noun-collocations` added 9 December): `allusion-and-wordplay`, `argument-connectors`, `arts-culture-vocab`, `body-vocab`, `building-consensus`, `business-and-economy-vocab`, `cause-and-consequence`, `checking-understanding`, `colors-vocab`, `common-verbs`, `complaints-and-problems`, `concession-and-opposition`, `connotation-and-nuance`, `cross-cultural-mediation`, `daily-routine-vocab`, `debate-and-persuasion`, `describing-people`, `everyday-connectors`, `everyday-transactions`, `everyday-vocab`, `explaining-cultural-references`, `explaining-how-a-text-works`, `expressing-opinion`, `expressive-intonation`, `facilitating-a-discussion`, `family-vocab`, `feelings-vocab`, `fine-modification`, `food-drink-vocab`, `formal-register`, `genre-conventions`, `greetings-politeness`, `group-task-language`, `health-vocab`, `hedging-and-nuance`, `home-vocab`, `hopes-plans-ambitions`, `informal-go-between`, `informal-messages`, `institutional-and-diplomatic-register`, `introducing-yourself`, `invitations-and-arrangements`, `jobs-vocab`, `managing-online-friction`, `news-and-media-vocab`, `numbers-time`, `online-collaboration`, `online-comments-and-replies`, `online-tone-and-register`, `polite-disagreement`, `polite-requests`, `prosody-for-precision`, `question-intonation`, `reformulating`, `register-switching`, `relaying-detailed-arguments`, `relaying-simple-information`, `relaying-the-main-point`, `self-repair-and-restructuring`, `sequencing-a-story`, `simple-online-posts`, `social-meaning-of-variation`, `society-politics-vocab`, `spoken-fillers`, `spoken-reductions`, `steering-a-discussion`, `strong-language-awareness`, `structuring-an-argument`, `summarising-a-short-text`, `synonym-precision`, `synthesis-of-sources`, `word-building`, `wordplay-and-humour`, `work-and-study-vocab`, `written-cohesion`. Confirm that
   every store reading concept ids is keyed by language before both maps load on one device
   (FE-21).
7. **Validator.** Run §13's script, or its Swift equivalent, whenever this file changes.
