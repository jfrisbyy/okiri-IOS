# Oromo (om): concept map, A1 to C2

**Status:** proposal for owner review, 8 December 2026. Documents only; nothing here changes
code. It follows the structure of `docs/curriculum/can-do.md` §3 and cites only the can-do ids of
its §1. Each concept was worked backwards from a can-do to what Oromo (Afaan Oromoo) needs to do
it: verb-final word order and postpositions, the subject case, gender that shows in agreement
rather than on the noun, the verb endings and the focus marker *ni*, the case suffixes (*-tti*,
*-rraa*, *-f*, *-n*), the progressive and perfect, the derived verbs (passive, causative, middle),
vowel length, double consonants, the ejectives and the glottal stop, and the greetings built on
*nagaa* (peace). It is not a translation of the French map. Claude drafted it from reference
grammars, a word count of real Oromo text made for this map, and general knowledge. **No native
speaker or Oromo linguist has reviewed it.**

**Launch level.** Oromo is "under measured review" and not yet on the launch list
(`redesign-pass3-notes.md`, "Launch list correction and additions", 8 December 2026). This map is
written to the full-launch standard (no beta label, content as immersive as French or Spanish) so
the owner can decide on real material. The readiness brief, with the speech stack and the survey
of what is available online to close each gap, is `docs/languages/om.md`.

