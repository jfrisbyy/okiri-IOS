# Malay (ms): grammar and usage notes

```gate
language: ms
concepts: 219
written_by: session 8 author agent and resolver (9 Dec 2026); migrated to docs/languages/STANDARD.md §2.2 by the session 8 migration agent, 2026-12-09
```

**Status:** author draft, session 8 (languages B), 9 December 2026, revised by the resolver
after two independent AI reviews (`docs/curriculum/reviews/ms.md`), then **migrated to the
shared standard** (`docs/languages/STANDARD.md` §2.2) on 9 December 2026. AI only: no
native-speaker review exists for this work and none is assumed or promised.

**What the migration changed (9 Dec 2026).** One `### id` entry per concept of the map
(`docs/curriculum/ms.md`, 219 concepts), in map order under `## A1` … `## C2`, with the five
STANDARD fields. The interim fields were carried over without loss of substance:
- grammar: Form, *Meaning and use* → **Use**, *Typical errors* → **Pitfalls**, *Teach and test* →
  **Teach and prove**;
- vocabulary: *Scope* and *Size* → **Form**; **Use** is the map's scope and the can-dos it serves;
  *Each entry carries* (the classifier, *e*, spoken–written and Indonesian data each word needs)
  → **Pitfalls**; *Teach and test* → **Teach and prove**;
- pronunciation: *Contrast* → **Form**; **Use** is the map's scope; *Typical errors* →
  **Pitfalls** (written in the migration, from map §5 and the old hard-contrast list, where the
  block had none); *Teach*, *Minimal-pair family*, *Scoring* and *Card* → **Teach and prove**;
  the full notes are in `docs/curriculum/phonology/ms.md`;
- phrasing and register: *Frame* → **Form**, *Situation* → **Use**, *Register boundary* →
  **Pitfalls** (with a learner error added in the migration where the boundary was "none" or
  gave no error), *Mastery* → **Teach and prove**;
- **Sources** is new: it is the Source column of the map row for the concept, with evidence tags
  (the map's "CEFR" became the can-do layer [V-doc]).
The old §1 completeness table is now in the map (`## Completeness checklist`, with the coverage
block of STANDARD §3.4); the old §3 pronunciation notes are `docs/curriculum/phonology/ms.md`;
the old §4 frequency plan is `docs/curriculum/frequency/ms.md`. One concept was added in the
migration (`confusable-verb-pairs`, A2); its entry is new and was not reviewed.

**Variety taught** (from the map): Standard Malaysian Malay (*Bahasa Melayu*), educated Kuala
Lumpur and national-broadcast usage, Johor-Riau based pronunciation with a weak final *-a*, the
1972 common Roman spelling as codified by Dewan Bahasa dan Pustaka (DBP). Spoken forms (*tak*,
*nak*, *dah*, *kat*, *je*) are produced from A1 and written forms are read from A1; both are
accepted in every answer. Singapore and Brunei standard forms are accepted; regional Malay,
royal language, classical Malay and Jawi are recognition only.

**What was verified (9 December 2026):** the map validates [V computed: `python3
docs/curriculum/validate.py docs/curriculum/ms.md`, 219 concepts, OK]; the frequency source's
licence (see `frequency/ms.md`). Every Malay form, rule and placement below is [I] unless tagged
otherwise. Abbreviations in Sources: TD *Tatabahasa Dewan*, MM Mintz, AHO Asmah Haji Omar, DBP
Dewan Bahasa dan Pustaka, MAL MALINDO Morph, LL `launch-languages.md` (map header and §7).

**Rule kept throughout:** no Malay sentences. Affixes, particles, function words and single
citation forms appear as labels only (STANDARD ground rules; `can-do.md` §3).

**Default mastery rule** *(judgement)*, applying to every block unless the block states
otherwise: ≥80% correct over ≥10 scored items spread across ≥2 sessions on different days, with
at least one production item for productive concepts. Where a block names an AI-judge rubric,
the judge is an AI model (no native rater), scores each named dimension 0–4, and a pass is ≥3 on
each named dimension in two tasks on different days.

**Feed path and lesson path** *(judgement)*:
- **Feed evidence** (word taps that resolve correctly, in-clip comprehension items, tap-to-expand
  on a form the concept owns) counts toward **recognition credit** for any concept.
- **Recognition-only concepts** (list below) can be mastered from feed evidence alone.
- **Productive concepts** (all others) need at least one lesson-path production item (typed or
  spoken answer, role-play turn, transformation) on top of recognition credit; feed evidence
  alone never completes them.
- The clip-side item for each concept is the concept's own forms or frame as listed in its
  block: a tap on a listed form, or a comprehension item whose answer turns on it. Blocks name a
  feed item explicitly only where it differs from this.

**Recognition-only ids.**

Map descriptions end "recognition only" (the `ln.md` §12 convention), so the app sets
`productive = false` and `MasteryRule` takes recognition and comprehension evidence only:
- grammar (need the FE-21 owner's exemption from the "one productive use" rule):
  `pronoun-clitics-ku-mu`, `classical-sentence-markers`, `classical-malay-reading`;
- pronunciation (not counted for level-up, D8): `connected-speech-reductions`,
  `dialect-phonology-recognition`, `regional-accents`;
- register: `strong-language-awareness`, `royal-language`, `jawi-script-recognition`.
Deliberately productive (explicit criterion in the block instead): `verbs-as-whole-words`
(either form produced), `honorifics-in-the-news` (*beliau* produced in a formal report).

---

## A1

### `no-verb-inflection`
- **Form:** one verb form for all persons, numbers and times; no endings at all [I].
- **Use:** who acts comes from the subject; when, from time words or context. Natives add a time word only when context does not make the time clear [I].
- **Pitfalls:** es, fr, pt-BR, hi learners look for an ending and over-mark time; en learners attach *sudah* to every past event as a tense.
- **Teach and prove:** contrast card at the first lesson ("one form, always"); recognition with mixed-person subjects; mastery = correct production across persons and times in short dialogues with no added time marker where none is needed.
- **Sources:** TD [I]; MM [I]

### `svo-word-order`
- **Form:** subject, verb, object; time words at the start or end of the clause [I].
- **Use:** basic statement order; topic-first variants come later (`object-focus`, `yang-clefts-and-fronting`).
- **Pitfalls:** hi learners place the verb last; zh-Hans learners put time and place before the verb inside the clause, which Malay tolerates for time but not for place phrases [I].
- **Teach and prove:** word tiles at A1; reordering tasks; mastery = ordered production without tiles.
- **Sources:** TD [I]

### `head-first-noun-phrase`
- **Form:** noun, then adjective, then owner, then *ini*/*itu* [I].
- **Use:** every noun phrase; the most frequent early structure.
- **Pitfalls:** en and zh-Hans learners put the describer first, the most persistent early error (map §5); es, fr, pt-BR get positive transfer for adjectives but not for demonstratives.
- **Teach and prove:** tiles, then free typing; error-tagged feedback that names the order; mastery = 90% correct order in free production over two sessions *(judgement)*.
- **Sources:** TD [I]; MM [I]

### `personal-pronouns`
- **Form:** *saya*, *aku*, *awak*, *kamu*, *anda*, *dia*, *ia* (written third person; in current Malaysian usage mostly for things and events, also for people in formal or older writing; recognition), *kami*, *kita*, *mereka*; one form for subject, object and owner [I]. Spoken plurals *korang* (from *kamu orang*), *kitorang*/*kitaorang* (*kita orang*), *diorang*/*dorang* (*dia orang*): recognition from A1, production accepted from A2 [I]. *beliau*, the respectful third person of news and polite speech: recognition from A2, produced in formal tasks from B1 (`honorifics-in-the-news`) [I].
- **Use:** *saya* is the safe default; *aku* only between intimates; second-person pronouns are avoided in polite speech (`address-terms`); *dia* is he or she. Subjects (and often objects) that context makes clear are routinely left out from the first everyday exchanges: recognised from A1, production with the subject dropped accepted [I]. `ellipsis-in-speech` (C1) keeps the harder multi-element drops of fast talk.
- **Pitfalls:** en learners use *kamu* or *awak* to strangers; Indonesian-trained learners use *kamu* neutrally (`malaysia-indonesia-differences`); learners use *dia* for a respected person in a formal report where *beliau* is expected (B1 on).
- **Teach and prove:** chunk *saya* first; teach the second person together with titles; the spoken plurals and subject drop as listening items with tap-to-expand. Mastery = correct first-person choice and no bare second-person pronoun to an older stranger in role-play; recognition of *korang*/*kitorang*/*diorang* and of a dropped subject in clip items.
- **Sources:** TD [I]

### `kami-vs-kita`
- **Form:** *kami* (we, not you) and *kita* (we, including you); spoken exclusive *kitorang* [I].
- **Use:** clusivity. In casual Malaysian speech exclusive "we" is very often *kitorang*, with *kami* the careful or written form, and *kita* is also used loosely; so *kami* is taught for clarity, and *kita* and *kitorang* are accepted where the listener's inclusion is unclear [I] *(judgement)*.
- **Pitfalls:** en, es, fr, pt-BR and hi lack the distinction and learners default to *kita*; zh-Hans speakers who use 咱们 against 我们 have a ready model (positive transfer), though many southern speakers use 我们 for both [I].
- **Teach and prove:** picture items showing who is included; listening items with *kitorang*; mastery = correct choice where inclusion is clear.
- **Sources:** TD [I]; usage *(judgement)*

### `zero-copula`
- **Form:** subject followed directly by a noun, adjective or place phrase; *adalah*, *ialah* are recognition only until B2 [I].
- **Use:** the normal way to identify and describe in speech; the copulas belong to formal writing and definitions.
- **Pitfalls:** es, pt-BR and fr learners insert *adalah* for every "be" (map §5); en learners do the same.
- **Teach and prove:** flag *adalah* in casual dialogue as "formal, not wrong"; mastery = no copula in casual production tasks.
- **Sources:** TD [I]; spoken frequency list, to verify [I]

### `ada-existential`
- **Form:** *ada* (there is, have, be present); *tak ada*, *tiada* for absence [I].
- **Use:** existence, possession and presence in one word; also asking whether a shop has something. Colloquial *ada* plus verb (emphatic or affirming that something did happen) is frequent in Malaysian speech: recognition only at this level [I].
- **Pitfalls:** learners use *ada* as a copula before adjectives; en learners use *mempunyai* (formal "possess") in speech; reading colloquial *ada* plus verb as existence.
- **Teach and prove:** shop and room scenarios; contrast *ada* with zero copula; mastery = correct existential and possessive use in transactions.
- **Sources:** TD [I]

### `negation-tak-and-bukan`
- **Form:** *tak* (spoken) and *tidak* (written) before verbs and adjectives; *bukan* before nouns and to correct; *bukan* also as a tag [I].
- **Use:** the verb/noun split is the core rule; *tak* and *tidak* both accepted everywhere.
- **Pitfalls:** all learners use *tidak* before nouns; Indonesian *nggak* appears from online material.
- **Teach and prove:** sorting task (noun vs predicate); mastery = correct choice of *bukan* vs *tak* in production.
- **Sources:** TD [I]; spoken frequency list, to verify [I]

### `time-words-not-tense`
- **Form:** *dah/sudah*, *tengah/sedang*, *nak/akan*, *tadi*, *semalam*, *esok*, *nanti* [I].
- **Use:** aspect and time are lexical and optional; spoken forms first.
- **Pitfalls:** en learners treat *sudah* as obligatory past; zh-Hans learners map *sudah* onto *le* fully, which overlaps only partly [I].
- **Teach and prove:** timeline cards; feedback that removes unneeded markers; mastery = time words used where needed and omitted where context is clear.
- **Sources:** TD [I]; LL §3.4 (Indonesian) [V-doc]

### `yes-no-questions`
- **Form:** rising intonation on a statement; final *tak*; spoken tag *ke*; formal *adakah* and suffix *-kah* recognition only [I].
- **Use:** speech asks with intonation and tags; *adakah* belongs to forms and formal writing.
- **Pitfalls:** learners front *adakah* in casual speech, sounding like a questionnaire [I].
- **Teach and prove:** listening for the rise; answer with *ya*/*tak* or the repeated verb; mastery = understood questions in role-play without *adakah*.
- **Sources:** TD [I]; usage [I]

### `question-words`
- **Form:** *apa*, *siapa*, *mana*, *bila*, *kenapa*, *macam mana* (*bagaimana*), *berapa* [I].
- **Use:** in speech often left in place (in situ); fronted in writing.
- **Pitfalls:** confusing *bila* (when, question) with *apabila* (when, conjunction) later; en learners always front.
- **Teach and prove:** answer-matching; both positions accepted; mastery = correct word for the information sought.
- **Sources:** TD [I]

### `no-plural-and-doubling`
- **Form:** bare noun for one or many; *banyak*, *semua*, numbers; full doubling with a hyphen [I].
- **Use:** plural only when it matters; doubling adds variety or plurality and is not used with a number [I].
- **Pitfalls:** doubling after a number or *banyak* (all native languages); writing doubles without the hyphen.
- **Teach and prove:** contrast cards (number vs doubling); mastery = no double after a quantity word.
- **Sources:** TD [I]; DBP [I]

### `numeral-classifiers`
- **Form:** *orang* (people), *buah* (objects), *ekor* (animals); *se-* for one [I].
- **Use:** classifiers between number and noun; speech often drops them or uses *satu*, accepted.
- **Pitfalls:** zh-Hans learners transfer their larger set (positive but over-applied); en learners omit them in writing.
- **Teach and prove:** the three core classifiers only at A1 (the rest in `classifiers-and-measure-words`); mastery = correct core classifier in written counting.
- **Sources:** TD [I]; usage *(judgement)*

### `demonstratives-ini-itu`
- **Form:** *ini*, *itu* after the noun or alone; spoken *ni*, *tu* [I].
- **Use:** pointing and, with *itu*, marking known referents (a definite-like use).
- **Pitfalls:** en learners put them before the noun.
- **Teach and prove:** pointing tasks; mastery = correct position in free production.
- **Sources:** TD [I]

### `possession-and-nya`
- **Form:** possessed then possessor; enclitic *-nya* for his, her, its; spoken *punya* recognition [I].
- **Use:** no possessive marker between the nouns; *-nya* very frequent.
- **Pitfalls:** en and zh-Hans learners reverse the order; *punya* over-used by learners who hear Manglish [I].
- **Teach and prove:** family-tree items; mastery = correct order with nouns and with *-nya*.
- **Sources:** TD [I]

### `modal-words-nak-boleh-kena`
- **Form:** *nak* (*hendak*, *mahu*), *boleh*, *kena*, *perlu*, *mesti*, *harus* (recognition); *tak payah* and *tak perlu* for "no need" [I].
- **Use:** want, can or may, must, no need; *kena* is the everyday obligation word in Malaysia, and *tak payah* its everyday negative counterpart [I]. Adversative *kena* plus verb (fined, scolded: `kena-passive`, B1) is met in A1–A2 clips; it is flagged for recognition here so the two *kena* are told apart when first heard.
- **Pitfalls:** Indonesian *bisa* for can; *harus* used as the default must (Indonesian habit); reading adversative *kena* as "must"; *tak boleh* (not allowed) where *tak payah* (no need) is meant.
- **Teach and prove:** request and permission role-plays; one recognition item pair (modal vs adversative *kena*); mastery = correct modal for the intent.
- **Sources:** TD [I]; spoken frequency list, to verify [I]

### `imperatives-and-jom`
- **Form:** bare verb; *tolong*, *jangan*, *jom*, *mari*, *sila*; softener *-lah* [I].
- **Use:** direct instructions are softened by particles and titles; *sila* on signs and formal speech.
- **Pitfalls:** bare imperatives to elders sound blunt; *sila* in casual speech sounds stiff.
- **Teach and prove:** sign reading and polite request tasks; mastery = softened imperative to a stranger.
- **Sources:** TD [I]

### `basic-prepositions-di-ke-dari`
- **Form:** *di*, *ke*, *dari*, *dengan*; spoken *kat* (*dekat*) [I].
- **Use:** location, direction, source, accompaniment; *kat* dominant in Malaysian speech [I].
- **Pitfalls:** *di* joined to the place in writing (`di-joined-or-apart`); *dari* with people where the standard wants *daripada*.
- **Teach and prove:** map tasks; mastery = correct choice for at, to and from.
- **Sources:** TD [I]; usage [I]

### `particle-lah-basics`
- **Form:** *-lah* (written, joined), *la* (chat) [I].
- **Use:** softens or insists; fixed uses first (with imperatives, short answers).
- **Pitfalls:** over-use by learners imitating Manglish; zh-Hans learners equate it with Mandarin *la*, which overlaps partly [I].
- **Teach and prove:** chunk-only at A1; recognition in dialogues; mastery = appropriate use in fixed frames, not freely.
- **Sources:** TD [I]; usage [I]

### `verbs-as-whole-words`
- **Form:** frequent verbs learnt as wholes, with and without *meN-* [I].
- **Use:** speech often drops *meN-*; both forms accepted.
- **Pitfalls:** learners strip prefixes from intransitive *ber-* verbs, where the bare form is wrong or changes meaning.
- **Teach and prove:** word cards show both forms; mastery = understood in both forms in listening and the verb produced in either form in a short speaking or writing task (productive; not recognition only).
- **Sources:** TD [I]; spoken frequency list, to verify [I]

### `adjective-predicates`
- **Form:** subject plus adjective; intensifiers *sangat*, *betul*, *sikit*, *tak berapa* [I].
- **Use:** description with no copula. *sangat* before or after the adjective (after is commoner in everyday speech); *betul* and *sikit* after; *tak berapa* before [I] (TD lists *sangat* among intensifiers that take either position).
- **Pitfalls:** copula insertion; stacking *sangat* with *paling* or *ter-*; *sangat* with an action verb (it intensifies adjectives and a small set of feeling verbs of the *suka* type) [I].
- **Teach and prove:** describing pictures; mastery = intensifiers in an accepted position (both *sangat* orders accepted).
- **Sources:** TD [I]

### `yang-the-one`
- **Form:** *yang* plus adjective as a pick-out phrase [I].
- **Use:** choosing in shops; prepares `yang-relative-clauses`.
- **Pitfalls:** omitting *yang* in choosing tasks.
- **Teach and prove:** menu and colour choice; mastery = correct selection phrase in transactions.
- **Sources:** TD [I]; placement *(judgement)*

### `everyday-vocab`
- **Form:** core high-frequency nouns, function words and expressions not owned by a topic set. Size target: ~400 lemmas of the A1 ~1,000 *(judgement)*; ranks 1–1,000 of the `frequency/ms.md` list.
- **Use:** The map's scope: Core high-frequency words for people, things and daily life, in the order of the spoken frequency list. Serves `cando.a1.vocabulary`, `cando.a1.listening`.
- **Pitfalls:** What each word entry must carry so learners avoid the classifier, *e*, spoken–written and Indonesian traps: spoken and written form where they differ, *é*/schwa mark for every *e*, root and affix pattern, Indonesian counterpart where it differs.
- **Teach and prove:** spaced recall and listening recognition; mastery = recall plus recognition in a clip.
- **Sources:** Frequency list (`docs/curriculum/frequency/ms.md`; readiness brief `docs/languages/ms.md` §2) [V-doc]

### `numbers-time`
- **Form:** *satu* to *sepuluh*, *belas*, *puluh*, *ratus*, *ribu*; *se-* forms; ringgit and sen; *pukul*, *setengah*, *suku*; dates. Size target: ~60 items; rank band 1–1,000.
- **Use:** The map's scope: se- for one, belas, puluh, ratus and ribu; ringgit and sen prices; clock times with pukul, setengah and suku, with setengah after the hour (Indonesian setengah before the next hour means the half hour before it); dates. Serves `cando.a1.listening`, `cando.a1.mediation`.
- **Pitfalls:** What each word entry must carry so learners avoid the classifier, *e*, spoken–written and Indonesian traps: spoken short forms in prices (heard in markets) as recognition [I]; for clock time, the Malaysian order (*pukul* + hour + *setengah* = half past that hour) and the Indonesian contrast (*setengah* before the next hour = half past the hour before), flagged on the card so Indonesian material is not misread [I].
- **Teach and prove:** dictation of prices and times; mastery = correct listening transcription and spoken production of prices and half-hours.
- **Sources:** TD [I]; CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `family-vocab`
- **Form:** parents, children, siblings with relative age (*abang*, *kakak*, *adik*), grandparents; extended kin in `birth-order-kin-titles`. Size target: ~30; band 1–1,000.
- **Use:** The map's scope: Family members, with sibling words that carry relative age (abang, kakak, adik). Serves `cando.a1.speaking`, `cando.a1.vocabulary`.
- **Pitfalls:** What each word entry must carry so learners avoid the classifier, *e*, spoken–written and Indonesian traps: whether the word also works as a term of address.
- **Teach and prove:** family-tree tasks; mastery = describing one's family.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `food-drink-vocab`
- **Form:** mamak and kopitiam menu items, drinks with their order modifiers (iced, less sugar), ordering words; halal default *(judgement)*. Size target: ~80; band 1–2,000 (dish names rank lower than their usefulness).
- **Use:** The map's scope: Everyday dishes and drinks as on a mamak or kopitiam menu, with the ordering words. Serves `cando.a1.vocabulary`, `cando.a1.reading`.
- **Pitfalls:** What each word entry must carry so learners avoid the classifier, *e*, spoken–written and Indonesian traps: loan source where useful (Tamil, Hokkien, English).
- **Teach and prove:** ordering role-play; mastery = completed order.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]; setting *(judgement)*

### `home-vocab`
- **Form:** rooms, furniture, household objects. **Size:** ~50; band 1–2,000.
- **Use:** The map's scope: Rooms, furniture and household objects. Serves `cando.a1.vocabulary`.
- **Pitfalls:** What each word entry must carry so learners avoid the classifier, *e*, spoken–written and Indonesian traps: classifier where it is not *buah* (cross-ref `classifiers-and-measure-words`).
- **Teach and prove:** picture labelling, room description; mastery = recall plus use with `location-nouns`.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `colors-vocab`
- **Form:** basic colours, *warna* plus colour, light and dark modifiers. **Size:** ~15; band 1–2,000.
- **Use:** The map's scope: Colour words after the noun, often with warna. Serves `cando.a1.vocabulary`.
- **Pitfalls:** What each word entry must carry so learners avoid the classifier, *e*, spoken–written and Indonesian traps: position after the noun.
- **Teach and prove:** choosing items in shops; mastery = correct noun-colour order.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `body-vocab`
- **Form:** body parts, with the metaphorical *hati* (liver, used for feelings) flagged [I]. **Size:** ~40; band 1–2,000.
- **Use:** The map's scope: Parts of the body. Serves `cando.a1.vocabulary`.
- **Pitfalls:** What each word entry must carry so learners avoid the classifier, *e*, spoken–written and Indonesian traps: use with *sakit* (prepares `health-vocab`).
- **Teach and prove:** picture recall; mastery = recall plus a pain description.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `clothing-vocab`
- **Form:** everyday clothes; *baju kurung*, *baju Melayu*, *tudung*, *songkok* by name, without religious commentary *(judgement)*. **Size:** ~30; band 1–3,000.
- **Use:** The map's scope: Everyday clothes, including baju kurung and baju Melayu by name. Serves `cando.a1.vocabulary`.
- **Pitfalls:** What each word entry must carry so learners avoid the classifier, *e*, spoken–written and Indonesian traps: the verb used for wearing (*pakai*) and the *ber-* forms of wearing (prepares `ber-prefix`).
- **Teach and prove:** shopping tasks; mastery = recall in context.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `weather-vocab`
- **Form:** heat, rain, storms, haze (*jerebu*), monsoon (*musim tengkujuh*), floods. **Size:** ~25; band 1–3,000.
- **Use:** The map's scope: Heat, rain, haze and monsoon words for a tropical climate with no four seasons. Serves `cando.a1.vocabulary`, `cando.a1.online`.
- **Pitfalls:** What each word entry must carry so learners avoid the classifier, *e*, spoken–written and Indonesian traps: tropical setting; no four-season frame.
- **Teach and prove:** weather report listening; mastery = describing today's weather.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]; Malaysian setting *(judgement)*

### `places-town-vocab`
- **Form:** shops, *pasar*, *masjid*, *kedai*, station, clinic, as on signs. **Size:** ~50; band 1–2,000.
- **Use:** The map's scope: Shops, the pasar, the mosque, the train station and the clinic, as named on signs. Serves `cando.a1.vocabulary`, `cando.a1.reading`.
- **Pitfalls:** What each word entry must carry so learners avoid the classifier, *e*, spoken–written and Indonesian traps: sign spelling and the common English equivalent seen on bilingual signs.
- **Teach and prove:** sign reading; mastery = recognition on real sign photos.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `directions-vocab`
- **Form:** *kiri*, *kanan*, *terus*, *belok*, *dekat*, *jauh*, *simpang*, *lampu isyarat*. **Size:** ~25; band 1–2,000.
- **Use:** The map's scope: Left, right, straight on, turn, near and far inside instructions. Serves `cando.a1.listening`, `cando.a1.vocabulary`.
- **Pitfalls:** What each word entry must carry so learners avoid the classifier, *e*, spoken–written and Indonesian traps: use inside imperative frames, with `location-nouns` and the place words of `place-and-manner-demonstratives` (now prerequisites).
- **Teach and prove:** map listening tasks; mastery = following and giving a three-step route.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `jobs-vocab`
- **Form:** common jobs; *pe-* job words recognised as wholes before `pe-and-an-nouns`. **Size:** ~40; band 1–3,000.
- **Use:** The map's scope: Common jobs, with pe- words recognised as job words before the prefix is taught. Serves `cando.a1.speaking`, `cando.a1.vocabulary`.
- **Pitfalls:** What each word entry must carry so learners avoid the classifier, *e*, spoken–written and Indonesian traps: root and affix pattern (stored, not taught yet).
- **Teach and prove:** introductions; mastery = stating own and family members' jobs.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `days-months-seasons`
- **Form:** days (with *hari*), months, wet and dry seasons, day-month-year dates; Islamic months recognition later (`festivals-and-religion-vocab`). **Size:** ~30; band 1–2,000.
- **Use:** The map's scope: Days, months, and the wet and dry seasons; dates written day, month, year. Serves `cando.a1.vocabulary`, `cando.a1.writing`.
- **Pitfalls:** What each word entry must carry so learners avoid the classifier, *e*, spoken–written and Indonesian traps: abbreviations seen on forms and receipts.
- **Teach and prove:** calendar tasks; mastery = reading and saying dates.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]; Malaysian setting *(judgement)*

