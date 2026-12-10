# Q4 · Independent quality check of the Codex content (Spanish B1, script primers, graded readers)

Session Q4, branch `claude/p24-codex-qa`. Same method as Q3 (`docs/codex/Q3-REPORT.md`): a seeded random sample (seed `20261209`, `random.sample` over ids in file order) of at least 10 % of each set, every sampled item read in full by this session, a 5 % gate (more than 5 % of sampled items with a real error sends the whole set to a full read), no verdict delegated to subagents. A "real error" is a wrong or unnatural target string, an inaccurate teaching claim, a probe or question with zero or several defensible answers, or a wrong level. Every fix is listed in `docs/codex/Q4-corrections.md` for session F8b to apply; no content file was edited on this branch.

**Status: complete.** All three sets checked. Summary: the Spanish B1 pack failed the gate and stands only after 5 string corrections and the restoration of its B1 prerequisites; both script primers stand with no real error; all 32 readers sampled stand, with every cited edition re-fetched and the named stories located.

## Summary

| Set | Source | Items | Sampled | Real errors | Verdict |
|---|---|---:|---:|---:|---|
| C6 Spanish B1 (`content/foundation/es-b1.json`) | `origin/codex/p24-content-b1` @ d95f371 | 49 skills | 8 → **49 (full read)** | 1 in sample (12.5 %); **5 skills in the full read (10.2 %)** + 1 structural | **fails the gate; stands after the 5 string corrections and the prerequisite restoration** |
| C7 Russian primer (`content/scripts/ru/primer.json`) | `origin/codex/p24-scripts` | 33 letters, 6 units, 72 drills | all 33 | 0 (3 minor) | stands |
| C7 Modern Greek primer (`content/scripts/el/primer.json`) | `origin/codex/p24-scripts` | 24 letters, 4 units, 52 drills | all 24 | 0 (2 minor, 1 coverage gap) | stands |
| C8 French readers (`content/readers/fr/*.json`) | `origin/codex/p24-readers` | 16 (8 A1, 8 A2) | 4 random (25 %) + 1 targeted | 0 (3 minor) | stands |
| C8 Indonesian readers (`content/readers/id/*.json`) | `origin/codex/p24-readers` | 16 (8 A1, 8 A2) | 4 random (25 %) | 0 (2 minor) | stands |

## 1. C6 · Spanish B1 (49 skills, 490 items, 147 probes)

Sample (seed 20261209, 8 of 49 in file order): `accidental-se`, `informal-go-between`, `word-order-and-subject-position`, `technology-internet-vocab`, `regional-consonant-variation`, `se-impersonal-passive`, `complaints-and-problems`, `online-comments-and-replies`. One real error in the sample (`online-comments-and-replies.1`, below) is 12.5 % of sampled skills, over the gate, so all 49 skills were read: every teaching rule, common mistake, contrast note, the 490 item strings with their blanks and alternates, and all 147 probes with their distractors.

| Read | Real errors | Minor notes | Verdict |
|---:|---:|---:|---|
| 49 skills | 5 (one each in 5 skills) + 1 structural | 11 | fails as published; stands after the corrections below |

