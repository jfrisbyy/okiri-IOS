# Indonesian lexical review

[V-doc] The Indonesian map and notes at cd099a1d specify approximately 1,000 cumulative lemmas for A1 and 2,000 for A2. The frequency plan expressly adds numerals, classifiers, pronouns, address titles, weekdays, months and certain conversational particles. The notes give some thematic lessons additional topic coverage. A corpus surface rank and a contextual lemma analysis are different measurements. [Frequency rules and source identifiers](https://github.com/jfrisbyy/okiri-IOS/blob/cd099a1d/docs/curriculum/frequency/id.md)

[V] The rerun used the Indonesian pack with SHA-256 260f245618db3beda4002f545b181d45a0195fc6016ff0cc60922a9d83f1b930. The private C1 lemma and form tables had SHA-256 prefixes 45f4c607cbdf and 3e4665fea606. A direct read of the 50,000-line FrequencyWords reference also matched the curriculum's MD5, 6e15e6cb530ff762f72a1b069fe18b7f. The public script scans the target teaching examples, target item text and examples, and target feedback examples for the probes. Mixed-language instructions and options require separate review. From the package root, run the following with privately built C1 tables.

```sh
python3 content/foundation/tools/audit_frequency.py content/foundation/id.json /path/to/indonesian-c1-tables --cases /tmp/indonesian-authored-cases.tsv
```

| Measured result | Distinct skill/surface pairs |
|---|---:|
| At least one available analysis in the level window | 3,372 |
| Every available analysis above the window | 296 |
| Surface absent from C1 | 435 |
| Total | 4,103 |

[I] I also read the 731 flagged pairs in context and recorded mutually exclusive first reasons locally, in the order below. The table describes the scope of this review. It does not promote an ambiguous possible reading to an approved lemma rank.

| Contextual finding | Pairs | Example from these original lessons |
|---|---:|---|
| Form explicitly exercised by this concept | 324 | ekor when teaching an animal classifier, survei spelling in the diphthong lesson, and exact named greetings |
| Person or place used by name | 117 | Rani as the helper in a word-order exercise |
| Attached -nya with the checked base inside the window | 57 | an item’s attached -nya points to a contextually identified owner or previously named object |
| Another contextual morphology analysis with the checked root inside the window | 25 | a contextually identified derived verb or imperative |
| Named register partner with checked counterpart inside the window | 6 | nggak beside tidak when the alternate form is incidental to the lesson |
| Raw spelling occurs within the source window, without sufficient lemma evidence | 25 | Retain the lexical question until the reading is independently resolved. |
| Surrounding vocabulary requiring further contextual evidence | 177 | For example, speech or household words can be expected in one theme and still fall outside the base window in an unrelated grammar exercise. |

Indonesian morphology and the corpus register affect these results. Before the final pass the author replaced or simplified 34 item/probe records, then both independent reviewers checked the changed contexts. They corrected a spatial gloss and updated the note for an intensifier. Where a text records a specific source sense, the notes retain it. In particular, keju has a full mid e. The reference corpus is subtitle-oriented and underrepresents some everyday conversational spellings. The two groups of 25 raw-only and 177 remaining contextual pairs keep full-pack band admission open, as do the 3,372 possible readings where a surface may be ambiguous. No rights or frequency list is reproduced in this pack. [Original corpus project](https://github.com/hermitdave/FrequencyWords)

## First ten beginner lessons and the remaining review by location

[V] Eleven original item or probe contexts in the first ten A1 lessons were rewritten in a second pass. The changes remove incidental vocabulary such as tickets in the pronoun lesson and liquids in the formal definition. The original and revised lessons teach the same syntactic contrasts. On the same C1 tables and contextual review criteria the full pack went from 190 to 177 unresolved contextual pairs, spanning 70 concepts. All ten opening concepts are clear of this last category. Possible analyses, raw spelling evidence and explicitly taught exceptions continue to have the qualifications described above.

[I] The following inventory points to each remaining first occurrence in the authored pack. Its headings distinguish words with evidence outside the default window from words without a recorded surface. For the first group check whether the concept explicitly admits the surrounding vocabulary, or simplify it. For the second, establish a contextual analysis or simplify the expression. A location such as `6.fr` means item 6 in the named skill. `p2.ex` means the example for probe 2. A parenthetical count means that the same field contains several cases. The audit command above reproduces the individual surface at each location without publishing the source vocabulary.

| Skill | Available analyses above the default window | No recorded analysis |
|---|---|---|
| question-words | `teaching.contrast.1`, `7.fr` | — |
| no-plural-and-reduplication | `7.fr`, `9.fr` | — |
| demonstratives-ini-itu | `teaching.examples.1`, `5.fr`, `8.fr` | `6.fr` |
| possession-and-nya | `teaching.examples.2` | `6.fr` |
| modal-words-mau-bisa-harus | — | `6.fr`, `7.fr` |
| imperatives-and-ayo | `7.fr` | `9.fr` |
| basic-prepositions-di-ke-dari | `teaching.examples.2`, `8.fr` | — |
| verbs-as-whole-words | `teaching.contrast.1`, `7.fr` | — |
| adjective-predicates | `teaching.contrast.1`, `7.fr`, `8.fr` | — |
| yang-the-one | `5.fr` | `8.fr` |
| everyday-vocab | `7.fr` | — |
| numbers-time | `5.fr`, `8.fr` | `teaching.examples.1`, `teaching.examples.2` |
| food-drink-vocab | `teaching.examples.2` | `10.fr` |
| home-vocab | `8.fr`, `10.fr` | `teaching.examples.2` |
| colors-vocab | `teaching.examples.2`, `8.fr`, `10.fr` | `6.fr`, `7.fr` |
| body-vocab | `teaching.examples.2` | `7.fr`, `8.fr` |
| weather-vocab | — | `teaching.examples.2`, `7.fr` |
| places-town-vocab | `8.fr`, `9.fr` | — |
| directions-vocab | `teaching.contrast.1` | `4.fr` |
| jobs-vocab | `teaching.examples.2`, `5.fr`, `6.fr` (2) | `5.fr`, `8.fr` (2) |
| days-months-seasons | `teaching.contrast.1`, `10.fr` | `5.fr` |
| common-adjectives | `teaching.examples.1`, `teaching.contrast.1`, `5.fr`, `6.fr` | — |
| common-verbs | `4.fr`, `10.fr` | `7.fr` |
| full-final-a | `teaching.examples.2` | `6.fr` |
| final-k-glottal-stop | `5.fr`, `6.fr`, `8.fr` (2) | `7.fr`, `10.fr` |
| digraphs-ng-ny-kh-sy | `4.fr` | `teaching.examples.1`, `p1.ex` |
| r-sound | `teaching.examples.1`, `teaching.examples.2`, `4.fr`, `p2.ex` | `6.fr` |
| even-stress | `8.fr` | — |
| alphabet-and-spelling-aloud | `teaching.contrast.1`, `9.fr` | — |
| question-intonation | — | `8.fr` |
| introducing-yourself | `10.fr` | — |
| likes-and-dislikes | `teaching.examples.2` | `8.fr` |
| everyday-transactions | `teaching.examples.1`, `4.fr`, `9.fr` | `p1.ex` |
| simple-online-posts | `teaching.examples.2`, `5.fr`, `6.fr` | `7.fr` |
| relaying-simple-information | `teaching.examples.1`, `teaching.contrast.1` | `4.fr`, `6.fr` (2) |
| greetings-politeness | — | `6.fr` |
| address-terms | `teaching.examples.1` (2) | `teaching.contrast.1`, `10.fr` |
| formal-and-colloquial-pairs | `10.fr` | `teaching.examples.1` |
| place-nouns-atas-bawah-dalam | `teaching.examples.1`, `teaching.contrast.1`, `6.fr` | `teaching.examples.1` |
| unaspirated-stops-and-final-h | `6.fr`, `p1.ex`, `p3.ex` | — |
| men-prefix | — | `7.fr` |
| di-passive | `p2.ex` | `4.fr` |
| di-joined-or-apart | `teaching.contrast.1` | `4.fr` |
| suffix-kan | `8.fr` | `4.fr`, `10.fr`, `p2.ex` |
| ter-prefix | `8.fr` | — |
| comparatives | `teaching.examples.1` | — |
| conjunctions-and-sequence | — | `teaching.contrast.1` |
| kalau-and-waktu | `teaching.contrast.1` | `8.fr` |
| doubling-for-meaning | `4.fr` | `4.fr` |
| purpose-untuk-and-biar | `teaching.examples.1`, `5.fr` | `7.fr` (2), `p2.ex` |
| pe-and-an-nouns | — | `6.fr`, `7.fr`, `8.fr` |
| nasal-prefix-colloquial | — | `10.fr` |
| health-vocab | `4.fr`, `8.fr` | — |
| leisure-sports-vocab | `4.fr` | `8.fr` |
| two-e-sounds | — | `6.fr`, `8.fr` (2) |
| diphthongs-ai-au-ei-oi | — | `5.fr`, `7.fr` |
| everyday-connectors | — | `8.fr` |
| invitations-and-arrangements | `7.fr` | `5.fr` |
| online-transactions | — | `5.fr` |
| relaying-the-main-point | `p1.ex` | `6.fr` |
| group-task-language | `9.fr` | — |
| telling-what-you-did | `4.fr` | — |
| polite-requests | — | `teaching.examples.2`, `6.fr` |
| informal-messages | `9.fr` | — |
| everyday-religious-formulas | `teaching.contrast.1` | `9.fr` |
| jakarta-gue-lo | `9.fr`, `10.fr` | — |
| ordinals-fractions-and-approximates | `6.fr` | `teaching.contrast.1`, `5.fr`, `6.fr` |
| verb-chains | — | `teaching.examples.2`, `p1.ex` |
| holidays-and-calendar-vocab | `teaching.contrast.1`, `7.fr`, `10.fr` | `teaching.contrast.1`, `10.fr` |
| tahu-kenal-and-confusable-verbs | — | `teaching.contrast.1`, `4.fr`, `5.fr` |
