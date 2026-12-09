# Indonesian lexical review

[V-doc] The Indonesian map and notes at cd099a1d specify approximately 1,000 cumulative lemmas for A1 and 2,000 for A2. The frequency plan expressly adds numerals, classifiers, pronouns, address titles, weekdays, months and certain conversational particles. The notes give some thematic lessons additional topic coverage. A corpus surface rank and a contextual lemma analysis are different measurements. [Frequency rules and source identifiers](https://github.com/jfrisbyy/okiri-IOS/blob/cd099a1d/docs/curriculum/frequency/id.md)

[V] The rerun used the Indonesian pack with SHA-256 243fbf08761d91f95ac58529ab04337ddf503829f557d7f72f53e94c3016ad08. The private C1 lemma and form tables had SHA-256 prefixes 45f4c607cbdf and 3e4665fea606. A direct read of the 50,000-line FrequencyWords reference also matched the curriculum's MD5, 6e15e6cb530ff762f72a1b069fe18b7f. The public script scans the target teaching examples, target item text and examples, and target feedback examples for the probes. Mixed-language instructions and options require separate review. From the package root, run the following with privately built C1 tables.

```sh
python3 content/foundation/tools/audit_frequency.py content/foundation/id.json /path/to/indonesian-c1-tables --cases /tmp/indonesian-authored-cases.tsv
```

| Measured result | Distinct skill/surface pairs |
|---|---:|
| At least one available analysis in the level window | 3,367 |
| Every available analysis above the window | 302 |
| Surface absent from C1 | 441 |
| Total | 4,110 |

[I] I also read the 743 flagged pairs in context and recorded mutually exclusive first reasons locally, in the order below. The table describes the scope of this review. It does not promote an ambiguous possible reading to an approved lemma rank.

| Contextual finding | Pairs | Example from these original lessons |
|---|---:|---|
| Form explicitly exercised by this concept | 324 | ekor when teaching an animal classifier, survei spelling in the diphthong lesson, and exact named greetings |
| Person or place used by name | 117 | Rani as the helper in a word-order exercise |
| Attached -nya with the checked base inside the window | 56 | an item’s attached -nya points to a contextually identified owner or previously named object |
| Another contextual morphology analysis with the checked root inside the window | 25 | a contextually identified derived verb or imperative |
| Named register partner with checked counterpart inside the window | 6 | nggak beside tidak when the alternate form is incidental to the lesson |
| Raw spelling occurs within the source window, without sufficient lemma evidence | 25 | Retain the lexical question until the reading is independently resolved. |
| Surrounding vocabulary requiring further contextual evidence | 190 | For example, speech or household words can be expected in one theme and still fall outside the base window in an unrelated grammar exercise. |

Indonesian morphology and the corpus register affect these results. Before the final pass the author replaced or simplified 34 item/probe records, then both independent reviewers checked the changed contexts. They corrected a spatial gloss and updated the note for an intensifier. Where a text records a specific source sense, the notes retain it. In particular, keju has a full mid e. The reference corpus is subtitle-oriented and underrepresents some everyday conversational spellings. The two groups of 25 raw-only and 190 remaining contextual pairs keep full-pack band admission open, as do the 3,367 possible readings where a surface may be ambiguous. No rights or frequency list is reproduced in this pack. [Original corpus project](https://github.com/hermitdave/FrequencyWords)
