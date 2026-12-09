# Q4 · Independent quality check of the Codex content (Spanish B1, script primers, graded readers)

Session Q4, branch `claude/p24-codex-qa`. Same method as Q3 (`docs/codex/Q3-REPORT.md`): a seeded random sample (seed `20261209`, `random.sample` over ids in file order) of at least 10 % of each set, every sampled item read in full by this session, a 5 % gate (more than 5 % of sampled items with a real error sends the whole set to a full read), no verdict delegated to subagents. A "real error" is a wrong or unnatural target string, an inaccurate teaching claim, a probe or question with zero or several defensible answers, or a wrong level. Every fix is listed in `docs/codex/Q4-corrections.md` for session F8b to apply; no content file was edited on this branch.

**Status: in progress.** Set 1 (Spanish B1) complete; sets 2 (ru/el primers) and 3 (fr/id readers) follow.

## Summary

| Set | Source | Items | Sampled | Real errors | Verdict |
|---|---|---:|---:|---:|---|
| C6 Spanish B1 (`content/foundation/es-b1.json`) | `origin/codex/p24-content-b1` @ d95f371 | 49 skills | 8 → **49 (full read)** | 1 in sample (12.5 %); **5 skills in the full read (10.2 %)** + 1 structural | **fails the gate; stands after the 5 string corrections and the prerequisite restoration** |
| C7 Russian primer (`content/scripts/ru/primer.json`) | `origin/codex/p24-scripts` | – | all | – | pending |
| C7 Modern Greek primer (`content/scripts/el/primer.json`) | `origin/codex/p24-scripts` | – | all | – | pending |
| C8 French readers (`content/readers/fr/*.json`) | `origin/codex/p24-readers` | 16 | – | – | pending |
| C8 Indonesian readers (`content/readers/id/*.json`) | `origin/codex/p24-readers` | 16 | – | – | pending |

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