What is right: the grammar of the whole pack is correct. Subjunctive forms and triggers, conditional stems, pluperfect, double-object *se*, passive and impersonal *se* agreement (`se atiende a los pacientes` singular with personal *a*), accidental *se* agreement, *por/para*, *ser/estar* meaning shifts, *lo que / el que*, neuter *lo*, tense back-shift in reported speech, future of probability, stressed possessives (`tú y ella estudiaron juntas` with Latin American *ustedes* agreement), the leísmo note (RAE-tolerated masculine singular person, Spain) and the voseo forms (`tenés, sentate, vení, decime, hablá`) are all accurate. Every probe read has exactly one defensible answer; the English stems name the needed form clearly. Level fit is B1 throughout (PCIC B1 inventory, with the pack's own `*(judgement)*` placements of `accidental-se` and `stressed-possessives` reasonable). `leismo-recognition`, `voseo-recognition`, `intonation-patterns` and `regional-consonant-variation` correctly carry `testable: false` items and `mode: "recognition"` probes, so no learner is drilled to produce *le vi* or *tenés*.

### Real errors (each listed in Q4-corrections)

- **`online-comments-and-replies.1` (target string, variety).** `¡Qué buena pinta!` as the taught chunk for a food photo is Peninsular; the pack's declared model is Latin American (its own rules teach *computadora, celular, departamento, plomero*). Latin American speakers say *¡Qué rico se ve!* / *¡Se ve delicioso!*. Judgement call: *pinta* is understood in the Río de la Plata, but the chunk is the blank and is what the learner is drilled to produce.
- **`everyday-admin-vocab.3` (target string, wrong idiom).** `Se lo pasé de mano en mano` means the number was passed along a chain of several people; the English says "I handed it straight to her". *Se lo di en la mano* (or *Se lo entregué*) is the sentence meant.
- **`regional-lexical-variation.4` (target string, variety).** `En la receta de mi abuelo pone «patata»` uses Peninsular *pone* = "it says"; Latin America says *dice*. The sibling item `.2` already uses *dice «palta»*. Ironic in a skill about regional variation.
- **`confusable-verb-pairs.6` and `teaching.commonMistake` (target string + teaching claim, variety).** *Quedar* = "arrange to meet" (`Decidimos quedar en la entrada a las ocho`; `Quedo con Ana a las siete arranges a meeting`) is Peninsular. The Latin American pattern is *quedar en + infinitive* (*Quedamos en vernos en la entrada*) or *quedar de* (Mexico). Taught as is, a Mexican or Colombian listener reads `quedar en la entrada` as "stay at the entrance", which defeats the confusable-pair lesson.
- **`idioms.5` (target string, variety).** `echo de menos` is Peninsular; Latin America says *extraño*. The whole point of the item is the idiom, so the fix replaces the item with a pan-Hispanic idiom (`Me quedé con la boca abierta`) rather than de-idiomatising it.

### Structural finding (one correction, 16 skills)

**Pack prerequisites are flattened to A1/A2 ids and no longer encode the B1 order.** 16 of 49 skills list prerequisites that differ from `content/foundation/_maps/es.md`. Codex's validator enforces this on purpose (`explicit prerequisites must match the mapped A1/A2 foundations`), but the iOS loader (`FoundationContentLoader.swift:324`) copies the pack's `prerequisites` into `Concept.prerequisites`, which `AppStore.arePrerequisitesMet` uses to unlock skills. As published, `subjunctive-emotion`, `subjunctive-doubt-denial`, `subjunctive-impersonal`, `subjunctive-time-clauses`, `para-que-purpose`, `hopes-plans-ambitions` and `expressing-opinion` all unlock as soon as `irregular-yo-forms` and `stem-changing-verbs` are known, without `presente-subjuntivo-forms`; `informal-go-between` requires the preterite and imperfect instead of `reported-speech-basic`; `complaints-and-problems` requires `futuro-simple` instead of `condicional-simple`. F8b should restore the map's prerequisites (table in Q4-corrections) and relax the validator rule to "every prerequisite resolves, through B1 ids, to A1/A2 ids present in the sibling pack".

### Minor notes (not counted, F8b may leave as is)

- **Peninsular perfect for a finished past event** in `para-que-purpose.8` (*He guardado el recibo*), `relative-lo-que-el-que.8` (*Ha cambiado nuestro horario*), `idioms.8` (*Ya hemos dado muchas vueltas*), `regional-consonant-variation.5/.6/.p3` (*Luis ha terminado*, *He comprado el pan*, *ya he llegado*) and `formal-register.4/.7` (*He leído*, *No he podido acudir*). Latin American narration prefers the simple preterite here. Correct Spanish, so not counted; the pack's own map (line 44) says the Peninsular perfect is recognition-only, so a pass that converts these to *guardé / cambió / dimos / terminó / compré / llegué* would be consistent.
- `online-comments-and-replies.8` and `formal-register.9` *me/le viene bien* is Rioplatense and Peninsular; *me queda bien / le conviene* is wider.
- `summarising-a-short-text.10` *Hay plazas en el segundo* and `formal-register.p1` *pedir una plaza*: *plaza* for a course place is Peninsular (*cupo/lugar*); both sit in the stem, not in the taught string.
- `spoken-fillers.10` *Vale* is Peninsular but explicitly attributed to a cousin from Madrid; acceptable as labelled.
- `complaints-and-problems.1` *¿Podría cambiarlo por otro completo?* reads better as *por uno completo*.
- `intonation-patterns.9` *Luis anunció: «Cierra la tienda»* is also readable as an imperative; *«La tienda cierra»* would remove the ambiguity.
- `diminutives-ito.5` *Pronto necesitará una mayor* → *una más grande* is the everyday form.
- `word-order-and-subject-position.p2` distractors (*gustó las juegos*, *gustaron el juegos*) are ungrammatical fillers rather than plausible errors; still one answer.
- `online-comments-and-replies.6` *ya la escribí* → *ya la anoté* for a date.
- Structural: the `note` field on 7 to 10 items of most skills is a verbatim copy of `teaching.rule`; harmless, but the app shows it under each item, so a shorter item-specific note would read better.
- `regional-lexical-variation` has mixed `testable` values and no probe `mode`; the map does not flag it recognition-only, so this is consistent with the Q3 contract.

## 2. C7 · Russian and Modern Greek script primers (every symbol read)

Method: both `primer.json` files read symbol by symbol (forms, name, ISO 9 / ELOT 743 romanisation, learner reading, IPA, hint, every example word with its gloss and reading), every drill and every unit reading. A script check confirmed that each drill targets a symbol taught in that unit or earlier, that every reading token names an already-taught symbol with one of its declared forms, and that the NFC concatenation of token forms equals the reading text. Codex's own `validate_primer.py` passes both files with no holds (ru 33 symbols / 72 drills, el 24 symbols / 52 drills).

| Primer | Symbols read | Drills on untaught symbols | Reading tokens untaught | Real errors | Verdict |
|---|---:|---:|---:|---:|---|
| ru | 33 of 33 | 0 of 72 | 0 (мама, мир, дом, мой, школа, эти люди) | 0 | stands |
| el | 24 of 24 | 0 of 52 | 0 (ένα, νερό, γάλα, φωνή) | 0 | stands |

**Russian.** All 33 letters are present with correct print forms and names (эм, тэ, ка, эн, эс, пэ, эр, эль, дэ, вэ, бэ, и краткое, гэ, зэ, жэ, ша, че, ха, эф, цэ, ща, мягкий знак, твёрдый знак). The ISO 9:1995 System A column is exact for every letter (я â, ю û, ё ë, ж ž, ш š, ч č, щ ŝ, ц c, х h, э è, ь ʹ, ъ ʺ). The BGN/PCGN-style learner readings (ye, ya, yu, yo, zh, sh, ch, shch, ts, kh, y for ы and й) match the declared aid and the example readings (ещё yeshchyo, объяснить obʺyasnitʹ, трёх tryokh). IPA is right, including ы /ɨ/, ж /ʐ/, ш /ʂ/, ч /tɕ/, щ /ɕː/, э /ɛ/ and the two signs as /∅/. The hints are accurate: unstressed о sounds a-like, чу/щу keep the consonant soft, й cannot carry stress, ъ separates a prefix from е/ё/ю/я, final в/г/з devoice (named in `learner_note` for юг and глаз). Teaching order (а м о т к н → и с п р у л → д в б ы → е я й г з → ж ш ч х ю → ё ф ц щ э ь ъ) is sound; the readings use only taught letters. Every example word is a real, correctly spelled Russian word with a correct gloss (как, она, мы, мой, он, это, ты, эти, так, кто, нет, они, дни, мир, всё, сам, пора, парк, рот, рука, уже, улица, лес, зал, дом, два, вы, вот, брат, банк, сын, язык, ещё, век, я, моя, чай, чей, юг, шаг, глаз, знак, жить, жена, школа, шесть, час, ключ, ход, трёх, люди, моё, съёмки, факт, фото, отец, лицо, ища, вещь, этот, этого, день, мать, объект, объяснить).

Minor notes (not counted; the README explicitly allows later letters to appear in examples as preview):
- `ru-0441` (с, unit 2) example *всё* has two of three letters untaught at that point (в unit 3, ё unit 6); *сам* is the other example, and *сон*, *нос* or *сок* would stay inside the unit's inventory.
- Unit 4 leans on unit-5/6 letters for three of five symbols: *ещё* (щ, ё) for е, *чай* and *чей* (ч) for й, *юг* (ю) for г. *мой/май* for й and *год/нога* for г use only taught letters.
- `ru-0449` (щ) example *ища* ("while searching") is a rare gerund; real and correctly spelled, but *площадь*, *женщина* or *помощь* would serve a beginner better.

**Modern Greek.** All 24 letters are present with correct names (άλφα … ωμέγα, with λάμδα and γιώτα in their modern spellings), the three sigma forms (σ, Σ, ς), accented forms on every vowel and the dialytika forms on ι and υ. The ELOT 743 column is exact (β v, γ g, δ d, θ th, ξ x, χ ch, ψ ps, η i, ω o, υ y) and the example readings follow it with pedagogical stress (γιατί giatí, κυρία kyría, βράδυ vrády, όχι óchi). IPA is right (κ /k ~ c/, γ /ɣ ~ ʝ/, χ /x ~ ç/, σ /s ~ z/, δ /ð/, θ /θ/, ρ /ɾ/), the hints are accurate (no y-glide on ε, voicing of σ before voiced consonants, palatalisation before front vowels, ο and ω identical in sound) and the "named inverse" sound-to-symbol drills for ι/η/υ and ο/ω correctly avoid asking the learner to recover historical spelling from a bare /i/ or /o/. Every example word is real and correctly spelled with a correct gloss (θα, αν, με, μα, δεν, ένα, το, από, τι, ήταν, εγώ, έχω, και, καλή, για, όχι, φως, πίσω, ώρα, ξέρω, λέω, θέλω, πολύ, ποτέ, βάζω, βήμα, γιατί, λόγος, εδώ, δύο, θέση, θεός, ζω, ζωή, έξω, ξανά, φωνή, φίλος, χέρι, χαρά, ψηλά, ψωμί, κόρη, πόλη, βλέπω, χωρίς, κυρία, βράδυ); *φως* usefully shows final ς.

Minor notes and one gap (not counted):
- Unit 1 (six letters) previews many later letters in its examples: *θα*, *δεν*, *ήταν*, *εγώ*, *έχω*. Hard to avoid with six letters; *τα*, *να*, *ναι*, *ότι* would keep more inside the inventory.
- `el-03b3` (γ) example *λόγος* is glossed "reason"; "word, speech" is the more frequent sense, and "reason" is right only in some contexts. Acceptable.
- **Coverage gap, not an error in the data:** the Greek primer teaches single letters only. The digraphs ου /u/, αι /e/, ει and οι /i/, αυ/ευ (av/af, ev/ef) and μπ, ντ, γκ, τσ, τζ are needed to decode almost any Greek sentence (*και* is in the primer with reading *kai* and IPA explained only in SOURCE.md). The README leaves digraphs optional, so this is a scope note for the content plan rather than a correction: a fifth unit on vowel digraphs and the nasal-stop clusters would complete the decoder.

## 3. C8 · French and Indonesian A1/A2 graded readers

Method: `random.sample` (seed 20261209) of 4 of the 16 files per language, in sorted file order, which is 25 % of each set; every sampled reader read in full (title, source block, every paragraph, glossary, all four questions with their distractors, discussion prompt). Level fit was measured for all 32 files by script (word count with the Foundation tokenizer convention, sentence count, mean and longest sentence, glossary size), and Codex's `validate_reader.py` passes all 32. Rights: the cited edition of every sampled reader was re-fetched today and the named story located in it; the two other editions used by the set (La Fontaine 1668 via Gutenberg 17941, Hambruch 1922 via archive.org) were re-fetched as well, so every edition behind the 32 readers was checked.

| Language | Sampled (seed 20261209) | Extra read | Real errors | Minor | Verdict |
|---|---|---|---:|---:|---|
| fr | `A2-la-course-du-renard`, `A2-les-projets-du-lait`, `A2-trois-avis-au-moulin`, `A2-le-tresor-de-la-vigne` | `A1-perle` (longest A1 sentence, 22 words) | 0 | 3 | stands |
| id | `A2-musik-di-tepi-air`, `A1-suara-dari-pohon`, `A2-dua-meja-makan`, `A2-tanda-di-leher` | – | 0 | 2 | stands |

**Language.** The French is idiomatic and correctly spelled throughout the five readers read: natural narrative present with the futur simple and passé composé where A2 expects them, correct agreement and clitic placement (*elle lui propose de faire la course*, *il faut plus de paniers que d'habitude*, *sans avoir trouvé le moindre morceau d'or*). The Indonesian is standard written *bahasa Indonesia*, natural and well paced for learners (*Membayangkan makan malam saja sudah membuatnya lupa betapa lelah kakinya*; *Tangan yang tadi sibuk memainkan seruling sekarang sibuk menahan jaring*), with correct affixation and particle use. Glossary terms all occur in the stories (the validator's case-sensitive check is the only reason five files show "term absent": *Kancil/kancil*, *Singa/singa*, *Au signal*).

**Level fit (all 32 files).** French A1: 130–145 words, 17–23 sentences, mean 5.7–8.0 words per sentence, longest 11–22 (the 22 is a quoted line in `perle`). French A2: 209–233 words, mean 8.1–11.2, longest 17–21. Indonesian A1: 121–139 words, mean 5.8–8.2, longest 10–15. Indonesian A2: 201–216 words, mean 7.8–10.2, longest 15–25 (the 25 is quoted dialogue in `tanda-di-leher`). All inside the README bands (A1 120–200, A2 200–350); every file has 4 questions with 4 distinct options and 3–6 glossary entries.

**Questions.** All 36 questions read (9 readers × 4) have exactly one option supported by the text; the distractors are plausible, in the target language and never half-true. Examples of good design: `les-projets-du-lait` Q4 (*Laquelle de ces phrases est vraie quand le pot tombe ?*) tests the moral rather than a detail; `musik-di-tepi-air` Q4 forces the reader to reinterpret the fish's "dance".

**Rights (re-fetched 2026-12-09).**
- Gutenberg 18732, *Æsop's Fables: A New Revised Version* (New York, Frank F. Lovell & Co., copyright 1884 R. Worthington): header and title leaf confirm publisher and year; catalogue says "Public domain in the USA"; all eight A2 stories located by title (*The Hare and the Tortoise* l. 3152, *The Milkmaid and her Pot of Milk* l. 741, *The Miller, his Son and their Ass* l. 3603, *The Farmer and His Sons* l. 4545, and the other four).
- Gutenberg 17941, La Fontaine *Fables*, Tome I: all eight A1 anchors (`Le_coq_et_la_perle`, `Le_Loup_et_le_Chien`, …) exist on the page; "Public domain in the USA"; author died 1695.
- Gutenberg 74326, *Aisopoksen satuja* (Hämeenlinna, Karisto, 1927), translator Werner Anttila 1869–1954 per the catalogue: all ten cited fable titles located (*Koira ja susi* l. 510, *Pillinpuhaltaja ja kalat* l. 680, *Maalaishiiri ja kaupunkilaishiiri* l. 251, *Kettu ja korppi* l. 305, …); "Public domain in the USA". The readers use the Aesopic plot only, as the rights field says.
- archive.org `batakschevertel00tuukgoog`, Pleyte *Bataksche vertellingen* (1894; Pleyte 1863–1917; `NOT_IN_COPYRIGHT`): *Nieuwe maan / Hala na godang* and the *Djonaha* tale located in the OCR text.
- archive.org `malaiischemarchen`, Hambruch *Malaiische Märchen aus Madagaskar und Insulinde* (Jena, Diederichs, 1922; Hambruch 1882–1933): edition metadata confirmed; the Fraktur OCR is garbled, but *Der Zwerg[hirsch]* recurs at the cited mouse-deer pages (OCR lines 3046–4428), consistent with the three cited episodes. Pre-1930 publication and an author dead since 1933 make the rights reasoning sound.

### Minor notes (not counted)

- `fr:A2:la-course-du-renard` P2: *Le renard choisit le chemin* introduces the fox with a definite article although only the title has mentioned it; one sentence in P1 (*Un renard qui passe accepte d'organiser la course*) would fix the reference.
- `fr:A2:trois-avis-au-moulin` P4 uses two plus-que-parfait forms (*avaient essayé*, *ne s'étaient demandé*) in an A2 text; comprehensible from context, and the moral reads well, but a present-tense closing (*Ils ont voulu faire plaisir à chaque personne rencontrée et n'ont jamais pensé à leur propre voyage*) would keep the tense inventory at A2.
- `fr:A2:la-course-du-renard` title *La course que le renard organise* is grammatical but heavy for a title; *La course du renard* is the usual shape.
- `id:A1:suara-dari-pohon` P1 *Rubah tidak bisa mengambilnya dari tanah* reads as "take it from the ground"; *dari bawah* ("from below") is what is meant.
- `id:A1:suara-dari-pohon` capitalises *Rubah* as a name but writes *Burung gagak / Burung itu / suara Burung* inconsistently (the questions use *Gagak*). Harmless.
- Rights wording: the Indonesian `rights` text refers to "the C3 catalogue" and "flags Spain and Mexico"; the published readers should cite the Gutenberg catalogue (which gives Anttila 1869–1954) rather than an internal catalogue name.

## Appendix A · samples and seeds

- Spanish B1 (seed 20261209, `random.sample(ids, 8)` over the 49 ids in file order): see section 1; then all 49 read.
- Script primers: no sample; all 33 + 24 symbols read.
- Readers (seed 20261209, `random.sample(sorted_files, 4)` per language): fr `A2-la-course-du-renard A2-les-projets-du-lait A2-trois-avis-au-moulin A2-le-tresor-de-la-vigne`; id `A2-musik-di-tepi-air A1-suara-dari-pohon A2-dua-meja-makan A2-tanda-di-leher`; plus fr `A1-perle` read as a targeted extra (outside the gate count).