### `common-adjectives`
- **Form:** frequent adjectives and opposites. **Size:** ~80; band 1–1,000.
- **Use:** The map's scope: Frequent describing words and their opposites. Serves `cando.a1.vocabulary`, `cando.a1.speaking`.
- **Pitfalls:** What each word entry must carry so learners avoid the classifier, *e*, spoken–written and Indonesian traps: intensifier pattern; spoken variants (*sikit*/*sedikit*).
- **Teach and prove:** opposite pairs, describing; mastery = recall plus predicate use.
- **Sources:** Frequency list (`docs/curriculum/frequency/ms.md`; readiness brief `docs/languages/ms.md` §2) [V-doc]

### `common-verbs`
- **Form:** the most frequent verbs. **Size:** ~120; band 1–1,000.
- **Use:** The map's scope: The most frequent verbs, each with its spoken and written form where they differ. Serves `cando.a1.vocabulary`.
- **Pitfalls:** What each word entry must carry so learners avoid the classifier, *e*, spoken–written and Indonesian traps: bare and prefixed form, spoken and written form, whether *meN-* or *ber-*.
- **Teach and prove:** recall in both forms; mastery = recognition of both forms in listening and production of one.
- **Sources:** Frequency list (`docs/curriculum/frequency/ms.md`; readiness brief `docs/languages/ms.md` §2) [V-doc]

### `six-vowels`
- **Form:** *a*, *i*, *u*, *o*, schwa, *é*; the letter *e* writes two sounds [I].
- **Use:** The map's scope: a, i, u, o, the schwa e and the é; spelling writes both e's the same, so each word's e is learnt with it.
- **Pitfalls:** es and pt-BR learners, with no schwa of their own, read every *e* as *é*; fr learners have a schwa (the *e caduc*) but follow French spelling habits, where an unaccented *e* is not reliably *é*, so they still mix the two; en learners reduce unstressed vowels towards schwa; the schwa is familiar to hi learners (map §5) [I]. Corrected by reviewer C, 2026-12-09: French does have a schwa.
- **Teach and prove:** Minimal pairs: schwa vs *é* pairs (developed in `two-e-sounds`); *i*/*é* and *u*/*o* in closed final syllables, where the spelling and sound vary [I]. Scoring: transcript-only today (did the ASR return the intended word); phoneme scoring later on MMS/Omnilingual alignment. Card: every *e* marked on A1–A2 word cards (S3 aid). Full notes: `phonology/ms.md`.
- **Sources:** DBP [I]; AHO [I]

### `final-a-as-schwa`
- **Form:** final open *-a* weak, schwa-like, in the Malaysian norm; full *a* (Singapore school norm) accepted [I; history V, secondary, per map].
- **Use:** The map's scope: In the Johor-Riau based Malaysian standard, -a at the end of a word is a weak schwa-like vowel; the full [a] of Singapore's school standard is accepted too.
- **Pitfalls:** learners trained on Singapore or Indonesian material say a full final *a*, which is accepted; the real risk is in grading, marking either norm wrong; pt-BR unstressed *a* is a positive model (map §5) [I].
- **Teach and prove:** listening exposure to both; reference audio Malaysian. Scoring: never scored as wrong in either form; intelligibility only. Card: shows the Malaysian realisation with the alternative noted. Full notes: `phonology/ms.md`.
- **Sources:** AHO [I]; sebutan baku history [V, secondary]

### `final-k-glottal-stop`
- **Form:** *k* at the end of a syllable in native and older loan words is a glottal stop: word-final, and also inside a word before another consonant (the *rakyat*, *maklum* type); some recent English loans keep a *k*; final *p*, *t* unreleased [I]. Apostrophe spellings for a glottal stop (the *Dato'* type) are read the same way.
- **Use:** The map's scope: k at the end of a syllable in native and older loan words is a glottal stop, both word-final and before another consonant inside a word (the rakyat type); some recent English loans keep a k; final p and t are unreleased.
- **Pitfalls:** en, fr, es release the stop, word-finally and medially; zh-Hans learners drop it entirely.
- **Teach and prove:** Minimal pairs: final glottal stop vs open syllable; medial glottal stop before a consonant vs released *k*. Scoring: phoneme scoring later (released vs glottal); transcript-only now. Full notes: `phonology/ms.md`.
- **Sources:** AHO [I]

### `digraphs-ng-ny-sy`
- **Form:** *ng* and *ny* as single consonants, also word-initially; *ng* vs *ngg*; *sy*, *kh*, *gh* in loans [I].
- **Use:** The map's scope: ng and ny as single sounds, also at the start of a word; sy, kh, gh, f and z in Arabic and English loans.
- **Pitfalls:** en, fr, es insert a *g* after *ng* or a vowel before word-initial *ng*.
- **Teach and prove:** Minimal pairs: *ng* vs *ngg*; *ny* vs *n* plus *y*. Scoring: word-initial *ng* scoreable by alignment later; transcript-only now. Full notes: `phonology/ms.md`.
- **Sources:** DBP [I]

### `r-sound`
- **Form:** tapped or trilled *r*; final *r* weak or dropped in much Peninsular speech, accepted [I].
- **Use:** The map's scope: A tapped or trilled r; a weak or dropped final r, as in much Peninsular speech, is accepted, as is a full r.
- **Pitfalls:** fr learners use a uvular *r* and en learners an approximant *r* (feedback only); es transfers positively; pt-BR learners transfer the tap between vowels but tend to carry their word-initial and doubled-*rr* sound (a glottal or velar fricative, [h] or [x]) onto word-initial Malay *r* (map §5 lists only the tap) [I]. Corrected by reviewer C, 2026-12-09.
- **Teach and prove:** es, pt-BR transfer positive. Scoring: feedback only for uvular or approximant *r* (fr, en); never blocks. Card: both final realisations playable. Full notes: `phonology/ms.md`.
- **Sources:** AHO [I]

### `even-stress`
- **Form:** no reliable word stress (instrumental work finds none; English listeners perceive penultimate stress unless the penult has schwa) [V Wikipedia "Malay phonology", en.wikipedia.org/wiki/Malay_phonology, read 2026-12-09]; phrase-final prominence [I].
- **Use:** The map's scope: Light word stress: instrumental work finds no reliable word stress, and English listeners perceive it on the next-to-last syllable unless that holds a schwa; the end of the phrase carries the prominence.
- **Pitfalls:** en learners reduce unstressed vowels.
- **Teach and prove:** rhythm shadowing on short phrases. Scoring: not scored; feedback on heavy English-style stress only. Full notes: `phonology/ms.md`.
- **Sources:** AHO [I]

### `alphabet-and-spelling-aloud`
- **Form:** letter names close to English in Malaysia; Indonesian names differ [I] (verify, map §6.6).
- **Use:** names, emails, plate numbers. The map's scope: Letter names close to the English ones in Malaysia (Indonesian uses different names), for names, emails and car plates.
- **Pitfalls:** learners who used Indonesian material give the Indonesian letter names, which differ (map §6.6, to verify) [I].
- **Teach and prove:** Scoring: transcript-only (spelled sequence correct). Card: letter names with Malaysian audio. Full notes: `phonology/ms.md`.
- **Sources:** [I] (verify)

### `question-intonation`
- **Form:** final rise for yes/no questions without a question word; level or fall with question words [I].
- **Use:** The map's scope: A final rise marks yes/no questions that look like statements; questions with a question word end level or falling.
- **Pitfalls:** zh-Hans learners may flatten the rise.
- **Teach and prove:** listen-and-sort, then imitation. Scoring: feedback only (pitch contour), not level-up. Full notes: `phonology/ms.md`.
- **Sources:** AHO [I]

### `introducing-yourself`
- **Form:** Frame (labels): name with *nama*, origin with *dari*, residence with *tinggal* plus *di*, job, languages; asking back with a title, not *awak*.
- **Use:** first meetings, classes, forms.
- **Pitfalls:** Register boundary: *saya* always; *aku* never with strangers.
- **Teach and prove:** Mastery: a complete self-introduction and two follow-up questions in role-play.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`, as French D3) [V-doc]

### `likes-and-dislikes`
- **Form:** Frame (labels): *suka*, *tak suka*, *minat*, *gemar* (written); spoken *best* for great (B2 colloquial in detail).
- **Use:** small talk about food, hobbies, places.
- **Pitfalls:** Register boundary: *gemar* is formal; *best* is casual.
- **Teach and prove:** Mastery: giving and asking likes with a reason word.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`, as French D3) [V-doc]

### `everyday-transactions`
- **Form:** Frame (labels): *nak* plus item, *berapa*, *yang* plus adjective, *bungkus* (takeaway) vs eating in.
- **Use:** mamak stall, pasar malam, convenience store.
- **Pitfalls:** Register boundary: titles for the seller; no bare *awak*.
- **Teach and prove:** Mastery: completing an order with price check in a role-play.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]; Malaysian setting *(judgement)*

### `simple-online-posts`
- **Form:** Frame (labels): past event with *tadi*, *semalam*, a like word, emoji.
- **Use:** short posts and reactions; Malaysian form fields (name, MyKad or passport number, address, postcode).
- **Pitfalls:** Register boundary: chat spelling accepted only in post tasks.
- **Teach and prove:** Mastery: a three-line post and a correctly filled form.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`, as French D9) [V-doc]

### `relaying-simple-information`
- **Form:** Frame (labels): *kata* for said (recognition), numbers, *pukul*, *di*.
- **Use:** passing on a name, number, price, time or place.
- **Pitfalls:** relaying clock times with the Indonesian *setengah* reading (`numbers-time`) or numbers in the wrong order [I]. Register boundary: none.
- **Teach and prove:** Mastery: accurate relay from a sign or audio to a second person in a mediation task.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`, as French D9) [V-doc]

### `greetings-politeness`
- **Form:** Frame (labels): *selamat pagi*, *selamat tengah hari* (midday), *selamat petang* (afternoon to dusk), *selamat malam*; *selamat siang* flagged as Indonesian, not used in Malaysia [I]; *apa khabar*, *hai*, *terima kasih*, *sama-sama*, *maaf*, *minta maaf*; *Assalamualaikum* and its reply recognised (use guidance in `everyday-religious-formulas`).
- **Use:** daily greetings and thanks.
- **Pitfalls:** Register boundary: the *selamat* forms are formal-neutral; friends use *hai* or a name.
- **Teach and prove:** Mastery: correct greeting choice for time and listener.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]; usage [I]

### `address-terms`
- **Form:** Frame (labels): names and titles (*abang*, *kakak*, *adik*, *pak cik*, *mak cik*, *encik*, *puan*, *cik*), *awak* and *anda* sparingly, *aku/kau* between intimates only [I]. Recognition: *si* before a name (familiar or slightly mocking) and *Sang* in folk tales (the Sang Kancil type) [I].
- **Use:** addressing anyone without "you".
- **Pitfalls:** Register boundary: *anda* is for adverts and impersonal writing [I]; *kamu* to an elder is rude; *si* never to a stranger.
- **Teach and prove:** Mastery: role-plays with elders, peers and service staff without a register error. Non-Malay communities' address terms (*auntie*, *uncle* in English) are accepted *(judgement)*.
- **Sources:** AHO [I]; usage [I]

### `spoken-and-written-pairs`
- **Form:** Frame (labels): *tak/tidak*, *nak/hendak*, *dah/sudah*, *kat/di*, *je/sahaja*, *macam mana/bagaimana* as linked pairs.
- **Use:** every exchange; reading vs speaking.
- **Pitfalls:** Register boundary: say the spoken one; read and write both; never mark either wrong.
- **Teach and prove:** Mastery: recognising both forms in listening and reading; producing either form in speaking tasks, with preference for the spoken form given as feedback only, never as a pass condition. Subtitle ranks [V computed, `frequency/ms.md` "Checks"]: *tak* 9 vs *tidak* 12, *dah* 42 vs *sudah* 45 (near equal), *nak* 35 vs *hendak* 1,051, *kat* 517 vs *di* 8, *je* 908 vs *sahaja* 295; the pool-caption counts should settle the spoken ratio.
- **Sources:** Usage [I]; spoken frequency list, to verify [I]

### `place-and-manner-demonstratives`
- **Form:** *sini*, *situ*, *sana* with *di*, *ke*, *dari*; *begini*, *begitu*, spoken *camni*, *camtu* (also *macam ni*, *macam tu*) [I].
- **Use:** here, there (near listener), over there; like this, like that. Speech uses the spoken manner forms almost always [I].
- **Pitfalls:** en learners use *ini*/*itu* for here/there; *situ* vs *sana* distance confusion for all.
- **Teach and prove:** pointing and direction tasks; mastery = correct place word in direction-giving.
- **Sources:** TD [I]; usage [I]

### `location-nouns`
- **Form:** *atas*, *bawah*, *dalam*, *luar*, *depan*, *belakang*, *sebelah*, *tepi*, *tengah*, *antara* after *di*, *ke*, *dari*; motion verbs *pergi*, *datang*, *balik*, *naik*, *turun*, *masuk*, *keluar* [I].
- **Use:** location nouns do the work of English prepositions; *naik* is used for boarding vehicles [I].
- **Pitfalls:** dropping *di* before the location noun; hi learners place them after the noun (postposition habit).
- **Teach and prove:** room and map pictures; mastery = correct location phrase in descriptions and directions.
- **Sources:** TD [I]

### `unaspirated-stops`
- **Form:** *p*, *t*, *k* without aspiration; *t*, *d* dental to alveolar [I].
- **Use:** The map's scope: p, t and k are unaspirated; t and d are dental to alveolar, never retroflex; scored for intelligibility only.
- **Pitfalls:** en and zh-Hans aspirate; hi learners carry retroflex *t*, *d* or aspirated series.
- **Teach and prove:** contrast audio with en aspirated versions; feedback on request. Scoring: not scored for level-up; intelligibility only, since aspiration rarely changes words [I]. Full notes: `phonology/ms.md`.
- **Sources:** AHO [I]

### `h-sound`
- **Form:** *h* is pronounced word-finally and between like vowels (the *mahal*, *bahasa* type), where it is what keeps two like vowels apart, against the glottal break of `vowel-sequences` (the *maaf* type). Between unlike vowels (the *tahu*, *lihat* type) and word-initially (the *hitam*, *hutan* type) it is often weak or dropped in everyday speech, which is accepted [I].
- **Use:** The map's scope: h is said at the end of a word and between like vowels (the mahal type, where it keeps two like vowels apart, against the glottal break of vowel-sequences); between unlike vowels (the tahu type) and at the start of a word it is often weak or dropped in everyday speech, which is accepted.
- **Pitfalls:** fr, es, pt-BR learners drop *h* everywhere, including the stable positions (map §5, fr).
- **Teach and prove:** Minimal pairs: *h* between like vowels vs glottal break (the *mahal* vs *maaf* type); final *-h* vs open syllable. Linked to `vowel-sequences`. Scoring: transcript-only; dropped *h* in the weak positions accepted; a missing *h* between like vowels gets feedback only. Full notes: `phonology/ms.md`.
- **Sources:** AHO [I]; usage [I]

## A2

### `men-prefix`
- **Form:** *meN-* with allomorphs *me-*, *mem-*, *men-*, *meng-*, *meny-*, *menge-*; root-initial *p*, *t*, *k*, *s* drop (nasal replacement); *menge-* before one-syllable roots [I]. Exceptions: roots that begin with a consonant cluster and many loan roots keep the consonant (the *memproses*, *mengkritik* type); a short list of irregulars (the *mempunyai* type) is learnt whole [I].
- **Use:** active transitive (and some intransitive) verbs; dropped in much speech on frequent verbs, required in formal writing.
- **Pitfalls:** wrong allomorph; keeping the root's initial *p*/*t*/*k*/*s* on native roots; dropping it on cluster and loan roots by over-applying the rule; stripping the root wrongly for dictionary lookup (all native languages).
- **Teach and prove:** rule table by root-initial sound, then the exceptions, then dictionary-lookup tasks (prefixed form to root and back); the grader takes the correct form from the analyser lexicon (§4.3), never from the rule; mastery = correct form for unseen roots in each sound class and correct root recovery.
- **Sources:** TD [I]; MAL [V, secondary]

### `ber-prefix`
- **Form:** *ber-*, *be-*, *bel-* [I].
- **Use:** intransitive activity, having or wearing, reciprocal or collective doing; stays on in speech more than *meN-* [I].
- **Pitfalls:** dropping *ber-* where the bare root is a noun; choosing *meN-* for intransitives.
- **Teach and prove:** noun-to-verb pairs; mastery = correct *ber-* vs *meN-* choice for known roots.
- **Sources:** TD [I]

### `di-passive`
- **Form:** *di-* plus root, optional *oleh* plus agent; third-person or unstated agent [I]. *di-*...*-nya* for a third-person agent already known (frequent in writing); *dia* plus bare verb (object-focus shape with a third-person pronoun) also occurs in speech [I].
- **Use:** very frequent on signs, notices and news, also in speech; keeps the patient as topic.
- **Pitfalls:** en and fr learners avoid it; learners use *di-* with first- or second-person agents (that is `object-focus`); reading the *-nya* of *di-*...*-nya* as a possessor.
- **Teach and prove:** sign and notice reading first, then transformation tasks; mastery = understanding notices and producing *di-* with third-person agents; *di-*...*-nya* recognised.
- **Sources:** TD [I]; MM [I]

### `di-joined-or-apart`
- **Form:** prefix *di-* joined; preposition *di* written apart [I].
- **Use:** a spelling rule that natives also break online [I].
- **Pitfalls:** both directions, all learners.
- **Teach and prove:** sorting task (verb vs place); in grading it is a spelling note, never a grammar error *(judgement)*; mastery = 90% correct in written tasks.
- **Sources:** DBP [I]

### `suffix-kan`
- **Form:** *-kan* with *meN-* or *di-*, or with bare root in requests [I].
- **Use:** causative (make something happen), benefactive (do for someone), moves the object; in requests with *tolong*.
- **Pitfalls:** adding *-kan* to every transitive verb; confusing with *-i* (B1).
- **Teach and prove:** pairs root vs *-kan* form with meaning change; mastery = correct use in requests and causatives with known roots.
- **Sources:** TD [I]

### `ter-prefix`
- **Form:** *ter-* on verbs and adjectives [I].
- **Use:** accidental action, resulting state, ability in negatives (recognition), superlative on adjectives.
- **Pitfalls:** reading every *ter-* as superlative or every *ter-* as accidental.
- **Teach and prove:** sort by meaning; mastery = correct reading of the three meanings in context.
- **Sources:** TD [I]

### `belum-pernah-masih`
- **Form:** *belum*, *pernah*, *tak pernah*, *masih*, *baru* [I].
- **Use:** *belum* answers "not yet" and keeps possibility open; using *tak* where *belum* is expected sounds final or blunt [I].
- **Pitfalls:** *tidak* for "not yet" (all learners).
- **Teach and prove:** answer-choice items about life events; mastery = *belum* used in the right answers.
- **Sources:** TD [I]; usage [I]

### `yang-relative-clauses`
- **Form:** noun plus *yang* plus clause; when the head is the object, the clause verb is passive or object-focus [I].
- **Use:** the only relative marker; the English-modelled relative *di mana* is common in some writing but is considered non-standard by DBP-oriented grammars [I] (verify); accepted in speech, flagged in formal writing *(judgement)*.
- **Pitfalls:** zh-Hans learners put the clause before the noun; en learners use active verbs for object relatives.
- **Teach and prove:** combining tasks; mastery = correct subject and object relatives.
- **Sources:** TD [I]

### `comparatives`
- **Form:** *lebih* ... *daripada* (spoken *dari*), *kurang*, *paling*, *ter-*, *sama* ... *dengan*, *se-* in its commonest frames [I]. Requires `ter-prefix`; `se-prefix-uses` (B1) extends *se-*.
- **Use:** comparison without adjective change.
- **Pitfalls:** *daripada* vs *dari*: speech uses *dari*, accepted; *paling* plus *ter-* stacked.
- **Teach and prove:** price and size comparisons; mastery = correct comparative and superlative frames.
- **Sources:** TD [I]

### `conjunctions-and-sequence`
- **Form:** *dan*, *tapi*/*tetapi*, *atau*, *sebab*/*kerana*, *jadi*, *lepas tu*/*selepas itu* [I].
- **Use:** spoken forms first.
- **Pitfalls:** Indonesian *karena* (FrequencyWords ranks *karena* 584 vs *kerana* 88 in Malay subtitles [V computed]) — flagged as an Indonesian form.
- **Teach and prove:** joining tasks; mastery = connected sentences in written messages.
- **Sources:** TD [I]

### `kalau-and-bila`
- **Form:** *kalau*/*jika* (if), *bila*/*apabila* (when) [I].
- **Use:** no change in the verb; *bila* is both the question word and the spoken conjunction.
- **Pitfalls:** en learners add *akan* after *kalau* clauses by analogy with "will".
- **Teach and prove:** planning dialogues; mastery = correct real conditions.
- **Sources:** TD [I]

### `nya-functions`
- **Form:** *-nya* as object pronoun, possessor, definite marker; fixed forms (*rasanya*, *agaknya*) [I].
- **Use:** the most frequent enclitic; its definite use replaces articles in many contexts [I].
- **Pitfalls:** omitting *-nya* where Malay needs reference; reading it always as "his/her".
- **Teach and prove:** reading-for-reference tasks; mastery = correct interpretation of the three functions.
- **Sources:** TD [I]

### `doubling-for-meaning`
- **Form:** full doubling for intensity, manner, distributive; words that exist only doubled [I].
- **Use:** distributive *every* (doubled time words), intensive adverbs, and lexical doubles that are not plural.
- **Pitfalls:** reading every double as plural.
- **Teach and prove:** meaning sort; mastery = correct reading of doubles in context.
- **Sources:** TD [I]

### `juga-and-pun`
- **Form:** *juga*, *pun*; *pun* after question words for "any-" [I].
- **Use:** also, even; *pun* links to `indefinites-and-negative-scope`.
- **Pitfalls:** *juga* placement before the word it scopes (it follows).
- **Teach and prove:** placement items; mastery = correct scope position.
- **Sources:** TD [I]

### `sendiri-and-diri`
- **Form:** *sendiri*, *diri sendiri*, *diri* in fixed forms [I].
- **Use:** own, by oneself, reflexive.
- **Pitfalls:** using a personal pronoun where the reflexive is needed.
- **Teach and prove:** short gap items; mastery = correct reflexive and "by oneself".
- **Sources:** TD [I]

### `purpose-untuk-and-nak`
- **Form:** *untuk*, spoken *nak*, written *supaya*/*agar* (B2) [I].
- **Use:** purpose and beneficiary.
- **Pitfalls:** *untuk* used for "for" in time spans (that is *selama*).
- **Teach and prove:** purpose-joining tasks; mastery = correct purpose clauses.
- **Sources:** TD [I]

### `pe-and-an-nouns`
- **Form:** *peN-* (doer, tool), *-an* (result, thing) [I].
- **Use:** reading aid; families from one root.
- **Pitfalls:** forming non-existent *peN-* nouns; *peN-* allomorphs mirror *meN-*.
- **Teach and prove:** family grids; mastery = correct guess of meaning for unseen derived nouns from known roots.
- **Sources:** TD [I]; MAL [V, secondary]

### `shopping-money-vocab`
- **Form:** prices, discounts, cash, cards, e-wallets, receipts. **Size:** ~60; band 1,001–2,000.
- **Use:** The map's scope: Prices, discounts, cash, cards and e-wallets, quantities and receipts. Serves `cando.a2.vocabulary`, `cando.a2.interaction`.
- **Pitfalls:** What each word entry must carry so learners avoid the classifier, *e*, spoken–written and Indonesian traps: English loans in Malay spelling; abbreviations on receipts.
- **Teach and prove:** receipt reading; mastery = completed transaction with a discount question.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `travel-transport-vocab`
- **Form:** train, bus, ride-hailing, tickets, platforms, announcements. **Size:** ~60; band 1,001–2,000.
- **Use:** The map's scope: Train, bus and ride-hailing, tickets, stations and announcements. Serves `cando.a2.vocabulary`, `cando.a2.listening`.
- **Pitfalls:** What each word entry must carry so learners avoid the classifier, *e*, spoken–written and Indonesian traps: station-name reading notes (`old-spellings-and-names`).
- **Teach and prove:** announcement listening; mastery = correct platform and time from audio.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]; Malaysian setting *(judgement)*

