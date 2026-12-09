# Hungarian (hu): reviews and disagreement log

```gate
language: hu
reviewer_a: reviewA:hu workflow agent 2026-12-09
reviewer_b: reviewB:hu workflow agent 2026-12-09
independent: yes
findings_a: 21
findings_b: 25
applied: 46
rejected: 0
open: 0
```

Two independent AI reviews of the four Hungarian curriculum files (`docs/curriculum/hu.md`,
`notes/hu.md`, `phonology/hu.md`, `frequency/hu.md`) under `docs/languages/STANDARD.md` §2.6, and
the resolution pass (resolver workflow agent, 2026-12-09). Reviewer A read for linguistic
accuracy, Reviewer B for pedagogy and completeness. Neither saw the other's findings. AI only; no
native speaker has checked any file.

What the resolver checked today (2026-12-09):
- Wikipedia "Hungarian verbs" (https://en.wikipedia.org/w/index.php?title=Hungarian_verbs&action=raw):
  the prefix follows the verb "in the imperative mood, e.g. Írjad le!"; the list of traditional
  *-ik* verbs (*lakik*, *dolgozik*, *eszik*, *iszik*, *alszik*, *fázik*, *játszik*, *találkozik* …)
  where *-k* can make a speaker "appear uneducated"; "most verbs usually take the regular form";
  *-zik* verbs from nouns "almost exclusively take the -k"; the causative rule (*-tat/-tet* after
  vowel + *t* or with stems of two or more syllables, *-at/-et* with consonant + *t* and
  one-syllable stems; exceptions *áztat, buktat, koptat, éltet, keltet, léptet, szüntet, szöktet*)
  [V].
- Wikipedia "Hungarian noun phrase" (same raw form): "-ban/-ben is sometimes pronounced without the
  final n, this however, carries a connotation of rural or unsophisticated speech" [V].
- Wikipedia "Hungarian phonology" (same raw form): /i, y, u/ near-close [ɪ ʏ ʊ]; /ɛ/ near-open [æ]
  citing Szende p. 92, "somewhat less open [ɛ] in other dialects"; full palatal assimilation with
  *j* after *d, gy, l, n* … (*adja*, *tolja*) [V, secondary].
- The pinned FrequencyWords file `hu_full.txt` (sha256 d97b4e60… matches the gate block): *iszom*
  3,258 / *iszok* 10,330, *alszom* 3,524 / *alszok* 15,871, *eszem* 2,440 / *eszek* 7,446
  [V, computed: rank scan of the pinned file].

Outcome counts: 46 findings (21 + 25); 46 applied, 0 rejected. Three applied findings leave a
residual decision for the owner (A5, B1, B5); those are `owner` rows in the log and judgement
calls 11–13 in the map. One concept was added (`verb-case-government`, A2), so the map and the
notes gate now count 228 concepts. No id was renamed, removed or re-levelled.

## Reviewer A (linguistic accuracy)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | map | `imperative-basic` (A2 table and concepts block) | major | Says the prefix comes before the verb in positive commands; it follows the verb in positive and negative commands, as the notes and Wikipedia "Hungarian verbs" say. | applied (both places now read "the prefix after the verb in positive and negative commands (menj be, ne menj be)"; the notes Sources quote *Írjad le!* [V]) |
| A2 | map | `possessive-pronouns-enyem` | major | *tietek* misspelt; the standard form is *tiétek*. | applied (*tiétek*; plural series *enyéim, tieid, tieitek* added) |
| A3 | map | Header "Reference descriptions used", Vocabulary targets table, Sources | major | Claims read only in search snippets (Stipendium outcomes, exam levels in law, BEA-Large, AkH 12 date) carry [V]; "[V: none found by search today]" states search effort as a verified fact. | applied (all retagged "[I: seen only in a search snippet; not read]"; the search statement reworded as search effort, [I]) |
| A4 | map | Pronunciation inventory notes, "What can be scored automatically" | major | Lists length, s/sz, ö/ü and first-syllable stress as scorable "reliably"; nothing is measured and the phonology file says otherwise. | applied (rewritten as "planned, not measured": candidates once the MMS scorer is tested; stress, contours and focus stress feedback only; pointer to the phonology file) |
| A5 | map, notes | Frequency first item 2; `spoken-vs-written-hungarian`; `colloquial-grammar-recognition`; grading Normalisation | major | *-ba* for *-ban* classed with the unmarked *eszek*; Wikipedia "Hungarian noun phrase" gives it a rural or unsophisticated connotation; "near-universal" unsupported. | applied (moved to the recognition-with-social-meaning group in the map and notes with the Wikipedia quote [V]; "near-universal" deleted; informal Say-it lets it through only as a heard form; policy is judgement call 11, log row 2) |
| A6 | map | `ik-verbs`; grading Normalisation | minor | Presents *-m* as the written norm for all *-ik* verbs; it is expected only for traditional verbs, most take *-k*; the formal-task rule would mark correct forms wrong. | applied (description: *-m* for a closed traditional set, *-k* normal for the rest; notes Form lists the traditional verbs [V]; Normalisation limits the formal rejection to the traditional verbs) |
| A7 | map, notes | Descriptions of `possession-nekem-van`, `prefix-separation`, `subjunctive-in-clauses`, `indirect-questions-e`, `adjective-agreement-rules`, `tetszik-address`; notes multi-word strings | minor | Whole invented Hungarian sentences in map descriptions; the notes also hold multi-word strings (*hány óra van?*, *mit gondolsz?*, *nem értek egyet*, *Hölgyeim és Uraim*). | applied (map sentences replaced by labels plus single forms; in the notes, set formulae marked "fixed formula" and tagged [I], the clause *nem értek egyet* reduced to a label; see log row 1) |
| A8 | map | `assimilation-in-speech` | minor | Lists s among the consonants j merges with; s + j is already spelt (*olvassa*); the palatal set is t, d, l, n (gy, ty, ny). | applied (s dropped; examples *látja, adja, tolja*) |
| A9 | map, notes | `vowel-harmony-suffix-choice`, `possessive-suffixes-singular` | minor | Rounded choice depends on the last harmonic vowel; possessive list omits *-tök* and the glosses your (pl.) and their. | applied (map: "-höz when the last vowel is ö, ő, ü or ű"; *-tok/-tek/-tök* and the full gloss in map and notes) |
| A10 | map | `question-intonation` | minor | "(a fall on the last syllable in short questions)" contradicts the phonology file. | applied (now "in a one-syllable question the rise-fall is on that syllable"; the inventory notes give the full contour) |
| A11 | map | Header "Changes, 2026-12-09" | minor | Says the new ids still need notes entries; they exist. | applied (sentence replaced; a "Changes after review" paragraph added) |
| A12 | phonology | Inventory e/é, i/í rows; Prosody "Rhythm" | minor | /ɛ/ near-open misreported as "for some speakers"; near-close given only for i; "no reduction to schwa" tagged [V: SZ] though SZ does not mention schwa. | applied (SZ lower-mid against WPH near-open [æ], less open in other dialects; near-close on the i, ü and u rows; schwa clause tagged [I]) |
| A13 | phonology | Prosody "Stress and length are independent" | minor | *kávé* and *mérnök* do not show a short stressed vowel. | applied (*barát*, *kabát* for short stressed + long unstressed; *kávé* kept for long + long; [I]) |
| A14 | phonology | `front-rounded-vowels` minimal pairs | minor | *tör / tőr* is a length pair, not a rounding pair. | applied (removed from the rounding pairs, labelled as a length pair) |
| A15 | notes | `manner-adverbs-an-en` | minor | *lassú* → *lassan* is not lengthening. | applied (final a/e lengthen, *drága* → *drágán*; some -ú/-ű adjectives drop the vowel, *lassú* → *lassan*; [I]) |
| A16 | notes | `weather-vocab`, `feelings-vocab`, `introducing-yourself` | minor | *meleg/hideg vagyok* pitfall given to es, fr, pt-BR, which use have-type constructions; hi age is a 'be' construction. | applied (en keeps the be-pitfall; es, fr, pt-BR get the *hidegem van* have-calque, [I]; hi removed from the age pitfall and noted as positive, [I]) |
| A17 | notes | `causative-tat-tet` | minor | Rule incomplete against its [V] source: consonant + t → -at/-et and the monosyllabic -tat/-tet exceptions are missing. | applied (full rule with *festet*, *éltet*, *léptet*, *buktat*; [V] re-read today) |
| A18 | notes | `news-and-media-vocab`, `arts-culture-vocab` | minor | *informació* is Catalan; the *koncert*/*hangverseny* "confusion" is not an error pattern. | applied (es *información*, pt-BR *informação*, fr *information*, [I]; replaced by a register note on *hangverseny* against *koncert*, [I]) |
| A19 | notes | B2–C2 entries generally | major | Many factual claims in Form, Use and Pitfalls carry no tag. | applied (every untagged sentence in Form, Use and Pitfalls of every entry now ends with [I], 753 sentences; header states the rule; see log row 8) |
| A20 | notes | `everyday-vocab` Sources | minor | Cites the frequency plan as "in preparation". | applied (cites `docs/curriculum/frequency/hu.md` §Lessons and feed, bands 1–2, [V-doc]) |
| A21 | frequency | Build step 9, *eszek* vs *eszem* | minor | *eszem* is also 'my mind', so the rank comparison is confounded. | applied (confound stated; unambiguous pairs *iszom/iszok* and *alszom/alszok* added, recomputed today [V, computed]) |

## Reviewer B (pedagogy and completeness)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| B1 | map, notes | `ik-verbs` (B1) against A1–A2 uses of *lakom*, *fázom*, *dolgozom* | major | The traditional *-ik* first person is needed at A1 and A2 but taught only at B1; the note gives no list of traditional verbs. | applied (the A1–A2 forms taught as forms in `present-indefinite-conjugation`, map and notes; closed list in the `ik-verbs` Form [V]; `present-indefinite-conjugation` added as a prerequisite of `introducing-yourself`; `ik-verbs` kept at B1, judgement call 13, log row 3) |
| B2 | map, notes | Completeness: verb case government (*vonzat*) | major | No concept owns the cases verbs, adjectives and postpositions govern. | applied (new A2 grammar concept `verb-case-government` with prerequisites as suggested, `cando.a2.grammar`, full notes entry, a `specific` row and the `g-case-system` row; counts, bullets and Summary updated; postpositions folded in, see log row 6) |
| B3 | map, notes | `infinitive-after-verbs` vs `tetszik-address` | major | *tetszik* listed among "like doing" verbs with -ni; *tetszik* + infinitive is the respectful address form. | applied (removed from the A1 description, concepts row and note; pitfall added to `likes-and-dislikes`) |
| B4 | map | `imperative-basic` | major | Map contradicts the notes on prefix order in positive commands. | applied (same fix as A1) |
| B5 | map, notes | Recognition-only concepts | major | None of the nine recognition-only descriptions ends "recognition only"; the grading list is incomplete; the level-up counts silently include them; `irony-and-understatement` unclear. | applied (all nine, plus `spoken-hungarian-reductions` from B10, end "recognition only" in table and block; grading list complete; Summary has a row for the five counted ones (B2 1, C1 3, C2 1); `irony-and-understatement` given a productive proof, log row 5; FE-21 is judgement call 12, log row 4) |
| B6 | map | Invented sentences in descriptions (incl. `weather-vocab`) | major | Made-up Hungarian sentences in seven descriptions. | applied (all replaced by labels and single forms; same as A7) |
| B7 | frequency | Lessons and feed: spoken-form band rule vs map | major | The band-of-rank rule pushes A1 short forms and A2 diminutives to bands 4–8, contradicting their levels. | applied (short forms and map-named short words pinned to band 1–2 in Build step 11; rule added that a word named in a concept takes the concept's level; computed rank only orders words and scores feed difficulty) |
| B8 | notes | Pitfalls naming no native language (69 entries; hi missing from 169) | major | Pitfalls do not say which native languages make the errors. | applied (each of the 70 entries now names a language-specific pitfall, 21 tailored, including the suggested hi and zh-Hans points, or states that none specific to one language is known [I]; see log row 9 on Hindi) |
| B9 | map, notes | `introducing-yourself` prerequisites | major | Uses local cases and *-ul/-ül* without them as prerequisites. | applied (`inner-local-cases`, `surface-local-cases`, `present-indefinite-conjugation` added; note says *magyarul*, *angolul* are A1 chunks before `translative-essive-and-ert`) |
| B10 | map, notes, phonology | `spoken-hungarian-reductions` | minor | A pronunciation concept, excluded from level-up, claimed for production at A1, before the full forms. | applied (recognition only; production moved to `informal-messages`, which gains `subordinators-basic` as a prerequisite; frequency-first item 1, notes and phonology target aligned) |
| B11 | map | `everyday-transactions` prerequisites | minor | Note contrasts *kérek*/*kérem* without `definite-conjugation`. | applied (prerequisite added) |
| B12 | map, notes | `yes-no-questions` prefix echo at A1 | minor | Prefixes arrive at A2, so the prefix echo cannot be taught at A1. | applied (A1 keeps the verb echo; prefix echo moved to `prefix-separation` description and note with its own item type) |
| B13 | map | `verbal-prefixes-basics` prerequisite | minor | Requiring `past-tense-full` holds back the A2 prefix band. | applied (prerequisites now `present-indefinite-conjugation`, `inner-local-cases`) |
| B14 | map | `question-intonation` description | minor | Map, notes and phonology give two targets for short questions. | applied (same fix as A10) |
| B15 | map | Header "Changes, 2026-12-09" | minor | Stale "still need entries" sentence. | applied (same fix as A11) |
| B16 | map, notes | Coverage rows `g-future-anteriority`, `g-anteriority-past`, `g-time-relations` | minor | Rows cite teaching points no note teaches. | applied (*mire/addigra* in `future-and-fog`; *már, előtte, miután* anteriority in `aspect-through-prefixes`; *az előbb, épp most, nemrég* in `time-expressions-cases`; each with an item type; rows point to the notes) |
| B17 | map, notes | Smaller known difficulties | minor | *jár* vs *megy*, the day-of-month *-án/-én*, and *melyik*/*minden* objects with the definite conjugation are uncovered. | applied (*jár/megy* in `confusable-verb-pairs`; *-án/-én* in `time-expressions-cases`; *melyik*/*minden* in `definite-conjugation` Pitfalls; [I]) |
| B18 | notes | Untagged factual claims in Use and Pitfalls | minor | Many Use and Pitfalls claims lack tags; the hi age claim is doubtful. | applied (same pass as A19; hi age pitfall corrected as A16) |
| B19 | notes | Pronunciation concepts: Teach and prove | minor | Say-it passes cannot prove contour or stress targets. | applied (`question-intonation`, `focus-stress`, `intonation-patterns`, `expressive-intonation` proved by discrimination items; Say-it is practice, not proof; `reading-aloud-fluency` proves words only, rhythm is practice) |
| B20 | notes | Vocabulary Form fields; `confusable-verb-pairs` proof | minor | No frequency band in vocabulary Forms; the confusable-verbs proof is never practised. | applied (all 43 vocabulary Forms cite their bands from the frequency plan [V-doc]; typed fill-blank and translate items added) |
| B21 | notes | `names-and-titles` | minor | *asszony* in the map but not taught in the note. | applied (*asszony* and the given name + *néni/bácsi* against family name + *úr* pattern added, [I]) |
| B22 | frequency | `confusable-verb-pairs` band claim | minor | "All pairs inside band 4" is false for *kérdez* (band 6); "higher" is ambiguous and unverified. | applied (reworded: no band claimed until the lemma build; *kérdez* band 6 as a form, expected to move up [I]) |
| B23 | frequency | Learner band ceiling | minor | No mapping from CEFR level to band ceiling. | applied (table A1 band 2 to C2 band 7, from the cumulative targets) |
| B24 | map, notes | `g-relative-basic` late: B1 | minor | A2 descriptions need subject and object *aki/ami*. | applied (option 2: *aki, akit, ami, amit* as A2 chunks in the `describing-people` note; coverage row updated; see log row 7) |
| B25 | map | Proving content: answer formats | minor | Word-order tiles said to start at A2, but three A1 concepts use them. | applied ("word-order tiles for the focus slot from A1 and for prefix placement from A2") |

