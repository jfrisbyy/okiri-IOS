# Lingala (ln) concept map: A1 to C2

**Status:** the complete concept map for Lingala, December 2026. It follows the owner's
decision that **Lingala is in the first launch group** (wave A, `redesign-pass3-notes.md`,
"Owner decisions (8 December 2026, late)"), which names this file as Lingala's A1–C2 map. It
replaces the A1–B1 draft in `lingala-pilot.md` §2 as the source of truth. That draft stays as the
record of how the map started.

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
| Last | Implementation list | reference |

---

## 0. Summary

**{{TOTAL}} concepts:** {{N:A1}} at A1, {{N:A2}} at A2, {{N:B1}} at B1, {{N:B2}} at B2, {{N:C1}} at C1
and {{N:C2}} at C2. All five `GapCategory` values and the `Concept` schema are used unchanged.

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

**B2–C2 are new: {{N:B2}} + {{N:C1}} + {{N:C2}} concepts.** They cover:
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
1. **C1 and C2 rest mostly on judgement.** {{WEAKC}} of {{N:C1C2}} concepts at C1–C2 have no source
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
fuller class concord and *-ko-* for the present (APiCS F327, F328). Broadcast news "mostly"
uses that other variety (APiCS F315). The grader accepts both forms wherever they differ
(`lingala-pilot.md` §8.1).

**Ids.**
- Kebab-case, unique within `ln`, permanent once content uses them.
- {{SHARED}} ids are shared with the French map because the communicative target is identical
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

{{EVIDENCE}}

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

{{COUNTS}}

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

{{LIST:A1}}

{{TABLE:A1}}

### A2: Waystage

**Can do, in Kinshasa settings:**
- talks about routine, the past and habits;
- bargains;
- makes and answers invitations;
- uses mobile money;
- follows a slow cooking clip or vlog with French insertions;
- passes on the main point of a short announcement, including one heard in French.

{{LIST:A2}}

{{TABLE:A2}}

### B1: Threshold

**Can do, in Kinshasa settings:**
- tells a story and explains a problem;
- gives reasons for an opinion;
- follows the main points of talk radio and *théâtre congolais* on familiar topics;
- recognises the news and church register;
- acts as an informal go-between, Lingala ↔ French.

{{LIST:B1}}

{{TABLE:B1}}

### B2: Vantage

**Can do, in Kinshasa settings:**
- follows a news bulletin and a call-in show at normal speed;
- calls in and makes a point on air;
- argues for and against;
- understands a sermon;
- recognises proverbs when they are used;
- passes on official or medical information from French in Lingala a listener can follow.

{{LIST:B2}}

{{TABLE:B2}}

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

{{LIST:C1}}

{{TABLE:C1}}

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

{{LIST:C2}}

{{TABLE:C2}}

**Why C2 is short.** As in French (`curriculum-map.md`, C2), the C2 descriptors describe
range, precision, ease and control more than new forms. Lingala adds a further reason: the
written and literary range that fills French C2 barely exists (APiCS F318). {{JMARK:C2}} of the {{N:C2}} C2 concepts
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
| Grammatical tone (`grammatical-tone`) | The subjunctive's high tone on the subject prefix against the *-í* form; the past *-ákí* and *-í* both high | APiCS ex. 60-140, 60-143, 60-173; glosses throughout | Minimal-pair listening; scene judge never scores tone (`lingala-pilot.md` §8.2) |
| Complementiser against negator | The "that" complementiser and the negator *té* are written alike in everyday spelling and differ by tone | APiCS ex. 60-135, 60-137 vs 60-15, 60-146 (written with and without the accent) | Listening contrast; a reading note in `that-clauses-and-reported-speech` |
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
| `subjunctive-hortative` | Marked only by tone on the subject prefix: listen, do not look (ex. 60-140) | Not triggered by conjunctions as in French; also used for "let's" and soft commands, and recognised only by ear |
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

   Two of them are grammar (`past-distinctions`, `formal-morphology-recognition`), and the
   mastery rule wants one productive use for grammar. They need the same recognition-only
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
- the Swift lines in the Implementation list.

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
{{VALIDATION}}
```

---

## 14. Sources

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
- `ios/FluentFrenchIOS/Models/ConceptTaxonomy.swift` and `Models.swift` (`GapCategory`,
  `CEFRLevel`).

---

## Implementation list

The `ln` concept list, in the `c(id, name, category, level, prerequisites, description)` form
of `ConceptTaxonomy.swift`, ready to paste.

**Where it goes.** All {{TOTAL}} concepts are new. Lingala has no taxonomy in the tree, so
there are no level changes, renames or removals to apply. The lines belong in Lingala's
concept bundle, loaded by language code (`language-expansion.md` §4.4), **not** in the French
`ConceptTaxonomy.swift` array. Until a bundle format exists, a `LingalaConceptTaxonomy` enum
mirroring `ConceptTaxonomy.all`, with the same local `c(...)` helper, takes them unchanged.
Descriptions drop the Markdown italics used in the tables.

{{COUNTS}}

{{IMPL}}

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
   `baseConceptIds`. Proposed: the 18 A1 grammar concepts, the 12 A1 vocabulary concepts
   and `greetings-politeness`. Pronunciation is excluded, as in French.
4. **Matchers.** Each grammar concept needs a morpheme-level `SceneTarget` matcher
   (`lingala-pilot.md` §8.2). The two recognition-only grammar concepts (§12) need none.
5. **Recognition-only exemption.** Decide how the mastery rule treats `past-distinctions` and
   `formal-morphology-recognition` (§12, item 1).
6. **Shared ids.** {{SHARED}} ids are shared with the French map: {{SHARED_LIST}}. Confirm that
   every store reading concept ids is keyed by language before both maps load on one device
   (FE-21).
7. **Validator.** Run §13's script, or its Swift equivalent, whenever this file changes.