### `health-vocab`
- **Form:** symptoms, clinic, pharmacy, *sakit* plus body part. **Size:** ~50; band 1,001–2,000.
- **Use:** The map's scope: Feeling ill, the clinic and pharmacy, sakit with body parts. Serves `cando.a2.vocabulary`, `cando.a2.interaction`.
- **Pitfalls:** What each word entry must carry so learners avoid the classifier, *e*, spoken–written and Indonesian traps: formal vs spoken pairs where they differ.
- **Teach and prove:** clinic role-play; mastery = symptoms described.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `daily-routine-vocab`
- **Form:** routine verbs (*ber-* heavy), times of day. **Size:** ~50; band 1,001–2,000.
- **Use:** The map's scope: The day's routine, with ber- verbs and time words. Serves `cando.a2.speaking`, `cando.a2.vocabulary`.
- **Pitfalls:** What each word entry must carry so learners avoid the classifier, *e*, spoken–written and Indonesian traps: *ber-* form and spoken short form.
- **Teach and prove:** describing a day; mastery = sequence with frequency words.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `leisure-sports-vocab`
- **Form:** hobbies, badminton, football, *lepak*, going out. **Size:** ~50; band 1,001–3,000.
- **Use:** The map's scope: Hobbies, badminton, football, lepak and going out. Serves `cando.a2.vocabulary`.
- **Pitfalls:** What each word entry must carry so learners avoid the classifier, *e*, spoken–written and Indonesian traps: register (*lepak* is casual).
- **Teach and prove:** invitation dialogues; mastery = talking about weekend plans.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `describing-people`
- **Form:** appearance and character. **Size:** ~60; band 1,001–3,000.
- **Use:** The map's scope: Appearance and character. Serves `cando.a2.speaking`, `cando.a2.vocabulary`.
- **Pitfalls:** What each word entry must carry so learners avoid the classifier, *e*, spoken–written and Indonesian traps: politeness flag for body-related words (weight, skin) *(judgement)*.
- **Teach and prove:** describing a person (prerequisites now include `adjective-predicates` and `common-adjectives`); mastery = comparison-based description.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `feelings-vocab`
- **Form:** moods and feelings, *ter-* states, spoken *rasa*, *hati* compounds. **Size:** ~50; band 1,001–3,000.
- **Use:** The map's scope: Feelings and moods, including ter- states and the spoken rasa. Serves `cando.a2.vocabulary`.
- **Pitfalls:** What each word entry must carry so learners avoid the classifier, *e*, spoken–written and Indonesian traps: intensity and register.
- **Teach and prove:** reacting to stories; mastery = naming and grading feelings.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `nature-and-animals-vocab`
- **Form:** forest, sea, plants, animals, doubled names. **Size:** ~60; band 1,001–3,000.
- **Use:** The map's scope: Forest, sea, plants and animals, with the doubled names. Serves `cando.a2.vocabulary`, `cando.a2.reading`.
- **Pitfalls:** What each word entry must carry so learners avoid the classifier, *e*, spoken–written and Indonesian traps: classifier (*ekor*, *batang*, *pohon*).
- **Teach and prove:** picture recall; mastery = recall with classifiers.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `two-e-sounds`
- **Form:** schwa vs *é* in otherwise identical spellings [I].
- **Use:** The map's scope: Words that differ only in schwa or é, and the most frequent words of each kind.
- **Pitfalls:** es and pt-BR learners read every *e* as *é* from the spelling, en learners every *e* as schwa; fr learners know both sounds but Malay writes no accent to tell them apart; the spelling never shows which (map §4) [I].
- **Teach and prove:** Minimal pairs: homographs differing only in the *e*; frequent words of each kind. Scoring: transcript-only now; phoneme scoring later (map §4 lists it as reliably scoreable, to verify). Card: the *e* mark (S3), fading from B1. Full notes: `phonology/ms.md`.
- **Sources:** AHO [I]

