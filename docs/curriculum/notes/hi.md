# Hindi (hi): grammar and usage notes

```gate
language: hi
concepts: 228
written_by: workflow author:hi (session 8, languages B) 2026-12-09, revised by the resolver after two AI reviews; migrated to STANDARD.md §2.2 on 2026-12-09
```

**Status:** resolved, 9 December 2026 (session 8, languages B): author draft, two independent AI
reviews and the resolver's fixes (`docs/curriculum/reviews/hi.md`: 28 findings, none rejected),
then migrated the same day from the interim format (`docs/curriculum/notes/README.md`) to the
shared standard `docs/languages/STANDARD.md` §2.2. Documents only; nothing here changes code. The
concept map is `docs/curriculum/hi.md` (228 concepts; passes `validate.py` [V computed]). The
readiness brief is `docs/languages/hi.md`.

**What moved in the migration.** The completeness table of the old §1 is now the
`## Completeness checklist` coverage block of the map. The pronunciation section (old §3) is
`docs/curriculum/phonology/hi.md`. The frequency plan (old §4) is
`docs/curriculum/frequency/hi.md`. The open questions (old §5) are owner rows in
`docs/curriculum/reviews/hi.md` and items 11–23 of the map's "Judgement calls to verify". The old
per-concept blocks are below, one entry per concept in map order, with their fields renamed to
the five of the standard: **Form** (old Form; Scope with Size and band and Each entry carries;
Contrast; Frame by label); **Use** (old Meaning and use; Situation); **Pitfalls** (old Typical
errors; Register boundary); **Teach and prove** (old Teach and test, Scoring, Minimal-pair
families, Mastery evidence and Feed); **Sources** (the map row's source, with tags). For the
vocabulary and pronunciation entries the old blocks had no Use or Pitfalls field; these were
written in the migration and are [I]. Two concepts were added in the migration,
`manner-adverbs-hi` and `confusable-verbs-hi` (map header, "Migration to the shared standard").

**Variety taught** (from the map): Standard Hindi as spoken in Delhi and the north Indian cities
(the Khari Boli-based standard), written in Devanagari in the Central Hindi Directorate spelling
standard. The spoken forms natives use are taught (ये and वो for both numbers, -के for -कर, पर for
लेकिन). Vocabulary from every layer (inherited, Sanskrit-derived, Perso-Arabic, English) is
normal Hindi; formal Sanskrit-derived doublets are a register choice from B1. Hinglish is taught
as a register: Hindi grammar carries the sentence, English words natives use are accepted, and
pure Hindi is never wrong. Regional Hindi, Urdu, the poetic Urdu register and older literary
Hindi are recognition only.

**AI only.** These notes were written by an AI author and revised by an AI resolver. No native
speaker, Hindi linguist or Hindi teacher has reviewed them, and none is assumed or promised.

**No invented Hindi sentences.** Only postpositions, endings, particles, function words, citation
forms, fixed formulae, letters and transcription labels appear (`can-do.md` §3). Item types are
described, not written out.

**Evidence tags.** [V] read today at a named source; [V computed] computed today from a named
file; [V-doc] from another Okiri document (named); [I] the author's knowledge, unchecked;
*(judgement)* a placement or policy choice. **Every linguistic statement not tagged otherwise is
[I]**; the forms come from the map, whose forms are all [I]. Read at the source on 9 December
2026 [V]: the Central Hindi Directorate standard, *Devanagari lipi evam Hindi vartani ka
manakikaran*, revised edition 2024, title page and §3.6.2 (anusvara and chandrabindu),
https://chd.education.gov.in/sites/default/files/devanagarilipiandhindivartanikamankikaran.pdf.
Read as Okiri documents [V-doc]: `curriculum-map.md` §8 and D6, `ConceptTaxonomy.swift`
(`recognitionOnlyIds`), `docs/languages/hi.md`, `docs/non-latin-foundation.md`. Native-language
abbreviations: en, es, zh-Hans, pt-BR, fr.

**Counts.** 228 entries, one per concept id of the map, in the order of the map's level bullets
(grammar, vocabulary, pronunciation, phrasing, register within each level) [V computed].

## Preamble

**How to read the mastery and feed text** (added by the resolver, 9 December 2026).
- **The mastery rule** (`curriculum-map.md` §8 [V-doc]): correct answers on **two different
  days**, both a recognition item and a recall item, and for grammar one productive use (typed,
  Say-it or a scene). A threshold in an entry ("8/10", "85%") applies on each of the two days,
  with different items each day. Where an entry names an outcome without a number, the default is
  8/10 recognition on day one, 8/10 recall on a later day, and for grammar one correct productive
  use. B1–C2 phrasing and register entries that name a task carry a **Mastery evidence** line: a
  judge check that the learner's turn uses a frame from **Form** and keeps the register boundary
  in **Pitfalls**, C-level rubric ≥ 3 of 4, on two days.
- **Recognition-only concepts** (the map's list, § Proving content 1) are proved on recognition
  and comprehension only, never asked for in production.
- **Feed path** (owner decision D6: both paths must be able to level a learner up). Each grammar,
  phrasing and register entry has a **Feed** line in "Teach and prove". The standard feed set is:
  a micro lesson of at least 3 recognition items; at least 2 concept-tagged recall quick checks
  shown on a later day; at least 3 Say-it lines with accepted variants; 1 Talk or Text scene
  prompt that names the concept as a target, with a correct-use check. Hindi constraints on every
  feed item: both learner genders accepted in Say-it lines (agreement follows the learner's
  gender setting, or either form without one); Hinglish and pure-Hindi variants accepted
  alternatives; romanised input only in chat-style scenes; both negated-present forms accepted.
  Recognition-only concepts use the recognition route only: micro lesson plus two later-day
  comprehension checks, with no Say-it or scene.
- **Pronunciation** (D8: outside level-up). Until phoneme scoring exists, pronunciation mastery
  is listening discrimination (the entry's threshold on two days) plus a Say-it item scored on
  transcript identity only where the error changes the word. Production-quality criteria
  (breathiness, nasality, prosody) wait for phoneme scoring and are feedback only until then.
  Feed: Say-it lines that isolate the sound. The full notes are `phonology/hi.md`.
- **Feed lines.** "The scene check looks for the form in 'Form'" means the Form field of the
  same entry; in phrasing and register entries "one frame by label" also means the Form field.

## A1

### `sov-and-postpositions`
- **Form:** subject – object – verb; postpositions after the noun phrase (में, पर, से, को); auxiliaries (है, था) after the main verb.
- **Use:** the frame every A1 item fills. Order is flexible for focus (B2 `word-order-and-focus-hi`), but the verb-final default is what learners produce.
- **Pitfalls:** en, es, fr, pt-BR speakers put the verb second and the relation word first; zh-Hans speakers keep verb–object order. Heritage learners usually have the order already.
- **Teach and prove:** tile ordering with chunks; recognition that the relation word follows; mastery = verb-final order and postposition after the noun in 10 free items. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; Snell & Weightman [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `noun-gender-hi`
- **Form:** masculine and feminine; masculine -आ and feminine -ई as tendencies; many exceptions (consonant-final nouns of both genders; feminine -आ nouns form a sizeable Sanskrit-derived class, including all -ता abstracts, as in भाषा, कविता, सभा, and others such as हवा, दवा).
- **Use:** gender drives agreement on adjectives, possessives, participles and the future; every noun card carries it.
- **Pitfalls:** en and zh-Hans learners ignore gender; es, fr, pt-BR learners transfer their own gender for the translation (wrong for many nouns); English loans get an unpredictable gender.
- **Teach and prove:** gender shown by colour on every noun card; sorting drills; mastery = correct agreement with 50 frequent nouns, not gender recitation. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `plurals-direct`
- **Form:** masculine -आ → -ए; masculine consonant-final unchanged; feminine -ई → -इयाँ; feminine consonant-final → -एँ.
- **Use:** direct-case plural (subjects without ने, unmarked objects); plural also marks respect for one person (B1).
- **Pitfalls:** adding -एँ to masculine nouns (all); forgetting the nasal in -इयाँ (spelling note only).
- **Teach and prove:** four-cell table as a reveal card, then picture items; mastery = correct plural for unseen nouns of each class. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `oblique-case`
- **Form:** singular masculine -आ → -ए before a postposition; plural -ओं in all genders; consonant-final singulars unchanged; masculine -आ kinship and Sanskrit-derived nouns (पिता, चाचा, मामा, दादा, नाना, राजा, नेता) do not change in the singular (oblique plural still -ओं).
- **Use:** every noun followed by a postposition is oblique; the most frequent hidden rule in Hindi; learnt first with घर, कमरा, लड़का, दिन.
- **Pitfalls:** leaving the direct form before a postposition (all learners, persistently); using -ओं in the direct plural; *चाचे for चाचा, *पिते for पिता (over-applying the rule).
- **Teach and prove:** contrast cards direct vs oblique; fill the noun before में and को; mastery = 85% correct oblique forms in tile and typed items, including plural -ओं. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; Snell & Weightman [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `pronouns-hi`
- **Form:** मैं, हम, तू, तुम, आप, यह/ये, वह/वो; oblique मुझ, तुझ, उस, इस, उन, इन; fused objects मुझे, तुझे, उसे, इसे, हमें, तुम्हें, उन्हें (म्ह and न्ह are breathy sonorants, read as one sound); हम for I in some regions and styles (recognised: it takes masculine plural agreement, also when the speaker is a woman); लोग as a plural (हम लोग, आप लोग).
- **Use:** third-person pronouns are demonstratives (near and far), not gendered; subject pronouns may be dropped when clear.
- **Pitfalls:** looking for he/she (en, es, fr, pt-BR); writing मैं को for मुझे (all); zh-Hans learners leave pronouns uninflected.
- **Teach and prove:** pronoun + को → fused form as a chunk table; recognition of हम for I in clips; mastery = correct fused forms in 10 production items. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `copula-hona-present`
- **Form:** हूँ (मैं), है (तू, यह, वह), हो (तुम), हैं (हम, आप, ये, वो plural). In negated present tenses the auxiliary है/हैं is often dropped after नहीं (taught in `present-habitual` and `negation-nahin-na-mat`); the copula itself drops only in fixed chunks (पता नहीं, कोई बात नहीं).
- **Use:** identity, description, location and existence; the auxiliary of the present tenses.
- **Pitfalls:** है with तुम or आप (all); omitting the copula at A1 (zh-Hans); dropping it everywhere after hearing casual negatives.
- **Teach and prove:** subject–copula matching tiles; mastery = correct copula for all six pronouns in speaking and typing. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `possessive-ka-ke-ki`
- **Form:** का (masc sg direct), के (masc pl or oblique), की (fem); मेरा, तेरा, तुम्हारा, आपका, उसका, हमारा with the same three endings.
- **Use:** possession and most of English of; agrees with the possessed noun, not the owner.
- **Pitfalls:** agreeing with the owner (es, fr, pt-BR possessive habits; en learners guess); का in front of an oblique head.
- **Teach and prove:** owner–thing pictures with mixed genders; mastery = correct ending with possessed nouns of both genders in direct and oblique. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `adjective-agreement-hi`
- **Form:** -आ adjectives: -आ, -ए, -ई; invariable adjectives (सुंदर, लाल, ख़राब); feminine has no separate plural (-ई).
- **Use:** agreement in gender, number and case with the noun; the same pattern as participles, so it is taught before the habitual.
- **Pitfalls:** -ईं plural on adjectives (overgeneralising verb forms); inflecting invariable adjectives.
- **Teach and prove:** noun–adjective pairing tiles; mastery = correct forms in 20 mixed items including oblique. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `demonstratives-hi`
- **Form:** यह/ये near, वह/वो far; oblique इस/उस (sg), इन/उन (pl); place words यहाँ, वहाँ; spoken ये and वो for both numbers.
- **Use:** this/that and he/she/it/they; the spoken forms are the default taught, the written यह and वह for reading.
- **Pitfalls:** reading यह as written instead of the spoken ये (heritage learners do the opposite in writing); missing the oblique before postpositions.
- **Teach and prove:** near/far picture items; mastery = correct oblique before postpositions and reading both spellings. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `present-habitual`
- **Form:** stem + -ता/-ती/-ते + हूँ/है/हो/हैं; negative नहीं + participle, with or without the auxiliary (both correct; the auxiliary-less form is the common spoken one); frequency words हमेशा, अक्सर, कभी-कभी, रोज़ (G16).
- **Use:** habits, general truths, the simple present of English; also scheduled future in speech.
- **Pitfalls:** participle agreeing with the object or not at all (en, zh-Hans); -ती with a male speaker (gender of the speaker matters); frequency word put at the end of the clause (en). Keeping or dropping the auxiliary after नहीं is never an error (map grading note 4).
- **Teach and prove:** speaker-gender setting in onboarding; both genders accepted when unknown; mastery = correct participle and auxiliary for self and others. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; Snell & Weightman [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `present-progressive`
- **Form:** stem + रहा/रही/रहे + auxiliary.
- **Use:** action in progress and near-future plans; contrasted with the habitual.
- **Pitfalls:** using the progressive for habits (en speakers under "-ing" influence, pt-BR estar habit); adding -ता before रहा.
- **Teach and prove:** contrast pairs habitual vs progressive with pictures; mastery = correct choice in 80% of context items. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `future-ga`
- **Form:** subjunctive ending + -गा/-गे/-गी: -ऊँगा, -एगा, -ओगे, -एँगे; feminine -ऊँगी, -एगी, -ओगी, -एँगी; irregular होगा, लूँगा, दूँगा.
- **Use:** future and predictions; casual speech also uses the progressive or -ना है for plans.
- **Pitfalls:** wrong person vowel (-एगा with मैं); forgetting gender in -गी.
- **Teach and prove:** weekend-plan items; the कल check (tomorrow, with the future) sits here; mastery = correct future for all persons of three frequent verbs. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `past-intransitive`
- **Form:** perfective participle: -आ/-ए/-ई/-ईं; irregular गया, किया (A2), हुआ, लिया, दिया (A2 with ने).
- **Use:** completed motion and change with जाना, आना, पहुँचना, उठना, बैठना; agrees with the subject; the gateway to ने at A2.
- **Pitfalls:** adding है (makes a perfect); regular *जाया for गया; feminine plural nasal missed.
- **Teach and prove:** "where I went" items with intransitive verbs; the कल check (yesterday, with the past) sits here. **A1 chunk:** first-person मैंने + five to eight fixed perfectives (किया, खाया, देखा, लिया and the like) learnt whole and not analysed until A2 `ergative-ne`. Mastery = correct agreement for both genders, plus the chunks produced in a two-slot post (`simple-online-posts`). Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; placement (judgement); notes text by the AI author from the references as recalled, not re-read [I]

### `negation-nahin-na-mat`
- **Form:** नहीं before the verb; मत with imperatives; न in subjunctive, in न … न and in tags (A2 `tag-and-softener-na`).
- **Use:** नहीं is the default; मत is direct and fine with तुम; न is softer.
- **Pitfalls:** नहीं after the verb (en, es transfer of placement in some structures); मत with आप in formal contexts (sounds blunt); keeping है in casual negative habituals is not an error.
- **Teach and prove:** sort sentences by negator (as labels); mastery = correct negator choice in imperative vs statement items. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `yes-no-questions-kya`
- **Form:** क्या at the start, or no marker with rising intonation (`question-intonation`); statement order kept.
- **Use:** both forms are natural; क्या at the start does not mean what.
- **Pitfalls:** reading initial क्या as what (all); inverting subject and verb (en, fr, es).
- **Teach and prove:** listening items that separate the question क्या from what; mastery = correct interpretation in 9/10 audio items. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `question-words-hi`
- **Form:** क्या, कौन, कहाँ, कब, क्यों, कैसे, कितना (agreeing: कितने, कितनी), कौन-सा; oblique किस, किन; किसका and किसको.
- **Use:** wh-in-situ before the verb; कितने का for prices is a frequent chunk.
- **Pitfalls:** moving the question word to the front (en, es, fr, pt-BR); कौन for which instead of कौन-सा.
- **Teach and prove:** answer-matching items; mastery = correct position and agreement of कितना. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `dative-subjects-mujhe`
- **Form:** experiencer + को (or fused मुझे, तुम्हें, उसे) + पसंद होना, पता होना, चाहिए, अच्छा लगना.
- **Use:** liking, needing, knowing and feeling; the verb agrees with the thing liked or needed, not the person.
- **Pitfalls:** मैं + पसंद (all); agreeing the verb with the experiencer; es and pt-BR learners transfer gustar/gostar partially (positive for gustar).
- **Teach and prove:** chunk first (four frames), then swap nouns; mastery = experiencer in को and agreement with the theme in free items. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; Snell & Weightman [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `having-ke-paas`
- **Form:** owner + के पास (मेरे पास) + है/हैं for things; possessive का/के/की for relatives and body parts; को for illnesses and feelings.
- **Use:** Hindi has no have verb; the choice of frame depends on what is possessed.
- **Pitfalls:** looking for a have verb (all); के पास for relatives (en, es).
- **Teach and prove:** three-frame sorting by possessed item. **A1 mastery is chunk-level** *(judgement, reviewer B7)*: recognition of the three frames plus formulaic first-person production (मेरे पास + thing); full control (other owners, negatives, past) is expected from A2 items that reuse it. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `imperatives-three-levels`
- **Form:** तू: bare stem; तुम: stem + -ओ; आप: stem + -इए (irregular दीजिए, लीजिए, कीजिए); -इएगा polite future (recognition); the infinitive -ना as a later or softer instruction (recognition).
- **Use:** the form must match the pronoun; learners produce the आप form by default.
- **Pitfalls:** mixing levels in one request (all); bare stem to strangers (rude); irregular कीजिए missed.
- **Teach and prove:** level-matching items with a set relationship; mastery = correct आप imperative of 15 frequent verbs; infinitive imperative recognised in audio. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `ability-sakna`
- **Form:** stem + सकना, which carries the tense (सकता हूँ, सका, सकूँगा).
- **Use:** can and may; permission questions; the past सका with no ने.
- **Pitfalls:** infinitive before सकना (*जाना सकता) (all); ने with सका.
- **Teach and prove:** stem extraction then tiles; contrast with `skills-with-aana`. **A1 mastery is chunk-level** (B7): recognition in present and future plus formulaic first-person production (stem + सकता/सकती हूँ, question with सकते हैं); the past सका and full paradigm from A2 items. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `infinitive-want-chahna`
- **Form:** infinitive (-ना) + चाहना in the habitual; noun + चाहिए is the more common way to want a thing (`dative-subjects-mujhe`).
- **Use:** wanting to do; with a noun, चाहना can sound like longing (register note).
- **Pitfalls:** stem instead of infinitive (*जा चाहता); using चाहना for things where चाहिए is natural.
- **Teach and prove:** contrast चाहिए (thing) vs -ना चाहना (action). **A1 mastery is chunk-level** (B7): correct frame choice in 8/10 recognition items, and first-person -ना चाहता/चाहती हूँ produced; other persons from A2. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `copula-past-tha`
- **Form:** था (masc sg), थे (masc pl, respect), थी (fem sg), थीं (fem pl); negative नहीं था.
- **Use:** was, were, there was; later the past auxiliary of -ता था, -रहा था and perfect forms (A2).
- **Pitfalls:** looking for person endings as in हूँ and हैं, or adding हूँ after था; the nasal of थीं missed; heritage learners often fine.
- **Teach and prove:** "where I was" and "how it was" items; mastery = correct gender and number agreement in production. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `core-postpositions-hi`
- **Form:** में, पर (spoken पे), से, तक, को after the oblique; fused pronoun forms (मुझसे, उसमें, आपको).
- **Use:** में in; पर on, at; से from, with, by, since, than; तक up to and until; को to, for, the experiencer and definite objects (A2 `differential-object-ko`).
- **Pitfalls:** one-to-one mapping with English prepositions (से covers six English words); पर for in a vehicle (natives use में); forgetting the oblique.
- **Teach and prove:** picture-to-postposition items, one use at a time; mastery = 85% correct choice among the five in context. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; Snell & Weightman [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `skills-with-aana`
- **Form:** person + को (मुझे, आपको) + skill or language + आना agreeing with the skill (आता, आती, आते).
- **Use:** knowing a language, cooking, driving; the natural answer to whether someone speaks Hindi; सकना is about ability on an occasion.
- **Pitfalls:** मैं + आता (all); using सकना or जानना for languages where natives use आना (en, es, fr).
- **Teach and prove:** chunk first, then swap skills of both genders (हिंदी is feminine). **A1 mastery is chunk-level** (B7): recognition of the frame plus first-person production (मुझे + skill + आता/आती है) with feminine and masculine skills; other persons and the negative from A2. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `everyday-vocab`
- **Form:** the core people, objects and daily-life words outside the topic sets; function words and pronouns are pinned by hand (brief §2.2), including the A1 connectors और, लेकिन, या (G17). Size and band: ~400 lemmas from ranks 1–1,000 of the `frequency/hi.md` list, after the topic sets take theirs. Each entry carries: Devanagari, learner romanisation, gender for nouns, plural class, oblique-invariant flag where it applies, register layer (everyday, Sanskrit-derived, Perso-Arabic, English), audio.
- **Use:** the words of every A1 scene before any topic set: people, objects, time words and the pinned function words that hold a clause together (और, लेकिन, या).
- **Pitfalls:** learners look for an article (there is none) or for separate gendered words for he, she and it (वह/वो serves all three; see `pronouns-hi`); every noun card must carry gender, and English-cognate guesses for gender are unreliable; spoken पर for but is heard as the postposition पर.
- **Teach and prove:** tap-to-learn plus spaced review; English loans natives use are accepted and labelled; mastery = recognition in audio and Devanagari, recall for the top 300.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]; frequency plan (`docs/curriculum/frequency/hi.md`) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `numbers-1-to-100`
- **Form:** every number to 100, each irregular (उन- for 19–79, built on the next ten: उनतीस, उनतालीस; 89 नवासी and 99 निन्यानवे are irregular); English numbers accepted for prices, times and phone numbers. Size and band: 100 items, staged by tens, with 1–20, the tens and 25, 50, 75 first. Each entry carries: Devanagari spelling, digit, audio, the English equivalent natives use.
- **Use:** prices, phone numbers, ages, bus and platform numbers; natives often switch to English numbers for prices, times and phone numbers, which is accepted.
- **Pitfalls:** all learners expect a regular tens-plus-units pattern and under-learn the 100 irregular forms; the उन- (one less than the next ten) forms are confused with the next ten; 89 and 99 break the pattern; zh-Hans learners transfer the regular Chinese system.
- **Teach and prove:** listening first (prices, platforms); recall typed as digits; mastery = 90% listening accuracy on random numbers; production of the full set is not required at A1 *(judgement)*.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `numbers-time`
- **Form:** rupees and paise, बजे for o'clock, साढ़े (half past), सवा (quarter past), पौने (quarter to), डेढ़ and ढाई for 1:30 and 2:30, dates, कल for both yesterday and tomorrow, परसों. Size and band: ~40 items, all in the top 2,000. Each entry carries: the clock value as a picture, audio, and the English time natives often use instead.
- **Use:** telling and asking the time, dates, prices in rupees and paise, and arranging when to meet.
- **Pitfalls:** कल means both yesterday and tomorrow, decided by the verb's tense (en, es, fr, pt-BR learners expect two words); साढ़े, सवा, पौने, डेढ़ and ढाई are fraction words, not a units + 30 pattern; बजे is needed for o'clock.
- **Teach and prove:** clock faces and price tags; mastery = correct time and price in listening. कल is taught here as one word; the yesterday/tomorrow check needs tense and sits in `past-intransitive` and `future-ga`.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `family-vocab`
- **Form:** parents, siblings, children; father's side (दादा, दादी, चाचा, चाची, बुआ) and mother's side (नाना, नानी, मामा, मामी, मौसी); भाई and बहन also for cousins. Size and band: ~30 lemmas; the side distinction is the point. Each entry carries: a family-tree position, gender, the respectful plural use, and an oblique-invariant flag for -आ kin terms (चाचा, मामा, दादा, नाना, पिता do not take -ए).
- **Use:** introducing the family and following family talk, which in Indian small talk comes early; kin terms are also used to address strangers (`kinship-address-terms`).
- **Pitfalls:** en, es, fr, pt-BR, zh-Hans learners lack separate words for the father's and mother's side and use one uncle or aunt word; भाई and बहन also mean cousins; the -आ kin nouns (चाचा, मामा, दादा, नाना) do not change in the oblique singular (no *चाचे).
- **Teach and prove:** family-tree items; mastery = correct term for each side; cousin usage recognised.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `food-drink-vocab`
- **Form:** roti, rice, dal, sabzi, chai, water, sweets, fruit; vegetarian defaults and asking about meat and egg; many dish names are proper names. Size and band: ~60 lemmas, ranks to 3,000 allowed for dish words (off-band flagged). Each entry carries: gender, countability (दाल is uncountable), audio.
- **Use:** ordering at a dhaba or chai stall, cooking videos and hospitality, where vegetarian food is the default and asking about meat and egg is normal.
- **Pitfalls:** translating dish names that are proper names; the gender of English food words (pizza, burger) is unpredictable; सब्ज़ी is both raw vegetables and the cooked vegetable dish, and दाल both the lentil and the dish made from it.
- **Teach and prove:** menu and market items; mastery = ordering and asking in role play.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `home-vocab`
- **Form:** rooms, furniture, kitchen items, घर and मकान (home vs building). Size and band: ~40 lemmas. Each entry carries: gender, oblique form for location (the -ए oblique before में).
- **Use:** describing where one lives, renting and household scenes.
- **Pitfalls:** घर (home, household) and मकान (the building) are not interchangeable; room words borrowed from English (kitchen, bedroom) are normal Hindi and take an assigned gender.
- **Teach and prove:** room pictures with में and पर; mastery = location phrases with oblique nouns.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `colors-vocab`
- **Form:** लाल, नीला, हरा, पीला, काला, सफ़ेद, भूरा, गुलाबी, नारंगी; which agree (-आ) and which do not. Size and band: ~12 lemmas. Each entry carries: agreement class.
- **Use:** describing objects, clothes and shopping for them.
- **Pitfalls:** learners inflect invariable colour words (गुलाबी, नारंगी, सफ़ेद) or forget to inflect the -आ ones (लाल stays the same, काला changes); es, fr and pt-BR learners place the colour after the noun, as at home (Hindi puts it before).
- **Teach and prove:** colour + noun of both genders; mastery = correct agreement for नीला and पीला with feminine nouns.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `body-vocab`
- **Form:** head, stomach, hands, feet, eyes, teeth, back; pain with दर्द होना and को. Size and band: ~30 lemmas. Each entry carries: gender, the possessive frame (मेरा or मेरी agreeing with the body part).
- **Use:** saying what hurts at the chemist or doctor, and following fitness and health videos.
- **Pitfalls:** pain is expressed with दर्द + होना and the person with को, not as a transitive I-have-pain (en, es, fr, pt-BR); the plural of body-part nouns that end in a consonant is often unmarked.
- **Teach and prove:** pointing items and a pharmacy role play; mastery = saying where it hurts.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `clothing-vocab`
- **Form:** कुर्ता, साड़ी, सलवार, दुपट्टा and Western clothes, mostly English words (शर्ट, जींस); पहनना. Size and band: ~25 lemmas. Each entry carries: gender (English loans have assigned gender), plural.
- **Use:** shopping, describing what people wear, weddings and festivals.
- **Pitfalls:** Indian garments have no English equivalents and keep their Hindi names; Western clothes are English words with Hindi gender; पहनना is for putting on and for wearing as a state (with रहना or the perfect).
- **Teach and prove:** picture naming; mastery = describe what someone wears with colours.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `weather-vocab`
- **Form:** गर्मी, सर्दी/ठंड, बारिश, धूप, the monsoon; feelings of heat and cold with को and लगना. Size and band: ~20 lemmas. Each entry carries: gender, the frame (बारिश होना).
- **Use:** small talk about heat, cold and the monsoon, which is everyday conversation in India.
- **Pitfalls:** feeling hot or cold takes the person with को and लगना (not a be-hot copula, as en, es, fr transfer); गर्मी and सर्दी mean both the season and the feeling.
- **Teach and prove:** weather pictures; mastery = describe today's weather and how it feels.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `places-town-vocab`
- **Form:** बाज़ार, दुकान, स्टेशन, अस्पताल, मंदिर, मस्जिद, गुरुद्वारा, school, bank; many English words. Size and band: ~40 lemmas. Each entry carries: gender, oblique, whether English or Hindi is the usual word.
- **Use:** finding one's way, transactions and the A1 town scenes.
- **Pitfalls:** places of worship differ by community (मंदिर, मस्जिद, गुरुद्वारा, चर्च); many town words are English (स्टेशन, बैंक) and keep English meanings; the oblique before में and पर is forgotten.
- **Teach and prove:** map items with में and पर; mastery = name and locate 20 places.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `directions-vocab`
- **Form:** दाएँ, बाएँ, सीधे, आगे, पीछे, पास, दूर; compound postpositions के पास, के सामने, के पीछे as A1 chunks (analysed in A2 `compound-postpositions`); route-giving uses the आप imperative (prerequisite `imperatives-three-levels`). Size and band: ~20 items. Each entry carries: whether it needs के.
- **Use:** asking for and giving directions to a rickshaw driver or a passer-by.
- **Pitfalls:** learners put the relation word before the noun (en, es, fr, pt-BR); दाएँ and बाएँ are often replaced by English right and left in speech, which is accepted; के पास means near, and also has (`having-ke-paas`).
- **Teach and prove:** route-following audio; mastery = give and follow a three-step route.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `jobs-vocab`
- **Form:** jobs, many said in English (doctor, teacher, engineer), with Hindi words where common (दुकानदार, किसान, ड्राइवर as loan). Size and band: ~30 lemmas. Each entry carries: gender behaviour (most English job words are used for both genders).
- **Use:** self-introductions and talking about work.
- **Pitfalls:** most professional titles are English in everyday Hindi, and learners over-translate them into formal Sanskrit-derived words; feminine job nouns are formed irregularly or not at all.
- **Teach and prove:** self-introduction items; mastery = say and ask what someone does.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `days-months-seasons`
- **Form:** days (सोमवार to रविवार, with इतवार recognised), Gregorian months as used in daily life, the seasons (गर्मी, बरसात, सर्दी); the Hindu calendar months recognised only. Size and band: ~30 items. Each entry carries: gender, the postposition used (को with days).
- **Use:** making plans, dates and schedules; festivals follow the Hindu and Islamic calendars, which learners meet only for recognition.
- **Pitfalls:** days take को (on Monday), which en, es, fr, pt-BR learners leave out; इतवार and रविवार both mean Sunday; the three Indian seasons do not map onto four European ones.
- **Teach and prove:** calendar items; mastery = schedule questions answered with day and date.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `common-adjectives`
- **Form:** बड़ा, छोटा, अच्छा, बुरा, नया, पुराना, गरम, ठंडा, आसान, मुश्किल and their opposites. Size and band: ~50 lemmas, ranks 1–1,500. Each entry carries: agreement class (-आ or invariable).
- **Use:** describing people, places and things from the first scenes.
- **Pitfalls:** learners forget agreement of -आ adjectives with the noun, or inflect invariable ones; बहुत means both very and a lot; ठंडा and गरम also describe drinks and food.
- **Teach and prove:** opposites pairs; mastery = correct agreement in description items.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]; frequency plan (`docs/curriculum/frequency/hi.md`) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `common-verbs`
- **Form:** the most frequent verbs as infinitives (होना, करना, जाना, आना, देना, लेना, खाना, पीना, देखना, बोलना); transitivity marked for later ने. Size and band: ~60 verbs, ranks 1–1,000. Each entry carries: infinitive, stem, transitivity, irregular perfective (गया, किया, दिया, लिया), whether it takes ने.
- **Use:** every A1 sentence; the verb carries tense, aspect and agreement, so these lemmas are learnt with their stem.
- **Pitfalls:** learners use the infinitive where a stem is needed; irregular perfectives (गया, किया, दिया, लिया) are regularised (*जाया); transitivity matters later for ने, and en learners guess it from English.
- **Teach and prove:** stem extraction and conjugation tiles; mastery = habitual and future forms of 30 verbs.
- **Sources:** CEFR can-do layer (`docs/curriculum/can-do.md`) [V-doc]; frequency plan (`docs/curriculum/frequency/hi.md`) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `script-devanagari-basics`
- **Form:** the abugida idea: consonant letters carry an inherent a; matras replace it; the headline joins letters in a word; the danda (।) ends a sentence.
- **Use:** the first screen of the script track; every later reading item builds on the inherent-a idea and the headline.
- **Pitfalls:** en, es, fr, pt-BR learners read each consonant as a bare consonant and miss the inherent a; zh-Hans learners expect one character per syllable but not the vowel-sign logic; romanisation habits delay reading.
- **Teach and prove:** one-screen explainer then akshara builder; mastery = two correct recognition items per idea; part of the reading gate. Scoring: recognition only (tap the akshara, read the syllable); no audio scoring needed. Minimal pairs: consonant with and without a matra (क / का / कि as labels).
- **Sources:** Central Hindi Directorate spelling standard (2024), §3.6.2 read by the resolver 9 Dec 2026 [V]; the rest of the standard not read [I]; Snell & Weightman [I]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `script-vowel-letters`
- **Form:** short/long pairs अ/आ, इ/ई, उ/ऊ; ए, ऐ, ओ, औ (all long); ऋ recognised only, said ri.
- **Use:** the start of words and syllables; also the base for the matras.
- **Pitfalls:** short and long pairs read alike by en, es, pt-BR learners; ए and ऐ confused; ऋ read r instead of ri.
- **Teach and prove:** letter-sound matching; mastery = two correct recognition items per letter. Scoring: recognition and read-aloud; long/short scored weakly by transcript where it changes the word. Minimal pairs: short vs long initial vowel words.
- **Sources:** Central Hindi Directorate spelling standard (2024), §3.6.2 read by the resolver 9 Dec 2026 [V]; the rest of the standard not read [I]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `script-matras`
- **Form:** the nine common matras ा ि ी ु ू े ै ो ौ, the count `non-latin-foundation.md` uses [V-doc], plus ृ as a tenth, less frequent sign taught for recognition and read [rɪ] (कृपया, A2 `polite-requests`); ि written before the consonant but read after it; ु ू under the letter, with the special shapes of रु and रू.
- **Use:** reading any word; vowel signs are the most frequent marks in a line of text.
- **Pitfalls:** ि read before the consonant because it is written before it (all learners); ि and ी, ु and ू confused; the special रु and रू shapes not recognised.
- **Teach and prove:** matra builder card (`build` type in `non-latin-foundation.md` [V-doc]); mastery = two correct items per matra. Scoring: recognition and building items. Minimal pairs: ि vs ी, ु vs ू on the same consonant.
- **Sources:** Central Hindi Directorate spelling standard (2024), §3.6.2 read by the resolver 9 Dec 2026 [V]; the rest of the standard not read [I]; Snell & Weightman [I]; notes text by the AI author from the references as recalled, not re-read [I]; `docs/non-latin-foundation.md` [V-doc]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `script-consonants-core`
- **Form:** the frequency sets: क र न म ह स त ल, then ज प ब य व द ग, then the rest.
- **Use:** reading the most frequent words first, so the learner reads real text early.
- **Pitfalls:** shapes learnt without sounds; look-alike letters mixed up (see `script-confusable-letters`).
- **Teach and prove:** sound first, then shape; mastery = two correct recognition items per letter. Scoring: recognition; each letter learnt in a real frequent word. Minimal pairs: none at this step; sound contrasts are in the varga grid.
- **Sources:** Letter frequency (judgement); Central Hindi Directorate spelling standard (2024), §3.6.2 read by the resolver 9 Dec 2026 [V]; the rest of the standard not read [I]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `script-varga-grid`
- **Form:** the five rows (velar, palatal, retroflex, dental, labial) and the columns (voiceless, aspirated, voiced, breathy voiced, nasal). Hindi values that differ from the grid: ष said like श; ण often said n; ङ and ञ occur only before a stop of their row (`phonology/hi.md` "Sound and spelling", gap 4).
- **Use:** understanding why the letters are ordered as they are and predicting each letter's sound from its row and column.
- **Pitfalls:** learners give ष a sound of its own where everyday Hindi says श (a retroflex ʂ is heard only in formal Sanskritised speech), expect ण always as a retroflex nasal where casual speech often has n (both accepted), and read ङ and ञ as free-standing letters; the aspirated and breathy columns are read as a consonant + h.
- **Teach and prove:** grid card with audio per cell; mastery = place 20 letters on the grid. Scoring: recognition of row and column; the sound contrasts are scored in `aspiration-and-voicing` and `dental-and-retroflex`. Minimal pairs: column contrasts within a row.
- **Sources:** Central Hindi Directorate spelling standard (2024), §3.6.2 read by the resolver 9 Dec 2026 [V]; the rest of the standard not read [I]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `script-confusable-letters`
- **Form:** घ/ध, ब/व, म/भ, प/ष/य, ख against र+व, ड/ड़; and the sound-alike families.
- **Use:** every reading task; the look-alike letters are frequent.
- **Pitfalls:** घ and ध, ब and व, म and भ, प, ष and य, ख and र+व, ड and ड़ confused by all beginners; errors persist under speed.
- **Teach and prove:** `confusable` card [V-doc: `non-latin-foundation.md`]; mastery = 90% on mixed look-alike items. Scoring: recognition in minimal pairs. Minimal pairs: the look-alike pairs above, shown in real words.
- **Sources:** Confusability sets (judgement); notes text by the AI author from the references as recalled, not re-read [I]; `docs/non-latin-foundation.md` [V-doc]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `script-schwa-deletion`
- **Form:** written inherent a that is not said: word-final usually, but kept after some final clusters (the -त्र, -क्य type: मित्र, पत्र, वाक्य) and in monosyllables (न); medial in the VC_CV environment (Ohala's rule) [I].
- **Use:** reading any word aloud; the written inherent a is often not said.
- **Pitfalls:** learners say every written a (all learners reading letter by letter, and en learners reading romanisation); over-deleting in words where the final a is kept after a cluster.
- **Teach and prove:** `reveal` card showing spelling vs said syllables, with the final-cluster exception class as its own card; those words also go into the romanisation exception lexicon `non-latin-foundation.md` plans [V-doc]; mastery = correct reading of 20 words with medial deletion and 5 with a kept final a. Scoring: read-aloud items scored by the recogniser on word identity; the schwa itself needs phoneme scoring later. Minimal pairs: two- and three-syllable words read with and without the medial a (labels in the card only).
- **Sources:** Ohala 1983 [I]; McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]; `docs/non-latin-foundation.md` [V-doc]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `script-nasal-marks`
- **Form:** anusvara (ं) for a nasal consonant before a consonant (हिंदी), and, in the standard itself, for a nasal vowel whose vowel sign rises above the headline (में, मैं, हैं, नहीं: "to save space", CHD §3.6.2.5 (ख) [V, read 9 Dec 2026]); chandrabindu (ँ) for other nasal vowels (हाँ, आँख, यहाँ, and the feminine plural -याँ); the plural -एँ takes the dot by the same CHD rule, because े rises above the headline; much print also uses the dot where chandrabindu is standard.
- **Use:** reading nasal vowels and nasal consonants in frequent words (हाँ, में, हैं, हिंदी).
- **Pitfalls:** learners treat the dot in में and हैं as sloppy spelling or read the dot as a full n everywhere; chandrabindu and anusvara are not distinguished in typing.
- **Teach and prove:** spot-the-nasal items; mastery = reading हाँ, मैं, में, हैं, हिंदी correctly. Scoring: recognition; answers with the dot for chandrabindu accepted (normaliser, `non-latin-foundation.md` §7.2 [V-doc]); chandrabindu with an above-headline sign is flagged as non-standard but not failed. Learners are told that में and हैं are the standard spellings, not sloppy ones. Minimal pairs: oral vs nasal vowel words (`nasal-vowels`).
- **Sources:** Central Hindi Directorate spelling standard (2024), §3.6.2 read by the resolver 9 Dec 2026 [V]; the rest of the standard not read [I]; notes text by the AI author from the references as recalled, not re-read [I]; `docs/non-latin-foundation.md` [V-doc]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `script-common-conjuncts`
- **Form:** half forms, stacked forms and the virama; the 20 most frequent clusters only (क्य, स्त, प्र, त्र, क्ष, ज्ञ and the like); doubled letters for geminates. Readings that differ from the parts: क्ष read kʃ, ज्ञ read gy (not j + ñ). म्ह, न्ह, ल्ह are read as one breathy sonorant (तुम्हें, उन्हें, कुल्हाड़ी), not as n + a separate h.
- **Use:** reading words with consonant clusters and geminates, frequent from the first lessons.
- **Pitfalls:** half forms not recognised; क्ष and ज्ञ read letter by letter; म्ह and न्ह read as two sounds; doubled letters read single.
- **Teach and prove:** conjunct builder card; mastery = two correct items per conjunct in the set. Scoring: recognition and read-aloud. Minimal pairs: cluster vs schwa-separated spellings.
- **Sources:** Central Hindi Directorate spelling standard (2024), §3.6.2 read by the resolver 9 Dec 2026 [V]; the rest of the standard not read [I]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `script-r-forms`
- **Form:** reph (र् on top of the next consonant), rakar (stroke under the consonant), the special रु and रू shapes.
- **Use:** reading frequent r-clusters (reph and rakar).
- **Pitfalls:** reph read after the consonant it sits on instead of before; rakar missed under the letter.
- **Teach and prove:** build-and-read items; mastery = correct reading of 10 frequent r-cluster words. Scoring: recognition. Minimal pairs: reph vs rakar placement in frequent words.
- **Sources:** Central Hindi Directorate spelling standard (2024), §3.6.2 read by the resolver 9 Dec 2026 [V]; the rest of the standard not read [I]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `script-nuqta-letters`
- **Form:** ड़ ढ़ (native flaps, dot required) against ज़ फ़ क़ ख़ ग़ (loan sounds, dot optional for learners).
- **Use:** reading and typing the native flaps ड़ ढ़ and the loan letters.
- **Pitfalls:** dropping the dot in ड़ and ढ़ (a spelling error that changes the word); over-worrying about the optional loan-letter dots.
- **Teach and prove:** flaps traced, loan letters recognised; mastery = ड़ and ढ़ never dropped in typing items. Scoring: spelling tolerance as the normaliser: strip nukta except after ड and ढ (`non-latin-foundation.md` §7.2 [V-doc]). Minimal pairs: ड/ड़ and ढ/ढ़ in real words.
- **Sources:** Central Hindi Directorate spelling standard (2024), §3.6.2 read by the resolver 9 Dec 2026 [V]; the rest of the standard not read [I]; notes text by the AI author from the references as recalled, not re-read [I]; `docs/non-latin-foundation.md` [V-doc]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `script-handwriting-strokes`
- **Form:** stroke order and direction; headline last.
- **Use:** writing by hand and tracing on screen; reinforces letter recognition.
- **Pitfalls:** drawing the headline first and letter by letter, so the letters are misshapen; matras traced in the wrong direction.
- **Teach and prove:** finger tracing for the vowels, 31 consonants, ड़ ढ़ and 20 conjuncts; mastery = each traced twice with direction correct. Scoring: tracing checker (`headlineLast` rule [V-doc: `non-latin-foundation.md`]); exact order only for the matras. Minimal pairs: none.
- **Sources:** School primers [I]; notes text by the AI author from the references as recalled, not re-read [I]; `docs/non-latin-foundation.md` [V-doc]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `script-keyboard-input`
- **Form:** Devanagari keyboard, transliteration keyboard and romanised typing.
- **Use:** typing answers, chat messages and searches.
- **Pitfalls:** learners type in romanised Hindi only and never learn the Devanagari keyboard; matras typed before the consonant on phonetic keyboards.
- **Teach and prove:** guided typing of 20 words; mastery = typing a short message in Devanagari with either keyboard. Scoring: typed answers through the normaliser; romanised answers accepted in chat tasks. Minimal pairs: none.
- **Sources:** iOS Hindi keyboards [I]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `script-reading-fluency`
- **Form:** decoding at speed without romanisation; the reading gate.
- **Use:** the reading gate: decoding signs, menus and captions at speed without romanisation.
- **Pitfalls:** learners stay dependent on romanisation; heritage learners who speak well read slowly.
- **Teach and prove:** gate test of real signs, menus and caption lines (single words and labels); mastery = passing the gate; A1 cannot complete without it. Scoring: timed recognition of words, signs and captions; aids switch off when passed. Minimal pairs: none.
- **Sources:** Okiri script gate (judgement); notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `alphabet-and-spelling-aloud`
- **Form:** the traditional order (vowels, then the varga rows), letter names, spelling a name by akshara, writing foreign names in Devanagari.
- **Use:** spelling a name, writing foreign names in Devanagari and knowing the traditional order used in dictionaries.
- **Pitfalls:** spelling by English letter names; foreign names written with every schwa or with the wrong nasal mark.
- **Teach and prove:** spell-your-name item; mastery = writing own name and city in Devanagari. Scoring: recognition and dictation. Minimal pairs: none.
- **Sources:** Central Hindi Directorate spelling standard (2024), §3.6.2 read by the resolver 9 Dec 2026 [V]; the rest of the standard not read [I]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `aspiration-and-voicing`
- **Form:** four-way stops (voiceless, voiceless aspirated, voiced, breathy voiced) at five places; breathy voice also occurs on sonorants (म्ह, न्ह, ल्ह; `phonology/hi.md` "Inventory"), recognised here.
- **Use:** telling words apart that differ only in aspiration or breathy voice; frequent from A1.
- **Pitfalls:** en speakers aspirate by position, not by phoneme, and cannot hear breathy voice; es, fr, pt-BR speakers lack aspiration; zh-Hans speakers contrast aspiration but not voicing or breathy voice.
- **Teach and prove:** listening discrimination first, then repetition; mastery = 85% discrimination; production scored once the card exists. Scoring: transcript-only today where the wrong stop yields another word; phoneme scoring later (MMS or Omnilingual, brief §4 [V-doc]). Minimal pairs: the काल/खाल/गाल family and its parallels at other places.
- **Sources:** McGregor [I]; Ohala 1983 [I]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `dental-and-retroflex`
- **Form:** dental त थ द ध against retroflex ट ठ ड ढ.
- **Use:** telling dental and retroflex stops apart, which separates many frequent words.
- **Pitfalls:** en speakers' alveolar t and d are heard as retroflex and do not match either Hindi series; es, fr, pt-BR speakers have dentals but no retroflexes; pt-BR speakers palatalise t and d before i.
- **Teach and prove:** tongue-position video; discrimination items; mastery = 80% discrimination; en speakers' alveolar t heard as retroflex is accepted at A1 with a note *(judgement)*. Scoring: transcript-only where it changes the word; phoneme scoring later. Minimal pairs: dental vs retroflex initial in frequent words.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `vowel-length-and-quality`
- **Form:** short vs long pairs differing in quality (ɪ/iː, ʊ/uː, ə/aː); ऐ and औ as monophthongs.
- **Use:** short and long vowels that differ in quality as well as length, and the monophthongs ऐ and औ.
- **Pitfalls:** es, pt-BR and fr speakers have no length contrast and merge the pairs (इ/ई, उ/ऊ) or, once told, add length without the quality difference; en speakers reduce unstressed vowels; ऐ and औ said as diphthongs.
- **Teach and prove:** discrimination then repetition; mastery = 80% discrimination. Scoring: transcript where the word changes; otherwise feedback only. Minimal pairs: the दिन/दीन type.
- **Sources:** Ohala 1983 [I]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `nasal-vowels`
- **Form:** oral vs nasal vowels in frequent words (हाँ, मैं, में, हैं, नहीं).
- **Use:** frequent words and the plural auxiliary हैं, where nasality carries grammar.
- **Pitfalls:** en, es, zh-Hans speakers drop the nasality or add a full n; fr and pt-BR speakers transfer their nasal vowels, which is close enough.
- **Teach and prove:** listening first; mastery = recognition of the nasal plural auxiliary हैं in audio. Scoring: feedback only (recognisers rarely change the word). Minimal pairs: है/हैं, सास/साँस, पूछ/पूँछ, and हंस/हँस (the pair CHD §3.6.2.3 itself gives [V]); the contrast is robust for long vowels, marginal for short ones.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]; CHD §3.6.2.3 and §3.6.2.5 read 9 Dec 2026 [V]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `question-intonation`
- **Form:** final rise on yes/no questions with or without क्या; wh-questions fall.
- **Use:** asking yes/no questions without क्या, which is the normal spoken way.
- **Pitfalls:** zh-Hans learners do not use a final rise; en learners rise on wh-questions too; learners add क्या everywhere.
- **Teach and prove:** statement or question? listening items; mastery = 90% identification. Scoring: feedback only. Minimal pairs: the same words as statement and question (audio only).
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `geminate-consonants`
- **Form:** short vs long consonant (written as a doubled conjunct): the पता/पत्ता and बचा/बच्चा families.
- **Use:** frequent word pairs that differ only in a short and a long consonant.
- **Pitfalls:** en, es, fr, pt-BR, zh-Hans speakers do not hold the consonant and merge pairs such as पता and पत्ता.
- **Teach and prove:** reveal the doubled letter, then hold-the-consonant repetition; mastery = 80% discrimination in audio. Scoring: transcript where the word changes; duration scoring later. Minimal pairs: single vs double medial consonant.
- **Sources:** Ohala 1983 [I]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `introducing-yourself`
- **Form:** name with मेरा नाम + है; origin with से; job with the copula; the expected questions recognised.
- **Use:** first meetings; Indian small talk asks early about family, marriage, work and where you live.
- **Pitfalls:** Register boundary: आप forms throughout; personal questions are normal and can be answered briefly.
- **Teach and prove:** guided role play; mastery = a five-part self-introduction and answers to the four common questions. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `likes-and-dislikes`
- **Form:** पसंद होना with को; अच्छा लगना as an unanalysed A1 chunk (analysed in A2 `lagna-constructions`); भी for me too; नहीं for not.
- **Use:** food, films, cricket, music.
- **Pitfalls:** Register boundary: neutral; English words natives use for hobbies accepted.
- **Teach and prove:** preference survey items; mastery = three likes and one dislike with the dative frame. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `everyday-transactions`
- **Form:** कितने का, दीजिए, the price in rupees, polite bargaining with थोड़ा कम; भैया and दीदी as address.
- **Use:** shop, market, auto-rickshaw, chai stall; UPI or cash.
- **Pitfalls:** Register boundary: आप and kin-term address; bargaining is normal at markets, not in fixed-price shops.
- **Teach and prove:** role plays with listening for prices; mastery = complete a purchase and an auto fare negotiation. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `simple-online-posts`
- **Form:** past intransitive, मैंने + a few fixed perfectives as chunks, पसंद, बहुत अच्छा; emoji; romanised Hindi accepted. Form filling: the field labels नाम, शहर, पता, फ़ोन नंबर.
- **Use:** a short post or comment about what you did or liked.
- **Pitfalls:** Register boundary: informal; Devanagari or romanised both accepted.
- **Teach and prove:** guided post with two slots; mastery = a two-line post with correct agreement, one line using a मैंने chunk (no analysis of ने required), and a simple form filled with the right field content in 4/4 fields, on two days. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `relaying-simple-information`
- **Form:** numbers and times; बजे; प्लेटफ़ॉर्म नंबर as a chunk; who has the ticket or key with के पास (the reason for the `having-ke-paas` prerequisite); inviting others to add something with आप + -इए imperative or a क्या question (labels).
- **Use:** passing on a platform number, time, price or name from a sign or announcement.
- **Pitfalls:** Register boundary: neutral.
- **Teach and prove:** listen to a short announcement, type the fact; mastery = 9/10 facts correct, plus one invitation frame chosen correctly in 2/2 group-chat items. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `greetings-politeness`
- **Form:** greeting words with जी; the joined-hands gesture.
- **Use:** greeting and leave-taking by community and setting: नमस्ते and नमस्कार, आदाब, सत श्री अकाल recognised; thanks and sorry (often English in cities; धन्यवाद and शुक्रिया).
- **Pitfalls:** Register boundary: नमस्ते is safe everywhere; community greetings are recognised and answered in kind, never imposed *(judgement)*.
- **Teach and prove:** situation-to-greeting matching; mastery = an appropriate greeting and thanks in three settings. Feed: standard set; the scene sets the relationship or setting and checks the register choice (address level, layer or script).
- **Sources:** McGregor [I]; cultural notes [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `tu-tum-aap`
- **Form:** आप default; तुम for friends and equals; तू intimate or rude; agreement and imperative follow.
- **Use:** choosing the pronoun and verb form for strangers, elders, friends and children.
- **Pitfalls:** Register boundary: learners use आप by default; तू is recognised, produced only in tasks that set intimacy.
- **Teach and prove:** relationship-setting items; mastery = consistent level within a turn. Feed: standard set; the scene sets the relationship or setting and checks the register choice (address level, layer or script).
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `ji-and-respect-markers`
- **Form:** name or title + जी; हाँ जी and जी हाँ; plural agreement for one respected person.
- **Use:** showing respect to elders, seniors and strangers.
- **Pitfalls:** Register boundary: जी is warm and safe; plural agreement is produced from B1 (`respectful-plural-and-honorifics`).
- **Teach and prove:** reply-choice items; mastery = जी used with names and in answers to elders. Feed: standard set; the scene sets the relationship or setting and checks the register choice (address level, layer or script).
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `hinglish-everyday-register`
- **Form:** English nouns and verbs inside the Hindi frame (English verb + करना at A2).
- **Use:** everyday urban speech mixing English words into Hindi grammar.
- **Pitfalls:** Register boundary: mixing is normal in cities and online; pure Hindi is never marked wrong; heavy English in formal tasks is flagged from B1. Hindi and Urdu share one spoken base, so everyday Perso-Arabic words (ज़रूर, शायद, दिल) are ordinary Hindi, not Urdu insertions; formal Urdu is C2 `hindi-urdu-continuum`.
- **Teach and prove:** recognition of English spans in captions; mastery = accepting both a Hinglish and a Hindi answer as right. Feed: standard set; the scene sets the relationship or setting and checks the register choice (address level, layer or script).
- **Sources:** Kachru 1978 [I]; spoken-corpus frequency (judgement); notes text by the AI author from the references as recalled, not re-read [I]

### `kinship-address-terms`
- **Form:** भैया, दीदी, अंकल, आंटी, बेटा (to a child), title + जी.
- **Use:** addressing a shopkeeper, driver, waiter, older woman or child.
- **Pitfalls:** Register boundary: choose by age and gender; अंकल and आंटी for older people in cities; using a bare name or "hey" to a stranger sounds rude [I].
- **Teach and prove:** picture-to-address items; mastery = appropriate term in five service situations. Feed: standard set; the scene sets the relationship or setting and checks the register choice (address level, layer or script).
- **Sources:** Cultural notes [I]; notes text by the AI author from the references as recalled, not re-read [I]

## A2

### `ergative-ne`
- **Form:** subject + ने with transitive perfective verbs; verb agrees with an unmarked object; masculine singular default when the object has को; pronoun forms मैंने, तुमने, उसने, उन्होंने.
- **Use:** the core of the past in Hindi; intransitive verbs do not take ने (a few bodily-action verbs are exceptions, B1 `ergative-edge-cases`); the मैंने chunks of A1 are analysed here.
- **Pitfalls:** ने with intransitives, missing ने with transitives, agreement with the subject (all; the most persistent error for en, es, fr, pt-BR, zh-Hans); heritage learners often drop ने.
- **Teach and prove:** transitivity sort first, then agreement tiles; mastery = 85% correct ने and agreement over 20 mixed past items. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; Snell & Weightman [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `past-habitual-and-progressive`
- **Form:** -ता था (used to), -रहा था (was doing).
- **Use:** childhood habits and background in stories.
- **Pitfalls:** using the simple past for used to (all); ने with -ता था (none needed).
- **Teach and prove:** "when I was small" items; mastery = correct choice of habitual vs progressive past. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `perfect-tenses`
- **Form:** perfective + है (present perfect), + था (past perfect); ने rules apply.
- **Use:** experience and relevance; in speech the simple past often replaces the present perfect.
- **Pitfalls:** forcing English present-perfect uses into Hindi (all); missing ने in the perfect. The simple past where English has a perfect is natural and accepted.
- **Teach and prove:** recognition first; mastery = correct ने and agreement in perfect forms. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `compound-verbs-intro`
- **Form:** main verb stem + light verb (जाना, लेना, देना, बैठना, डालना), the light verb inflected.
- **Use:** completion, suddenness, benefit to self (लेना) or others (देना); very frequent in perfective and imperative speech.
- **Pitfalls:** overusing them in negatives (natives rarely use them there); ने rules with लेना/देना vs जाना.
- **Teach and prove:** chunk-first (the 15 most frequent compounds); mastery = recognition of the light verb's nuance and use of 10 compounds. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; spoken frequency (judgement); notes text by the AI author from the references as recalled, not re-read [I]

### `conjunct-verbs-karna-hona`
- **Form:** noun or adjective + करना (transitive) or होना (intransitive); English verb + करना.
- **Use:** the productive verb-making pattern; the noun may control agreement with ने.
- **Pitfalls:** wrong transitivity pair (करना vs होना); treating the noun as an object with को.
- **Teach and prove:** pair cards (शुरू करना/होना); mastery = correct pair choice in 15 items. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; Kachru 1978 [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `obligation-hai-padna-chahiye`
- **Form:** को + infinitive + है (plan, duty), + पड़ना (compulsion), + चाहिए (should).
- **Use:** must, have to, should; very frequent in daily planning.
- **Pitfalls:** nominative subject (all); पड़ना for mild duty.
- **Teach and prove:** three-way meaning sort; mastery = correct frame in context items. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `subjunctive-basic`
- **Form:** -ऊँ, -ए, -ओ, -एँ.
- **Use:** suggestions (let's), permission questions (shall I), wishes, after शायद.
- **Pitfalls:** using the future instead (all); missing the nasal in -एँ.
- **Teach and prove:** offer and suggestion items; mastery = correct subjunctive in 8/10 suggestions. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `conjunctive-kar`
- **Form:** stem + -कर (written), -के (spoken); irregular करके.
- **Use:** having done X, then Y; also manner.
- **Pitfalls:** inflecting the first verb fully plus और (en, es); *करकर.
- **Teach and prove:** two-picture sequence items; mastery = correct -के chains. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `compound-postpositions`
- **Form:** के/की + second element: के बाद, से पहले, के लिए, के साथ, के बारे में, की तरह, के बिना, के अंदर, के ऊपर.
- **Use:** after, before, for, with, about, like, without; with pronouns fused (मेरे लिए, आपके साथ).
- **Pitfalls:** का instead of के (all); missing the oblique; की तरह gender of की.
- **Teach and prove:** set-by-set; mastery = 85% correct in gap items. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `comparison-se-zyada`
- **Form:** X + से + (ज़्यादा/कम) + adjective; सबसे for superlative.
- **Use:** comparison without a comparative ending.
- **Pitfalls:** looking for -er forms (en); ज़्यादा alone without से.
- **Teach and prove:** comparison of pictures; mastery = correct से frame and सबसे. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `relative-jo-vo-basic`
- **Form:** जो … वो (correlative); spoken जो after the noun.
- **Use:** the one who/which; the correlative is the native pattern.
- **Pitfalls:** English-like relative after the noun without the correlative (accepted in speech); missing वो.
- **Teach and prove:** joining two clauses with tiles; mastery = correct correlative in 8/10. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `reflexive-apna`
- **Form:** अपना/अपने/अपनी agreeing like का.
- **Use:** own; replaces मेरा, उसका when the owner is the subject.
- **Pitfalls:** उसका where अपना is required (all; changes the meaning to someone else's); अपना with a non-subject owner.
- **Teach and prove:** co-reference pictures; mastery = correct अपना/उसका choice. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `lagna-constructions`
- **Form:** को + लगना for opinions, feelings (भूख, प्यास, डर), and time taken (समय लगना).
- **Use:** one of the most frequent verbs; agreement with the feeling or time.
- **Pitfalls:** nominative subject (all); confusion with -ने लगना (`inceptive-ne-lagna`).
- **Teach and prove:** use-type sort; mastery = correct frame for opinion, hunger and duration. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `emphatic-particles-hi-bhi-to`
- **Form:** ही (only, exactly), भी (also, even), तो (as for, contrast, then); fusions यही, वही, अभी, तभी.
- **Use:** position changes meaning; very frequent in speech.
- **Pitfalls:** placing them before the word they modify (en, es); overusing तो.
- **Teach and prove:** position-meaning items with audio; mastery = correct reading of scope in 8/10. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `time-clauses-jab-tab`
- **Form:** जब … तब; spoken जब … तो.
- **Use:** when-clauses; correlative order.
- **Pitfalls:** omitting तब/तो (accepted in speech); using कब for when in statements (en).
- **Teach and prove:** joining two events; mastery = correct जब not कब. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `oblique-infinitive-purpose`
- **Form:** -ने (oblique infinitive) + जाना/आना; -ने के लिए for purpose.
- **Use:** going to do; in order to.
- **Pitfalls:** -ना before जाना (all).
- **Teach and prove:** destination-purpose items; mastery = correct -ने form. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `differential-object-ko`
- **Form:** को on human and definite or specific objects; no को on indefinite inanimate objects; एक for specific indefinites.
- **Use:** the nearest thing Hindi has to articles; with ने, a को object leaves the verb masculine singular.
- **Pitfalls:** को on every object (overgeneralising), or never (en, zh-Hans); es speakers transfer personal "a" (helpful for humans).
- **Teach and prove:** human/thing and specific/any sorting; mastery = correct को in 8/10 object items. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; Kachru 2006 [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `indefinites-koi-kuch`
- **Form:** कोई (someone, any), कुछ (something, some), कहीं (somewhere), कभी (sometime); with नहीं: nobody, nothing, nowhere, never; oblique किसी.
- **Use:** negative pronouns are indefinite + नहीं; कोई with a number for about.
- **Pitfalls:** looking for a separate nobody word (en, es); कोई before postpositions instead of किसी.
- **Teach and prove:** कुछ and कोई are met at A1 as chunks (recognition; A1-frequency words); question–negative answer pairs; mastery = correct indefinite + नहीं in 8/10. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `inceptive-ne-lagna`
- **Form:** oblique infinitive (-ने) + लगना in any tense.
- **Use:** began to; very frequent in narratives; no ने even with transitive verbs.
- **Pitfalls:** confusing with `lagna-constructions`; adding ने.
- **Teach and prove:** story-sequence items; mastery = correct form and no ने. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `duration-se-and-tak`
- **Form:** period + से + present (ongoing); तक for until and by; बार for times; हर for every.
- **Use:** where English uses have been doing, Hindi uses the present with से.
- **Pitfalls:** perfect tense for ongoing duration (en, es, fr, pt-BR); के लिए for for (en).
- **Teach and prove:** how-long items; mastery = present + से in 8/10. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `reduplication-and-echo-words`
- **Form:** full reduplication (धीरे-धीरे, अलग-अलग, कौन-कौन); echo words replacing the first sound with व-.
- **Use:** distribution, repetition, intensity, and an "and so on" sense; casual register for echo words.
- **Pitfalls:** reading echo words as mistakes; overusing them in formal tasks.
- **Teach and prove:** recognition from captions first, then a small set of fixed reduplications produced; mastery = meaning of the pattern in listening. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** Abbi 1992 [I]; McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `tag-and-softener-na`
- **Form:** ना or न after a statement (tag), after an imperative (softener), है ना.
- **Use:** seeking agreement, coaxing; tone separates friendly from impatient.
- **Pitfalls:** reading it as negation (all); using it with strangers in formal settings.
- **Teach and prove:** audio items: tag, coax or negation?; mastery = 9/10 correct readings. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; spoken frequency (judgement); notes text by the AI author from the references as recalled, not re-read [I]

### `manner-adverbs-hi`
- **Form:** a noun or adjective + से (ध्यान से, आराम से, जल्दी से); तरह से after an adjective or a possessive; the -ए forms ऐसे, वैसे, कैसे, जैसे and धीरे; -आ adjectives such as अच्छा also used as adverbs (agreement in that use varies [I]); adverbs placed before the verb.
- **Use:** how something is done: carefully, comfortably, quickly, this way, slowly; requests and instructions at A2 (`polite-requests`); English has a suffix (-ly) where Hindi uses a postposition or a phrase.
- **Pitfalls:** en, es, fr, pt-BR learners look for a suffix and produce non-words or use the bare adjective; ऐसे and ऐसा confused (adverb and adjective); placement after the verb (en).
- **Teach and prove:** contrast card adjective against adverb with से; choose-the-form and typed fill-blank before the verb; Say-it lines with ध्यान से and जल्दी से; one scene target (giving an instruction). Mastery: 8 of 10 recognition items and 4 of 5 productive items on two days, and one productive use in a scene. Feed: standard set (§ Preamble).
- **Sources:** McGregor [I]; Snell & Weightman [I]; added in the migration (9 Dec 2026) for the universal domain `g-adverbs` (STANDARD §3.3 [V-doc]); not seen by either reviewer [I].

### `shopping-money-vocab`
- **Form:** prices, discount, UPI, change, sizes, returns, bill; many English words. Size and band: ~50 lemmas, ranks to 2,000. Each entry carries: gender, register layer, English equivalent natives use.
- **Use:** shops, markets, online orders and UPI payments.
- **Pitfalls:** many money words are English (discount, bill, change) and correct; lakh and crore are not million and billion; bargaining words fit markets, not fixed-price shops.
- **Teach and prove:** shopping app and market items; mastery = a return or exchange role play.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `travel-transport-vocab`
- **Form:** train, metro, bus, auto, app cab, platform, ticket, seat, delay. Size and band: ~50 lemmas. Each entry carries: gender, English loans flagged.
- **Use:** trains, metro, buses, autos and app cabs, the core of urban travel scenes.
- **Pitfalls:** transport words are mostly English with Hindi gender; the oblique form after से and में is forgotten; train announcements use formal Sanskrit-derived words that learners do not expect.
- **Teach and prove:** announcement listening; mastery = book and ask about a train.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `health-vocab`
- **Form:** symptoms, chemist, doctor, medicine; को + illness frame (बुख़ार होना). Size and band: ~40 lemmas. Each entry carries: frame (को + noun + होना).
- **Use:** visiting a chemist or doctor and describing symptoms.
- **Pitfalls:** illness is said with को + noun + होना (I have a fever), and en, es, fr, pt-BR learners transfer a transitive have; medical words are often English, which is accepted.
- **Teach and prove:** pharmacy role play; mastery = describe two symptoms.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `daily-routine-vocab`
- **Form:** waking, bathing, meals, work, travel, sleep; compound verb chunks. Size and band: ~40 lemmas. Each entry carries: transitivity for ne.
- **Use:** describing a day, routines and habits.
- **Pitfalls:** many routine actions are conjunct verbs (तैयार होना, नाश्ता करना) and learners look for a single verb where natives use the noun + करना/होना frame; उठना is to get up, not to wake someone.
- **Teach and prove:** day-description items; mastery = a routine in the habitual and the past.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `leisure-sports-vocab`
- **Form:** cricket first, films, music, festivals as outings, travel. Size and band: ~50 lemmas. Each entry carries: English cricket terms as used in Hindi commentary.
- **Use:** talking about cricket, films, music and outings, the shared topics of Indian small talk.
- **Pitfalls:** film and cricket words are mostly English; learners use खेलना for watching or for music (बजाना for instruments); देखना for watching films.
- **Teach and prove:** match-clip items; mastery = talk about a hobby for 30 seconds.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `describing-people`
- **Form:** appearance and character adjectives. Size and band: ~50 lemmas. Each entry carries: agreement class; whether a word is sensitive (skin colour words handled with care).
- **Use:** describing family, friends and celebrities by appearance and character.
- **Pitfalls:** agreement with the person's gender; adjectives about skin colour are sensitive and are shown with the editorial note, not drilled; English adjectives with Hindi frames are accepted.
- **Teach and prove:** describe-a-photo items; mastery = four-attribute description with agreement.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `feelings-vocab`
- **Form:** happy, sad, angry, worried, bored; with होना and लगना. Size and band: ~30 lemmas. Each entry carries: frame (nominative adjective or dative noun).
- **Use:** saying how one feels, and reacting in conversation.
- **Pitfalls:** many feelings take the experiencer with को + लगना or होना (en, es, fr, pt-BR use I am + adjective); some take the person as subject (ख़ुश होना), and the two frames are mixed up.
- **Teach and prove:** emoji-to-feeling items; mastery = say how you feel with the right frame.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `nature-and-animals-vocab`
- **Form:** monsoon, rivers, mountains, common animals. Size and band: ~50 lemmas. Each entry carries: gender (animals often have fixed gender regardless of sex).
- **Use:** the monsoon, travel, children's content and nature videos.
- **Pitfalls:** animal nouns have fixed gender with separate feminine forms for some; Sanskrit-derived and everyday doublets exist for many nature words (B1 `register-doublets`).
- **Teach and prove:** picture naming; mastery = describe a landscape.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `english-loans-in-hindi`
- **Form:** the English words that are simply Hindi now (station, ticket, phone, office), their Indian pronunciation, assigned gender and Hindi plurals. Size and band: ~150 items; not counted as Hindi lemmas in targets but taught. Each entry carries: Devanagari spelling, gender, plural, ऑ where used.
- **Use:** the English words that are simply part of everyday Hindi, in Hindi grammar, gender and plural.
- **Pitfalls:** learners avoid them and use formal Hindi coinages nobody says, or give them English plurals (-s) instead of Hindi ones; their Indian pronunciation (retroflex t, d) is the accepted one; gender is assigned and not predictable.
- **Teach and prove:** gender-of-loan items; mastery = correct agreement with 20 loans.
- **Sources:** Kachru 1978 [I]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `large-numbers-lakh-crore`
- **Form:** सौ, हज़ार, लाख, करोड़; comma grouping (1,00,000); ordinals पहला, दूसरा, तीसरा, चौथा, then -वाँ; fractions आधा, डेढ़, ढाई, सवा, पौना. Size and band: ~25 items, all high frequency in prices and news. Each entry carries: digit form with Indian grouping, audio, agreement for ordinals.
- **Use:** prices, salaries, populations, news and business figures, all said and written in the Indian system.
- **Pitfalls:** en, es, fr, pt-BR, zh-Hans learners convert to millions and misplace the comma grouping (1,00,000); ordinals after चौथा take -वाँ, except छठा; fractions आधा, डेढ़, ढाई, सवा, पौना are separate words.
- **Teach and prove:** price tags and headline numbers; mastery = convert lakh/crore figures in listening.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `festivals-and-religion-vocab`
- **Form:** main festivals of every community (दिवाली, होली, ईद, क्रिसमस, गुरुपर्व (गुरपुरब accepted) and others), places of worship, पूजा, नमाज़, व्रत and रोज़ा, festival greetings. Size and band: ~40 lemmas. Each entry carries: community, neutral gloss, greeting used.
- **Use:** greetings and invitations at festivals of every community, and following festival content in the feed.
- **Pitfalls:** greeting a community with another community's words; treating religious words as neutral; every gloss passes the brief's editorial policy (`docs/languages/hi.md` §6 [V-doc]) and no community's terms are ranked above another's.
- **Teach and prove:** calendar and greeting items; mastery = appropriate festival greeting; content passes the brief §6 sensitivity policy [V-doc].
- **Sources:** Cultural notes [I]; `docs/languages/hi.md` §6 [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `script-rare-signs`
- **Form:** visarga, ऋ, ऑ, rarer conjuncts and stacked forms; recognition only.
- **Use:** reading the visarga, ऑ in English loans and rarer conjuncts; recognition only.
- **Pitfalls:** ऑ read as आ; visarga read as a full h or ignored.
- **Teach and prove:** reading items with the signs; mastery = correct reading of 10 words. Scoring: recognition. Minimal pairs: ऑ vs आ in loans.
- **Sources:** Central Hindi Directorate spelling standard (2024), §3.6.2 read by the resolver 9 Dec 2026 [V]; the rest of the standard not read [I]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `script-devanagari-numerals`
- **Form:** Devanagari digits १–९ and ०; recognition only.
- **Use:** reading prices, dates and page numbers printed in Devanagari digits; recognition only.
- **Pitfalls:** look-alike digits confused with Latin digits or with each other.
- **Teach and prove:** matching items; mastery = reading prices in Devanagari digits. Scoring: recognition; digits are equal in answers. Minimal pairs: look-alike digits (the shapes for 1 and 9) [I].
- **Sources:** Central Hindi Directorate spelling standard (2024), §3.6.2 read by the resolver 9 Dec 2026 [V]; the rest of the standard not read [I]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `retroflex-flaps`
- **Form:** ड़ ढ़ (flaps between vowels and finally) vs ड ढ (stops, word-initial and after nasals).
- **Use:** frequent words with ड़ and ढ़ between vowels and word-finally.
- **Pitfalls:** learners say a stop where Hindi has a flap, or an r; spelling them without the dot.
- **Teach and prove:** listening first; mastery = 80% discrimination. Scoring: feedback only; spelling is checked strictly. Minimal pairs: flap vs stop in frequent words.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `schwa-deletion-in-speech`
- **Form:** deletion in verb forms, compounds and longer words; formal reading keeps some schwas.
- **Use:** natural reading and speaking of inflected verbs, compounds and longer words.
- **Pitfalls:** learners keep every schwa in inflected verb forms and sound like they are spelling; over-deletion in formal reading.
- **Teach and prove:** reveal cards; mastery = natural reading of 20 inflected verbs. Scoring: read-aloud recognised by word identity; phoneme scoring later. Minimal pairs: verb stems before endings.
- **Sources:** Ohala 1983 [I]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `connected-speech-hi`
- **Form:** reduced है, merged postpositions, fast negatives, क्या reduced.
- **Use:** understanding fast speech, where है, postpositions and negatives reduce.
- **Pitfalls:** learners do not recognise reduced forms in clips and miss negatives; they should not be required to produce them.
- **Teach and prove:** dictation of slow vs fast clip lines (single phrases from real captions); mastery = 80% dictation accuracy. Scoring: listening only. Minimal pairs: none.
- **Sources:** Spoken observation [I]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `phrase-stress-hi`
- **Form:** weight-based word stress, phrase-final prominence; no tone.
- **Use:** sounding natural in phrases; Hindi has no lexical tone and weak word stress.
- **Pitfalls:** zh-Hans speakers put a tone-like pitch on every syllable; en speakers stress-time and reduce vowels; fr speakers stress the final syllable by habit.
- **Teach and prove:** shadowing; mastery (B10) = listening discrimination of phrase-final prominence, 80% on two days; "no tone-like pitch on every syllable" (zh-Hans learners) is a production-quality criterion that waits for phoneme scoring. Scoring: feedback only. Minimal pairs: none.
- **Sources:** Ohala 1983 [I]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `h-coloured-vowels`
- **Form:** short a next to h said as an open e or o in standard speech (कहना, रहना, पहला, बहुत).
- **Use:** recognising frequent verbs and words in which short a next to h is coloured (कहना, रहना, बहुत).
- **Pitfalls:** learners say a plain a, which is accepted; the error is not recognising the coloured vowel in fast audio.
- **Teach and prove:** listening to the verbs; mastery = recognition in fast audio. Scoring: feedback only; both pronunciations accepted. Minimal pairs: none; the point is recognising the frequent verbs.
- **Sources:** Ohala 1983 [I]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `everyday-connectors`
- **Form:** और, लेकिन/पर, इसलिए, तो, फिर, क्योंकि, या, न … न.
- **Use:** joining ideas in speech and short messages.
- **Pitfalls:** Register boundary: पर and मगर spoken; लेकिन neutral.
- **Teach and prove:** और, लेकिन, या are already A1 (pinned in `everyday-vocab`); this concept adds इसलिए, क्योंकि, तो, फिर and न … न. The `conjunctive-kar` prerequisite is kept because -के/-कर is the commonest spoken "and then" link and is contrasted with और फिर. Mastery = three connectors in a short spoken turn. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `invitations-and-arrangements`
- **Form:** subjunctive suggestions; चलें-type proposals; the indirect no with देखना.
- **Use:** inviting, suggesting a time, accepting, declining politely.
- **Pitfalls:** Register boundary: indirect refusals are normal; a blunt no is rude.
- **Teach and prove:** role play; mastery = accept and decline in two ways each. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `online-transactions`
- **Form:** English UI words inside Hindi; imperatives of apps.
- **Use:** delivery apps, UPI, train booking, OTP.
- **Pitfalls:** Register boundary: app Hindi is formal; chat support is Hinglish.
- **Teach and prove:** app-screen reading items; mastery = complete a booking flow. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `relaying-the-main-point`
- **Form:** कहना कि and बताना कि as frames.
- **Use:** passing on the gist of a message or announcement.
- **Pitfalls:** Register boundary: neutral.
- **Teach and prove:** listen and relay; mastery = main point in one sentence of the learner's own. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `group-task-language`
- **Form:** सोचना with आप for asking views; subjunctive suggestions; ठीक है for agreement.
- **Use:** planning with friends or colleagues.
- **Pitfalls:** Register boundary: तुम among peers, आप in mixed groups.
- **Teach and prove:** group-plan simulation; mastery = suggest, ask and agree. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `polite-requests`
- **Form:** ज़रा, कृपया (formal), -इए and -इएगा, question-form requests.
- **Use:** asking a favour of a stranger or senior.
- **Pitfalls:** Register boundary: कृपया in notices and formal speech; ज़रा in everyday speech.
- **Teach and prove:** request-softening items; mastery = two polite request forms in role play. Feed: standard set; the scene sets the relationship or setting and checks the register choice (address level, layer or script).
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `informal-messages`
- **Form:** romanised Hindi with free spelling, English mixing, abbreviations, emoji; Devanagari shown alongside.
- **Use:** chat with friends and family.
- **Pitfalls:** Register boundary: romanised chat is normal for most users; not used in formal tasks.
- **Teach and prove:** read and reply to real-style messages; mastery = a reply that the converter reads correctly. Feed: standard set; the scene sets the relationship or setting and checks the register choice (address level, layer or script).
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; real chat (judgement); notes text by the AI author from the references as recalled, not re-read [I]

## B1

### `conditionals-agar-to`
- **Form:** अगर/यदि … तो with future, subjunctive or perfective in the if-clause.
- **Use:** real and likely conditions; the perfective in the if-clause for a single future event is frequent in speech.
- **Pitfalls:** omitting तो (accepted in speech, flagged in writing); future in both clauses always (en).
- **Teach and prove:** three if-clause forms as a reveal; mastery = correct conditional in 8/10 items. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `presumptive-hoga`
- **Form:** होगा/होगी/होंगे with present participles or nouns; -ता होगा, -रहा होगा.
- **Use:** guesses about now (must be, probably is); very frequent in speech.
- **Pitfalls:** reading it as future (all).
- **Teach and prove:** guess-from-picture items; mastery = presumptive vs future distinguished in listening. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `passive-jana`
- **Form:** perfective participle + जाना, agreeing; agent with से or द्वारा (B2).
- **Use:** notices, news and formal speech; with नहीं and से, inability (recognised).
- **Pitfalls:** overusing the passive where Hindi uses an active or intransitive verb (en).
- **Teach and prove:** notice-reading items; mastery = recognition and production of common passives. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `participles-hua-te-hue`
- **Form:** perfective + हुआ (adjectival), -ते हुए (while), -ते ही (as soon as).
- **Use:** description and simultaneous actions.
- **Pitfalls:** agreement of हुआ; using -ते हुए for sequence.
- **Teach and prove:** picture description with participles; mastery = three participle types used correctly. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `causatives`
- **Form:** intransitive–transitive–causative sets (बनना, बनाना, बनवाना pattern) by vowel change and -आ/-वा.
- **Use:** do vs get done; the -वा form for services (getting a haircut, getting a shirt made).
- **Pitfalls:** wrong member of the set (all); a helper verb like English make.
- **Teach and prove:** set-completion items; mastery = correct member for 15 verb sets. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `reported-speech-ki`
- **Form:** कहना/बताना + कि + original tense; colloquial direct quotation.
- **Use:** reported speech keeps the original tense and often the original pronoun.
- **Pitfalls:** backshifting tenses (en, fr, es).
- **Teach and prove:** report-the-message items; mastery = no backshift in 8/10. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `compound-verb-choice`
- **Form:** the nuance of जाना, लेना, देना, डालना, उठना, बैठना, पड़ना, निकलना.
- **Use:** completion, suddenness, benefit, regret; not in negatives and some questions.
- **Pitfalls:** compound in negatives (all); wrong light verb.
- **Teach and prove:** choose-the-light-verb items; mastery = 80% correct. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `continuative-and-repetitive`
- **Form:** -ता रहना (keep doing), -ता जाना (gradual change).
- **Use:** continuation and gradual processes.
- **Pitfalls:** confusing with the progressive.
- **Teach and prove:** contrast items; mastery = correct form in 8/10. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `ergative-edge-cases`
- **Form:** three groups by label: never ने (लाना); optional or variable (समझना, बोलना, भूलना; बोलना takes ने increasingly in colloquial speech); intransitive bodily-action verbs with ने (छींकना, खाँसना, थूकना; नहाना optional).
- **Use:** fine-tuning the A2 rule.
- **Pitfalls:** ने with लाना (all, by transitivity logic); no ने with छींकना or खाँसना (by intransitivity logic).
- **Teach and prove:** list-based recognition by group; mastery = correct ने choice for these eight verbs (variable ones accepted either way) in 8/10 items on two days. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `indirect-questions-and-ki`
- **Form:** पता होना कि, मालूम होना कि; question word in the embedded clause; कि after thinking verbs.
- **Use:** I don't know where…, ask whether….
- **Pitfalls:** omitting कि; inversion (en, fr).
- **Teach and prove:** embedding items; mastery = 8/10 correct. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `ne-vaala-agent`
- **Form:** oblique infinitive + वाला (agreeing): the one who, about to; noun + वाला (seller, from a place).
- **Use:** very frequent; about to with है or था.
- **Pitfalls:** -ना वाला (all); agreement of वाला.
- **Teach and prove:** the about-to use is recognised from A2 in frequent chunks (it is very frequent and often taught in the first year, A14); three uses sorted; mastery = correct form and agreement. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `vocative-case-hi`
- **Form:** masculine singular -ए (as oblique), plural -ओ without the nasal.
- **Use:** calling and addressing; speeches, songs and parents calling children.
- **Pitfalls:** adding the nasal (oblique plural) in address.
- **Teach and prove:** recognition in clips first; mastery = identification in listening and correct written form. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `reflexive-khud-and-reciprocal`
- **Form:** खुद, अपने आप, आपस में, एक-दूसरे (with postpositions: एक-दूसरे को, एक-दूसरे से).
- **Use:** oneself, by oneself, each other.
- **Pitfalls:** अपना for each other; खुद as an object pronoun everywhere.
- **Teach and prove:** picture items; mastery = correct choice in 8/10. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `manage-to-paana`
- **Form:** stem + पाना, intransitive pattern, no ने.
- **Use:** could not manage to; more common negative than positive.
- **Pitfalls:** ने with पाया (all); सकना where natives use पाना for failure.
- **Teach and prove:** excuse items; mastery = correct form without ने. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `permissive-ne-dena`
- **Form:** oblique infinitive + देना; person allowed with को.
- **Use:** let, allow.
- **Pitfalls:** confusing with the compound verb with देना; -ना + देना.
- **Teach and prove:** permission items; mastery = correct -ने देना in 8/10. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `equality-jaisa-jitna`
- **Form:** जैसा (like, as), जैसा … वैसा, जितना … उतना, agreeing; बराबर.
- **Use:** likeness and equal degree.
- **Pitfalls:** missing agreement; using की तरह for degree.
- **Teach and prove:** comparison items; mastery = correct correlatives in 8/10. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `jab-tak-clauses`
- **Form:** जब तक … तब तक; जब तक with नहीं for until.
- **Use:** as long as; until with expletive नहीं (the clause is not negative).
- **Pitfalls:** reading the नहीं as negation (all); omitting it.
- **Teach and prove:** meaning-choice items; mastery = correct interpretation of the expletive नहीं. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `relative-jis-jin-forms`
- **Form:** जिस, जिन, जिसे, जिन्हें, जिसने, जिन्होंने; correlatives उस, उन.
- **Use:** relative pronoun before postpositions and with ने.
- **Pitfalls:** जो before a postposition (all); missing ने form.
- **Teach and prove:** joining items with postpositions; mastery = correct oblique relative in 8/10. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `infinitive-agreement`
- **Form:** infinitive as masculine noun (-ना, oblique -ने); in obligation with a feminine object, -नी.
- **Use:** careful speech and writing agree; casual speech often keeps -ना.
- **Pitfalls:** forcing agreement everywhere; never agreeing in writing.
- **Teach and prove:** recognition first, both accepted in speech; mastery = agreement in formal writing tasks. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; spoken variation [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `approximative-sa`
- **Form:** -सा/-सी/-से after adjectives, pronouns and nouns; fixed कौन-सा, बहुत-सा.
- **Use:** -ish, rather, like; softens.
- **Pitfalls:** not agreeing -सा; overuse.
- **Teach and prove:** recognition from captions; mastery = meaning in context. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `work-and-study-vocab`
- **Form:** office, exams, college, coaching; mostly English nouns in Hindi grammar. Size and band: ~80 lemmas, ranks 2,000–3,000. Each entry carries: gender, register layer.
- **Use:** office, exam and college talk, mostly English nouns in a Hindi frame.
- **Pitfalls:** learners translate English office words into formal Hindi that sounds bureaucratic; coaching and exam words have Indian meanings (`false-friends`).
- **Teach and prove:** job-interview role play; mastery = describe your work or study.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `technology-internet-vocab`
- **Form:** apps, phones, online services; English words with करना. Size and band: ~60 items; English spans not counted. Each entry carries: conjunct verb frame.
- **Use:** apps, phones and online services; verbs are English word + करना.
- **Pitfalls:** learners look for native Hindi verbs where natives say English + करना (download करना); formal coinages are recognised for government and news, not produced in chat.
- **Teach and prove:** troubleshooting dialogue; mastery = explain a phone problem.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `housing-vocab`
- **Form:** renting, landlord, flat, society, deposit. Size and band: ~50 lemmas. Each entry carries: gender; English words flagged.
- **Use:** renting, deposits, society rules and dealing with landlords.
- **Pitfalls:** Indian English meanings (society for a housing complex, flat) differ from UK and US usage; formal Hindi words appear only on documents.
- **Teach and prove:** flat-hunting items; mastery = ask about rent and rules.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `everyday-admin-vocab`
- **Form:** bank, Aadhaar-type ID, forms, office. Size and band: ~50 lemmas. Each entry carries: formal and everyday word.
- **Use:** banks, ID documents, forms and offices.
- **Pitfalls:** forms use formal Sanskrit-derived labels while counter staff speak Hinglish; learners need to recognise both; Aadhaar-type terms are proper names.
- **Teach and prove:** form-filling items; mastery = complete a form in Devanagari.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `false-friends`
- **Form:** English words with Indian meanings, and Hindi words that look like cognates; keyed by native language. Size and band: ~40 items. Each entry carries: the meaning in Indian usage vs elsewhere.
- **Use:** English words with Indian meanings and Hindi words that look like cognates, keyed by native language.
- **Pitfalls:** en learners read Indian English uses with their home meaning; es, fr and pt-BR learners trust look-alikes; the list is keyed per native language and checked against captions before shipping.
- **Teach and prove:** meaning-choice items; mastery = 8/10.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `register-doublets`
- **Form:** everyday vs formal Sanskrit-derived pairs (मदद/सहायता, कोशिश/प्रयास). Size and band: ~100 pairs. Each entry carries: layer label for both members.
- **Use:** choosing between an everyday word and its formal Sanskrit-derived partner according to the situation.
- **Pitfalls:** learners who meet Hindi through textbooks use the formal member in chat and sound stilted; heritage learners know only the everyday member and cannot read news.
- **Teach and prove:** register-matching items; mastery = choose the formal member in formal tasks.
- **Sources:** McGregor [I]; register (judgement); notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `confusable-verbs-hi`
- **Form:** the know set (जानना for facts and people, पहचानना for recognising, पता होना for having the information, आना with को for a skill or language), the bring and take set (लाना, ले आना, ले जाना), the leave set (छोड़ना, निकलना, चले जाना), and मिलना (meet with से; get with को). Size and band: about 12 verbs; their stem forms are within the first 1,000 word forms of wordfreq 3.1.1 `hi` (ले 129, मिल 214, छोड़ 391, पहचान 577, निकल 628) [V computed, 9 Dec 2026, word forms not lemmas; पहचान is also the noun]; lemma ranks wait for the lemma yield (`frequency/hi.md`). Each entry carries: the frame (को, से), transitivity and whether it takes ने.
- **Use:** choosing the right verb for knowing a fact, knowing a person, knowing how, bringing and taking, and leaving; these verbs occur in almost every conversation.
- **Pitfalls:** en learners use one know verb for all (जानना for a skill instead of आना with को; जानना where recognising is meant, which is पहचानना; and for a known fact natives often prefer पता होना); ले जाना and ले आना are confused by direction; लाना takes no ने (B1 `ergative-edge-cases`); मिलना for meeting takes से, and for getting takes the receiver with को.
- **Teach and prove:** contrast cards per set; choose-the-verb items in short situations; typed fill-blank; one scene target (telling someone what you know, bringing or taking something). Mastery: 8 of 10 choose-the-verb items and 4 of 5 productive uses on two days.
- **Sources:** McGregor [I]; learner errors (judgement); added in the migration (9 Dec 2026) for the universal domain `v-confusable-verbs` (STANDARD §3.3 [V-doc]); not seen by either reviewer [I]

### `loanword-sounds`
- **Form:** ज़ फ़ ऑ and English clusters; variants accepted.
- **Use:** English and Perso-Arabic loan sounds, which speakers realise differently; recognition only.
- **Pitfalls:** learners mark a speaker wrong for merging ज़ with ज or फ़ with फ; English clusters given English rather than Indian pronunciation.
- **Teach and prove:** listening to speakers who do and do not use them; recognition only (now in the map's recognition-only list); mastery = 8/10 sound-identification items on two days. Scoring: feedback only. Minimal pairs: none required.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `vowel-reduction-fast-speech`
- **Form:** shortened and centralised vowels and dropped syllables in fast speech and songs.
- **Use:** understanding fast speech and songs where vowels shorten and syllables drop.
- **Pitfalls:** learners expect citation forms and miss words in fast clips.
- **Teach and prove:** dictation of fast clips; mastery = 75% accuracy. Scoring: listening only. Minimal pairs: none.
- **Sources:** Spoken observation [I]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `spoken-fillers`
- **Form:** मतलब, यार, अच्छा, वैसे, actually, basically.
- **Use:** keeping a turn and softening.
- **Pitfalls:** Register boundary: यार with friends only.
- **Teach and prove:** filler-function items; mastery = two fillers used appropriately. Mastery evidence: the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `idioms`
- **Form:** idioms attested in Okiri captions only.
- **Use:** frequent muhavare in speech and captions.
- **Pitfalls:** Register boundary: some are informal.
- **Teach and prove:** meaning-in-context items; mastery = 10 idioms recognised. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `sequencing-a-story`
- **Form:** पहले, फिर, उसके बाद, आख़िर में, -के chains.
- **Use:** telling what happened.
- **Pitfalls:** Register boundary: neutral.
- **Teach and prove:** picture-story telling; mastery = five-step story with ने and agreement. Mastery evidence: the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `expressing-opinion`
- **Form:** लगना with को, मेरे ख़याल से, मेरी राय में, क्योंकि.
- **Use:** giving and justifying views.
- **Pitfalls:** Register boundary: मेरी राय में is more formal.
- **Teach and prove:** opinion prompts; mastery = opinion with a reason. Mastery evidence: the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `cause-and-consequence`
- **Form:** क्योंकि, इसलिए, की वजह से, के कारण.
- **Use:** explaining why.
- **Pitfalls:** Register boundary: के कारण formal.
- **Teach and prove:** cause-effect pairing; mastery = both directions used. Mastery evidence: the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `complaints-and-problems`
- **Form:** polite requests, problem description, subjunctive for what you want done.
- **Use:** shop, office, landlord.
- **Pitfalls:** Register boundary: firm but आप.
- **Teach and prove:** complaint role play; mastery = problem + request. Mastery evidence: the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `hopes-plans-ambitions`
- **Form:** सोचना, इरादा, subjunctive, conditionals.
- **Use:** future plans and wishes.
- **Pitfalls:** Register boundary: neutral.
- **Teach and prove:** plans interview; mastery = three plans with reasons. Mastery evidence: the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `online-comments-and-replies`
- **Form:** reactions, questions, agreement.
- **Use:** comment sections in Hindi and Hinglish, romanised.
- **Pitfalls:** Register boundary: hostile comments recognised, not produced.
- **Teach and prove:** reply items; mastery = an appropriate reply. Mastery evidence: the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `summarising-a-short-text`
- **Form:** reported speech with कि; the passive of बताना as a frame.
- **Use:** passing on the gist of an article.
- **Pitfalls:** Register boundary: neutral to formal.
- **Teach and prove:** summary of a short article; mastery = main points without copying. Mastery evidence: the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `checking-understanding`
- **Form:** मतलब with a question rise, repeating back with कि.
- **Use:** confirming what was said.
- **Pitfalls:** Register boundary: neutral.
- **Teach and prove:** confirmation items; mastery = check and confirm. Mastery evidence: the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `informal-go-between`
- **Form:** reported speech, कहना in the progressive.
- **Use:** relaying between a Hindi speaker and someone else.
- **Pitfalls:** Register boundary: keeps the original politeness level.
- **Teach and prove:** three-way role play; mastery = accurate relay. Mastery evidence: the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `formal-register`
- **Form:** आप, -इए, passives, Sanskrit-derived vocabulary.
- **Use:** offices, interviews, announcements.
- **Pitfalls:** Register boundary: formal Hindi vs Hinglish office speech.
- **Teach and prove:** register-rewrite items; mastery = formal version of a short request. Mastery evidence: the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days. Feed: standard set; the scene sets the relationship or setting and checks the register choice (address level, layer or script).
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `hinglish-register-choice`
- **Form:** where each fits.
- **Use:** choosing between Hinglish and Hindi.
- **Pitfalls:** Register boundary: Hinglish with friends and many offices; Hindi in news, government and formal writing.
- **Teach and prove:** setting-to-register items; mastery = 8/10. Feed: standard set; the scene sets the relationship or setting and checks the register choice (address level, layer or script).
- **Sources:** Register (judgement); notes text by the AI author from the references as recalled, not re-read [I]

### `respectful-plural-and-honorifics`
- **Form:** plural agreement for one person, आप forms, जी.
- **Use:** talking to and about respected people.
- **Pitfalls:** Register boundary: elders absent from the conversation still take plural.
- **Teach and prove:** agreement items about elders; mastery = plural agreement in 8/10. Feed: standard set; the scene sets the relationship or setting and checks the register choice (address level, layer or script).
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

## B2

### `counterfactual-conditionals`
- **Form:** अगर … imperfective participle (-ता), तो … -ता; with होता for the past.
- **Use:** would have, if only; the same participle in both clauses.
- **Pitfalls:** future or subjunctive in both clauses (all); missing agreement.
- **Teach and prove:** regret items; mastery = correct counterfactual in 8/10. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `passive-agent-dwara`
- **Form:** agent + द्वारा (formal) or से with the passive.
- **Use:** news and official writing.
- **Pitfalls:** ने with passives.
- **Teach and prove:** news-reading items; mastery = recognition and formal writing production. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `participial-written-syntax`
- **Form:** long pre-nominal participial phrases.
- **Use:** news and essays; replaces relative clauses.
- **Pitfalls:** reading them as main clauses.
- **Teach and prove:** parsing items; mastery = correct identification of head noun. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `double-causatives`
- **Form:** -वाना with से for the intermediate agent.
- **Use:** having something done by someone.
- **Pitfalls:** को instead of से for the intermediary.
- **Teach and prove:** service scenarios; mastery = 8/10. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `subjunctive-and-mood-extended`
- **Form:** subjunctive after चाहना कि, ताकि, शायद, ज़रूरी है कि; formal requests.
- **Use:** wishes about others, purpose clauses.
- **Pitfalls:** future after चाहना कि (all).
- **Teach and prove:** wish and purpose items; mastery = subjunctive in 8/10. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `presumptive-and-contingent-past`
- **Form:** perfective + होगा (must have); contingent perfective + हो.
- **Use:** guesses about the past; hypothetical past.
- **Pitfalls:** reading as future perfect only.
- **Teach and prove:** detective items; mastery = correct guess forms. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `ergative-in-complex-verbs`
- **Form:** ने and agreement with compound verbs (the light verb decides) and conjunct verbs (the noun may agree).
- **Use:** fine agreement in the perfective.
- **Pitfalls:** ने with जाना compounds; agreement with the wrong element.
- **Teach and prove:** agreement items; mastery = 80%. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `word-order-and-focus-hi`
- **Form:** focus position before the verb; fronted topics; post-verbal afterthoughts; particle placement.
- **Use:** reading emphasis in speech and writing.
- **Pitfalls:** fixed SOV everywhere (stiff); misreading post-verbal material.
- **Teach and prove:** emphasis-choice items with audio; mastery = correct focus reading in 8/10. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** Kachru 2006 [I]; Kidwai 2000 [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `discourse-reference-hi`
- **Form:** dropped arguments, यही and वही, उक्त and निम्नलिखित (formal).
- **Use:** tracking reference across sentences.
- **Pitfalls:** repeating full nouns every sentence (all); misreading dropped subjects.
- **Teach and prove:** who-did-what items on texts. Mastery: recognition = 8/10 who-did-what items; recall on a later day = restore the dropped referent (choose the noun) 8/10; productive = a four-sentence summary in which dropped subjects and यही/वही are used without ambiguity (scene or typed, rubric ≥ 3 of 4). Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** Kachru 2006 [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `news-and-media-vocab`
- **Form:** news vocabulary, formal Sanskrit-derived. Size and band: ~150 lemmas, ranks 3,000–5,000. Each entry carries: layer label, everyday equivalent.
- **Use:** following TV and print news, which use the formal Sanskrit-derived register.
- **Pitfalls:** learners expect everyday words and miss the formal ones; English news words in digital outlets are normal and accepted.
- **Teach and prove:** headline items; mastery = gist of a TV news item.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `society-politics-vocab`
- **Form:** elections, parliament, policy, social issues. Size and band: ~150 lemmas. Each entry carries: neutral gloss; sensitivity flag where needed.
- **Use:** elections, parliament, policy and social issues in the news and in discussion.
- **Pitfalls:** politically loaded terms carry community connotations; learners produce them without the editorial context; party and place names are excluded from teaching ranks (`frequency/hi.md` Build).
- **Teach and prove:** news summary items; mastery = discuss a policy neutrally.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `business-and-economy-vocab`
- **Form:** markets, companies, prices; lakh and crore in context. Size and band: ~120 lemmas. Each entry carries: English equivalent often used.
- **Use:** markets, companies, prices and budgets, with figures in lakh and crore.
- **Pitfalls:** lakh and crore converted wrongly; English business words in Hindi frames are normal; formal Hindi equivalents appear only in print.
- **Teach and prove:** business-news items; mastery = explain a price change.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `science-environment-vocab`
- **Form:** climate, health, technology terms. Size and band: ~120 lemmas. Each entry carries: formal and English variants.
- **Use:** climate, health and technology in news and explainers.
- **Pitfalls:** learners translate English terms into formal Hindi coinages that natives do not say; both are recognised, English accepted in production.
- **Teach and prove:** explainer items; mastery = summarise an explainer.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `arts-culture-vocab`
- **Form:** film, music, literature, festivals. Size and band: ~120 lemmas. Each entry carries: layer label.
- **Use:** film, music, literature and festival culture.
- **Pitfalls:** film-song vocabulary leans to the Urdu layer (`urdu-poetic-register`); classical-arts words are Sanskrit-derived; both are recognised.
- **Teach and prove:** review items; mastery = review a film.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `word-building`
- **Form:** prefixes and suffixes from both layers (-ता, -त्व, -ई, -दार, बे-, ना-, अ-, -पन). Size and band: ~40 affixes. Each entry carries: layer, meaning, example base.
- **Use:** making and decoding derived words from both the Sanskrit and the Persian layers.
- **Pitfalls:** mixing affixes across layers (a Persian suffix on a Sanskrit root) produces non-words; learners over-apply -ता or -पन.
- **Teach and prove:** decompose-the-word items; mastery = meaning of unseen derived words.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `standard-and-regional-sounds`
- **Form:** regional features (s/sh, z/j, vowel shifts).
- **Use:** recognising regional features of Hindi speakers; recognition only.
- **Pitfalls:** learners judge regional features as errors; they are never marked wrong.
- **Teach and prove:** accent clips; recognition only (in the map's list); mastery = comprehension questions on two clips, 8/10 on two different days. Scoring: recognition only; never marked wrong. Minimal pairs: none.
- **Sources:** Spoken observation [I]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `argument-connectors`
- **Form:** इसके अलावा, दूसरी ओर, इसलिए, हालाँकि.
- **Use:** building an argument.
- **Pitfalls:** Register boundary: formal-neutral.
- **Teach and prove:** essay outline; mastery = four connectors. Mastery evidence: the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `concession-and-opposition`
- **Form:** हालाँकि, फिर भी, के बावजूद.
- **Use:** conceding and opposing.
- **Pitfalls:** Register boundary: neutral-formal.
- **Teach and prove:** argument items; mastery = concession + counterpoint. Mastery evidence: the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `facilitating-a-discussion`
- **Form:** inviting views with आप and the subjunctive.
- **Use:** moving a discussion along.
- **Pitfalls:** Register boundary: formal-polite.
- **Teach and prove:** moderator role; mastery = invite, summarise, move on. Mastery evidence: the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `hedging-and-nuance`
- **Form:** शायद, लगना, presumptive, -सा.
- **Use:** softening claims.
- **Pitfalls:** Register boundary: neutral.
- **Teach and prove:** hedge-insertion items; mastery = three hedges. Mastery evidence: the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `online-collaboration`
- **Form:** Hinglish task language.
- **Use:** work group chats.
- **Pitfalls:** Register boundary: colleague-polite.
- **Teach and prove:** group-chat simulation; mastery = coordinate a task. Mastery evidence: the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `polite-disagreement`
- **Form:** hedges, जी, indirect disagreement.
- **Use:** disagreeing with elders and seniors.
- **Pitfalls:** Register boundary: direct contradiction of elders is avoided.
- **Teach and prove:** disagreement role play; mastery = disagree without offence. Mastery evidence: the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `reformulating`
- **Form:** मतलब, यानी, दूसरे शब्दों में.
- **Use:** clarifying.
- **Pitfalls:** Register boundary: यानी neutral; दूसरे शब्दों में formal.
- **Teach and prove:** rephrase items; mastery = two reformulations. Mastery evidence: the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `relaying-detailed-arguments`
- **Form:** reported speech, passive with द्वारा.
- **Use:** passing on arguments from a report.
- **Pitfalls:** Register boundary: neutral-formal.
- **Teach and prove:** report relay; mastery = three arguments relayed accurately. Mastery evidence: the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `structuring-an-argument`
- **Form:** intro, points, conclusion markers.
- **Use:** essays and talks.
- **Pitfalls:** Register boundary: formal.
- **Teach and prove:** essay task; mastery = a structured essay. Mastery evidence: the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `verb-noun-collocations`
- **Form:** noun + करना, होना, लेना, देना.
- **Use:** fixed noun–verb pairs.
- **Pitfalls:** Register boundary: neutral.
- **Teach and prove:** collocation matching; mastery = 80%. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `professional-writing-register`
- **Form:** formal salutations, आप forms; often English in practice.
- **Use:** office emails, letters, government letters.
- **Pitfalls:** Register boundary: formal Hindi for government.
- **Teach and prove:** letter task; mastery = a formal letter. Mastery evidence: the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days. Feed: standard set; the scene sets the relationship or setting and checks the register choice (address level, layer or script).
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `news-hindi-register`
- **Form:** Sanskrit-derived vocabulary, passive syntax.
- **Use:** TV and print news.
- **Pitfalls:** Register boundary: digital news is plainer.
- **Teach and prove:** news comprehension; mastery = gist and register identification. Mastery evidence: the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days. Feed: standard set; the scene sets the relationship or setting and checks the register choice (address level, layer or script).
- **Sources:** Register (judgement); notes text by the AI author from the references as recalled, not re-read [I]

### `hinglish-social-varieties`
- **Form:** recognition only.
- **Use:** heavy-English, corporate, Mumbai and youth styles.
- **Pitfalls:** Register boundary: never required in production.
- **Teach and prove:** style identification; recognition only; mastery = 8/10 style-identification items on each of two different days, different clips each day. Feed: recognition route only (micro lesson plus two later-day comprehension checks); no Say-it or scene.
- **Sources:** Kachru 1978 [I]; notes text by the AI author from the references as recalled, not re-read [I]

## C1

### `formal-literary-syntax`
- **Form:** formal order variation, long participial and correlative chains, formal connectives (अतः, एवं, तथा).
- **Use:** essays, editorials and fiction.
- **Pitfalls:** reading inverted order as an error; heritage learners lack it entirely.
- **Teach and prove:** parsing and paraphrase items; mastery = accurate paraphrase of formal paragraphs. Feed: standard set (§ Preamble); the scene check looks for the form in "Form" used correctly at least once.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `tatsama-word-formation`
- **Form:** Sanskrit roots, prefixes and compounds (samas) in formal vocabulary. Size and band: ~60 roots and affixes; words in ranks 5,000–7,500. Each entry carries: root, meaning, sandhi note.
- **Use:** reading news, official text and academic Hindi built from Sanskrit roots and compounds.
- **Pitfalls:** learners read samas compounds without the schwa and sandhi rules and mispronounce them; meaning guessed from one part.
- **Teach and prove:** decompose items; mastery = meaning of unseen formal words.
- **Sources:** McGregor [I]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `urdu-poetic-register`
- **Form:** Perso-Arabic vocabulary of songs, shayari and ghazals; recognition only. Size and band: ~200 words; off-band. Each entry carries: nuqta spelling, everyday equivalent.
- **Use:** understanding film songs, shayari and ghazals; recognition only.
- **Pitfalls:** treating these words as foreign rather than part of the shared Hindi-Urdu base; producing them in neutral speech sounds affected; nukta pronunciation is accepted either way.
- **Teach and prove:** song-line meaning items (two-line limit); recognition only; mastery = meaning choice 8/10 on two different days, different lines each day.
- **Sources:** Register (judgement); notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `academic-lexicon`
- **Form:** academic Hindi vocabulary. Size and band: ~300 lemmas, ranks 5,000–7,500. Each entry carries: layer, everyday equivalent.
- **Use:** academic reading and writing in Hindi.
- **Pitfalls:** learners translate English academic words literally; Hindi academic style prefers Sanskrit-derived terms, with English accepted in speech.
- **Teach and prove:** reading items; mastery = comprehension of an academic paragraph.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `proverbs-and-references`
- **Form:** लोकोक्तियाँ, references to films and epics. Size and band: ~80 items, attested only. Each entry carries: meaning and source.
- **Use:** understanding and, at C1, using a proverb or a film and epic reference in the right situation.
- **Pitfalls:** using a proverb in the wrong situation or register; only proverbs attested in a cited source or Okiri's captions are taught (map grading note 7).
- **Teach and prove:** meaning-in-context items (recognition); recall = choose the proverb for a described situation on a later day; productive = use one attested proverb correctly in a scene, judged by the correct-use check (C1 idiomatic use is productive, so the concept is not recognition-only); 8/10 on recognition and recall.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `synonym-precision`
- **Form:** choosing between everyday, Sanskrit-derived and Perso-Arabic synonyms. Size and band: ~150 sets. Each entry carries: layer and register.
- **Use:** choosing between everyday, Sanskrit-derived and Perso-Arabic synonyms for the situation and connotation.
- **Pitfalls:** treating synonyms as interchangeable; mixing layers within a phrase; heritage learners over-use the Perso-Arabic member in formal writing.
- **Teach and prove:** best-fit items; mastery = 80%.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `expressive-intonation`
- **Form:** sarcasm, surprise, emphasis.
- **Use:** hearing and using sarcasm, surprise and emphasis.
- **Pitfalls:** learners miss sarcasm signalled only by pitch; zh-Hans and en speakers transfer their own attitude contours.
- **Teach and prove:** attitude identification; mastery = 8/10. Scoring: feedback only. Minimal pairs: same words, different attitude (audio only).
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `debate-and-persuasion`
- **Form:** argument connectors, rhetorical questions.
- **Use:** TV-debate and comment-thread style arguing, without shouting.
- **Pitfalls:** Register boundary: firm but civil.
- **Teach and prove:** debate task; mastery = a persuasive turn. Mastery evidence: the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `explaining-cultural-references`
- **Form:** explanation frames.
- **Use:** explaining films, festivals, epics, cricket.
- **Pitfalls:** Register boundary: neutral, respectful of all communities.
- **Teach and prove:** explain-a-reference task; mastery = clear explanation. Mastery evidence: the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `idiomatic-fluency`
- **Form:** attested idioms only.
- **Use:** using muhavare naturally.
- **Pitfalls:** Register boundary: informal ones flagged.
- **Teach and prove:** use-in-context items; mastery = natural use of five idioms. Mastery evidence: the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `irony-and-understatement`
- **Form:** recognition of tone and wording.
- **Use:** sarcasm and taunts (ताने) in speech and comedy.
- **Pitfalls:** Register boundary: recognition first.
- **Teach and prove:** clip items; mastery = 8/10. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `steering-a-discussion`
- **Form:** seniority-aware turn management.
- **Use:** leading a meeting or family discussion.
- **Pitfalls:** Register boundary: respectful plural for seniors.
- **Teach and prove:** chair role; mastery = steer to a decision. Mastery evidence: the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `storytelling-and-anecdote`
- **Form:** narrative tenses, fillers, timing.
- **Use:** stand-up and storyteller style.
- **Pitfalls:** Register boundary: informal.
- **Teach and prove:** tell-an-anecdote task; mastery = a two-minute story. Mastery evidence: the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `synthesis-of-sources`
- **Form:** reporting and comparison frames.
- **Use:** combining several articles or clips.
- **Pitfalls:** Register boundary: formal.
- **Teach and prove:** synthesis task; mastery = combined account. Mastery evidence: the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `wordplay-and-humour`
- **Form:** recognition of the play.
- **Use:** puns across Hindi and English, rhymes, memes.
- **Pitfalls:** Register boundary: informal.
- **Teach and prove:** explain-the-joke items; mastery = 7/10. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `written-cohesion`
- **Form:** formal connectives and reference.
- **Use:** linking long formal texts.
- **Pitfalls:** Register boundary: formal.
- **Teach and prove:** essay task; mastery = cohesive essay. Mastery evidence: the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `register-switching`
- **Form:** layer choice, pronoun choice.
- **Use:** moving between Hinglish, everyday and formal Hindi in one conversation.
- **Pitfalls:** Register boundary: switching is natural; mismatched register is the error.
- **Teach and prove:** multi-setting role play; mastery = appropriate switches. Mastery evidence: the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days. Feed: standard set; the scene sets the relationship or setting and checks the register choice (address level, layer or script).
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `online-tone-and-register`
- **Form:** recognition of tone markers.
- **Use:** comment-section and creator styles; hostile styles recognised.
- **Pitfalls:** Register boundary: hostile styles never produced.
- **Teach and prove:** tone identification; mastery = 8/10. Feed: standard set; the scene sets the relationship or setting and checks the register choice (address level, layer or script).
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `strong-language-awareness`
- **Form:** categories only (kinship insults, caste and community slurs); no lists produced.
- **Use:** swearing and insults in film and online; recognition only.
- **Pitfalls:** Register boundary: never produced in tasks.
- **Teach and prove:** severity recognition; mastery = recognise offensive register. Feed: recognition route only (micro lesson plus two later-day comprehension checks); no Say-it or scene.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `literary-and-journalistic-register`
- **Form:** formal syntax and vocabulary.
- **Use:** editorials, columns, fiction.
- **Pitfalls:** Register boundary: formal.
- **Teach and prove:** reading items; mastery = comprehension and style identification. Mastery evidence: the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days. Feed: standard set; the scene sets the relationship or setting and checks the register choice (address level, layer or script).
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `regional-hindi-recognition`
- **Form:** typical regional markers.
- **Use:** Mumbai speech, Haryanvi, Bihari and other regional Hindi in films and clips; recognition only.
- **Pitfalls:** Register boundary: never required in production.
- **Teach and prove:** clip identification; recognition only; mastery = comprehension questions on two regional clips, 8/10 on two different days. Feed: recognition route only (micro lesson plus two later-day comprehension checks); no Say-it or scene.
- **Sources:** Dialect descriptions [I]; notes text by the AI author from the references as recalled, not re-read [I]

## C2

### `literary-hindi-recognition`
- **Form:** older literary Hindi; Braj and Awadhi forms in poetry and devotional songs.
- **Use:** recognition only; needs the recognition-only exemption.
- **Pitfalls:** reading archaic forms as modern.
- **Teach and prove:** glossed reading items; recognition only (FE-21-type exemption, map grading note 1); mastery = meaning choice 8/10 on two different days. Feed: recognition route only (micro lesson plus two later-day comprehension checks); no Say-it or scene.
- **Sources:** Literary history [I]; notes text by the AI author from the references as recalled, not re-read [I]

### `connotation-and-nuance`
- **Form:** connotation across the Sanskrit, Perso-Arabic and English layers. Size and band: ~200 sets. Each entry carries: connotation label.
- **Use:** picking the word whose connotation fits across the three layers and English.
- **Pitfalls:** the formal member can sound cold or official, the Urdu member poetic, the English member casual; learners miss these shifts.
- **Teach and prove:** best-fit items; mastery = 80%.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `rare-and-literary-lexicon`
- **Form:** rare and literary words. Size and band: ranks 7,500–10,000+. Each entry carries: layer, register.
- **Use:** understanding rare and literary words in literature and formal writing; recognition only.
- **Pitfalls:** learners try to produce them; meanings guessed from modern usage.
- **Teach and prove:** reading items; recognition only (now in the map's list); mastery = meaning choice in context 8/10 on two different days.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `prosody-for-precision`
- **Form:** emphasis and phrasing to separate meanings.
- **Use:** using emphasis and phrasing to separate meanings, for example to contrast or correct.
- **Pitfalls:** learners rely on word order alone and do not use prosodic focus; emphasis placed on the wrong word changes the meaning.
- **Teach and prove:** shadowing; mastery = intended meaning conveyed. Scoring: feedback only. Minimal pairs: same words, different focus.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `regional-accents`
- **Form:** fast regional speech; recognition only.
- **Use:** following fast regional speech in films and the feed; recognition only.
- **Pitfalls:** learners lose the thread when a regional accent appears; they are not asked to imitate one.
- **Teach and prove:** clip comprehension; recognition only; mastery = comprehension questions on two clips, 8/10 on two different days. Scoring: listening only. Minimal pairs: none.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]; Use and Pitfalls written in the migration (9 Dec 2026) [I]

### `allusion-and-wordplay`
- **Form:** recognition and explanation.
- **Use:** allusions to epics, film dialogue and poetry.
- **Pitfalls:** Register boundary: respectful of religious texts.
- **Teach and prove:** explain items; mastery = 7/10. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `building-consensus`
- **Form:** hedged proposals, deference.
- **Use:** agreement in a family or office hierarchy.
- **Pitfalls:** Register boundary: seniority-aware.
- **Teach and prove:** negotiation task. Mastery: a scene correct-use check (D7) that the learner's turn contains a hedged proposal frame, an आप-level deference marker to the senior and no तू, with the C2 rubric ≥ 3 of 4, on two different days. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `explaining-how-a-text-works`
- **Form:** analysis vocabulary.
- **Use:** explaining slant, framing, register in Hindi news.
- **Pitfalls:** Register boundary: neutral.
- **Teach and prove:** analysis task; mastery = clear explanation. Mastery evidence: the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `fine-modification`
- **Form:** presumptive, subjunctive, hedges.
- **Use:** fine shades of certainty and politeness.
- **Pitfalls:** Register boundary: neutral.
- **Teach and prove:** nuance items; mastery = 80%. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `genre-conventions`
- **Form:** fixed opening and closing formulas by label.
- **Use:** invitations, condolences, speeches, columns.
- **Pitfalls:** Register boundary: formal; community conventions differ.
- **Teach and prove:** genre tasks; mastery = appropriate conventions. Mastery evidence: the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `managing-online-friction`
- **Form:** de-escalation frames.
- **Use:** calming a heated comment thread.
- **Pitfalls:** Register boundary: civil.
- **Teach and prove:** thread simulation. Mastery: the reply contains an acknowledgement frame and a de-escalating proposal, no insult and no तू, in the thread's register (judge check), rubric ≥ 3 of 4, on two different days. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `self-repair-and-restructuring`
- **Form:** मतलब, यानी, restarts.
- **Use:** restructuring mid-sentence.
- **Pitfalls:** Register boundary: neutral.
- **Teach and prove:** spontaneous speech; mastery = smooth repair. Mastery evidence: the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days. Feed: standard set; the scene sets the situation in Use and checks for one frame by label used correctly.
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `social-meaning-of-variation`
- **Form:** analysis.
- **Use:** what English mixing, word layer and regional features say about a speaker.
- **Pitfalls:** Register boundary: avoid stereotyping.
- **Teach and prove:** discussion task; mastery = nuanced explanation. Mastery evidence: the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days. Feed: standard set; the scene sets the relationship or setting and checks the register choice (address level, layer or script).
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `institutional-and-diplomatic-register`
- **Form:** formal honorific language.
- **Use:** official, parliamentary and ceremonial Hindi.
- **Pitfalls:** Register boundary: formal.
- **Teach and prove:** speech-reading items; mastery = comprehension and short formal speech. Mastery evidence: the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days. Feed: standard set; the scene sets the relationship or setting and checks the register choice (address level, layer or script).
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `cross-cultural-mediation`
- **Form:** explanation and hedging.
- **Use:** mediating on family, hierarchy and directness.
- **Pitfalls:** Register boundary: respectful.
- **Teach and prove:** mediation task. Mastery: the reply states each side's norm in one frame and proposes a hedged way forward (judge check), rubric ≥ 3 of 4, on two different days. Feed: standard set; the scene sets the relationship or setting and checks the register choice (address level, layer or script).
- **Sources:** CEFR can-do layer, shared id (`docs/curriculum/can-do.md` §2) [V-doc]; notes text by the AI author from the references as recalled, not re-read [I]

### `hindi-urdu-continuum`
- **Form:** vocabulary differences in formal registers; script difference explained.
- **Use:** spoken Urdu and the shared Hindustani base; recognition only for Urdu.
- **Pitfalls:** Register boundary: respectful framing; Urdu script not taught.
- **Teach and prove:** comprehension of Urdu speech clips; recognition only; mastery = comprehension questions on two clips, 8/10 on two different days. The shared spoken base is already framed at A1 (`hinglish-everyday-register`). Feed: recognition route only (micro lesson plus two later-day comprehension checks); no Say-it or scene.
- **Sources:** Hindustani descriptions [I]; notes text by the AI author from the references as recalled, not re-read [I]

## Sources

Okiri documents [V-doc]: `docs/curriculum/hi.md`; `docs/curriculum/can-do.md`;
`docs/languages/STANDARD.md`; `docs/curriculum/notes/README.md` (the interim format);
`docs/languages/hi.md` (§1, §2, §E, §4, §6); `docs/content-sources/by-language/asian.md` (§4
Hindi); `docs/vocabulary-frequency-plan.md` §1; `docs/non-latin-foundation.md` (§7.1, §7.2 and the
script tables); `docs/curriculum-map.md` §8 and D6; `ios/Okiri/Models/ConceptTaxonomy.swift`
(concepts load by stable id, so ids are never renamed).

Read at the source [V], 9 December 2026: the Central Hindi Directorate standard (above). The
frequency sources read that day are listed in `frequency/hi.md`.

Reference works, not opened [I]: McGregor, R. S., *Outline of Hindi Grammar* (OUP); Snell, R. &
Weightman, S., *Complete Hindi*; Kachru, Y. (2006) *Hindi* (John Benjamins); Ohala, M. (1983)
*Aspects of Hindi Phonology*; Kachru, B. (1978) on code-mixing; Abbi, A. (1992) *Reduplication in
South Asian Languages*; Kidwai, A. (2000) *XP-Adjunction in Universal Grammar*.