## Disagreement log

| # | topic | reviewer A | reviewer B | resolution | reason | status |
|---|---|---|---|---|---|---|
| 1 | Multi-word strings in the notes | A7: the notes contain multi-word strings (*hány óra van?*, *mit gondolsz?*, *nem értek egyet*, *Hölgyeim és Uraim*) against the header's claim | "I found no invented sentences in the notes" | Set formulae kept, marked "fixed formula" and tagged [I]; the one illustrative clause (*nem értek egyet*) reduced to a label (*nem* + *értek* + *egyet*); header now says formulae are marked | Set phrases are lexical items a learner must meet whole, not invented example sentences; the illustrative clause was a constructed example and the ground rule covers it | resolved |
| 2 | *-ba* for *-ban* in informal answers | A5: socially marked, move to recognition with social meaning; accept in informal Say-it only as a heard form, with a judgement call | No finding | Applied as A5; the remaining policy (let it through in informal Say-it with a note, or reject it in speech too) is judgement call 11 | The source read today supports the reclassification; how strict speech grading should be is a product decision | owner |
| 3 | Where the traditional *-ik* first person is taught | A6: limit *-m* to the traditional verbs | B1: re-level `ik-verbs` to A1, or teach the A1–A2 forms in `present-indefinite-conjugation` | B's second option plus A's rule: forms at A1 in `present-indefinite-conjugation`, the rule and register split in `ik-verbs` at B1; judgement call 13 | The reviewers agree on the facts; keeping `ik-verbs` at B1 avoids loading A1 with a register rule, but a teacher's order should confirm it | owner |
| 4 | Recognition-only concepts in level-up counts | No finding | B5: five counted concepts depend on FE-21 | Marked and counted in the Summary; judgement call 12 asks the owner to confirm FE-21 for Hungarian or exclude the five | Only the owner can grant the FE-21 exemption | owner |
| 5 | `irony-and-understatement`: recognition only or productive | No finding | B5: either mark recognition only or give a productive proof | Productive proof chosen: a typed understatement with *nem* + positive adjective; recognising irony is practice | The C1 description says "recognising and using"; a typed understatement is checkable by transcript | resolved |
| 6 | A separate B1 `case-governed-postpositions` concept | No finding | B2: optional | Not added as its own concept; *-hoz képest*, *-val szemben*, *-on kívül* are taught inside `verb-case-government` | The postpositions follow the same verb-plus-case learning rule; one concept avoids a thin extra id | resolved |
| 7 | First relative clauses before B1 | No finding | B24: add an A2 concept, or an A2 chunk line in `describing-people` | Chunk line chosen; `g-relative-basic` keeps its `late:` reason, which now names the chunks | The full case-marked system needs the B1 grammar; nominative and accusative chunks cover the A2 can-dos without a new id | resolved |
| 8 | How to tag untagged notes claims | A19: tag per sentence, or a header default rule that needs the owner | B18: add [I] or a source to each claim | Per-sentence [I] applied mechanically to every untagged Form, Use and Pitfalls sentence (753) | Satisfies both reviewers without the weaker header-only rule that would need the standard's owner | resolved |
| 9 | Hindi in Pitfalls | No finding | B8: hi absent from 169 Pitfalls fields | Hindi pitfalls added where a Hindi-specific point is known (for example `pointer-words-azt-hogy`, `demonstrative-case-agreement`, `verb-case-government`, `introducing-yourself`); other entries state that no single-language pitfall is known | Adding a Hindi line to every entry without a known Hindi-specific error would be invention, which the ground rules forbid | resolved |
