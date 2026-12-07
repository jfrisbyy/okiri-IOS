# The shared CEFR can-do layer (all target languages)

**Status:** proposal for owner review, 7 December 2026. Documents only; nothing here changes
code. It implements `launch-languages.md` §3.1 ("one catalogue of CEFR can-do statements …
written without any language's forms and given stable ids") and is the layer every
per-language concept map in this folder points to.

**What this file is.**
1. §1 the can-do catalogue: 60 statements (ten per level), language-neutral, with stable ids.
   "A1" means the same thing in Spanish, Swahili and Haitian Creole because every map cites
   these ids and no others.
2. §2 the shared communicative ids: concept ids that every language reuses when the
   communicative target is identical (`introducing-yourself`, `numbers-time`), so analytics
   compare like with like. Grammar and pronunciation ids are never shared.
3. §3 the structure every map in this folder follows.
4. §4 the machine-readable implementation-list format, and the validator that checks it.

**What it is not.** It names no language's forms. It does not replace the French map
(`docs/curriculum-map.md` §7), whose can-do tables say "French" where this says "the
language"; the French statements and these are the same paraphrases.

**Sources.** Every statement paraphrases, in my own words, the scales of the *Common European
Framework of Reference for Languages: Companion Volume* (Council of Europe, 2020): overall
oral comprehension, overall reading comprehension, overall oral production, overall written
production, overall spoken interaction, online conversation and discussion, goal-oriented
online transactions, mediating a text, mediating concepts and mediating communication, and
the linguistic competence scales (vocabulary range, grammatical accuracy, phonological
control). They are not quotations. The listening, reading, speaking, writing and interaction
rows are the same paraphrases as `curriculum-map.md` §7, with "French" removed.

**Per-language settings.** A setting may be adapted (a *matatu* in Nairobi, a *tap-tap* in
Port-au-Prince, a *Kiosk* in Berlin); the can-do itself does not change.

---

## 1. The can-do catalogue

Ten ids per level: seven skills (`listening`, `reading`, `speaking`, `writing`,
`interaction`, `online`, `mediation`) and three linguistic competences (`vocabulary`,
`grammar`, `phonology`). Every concept in every map cites at least one id, and every id is
served by at least one concept in every map (checked by `validate.py`).

### A1: Breakthrough

| Id | Can do |
|---|---|
| `cando.a1.listening` | Follows very slow, carefully articulated speech with long pauses about concrete, familiar things: greetings, numbers, prices, times, simple instructions |
| `cando.a1.reading` | Understands very short, simple texts one phrase at a time (signs, menus, short messages, simple forms), rereading as needed |
| `cando.a1.speaking` | Describes self, home, family and what they do in simple, mostly isolated phrases |
| `cando.a1.writing` | Writes simple phrases about self, family and likes; fills in a form with personal details; spells name and address |
| `cando.a1.interaction` | Asks and answers simple questions about immediate needs and very familiar topics, provided the other person speaks slowly, repeats and helps |
| `cando.a1.online` | Posts short greetings and simple statements about what they did and liked; reacts simply to others' posts; completes a very simple online purchase or form |
| `cando.a1.mediation` | Passes on simple, predictable information (a name, number, price, time, place) from signs, notices or another person; invites others to contribute with short phrases |
| `cando.a1.vocabulary` | Has a basic repertoire of isolated words and phrases for concrete, personal situations |
| `cando.a1.grammar` | Shows limited control of a few simple grammatical structures and sentence patterns from a memorised repertoire |
| `cando.a1.phonology` | Pronounces a limited repertoire of learnt words and phrases so that a cooperative listener used to learners can understand, with effort |

### A2: Waystage

| Id | Can do |
|---|---|
| `cando.a2.listening` | Understands phrases and common words about personal matters (family, shopping, local area, work) in slow, clear speech; gets the point of short, clear messages and announcements |
| `cando.a2.reading` | Understands short, simple texts in high-frequency everyday language: adverts, menus, timetables, short personal messages |
| `cando.a2.speaking` | Describes family, living conditions, routine, past activities and personal experiences as a series of simple phrases |
| `cando.a2.writing` | Writes short notes and messages and a series of simple sentences joined with simple connectors; writes a simple thank-you message |
| `cando.a2.interaction` | Handles routine exchanges (shops, transport, ordering); makes and answers invitations, suggestions and apologies; rarely keeps a conversation going unaided |
| `cando.a2.online` | Makes basic social exchanges online (how they feel, what they are doing or need); replies with thanks, apologies or answers; completes simple online transactions; joins a simple shared task with a supportive partner |
| `cando.a2.mediation` | Passes on the main point of short, simple texts on everyday subjects; works with others on a simple practical task, asking what they think and making suggestions |
| `cando.a2.vocabulary` | Has enough vocabulary for routine everyday transactions and basic communicative needs in familiar situations |
| `cando.a2.grammar` | Uses some simple structures correctly but still makes basic mistakes systematically; the point is usually clear |
| `cando.a2.phonology` | Pronunciation is generally clear enough to be understood despite a noticeable accent; listeners may need to ask for repetition |

### B1: Threshold

| Id | Can do |
|---|---|
| `cando.b1.listening` | Understands the main points of clear, standard speech on familiar matters; the main points of radio and TV on familiar topics when delivery is fairly slow and clear |
| `cando.b1.reading` | Understands straightforward factual texts on subjects of interest, and personal letters describing events, feelings and wishes |
| `cando.b1.speaking` | Tells a story or the plot of a film or book; describes experiences, hopes and plans; gives brief reasons for opinions |
| `cando.b1.writing` | Writes simple connected text on familiar topics, and personal letters describing experiences and impressions |
| `cando.b1.interaction` | Copes with most travel situations; joins unprepared conversations on familiar topics; checks and confirms information; explains a problem or complains |
| `cando.b1.online` | Exchanges about experiences, events, impressions and feelings, given time to prepare; asks for and gives simple clarifications; takes part in an online group project with visual support |
| `cando.b1.mediation` | Passes on the information in clear, well-structured texts on familiar subjects; helps define a task; checks understanding by repeating back; relays the main sense of what is said between people |
| `cando.b1.vocabulary` | Has enough vocabulary to express themselves, with some circumlocution, on most topics of everyday life: family, hobbies, work, travel, current events |
| `cando.b1.grammar` | Communicates with reasonable accuracy in familiar contexts using a repertoire of frequent routines and patterns; errors occur but the meaning is clear |
| `cando.b1.phonology` | Pronunciation is generally intelligible; intonation and stress are on the whole understandable even where the accent is clearly foreign |

### B2: Vantage

| Id | Can do |
|---|---|
| `cando.b2.listening` | Follows extended talk and lines of argument on reasonably familiar topics; most TV news and current affairs; most films in the standard variety |
| `cando.b2.reading` | Reads articles and reports in which writers take a stance, and contemporary literary prose, largely independently |
| `cando.b2.speaking` | Gives clear, detailed descriptions on a wide range of subjects; explains a viewpoint, weighing the advantages and disadvantages of options |
| `cando.b2.writing` | Writes clear, detailed texts; an essay or report arguing for or against; combines information from several sources |
| `cando.b2.interaction` | Interacts with fluency and spontaneity, so that regular contact with fluent speakers is easy for both sides; takes an active part in discussion and defends views |
| `cando.b2.online` | Interacts online with several people, linking contributions to theirs and handling misunderstandings and disagreements; justifies ideas and supports a group's work |
| `cando.b2.mediation` | Passes on detailed information and arguments from complex texts in own fields; invites reactions and develops others' ideas; relays the significance of statements and viewpoints |
| `cando.b2.vocabulary` | Has a good range of vocabulary for own field and most general topics; varies formulation to avoid repetition, with some gaps causing hesitation |
| `cando.b2.grammar` | Shows good grammatical control; occasional slips and non-systematic errors, often self-corrected, do not cause misunderstanding |
| `cando.b2.phonology` | Has a clear, natural pronunciation and intonation; can vary intonation and place stress to express precisely what is meant |

### C1: Effective operational proficiency (Okiri's "fluent")

| Id | Can do |
|---|---|
| `cando.c1.listening` | Follows long speech even when loosely structured; TV and films without much effort, including a fair amount of slang; notices idioms and shifts of register |
| `cando.c1.reading` | Reads long, complex factual and literary texts, appreciating style; reads specialised articles outside own field with rereading and reference tools |
| `cando.c1.speaking` | Gives clear, detailed treatments of complex subjects, developing points and rounding off with a conclusion |
| `cando.c1.writing` | Writes well-structured texts that argue at length, choosing style and register to suit reader and genre |
| `cando.c1.interaction` | Expresses themselves fluently and spontaneously, almost effortlessly; little visible searching for words; works around gaps with circumlocution |
| `cando.c1.online` | Understands the intentions and implications of contributions on complex, abstract issues; adapts language and register flexibly; resolves communication and cultural problems by clarifying and giving examples |
| `cando.c1.mediation` | Passes on the significant ideas of long, complex texts; guides a group with open questions, summarising and weighing viewpoints; explains cultural references and manages ambiguity |
| `cando.c1.vocabulary` | Has a broad lexical repertoire, including idiomatic and colloquial expressions, so that gaps are readily overcome with circumlocution |
| `cando.c1.grammar` | Consistently maintains a high degree of grammatical accuracy; errors are rare, difficult to spot and generally corrected |
| `cando.c1.phonology` | Varies intonation and places sentence stress correctly to express finer shades of meaning; occasional lapses in control of individual sounds do not impede intelligibility |

### C2: Mastery

| Id | Can do |
|---|---|
| `cando.c2.listening` | Has no difficulty with any kind of spoken language, live or broadcast, at fast natural speed, given a little time to get used to an unfamiliar accent |
| `cando.c2.reading` | Reads virtually every kind of text with ease, including abstract, structurally complex or highly colloquial texts and literary works |
| `cando.c2.speaking` | Gives a smoothly flowing description or argument in a style that fits the context, structured so that listeners notice and remember the key points |
| `cando.c2.writing` | Writes smoothly flowing text in a fitting style: complex letters, reports or articles with an effective structure; summaries and reviews of professional or literary works |
| `cando.c2.interaction` | Takes part effortlessly in any conversation; at home with idiom and colloquial language; conveys finer shades of meaning precisely; restructures around a difficulty so smoothly that others hardly notice |
| `cando.c2.online` | Uses a fitting tone and style in virtually any kind of written interaction; anticipates and handles misunderstandings and emotional reactions, adjusting tone with sensitivity |
| `cando.c2.mediation` | Explains how a text presents its facts and arguments, including slant, register, understatement and irony; guides discussion of complex topics towards agreement; mediates between people of different communities |
| `cando.c2.vocabulary` | Has a very broad lexical repertoire including idiomatic and colloquial expressions, with awareness of connotation |
| `cando.c2.grammar` | Maintains consistent grammatical control of complex language, even while attention is otherwise engaged |
| `cando.c2.phonology` | Can exploit the full range of the language's phonological features with a high level of control, including prosody, so that finer points of meaning are clear |

---

## 2. Shared communicative ids

A map **reuses** one of these ids when its concept has the same communicative target, with
its own description, prerequisites and (where justified) level. A map may leave an id out
when the target does not apply, and may move it a level with a note. Grammar, pronunciation
and most register ids are **per language** and never shared: `ser-vs-estar`,
`noun-class-m-wa`, `tma-markers`. The French map is where these ids were first defined
(`curriculum-map.md` §6); the default levels below are the French ones.

| Default level | Category | Shared ids |
|---|---|---|
| A1 | phrasing | `introducing-yourself`, `likes-and-dislikes`, `everyday-transactions`, `simple-online-posts`, `relaying-simple-information` |
| A1 | register | `greetings-politeness` |
| A1 | vocabulary | `everyday-vocab`, `numbers-time`, `family-vocab`, `food-drink-vocab`, `home-vocab`, `colors-vocab`, `body-vocab`, `clothing-vocab`, `weather-vocab`, `places-town-vocab`, `directions-vocab`, `jobs-vocab`, `days-months-seasons`, `common-adjectives`, `common-verbs` |
| A1 | pronunciation | `alphabet-and-spelling-aloud`, `question-intonation` (only where intonation marks questions) |
| A2 | phrasing | `everyday-connectors`, `invitations-and-arrangements`, `online-transactions`, `relaying-the-main-point`, `group-task-language` |
| A2 | register | `polite-requests`, `informal-messages` |
| A2 | vocabulary | `shopping-money-vocab`, `travel-transport-vocab`, `health-vocab`, `daily-routine-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab`, `nature-and-animals-vocab` |
| B1 | phrasing | `spoken-fillers`, `idioms`, `sequencing-a-story`, `expressing-opinion`, `cause-and-consequence`, `complaints-and-problems`, `hopes-plans-ambitions`, `online-comments-and-replies`, `summarising-a-short-text`, `checking-understanding`, `informal-go-between` |
| B1 | register | `formal-register` |
| B1 | vocabulary | `work-and-study-vocab`, `technology-internet-vocab`, `housing-vocab`, `everyday-admin-vocab`, `false-friends` (contents keyed by native language) |
| B2 | phrasing | `argument-connectors`, `concession-and-opposition`, `facilitating-a-discussion`, `hedging-and-nuance`, `online-collaboration`, `polite-disagreement`, `reformulating`, `relaying-detailed-arguments`, `structuring-an-argument`, `verb-noun-collocations` |
| B2 | register | `professional-writing-register` |
| B2 | vocabulary | `news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab`, `word-building` |
| C1 | phrasing | `debate-and-persuasion`, `explaining-cultural-references`, `idiomatic-fluency`, `irony-and-understatement`, `steering-a-discussion`, `storytelling-and-anecdote`, `synthesis-of-sources`, `wordplay-and-humour`, `written-cohesion` |
| C1 | register | `register-switching`, `online-tone-and-register`, `strong-language-awareness`, `literary-and-journalistic-register` |
| C1 | vocabulary | `academic-lexicon`, `proverbs-and-references`, `synonym-precision` |
| C1 | pronunciation | `expressive-intonation` |
| C2 | phrasing | `allusion-and-wordplay`, `building-consensus`, `explaining-how-a-text-works`, `fine-modification`, `genre-conventions`, `managing-online-friction`, `self-repair-and-restructuring` |
| C2 | register | `social-meaning-of-variation`, `institutional-and-diplomatic-register`, `cross-cultural-mediation` |
| C2 | vocabulary | `connotation-and-nuance`, `rare-and-literary-lexicon` |
| C2 | pronunciation | `prosody-for-precision`, `regional-accents` |

---

## 3. The structure of every map in this folder

Each `docs/curriculum/<lang>.md` has, in this order:

1. **Header:** status, variety taught and accepted, the native languages it serves, the
   reference descriptions used (with what was verified and what was not), evidence tags.
2. **Summary across levels:** a table of concepts per level and category, counted for
   level-up (pronunciation excluded, owner decision D8 in `curriculum-map.md`), vocabulary
   targets and feed media.
3. **Level by level, A1 to C2.** Each level section points to §1 here for its can-do
   statements (no restatement), notes any setting adaptation, then lists its concepts as
   one bullet per category, in exactly this form, which the validator checks:
   `- Grammar (N): \`id\`, \`id\`, …` (likewise Vocabulary, Pronunciation, Phrasing,
   Register). Then a short placement note: why the level differs from the French default
   or from the reference description, marked *(judgement)* where it is mine.
4. **Vocabulary targets per level.**
5. **Pronunciation inventory notes** for the pronunciation card.
6. **Contrast notes per native language** (the six launch native languages: en, es, zh-Hans,
   hi, pt-BR, fr, minus the target itself), keyed to concept ids. Contrast notes are notes on
   concepts, not new concepts.
7. **Judgement calls to verify.**
8. **Sources.**
9. **Implementation list** (§4).

**No example sentences in the target language.** Grammar labels only ("ser vs estar",
"noun class 1/2 agreement", "dative case after two-way prepositions"). Individual
morphemes, particles and function words may appear as labels, as the French taxonomy
names *ne… pas*.

---

## 4. The implementation-list format

The implementation list of each map is a set of fenced blocks with the info string
`concepts`, one block per level. Each non-empty line is one concept with seven fields
separated by `|`:

```
id | Display name | category | level | prerequisite ids (comma-separated, or -) | can-do ids (comma-separated) | One-line description
```

- `id`: kebab-case, unique within the language, permanent once content uses it.
- `category`: `grammar`, `vocabulary`, `pronunciation`, `phrasing` or `register`
  (`GapCategory` in `Models.swift`).
- `level`: `A1` … `C2` (`CEFRLevel`).
- prerequisites: ids in the same map, at the same level or lower.
- can-do ids: from §1. At least one.
- description: one line, no `|` characters.

These rows map one-to-one onto `Concept(id:name:category:cefrLevel:prerequisites:description:)`;
the can-do ids are the extra field the per-language bundle needs (`launch-languages.md` §3.1).
Per `lingala-pilot.md` §2.1, a map is a per-language bundle loaded by language code; it is
not appended to the French `ConceptTaxonomy.swift` array.

**Validation.** `python3 docs/curriculum/validate.py docs/curriculum/<lang>.md` checks
that ids are kebab-case and unique, categories and levels are valid, every prerequisite
resolves and sits at or below its dependent's level, the graph has no cycles, every cited
can-do id exists, every can-do id is served, and the level-section bullets match the list.