**Evidence tags.**
- **[V]** checked today (8 December 2026) against a source named in Sources; "[V, secondary]"
  means through a secondary summary (Wikipedia's *Oromo language* article), not the primary text.
- **[M]** measured here: word counts over three text samples read today: the FineWeb-2
  `gaz_Latn` test split (483 documents, 169,044 word tokens), the FLEURS `om_et` transcripts
  (1,218 unique sentences, 23,300 tokens with the headlines below) and the BBC News Afaan Oromoo
  and VOA Afaan Oromoo front-page headlines.
- **[M-att]** the written form occurs in one of those samples (the string is real usage). The
  gloss and the grammatical analysis are still [I]. Web text is heavily political (§ Vocabulary
  targets), so attestation proves only that a spelling exists.
- **[V-att: YouTube]** the form appears in a native YouTube title read today (OBN, BBC News Afaan
  Oromoo and others).
- **[I]** from my own knowledge, not checked here. *(judgement)* marks a placement or design
  decision that is mine; **(verify)** marks a form or claim to check first.
- **Every example form without [M-att], [V-att] or [V] is [I].** Forms are kept minimal: single
  words, suffixes and two-word chunks; there are no invented sentences. In line with `can-do.md`
  §3, suffixes and function words appear as labels.

---

## Dialect, orthography and the variety decision

**Variety taught: West Central Oromo** (ISO 639-3 `gaz`; Wallagga, Shewa, Finfinnee and the
surrounding zones) *(judgement)*. Ethnologue splits Oromo into five codes (West Central `gaz`,
Eastern `hae`, Southern `gax`, Orma `orc`, Waata `ssn`) [V, secondary]. West Central is chosen
because:
- it is the Oromo of the measurement sets Okiri already uses: FLORES-200 and Belebele
  `gaz_Latn`, FLEURS `om_et` [V];
- it is the bulk of written Oromo online: FineWeb-2 has 19.2M words of `gaz_Latn` against 57,705
  words of Eastern `hae_Latn` [V];
- it is what Oromia Broadcasting Network (OBN), BBC News Afaan Oromoo, VOA Afaan Oromoo, Fana and
  ETV Afaan Oromoo broadcast to the whole Oromo audience, and what most school material and music
  use [I; the outlets' language checked today, §3 of the brief];
- it is widely understood across Oromia [I].

**Accepted in grading and labelled in content, not required:**
- **Eastern (Harar) and Southern (Borana, Guji, Arsi) forms and pronunciation**, recognised from
  B1 (`regional-accent-recognition-om`) and analysed at C2 (`regional-grammar-recognition-om`).
- **Kenyan Borana.** About 627,000 Borana and Orma speakers in Kenya [V, secondary]. Kenyan Borana
  writing grew up separately (a 1995 Borana Bible with its own spelling rules [V, secondary]);
  its spellings are accepted, never taught as the standard.
- **Amharic and English words** in urban and diaspora speech (A2
  `amharic-and-english-mixing-om`).

**Orthography: Qubee**, the Latin alphabet formally adopted in 1991 [V, secondary]. What it
means for Okiri:
- **Letters.** The Latin letters with five digraphs, ch, dh, ny, ph and sh; **c, q, x and ph
  write ejectives** (c = tʃʼ, q = kʼ, x = tʼ, ph = pʼ) [V, secondary]; dh is implosive
  [V, secondary].
- **Long vowels** are written double and **double consonants** are written double; both change
  meaning (*hara* 'lake' / *haaraa* 'new'; *badaa* 'bad' / *baddaa* 'highland')
  [V, secondary]. Doubled digraphs are not always written double [V, secondary].
- **The glottal stop** (*hudhaa*) is written with an apostrophe [V, secondary]. **Tone (pitch
  accent) is not written** [I].
- **Real spelling varies, and it was measured:**
  - **The apostrophe character:** in the FineWeb-2 sample the curly ’ (5,964) is four times as
    frequent as the plain ' (1,482), with ‘, ` and ʼ also present [M]. FLEURS transcripts use ’
    in the raw text and ' in the normalised field [M].
  - **h for the glottal stop or nothing at all:** *ta'uu* 361 against *tahuu* 130 in the web sample; *baay'ee*
    138, *baayee* 47 and *baayyee* 52 across the samples [M].
  - **Vowel length and doubling:** *uummata* 258 against *ummata* 227 ('people') in the web sample [M];
    *Itoophiyaa* (BBC) against *Itiyoophiyaa* (VOA) on the two broadcasters' front pages today
    [M-att].
  - **Abbreviations:** *ykn* beside *yookiin* and *yookaan* for 'or' [M].
- **Okiri's policy** *(judgement)*: Okiri's own text follows standard Qubee with the plain
  apostrophe, doubled vowels and consonants. The grader folds every apostrophe glyph to ', and
  accepts at every level: h or nothing for the glottal stop; single for double letters in
  chat-style answers (flagged, not failed, from B1 in formal items); the spelling variants of the
  normaliser's table. It never accepts an ejective for a plain consonant or the reverse (x/t,
  q/k, c/ch, ph/p), because they change words.
- **Other scripts.** Oromo was written in the Ge'ez (Ethiopic) script before Qubee and in Arabic
  script in parts of the east [I]. Neither is taught; Ge'ez-script Oromo is history, and
  sensitive (§6 of the brief).

**Code-switching: taught as real usage, with these rules** *(judgement)*:
1. **Frequency decides.** Urban speech mixes Amharic and English words; diaspora speech mixes
   English [I]. Where natives normally use the loan, Okiri teaches it that way, and teaches the
   Oromo word (often a newer coinage) beside it.
2. **Oromo grammar carries the sentence.** Loans take Oromo endings and case. Learners are never
   required to insert a loan, and pure Oromo is never marked wrong.
3. **Register is taught explicitly:** A2 `amharic-and-english-mixing-om`, B2
   `coinage-and-loan-awareness-om` and `code-switching-awareness-om`, C1
   `youth-and-urban-slang-om` (recognition only), C2 `social-meaning-of-variation`.
4. **Captions and grading.** Feed captions keep Amharic and English spans as spoken and tag them
   (`launch-languages.md` §2.5 span detection); they are not counted as Oromo vocabulary.

**Native languages served:** en, es, zh-Hans, hi, pt-BR, fr (contrast notes below).

**Heritage learners are a core audience.** About 20,000 US home speakers [V-doc:
`language-opportunity-research.md` S6], concentrated in Minnesota [I], plus communities in
Canada, Europe, Australia and the Gulf [I]. Many understand family speech and lack writing,
ejectives under pressure, formal register and the confidence to answer in Oromo. They place in
through a level check, not A1 (judgement call 9).

**Reference descriptions.** No CEFR reference description for Oromo is known to me [I]. The
ordering rests on:
- **GM01:** Griefenow-Mewis, C. (2001), *A Grammatical Sketch of Written Oromo*, Grammatical
  Analyses of African Languages 16, Köln: Rüdiger Köppe, 117 pp. Bibliographic details checked
  [V]; content cited from memory [I].
- **GMB94:** Griefenow-Mewis, C. & Tamene Bitima (1994), *Lehrbuch des Oromo*, Köln: Rüdiger
  Köppe: the coursebook the sketch supplements, for the A1–B1 order. Existence checked [V];
  content [I].
- **AZ90:** Mohammed Ali & Zaborski, A. (1990), *Handbook of the Oromo Language*, Prace Komisji
  Orientalistycznej 21, Warsaw and Kraków: Polska Akademia Nauk, xiv+178 pp.: a grammar-oriented
  beginners' course with a glossary. Details checked [V]; content [I].
- **Gr76, Gr82:** Gragg, G. (1976), "Oromo of Wellegga", in Bender (ed.), *The Non-Semitic
  Languages of Ethiopia*; Gragg, G. (1982), *Oromo Dictionary*, Michigan State University [I].
- **TG89:** Tilahun Gamta (1989), *Oromo-English Dictionary*, Addis Ababa University Press [I].
- **Oromo language [V, secondary]:** the Wikipedia article, read today, for speaker numbers,
  dialect codes, Qubee, ejectives, length and gemination pairs, the seven cases, the subject
  form, the plural and definite suffixes and the pitch accent.
- **Counts [M]** and **attested forms [M-att]:** the three samples named under Evidence tags.
- **CEFR:** the shared communicative ids of `can-do.md` §2.

---

## Summary across levels

| | A1 | A2 | B1 | B2 | C1 | C2 | Total |
|---|---|---|---|---|---|---|---|
| Grammar | 23 | 21 | 14 | 8 | 3 | 3 | 72 |
| Vocabulary | 14 | 11 | 7 | 7 | 4 | 2 | 45 |
| Pronunciation | 7 | 3 | 2 | 2 | 1 | 2 | 17 |
| Phrasing | 5 | 5 | 11 | 10 | 9 | 7 | 47 |
| Register | 5 | 4 | 3 | 3 | 6 | 3 | 24 |
| **All concepts** | 54 | 44 | 37 | 30 | 23 | 17 | 205 |
| **Counted for level-up** (excluding pronunciation, D8) | 47 | 41 | 35 | 28 | 22 | 15 | 188 |

| | A1 | A2 | B1 | B2 | C1 | C2 |
|---|---|---|---|---|---|---|
| **In one line** | Greets with *nagaa*, introduces self and family, buys at the market, asks *meeqa*, with help | Past, progressive, perfect and plans; the case suffixes, object pronouns, passive and *ta'uu*; Ethiopian dates and time | Independent on familiar topics: dependent verbs, relatives, *akka* and *yoo* clauses, reported speech, subject focus; follows clear radio | Follows OBN and BBC news, dramas and interviews; argues and hedges; reads headline grammar; knows Gadaa vocabulary | Fluent: proverbs, oral poetry recognised, irony, register switching, slang and political discourse recognised | Understands everything, including regional speech, ritual blessings and older song language; mediates between regions, faiths and the diaspora |
| **Receptive vocabulary target, cumulative lemmas** (planning numbers, not measured) | ~1,000 | ~2,000 | ~3,000 | ~5,000 | ~7,000+ | ~10,000+ |
| **Feed media the learner can follow** | Children's songs (Barrikoo Kids, Kichuuf), learner channels, slow vlogs with strong visuals | Short dramas, music videos with lyrics, simple interviews | BBC and VOA Afaan Oromoo read clearly, radio magazine shows, sports news | TV news (OBN, ETV Afaan Oromoo, Fana), full dramas, podcasts (Kaameettii) | Fast comedy, song lyrics, geerarsa and oral poetry, debates | Anything: regional radio, Kenyan Borana, Gadaa ceremonies, wordplay-heavy comedy |

**Total:** 205 concepts. Grammar is front-loaded:
- **A1–B1** carry the verb endings, *ni*, negation, the subject case, the case suffixes, the
  progressive and perfect, the derived verbs, relatives and dependent clauses.
- **B2 and up** lean on register, regional variation and phrasing, as in the Somali, Swahili and
  Tagalog maps *(judgement)*.

**Shared ids moved, kept or left out.**
- **Moved to A2:** `clothing-vocab`, to keep A1 near 55 *(judgement)*.
- **Kept:** `question-intonation` at A1, because a yes-no question is often a statement with a
  rising tune [I] (judgement call 6).
- **None left out.**
- **Oromo-specific additions** (examples): `subject-case-om`, `verb-focus-ni`,
  `locative-ablative-tti-rraa`, `perfect-eera`, `passive-am`, `middle-verbs-adh`,
  `causative-siis`, `subject-focus-tu`, `ejectives-om`, `implosive-dh`, `glottal-stop-hudhaa`,
  `nagaa-blessing-greetings`, `polite-isin`, `ethiopian-time-and-calendar-om`,
  `gadaa-and-institutions-vocab-om` and `oral-poetry-structure-om`.

---

## Level by level

### A1: Breakthrough

**Can do:** `cando.a1.*` in `can-do.md` §1.

**Setting adaptation:**
- places: the market (*gabaa*), a small shop, a café, a bus or bajaaj stop, the town office;
- money: Ethiopian birr (*qarshii*, *birrii*) and mobile money [I];
- people: greeting before anything else; *Obbo* and *Aadde* before names; *isin* for elders;
- for diaspora learners: a family visit, a wedding, a family group chat.

**Concepts (54)**
- Grammar (23): `noun-gender-om`, `personal-pronouns-om`, `copula-dha-miti`, `sov-and-postpositions`, `subject-case-om`, `possessive-pronouns-om`, `genitive-linking-om`, `present-tense-om`, `verb-focus-ni`, `past-tense-om`, `negation-hin`, `question-words-om`, `yes-no-questions-om`, `existential-jira`, `have-qaba`, `postpositions-om`, `locative-ablative-tti-rraa`, `demonstratives-om`, `adjectives-om`, `numbers-with-nouns-om`, `imperative-om`, `plural-oota-intro`, `want-and-like-om`
- Vocabulary (14): `everyday-vocab`, `numbers-time`, `family-vocab`, `food-drink-vocab`, `home-vocab`, `colors-vocab`, `body-vocab`, `weather-vocab`, `places-town-vocab`, `directions-vocab`, `jobs-vocab`, `days-months-seasons`, `common-adjectives`, `common-verbs`
- Pronunciation (7): `alphabet-and-spelling-aloud`, `vowel-length-om`, `gemination-om`, `ejectives-om`, `implosive-dh`, `glottal-stop-hudhaa`, `question-intonation`
- Phrasing (5): `introducing-yourself`, `likes-and-dislikes`, `everyday-transactions`, `simple-online-posts`, `relaying-simple-information`
- Register (5): `greetings-politeness`, `nagaa-blessing-greetings`, `polite-isin`, `kin-and-address-terms-om`, `west-central-standard-awareness`

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `noun-gender-om` | grammar | Every noun is masculine or feminine; most nouns do not show it, so gender is learnt from what agrees with it (the verb after he or she, the definite suffix, some adjectives); a few pairs are marked, as -eessa and -eettii in brother and sister | *obboleessa* 'brother' [M-att]; *obboleettii* 'sister' [I] (verify) | — | AZ90 [I]; GM01 [I] |
| `personal-pronouns-om` | grammar | ani, ati, inni, isheen, nuyi, isin, isaan as subjects; often dropped because the verb ending shows the person; isin is also the polite you (A1 polite-isin) | *ani*, *ati*, *inni*, *isheen*, *nuyi*, *isin*, *isaan* [M-att] | — | AZ90 [I]; Oromo language [V, secondary] |
| `copula-dha-miti` | grammar | The predicate noun or adjective comes first and dha follows it, written apart or joined (-dha); miti is the negative; spellings with and without a space are both common and both accepted | *dha*, *miti* [M-att] | `personal-pronouns-om` | AZ90 [I]; GM01 [I] |
| `sov-and-postpositions` | grammar | Subject, object, verb: the verb ends the clause, adjectives and possessors follow the noun, and relations are shown by postpositions and case suffixes; gara (towards) is the one common word placed before its noun | — | — | GM01 [I]; Oromo language [V, secondary] |
| `subject-case-om` | grammar | A noun that is the subject of a verb changes form: a short final vowel becomes -ni (nama to namni, mana to manni with a doubled consonant), a long final vowel adds -n (barataa to barataan); objects keep the base form | *namni*, *manni*, *barataan*, *maqaan* [M-att] | `noun-gender-om` | Oromo language [V, secondary]; GM01 [I] |
| `possessive-pronouns-om` | grammar | koo, kee, isaa, ishee, keenya, keessan and isaanii follow the noun; the noun takes the subject form when it is the subject (maqaan koo, my name) | *koo*, *kee*, *isaa*, *ishee*, *keenya*, *keessan*, *isaanii* [M-att]; *maqaan koo* [I] | `personal-pronouns-om`, `subject-case-om` | AZ90 [I] |
| `genitive-linking-om` | grammar | The possessor follows the possessed noun, usually with a lengthened final vowel; it builds everyday compounds and names of places, institutions and the language itself | *mana barumsaa* 'school' [M-att]; *Afaan Oromoo* [M-att] | `sov-and-postpositions` | GM01 [I]; Oromo language [V, secondary] |
| `present-tense-om` | grammar | Habits, facts and the near future: root + -a (I, he), -ta (you), -ti (she), -na (we), -tu (you plural or polite), -u (they); the endings carry the subject, so pronouns can drop | *deema*, *deemta*, *deemti*, *deemna*, *deemu* [M-att] | `personal-pronouns-om` | AZ90 [I]; GM01 [I] |
| `verb-focus-ni` | grammar | ni stands before an affirmative main-clause verb, most often in the present, when no other phrase is focused; it never combines with hin; heard constantly in speech and news (verify where natives leave it out) | *ni* [M-att] | `present-tense-om` | AZ90 [I]; GM01 [I] |
| `past-tense-om` | grammar | Completed events with root + -e (I, he), -te (you, she), -ne (we), -tan (you plural), -an (they): what you did, in a post or a message | *deeme*, *deemte*, *deemne* [M-att]; *dhufe*, *dhufte*, *dhufan* [M-att] | `present-tense-om` | AZ90 [I]; GM01 [I] |
| `negation-hin` | grammar | hin before the verb with its negative forms: the present negative ends in -u for most persons, the past negative in -ne for all persons; miti negates dha (verify the present-negative endings for you and she) | *hin*, *deemne* [M-att]; *hin deemu*, *hin deemne* [I] | `present-tense-om`, `past-tense-om` | AZ90 [I]; GM01 [I] |
| `question-words-om` | grammar | maal (what), eenyu (who), eessa (where), yoom (when), akkam (how), meeqa (how many, how much), maaliif (why), kam (which); they usually stand where the answer would | *maal*, *eenyu*, *eessa*, *yoom*, *akkam*, *meeqa*, *maaliif*, *kam* [M-att] | `sov-and-postpositions` | AZ90 [I] |
| `yes-no-questions-om` | grammar | Statement order with a rising tune; moo for or in alternative questions; the answers eeyyee and lakki (or miti); ree softens or presses a question (verify how frequent it is in speech) | *moo*, *eeyyee*, *lakki*, *ree* [M-att] | `present-tense-om` | AZ90 [I] |
| `existential-jira` | grammar | jira (is there, is present, exists), jiru for plural subjects and in the negative hin jiru; the same verb later forms the progressive (A2) | *jira*, *jiru* [M-att] | `present-tense-om` | AZ90 [I]; GM01 [I] |
| `have-qaba` | grammar | qaba, qabda, qabna, qabu and the negative hin qabu, with the owner as subject; also the base of must (A2 modals-om) | *qaba*, *qabna*, *qabu* [M-att] | `present-tense-om` | AZ90 [I] |
| `postpositions-om` | grammar | keessa (in), irra (on), bira (beside, at someone's), jala (under), duuba (behind), dura (before, in front), booda (after), waliin (with) after the noun; gara (towards) before it | *keessa*, *irra*, *bira*, *jala*, *duuba*, *dura*, *booda*, *waliin*, *gara* [M-att] | `sov-and-postpositions` | GM01 [I]; Oromo language [V, secondary] |
| `locative-ablative-tti-rraa` | grammar | Place and time suffixes: -tti for at or in (a town, an hour), -rraa for from, and their fusions with postpositions (keessatti, irratti, irraa, biratti), the most frequent words in running text after fi, akka and kan | *keessatti*, *irratti*, *irraa*, *biratti* [M-att] | `postpositions-om` | Oromo language [V, secondary]; counts [M] |
| `demonstratives-om` | grammar | kana (this) and sana (that) follow the noun, with the subject forms kun and sun; kanneen (these); kana also stands alone (this one) | *kana*, *kun*, *sana*, *sun*, *kanneen* [M-att] | `subject-case-om` | AZ90 [I] |
| `adjectives-om` | grammar | Adjectives follow the noun; some have a feminine form (dheeraa, dheertuu) and some a plural; many are learnt as pairs (big and small, new and old) | *guddaa*, *gaarii*, *haaraa*, *dheeraa*, *dheertuu* [M-att] | `noun-gender-om` | GM01 [I] |
| `numbers-with-nouns-om` | grammar | The number follows the noun, which usually stays singular (two people as person two); tokko is both one and a (verify the singular rule in speech) | *tokko*, *lama*, *sadii* [M-att]; *nama lama* [I] | `noun-gender-om` | AZ90 [I] |
| `imperative-om` | grammar | root + -i to one person (deemi), -aa to several or politely (deemaa); the negative with hin + -in; the irregular come: koottu, koottaa | *deemi*, *koottu*, *koottaa* [M-att]; *hin deemin* [I] | `present-tense-om` | AZ90 [I] |
| `plural-oota-intro` | grammar | -oota is the most common plural (namoota, barattoota); after numbers and in general statements the singular is normal; the other plurals come at A2 | *namoota*, *barattoota* [M-att] | `noun-gender-om` | Oromo language [V, secondary] |
| `want-and-like-om` | grammar | barbaada (want) and jaallata (like, love) with a noun or an infinitive in -uu; the first way to say what you want in a shop or a chat | *barbaada*, *jaallatu* [M-att] | `present-tense-om` | AZ90 [I] |
| `everyday-vocab` | vocabulary | Core high-frequency words for people, objects and daily life, ranked from the spoken frequency list, nouns learnt with their gender | — | — | CEFR; frequency list |
| `numbers-time` | vocabulary | Numbers into the thousands, prices in birr (qarshii), phone numbers and clock times; the Ethiopian hour count is met here and taught at A2 | *kudhan*, *dhibba*, *kuma*, *qarshii*, *sa'aatii* [M-att] | `numbers-with-nouns-om` | CEFR; [I] |
| `family-vocab` | vocabulary | Close and extended family, including father's-side and mother's-side relatives and the words for husband and wife | *abbaa*, *haadha*, *ilma*, *intala*, *ijoollee* [M-att]; *eessuma* [M-att] | — | CEFR; Gr82 [I] |
| `food-drink-vocab` | vocabulary | Everyday foods and drinks, coffee (buna) and its ceremony words, mealtimes and a small restaurant | *nyaata*, *buna*, *bishaan* [M-att] | — | CEFR; [I] |
| `home-vocab` | vocabulary | House, rooms, furniture and everyday objects; mana also builds many compounds | *mana* [M-att] | — | CEFR |
| `colors-vocab` | vocabulary | Basic colour words, used after the noun like other adjectives | *diimaa*, *gurraacha*, *adii* [M-att] | `adjectives-om` | CEFR; [I] |
| `body-vocab` | vocabulary | Body parts, several of which also build idioms (afaan is both mouth and language) | *mataa*, *ija*, *harka*, *miila*, *afaan* [M-att] | — | CEFR |
| `weather-vocab` | vocabulary | Rain, sun, cold, wind and the two main seasons (the rainy season and the dry season) | *rooba*, *aduu*, *ganna* [M-att]; *bona* [M-att] | — | CEFR; [I] |
| `places-town-vocab` | vocabulary | Town, market, school, office, hospital, bank and bus station, as on signs | *magaalaa*, *gabaa*, *waajjira*, *baankii* [M-att] | — | CEFR |
| `directions-vocab` | vocabulary | Left, right, straight on, near and far, with the postpositions of place | *bitaa* [M-att]; *mirga* 'right' (also 'a right') [M-att] | `postpositions-om` | CEFR |
| `jobs-vocab` | vocabulary | Naming jobs, with masculine and feminine agent forms where they exist | *barsiisaa*, *barataa*, *qonnaan bulaa* [M-att] | `noun-gender-om` | CEFR |
| `days-months-seasons` | vocabulary | The days of the week and the Oromo names of the twelve Ethiopian-calendar months, as used in news and dates | *Wiixata*, *Dilbata*, *Fulbaana*, *Sadaasa*, *Hagayya* [M-att] | `numbers-time` | CEFR; YouTube titles [V-att] |
| `common-adjectives` | vocabulary | The most frequent adjectives (big, small, good, new, long, many) | *guddaa*, *xiqqaa*, *gaarii*, *haaraa*, *hedduu* [M-att] | `adjectives-om` | CEFR; frequency list |
| `common-verbs` | vocabulary | The most frequent verbs, learnt as the infinitive in -uu with the root shown | *dhufuu*, *deemuu*, *ta'uu* [M-att] | `present-tense-om` | CEFR; frequency list |
| `alphabet-and-spelling-aloud` | pronunciation | The Qubee Latin alphabet (formally adopted 1991): the digraphs ch, dh, ny, ph, sh; c, q, x and ph for ejectives; the apostrophe (hudhaa) for the glottal stop; doubled letters for long vowels and double consonants; spelling a name aloud | — | — | Oromo language [V, secondary] |
| `vowel-length-om` | pronunciation | Five vowels, each short or long; length is written double and changes meaning, and it carries grammar (subject forms, genitives, endings), so the card checks it first | *hara* 'lake' / *haaraa* 'new' [V, secondary] | `alphabet-and-spelling-aloud` | Oromo language [V, secondary] |
| `gemination-om` | pronunciation | Double consonants are held longer and change meaning; doubled digraphs are not always written double, so the lexicon must supply them | *badaa* 'bad' / *baddaa* 'highland' [V, secondary] | `alphabet-and-spelling-aloud` | Oromo language [V, secondary] |
| `ejectives-om` | pronunciation | ph, x, c and q are ejectives (made with a closed throat and a pop), not the English sounds of those letters; learners say t for x and k for q, which changes words | *qaba*, *xiqqaa*, *caalaa* [M-att] | `alphabet-and-spelling-aloud` | Oromo language [V, secondary] |
| `implosive-dh` | pronunciation | dh is a d made with the tongue tip further back and air drawn slightly in; never the English th; frequent in function words and endings | *dhufe*, *dhugaa*, *dha* [M-att] | `alphabet-and-spelling-aloud` | Oromo language [V, secondary] |
| `glottal-stop-hudhaa` | pronunciation | The apostrophe marks a glottal stop inside a word; writers use ', a curly quote or h for it, and many leave it out; all spellings are read the same | *ta'uu* / *tahuu* [M-att]; *baay'ee* / *baayee* [M-att] | `alphabet-and-spelling-aloud` | Oromo language [V, secondary]; counts [M] |
| `question-intonation` | pronunciation | A yes-no question often differs from a statement only in its tune; the card plays the contrast and checks that the learner's question is heard as a question (verify the contour) | — | `yes-no-questions-om` | [I] |
| `introducing-yourself` | phrasing | Name, where you are from and live, your work and the languages you speak, with the subject form maqaan koo and jedhama | *jedhama* [M-att] | `copula-dha-miti`, `possessive-pronouns-om`, `greetings-politeness` | CEFR |
| `likes-and-dislikes` | phrasing | Saying what you like, love, want and do not like, with a noun or an infinitive | — | `want-and-like-om`, `negation-hin` | CEFR |
| `everyday-transactions` | phrasing | Buying at the market or a shop, asking the price with meeqa and bargaining politely, and taking a bus, minibus or bajaaj | *meeqa* [M-att] | `numbers-time`, `question-words-om`, `demonstratives-om` | CEFR; [I] |
| `simple-online-posts` | phrasing | Short posts and reactions about what you did and liked, family group-chat greetings, a simple form | — | `past-tense-om`, `likes-and-dislikes` | CEFR |
| `relaying-simple-information` | phrasing | Passing on a name, price, place or time from a sign or another person, for example for a parent or grandparent | — | `numbers-time` | CEFR |
| `greetings-politeness` | register | The how-are-you exchange with its expected answers (peace, well), thanks, sorry and leave-taking; a greeting comes before any question or request | *akkam*, *nagaa*, *dhiifama*, *galatoomi* [M-att] | — | AZ90 [I]; [I] |
| `nagaa-blessing-greetings` | register | Greetings built on nagaa (peace): good morning as did you spend the night in peace, good afternoon as did you spend the day in peace, and goodbye as stay or go in peace, each with its reply | *nagaan* [M-att]; *Nagaan bulte?*, *Nagaan oolte?* [I] (verify) | `greetings-politeness` | AZ90 [I]; [I] |
| `polite-isin` | register | isin (you plural) and the plural verb endings address elders, strangers and officials politely; galatoomaa is the polite or plural thanks | *isin*, *galatoomaa* [M-att] | `personal-pronouns-om` | AZ90 [I]; [I] |
| `kin-and-address-terms-om` | register | Obbo and Aadde before names (Mr, Mrs), kin terms for elders and peers, and first names alone among friends; Kiri asks how the learner wants to be addressed | *obbo*, *aadde* [M-att] | `family-vocab`, `greetings-politeness` | [I] |
| `west-central-standard-awareness` | register | Okiri teaches West Central Oromo as heard on Oromia broadcasting, BBC and VOA Afaan Oromoo; Eastern (Harar), Southern (Borana, Guji, Arsi) and Kenyan Borana speech are accepted in grading and labelled in content | *Wallaggaa*, *Harargee*, *Arsii*, *Gujii*, *Borana* [M-att] | — | Oromo language [V, secondary]; [I] |

**Placement.**
- **Present, past and *ni* at A1** *(judgement)*: the endings are regular suffixes on one root,
  *ni* is in almost every affirmative present clause of real speech (701 tokens in the web
  sample [M]), and `cando.a1.online` asks for what the learner did.
- **The subject case is A1**: *maqaan koo* (my name) and *namni* (the person, as subject) are in
  the first sentences anyone says or hears, and the case changes the word's ending.
- **`locative-ablative-tti-rraa` is A1**: *keessatti*, *irratti* and *irraa* are among the ten
  most frequent words in every sample [M].
- **Pronunciation is heavy at A1** (seven concepts): length, double consonants, ejectives, *dh*
  and the glottal stop all change words *(judgement)*. Pronunciation does not count for level-up
  (D8).
- **Two Oromo-specific register concepts** (`nagaa-blessing-greetings`, `polite-isin`): they are
  in nearly every real exchange in the feed [I].

### A2: Waystage

**Can do:** `cando.a2.*` in `can-do.md` §1. **Setting:** mobile money, buses and minibuses, the
clinic and pharmacy, holidays (Irreecha, Christmas and Easter by the Ethiopian calendar, Eid),
dates in the Ethiopian calendar.

**Concepts (44)**
- Grammar (21): `definite-icha-ittii`, `plural-suffixes-om`, `dative-f`, `instrumental-n`, `object-pronouns-om`, `verb-tauu-become`, `present-progressive-jira`, `copula-past-ture`, `past-progressive-ture`, `future-uuf-jira`, `perfect-eera`, `jussive-haa`, `infinitive-uu`, `modals-om`, `passive-am`, `middle-verbs-adh`, `conjunctions-om`, `clitic-s-and-illee`, `comparatives-caalaa`, `relative-kan-intro`, `time-clauses-om`
- Vocabulary (11): `shopping-money-vocab`, `travel-transport-vocab`, `health-vocab`, `daily-routine-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab`, `nature-and-animals-vocab`, `clothing-vocab`, `loanword-layers-om`, `ethiopian-time-and-calendar-om`
- Pronunciation (3): `pitch-accent-om`, `suffix-sound-changes-om`, `final-vowel-reduction-om`
- Phrasing (5): `everyday-connectors`, `invitations-and-arrangements`, `online-transactions`, `relaying-the-main-point`, `group-task-language`
- Register (4): `polite-requests`, `informal-messages`, `occasion-and-blessing-formulas-om`, `amharic-and-english-mixing-om`

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `definite-icha-ittii` | grammar | -icha (masculine) and -ittii (feminine) mark a specific, already known person or thing; they are optional, so a bare noun can also be definite | *namicha* [M-att]; *guddittii* [M-att] | `noun-gender-om` | Oromo language [V, secondary]; GM01 [I] |
| `plural-suffixes-om` | grammar | -wwan, -een, -lee and other plurals beside -oota, with the plural learnt per noun; plural subjects take plural verbs | *hojiiwwan*, *manneen*, *ijoollee* [M-att] | `plural-oota-intro` | Oromo language [V, secondary]; GM01 [I] |
| `dative-f` | grammar | -f, -iif, -dhaaf or -tiif for the receiver, the beneficiary and purpose (give to, buy for); kanaaf (for this, so) | *nagaaf*, *kanaaf* [M-att] | `locative-ablative-tti-rraa` | GM01 [I] |
| `instrumental-n` | grammar | -n, -iin, -tiin or -dhaan for the means, manner and language (by bus, with a pen, in Oromo); some forms look like the subject form, so context decides | *akkamiin*, *nagaadhaan* [M-att] | `locative-ablative-tti-rraa` | GM01 [I] |
| `object-pronouns-om` | grammar | ana (or na), si, isa, ishee, nu, isin, isaan as objects before the verb and after postpositions | *ana*, *si*, *isa*, *nu* [M-att] | `personal-pronouns-om` | AZ90 [I] |
| `verb-tauu-become` | grammar | ta'uu (to be, become) and its forms ta'a, ta'e, ta'u for being in the past, future and subordinate clauses; among the most frequent verbs in all text | *ta'uu*, *ta'e*, *ta'u* [M-att] | `copula-dha-miti` | counts [M]; GM01 [I] |
| `present-progressive-jira` | grammar | The form in -aa plus jira for actions in progress (is going), very frequent in speech; the -aa form looks like the plural imperative, and context separates them | *deemaa* [M-att]; *deemaa jira* [I] | `present-tense-om`, `existential-jira` | AZ90 [I]; GM01 [I] |
| `copula-past-ture` | grammar | ture and turan for was and were, and as an auxiliary (A2 past progressive); its negative | *ture*, *turan* [M-att] | `copula-dha-miti` | AZ90 [I] |
| `past-progressive-ture` | grammar | The -aa form plus ture for background actions and past habits (was doing, used to do), the usual frame for childhood and how things were | — | `present-progressive-jira`, `copula-past-ture` | AZ90 [I]; GM01 [I] |
| `future-uuf-jira` | grammar | The infinitive with -f plus jira for plans and what is about to happen; ni with the present for general futures | *deemuuf* [M-att] | `present-tense-om`, `existential-jira` | GM01 [I] |
| `perfect-eera` | grammar | The perfect in -eera and its person forms for results that matter now; the most frequent verb form in news headlines (has said, has announced) | *ibseera*, *jedheera*, *ta'eera* [M-att] | `past-tense-om` | counts [M]; GM01 [I] |
| `jussive-haa` | grammar | haa with the dependent verb for let him, let us and wishes; haa ta'u (let it be, OK) is an everyday reply | *haa* [M-att]; *haata'u* [M-att] | `present-tense-om` | AZ90 [I] |
| `infinitive-uu` | grammar | The verb noun in -uu (deemuu, dhufuu) after want, can and must, as a subject with -n (dhufuun) and before case suffixes | *dhufuu*, *dhufuun* [M-att] | `want-and-like-om` | GM01 [I] |
| `modals-om` | grammar | danda'a (can) and qaba (must) after the infinitive, and barbaachisa (it is necessary) | *danda'a* [M-att] | `infinitive-uu`, `have-qaba` | AZ90 [I] |
| `passive-am` | grammar | -am- makes passives: jedhama (is called), beekama (is known); the way to give your name and the way news reports actions without an agent | *jedhama*, *beekama*, *jedhame* [M-att] | `present-tense-om` | GM01 [I] |
| `middle-verbs-adh` | grammar | Middle verbs for doing something for or to yourself (buy for yourself, learn, speak); they have their own endings (I form in -adha) and many are lemmas of their own | *bitachuu*, *barachuu*, *dubbadhe* [M-att] | `present-tense-om` | GM01 [I] |
| `conjunctions-om` | grammar | fi (and), garuu (but), yookiin, yookaan or ykn (or), moo (or in questions), kanaaf and kanaafuu (so); all spellings of or are accepted | *fi*, *garuu*, *yookiin*, *yookaan*, *ykn*, *moo*, *kanaafuu* [M-att] | `sov-and-postpositions` | counts [M] |
| `clitic-s-and-illee` | grammar | -s on a word for also and too (me too), and illee or iyyuu for even; -s also links clauses in writing | *anis*, *illee*, *iyyuu* [M-att] | `conjunctions-om` | GM01 [I] |
| `comparatives-caalaa` | grammar | The thing compared with takes the from case before the adjective, or caalaa (more than); hunda caalaa for the most | *caalaa*, *hunda* [M-att] | `adjectives-om`, `locative-ablative-tti-rraa` | GM01 [I] |
| `relative-kan-intro` | grammar | kan with a verb for the one who, what, the thing that; met first in chunks (what I want, the one who came); full relative clauses at B1 | *kan* [M-att] | `past-tense-om` | GM01 [I] |
| `time-clauses-om` | grammar | yeroo (when), erga (since, after), booda (after) and dura (before) with a clause; the verb takes its dependent form (B1) | *yeroo*, *erga*, *booda*, *dura* [M-att] | `past-tense-om` | GM01 [I] |
| `shopping-money-vocab` | vocabulary | Shops, quantities, change, birr and mobile money, prices and paying | *gabaa*, *qarshii*, *birrii* [M-att] | `numbers-time` | CEFR |
| `travel-transport-vocab` | vocabulary | Buses, minibuses, bajaaj, cars, tickets and fares | *konkolaataa*, *taaksii* [M-att] | `directions-vocab` | CEFR |
| `health-vocab` | vocabulary | Illness, pain, medicine, the clinic and the pharmacy | *fayyaa*, *dhukkuba*, *qoricha* [M-att] | `body-vocab` | CEFR |
| `daily-routine-vocab` | vocabulary | Daily activities from waking to sleeping | — | `common-verbs` | CEFR |
| `leisure-sports-vocab` | vocabulary | Football, running, music, visits and the weekend | *kubbaa* [M-att] | — | CEFR |
| `describing-people` | vocabulary | Appearance and character | — | `common-adjectives` | CEFR |
| `feelings-vocab` | vocabulary | Emotions and states | *gammachuu*, *gaddaa*, *jaalala* [M-att] | `common-adjectives` | CEFR |
| `nature-and-animals-vocab` | vocabulary | Animals, plants, rivers and landscape, with cattle at the centre of rural life | *loon*, *horii*, *bishaan* [M-att] | — | CEFR; [I] |
| `clothing-vocab` | vocabulary | Everyday clothes and the traditional dress worn at festivals | — | — | CEFR |
| `loanword-layers-om` | vocabulary | Loans from Amharic, Arabic and English and how they are spelt in Qubee (doubled vowels, final -ii or -aa); coined Oromo words that compete with loans come at B2 | *baankii*, *interneetii*, *taaksii* [M-att] | `noun-gender-om` | counts [M]; [I] |
| `ethiopian-time-and-calendar-om` | vocabulary | The Ethiopian calendar (dates in news run about seven to eight years behind the Gregorian year) and the clock counted from dawn; Okiri shows both systems and never mixes them silently | *sa'aatii* [M-att]; 'Fulbaana 11, 2019' in an OBN title [V-att: YouTube] | `numbers-time`, `days-months-seasons` | YouTube titles [V-att]; [I] |
| `pitch-accent-om` | pronunciation | Pitch is part of the word and can separate words and grammatical forms; not written, recognised first, modelled in audio, not scored at launch | — | `vowel-length-om` | Oromo language [V, secondary] |
| `suffix-sound-changes-om` | pronunciation | Consonants meet and change when suffixes are added (the doubled n of manni, assimilation in verb endings); learners hear the change before they read it (verify each rule against the analyser) | *manni* [M-att] | `subject-case-om`, `gemination-om` | GM01 [I] |
| `final-vowel-reduction-om` | pronunciation | Short final vowels are often whispered or hard to hear in fast speech, although they carry case and person; recognition first (verify the description with recorded speech) | — | `vowel-length-om` | [I] (verify) |
| `everyday-connectors` | phrasing | and, but, then, after that, because and so, to join simple sentences | — | `conjunctions-om` | CEFR |
| `invitations-and-arrangements` | phrasing | Inviting, suggesting, accepting and declining, and fixing a time and place | — | `jussive-haa`, `numbers-time` | CEFR |
| `online-transactions` | phrasing | Paying with mobile money, topping up a phone, booking a ticket and confirming | — | `shopping-money-vocab` | CEFR; [I] |
| `relaying-the-main-point` | phrasing | Passing on the main point of a short notice, voice note or announcement | — | `everyday-connectors` | CEFR |
| `group-task-language` | phrasing | Suggesting, asking what others think and dividing a simple task | — | `jussive-haa` | CEFR |
| `polite-requests` | register | Requests with maaloo and mee, with the polite plural, and as questions | *maaloo*, *mee* [M-att] | `imperative-om`, `polite-isin` | AZ90 [I]; [I] |
| `informal-messages` | register | Chat style: ykn for or, h or nothing for the apostrophe, single letters for doubles, English words; recognised and accepted in chat-style answers | *ykn*, *tahuu* [M-att] | `greetings-politeness` | counts [M]; [I] |
| `occasion-and-blessing-formulas-om` | register | Congratulations with baga, holiday wishes (ayyaana) for every faith and for Irreecha, condolences and the replies each expects | *baga*, *ayyaana*, *Irreecha* [M-att] | `nagaa-blessing-greetings` | [I] |
| `amharic-and-english-mixing-om` | register | Urban and diaspora speakers mix Amharic and English words; Okiri accepts the loans natives use, never requires them, and teaches the Oromo word alongside | — | `loanword-layers-om` | [I] |

**Placement.**
- **`perfect-eera` is A2, not B1** *(judgement)*: it is the most frequent verb form in news
  headlines (*ibseera*, *jedheera*, *ta'eera*, *beeksiseera* [M-att]) and in reports of what
  someone has done.
- **`passive-am` is A2**: *jedhama* (is called) is how people give their name, and passives fill
  news.
- **`ethiopian-time-and-calendar-om` is A2** *(judgement)*: news titles use Ethiopian dates
  (an OBN title read today is dated *Fulbaana 11, 2019* [V-att: YouTube]); learners abroad meet it
  in the first news clips. A1 uses the international clock to avoid overload (judgement call 8).
- **`pitch-accent-om` and `final-vowel-reduction-om` are recognition first.** The card plays
  models but does not score them at launch.

### B1: Threshold

**Can do:** `cando.b1.*` in `can-do.md` §1. **Setting:** offices and forms (kebele and woreda
offices), work and study, radio news (BBC and VOA Afaan Oromoo), relaying between an elder and an
English-speaking relative, the coffee ceremony with guests.

**Concepts (37)**
- Grammar (14): `dependent-verb-forms-om`, `relative-clauses-om`, `complement-akka`, `conditional-yoo`, `purpose-uuf`, `reported-speech-jedhe`, `converb-sequential-ee`, `causative-siis`, `reciprocal-reflexive-wal-of`, `derived-nouns-om`, `subject-focus-tu`, `negative-paradigms-full-om`, `quantifiers-om`, `information-structure-om`
- Vocabulary (7): `work-and-study-vocab`, `technology-internet-vocab`, `housing-vocab`, `everyday-admin-vocab`, `false-friends`, `farming-and-livestock-vocab-om`, `large-numbers-and-ordinals-om`
- Pronunciation (2): `connected-speech-om`, `regional-accent-recognition-om`
- Phrasing (11): `spoken-fillers`, `idioms`, `sequencing-a-story`, `expressing-opinion`, `cause-and-consequence`, `complaints-and-problems`, `hopes-plans-ambitions`, `online-comments-and-replies`, `summarising-a-short-text`, `checking-understanding`, `informal-go-between`
- Register (3): `formal-register`, `faith-expressions-om`, `hospitality-and-coffee-etiquette-om`

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `dependent-verb-forms-om` | grammar | In subordinate clauses (after akka, yoo, osoo, yeroo) verbs take dependent forms, which differ from main-clause forms in some persons and in the negative | *deemu*, *dhufu* [M-att] | `time-clauses-om`, `negation-hin` | GM01 [I] |
| `relative-clauses-om` | grammar | A clause after the noun describes it, with or without kan; kanneen for plurals; the clause carries case when the whole phrase does | *kanneen* [M-att] | `relative-kan-intro`, `dependent-verb-forms-om` | GM01 [I] |
| `complement-akka` | grammar | akka introduces what is said, known or wanted (that, so that, as, like); one of the three most frequent words in text | *akka* [M-att] | `dependent-verb-forms-om` | counts [M]; GM01 [I] |
| `conditional-yoo` | grammar | yoo with the dependent verb for real conditions and for whenever; the main clause follows | *yoo* [M-att] | `dependent-verb-forms-om` | GM01 [I] |
| `purpose-uuf` | grammar | Purpose with the infinitive plus -f (to go, in order to buy) and with akka plus a clause | *bituuf*, *dhufuuf* [M-att] | `infinitive-uu`, `dative-f` | GM01 [I] |
| `reported-speech-jedhe` | grammar | jedhe (said) after the quote or with akka; jedhee and jedhu as quotation frames; news uses akka ... jedhan and ibsan | *jedhe*, *jedhee*, *jedhu*, *jedhan* [M-att] | `complement-akka` | counts [M] |
| `converb-sequential-ee` | grammar | The form in -ee (-tee for she and you) links actions done one after another by the same subject (came and said); very frequent in stories | *dhufee*, *jedhee* [M-att] | `past-tense-om` | GM01 [I] |
| `causative-siis` | grammar | -siis- and -s- make causatives (learn to teach, see to show); many are dictionary words in their own right | *barsiisuu*, *agarsiisa* [M-att] | `present-tense-om` | GM01 [I] |
| `reciprocal-reflexive-wal-of` | grammar | wal (each other, together) and of (oneself) before the verb, and their compounds (walitti, waliin) | *wal*, *of*, *walitti* [M-att] | `object-pronouns-om` | GM01 [I] |
| `derived-nouns-om` | grammar | Agent nouns (-aa, feminine -tuu), abstract nouns (-ummaa, -ina) and action nouns; how most news and school words are built | *barsiisaa*, *sirbituu*, *bilisummaa*, *eenyummaa* [M-att] | `infinitive-uu` | GM01 [I] |
| `subject-focus-tu` | grammar | -tu on the subject marks it as the new or contrasted information (it was HE who came; what is it?), with its own verb agreement | *maaltu*, *isatu* [M-att] | `subject-case-om`, `verb-focus-ni` | GM01 [I] |
| `negative-paradigms-full-om` | grammar | The negative of the progressive, perfect, past copula, jussive and dependent clauses, and when miti negates a whole phrase | — | `negation-hin`, `copula-past-ture`, `dependent-verb-forms-om` | GM01 [I] |
| `quantifiers-om` | grammar | hunda (all), tokko tokko (some), hedduu and baay'ee (many, very), muraasa (few, some), with their subject forms | *hunda*, *hedduu*, *baay'ee*, *muraasa* [M-att] | `adjectives-om` | counts [M] |
| `information-structure-om` | grammar | Choosing between ni, -tu, a cleft with dha and fronting a topic so the new information lands where listeners expect it | — | `subject-focus-tu`, `verb-focus-ni` | GM01 [I]; [I] |
| `work-and-study-vocab` | vocabulary | Work, school, university and exams | *hojii*, *barattoota* [M-att] | `jobs-vocab` | CEFR |
| `technology-internet-vocab` | vocabulary | Phones, the internet, websites and apps, with coined Oromo words beside loans | *bilbila*, *marsariitii*, *interneetii* [M-att] | `loanword-layers-om` | CEFR |
| `housing-vocab` | vocabulary | Renting, buying, neighbours and repairs | — | `home-vocab` | CEFR |
| `everyday-admin-vocab` | vocabulary | Offices, IDs, forms, banks and the kebele and woreda offices | *waajjira*, *eenyummaa*, *aanaa*, *godina* [M-att] | `places-town-vocab` | CEFR; [I] |
| `false-friends` | vocabulary | Words that look like English or Amharic words but differ in meaning, keyed by native language | — | `everyday-vocab` | CEFR |
| `farming-and-livestock-vocab-om` | vocabulary | Crops, coffee, cattle, land and the farming year, common in rural news and songs | *qonnaan bulaa*, *loon*, *buna* [M-att] | `nature-and-animals-vocab` | [I] |
| `large-numbers-and-ordinals-om` | vocabulary | Thousands, millions, percentages and ordinals in -ffaa (written 17ffaa) | *ffaa* [M-att]; 'kutaa 17ffaa' [V-att: YouTube] | `numbers-time` | counts [M] |
| `connected-speech-om` | pronunciation | Words running together, dropped short vowels and fast common chunks in real speech | — | `final-vowel-reduction-om` | [I] |
| `regional-accent-recognition-om` | pronunciation | Hearing Western (Wallagga), Central (Shewa), Eastern (Harar) and Southern (Borana, Guji, Arsi) speech on radio and TV; recognition only | — | `west-central-standard-awareness` | [I] **Recognition only.** |
| `spoken-fillers` | phrasing | Fillers and hesitation words to keep a turn | — | `everyday-connectors` | CEFR; [I] |
| `idioms` | phrasing | Common idioms, many built on body words (mouth, eye, hand, heart), taken only from attested sources | — | `everyday-vocab` | CEFR |
| `sequencing-a-story` | phrasing | Telling a story or plot in order with first, then, after that, finally | — | `converb-sequential-ee`, `time-clauses-om` | CEFR |
| `expressing-opinion` | phrasing | Saying what you think and why | — | `complement-akka` | CEFR |
| `cause-and-consequence` | phrasing | because, so, that is why (sababa, kanaaf, kanaafuu) | *sababa*, *sababni* [M-att] | `complement-akka` | CEFR |
| `complaints-and-problems` | phrasing | Explaining a problem and complaining politely | — | `polite-requests` | CEFR |
| `hopes-plans-ambitions` | phrasing | Talking about hopes, plans and ambitions | — | `future-uuf-jira`, `conditional-yoo` | CEFR |
| `online-comments-and-replies` | phrasing | Comments, replies and reactions under posts and videos | — | `expressing-opinion`, `informal-messages` | CEFR |
| `summarising-a-short-text` | phrasing | Summarising a short article or video | — | `reported-speech-jedhe` | CEFR |
| `checking-understanding` | phrasing | Checking and confirming by repeating back | — | `yes-no-questions-om` | CEFR |
| `informal-go-between` | phrasing | Relaying between an elder and an English-speaking relative | — | `relaying-the-main-point` | CEFR |
| `formal-register` | register | Formal speech and writing, the polite plural, titles and formal openings | — | `polite-isin` | CEFR |
| `faith-expressions-om` | register | God's names and blessings used by Christians, Muslims and followers of Waaqeffannaa; learners understand them and may use them; never required | *Waaqayyo*, *Rabbii*, *Waaqeffannaa* [M-att] | `occasion-and-blessing-formulas-om` | [I] |
| `hospitality-and-coffee-etiquette-om` | register | Welcoming guests, offering and refusing politely, and the coffee ceremony as a social event with its formulas | *buna* [M-att] | `food-drink-vocab`, `polite-isin` | [I] |

**Placement.**
- **Dependent verb forms open B1** because *akka*, *yoo*, *yeroo* and relative clauses need them,
  and *akka* is among the three most frequent words in every sample [M].
- **`subject-focus-tu` is B1** *(judgement)*: question words fuse with it (*maaltu* [M-att]) and
  it is frequent in conversation, but A1–A2 learners can manage with *ni*.
- **`faith-expressions-om` covers every faith** (Christian, Muslim, Waaqeffannaa) evenly
  *(judgement; brief §6)*.

### B2: Vantage

**Can do:** `cando.b2.*` in `can-do.md` §1. **Setting:** TV news and current affairs, dramas,
interviews, the Gadaa system and Irreecha in culture news, debates.

**Concepts (30)**
- Grammar (8): `counterfactual-osoo`, `concessive-om`, `news-headline-grammar-om`, `nominalisation-uun`, `cleft-kan-dha-om`, `verb-derivation-chains-om`, `plural-converbs-anii`, `discourse-particles-om`
- Vocabulary (7): `news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab`, `word-building`, `gadaa-and-institutions-vocab-om`
- Pronunciation (2): `fast-speech-reduction-om`, `phrase-prosody-om`
- Phrasing (10): `argument-connectors`, `concession-and-opposition`, `facilitating-a-discussion`, `hedging-and-nuance`, `online-collaboration`, `polite-disagreement`, `reformulating`, `relaying-detailed-arguments`, `structuring-an-argument`, `verb-noun-collocations`
- Register (3): `professional-writing-register`, `coinage-and-loan-awareness-om`, `code-switching-awareness-om`

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `counterfactual-osoo` | grammar | osoo for unreal and past-unreal conditions and for while, with the past copula in the main clause | *osoo* [M-att] | `conditional-yoo`, `copula-past-ture` | GM01 [I] |
| `concessive-om` | grammar | Concession with yoo ... illee (even if), haata'u malee (however) and garuu | *haata'u*, *malee* [M-att] | `conditional-yoo`, `clitic-s-and-illee` | counts [M] |
| `news-headline-grammar-om` | grammar | How headlines and reports work: perfect forms, passives, reported speech with ibse and jedhe, long noun phrases | *ibseera*, *jedhameera*, *beeksiseera* [M-att] | `perfect-eera`, `passive-am` | counts [M] |
| `nominalisation-uun` | grammar | Infinitives and action nouns as subjects and objects (coming is important), the backbone of written argument | *dhufuun* [M-att] | `infinitive-uu`, `derived-nouns-om` | GM01 [I] |
| `cleft-kan-dha-om` | grammar | Highlighting with kan ... dha (what I want is ...), frequent in speeches and interviews | — | `relative-clauses-om`, `information-structure-om` | GM01 [I] |
| `verb-derivation-chains-om` | grammar | Causative, middle and passive suffixes combined on one root, and reading them in long news verbs | *dhabamsiisuuf* [M-att] | `causative-siis`, `passive-am`, `middle-verbs-adh` | GM01 [I] |
| `plural-converbs-anii` | grammar | The plural and polite linking forms in -anii and how long sentences chain actions | *dhufanii* [M-att] | `converb-sequential-ee` | GM01 [I] |
| `discourse-particles-om` | grammar | ammoo and immoo (as for, however), mee (please, let's), ree (then, so) and how they shape a turn | *ammoo*, *immoo*, *mee*, *ree* [M-att] | `information-structure-om` | counts [M]; [I] |
| `news-and-media-vocab` | vocabulary | News, broadcasting and social media words | *oduu* [M-att] | `everyday-admin-vocab` | CEFR |
| `society-politics-vocab` | vocabulary | Government, rights, elections and courts; the most frequent content words of web text, kept neutral in Okiri's own content | *mootummaa*, *mirga*, *murtii* [M-att] | `news-and-media-vocab` | CEFR; counts [M] |
| `business-and-economy-vocab` | vocabulary | Trade, prices, inflation, banks and markets | — | `shopping-money-vocab` | CEFR |
| `science-environment-vocab` | vocabulary | Climate, drought, health science and environment | *qilleensa* [M-att] | `nature-and-animals-vocab` | CEFR |
| `arts-culture-vocab` | vocabulary | Music, film, drama, literature and festivals | *sirba* [M-att] | `leisure-sports-vocab` | CEFR |
| `word-building` | vocabulary | Building words from roots with the derivational suffixes | — | `derived-nouns-om` | CEFR |
| `gadaa-and-institutions-vocab-om` | vocabulary | The Gadaa system, Abbaa Gadaa, Siinqee, Caffee and Irreecha as they appear in culture and news | *Gadaa*, *Caffee*, *Irreecha*, *Siinqee* [M-att] | `society-politics-vocab` | Gadaa (UNESCO) [I] |
| `fast-speech-reduction-om` | pronunciation | Reductions in fast radio, interviews and drama dialogue | — | `connected-speech-om` | [I] |
| `phrase-prosody-om` | pronunciation | Pitch and timing across a phrase for focus and contrast | — | `pitch-accent-om` | [I] |
| `argument-connectors` | phrasing | Furthermore, however, on the other hand, therefore (akkasumas, haata'u malee, kanaafuu) | *akkasumas* [M-att] | `cause-and-consequence` | CEFR |
| `concession-and-opposition` | phrasing | Granting a point and opposing it | — | `concessive-om` | CEFR |
| `facilitating-a-discussion` | phrasing | Inviting views and moving a discussion on | — | `checking-understanding` | CEFR |
| `hedging-and-nuance` | phrasing | Softening claims and expressing degrees of certainty | — | `expressing-opinion` | CEFR |
| `online-collaboration` | phrasing | Working with several people online, linking and handling disagreement | — | `online-comments-and-replies` | CEFR |
| `polite-disagreement` | phrasing | Disagreeing politely, especially with elders | — | `hedging-and-nuance` | CEFR |
| `reformulating` | phrasing | Saying it another way when not understood | — | `checking-understanding` | CEFR |
| `relaying-detailed-arguments` | phrasing | Passing on detailed information and arguments | — | `summarising-a-short-text` | CEFR |
| `structuring-an-argument` | phrasing | Introducing, developing and concluding a viewpoint | — | `argument-connectors` | CEFR |
| `verb-noun-collocations` | phrasing | Frequent verb-noun pairs (give an answer, hold a meeting) | *deebii*, *marii* [M-att] | `common-verbs` | CEFR |
| `professional-writing-register` | register | Letters, reports and formal emails | — | `formal-register` | CEFR |
| `coinage-and-loan-awareness-om` | register | Oromo coinages for modern concepts beside Amharic and English loans, and which is expected in news, school and street speech | *marsariitii* / *websaayitii* [I] | `loanword-layers-om` | [I] |
| `code-switching-awareness-om` | register | Where mixing with Amharic or English fits and where it does not (news, elders, formal events) | — | `amharic-and-english-mixing-om` | [I] |

**Placement.** B2 adds news grammar, clefts, stacked verb suffixes and the discourse particles,
and the vocabulary of politics, kept neutral in Okiri's own content. `gadaa-and-institutions-vocab-om`
is B2 because Gadaa, Caffee and Irreecha appear constantly in culture and news (*Gadaa* 79,
*Caffee* 30, *Irreecha* 11 in the samples [M]).

### C1: Effective operational proficiency (Okiri's "fluent")

**Can do:** `cando.c1.*` in `can-do.md` §1. **Setting:** fast comedy and drama, song lyrics,
oral poetry, debates, opinion writing.

**Concepts (23)**
- Grammar (3): `complex-sentence-chaining-om`, `rhetorical-emphasis-om`, `oral-poetry-structure-om`
- Vocabulary (4): `academic-lexicon`, `proverbs-and-references`, `synonym-precision`, `oral-genres-vocab-om`
- Pronunciation (1): `expressive-intonation`
- Phrasing (9): `debate-and-persuasion`, `explaining-cultural-references`, `idiomatic-fluency`, `irony-and-understatement`, `steering-a-discussion`, `storytelling-and-anecdote`, `synthesis-of-sources`, `wordplay-and-humour`, `written-cohesion`
- Register (6): `register-switching`, `online-tone-and-register`, `strong-language-awareness`, `literary-and-journalistic-register`, `youth-and-urban-slang-om`, `political-discourse-recognition-om`

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `complex-sentence-chaining-om` | grammar | Building and parsing long sentences of linked clauses, relatives and nominalisations in speeches and reports | — | `plural-converbs-anii`, `nominalisation-uun` | GM01 [I] |
| `rhetorical-emphasis-om` | grammar | Emphatic word order, repetition and rhetorical questions in speeches, sermons and interviews | — | `cleft-kan-dha-om`, `discourse-particles-om` | [I] |
| `oral-poetry-structure-om` | grammar | How geerarsa, weedduu and other oral verse use parallelism, repetition and poetic word order; recognition and analysis only **Recognition only.** | — | `arts-culture-vocab` | [I] |
| `academic-lexicon` | vocabulary | Academic and specialised vocabulary | — | `word-building` | CEFR |
| `proverbs-and-references` | vocabulary | Proverbs (mammaaksa) and cultural references, attested only | *mammaaksi* [M-att] | `idioms` | CEFR |
| `synonym-precision` | vocabulary | Choosing between near-synonyms | — | `word-building` | CEFR |
| `oral-genres-vocab-om` | vocabulary | Names and features of oral genres: songs, praise and war poetry, riddles (hibboo), proverbs, blessings | *weedduu*, *sirba* [M-att]; *hibboo* [V-att: YouTube] | `arts-culture-vocab` | [I] |
| `expressive-intonation` | pronunciation | Using pitch and tempo to express attitude and emotion | — | `phrase-prosody-om` | CEFR |
| `debate-and-persuasion` | phrasing | Arguing persuasively in debate | — | `structuring-an-argument` | CEFR |
| `explaining-cultural-references` | phrasing | Explaining Oromo cultural references to outsiders | — | `proverbs-and-references` | CEFR |
| `idiomatic-fluency` | phrasing | Using idioms naturally | — | `idioms` | CEFR |
| `irony-and-understatement` | phrasing | Recognising and using irony and understatement | — | `hedging-and-nuance` | CEFR |
| `steering-a-discussion` | phrasing | Guiding a group with open questions and summaries | — | `facilitating-a-discussion` | CEFR |
| `storytelling-and-anecdote` | phrasing | Telling stories and anecdotes well | — | `sequencing-a-story` | CEFR |
| `synthesis-of-sources` | phrasing | Combining several sources into one account | — | `relaying-detailed-arguments` | CEFR |
| `wordplay-and-humour` | phrasing | Puns and humour in comedy and drama | — | `idiomatic-fluency` | CEFR |
| `written-cohesion` | phrasing | Cohesive, well-structured long texts | — | `argument-connectors` | CEFR |
| `register-switching` | register | Moving between registers to suit the listener | — | `formal-register`, `code-switching-awareness-om` | CEFR |
| `online-tone-and-register` | register | Adapting tone online | — | `online-collaboration` | CEFR |
| `strong-language-awareness` | register | Recognising insults and taboo words, and when they offend; recognition only **Recognition only.** | — | `register-switching` | CEFR |
| `literary-and-journalistic-register` | register | The style of literature and journalism | — | `news-headline-grammar-om` | CEFR |
| `youth-and-urban-slang-om` | register | Youth and city slang in Finfinnee, Adama and the diaspora, heard in comedy and music; recognition only, attested forms only **Recognition only.** | — | `code-switching-awareness-om` | [I] |
| `political-discourse-recognition-om` | register | The vocabulary and framing of political and protest speech (struggle, freedom, youth movements), common in web text and songs; understood, never modelled in Okiri's own voice; recognition only **Recognition only.** | *qabsoo*, *bilisummaa*, *qeerroo* [M-att] | `society-politics-vocab` | counts [M]; [I] |

**Placement.** `political-discourse-recognition-om` is new to this map: the content words of
Oromo web text are dominated by political vocabulary (*qabsoo* 'struggle' 271, *bilisummaa*
'freedom' 259, *qeerroo* 'youth movement' 135 tokens in 169,044 [M]), so an advanced learner must
understand it; Okiri never models it in its own voice (brief §6).

### C2: Mastery

**Can do:** `cando.c2.*` in `can-do.md` §1. **Setting:** regional radio, Kenyan Borana speech,
Gadaa ceremonies and blessings, parliament (*Caffee*), mediating between regions, faiths and the
diaspora.

**Concepts (17)**
- Grammar (3): `regional-grammar-recognition-om`, `ritual-and-archaic-language-recognition`, `fine-focus-and-aspect-choice-om`
- Vocabulary (2): `connotation-and-nuance`, `rare-and-literary-lexicon`
- Pronunciation (2): `prosody-for-precision`, `regional-accents`
- Phrasing (7): `allusion-and-wordplay`, `building-consensus`, `explaining-how-a-text-works`, `fine-modification`, `genre-conventions`, `managing-online-friction`, `self-repair-and-restructuring`
- Register (3): `social-meaning-of-variation`, `institutional-and-diplomatic-register`, `cross-cultural-mediation`

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `regional-grammar-recognition-om` | grammar | Recognising Eastern (Harar), Southern (Borana, Guji, Arsi) and Kenyan Borana grammar, words and spellings; never graded as errors; recognition only **Recognition only.** | — | `regional-accent-recognition-om`, `complex-sentence-chaining-om` | Oromo language [V, secondary]; [I] |
| `ritual-and-archaic-language-recognition` | grammar | Blessing and ritual formulas of Gadaa and Irreecha, older Bible language and archaic forms in songs; recognition only **Recognition only.** | — | `oral-poetry-structure-om`, `gadaa-and-institutions-vocab-om` | [I] |
| `fine-focus-and-aspect-choice-om` | grammar | Choosing focus marking, tense, aspect and mood for exact stance and emphasis under pressure | — | `information-structure-om`, `counterfactual-osoo` | [I] |
| `connotation-and-nuance` | vocabulary | Connotation and social meaning of near-synonyms, loans and coinages | — | `synonym-precision` | CEFR |
| `rare-and-literary-lexicon` | vocabulary | Literary, archaic, pastoral and poetic vocabulary | — | `academic-lexicon` | CEFR |
| `prosody-for-precision` | pronunciation | Using pitch, length and timing so finer points of meaning are clear | — | `expressive-intonation` | CEFR |
| `regional-accents` | pronunciation | Following all major regional accents, including Kenyan Borana and Wello speech; recognition only **Recognition only.** | — | `regional-accent-recognition-om` | CEFR; [I] |
| `allusion-and-wordplay` | phrasing | Allusions to proverbs, songs and poems, and wordplay | — | `wordplay-and-humour`, `proverbs-and-references` | CEFR |
| `building-consensus` | phrasing | Guiding discussion towards agreement, as in the elders' consensus tradition | — | `steering-a-discussion` | CEFR; [I] |
| `explaining-how-a-text-works` | phrasing | Explaining a text's slant, register, understatement and irony | — | `synthesis-of-sources` | CEFR |
| `fine-modification` | phrasing | Precise degree and qualification | — | `synonym-precision` | CEFR |
| `genre-conventions` | phrasing | Conventions of reviews, reports, speeches and oral genres | — | `literary-and-journalistic-register` | CEFR; [I] |
| `managing-online-friction` | phrasing | Anticipating and calming misunderstandings and emotional reactions online, including political pile-ons | — | `online-tone-and-register` | CEFR |
| `self-repair-and-restructuring` | phrasing | Restructuring around a difficulty so smoothly others hardly notice | — | `idiomatic-fluency` | CEFR |
| `social-meaning-of-variation` | register | What regional speech, Amharic or English mixing and youth slang say about a speaker, in Ethiopia, Kenya and the diaspora | — | `register-switching` | [I] |
| `institutional-and-diplomatic-register` | register | Parliamentary (Caffee), legal and diplomatic Oromo | — | `professional-writing-register` | CEFR; [I] |
| `cross-cultural-mediation` | register | Mediating between regions, faiths, generations and the diaspora, and between Oromo and other Ethiopian communities | — | `explaining-cultural-references` | CEFR |

**Placement.** C2 adds three grammar concepts (regional grammar, ritual and older language, fine
focus and aspect choice) to the shared C2 ids. Regional and ritual forms are recognition only
*(judgement)*.

---

## Vocabulary targets per level

**No measured CEFR-level Oromo vocabulary figures exist, as far as I know** [I]. The map uses the
planning numbers of the Somali and Tagalog maps: about **1,000, 2,000, 3,000, 5,000, 7,000+ and
10,000+ receptive lemmas**, cumulative, A1 to C2, to be revised once the spoken list exists
(`docs/languages/om.md` §2).

**What the counts already show** [M]:
- **The most frequent words are function words and case forms**: *fi*, *akka*, *kan*, *hin*,
  *kana*, *irratti*, *itti*, *jiru*, *irraa*, *keessatti*, *isaa*, *waan*, *yeroo* lead the web
  sample, and *kan*, *fi*, *akka*, *yeroo*, *hin*, *keessatti*, *irratti* lead FLEURS. Both
  samples agree on the top of the list, which supports A1's grammar choices.
- **Web text is political.** In the FineWeb-2 sample, *qabsoo*, *bilisummaa*, *qeerroo*,
  *wayyaanee* and *abo* are all in the top 150 words; top domains include
  voaafaanoromoo.com (101 of 483 documents), bbc.com, kichuu.com, bilisummaa.com and qeerroo.org
  [M]. **Web counts must never rank Okiri's list**; the spoken list from feed transcripts and
  radio comes first (brief §2).
- **Spelling variants split counts** (§ Dialect and orthography), so the normaliser runs before
  counting.

**What counts as a lemma in Oromo** (a proposal for the lemmatiser) *(judgement)*:
- **Nouns:** the base form is the lemma; subject (-ni, -n), genitive, case (-tti, -rraa, -f, -n),
  definite (-icha, -ittii) and plural forms are inflection. Irregular plurals are listed.
- **Verbs:** the infinitive in -uu is the lemma (*deemuu*). Person, tense, perfect, dependent and
  converb endings never count. Derived verbs whose meaning is not predictable (*barsiisuu* 'teach'
  from *baruu* 'learn'; many middle verbs) count as their own lemmas, as dictionaries list them.
- **Function words and clitics** (*ni*, *hin*, *fi*, *akka*, *kan*, *-s*, *illee*, the
  postpositions and their case fusions) are one lemma each, pinned so a noisy corpus cannot drop
  them.
- **Loans** count as lemmas and are tagged by origin (Amharic, Arabic, English). Amharic and
  English spans in mixed speech are counted separately.
- **Spelling variants** (apostrophe glyphs, h for the glottal stop, single for double letters,
  *ykn*) are folded by the normaliser before counting.

Oromo stacks case and focus suffixes on nouns and person, tense and derivation suffixes on verbs,
so **word-form frequency lists under-rank nouns and verbs**. Counts must be made on lemmas after
suffix stripping, then checked by hand for the top 2,000.

---

## Pronunciation inventory notes (for the pronunciation card)

- **Vowels:** five, each short or long; length is written double and contrastive
  [V, secondary]. Length also carries grammar (genitive lengthening, subject forms) [I]. The
  first thing the card checks.
- **Double consonants:** contrastive and written double [V, secondary]; doubled digraphs are
  often written single, so the scoring lexicon must mark them [V, secondary].
- **Ejectives:** ph, x, c and q [V, secondary]. The most important consonant feedback for
  English, Spanish, Chinese, Portuguese and French speakers, who have none; Hindi speakers
  neither. Learners say t for x, k for q and ch for c.
- **dh:** implosive, "not strongly implosive" in most dialects [V, secondary]; never English th.
- **The glottal stop** (written '): inside words [V, secondary]; often written h or dropped
  (§ Dialect and orthography).
- **ny** is a palatal nasal; **ch** and **sh** as in English [I].
- **Pitch accent:** high pitch on the penultimate or final syllable of a root [V, secondary].
  Not written; the card plays it and does not score it at launch.
- **Weak final vowels** in fast speech (`final-vowel-reduction-om`): to be confirmed on recorded
  speech before the card relies on it [I] (verify).

The pronunciation card can align with Omnilingual ASR `orm_Latn` (Apache-2.0) or a fine-tuned
open Oromo model (brief §4 and §7). Reference audio should be West Central, with an Eastern or
Southern alternative for each recognition concept.

---

## Contrast notes per native language

Notes on concepts, not new concepts, keyed by id.

### English (en), including Oromo-American and other heritage learners

- `ejectives-om`, `implosive-dh`, `glottal-stop-hudhaa`: none are English sounds; the most
  frequent heritage gap too [I]. Prioritise in feedback.
- `vowel-length-om`, `gemination-om`: English does not use length to separate words; final
  vowels, which carry case and person, are the first to blur.
- `sov-and-postpositions`, `postpositions-om`: the verb comes last and in, on and from follow
  the noun.
- `subject-case-om`: English marks the subject by position only; the noun's ending changes in
  Oromo.
- `verb-focus-ni`, `subject-focus-tu`: English marks focus with stress; Oromo uses a word or a
  suffix.
- `alphabet-and-spelling-aloud`: x, q and c are not the English sounds; warn early.
- `amharic-and-english-mixing-om`: reassure heritage learners that the mixed Oromo they hear at
  home is real Oromo, and teach the Oromo word alongside.

### Spanish (es)

- `vowel-length-om`: the same five vowel qualities, an advantage; length is new.
- `noun-gender-om`: grammatical gender is familiar, but it rarely shows on the Oromo noun.
- `present-tense-om`: pro-drop with rich person endings transfers well.
- `ejectives-om`: new; Spanish unaspirated p, t, k are a helpful starting point.
- `gemination-om`: Spanish rr helps; other double consonants are new.

### Chinese, Simplified (zh-Hans)

- `pitch-accent-om`: pitch matters, which Mandarin speakers grasp quickly; warn that Oromo pitch
  is one accent per word, not a tone per syllable.
- `present-tense-om`, `subject-case-om`, `locative-ablative-tti-rraa`: Mandarin has almost no
  inflection; teach the suffixes one slot at a time.
- `sov-and-postpositions`: Mandarin locative phrases (zài … shàng) give a useful parallel for
  postpositions.
- `alphabet-and-spelling-aloud`: pinyin letter values mislead (x, q, c are different sounds).

### Hindi (hi)

- `sov-and-postpositions`, `postpositions-om`: both languages are verb-final with postpositions
  [I], a real advantage.
- `implosive-dh`: Hindi retroflex ड is close; the implosive quality is new.
- `alphabet-and-spelling-aloud`: Roman-script Hindi habits (dh and ph for aspirated stops)
  mislead; Oromo ph is ejective and dh implosive.
- `gemination-om`: Hindi double consonants help.
- `polite-isin`: the plural for respect is familiar (आप).

### Portuguese, Brazil (pt-BR)

- `vowel-length-om`: Brazilian vowel reduction and nasal vowels must be suppressed; final vowels
  carry grammar in Oromo.
- `ejectives-om`, `implosive-dh`: new sounds.
- `noun-gender-om`: gender helps the idea of agreement but not the assignments.

### French (fr)

- `vowel-length-om`: French has no contrastive length.
- `ejectives-om`: new; French unaspirated stops help.
- `subject-focus-tu`, `cleft-kan-dha-om`: *c'est … qui* gives a useful parallel.
- `polite-isin`: vous for respect is familiar.

---

## Proving content and grading notes specific to this map

1. **Recognition-only concepts.** Proved by listening and multiple choice, never by typed or
   spoken production:
   - `regional-accent-recognition-om`
   - `oral-poetry-structure-om`
   - `strong-language-awareness`
   - `youth-and-urban-slang-om`
   - `political-discourse-recognition-om`
   - `regional-grammar-recognition-om`
   - `ritual-and-archaic-language-recognition`
   - `regional-accents`

   Three of them are grammar (`oral-poetry-structure-om`, `regional-grammar-recognition-om`,
   `ritual-and-archaic-language-recognition`), and the mastery rule wants one productive use for
   grammar. They need the same recognition-only exemption that `ln.md` §12 asks the FE-21 owner
   for. `pitch-accent-om` and `final-vowel-reduction-om` are recognised first and not scored at
   launch.
2. **Spelling tolerance.**
   - **Apostrophe glyphs** (' ’ ‘ ` ʼ) fold to one; **h or nothing** for the glottal stop accepted
     at every level.
   - **Single for double letters:** accepted in chat-style answers at every level; flagged (not
     failed) in formal items from B1.
   - **Variant spellings** in the normaliser's table (*yookiin*, *yookaan*, *ykn*; *dha* joined or
     apart) are all accepted.
   - **Ejective against plain** (x/t, q/k, c/ch, ph/p): an error, because it changes words.
3. **Case and focus grading.** Items on the subject case, *ni*, *-tu* and the case suffixes need
   matchers at the suffix level: a wrong case is a different error from a wrong verb ending, and
   a missing *ni* in a main clause is flagged, not failed, until reviewers confirm where natives
   drop it (judgement call 5).
4. **Code-switching grading.**
   - **Accept:** answers whose Oromo frame is right and whose loans are ones natives use; any
     pure-Oromo answer.
   - **Flag, don't fail:** heavy Amharic or English where the item asks for formal register
     (B1 and up).
   - **Never require:** a loan.
5. **Regional forms.** Eastern, Southern and Kenyan Borana forms are accepted and labelled, never
   marked wrong.
6. **Attestation for idiom, proverb and slang.** Following `ln.md` §12, idiom, proverb, poetry
   and slang items use only expressions attested in Okiri's captions or a cited source, never
   invented ones.

---

## Judgement calls to verify

1. **Every level placement tagged [I] or *(judgement)*,** starting with: present, past and *ni*
   at A1; the subject case at A1; the perfect and the passive at A2; `subject-focus-tu` at B1.
   Check them against Griefenow-Mewis and Tamene Bitima's coursebook order.
2. **Every example form without [M-att], [V-att] or [V] (all [I])** needs checking before content
   is written on it. In particular the zero-count forms: *obboleettii* (sister), *hin deemu* and
   *hin deemne* as phrases, *hin deemin*, *nama lama*, *maqaan koo*, *deemaa jira*, the greetings
   *Nagaan bulte?* and *Nagaan oolte?*, and *websaayitii*.
3. **The present negative endings** (`negation-hin`): whether you and she keep -tu/-tu or level
   to -u in the standard and in speech; the grader may need to accept both.
4. **Numbers with nouns** (`numbers-with-nouns-om`): whether the counted noun stays singular in
   speech, and the order.
5. **Where natives leave out *ni*** in affirmative main clauses (`verb-focus-ni`), and how often
   *ree* is used (`yes-no-questions-om`).
6. **`question-intonation` kept at A1:** confirm that intonation alone marks yes-no questions in
   casual speech, and the contour.
7. **`final-vowel-reduction-om`:** confirm the description on recorded speech, or drop the concept.
8. **Ethiopian time and calendar at A2** (international clock at A1): confirm learners abroad are
   not confused, and how dates are shown in content.
9. **Heritage placement:** place by what learners produce; receptive level may be two bands above
   productive.
10. **The spelling policy:** plain apostrophe in Okiri's text, h accepted; whether to prefer
    *Itoophiyaa* or *Itiyoophiyaa* (both broadcasters differ) and *uummata* or *ummata*.
11. **The recognition-only list**, especially `political-discourse-recognition-om` (should
    learners be able to discuss politics productively at C1?) and `oral-poetry-structure-om`.
12. **Vocabulary targets:** no Oromo per-level measurement exists that I know of; the planning
    numbers follow the Somali map.
13. **Who checks all of the above.** The owner has ruled out a native or volunteer reviewer
    panel. Items 2–7 and 10 cannot be signed off from text sources alone: attestation shows a
    spelling exists, not that the gloss or the analysis is right. The brief proposes a one-off
    paid professional linguist as an owner decision (`docs/languages/om.md` §7.3).

---

## Sources

**Checked today (8 December 2026):**
- **Griefenow-Mewis, C. (2001).** *A Grammatical Sketch of Written Oromo.* Grammatical Analyses
  of African Languages 16. Köln: Rüdiger Köppe. Publisher page:
  https://www.koeppe.de/titel_a-grammatical-sketch-of-written-oromo. The text was not re-read.
- **Griefenow-Mewis, C. & Tamene Bitima (1994).** *Lehrbuch des Oromo.* Köln: Rüdiger Köppe
  (https://www.koeppe.de/titel_lehrbuch-des-oromo). Not re-read.
- **Mohammed Ali & Zaborski, A. (1990).** *Handbook of the Oromo Language.* Warsaw and Kraków:
  Polska Akademia Nauk. Glottolog: https://glottolog.org/resource/reference/id/34179. Not
  re-read.
- **Oromo language** (Wikipedia, https://en.wikipedia.org/wiki/Oromo_language) [V, secondary],
  read for: speakers (45.5M, 2019–2024), Ethnologue codes, Kenyan Borana and Orma (627,000), the
  1995 Borana Bible spelling, Qubee (1991), digraphs, ejectives, dh, the apostrophe, length and
  gemination pairs, pitch accent, cases, the subject form, plural and definite suffixes.
- **FLEURS `om_et`** transcripts (https://huggingface.co/datasets/google/fleurs/tree/main/data/om_et):
  1,701 train, 19 dev and 41 test rows; 1,218 unique sentences [M].
- **FineWeb-2 `gaz_Latn`** test split
  (https://huggingface.co/datasets/HuggingFaceFW/fineweb-2, `data/gaz_Latn/test/000_00000.parquet`)
  and the language distribution file (19,241,747 words for `gaz_Latn`, 57,705 for `hae_Latn`):
  https://raw.githubusercontent.com/huggingface/fineweb-2/main/fineweb2-language-distribution.csv.
- **BBC News Afaan Oromoo** (https://www.bbc.com/afaanoromoo) and **VOA Afaan Oromoo**
  (https://www.voaafaanoromoo.com/) front pages, for headlines.
- **YouTube** search results for Oromo news, music, drama and children's queries (titles for
  [V-att: YouTube]); the method is in the brief §3.

**From knowledge, not checked in this session [I]:**
- Gragg, G. (1976). "Oromo of Wellegga." In M. L. Bender (ed.), *The Non-Semitic Languages of
  Ethiopia*. East Lansing: Michigan State University.
- Gragg, G. (1982). *Oromo Dictionary.* East Lansing: Michigan State University.
- Tilahun Gamta (1989). *Oromo-English Dictionary.* Addis Ababa: Addis Ababa University Press.
- Owens, J. (1985). *A Grammar of Harar Oromo (Northeastern Ethiopia).* Hamburg: Buske.
- Stroomer, H. (1987). *A Comparative Study of Three Southern Oromo Dialects in Kenya.* Hamburg:
  Buske.
- Council of Europe (2020), *CEFR Companion Volume*, via `docs/curriculum/can-do.md`.

**Repository documents:**
- `docs/curriculum/can-do.md`;
- `docs/curriculum/so.md`, `am.md`, `sw.md`, `ln.md` (format, recognition-only convention);
- `docs/language-opportunity-research.md` (Oromo row, S6);
- `docs/african-languages.md` (Oromo ASR, TTS, text and rubric rows);
- `docs/launch-languages.md` (§2.4 tiers, §2.5 span detection);
- `docs/vocabulary-frequency-plan.md` and `docs/lingala-frequency.md`;
- `docs/languages/om.md` (the readiness brief that goes with this map).

**Method.** Text samples were downloaded into a session scratch folder, treated as untrusted data,
and counted with a short script run with `python3 -I`; nothing was downloaded into the repository.
No audio or model was downloaded.

---

## Implementation list

One fenced `concepts` block per level, in the seven-field format of `can-do.md` §4:
`id | Display name | category | level | prerequisites | can-do ids | description`. These rows
are the Oromo bundle loaded by language code (`om`); they are not appended to the French
`ConceptTaxonomy.swift`.

### A1 (54 concepts)

```concepts
noun-gender-om | Masculine and feminine nouns | grammar | A1 | - | cando.a1.grammar, cando.a1.vocabulary | Every noun is masculine or feminine; most nouns do not show it, so gender is learnt from what agrees with it (the verb after he or she, the definite suffix, some adjectives); a few pairs are marked, as -eessa and -eettii in brother and sister
personal-pronouns-om | Subject pronouns | grammar | A1 | - | cando.a1.grammar, cando.a1.speaking | ani, ati, inni, isheen, nuyi, isin, isaan as subjects; often dropped because the verb ending shows the person; isin is also the polite you (A1 polite-isin)
copula-dha-miti | Is and is not: dha and miti | grammar | A1 | personal-pronouns-om | cando.a1.grammar, cando.a1.speaking | The predicate noun or adjective comes first and dha follows it, written apart or joined (-dha); miti is the negative; spellings with and without a space are both common and both accepted
sov-and-postpositions | Verb-final word order | grammar | A1 | - | cando.a1.grammar, cando.a1.reading | Subject, object, verb: the verb ends the clause, adjectives and possessors follow the noun, and relations are shown by postpositions and case suffixes; gara (towards) is the one common word placed before its noun
subject-case-om | The subject form of nouns | grammar | A1 | noun-gender-om | cando.a1.grammar, cando.a1.reading | A noun that is the subject of a verb changes form: a short final vowel becomes -ni (nama to namni, mana to manni with a doubled consonant), a long final vowel adds -n (barataa to barataan); objects keep the base form
possessive-pronouns-om | My, your, his: koo, kee, isaa | grammar | A1 | personal-pronouns-om, subject-case-om | cando.a1.grammar, cando.a1.speaking | koo, kee, isaa, ishee, keenya, keessan and isaanii follow the noun; the noun takes the subject form when it is the subject (maqaan koo, my name)
genitive-linking-om | Noun plus noun: mana barumsaa | grammar | A1 | sov-and-postpositions | cando.a1.grammar, cando.a1.reading | The possessor follows the possessed noun, usually with a lengthened final vowel; it builds everyday compounds and names of places, institutions and the language itself
present-tense-om | Present tense endings | grammar | A1 | personal-pronouns-om | cando.a1.grammar, cando.a1.speaking | Habits, facts and the near future: root + -a (I, he), -ta (you), -ti (she), -na (we), -tu (you plural or polite), -u (they); the endings carry the subject, so pronouns can drop
verb-focus-ni | The marker ni | grammar | A1 | present-tense-om | cando.a1.grammar, cando.a1.listening | ni stands before an affirmative main-clause verb, most often in the present, when no other phrase is focused; it never combines with hin; heard constantly in speech and news (verify where natives leave it out)
past-tense-om | Past tense endings | grammar | A1 | present-tense-om | cando.a1.grammar, cando.a1.online | Completed events with root + -e (I, he), -te (you, she), -ne (we), -tan (you plural), -an (they): what you did, in a post or a message
negation-hin | Negation with hin | grammar | A1 | present-tense-om, past-tense-om | cando.a1.grammar, cando.a1.speaking | hin before the verb with its negative forms: the present negative ends in -u for most persons, the past negative in -ne for all persons; miti negates dha (verify the present-negative endings for you and she)
question-words-om | Question words | grammar | A1 | sov-and-postpositions | cando.a1.grammar, cando.a1.interaction | maal (what), eenyu (who), eessa (where), yoom (when), akkam (how), meeqa (how many, how much), maaliif (why), kam (which); they usually stand where the answer would
yes-no-questions-om | Yes or no questions | grammar | A1 | present-tense-om | cando.a1.grammar, cando.a1.interaction | Statement order with a rising tune; moo for or in alternative questions; the answers eeyyee and lakki (or miti); ree softens or presses a question (verify how frequent it is in speech)
existential-jira | There is: jira | grammar | A1 | present-tense-om | cando.a1.grammar, cando.a1.speaking | jira (is there, is present, exists), jiru for plural subjects and in the negative hin jiru; the same verb later forms the progressive (A2)
have-qaba | Have: qaba | grammar | A1 | present-tense-om | cando.a1.grammar, cando.a1.speaking | qaba, qabda, qabna, qabu and the negative hin qabu, with the owner as subject; also the base of must (A2 modals-om)
postpositions-om | keessa, irra, bira, jala | grammar | A1 | sov-and-postpositions | cando.a1.grammar, cando.a1.reading | keessa (in), irra (on), bira (beside, at someone's), jala (under), duuba (behind), dura (before, in front), booda (after), waliin (with) after the noun; gara (towards) before it
locative-ablative-tti-rraa | At and from: -tti and -rraa | grammar | A1 | postpositions-om | cando.a1.grammar, cando.a1.mediation | Place and time suffixes: -tti for at or in (a town, an hour), -rraa for from, and their fusions with postpositions (keessatti, irratti, irraa, biratti), the most frequent words in running text after fi, akka and kan
demonstratives-om | This and that: kana, sana | grammar | A1 | subject-case-om | cando.a1.grammar | kana (this) and sana (that) follow the noun, with the subject forms kun and sun; kanneen (these); kana also stands alone (this one)
adjectives-om | Adjectives after the noun | grammar | A1 | noun-gender-om | cando.a1.grammar, cando.a1.vocabulary | Adjectives follow the noun; some have a feminine form (dheeraa, dheertuu) and some a plural; many are learnt as pairs (big and small, new and old)
numbers-with-nouns-om | Counting things | grammar | A1 | noun-gender-om | cando.a1.grammar, cando.a1.mediation | The number follows the noun, which usually stays singular (two people as person two); tokko is both one and a (verify the singular rule in speech)
imperative-om | Commands | grammar | A1 | present-tense-om | cando.a1.grammar, cando.a1.interaction | root + -i to one person (deemi), -aa to several or politely (deemaa); the negative with hin + -in; the irregular come: koottu, koottaa
plural-oota-intro | Plural with -oota | grammar | A1 | noun-gender-om | cando.a1.grammar, cando.a1.reading | -oota is the most common plural (namoota, barattoota); after numbers and in general statements the singular is normal; the other plurals come at A2
want-and-like-om | Want and like | grammar | A1 | present-tense-om | cando.a1.grammar, cando.a1.speaking | barbaada (want) and jaallata (like, love) with a noun or an infinitive in -uu; the first way to say what you want in a shop or a chat
everyday-vocab | Everyday words | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.reading | Core high-frequency words for people, objects and daily life, ranked from the spoken frequency list, nouns learnt with their gender
numbers-time | Numbers, prices and the clock | vocabulary | A1 | numbers-with-nouns-om | cando.a1.vocabulary, cando.a1.listening | Numbers into the thousands, prices in birr (qarshii), phone numbers and clock times; the Ethiopian hour count is met here and taught at A2
family-vocab | Family | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.speaking | Close and extended family, including father's-side and mother's-side relatives and the words for husband and wife
food-drink-vocab | Food and drink | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.interaction | Everyday foods and drinks, coffee (buna) and its ceremony words, mealtimes and a small restaurant
home-vocab | Home | vocabulary | A1 | - | cando.a1.vocabulary | House, rooms, furniture and everyday objects; mana also builds many compounds
colors-vocab | Colours | vocabulary | A1 | adjectives-om | cando.a1.vocabulary | Basic colour words, used after the noun like other adjectives
body-vocab | The body | vocabulary | A1 | - | cando.a1.vocabulary | Body parts, several of which also build idioms (afaan is both mouth and language)
weather-vocab | Weather and seasons | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.listening | Rain, sun, cold, wind and the two main seasons (the rainy season and the dry season)
places-town-vocab | Places in town | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.reading | Town, market, school, office, hospital, bank and bus station, as on signs
directions-vocab | Directions | vocabulary | A1 | postpositions-om | cando.a1.vocabulary, cando.a1.interaction | Left, right, straight on, near and far, with the postpositions of place
jobs-vocab | Jobs | vocabulary | A1 | noun-gender-om | cando.a1.vocabulary | Naming jobs, with masculine and feminine agent forms where they exist
days-months-seasons | Days and months | vocabulary | A1 | numbers-time | cando.a1.vocabulary, cando.a1.writing | The days of the week and the Oromo names of the twelve Ethiopian-calendar months, as used in news and dates
common-adjectives | Common adjectives | vocabulary | A1 | adjectives-om | cando.a1.vocabulary | The most frequent adjectives (big, small, good, new, long, many)
common-verbs | Common verbs | vocabulary | A1 | present-tense-om | cando.a1.vocabulary | The most frequent verbs, learnt as the infinitive in -uu with the root shown
alphabet-and-spelling-aloud | Qubee and spelling aloud | pronunciation | A1 | - | cando.a1.phonology, cando.a1.writing | The Qubee Latin alphabet (formally adopted 1991): the digraphs ch, dh, ny, ph, sh; c, q, x and ph for ejectives; the apostrophe (hudhaa) for the glottal stop; doubled letters for long vowels and double consonants; spelling a name aloud
vowel-length-om | Short and long vowels | pronunciation | A1 | alphabet-and-spelling-aloud | cando.a1.phonology | Five vowels, each short or long; length is written double and changes meaning, and it carries grammar (subject forms, genitives, endings), so the card checks it first
gemination-om | Double consonants | pronunciation | A1 | alphabet-and-spelling-aloud | cando.a1.phonology | Double consonants are held longer and change meaning; doubled digraphs are not always written double, so the lexicon must supply them
ejectives-om | Ejectives: ph, x, c, q | pronunciation | A1 | alphabet-and-spelling-aloud | cando.a1.phonology | ph, x, c and q are ejectives (made with a closed throat and a pop), not the English sounds of those letters; learners say t for x and k for q, which changes words
implosive-dh | The dh sound | pronunciation | A1 | alphabet-and-spelling-aloud | cando.a1.phonology | dh is a d made with the tongue tip further back and air drawn slightly in; never the English th; frequent in function words and endings
glottal-stop-hudhaa | The glottal stop (hudhaa) | pronunciation | A1 | alphabet-and-spelling-aloud | cando.a1.phonology, cando.a1.reading | The apostrophe marks a glottal stop inside a word; writers use ', a curly quote or h for it, and many leave it out; all spellings are read the same
question-intonation | Question intonation | pronunciation | A1 | yes-no-questions-om | cando.a1.phonology, cando.a1.interaction | A yes-no question often differs from a statement only in its tune; the card plays the contrast and checks that the learner's question is heard as a question (verify the contour)
introducing-yourself | Introducing yourself | phrasing | A1 | copula-dha-miti, possessive-pronouns-om, greetings-politeness | cando.a1.speaking, cando.a1.interaction, cando.a1.writing | Name, where you are from and live, your work and the languages you speak, with the subject form maqaan koo and jedhama
likes-and-dislikes | Likes and dislikes | phrasing | A1 | want-and-like-om, negation-hin | cando.a1.speaking, cando.a1.online | Saying what you like, love, want and do not like, with a noun or an infinitive
everyday-transactions | Everyday transactions | phrasing | A1 | numbers-time, question-words-om, demonstratives-om | cando.a1.interaction, cando.a1.listening | Buying at the market or a shop, asking the price with meeqa and bargaining politely, and taking a bus, minibus or bajaaj
simple-online-posts | Simple online posts | phrasing | A1 | past-tense-om, likes-and-dislikes | cando.a1.online, cando.a1.writing | Short posts and reactions about what you did and liked, family group-chat greetings, a simple form
relaying-simple-information | Relaying simple information | phrasing | A1 | numbers-time | cando.a1.mediation, cando.a1.listening | Passing on a name, price, place or time from a sign or another person, for example for a parent or grandparent
greetings-politeness | Greetings and politeness | register | A1 | - | cando.a1.interaction, cando.a1.speaking | The how-are-you exchange with its expected answers (peace, well), thanks, sorry and leave-taking; a greeting comes before any question or request
nagaa-blessing-greetings | Time-of-day greetings | register | A1 | greetings-politeness | cando.a1.interaction | Greetings built on nagaa (peace): good morning as did you spend the night in peace, good afternoon as did you spend the day in peace, and goodbye as stay or go in peace, each with its reply
polite-isin | Polite you: isin | register | A1 | personal-pronouns-om | cando.a1.interaction, cando.a1.speaking | isin (you plural) and the plural verb endings address elders, strangers and officials politely; galatoomaa is the polite or plural thanks
kin-and-address-terms-om | Address terms | register | A1 | family-vocab, greetings-politeness | cando.a1.interaction | Obbo and Aadde before names (Mr, Mrs), kin terms for elders and peers, and first names alone among friends; Kiri asks how the learner wants to be addressed
west-central-standard-awareness | Which Oromo Okiri teaches | register | A1 | - | cando.a1.listening, cando.a1.mediation | Okiri teaches West Central Oromo as heard on Oromia broadcasting, BBC and VOA Afaan Oromoo; Eastern (Harar), Southern (Borana, Guji, Arsi) and Kenyan Borana speech are accepted in grading and labelled in content
```

### A2 (44 concepts)

```concepts
definite-icha-ittii | The definite -icha and -ittii | grammar | A2 | noun-gender-om | cando.a2.grammar, cando.a2.reading | -icha (masculine) and -ittii (feminine) mark a specific, already known person or thing; they are optional, so a bare noun can also be definite
plural-suffixes-om | The other plural endings | grammar | A2 | plural-oota-intro | cando.a2.grammar, cando.a2.vocabulary | -wwan, -een, -lee and other plurals beside -oota, with the plural learnt per noun; plural subjects take plural verbs
dative-f | For and to: -f | grammar | A2 | locative-ablative-tti-rraa | cando.a2.grammar, cando.a2.interaction | -f, -iif, -dhaaf or -tiif for the receiver, the beneficiary and purpose (give to, buy for); kanaaf (for this, so)
instrumental-n | By, with, in: -n | grammar | A2 | locative-ablative-tti-rraa | cando.a2.grammar | -n, -iin, -tiin or -dhaan for the means, manner and language (by bus, with a pen, in Oromo); some forms look like the subject form, so context decides
object-pronouns-om | Object pronouns | grammar | A2 | personal-pronouns-om | cando.a2.grammar, cando.a2.speaking | ana (or na), si, isa, ishee, nu, isin, isaan as objects before the verb and after postpositions
verb-tauu-become | ta'uu: be, become | grammar | A2 | copula-dha-miti | cando.a2.grammar, cando.a2.reading | ta'uu (to be, become) and its forms ta'a, ta'e, ta'u for being in the past, future and subordinate clauses; among the most frequent verbs in all text
present-progressive-jira | Doing now: -aa jira | grammar | A2 | present-tense-om, existential-jira | cando.a2.grammar, cando.a2.speaking | The form in -aa plus jira for actions in progress (is going), very frequent in speech; the -aa form looks like the plural imperative, and context separates them
copula-past-ture | Was: ture | grammar | A2 | copula-dha-miti | cando.a2.grammar, cando.a2.speaking | ture and turan for was and were, and as an auxiliary (A2 past progressive); its negative
past-progressive-ture | Was doing: -aa ture | grammar | A2 | present-progressive-jira, copula-past-ture | cando.a2.grammar, cando.a2.speaking | The -aa form plus ture for background actions and past habits (was doing, used to do), the usual frame for childhood and how things were
future-uuf-jira | Going to: -uuf jira | grammar | A2 | present-tense-om, existential-jira | cando.a2.grammar, cando.a2.speaking | The infinitive with -f plus jira for plans and what is about to happen; ni with the present for general futures
perfect-eera | Has done: -eera | grammar | A2 | past-tense-om | cando.a2.grammar, cando.a2.reading | The perfect in -eera and its person forms for results that matter now; the most frequent verb form in news headlines (has said, has announced)
jussive-haa | Let: haa | grammar | A2 | present-tense-om | cando.a2.grammar, cando.a2.interaction | haa with the dependent verb for let him, let us and wishes; haa ta'u (let it be, OK) is an everyday reply
infinitive-uu | The infinitive in -uu | grammar | A2 | want-and-like-om | cando.a2.grammar | The verb noun in -uu (deemuu, dhufuu) after want, can and must, as a subject with -n (dhufuun) and before case suffixes
modals-om | Can, must, need | grammar | A2 | infinitive-uu, have-qaba | cando.a2.grammar, cando.a2.speaking | danda'a (can) and qaba (must) after the infinitive, and barbaachisa (it is necessary)
passive-am | The passive -am- | grammar | A2 | present-tense-om | cando.a2.grammar, cando.a2.reading | -am- makes passives: jedhama (is called), beekama (is known); the way to give your name and the way news reports actions without an agent
middle-verbs-adh | Verbs in -adh- and -at- | grammar | A2 | present-tense-om | cando.a2.grammar | Middle verbs for doing something for or to yourself (buy for yourself, learn, speak); they have their own endings (I form in -adha) and many are lemmas of their own
conjunctions-om | And, but, or | grammar | A2 | sov-and-postpositions | cando.a2.grammar, cando.a2.writing | fi (and), garuu (but), yookiin, yookaan or ykn (or), moo (or in questions), kanaaf and kanaafuu (so); all spellings of or are accepted
clitic-s-and-illee | Also and even: -s, illee | grammar | A2 | conjunctions-om | cando.a2.grammar | -s on a word for also and too (me too), and illee or iyyuu for even; -s also links clauses in writing
comparatives-caalaa | Comparing: caalaa | grammar | A2 | adjectives-om, locative-ablative-tti-rraa | cando.a2.grammar, cando.a2.speaking | The thing compared with takes the from case before the adjective, or caalaa (more than); hunda caalaa for the most
relative-kan-intro | The one who: kan | grammar | A2 | past-tense-om | cando.a2.grammar, cando.a2.reading | kan with a verb for the one who, what, the thing that; met first in chunks (what I want, the one who came); full relative clauses at B1
time-clauses-om | When, after, before | grammar | A2 | past-tense-om | cando.a2.grammar, cando.a2.speaking | yeroo (when), erga (since, after), booda (after) and dura (before) with a clause; the verb takes its dependent form (B1)
shopping-money-vocab | Shopping and money | vocabulary | A2 | numbers-time | cando.a2.vocabulary, cando.a2.interaction | Shops, quantities, change, birr and mobile money, prices and paying
travel-transport-vocab | Travel and transport | vocabulary | A2 | directions-vocab | cando.a2.vocabulary | Buses, minibuses, bajaaj, cars, tickets and fares
health-vocab | Health | vocabulary | A2 | body-vocab | cando.a2.vocabulary | Illness, pain, medicine, the clinic and the pharmacy
daily-routine-vocab | Daily routine | vocabulary | A2 | common-verbs | cando.a2.vocabulary, cando.a2.speaking | Daily activities from waking to sleeping
leisure-sports-vocab | Leisure and sport | vocabulary | A2 | - | cando.a2.vocabulary | Football, running, music, visits and the weekend
describing-people | Describing people | vocabulary | A2 | common-adjectives | cando.a2.vocabulary, cando.a2.speaking | Appearance and character
feelings-vocab | Feelings | vocabulary | A2 | common-adjectives | cando.a2.vocabulary | Emotions and states
nature-and-animals-vocab | Nature and animals | vocabulary | A2 | - | cando.a2.vocabulary | Animals, plants, rivers and landscape, with cattle at the centre of rural life
clothing-vocab | Clothes | vocabulary | A2 | - | cando.a2.vocabulary | Everyday clothes and the traditional dress worn at festivals
loanword-layers-om | Loanwords | vocabulary | A2 | noun-gender-om | cando.a2.vocabulary, cando.a2.reading | Loans from Amharic, Arabic and English and how they are spelt in Qubee (doubled vowels, final -ii or -aa); coined Oromo words that compete with loans come at B2
ethiopian-time-and-calendar-om | Ethiopian time and dates | vocabulary | A2 | numbers-time, days-months-seasons | cando.a2.vocabulary, cando.a2.listening | The Ethiopian calendar (dates in news run about seven to eight years behind the Gregorian year) and the clock counted from dawn; Okiri shows both systems and never mixes them silently
pitch-accent-om | Pitch accent | pronunciation | A2 | vowel-length-om | cando.a2.phonology, cando.a2.listening | Pitch is part of the word and can separate words and grammatical forms; not written, recognised first, modelled in audio, not scored at launch
suffix-sound-changes-om | Sound changes at suffixes | pronunciation | A2 | subject-case-om, gemination-om | cando.a2.phonology | Consonants meet and change when suffixes are added (the doubled n of manni, assimilation in verb endings); learners hear the change before they read it (verify each rule against the analyser)
final-vowel-reduction-om | Weak final vowels | pronunciation | A2 | vowel-length-om | cando.a2.phonology, cando.a2.listening | Short final vowels are often whispered or hard to hear in fast speech, although they carry case and person; recognition first (verify the description with recorded speech)
everyday-connectors | Everyday connectors | phrasing | A2 | conjunctions-om | cando.a2.writing, cando.a2.speaking | and, but, then, after that, because and so, to join simple sentences
invitations-and-arrangements | Invitations and arrangements | phrasing | A2 | jussive-haa, numbers-time | cando.a2.interaction, cando.a2.online | Inviting, suggesting, accepting and declining, and fixing a time and place
online-transactions | Online transactions | phrasing | A2 | shopping-money-vocab | cando.a2.online | Paying with mobile money, topping up a phone, booking a ticket and confirming
relaying-the-main-point | Relaying the main point | phrasing | A2 | everyday-connectors | cando.a2.mediation, cando.a2.listening | Passing on the main point of a short notice, voice note or announcement
group-task-language | Group task language | phrasing | A2 | jussive-haa | cando.a2.mediation, cando.a2.interaction | Suggesting, asking what others think and dividing a simple task
polite-requests | Polite requests | register | A2 | imperative-om, polite-isin | cando.a2.interaction | Requests with maaloo and mee, with the polite plural, and as questions
informal-messages | Informal messages | register | A2 | greetings-politeness | cando.a2.online, cando.a2.writing | Chat style: ykn for or, h or nothing for the apostrophe, single letters for doubles, English words; recognised and accepted in chat-style answers
occasion-and-blessing-formulas-om | Congratulations and condolences | register | A2 | nagaa-blessing-greetings | cando.a2.interaction, cando.a2.online | Congratulations with baga, holiday wishes (ayyaana) for every faith and for Irreecha, condolences and the replies each expects
amharic-and-english-mixing-om | Amharic and English in Oromo speech | register | A2 | loanword-layers-om | cando.a2.listening, cando.a2.vocabulary | Urban and diaspora speakers mix Amharic and English words; Okiri accepts the loans natives use, never requires them, and teaches the Oromo word alongside
```

### B1 (37 concepts)

```concepts
dependent-verb-forms-om | Dependent verb forms | grammar | B1 | time-clauses-om, negation-hin | cando.b1.grammar | In subordinate clauses (after akka, yoo, osoo, yeroo) verbs take dependent forms, which differ from main-clause forms in some persons and in the negative
relative-clauses-om | Relative clauses | grammar | B1 | relative-kan-intro, dependent-verb-forms-om | cando.b1.grammar, cando.b1.reading | A clause after the noun describes it, with or without kan; kanneen for plurals; the clause carries case when the whole phrase does
complement-akka | That-clauses with akka | grammar | B1 | dependent-verb-forms-om | cando.b1.grammar, cando.b1.speaking | akka introduces what is said, known or wanted (that, so that, as, like); one of the three most frequent words in text
conditional-yoo | If: yoo | grammar | B1 | dependent-verb-forms-om | cando.b1.grammar, cando.b1.speaking | yoo with the dependent verb for real conditions and for whenever; the main clause follows
purpose-uuf | In order to: -uuf | grammar | B1 | infinitive-uu, dative-f | cando.b1.grammar | Purpose with the infinitive plus -f (to go, in order to buy) and with akka plus a clause
reported-speech-jedhe | Reported speech | grammar | B1 | complement-akka | cando.b1.grammar, cando.b1.mediation | jedhe (said) after the quote or with akka; jedhee and jedhu as quotation frames; news uses akka ... jedhan and ibsan
converb-sequential-ee | Having done: -ee, -tee | grammar | B1 | past-tense-om | cando.b1.grammar, cando.b1.speaking | The form in -ee (-tee for she and you) links actions done one after another by the same subject (came and said); very frequent in stories
causative-siis | Making someone do: -siis- | grammar | B1 | present-tense-om | cando.b1.grammar, cando.b1.vocabulary | -siis- and -s- make causatives (learn to teach, see to show); many are dictionary words in their own right
reciprocal-reflexive-wal-of | Each other and oneself: wal, of | grammar | B1 | object-pronouns-om | cando.b1.grammar | wal (each other, together) and of (oneself) before the verb, and their compounds (walitti, waliin)
derived-nouns-om | Nouns from verbs and adjectives | grammar | B1 | infinitive-uu | cando.b1.grammar, cando.b1.vocabulary | Agent nouns (-aa, feminine -tuu), abstract nouns (-ummaa, -ina) and action nouns; how most news and school words are built
subject-focus-tu | Focus on the subject: -tu | grammar | B1 | subject-case-om, verb-focus-ni | cando.b1.grammar, cando.b1.speaking | -tu on the subject marks it as the new or contrasted information (it was HE who came; what is it?), with its own verb agreement
negative-paradigms-full-om | Negatives in every tense | grammar | B1 | negation-hin, copula-past-ture, dependent-verb-forms-om | cando.b1.grammar | The negative of the progressive, perfect, past copula, jussive and dependent clauses, and when miti negates a whole phrase
quantifiers-om | All, some, many, few | grammar | B1 | adjectives-om | cando.b1.grammar, cando.b1.vocabulary | hunda (all), tokko tokko (some), hedduu and baay'ee (many, very), muraasa (few, some), with their subject forms
information-structure-om | Choosing what to stress | grammar | B1 | subject-focus-tu, verb-focus-ni | cando.b1.grammar, cando.b1.speaking | Choosing between ni, -tu, a cleft with dha and fronting a topic so the new information lands where listeners expect it
work-and-study-vocab | Work and study | vocabulary | B1 | jobs-vocab | cando.b1.vocabulary | Work, school, university and exams
technology-internet-vocab | Technology and the internet | vocabulary | B1 | loanword-layers-om | cando.b1.vocabulary, cando.b1.online | Phones, the internet, websites and apps, with coined Oromo words beside loans
housing-vocab | Housing | vocabulary | B1 | home-vocab | cando.b1.vocabulary | Renting, buying, neighbours and repairs
everyday-admin-vocab | Everyday admin | vocabulary | B1 | places-town-vocab | cando.b1.vocabulary, cando.b1.reading | Offices, IDs, forms, banks and the kebele and woreda offices
false-friends | False friends | vocabulary | B1 | everyday-vocab | cando.b1.vocabulary | Words that look like English or Amharic words but differ in meaning, keyed by native language
farming-and-livestock-vocab-om | Farming and livestock | vocabulary | B1 | nature-and-animals-vocab | cando.b1.vocabulary, cando.b1.listening | Crops, coffee, cattle, land and the farming year, common in rural news and songs
large-numbers-and-ordinals-om | Large numbers and ordinals | vocabulary | B1 | numbers-time | cando.b1.vocabulary, cando.b1.reading | Thousands, millions, percentages and ordinals in -ffaa (written 17ffaa)
connected-speech-om | Connected speech | pronunciation | B1 | final-vowel-reduction-om | cando.b1.phonology, cando.b1.listening | Words running together, dropped short vowels and fast common chunks in real speech
regional-accent-recognition-om | Regional accents | pronunciation | B1 | west-central-standard-awareness | cando.b1.listening, cando.b1.phonology | Hearing Western (Wallagga), Central (Shewa), Eastern (Harar) and Southern (Borana, Guji, Arsi) speech on radio and TV; recognition only
spoken-fillers | Spoken fillers | phrasing | B1 | everyday-connectors | cando.b1.speaking, cando.b1.interaction | Fillers and hesitation words to keep a turn
idioms | Idioms | phrasing | B1 | everyday-vocab | cando.b1.vocabulary, cando.b1.listening | Common idioms, many built on body words (mouth, eye, hand, heart), taken only from attested sources
sequencing-a-story | Sequencing a story | phrasing | B1 | converb-sequential-ee, time-clauses-om | cando.b1.speaking, cando.b1.writing | Telling a story or plot in order with first, then, after that, finally
expressing-opinion | Expressing an opinion | phrasing | B1 | complement-akka | cando.b1.speaking, cando.b1.online | Saying what you think and why
cause-and-consequence | Cause and consequence | phrasing | B1 | complement-akka | cando.b1.speaking, cando.b1.writing | because, so, that is why (sababa, kanaaf, kanaafuu)
complaints-and-problems | Complaints and problems | phrasing | B1 | polite-requests | cando.b1.interaction | Explaining a problem and complaining politely
hopes-plans-ambitions | Hopes, plans and ambitions | phrasing | B1 | future-uuf-jira, conditional-yoo | cando.b1.speaking, cando.b1.writing | Talking about hopes, plans and ambitions
online-comments-and-replies | Online comments and replies | phrasing | B1 | expressing-opinion, informal-messages | cando.b1.online | Comments, replies and reactions under posts and videos
summarising-a-short-text | Summarising a short text | phrasing | B1 | reported-speech-jedhe | cando.b1.mediation, cando.b1.reading | Summarising a short article or video
checking-understanding | Checking understanding | phrasing | B1 | yes-no-questions-om | cando.b1.interaction, cando.b1.mediation | Checking and confirming by repeating back
informal-go-between | Informal go-between | phrasing | B1 | relaying-the-main-point | cando.b1.mediation | Relaying between an elder and an English-speaking relative
formal-register | Formal register | register | B1 | polite-isin | cando.b1.writing, cando.b1.interaction | Formal speech and writing, the polite plural, titles and formal openings
faith-expressions-om | Expressions of faith | register | B1 | occasion-and-blessing-formulas-om | cando.b1.listening, cando.b1.interaction | God's names and blessings used by Christians, Muslims and followers of Waaqeffannaa; learners understand them and may use them; never required
hospitality-and-coffee-etiquette-om | Hospitality and the coffee ceremony | register | B1 | food-drink-vocab, polite-isin | cando.b1.interaction | Welcoming guests, offering and refusing politely, and the coffee ceremony as a social event with its formulas
```

### B2 (30 concepts)

```concepts
counterfactual-osoo | If only: osoo | grammar | B2 | conditional-yoo, copula-past-ture | cando.b2.grammar, cando.b2.speaking | osoo for unreal and past-unreal conditions and for while, with the past copula in the main clause
concessive-om | Although, even if | grammar | B2 | conditional-yoo, clitic-s-and-illee | cando.b2.grammar, cando.b2.writing | Concession with yoo ... illee (even if), haata'u malee (however) and garuu
news-headline-grammar-om | News grammar | grammar | B2 | perfect-eera, passive-am | cando.b2.grammar, cando.b2.reading | How headlines and reports work: perfect forms, passives, reported speech with ibse and jedhe, long noun phrases
nominalisation-uun | Verbs as subjects | grammar | B2 | infinitive-uu, derived-nouns-om | cando.b2.grammar, cando.b2.writing | Infinitives and action nouns as subjects and objects (coming is important), the backbone of written argument
cleft-kan-dha-om | Clefts: kan ... dha | grammar | B2 | relative-clauses-om, information-structure-om | cando.b2.grammar, cando.b2.speaking | Highlighting with kan ... dha (what I want is ...), frequent in speeches and interviews
verb-derivation-chains-om | Stacked verb suffixes | grammar | B2 | causative-siis, passive-am, middle-verbs-adh | cando.b2.grammar, cando.b2.vocabulary | Causative, middle and passive suffixes combined on one root, and reading them in long news verbs
plural-converbs-anii | Linking clauses: -anii | grammar | B2 | converb-sequential-ee | cando.b2.grammar | The plural and polite linking forms in -anii and how long sentences chain actions
discourse-particles-om | Discourse particles | grammar | B2 | information-structure-om | cando.b2.grammar, cando.b2.interaction | ammoo and immoo (as for, however), mee (please, let's), ree (then, so) and how they shape a turn
news-and-media-vocab | News and media | vocabulary | B2 | everyday-admin-vocab | cando.b2.vocabulary, cando.b2.listening | News, broadcasting and social media words
society-politics-vocab | Society and politics | vocabulary | B2 | news-and-media-vocab | cando.b2.vocabulary, cando.b2.reading | Government, rights, elections and courts; the most frequent content words of web text, kept neutral in Okiri's own content
business-and-economy-vocab | Business and economy | vocabulary | B2 | shopping-money-vocab | cando.b2.vocabulary | Trade, prices, inflation, banks and markets
science-environment-vocab | Science and environment | vocabulary | B2 | nature-and-animals-vocab | cando.b2.vocabulary | Climate, drought, health science and environment
arts-culture-vocab | Arts and culture | vocabulary | B2 | leisure-sports-vocab | cando.b2.vocabulary | Music, film, drama, literature and festivals
word-building | Word building | vocabulary | B2 | derived-nouns-om | cando.b2.vocabulary | Building words from roots with the derivational suffixes
gadaa-and-institutions-vocab-om | Gadaa and Oromo institutions | vocabulary | B2 | society-politics-vocab | cando.b2.vocabulary, cando.b2.reading | The Gadaa system, Abbaa Gadaa, Siinqee, Caffee and Irreecha as they appear in culture and news
fast-speech-reduction-om | Fast speech | pronunciation | B2 | connected-speech-om | cando.b2.phonology, cando.b2.listening | Reductions in fast radio, interviews and drama dialogue
phrase-prosody-om | Phrase melody | pronunciation | B2 | pitch-accent-om | cando.b2.phonology | Pitch and timing across a phrase for focus and contrast
argument-connectors | Argument connectors | phrasing | B2 | cause-and-consequence | cando.b2.writing, cando.b2.speaking | Furthermore, however, on the other hand, therefore (akkasumas, haata'u malee, kanaafuu)
concession-and-opposition | Concession and opposition | phrasing | B2 | concessive-om | cando.b2.speaking, cando.b2.writing | Granting a point and opposing it
facilitating-a-discussion | Facilitating a discussion | phrasing | B2 | checking-understanding | cando.b2.mediation, cando.b2.interaction | Inviting views and moving a discussion on
hedging-and-nuance | Hedging and nuance | phrasing | B2 | expressing-opinion | cando.b2.speaking | Softening claims and expressing degrees of certainty
online-collaboration | Online collaboration | phrasing | B2 | online-comments-and-replies | cando.b2.online | Working with several people online, linking and handling disagreement
polite-disagreement | Polite disagreement | phrasing | B2 | hedging-and-nuance | cando.b2.interaction | Disagreeing politely, especially with elders
reformulating | Reformulating | phrasing | B2 | checking-understanding | cando.b2.mediation, cando.b2.speaking | Saying it another way when not understood
relaying-detailed-arguments | Relaying detailed arguments | phrasing | B2 | summarising-a-short-text | cando.b2.mediation, cando.b2.reading | Passing on detailed information and arguments
structuring-an-argument | Structuring an argument | phrasing | B2 | argument-connectors | cando.b2.writing, cando.b2.speaking | Introducing, developing and concluding a viewpoint
verb-noun-collocations | Verb-noun collocations | phrasing | B2 | common-verbs | cando.b2.vocabulary | Frequent verb-noun pairs (give an answer, hold a meeting)
professional-writing-register | Professional writing | register | B2 | formal-register | cando.b2.writing | Letters, reports and formal emails
coinage-and-loan-awareness-om | Coined words and loans | register | B2 | loanword-layers-om | cando.b2.vocabulary, cando.b2.reading | Oromo coinages for modern concepts beside Amharic and English loans, and which is expected in news, school and street speech
code-switching-awareness-om | Code-switching awareness | register | B2 | amharic-and-english-mixing-om | cando.b2.interaction, cando.b2.listening | Where mixing with Amharic or English fits and where it does not (news, elders, formal events)
```

### C1 (23 concepts)

```concepts
complex-sentence-chaining-om | Long sentences | grammar | C1 | plural-converbs-anii, nominalisation-uun | cando.c1.grammar, cando.c1.writing | Building and parsing long sentences of linked clauses, relatives and nominalisations in speeches and reports
rhetorical-emphasis-om | Rhetorical emphasis | grammar | C1 | cleft-kan-dha-om, discourse-particles-om | cando.c1.grammar, cando.c1.speaking | Emphatic word order, repetition and rhetorical questions in speeches, sermons and interviews
oral-poetry-structure-om | How oral poetry works | grammar | C1 | arts-culture-vocab | cando.c1.grammar, cando.c1.listening | How geerarsa, weedduu and other oral verse use parallelism, repetition and poetic word order; recognition and analysis only
academic-lexicon | Academic lexicon | vocabulary | C1 | word-building | cando.c1.vocabulary, cando.c1.reading | Academic and specialised vocabulary
proverbs-and-references | Proverbs and references | vocabulary | C1 | idioms | cando.c1.vocabulary, cando.c1.listening | Proverbs (mammaaksa) and cultural references, attested only
synonym-precision | Synonym precision | vocabulary | C1 | word-building | cando.c1.vocabulary | Choosing between near-synonyms
oral-genres-vocab-om | Oral genres | vocabulary | C1 | arts-culture-vocab | cando.c1.vocabulary, cando.c1.listening | Names and features of oral genres: songs, praise and war poetry, riddles (hibboo), proverbs, blessings
expressive-intonation | Expressive intonation | pronunciation | C1 | phrase-prosody-om | cando.c1.phonology | Using pitch and tempo to express attitude and emotion
debate-and-persuasion | Debate and persuasion | phrasing | C1 | structuring-an-argument | cando.c1.speaking, cando.c1.interaction | Arguing persuasively in debate
explaining-cultural-references | Explaining cultural references | phrasing | C1 | proverbs-and-references | cando.c1.mediation | Explaining Oromo cultural references to outsiders
idiomatic-fluency | Idiomatic fluency | phrasing | C1 | idioms | cando.c1.interaction, cando.c1.vocabulary | Using idioms naturally
irony-and-understatement | Irony and understatement | phrasing | C1 | hedging-and-nuance | cando.c1.listening, cando.c1.online | Recognising and using irony and understatement
steering-a-discussion | Steering a discussion | phrasing | C1 | facilitating-a-discussion | cando.c1.mediation, cando.c1.interaction | Guiding a group with open questions and summaries
storytelling-and-anecdote | Storytelling and anecdote | phrasing | C1 | sequencing-a-story | cando.c1.speaking | Telling stories and anecdotes well
synthesis-of-sources | Synthesis of sources | phrasing | C1 | relaying-detailed-arguments | cando.c1.mediation, cando.c1.writing | Combining several sources into one account
wordplay-and-humour | Wordplay and humour | phrasing | C1 | idiomatic-fluency | cando.c1.listening, cando.c1.online | Puns and humour in comedy and drama
written-cohesion | Written cohesion | phrasing | C1 | argument-connectors | cando.c1.writing | Cohesive, well-structured long texts
register-switching | Register switching | register | C1 | formal-register, code-switching-awareness-om | cando.c1.interaction, cando.c1.speaking | Moving between registers to suit the listener
online-tone-and-register | Online tone and register | register | C1 | online-collaboration | cando.c1.online | Adapting tone online
strong-language-awareness | Strong language awareness | register | C1 | register-switching | cando.c1.listening | Recognising insults and taboo words, and when they offend; recognition only
literary-and-journalistic-register | Literary and journalistic register | register | C1 | news-headline-grammar-om | cando.c1.reading, cando.c1.writing | The style of literature and journalism
youth-and-urban-slang-om | Youth and urban slang | register | C1 | code-switching-awareness-om | cando.c1.listening, cando.c1.vocabulary | Youth and city slang in Finfinnee, Adama and the diaspora, heard in comedy and music; recognition only, attested forms only
political-discourse-recognition-om | Political discourse | register | C1 | society-politics-vocab | cando.c1.reading, cando.c1.listening | The vocabulary and framing of political and protest speech (struggle, freedom, youth movements), common in web text and songs; understood, never modelled in Okiri's own voice; recognition only
```

### C2 (17 concepts)

```concepts
regional-grammar-recognition-om | Regional grammar | grammar | C2 | regional-accent-recognition-om, complex-sentence-chaining-om | cando.c2.grammar, cando.c2.listening | Recognising Eastern (Harar), Southern (Borana, Guji, Arsi) and Kenyan Borana grammar, words and spellings; never graded as errors; recognition only
ritual-and-archaic-language-recognition | Ritual and older language | grammar | C2 | oral-poetry-structure-om, gadaa-and-institutions-vocab-om | cando.c2.grammar, cando.c2.reading | Blessing and ritual formulas of Gadaa and Irreecha, older Bible language and archaic forms in songs; recognition only
fine-focus-and-aspect-choice-om | Fine focus and aspect choice | grammar | C2 | information-structure-om, counterfactual-osoo | cando.c2.grammar, cando.c2.speaking | Choosing focus marking, tense, aspect and mood for exact stance and emphasis under pressure
connotation-and-nuance | Connotation and nuance | vocabulary | C2 | synonym-precision | cando.c2.vocabulary | Connotation and social meaning of near-synonyms, loans and coinages
rare-and-literary-lexicon | Rare and literary lexicon | vocabulary | C2 | academic-lexicon | cando.c2.vocabulary, cando.c2.reading | Literary, archaic, pastoral and poetic vocabulary
prosody-for-precision | Prosody for precision | pronunciation | C2 | expressive-intonation | cando.c2.phonology | Using pitch, length and timing so finer points of meaning are clear
regional-accents | Regional accents | pronunciation | C2 | regional-accent-recognition-om | cando.c2.listening, cando.c2.phonology | Following all major regional accents, including Kenyan Borana and Wello speech; recognition only
allusion-and-wordplay | Allusion and wordplay | phrasing | C2 | wordplay-and-humour, proverbs-and-references | cando.c2.listening, cando.c2.reading | Allusions to proverbs, songs and poems, and wordplay
building-consensus | Building consensus | phrasing | C2 | steering-a-discussion | cando.c2.mediation, cando.c2.interaction | Guiding discussion towards agreement, as in the elders' consensus tradition
explaining-how-a-text-works | Explaining how a text works | phrasing | C2 | synthesis-of-sources | cando.c2.mediation, cando.c2.reading | Explaining a text's slant, register, understatement and irony
fine-modification | Fine modification | phrasing | C2 | synonym-precision | cando.c2.speaking, cando.c2.writing | Precise degree and qualification
genre-conventions | Genre conventions | phrasing | C2 | literary-and-journalistic-register | cando.c2.writing | Conventions of reviews, reports, speeches and oral genres
managing-online-friction | Managing online friction | phrasing | C2 | online-tone-and-register | cando.c2.online | Anticipating and calming misunderstandings and emotional reactions online, including political pile-ons
self-repair-and-restructuring | Self-repair and restructuring | phrasing | C2 | idiomatic-fluency | cando.c2.interaction, cando.c2.speaking | Restructuring around a difficulty so smoothly others hardly notice
social-meaning-of-variation | Social meaning of variation | register | C2 | register-switching | cando.c2.listening, cando.c2.mediation | What regional speech, Amharic or English mixing and youth slang say about a speaker, in Ethiopia, Kenya and the diaspora
institutional-and-diplomatic-register | Institutional and diplomatic register | register | C2 | professional-writing-register | cando.c2.writing, cando.c2.online | Parliamentary (Caffee), legal and diplomatic Oromo
cross-cultural-mediation | Cross-cultural mediation | register | C2 | explaining-cultural-references | cando.c2.mediation, cando.c2.interaction | Mediating between regions, faiths, generations and the diaspora, and between Oromo and other Ethiopian communities
```