### `final-diphthongs-in-speech`
- **Form:** final *-ai*, *-au* reduced towards *e*, *o* in casual speech [I].
- **Use:** The map's scope: In everyday Malaysian speech final -ai and -au often sound close to e and o; full and reduced forms both accepted.
- **Pitfalls:** learners expect the full written diphthong and miss the reduced form in listening; both forms are accepted in production [I].
- **Teach and prove:** listening recognition of reduced forms. Scoring: both accepted; not scored. Card: full and reduced audio. Full notes: `phonology/ms.md`.
- **Sources:** AHO [I]; usage, to verify [I]

### `loanword-sounds`
- **Form:** *f*, *v*, *z*, *sy*, *kh*, *gh*; clusters in English loans [I].
- **Use:** The map's scope: Clusters in English loans said the Malay way, and f, v, z, sy and kh in loans.
- **Pitfalls:** none serious; en learners pronounce loans the English way (accepted if intelligible).
- **Teach and prove:** Scoring: transcript-only; inserted vowels in clusters accepted when natives do the same. Card: Malay-spelled loan with audio. Full notes: `phonology/ms.md`.
- **Sources:** DBP [I]

### `everyday-connectors`
- **Form:** Frame (labels): *dan*, *tapi*, *sebab*, *jadi*, *lepas tu*.
- **Use:** joining simple sentences in messages and speech.
- **Pitfalls:** Register boundary: written *tetapi*, *kerana*, *selepas itu* in formal tasks.
- **Teach and prove:** Mastery: a five-sentence message with three connectors.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `invitations-and-arrangements`
- **Form:** Frame (labels): *jom*, *ikut* with a final *tak* question, soft refusal with *tengoklah dulu* and *belum tentu* [I].
- **Use:** inviting, accepting, declining.
- **Pitfalls:** Register boundary: direct refusal is face-threatening; a reason or a soft deferral is expected [I].
- **Teach and prove:** Mastery: accept and decline politely in role-play.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]; usage [I]

### `online-transactions`
- **Form:** Frame (labels): labels on forms and buttons; *di-* forms in confirmations.
- **Use:** booking, ordering, paying online; confirmation messages (*di-* heavy).
- **Pitfalls:** Register boundary: formal on platforms.
- **Teach and prove:** Mastery: completing a simulated booking and reading its confirmation.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`, as French D9) [V-doc]

### `relaying-the-main-point`
- **Form:** Frame (labels): *kata* for said, *ada* to introduce the notice, *yang* clauses.
- **Use:** passing on a notice or announcement.
- **Pitfalls:** Register boundary: spoken relay of a written notice changes register.
- **Teach and prove:** Mastery: main point relayed correctly in a mediation task.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`, as French D9) [V-doc]

