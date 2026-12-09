# Q3 · Independent quality check of the Codex content (lessons and rhymes)

Session Q3, branch `claude/p24-codex-qa`. Inputs: `origin/codex/p24-content` (`content/foundation/<code>.json`, 9 languages) and `origin/codex/p24-rhymes` (`content/rhymes/<code>/*.md`, 43 targets). Method as the brief: per language, a seeded random sample of 10 % of skills, at least 8 per level; every sampled skill read in full by this session (target strings, teaching rule, probes, accepted answers, level fit against `content/foundation/_maps/<code>.md`). Gate: more than 5 % of sampled skills with a real error sends the whole language to a full read.

**Status: in progress.** Sections are appended as each language finishes; the HANDOVER line in `docs/plan-24h-status.md` says where the run stopped.

## 1. Lessons — sample results (seed `20261209`, `random.sample` over the A1 and A2 id lists in map order)

| Language | Skills (A1/A2) | Sampled | Real errors | Minor notes | Verdict |
|---|---:|---:|---:|---:|---|
| es | 58/45 | 16 | 0 | 2 | stands |
| de | 59/43 | 16 | 0 | 1 | stands |
| it | 52/45 | 16 | 0 | 1 | stands |
| pt-BR | 47/53 | 16 | 0 | 0 | stands |
| nl | 56/47 | 16 | 1 (6.25 %) | 1 | **gate failed → full read of all 103 skills (section 2)** |
| sv | 61/44 | 16 | 0 | 0 | stands |
| pl | 52/55 | 16 | 0 | 0 | stands |
| tr | 64/48 | 16 | 0 | 0 | stands |
| id | 55/46 | 16 | 0 | 0 | stands |

A "real error" is a wrong or unnatural target string, an inaccurate teaching claim, a probe with zero or several defensible answers, or a wrong level. Spelling of ids as in the packs. Sampled ids per language are listed in appendix A.

### Findings (lessons, sample)

- **nl · `er-is-er-zijn` · teaching.rule (real).** "A place or time can come at the front: Hier is er ... is possible, and Hier staat een fiets names what is there more specifically." With a fronted place adverb the presentational *er* is dropped (*Hier is een winkel*, *Er is hier een winkel*); *Hier is er een …* is not a pattern to teach. Examples and probes of the skill are correct. Correction in Q3-corrections.
- **nl · `alphabet-and-spelling-aloud.9` (minor).** *Zegt u de letters langzaam?* is stilted; *Kunt u de letters langzaam zeggen?* is the natural request.
- **es · `five-vowels.p3` (minor).** The ask is English but answer and distractors are Spanish phrases (*i por e*, *s por z*); readable, inconsistent with the rest of the pack.
- **it · `likes-and-dislikes.p3` (minor).** The ask mixes Italian into the English stem (*Tu dici "Non mi piace questo film." I feel the same.*).
- **Structural, all packs (no learner impact today, fix before import).** The README contract says only recognition-only skills carry `mode: "recognition"` on their probes. In fact de, it, nl, sv, tr and id mark **every** probe `recognition` (e.g. de 306/306, 264 of them on production skills), while es and pt-BR omit the mode on 11 and 15 recognition-only skills respectively. pl is the only pack that follows the contract (39 probes, all on recognition-only skills). The iOS decoder (`FoundationProbeContent`) does not read `mode`, so nothing breaks at runtime; the field is still wrong data for any importer that honours it. Bulk correction in Q3-corrections.
- **Observation, not an error.** Grammar and vocabulary probes become placement items; a probe with no `ask` and no `___` is rendered "What does “<fr>” mean?". Every such probe in the nine packs is a genuine meaning probe (checked by script: es 0, de 139, nl 31, sv 7 meaning-form probes, all translation questions). Pronunciation, phrasing and register probes are never shown by the placement engine.

## 2. Lessons — full read (languages that failed the gate)

### nl — all 103 skills read (the 16 sampled plus the other 87)

| Read | Real errors | Minor | Verdict |
|---:|---:|---:|---|
| 103 | 1 | 2 | **stands after the one correction** (0.97 % of skills) |

The single real error is the `er-is-er-zijn` teaching rule reported in section 1. Everything else in the pack is correct Dutch: articles, plurals, verb-second and verb-final order, separable verbs, 't kofschip, hen/hun, pronoun gender reference, zo'n/zulke, the pronunciation skills' claims (final devoicing, voicing assimilation, schwa, regional g and r). Two further minor notes:

- `r-variants.p3` · the example sentence (*De ring past goed.*) does not contain the probed word *deur*; use *De deur is zwaar.*
- `invitations-and-arrangements.6` · *Schikt donderdagmiddag voor jou?* is colloquial; *Schikt donderdagmiddag jou?* or *Komt donderdagmiddag jou gelegen?* is the standard form. Acceptable as is.

