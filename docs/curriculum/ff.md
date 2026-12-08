# Fula (ff): concept map, A1 to C2

**Status:** proposal for owner review, 8 December 2026. Documents only; nothing here changes
code. It follows the structure of `docs/curriculum/can-do.md` §3 and cites only the can-do ids of
its §1. Each concept was worked backwards from a can-do to what Fula needs to do it: the noun
classes and their articles, consonant mutation, the three voices of the verb, the progressive
subject set (*miɗo*, *aɗa*, *omo*), focus with *ko*, the verb extensions, the hooked consonants,
and the greeting and respect conventions of *pulaaku*. It is not a translation of the French map.
Claude drafted it from reference grammars, general knowledge and counts made today on native
transcripts. No native speaker or Fula linguist has reviewed it, and it says so concept by
concept.

**The owner's question.** How well Okiri could serve Fula at full launch level (no beta label,
content as immersive as French or Spanish). The launch brief `docs/languages/ff.md` answers it.
This map is the curriculum half and does not assume the decision.

**Variety and orthography, in one paragraph.** Okiri teaches **Pulaar**, the Fula of the
Fuuta Tooro and the Senegal River (Senegal, Mauritania, the Gambia; ISO 639-3 `fuc`), in the
**standard Latin orthography with the hooked letters ɓ ɗ ƴ ŋ and ñ**. **Pular** (Fuuta Jallon,
Guinea; `fuf`) is accepted in every graded answer and labelled in content from A2. The Central
and Eastern varieties called **Fulfulde** (Maasina, Liptako, Borgu, Niger, Nigeria, Adamawa) are
recognised in listening from B1 and named at C1 and C2; they are never graded. The reasons are in
`docs/languages/ff.md` §1.