### `group-task-language`
- **Form:** Frame (labels): *macam mana* for asking views, suggestion frames with *jom*, assigning parts by name or title rather than *awak* *(judgement)*.
- **Use:** simple shared tasks.
- **Pitfalls:** Register boundary: inclusive *kita* is the norm.
- **Teach and prove:** Mastery: dividing a task in a group simulation.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`, as French D9) [V-doc]

### `telling-what-you-did`
- **Form:** Frame (labels): *dah*, *tadi*, *semalam*, *lepas tu*.
- **Use:** recounting the day or weekend.
- **Pitfalls:** Register boundary: spoken forms.
- **Teach and prove:** Mastery: a sequence of four events with correct time words.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `polite-requests`
- **Form:** Frame (labels): *tolong*, *boleh tak*, *boleh ke*, *minta*, *sila*, *-kan* requests, softeners *sikit*.
- **Use:** asking favours, service requests.
- **Pitfalls:** Register boundary: *minta* is polite and common; *sila* formal [I].
- **Teach and prove:** Mastery: three request levels used appropriately in role-play.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]; usage [I]

### `informal-messages`
- **Form:** Frame (labels): chat spellings (*x*, *nk*, *dh*, *sy*, *je*, *korg*, *diorg*, *2* for doubling), emoji, English words; the spoken plurals *korang*, *kitorang*, *diorang* as they appear in chat.
- **Use:** chat with friends.
- **Pitfalls:** Register boundary: never in formal tasks; standard form shown beside any chat form.
- **Teach and prove:** Mastery: reading chat messages; writing one casual message.
- **Sources:** Usage [I]

### `everyday-religious-formulas`
- **Form:** Frame (labels): *Insya-Allah*, *Alhamdulillah*, *Assalamualaikum* and replies, *Bismillah* recognition [I].
- **Use:** daily speech of Muslim speakers.
- **Pitfalls:** Register boundary: recognition and respectful response for all learners; whether non-Muslim learners should use them is a matter of local convention and is presented neutrally *(judgement)*; never in jokes.
- **Teach and prove:** Mastery: correct response in dialogue. Map §6.7 requires multi-community review; no such review exists yet (AI only).
- **Sources:** Usage [I]; respect *(judgement)*

### `malaysia-indonesia-differences`
- **Form:** Frame (labels): high-frequency differing words and false friends; Indonesian pronoun use of *kamu*; clock time (Malaysian *pukul* + hour + *setengah* vs Indonesian *setengah* + next hour); greetings (*selamat siang* Indonesian); decimal comma in Indonesian figures; the Indonesian colloquial "too much" reading of *ke-...-an* [I].
- **Use:** online material in both standards.
- **Pitfalls:** Register boundary: Malaysian forms produced; Indonesian forms recognised; never ranked one above the other.
- **Teach and prove:** Mastery: choosing the Malaysian word in production; noticing Indonesian items in reading. The subtitle list shows some Indonesian leakage (*karena*, *bahwa*, *bisa* present at lower ranks than their Malaysian counterparts [V computed]).
- **Sources:** AHO [I]; MAL [V, secondary]

### `classifiers-and-measure-words`
- **Form:** *helai* (flat, thin), *batang* (long), *biji* (small round), *keping* (pieces, slices), *pucuk* (letters, guns), *butir* (grains); measures *cawan*, *gelas*, *pinggan*, *bungkus*, *kilo* [I].
- **Use:** written and careful speech use them; everyday speech often reduces to *buah* or drops them (accepted).
- **Pitfalls:** zh-Hans learners map Mandarin classifiers one-to-one (shapes overlap only partly).
- **Teach and prove:** shopping lists and recipes; mastery = correct classifier for the common shape classes in writing.
- **Sources:** TD [I]

### `frequency-and-duration-words`
- **Form:** *selalu*, *biasanya*, *kadang-kadang*, *jarang*, *tak pernah*; *berapa lama*, *berapa kali*; *selama*, *sejak*, *dah* ... *lama* [I].
- **Use:** routine and duration without tense.
- **Pitfalls:** en learners use *untuk* for duration; *sejak* vs *selama* confusion.
- **Teach and prove:** routine descriptions and duration questions; mastery = correct answers to how-often and how-long.
- **Sources:** TD [I]

### `indefinites-and-negative-scope`
- **Form:** *sesiapa*, *apa-apa*, *mana-mana*, *bila-bila*; with *tak*, *tiada* or *pun* for nobody, nothing; *bukan* ... *tetapi* [I].
- **Use:** Malay negates the predicate and uses an indefinite, not a negative pronoun [I].
- **Pitfalls:** es, fr, pt-BR learners seek a negative pronoun; doubled question words confused with plural.
- **Teach and prove:** answer-transform tasks; mastery = correct nobody/nothing expression.
- **Sources:** TD [I]

### `ordinals-and-fractions`
- **Form:** *ke-* plus number for ordinals, *pertama* for first, *kedua-dua* (both), *setengah*, *separuh*, *suku*, *per-* fractions [I].
- **Use:** floors, dates, queues, recipes; ordinal follows the noun.
- **Pitfalls:** *kesatu* for first (Indonesian-like or learner form) [I]; *kedua* vs *kedua-dua*.
- **Teach and prove:** floor and queue items; mastery = correct ordinal position and form.
- **Sources:** TD [I]; DBP [I]

### `prepositions-pada-kepada-daripada`
- **Form:** *kepada*, *pada*, *daripada*, *dari*, *tentang*, *mengenai*, *terhadap* (B1 recognition) [I].
- **Use:** the written standard separates *kepada* (to persons) from *ke* (to places) and *daripada* (from persons, comparisons) from *dari* (places, times); speech blurs them [I]. A classic school rule.
- **Pitfalls:** *ke* to persons; *dari* to persons in writing (all learners and many natives).
- **Teach and prove:** writing tasks only for the strict rule; speech accepts both *(judgement)*; mastery = correct choice in written messages.
- **Sources:** TD [I]; DBP [I]

### `festivals-and-religion-vocab`
- **Form:** festivals and religious life of all communities: Hari Raya, *puasa*, *buka puasa*, Tahun Baru Cina, Deepavali, Krismas, Gawai, Kaamatan, *kenduri*, *rumah terbuka*, *duit raya*, *angpau*. **Size:** ~50; band 1,001–3,000 (pinned by hand, `frequency/ms.md` "Build").
- **Use:** The map's scope: Words of the festivals and religious life of all Malaysia's communities: Hari Raya, puasa, buka puasa, Tahun Baru Cina, Deepavali, Krismas, Gawai, Kaamatan, kenduri, rumah terbuka, duit raya, angpau. Serves `cando.a2.vocabulary`, `cando.a2.reading`.
- **Pitfalls:** What each word entry must carry so learners avoid the classifier, *e*, spoken–written and Indonesian traps: community, respectful-use note; no jokes about faith (brief §6).
- **Teach and prove:** open-house scenario; mastery = recognition plus a correct festive greeting. Wording was checked by two independent AI reviewers only; how non-Muslim learners use the formulas stays an open item (§5), not a human-review requirement.
- **Sources:** Usage [I]; setting *(judgement)*

### `confusable-verb-pairs`
- **Form:** *tahu* (know a fact) and *kenal* (know a person or place); *pinjam* (borrow) and *meminjamkan* (lend; spoken *pinjamkan*); *bawa* for both bring and take; *balik* and *pulang* (go back, go home) against *pergi* (go) [I]. Ranks in the FrequencyWords Malay list [V computed, 2026-12-09, `ms_full.txt`, see `frequency/ms.md`]: *tahu* 23, *pergi* 32, *bawa* 170, *balik* 234, *pulang* 275, *kenal* 320, *pinjam* 2,381, *pinjamkan* 5,545, *meminjamkan* 11,575, so the lend form is hand-pinned with the pair.
- **Use:** Everyday talk about people and places one knows, lending and borrowing, carrying things and going home. Serves `cando.a2.vocabulary`, `cando.a2.speaking`.
- **Pitfalls:** en learners use *tahu* for people and look for separate bring and take verbs; *pinjam* in the lend sense is an error in writing, but colloquial speech also uses *pinjam* (and *bagi pinjam*) for lend, so in speaking tasks it is accepted and gets feedback only, in line with map policy 3 [I]; es, pt-BR and fr learners have a ready model in *saber*/*conocer*, *saber*/*conhecer* and *savoir*/*connaître* for *tahu*/*kenal*, and zh-Hans learners in 知道/认识 (positive transfer) [I]. Checked by reviewer C (post-migration, 2026-12-09): ranks re-computed and matched; colloquial lend use and the zh-Hans model added.
- **Teach and prove:** a contrast card per pair; choose-the-form and typed fill-blank items with the frame given by labels; the lend form after `suffix-kan`. Mastery: the default rule, with one production item per pair.
- **Sources:** TD [I]; usage [I]. Added in the STANDARD migration, 9 Dec 2026; not seen by the two reviewers (`reviews/ms.md` "Post-review changes (migration)").

### `vowel-sequences`
- **Form:** like vowels separated by a glottal break (the *maaf* type); unlike vowels joined by a glide [I]. Against *h* between like vowels (the *mahal* type, `h-sound`), which is said.
- **Use:** The map's scope: A glottal break between like vowels (maaf, saat), contrasted with h between like vowels (h-sound), and a light glide between unlike ones (dia, buah); two syllables, not a diphthong.
- **Pitfalls:** merging like vowels into one long vowel (all); putting an *h* where the break is, or dropping the *h* of the *mahal* type.
- **Teach and prove:** Minimal pairs: sequence vs single vowel; glottal break vs *h* between like vowels. Scoring: not scored; feedback only. Full notes: `phonology/ms.md`.
- **Sources:** AHO [I]

### `old-spellings-and-names`
- **Form:** names and places keep pre-1972 or English-based spellings (*ch* for the sound now written *c*, *sh* for *sy*, *oo* for *u*), and Chinese and Indian names follow their own romanisations [I].
- **Use:** transport, maps, introductions. The map's scope: Place and personal names that keep pre-1972 or non-Malay spellings (ch, sh, oo; Chinese and Indian names) on signs, maps and stations, read as locals say them.
- **Pitfalls:** reading old *ch*, *sh* and *oo* spellings by modern or English rules, and Chinese and Indian names by Malay spelling rules [I].
- **Teach and prove:** Scoring: transcript-only on station and place names. Card: the name, its sound in modern spelling as a label, local audio. Full notes: `phonology/ms.md`.
- **Sources:** DBP [I]; usage [I]

### `interjections-and-reactions`
- **Form:** Frame (labels): *alamak*, *aduh*, *wah*, *eh*, *aiyo*, *fuh* [I].
- **Use:** reacting in conversation and in clips.
- **Pitfalls:** Register boundary: casual; some are associated with particular communities or Manglish (*aiyo*) and are recognised before produced *(judgement)*; never in formal tasks.
- **Teach and prove:** Mastery: recognition of the emotion in clips; appropriate use with peers.
- **Sources:** Usage [I]

### `verb-chains`
- **Form:** two verbs in a row with no linker (motion plus action) [I].
- **Use:** everyday speech; re-levelled from B2 on 9 December 2026 because it needs no other grammar and is heard from the start *(judgement)*.
- **Pitfalls:** en learners insert *dan* or *untuk* between them.
- **Teach and prove:** chunk the common motion-plus-action chains; mastery = natural chains in speaking tasks.
- **Sources:** TD [I]; placement *(judgement)*

## B1

### `suffix-i`
- **Form:** *-i* with *meN-* or *di-* [I].
- **Use:** action directed at a location or person (locative/applicative), repeated action; contrasts with *-kan* on the same root (moving a thing vs acting on a place) [I].
- **Pitfalls:** *-kan*/*-i* swaps (all learners; a known native-writer error too [I]).
- **Teach and prove:** minimal root pairs with both suffixes and a picture of what moves where; mastery = correct suffix for known pairs in writing.
- **Sources:** TD [I]

### `memper-verbs`
- **Form:** *memper-*, *memper-...-kan*, *memper-...-i*; passives *diper-* [I].
- **Use:** make more (from adjectives), treat as, cause; formal register.
- **Pitfalls:** confusing with *meN-* plus *per-* roots; overproduction.
- **Teach and prove:** recognition first, production of the frequent few; mastery = reading comprehension of *memper-* forms in news.
- **Sources:** TD [I]

### `ke-an-nouns`
- **Form:** *ke-...-an* [I].
- **Use:** abstract nouns from adjectives and verbs (including the "grandeur" type from adjectives); adversative "affected by" forms (caught by rain, left behind; the *kepanasan*, *kesejukan* type is fine in Malaysian Malay) [I].
- **Pitfalls:** reading adversative *ke-...-an* as a noun; using *ke-...-an* for "too much" (the too-big type), which is Indonesian colloquial and recognised only via `malaysia-indonesia-differences`; Malaysian Malay says "too" with *terlalu* or *sangat* [I].
- **Teach and prove:** sort noun vs adversative; mastery = correct reading of both.
- **Sources:** TD [I]

### `pe-an-and-per-an-nouns`
- **Form:** *peN-...-an* (process of *meN-* verbs), *per-...-an* (of *ber-* verbs) [I].
- **Use:** process and result nouns in news and forms; the *meN-*/*peN-an* and *ber-*/*per-an* link is the rule of thumb.
- **Pitfalls:** wrong pairing; wrong nasal allomorph.
- **Teach and prove:** verb-to-noun families; mastery = correct pairing for known roots.
- **Sources:** TD [I]

### `object-focus`
- **Form:** object first, then first- or second-person agent pronoun (or a kin title), then bare verb, no *di-* [I] (TD, MM). Aspect and modal words (*sudah*, *akan*, *belum*, *boleh*) go before the pronoun agent, not between pronoun and verb: aspect or modal word, then pronoun, then bare verb [I] (TD).
- **Use:** the passive for non-third-person agents; frequent in writing and requests, avoidable in speech until B1 *(judgement)*.
- **Pitfalls:** *di-* with *saya*; keeping *meN-* on the verb; putting an aspect word or adverb between the pronoun and the verb.
- **Teach and prove:** transformation tasks; mastery = correct object-focus clauses with first- and second-person agents, including the aspect-word position.
- **Sources:** TD [I]; MM [I]

### `kena-passive`
- **Form:** *kena* plus verb (bare or *di-*) [I].
- **Use:** something unpleasant happens to the subject; very frequent in speech; distinct from modal *kena* (must).
- **Pitfalls:** using it for pleasant events; confusing it with modal *kena*.
- **Teach and prove:** disambiguation items; mastery = correct reading and production for adverse events.
- **Sources:** TD [I]; usage [I]

### `reporting-kata-and-bahawa`
- **Form:** *kata*, *cakap*, *beritahu*; complementiser *bahawa* (writing), zero or *yang* (speech) [I].
- **Use:** no tense backshift; pronouns shift, time words stay.
- **Pitfalls:** Indonesian *bahwa*; en learners shift time words.
- **Teach and prove:** reported-message tasks; mastery = correct reported speech in mediation.
- **Sources:** TD [I]

### `time-clauses`
- **Form:** *masa*/*semasa*, *sebelum*, *lepas*/*selepas*, *sejak*, *sampai*/*hingga*, *sambil* [I].
- **Use:** time relations by conjunction only.
- **Pitfalls:** *sambil* used with two subjects (it needs one).
- **Teach and prove:** story-sequencing; mastery = varied time clauses in a narrative.
- **Sources:** TD [I]

### `concession-and-condition`
- **Form:** *walaupun*, *biarpun*, *kalau tak*, *sekiranya*, *seandainya* [I].
- **Use:** concession and hypothesis; unreal conditions continue in `hypothetical-and-counterfactual`.
- **Pitfalls:** *walaupun* plus *tetapi* doubling (en-style "although ... but"; common in learners and accepted in speech [I] (verify)).
- **Teach and prove:** argument tasks; mastery = correct concession in writing.
- **Sources:** TD [I]

### `reciprocal-and-rhyming-doubles`
- **Form:** affixed reciprocal doubles; *ber-...-an* for reciprocal or simultaneous action (the *bersalaman*, *berpelukan* type); rhyming doubles; partial doubles (prefix of the base) [I].
- **Use:** each other; doing together; "all sorts of"; lexical partial doubles in nature words.
- **Pitfalls:** splitting the affix wrongly; reading *ber-...-an* as a noun in *-an*.
- **Teach and prove:** recognition first; mastery = understanding in reading, plus one productive reciprocal form in a description task.
- **Sources:** TD [I]

### `quantifiers`
- **Form:** *semua*, *setiap*, *tiap-tiap*, *beberapa*, *sebahagian*, *segala*, *para* [I].
- **Use:** *para* is human plural before titles and roles; *segala* formal.
- **Pitfalls:** doubling after a quantifier.
- **Teach and prove:** gap items; mastery = no doubling after quantifiers.
- **Sources:** TD [I]

### `se-prefix-uses`
- **Form:** *se-* with adjectives (as ... as), with nouns (the same), with verbs (as soon as); *se-...-nya* frames [I].
- **Use:** compact comparison and timing.
- **Pitfalls:** confusion with *se-* (one) on classifiers.
- **Teach and prove:** sort the four meanings; mastery = correct reading.
- **Sources:** TD [I]

### `nya-exclamations-and-topics`
- **Form:** adjective plus *-nya* for exclamations; noun plus *-nya* as topic pointer [I].
- **Use:** very frequent in speech; discourse use.
- **Pitfalls:** reading as possessive.
- **Teach and prove:** listening for the exclamation; mastery = recognition and use in reactions.
- **Sources:** TD [I]; usage [I]

### `guessing-and-advice-words`
- **Form:** *mungkin*, *agaknya*, *kot*, *patut*, *mesti* (epistemic), *boleh jadi* [I].
- **Use:** epistemic vs deontic *mesti*.
- **Pitfalls:** reading epistemic *mesti* as obligation.
- **Teach and prove:** advice and guessing dialogues; mastery = correct reading of *mesti* in context.
- **Sources:** TD [I]

### `pronoun-clitics-ku-mu`
- **Form:** *ku-*, *-ku*, *kau-*, *-mu* [I].
- **Use:** songs, drama, literature; sounds literary in conversation; recognition only.
- **Pitfalls:** producing them in conversation (sounds poetic).
- **Teach and prove:** song-lyric recognition (two-line limit); mastery = correct reading in lyrics.
- **Sources:** TD [I]; recognition *(judgement)*

### `work-and-study-vocab`
- **Form:** jobs, offices, applications, schools, universities. **Size:** ~120; band 2,001–3,000.
- **Use:** The map's scope: Jobs, offices, applications, schools and universities. Serves `cando.b1.vocabulary`, `cando.b1.reading`.
- **Pitfalls:** What each word entry must carry so learners avoid the classifier, *e*, spoken–written and Indonesian traps: formal vs spoken pair; English loan.
- **Teach and prove:** job-application tasks; mastery = writing a short application message.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `technology-internet-vocab`
- **Form:** devices, apps, online services. **Size:** ~80; band 2,001–3,000.
- **Use:** The map's scope: Devices, apps and online services, with the English loans and their Malay spelling. Serves `cando.b1.vocabulary`, `cando.b1.online`.
- **Pitfalls:** What each word entry must carry so learners avoid the classifier, *e*, spoken–written and Indonesian traps: DBP Malay term vs the English loan people actually use; both accepted.
- **Teach and prove:** troubleshooting dialogues; mastery = describing a tech problem.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `housing-vocab`
- **Form:** renting, rooms, deposits, utilities, neighbours. **Size:** ~60; band 2,001–3,000.
- **Use:** The map's scope: Renting, rooms for rent, deposits, utilities and neighbours. Serves `cando.b1.vocabulary`.
- **Pitfalls:** What each word entry must carry so learners avoid the classifier, *e*, spoken–written and Indonesian traps: abbreviations in rental ads.
- **Teach and prove:** reading listings; mastery = rental enquiry.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `everyday-admin-vocab`
- **Form:** MyKad, permits, banks, forms, official letters. **Size:** ~80; band 2,001–3,000.
- **Use:** The map's scope: Identity cards, permits, banks, forms and official letters. Serves `cando.b1.vocabulary`, `cando.b1.reading`.
- **Pitfalls:** What each word entry must carry so learners avoid the classifier, *e*, spoken–written and Indonesian traps: formal-letter usage.
- **Teach and prove:** form and letter reading; mastery = completing a form and understanding a notice.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `false-friends`
- **Form:** words resembling words in the learner's language with different meaning, keyed by native language (en loans that shifted; Indonesian–Malay pairs for id-literate learners). **Size:** ~30 per native language.
- **Use:** The map's scope: Words that look like words in the learner's language but differ in meaning, keyed by native language. Serves `cando.b1.vocabulary`.
- **Pitfalls:** What each word entry must carry so learners avoid the classifier, *e*, spoken–written and Indonesian traps: native-language key; verified pair only (map §5: each pair checked by two independent AI reviewers; unresolved pairs logged).
- **Teach and prove:** contrast cards; mastery = correct meaning choice.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]; contrast notes, map §5 [V-doc]

### `root-word-families`
- **Form:** a root and its affixed family. **Size:** ~100 families.
- **Use:** The map's scope: One root and its family (to learn, to teach, student, lesson), to guess unknown words from affixes. Serves `cando.b1.vocabulary`, `cando.b1.reading`.
- **Pitfalls:** What each word entry must carry so learners avoid the classifier, *e*, spoken–written and Indonesian traps: MALINDO Morph or Malaya analysis (`frequency/ms.md`).
- **Teach and prove:** guess-the-meaning tasks; mastery = correct guesses for unseen family members.
- **Sources:** TD [I]; MAL [V, secondary]

### `connected-speech-reductions`
- **Form:** contracted spoken forms beyond the A1 spoken pairs: *takpe*, *pastu*, *pe* for *apa*, *mende* [I]. *camni*, *camtu* (`place-and-manner-demonstratives`) and *je* (`spoken-and-written-pairs`) are A1 prerequisites, not new here.
- **Use:** The map's scope: Recognising the contracted forms of fast speech beyond the A1 spoken pairs (takpe, pastu, pe for apa, mende); camni, camtu and je are A1 prerequisites, not new here; production of full or contracted forms accepted; recognition only.
- **Pitfalls:** not linking contracted forms to the full words in listening; contracted forms in formal tasks are register slips, although accepted in speech [I].
- **Teach and prove:** listening with tap-to-expand. Scoring: recognition only; full or contracted production accepted. Card: contracted form with the full form label. Full notes: `phonology/ms.md`.
- **Sources:** Usage [I]; placement *(judgement)*

### `particle-intonation`
- **Form:** pitch with *lah*, *kan*, *eh*, tags; pitch changes the attitude [I].
- **Use:** The map's scope: The pitch that goes with lah, kan, eh and question tags, which changes their meaning.
- **Pitfalls:** zh-Hans learners transfer Mandarin particle tones (partial fit).
- **Teach and prove:** Scoring: feedback only. Card: two pitch versions with attitude labels. Full notes: `phonology/ms.md`.
- **Sources:** AHO [I]

### `discourse-particles`
- **Form:** Frame (labels): *kan*, *pun*, *je*, *kot*, *eh*, *tau*, *la*, *ke* [I].
- **Use:** almost every spoken turn.
- **Pitfalls:** Register boundary: spoken and chat; formal writing uses only *-lah*, *-kah*, *-pun*.
- **Teach and prove:** Mastery: correct attitude reading in clips; appropriate use of three particles.
- **Sources:** Usage [I]; AHO [I]

### `spoken-fillers`
- **Form:** Frame (labels): *apa nama*, *macam*, *tu lah* [I].
- **Use:** buying time.
- **Pitfalls:** Register boundary: casual speech.
- **Teach and prove:** Mastery: natural hesitation in speaking tasks (feedback, not scored).
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]; usage [I]

### `idioms`
- **Form:** Frame (labels): high-frequency *simpulan bahasa* as wholes.
- **Use:** everyday speech and media.
- **Pitfalls:** Register boundary: some sound old-fashioned; tagged.
- **Teach and prove:** Mastery: meaning recognition in clips; two used in writing.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]; DBP [I]

### `sequencing-a-story`
- **Form:** Frame (labels): time clauses, *mula-mula*, *akhirnya*.
- **Use:** retelling a film or event.
- **Pitfalls:** marking every event with *dah*/*sudah* as if it were a tense (`time-words-not-tense`), where one time word sets the frame [I]. Register boundary: none.
- **Teach and prove:** Mastery: an ordered retelling.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `expressing-opinion`
- **Form:** Frame (labels): *rasa*, *fikir*, *pada pendapat saya* (formal).
- **Use:** giving and asking opinions.
- **Pitfalls:** Register boundary: softened opinions preferred (`polite-disagreement`).
- **Teach and prove:** Mastery: opinion with reason.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `cause-and-consequence`
- **Form:** Frame (labels): *sebab*, *kerana*, *jadi*, *oleh itu*, *sampai*.
- **Use:** explaining why.
- **Pitfalls:** Register boundary: *oleh itu* written.
- **Teach and prove:** Mastery: cause-effect paragraph.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `complaints-and-problems`
- **Form:** Frame (labels): *kena* passive for what went wrong; polite request for a fix.
- **Use:** shops, offices, rentals.
- **Pitfalls:** Register boundary: indirectness and titles; anger is face-threatening [I].
- **Teach and prove:** Mastery: complaint role-play resolved politely.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `hopes-plans-ambitions`
- **Form:** Frame (labels): *harap*, *nak*, *cadang*, *impian*; *semoga* and *moga-moga* for wishing (the optative of G23), as in greetings cards and farewells [I].
- **Use:** future plans and wishes.
- **Pitfalls:** Register boundary: *semoga* is neutral to formal; *harap* everywhere.
- **Teach and prove:** Mastery: describing plans with conditions, and one wish with *semoga* in a message task.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `online-comments-and-replies`
- **Form:** Frame (labels): opinion frames, clarification questions.
- **Use:** commenting and replying.
- **Pitfalls:** Register boundary: 3R topics excluded from practice items (brief §6).
- **Teach and prove:** Mastery: reply thread of three turns.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `summarising-a-short-text`
- **Form:** Frame (labels): reporting frames, *secara ringkas* (formal).
- **Use:** passing on a short text.
- **Pitfalls:** Register boundary: summaries default to neutral written style.
- **Teach and prove:** Mastery: accurate short summary.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `checking-understanding`
- **Form:** Frame (labels): repeat-back with *kan*, *maksudnya*, asking for repetition.
- **Use:** confirming details.
- **Pitfalls:** asking for repetition with a bare *kamu* or *awak* to an older listener (`address-terms`) [I]. Register boundary: none.
- **Teach and prove:** Mastery: clarification sequence in a phone-call simulation.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `informal-go-between`
- **Form:** Frame (labels): reported speech with titles.
- **Use:** relaying between two people.
- **Pitfalls:** Register boundary: adjust address terms for each listener.
- **Teach and prove:** Mastery: relay task with correct address.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `formal-register`
- **Form:** Frame (labels): *tuan*, *puan*, *anda*, written *-kah* and *-lah*, letter layout.
- **Use:** formal emails and letters.
- **Pitfalls:** Register boundary: no spoken forms.
- **Teach and prove:** Mastery: a formal email.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]; DBP [I]

### `code-switching-with-english`
- **Form:** Frame (labels): recognition of English insertions.
- **Use:** mixed Malay–English speech and posts.
- **Pitfalls:** Register boundary: acceptable in casual speech, not in formal writing; English tokens are excluded from the Malay frequency ranking (`frequency/ms.md`).
- **Teach and prove:** Mastery: following mixed clips; not inserting English in formal tasks.
- **Sources:** Usage [I]

### `honorifics-in-the-news`
- **Form:** Frame (labels): *Datuk*, *Dato' Seri*, *Tan Sri*, *Tun*, *Yang Berhormat*, *Tuanku* (recognition); *beliau* for a respected third person: a minister, teacher or elder (production in formal tasks) [I].
- **Use:** news reports and formal talk about respected people.
- **Pitfalls:** Register boundary: titles used in full in formal contexts; *beliau* never for oneself or for the listener, and *dia* is the neutral alternative in casual speech.
- **Teach and prove:** Mastery: identifying title rank and holder type in news (recognition); *beliau* used correctly in one short formal report about a named respected person (production).
- **Sources:** Usage [I]

### `indirect-questions-sama-ada`
- **Form:** *sama ada* ... *atau tidak* (whether); question words inside a longer clause with no inversion [I].
- **Use:** asking politely and reporting questions; *sama ada* also means either ... or.
- **Pitfalls:** en learners translate "if" as *kalau* for whether.
- **Teach and prove:** reporting questions in mediation; mastery = correct whether-clauses.
- **Sources:** TD [I]

### `yang-clefts-and-fronting`
- **Form:** noun or pronoun plus *yang* plus predicate (cleft); *-lah* on a fronted word; predicate-first order in writing and speeches [I].
- **Use:** contrastive focus (it was X who); answers to *siapa* questions naturally take the cleft [I].
- **Pitfalls:** missing *yang* in focus answers.
- **Teach and prove:** answering who-questions with focus; mastery = cleft used where focus is needed.
- **Sources:** TD [I]; MM [I]

### `compound-words`
- **Form:** compounds written apart; a fixed list written as one word; with a prefix and suffix around a compound it is joined; doubling of compounds repeats the first part only [I] (DBP rules, verify).
- **Use:** spelling and morphology.
- **Pitfalls:** joining compounds that are written apart; doubling the whole compound.
- **Teach and prove:** spelling tasks with a DBP-checked list; mastery = 90% in written tasks.
- **Sources:** TD [I]; DBP [I]

### `birth-order-kin-titles`
- **Form:** *sulung*, *tengah*, *bongsu*; birth-order titles (*along*, *angah*, *alang*, *uda*, *usu* and regional sets); in-laws and extended kin (*mentua*, *ipar*, *menantu*, *besan*, *sepupu*) [I]. Size: ~30; pinned by hand (`frequency/ms.md`).
- **Use:** The map's scope: sulung, tengah and bongsu, the birth-order titles of Malay families (along, angah, alang, uda, usu and regional variants), and in-law and extended kin (mentua, ipar, menantu, besan, sepupu). Serves `cando.b1.vocabulary`, `cando.b1.interaction`.
- **Pitfalls:** What each word entry must carry so learners avoid the classifier, *e*, spoken–written and Indonesian traps: region and whether it is used as an address term; Chinese- and Indian-Malaysian kin terms heard in Malay conversation are recognition items *(judgement)*.
- **Teach and prove:** family stories; mastery = recognition plus correct address of an in-law in role-play.
- **Sources:** AHO [I]; usage [I]

## B2

### `stacked-affixes`
- **Form:** words with two or more affix layers (negated abstract nouns, double-affixed passives) [I].
- **Use:** reading news and reports; parse outside-in to the root.
- **Pitfalls:** stopping at the first layer.
- **Teach and prove:** parsing drills with the analyser's output as the key (`frequency/ms.md`); mastery = correct root and meaning for unseen stacked words.
- **Sources:** TD [I]; MAL [V, secondary]

### `formal-copulas`
- **Form:** *adalah* (before adjectives, phrases), *ialah* (before nouns, definitions) [I] (TD rule; usage overlaps).
- **Use:** formal writing and broadcast; production from B2 *(judgement)*.
- **Pitfalls:** copula before adjectives in speech; the *adalah*/*ialah* distinction.
- **Teach and prove:** definition and report writing; mastery = correct use in formal tasks and absence in casual ones.
- **Sources:** TD [I]

### `nominal-style`
- **Form:** *peN-...-an*, *ke-...-an* nominalisations in place of clauses [I].
- **Use:** news and reports.
- **Pitfalls:** over-nominalising informal writing.
- **Teach and prove:** paraphrase both ways; mastery = unpacking nominal sentences correctly.
- **Sources:** TD [I]

### `formal-clause-linking`
- **Form:** *sedangkan*, *manakala*, *sementara*, *sekalipun*, *meskipun*, *seolah-olah*, *agar*, *supaya* [I].
- **Use:** formal writing.
- **Pitfalls:** *manakala* (whereas) misread as when.
- **Teach and prove:** essay linking; mastery = varied linking in a formal text.
- **Sources:** TD [I]

### `written-focus-particles`
- **Form:** *-lah*, *-kah*, *-tah*, *-pun*; *pun* joined in a fixed set of conjunctions, apart elsewhere [I] (DBP rule, verify list).
- **Use:** written focus and question marking.
- **Pitfalls:** joining *pun* everywhere.
- **Teach and prove:** spelling and placement tasks; mastery = correct written use.
- **Sources:** TD [I]; DBP [I]

### `choosing-the-voice`
- **Form:** active, *di-*, object-focus, *ter-*, *kena* [I].
- **Use:** topic continuity in news; *kena* adds adversity in speech.
- **Pitfalls:** English-style active chains.
- **Teach and prove:** rewrite tasks keeping the topic first; mastery = appropriate voice choice in a report.
- **Sources:** TD [I]

### `large-numbers-and-figures`
- **Form:** *ribu*, *juta*, *bilion*, *peratus*, *perpuluhan* (read as "point"); approximatives *puluhan*, *ratusan*, *ribuan*, *jutaan* (and *berjuta-juta*) for tens, hundreds, thousands, millions of [I]. Malaysia writes a decimal point and a thousands comma (prices of the RM2.50 type); Indonesian sources reverse this (recognition) [I].
- **Use:** news figures read aloud; the approximatives in almost every report of crowds, cases and losses.
- **Pitfalls:** misreading the decimal separator in Indonesian material; reading *ribuan* as an exact thousand.
- **Teach and prove:** news-figure dictation; mastery = correct listening and reading of figures and approximatives. DBP confirmation of news practice stays in the open items below as a check, not an open rule.
- **Sources:** DBP [I]

### `hedging-adverbs`
- **Form:** *barangkali*, *kemungkinan besar*, *seakan-akan*, *kononnya* [I].
- **Use:** hedging and hearsay (*kononnya* signals doubt about a claim).
- **Pitfalls:** neutral reading of *kononnya*.
- **Teach and prove:** news-reading tasks; mastery = correct stance reading.
- **Sources:** TD [I]

### `news-and-media-vocab`
- **Form:** broadcast and press vocabulary. **Size:** ~150; band 3,001–5,000.
- **Use:** The map's scope: Broadcast and press vocabulary and the wording of news reports. Serves `cando.b2.vocabulary`, `cando.b2.listening`.
- **Pitfalls:** What each word entry must carry so learners avoid the classifier, *e*, spoken–written and Indonesian traps: frequency in the written profile (Leipzig, once cleared) as well as the spoken rank.
- **Teach and prove:** news-clip tasks; mastery = gist and detail of a news item.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `society-politics-vocab`
- **Form:** federal and state institutions, parties, elections. **Size:** ~120; band 3,001–5,000.
- **Use:** The map's scope: Federal and state institutions, parties, elections and social questions. Serves `cando.b2.vocabulary`, `cando.b2.reading`.
- **Pitfalls:** What each word entry must carry so learners avoid the classifier, *e*, spoken–written and Indonesian traps: neutral wording; 3R items flagged never-auto (brief §6).
- **Teach and prove:** reading neutral explainers only; mastery = understanding an election report.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `business-and-economy-vocab`
- **Form:** companies, markets, finance, trade. **Size:** ~120; band 3,001–5,000.
- **Use:** The map's scope: Companies, jobs market, prices, finance and trade. Serves `cando.b2.vocabulary`.
- **Pitfalls:** What each word entry must carry so learners avoid the classifier, *e*, spoken–written and Indonesian traps: English loan vs DBP term.
- **Teach and prove:** business-news tasks; mastery = summarising a business story.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `science-environment-vocab`
- **Form:** climate, haze, floods, energy, health research. **Size:** ~120; band 3,001–5,000.
- **Use:** The map's scope: Climate, haze, floods, energy and health research in the news. Serves `cando.b2.vocabulary`.
- **Pitfalls:** What each word entry must carry so learners avoid the classifier, *e*, spoken–written and Indonesian traps: DBP term.
- **Teach and prove:** explainer reading; mastery = explaining an environmental issue.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `arts-culture-vocab`
- **Form:** film, drama, music, literature, reviews. **Size:** ~100; band 3,001–5,000.
- **Use:** The map's scope: Film, drama, music, literature and reviews. Serves `cando.b2.vocabulary`.
- **Pitfalls:** What each word entry must carry so learners avoid the classifier, *e*, spoken–written and Indonesian traps: genre labels.
- **Teach and prove:** review writing; mastery = a short review.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `word-building`
- **Form:** productive use of affixes. **Size:** n/a (skill).
- **Use:** The map's scope: Using affixes to understand and form words never seen before. Serves `cando.b2.vocabulary`.
- **Pitfalls:** What each word entry must carry so learners avoid the classifier, *e*, spoken–written and Indonesian traps: n/a; uses the analyser.
- **Teach and prove:** form-and-check tasks; mastery = correct formation of attested words from roots.
- **Sources:** TD [I]

### `contrastive-emphasis`
- **Form:** moving prominence plus particles and *pun* for contrast or correction [I].
- **Use:** The map's scope: Moving the prominence and using particles and pun to contrast or correct.
- **Pitfalls:** en learners put strong stress on one word, English style, instead of moving phrase prominence and using particles and *pun* [I].
- **Teach and prove:** correction dialogues. Scoring: feedback only. Card: two emphasis versions. Full notes: `phonology/ms.md`.
- **Sources:** AHO [I]

### `broadcast-pronunciation`
- **Form:** news-reader speech: fuller vowels, clear finals [I].
- **Use:** The map's scope: The careful speech of news readers (fuller vowels, clear finals), understood and optionally produced.
- **Pitfalls:** treating news-reader speech as the only correct norm and over-articulating in casual speech; it is optional in production (map B2 placement) [I].
- **Teach and prove:** listening to RTM and Bernama clips (brief §3). Scoring: optional; never required. Card: broadcast vs casual audio. Full notes: `phonology/ms.md`.
- **Sources:** AHO [I]; usage [I]

### `argument-connectors`
- **Form:** Frame (labels): *selain itu*, *tambahan pula*, *namun*, *walau bagaimanapun*, *sebaliknya*, *oleh itu*, *kesimpulannya*.
- **Use:** argued speech and essays.
- **Pitfalls:** Register boundary: formal; *tapi* and *pastu* are spoken and marked as register slips in essays.
- **Teach and prove:** Mastery: an argued essay of ≥200 words using connectors of at least four functions (adding, contrasting, conceding, concluding); AI judge scores coherence and register ≥3 of 4.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `concession-and-opposition`
- **Form:** Frame (labels): *memang* ... *namun*, *walaupun begitu*, *sebaliknya*, *bukan* ... *tetapi*.
- **Use:** conceding a point, then countering it.
- **Pitfalls:** Register boundary: soft concession before the counter is the Malaysian norm [I]; a bare counter sounds abrupt.
- **Teach and prove:** Mastery: a balanced argument (≥150 words or 3 spoken turns) with one concession and one counter; AI judge scores coherence and politeness ≥3 of 4.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `facilitating-a-discussion`
- **Form:** Frame (labels): inviting views with titles and names, *apa pendapat*-type question frames, building on what someone said.
- **Use:** a small group discussion the learner runs.
- **Pitfalls:** Register boundary: seniority shapes turn order; invite elders first [I].
- **Teach and prove:** Mastery: a facilitation simulation with three AI participants over ≥6 turns: every participant invited at least once and one contribution built on; AI judge scores interaction and register ≥3 of 4.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `hedging-and-nuance`
- **Form:** Frame (labels): modal words (*mungkin*, *agaknya*), hedging adverbs (`hedging-adverbs`), *rasanya*, casual *kot*.
- **Use:** softening a claim.
- **Pitfalls:** Register boundary: *kot* is casual only; formal hedges are *barangkali* and *kemungkinan besar*.
- **Teach and prove:** Mastery: one hedged opinion in speech and one in writing (each ≥3 sentences), with a hedge matched to the register; AI judge scores register and accuracy ≥3 of 4.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `online-collaboration`
- **Form:** Frame (labels): linking to others' posts (referring back by name), asking for clarification, proposing a next step, closing a misunderstanding.
- **Use:** a group project in a chat or shared document.
- **Pitfalls:** Register boundary: semi-formal; *awak* and *korang* only if the group uses them; no chat spellings in shared documents.
- **Teach and prove:** Mastery: a simulated collaboration thread with two AI members over ≥5 posts: links to a previous post twice and resolves one planted misunderstanding; AI judge scores interaction and register ≥3 of 4.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `polite-disagreement`
- **Form:** Frame (labels): agree-then-qualify frames, *mungkin*, *rasanya*, titles, *maaf* before a correction.
- **Use:** disagreeing without loss of face, face to face and in comment threads.
- **Pitfalls:** Register boundary: direct contradiction of elders is avoided [I]; online the same softening holds in public threads.
- **Teach and prove:** Mastery: a disagreement role-play (≥4 turns) and one public comment reply; AI judge rates both polite and clear ≥3 of 4 (serves `cando.b2.online`).
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]; usage [I]

### `reformulating`
- **Form:** Frame (labels): *maksud* frames, *dengan kata lain*, *iaitu*, *atau lebih tepat*.
- **Use:** clarifying what you or someone else meant.
- **Pitfalls:** sliding from formal into spoken forms in the middle of a reformulation (`spoken-and-written-pairs`) [I]. Register boundary: none beyond matching formality.
- **Teach and prove:** Mastery: a reformulation task: three given statements restated two ways each without meaning loss; AI judge scores accuracy ≥3 of 4 on ≥5 of 6.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `relaying-detailed-arguments`
- **Form:** Frame (labels): reporting verbs (*menyatakan*, *menegaskan*, *mendakwa*), nominal style, *menurut*.
- **Use:** passing on a complex argument to someone who did not read or hear it.
- **Pitfalls:** Register boundary: written mediation is formal; spoken relay may be neutral.
- **Teach and prove:** Mastery: an accurate relay (≥150 words) of a two-sided text: both sides and their main reasons present, no added opinion; AI judge scores mediation and accuracy ≥3 of 4.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `structuring-an-argument`
- **Form:** Frame (labels): opening (*pertama*, *pada pendapat*), development (*seterusnya*, *di samping itu*), closing (*kesimpulannya*).
- **Use:** a short speech or essay.
- **Pitfalls:** Register boundary: formal; the speech version opens with greetings by title (`genre-conventions` extends this at C2).
- **Teach and prove:** Mastery: a structured talk of ≥2 minutes or an essay of ≥250 words with clear opening, two developed points and a conclusion; AI judge scores structure and coherence ≥3 of 4.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `verb-noun-collocations`
- **Form:** Frame (labels): fixed verb–noun pairs of the *membuat keputusan*, *mengambil tindakan*, *memberi perhatian* type.
- **Use:** formal writing and reports.
- **Pitfalls:** Register boundary: formal; spoken equivalents (*buat*, *ambil*) accepted in speech only.
- **Teach and prove:** Mastery: a report of ≥150 words with ≥5 correct collocations from the written profile (`frequency/ms.md`); ≥80% of attempted collocations correct.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]; DBP [I]

### `professional-writing-register`
- **Form:** Frame (labels): formal copulas, nominal style, formal address.
- **Use:** reports, minutes, work emails.
- **Pitfalls:** Register boundary: no spoken forms; English terms only where the workplace uses them.
- **Teach and prove:** Mastery: minutes or report.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `colloquial-malaysian-malay`
- **Form:** Frame (labels): *best*, *lepak*, *member*, *terer*, *gempak*, *sembang*.
- **Use:** youth and street speech.
- **Pitfalls:** Register boundary: casual; dates quickly.
- **Teach and prove:** Mastery: recognition in clips; appropriate use with peers.
- **Sources:** Usage [I]

### `singapore-and-brunei-malay`
- **Form:** Frame (labels): *sebutan baku* pronunciation, Brunei titles and words.
- **Use:** Singapore and Brunei material.
- **Pitfalls:** Register boundary: recognition; accepted in answers.
- **Teach and prove:** Mastery: following Singapore news clips.
- **Sources:** Usage [I]

### `hypothetical-and-counterfactual`
- **Form:** *seandainya*, *andai kata*, *kalaulah*, *kalau tidak kerana*; result with *tentu*, *mesti*, *dah*/*sudah* [I].
- **Use:** unreal present and past; the verb never changes; *dah* in the result signals what would already have happened [I].
- **Pitfalls:** es, fr, pt-BR learners look for a conditional verb form; en learners add *akan* everywhere.
- **Teach and prove:** "what if" discussions; mastery = understood and produced unreal conditions in argument.
- **Sources:** TD [I]

### `loan-affixes`
- **Form:** *-wan*, *-wati*, *-man*, *maha-*, *pra-*, *pasca-*, *anti-*, *-isme*, *-is*, *-iah*, *-wi* [I].
- **Use:** news and academic words; joined to the base in writing.
- **Pitfalls:** writing them apart or hyphenated.
- **Teach and prove:** word-guessing with known bases; mastery = correct meaning and spelling.
- **Sources:** TD [I]; DBP [I]

## C1

### `classical-sentence-markers`
- **Form:** *maka*, *adapun*, *hatta*, *syahdan* [I].
- **Use:** old texts, ceremonial speech, parody; recognition only.
- **Pitfalls:** reading *maka* as "so" everywhere.
- **Teach and prove:** excerpt reading with glosses; mastery = recognition.
- **Sources:** AHO [I]

### `legal-and-official-formulas`
- **Form:** *dengan ini*, *hendaklah*, *tertakluk kepada* [I].
- **Use:** notices, contracts, laws.
- **Pitfalls:** reading *hendaklah* as wanting.
- **Teach and prove:** notice and contract reading; mastery = correct obligation reading, plus productive *hendaklah* and *dengan ini* in one formal notice of ≥80 words scored by the AI judge for accuracy of affixation and voice (serves `cando.c1.grammar`).
- **Sources:** DBP [I]

### `ellipsis-in-speech`
- **Form:** dropped objects, affixes and several elements at once in fast conversation [I]. Simple subject drop is A1 recognition (`personal-pronouns`).
- **Use:** fast conversation; pro-drop is pervasive in speech, and at C1 the learner must track referents across many turns with several elements missing.
- **Pitfalls:** misidentifying the dropped referent; over-filling pronouns in own speech so it sounds stilted.
- **Teach and prove:** "who did what" listening tasks; mastery = correct recovery on ≥80% of items over two clips, plus natural ellipsis in one extended role-play scored by the AI judge for accuracy (serves `cando.c1.grammar`).
- **Sources:** Usage [I]

### `academic-lexicon`
- **Form:** university and specialist vocabulary; DBP terminology. **Size:** ~600; band 5,001–8,000.
- **Use:** The map's scope: The vocabulary of university and specialist texts. Serves `cando.c1.vocabulary`, `cando.c1.reading`.
- **Pitfalls:** What each word entry must carry so learners avoid the classifier, *e*, spoken–written and Indonesian traps: DBP term and English equivalent.
- **Teach and prove:** academic reading; mastery = specialist article comprehension.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]; DBP terminology [I]

### `proverbs-and-references`
- **Form:** *peribahasa*, *pantun* (pembayang and maksud lines). **Size:** ~150 items.
- **Use:** The map's scope: Peribahasa and the pantun quatrain, used in speeches, weddings and adverts. Serves `cando.c1.vocabulary`, `cando.c1.listening`.
- **Pitfalls:** What each word entry must carry so learners avoid the classifier, *e*, spoken–written and Indonesian traps: traditional, public-domain source cited (content-sources §7).
- **Teach and prove:** daily pantun card; mastery = explaining a proverb's use.
- **Sources:** AHO [I]

### `synonym-precision`
- **Form:** near-synonyms of different origin and register. **Size:** ~200 sets.
- **Use:** The map's scope: Choosing between near-synonyms of different origin and register. Serves `cando.c1.vocabulary`, `cando.c1.writing`.
- **Pitfalls:** What each word entry must carry so learners avoid the classifier, *e*, spoken–written and Indonesian traps: register and origin layer.
- **Teach and prove:** choice tasks; mastery = correct choice in context.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `loanword-layers`
- **Form:** Sanskrit, Arabic, Persian, Portuguese, Dutch, Chinese, Tamil, English layers [I]. Size: n/a (awareness).
- **Use:** The map's scope: Sanskrit, Arabic, Persian, Portuguese, Dutch, Chinese, Tamil and English layers and the register each carries. Serves `cando.c1.vocabulary`, `cando.c1.reading`.
- **Pitfalls:** What each word entry must carry so learners avoid the classifier, *e*, spoken–written and Indonesian traps: etymology label verified per word (map §5 hi, pt-BR notes say verify).
- **Teach and prove:** origin-sorting; mastery = register inference from origin.
- **Sources:** AHO [I]

### `expressive-intonation`
- **Form:** surprise, irony, impatience, warmth [I].
- **Use:** The map's scope: Intonation for surprise, irony, impatience and warmth.
- **Pitfalls:** flat or English-patterned contours heard as irritation or irony; zh-Hans learners carry Mandarin pitch habits onto particles (map §5) [I].
- **Teach and prove:** drama clips. Scoring: feedback only. Card: paired attitudes. Full notes: `phonology/ms.md`.
- **Sources:** AHO [I]

### `dialect-phonology-recognition`
- **Form:** Kelantan, Terengganu, Kedah, Negeri Sembilan, Sarawak, Sabah sound features (final vowel changes, final consonant changes) [I].
- **Use:** The map's scope: Recognising the sound features of Kelantan, Terengganu, Kedah, Negeri Sembilan, Sarawak and Sabah speech; recognition only.
- **Pitfalls:** taking regional vowel and final-consonant changes for different words or for errors [I].
- **Teach and prove:** subtitled regional clips (feed rule C1). Scoring: recognition only; regional features never marked wrong. Card: feature label with an audio sample. Full notes: `phonology/ms.md`.
- **Sources:** AHO [I]

### `debate-and-persuasion`
- **Form:** Frame (labels): rebuttal frames built on *tidak bersetuju* and *hujah* (by label), concession-then-rebut, floor-holding fillers.
- **Use:** a structured debate or persuasive talk.
- **Pitfalls:** Register boundary: formal; 3R topics (race, religion, royalty) excluded from practice.
- **Teach and prove:** Mastery: a debate simulation with an AI opponent over ≥6 turns: two rebuttals and one held turn; AI judge scores argument, interaction and register ≥3 of 4.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `explaining-cultural-references`
- **Form:** Frame (labels): festivals, open houses, *adat*, *kenduri*; explaining-by-comparison frames.
- **Use:** explaining a custom or reference to an outsider.
- **Pitfalls:** Register boundary: respect for all communities; never ranking practices.
- **Teach and prove:** Mastery: an explanation task (≥150 words or 2 minutes) of one custom for a named outsider audience; AI judge scores accuracy and mediation ≥3 of 4.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `idiomatic-fluency`
- **Form:** Frame (labels): high-frequency idioms (`idioms`) and colloquial phrases (`colloquial-malaysian-malay`).
- **Use:** natural conversation.
- **Pitfalls:** Register boundary: match the listener: idioms with peers, fewer with officials.
- **Teach and prove:** Mastery: three idioms or colloquial phrases used appropriately in a ≥6-turn role-play; AI judge scores naturalness and register ≥3 of 4.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `irony-and-understatement`
- **Form:** Frame (labels): intonation plus particles (*kan*, *la*), understatement frames.
- **Use:** comedy clips and social media.
- **Pitfalls:** Register boundary: never about faith or royalty in practice items.
- **Teach and prove:** Mastery: recognition: ≥80% correct on irony-vs-literal items over two clips; production: one ironic reply in a casual thread rated recognisable by the AI judge.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `steering-a-discussion`
- **Form:** Frame (labels): open questions, interim summaries (*setakat ini*), redirecting (*kembali kepada*).
- **Use:** chairing a meeting or panel.
- **Pitfalls:** Register boundary: formal; seniority respected when cutting in.
- **Teach and prove:** Mastery: a chairing simulation with three AI participants over ≥8 turns: two summaries and one redirect; AI judge scores interaction and register ≥3 of 4.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `storytelling-and-anecdote`
- **Form:** Frame (labels): timing, *-nya* exclamations (`nya-exclamations-and-topics`), time clauses, direct speech frames.
- **Use:** telling a story with effect.
- **Pitfalls:** stacking aspect words on every clause and losing the timing; ending without the reaction particles natives use (`discourse-particles`) [I]. Register boundary: none beyond the audience.
- **Teach and prove:** Mastery: a story of ≥2 minutes; AI judge scores coherence and effect ≥3 of 4 and sequence accuracy ≥3 of 4.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `synthesis-of-sources`
- **Form:** Frame (labels): *menurut*, *manakala*, *sebaliknya*, *kedua-dua sumber*.
- **Use:** combining several sources into one account.
- **Pitfalls:** Register boundary: formal; balanced outlets (brief §3.3).
- **Teach and prove:** Mastery: a synthesis text of ≥250 words from three sources: each source attributed and one contrast drawn; AI judge scores accuracy and mediation ≥3 of 4.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `wordplay-and-humour`
- **Form:** Frame (labels): recognising puns, double meanings and dialect humour.
- **Use:** comedy, puns and *loghat* jokes.
- **Pitfalls:** Register boundary: regional speech is never the butt of the joke in Okiri content (brief §6).
- **Teach and prove:** Mastery: explaining two jokes in the learner's own words; AI judge scores the explanation accurate ≥3 of 4 on both.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]; usage [I]

### `written-cohesion`
- **Form:** Frame (labels): reference words *tersebut*, *berkenaan*, *demikian*, *hal ini*, the topic *-nya*; paragraph connectors *selain itu*, *oleh itu*, *dengan itu*.
- **Use:** long texts: reports, essays, feature articles.
- **Pitfalls:** Register boundary: formal; *tersebut* and *berkenaan* are written-register and sound stiff in speech.
- **Teach and prove:** Mastery: one text of ≥300 words; AI judge scores cohesion and reference accuracy (each ≥3 of 4) with no ambiguous reference; two such texts on different days.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `register-switching`
- **Form:** Frame (labels): pronoun, particle and spoken–written choices.
- **Use:** moving between formal, neutral and colloquial within one exchange.
- **Pitfalls:** mixing levels inside one turn (*saya* with *aku*, written *-lah* with chat *la*) [I]. Register boundary: the core skill.
- **Teach and prove:** Mastery: register-shift role-play.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `online-tone-and-register`
- **Form:** Frame (labels): tone markers, particles, mixing with English, emoji, formal vs casual openings.
- **Use:** posts and replies for different audiences.
- **Pitfalls:** Register boundary: platform norms: a company page vs a friends' group.
- **Teach and prove:** Mastery: two versions of one post (≥60 words each) for two named audiences; AI judge scores register fit ≥3 of 4 on both.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `strong-language-awareness`
- **Form:** Frame (labels): recognition only; never taught for use; religious and ethnic slurs flagged as gravest [I].
- **Use:** recognising rude and offensive words and their strength.
- **Pitfalls:** Register boundary: never produced.
- **Teach and prove:** Mastery: strength ranking in recognition.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `literary-and-journalistic-register`
- **Form:** Frame (labels): nominal style, literary clitics (`pronoun-clitics-ku-mu`), journalistic reporting verbs.
- **Use:** literature and journalism.
- **Pitfalls:** Register boundary: recognition and analysis; production only in `genre-conventions`.
- **Teach and prove:** Mastery: register identification: ≥80% correct on passage-labelling items (literary, news, feature, opinion) over two sessions.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `royal-language`
- **Form:** Frame (labels): *bahasa istana* verbs and nouns (*santap*, *beradu*, *mangkat*, *bersemayam*, *titah*) and the pronoun *baginda* for a ruler (also used of the Prophet) [I].
- **Use:** news and ceremonies about the rulers.
- **Pitfalls:** Register boundary: recognition only; neutral and respectful; no satire (brief §6).
- **Teach and prove:** Mastery: correct reading in royal news: ≥80% on comprehension items over two royal news clips.
- **Sources:** AHO [I]

### `jawi-script-recognition`
- **Form:** Frame (labels): recognition of short known words; letters beyond Arabic labelled by name.
- **Use:** signs, religious texts, Brunei material.
- **Pitfalls:** Register boundary: no writing, no tracing *(judgement)*; font coverage to verify (brief §2.3).
- **Teach and prove:** Mastery: reading signs with known words.
- **Sources:** DBP [I]; recognition *(judgement)*

## C2

### `classical-malay-reading`
- **Form:** hikayat and court-chronicle syntax and vocabulary [I].
- **Use:** reading excerpts with support (public-domain texts, content-sources §7). Recognition only (FE-21 exemption).
- **Pitfalls:** modern readings of archaic words.
- **Teach and prove:** glossed excerpts; mastery = gist and key details (≥80% over two excerpts).
- **Sources:** AHO [I]

### `stylistic-choice`
- **Form:** voice, affix and order choices [I].
- **Use:** style and emphasis in writing.
- **Pitfalls:** monotone active style.
- **Teach and prove:** rewrite for effect; mastery = AI-judged appropriateness (rubric judge, no native rater).
- **Sources:** TD [I]

### `connotation-and-nuance`
- **Form:** connotation across synonyms and loan layers. **Size:** n/a.
- **Use:** The map's scope: Awareness of connotation across near-synonyms and loan layers. Serves `cando.c2.vocabulary`.
- **Pitfalls:** What each word entry must carry so learners avoid the classifier, *e*, spoken–written and Indonesian traps: connotation label.
- **Teach and prove:** choice and explanation; mastery = justified choices.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `rare-and-literary-lexicon`
- **Form:** literary, archaic, specialist words. **Size:** ~2,000+; band 8,001–12,000+.
- **Use:** The map's scope: Literary, archaic and specialist words. Serves `cando.c2.vocabulary`, `cando.c2.reading`.
- **Pitfalls:** What each word entry must carry so learners avoid the classifier, *e*, spoken–written and Indonesian traps: domain and period.
- **Teach and prove:** literary reading; mastery = comprehension with tools.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `prosody-for-precision`
- **Form:** fine prosodic distinctions [I].
- **Use:** The map's scope: Using prosody to make finer points of meaning clear.
- **Pitfalls:** relying on word stress for fine contrasts where Malay uses phrase prominence and particles (`even-stress`) [I].
- **Teach and prove:** speeches and drama. Scoring: feedback only. Card: none needed beyond C1. Full notes: `phonology/ms.md`.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `regional-accents`
- **Form:** regional Malay and Malay spoken by Chinese-, Indian-, Sabahan- and Sarawakian-Malaysians at natural speed [I].
- **Use:** The map's scope: Following regional Malay and Malay spoken by Chinese, Indian, Sabahan and Sarawakian Malaysians at natural speed; recognition only.
- **Pitfalls:** judging regional or community accents as wrong, or ranking them (brief §6); losing words in Malay spoken with Chinese or Indian substrate features [I].
- **Teach and prove:** varied speakers in the feed (brief §6: show every community). Scoring: recognition only. Card: accent labels, never caricature. Full notes: `phonology/ms.md`.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `allusion-and-wordplay`
- **Form:** Frame (labels): recognising and explaining an allusion.
- **Use:** allusions to pantun, films, songs and proverbs.
- **Pitfalls:** taking a *pantun* line or a film quotation literally (`proverbs-and-references`) [I]. Register boundary: none.
- **Teach and prove:** Mastery: explaining two allusions in clips or texts; AI judge scores accuracy ≥3 of 4 on both.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `building-consensus`
- **Form:** Frame (labels): summarising positions, proposing a compromise, checking agreement.
- **Use:** reaching agreement in a group (*musyawarah*).
- **Pitfalls:** Register boundary: formal; no participant shamed; elders consulted first [I].
- **Teach and prove:** Mastery: a consensus simulation with three AI participants holding different positions over ≥8 turns, ending in a stated compromise; AI judge scores mediation and interaction ≥3 of 4.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `explaining-how-a-text-works`
- **Form:** Frame (labels): analysis language: *nada*, *laras*, *sindiran*, *berat sebelah*.
- **Use:** analysing slant, register and irony in a text.
- **Pitfalls:** Register boundary: formal; neutral, no political verdicts.
- **Teach and prove:** Mastery: a text analysis of ≥250 words naming two features of slant or register with evidence; AI judge scores accuracy and mediation ≥3 of 4.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `fine-modification`
- **Form:** Frame (labels): hedges, quantifiers (*sebahagian besar*, *hampir semua*), degree adverbs, restrictive *hanya*/*cuma*.
- **Use:** precise qualification of a claim in speech.
- **Pitfalls:** hedging with casual *kot* in formal tasks (`hedging-and-nuance`) [I]. Register boundary: none beyond formality.
- **Teach and prove:** Mastery: a spoken explanation of ≥2 minutes in which ≥4 claims are qualified precisely; AI judge scores precision and range ≥3 of 4 (serves `cando.c2.speaking`, with `self-repair-and-restructuring`).
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `genre-conventions`
- **Form:** Frame (labels): genre openings and closings, including the formal speech opening that lists dignitaries by title [I].
- **Use:** speeches, reviews, formal letters.
- **Pitfalls:** spoken forms and particles in a written genre, and openings that skip the titles a formal speech expects [I]. Register boundary: genre-specific.
- **Teach and prove:** Mastery: two texts in different genres (≥200 words each) with correct opening and closing conventions; AI judge scores genre fit ≥3 of 4.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `managing-online-friction`
- **Form:** Frame (labels): de-escalation: acknowledging, apologising for misunderstanding, moving to a private channel.
- **Use:** a heated thread.
- **Pitfalls:** Register boundary: 3R excluded from practice.
- **Teach and prove:** Mastery: a simulated heated thread over ≥4 replies: tension reduced without conceding facts; AI judge scores tact and clarity ≥3 of 4.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `self-repair-and-restructuring`
- **Form:** Frame (labels): restarts, *maksud* frames, *atau lebih tepat*, restructuring around a missing word.
- **Use:** repair while speaking.
- **Pitfalls:** falling back on English to repair a sentence; common in Malaysian speech, but it does not show the skill this concept proves *(judgement)*. Register boundary: none.
- **Teach and prove:** Mastery: a ≥3-minute spoken task with ≥2 smooth repairs; AI judge scores fluency and precision ≥3 of 4 (serves `cando.c2.speaking` with `fine-modification`).
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `social-meaning-of-variation`
- **Form:** Frame (labels): analysis of who uses which form, where and why.
- **Use:** what dialect, mixing and the standard signal.
- **Pitfalls:** Register boundary: no ranking of varieties or communities.
- **Teach and prove:** Mastery: an explanation task (≥200 words) on two clips with different varieties; AI judge scores accuracy and neutrality ≥3 of 4.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `institutional-and-diplomatic-register`
- **Form:** Frame (labels): formal openings, titles in full, royal language (`royal-language`), *dengan hormatnya*-type letter frames.
- **Use:** institutions, ceremonies, diplomacy.
- **Pitfalls:** Register boundary: formal; every title in its correct form.
- **Teach and prove:** Mastery: one ceremonial text (speech opening or official letter, ≥200 words) with titles in correct form; AI judge scores register ≥3 of 4 with no title error.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

### `cross-cultural-mediation`
- **Form:** Frame (labels): explaining norms, words and expectations.
- **Use:** mediating between Malaysia's communities and between Malaysia and Indonesia.
- **Pitfalls:** Register boundary: neutral, never ranking.
- **Teach and prove:** Mastery: mediation task.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]

---

## Open questions and owner decisions

1. **No human review.** Every form, rule and placement here is AI-authored [I]; the reviews file
   holds two independent AI passes. Nothing here has been checked by a Malay speaker, and no
   such check is promised.
2. **Spoken-form ratio:** the subtitle list under-counts spoken forms (`frequency/ms.md` "Checks"). Decide whether the
   A1 spoken-first policy waits for pool-caption counts or proceeds on the hand pins.
3. **MALINDO Morph licence:** the mirror says CC BY 4.0; another list says CC BY-NC-SA 4.0; the
   original was not reachable today. Needed before it becomes the lemmatiser lexicon.
4. **Leipzig:** not cleared today (bot check, 404s). Needed for the written profile at B2+.
5. **New concepts' rules to verify against DBP sources:** `compound-words` (the joined list),
   `prepositions-pada-kepada-daripada` (the strict written rule), `written-focus-particles`
   (joined *pun* list), the non-standard status of relative *di mana* (`yang-relative-clauses`).
   `large-numbers-and-figures`: the decimal point is now stated (reviews A8); DBP and news
   practice is a confirmation check only.
6. **`verb-chains` re-level B2 → A2**, and the placements of `di-passive` (A2), `object-focus`
   (B1), `kena-passive` (B1) and `formal-copulas` (B2): check against the BIPA 1–7 standard and
   the *Bahasa Melayu Komunikasi* syllabi named in map §6, item 3; neither was read today.
7. **`interjections-and-reactions`:** which reaction words are community-marked and whether
   learners should produce them (recognition first for now).
8. **`festivals-and-religion-vocab` and `everyday-religious-formulas`:** guidance for non-Muslim
   learners' use of religious formulas; the map asked for multi-community review, which cannot
   happen in this AI-only pass. Held as an open item, not resolved.
9. **README index row:** `docs/curriculum/README.md` still lists ms at 199 concepts; this session
   may only touch ms files, so the index needs updating by whoever owns it (219 now, after the
   STANDARD migration added `confusable-verb-pairs`).
10. **id.md alignment:** `id.md` shares ids with this map; the 19 additions here have no
    Indonesian counterparts yet (several would fit Indonesian too: `location-nouns`,
    `indefinites-and-negative-scope`, `compound-words`, `loan-affixes`).
11. **Brief not reconciled:** `docs/languages/ms.md` §2.1 still lists OpenSubtitles as a
    down-weighted volume source and §2.2 step 2 still asks for a native reviewer for the pair
    table. Both need the brief's owner (outside this session's files): label FrequencyWords as
    the interim primary source and replace the native-review step with two AI reviewers plus a
    logged open item.
12. **Adversative `kena-passive` at B1:** kept at B1 with recognition flagged at A1 in
    `modal-words-nak-boleh-kena`; re-levelling to A2 is open (reviews A15).

---

## Sources

Read or computed today (9 December 2026):
- FrequencyWords README and LICENSE: https://github.com/hermitdave/FrequencyWords ,
  https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md ,
  https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/LICENSE [V]
- FrequencyWords Malay lists `content/2018/ms/ms_50k.txt` and `ms_full.txt` (downloaded; counts,
  ranks and coverage computed) [V computed]
- wordfreq README: https://github.com/rspeer/wordfreq (raw README.md) [V]
- OPUS OpenSubtitles page: https://opus.nlpl.eu/legacy/OpenSubtitles.php [V]
- Malaya LICENSE: https://raw.githubusercontent.com/huseinzol05/malaya/master/LICENSE [V]
- Sastrawi LICENSE: https://raw.githubusercontent.com/sastrawi/sastrawi/master/LICENSE [V]
- MALINDO Morph mirror metadata: https://huggingface.co/api/datasets/SEACrowd/malindo_morph
  (licence tag `cc-by-4.0`) [V, secondary]
- Leipzig Corpora Collection: https://wortschatz.uni-leipzig.de/en/download (bot check; not
  read); https://downloads.wortschatz-leipzig.de/corpora/ (404 for the Malay file names tried)
- Validator run: `python3 docs/curriculum/validate.py docs/curriculum/ms.md` [V computed]

Okiri documents [V-doc]: `docs/curriculum/ms.md` (the map, incl. its §7 reference list: Tatabahasa
Dewan, Mintz, Asmah Haji Omar, DBP/PRPM, MALINDO Morph paper); `docs/languages/ms.md` (readiness
brief); `docs/content-sources/by-language/asian.md` §7; `docs/vocabulary-frequency-plan.md` §1;
`docs/curriculum/can-do.md`; `docs/curriculum/notes/README.md`; `docs/curriculum/README.md`.

Writer's knowledge, unchecked [I]: Malay grammar and usage throughout the entries above. The
frequency sources listed here are discussed in `docs/curriculum/frequency/ms.md`.
