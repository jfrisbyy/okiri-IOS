# Q3 · Independent quality check of the Codex content (lessons and rhymes)

Session Q3, branch `claude/p24-codex-qa`. Inputs: `origin/codex/p24-content` (`content/foundation/<code>.json`, 9 languages) and `origin/codex/p24-rhymes` (`content/rhymes/<code>/*.md`, 43 targets). Method as the brief: per language, a seeded random sample of 10 % of skills, at least 8 per level; every sampled skill read in full by this session (target strings, teaching rule, probes, accepted answers, level fit against `content/foundation/_maps/<code>.md`). Gate: more than 5 % of sampled skills with a real error sends the whole language to a full read.

**Status: complete.** All 9 lesson languages and all 43 rhyme targets checked. Summary: lessons — 8 languages stand on the sample, nl failed the gate (6.25 %) and stands after a full read with 1 real error; rhymes — 41 targets stand on the sample, hi failed the gate and needs the listed word-level and nasal-mark restorations, ko failed on one piece and stands after that fix; pcm has no dossiers. Every fix is in `docs/codex/Q3-corrections.md` for F8 to apply; no content file was edited on this branch.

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

Method: 3 dossiers per target drawn with `random.sample` (seed 20261209) from `content/rhymes/<code>/` on
`codex/p24-rhymes`; ln has only 1 dossier and pcm has none. For every sampled dossier I re-fetched the cited
source (Gutenberg/Wikisource/runeberg/dbnl text, or the cited archive.org/Commons page image) and compared the
`## Original text` character by character, checked the rights reasoning (published by 1930 / author dead by 1955 /
open licence on the page), read the Okiri gloss against the original, and judged age fit. Gate: a language with more
than 5% real errors in the sample (i.e. any failure in a 3-piece sample) gets every dossier checked.

| code | dossiers | sampled | real errors | verdict |
|---|---|---|---|---|
| af | 18 | 3 | 0 | stands |
| am | 16 | 3 | 0 | stands |
| ar | 18 | 3 | 0 | stands |
| ca | 17 | 3 | 0 | stands |
| ceb | 15 | 3 | 0 | stands |
| cs | 20 | 3 | 0 | stands |
| da | 15 | 3 | 0 | stands |
| de | 15 | 3 | 0 | stands |
| el | 18 | 3 | 0 | stands |
| en | 16 | 3 | 0 | stands |
| es | 15 | 3 | 0 | stands |
| fi | 15 | 3 | 0 | stands |
| fr | 15 | 3 | 0 | stands |
| gl | 17 | 3 | 0 | stands |
| ha | 15 | 3 | 0 | stands |
| hi | 16 | 3 → **16 (full read)** | 1 in sample; **4 word-level + 6 nasal-mark** in full read | **fails; stands only after the corrections below** |
| hr | 15 | 3 | 0 | stands |
| ht | 15 | 3 | 0 | stands |
| hu | 16 | 3 | 0 | stands |
| id | 6 | 3 | 0 | stands |
| it | 15 | 3 | 0 | stands |
| ja | 19 | 3 | 0 | stands |
| jam | 15 | 3 | 0 | stands |
| kea | 18 | 3 | 0 | stands |
| ko | 16 | 3 → **16 (full read)** | 1 (early-herbs) | stands after correction |
| ln | 1 | 1 | 0 | stands (only one dossier exists) |
| ms | 18 | 3 | 0 | stands |
| nb | 16 | 3 | 0 | stands |
| nl | 15 | 3 | 0 | stands |
| pcm | 0 | 0 | – | **nothing to check: no dossiers on the branch** |
| pl | 15 | 3 | 0 | stands |
| pt-BR | 16 | 3 | 0 | stands |
| ro | 16 | 3 | 0 (1 minor) | stands |
| ru | 20 | 3 | 0 | stands |
| sk | 16 | 3 | 0 | stands |
| so | 16 | 3 | 0 (1 unresolved glyph) | stands |
| sv | 15 | 3 | 0 | stands |
| sw | 16 | 3 | 0 | stands |
| tl | 15 | 3 | 0 | stands |
| tr | 18 | 3 | 0 | stands |
| tw | 18 | 3 | 0 | stands |
| vi | 21 | 3 | 0 | stands |
| zh | 17 | 3 | 0 | stands |
| zu | 19 | 3 | 0 | stands |

Totals: 43 targets, 126 sampled dossiers plus 26 more read in the hi and ko full checks. Rights reasoning held for
every sampled dossier (all sources are 1848–1924 prints, a 1963/1973 US-government text, or a Gutenberg
public-domain dedication). Every gloss read was an accurate, child-appropriate rendering; no age-fit problems.

### Findings

- **hi (Kabir, 1912 print) — real transcription errors.** The sampled `choose-your-words` reads "बिचारि के"; the
  page prints "बिचारि कै". That failed the gate, so I read all 16 against the page images. Three more pieces have
  word-level deviations: `water-in-a-boat` ("सज्जन को काम" → print "सज्जन कौ काम"), `the-ant-and-the-elephant`
  ("कीड़ी कुंजर दोय" → print "कीड़ी कुंजर सोय"), and the "में/मैँ" forms in `water-in-a-boat`,
  `the-ant-and-the-elephant` and `sharing-a-piece-of-bread`. Separately, the transcriber silently replaced the
  print's chandrabindu (ँ) with anusvara (ं) throughout (नाहीं/नाहीँ, क्यों/क्योँ, आँखों/आँखोँ, यों/योँ,
  मनहीं/मनहीँ, रंग/रँग). The README rule is "never silently modernise an edition", so these are listed as
  corrections too, but as one policy item rather than per-character errors. The other seven hi pieces match.
- **ko (Korean Repository, 1896) — one real error.** `early-herbs` has "정월"; the print has the historical
  spelling "졍월". The other 15 dossiers reproduce the 1896 spelling faithfully (including ᄆᆡ, ᄒᆞᆫ, ᄇᆡ forms), so
  this one is an isolated slip.
- **ro `snow-indoors` — minor.** Dossier "În casă"; the Gorovei print sets the capital without the circumflex
  ("In casă"). Capitals without diacritics are a typographic convention of that press, so not counted as real.
- **so `rain-and-tracks`, `the-book-with-wings` — unresolved.** The dossier writes "maḥæy"; at 4× zoom the Reinisch
  print shows a vowel glyph I cannot distinguish between æ and a special a. Everything else on the lines,
  including the accent stacking in "timā́do", matches exactly. Not counted; F8 may leave as is.
- **pl `the-torrent-and-the-river`** — Wikisource rate-limited the first fetch (HTTP 429); the retried fetch of
  revision 3247711 matches the dossier exactly.
- **ht `hearn-115`, ceb/cs details pages** — the automatic text match flagged these only because the source has a
  footnote marker or is an image page; manual comparison passes.
- **Coverage gaps, not errors:** pcm has no dossiers at all and ln has one; both fall short of the 3-piece sample.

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