**Evidence tags.**
- **[V]** checked today (8 December 2026) against a source named in Sources; "[V, secondary]"
  means checked through a secondary summary (Wikipedia's Fula language and Pulaar language
  articles, Richard Ishida's Fula orthography notes), not a grammar.
- **[V-att: X]** the form occurs in a native transcript read and counted today. The form is real
  usage; the gloss and the analysis are still [I]. The transcript sets:
  - **W**: WAXAL `ful_tts` text, Senegalese Pulaar studio readings (800 rows sampled, 34,335
    words);
  - **Of**: Omnilingual ASR corpus `fuc_Latn`, spontaneous answers labelled Pulaar (2,470 rows,
    89,730 words; it also contains some Eastern forms, see judgement call 3);
  - **Oj**: Omnilingual ASR corpus `fuf_Latn`, spontaneous Pular (2,983 rows, 71,069 words);
  - **WA**: WAXAL `ful_asr` test transcripts, Eastern Fulfulde (2,391 rows, 79,710 words);
  - **FL**: FLEURS `ff_sn` transcripts, which are Eastern Fulfulde despite the Senegal code
    (4,168 rows, 92,107 words).
- **[M]** counted here from those transcripts.
- **[I]** from my own knowledge, not checked here.
- *(judgement)* marks a placement or design decision that is mine; **(verify)** marks a claim the
  reviewer or linguist should check first.
- **Every Fula example without [V-att] or [V] is [I].** Forms are kept minimal: single words,
  morphemes and short chunks, never invented dialogue. In line with `can-do.md` §3, particles and
  suffixes appear as labels.

---

## Dialect, orthography and the code-switching decision

**Variety taught: Pulaar of the Fuuta Tooro** *(judgement; reasons in `docs/languages/ff.md` §1)*.
It is the variety of the commercial voice that exists (ElevenLabs Eleven v4 lists "Fula (Pulaar)"
[V]), of the only open studio TTS corpus whose text was read here (WAXAL `ful_tts`, Senegalese
Pulaar [M]), of the strongest open ASR checkpoint (an Omnilingual fine-tune scored on Fuuta Tooro
Pulaar [V]), of the Mauritanian and Senegalese literacy associations, and of the largest Fula
drama channels found today. It is spoken by about 6.3 million people [V, secondary: Ethnologue via
Wikipedia] in Senegal, Mauritania and the Gambia and their diaspora in France, Spain, Italy and
the United States [I].

**Accepted in grading and labelled in content, not required: Pular (Guinea).** Pular has the
larger speaker count (9.8 million cited, Ethnologue via Wikipedia [V, secondary]) and a large
diaspora; it is closely related and largely mutually intelligible with Pulaar [I, verify]. The
differences learners meet first are counted in the Oj and W transcripts [M]:
- the progressive is *ina* in Pulaar and *ɗon* in Pular (*ina* 585 times in W, *ɗon* 447 in Oj);
- there is none is *alaa* and *walaa* (*walaa* 193 in Oj, 0 in W);
- Pular has *noy* (how), *toy* (where) and *ɗume* (what) beside Pulaar *no*, *hol to*, *hol ko*;
- Pular does not mutate the verb after a plural subject [V, secondary], and Guinea writes ɲ for
  Pulaar ñ [V: r12a].

Every Pular form is accepted at every level (`variety-awareness-ff`, A1;
`pular-pulaar-lexical-differences`, B2; `pular-verb-forms-recognition`, B2).

**Recognised, never graded: Central and Eastern Fulfulde.** Maasina (Mali), Liptako and Gorgal
(Burkina Faso, Niger), Borgu (Benin, Togo), Nigerian Fulfulde and Adamawa Fulfulde (Cameroon,
Chad, Nigeria). They appear in the feed tagged by variety, from B1 for listening, named at C1
(`eastern-fulfulde-recognition`) and C2 (`central-fulfulde-recognition`). **The public test sets
are Eastern.** FLEURS `ff_sn` transcripts use *be*, *ha*, *je*, *himɓe*, *leddi* and *wakkati*
[V-att: FL], Eastern forms, and FLORES `fuv_Latn` is Nigerian Fulfulde [V-doc:
`ios/tools/language-readiness/round4b/RESULTS.md`]. A score measured on either says little about
Pulaar.

**Orthography: the standard Latin alphabet** of the 1966 Bamako meeting, fixed for Pulaar by
Senegalese decrees (the latest from 2005) [V, secondary]. What it means for Okiri:
- **Letters.** The hooked implosives ɓ and ɗ, the glottalised ƴ, ŋ, and the palatal nasal ñ;
  prenasalised mb, nd, ng, nj written as digraphs; c and j for the palatal stops [V: r12a].
  Capitals Ɓ Ɗ Ƴ Ŋ exist, so case changes must handle them [V: r12a].
- **Regional spellings** [V: r12a]: ɲ in Guinea, Mali and Burkina Faso; ñ in Senegal, Gambia,
  Mauritania and Guinea-Bissau; ny in Niger, Cameroon, Chad and Nigeria; Nigeria writes ƴ as 'y.
- **Long vowels** are written double, and **double consonants** are written double [V: r12a].
- **The glottal stop** is an apostrophe. Real text uses three characters for it: ASCII ' in the
  Omnilingual transcripts and ’ in WAXAL (*go’o* 45 times in W, *go'o* 50 in Oj) [M]; the
  standard is U+02BC [V: r12a].
- **Real spelling drops hooks.** In FLEURS `ff_sn`, *himbe* (649) is nearly as frequent as *himɓe*
  (576), and *mabbe* (253) as *maɓɓe* (289) [M]. Older and keyboard-limited spellings write bh,
  dh, yh [V: r12a]. Chat drops them further [I].
- **Okiri's policy** *(judgement)*: Okiri writes standard Pulaar with every hook. The grader folds
  ñ, ɲ and ny; folds the three apostrophes; accepts b, d, y for ɓ, ɗ, ƴ in chat-style answers
  (flagged, not failed); flags them in formal written items from B1; and accepts Pular spellings
  and words everywhere.
- **Other scripts.** ADLaM (created in 1989 by the Barry brothers in Guinea, in Unicode since 2016)
  [V, secondary] and Ajami (Arabic script) are culture and history here, not taught at launch.
  ADLaM matters to Pular-speaking learners; teaching it is an owner decision in the brief.

**Code-switching: taught as real usage** *(judgement)*:
1. **Frequency decides.** Urban and diaspora speakers mix French (and Wolof in Dakar, English in
   the Gambia and Nigeria) into Pulaar, and everyday speech everywhere carries Arabic religious
   formulas [I]. Where natives normally use the loan, Okiri teaches the loan. Formal items
   (radio news, literacy texts) expect Pulaar.
2. **Pulaar grammar carries the sentence.** Loans take a class and its article (*waktuuji*,
   *degereeji* [V-att: W]). Learners are never required to mix, and pure Pulaar is never marked
   wrong.
3. **Register is taught explicitly:** A1 `islamic-everyday-formulas-ff`, A2
   `french-and-wolof-mixing`, B2 `code-switching-awareness-ff`, C1 `youth-and-diaspora-slang` and
   `register-switching`, C2 `social-meaning-of-variation`.
4. **Captions and grading.** Captions keep French, Wolof and Arabic spans as spoken and tag them
   (`launch-languages.md` §2.5). Tap-to-learn targets Pulaar words; French spans are not counted
   as Pulaar vocabulary.

**Native languages served:** en, es, zh-Hans, hi, pt-BR, fr (contrast notes below). French is
the largest practical source language for Fula learners [I]: Senegal, Mauritania and Guinea use
French in school and the state, and the largest diaspora is in France.

**Heritage learners are a core audience.** The US census counts 19,450 home speakers of Fula
[V-doc: `language-opportunity-research.md`]; France, Spain and Italy hold large Senegalese,
Mauritanian and Guinean communities [I]. Heritage learners understand family speech and lack the
hooks, the classes, the voice forms and writing. They place by a level check, not from A1
(judgement call 11).

**Reference descriptions.** No CEFR reference description exists for Fula as far as I know [I].
The order rests on:
- **Syl82:** Sylla, Y. (1982), *Grammaire moderne du pulaar*, Dakar: Les Nouvelles Éditions
  Africaines [I, from memory; not re-read].
- **FD84:** Fagerberg-Diallo, S. (1984), *A Practical Guide and Reference Grammar to the Fulfulde
  of Maasina* or her Pulaar course materials [I; check the exact title].
- **Arn70:** Arnott, D. W. (1970), *The Nominal and Verbal Systems of Fula*, Oxford: Clarendon
  [I] (Gombe Fulfulde; for classes, extensions and mutation).
- **McI84:** McIntosh, M. (1984), *Fulfulde Syntax and Verbal Morphology*, Boston: KPI [I] (for the
  Eastern recognition concepts).
- **PC-SN:** Peace Corps, *Pulaar language manual* (ED 290 339), and **PC-GN:** Caudill, H. and
  Diallo, O. B. (2000), *Learner's guide to Pular (Fuuta Jallon)*, Peace Corps Guinea: both found
  online today [V: existence]; contents [I].
- **Nia:** Niang, M. O., *Pulaar-English / English-Pulaar Standard Dictionary*, Hippocrene, about
  30,000 entries [V: publisher description]; not read.
- **WP** [V, secondary]: Wikipedia, Fula language, Pulaar language, Pular language and Nigerian
  Fulfulde, read today for speaker numbers, varieties, mutation, class counts, the alphabet and
  ADLaM.
- **r12a** [V]: R. Ishida, *Fula (Latin) orthography notes*, read today for letters, regional
  spellings, apostrophes and capitals.
- **ARPRIM** [V]: the Mauritanian Pulaar association's French-Pulaar terminology (8,422 entries)
  and parallel sentences on Hugging Face, read today.
- **Counts [M]:** the W, Of, Oj, WA and FL transcripts above.
- **CEFR:** the shared communicative ids of `can-do.md` §2.

---

## Summary across levels

| | A1 | A2 | B1 | B2 | C1 | C2 | Total |
|---|---|---|---|---|---|---|---|
| Grammar | 24 | 20 | 14 | 8 | 3 | 3 | 72 |
| Vocabulary | 14 | 10 | 7 | 7 | 5 | 2 | 45 |
| Pronunciation | 9 | 3 | 2 | 2 | 2 | 2 | 20 |
| Phrasing | 5 | 5 | 11 | 10 | 9 | 7 | 47 |
| Register | 4 | 4 | 3 | 4 | 5 | 3 | 23 |
| **All concepts** | 56 | 42 | 37 | 31 | 24 | 17 | 207 |
| **Counted for level-up** (excluding pronunciation, D8) | 47 | 39 | 35 | 29 | 22 | 15 | 187 |

| | A1 | A2 | B1 | B2 | C1 | C2 |
|---|---|---|---|---|---|---|
| **In one line** | Greets properly, introduces self and family, buys at the market, counts, says what is happening now with *miɗo* | Talks about the past and habits, uses the three voices, plural forms and mutation, *ngam*, *so* and *ɓuri* | Independent on familiar topics: relatives, focus with *ko*, conditions, reported speech; follows radio and slow news | Follows news, drama and talk shows; argues and hedges; knows Pular words and forms | Fluent: proverbs, oral genres, irony, register switching; recognises Eastern Fulfulde | Understands everything including epic and Central varieties by ear; mediates between countries, generations and the diaspora |
| **Receptive vocabulary target, cumulative lemmas** (planning numbers, not measured) | ~1,000 | ~2,000 | ~3,000 | ~5,000 | ~7,000+ | ~10,000+ |
| **Feed media the learner can follow** | Learner channels, children's songs and cartoons, slow family vlogs | Cooking and daily-life vlogs, simple interviews, sung lines with captions | Radio magazines (RFI Fulfulde), clear talk shows, slow drama | Series (Marodi TV Pulaar, Fulbe Production), news, comedy theatre | Fast comedy, rap Pulaar, sermons and religious commentary, song lyrics | Anything: epic and praise song, Central and Eastern Fulfulde, wordplay-heavy comedy |

**Total:** 207 concepts. Grammar is front-loaded:
- **A1–B1** carry the classes and articles, mutation, the progressive set, the three voices, the
  infinitive and the extensions, focus with *ko*, relatives and the subordinate forms.
- **B2 and up** lean on register, variety and phrasing, as in the Somali, Swahili and Haitian
  Creole maps *(judgement)*.

**Shared ids moved, kept or added.**
- **Moved to A2:** `clothing-vocab`, to keep A1 near 55 while the class system gets room
  *(judgement)*.
- **Kept:** `question-intonation` at A1, because speech often marks yes or no questions by
  intonation alone [I] (judgement call 7).
- **Fula-specific additions** (examples): the class system (`noun-classes-ff`,
  `definite-article-ff`, `consonant-mutation-nouns`, `noun-class-system-full`), the verb system
  (`progressive-subject-set`, `verb-voices-ff`, `past-noo`, `plural-verb-mutation`,
  `verbal-extensions-productive`), focus (`copula-ko`, `focus-constructions-ff`), the hooked
  consonants (`implosives-b-d`, `hooked-y`), variety (`variety-awareness-ff`,
  `pular-pulaar-lexical-differences`, `eastern-fulfulde-recognition`), culture
  (`pulaaku-and-indirectness`, `cattle-and-pastoral-vocab`, `oral-genres-vocab`,
  `status-and-lineage-awareness`).

---

## Level by level

### A1: Breakthrough

**Can do:** `cando.a1.*` in `can-do.md` §1.

**Setting adaptation:**
- places: the weekly market (*luumo*), the village or town (*wuro*), the mosque, the river
  crossing, a shared taxi;
- money: CFA francs in Senegal, ouguiya in Mauritania, dalasi in the Gambia, Guinean francs;
  mobile money everywhere [I];
- people: greeting elders first and at length, addressing older people by kin terms;
- for diaspora learners: a family video call, a naming ceremony, a family WhatsApp group.

**Concepts (56)**
- Grammar (24): `noun-classes-ff`, `definite-article-ff`, `person-class-o-be`, `subject-pronouns-ff`, `inclusive-exclusive-we-ff`, `emphatic-pronouns-ff`, `progressive-subject-set`, `stative-verbs-ff`, `completive-active-ff`, `incompletive-active-ff`, `negation-ff`, `copula-ko`, `woni-wonaa`, `existential-woodi-alaa`, `have-jogii`, `possessives-ff`, `place-words-ff`, `yes-no-questions-ff`, `question-words-ff`, `numbers-agreement-ff`, `imperative-ff`, `locatives-e-nder`, `e-and-with`, `mutation-awareness-ff`
- Vocabulary (14): `everyday-vocab`, `numbers-time`, `family-vocab`, `food-drink-vocab`, `home-vocab`, `colors-vocab`, `body-vocab`, `weather-vocab`, `places-town-vocab`, `directions-vocab`, `jobs-vocab`, `days-months-seasons`, `common-adjectives`, `common-verbs`
- Pronunciation (9): `implosives-b-d`, `hooked-y`, `prenasalised-consonants-ff`, `palatals-c-j-ny`, `velar-nasal-ff`, `long-vowels-ff`, `geminates-ff`, `alphabet-and-spelling-aloud`, `question-intonation`
- Phrasing (5): `introducing-yourself`, `likes-and-dislikes`, `everyday-transactions`, `simple-online-posts`, `relaying-simple-information`
- Register (4): `greetings-politeness`, `islamic-everyday-formulas-ff`, `kin-and-address-terms-ff`, `variety-awareness-ff`

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `noun-classes-ff` | grammar | Every noun belongs to a class shown by its ending; the class chooses the article, the pronouns and every agreeing word, so each noun is learnt together with its class word | *yimɓe ɓee*, *leydi ndii* [V-att: W] | — | WP [V, secondary]; Syl82 [I] |
| `definite-article-ff` | grammar | The article follows the noun and copies its class (oo, ɓee, ndee, ndii, ngal, ngoo, kii, nguu, nduu, ɗee, ɗii); there is no word for a | *oo*, *ndee*, *ngal*, *ndii* [V-att: W] | `noun-classes-ff` | Syl82 [I]; counts [M] |
| `person-class-o-be` | grammar | The two person classes, singular o and plural ɓe (neɗɗo and yimɓe, debbo and rewɓe); the classes learners meet first and most often | *neɗɗo*, *yimɓe* [V-att: W, Of] | `noun-classes-ff` | Syl82 [I] |
| `subject-pronouns-ff` | grammar | mi, a, o, en, min, on and ɓe before the verb; o covers he and she alike, and class pronouns (ndi, ngal, ɗum) stand for things | *mi*, *o*, *ɓe*, *ɗum* [V-att: Of] | — | Syl82 [I] |
| `inclusive-exclusive-we-ff` | grammar | en includes the listener and min leaves them out; the same split runs through the possessives and the progressive set (verify how strictly fast speech keeps it) | *en*, *min* [V-att: Of] | `subject-pronouns-ff` | Syl82 [I] |
| `emphatic-pronouns-ff` | grammar | miin, aan, kaŋko (also written kanko), enen, minen, onon and kamɓe, for emphasis, one-word answers and after ko | *miin*, *kaŋko*, *kanko* [V-att: Of, W] | `subject-pronouns-ff` | Syl82 [I]; spelling counts [M] |
| `progressive-subject-set` | grammar | miɗo, aɗa, omo, eɗen, meɗen, eɗon and eɓe (and ina after a noun subject) say what is happening now and what someone is like; among the most frequent words in Pulaar speech | *miɗo*, *aɗa*, *eɓe* [V-att: Of]; *ina* [V-att: W] | `subject-pronouns-ff` | Syl82 [I]; counts [M] |
| `stative-verbs-ff` | grammar | Verbs of state use the completive form for the present: yiɗi (want, love), anndi (know), waawi (can), foti (should); miɗo yiɗi is the everyday I want | *yiɗi*, *anndi*, *waawi*, *foti* [V-att: Of] | `progressive-subject-set` | Syl82 [I]; counts [M] |
| `completive-active-ff` | grammar | Completed actions with -ii (and -i after ko and in relatives); what you did, in a post or a voice message | *waɗii*, *heɓii* [V-att: Of, W] | `subject-pronouns-ff` | Syl82 [I] |
| `incompletive-active-ff` | grammar | Future and habit with -ay at the end of a clause and -a when something follows the verb; the same form covers I will go and I go (verify the -ay and -a rule with the linguist) | *yaha* [V-att: Of]; *yahay* [V-att: Oj] | `subject-pronouns-ff` | Syl82 [I] |
| `negation-ff` | grammar | Negative completive in -aani, negative incompletive in -ataa, the stative negative in -aa (anndaa, I don't know), and alaa for no and there is none | *waawataa*, *heɓaani* [V-att: Of]; *anndaa*, *alaa* [V-att: W] | `completive-active-ff`, `incompletive-active-ff` | Syl82 [I] |
| `copula-ko` | grammar | ko identifies and introduces (it is, this is); with a name or pronoun it makes the simplest sentence, and it is the second most frequent word in every Pulaar sample counted here | *ko* [V-att: W, Of, Oj] | — | Syl82 [I]; counts [M] |
| `woni-wonaa` | grammar | woni (is, is the one) and its negative wonaa (is not), including the very frequent ko ... woni frame | *woni*, *wonaa* [V-att: Of, W] | `copula-ko` | Syl82 [I] |
| `existential-woodi-alaa` | grammar | woodi (there is, exists; also have with a person subject) and alaa or walaa (there is none); walaa is the Pular form | *woodi* [V-att: Of, Oj]; *walaa* [V-att: Oj] | `negation-ff` | Syl82 [I]; counts [M] |
| `have-jogii` | grammar | jogii (have, hold) and woodi with a person subject for possession; which one speakers prefer differs by variety (verify) | *jogii* [V-att: Of, W] | `stative-verbs-ff` | Syl82 [I] |
| `possessives-ff` | grammar | Possessive words after the noun: am, maa, makko (mum for his or her own), men, meeɗen, mon, maɓɓe | *am*, *maa*, *makko*, *maɓɓe* [V-att: Of, W] | `definite-article-ff` | Syl82 [I] |
| `place-words-ff` | grammar | ɗoo (here), ɗoon (there), toon (over there), and the class word with ɗoo for this one | *ɗoo*, *ɗoon*, *toon* [V-att: Of, Oj] | — | Syl82 [I] |
| `yes-no-questions-ff` | grammar | Yes or no questions by rising intonation, often with an opening question particle (verify which particle each variety prefers), and the answers eey and alaa | *eey* [V-att: Of]; *alaa* [V-att: W] | `subject-pronouns-ff` | PC-SN [I] |
| `question-words-ff` | grammar | hol (which, what) and its compounds for what, where, how and when; Pular says toy (where), noy (how) and ɗume (what) instead, and both sets are accepted | *hol* [V-att: Of, W]; *toy*, *noy*, *ɗume* [V-att: Oj] | `yes-no-questions-ff` | PC-SN [I]; PC-GN [I] |
| `numbers-agreement-ff` | grammar | Numbers follow the noun; with people they take person forms (ɗiɗo), and teens and tens are built with e (sappo e ɗiɗo); go'o and gooto both mean one | *ɗiɗi*, *ɗiɗo*, *gooto* [V-att: W, Of] | `noun-classes-ff` | Syl82 [I] |
| `imperative-ff` | grammar | The bare verb root for one person, a plural ending for several, the negative command, and the frequent short irregulars such as come (verify each form with the linguist) | — | `subject-pronouns-ff` | PC-SN [I] |
| `locatives-e-nder` | grammar | e (at, in, on), nder (inside), to (at, to a place), dow (on top), les (under), yeeso (in front) and ɓaawo (behind) | *nder*, *dow*, *to*, *yeeso* [V-att: Of, W]; *ɓaawo* [V-att: Oj] | — | Syl82 [I] |
| `e-and-with` | grammar | e joins nouns and numbers and means with; it is the most frequent word in every Pulaar and Pular sample counted here | *e* [V-att: W, Of, Oj] | — | counts [M] |
| `mutation-awareness-ff` | grammar | Noticing that a word's first consonant can change between singular and plural, so both forms are learnt as a pair; the rules come at A2 | *gorko*, *worɓe*; *debbo*, *rewɓe* [V-att: W] | `noun-classes-ff` | WP [V, secondary] |
| `everyday-vocab` | vocabulary | The core high-frequency words for people, things and daily life from the spoken list, each noun learnt with its class word | *neɗɗo*, *huunde* [V-att: Of] | — | CEFR; frequency list |
| `numbers-time` | vocabulary | Numbers to the thousands (go'o, ɗiɗi, tati ... sappo, noogaas, teemedere, ujunere), prices in CFA francs, ouguiya or dalasi, phone numbers, clock times and dates | *go’o*, *tati*, *sappo*, *noogaas*, *teemedere* [V-att: W] | — | CEFR; counts [M] |
| `family-vocab` | vocabulary | Close and extended family, with separate words for older and younger siblings and for mother's-side and father's-side relatives | *baaba*, *neene*, *miñiiko* [V-att: W]; *goggo* [V-att: Oj] | — | CEFR; PC-SN [I] |
| `food-drink-vocab` | vocabulary | Everyday foods and drinks (rice, milk, fish, millet, tea), meals and the words of a small eating place | *maaro*, *kosam*, *liɗɗi*, *teewu* [V-att: Of, W] | — | CEFR |
| `home-vocab` | vocabulary | House, compound, rooms, furniture and everyday objects | *suudu*, *galle* [V-att: Of, W] | — | CEFR |
| `colors-vocab` | vocabulary | The basic colour words and how they agree with the noun | — | — | CEFR |
| `body-vocab` | vocabulary | Body parts, with their classes | *hoore* [V-att: Of] | — | CEFR |
| `weather-vocab` | vocabulary | Heat, sun, wind, rain and the rainy and dry seasons that organise the year | *naange*, *henndu*, *toɓo* [V-att: W] | — | CEFR |
| `places-town-vocab` | vocabulary | Village and town, market, mosque, school, clinic and bus station, as on signs and in directions | *wuro* [V-att: Of, Oj]; *duɗal* [V-att: W] | — | CEFR |
| `directions-vocab` | vocabulary | Left, right, straight on, near and far, and the place words for in front, behind and on top | — | `locatives-e-nder` | CEFR |
| `jobs-vocab` | vocabulary | Naming jobs, many built with -oowo (the one who does) | *golloowo*, *jannginoowo* [V-att: W] | `person-class-o-be` | CEFR; Syl82 [I] |
| `days-months-seasons` | vocabulary | The days of the week (Arabic-origin names), lewru for month and moon, hitaande for year, and the seasons of the Sahel year | *altine*, *talaata*, *alarba*, *alkamiisa*, *aljumaa*, *aset*, *alet*, *lewru*, *hitaande* [V-att: W] | `numbers-time` | CEFR; counts [M] |
| `common-adjectives` | vocabulary | The most frequent qualities (big, small, good, new, old, many), each with its class forms | *mawɗo*, *keso* [V-att: W, Of] | `noun-classes-ff` | CEFR; frequency list |
| `common-verbs` | vocabulary | The most frequent verbs, learnt by the infinitive and the completive (do, go, eat, get, say, see, want) | *waɗde*, *ñaamde*, *yahde*, *heɓde* [V-att: Of] | `subject-pronouns-ff` | CEFR; frequency list |
| `implosives-b-d` | pronunciation | ɓ and ɗ are implosive (made by pulling air in), and they contrast with plain b and d; learners and casual typists drop the hook, which changes words | *ɓe*, *ɗum*, *neɗɗo* [V-att: Of] | — | r12a [V]; WP [V, secondary] |
| `hooked-y` | pronunciation | ƴ is a glottalised y, rare but in very frequent words; Nigerian spelling writes it 'y | *moƴƴi* [V-att: Of] | `implosives-b-d` | r12a [V] |
| `prenasalised-consonants-ff` | pronunciation | Prenasalised stops are single sounds and often start a word (no vowel before them); they also mark plural verb forms | *ndiyam*, *ngam*, *mbaawi* [V-att: W, Of] | — | r12a [V] |
| `palatals-c-j-ny` | pronunciation | c (as in church), j (as in jam) and the palatal nasal, written ñ in Senegal and Mauritania, ɲ in Guinea and ny in the East | *ñande* [V-att: W] | — | r12a [V] |
| `velar-nasal-ff` | pronunciation | ŋ is the ng of sing, and it can come between vowels or start a word | *kaŋko* [V-att: W] | — | r12a [V] |
| `long-vowels-ff` | pronunciation | Doubled vowels are long and length can change meaning; the card checks length from the first lesson | *hoore*, *noogaas* [V-att: Of, W] | — | r12a [V] |
| `geminates-ff` | pronunciation | Double consonants are held longer and are written double | *neɗɗo*, *maɓɓe* [V-att: Of] | `long-vowels-ff` | Syl82 [I] |
| `alphabet-and-spelling-aloud` | pronunciation | The Pulaar Latin alphabet with ɓ ɗ ƴ ŋ ñ, doubled vowels and the apostrophe, and spelling a name aloud (often with French letter names) (verify) | — | `implosives-b-d` | r12a [V] |
| `question-intonation` | pronunciation | Rising intonation that marks a yes or no question in speech, with or without a particle (verify how often speech relies on intonation alone) | — | `yes-no-questions-ff` | [I] |
| `introducing-yourself` | phrasing | Name (with the family name, which carries social meaning), where you are from and live, your work and the languages you speak | — | `copula-ko`, `greetings-politeness` | CEFR |
| `likes-and-dislikes` | phrasing | Saying what you like, want or do not like with yiɗi and its negative | *miɗo yiɗi* [I] | `stative-verbs-ff`, `negation-ff` | CEFR |
| `everyday-transactions` | phrasing | Buying at the market, asking the price and bargaining politely, taking a taxi or a shared car | — | `numbers-time`, `question-words-ff` | CEFR |
| `simple-online-posts` | phrasing | Short posts, greetings in a family WhatsApp group, reactions, and a form with personal details | — | `completive-active-ff`, `likes-and-dislikes` | CEFR |
| `relaying-simple-information` | phrasing | Passing on a name, price, place or time from a sign or another person, for example for a grandparent | — | `numbers-time` | CEFR |
| `greetings-politeness` | register | The long greeting exchange (peace, the household, the work, the health) with its expected reply of peace only, thanks and leave-taking; greeting comes before any question or request | *jam*, *tan* [V-att: Of, W]; *Jam tan.* [I] | — | PC-SN [I]; [I] |
| `islamic-everyday-formulas-ff` | register | The salaam greeting, God willing, praise be to God and blessings woven into ordinary talk; understood and accepted, never required | *Allah* [V-att: Of, Oj] | `greetings-politeness` | [I] |
| `kin-and-address-terms-ff` | register | Addressing people by kin terms and titles rather than a polite you; elders as father and mother; the joking relationships between cousins and between some family names | *baaba*, *neene* [V-att: W] | `family-vocab`, `greetings-politeness` | [I] |
| `variety-awareness-ff` | register | Okiri teaches Pulaar (Senegal, Mauritania, Gambia); Pular (Guinea) forms are accepted and labelled; Fulfulde of Mali, Burkina, Niger, Nigeria and Cameroon is recognised later; one language, many varieties | *ina* [V-att: W] / *ɗon* [V-att: Oj] | — | WP [V, secondary]; counts [M] |

**Placement.**
- **The class system starts at A1** *(judgement)*. A learner cannot say "the" or "my" without the
  noun's class word, and the class words (*oo*, *ndee*, *ngal*, *ndii*) are among the most
  frequent tokens in the W sample [M].
- **The progressive set is A1.** *miɗo* is the 7th most frequent word and *aɗa* the 9th in the
  spontaneous Of sample (465 and 291 tokens) [M]; real speech cannot be followed without them.
- **Two tenses at A1** (completive and incompletive) plus state verbs: they cover what you did,
  what you will do and what you want *(judgement)*.
- **Mutation is noticed at A1 and taught at A2.** Frequent pairs (*gorko*, *worɓe*; *debbo*,
  *rewɓe* [V-att: W]) are learnt as vocabulary first.
- **Pronunciation is heavy at A1** (nine concepts): the hooks, prenasalised stops, ŋ and ñ, long
  vowels and double consonants change words, and heritage learners often lack them in writing
  *(judgement)*. Pronunciation does not count for level-up (D8).

### A2: Waystage

**Can do:** `cando.a2.*` in `can-do.md` §1. **Setting:** mobile money and sending money home,
buses and river crossings, the clinic, family occasions and the two Eids.

**Concepts (42)**
- Grammar (20): `consonant-mutation-nouns`, `plural-classes-ff`, `diminutive-classes-ff`, `class-agreement-modifiers`, `adjectival-verbs-ff`, `verb-voices-ff`, `past-noo`, `infinitives-ff`, `modals-ff`, `plural-verb-mutation`, `object-pronouns-ff`, `verbal-extensions-intro`, `clause-linking-ff`, `conditional-so-intro`, `comparison-buri`, `time-clauses-ff`, `reported-speech-intro`, `relative-intro-ff`, `focus-ko-intro`, `negation-all-voices`
- Vocabulary (10): `shopping-money-vocab`, `travel-transport-vocab`, `health-vocab`, `daily-routine-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab`, `nature-and-animals-vocab`, `clothing-vocab`, `loanword-layers-ff`
- Pronunciation (3): `glottal-stop-ff`, `word-stress-ff`, `sounds-across-varieties`
- Phrasing (5): `everyday-connectors`, `invitations-and-arrangements`, `online-transactions`, `relaying-the-main-point`, `group-task-language`
- Register (4): `polite-requests`, `informal-messages`, `occasion-formulas-ff`, `french-and-wolof-mixing`

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `consonant-mutation-nouns` | grammar | The initial consonant alternates by class between plain, stop and nasal grades (w b mb, r d nd, y j nj, f p, s c, h k); learnt through frequent singular and plural pairs (verify the Pulaar set) | *gorko*, *worɓe* [V-att: W] | `mutation-awareness-ff`, `person-class-o-be` | WP [V, secondary]; Syl82 [I] |
| `plural-classes-ff` | grammar | Plurals in ɓe for people, ɗe and ɗi for most things, and -ji or -uuji, the productive plural for loans | *waktuuji*, *degereeji* [V-att: W] | `noun-classes-ff` | Syl82 [I]; counts [M] |
| `diminutive-classes-ff` | grammar | ngel (and its plural kon) for small things and endearment, and the augmentative classes for big or coarse ones (verify the augmentative set in Pulaar) | *ngel* [V-att: Of, Oj] | `noun-classes-ff` | Syl82 [I] |
| `class-agreement-modifiers` | grammar | Adjectives and many numerals take the class ending of their noun and the matching first consonant | *mawɗo* [V-att: Of, W] | `consonant-mutation-nouns` | Syl82 [I] |
| `adjectival-verbs-ff` | grammar | Many qualities are state verbs (moƴƴi, is good; ɓooyi, has lasted long) used after a noun with ina or with the progressive set | *moƴƴi* [V-att: Of]; *ɓooyi* [V-att: W] | `stative-verbs-ff` | Syl82 [I] |
| `verb-voices-ff` | grammar | Every tense comes in three voices: active (-ii), middle (doing to or for oneself) and passive (-aama); many everyday verbs are middle only (verify the middle endings) | *sowaama*, *feccaama* [V-att: W] | `completive-active-ff` | Syl82 [I] |
| `past-noo` | grammar | -noo after the verb sets a state or action in the past (was, used to, had), the tense of childhood and how things were | *wonnoo* [V-att: W, Of, Oj]; *yahratnoo* [V-att: W] | `completive-active-ff` | Syl82 [I] |
| `infinitives-ff` | grammar | The infinitive after want, can, must and begin: -de or -ude (active), -aade (middle), -eede (passive) | *yahde*, *ñaamde*, *waɗde* [V-att: Of] | `incompletive-active-ff` | Syl82 [I]; counts [M] |
| `modals-ff` | grammar | waawi with an infinitive (can), foti (should), yiɗi (want) and sey (must, nothing but) | *waawi*, *foti* [V-att: Of]; *sey* [V-att: Of, Oj] | `infinitives-ff`, `stative-verbs-ff` | Syl82 [I] |
| `plural-verb-mutation` | grammar | With en, on, ɓe and plural nouns some tenses nasalise the verb's first consonant (eɗen mbaawi); Pular does not mutate verbs, and both are accepted | *eɗen mbaawi* [V-att: W] | `consonant-mutation-nouns`, `completive-active-ff` | WP [V, secondary]; Syl82 [I] |
| `object-pronouns-ff` | grammar | Object pronouns after the verb (him or her, them, me, you), some fused to the verb ending (verify the full set with the linguist) | *mo* [V-att: Of] | `subject-pronouns-ff` | Syl82 [I] |
| `verbal-extensions-intro` | grammar | Suffixes that add meaning before the tense ending: for someone, with or by means of, go and do, back or again, make do; learnt first in frequent verbs | *hollitde* [V-att: W] | `infinitives-ff` | Syl82 [I] |
| `clause-linking-ff` | grammar | kono (but), sabu (because), ngam (so that, because), kadi (also, again), walla or malla (or), noon (so, then) and etee (moreover, in writing) | *kono*, *sabu*, *kadi*, *malla* [V-att: Of]; *etee* [V-att: W] | `e-and-with` | counts [M] |
| `conditional-so-intro` | grammar | so introduces real conditions and whenever clauses, often with tawii (if it turns out that) | *so*, *tawii* [V-att: Of, W] | `clause-linking-ff` | Syl82 [I] |
| `comparison-buri` | grammar | ɓuri (surpass) makes comparatives and superlatives, as in the most frequent ko ɓuri heewde (most of all) | *ɓuri* [V-att: Of, W]; *ɓuri heewde* [V-att: W] | `adjectival-verbs-ff` | Syl82 [I] |
| `time-clauses-ff` | grammar | nde (when), caggal (after), hade (before), haa (until, as far as) and gila (since) | *caggal*, *hade*, *haa*, *gila* [V-att: W] | `clause-linking-ff` | counts [M] |
| `reported-speech-intro` | grammar | wi'i (said) for quotation and wonde (that) for reported content, in conversation and radio news | *wi’i*, *wonde* [V-att: W] | `completive-active-ff` | Syl82 [I] |
| `relative-intro-ff` | grammar | The class word used as a relative in frequent chunks (the person who, the thing that); full relatives at B1 | *mo*, *nde* [V-att: Of, W] | `definite-article-ff` | Syl82 [I] |
| `focus-ko-intro` | grammar | ko before a phrase puts it in focus (it is today that ...), and the verb then takes a shorter form (verify the forms) | *ko* [V-att: W, Of] | `copula-ko`, `completive-active-ff` | Syl82 [I] |
| `negation-all-voices` | grammar | Negatives of the middle and passive, of the progressive and of commands | *heɓaani* [V-att: Of, W] | `negation-ff`, `verb-voices-ff` | Syl82 [I] |
| `shopping-money-vocab` | vocabulary | Shops, quantities, change, mobile money (Wave, Orange Money) and sending money home; ceede and kaalis for money | *ceede* [V-att: Of, Oj]; *kaalis* [V-att: W, Of] | `numbers-time` | CEFR; counts [M] |
| `travel-transport-vocab` | vocabulary | Buses, shared taxis, river crossings, flights, tickets and fares | — | `directions-vocab` | CEFR |
| `health-vocab` | vocabulary | Illness, pain, the pharmacy and the clinic | — | `body-vocab` | CEFR |
| `daily-routine-vocab` | vocabulary | Daily activities, including the prayer times many days are organised around | *subaka*, *jamma* [V-att: W, Of] | `common-verbs` | CEFR |
| `leisure-sports-vocab` | vocabulary | Football, wrestling, music, visits and family events | — | — | CEFR |
| `describing-people` | vocabulary | Appearance and character | — | `common-adjectives` | CEFR |
| `feelings-vocab` | vocabulary | Emotions and states, many of them state verbs | — | `adjectival-verbs-ff` | CEFR |
| `nature-and-animals-vocab` | vocabulary | Animals, plants, river and landscape, with cattle, sheep and goats at the centre | *nagge* [V-att: Of, W]; *mbaalu* [V-att: W] | — | CEFR |
| `clothing-vocab` | vocabulary | Everyday clothes and West African garments | — | — | CEFR |
| `loanword-layers-ff` | vocabulary | How loans are adapted and given a class: the Arabic layer of religion and time, French in school, state and technology, Wolof in Dakar, English in the Gambia and Nigeria | *waktuuji*, *degereeji*, *Afrik* [V-att: W] | `plural-classes-ff` | WP [V, secondary]; [I] |
| `glottal-stop-ff` | pronunciation | The glottal stop written with an apostrophe inside words; real text uses three different apostrophe characters, which Okiri folds | *go’o* [V-att: W]; *go'o* [V-att: Of, Oj] | `long-vowels-ff` | r12a [V]; counts [M] |
| `word-stress-ff` | pronunciation | Stress falls by syllable weight, and long vowels and double consonants give Pulaar its rhythm; no tones to learn (verify the stress rule) | — | `long-vowels-ff` | [I] |
| `sounds-across-varieties` | pronunciation | Recognising how Pular and Eastern Fulfulde speakers say the same words differently; recognition only, never scored **Recognition only.** | *ñ* / *ɲ* / *ny* [V: r12a] | `palatals-c-j-ny` | r12a [V]; [I] |
| `everyday-connectors` | phrasing | and, but, then, because and so, to join simple sentences | — | `clause-linking-ff` | CEFR |
| `invitations-and-arrangements` | phrasing | Inviting, accepting and declining (politely and indirectly), and fixing a time and place | — | `numbers-time`, `incompletive-active-ff` | CEFR |
| `online-transactions` | phrasing | Paying and confirming with mobile money, topping up a phone, and booking a ticket | — | `shopping-money-vocab` | CEFR |
| `relaying-the-main-point` | phrasing | Passing on the main point of a short notice, voice note or announcement | — | `everyday-connectors` | CEFR |
| `group-task-language` | phrasing | Suggesting, asking what others think and sharing out a simple task | — | `modals-ff` | CEFR |
| `polite-requests` | register | Asking with a greeting first, softening with address terms and blessings, and asking through a third person when the request is big | — | `imperative-ff`, `kin-and-address-terms-ff` | [I] |
| `informal-messages` | register | Chat and voice-note style: dropped hooks (b for ɓ), French and Wolof words and short greetings; recognised, and accepted in chat-style answers | *himbe* / *himɓe* [V-att: FL] | `greetings-politeness` | counts [M] |
| `occasion-formulas-ff` | register | Condolences, wishes for the fasting month and the two Eids, congratulations on a wedding or a naming ceremony, and the replies each expects | *julde* [V-att: Of, Oj]; *koorka* [V-att: W] | `islamic-everyday-formulas-ff` | [I] |
| `french-and-wolof-mixing` | register | Urban and diaspora speakers mix French (and Wolof in Dakar, English in the Gambia and Nigeria) into Pulaar sentences; Okiri accepts the words natives use and never requires them | — | `loanword-layers-ff` | [I] |

**Placement.**
- **Mutation and the three voices are A2** *(judgement)*: plurals, storytelling and the passive of
  everyday news need them, and the passive in *-aama* is already frequent in plain texts (*sowaama*
  17 times in W) [M].
- **`past-noo` is A2**, because talking about childhood and how things were is an A2 can-do.
- **The connectors are frequency-led.** *kadi* (649), *sabu* (524), *kono* (194) and *malla* (182)
  are in the top 100 of Of [M]; *etee* appears only in written W text (81, and 0 in Of) [M], so it
  is taught for reading, not for speech.
- **`french-and-wolof-mixing` is A2** *(judgement)*: urban clips mix from the start, and the
  learner needs to know it is normal and accepted.

### B1: Threshold

**Can do:** `cando.b1.*` in `can-do.md` §1. **Setting:** offices and forms, radio magazines (RFI
Fulfulde), relaying between an elder and a French-speaking relative, renting a room in Dakar or
Nouakchott.

**Concepts (37)**
- Grammar (14): `relative-clauses-ff`, `relative-verb-forms-ff`, `focus-constructions-ff`, `conditional-so-full`, `subjunctive-optative-ff`, `purpose-ngam`, `verbal-extensions-productive`, `middle-passive-full`, `obligation-ff`, `reported-speech-ff`, `verbal-nouns-ff`, `derived-nouns-ff`, `noun-class-system-full`, `narrative-sequence-ff`
- Vocabulary (7): `work-and-study-vocab`, `technology-internet-vocab`, `housing-vocab`, `everyday-admin-vocab`, `false-friends`, `cattle-and-pastoral-vocab`, `large-numbers-and-ordinals`
- Pronunciation (2): `connected-speech-ff`, `variety-accent-recognition`
- Phrasing (11): `spoken-fillers`, `idioms`, `sequencing-a-story`, `expressing-opinion`, `cause-and-consequence`, `complaints-and-problems`, `hopes-plans-ambitions`, `online-comments-and-replies`, `summarising-a-short-text`, `checking-understanding`, `informal-go-between`
- Register (3): `formal-register`, `pulaaku-and-indirectness`, `formal-letter-conventions`

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `relative-clauses-ff` | grammar | Relative clauses after the noun with the class pronoun (mo, ɓe, nde, ngal ...) and the relative verb forms | *mo*, *nde* [V-att: W] | `relative-intro-ff`, `consonant-mutation-nouns` | Syl82 [I] |
| `relative-verb-forms-ff` | grammar | After ko, in relatives and in question-word questions the verb takes its relative forms; the wrong form is understood but sounds foreign (verify the full paradigm) | — | `relative-clauses-ff`, `focus-ko-intro` | Syl82 [I]; McI84 [I] |
| `focus-constructions-ff` | grammar | Putting the subject, object, place or time in focus with ko and the matching verb form; the normal way to answer who, what, where and when | — | `relative-verb-forms-ff` | Syl82 [I] |
| `conditional-so-full` | grammar | Real conditions with so, unreal ones with -noo, and if not and otherwise (verify the counterfactual forms) | — | `conditional-so-intro`, `past-noo` | Syl82 [I] |
| `subjunctive-optative-ff` | grammar | yo with the subjunctive for wishes, blessings and indirect commands, and the inclusive plural for let's (verify the forms) | *yo* [V-att: Of, W] | `incompletive-active-ff` | Syl82 [I] |
| `purpose-ngam` | grammar | ngam with an infinitive or subjunctive for in order to, and ngam as because | *ngam* [V-att: W, Of, Oj] | `infinitives-ff`, `clause-linking-ff` | Syl82 [I] |
| `verbal-extensions-productive` | grammar | Causative, associative, reciprocal, repetitive and instrumental extensions, how two of them combine, and how dictionaries list the result | — | `verbal-extensions-intro`, `verb-voices-ff` | Syl82 [I]; Arn70 [I] |
| `middle-passive-full` | grammar | The incompletive, progressive and negative forms of the middle and passive, and the verbs that exist only in the middle | — | `verb-voices-ff`, `negation-all-voices` | Syl82 [I] |
| `obligation-ff` | grammar | foti, sey and impersonal it is proper or necessary constructions (verify the impersonal forms) | *sey*, *foti* [V-att: Of] | `modals-ff` | Syl82 [I] |
| `reported-speech-ff` | grammar | Indirect speech with wonde and quotation with wi'i; pronouns shift, tenses mostly do not (verify) | *wonde* [V-att: W, Of] | `reported-speech-intro`, `relative-verb-forms-ff` | Syl82 [I] |
| `verbal-nouns-ff` | grammar | Nouns made from verbs (learning, work, eating) used as subjects and objects and in news style | *njangol* [V-att: Of]; *golle* [V-att: W, Of] | `infinitives-ff` | Syl82 [I] |
| `derived-nouns-ff` | grammar | -oowo for the doer (singer), -orde or -irde for the place (seat), -irgal for the tool | *jimoowo* [V-att: W, Of]; *jooɗorde* [V-att: W] | `verbal-nouns-ff` | Syl82 [I] |
| `noun-class-system-full` | grammar | All the classes (about 21 to 25, depending on the variety and the count) with their article, pronoun and agreement forms, and the tendencies that help guess a new noun's class (verify the Pulaar count) | *ngol*, *nduu*, *nguu* [V-att: W] | `consonant-mutation-nouns`, `diminutive-classes-ff` | WP [V, secondary]; Syl82 [I] |
| `narrative-sequence-ff` | grammar | tawi (it happened that, while), caggal ɗuum (after that) and the narrative pattern of completive verbs | *tawi* [V-att: Of]; *caggal ɗuum* [V-att: W] | `time-clauses-ff`, `past-noo` | counts [M] |
| `work-and-study-vocab` | vocabulary | Workplace, school, Qur'anic school, university and exam words | *deftere*, *defte* [V-att: Of, W] | `jobs-vocab` | CEFR |
| `technology-internet-vocab` | vocabulary | Phones, apps and the internet: French loans next to the Pulaar coinages of literacy associations | — | `loanword-layers-ff` | CEFR; ARPRIM [V] |
| `housing-vocab` | vocabulary | Renting, rooms, the compound, water and power, repairs and neighbours | — | `home-vocab` | CEFR |
| `everyday-admin-vocab` | vocabulary | Forms, ID, passports, offices, appointments and fees; names and family names on forms | — | — | CEFR |
| `false-friends` | vocabulary | Loans whose meaning has shifted from French, Arabic or Wolof, keyed by native language | — | `loanword-layers-ff` | [I] |
| `cattle-and-pastoral-vocab` | vocabulary | The vocabulary of herding and cattle that runs through songs, proverbs and identity: cows by age and colour, milk, transhumance, wells | *nagge*, *kosam* [V-att: Of] | `nature-and-animals-vocab` | [I] |
| `large-numbers-and-ordinals` | vocabulary | Thousands and millions, ordinals in -aɓo and their class forms, percentages, years and money in the news | *ɗiɗaɓal*, *tataɓe*, *ujunnaaje* [V-att: W] | `numbers-agreement-ff` | counts [M] |
| `connected-speech-ff` | pronunciation | Pronouns and markers fusing with verbs, vowels merging across word edges, and the shortened forms of fast speech | — | `prenasalised-consonants-ff`, `geminates-ff` | [I] |
| `variety-accent-recognition` | pronunciation | Recognising Pular (Guinea), Maasina and Eastern Fulfulde speech in the feed; recognition only, never scored **Recognition only.** | — | `sounds-across-varieties` | [I] |
| `spoken-fillers` | phrasing | The frequent discourse markers used to hold the floor, agree and soften | *noon* [V-att: Of, W] | — | CEFR; counts [M] |
| `idioms` | phrasing | Frequent fixed expressions, taken from attested captions only | — | `everyday-vocab` | CEFR |
| `sequencing-a-story` | phrasing | Telling a story or a film plot in order | — | `narrative-sequence-ff` | CEFR |
| `expressing-opinion` | phrasing | I think, in my view, I agree, with short reasons | — | `reported-speech-intro` | CEFR |
| `cause-and-consequence` | phrasing | Because, since, so and as a result | *sabu* [V-att: Of, W] | `everyday-connectors` | CEFR |
| `complaints-and-problems` | phrasing | Explaining a problem and asking for a fix, politely and indirectly | — | `polite-requests` | CEFR |
| `hopes-plans-ambitions` | phrasing | Plans and hopes with the incompletive, God willing and wishes | — | `incompletive-active-ff`, `subjunctive-optative-ff` | CEFR |
| `online-comments-and-replies` | phrasing | Commenting on posts and videos and answering questions | — | `informal-messages` | CEFR |
| `summarising-a-short-text` | phrasing | Passing on the information in a clear short text or news item | — | `reported-speech-ff` | CEFR |
| `checking-understanding` | phrasing | Repeating back, asking do you mean, and confirming details | — | `yes-no-questions-ff` | CEFR |
| `informal-go-between` | phrasing | Relaying between two people, for example between an elder and a French-speaking relative | — | `reported-speech-ff` | CEFR |
| `formal-register` | register | The register of radio news, offices and speeches: titles, full forms, Arabic and French formal words | — | `kin-and-address-terms-ff` | [I] |
| `pulaaku-and-indirectness` | register | The Fulɓe code of conduct (reserve and modesty, patience, good sense) in everyday talk: not refusing bluntly, not showing hunger or anger, reading indirect answers | *munyal*, *hakkille* [V-att: Oj, Of]; *pulaaku* [V-att: Of, Oj] | `polite-requests` | [I] |
| `formal-letter-conventions` | register | Opening and closing formulas of formal letters and messages | — | `formal-register` | [I] |

**Placement.**
- **Relatives and the relative verb forms are B1** because radio and news are full of them
  (`cando.b1.listening`), and because choosing the right form after *ko* is what makes speech
  sound Fula *(judgement)*.
- **`pulaaku-and-indirectness` is B1**: by B1 learners join real conversations, where blunt
  refusal and open complaint break the code of conduct [I].
- **`cattle-and-pastoral-vocab` is B1**: it runs through songs, proverbs and the news on herders
  and drought [I].
- `variety-accent-recognition` is recognition only; the grader never penalises any accent.

### B2: Vantage

**Can do:** `cando.b2.*` in `can-do.md` §1. **Setting:** news and headlines, series and comedy
theatre, regional differences, politics reported neutrally.

**Concepts (31)**
- Grammar (8): `headline-news-style-ff`, `relatives-locative-ff`, `concessive-hay-so`, `auxiliary-verbs-ff`, `topic-and-word-order-ff`, `extension-stacking-ff`, `pular-verb-forms-recognition`, `counterfactual-past-ff`
- Vocabulary (7): `news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab`, `word-building`, `terminology-and-neologisms-ff`
- Pronunciation (2): `focus-prosody-ff`, `fast-speech-reductions-ff`
- Phrasing (10): `argument-connectors`, `concession-and-opposition`, `facilitating-a-discussion`, `hedging-and-nuance`, `online-collaboration`, `polite-disagreement`, `reformulating`, `relaying-detailed-arguments`, `structuring-an-argument`, `verb-noun-collocations`
- Register (4): `professional-writing-register`, `pular-pulaar-lexical-differences`, `code-switching-awareness-ff`, `status-and-lineage-awareness`

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `headline-news-style-ff` | grammar | The style of radio and web news: passives, verbal nouns, ina with state verbs, ko-focus and dense French and Arabic loans | *kabaruuji*, *kabaaru* [V-att: W] | `verb-voices-ff`, `verbal-nouns-ff` | RFI and pulaar.org headlines [V]; [I] |
| `relatives-locative-ff` | grammar | Relatives with ɗo (where), nde (when) and no (how), and relatives on a preposition | *ɗo*, *nde*, *no* [V-att: Of] | `relative-clauses-ff` | Syl82 [I] |
| `concessive-hay-so` | grammar | hay (even) and hay so (even if) and other concessive frames | *hay* [V-att: Of, W] | `conditional-so-full` | Syl82 [I] |
| `auxiliary-verbs-ff` | grammar | Verbs that frame others: began, finished, again, still, had just (verify the inventory) | *fuɗɗii* [V-att: W] | `narrative-sequence-ff`, `infinitives-ff` | Syl82 [I] |
| `topic-and-word-order-ff` | grammar | Fronting a topic and how word order and focus combine in long sentences | — | `focus-constructions-ff` | [I] |
| `extension-stacking-ff` | grammar | The order and meaning of two or three extensions on one verb, as in long news verbs | — | `verbal-extensions-productive` | Arn70 [I] |
| `pular-verb-forms-recognition` | grammar | Recognising Pular grammar in Guinean clips: unmutated plural verbs, ɗon as the progressive, and Pular pronoun forms; recognition only **Recognition only.** | *ɗon*, *ngaɗa* [V-att: Oj] | `plural-verb-mutation`, `variety-awareness-ff` | WP [V, secondary]; counts [M] |
| `counterfactual-past-ff` | grammar | Unreal past conditions and regrets with -noo in both clauses (verify) | — | `conditional-so-full` | Syl82 [I] |
| `news-and-media-vocab` | vocabulary | Broadcast and web news vocabulary | *kabaruuji* [V-att: W] | — | CEFR |
| `society-politics-vocab` | vocabulary | Government, elections, security and humanitarian terms, in neutral wording | *laamu*, *woote* [V-att: W] | — | CEFR |
| `business-and-economy-vocab` | vocabulary | Trade, livestock markets, remittances, prices and jobs | — | `shopping-money-vocab` | CEFR |
| `science-environment-vocab` | vocabulary | Rainfall, drought, the river, desert advance, health and farming | — | `weather-vocab` | CEFR |
| `arts-culture-vocab` | vocabulary | Music, song, film, theatre and the words for culture and heritage | *jimɗi*, *pinal* [V-att: W] | — | CEFR |
| `word-building` | vocabulary | Building nouns and verbs from roots with class suffixes and extensions | — | `derived-nouns-ff`, `verbal-extensions-productive` | Syl82 [I] |
| `terminology-and-neologisms-ff` | vocabulary | Pulaar coinages of the literacy movement for school, science and computing, next to the French words most speakers use | *lulnagol* [V: ARPRIM] | `word-building` | ARPRIM [V] |
| `focus-prosody-ff` | pronunciation | How emphasis and focus sound in speech | — | `focus-constructions-ff` | [I] |
| `fast-speech-reductions-ff` | pronunciation | Following reduced and fused forms in fast talk, radio and drama | — | `connected-speech-ff` | [I] |
| `argument-connectors` | phrasing | Connectors for arguing: first, moreover, however, therefore | — | `clause-linking-ff` | CEFR |
| `concession-and-opposition` | phrasing | Although, even if, whereas, on the other hand | — | `concessive-hay-so` | CEFR |
| `facilitating-a-discussion` | phrasing | Inviting others in, keeping a discussion on track | — | `checking-understanding` | CEFR |
| `hedging-and-nuance` | phrasing | Softening claims, perhaps and it seems | — | `expressing-opinion` | CEFR |
| `online-collaboration` | phrasing | Working with others online and handling disagreement | — | `online-comments-and-replies` | CEFR |
| `polite-disagreement` | phrasing | Disagreeing without loss of face, as pulaaku expects | — | `pulaaku-and-indirectness` | CEFR |
| `reformulating` | phrasing | Saying it another way when the first way did not land | — | `checking-understanding` | CEFR |
| `relaying-detailed-arguments` | phrasing | Passing on detailed information and arguments from longer texts and broadcasts | — | `summarising-a-short-text` | CEFR |
| `structuring-an-argument` | phrasing | Building a clear argument for and against | — | `argument-connectors` | CEFR |
| `verb-noun-collocations` | phrasing | Frequent verb and noun pairings, from captions and news | — | `verbal-nouns-ff` | CEFR |
| `professional-writing-register` | register | Reports, notices and professional messages in standard Pulaar | — | `formal-letter-conventions` | [I] |
| `pular-pulaar-lexical-differences` | register | The everyday words that differ between Pulaar and Pular (progressive, there is none, how, where) and between them and Eastern Fulfulde; all accepted, labelled in content | *ina* / *ɗon*, *alaa* / *walaa*, *no* / *noy* [V-att: W, Oj] | `variety-awareness-ff` | counts [M] |
| `code-switching-awareness-ff` | register | Where French and Wolof mixing is normal and where pure Pulaar is expected (radio, sermons, literacy circles) | — | `french-and-wolof-mixing` | [I] |
| `status-and-lineage-awareness` | register | Recognising references to family names, inherited occupational groups and lineage in songs and talk, and why learners never ask about them; recognition only **Recognition only.** | — | `kin-and-address-terms-ff` | [I] |

**Placement.** B2 adds the Pular verb system for recognition and the Pulaar–Pular word differences
for active use in listening: by B2 the feed draws on Guinean drama and kids' content as much as
on Senegalese series *(judgement)*. `status-and-lineage-awareness` is recognition only (see
`docs/languages/ff.md` §6).

### C1: Effective operational proficiency (Okiri's "fluent")

**Can do:** `cando.c1.*` in `can-do.md` §1. **Setting:** proverbs, oral genres and song,
editorials, comedy, rap Pulaar and religious programmes.

**Concepts (24)**
- Grammar (3): `reference-tracking-ff`, `literary-word-order-ff`, `eastern-fulfulde-recognition`
- Vocabulary (5): `academic-lexicon`, `proverbs-and-references`, `synonym-precision`, `oral-genres-vocab`, `youth-and-diaspora-slang`
- Pronunciation (2): `expressive-intonation`, `fast-colloquial-speech-ff`
- Phrasing (9): `debate-and-persuasion`, `explaining-cultural-references`, `idiomatic-fluency`, `irony-and-understatement`, `steering-a-discussion`, `storytelling-and-anecdote`, `synthesis-of-sources`, `wordplay-and-humour`, `written-cohesion`
- Register (5): `register-switching`, `online-tone-and-register`, `strong-language-awareness`, `literary-and-journalistic-register`, `religious-register-recognition-ff`

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `reference-tracking-ff` | grammar | Keeping reference clear with class pronouns, articles and demonstratives instead of repeating nouns | — | `noun-class-system-full`, `relatives-locative-ff` | [I] |
| `literary-word-order-ff` | grammar | The freer order of literary prose, song and oratory | — | `topic-and-word-order-ff` | [I] |
| `eastern-fulfulde-recognition` | grammar | Recognising Nigerian and Adamawa Fulfulde forms heard in the feed (ha for at, be for with, the ɗo progressive, mari for have); recognition only **Recognition only.** | *ɓe ɗo*, *ha nder*, *mari* [V-att: WA] | `pular-verb-forms-recognition` | McI84 [I]; counts [M] |
| `academic-lexicon` | vocabulary | Vocabulary of academic and specialist writing in Pulaar | — | `terminology-and-neologisms-ff` | CEFR |
| `proverbs-and-references` | vocabulary | Proverbs as used in speech, song and writing, and their shortened allusions; attested sources only | — | `idioms` | [I] |
| `synonym-precision` | vocabulary | Choosing among Pulaar, Arabic-origin and French-origin near-synonyms | — | `loanword-layers-ff` | CEFR |
| `oral-genres-vocab` | vocabulary | The words for tales, history, epic, praise song and herders' songs, and for the people who perform them | *daartol*, *jimɗi* [V-att: W] | `arts-culture-vocab` | [I] |
| `youth-and-diaspora-slang` | vocabulary | Current slang of young speakers in Dakar, Conakry, Nouakchott and the diaspora, including mixed forms; recognition only **Recognition only.** | — | `code-switching-awareness-ff` | [I] |
| `expressive-intonation` | pronunciation | Intonation for surprise, irony, doubt and emphasis, and expressive lengthening | — | `focus-prosody-ff` | [I] |
| `fast-colloquial-speech-ff` | pronunciation | Following fast overlapping speech in comedy, drama and talk shows | — | `fast-speech-reductions-ff` | [I] |
| `debate-and-persuasion` | phrasing | Persuading and countering at length | — | `structuring-an-argument` | CEFR |
| `explaining-cultural-references` | phrasing | Explaining proverbs, songs, religious and historical references and customs to outsiders and to diaspora relatives | — | `proverbs-and-references` | CEFR |
| `idiomatic-fluency` | phrasing | Fluent use of idioms in conversation | — | `idioms` | CEFR |
| `irony-and-understatement` | phrasing | Recognising and using irony, indirect criticism and understatement | — | `hedging-and-nuance` | CEFR |
| `steering-a-discussion` | phrasing | Guiding a group with open questions and summaries | — | `facilitating-a-discussion` | CEFR |
| `storytelling-and-anecdote` | phrasing | Oral storytelling conventions and anecdotes | — | `sequencing-a-story` | CEFR |
| `synthesis-of-sources` | phrasing | Combining long sources into one account | — | `relaying-detailed-arguments` | CEFR |
| `wordplay-and-humour` | phrasing | Puns, teasing between joking partners and comic registers | — | — | CEFR |
| `written-cohesion` | phrasing | Linking long written text | — | `argument-connectors` | CEFR |
| `register-switching` | register | Moving between formal, everyday and mixed Pulaar | — | `formal-register`, `code-switching-awareness-ff` | CEFR |
| `online-tone-and-register` | register | Adapting tone to online audiences and platforms | — | `online-collaboration` | CEFR |
| `strong-language-awareness` | register | Recognising insults and taboo words and how strong they are; recognition only **Recognition only.** | — | `youth-and-diaspora-slang` | CEFR |
| `literary-and-journalistic-register` | register | The registers of the novel, the poem, the editorial and broadcast news | — | `formal-register` | CEFR |
| `religious-register-recognition-ff` | register | Recognising the register of sermons, Qur'an commentary in Pulaar and religious poetry, treated with respect; recognition only **Recognition only.** | — | `islamic-everyday-formulas-ff`, `loanword-layers-ff` | [I] |

**Placement.** Eastern Fulfulde is named at C1 because the Nigerian and Cameroonian feed (and the
public test sets) are Eastern, and a fluent Pulaar listener should follow it with effort *(judgement)*.
Slang, strong language and the religious register are recognition only.

### C2: Mastery

**Can do:** `cando.c2.*` in `can-do.md` §1. **Setting:** epic and praise song, parliament and
diplomacy, Central and Eastern radio, mediating between countries, generations and the diaspora.

**Concepts (17)**
- Grammar (3): `verse-and-epic-forms`, `central-fulfulde-recognition`, `fine-aspect-voice-choice`
- Vocabulary (2): `connotation-and-nuance`, `rare-and-literary-lexicon`
- Pronunciation (2): `prosody-for-precision`, `regional-accents`
- Phrasing (7): `allusion-and-wordplay`, `building-consensus`, `explaining-how-a-text-works`, `fine-modification`, `genre-conventions`, `managing-online-friction`, `self-repair-and-restructuring`
- Register (3): `social-meaning-of-variation`, `institutional-and-diplomatic-register`, `cross-cultural-mediation`

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `verse-and-epic-forms` | grammar | How epic, praise poetry and religious verse use word order, repetition and archaic forms; recognition and analysis only **Recognition only.** | — | `literary-word-order-ff`, `oral-genres-vocab` | [I] |
| `central-fulfulde-recognition` | grammar | Recognising Central Fulfulde (Mali, Burkina Faso, Niger, Benin) forms heard in the feed; recognition only **Recognition only.** | — | `eastern-fulfulde-recognition` | [I] |
| `fine-aspect-voice-choice` | grammar | Choosing among tenses, voices and focus forms for exact stance and emphasis, under pressure | — | `counterfactual-past-ff`, `middle-passive-full` | [I] |
| `connotation-and-nuance` | vocabulary | Connotation and social meaning of near-synonyms and loans | — | `synonym-precision` | CEFR |
| `rare-and-literary-lexicon` | vocabulary | Literary, archaic, pastoral and poetic vocabulary | — | `academic-lexicon` | CEFR |
| `prosody-for-precision` | pronunciation | Using stress, length and timing so finer meaning is clear | — | `expressive-intonation` | CEFR |
| `regional-accents` | pronunciation | Following Fuuta Tooro, Fuuta Jallon, Maasina, Sokoto, Adamawa and diaspora accents; recognition only **Recognition only.** | — | `variety-accent-recognition` | CEFR; [I] |
| `allusion-and-wordplay` | phrasing | Allusions to proverbs, songs and epics, and wordplay | — | `wordplay-and-humour`, `proverbs-and-references` | CEFR |
| `building-consensus` | phrasing | Guiding discussion of complex topics towards agreement | — | `steering-a-discussion` | CEFR |
| `explaining-how-a-text-works` | phrasing | Explaining a text's slant, register and irony | — | `synthesis-of-sources` | CEFR |
| `fine-modification` | phrasing | Precise degree and qualification | — | `synonym-precision` | CEFR |
| `genre-conventions` | phrasing | Conventions of reviews, reports, speeches and song forms | — | `literary-and-journalistic-register` | CEFR |
| `managing-online-friction` | phrasing | Calming misunderstandings and emotional reactions online | — | `online-tone-and-register` | CEFR |
| `self-repair-and-restructuring` | phrasing | Restructuring around a difficulty so smoothly others hardly notice | — | `idiomatic-fluency` | CEFR |
| `social-meaning-of-variation` | register | What Pulaar, Pular, Eastern forms, French mixing and youth slang say about a speaker, at home and in the diaspora | — | `register-switching`, `pular-pulaar-lexical-differences` | [I] |
| `institutional-and-diplomatic-register` | register | Parliamentary, legal and diplomatic Pulaar | — | `professional-writing-register` | CEFR |
| `cross-cultural-mediation` | register | Mediating between Fulɓe communities across countries, between generations, and with the learner's own culture | — | `explaining-cultural-references` | CEFR |

**Placement.** C2 adds three Fula grammar concepts (verse and epic, Central Fulfulde recognition,
fine choice of aspect and voice) to the shared C2 ids. Epic and praise poetry are analysis, not
production *(judgement)*.

---

## Vocabulary targets per level

**No measured CEFR-level Fula vocabulary figures exist, as far as I know** [I]. The map uses the
planning numbers of the Somali, Tagalog and creole maps: about **1,000, 2,000, 3,000, 5,000,
7,000+ and 10,000+ receptive lemmas**, cumulative, for A1 to C2. They are planning numbers, to be
revised once the spoken Pulaar frequency list exists (`docs/languages/ff.md` §2).

**What counts as a lemma in Fula** (a proposal for the lemmatiser) *(judgement)*:
- **Nouns:** the root plus its singular class is the lemma; the plural (with its mutated first
  consonant), the article and the possessives are inflection. Diminutive and augmentative class
  forms are inflection unless the meaning shifts.
- **Verbs:** the root is the lemma, cited by its infinitive. Tense, voice, person, mutation and the
  relative and focus forms never count. A verb with an extension (*-an*, *-ir*, *-it*, *-n*,
  *-ndir* ...) counts as its own lemma when its meaning is not predictable, as dictionaries list it.
- **Adjectives and state verbs:** the root is the lemma, whatever class form it takes.
- **Class words, pronouns and particles** (*oo*, *ndee*, *ngal*, *ko*, *e*, *ina*, *miɗo* ...) are
  function words, one lemma each, pinned so a noisy corpus cannot drop them.
- **Pular and Pulaar words** that differ (*ɗon* and *ina*, *walaa* and *alaa*) are separate lemmas
  linked as variants; a learner who knows one is credited with recognising the other.
- **Loans** count as lemmas tagged by origin (Arabic, French, Wolof, English). French spans in
  mixed speech are counted separately and are not Pulaar lemmas.
- **Spelling variants** (missing hooks, ñ/ɲ/ny, apostrophes) are folded before counting.

Fula marks class, voice, tense and mutation on the word, so **word-form lists badly under-rank
verbs and nouns**. Counts are made on lemmas after the analyser, and the top 2,000 are checked by
hand.

---

## Pronunciation inventory notes (for the pronunciation card)

- **Vowels:** five qualities, each short or long; length is written double and contrastive
  [V: r12a]. No tones *(verify; Fula is generally described as non-tonal [I])*.
- **Implosives ɓ and ɗ, glottalised ƴ** [V: r12a]: the most important consonant feedback for
  every source language, since none of the six has them [I]. Learners say plain b, d, y, which
  changes words.
- **Prenasalised stops mb, nd, ng, nj** are single sounds, often word-initial [V: r12a]; English
  and French speakers add a vowel before them.
- **Palatals c, j, ñ** and **ŋ** (also word-initial) [V: r12a].
- **Double consonants** are longer and contrastive [I].
- **The glottal stop** inside words, written with an apostrophe [V: r12a].
- **Stress** depends on syllable weight and is not scored *(judgement; verify the rule)*.
- **Mutation** is grammar, but it is heard: the card plays singular and plural pairs.

The pronunciation card can align with Omnilingual (Apache-2.0) or a Pulaar fine-tune of it
(`docs/languages/ff.md` §4). Reference audio comes from Fuuta Tooro speakers, with a Pular
alternative for each recognition concept.

---

## Contrast notes per native language

Notes on concepts, not new concepts, keyed by id.

### English (en), including heritage learners in the US and UK

- `implosives-b-d`, `hooked-y`, `prenasalised-consonants-ff`: none exist in English. Prioritise
  them in feedback; heritage learners often say them right and spell them wrong.
- `noun-classes-ff`, `definite-article-ff`: English has no classes and puts "the" before the
  noun. The article after the noun, changing with the noun, is the first big hurdle.
- `consonant-mutation-nouns`: nothing like it in English; teach pairs before rules.
- `inclusive-exclusive-we-ff`: English has one "we".
- `verb-voices-ff`: English has a passive but no middle voice; many everyday Fula verbs are middle.
- `focus-constructions-ff`: English marks focus with stress or "it is ... that"; the cleft is a
  good bridge to *ko*.

### Spanish (es)

- `long-vowels-ff`: the same five vowel qualities, an advantage; length is new.
- `noun-classes-ff`: grammatical gender helps the idea of agreement, but there are some twenty
  classes, not two.
- `subject-pronouns-ff`: Spanish drops subjects; Fula keeps a short pronoun with the verb.
- `implosives-b-d`: Spanish b and d soften between vowels; ɓ and ɗ never do.

### Chinese, Simplified (zh-Hans)

- `noun-classes-ff`: Chinese measure words give a partial parallel (the noun chooses a word that
  goes with it); the difference is that Fula's class word goes everywhere the noun goes.
- `completive-active-ff`: Mandarin 了 gives a rough parallel to completive -ii.
- `consonant-mutation-nouns`, `verb-voices-ff`: heavy inflection is new; teach one slot at a time.
- `long-vowels-ff`, `geminates-ff`: length is not a Mandarin contrast; train the ear first.
- `alphabet-and-spelling-aloud`: pinyin letter values mislead (c and j differ).

### Hindi (hi)

- `implosives-b-d`: Hindi has breathy and retroflex stops but no implosives; ɗ is not ड.
- `long-vowels-ff`: vowel length is familiar, an advantage.
- `geminates-ff`: Hindi geminates help.
- `islamic-everyday-formulas-ff`, `loanword-layers-ff`: Urdu-influenced speakers recognise many
  Arabic-origin words; check false friends.
- `prenasalised-consonants-ff`: Hindi nasal clusters help with mb and nd, but not word-initially.

### Portuguese, Brazil (pt-BR)

- `long-vowels-ff`: vowel reduction and nasal vowels must be suppressed.
- `noun-classes-ff`: gender helps the idea of agreement, not the assignments.
- `palatals-c-j-ny`: Portuguese nh is close to ñ, an advantage.
- `loanword-layers-ff`: French loans in Pulaar are often transparent to Portuguese speakers.

### French (fr)

- The largest learner group and the language of school in Senegal, Mauritania and Guinea [I].
- `loanword-layers-ff`, `french-and-wolof-mixing`: many French loans are transparent, but their
  class and plural (*degereeji* [V-att: W]) are not; false friends need care (`false-friends`).
- `implosives-b-d`, `prenasalised-consonants-ff`: new sounds; French speakers insert a schwa
  before word-initial nd and mb.
- `noun-classes-ff`: gender helps the idea of agreement only.
- `focus-constructions-ff`: *c'est ... qui* is a close parallel to *ko*.

---

## Proving content and grading notes specific to this map

1. **Recognition-only concepts.** These are proved by listening and multiple choice, never by
   typed or spoken production:

   - `sounds-across-varieties`
   - `variety-accent-recognition`
   - `pular-verb-forms-recognition`
   - `status-and-lineage-awareness`
   - `eastern-fulfulde-recognition`
   - `youth-and-diaspora-slang`
   - `strong-language-awareness`
   - `religious-register-recognition-ff`
   - `verse-and-epic-forms`
   - `central-fulfulde-recognition`
   - `regional-accents`

   Four of them are grammar (`pular-verb-forms-recognition`, `eastern-fulfulde-recognition`,
   `verse-and-epic-forms`, `central-fulfulde-recognition`), and the mastery rule wants one
   productive use for grammar. They need the recognition-only exemption that `ln.md` §12 asks the
   FE-21 owner for.
2. **Spelling tolerance.**
   - **Hooks:** b, d, y for ɓ, ɗ, ƴ accepted in chat-style answers at every level; flagged, not
     failed, in formal written items from B1.
   - **ñ, ɲ, ny:** all accepted at every level.
   - **Apostrophes:** ', ’ and ʼ folded; a missing glottal stop is flagged, not failed.
   - **Long vowels and double consonants:** a single letter for a double one is flagged in formal
     items, accepted in chat.
3. **Variety tolerance.** Pular words and forms are accepted everywhere and labelled in feedback
   ("this is the Guinean form"). Eastern and Central forms are never graded.
4. **Class agreement grading.** Grammar items on the classes need matchers at the class level: the
   article, the pronoun and the agreeing adjective or numeral must match the noun's class. A wrong
   class word that is understood is a different error from a wrong verb ending.
5. **Mutation grading.** A plural noun or verb without its mutation is flagged, not failed, at A2
   and B1; it is an error from B2 in formal items (Pular verbs never mutate and are always accepted).
6. **Code-switching grading.** Accept answers whose Pulaar frame is right and whose French or
   Wolof words are ones natives use; never require a loan; flag heavy French in formal items.
7. **Attestation for idiom, proverb and slang.** As in `ln.md` §12, idiom, proverb, song and slang
   items use only expressions attested in Okiri's captions or a cited source.

---

## Judgement calls to verify

1. **The reference variety:** Pulaar, with Pular accepted and Central and Eastern Fulfulde
   recognised. The strongest alternative is Pular (more speakers, ADLaM, a large US diaspora); the
   brief (`docs/languages/ff.md` §1) gives the comparison. The owner decides.
2. **Every example form without [V-att] or [V]** needs native verification before content is
   written on it, especially:
   - the incompletive -ay and -a rule (`incompletive-active-ff`);
   - the imperative forms (`imperative-ff`) and the object pronouns (`object-pronouns-ff`);
   - the relative and focus verb paradigms (`relative-verb-forms-ff`, `focus-ko-intro`);
   - the counterfactual (`conditional-so-full`, `counterfactual-past-ff`) and the subjunctive with
     *yo*;
   - the greeting exchange in `greetings-politeness` (*Jam tan* and the questions before it).
3. **The Omnilingual `fuc_Latn` sample mixes varieties.** It contains Pulaar forms (*miɗo* 465,
   *ina* 520) and Eastern ones (*ɗon* 126, *mari*, *wakkati*, *wala* 94) [M]. Forms tagged Of are
   real Fula, but not necessarily Fuuta Tooro Pulaar; confirm each with the linguist.
4. **The noun-class count** (about 21 to 25 depending on variety and analysis) and the Pulaar
   mutation set (`consonant-mutation-nouns`).
5. **The middle-voice endings** (`verb-voices-ff`) and which everyday verbs are middle only.
6. **The person forms of numerals** (`numbers-agreement-ff`).
7. **`question-intonation` kept at A1:** check how often speech marks yes or no questions by
   intonation alone, and which question particle each variety prefers.
8. **The recognition-only list:** confirm which items natives do not produce, especially
   `status-and-lineage-awareness`.
9. **The hook policy:** Okiri writes every hook and accepts their absence in chat. Confirm that
   learners and heritage users find the hooked text natural, given how often natives drop them
   (FLEURS: *himbe* 649 against *himɓe* 576 [M]).
10. **Vocabulary targets:** planning numbers only, as for Somali.
11. **Heritage placement:** place heritage speakers by what they produce. Their receptive level
    may be two bands above their productive one.
12. **Moved shared id:** `clothing-vocab` to A2.
13. **No tones:** confirm that Pulaar has no lexical tone worth teaching, and choose the stress
    rule for the card.
14. **French as the main source language:** confirm with the owner's market data whether French
    or English contrast notes should be written first.

---

## Sources

**Checked today (8 December 2026):**
- **Fula language**, **Pulaar language**, **Pular language** and **Nigerian Fulfulde**
  (Wikipedia: https://en.wikipedia.org/wiki/Fula_language,
  https://en.wikipedia.org/wiki/Pulaar_language, https://en.wikipedia.org/wiki/Pular_language,
  https://en.wikipedia.org/wiki/Nigerian_Fulfulde) [V, secondary]: speaker numbers (Ethnologue
  figures), varieties, ISO codes, 24–26 classes, mutation, the 1966 alphabet, ADLaM.
- **Fula alphabets** (https://en.wikipedia.org/wiki/Fula_alphabets) [V, secondary]: Bamako 1966,
  Senegalese decrees up to 2005, the 1989 Guinean reform.
- **R. Ishida, Fula (Latin) orthography notes** (https://r12a.github.io/scripts/latn/ff) [V]:
  letters, regional spellings, apostrophes, capitals, keyboard-driven spellings.
- **WAXAL** (https://huggingface.co/datasets/google/WaxalNLP): `ful_tts` and `ful_asr` text read
  through the Hugging Face dataset viewer API, counted here [M].
- **Omnilingual ASR corpus** (https://huggingface.co/datasets/facebook/omnilingual-asr-corpus):
  `fuc_Latn` and `fuf_Latn` text read through the viewer API, counted here [M].
- **FLEURS `ff_sn`** transcripts (https://huggingface.co/datasets/google/fleurs/tree/main/data/ff_sn),
  counted here [M].
- **ARPRIM** terminology and parallel sentences (https://huggingface.co/datasets/ARPRIM/Pulaar_Dictionary,
  https://huggingface.co/datasets/ARPRIM/pulaar_fulfulde) [V].
- **Peace Corps** Pulaar manual and Pular learner's guide, found through
  https://www.lexilogos.com/english/fula_dictionary.htm and
  https://fsi-languages.yojik.eu/languages/PeaceCorps/Pulaar-General/ED290339.pdf [V: existence].

**From knowledge, not checked in this session [I]:**
- Sylla, Y. (1982). *Grammaire moderne du pulaar.* Dakar: NEA.
- Arnott, D. W. (1970). *The Nominal and Verbal Systems of Fula.* Oxford: Clarendon Press.
- McIntosh, M. (1984). *Fulfulde Syntax and Verbal Morphology.* Boston: KPI.
- Fagerberg-Diallo, S. Pulaar course and grammar materials (title to check).
- Niang, M. O. *Pulaar-English / English-Pulaar Standard Dictionary.* New York: Hippocrene.
- Council of Europe (2020), *CEFR Companion Volume*, via `docs/curriculum/can-do.md`.

**Repository documents:**
- `docs/curriculum/can-do.md`; `docs/curriculum/so.md` (format); `ln.md` (recognition-only
  convention);
- `docs/african-languages.md` (Fula ASR, TTS, text and rubric rows);
- `docs/language-opportunity-research.md` (Fula row);
- `docs/launch-languages.md` (§2.4 tiers, §2.5 span detection);
- `docs/languages/ff.md` (the launch brief that goes with this map);
- `ios/tools/language-readiness/round4b/RESULTS.md` (FLORES `fuv_Latn` is Nigerian Fulfulde).

---

## Implementation list

One fenced `concepts` block per level, in the seven-field format of `can-do.md` §4:
`id | Display name | category | level | prerequisites | can-do ids | description`. These rows
are the Fula bundle loaded by language code (`ff`); they are not appended to the French
`ConceptTaxonomy.swift`.

### A1 (56 concepts)

```concepts
noun-classes-ff | Noun classes | grammar | A1 | - | cando.a1.grammar, cando.a1.vocabulary | Every noun belongs to a class shown by its ending; the class chooses the article, the pronouns and every agreeing word, so each noun is learnt together with its class word
definite-article-ff | Class articles after the noun | grammar | A1 | noun-classes-ff | cando.a1.grammar, cando.a1.reading | The article follows the noun and copies its class (oo, ɓee, ndee, ndii, ngal, ngoo, kii, nguu, nduu, ɗee, ɗii); there is no word for a
person-class-o-be | Person nouns: o and ɓe | grammar | A1 | noun-classes-ff | cando.a1.grammar, cando.a1.vocabulary | The two person classes, singular o and plural ɓe (neɗɗo and yimɓe, debbo and rewɓe); the classes learners meet first and most often
subject-pronouns-ff | Subject pronouns | grammar | A1 | - | cando.a1.grammar, cando.a1.speaking | mi, a, o, en, min, on and ɓe before the verb; o covers he and she alike, and class pronouns (ndi, ngal, ɗum) stand for things
inclusive-exclusive-we-ff | en or min: two words for we | grammar | A1 | subject-pronouns-ff | cando.a1.grammar, cando.a1.interaction | en includes the listener and min leaves them out; the same split runs through the possessives and the progressive set (verify how strictly fast speech keeps it)
emphatic-pronouns-ff | Independent pronouns | grammar | A1 | subject-pronouns-ff | cando.a1.grammar, cando.a1.speaking | miin, aan, kaŋko (also written kanko), enen, minen, onon and kamɓe, for emphasis, one-word answers and after ko
progressive-subject-set | The progressive set: miɗo, aɗa, omo | grammar | A1 | subject-pronouns-ff | cando.a1.grammar, cando.a1.speaking | miɗo, aɗa, omo, eɗen, meɗen, eɗon and eɓe (and ina after a noun subject) say what is happening now and what someone is like; among the most frequent words in Pulaar speech
stative-verbs-ff | State verbs: yiɗi, anndi, waawi | grammar | A1 | progressive-subject-set | cando.a1.grammar, cando.a1.speaking | Verbs of state use the completive form for the present: yiɗi (want, love), anndi (know), waawi (can), foti (should); miɗo yiɗi is the everyday I want
completive-active-ff | Completive: what happened (-ii) | grammar | A1 | subject-pronouns-ff | cando.a1.grammar, cando.a1.online | Completed actions with -ii (and -i after ko and in relatives); what you did, in a post or a voice message
incompletive-active-ff | Incompletive: will and usually (-ay, -a) | grammar | A1 | subject-pronouns-ff | cando.a1.grammar, cando.a1.speaking | Future and habit with -ay at the end of a clause and -a when something follows the verb; the same form covers I will go and I go (verify the -ay and -a rule with the linguist)
negation-ff | Saying no and not | grammar | A1 | completive-active-ff, incompletive-active-ff | cando.a1.grammar, cando.a1.interaction | Negative completive in -aani, negative incompletive in -ataa, the stative negative in -aa (anndaa, I don't know), and alaa for no and there is none
copula-ko | ko: it is | grammar | A1 | - | cando.a1.grammar, cando.a1.speaking | ko identifies and introduces (it is, this is); with a name or pronoun it makes the simplest sentence, and it is the second most frequent word in every Pulaar sample counted here
woni-wonaa | woni and wonaa | grammar | A1 | copula-ko | cando.a1.grammar, cando.a1.reading | woni (is, is the one) and its negative wonaa (is not), including the very frequent ko ... woni frame
existential-woodi-alaa | There is: woodi and alaa | grammar | A1 | negation-ff | cando.a1.grammar, cando.a1.listening | woodi (there is, exists; also have with a person subject) and alaa or walaa (there is none); walaa is the Pular form
have-jogii | Have: jogii | grammar | A1 | stative-verbs-ff | cando.a1.grammar, cando.a1.speaking | jogii (have, hold) and woodi with a person subject for possession; which one speakers prefer differs by variety (verify)
possessives-ff | My, your, his: am, maa, makko | grammar | A1 | definite-article-ff | cando.a1.grammar, cando.a1.writing | Possessive words after the noun: am, maa, makko (mum for his or her own), men, meeɗen, mon, maɓɓe
place-words-ff | Here and there: ɗoo, ɗoon, toon | grammar | A1 | - | cando.a1.grammar, cando.a1.listening | ɗoo (here), ɗoon (there), toon (over there), and the class word with ɗoo for this one
yes-no-questions-ff | Yes or no questions | grammar | A1 | subject-pronouns-ff | cando.a1.grammar, cando.a1.interaction | Yes or no questions by rising intonation, often with an opening question particle (verify which particle each variety prefers), and the answers eey and alaa
question-words-ff | Question words with hol | grammar | A1 | yes-no-questions-ff | cando.a1.grammar, cando.a1.interaction | hol (which, what) and its compounds for what, where, how and when; Pular says toy (where), noy (how) and ɗume (what) instead, and both sets are accepted
numbers-agreement-ff | Counting things and people | grammar | A1 | noun-classes-ff | cando.a1.grammar, cando.a1.vocabulary | Numbers follow the noun; with people they take person forms (ɗiɗo), and teens and tens are built with e (sappo e ɗiɗo); go'o and gooto both mean one
imperative-ff | Commands | grammar | A1 | subject-pronouns-ff | cando.a1.grammar, cando.a1.interaction | The bare verb root for one person, a plural ending for several, the negative command, and the frequent short irregulars such as come (verify each form with the linguist)
locatives-e-nder | e, nder, to, dow: where things are | grammar | A1 | - | cando.a1.grammar, cando.a1.reading | e (at, in, on), nder (inside), to (at, to a place), dow (on top), les (under), yeeso (in front) and ɓaawo (behind)
e-and-with | e: and, with | grammar | A1 | - | cando.a1.grammar, cando.a1.writing | e joins nouns and numbers and means with; it is the most frequent word in every Pulaar and Pular sample counted here
mutation-awareness-ff | First consonants that change | grammar | A1 | noun-classes-ff | cando.a1.grammar, cando.a1.vocabulary | Noticing that a word's first consonant can change between singular and plural, so both forms are learnt as a pair; the rules come at A2
everyday-vocab | Everyday words | vocabulary | A1 | - | cando.a1.vocabulary | The core high-frequency words for people, things and daily life from the spoken list, each noun learnt with its class word
numbers-time | Numbers and time | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.listening | Numbers to the thousands (go'o, ɗiɗi, tati ... sappo, noogaas, teemedere, ujunere), prices in CFA francs, ouguiya or dalasi, phone numbers, clock times and dates
family-vocab | Family | vocabulary | A1 | - | cando.a1.vocabulary | Close and extended family, with separate words for older and younger siblings and for mother's-side and father's-side relatives
food-drink-vocab | Food and drink | vocabulary | A1 | - | cando.a1.vocabulary | Everyday foods and drinks (rice, milk, fish, millet, tea), meals and the words of a small eating place
home-vocab | Home | vocabulary | A1 | - | cando.a1.vocabulary | House, compound, rooms, furniture and everyday objects
colors-vocab | Colours | vocabulary | A1 | - | cando.a1.vocabulary | The basic colour words and how they agree with the noun
body-vocab | Body | vocabulary | A1 | - | cando.a1.vocabulary | Body parts, with their classes
weather-vocab | Weather | vocabulary | A1 | - | cando.a1.vocabulary | Heat, sun, wind, rain and the rainy and dry seasons that organise the year
places-town-vocab | Places in town and village | vocabulary | A1 | - | cando.a1.vocabulary | Village and town, market, mosque, school, clinic and bus station, as on signs and in directions
directions-vocab | Directions | vocabulary | A1 | locatives-e-nder | cando.a1.vocabulary | Left, right, straight on, near and far, and the place words for in front, behind and on top
jobs-vocab | Jobs | vocabulary | A1 | person-class-o-be | cando.a1.vocabulary | Naming jobs, many built with -oowo (the one who does)
days-months-seasons | Days, months and seasons | vocabulary | A1 | numbers-time | cando.a1.vocabulary | The days of the week (Arabic-origin names), lewru for month and moon, hitaande for year, and the seasons of the Sahel year
common-adjectives | Common adjectives | vocabulary | A1 | noun-classes-ff | cando.a1.vocabulary | The most frequent qualities (big, small, good, new, old, many), each with its class forms
common-verbs | Common verbs | vocabulary | A1 | subject-pronouns-ff | cando.a1.vocabulary | The most frequent verbs, learnt by the infinitive and the completive (do, go, eat, get, say, see, want)
implosives-b-d | ɓ and ɗ: the hooked b and d | pronunciation | A1 | - | cando.a1.phonology | ɓ and ɗ are implosive (made by pulling air in), and they contrast with plain b and d; learners and casual typists drop the hook, which changes words
hooked-y | ƴ: the hooked y | pronunciation | A1 | implosives-b-d | cando.a1.phonology | ƴ is a glottalised y, rare but in very frequent words; Nigerian spelling writes it 'y
prenasalised-consonants-ff | mb, nd, ng, nj as one sound | pronunciation | A1 | - | cando.a1.phonology | Prenasalised stops are single sounds and often start a word (no vowel before them); they also mark plural verb forms
palatals-c-j-ny | c, j and ñ | pronunciation | A1 | - | cando.a1.phonology | c (as in church), j (as in jam) and the palatal nasal, written ñ in Senegal and Mauritania, ɲ in Guinea and ny in the East
velar-nasal-ff | ŋ, also at the start of a word | pronunciation | A1 | - | cando.a1.phonology | ŋ is the ng of sing, and it can come between vowels or start a word
long-vowels-ff | Long vowels | pronunciation | A1 | - | cando.a1.phonology | Doubled vowels are long and length can change meaning; the card checks length from the first lesson
geminates-ff | Double consonants | pronunciation | A1 | long-vowels-ff | cando.a1.phonology | Double consonants are held longer and are written double
alphabet-and-spelling-aloud | Spelling aloud | pronunciation | A1 | implosives-b-d | cando.a1.phonology, cando.a1.writing | The Pulaar Latin alphabet with ɓ ɗ ƴ ŋ ñ, doubled vowels and the apostrophe, and spelling a name aloud (often with French letter names) (verify)
question-intonation | Question intonation | pronunciation | A1 | yes-no-questions-ff | cando.a1.phonology, cando.a1.interaction | Rising intonation that marks a yes or no question in speech, with or without a particle (verify how often speech relies on intonation alone)
introducing-yourself | Introducing yourself | phrasing | A1 | copula-ko, greetings-politeness | cando.a1.speaking, cando.a1.interaction | Name (with the family name, which carries social meaning), where you are from and live, your work and the languages you speak
likes-and-dislikes | Likes and dislikes | phrasing | A1 | stative-verbs-ff, negation-ff | cando.a1.speaking, cando.a1.online | Saying what you like, want or do not like with yiɗi and its negative
everyday-transactions | Everyday transactions | phrasing | A1 | numbers-time, question-words-ff | cando.a1.interaction, cando.a1.listening | Buying at the market, asking the price and bargaining politely, taking a taxi or a shared car
simple-online-posts | Simple online posts | phrasing | A1 | completive-active-ff, likes-and-dislikes | cando.a1.online, cando.a1.writing | Short posts, greetings in a family WhatsApp group, reactions, and a form with personal details
relaying-simple-information | Relaying simple information | phrasing | A1 | numbers-time | cando.a1.mediation, cando.a1.reading | Passing on a name, price, place or time from a sign or another person, for example for a grandparent
greetings-politeness | Greetings and politeness | register | A1 | - | cando.a1.interaction, cando.a1.speaking | The long greeting exchange (peace, the household, the work, the health) with its expected reply of peace only, thanks and leave-taking; greeting comes before any question or request
islamic-everyday-formulas-ff | Everyday religious formulas | register | A1 | greetings-politeness | cando.a1.interaction, cando.a1.listening | The salaam greeting, God willing, praise be to God and blessings woven into ordinary talk; understood and accepted, never required
kin-and-address-terms-ff | Kin and address terms | register | A1 | family-vocab, greetings-politeness | cando.a1.interaction, cando.a1.speaking | Addressing people by kin terms and titles rather than a polite you; elders as father and mother; the joking relationships between cousins and between some family names
variety-awareness-ff | Pulaar, Pular and Fulfulde | register | A1 | - | cando.a1.listening, cando.a1.reading | Okiri teaches Pulaar (Senegal, Mauritania, Gambia); Pular (Guinea) forms are accepted and labelled; Fulfulde of Mali, Burkina, Niger, Nigeria and Cameroon is recognised later; one language, many varieties
```

### A2 (42 concepts)

```concepts
consonant-mutation-nouns | Consonant mutation in nouns | grammar | A2 | mutation-awareness-ff, person-class-o-be | cando.a2.grammar | The initial consonant alternates by class between plain, stop and nasal grades (w b mb, r d nd, y j nj, f p, s c, h k); learnt through frequent singular and plural pairs (verify the Pulaar set)
plural-classes-ff | Plural classes | grammar | A2 | noun-classes-ff | cando.a2.grammar, cando.a2.vocabulary | Plurals in ɓe for people, ɗe and ɗi for most things, and -ji or -uuji, the productive plural for loans
diminutive-classes-ff | Small and big: diminutive classes | grammar | A2 | noun-classes-ff | cando.a2.grammar, cando.a2.vocabulary | ngel (and its plural kon) for small things and endearment, and the augmentative classes for big or coarse ones (verify the augmentative set in Pulaar)
class-agreement-modifiers | Agreeing adjectives and numbers | grammar | A2 | consonant-mutation-nouns | cando.a2.grammar | Adjectives and many numerals take the class ending of their noun and the matching first consonant
adjectival-verbs-ff | Qualities as verbs: moƴƴi | grammar | A2 | stative-verbs-ff | cando.a2.grammar, cando.a2.speaking | Many qualities are state verbs (moƴƴi, is good; ɓooyi, has lasted long) used after a noun with ina or with the progressive set
verb-voices-ff | Active, middle and passive | grammar | A2 | completive-active-ff | cando.a2.grammar | Every tense comes in three voices: active (-ii), middle (doing to or for oneself) and passive (-aama); many everyday verbs are middle only (verify the middle endings)
past-noo | The past marker -noo | grammar | A2 | completive-active-ff | cando.a2.grammar, cando.a2.speaking | -noo after the verb sets a state or action in the past (was, used to, had), the tense of childhood and how things were
infinitives-ff | Infinitives | grammar | A2 | incompletive-active-ff | cando.a2.grammar | The infinitive after want, can, must and begin: -de or -ude (active), -aade (middle), -eede (passive)
modals-ff | Can, should, want | grammar | A2 | infinitives-ff, stative-verbs-ff | cando.a2.grammar, cando.a2.speaking | waawi with an infinitive (can), foti (should), yiɗi (want) and sey (must, nothing but)
plural-verb-mutation | Plural subjects change the verb | grammar | A2 | consonant-mutation-nouns, completive-active-ff | cando.a2.grammar | With en, on, ɓe and plural nouns some tenses nasalise the verb's first consonant (eɗen mbaawi); Pular does not mutate verbs, and both are accepted
object-pronouns-ff | Object pronouns | grammar | A2 | subject-pronouns-ff | cando.a2.grammar | Object pronouns after the verb (him or her, them, me, you), some fused to the verb ending (verify the full set with the linguist)
verbal-extensions-intro | Verb extensions | grammar | A2 | infinitives-ff | cando.a2.grammar, cando.a2.vocabulary | Suffixes that add meaning before the tense ending: for someone, with or by means of, go and do, back or again, make do; learnt first in frequent verbs
clause-linking-ff | Joining clauses | grammar | A2 | e-and-with | cando.a2.grammar, cando.a2.writing | kono (but), sabu (because), ngam (so that, because), kadi (also, again), walla or malla (or), noon (so, then) and etee (moreover, in writing)
conditional-so-intro | so: if and when | grammar | A2 | clause-linking-ff | cando.a2.grammar | so introduces real conditions and whenever clauses, often with tawii (if it turns out that)
comparison-buri | Comparison with ɓuri | grammar | A2 | adjectival-verbs-ff | cando.a2.grammar | ɓuri (surpass) makes comparatives and superlatives, as in the most frequent ko ɓuri heewde (most of all)
time-clauses-ff | When, after, before, until | grammar | A2 | clause-linking-ff | cando.a2.grammar, cando.a2.speaking | nde (when), caggal (after), hade (before), haa (until, as far as) and gila (since)
reported-speech-intro | Said that: wi'i and wonde | grammar | A2 | completive-active-ff | cando.a2.grammar, cando.a2.listening | wi'i (said) for quotation and wonde (that) for reported content, in conversation and radio news
relative-intro-ff | Who and which as chunks | grammar | A2 | definite-article-ff | cando.a2.grammar | The class word used as a relative in frequent chunks (the person who, the thing that); full relatives at B1
focus-ko-intro | Putting something first with ko | grammar | A2 | copula-ko, completive-active-ff | cando.a2.grammar, cando.a2.speaking | ko before a phrase puts it in focus (it is today that ...), and the verb then takes a shorter form (verify the forms)
negation-all-voices | Negatives in every voice | grammar | A2 | negation-ff, verb-voices-ff | cando.a2.grammar | Negatives of the middle and passive, of the progressive and of commands
shopping-money-vocab | Shopping and money | vocabulary | A2 | numbers-time | cando.a2.vocabulary | Shops, quantities, change, mobile money (Wave, Orange Money) and sending money home; ceede and kaalis for money
travel-transport-vocab | Travel and transport | vocabulary | A2 | directions-vocab | cando.a2.vocabulary | Buses, shared taxis, river crossings, flights, tickets and fares
health-vocab | Health | vocabulary | A2 | body-vocab | cando.a2.vocabulary | Illness, pain, the pharmacy and the clinic
daily-routine-vocab | Daily routine | vocabulary | A2 | common-verbs | cando.a2.vocabulary | Daily activities, including the prayer times many days are organised around
leisure-sports-vocab | Leisure and sport | vocabulary | A2 | - | cando.a2.vocabulary | Football, wrestling, music, visits and family events
describing-people | Describing people | vocabulary | A2 | common-adjectives | cando.a2.vocabulary | Appearance and character
feelings-vocab | Feelings | vocabulary | A2 | adjectival-verbs-ff | cando.a2.vocabulary | Emotions and states, many of them state verbs
nature-and-animals-vocab | Nature and animals | vocabulary | A2 | - | cando.a2.vocabulary | Animals, plants, river and landscape, with cattle, sheep and goats at the centre
clothing-vocab | Clothing | vocabulary | A2 | - | cando.a2.vocabulary | Everyday clothes and West African garments
loanword-layers-ff | Loanwords: Arabic, French, Wolof, English | vocabulary | A2 | plural-classes-ff | cando.a2.vocabulary | How loans are adapted and given a class: the Arabic layer of religion and time, French in school, state and technology, Wolof in Dakar, English in the Gambia and Nigeria
glottal-stop-ff | The glottal stop | pronunciation | A2 | long-vowels-ff | cando.a2.phonology | The glottal stop written with an apostrophe inside words; real text uses three different apostrophe characters, which Okiri folds
word-stress-ff | Stress and rhythm | pronunciation | A2 | long-vowels-ff | cando.a2.phonology | Stress falls by syllable weight, and long vowels and double consonants give Pulaar its rhythm; no tones to learn (verify the stress rule)
sounds-across-varieties | Hearing Pular and Eastern sounds | pronunciation | A2 | palatals-c-j-ny | cando.a2.phonology, cando.a2.listening | Recognising how Pular and Eastern Fulfulde speakers say the same words differently; recognition only, never scored
everyday-connectors | Everyday connectors | phrasing | A2 | clause-linking-ff | cando.a2.writing, cando.a2.speaking | and, but, then, because and so, to join simple sentences
invitations-and-arrangements | Invitations and arrangements | phrasing | A2 | numbers-time, incompletive-active-ff | cando.a2.interaction, cando.a2.online | Inviting, accepting and declining (politely and indirectly), and fixing a time and place
online-transactions | Online transactions | phrasing | A2 | shopping-money-vocab | cando.a2.online, cando.a2.reading | Paying and confirming with mobile money, topping up a phone, and booking a ticket
relaying-the-main-point | Relaying the main point | phrasing | A2 | everyday-connectors | cando.a2.mediation, cando.a2.listening | Passing on the main point of a short notice, voice note or announcement
group-task-language | Group task language | phrasing | A2 | modals-ff | cando.a2.mediation, cando.a2.interaction | Suggesting, asking what others think and sharing out a simple task
polite-requests | Polite requests | register | A2 | imperative-ff, kin-and-address-terms-ff | cando.a2.interaction, cando.a2.writing | Asking with a greeting first, softening with address terms and blessings, and asking through a third person when the request is big
informal-messages | Informal messages and chat | register | A2 | greetings-politeness | cando.a2.writing, cando.a2.online | Chat and voice-note style: dropped hooks (b for ɓ), French and Wolof words and short greetings; recognised, and accepted in chat-style answers
occasion-formulas-ff | Occasion formulas | register | A2 | islamic-everyday-formulas-ff | cando.a2.interaction, cando.a2.writing | Condolences, wishes for the fasting month and the two Eids, congratulations on a wedding or a naming ceremony, and the replies each expects
french-and-wolof-mixing | Mixing in French and Wolof | register | A2 | loanword-layers-ff | cando.a2.listening, cando.a2.speaking | Urban and diaspora speakers mix French (and Wolof in Dakar, English in the Gambia and Nigeria) into Pulaar sentences; Okiri accepts the words natives use and never requires them
```

### B1 (37 concepts)

```concepts
relative-clauses-ff | Relative clauses | grammar | B1 | relative-intro-ff, consonant-mutation-nouns | cando.b1.grammar, cando.b1.reading | Relative clauses after the noun with the class pronoun (mo, ɓe, nde, ngal ...) and the relative verb forms
relative-verb-forms-ff | Relative and focus verb forms | grammar | B1 | relative-clauses-ff, focus-ko-intro | cando.b1.grammar | After ko, in relatives and in question-word questions the verb takes its relative forms; the wrong form is understood but sounds foreign (verify the full paradigm)
focus-constructions-ff | Focus with ko and fronting | grammar | B1 | relative-verb-forms-ff | cando.b1.grammar, cando.b1.speaking | Putting the subject, object, place or time in focus with ko and the matching verb form; the normal way to answer who, what, where and when
conditional-so-full | Conditions and suppositions | grammar | B1 | conditional-so-intro, past-noo | cando.b1.grammar, cando.b1.writing | Real conditions with so, unreal ones with -noo, and if not and otherwise (verify the counterfactual forms)
subjunctive-optative-ff | Wishes and let's: yo | grammar | B1 | incompletive-active-ff | cando.b1.grammar, cando.b1.interaction | yo with the subjunctive for wishes, blessings and indirect commands, and the inclusive plural for let's (verify the forms)
purpose-ngam | Purpose: ngam | grammar | B1 | infinitives-ff, clause-linking-ff | cando.b1.grammar, cando.b1.writing | ngam with an infinitive or subjunctive for in order to, and ngam as because
verbal-extensions-productive | Productive verb extensions | grammar | B1 | verbal-extensions-intro, verb-voices-ff | cando.b1.grammar, cando.b1.vocabulary | Causative, associative, reciprocal, repetitive and instrumental extensions, how two of them combine, and how dictionaries list the result
middle-passive-full | Middle and passive in every tense | grammar | B1 | verb-voices-ff, negation-all-voices | cando.b1.grammar | The incompletive, progressive and negative forms of the middle and passive, and the verbs that exist only in the middle
obligation-ff | Must and should | grammar | B1 | modals-ff | cando.b1.grammar, cando.b1.speaking | foti, sey and impersonal it is proper or necessary constructions (verify the impersonal forms)
reported-speech-ff | Reported speech | grammar | B1 | reported-speech-intro, relative-verb-forms-ff | cando.b1.grammar, cando.b1.mediation | Indirect speech with wonde and quotation with wi'i; pronouns shift, tenses mostly do not (verify)
verbal-nouns-ff | Verbal nouns | grammar | B1 | infinitives-ff | cando.b1.grammar, cando.b1.reading | Nouns made from verbs (learning, work, eating) used as subjects and objects and in news style
derived-nouns-ff | Doer, place and tool nouns | grammar | B1 | verbal-nouns-ff | cando.b1.grammar, cando.b1.vocabulary | -oowo for the doer (singer), -orde or -irde for the place (seat), -irgal for the tool
noun-class-system-full | The full class system | grammar | B1 | consonant-mutation-nouns, diminutive-classes-ff | cando.b1.grammar | All the classes (about 21 to 25, depending on the variety and the count) with their article, pronoun and agreement forms, and the tendencies that help guess a new noun's class (verify the Pulaar count)
narrative-sequence-ff | Telling events in order | grammar | B1 | time-clauses-ff, past-noo | cando.b1.grammar, cando.b1.speaking | tawi (it happened that, while), caggal ɗuum (after that) and the narrative pattern of completive verbs
work-and-study-vocab | Work and study | vocabulary | B1 | jobs-vocab | cando.b1.vocabulary | Workplace, school, Qur'anic school, university and exam words
technology-internet-vocab | Technology and the internet | vocabulary | B1 | loanword-layers-ff | cando.b1.vocabulary | Phones, apps and the internet: French loans next to the Pulaar coinages of literacy associations
housing-vocab | Housing | vocabulary | B1 | home-vocab | cando.b1.vocabulary | Renting, rooms, the compound, water and power, repairs and neighbours
everyday-admin-vocab | Everyday admin | vocabulary | B1 | - | cando.b1.vocabulary | Forms, ID, passports, offices, appointments and fees; names and family names on forms
false-friends | False friends | vocabulary | B1 | loanword-layers-ff | cando.b1.vocabulary | Loans whose meaning has shifted from French, Arabic or Wolof, keyed by native language
cattle-and-pastoral-vocab | Cattle and pastoral life | vocabulary | B1 | nature-and-animals-vocab | cando.b1.vocabulary | The vocabulary of herding and cattle that runs through songs, proverbs and identity: cows by age and colour, milk, transhumance, wells
large-numbers-and-ordinals | Large numbers and ordinals | vocabulary | B1 | numbers-agreement-ff | cando.b1.vocabulary | Thousands and millions, ordinals in -aɓo and their class forms, percentages, years and money in the news
connected-speech-ff | Connected speech | pronunciation | B1 | prenasalised-consonants-ff, geminates-ff | cando.b1.phonology, cando.b1.listening | Pronouns and markers fusing with verbs, vowels merging across word edges, and the shortened forms of fast speech
variety-accent-recognition | Recognising Pular and Fulfulde speech | pronunciation | B1 | sounds-across-varieties | cando.b1.phonology, cando.b1.listening | Recognising Pular (Guinea), Maasina and Eastern Fulfulde speech in the feed; recognition only, never scored
spoken-fillers | Spoken fillers | phrasing | B1 | - | cando.b1.listening, cando.b1.interaction | The frequent discourse markers used to hold the floor, agree and soften
idioms | Idioms | phrasing | B1 | everyday-vocab | cando.b1.vocabulary, cando.b1.listening | Frequent fixed expressions, taken from attested captions only
sequencing-a-story | Sequencing a story | phrasing | B1 | narrative-sequence-ff | cando.b1.speaking, cando.b1.writing | Telling a story or a film plot in order
expressing-opinion | Expressing opinions | phrasing | B1 | reported-speech-intro | cando.b1.speaking, cando.b1.online | I think, in my view, I agree, with short reasons
cause-and-consequence | Cause and consequence | phrasing | B1 | everyday-connectors | cando.b1.speaking, cando.b1.writing | Because, since, so and as a result
complaints-and-problems | Complaints and problems | phrasing | B1 | polite-requests | cando.b1.interaction | Explaining a problem and asking for a fix, politely and indirectly
hopes-plans-ambitions | Hopes, plans and ambitions | phrasing | B1 | incompletive-active-ff, subjunctive-optative-ff | cando.b1.speaking, cando.b1.writing | Plans and hopes with the incompletive, God willing and wishes
online-comments-and-replies | Online comments and replies | phrasing | B1 | informal-messages | cando.b1.online, cando.b1.reading | Commenting on posts and videos and answering questions
summarising-a-short-text | Summarising a short text | phrasing | B1 | reported-speech-ff | cando.b1.mediation, cando.b1.reading | Passing on the information in a clear short text or news item
checking-understanding | Checking understanding | phrasing | B1 | yes-no-questions-ff | cando.b1.interaction, cando.b1.mediation | Repeating back, asking do you mean, and confirming details
informal-go-between | Informal go-between | phrasing | B1 | reported-speech-ff | cando.b1.mediation, cando.b1.interaction | Relaying between two people, for example between an elder and a French-speaking relative
formal-register | Formal register | register | B1 | kin-and-address-terms-ff | cando.b1.writing, cando.b1.reading | The register of radio news, offices and speeches: titles, full forms, Arabic and French formal words
pulaaku-and-indirectness | Pulaaku: restraint and indirectness | register | B1 | polite-requests | cando.b1.interaction, cando.b1.listening | The Fulɓe code of conduct (reserve and modesty, patience, good sense) in everyday talk: not refusing bluntly, not showing hunger or anger, reading indirect answers
formal-letter-conventions | Formal letters and messages | register | B1 | formal-register | cando.b1.writing | Opening and closing formulas of formal letters and messages
```

### B2 (31 concepts)

```concepts
headline-news-style-ff | News style | grammar | B2 | verb-voices-ff, verbal-nouns-ff | cando.b2.grammar, cando.b2.reading | The style of radio and web news: passives, verbal nouns, ina with state verbs, ko-focus and dense French and Arabic loans
relatives-locative-ff | Relatives of place, time and manner | grammar | B2 | relative-clauses-ff | cando.b2.grammar | Relatives with ɗo (where), nde (when) and no (how), and relatives on a preposition
concessive-hay-so | Even if: hay so | grammar | B2 | conditional-so-full | cando.b2.grammar, cando.b2.writing | hay (even) and hay so (even if) and other concessive frames
auxiliary-verbs-ff | Auxiliary and serial verbs | grammar | B2 | narrative-sequence-ff, infinitives-ff | cando.b2.grammar | Verbs that frame others: began, finished, again, still, had just (verify the inventory)
topic-and-word-order-ff | Topic and word order | grammar | B2 | focus-constructions-ff | cando.b2.grammar, cando.b2.speaking | Fronting a topic and how word order and focus combine in long sentences
extension-stacking-ff | Stacked verb extensions | grammar | B2 | verbal-extensions-productive | cando.b2.grammar | The order and meaning of two or three extensions on one verb, as in long news verbs
pular-verb-forms-recognition | Pular verb forms | grammar | B2 | plural-verb-mutation, variety-awareness-ff | cando.b2.grammar, cando.b2.listening | Recognising Pular grammar in Guinean clips: unmutated plural verbs, ɗon as the progressive, and Pular pronoun forms; recognition only
counterfactual-past-ff | Unreal past | grammar | B2 | conditional-so-full | cando.b2.grammar, cando.b2.speaking | Unreal past conditions and regrets with -noo in both clauses (verify)
news-and-media-vocab | News and media | vocabulary | B2 | - | cando.b2.vocabulary, cando.b2.reading | Broadcast and web news vocabulary
society-politics-vocab | Society and politics | vocabulary | B2 | - | cando.b2.vocabulary | Government, elections, security and humanitarian terms, in neutral wording
business-and-economy-vocab | Business and economy | vocabulary | B2 | shopping-money-vocab | cando.b2.vocabulary | Trade, livestock markets, remittances, prices and jobs
science-environment-vocab | Science and environment | vocabulary | B2 | weather-vocab | cando.b2.vocabulary | Rainfall, drought, the river, desert advance, health and farming
arts-culture-vocab | Arts and culture | vocabulary | B2 | - | cando.b2.vocabulary | Music, song, film, theatre and the words for culture and heritage
word-building | Word building | vocabulary | B2 | derived-nouns-ff, verbal-extensions-productive | cando.b2.vocabulary | Building nouns and verbs from roots with class suffixes and extensions
terminology-and-neologisms-ff | New words and terminology | vocabulary | B2 | word-building | cando.b2.vocabulary, cando.b2.reading | Pulaar coinages of the literacy movement for school, science and computing, next to the French words most speakers use
focus-prosody-ff | Prosody of focus | pronunciation | B2 | focus-constructions-ff | cando.b2.phonology | How emphasis and focus sound in speech
fast-speech-reductions-ff | Fast speech reductions | pronunciation | B2 | connected-speech-ff | cando.b2.phonology, cando.b2.listening | Following reduced and fused forms in fast talk, radio and drama
argument-connectors | Argument connectors | phrasing | B2 | clause-linking-ff | cando.b2.writing, cando.b2.speaking | Connectors for arguing: first, moreover, however, therefore
concession-and-opposition | Concession and opposition | phrasing | B2 | concessive-hay-so | cando.b2.speaking, cando.b2.writing | Although, even if, whereas, on the other hand
facilitating-a-discussion | Facilitating a discussion | phrasing | B2 | checking-understanding | cando.b2.mediation, cando.b2.interaction | Inviting others in, keeping a discussion on track
hedging-and-nuance | Hedging and nuance | phrasing | B2 | expressing-opinion | cando.b2.speaking, cando.b2.interaction | Softening claims, perhaps and it seems
online-collaboration | Online collaboration | phrasing | B2 | online-comments-and-replies | cando.b2.online | Working with others online and handling disagreement
polite-disagreement | Polite disagreement | phrasing | B2 | pulaaku-and-indirectness | cando.b2.interaction, cando.b2.online | Disagreeing without loss of face, as pulaaku expects
reformulating | Reformulating | phrasing | B2 | checking-understanding | cando.b2.interaction, cando.b2.mediation | Saying it another way when the first way did not land
relaying-detailed-arguments | Relaying detailed arguments | phrasing | B2 | summarising-a-short-text | cando.b2.mediation, cando.b2.listening | Passing on detailed information and arguments from longer texts and broadcasts
structuring-an-argument | Structuring an argument | phrasing | B2 | argument-connectors | cando.b2.writing, cando.b2.speaking | Building a clear argument for and against
verb-noun-collocations | Verb-noun collocations | phrasing | B2 | verbal-nouns-ff | cando.b2.vocabulary | Frequent verb and noun pairings, from captions and news
professional-writing-register | Professional writing register | register | B2 | formal-letter-conventions | cando.b2.writing, cando.b2.online | Reports, notices and professional messages in standard Pulaar
pular-pulaar-lexical-differences | Pulaar and Pular words | register | B2 | variety-awareness-ff | cando.b2.listening, cando.b2.reading | The everyday words that differ between Pulaar and Pular (progressive, there is none, how, where) and between them and Eastern Fulfulde; all accepted, labelled in content
code-switching-awareness-ff | Where mixing fits | register | B2 | french-and-wolof-mixing | cando.b2.speaking, cando.b2.online | Where French and Wolof mixing is normal and where pure Pulaar is expected (radio, sermons, literacy circles)
status-and-lineage-awareness | Family names, status and lineage | register | B2 | kin-and-address-terms-ff | cando.b2.listening, cando.b2.reading | Recognising references to family names, inherited occupational groups and lineage in songs and talk, and why learners never ask about them; recognition only
```

### C1 (24 concepts)

```concepts
reference-tracking-ff | Reference across long text | grammar | C1 | noun-class-system-full, relatives-locative-ff | cando.c1.grammar, cando.c1.writing | Keeping reference clear with class pronouns, articles and demonstratives instead of repeating nouns
literary-word-order-ff | Literary word order | grammar | C1 | topic-and-word-order-ff | cando.c1.grammar, cando.c1.reading | The freer order of literary prose, song and oratory
eastern-fulfulde-recognition | Eastern Fulfulde forms | grammar | C1 | pular-verb-forms-recognition | cando.c1.grammar, cando.c1.listening | Recognising Nigerian and Adamawa Fulfulde forms heard in the feed (ha for at, be for with, the ɗo progressive, mari for have); recognition only
academic-lexicon | Academic lexicon | vocabulary | C1 | terminology-and-neologisms-ff | cando.c1.vocabulary | Vocabulary of academic and specialist writing in Pulaar
proverbs-and-references | Proverbs and references | vocabulary | C1 | idioms | cando.c1.vocabulary | Proverbs as used in speech, song and writing, and their shortened allusions; attested sources only
synonym-precision | Synonym precision | vocabulary | C1 | loanword-layers-ff | cando.c1.vocabulary | Choosing among Pulaar, Arabic-origin and French-origin near-synonyms
oral-genres-vocab | Oral genres | vocabulary | C1 | arts-culture-vocab | cando.c1.vocabulary, cando.c1.listening | The words for tales, history, epic, praise song and herders' songs, and for the people who perform them
youth-and-diaspora-slang | Youth and diaspora slang | vocabulary | C1 | code-switching-awareness-ff | cando.c1.vocabulary, cando.c1.listening | Current slang of young speakers in Dakar, Conakry, Nouakchott and the diaspora, including mixed forms; recognition only
expressive-intonation | Expressive intonation | pronunciation | C1 | focus-prosody-ff | cando.c1.phonology, cando.c1.speaking | Intonation for surprise, irony, doubt and emphasis, and expressive lengthening
fast-colloquial-speech-ff | Fast colloquial speech | pronunciation | C1 | fast-speech-reductions-ff | cando.c1.phonology, cando.c1.listening | Following fast overlapping speech in comedy, drama and talk shows
debate-and-persuasion | Debate and persuasion | phrasing | C1 | structuring-an-argument | cando.c1.speaking, cando.c1.interaction | Persuading and countering at length
explaining-cultural-references | Explaining cultural references | phrasing | C1 | proverbs-and-references | cando.c1.mediation, cando.c1.online | Explaining proverbs, songs, religious and historical references and customs to outsiders and to diaspora relatives
idiomatic-fluency | Idiomatic fluency | phrasing | C1 | idioms | cando.c1.interaction, cando.c1.vocabulary | Fluent use of idioms in conversation
irony-and-understatement | Irony and understatement | phrasing | C1 | hedging-and-nuance | cando.c1.listening, cando.c1.online | Recognising and using irony, indirect criticism and understatement
steering-a-discussion | Steering a discussion | phrasing | C1 | facilitating-a-discussion | cando.c1.mediation, cando.c1.interaction | Guiding a group with open questions and summaries
storytelling-and-anecdote | Storytelling and anecdote | phrasing | C1 | sequencing-a-story | cando.c1.speaking, cando.c1.listening | Oral storytelling conventions and anecdotes
synthesis-of-sources | Synthesis of sources | phrasing | C1 | relaying-detailed-arguments | cando.c1.mediation, cando.c1.reading | Combining long sources into one account
wordplay-and-humour | Wordplay and humour | phrasing | C1 | - | cando.c1.listening, cando.c1.vocabulary | Puns, teasing between joking partners and comic registers
written-cohesion | Written cohesion | phrasing | C1 | argument-connectors | cando.c1.writing | Linking long written text
register-switching | Register switching | register | C1 | formal-register, code-switching-awareness-ff | cando.c1.interaction, cando.c1.speaking | Moving between formal, everyday and mixed Pulaar
online-tone-and-register | Online tone and register | register | C1 | online-collaboration | cando.c1.online, cando.c1.writing | Adapting tone to online audiences and platforms
strong-language-awareness | Strong language awareness | register | C1 | youth-and-diaspora-slang | cando.c1.listening, cando.c1.vocabulary | Recognising insults and taboo words and how strong they are; recognition only
literary-and-journalistic-register | Literary and journalistic register | register | C1 | formal-register | cando.c1.reading, cando.c1.writing | The registers of the novel, the poem, the editorial and broadcast news
religious-register-recognition-ff | Religious register | register | C1 | islamic-everyday-formulas-ff, loanword-layers-ff | cando.c1.listening, cando.c1.reading | Recognising the register of sermons, Qur'an commentary in Pulaar and religious poetry, treated with respect; recognition only
```

### C2 (17 concepts)

```concepts
verse-and-epic-forms | Verse and epic | grammar | C2 | literary-word-order-ff, oral-genres-vocab | cando.c2.grammar, cando.c2.reading | How epic, praise poetry and religious verse use word order, repetition and archaic forms; recognition and analysis only
central-fulfulde-recognition | Maasina, Liptako and Borgu forms | grammar | C2 | eastern-fulfulde-recognition | cando.c2.grammar, cando.c2.listening | Recognising Central Fulfulde (Mali, Burkina Faso, Niger, Benin) forms heard in the feed; recognition only
fine-aspect-voice-choice | Fine choice of aspect and voice | grammar | C2 | counterfactual-past-ff, middle-passive-full | cando.c2.grammar, cando.c2.speaking | Choosing among tenses, voices and focus forms for exact stance and emphasis, under pressure
connotation-and-nuance | Connotation and nuance | vocabulary | C2 | synonym-precision | cando.c2.vocabulary, cando.c2.reading | Connotation and social meaning of near-synonyms and loans
rare-and-literary-lexicon | Rare and literary lexicon | vocabulary | C2 | academic-lexicon | cando.c2.vocabulary, cando.c2.reading | Literary, archaic, pastoral and poetic vocabulary
prosody-for-precision | Prosody for precision | pronunciation | C2 | expressive-intonation | cando.c2.phonology | Using stress, length and timing so finer meaning is clear
regional-accents | Regional accents | pronunciation | C2 | variety-accent-recognition | cando.c2.phonology, cando.c2.listening | Following Fuuta Tooro, Fuuta Jallon, Maasina, Sokoto, Adamawa and diaspora accents; recognition only
allusion-and-wordplay | Allusion and wordplay | phrasing | C2 | wordplay-and-humour, proverbs-and-references | cando.c2.interaction, cando.c2.listening | Allusions to proverbs, songs and epics, and wordplay
building-consensus | Building consensus | phrasing | C2 | steering-a-discussion | cando.c2.mediation, cando.c2.interaction | Guiding discussion of complex topics towards agreement
explaining-how-a-text-works | Explaining how a text works | phrasing | C2 | synthesis-of-sources | cando.c2.mediation, cando.c2.reading | Explaining a text's slant, register and irony
fine-modification | Fine modification | phrasing | C2 | synonym-precision | cando.c2.speaking, cando.c2.interaction | Precise degree and qualification
genre-conventions | Genre conventions | phrasing | C2 | literary-and-journalistic-register | cando.c2.writing | Conventions of reviews, reports, speeches and song forms
managing-online-friction | Managing online friction | phrasing | C2 | online-tone-and-register | cando.c2.online | Calming misunderstandings and emotional reactions online
self-repair-and-restructuring | Self-repair and restructuring | phrasing | C2 | idiomatic-fluency | cando.c2.speaking, cando.c2.interaction | Restructuring around a difficulty so smoothly others hardly notice
social-meaning-of-variation | Social meaning of variation | register | C2 | register-switching, pular-pulaar-lexical-differences | cando.c2.listening, cando.c2.speaking | What Pulaar, Pular, Eastern forms, French mixing and youth slang say about a speaker, at home and in the diaspora
institutional-and-diplomatic-register | Institutional and diplomatic register | register | C2 | professional-writing-register | cando.c2.writing, cando.c2.online | Parliamentary, legal and diplomatic Pulaar
cross-cultural-mediation | Cross-cultural mediation | register | C2 | explaining-cultural-references | cando.c2.mediation, cando.c2.online | Mediating between Fulɓe communities across countries, between generations, and with the learner's own culture
```