## 3. Rhymes

_pending_

## Appendix A · sampled skill ids (seed 20261209)

- **es:** body-vocab(A1) demonstratives(A1) everyday-transactions(A1) five-vowels(A1) food-drink-vocab(A1) linking-and-synalepha(A1) relaying-simple-information(A1) tu-usted-ustedes(A1) acabar-de-recent-past(A2) adverbs-mente(A2) direct-object-pronouns(A2) informal-messages(A2) ir-a-future(A2) online-transactions(A2) relaying-the-main-point(A2) tener-que-hay-que(A2) 
- **de:** alphabet-and-spelling-aloud(A1) es-gibt-existential(A1) everyday-vocab(A1) food-drink-vocab(A1) introducing-yourself(A1) jobs-vocab(A1) present-for-future-and-werden(A1) simple-online-posts(A1) everyday-transactions(A2) health-vocab(A2) informal-messages(A2) konjunktiv-ii-politeness(A2) polite-requests(A2) quantity-and-measure-expressions(A2) softening-with-mal-and-doch(A2) sondern-vs-aber(A2) 
- **it:** city-country-prepositions(A1) colors-vocab(A1) common-adjectives(A1) family-vocab(A1) greetings-politeness(A1) likes-and-dislikes(A1) piacere-construction(A1) tu-vs-lei(A1) demonstratives-questo-quello(A2) everyday-connectors(A2) imperative-informal(A2) informal-messages(A2) invitations-and-arrangements(A2) necessity-bisogna-ci-vuole(A2) online-transactions(A2) passato-prossimo-participles(A2) 
- **pt-BR:** body-vocab(A1) everyday-vocab(A1) greetings-politeness(A1) introducing-yourself(A1) numbers-time(A1) places-town-vocab(A1) question-intonation(A1) t-d-palatalisation(A1) acabar-de-recent-past(A2) adverbs-mente(A2) comparatives-superlatives-pt(A2) group-task-language(A2) invitations-and-arrangements(A2) online-transactions(A2) oral-diphthongs-pt(A2) present-regular-ar-er-ir(A2) 
- **nl:** adjective-ending-e(A1) alphabet-and-spelling-aloud(A1) days-months-seasons(A1) er-is-er-zijn(A1) everyday-transactions(A1) home-vocab(A1) introducing-yourself(A1) numbers-time(A1) aan-het-progressive(A2) confusable-verbs(A2) flemish-everyday-recognition(A2) health-vocab(A2) hoeven-niet(A2) softening-even-maar-eens(A2) time-prepositions-geleden-sinds(A2) was-and-had(A2) 
- **sv:** alphabet-and-spelling-aloud(A1) basic-prepositions-time-place(A1) demonstratives-den-har(A1) directions-vocab(A1) family-vocab(A1) future-ska-and-kommer-att(A1) j-sound-spellings(A1) word-stress(A1) group-task-language(A2) informal-messages(A2) man-generic(A2) perfect-vs-past(A2) place-vs-direction-adverbs(A2) quantifiers-mycket-manga(A2) tag-questions-va-eller-hur(A2) telling-what-you-did(A2) 
- **pl:** body-vocab(A1) everyday-spoken-forms(A1) food-drink-vocab(A1) future-tense(A1) modal-verbs(A1) past-tense-gender(A1) sibilant-series(A1) simple-online-posts(A1) consonant-alternations(A2) describing-people(A2) feelings-vocab(A2) motion-verbs-determinate(A2) nominative-plural-basic(A2) online-transactions(A2) titles-and-address(A2) wiedziec-znac-umiec(A2) 
- **tr:** case-governing-verbs(A1) imperative-and-in(A1) jobs-vocab(A1) likes-and-dislikes(A1) numbers-time(A1) places-town-vocab(A1) question-intonation(A1) word-stress-and-exceptions(A1) hic-and-negative-pronouns(A2) holidays-and-religious-expressions(A2) informal-messages(A2) light-verbs-etmek-olmak(A2) personal-endings-copula(A2) personal-verbal-noun-ma(A2) postpositions-case-governed(A2) situational-formulas(A2) 
- **id:** adjective-predicates(A1) clothing-vocab(A1) formal-and-colloquial-pairs(A1) greetings-politeness(A1) home-vocab(A1) jakarta-gue-lo(A1) simple-online-posts(A1) six-vowels(A1) health-vocab(A2) holidays-and-calendar-vocab(A2) indonesia-malaysia-differences(A2) juga-and-pun(A2) kalau-and-waktu(A2) negative-pronouns-and-scope(A2) pe-and-an-nouns(A2) verbs-as-whole-words(A2) 
