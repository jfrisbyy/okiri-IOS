# Q4 corrections (for session F8b to apply on `claude/p24-codex-integration`)

Format: `file · id · field · current → corrected · reason`. Paths are as on the Codex branches. Nothing here was applied on `claude/p24-codex-qa`.

## C6 · Spanish B1 (`origin/codex/p24-content-b1`)

- `content/foundation/es-b1.json` · `online-comments-and-replies.1` · `fr`, `ex`, `blank` (and the matching `teaching.examples[0].fr`) · `Ana publica una foto de su primer pan. Le respondo: «¡Qué buena pinta! ¿Cómo lo hiciste?»` / blank `Qué buena pinta` → `Ana publica una foto de su primer pan. Le respondo: «¡Qué rico se ve! ¿Cómo lo hiciste?»` / blank `Qué rico se ve` · *buena pinta* is Peninsular; the pack's model is Latin American and the chunk is the drilled blank.
- `content/foundation/es-b1.json` · `everyday-admin-vocab.3` · `fr`, `ex` · `La señora de la ventanilla me pidió el número. Se lo pasé de mano en mano.` → `La señora de la ventanilla me pidió el número. Se lo di en la mano.` · *de mano en mano* means passed along several people; the English is "I handed it straight to her".
- `content/foundation/es-b1.json` · `regional-lexical-variation.4` · `fr`, `ex` · `En la receta de mi abuelo pone «patata». …` → `En la receta de mi abuelo dice «patata». …` · *pone* = "it says" is Peninsular; item .2 already uses *dice*.
- `content/foundation/es-b1.json` · `confusable-verb-pairs.6` · `fr`, `ex`, `blank`, `en` · `Le escribí a Ana por la mañana. Decidimos quedar en la entrada a las ocho.` / blank `quedar` / en `… We decided to meet at the entrance at eight.` → `Le escribí a Ana por la mañana. Quedamos en vernos en la entrada a las ocho.` / blank `Quedamos en vernos` / en `I wrote to Ana in the morning. We agreed to meet at the entrance at eight.` · *quedar* alone = "arrange to meet" is Peninsular; in Latin America *quedar en la entrada* reads as "stay at the entrance".
- `content/foundation/es-b1.json` · `confusable-verb-pairs` · `teaching.commonMistake` · `Me quedo en casa describes where I stay. Quedo con Ana a las siete arranges a meeting. Check what comes after the verb before translating it.` → `Me quedo en casa describes where I stay. Quedamos en vernos a las siete arranges a meeting. Check what comes after the verb before translating it.` · same reason.
- `content/foundation/es-b1.json` · `idioms.5` · `fr`, `en`, `ex`, `exEn`, `blank` · `Me escriben mucho desde casa. Desde que me mudé, echo de menos las cenas en familia.` / blank `echo de menos` → `Vi el precio de la entrada. Me quedé con la boca abierta.` / en `I saw the ticket price. My jaw dropped.` / blank `con la boca abierta` · *echar de menos* is Peninsular (Latin America: *extraño*); replaced with a pan-Hispanic idiom so the item still teaches one.
- `content/foundation/es-b1.json` · 16 skills · `prerequisites` · flattened A1/A2 ids → the map's B1 prerequisites (`content/foundation/_maps/es.md`, "Implementation list · B1"):

  | id | current | corrected |
  |---|---|---|
  | `subjunctive-wishes-influence` | `irregular-yo-forms, stem-changing-verbs` | `presente-subjuntivo-forms` |
  | `subjunctive-emotion` | `irregular-yo-forms, stem-changing-verbs, gustar-type-verbs` | `subjunctive-wishes-influence, gustar-type-verbs` |
  | `subjunctive-doubt-denial` | `irregular-yo-forms, stem-changing-verbs` | `subjunctive-wishes-influence` |
  | `subjunctive-impersonal` | `irregular-yo-forms, stem-changing-verbs` | `subjunctive-wishes-influence` |
  | `subjunctive-time-clauses` | `irregular-yo-forms, stem-changing-verbs, futuro-simple` | `subjunctive-wishes-influence, futuro-simple` |
  | `para-que-purpose` | `irregular-yo-forms, stem-changing-verbs, por-para-basic` | `subjunctive-wishes-influence, por-para-basic` |
  | `negative-imperative` | `imperative-tu-usted, irregular-yo-forms, stem-changing-verbs, direct-object-pronouns` | `imperative-tu-usted, presente-subjuntivo-forms, direct-object-pronouns` |
  | `past-tenses-in-narrative` | `indefinido-vs-imperfecto, preterito-perfecto, imperfecto, estar-gerund-progressive` | `indefinido-vs-imperfecto, pluscuamperfecto, estar-gerund-progressive` |
  | `accidental-se` | `reflexive-verbs, indirect-object-pronouns` | `se-impersonal-passive, indirect-object-pronouns` |
  | `confusable-verb-pairs` | `saber-vs-conocer, everyday-vocab` | `saber-vs-conocer, motion-verbs-deixis` |
  | `sequencing-a-story` | `indefinido-vs-imperfecto, preterito-perfecto, imperfecto, estar-gerund-progressive` | `past-tenses-in-narrative` |
  | `expressing-opinion` | `irregular-yo-forms, stem-changing-verbs` | `subjunctive-doubt-denial` |
  | `complaints-and-problems` | `futuro-simple, reflexive-verbs, indirect-object-pronouns` | `condicional-simple, accidental-se` |
  | `hopes-plans-ambitions` | `irregular-yo-forms, stem-changing-verbs, ir-a-future` | `subjunctive-wishes-influence, ir-a-future` |
  | `informal-go-between` | `preterito-indefinido-irregular, imperfecto` | `reported-speech-basic` |
  | `formal-register` | `tu-usted-ustedes, futuro-simple` | `tu-usted-ustedes, condicional-simple` |

  Reason: `FoundationContentLoader` copies pack prerequisites into `Concept.prerequisites`, which gates unlocking; the flattened lists unlock the whole subjunctive family without `presente-subjuntivo-forms`. Also relax `ios/tools/validate_language_content.py` (`explicit prerequisites must match the mapped A1/A2 foundations`) to accept B1 ids that resolve to sibling A1/A2 ids.
- Optional, not counted (variety consistency): convert the Peninsular perfects in `para-que-purpose.8`, `relative-lo-que-el-que.8`, `idioms.8`, `regional-consonant-variation.5`, `.6`, `.p3` and `formal-register.4`, `.7` to the simple preterite (*guardé, cambió, dimos, terminó, compré, llegué, leí, pude*); see Q4-REPORT minor notes.
