# Spanish contextual vocabulary evidence

[V-doc] Compared the nine-language candidate ec3930a with the current Spanish pack under the same C1 Spanish inputs. The raw review examined every target-string surface in the worked, practiced and probed examples, deduplicated per skill. On this pack every mixed/above/unmatched surface also occurs in an item or probe example: 941 pairs. The table below records the first sentence-level classification [I] for each of those pairs. The TSV lists every occurrence's authored item or probe ID and the reviewer's reason. Words are taken from this pack; no third-party ranked vocabulary list is included.

[V-computed] Spanish file SHA-256 a8bb214b353d1dc48c64ba1ce2813ac261d0d33f9c57d8edebb566ddbf02974f. Run `python3 -B content/foundation/tools/audit_frequency.py content/foundation/es.json <C1 Spanish tables> --cases <private-cases.tsv> --include-mixed`. Match by skill and normalized authored surface with [the authored-example review register](../../content/foundation/reviews/es-context-review.tsv). The raw screen gives 3,852 pairs: 2,911 have only in-band readings, 429 have mixed readings, 338 have only above-limit readings and 174 are unmatched. Machine outcomes and human dispositions have different denominators.

| Disposition | Pairs | Criterion |
|---|---:|---|
| T | 288 | The entered word or form is specifically taught in this skill, with a stated grammatical, lexical, sound, or practical task. |
| N | 79 | The sentence identifies a particular person or place, and the form and referent were checked in that context. |
| B | 481 | The context supports an intended lemma and POS with an in-band private C1 reading. This includes explicit inflection and attached-pronoun analyses. The contextual assignment is an editorial judgment. |
| A | 75 | Supporting vocabulary has an above-limit reading in the sentence. Rewrite the ID given in the register, or separately justify why the exact map/notes require it. |
| U | 18 | The relevant contextual reading lacks evidence in the current table. Seek a named source for the POS/lemma, or replace the supporting word. |

Thirty-five practice/probe records, plus corresponding worked examples, were simplified. A1 learners can now practise hay with people and time, adjective agreement with houses, and colors with ordinary houses and doors. The A2 knowing-how probe tests reading instead of requiring guitar vocabulary. Independent A and B both noticed a stale adjective-agreement note after the noun was changed; it now refers to casas. A also identified an unaligned bathroom-light cloze and a less idiomatic English gloss for tubo. Both were corrected and reread. Compared with the preceding candidate, the raw above-limit count fell from 368 to 338 and unmatched from 178 to 174. [Accuracy reread](C2-es-review-A-309e258.md) · [Pedagogy reread](C2-es-review-B-309e258.md)

## Exact remaining sample locations

The table lists every remaining A/U pair by skill. Entry numbers in parentheses are item or probe suffixes from that row's skill ID. The TSV retains full IDs and reasons. Any rewrite must retain the target contrast, blank, accepted forms, English and matching worked examples. For instance the `tener-expressions` example with *nosotras* can use a transparent named speaker or use a reliable form-to-lemma source. The *vaso* in `definite-articles.1` can instead introduce a familiar masculine noun that still takes *el*. In `por-para-basic`, the lesson needs the noun meaning “order” but the recorded readings describe a verbal or adjectival form; verifying the intended noun or changing the sentence are distinct options.

| Skill | Rewrite above-limit context (A) | Recover precise evidence or rewrite (U) |
|---|---|---|
| noun-gender | — | fría (10, p3) |
| plural-formation | visitamos (6), seguidos (p3) | — |
| definite-articles | vaso (1), manzanas (3), leche (6), pan (7) | — |
| indefinite-articles | silla (2), enfermera (10), hojas (p3) | — |
| subject-pronouns | doctora (3) | — |
| present-ar-er-ir | — | español (1, 4, 10) |
| ser-vs-estar | estudiantes (5), contentos (10) | — |
| tener-expressions | — | nosotras (p2) |
| ir-a-future | llover (5) | tarde (4) |
| estar-gerund-progressive | — | español (3) |
| gustar-type-verbs | — | té (1) |
| adjective-agreement | — | cuartos (4), falda (7) |
| demonstratives | parque (9) | — |
| basic-prepositions | leche (10) | — |
| contractions-al-del | parque (5), cine (10) | — |
| everyday-vocab | cerrada (8) | — |
| family-vocab | médica (1) | — |
| food-drink-vocab | — | asada (3) |
| home-vocab | derecha (4), encendida (6) | — |
| colors-vocab | camisa (3), pantalones (5) | — |
| body-vocab | lavo (3, 9, p2) | — |
| weather-vocab | playa (6) | afuera (1) |
| places-town-vocab | pan (1), medicina (2), autobús (p3) | — |
| directions-vocab | parque (7), parada (9) | bici (8) |
| days-months-seasons | curso (5), descanso (7), hojas (9), treinta (10) | — |
| common-adjectives | camisa (8) | — |
| common-verbs | platos (10) | — |
| five-vowels | repite (10) | — |
| letter-sound-correspondences | arroz (6) | — |
| tapped-and-trilled-r | madura (4) | — |
| b-v-merger | vacío (1) | — |
| yeismo-variety | vacía (3) | — |
| stress-and-written-accent | caro (6), pan (10) | — |
| alphabet-and-spelling-aloud | apellido (4) | — |
| likes-and-dislikes | ruido (4), nadar (5), deportes (p3) | té (p1) |
| everyday-transactions | vaso (1), naranjas (3), queso (8) | — |
| simple-online-posts | marzo (p3) | — |
| relaying-simple-information | museo (1), concierto (7), menú (8), aviso (10) | — |
| preterito-indefinido-regular | martes (p2) | — |
| preterito-perfecto | — | nosotras (3) |
| indefinido-vs-imperfecto | llover (8) | — |
| indirect-object-pronouns | lápiz (9) | — |
| muy-vs-mucho | — | cuartos (8) |
| duration-hace-desde | enero (7) | — |
| por-para-basic | — | pedido (p2) |
| relative-que-donde | plaza (p2) | — |
| preposition-plus-infinitive | lavo (p1) | — |
| quantifiers | — | poca (8) |
| pero-vs-sino | martes (10), llueve (p2) | té (2) |
| exclamatives | llueve (7) | — |
| si-clauses-real | llueve (2, 7) | — |
| shopping-money-vocab | arroz (6) | — |
| health-vocab | frecuencia (8) | — |
| describing-people | gris (3) | — |
| feelings-vocab | primas (4) | — |
| saber-vs-conocer | nadar (3) | — |
| linking-and-synalepha | cocinar (8), olas (9) | otros (2, p3) |
| everyday-connectors | llueve (4) | — |
| invitations-and-arrangements | plaza (6), martes (p3) | — |
