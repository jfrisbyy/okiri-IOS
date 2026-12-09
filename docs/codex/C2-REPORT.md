# Foundation content package

Working candidate on codex/p24-content. Counts identify authored skill blocks in this checkout. Structural completeness and two independent content reviews are separate decisions. No candidate has been loaded into a production store by this package.

| Target | A1 | A2 | Practice items | Probes |
|---|---:|---:|---:|---:|
| es | 55/55 | 48/48 | 1030 | 309 |
| de | 55/55 | 47/47 | 1020 | 306 |
| it | 52/52 | 45/45 | 970 | 291 |
| pt-BR | 51/51 | 9/49 | 600 | 180 |
| nl | 56/56 | 47/47 | 1030 | 309 |
| sv | 0/58 | 0/47 | 0 | 0 |
| pl | 61/61 | 46/46 | 1070 | 321 |
| tr | 65/65 | 0/47 | 650 | 195 |
| id | 10/55 | 0/46 | 100 | 30 |

There are 647/930 mapped A1/A2 skills with draft material. Each present skill must pass the shared structural validator. Use the language-specific review receipts and resolution documents in this directory for the reviewed scope, open findings and immutable source identifiers. The vocabulary-band supplement at a0355c9 identifies unresolved items that structural tests cannot settle. The written pronunciation material has no acoustic observation; hearing and speech judgments remain separate.

Rerun a complete level with `python ios/tools/validate_language_content.py content/foundation/<code>.json --lang <code> --level A1 --full`, substituting the real code. Repeat with A2. A nonzero result names the missing or malformed concepts. Shared validator regressions run with `python -m unittest discover -s content/foundation/tests`.

## Review findings

Counts are reviewer observations by recorded severity, including repaired observations. The unrated column retains content findings from narrative reviews that did not assign a severity. Notes, scope limitations, and repeat confirmations are counted separately. Read each resolution for the disposition and the pinned receipts for the exact reviewed scope. A zero with no receipt means no review yet.

| Target | Critical | High | Medium | Low | Unrated | Notes and scope | Receipts | Disposition |
|---|---:|---:|---:|---:|---:|---:|---:|---|
| es | 0 | 5 | 8 | 9 | 6 | 6 | 8 | [C2-es-resolution.md](C2-es-resolution.md) |
| de | 0 | 7 | 14 | 5 | 9 | 2 | 7 | [C2-de-resolution.md](C2-de-resolution.md) |
| it | 0 | 2 | 10 | 4 | 2 | 4 | 7 | [C2-it-resolution.md](C2-it-resolution.md) |
| pt-BR | 0 | 0 | 4 | 9 | 0 | 4 | 4 | [C2-pt-BR-resolution.md](C2-pt-BR-resolution.md) |
| nl | 0 | 1 | 9 | 10 | 0 | 4 | 5 | [C2-nl-resolution.md](C2-nl-resolution.md) |
| sv | 0 | 0 | 0 | 0 | 0 | 0 | 0 | Pending |
| pl | 0 | 0 | 6 | 10 | 0 | 2 | 6 | [C2-pl-resolution.md](C2-pl-resolution.md) |
| tr | 0 | 0 | 7 | 7 | 0 | 3 | 4 | [C2-tr-resolution.md](C2-tr-resolution.md) |
| id | 0 | 0 | 1 | 2 | 0 | 0 | 1 | Pending |

## Unwritten concepts

The lists below identify exact mapped concepts still queued for the writer. These counts describe this package checkpoint.

