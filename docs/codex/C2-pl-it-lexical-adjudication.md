# Polish and Italian vocabulary evidence against expanded morphology

[V-doc] Content candidate b39fe3d02ac40bfe2df351f7b99eddf627c765b6. I independently tokenised the target-language example on each of the candidate's practice and probe rows, case-folded and deduplicated each spelling within each skill. This counts 4,301 Italian and 3,739 Polish skill/spelling pairs. An explicit target or a required can-do item can be pedagogically appropriate above the numerical band. English instructions, intentionally incorrect distractors, and lemmas absent from both dictionaries cannot be certified by this comparison. [Content candidate](https://github.com/jfrisbyy/okiri-IOS/tree/b39fe3d02ac40bfe2df351f7b99eddf627c765b6/content/foundation)

[V] For each eligible spelling, joined preserved lemma and form tables. “Within” requires *all* known candidate lemmas within the level cutoff; “above” requires *all* candidates above it. “Mixed” needs contextual disambiguation. Thresholds were 1,000 for A1 and 2,000 for A2. The counts concern all positive examples and include concept targets, names and marked contrasts. They are not a count of pedagogy failures. Contractions separated at apostrophes can produce unranked fragments.

| language and level | All readings within | All readings above | Mixed | Unmapped |
|---|---:|---:|---:|---:|
| Italian A1 | 1,614 | 409 | 27 | 39 |
| Italian A2 | 1,955 | 182 | 41 | 34 |
| Polish A1 | 1,174 | 431 | 299 | 38 |
| Polish A2 | 1,265 | 188 | 246 | 98 |

| Previously unmapped on the small UD bridge | Now within | Now above | Now mixed | Still unmapped |
|---|---:|---:|---:|---:|
| Italian | 598 | 292 | 8 | 43 |
| Polish | 992 | 481 | 68 | 136 |

[V] These 1,590 former misses are now within band on the measured editions. Filtering just the missing tokens would hide changes in the ranks of previously mapped entries. In Italian 191 formerly within are above and 16 formerly above are now within. In Polish 78 formerly within are above and 15 formerly above are within. These are subtitle-corpus estimates. Neither a corpus rank nor an ambiguous written form alone proves the learner knew a word.

[V] Italian uses the official pinned Morph-it! paradigm archive, FrequencyWords and observed TWITTIRO readings for ambiguous forms. A prior-only prototype classified the noun libro as the verb librare. The measured version corroborates libro and telefono with attested contextual readings. The final edition contains 28,380 lemmas. Polish uses 964,084 selected interpretations from 3,889 official NKJP documents to disambiguate FrequencyWords forms; its edition has 37,569 ranked lemmas. Neither comparison requires installing a third-party Python package or committing any source corpus.

[I] The following original revisions preserve the grammatical target while removing incidental vocabulary. Apply each change to repeated contexts and the changed English gloss or distractors where applicable.

| Target and original item | Evidence and proposed replacement |
|---|---|
| it, adjective-agreement-position.4 | prati 3,809 and verdi 1,148. “Le case sono bianche” uses casa 95, bianco 707, retaining plural predicate-adjective agreement. |
| it, simple-prepositions.p1 | quaderno 5,867. “Questo libro è di Lea” uses libro 453 and keeps the possession question. |
| it, piacere-construction.2 | fragole 4,618. “Ti piacciono i film?” uses film 441 and keeps the plural agreement. |
| it, stare-gerund-progressive.7 | tram 6,716. “State aspettando il treno?” uses treno 1,014 in this A2 exercise. |
| it, stare-per-and-appena.3 | minestra 5,902. “Ho appena finito il libro” uses libro 453. |
| it, partitive-and-quantities.2 | pere 6,849 and mature 10,399. “Prendiamo delle cose buone” uses cosa 16 and buono 190 and keeps the feminine plural partitive. |
| it, irregular-noun-gender-and-plural.3 | sode 10,725. “Vorrei due uova, per favore” preserves uova, the required morphological example. |
| pl, personal-pronouns-and-drop.2 | odpoczywam 4,033. “Ty pracujesz, a ja czytam” uses czytać 691 and retains the overt pronoun contrast. |
| pl, byc-present.9 | sera 1,949. “W domu nie ma wody” uses woda 339, retaining nie ma and the genitive. |
| pl, demonstratives-ten-ta-to.9 | zegar 2,689. “Czy ten telefon działa?” keeps ten with a masculine noun and uses telefon 285. |
| pl, plural-cases-basic.1 | tanio 5,193. “W tych sklepach kupujemy wodę” retains the plural locative with sklep 624, kupić/kupować as appropriate, and woda 339. |
| pl, subordinators-basic.7 | ryż 3,628. “Idę do sklepu, żeby kupić jedzenie” uses jedzenie 666, with żeby and the infinitive intact. |
| pl, imperative-full-and-niech.1 | zeszyt 8,293. “Otwórz książkę” uses książka 468 and keeps the required command. |

These counts deliberately retain uncovered and mixed items. Review each one in context and respect the curriculum's vocabulary exceptions. In particular, avoid discarding a script example, a proper personal name or an explicit target on a frequency rank alone.