- **es** All A1/A2 blocks are present.
- **de** All A1/A2 blocks are present.
- **it** All A1/A2 blocks are present.
- **pt-BR** ‘noun-plurals-ao-and-l’, ‘contractions-pelo-num-neste’, ‘acabar-de-recent-past’, ‘time-expressions-faz-ha-desde’, ‘por-vs-para’, ‘obligation-ter-que-precisar’, ‘indefinites-todo-tudo’, ‘double-negation’, ‘adverbs-mente’, ‘relative-que-onde’, ‘diminutives-and-augmentatives’, ‘estar-com-expressions’, ‘present-stem-changing-verbs’, ‘verb-spelling-changes’, ‘prepositional-pronouns-mim-comigo’, ‘shopping-money-vocab’, ‘travel-transport-vocab’, ‘health-vocab’, ‘daily-routine-vocab’, ‘leisure-sports-vocab’, ‘describing-people’, ‘feelings-vocab’, ‘nature-and-animals-vocab’, ‘ficar-uses’, ‘saber-vs-conhecer’, ‘open-closed-e-o’, ‘coda-l-vocalisation’, ‘coda-s-variation’, ‘am-ao-endings’, ‘epenthetic-vowel-br’, ‘oral-diphthongs-pt’, ‘spoken-reductions-br’, ‘everyday-connectors’, ‘invitations-and-arrangements’, ‘online-transactions’, ‘relaying-the-main-point’, ‘group-task-language’, ‘polite-requests’, ‘informal-messages’, ‘tu-regional-variety’
- **nl** All A1/A2 blocks are present.
- **sv** ‘noun-gender-en-ett’, ‘definite-suffix’, ‘noun-plurals’, ‘personal-pronouns’, ‘present-tense-r’, ‘vara-and-ha’, ‘verb-second-word-order’, ‘questions-and-inversion’, ‘inte-placement’, ‘ja-nej-jo’, ‘modal-verbs-bare-infinitive’, ‘infinitive-with-att’, ‘imperative-forms’, ‘object-pronouns’, ‘possessive-determiners’, ‘genitive-s’, ‘predicative-adjective-agreement’, ‘det-finns-existential’, ‘basic-prepositions-time-place’, ‘conjunctions-och-men-eller-for’, ‘compound-nouns’, ‘past-tense-frequent-verbs’, ‘gilla-and-tycka-om’, ‘demonstratives-den-har’, ‘everyday-vocab’, ‘numbers-time’, ‘family-vocab’, ‘food-drink-vocab’, ‘home-vocab’, ‘colors-vocab’, ‘body-vocab’, ‘clothing-vocab’, ‘weather-vocab’, ‘places-town-vocab’, ‘directions-vocab’, ‘jobs-vocab’, ‘days-months-seasons’, ‘common-adjectives’, ‘common-verbs’, ‘vowel-length-and-quantity’, ‘nine-vowels’, ‘pitch-accent-1-and-2’, ‘sj-and-tj-sounds’, ‘soft-k-g-sk’, ‘retroflex-clusters’, ‘word-stress’, ‘spoken-reduced-forms’, ‘alphabet-and-spelling-aloud’, ‘question-intonation’, ‘j-sound-spellings’, ‘consonant-clusters-and-r’, ‘introducing-yourself’, ‘likes-and-dislikes’, ‘everyday-transactions’, ‘simple-online-posts’, ‘relaying-simple-information’, ‘greetings-politeness’, ‘du-as-default’, ‘past-tense-verb-groups’, ‘supine-and-perfect’, ‘perfect-vs-past’, ‘future-ska-and-kommer-att’, ‘attributive-adjective-indefinite’, ‘double-definiteness’, ‘comparative-superlative’, ‘reflexive-verbs’, ‘sin-vs-hans’, ‘subordinate-clause-order’, ‘subordinating-conjunctions’, ‘relative-som’, ‘time-prepositions’, ‘particle-verbs’, ‘modal-forms-past’, ‘man-generic’, ‘indefinite-pronouns’, ‘skulle-vilja-politeness’, ‘tag-questions-va-eller-hur’, ‘article-use-bare-nouns’, ‘place-vs-direction-adverbs’, ‘position-and-placement-verbs’, ‘habit-and-progress-periphrases’, ‘adverbs-from-adjectives’, ‘quantifiers-mycket-manga’, ‘weak-adjective-after-possessive’, ‘shopping-money-vocab’, ‘travel-transport-vocab’, ‘health-vocab’, ‘daily-routine-vocab’, ‘leisure-sports-vocab’, ‘describing-people’, ‘feelings-vocab’, ‘nature-and-animals-vocab’, ‘confusable-everyday-verbs’, ‘particle-verb-stress’, ‘compound-word-accent’, ‘double-consonant-spelling’, ‘everyday-connectors’, ‘invitations-and-arrangements’, ‘online-transactions’, ‘relaying-the-main-point’, ‘group-task-language’, ‘telling-what-you-did’, ‘polite-requests’, ‘informal-messages’, ‘thanking-routines’
- **pl** All A1/A2 blocks are present.
- **tr** ‘future-acak’, ‘aorist-ir-ar’, ‘ability-abil’, ‘necessity-mali-lazim’, ‘optative-alim’, ‘past-continuous-iyordu’, ‘copula-past-ydi’, ‘reported-past-mis’, ‘spatial-nouns-ust-alt’, ‘postpositions-case-governed’, ‘comparative-superlative’, ‘pronoun-case-forms’, ‘case-governing-verbs’, ‘personal-verbal-noun-ma’, ‘purpose-mak-icin’, ‘hic-and-negative-pronouns’, ‘adverbs-and-ca’, ‘productive-suffixes-ci-li-siz-lik’, ‘question-particle-with-tenses’, ‘light-verbs-etmek-olmak’, ‘shopping-money-vocab’, ‘travel-transport-vocab’, ‘health-vocab’, ‘daily-routine-vocab’, ‘leisure-sports-vocab’, ‘describing-people’, ‘feelings-vocab’, ‘nature-and-animals-vocab’, ‘circumflex-and-loan-vowel-length’, ‘stress-shifting-suffixes’, ‘focus-stress’, ‘everyday-connectors’, ‘invitations-and-arrangements’, ‘online-transactions’, ‘relaying-the-main-point’, ‘group-task-language’, ‘telling-what-you-did’, ‘situational-formulas’, ‘polite-requests’, ‘informal-messages’, ‘fictive-kin-address’, ‘olmak-as-be’, ‘third-person-imperative-sin’, ‘duration-dir-and-dan-beri’, ‘ordinals-distributives-tane’, ‘holidays-and-religious-expressions’, ‘double-consonants’
- **id** ‘question-words’, ‘no-plural-and-reduplication’, ‘numeral-classifiers’, ‘demonstratives-ini-itu’, ‘possession-and-nya’, ‘modal-words-mau-bisa-harus’, ‘imperatives-and-ayo’, ‘basic-prepositions-di-ke-dari’, ‘particle-ya-and-tags’, ‘verbs-as-whole-words’, ‘adjective-predicates’, ‘yang-the-one’, ‘everyday-vocab’, ‘numbers-time’, ‘family-vocab’, ‘food-drink-vocab’, ‘home-vocab’, ‘colors-vocab’, ‘body-vocab’, ‘clothing-vocab’, ‘weather-vocab’, ‘places-town-vocab’, ‘directions-vocab’, ‘jobs-vocab’, ‘days-months-seasons’, ‘common-adjectives’, ‘common-verbs’, ‘six-vowels’, ‘full-final-a’, ‘final-k-glottal-stop’, ‘digraphs-ng-ny-kh-sy’, ‘r-sound’, ‘even-stress’, ‘alphabet-and-spelling-aloud’, ‘question-intonation’, ‘introducing-yourself’, ‘likes-and-dislikes’, ‘everyday-transactions’, ‘simple-online-posts’, ‘relaying-simple-information’, ‘greetings-politeness’, ‘address-terms’, ‘formal-and-colloquial-pairs’, ‘place-nouns-atas-bawah-dalam’, ‘unaspirated-stops-and-final-h’, ‘men-prefix’, ‘ber-prefix’, ‘di-passive’, ‘di-joined-or-apart’, ‘suffix-kan’, ‘ter-prefix’, ‘belum-pernah-masih’, ‘yang-relative-clauses’, ‘comparatives’, ‘conjunctions-and-sequence’, ‘kalau-and-waktu’, ‘nya-functions’, ‘doubling-for-meaning’, ‘juga-and-pun’, ‘purpose-untuk-and-biar’, ‘pe-and-an-nouns’, ‘nasal-prefix-colloquial’, ‘shopping-money-vocab’, ‘travel-transport-vocab’, ‘health-vocab’, ‘daily-routine-vocab’, ‘leisure-sports-vocab’, ‘describing-people’, ‘feelings-vocab’, ‘nature-and-animals-vocab’, ‘two-e-sounds’, ‘diphthongs-ai-au-ei-oi’, ‘loanword-sounds’, ‘everyday-connectors’, ‘invitations-and-arrangements’, ‘online-transactions’, ‘relaying-the-main-point’, ‘group-task-language’, ‘telling-what-you-did’, ‘polite-requests’, ‘informal-messages’, ‘everyday-religious-formulas’, ‘indonesia-malaysia-differences’, ‘jakarta-gue-lo’, ‘negative-pronouns-and-scope’, ‘frequency-and-habit-words’, ‘ordinals-fractions-and-approximates’, ‘verb-chains’, ‘holidays-and-calendar-vocab’, ‘tahu-kenal-and-confusable-verbs’, ‘beliau-and-respectful-reference’

Cross-language release gates remain independent review of the complete version and admissibility of incidental vocabulary in the C1 frequency bands. The written packs provide no acoustic or physical-device qualification.
