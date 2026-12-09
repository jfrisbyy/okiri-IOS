<!-- Source commit: cd099a1da3b7ae549aa89448cc62e19ea8acbbcd; path: docs/curriculum/tr.md -->
# Turkish (tr): concept map, A1 to C2

**Status:** proposal for owner review, 8 December 2026 (mapping round 3). Documents only;
nothing here changes code. It follows the structure of `docs/curriculum/can-do.md` §3 and cites
only the can-do ids of its §1. Each concept was worked backwards from a can-do to what Turkish
needs: vowel harmony and the consonant changes that choose every ending, long but regular suffix
chains in a fixed order, six cases (nominative, accusative, dative, locative, ablative,
genitive) plus the instrumental *-(y)la* in place of prepositions, possessive endings and *var/yok*
in place of a verb for *have*, an object ending that marks only specific objects, verb-final word
order with the focus just before the verb, and relative and subordinate clauses built from
participles rather than conjunctions. It is not a translation of the French, Hungarian or
Finnish map. Claude drafted it from reference grammars and general knowledge. No native speaker
or Turkish linguist has reviewed it.

**Revision (9 Dec 2026, session 8).** Completeness pass against the languages-B checklist
(`docs/curriculum/notes/README.md` §5: G1–G30, P1–P6, V1–V4, R1–R4, S1–S3); the per-item table
and a teaching-notes block for every concept are in `docs/curriculum/notes/tr.md`. **Fifteen
concepts added**, none renamed, deleted or re-levelled:
- A1: `typing-turkish-letters` (S2).
- A2: `olmak-as-be` (G1, the copula outside the present), `third-person-imperative-sin` (G11),
  `duration-dir-and-dan-beri` (G16), `ordinals-distributives-tane` (G14), `double-consonants`
  (P1, P2), `holidays-and-religious-expressions` (V4).
- B1: `paired-conjunctions` (G17), `focus-particles-bile-de-ise` (G25, G27), `diminutives-cik`
  (G26), `indirect-questions` (G20).
- B2: `compound-verbs-iver-adur` (G8, G24), `suspended-affixation` (G28).
- C1: `code-switching-recognition` (R3).
- **Re-described (widened, same id and level):** `necessity-mali-lazim` (adds *-mak zorunda*),
  `question-particle-with-tenses` (adds the tag *değil mi?*), `comparative-superlative` (adds
  equality with *kadar* and *gibi*), `purpose-mak-icin` (adds *-ması için* for a different
  subject), `noun-adjective-derivation` (adds the verbal noun *-(y)ış*),
  `connected-speech-reductions` (names the assimilations).
- **Prerequisites added:** `typing-turkish-letters` to `informal-messages`; `olmak-as-be` to
  `hopes-plans-ambitions`; `indirect-questions` to `checking-understanding`;
  `paired-conjunctions` to `argument-connectors`; `focus-particles-bile-de-ise` to
  `fine-modification`.
- Totals move from 224 to 238 concepts (215 counted for level-up). All Turkish forms added are
  endings, particles, function words or lexicalised formulas used as labels, all [I].
  Still AI-drafted only; no native speaker has reviewed it, and none is promised.

**Revision (9 Dec 2026, session 8 resolver).** Applied the accepted findings of two independent
AI reviews (`docs/curriculum/reviews/tr.md`). No concept added, renamed, deleted or re-levelled;
still 238 concepts (215 counted).
- **Re-described:** `greetings-politeness` (*pardon*, *affedersiniz*, *efendim*) and
  `polite-requests` (apologies: *özür dilerim*, *kusura bakma/bakmayın* and the replies);
  `consonant-softening` (display name widened: *nk* → *ng*, the dropped-vowel nouns and the
  doubled consonants of Arabic loans, all carried on the word card); both harmony concepts
  (loans with a palatal *l, k, t*); `apostrophe-proper-nouns`, `orthography-and-norm-points`
  and `numbers-time` (apostrophe after digits and abbreviations, none before derivational
  suffixes); `temporal-clauses` (*-(y)ana kadar*, *-(y)ıncaya kadar*); `advanced-converbs`
  (*-acağına*, *-mak yerine*, *-maktansa*); `question-particle-with-tenses` (alternative
  questions, *yoksa*); `imperative-and-in` (negative *-ma/-me*, moved from
  `third-person-imperative-sin`, which gains *-sana/-sene*); `adverbs-and-ca` (*olarak*);
  `conditional-sa`, `passive-il-in`, `aorist-ir-ar` (allomorphs); `spoken-turkish-reductions`
  (the contracted future now waits for `future-acak`); `word-stress-and-exceptions` (compound
  stress); `discourse-particles` (*be*, *ki*); `strong-language-awareness` (pejorative labels,
  taboo reference, recognition only); `code-switching-recognition` (recognition only).
- **Invented clauses replaced by labels** in `accusative-specific-object`,
  `hic-and-negative-pronouns`, `passive-il-in`, `nominal-complements-dik-ma`,
  `post-verbal-elements`, `want-istemek-infinitive`, `weather-vocab`, `body-vocab`,
  `olmak-as-be`, `var-and-yok`, `having-benim-var`, `need-lazim-gerek`, `directions-vocab`,
  `everyday-transactions`, `aorist-ir-ar`, `reported-past-mis`, `comparative-superlative`,
  `feelings-vocab`. Only lexicalised formulas remain as multi-word labels.
- **Prerequisites:** `everyday-vocab` no longer requires `consonant-softening`;
  `consonant-softening` now requires `everyday-vocab` (the rule is abstracted from known words).
- **Evidence and policy:** FrequencyWords stated as code MIT, content CC BY-SA 4.0; claims seen
  only in search results retagged [I]; native-review preconditions replaced by AI-only checks;
  the six-case count names the nominative; the Ortak Metin and TYS added as reference
  inventories [I].

**Revision (9 Dec 2026, migration to `docs/languages/STANDARD.md`).** The four companion
files were moved to the standard's five-file layout: `notes/tr.md` (one entry per concept),
`phonology/tr.md`, `frequency/tr.md` and `reviews/tr.md`. The old completeness table (notes §1)
became the `## Completeness checklist` below. **Added 2 concepts** because a universal domain had
none: `pluperfect-misti` (B1 grammar, domain `g-anteriority-past`) and `confusable-verbs` (B1
vocabulary, domain `v-confusable-verbs`). **Re-described:** `epistemic-modality` (adds *-mış
olacak*, domain `g-future-anteriority`). Counts: 240 concepts, 217 counted for level-up. No id
renamed, removed or re-levelled. These changes were made after the two reviews and are listed in
`reviews/tr.md`, "Post-review changes (migration)". The open items of the interim review are now
owner rows in `reviews/tr.md` and judgement calls 13–24 below.

**Launch level.** The owner decided on 8 December 2026 that every launch language ships at
full launch level, with no beta label. Nothing in this map is labelled beta. Routing, sources
and the build checklist are in `docs/languages/tr.md`.

**Evidence tags.**
- **[V]** checked today (8 December 2026) against a source named in Sources.
- **[I]** from my own knowledge, not checked here.
- *(judgement)* marks a placement or design decision that is mine.
- **Every Turkish example form in this file is [I].** Forms are kept to what `can-do.md` §3
  allows: endings, particles, function words, single citation forms, and lexicalised formulas
  named as labels (*kolay gelsin*, *hesap lütfen*). No invented clauses or example sentences.
  Where I was unsure of a form I left it out rather than guess. The work is AI only: forms are
  checked by a second AI reviewer against the named references, and what stays unresolved is
  an owner row in `docs/curriculum/reviews/tr.md` (the interim notes §5 open items moved there in the migration). No native review is assumed or promised.

---

## Variety, orthography and the frequency-first decision

**Variety taught: Standard Turkish** (*Türkiye Türkçesi*), the educated spoken and written
language of Türkiye, based on Istanbul speech, as heard on national television and radio and in
the big cities *(judgement, following the brief for this map)* [I]. Standard Turkish is very
widely understood across Türkiye; regional accents are strong in places (Black Sea, the East
and Southeast, the Aegean) but rarely block understanding of the standard [I].

**Frequency first.** Teaching follows what natives actually say *(judgement)*:
1. **Taught for production from A1:** the casual forms every speaker uses in speech and chat:
   *bi* for *bir*, the *-iyo*, *-iyom*, *-iyosun* forms of the *-iyor* present, *napıyosun*
   (`spoken-turkish-reductions`), *selam*, *sağ ol*, *tamam*, the formulas of the moment
   (*kolay gelsin*, *geçmiş olsun*, `situational-formulas`, A2), *abi*, *abla* and *hocam* as
   address (`fictive-kin-address`, A2), and words placed after the verb in casual speech
   (`post-verbal-elements`, B1).
2. **Both accepted, the written form taught for writing:** the contracted future (*gelcem* for
   *geleceğim*, `future-acak`); chat typed without Turkish letters (*cok guzel* for *çok
   güzel*, `informal-messages`), accepted in informal answers with a note and never in written
   tasks.
3. **Recognition only:** the long nominal style of law and administration beyond what news uses
   (`legal-and-official-style` is read, not written, until C1), the full range of fast-speech
   contractions (`colloquial-grammar-recognition`, C1), and late Ottoman and early Republican
   constructions, Arabic plurals and Persian-style noun phrases in older texts
   (`archaic-and-ottoman-forms-recognition`, C2).
4. **Regional and cross-border Turkish** (Black Sea, Eastern and Southeastern, Aegean, Cypriot
   and Balkan Turkish, and the Turkish of the diaspora in Germany and elsewhere) is heard in feed
   clips from B2 without penalty and taught for recognition at C1
   (`regional-pronunciation-recognition`, `dialect-pronunciation`, `dialect-awareness`). These
   are full varieties of Turkish, never presented as deviations. Azerbaijani, Turkmen and the
   other Turkic languages are related languages, not dialects, and are out of scope.

**Teach suffix chains as chunks first** *(judgement)*. A Turkish word is a stem plus endings in a
fixed order (stem, voice, negation, ability, tense or mood, person; noun, plural, possessive,
case). At A1 and A2 the most frequent whole chains are taught as units before they are taken
apart: *geliyorum*, *gelmiyorum*, *geliyor musun*, *evdeyim*, possessed noun + *var*, *-mam lazım*,
*yapabilir misiniz*. Tap-to-learn then shows the parts (stem, each ending and the concept it
belongs to), so learners discover the system from chunks they already use. This needs a
morphological analyser all through the pipeline (`docs/languages/tr.md` §2.3).

**Orthography.** The Latin alphabet of 1928 with 29 letters (no *q*, *w* or *x*), following the
Turkish Language Association's *Yazım Kılavuzu* [I]. The edition in force appears to be the
27th, of 2012, with a 2023 reprint that updated only the index [I, from a search result citing an
academic source and a TDK PDF; the source was not opened]. Points that matter for Okiri:
- **ı and i are separate letters** with separate capitals: *I* and *ı*, *İ* and *i* [I]. Casing
  must use Turkish rules, not the default Unicode mapping [V: Unicode SpecialCasing.txt has
  `tr` conditional mappings for U+0049, U+0069 and U+0130, re-read 2026-12-09] (`docs/languages/tr.md` §2.3).
- *ç, ğ, ö, ş, ü* are separate letters and are never folded in grading; *ğ* never starts a
  word [I].
- The **circumflex** (*â, î, û*) marks a long vowel or a palatal consonant in some loans
  (*kâr* versus *kar*, *hâlâ* versus *hala*); usage is inconsistent in print and online, so it
  is taught at A2 and accepted missing in informal answers [I].
- **Apostrophe** before inflectional endings on proper names (*Ankara'da*), on numbers in
  digits and on abbreviations; never before derivational suffixes (*İstanbullu*) and never on
  common nouns (`apostrophe-proper-nouns`) [I].
- The question particle *mi* and the conjunctions *de/da* (also) and *ki* are **written
  separately**, unlike the locative *-da/-de* and the suffix *-ki* [I, from a search result
  citing a university course note; TDK text not opened].

**Native languages served:** en, es, zh-Hans, hi, pt-BR, fr. Contrast notes are below.

**Reference descriptions used.**
- **GK:** Göksel & Kerslake, *Turkish: A Comprehensive Grammar* (Routledge, 2005), and their
  shorter *Turkish: An Essential Grammar*; cited from memory [I].
- **LG:** Lewis, *Turkish Grammar* (Oxford University Press, 2nd ed., 2000) [I].
- **Kornfilt:** Kornfilt, *Turkish* (Routledge Descriptive Grammars, 1997), for word order and
  subordination [I].
- **ZO:** Zimmer & Orgun, "Turkish", *Journal of the International Phonetic Association*
  Illustrations of the IPA (1992), for the sound system; with GK for stress [I].
- **LR:** Lewis, *The Turkish Language Reform: A Catastrophic Success* (Oxford University Press,
  1999), for loan doublets and the reform's vocabulary [I].
- **STC:** the Spoken Turkish Corpus (Middle East Technical University), for spoken forms;
  demo version for non-commercial research under a signed user agreement [V STC site,
  std.metu.edu.tr/en, read 2026-12-09].
- **TDK:** *Yazım Kılavuzu* (Türk Dil Kurumu), 27th edition, 2012 [I, edition and date from a
  search result; not opened].
- **YTP:** CEFR-based curricula for Turkish as a foreign language: the Türkiye Maarif Vakfı
  *Yabancı Dil Olarak Türkçe Öğretimi Programı* (A1–C1, CEFR-based) and the Yunus Emre
  Enstitüsü *Yedi İklim Türkçe* course books [I, existence from search results; not opened].
- **Ortak Metin and TYS:** the Yunus Emre Enstitüsü / TÖMER *Yabancı Dil Olarak Türkçe Öğretimi
  Ortak Metni* (CEFR-linked level descriptors for Turkish) and the specification of the TYS
  (*Türkçe Yeterlik Sınavı*) proficiency exam, named as reference inventories for level
  placement [I: not opened].
- **CEFR:** a communicative target from the shared can-do layer (`can-do.md`).

**How far the sources were checked.** No reference grammar or curriculum was read at the
inventory level in this pass. Level placements are mine *(judgement)*, informed by the order of
learner grammars and the A1–C1 curricula as I know them [I]. Checking A1–B1 against the Maarif
programme and *Yedi İklim* is the first verification task.

---

## Summary across levels

Concepts per level and category, as counted by `validate.py`. Pronunciation concepts are
excluded from level-up (owner decision D8 in `curriculum-map.md`).

| | A1 | A2 | B1 | B2 | C1 | C2 | Total |
|---|---|---|---|---|---|---|---|
| Grammar | 32 | 24 | 24 | 14 | 4 | 3 | 101 |
| Vocabulary | 15 | 9 | 7 | 7 | 4 | 2 | 44 |
| Pronunciation | 10 | 4 | 3 | 2 | 2 | 2 | 23 |
| Phrasing | 5 | 7 | 12 | 10 | 9 | 7 | 50 |
| Register | 3 | 3 | 3 | 3 | 7 | 3 | 22 |
| **All concepts** | 65 | 47 | 49 | 36 | 26 | 17 | 240 |
| **Counted for level-up** (excluding pronunciation, D8) | 55 | 43 | 46 | 34 | 24 | 15 | 217 |

| | A1 | A2 | B1 | B2 | C1 | C2 |
|---|---|---|---|---|---|---|
| **In one line** | Gets through predictable exchanges with vowel harmony, six cases, *var/yok*, the *-iyor* present and the *-dı* past | Plans, habits and offers: the future, the aorist, *can*, *must*, *let's*; location nouns, verbs that govern cases, the formulas of the moment | Independent on familiar topics: conditionals, participle relatives, *-dığını* and *-masını* clauses, converbs, passive and causative | Follows news and argument: nominal style, *-makta*, derivation, concession, reporting; colloquial speech | Reads official and literary Turkish; follows slang, fast speech and regional and cross-border varieties | Controls style, connotation and variation, including older and Ottoman-era forms |
| **Receptive vocabulary target, cumulative lemmas (planning numbers, as French D5)** | ~1,000 | ~2,000 | ~3,000 | ~5,000 | ~8,000+ | ~12,000+ |
| **Feed media the learner can follow** | Learner-directed Turkish, very slow, strong visuals, both subtitles; children's series | Slow learner series, street interviews with subtitles, slow news podcasts | Vlogs, explainers and news at moderate speed | Normal-speed news, talk shows, podcasts, most TV series | Fast colloquial speech, stand-up, slang, regional speech | Anything, including literary readings and dense debate |

**Total:** 240 concepts (217 counted for level-up); 103 of the ids are the shared ids of `can-do.md` §2 (all of them)
and the rest are Turkish-specific. Nothing is authored yet.

**Why the shape differs.** Turkish front-loads morphology, as Hungarian and Finnish do, but the
morphology is unusually regular [I]. The A1 can-dos (saying who you are, where you live and come
from, what you have and want, ordering, telling what you did) need both kinds of vowel harmony,
the consonant changes, the six cases, possessive endings, *var/yok*, the specific-object ending
and two tenses, so A1 is the largest band, with 32 grammar concepts. Most of them are small and
regular; the load is in combining them, which the chunk-first approach and tiles address. The
second wave at A2 is the aorist and the modal endings (*can*, *must*, *let's*), which every
offer, request and plan needs. Participle relatives and nominal clauses, the most foreign part of
Turkish for speakers of the six native languages [I], arrive at B1, once learners can already
read the endings they are built from.

**Feed media** *(judgement)*: Turkish has a large television and YouTube industry, auto-captioned
by YouTube, and Turkish TV series are widely watched abroad [I]. Easy Turkish's *Slow News in
Turkish: Gündem* podcast is a real learner news source [I, from search results; not opened]. A1–A2 feed content
leans on learner channels, street interviews, children's series (TRT Çocuk) and Okiri's own news
rewrites (`social-news`). Regionally coloured speech from B2, tagged by region; strong slang and
dialect from C1, tagged so they never count as standard evidence.

---

## Level by level

The can-do statements for each level are in `can-do.md` §1 and are not restated. Settings are
adapted to life in Türkiye (a corner shop or *bakkal*, the city transport card, a *dolmuş*, the
tea garden, a ferry across the Bosphorus, the government e-service portal); the can-dos
themselves are unchanged. Each table lists the concepts of its level with their sources; the
implementation list has display names and can-do ids.

### A1: Breakthrough

Can-dos: `cando.a1.*` (`can-do.md` §1, A1).

**Concepts (65)**
- Grammar (32): `no-gender-and-o`, `no-definite-article-bir`, `personal-pronouns-and-drop`, `e-type-vowel-harmony`, `i-type-vowel-harmony`, `suffix-consonant-alternation`, `buffer-consonants`, `consonant-softening`, `personal-endings-copula`, `plural-lar-ler`, `var-and-yok`, `possessive-suffixes`, `genitive-possessive-construction`, `noun-compounds-si`, `having-benim-var`, `present-continuous-iyor`, `verb-negation-and-degil`, `question-particle-mi`, `question-words`, `sov-word-order`, `locative-da`, `dative-a`, `ablative-dan`, `accusative-specific-object`, `with-ile-la`, `demonstratives-bu-su-o`, `apostrophe-proper-nouns`, `want-istemek-infinitive`, `simple-past-di`, `imperative-and-in`, `coordinating-conjunctions`, `need-lazim-gerek`.
- Vocabulary (15): `everyday-vocab`, `numbers-time`, `family-vocab`, `food-drink-vocab`, `home-vocab`, `colors-vocab`, `body-vocab`, `clothing-vocab`, `weather-vocab`, `places-town-vocab`, `directions-vocab`, `jobs-vocab`, `days-months-seasons`, `common-adjectives`, `common-verbs`.
- Pronunciation (10): `eight-vowels`, `dotless-i`, `front-rounded-vowels`, `soft-g`, `c-c-s-letters`, `word-stress-and-exceptions`, `spoken-turkish-reductions`, `alphabet-and-spelling-aloud`, `question-intonation`, `typing-turkish-letters`.
- Phrasing (5): `introducing-yourself`, `likes-and-dislikes`, `everyday-transactions`, `simple-online-posts`, `relaying-simple-information`.
- Register (3): `greetings-politeness`, `sen-vs-siz`, `hanim-bey-titles`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `no-gender-and-o` | grammar | Turkish has no grammatical gender; o covers he, she and it, onlar they; nouns and adjectives never change for gender | — | GK [I]; LG [I] |
| `no-definite-article-bir` | grammar | There is no definite article; bir works as a and one, and a specific object is shown by the accusative ending instead | `no-gender-and-o` | GK [I] |
| `personal-pronouns-and-drop` | grammar | ben, sen, o, biz, siz, onlar; the ending already shows the person, so subject pronouns appear only for emphasis or contrast | `no-gender-and-o` | GK [I] |
| `e-type-vowel-harmony` | grammar | Endings with a or e follow the last vowel of the word: a after a, ı, o, u and e after e, i, ö, ü (-lar/-ler, -da/-de); a closed set of loans ending in a palatal l, k or t takes front-vowel endings (saat and saatler, rol and roller), carried on the word card | — | GK [I]; Kornfilt [I] |
| `i-type-vowel-harmony` | grammar | Endings with a high vowel choose ı, i, u or ü by the backness and rounding of the last vowel (-ı/-i/-u/-ü, mı/mi/mu/mü); the loans with a palatal l, k or t take front endings here too (saati, rolü, golü) | `e-type-vowel-harmony` | GK [I]; Kornfilt [I] |
| `suffix-consonant-alternation` | grammar | After a voiceless consonant (f, s, t, k, ç, ş, h, p) endings start with t or ç instead of d or c (-da/-ta, -cı/-çı); Turkish schools teach the set as fıstıkçı şahap | `e-type-vowel-harmony` | GK [I]; TDK [I] |
| `buffer-consonants` | grammar | y between two vowels (arabayı), s in the third-person possessive after a vowel (arabası), n before a case ending after that possessive (arabasında) and in onun, onu | `i-type-vowel-harmony` | GK [I] |
| `consonant-softening` | grammar | Many words ending in p, ç, t, k change to b, c, d, ğ before an ending that starts with a vowel (kitap and kitabı, çocuk and çocuğu, ağaç and ağacı), and nk becomes ng (renk and rengi); most one-syllable words do not (top and topu). Two more stem changes are lexical and carried on the word card: a closed list of two-syllable nouns drops its second vowel (isim and ismi, ağız and ağzı, burun and burnu, oğul and oğlu, şehir and şehri), and some Arabic loans double the final consonant (hak and hakkı, his and hissi, af and affı) | `buffer-consonants`, `everyday-vocab` | GK [I]; TDK [I] |
| `personal-endings-copula` | grammar | -(y)ım, -sın, no ending, -(y)ız, -sınız, -lar on nouns and adjectives (öğrenciyim, yorgunum); there is no separate verb to be in the present | `personal-pronouns-and-drop`, `i-type-vowel-harmony` | GK [I]; LG [I] |
| `plural-lar-ler` | grammar | -lar/-ler; a noun after a number or after çok or birkaç stays singular (iki kitap) | `e-type-vowel-harmony` | GK [I] |
| `var-and-yok` | grammar | var for there is and yok for there is not, among the most frequent words of everyday exchanges (the frame X var mı? for asking what is available) | `no-definite-article-bir` | GK [I]; frequency *(judgement)* |
| `possessive-suffixes` | grammar | -(ı)m, -(ı)n, -(s)ı, -(ı)mız, -(ı)nız, -ları for my, your, his or her, our (evim, evin, evi); used constantly in speech | `i-type-vowel-harmony`, `buffer-consonants` | GK [I] |
| `genitive-possessive-construction` | grammar | The owner takes -(n)ın and the owned thing a possessive ending (Ali'nin arabası, benim adım); benim and senin as chunks | `possessive-suffixes` | GK [I] |
| `noun-compounds-si` | grammar | Two nouns with a possessive ending on the second and no genitive on the first (Türk kahvesi, otobüs durağı), everywhere on signs and menus | `possessive-suffixes` | GK [I] |
| `having-benim-var` | grammar | There is no everyday verb for have: a possessed noun with var or yok, with benim, senin and so on added only for emphasis | `var-and-yok`, `genitive-possessive-construction` | GK [I] |
| `present-continuous-iyor` | grammar | -(ı)yor plus person endings (geliyorum, yapıyorsun) for now and for what you do these days, the most frequent tense in speech; a stem-final a or e narrows before it (bekliyor, anlıyor) | `personal-pronouns-and-drop`, `i-type-vowel-harmony` | GK [I]; frequency *(judgement)* |
| `verb-negation-and-degil` | grammar | -ma/-me inside the verb (gelmiyorum) and değil after nouns and adjectives (öğrenci değilim) | `present-continuous-iyor`, `personal-endings-copula` | GK [I] |
| `question-particle-mi` | grammar | mı/mi/mu/mü written as a separate word after the word asked about, carrying the person ending in some tenses (geliyor musun?, öğrenci misin?) | `i-type-vowel-harmony`, `present-continuous-iyor` | GK [I]; TDK [I] |
| `question-words` | grammar | ne, kim, nerede, nereye, nereden, ne zaman, nasıl, kaç, ne kadar, neden and niye, hangi; the question word usually sits right before the verb | `present-continuous-iyor` | GK [I] |
| `sov-word-order` | grammar | Subject, object, verb; the new or stressed information goes directly before the verb, the slot where question words also go | `question-words` | GK [I]; Kornfilt [I] |
| `locative-da` | grammar | -da/-de/-ta/-te for place (evde, okulda, İstanbul'da) and clock time (saat beşte) | `suffix-consonant-alternation` | GK [I] |
| `dative-a` | grammar | -(y)a/-(y)e for going to (eve, okula, İstanbul'a) and for the person you give or say something to | `buffer-consonants` | GK [I] |
| `ablative-dan` | grammar | -dan/-den/-tan/-ten for from (evden, Türkiye'den) and, later, for than | `suffix-consonant-alternation` | GK [I] |
| `accusative-specific-object` | grammar | -(y)ı/-i/-u/-ü only when the object is specific (known, named, a pronoun or possessed); a bare object right before the verb is non-specific (kitabı versus kitap as objects); the central object concept of Turkish | `i-type-vowel-harmony`, `buffer-consonants`, `no-definite-article-bir` | GK [I]; Kornfilt [I] |
| `with-ile-la` | grammar | ile, usually attached as -(y)la/-(y)le, for with and by (arkadaşımla, otobüsle) | `e-type-vowel-harmony`, `buffer-consonants` | GK [I] |
| `demonstratives-bu-su-o` | grammar | Three-way demonstratives (near, pointed at, far), burada, şurada, orada, and the n in their forms (bunu, şunu, onu) | `no-gender-and-o` | GK [I] |
| `apostrophe-proper-nouns` | grammar | An apostrophe before inflectional endings on proper names (Ankara'da, Ayşe'nin), on numbers written in digits (5'te, 1923'te) and on abbreviations (PTT'ye); none before derivational suffixes on names (İstanbullu, Türkçe, Türkleşmek); endings on abbreviations harmonise with the spoken letter names (TDK'ye); common nouns never take one | `locative-da` | TDK [I] |
| `want-istemek-infinitive` | grammar | istemek with a noun (accusative if specific) or with a -mak/-mek infinitive | `present-continuous-iyor` | GK [I] |
| `simple-past-di` | grammar | -dı with its harmony and t forms plus the short person endings (geldim, gittin, oldu); fully regular and taught at late A1 for telling what you did | `present-continuous-iyor`, `suffix-consonant-alternation` | GK [I]; placement *(judgement)* |
| `imperative-and-in` | grammar | The bare stem for sen (gel, bak, dur) and -(y)ın for siz and politeness (gelin, buyurun), with lütfen; the negative with -ma/-me for both (gelme, gelmeyin), for don't in instructions and signs | `i-type-vowel-harmony` | GK [I] |
| `coordinating-conjunctions` | grammar | ve, ama and fakat, veya and ya da; de/da for also and too, written as a separate word, unlike the locative ending | `e-type-vowel-harmony` | GK [I]; TDK [I] |
| `need-lazim-gerek` | grammar | lazım and gerek after a noun for I need (the frame noun + lazım), as chunks; the verb forms come at A2 | `var-and-yok` | Frequency *(judgement)* |
| `everyday-vocab` | vocabulary | Core words for people, things and daily life, each learnt with its object form where the stem changes (kitap, kitabı) | — | Frequency list |
| `numbers-time` | vocabulary | Numbers (regular tens and units, bin without bir), prices in lira and kuruş, saat üç, buçuk for half, çeyrek with geçiyor and var, and endings on numbers written in digits after an apostrophe (5'te) | `plural-lar-ler` | GK [I] |
| `family-vocab` | vocabulary | Family words with possessive endings (annem, babam), separate words for older siblings (abla, ağabey) and different words for the mother's and father's siblings (teyze, hala, dayı, amca) | `possessive-suffixes` | GK [I]; CEFR |
| `food-drink-vocab` | vocabulary | Foods, drinks and meals as on menus and in the corner shop, with tea (çay) at the centre of the day | `noun-compounds-si` | CEFR |
| `home-vocab` | vocabulary | Rooms, furniture and household objects, with the locative | `locative-da` | CEFR |
| `colors-vocab` | vocabulary | Basic colours, with siyah and kara both meaning black and lacivert for navy blue | — | CEFR; [I] |
| `body-vocab` | vocabulary | Parts of the body, usually with a possessive ending, and ağrımak with a possessed body part for pain | `possessive-suffixes` | CEFR |
| `clothing-vocab` | vocabulary | Everyday clothes, sizes and colours when shopping | `accusative-specific-object` | CEFR |
| `weather-vocab` | vocabulary | Weather words: hava with an adjective (sıcak, soğuk, güzel), yağmak with yağmur and kar, and güneş, rüzgâr and bulut | `present-continuous-iyor` | CEFR |
| `places-town-vocab` | vocabulary | Shops, services and places as named on signs (eczane, bakkal, durak), with the locative | `locative-da` | CEFR |
| `directions-vocab` | vocabulary | sağ, sol, düz and position words inside instructions, with the dative (sağa, sola with dönmek) | `dative-a` | CEFR |
| `jobs-vocab` | vocabulary | Job titles, many in -cı (aşçı, şoför as a loan), gender-neutral in form, and saying what you do with the person endings (doktorum) | `personal-endings-copula` | CEFR |
| `days-months-seasons` | vocabulary | Days, months and seasons, with capitals for a day or month only inside a full date | `locative-da` | CEFR; TDK [I] |
| `common-adjectives` | vocabulary | Frequent adjectives, placed before the noun and never agreeing with it | `personal-endings-copula` | CEFR |
| `common-verbs` | vocabulary | The most frequent verbs, each with its -mak/-mek infinitive | `present-continuous-iyor` | Frequency list |
| `eight-vowels` | pronunciation | a, e, ı, i, o, ö, u, ü: front and back, rounded and unrounded, the system vowel harmony is built on | — | ZO [I]; GK [I] |
| `dotless-i` | pronunciation | ı is a close back unrounded vowel, separate from i; the capitals are I and İ; mixing them changes the word (kır and kir) | `eight-vowels` | ZO [I] |
| `front-rounded-vowels` | pronunciation | ö and ü kept apart from o and u and from each other | `eight-vowels` | ZO [I] |
| `soft-g` | pronunciation | ğ is never a hard g: after a back vowel it lengthens the vowel (dağ), between front vowels it sounds like a light y (değil); no word starts with it | `eight-vowels` | ZO [I]; GK [I] |
| `c-c-s-letters` | pronunciation | c is the j of jam, ç the ch of church, ş the sh of ship, j the s of measure (rare, mostly in loans): the main reading traps | — | ZO [I] |
| `word-stress-and-exceptions` | pronunciation | Stress usually on the last syllable, moving as endings are added; exceptions are many place names (Ankara), loanwords, some adverbs, noun compounds (stress on the first member), and the syllable before -ma/-me and mi | — | ZO [I]; GK [I] |
| `spoken-turkish-reductions` | pronunciation | bi for bir, -iyo, -iyom and -iyosun for -iyor, -iyorum and -iyorsun, napıyosun: heard from the start, produced in casual speech, never required in writing; the contracted future (gelcem) comes with future-acak at A2 | `present-continuous-iyor` | STC [I]; frequency *(judgement)* |
| `alphabet-and-spelling-aloud` | pronunciation | The 29 letters and their names, no q, w or x, and the symbols needed to spell an email address | `dotless-i`, `c-c-s-letters` | TDK [I]; CEFR |
| `question-intonation` | pronunciation | The pitch peak sits on the syllable before mi, not on mi; question-word questions need no mi and fall | `question-particle-mi`, `word-stress-and-exceptions` | GK [I]; ZO [I] |
| `introducing-yourself` | phrasing | Name, where you are from (İstanbulluyum, Brezilyalıyım), where you live, age (kaç yaşındasın?), job and languages, and asking the same with sen or siz | `personal-endings-copula`, `question-words`, `greetings-politeness`, `sen-vs-siz` | CEFR (as French D3) |
| `likes-and-dislikes` | phrasing | Saying what you like and do not like with seviyorum, severim and sevmiyorum, and with hoşuma gidiyor | `want-istemek-infinitive`, `accusative-specific-object` | CEFR (as French D3) |
| `everyday-transactions` | phrasing | Ordering, asking prices and paying (the frames X var mı?, X lütfen, ne kadar? and hesap lütfen) | `numbers-time`, `need-lazim-gerek`, `want-istemek-infinitive` | CEFR |
| `simple-online-posts` | phrasing | Short posts about what you did or liked, reacting to posts, and the field labels of Turkish forms (ad, soyad, doğum tarihi) | `introducing-yourself`, `likes-and-dislikes`, `simple-past-di` | CEFR (as French D9) |
| `relaying-simple-information` | phrasing | Passing on a name, number, price, time or place from a sign, notice or another person | `numbers-time`, `locative-da` | CEFR (as French D9) |
| `greetings-politeness` | register | merhaba, selam, günaydın, iyi akşamlar, hoş geldiniz and the reply hoş bulduk, teşekkürler, teşekkür ederim and sağ ol, rica ederim, görüşürüz, kolay gelsin and afiyet olsun as chunks; pardon and affedersiniz for excuse me and to get someone's attention, and efendim for answering the phone, answering when called and asking sorry? when you did not hear | — | CEFR; [I] |
| `sen-vs-siz` | register | sen with friends, family, children and online; siz for strangers, older people, service and writing, and for more than one person | `personal-pronouns-and-drop` | GK [I] |
| `hanim-bey-titles` | register | Given name plus Hanım or Bey (Ayşe Hanım, Mehmet Bey) as the polite way to address and refer to adults; surnames alone are rare in speech | `greetings-politeness` | [I]; register id *(judgement)* |
| `typing-turkish-letters` | pronunciation | Typing ç, ğ, ı, İ, ö, ş and ü on the iOS Turkish keyboard (long press, and the separate ı key) and the Turkish Q and F layouts, keeping I and İ apart when capitalising, and when chat without Turkish letters is accepted | `alphabet-and-spelling-aloud`, `dotless-i` | TDK [I]; `docs/languages/tr.md` §2.3 [V-doc] |

**Placement.** Six choices are mine *(judgement)*:
- **Both harmony types and the consonant changes at A1** (`e-type-vowel-harmony`,
  `i-type-vowel-harmony`, `suffix-consonant-alternation`, `buffer-consonants`,
  `consonant-softening`). Every ending a learner meets depends on them. They are taught as
  patterns inside chunks, with tiles that offer the right variants, not as tables.
- **The specific-object ending at A1** (`accusative-specific-object`). Ordering *the* tea or
  seeing *Ali* needs it, and leaving it off or adding it to every object is the most frequent
  learner error [I]. Tiles make the choice visible: "is this object specific?".
- **All six cases and the instrumental at A1**: the bare nominative, and `locative-da`,
  `dative-a`, `ablative-dan`, `accusative-specific-object` and
  `genitive-possessive-construction`, plus the instrumental/comitative *-(y)la*
  (`with-ile-la`), which grammars treat either as a clitic postposition or as a seventh case
  [I]. They are at A1 because
  saying where you are, go and come from is inside the A1 can-dos and Turkish has no other way
  to say it.
- **The *-dı* past at late A1, fully** (`simple-past-di`), not as chunks: it is regular and
  `cando.a1.online` needs it. The *-mış* past waits for A2.
- **`need-lazim-gerek` as chunks at A1**, because *... lazım* is how natives say they need
  something [I]; the verb forms (*gitmem lazım*) come at A2.
- **`question-intonation` is kept and rewritten.** A Turkish yes/no question is marked by *mi*;
  the pitch peak falls on the syllable before *mi*, not on a final rise [I]. The pronunciation
  card models that contour.

### A2: Waystage

Can-dos: `cando.a2.*` (`can-do.md` §1, A2).

**Concepts (47)**
- Grammar (24): `future-acak`, `aorist-ir-ar`, `ability-abil`, `necessity-mali-lazim`, `optative-alim`, `past-continuous-iyordu`, `copula-past-ydi`, `reported-past-mis`, `spatial-nouns-ust-alt`, `postpositions-case-governed`, `comparative-superlative`, `pronoun-case-forms`, `case-governing-verbs`, `personal-verbal-noun-ma`, `purpose-mak-icin`, `hic-and-negative-pronouns`, `adverbs-and-ca`, `productive-suffixes-ci-li-siz-lik`, `question-particle-with-tenses`, `light-verbs-etmek-olmak`, `olmak-as-be`, `third-person-imperative-sin`, `duration-dir-and-dan-beri`, `ordinals-distributives-tane`.
- Vocabulary (9): `shopping-money-vocab`, `travel-transport-vocab`, `health-vocab`, `daily-routine-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab`, `nature-and-animals-vocab`, `holidays-and-religious-expressions`.
- Pronunciation (4): `circumflex-and-loan-vowel-length`, `stress-shifting-suffixes`, `focus-stress`, `double-consonants`.
- Phrasing (7): `everyday-connectors`, `invitations-and-arrangements`, `online-transactions`, `relaying-the-main-point`, `group-task-language`, `telling-what-you-did`, `situational-formulas`.
- Register (3): `polite-requests`, `informal-messages`, `fictive-kin-address`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `future-acak` | grammar | -(y)acak/-(y)ecek with softening before a vowel (geleceğim, gelecek); the spoken gelcem and yapcam recognised and accepted informally | `present-continuous-iyor`, `consonant-softening` | GK [I]; STC [I] |
| `aorist-ir-ar` | grammar | Habits, general truths and offers (the aorist question as an offer); -r after vowel-final stems (okur, bekler), -ar/-er after most one-syllable stems, with thirteen exceptions taking -ır (gelir, alır, olur), -ır after longer stems; the negative -maz/-mez | `present-continuous-iyor`, `verb-negation-and-degil` | GK [I]; LG [I] |
| `ability-abil` | grammar | -(y)abil/-(y)ebil for can (gelebilirim) and -(y)ama/-(y)eme for cannot (gelemem) | `aorist-ir-ar` | GK [I] |
| `necessity-mali-lazim` | grammar | -malı/-meli for must, gerek or lazım after a verbal noun with a person ending (gitmem lazım, gitmen gerek), the everyday spoken form, and -mak zorunda for have to | `need-lazim-gerek`, `personal-verbal-noun-ma` | GK [I]; frequency *(judgement)* |
| `optative-alim` | grammar | -(y)alım/-(y)elim for let's (gidelim) and -(y)ayım mı? for shall I (açayım mı?) | `imperative-and-in` | GK [I] |
| `past-continuous-iyordu` | grammar | -iyordu for was doing and used to (geliyordum) | `simple-past-di` | GK [I] |
| `copula-past-ydi` | grammar | -(y)dı on nouns, adjectives and places (evdeydim, yorgundum, öğrenciydi) | `personal-endings-copula`, `simple-past-di` | GK [I] |
| `reported-past-mis` | grammar | -mış for what you did not witness or have just found out (gelmiş, olmuş), heard constantly, produced in simple cases | `simple-past-di` | GK [I] |
| `spatial-nouns-ust-alt` | grammar | Noun with genitive plus üst, alt, ön, arka, yan, iç or ara with a possessive and a case (masanın üstünde, evin önüne) | `genitive-possessive-construction`, `locative-da` | GK [I] |
| `postpositions-case-governed` | grammar | için, gibi, kadar and ile, and the case each takes; -dan sonra, -dan önce, -a göre, -a kadar | `ablative-dan`, `dative-a` | GK [I] |
| `comparative-superlative` | grammar | daha for more, en for most, -dan for than (-dan daha büyük, en iyi), and kadar and gibi for as ... as and like | `ablative-dan` | GK [I] |
| `pronoun-case-forms` | grammar | Pronouns with case endings, with the irregular bana and sana (beni, seni, onu, ona, benden, bende) | `dative-a`, `accusative-specific-object`, `ablative-dan` | GK [I] |
| `case-governing-verbs` | grammar | Verbs that take the dative or ablative where English has an object: binmek and inanmak with -a, korkmak and hoşlanmak with -dan | `dative-a`, `ablative-dan` | GK [I] |
| `personal-verbal-noun-ma` | grammar | -ma/-me with a possessive ending, the form behind gitmem lazım, and nouns made from verbs (dondurma) | `possessive-suffixes` | GK [I] |
| `purpose-mak-icin` | grammar | -mak/-mek için for in order to, -ması için when the subject differs, and the dative infinitive -maya/-meye after başlamak and çalışmak | `want-istemek-infinitive`, `postpositions-case-governed` | GK [I] |
| `hic-and-negative-pronouns` | grammar | hiç, kimse, hiçbir şey, hiçbir yer and hiçbir zaman with a negative verb (negative concord), and hiç for ever in questions | `verb-negation-and-degil` | GK [I] |
| `adverbs-and-ca` | grammar | -ca/-ce for language names and manner (Türkçe, yavaşça), adjectives used as adverbs (iyi, güzel), and olarak for as and in adverbs (genel olarak, öğretmen olarak) | `suffix-consonant-alternation` | GK [I] |
| `productive-suffixes-ci-li-siz-lik` | grammar | -cı for a person who does or sells (çaycı), -lı with (şekerli), -sız without (şekersiz), -lık for things and abstracts (gözlük, güzellik): the first words learners can build themselves | `i-type-vowel-harmony`, `suffix-consonant-alternation` | GK [I] |
| `question-particle-with-tenses` | grammar | Where the person ending goes with mi in each tense (geliyor musun, gelecek misin, geldin mi, gelir misin), the tag değil mi? for checking, and alternative questions with two mi particles (X mi, Y mi?) and yoksa for or in questions | `question-particle-mi`, `future-acak`, `aorist-ir-ar` | GK [I] |
| `light-verbs-etmek-olmak` | grammar | Very frequent noun-plus-verb pairs (teşekkür etmek, yardım etmek, memnun olmak) and the case each one takes | `case-governing-verbs` | GK [I]; frequency *(judgement)* |
| `shopping-money-vocab` | vocabulary | Shops, markets, quantities, prices, discounts and paying by card | `everyday-transactions` | CEFR |
| `travel-transport-vocab` | vocabulary | Tickets, the city transport card, buses, dolmuş, ferries and long-distance coaches, delays and announcements | `case-governing-verbs` | CEFR; [I] |
| `health-vocab` | vocabulary | Illness and pain, the doctor's, the pharmacy (eczane) and geçmiş olsun | `body-vocab` | CEFR |
| `daily-routine-vocab` | vocabulary | The day's routine verbs, told with the aorist for habits | `aorist-ir-ar` | CEFR |
| `leisure-sports-vocab` | vocabulary | Hobbies, football and its clubs, going out, tea gardens | `likes-and-dislikes` | CEFR; [I] |
| `describing-people` | vocabulary | Appearance and character, many adjectives in -lı and -sız (gözlüklü, sakallı) | `productive-suffixes-ci-li-siz-lik` | CEFR |
| `feelings-vocab` | vocabulary | Feelings and moods, with the frequent idiom canı sıkılmak and the case each feeling word takes | `pronoun-case-forms` | CEFR; [I] |
| `nature-and-animals-vocab` | vocabulary | Seas, mountains, plants and animals | `noun-compounds-si` | CEFR |
| `circumflex-and-loan-vowel-length` | pronunciation | The circumflex marks a long vowel or a palatal consonant in some loans (kâr and kar, hâlâ and hala); long vowels in Arabic and Persian loans heard, not marked in spelling | `eight-vowels` | ZO [I]; TDK [I] |
| `stress-shifting-suffixes` | pronunciation | Endings that are never stressed and put the stress before them: negative -ma/-me, mi, the person endings of the copula, -ken, -ca in adverbs | `word-stress-and-exceptions` | GK [I]; ZO [I] |
| `focus-stress` | pronunciation | The focused word before the verb carries the sentence stress and the verb after it is said low | `sov-word-order`, `word-stress-and-exceptions` | GK [I] |
| `everyday-connectors` | phrasing | ve, ama, sonra, çünkü, yani, o yüzden and -dan sonra to join simple sentences | `coordinating-conjunctions`, `postpositions-case-governed` | CEFR |
| `invitations-and-arrangements` | phrasing | Inviting (-alım mı?, gelir misin?), accepting, declining with a reason, setting a time and place | `optative-alim`, `future-acak` | CEFR |
| `online-transactions` | phrasing | Booking, ordering and registering online, and the confirmation messages | `simple-online-posts`, `everyday-transactions` | CEFR (as French D9) |
| `relaying-the-main-point` | phrasing | Passing on the main point of a short notice, message or announcement, with -mış for what you read or heard | `relaying-simple-information`, `reported-past-mis` | CEFR (as French D9) |
| `group-task-language` | phrasing | Asking what others think (sen ne dersin?), suggesting with -alım, agreeing and dividing up a simple task | `optative-alim`, `ability-abil` | CEFR (as French D9) |
| `telling-what-you-did` | phrasing | A short series of past events about the weekend, a trip or work, with simple time words | `simple-past-di`, `everyday-connectors` | CEFR |
| `situational-formulas` | phrasing | The fixed wishes Turkish uses constantly, with their replies: kolay gelsin, geçmiş olsun, afiyet olsun, elinize sağlık, hayırlı olsun, başınız sağ olsun | `greetings-politeness` | [I]; frequency *(judgement)* |
| `polite-requests` | register | Requests with -abilir misiniz?, the aorist question (verir misiniz?), rica etsem and lütfen; apologising with özür dilerim and kusura bakma (sen) or kusura bakmayın (siz), and the replies önemli değil and, for recognition, estağfurullah | `imperative-and-in`, `ability-abil`, `aorist-ir-ar` | CEFR; [I] |
| `informal-messages` | register | Short chats in written colloquial Turkish: spoken forms, abbreviations (slm, tmm, nbr) and typing without ç, ğ, ı, ö, ş, ü | `spoken-turkish-reductions`, `simple-online-posts`, `typing-turkish-letters` | CEFR; [I] |
| `fictive-kin-address` | register | abi, abla, amca, teyze, kardeşim and hocam used to address people who are not relatives, and when each fits | `hanim-bey-titles`, `family-vocab` | [I]; register id *(judgement)* |
| `olmak-as-be` | grammar | olmak supplies be where the person endings cannot: the future (olacak), the infinitive (olmak), the aorist (olur), the imperative (ol, olun) and necessity (olmalı); it also means become, and var and yok take olacak and olmuş the same way | `personal-endings-copula`, `future-acak`, `want-istemek-infinitive` | GK [I]; LG [I] |
| `third-person-imperative-sin` | grammar | -sın/-sınlar for let him or let them (gelsin, olsun), the form inside kolay gelsin and geçmiş olsun; -(y)ınız in written instructions (bekleyiniz); and the urging -sana/-sene of casual speech (baksana, gelsene), recognised at A2 and produced in casual tasks from B1 | `imperative-and-in` | GK [I] |
| `duration-dir-and-dan-beri` | grammar | -dır/-dir after a time span for how long so far (iki yıldır), -dan beri for since, önce for ago and sonra for later (üç gün önce), and frequency words (her gün, bazen, hep) | `ablative-dan`, `numbers-time` | GK [I] |
| `ordinals-distributives-tane` | grammar | -(ı)ncı for ordinals (birinci, ikinci), -(ş)ar for each or apiece (birer, ikişer), tane as the everyday counter, yarım beside buçuk, and yüzde for per cent | `numbers-time`, `plural-lar-ler` | GK [I] |
| `holidays-and-religious-expressions` | vocabulary | Bayram, Ramazan and kandil, the national days (23 Nisan, 29 Ekim), the greeting for each, and formulas of religious origin used by religious and secular speakers alike (inşallah, maşallah, Allah rahmet eylesin), with when each fits | `situational-formulas`, `days-months-seasons` | [I]; culture id *(judgement)* |
| `double-consonants` | pronunciation | A doubled letter is a held consonant (anne, elli, dikkat): said longer, never simplified, and spelt as heard | `eight-vowels`, `alphabet-and-spelling-aloud` | ZO [I]; GK [I] |

**Placement.** A2 is the tense and mood band: the future, the aorist (which every offer and
habit needs, and whose *-ar/-ır* choice for one-syllable stems is learnt with the thirteen
exceptions), *can*, *must* and *let's*. `aorist-ir-ar` comes after `present-continuous-iyor`
because speech uses *-iyor* far more [I]. `situational-formulas` is a Turkish phrasing id at A2:
the wishes for someone working, ill, eating or bereaved are used many times a day, and missing
them reads as cold *(judgement)*. `light-verbs-etmek-olmak` is grammar at A2 because a large
share of everyday verbs are noun-plus-*etmek* pairs whose noun governs a case [I].

### B1: Threshold

Can-dos: `cando.b1.*` (`can-do.md` §1, B1).

**Concepts (49)**
- Grammar (24): `conditional-sa`, `unreal-conditional`, `subject-relative-an`, `object-relative-dik`, `nominal-complements-dik-ma`, `converbs-ip-arak`, `temporal-clauses`, `reason-clauses`, `passive-il-in`, `causative`, `reflexive-reciprocal`, `evidential-imis`, `ki-adjective-suffix`, `ki-conjunction-and-diye`, `future-in-past-acakti`, `possibility-abilir-and-dir`, `post-verbal-elements`, `reduplication`, `indefinite-pronouns`, `paired-conjunctions`, `focus-particles-bile-de-ise`, `diminutives-cik`, `indirect-questions`, `pluperfect-misti`.
- Vocabulary (7): `work-and-study-vocab`, `technology-internet-vocab`, `housing-vocab`, `everyday-admin-vocab`, `false-friends`, `everyday-slang-and-loans`, `confusable-verbs`.
- Pronunciation (3): `connected-speech-reductions`, `intonation-patterns`, `loanword-pronunciation`.
- Phrasing (12): `discourse-particles`, `spoken-fillers`, `idioms`, `sequencing-a-story`, `expressing-opinion`, `cause-and-consequence`, `complaints-and-problems`, `hopes-plans-ambitions`, `online-comments-and-replies`, `summarising-a-short-text`, `checking-understanding`, `informal-go-between`.
- Register (3): `formal-register`, `spoken-vs-written-turkish`, `indirect-politeness`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `conditional-sa` | grammar | The aorist or another tense plus -sa/-se for real conditions (gelirsen, istersen); bare -sa on the stem (gelsen) for hypotheses, wishes and suggestions; ise or -ysa after nouns (evdeysen) | `aorist-ir-ar`, `copula-past-ydi` | GK [I] |
| `unreal-conditional` | grammar | -sa plus -dı for unreal conditions (gelseydim), the aorist past in the main clause (gelirdim), and keşke for wishes | `conditional-sa` | GK [I] |
| `subject-relative-an` | grammar | -(y)an/-(y)en before a noun for the one who does (gelen adam, Türkçe konuşan öğrenciler); Turkish has no relative pronoun | `sov-word-order`, `present-continuous-iyor` | GK [I]; Kornfilt [I] |
| `object-relative-dik` | grammar | -dık/-dik plus a possessive for object and other relatives (okuduğum kitap, yaşadığımız şehir), and -acağı for the future | `subject-relative-an`, `possessive-suffixes`, `consonant-softening` | GK [I] |
| `nominal-complements-dik-ma` | grammar | -dığını with verbs of knowing, saying and hearing for facts, and -masını with istemek, rica etmek and similar verbs for wishes and requests | `object-relative-dik`, `personal-verbal-noun-ma` | GK [I] |
| `converbs-ip-arak` | grammar | -(y)ıp for and then, -(y)arak for by or while, -madan for without (gülerek, söylemeden) | `simple-past-di` | GK [I] |
| `temporal-clauses` | grammar | -ken (okurken), -ınca (gelince), -dıktan sonra, -madan önce, -dığında, and -(y)ana kadar and -(y)ıncaya kadar for until | `converbs-ip-arak`, `postpositions-case-governed` | GK [I] |
| `reason-clauses` | grammar | -dığı için, çünkü, -dan dolayı and diye for reasons | `nominal-complements-dik-ma` | GK [I] |
| `passive-il-in` | grammar | -ıl/-il after consonants, -n after vowels and -ın/-in after l (yapıldı, söylenir, bilinir), and the impersonal passive of signs and rules (-ılmaz, -ılır) | `aorist-ir-ar` | GK [I] |
| `causative` | grammar | -dır/-tır, -t, -ır and -ar for having something done or making someone do it (yaptırmak, bekletmek, pişirmek, çıkarmak) | `simple-past-di` | GK [I] |
| `reflexive-reciprocal` | grammar | kendi and kendim, birbiri, and verbs in -ın and -ış (yıkanmak, görüşmek) | `pronoun-case-forms` | GK [I] |
| `evidential-imis` | grammar | -(y)mış after nouns and other tenses for what you were told or have just realised (yorgunmuş, geliyormuş) | `reported-past-mis` | GK [I] |
| `ki-adjective-suffix` | grammar | -ki after the locative and time words to make adjectives (evdeki, bugünkü), and the pronoun -ki (benimki) | `locative-da` | GK [I]; TDK [I] |
| `ki-conjunction-and-diye` | grammar | ki as a conjunction (dedi ki, öyle ki), diye for quotes and intentions, and reporting what someone said in speech | `nominal-complements-dik-ma` | GK [I]; TDK [I] |
| `future-in-past-acakti` | grammar | -acaktı for plans that did not happen (gidecektim) | `future-acak`, `simple-past-di` | GK [I] |
| `possibility-abilir-and-dir` | grammar | -abilir for may (gelebilir), and -dır for probability in speech (evdedir) and for statements of fact in writing | `ability-abil` | GK [I] |
| `post-verbal-elements` | grammar | Words placed after the verb for afterthoughts and background (a subject, demonstrative or adverb after the verb, said low), understood and produced in casual speech | `sov-word-order` | GK [I]; Kornfilt [I] |
| `reduplication` | grammar | Repeated words (yavaş yavaş), the intensive prefix (kıpkırmızı) and the m-doubling for and the like (kitap mitap) | `adverbs-and-ca` | GK [I] |
| `indefinite-pronouns` | grammar | biri, bir şey, bir yer, herkes, her şey, bazı and birkaç | `hic-and-negative-pronouns` | GK [I] |
| `work-and-study-vocab` | vocabulary | Workplaces, schooling, exams, applications and meetings | `everyday-connectors` | CEFR |
| `technology-internet-vocab` | vocabulary | Devices, apps and online life, with English loans in Turkish spelling and Turkish coinages (bilgisayar) | `online-transactions` | CEFR |
| `housing-vocab` | vocabulary | Renting, apartment blocks and the building's shared costs, bills and repairs | `home-vocab` | CEFR; [I] |
| `everyday-admin-vocab` | vocabulary | Offices, forms, identity documents, residence permits and the government portal as word fields | `polite-requests` | CEFR; [I] |
| `false-friends` | vocabulary | Words that mislead, keyed by native language (contrast notes) | `everyday-vocab` | CEFR |
| `everyday-slang-and-loans` | vocabulary | aynen, valla, harbiden, cidden, kanka, efsane: the colloquial words in every vlog | `informal-messages` | STC [I]; frequency *(judgement)* |
| `connected-speech-reductions` | pronunciation | Dropped and merged sounds of fast speech (r dropped at the end of a syllable, ğ vowels merged, n becoming m before b, the vowel of a short ending lost), recognised and never required | `spoken-turkish-reductions`, `soft-g` | ZO [I]; STC [I] |
| `intonation-patterns` | pronunciation | Falling statements, the mi question, lists, and the melody of surprise and politeness | `question-intonation`, `focus-stress` | GK [I] |
| `loanword-pronunciation` | pronunciation | French and English loans said and spelt the Turkish way (otobüs, şoför, kuaför), and foreign names | `c-c-s-letters` | TDK [I] |
| `discourse-particles` | phrasing | yani, işte, hani, ya, şey, zaten, artık, bari, sanki and acaba as they shape everyday talk, and sentence-final ya, be (very familiar) and ki | `everyday-connectors` | STC [I]; GK [I] |
| `spoken-fillers` | phrasing | şey, yani, ee, işte and nasıl desem to hold the floor while thinking | `discourse-particles` | CEFR; [I] |
| `idioms` | phrasing | Frequent idioms of everyday speech, many built on göz, baş, el, kafa and can | `everyday-vocab` | CEFR; [I] |
| `sequencing-a-story` | phrasing | Telling a story or a film plot in order with önce, sonra, ondan sonra and en sonunda | `telling-what-you-did`, `converbs-ip-arak` | CEFR |
| `expressing-opinion` | phrasing | bence, bana göre, -dığını düşünüyorum, and asking sence? | `nominal-complements-dik-ma` | CEFR |
| `cause-and-consequence` | phrasing | Giving reasons and results with çünkü, bu yüzden, -dığı için and -dan dolayı | `reason-clauses` | CEFR |
| `complaints-and-problems` | phrasing | Explaining a problem and complaining politely in a shop, office or flat | `polite-requests` | CEFR |
| `hopes-plans-ambitions` | phrasing | Talking about plans and hopes with -mak istiyorum, umarım and the conditional | `future-acak`, `conditional-sa`, `olmak-as-be` | CEFR |
| `online-comments-and-replies` | phrasing | Commenting and replying on social media and forums | `informal-messages` | CEFR |
| `summarising-a-short-text` | phrasing | Passing on the main information of a clear text | `relaying-the-main-point` | CEFR |
| `checking-understanding` | phrasing | Repeating back, asking doğru mu anladım? and confirming with değil mi? | `ki-conjunction-and-diye`, `question-particle-with-tenses`, `indirect-questions` | CEFR |
| `informal-go-between` | phrasing | Relaying the main sense of what is said between people informally | `checking-understanding` | CEFR |
| `formal-register` | register | Formal letters and emails with siz, Sayın and Saygılarımla | `sen-vs-siz`, `polite-requests` | CEFR |
| `spoken-vs-written-turkish` | register | What changes between speech and writing (-iyo forms, gelcem, bi, words after the verb), which forms writing avoids and why, without mocking speakers | `spoken-turkish-reductions`, `post-verbal-elements` | STC [I]; TDK [I] |
| `indirect-politeness` | register | Softening with acaba, rica etsem, mümkünse and -sa iyi olur | `conditional-sa`, `polite-requests` | [I] |
| `paired-conjunctions` | grammar | hem ... hem for both, ne ... ne for neither with a positive verb, ya ... ya for either, and gerek ... gerek(se) in writing | `coordinating-conjunctions`, `verb-negation-and-degil` | GK [I] |
| `focus-particles-bile-de-ise` | grammar | de/da for also and even, bile for even, sadece, yalnız and ancak for only, and ise or -sa for a contrasting topic (ben ise); where each sits and what it puts in focus | `coordinating-conjunctions`, `sov-word-order` | GK [I]; Kornfilt [I] |
| `diminutives-cik` | grammar | -cık/-cik and -cağız for small, dear or pitiable (kedicik, küçücük), -cığım in address (annecim), and the stem k dropped before them | `productive-suffixes-ci-li-siz-lik`, `consonant-softening` | GK [I] |
| `indirect-questions` | grammar | Questions inside a sentence as nominal clauses: a question word with -dığını or -acağını (ne zaman geleceğini), and -ıp -madığını for whether (gelip gelmediğini) | `nominal-complements-dik-ma`, `question-words` | GK [I] |
| `pluperfect-misti` | grammar | -mış plus the past copula -tı/-dı (gelmiştim, görmüştük) for the past before the past in narratives and explanations; added in the migration to STANDARD.md for domain g-anteriority-past | `reported-past-mis`, `copula-past-ydi` | GK [I]; LG [I] |
| `confusable-verbs` | vocabulary | Verb pairs learners confuse, each learnt with its case frame: knowing a fact or a skill versus knowing a person or place (bilmek, tanımak), bringing versus taking (getirmek, götürmek), and leaving a place versus leaving something behind or letting (ayrılmak with -dan, bırakmak); added in the migration for domain v-confusable-verbs | `common-verbs`, `case-governing-verbs` | GK [I]; CEFR |

**Placement.** B1 is the participle band: Turkish builds relative clauses
(`subject-relative-an`, `object-relative-dik`), *that*-clauses (`nominal-complements-dik-ma`)
and most adverbial clauses (`converbs-ip-arak`, `temporal-clauses`, `reason-clauses`) from
verb forms with endings, not from conjunctions. This is the main hurdle of Turkish for the six
native languages [I], so it starts only when the endings are secure. `post-verbal-elements` is
at B1 for production because natives use it constantly in casual speech, and learners who only
know verb-final order misread clips *(judgement)*. `ki-conjunction-and-diye` covers how natives
actually report speech, which differs from the nominal reporting of news (B2).

### B2: Vantage

Can-dos: `cando.b2.*` (`can-do.md` §1, B2).

**Concepts (36)**
- Grammar (14): `complex-participles`, `nominal-style-news`, `formal-continuous-makta`, `verb-derivation`, `noun-adjective-derivation`, `advanced-converbs`, `concessive-clauses`, `reported-speech-in-news`, `stacked-voice`, `epistemic-modality`, `marked-word-order`, `participle-case-chains`, `compound-verbs-iver-adur`, `suspended-affixation`.
- Vocabulary (7): `news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab`, `word-building`, `loanword-doublets`.
- Pronunciation (2): `regional-pronunciation-recognition`, `reading-aloud-fluency`.
- Phrasing (10): `argument-connectors`, `concession-and-opposition`, `facilitating-a-discussion`, `hedging-and-nuance`, `online-collaboration`, `polite-disagreement`, `reformulating`, `relaying-detailed-arguments`, `structuring-an-argument`, `verb-noun-collocations`.
- Register (3): `professional-writing-register`, `everyday-colloquial-turkish`, `media-register`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `complex-participles` | grammar | -mış olan and -acak olan, and participles used as nouns (gelenler, söylediklerim) | `object-relative-dik` | GK [I] |
| `nominal-style-news` | grammar | Nominalised clauses stacked into noun phrases (yapılmasının ardından, artırılması kararı), and how to unpack them | `nominal-complements-dik-ma`, `passive-il-in` | GK [I] |
| `formal-continuous-makta` | grammar | The continuous of news, science and official texts (devam etmektedir), read and written, rarely said | `present-continuous-iyor`, `possibility-abilir-and-dir` | GK [I] |
| `verb-derivation` | grammar | -la, -laş, -lan, -al and -sa build verbs from nouns and adjectives (temizlemek, güzelleşmek, sinirlenmek, azalmak, susamak) | `productive-suffixes-ci-li-siz-lik`, `passive-il-in`, `reflexive-reciprocal` | GK [I] |
| `noun-adjective-derivation` | grammar | -sal/-sel, -ım, -gı, -ıntı, -msı and the verbal noun -(y)ış (toplumsal, seçim, sevgi, kırıntı, yeşilimsi, gidiş) | `productive-suffixes-ci-li-siz-lik` | GK [I] |
| `advanced-converbs` | grammar | -dıkça for the more, -casına for as if, -maksızın for without, -dığı halde, -mak üzere, and -acağına and -mak yerine for instead of (-maktansa for rather than, recognition) | `temporal-clauses` | GK [I] |
| `concessive-clauses` | grammar | -sa da, -masına rağmen, her ne kadar ... -sa da, and -dığı halde | `conditional-sa`, `nominal-complements-dik-ma` | GK [I] |
| `reported-speech-in-news` | grammar | -dığını söyledi, -dığı belirtildi, iddia edildi, and -mış to keep distance from a claim | `ki-conjunction-and-diye`, `evidential-imis` | GK [I] |
| `stacked-voice` | grammar | Voice endings stacked in one verb (yaptırıldı), and double causatives | `causative`, `passive-il-in` | GK [I] |
| `epistemic-modality` | grammar | Stacked mood and aspect: gelmiş olmalı, gelmiş olabilir, gelmiş olsaydı, -mış gibi, and -mış olacak for will have done (gelmiş olacağım) and, in speech, for must have done | `possibility-abilir-and-dir`, `evidential-imis` | GK [I] |
| `marked-word-order` | grammar | Inverted sentences (devrik cümle) in writing, songs and poetry, and orders that mark topic and contrast | `post-verbal-elements` | GK [I]; Kornfilt [I] |
| `participle-case-chains` | grammar | -dığı and -acağı with case endings and postpositions (geldiğinde, söylediğine göre, -dığı kadarıyla) | `object-relative-dik`, `spatial-nouns-ust-alt` | GK [I] |
| `news-and-media-vocab` | vocabulary | The vocabulary of news, broadcasting and the press | `everyday-admin-vocab` | CEFR |
| `society-politics-vocab` | vocabulary | Government, parliament, elections, municipalities and public debate | `news-and-media-vocab` | CEFR |
| `business-and-economy-vocab` | vocabulary | Companies, markets, inflation, prices and exchange rates | `work-and-study-vocab` | CEFR |
| `science-environment-vocab` | vocabulary | Science, climate, the environment and earthquake preparedness | `nature-and-animals-vocab` | CEFR; [I] |
| `arts-culture-vocab` | vocabulary | Literature, film, television series, music and the visual arts | `leisure-sports-vocab` | CEFR |
| `word-building` | vocabulary | Growing vocabulary from roots and suffixes, and guessing unknown words | `noun-adjective-derivation`, `verb-derivation` | CEFR |
| `loanword-doublets` | vocabulary | Arabic- and Persian-origin words beside newer Turkish ones (cevap and yanıt, sebep and neden, hatıra and anı, imkân and olanak), and what choosing one signals | `everyday-vocab`, `formal-register` | [I]; LR [I] |
| `regional-pronunciation-recognition` | pronunciation | Regionally coloured speech on national media and in series (Black Sea, Eastern, Aegean), recognised and never marked wrong | `intonation-patterns` | ZO [I]; [I] |
| `reading-aloud-fluency` | pronunciation | Fluent rhythm and stress across long suffix chains when reading aloud | `word-stress-and-exceptions`, `stress-shifting-suffixes` | ZO [I] |
| `argument-connectors` | phrasing | bir yandan, öte yandan, ayrıca, üstelik, buna rağmen, sonuç olarak | `cause-and-consequence`, `paired-conjunctions` | CEFR |
| `concession-and-opposition` | phrasing | Conceding a point and opposing it | `concessive-clauses` | CEFR |
| `facilitating-a-discussion` | phrasing | Inviting reactions, developing others' ideas and keeping a discussion moving | `checking-understanding` | CEFR |
| `hedging-and-nuance` | phrasing | galiba, sanırım, herhalde, belki and bir ölçüde to soften claims | `indirect-politeness`, `epistemic-modality` | CEFR |
| `online-collaboration` | phrasing | Working with several people online, linking contributions and handling disagreement | `online-comments-and-replies` | CEFR |
| `polite-disagreement` | phrasing | katılıyorum ama, haklısınız ama, bence öyle değil | `expressing-opinion` | CEFR |
| `reformulating` | phrasing | yani, başka bir deyişle, demek istediğim | `spoken-fillers` | CEFR |
| `relaying-detailed-arguments` | phrasing | Passing on detailed information and arguments from complex texts | `summarising-a-short-text`, `reported-speech-in-news` | CEFR |
| `structuring-an-argument` | phrasing | Laying out an argument with its advantages and disadvantages | `argument-connectors` | CEFR |
| `verb-noun-collocations` | phrasing | Fixed noun-verb pairs (karar vermek, soru sormak, rol oynamak, önem taşımak) | `light-verbs-etmek-olmak`, `nominal-style-news` | CEFR |
| `professional-writing-register` | register | Reports, applications and professional emails | `formal-register` | CEFR |
| `everyday-colloquial-turkish` | register | Fast colloquial speech of vlogs, podcasts and talk shows, followed and answered in kind | `spoken-vs-written-turkish`, `everyday-slang-and-loans` | STC [I] |
| `media-register` | register | The styles of the public broadcaster, commercial channels, online outlets and tabloids, and how each signals its stance | `news-and-media-vocab` | [I] |
| `compound-verbs-iver-adur` | grammar | A verb plus a helper for manner and aspect: -(y)ıver for quick or casual action (bakıver), -(y)adur and -ıp dur for keep on, -(y)akal for stuck, -(y)ayaz for nearly, -(y)agel for has long been; -ıver is used in everyday requests, the rest mostly read | `converbs-ip-arak`, `ability-abil` | GK [I]; LG [I] |
| `suspended-affixation` | grammar | An ending shared by coordinated words is written once, on the last (anne ve babamız), common in writing and careful speech, and which endings can and cannot be shared this way | `coordinating-conjunctions`, `possessive-suffixes`, `copula-past-ydi` | Kornfilt [I]; GK [I] |

**Placement.** B2 is the written-Turkish band: nominal style, *-makta* and long participial
phrases, which news and official texts use heavily and speech rarely does [I]. Derivation is
split into verb and noun-adjective concepts because Turkish builds many words from one root and
transparent derivations are how a B2 reader grows vocabulary (`word-building`).
`loanword-doublets` is a Turkish vocabulary id: many everyday concepts have an older
Arabic- or Persian-origin word and a newer Turkish one from the language reform, and the choice
carries register and sometimes stance [I] (`social-meaning-of-variation`, C2).

### C1: Effective operational proficiency (Okiri's "fluent")

Can-dos: `cando.c1.*` (`can-do.md` §1, C1).

**Concepts (26)**
- Grammar (4): `colloquial-grammar-recognition`, `complex-sentence-architecture`, `aspectual-and-modal-nuance`, `legal-and-official-style`.
- Vocabulary (4): `academic-lexicon`, `proverbs-and-references`, `synonym-precision`, `colloquial-lexicon`.
- Pronunciation (2): `expressive-intonation`, `dialect-pronunciation`.
- Phrasing (9): `debate-and-persuasion`, `explaining-cultural-references`, `idiomatic-fluency`, `irony-and-understatement`, `steering-a-discussion`, `storytelling-and-anecdote`, `synthesis-of-sources`, `wordplay-and-humour`, `written-cohesion`.
- Register (7): `register-switching`, `online-tone-and-register`, `strong-language-awareness`, `literary-and-journalistic-register`, `dialect-awareness`, `official-turkish`, `code-switching-recognition`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `colloquial-grammar-recognition` | grammar | The full range of fast and casual forms (contracted futures such as gelcez, -iyo with every person, dropped question particles and endings), recognised with their social meaning, never mocked; recognition only | `spoken-vs-written-turkish`, `epistemic-modality` | STC [I] |
| `complex-sentence-architecture` | grammar | Long left-branching sentences with stacked participles and nominal clauses, written and read | `nominal-style-news`, `complex-participles` | GK [I] |
| `aspectual-and-modal-nuance` | grammar | Fine choices between -iyor, the aorist and -makta, -dı and -mış, -malı and -sa iyi olur | `epistemic-modality`, `formal-continuous-makta` | GK [I] |
| `legal-and-official-style` | grammar | The grammar of laws, decisions and official letters (-dığı takdirde, -mak kaydıyla) | `nominal-style-news`, `formal-continuous-makta` | GK [I] |
| `academic-lexicon` | vocabulary | Academic and abstract vocabulary, including the coinages of the language reform and their older equivalents | `word-building`, `loanword-doublets` | CEFR; LR [I] |
| `proverbs-and-references` | vocabulary | Proverbs (atasözleri) and idioms (deyimler), Nasreddin Hoca stories and shared cultural references | `idioms` | CEFR; [I] |
| `synonym-precision` | vocabulary | Choosing between near-synonyms, including loan and native doublets | `word-building` | CEFR |
| `colloquial-lexicon` | vocabulary | Slang, youth language and the language of forums and social media | `everyday-colloquial-turkish` | STC [I] |
| `expressive-intonation` | pronunciation | Intonation for irony, surprise, emphasis and attitude | `intonation-patterns` | CEFR |
| `dialect-pronunciation` | pronunciation | Recognising the main regional pronunciations: Black Sea, Eastern and Southeastern, Aegean, Cypriot and Balkan Turkish | `regional-pronunciation-recognition` | [I] |
| `debate-and-persuasion` | phrasing | Persuading and debating complex subjects | `structuring-an-argument` | CEFR |
| `explaining-cultural-references` | phrasing | Explaining cultural references and managing ambiguity | `proverbs-and-references` | CEFR |
| `idiomatic-fluency` | phrasing | Using idiom naturally and spontaneously | `idioms`, `colloquial-lexicon` | CEFR |
| `irony-and-understatement` | phrasing | Recognising and using irony and understatement | `expressive-intonation` | CEFR |
| `steering-a-discussion` | phrasing | Guiding a group with open questions and weighing viewpoints | `facilitating-a-discussion` | CEFR |
| `storytelling-and-anecdote` | phrasing | Telling a vivid anecdote or a short joke (fıkra) with timing and listener involvement | `sequencing-a-story` | CEFR; [I] |
| `synthesis-of-sources` | phrasing | Combining several sources into one account, attributing each claim | `relaying-detailed-arguments` | CEFR |
| `wordplay-and-humour` | phrasing | Puns, suffix wordplay, Nasreddin Hoca and the styles of Turkish stand-up and sketch comedy | `idioms`, `productive-suffixes-ci-li-siz-lik` | CEFR; [I] |
| `written-cohesion` | phrasing | Linking a long text with connectors, participial clauses and word order | `argument-connectors`, `marked-word-order` | CEFR |
| `register-switching` | register | Moving between siz and sen, formal and colloquial Turkish as the situation changes | `formal-register`, `everyday-colloquial-turkish` | CEFR |
| `online-tone-and-register` | register | Adapting tone and register to platform and audience online | `informal-messages`, `formal-register` | CEFR |
| `strong-language-awareness` | register | Recognising swearing and insults, frequent in casual speech, and how strong each is; pejorative labels for groups and the contexts that make them so (Almancı can be one); taboo topics and references, including what Turkish law protects (Law 5816 on Atatürk's memory); recognition only | `colloquial-lexicon` | CEFR |
| `literary-and-journalistic-register` | register | The conventions of literary prose, columns and quality journalism | `complex-participles`, `media-register` | CEFR |
| `dialect-awareness` | register | The main dialect groups of Türkiye and the Turkish of Cyprus, the Balkans and the diaspora, recognised as full varieties; Azerbaijani and other Turkic languages as related languages, not dialects | `dialect-pronunciation` | [I] |
| `official-turkish` | register | Reading letters and decisions from authorities and explaining them in plain Turkish | `everyday-admin-vocab`, `legal-and-official-style` | [I] |
| `code-switching-recognition` | register | English in office and tech talk (plaza dili), German-Turkish mixing in the diaspora, and Turkish in contact with Kurdish, Arabic and the other languages of Türkiye, recognised without judging speakers: what the mix signals and when to avoid it; recognition only | `dialect-awareness`, `register-switching` | [I]; register id *(judgement)* |

**Placement.** C1 adds four Turkish grammar ids to the shared ones (colloquial grammar for
recognition, complex written sentences, aspect and mood nuance, legal style), plus
`colloquial-lexicon`, `dialect-pronunciation`, `dialect-awareness` and `official-turkish`.
`dialect-awareness` covers Cypriot and Balkan Turkish and the Turkish of the diaspora as full
varieties.

### C2: Mastery

Can-dos: `cando.c2.*` (`can-do.md` §1, C2).

**Concepts (17)**
- Grammar (3): `archaic-and-ottoman-forms-recognition`, `stylistic-word-order`, `orthography-and-norm-points`.
- Vocabulary (2): `connotation-and-nuance`, `rare-and-literary-lexicon`.
- Pronunciation (2): `prosody-for-precision`, `regional-accents`.
- Phrasing (7): `allusion-and-wordplay`, `building-consensus`, `explaining-how-a-text-works`, `fine-modification`, `genre-conventions`, `managing-online-friction`, `self-repair-and-restructuring`.
- Register (3): `social-meaning-of-variation`, `institutional-and-diplomatic-register`, `cross-cultural-mediation`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `archaic-and-ottoman-forms-recognition` | grammar | Persian-style noun phrases in fixed names and older texts, Arabic plural and word patterns, older suffixes and the vocabulary of late Ottoman and early Republican writing; the Arabic-script Ottoman alphabet is not taught; recognition only | `legal-and-official-style`, `loanword-doublets` | LG [I]; LR [I] |
| `stylistic-word-order` | grammar | Marked orders for rhythm and emphasis across long sentences | `marked-word-order`, `complex-sentence-architecture` | GK [I] |
| `orthography-and-norm-points` | grammar | TDK points natives also look up: de/da and ki written apart or joined, mi written apart, compounds, the apostrophe (inflection only, also after numbers and abbreviations, never before derivational suffixes), the circumflex and capitals in dates | `apostrophe-proper-nouns`, `coordinating-conjunctions`, `spoken-vs-written-turkish` | TDK [I] |
| `connotation-and-nuance` | vocabulary | The connotations of near-synonyms, including loan and native doublets | `synonym-precision` | CEFR |
| `rare-and-literary-lexicon` | vocabulary | Rare, literary and dated words met in literature and essays | `academic-lexicon` | CEFR |
| `prosody-for-precision` | pronunciation | Full control of stress and melody for fine distinctions of meaning | `expressive-intonation` | CEFR |
| `regional-accents` | pronunciation | Following regional speech at natural speed | `dialect-pronunciation` | CEFR |
| `allusion-and-wordplay` | phrasing | Understanding and making allusions and sophisticated wordplay | `wordplay-and-humour`, `proverbs-and-references` | CEFR |
| `building-consensus` | phrasing | Guiding discussion of complex topics towards agreement | `steering-a-discussion` | CEFR |
| `explaining-how-a-text-works` | phrasing | Explaining how a text presents facts and arguments, including slant and irony | `synthesis-of-sources`, `irony-and-understatement` | CEFR |
| `fine-modification` | phrasing | Conveying finer shades of meaning with particles, modifiers and degree words | `hedging-and-nuance`, `discourse-particles`, `focus-particles-bile-de-ise` | CEFR |
| `genre-conventions` | phrasing | The structure and style of reports, reviews, essays and complex letters | `written-cohesion`, `professional-writing-register` | CEFR |
| `managing-online-friction` | phrasing | Anticipating and defusing misunderstandings and emotional reactions online | `online-tone-and-register` | CEFR |
| `self-repair-and-restructuring` | phrasing | Restructuring around a difficulty so smoothly that listeners hardly notice | `reformulating` | CEFR |
| `social-meaning-of-variation` | register | What regional, social and generational variation signals, including the long debate over older loans and newer Turkish words, without ranking speakers | `dialect-awareness`, `colloquial-grammar-recognition` | [I]; LR [I] |
| `institutional-and-diplomatic-register` | register | The register of institutions, diplomacy and formal public speech | `official-turkish`, `professional-writing-register` | CEFR |
| `cross-cultural-mediation` | register | Mediating between Turkish and other norms of address, hospitality, directness and the formulas of the moment | `explaining-cultural-references`, `hanim-bey-titles` | CEFR |

**Placement.** C2 reuses all the shared C2 ids and adds three Turkish grammar ids: older and
Ottoman-era forms (recognition only), stylistic word order, and the TDK spelling points that
natives also look up *(judgement)*.

---

## Vocabulary targets per level

**Official and research lists.**

| Level | Source | Size | Status |
|---|---|---|---|
| A1–C1 | Türkiye Maarif Vakfı *Yabancı Dil Olarak Türkçe Öğretimi Programı*; Yunus Emre Enstitüsü *Yedi İklim Türkçe* | course outcomes and topic lists; no ranked word list that I know of | [I, existence from search results; not opened] |
| all | Turkish National Corpus (TNC), Mersin University | about 50 million words of written and a little transcribed spoken Turkish, 1990–2009 | [I]; site responds [V]; research access after registration [I] |
| spoken | Spoken Turkish Corpus (STC), METU | spontaneous conversation, demo version (18 selected recordings; aim one million words) | [V STC site, std.metu.edu.tr/en, read 2026-12-09: demo for "inspection and non-commercial use by researchers" after a signed User Agreement; "None of the materials may be used for commercial purposes"]; total size not stated on that page |
| all | OpenSubtitles Turkish (OPUS) and the HermitDave FrequencyWords `tr` list built from it | subtitle dialogue | [V 9 Dec 2026, README License section: code MIT, content (the word lists) CC BY-SA 4.0; share-alike consequence in `frequency/tr.md`]; subtitle rights unclear [I] |

There is no CEFR-graded Turkish lexicon comparable to the *Profile deutsch* lists that I know of
[I]. Level tags come from Okiri's own frequency ranks plus the topic lists of the curricula
*(judgement)*.

**Okiri targets.** The same receptive targets as French (D5): about 1,000, 2,000, 3,000, 5,000,
8,000+ and 12,000+ cumulative lemmas for A1 to C2. **These are planning numbers, not research
findings.** Turkish may need different numbers *(judgement; measure on the frequency list before
changing)*:
- **Derivation.** One root yields many lemmas through productive suffixes
  (`productive-suffixes-ci-li-siz-lik`, `verb-derivation`, `noun-adjective-derivation`). If
  transparent derivations count as known with their root, the French numbers may hold; if each
  counts as its own lemma, coverage per lemma is lower.
- **Noun-plus-verb pairs** (`light-verbs-etmek-olmak`): *yardım etmek* counts with *yardım*.
- **Doublets** (`loanword-doublets`): both members count, since both are frequent.

**Counting needs a morphological analyser.** A Turkish verb or noun has a very large number of
possible inflected forms [I], so word-form lists are close to useless for teaching order. Every
count goes through the analyser and disambiguator (`docs/languages/tr.md` §2.3), with the spoken
forms (*bi*, *-iyo*, *gelcem*) and ASCII chat spellings mapped to their standard forms first.

---

## Pronunciation inventory notes (for the pronunciation card)

A short summary; the full pronunciation and phoneme notes, with IPA tables and one entry per
pronunciation concept, are in `docs/curriculum/phonology/tr.md` (STANDARD §2.3).

**Vowels.**
- **Eight vowels** (`eight-vowels`): *a, e, ı, i, o, ö, u, ü*, in front-back and
  rounded-unrounded pairs. *ı* (`dotless-i`) is the vowel learners of every native language find
  hardest to hear and say [I].
- **ö, ü** (`front-rounded-vowels`): kept apart from *o*, *u*.
- **Length:** no phonemic length in native words; long vowels in Arabic and Persian loans and
  after *ğ* (`circumflex-and-loan-vowel-length`, `soft-g`) [I].

**Consonants.**
- **Letters that mislead** (`c-c-s-letters`): *c* is the *j* of *jam*, *ç* the *ch* of
  *church*, *ş* the *sh* of *ship*.
- **ğ** (`soft-g`): lengthens a back vowel before it, a light glide between front vowels.
- **Voicing at word end:** final *b, c, d, g* are rare in native words, which is why the
  softening rule exists (`consonant-softening`) [I].
- **r and h:** a final *r* is often devoiced or fricated, and *h* is pronounced, not dropped;
  both feedback only [I].

**Prosody.**
- **Stress:** usually final (`word-stress-and-exceptions`), with unstressable endings that put
  the stress before them (`stress-shifting-suffixes`) and the focused word before the verb
  carrying sentence stress (`focus-stress`).
- **Intonation:** falling statements; the *mi* question with its peak on the syllable before
  *mi* (`question-intonation`).

**What can be scored automatically** *(judgement; verify with the Omnilingual-based scorer the
owner chose; Azure pronunciation assessment does not list tr-TR among its locales [V Azure Speech language support, learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support, read 2026-12-09: 33 pronunciation-assessment locales listed, tr-TR not among them], so there
is no commercial benchmark)*:
- reliably: *ı* versus *i*, *ö/ü* versus *o/u*, *c/ç/ş* against their English readings, *ğ*
  not said as *g*;
- with care: vowel length after *ğ* and in loans, final-*r* variants (accepted either way);
- feedback only, not scored: stress and the question contour, focus stress, regional variants
  (accepted, never marked wrong), fast-speech reductions (recognition only).

---

## Contrast notes per native language

Notes on concepts, not new concepts. All are [I].

### English (en)

- `accusative-specific-object`: English has nothing like an object ending that appears only on
  specific objects; learners either never use it or use it everywhere.
- `locative-da`, `dative-a`, `ablative-dan`: English prepositions become endings; *in*, *on*
  and *at* are one ending.
- `sov-word-order`, `subject-relative-an`, `object-relative-dik`: everything English puts after
  a noun (*the book that I read*) comes before it in Turkish; relative clauses are the biggest
  single load.
- `having-benim-var`: no verb for *have*.
- `plural-lar-ler`: no plural after numbers (*iki kitap*), the opposite of English.
- `no-definite-article-bir`: no *the*.
- Pronunciation: `dotless-i`, `front-rounded-vowels`, `c-c-s-letters` (*c* is not *k* or *s*),
  `soft-g`, and the *mi* question contour instead of a final rise.

### Spanish (es)

- `personal-pronouns-and-drop`: Spanish also drops subject pronouns (positive transfer).
- `sen-vs-siz`: *tú* and *usted* are a close bridge, though *siz* takes second-person plural
  verbs, not third-person ones.
- `no-gender-and-o`: Spanish learners must stop marking gender.
- `sov-word-order`, `object-relative-dik`: as for English.
- Pronunciation: five-vowel Spanish has no *ı*, *ö* or *ü*; Spanish *j* and Turkish *c* differ;
  the tapped *r* is shared (positive).

### Simplified Chinese (zh-Hans)

- All case, harmony and person-ending concepts: Mandarin has no inflection, so endings carry the
  heaviest load. Plan extra spaced review and tile-based form building.
- `no-gender-and-o`: spoken Mandarin also uses one sound for he and she (positive).
- `plural-lar-ler`: no plural after numbers in either language (positive).
- `subject-relative-an`, `object-relative-dik`: Mandarin also puts relative clauses before the
  noun (with *de*), a real positive bridge, unlike English.
- `sov-word-order`: Mandarin is SVO; the verb-final order is new.
- Pronunciation: no lexical tone, so pitch must not be used for words; pinyin *ü* helps with
  *ü*; Turkish consonant clusters at word end attract inserted vowels.

### Hindi (hi)

- `sov-word-order`, `postpositions-case-governed`, `locative-da`: Hindi is verb-final with
  postpositions, a strong positive bridge.
- `having-benim-var`: Hindi expresses possession with a postposition and *to be*
  (*mere paas hai*), a close positive transfer.
- **Shared loanwords:** many everyday Turkish words of Persian and Arabic origin have Hindustani
  relatives (*kitap*, *dost*, *hava*, *dünya*, *şehir*), a large vocabulary head start; check
  meanings, which sometimes differ (`false-friends`).
- `sen-vs-siz`: Hindi's levels of *you* make the Turkish distinction natural.
- Many Hindi-speaking learners also know English: the English notes apply.
- Pronunciation: front rounded vowels and *ı* are absent; Turkish *t* and *d* are dental, not
  retroflex; aspiration is not contrastive in Turkish.

### Brazilian Portuguese (pt-BR)

- As for Spanish on gender, pronoun drop and word order.
- `sen-vs-siz`: *você* with third-person verbs is a partial bridge.
- Pronunciation: nasal vowels must not appear before *n* or *m*; Brazilian *t* and *d* said as
  *ch* and *j* before *i* must not carry over; *ı* is new.

### French (fr)

- `sen-vs-siz`: *tu* and *vous* map closely onto *sen* and *siz*, including *siz* as plural
  (positive).
- **French loanwords** in Turkish spelling (*otobüs*, *şoför*, *kuaför*, *asansör*) are a
  vocabulary head start (`loanword-pronunciation`).
- `no-gender-and-o`: French learners must stop marking gender.
- Pronunciation: French has *ö*- and *ü*-like vowels (positive for `front-rounded-vowels`);
  French stress is phrase-final, close to Turkish final stress; the uvular *r* should become a
  tap (accepted at first, noted).

---

## Proving content and grading notes specific to this map

- **Endings are graded at the morpheme level.** A harmony error, a wrong case or a missing
  specific-object ending is marked separately from the word choice, so feedback names the
  concept (`i-type-vowel-harmony`, `accusative-specific-object`, `locative-da`).
- **Answer formats.** Stem-plus-ending tiles at A1 (pick the stem, then each ending in order;
  for objects, first pick specific or not); word-order tiles for focus and relative clauses at
  B1; free typing from A2.
- **Normalisation.** Unicode NFC; Turkish-locale casing for *I/ı* and *İ/i*; *ç, ğ, ı, ö, ş, ü*
  never folded; ASCII-typed answers (*cok guzel*) accepted in informal tasks with a note and
  flagged in formal ones; a missing circumflex accepted (`docs/languages/tr.md` §2.3).
- **Recognition-only concepts** (`colloquial-grammar-recognition`,
  `archaic-and-ottoman-forms-recognition`, `connected-speech-reductions`,
  `strong-language-awareness`, `code-switching-recognition`, and the recognition
  parts of `formal-continuous-makta` and `legal-and-official-style`) are proven by listening and
  reading items only.

---

## Judgement calls to verify

In rough order of impact:
1. **Every example form is [I].** Before content is authored, a second AI reviewer checks the
   forms named in descriptions against the named references (Göksel and Kerslake, the Maarif
   programme, *Yedi İklim*), and unresolved forms go to the open items in
   `docs/curriculum/reviews/tr.md` (owner rows); first the spoken forms (*bi*, *-iyo*, *-iyom*, *-iyosun*, *napıyosun*,
   *gelcem*, *gelcez*), the chat abbreviations (*slm*, *tmm*, *nbr*) and the slang list
   (*aynen*, *valla*, *harbiden*, *kanka*, *efsane*).
2. **Six cases, both harmony types, the specific-object ending and the *-dı* past at A1.**
   Compare with the Maarif programme, *Yedi İklim* A1, the Yunus Emre Enstitüsü / TÖMER
   *Yabancı Dil Olarak Türkçe Öğretimi Ortak Metni* level descriptors and the TYS proficiency
   exam specification [I: not opened]. Common CEFR-aligned courses appear to teach the
   *-(y)acak* future at A1 and the *-sa* conditional, *-ken* and the *-(y)an* participle at A2
   [I, reviewer A]; `future-acak`, `conditional-sa`, `temporal-clauses` (*-ken*) and
   `subject-relative-an` are therefore candidates for moving down one level once those
   documents are read. The A1 band is already heavy (55 concepts counted for level-up); see
   judgement call 16 and `docs/curriculum/reviews/tr.md` (owner row O4) for the load note.
3. **The aorist at A2 after *-iyor*.** Some courses teach it at A1 for offers; check against the
   curricula.
4. **The stress description** (`word-stress-and-exceptions`, `stress-shifting-suffixes`,
   `question-intonation`): which endings to list, and whether the question peak description
   holds for all *mi* questions.
5. **Which spoken forms to accept** in informal typed answers (*gelcem*, *-iyo*, ASCII
   typing), and how to explain them without endorsing or mocking. Checked by the AI reviewers
   against the STC description and the TDK norms; disagreements logged as open items.
6. **`post-verbal-elements` for production at B1.** Check whether teachers would hold it back.
7. **`situational-formulas` and `fictive-kin-address` at A2**: confirm the list and the
   contexts (who says *hocam*, *abi*, *abla* to whom), and that *inşallah* in
   `hopes-plans-ambitions` is framed as everyday usage across religious and secular speakers.
8. **The circumflex policy**: taught at A2, accepted missing; confirm with current TDK practice.
9. **Vocabulary targets for an agglutinative, derivation-rich language** (§ Vocabulary targets).
10. **Dialect and diaspora framing** in `dialect-awareness`: terminology checked by the AI
    reviewers against the published dialectology (the standard regional groupings) and
    `docs/languages/tr.md` §6; the statement that Azerbaijani is a related language, not a
    dialect.
11. **Frequency-list licences:** TNC (research access), STC (non-commercial research),
    OpenSubtitles (rights unclear).
12. **Session 8 additions (9 December 2026)**: the levels of `olmak-as-be`,
    `duration-dir-and-dan-beri` and `third-person-imperative-sin` at A2 (some courses teach
    *-dır* duration and *olsun* at A1 as chunks), `compound-verbs-iver-adur` at B2 with only
    *-ıver* produced, and the framing of `code-switching-recognition` (Kurdish contact named
    neutrally, never as a deficit). Teaching notes per concept: `docs/curriculum/notes/tr.md`.
13. **Recognition-only index entries** (review O1, owner row): the index owner adds
    `strong-language-awareness` and `code-switching-recognition` to the tr recognition-only list
    in `docs/curriculum/README.md`, beside `colloquial-grammar-recognition` and
    `archaic-and-ottoman-forms-recognition`. Until then the engine would ask recall of them.
14. **Feed formats and per-concept counts** (review O2, D6): concept-tagged recall quick checks,
    Say-it lines and Talk/Text scene targets are engine work; until they exist only the lesson
    path proves tr concepts. Owner: whether bespoke per-concept counts are wanted beyond the six
    mastery profiles of `notes/tr.md`.
15. **FrequencyWords licence wording in the brief** (review O3): `docs/languages/tr.md` §2.1 row 8
    and S15 still say "code MIT" without "content (word lists) CC BY-SA 4.0".
16. **A1 load and level placements** (review O4, D4, D12): read the Ortak Metin level
    descriptors, the TYS specification, the Maarif programme and *Yedi İklim* A1–A2; decide on
    the future, *-sa*, *-ken* and *-(y)an* moving down, and on the re-levelling candidates
    `with-ile-la`, `apostrophe-proper-nouns`, `noun-compounds-si` and
    `demonstratives-bu-su-o` (ids unchanged), with pilot completion times for A1.
17. **Strong language before C1** (review O5, D7): confirm the feed rule (strong-tagged clips
    filtered until `strong-language-awareness` is unlocked; mild-tagged clips from B2 with a
    strength card; A1–B1 filter both), or ask for an earlier recognition-only concept.
18. **README index row** (review O6): `docs/curriculum/README.md` still gives tr as 224 concepts
    (64/41/43/34/25/17); the map now has 240 (65/47/49/36/26/17), 217 counted for level-up.
19. **Frequency primary and share-alike** (review O7): confirm FrequencyWords `tr_full`
    (processed, CC BY-SA 4.0 content) as the primary published source until the pool reaches
    ≥2M words, and case A (server-only ranks) or case B (bundled rank file under CC BY-SA 4.0);
    `frequency/tr.md`.
20. **Spoken sources** (review O8): METU written commercial terms for the Spoken Turkish Corpus;
    the Leipzig terms read in a browser; the UD Turkish-BOUN `.conllu` files for the lemma-split
    table.
21. **Unchecked [I] claims and no native review** (review O9, O12): suspended-affixation
    constraints; the register notes on the apology and attention formulas; the closed lists of
    vowel-dropping nouns, doubled-consonant loans and front-ending loans (to be taken from a
    dictionary when word cards are built). No native review exists: every Turkish label is [I],
    and none of the AI passes opened a reference grammar.
22. **TTS acceptance list** (review O10): build and run the 50-item list (place-name stress, the
    *mi* contour, *ğ*, the circumflex, geminates, compound stress, the [β]/[w] allophone of *v*)
    against any commercial voice before launch (`phonology/tr.md`, Speech technology notes).
23. **Formula labels** (review D5): the resolver kept *kolay gelsin*, *hesap lütfen*, *sen ne
    dersin?*, *doğru mu anladım?*, *bence öyle değil*, *rica etsem* and *verir misiniz?* as
    lexicalised formula labels. Owner (or the `can-do.md` owner): confirm that question formulas
    count as labels, not sentences.
24. **Migration additions, not seen by the reviewers** (review log M1–M3): **resolved.**
    Reviewer C checked `pluperfect-misti`, `confusable-verbs`, *-mış olacak* in
    `epistemic-modality`, the coverage rows, the Pitfalls lines written in the migration, the
    phonology tables and minimal pairs and the frequency file, and fixed what was wrong
    (`reviews/tr.md`, "Post-migration check (reviewer C)"). The check against Göksel and Kerslake
    stays with item 21.
25. **Generic Pitfalls lines** (review C9, owner row): 106 phrasing, register and vocabulary
    entries in `notes/tr.md` carry one of three generic Pitfalls lines written in the migration.
    They are true but name no concept-specific error or native language. Owner: whether
    per-concept lines are written before lesson content is authored for those ids.

---

## Sources

- Council of Europe (2020). *Common European Framework of Reference for Languages: Companion
  volume*. (Via `can-do.md`.)
- Göksel, A., & Kerslake, C. (2005). *Turkish: A Comprehensive Grammar*. Routledge. [I]
- Göksel, A., & Kerslake, C. *Turkish: An Essential Grammar*. Routledge. [I]
- Lewis, G. (2000). *Turkish Grammar*. Oxford University Press, 2nd ed. [I]
- Lewis, G. (1999). *The Turkish Language Reform: A Catastrophic Success*. Oxford University
  Press. [I]
- Kornfilt, J. (1997). *Turkish*. Routledge Descriptive Grammars. [I]
- Zimmer, K., & Orgun, O. (1992). Turkish. *Journal of the International Phonetic
  Association*, Illustrations of the IPA. [I; not opened. Its 1999 Handbook reprint is pp. 154–158 per [V Wikipedia Turkish phonology, en.wikipedia.org/wiki/Turkish_phonology, read 2026-12-09]; no readable copy was reachable on 2026-12-09]
- Türk Dil Kurumu. *Yazım Kılavuzu*, 27th edition (2012); 2023 reprint with updated index. TDK
  PDF: https://tdk.gov.tr/wp-content/uploads/2025/08/z_-kitaplik-_-Sukru-Haluk-Akalin.pdf [I,
  from a search result; not opened]; https://tdk.gov.tr [V responds]
- Unicode Character Database, SpecialCasing.txt (Turkish and Azeri conditional mappings for I,
  i and İ): https://www.unicode.org/Public/UCD/latest/ucd/SpecialCasing.txt [V, read 8 December
  2026; re-read 2026-12-09]
- Spoken Turkish Corpus (METU): https://std.metu.edu.tr/en [V STC site, std.metu.edu.tr/en, read 2026-12-09: non-commercial research use, signed User Agreement, no commercial use]
- Turkish National Corpus: https://www.tnc.org.tr [V responds; content I]
- Türkiye Maarif Vakfı programme, described in
  https://turkoloji.turkiyemaarif.org/uploads/2024/11/16436c12901a55.pdf [I, from a search
  result; not opened]
- Yunus Emre Enstitüsü / TÖMER, *Yabancı Dil Olarak Türkçe Öğretimi Ortak Metni*, and the TYS
  exam specification [I: named by reviewer A; not opened]
- Easy Turkish, *Slow News in Turkish: Gündem* (podcast):
  https://www.easy-languages.org/easy-turkish [I, from search results; not opened]
- Azure Speech language support (tr-TR not among the pronunciation-assessment locales):
  https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support [V, read
  8 December 2026; re-read 2026-12-09: 33 pronunciation-assessment locales, no tr-TR]
- FrequencyWords (code MIT; content, the word lists, CC BY-SA 4.0):
  https://github.com/hermitdave/FrequencyWords [V 9 Dec 2026, README License section: "MIT
  License for code. CC-by-sa-4.0 for content."]; share-alike consequence in
  `docs/curriculum/frequency/tr.md` (formerly notes §4)
- Internal: `docs/curriculum/can-do.md`; `docs/curriculum/hu.md` (structure, morphology and
  analyser approach); `docs/curriculum/es.md` and `docs/curriculum/de.md` (format);
  `docs/launch-languages.md` §1.2 and §3 (Turkish's first differing concepts);
  `docs/languages/tr.md`.

---

## Completeness checklist

The coverage block of `docs/languages/STANDARD.md` §3.4, checked by the acceptance suite (C2).
Built in the migration of 9 December 2026 from the old completeness table (`notes/tr.md` §1, as
both AI reviewers saw it) and this map. Every universal domain of STANDARD §3.3 has a row; all 103
shared ids of `can-do.md` §2 are in the map, so no `shared:` row is needed; the `specific` rows
account for the Turkish concepts that no domain names. Two concepts were added for this checklist
(`pluperfect-misti`, domain `g-anteriority-past`; `confusable-verbs`, domain
`v-confusable-verbs`) and one re-described (`epistemic-modality`, domain
`g-future-anteriority`); see the header and `reviews/tr.md`, "Post-review changes (migration)".
Two domains start above their latest level and carry `late:` reasons (`g-reflexive-middle`,
`g-relative-basic`).

```coverage
g-nominal-classification | no-gender-and-o | No grammatical gender and no noun classes; o is he, she and it [I]
g-determiners-definiteness | no-definite-article-bir, accusative-specific-object | No definite article; bir is a and one; a specific object is marked by the accusative instead [I]
g-number | plural-lar-ler, ordinals-distributives-tane | -lar/-ler; nouns stay singular after numerals, çok and birkaç; tane as a counter [I]
g-personal-reference | personal-pronouns-and-drop, personal-endings-copula, pronoun-case-forms | Pro-drop: person is in the verb or copula ending; pronouns for contrast; case forms of the pronouns at A2 [I]
g-present-nonpast | present-continuous-iyor, aorist-ir-ar, formal-continuous-makta | -iyor for now and these days (A1), the aorist for habits and offers (A2), -makta in formal writing (B2) [I]
g-core-irregular-verbs | personal-endings-copula, having-benim-var, aorist-ir-ar, light-verbs-etmek-olmak | Turkish verbs are regular: be is the copula endings, have is var with a possessive, and the irregular part is the closed set of aorist -ir verbs (A2) plus de- and ye-, whose stem vowel rises before y-initial endings (diyecek, yiyecek; diyor and yiyor follow the regular -iyor narrowing) [I]
g-copula-existential | personal-endings-copula, var-and-yok, copula-past-ydi, olmak-as-be | Zero copula in the third person present; person endings as copula; var and yok for existence; olmak outside the present [I]
g-possession | possessive-suffixes, genitive-possessive-construction, having-benim-var, ki-adjective-suffix | Possessive endings and the genitive-possessive pair; have is a possessed noun with var or yok [I]
g-negation-basic | verb-negation-and-degil, var-and-yok | -ma/-me in the verb, değil after nouns and adjectives, yok for there is not [I]
g-questions-basic | question-particle-mi, question-words, question-particle-with-tenses | The particle mi for yes/no questions; question words before the verb [I]
g-modification-basic | common-adjectives, no-gender-and-o | Adjectives precede the noun and never agree; predicative adjectives take the copula endings [I]
g-space-basic | locative-da, dative-a, ablative-dan, spatial-nouns-ust-alt, demonstratives-bu-su-o | Location and direction are case endings (at, to, from), then location nouns at A2 [I]
g-modality-basic | want-istemek-infinitive, need-lazim-gerek, ability-abil, necessity-mali-lazim | istemek and lazım as chunks at A1; -abil (can) and -malı (must) at A2 [I]
g-future-near | present-continuous-iyor, want-istemek-infinitive, future-acak | At A1 plans use istemek and -iyor, which also covers an arranged near future (notes, future-acak pitfalls); the -(y)acak future proper is A2 (judgement call 2) [I]
g-past-core | simple-past-di, reported-past-mis | -dı at late A1 for what you did; -mış at A2 for what you heard or found out [I]
g-past-aspect | past-continuous-iyordu, aorist-ir-ar, reported-past-mis, aspectual-and-modal-nuance | -iyordu for background and used to; the aorist past for habits; -dı against -mış is evidential, not aspectual [I]
g-future-simple | future-acak, future-in-past-acakti | -(y)acak/-(y)ecek with softening; -acaktı for plans that did not happen [I]
g-object-reference | accusative-specific-object, pronoun-case-forms | Object pronouns are ordinary pronouns in the accusative or dative; the object ending marks specific objects [I]
g-reflexive-middle | reflexive-reciprocal | late: kendi and the -ın and -ış verbs come at B1 with the other voice suffixes (passive, causative); the frequent reflexive verbs are met earlier as vocabulary *(judgement)* [I]
g-imperative | imperative-and-in, third-person-imperative-sin | Bare stem and -(y)ın with negative -ma at A1; third-person -sın, written -(y)ınız and urging -sana at A2 [I]
g-comparison | comparative-superlative | daha with the ablative, en, and equality with kadar and gibi [I]
g-adverbs | adverbs-and-ca | -ca/-çe and olarak; most adjectives work as adverbs unchanged [I]
g-time-relations | duration-dir-and-dan-beri, postpositions-case-governed, present-continuous-iyor | -dır and -dan beri for for and since, önce for ago, -dan sonra; in progress is the -iyor present [I]
g-deixis | demonstratives-bu-su-o | Three-way bu, şu, o with burada, şurada, orada [I]
g-quantity | ordinals-distributives-tane, plural-lar-ler, indefinite-pronouns | Ordinals, distributives, tane, yarım and yüzde; çok, az, birkaç with a singular noun; bazı and her [I]
g-relative-basic | subject-relative-an, object-relative-dik | late: Turkish relatives are prenominal participles built from possessive and case endings, so they start at B1 once those are secure (map B1 placement; judgement call 2 lists -(y)an as a candidate for A2) *(judgement)* [I]
g-necessity-obligation | need-lazim-gerek, necessity-mali-lazim | lazım and gerek as chunks at A1; -malı, -mam lazım and -mak zorunda at A2 [I]
g-word-order-clauses | sov-word-order, post-verbal-elements, marked-word-order, subject-relative-an, nominal-complements-dik-ma, stylistic-word-order | Verb-final in main and subordinate clauses; focus right before the verb; subordinate clauses are participles and verbal nouns placed before what they modify; words after the verb in speech [I]
g-case-system | locative-da, dative-a, ablative-dan, accusative-specific-object, genitive-possessive-construction, with-ile-la, case-governing-verbs | Six cases (nominative, accusative, dative, locative, ablative, genitive) plus instrumental -(y)la, all at A1; verbs that govern a case at A2 [I]
g-conditional-hypothesis | conditional-sa, unreal-conditional | Aorist + -sa for real conditions; bare -sa for hypotheses and wishes; -saydı for unreal ones [I]
g-mood-intro | optative-alim, third-person-imperative-sin, conditional-sa, nominal-complements-dik-ma | No separate subjunctive paradigm in the Romance sense: the optative -(y)alım and -sın, the wish -sa, and -masını clauses after verbs of wanting and asking do its work [I]
g-anteriority-past | pluperfect-misti | Added in the migration: -mıştı for the past before the past [I]
g-pronoun-system-extended | pronoun-case-forms, ki-adjective-suffix, question-words, demonstratives-bu-su-o, reflexive-reciprocal, indefinite-pronouns | benimki-type possessive pronouns with -ki, case forms of demonstratives and question words, kendi [I]
g-relative-extended | object-relative-dik, complex-participles, participle-case-chains | -dık plus possessive for every non-subject relative, -acağı for the future, participles with case endings [I]
g-nonfinite-basic | want-istemek-infinitive, personal-verbal-noun-ma, purpose-mak-icin, converbs-ip-arak | -mak infinitive, -ma verbal noun, -mak için and the converbs -(y)ıp, -(y)arak, -madan [I]
g-reported-speech-basic | ki-conjunction-and-diye, nominal-complements-dik-ma | diye and ki for quotes in speech; -dığını after verbs of saying [I]
g-negation-extended | hic-and-negative-pronouns, paired-conjunctions | Negative concord with hiç, kimse, hiçbir and a negative verb; ne … ne with a positive verb [I]
g-passive | passive-il-in, stacked-voice | -ıl, -ın after l, -n after vowels; stacked with the causative at B2 [I]
g-counterfactual-past | unreal-conditional, epistemic-modality | -saydı with the aorist past -ırdı, and -mış olsaydı [I]
g-mood-full | nominal-complements-dik-ma, epistemic-modality, evidential-imis, aspectual-and-modal-nuance | The fact (-dığını) versus wish (-masını) choice, evidential -mış and -mış olmalı type stacks [I]
g-reported-speech-full | reported-speech-in-news, indirect-questions, ki-conjunction-and-diye | Reporting verbs and nominal reporting in news; embedded questions with -ıp -madığını; no tense shift [I]
g-future-anteriority | epistemic-modality, temporal-clauses | -mış olacak for will have done (added to epistemic-modality in the migration); time clauses with -ınca and -dıktan sonra carry no future mark [I]
g-causative | causative, stacked-voice | -dır, -t, -ır, -ar causatives and stacked voice [I]
g-information-structure | sov-word-order, focus-stress, focus-particles-bile-de-ise, marked-word-order, post-verbal-elements | Preverbal focus, ise as contrastive topic, post-verbal background; pseudo-clefts with -an plus -dır under complex-participles [I]
g-nonfinite-advanced | complex-participles, advanced-converbs, participle-case-chains | Participles with case endings and the full converb set [I]
g-indefinites | indefinite-pronouns, hic-and-negative-pronouns | biri, bir şey, bazı, her, herkes, hiçbir [I]
g-literary-forms | legal-and-official-style, literary-and-journalistic-register, archaic-and-ottoman-forms-recognition | Official and literary written forms at C1; late Ottoman and early Republican forms recognition only at C2 [I]
g-sequence-of-tenses | nominal-complements-dik-ma, ki-conjunction-and-diye, complex-sentence-architecture | Turkish has no tense shift: nominalised clauses keep only non-future -dık against future -acak, and quotes keep the original tense [I]
g-formal-syntax | nominal-style-news, legal-and-official-style, formal-continuous-makta | Nominalised clause stacks, -makta and the conditional formulas of laws [I]
g-aspectual-periphrases | compound-verbs-iver-adur, aspectual-and-modal-nuance | Helper-verb compounds -ıver, -adur, -akal, -ayaz [I]
g-nominal-style | nominal-style-news, legal-and-official-style, complex-sentence-architecture | Nominal style of news and law from B2 [I]
p-segmental-inventory | eight-vowels, dotless-i, front-rounded-vowels, soft-g, double-consonants, loanword-pronunciation | Eight vowels including ı, ö, ü; ğ; geminates (phonology/tr.md) [I]
p-sound-spelling | c-c-s-letters, soft-g, circumflex-and-loan-vowel-length, dotless-i | Near one letter, one sound; the reading traps c, ç, ş, ğ and the circumflex [I]
p-alphabet-script | alphabet-and-spelling-aloud, typing-turkish-letters | Latin alphabet of 29 letters; no script track; typing ı and İ [I]
p-prosody-word | word-stress-and-exceptions, stress-shifting-suffixes, circumflex-and-loan-vowel-length | Mostly final stress with exceptions and unstressable endings; no tone; length only in loans and after ğ [I]
p-intonation | question-intonation, focus-stress, intonation-patterns, expressive-intonation, prosody-for-precision | The mi question with its peak before mi; falling statements; preverbal focus [I]
p-connected-speech | spoken-turkish-reductions, connected-speech-reductions, reading-aloud-fluency | -iyo, bi, contracted futures and the assimilations [I]
p-varieties | regional-pronunciation-recognition, dialect-pronunciation, regional-accents | Black Sea, Eastern, Aegean, Cypriot, Balkan and diaspora accents recognised, never marked wrong [I]
r-address-system | sen-vs-siz, hanim-bey-titles, fictive-kin-address | sen and siz; given name plus Hanım or Bey; abi, abla, hocam [I]
r-spoken-vs-written | spoken-vs-written-turkish, informal-messages, spoken-turkish-reductions | Spoken forms, ASCII chat and words after the verb against the written norm [I]
r-register-levels | formal-register, indirect-politeness, professional-writing-register, media-register, register-switching | From casual chat to formal letters and media register [I]
r-informal-and-youth | everyday-colloquial-turkish, everyday-slang-and-loans, colloquial-lexicon, strong-language-awareness | Slang and casual forms; strong language recognition only [I]
v-variety-and-borrowing | loanword-doublets, everyday-slang-and-loans, dialect-awareness, code-switching-recognition, social-meaning-of-variation | Arabic- and Persian-origin doublets beside reform words, English loans, regional words, code-switching [I]
v-confusable-verbs | confusable-verbs, false-friends | Added in the migration: confusable-verbs (bilmek and tanımak, getirmek and götürmek, ayrılmak and bırakmak) [I]
v-institutional-lexicon | everyday-admin-vocab, official-turkish, legal-and-official-style | The e-government portal, forms, official letters and law [I]
specific | e-type-vowel-harmony, i-type-vowel-harmony, suffix-consonant-alternation, buffer-consonants, consonant-softening | Vowel harmony and the consonant changes at morpheme boundaries that choose every ending, with the lexical stem changes carried on the word card (interim language-specific needs)
specific | noun-compounds-si, productive-suffixes-ci-li-siz-lik, verb-derivation, noun-adjective-derivation, diminutives-cik, reduplication | Word formation: possessive compounds, productive derivation, diminutives and reduplication (interim G26, V3)
specific | apostrophe-proper-nouns, orthography-and-norm-points | TDK spelling points: the apostrophe on names, digits and abbreviations; words written apart or joined (interim S1)
specific | coordinating-conjunctions, reason-clauses, concessive-clauses, discourse-particles | Coordination, reason and concession clauses and discourse particles (interim G17, G18, G27); no universal domain names them
specific | possibility-abilir-and-dir | Possibility with -abilir and probability with -dır (interim G12, G23)
specific | suspended-affixation, colloquial-grammar-recognition | One ending for several conjuncts, and fast casual grammar for recognition (interim G28, R2)
specific | telling-what-you-did, situational-formulas, holidays-and-religious-expressions | Narrating with the -dı past, the formulas of the moment with their replies, and the holiday and religious vocabulary of everyday life (interim V4)
```

### Interim completeness table (old `notes/tr.md` §1, as reviewed; kept for the record)

The interim checklist of `notes/README.md` §5 (G1–G30, P1–P6, V1–V4, R1–R4, S1–S3). It is superseded by the coverage block above and kept so that no content of the reviewed table is lost. "Added" marks a concept added to the map in this session
(revision note in the map header). "Re-described" marks a description widened in this session.

#### Grammar (G)

| # | Area | Covered by | Note |
|---|---|---|---|
| G1 | Identity, description, existence, location | `personal-endings-copula`, `var-and-yok`, `having-benim-var`, `locative-da`, `copula-past-ydi`, `possibility-abilir-and-dir`, added: `olmak-as-be` | Zero copula in the present third person; the person endings are the copula; *olmak* supplies "be" in the future, infinitive, aorist, imperative and necessity and had no home before |
| G2 | Nominal marking | `no-gender-and-o`, `no-definite-article-bir`, `plural-lar-ler`, `locative-da`, `dative-a`, `ablative-dan`, `accusative-specific-object`, `genitive-possessive-construction`, `with-ile-la`, `possessive-suffixes`, `noun-compounds-si`, `pronoun-case-forms` | No gender, no definite article; six cases (nominative, accusative, dative, locative, ablative, genitive) plus the instrumental/comitative *-(y)la*; definiteness of objects marked by the accusative; no classifiers (but *tane*, see G14) |
| G3 | Pronouns, pro-drop | `personal-pronouns-and-drop`, `demonstratives-bu-su-o`, `pronoun-case-forms`, `possessive-suffixes`, `ki-adjective-suffix` (*benimki*), `reflexive-reciprocal`, `indefinite-pronouns`, `hic-and-negative-pronouns` | Pro-drop is the norm |
| G4 | Verb agreement, person marking | `personal-endings-copula`, `present-continuous-iyor`, `simple-past-di`, `conditional-sa`, `imperative-and-in`, `optative-alim` | Four person-ending sets (copula type, *-dı*/*-sa* type, imperative, optative) are taught with the tense that carries them; optional third-plural *-lar* in the notes of `personal-endings-copula` |
| G5 | Present | `present-continuous-iyor`, `aorist-ir-ar`, `formal-continuous-makta` | |
| G6 | Past | `simple-past-di`, `reported-past-mis`, `past-continuous-iyordu`, `copula-past-ydi` | |
| G7 | Future, intention | `future-acak`, `future-in-past-acakti`, `want-istemek-infinitive`, `optative-alim` | |
| G8 | Aspect | `present-continuous-iyor`, `aorist-ir-ar`, `past-continuous-iyordu`, `reported-past-mis` (resultative), `formal-continuous-makta`, `aspectual-and-modal-nuance`, added: `compound-verbs-iver-adur` | The helper-verb compounds (*-ıver*, *-adur*, *-akal*, *-ayaz*) were missing |
| G9 | Negation | `verb-negation-and-degil`, `var-and-yok`, `hic-and-negative-pronouns`, `ability-abil` (*-ama*), `aorist-ir-ar` (*-maz*) | Negative concord with *hiç*, *kimse*, *hiçbir* |
| G10 | Questions | `question-particle-mi`, `question-words`, `question-particle-with-tenses` (re-described: tag *değil mi?*; resolver: alternative questions with two *mi*, *yoksa*), `question-intonation`, added: `indirect-questions` | |
| G11 | Imperatives, requests, prohibitions, hortatives | `imperative-and-in` (resolver: negative *-ma/-me* for *sen* and *siz* at A1), `optative-alim`, `polite-requests` (resolver: apologies), added: `third-person-imperative-sin` | Third-person *-sın* (the source of *olsun*, *kolay gelsin*), the written *-(y)ınız* and the urging *-sana/-sene* were missing; prohibitions now sit in the A1 imperative |
| G12 | Modality | `want-istemek-infinitive`, `need-lazim-gerek`, `ability-abil`, `necessity-mali-lazim` (re-described: *-mak zorunda*), `possibility-abilir-and-dir`, `epistemic-modality`, `indirect-politeness` | Permission through *-abilir miyim?* and *-sa olur mu?* in `polite-requests` and `indirect-politeness` |
| G13 | Comparison | `comparative-superlative` (re-described: equality with *kadar* and *gibi*), `postpositions-case-governed` | |
| G14 | Quantity | `numbers-time`, `plural-lar-ler`, `indefinite-pronouns` (*bazı*, *birkaç*), added: `ordinals-distributives-tane` | Ordinals, distributives, *tane*, *yarım* and *yüzde* were missing |
| G15 | Space, motion, direction | `locative-da`, `dative-a`, `ablative-dan`, `spatial-nouns-ust-alt`, `case-governing-verbs`, `directions-vocab`, `demonstratives-bu-su-o` (*burada*, *buraya*, *buradan*) | Direction lives in the case endings |
| G16 | Time | `numbers-time`, `days-months-seasons`, `locative-da` (clock time), `postpositions-case-governed` (*-dan sonra*, *-dan önce*), `temporal-clauses`, added: `duration-dir-and-dan-beri` | Duration *-dır*, *-dan beri*, *önce* (ago) and frequency words were missing |
| G17 | Coordination | `coordinating-conjunctions`, `everyday-connectors`, `converbs-ip-arak`, added: `paired-conjunctions` | *hem … hem*, *ne … ne*, *ya … ya* were missing |
| G18 | Adverbial subordination | `purpose-mak-icin` (re-described: *-ması için*), `converbs-ip-arak`, `temporal-clauses` (resolver: *-(y)ana kadar*, *-(y)ıncaya kadar* for until), `reason-clauses`, `concessive-clauses`, `advanced-converbs` (resolver: *-acağına*, *-mak yerine* for instead of), `participle-case-chains`, `ki-conjunction-and-diye` (*öyle ki* for result) | |
| G19 | Relative clauses | `subject-relative-an`, `object-relative-dik`, `complex-participles`, `participle-case-chains` | No relative pronoun; prenominal participles |
| G20 | Complement clauses, reported speech, indirect questions | `nominal-complements-dik-ma`, `ki-conjunction-and-diye`, `reported-speech-in-news`, added: `indirect-questions` | Embedded questions (*-ıp -madığını*, a question word plus *-dığını*) had no home |
| G21 | Conditionals | `conditional-sa`, `unreal-conditional`, `epistemic-modality` (*-mış olsaydı*), `concessive-clauses` (*-sa da*) | |
| G22 | Voice, valency | `passive-il-in`, `causative`, `reflexive-reciprocal`, `stacked-voice`, `verb-derivation` | No applicative (N/A) |
| G23 | Mood, evidentiality | `optative-alim`, `third-person-imperative-sin`, `unreal-conditional` (*keşke*), `reported-past-mis`, `evidential-imis`, `reported-speech-in-news`, `possibility-abilir-and-dir` (*-dır*), `epistemic-modality` | Evidential *-mış* is grammatical in Turkish and taught at A2 and B1 |
| G24 | Non-finite forms | `want-istemek-infinitive` (*-mak*), `personal-verbal-noun-ma`, `noun-adjective-derivation` (re-described: *-(y)ış*), `subject-relative-an`, `object-relative-dik`, `converbs-ip-arak`, `advanced-converbs`, `compound-verbs-iver-adur` | No serial verbs (N/A); converbs do that work |
| G25 | Information structure | `sov-word-order`, `focus-stress`, `post-verbal-elements`, `marked-word-order`, `stylistic-word-order`, added: `focus-particles-bile-de-ise` | Preverbal focus; *ise* as contrastive topic; no clefts in the English sense (pseudo-clefts with *-an* plus *-dır* noted under `complex-participles`) |
| G26 | Word formation | `noun-compounds-si`, `productive-suffixes-ci-li-siz-lik`, `adverbs-and-ca`, `reduplication`, `verb-derivation`, `noun-adjective-derivation`, `word-building`, added: `diminutives-cik` | Diminutive and endearment *-cık*, *-cağız*, *-cığım* were missing |
| G27 | Discourse particles | `discourse-particles`, `spoken-fillers`, `focus-particles-bile-de-ise`, `fine-modification` | Sentence-final *ya*, *işte*, *be*, *ki* under `discourse-particles` (map description now names *be* and *ki* too) |
| G28 | Ellipsis, cohesion | `personal-pronouns-and-drop`, `post-verbal-elements`, `written-cohesion`, `complex-sentence-architecture`, added: `suspended-affixation` | Suspended affixation (one ending for several conjuncts) is a Turkish cohesion device |
| G29 | Honorifics, politeness morphology | `sen-vs-siz`, `imperative-and-in` (*-(y)ın*), `third-person-imperative-sin` (*-(y)ınız*), `polite-requests`, `hanim-bey-titles`, `fictive-kin-address`, `indirect-politeness` | Grammaticalised as second-person plural address and the plural imperative |
| G30 | Literary, archaic, formal-written | `archaic-and-ottoman-forms-recognition`, `legal-and-official-style`, `formal-continuous-makta`, `literary-and-journalistic-register`, `rare-and-literary-lexicon` | Recognition only for the Ottoman-era forms |

#### Pronunciation (P)

| # | Area | Covered by |
|---|---|---|
| P1 | Inventory, hard contrasts | `eight-vowels`, `dotless-i`, `front-rounded-vowels`, `soft-g`, `c-c-s-letters`, `loanword-pronunciation`, added: `double-consonants` |
| P2 | Stress, length, tone | `word-stress-and-exceptions`, `stress-shifting-suffixes`, `focus-stress`, `circumflex-and-loan-vowel-length`, `soft-g` (lengthening), `double-consonants`; no tone (N/A) |
| P3 | Connected speech | `spoken-turkish-reductions`, `connected-speech-reductions` (re-described: names the assimilations) |
| P4 | Intonation | `question-intonation`, `focus-stress`, `intonation-patterns`, `expressive-intonation`, `prosody-for-precision` |
| P5 | Script–sound, reading aloud | `alphabet-and-spelling-aloud`, `c-c-s-letters`, `dotless-i`, `soft-g`, `reading-aloud-fluency` |
| P6 | Regional accents | `regional-pronunciation-recognition`, `dialect-pronunciation`, `regional-accents` |

#### Vocabulary (V)

| # | Area | Covered by |
|---|---|---|
| V1 | Shared ids of `can-do.md` §2 | All 103 present [V computed: every shared id in `can-do.md` §2 found in the implementation list in this session] |
| V2 | Cumulative lemma targets | Map, "Vocabulary targets per level" (~1,000 / 2,000 / 3,000 / 5,000 / 8,000+ / 12,000+); rank bands in `frequency/tr.md` |
| V3 | Word formation, collocation | `productive-suffixes-ci-li-siz-lik`, `light-verbs-etmek-olmak`, `verb-derivation`, `noun-adjective-derivation`, `word-building`, `verb-noun-collocations`, `diminutives-cik`, `loanword-doublets` |
| V4 | Culture-bound vocabulary | `family-vocab` (maternal and paternal kin terms), `fictive-kin-address`, `situational-formulas`, `food-drink-vocab`, added: `holidays-and-religious-expressions` |

#### Register (R)

| # | Area | Covered by |
|---|---|---|
| R1 | Address, politeness | `sen-vs-siz`, `hanim-bey-titles`, `fictive-kin-address`, `greetings-politeness` (resolver: *pardon*, *affedersiniz*, *efendim*), `polite-requests` (resolver: *özür dilerim*, *kusura bakma/bakmayın* and replies), `formal-register`, `indirect-politeness` |
| R2 | Spoken vs written, online | `spoken-turkish-reductions`, `informal-messages`, `spoken-vs-written-turkish`, `everyday-colloquial-turkish`, `online-tone-and-register` |
| R3 | Varieties, code-switching | `regional-pronunciation-recognition`, `dialect-awareness`, `social-meaning-of-variation`, `loanword-doublets`, added: `code-switching-recognition` |
| R4 | Strong language, taboo | `strong-language-awareness` (C1, recognition only; re-described by the resolver to cover pejorative group labels and taboo reference). **Feed rule:** clips tagged strong are filtered until this concept is unlocked; A1–B1 feeds also filter clips tagged mild; from B2, clips tagged mild pass with a strength card. Whether an earlier recognition concept is wanted stays an owner question (`reviews/tr.md`, owner row O5) |

#### Script and orthography (S)

| # | Area | Covered by |
|---|---|---|
| S1 | Orthography | `alphabet-and-spelling-aloud`, `dotless-i`, `apostrophe-proper-nouns` (resolver: digits, abbreviations, no apostrophe before derivational suffixes), `coordinating-conjunctions` (*de/da* apart), `question-particle-mi` (*mi* apart), `circumflex-and-loan-vowel-length`, `orthography-and-norm-points`; Latin script, no script track |
| S2 | Typing and input | added: `typing-turkish-letters`; ASCII chat in `informal-messages` |
| S3 | Reading aids and fading | N/A as a concept: the spelling is close to phonemic. The aids are UI, not concepts *(judgement)*: (1) **suffix-boundary display** in tap-to-learn (stem and endings coloured) shown on every word at A1, on new or long chains only at A2–B1, on tap only from B2; (2) a stress mark on the exceptions of `word-stress-and-exceptions` (place names, loans, unstressable endings), faded by B1 (`phonology/tr.md`) |

#### Language-specific needs beyond the checklist

| Need | Concept ids |
|---|---|
| Vowel harmony (two-way and four-way) choosing every ending | `e-type-vowel-harmony`, `i-type-vowel-harmony` |
| Consonant changes at morpheme boundaries, and lexical stem changes (dropped vowels, doubled consonants, loans with front endings) | `suffix-consonant-alternation`, `buffer-consonants`, `consonant-softening`, `e-type-vowel-harmony`, `i-type-vowel-harmony` |
| Suffix chains in a fixed order, taught as chunks first | `present-continuous-iyor`, `question-particle-with-tenses`, `stacked-voice`, `suspended-affixation` |
| Specific-object marking (differential object marking) | `accusative-specific-object` |
| *have* without a verb | `var-and-yok`, `having-benim-var` |
| Evidential *-mış* | `reported-past-mis`, `evidential-imis`, `reported-speech-in-news`, `epistemic-modality` |
| Participle-based relatives and nominal clauses | `subject-relative-an`, `object-relative-dik`, `nominal-complements-dik-ma`, `participle-case-chains`, `indirect-questions` |
| Converbs in place of conjunctions | `converbs-ip-arak`, `temporal-clauses`, `advanced-converbs` |
| Helper-verb compounds | `compound-verbs-iver-adur` |
| Reduplication, *m*-doubling, intensive prefixes | `reduplication` |
| Words after the verb in speech | `post-verbal-elements` |
| Dotted and dotless *i* in casing, grading and typing | `dotless-i`, `typing-turkish-letters`, `alphabet-and-spelling-aloud` |
| Formulas of the moment and fictive kin address | `situational-formulas`, `fictive-kin-address`, `holidays-and-religious-expressions` |
| Arabic- and Persian-origin doublets and the language reform | `loanword-doublets`, `academic-lexicon`, `archaic-and-ottoman-forms-recognition`, `social-meaning-of-variation` |
| Nominal style of news and law | `nominal-style-news`, `formal-continuous-makta`, `legal-and-official-style` |

---

## Implementation list

One `concepts` block per level, in the format of `can-do.md` §4 (id, display name, category,
level, prerequisites, can-do ids, description). Validated with
`python3 docs/curriculum/validate.py docs/curriculum/tr.md`. The bundle is loaded by language
code (`lingala-pilot.md` §2.1); it is not appended to the French `ConceptTaxonomy.swift`.

### A1 (65 concepts)

```concepts
no-gender-and-o | No gender; o for he, she and it | grammar | A1 | - | cando.a1.grammar | Turkish has no grammatical gender; o covers he, she and it, onlar they; nouns and adjectives never change for gender
no-definite-article-bir | No word for the; bir for a | grammar | A1 | no-gender-and-o | cando.a1.grammar | There is no definite article; bir works as a and one, and a specific object is shown by the accusative ending instead
personal-pronouns-and-drop | Pronouns and pronoun drop | grammar | A1 | no-gender-and-o | cando.a1.grammar, cando.a1.speaking | ben, sen, o, biz, siz, onlar; the ending already shows the person, so subject pronouns appear only for emphasis or contrast
e-type-vowel-harmony | Two-way vowel harmony (a or e) | grammar | A1 | - | cando.a1.grammar, cando.a1.reading | Endings with a or e follow the last vowel of the word: a after a, ı, o, u and e after e, i, ö, ü (-lar/-ler, -da/-de); a closed set of loans ending in a palatal l, k or t takes front-vowel endings (saat and saatler, rol and roller), carried on the word card
i-type-vowel-harmony | Four-way vowel harmony (ı, i, u, ü) | grammar | A1 | e-type-vowel-harmony | cando.a1.grammar | Endings with a high vowel choose ı, i, u or ü by the backness and rounding of the last vowel (-ı/-i/-u/-ü, mı/mi/mu/mü); the loans with a palatal l, k or t take front endings here too (saati, rolü, golü)
suffix-consonant-alternation | d or t, c or ç at the start of endings | grammar | A1 | e-type-vowel-harmony | cando.a1.grammar | After a voiceless consonant (f, s, t, k, ç, ş, h, p) endings start with t or ç instead of d or c (-da/-ta, -cı/-çı); Turkish schools teach the set as fıstıkçı şahap
buffer-consonants | Buffer y, s and n | grammar | A1 | i-type-vowel-harmony | cando.a1.grammar | y between two vowels (arabayı), s in the third-person possessive after a vowel (arabası), n before a case ending after that possessive (arabasında) and in onun, onu
consonant-softening | Stem changes: softening, dropped vowels, doubling | grammar | A1 | buffer-consonants, everyday-vocab | cando.a1.grammar, cando.a1.reading | Many words ending in p, ç, t, k change to b, c, d, ğ before an ending that starts with a vowel (kitap and kitabı, çocuk and çocuğu, ağaç and ağacı), and nk becomes ng (renk and rengi); most one-syllable words do not (top and topu). Two more stem changes are lexical and carried on the word card: a closed list of two-syllable nouns drops its second vowel (isim and ismi, ağız and ağzı, burun and burnu, oğul and oğlu, şehir and şehri), and some Arabic loans double the final consonant (hak and hakkı, his and hissi, af and affı)
personal-endings-copula | to be as person endings | grammar | A1 | personal-pronouns-and-drop, i-type-vowel-harmony | cando.a1.grammar, cando.a1.speaking | -(y)ım, -sın, no ending, -(y)ız, -sınız, -lar on nouns and adjectives (öğrenciyim, yorgunum); there is no separate verb to be in the present
plural-lar-ler | Plural -lar/-ler, and none after numbers | grammar | A1 | e-type-vowel-harmony | cando.a1.grammar | -lar/-ler; a noun after a number or after çok or birkaç stays singular (iki kitap)
var-and-yok | var and yok | grammar | A1 | no-definite-article-bir | cando.a1.grammar, cando.a1.interaction | var for there is and yok for there is not, among the most frequent words of everyday exchanges (the frame X var mı? for asking what is available)
possessive-suffixes | Possessive endings | grammar | A1 | i-type-vowel-harmony, buffer-consonants | cando.a1.grammar, cando.a1.speaking | -(ı)m, -(ı)n, -(s)ı, -(ı)mız, -(ı)nız, -ları for my, your, his or her, our (evim, evin, evi); used constantly in speech
genitive-possessive-construction | Owner with -(n)ın, owned with a possessive | grammar | A1 | possessive-suffixes | cando.a1.grammar | The owner takes -(n)ın and the owned thing a possessive ending (Ali'nin arabası, benim adım); benim and senin as chunks
noun-compounds-si | Noun compounds with -(s)ı | grammar | A1 | possessive-suffixes | cando.a1.grammar, cando.a1.reading | Two nouns with a possessive ending on the second and no genitive on the first (Türk kahvesi, otobüs durağı), everywhere on signs and menus
having-benim-var | Having: (benim) ... var | grammar | A1 | var-and-yok, genitive-possessive-construction | cando.a1.grammar, cando.a1.speaking | There is no everyday verb for have: a possessed noun with var or yok, with benim, senin and so on added only for emphasis
present-continuous-iyor | The -iyor present | grammar | A1 | personal-pronouns-and-drop, i-type-vowel-harmony | cando.a1.grammar, cando.a1.speaking | -(ı)yor plus person endings (geliyorum, yapıyorsun) for now and for what you do these days, the most frequent tense in speech; a stem-final a or e narrows before it (bekliyor, anlıyor)
verb-negation-and-degil | Negative -ma/-me and değil | grammar | A1 | present-continuous-iyor, personal-endings-copula | cando.a1.grammar, cando.a1.interaction | -ma/-me inside the verb (gelmiyorum) and değil after nouns and adjectives (öğrenci değilim)
question-particle-mi | The question particle mi | grammar | A1 | i-type-vowel-harmony, present-continuous-iyor | cando.a1.interaction, cando.a1.grammar | mı/mi/mu/mü written as a separate word after the word asked about, carrying the person ending in some tenses (geliyor musun?, öğrenci misin?)
question-words | Question words | grammar | A1 | present-continuous-iyor | cando.a1.interaction | ne, kim, nerede, nereye, nereden, ne zaman, nasıl, kaç, ne kadar, neden and niye, hangi; the question word usually sits right before the verb
sov-word-order | Verb last; focus before the verb | grammar | A1 | question-words | cando.a1.grammar, cando.a1.speaking | Subject, object, verb; the new or stressed information goes directly before the verb, the slot where question words also go
locative-da | -da/-de: in, at, on | grammar | A1 | suffix-consonant-alternation | cando.a1.grammar, cando.a1.speaking | -da/-de/-ta/-te for place (evde, okulda, İstanbul'da) and clock time (saat beşte)
dative-a | -a/-e: to | grammar | A1 | buffer-consonants | cando.a1.grammar, cando.a1.speaking | -(y)a/-(y)e for going to (eve, okula, İstanbul'a) and for the person you give or say something to
ablative-dan | -dan/-den: from | grammar | A1 | suffix-consonant-alternation | cando.a1.grammar | -dan/-den/-tan/-ten for from (evden, Türkiye'den) and, later, for than
accusative-specific-object | Object ending -ı for a specific object | grammar | A1 | i-type-vowel-harmony, buffer-consonants, no-definite-article-bir | cando.a1.grammar | -(y)ı/-i/-u/-ü only when the object is specific (known, named, a pronoun or possessed); a bare object right before the verb is non-specific (kitabı versus kitap as objects); the central object concept of Turkish
with-ile-la | With: ile and -la/-le | grammar | A1 | e-type-vowel-harmony, buffer-consonants | cando.a1.grammar | ile, usually attached as -(y)la/-(y)le, for with and by (arkadaşımla, otobüsle)
demonstratives-bu-su-o | bu, şu, o | grammar | A1 | no-gender-and-o | cando.a1.grammar | Three-way demonstratives (near, pointed at, far), burada, şurada, orada, and the n in their forms (bunu, şunu, onu)
apostrophe-proper-nouns | Apostrophe before endings on names | grammar | A1 | locative-da | cando.a1.writing | An apostrophe before inflectional endings on proper names (Ankara'da, Ayşe'nin), on numbers written in digits (5'te, 1923'te) and on abbreviations (PTT'ye); none before derivational suffixes on names (İstanbullu, Türkçe, Türkleşmek); endings on abbreviations harmonise with the spoken letter names (TDK'ye); common nouns never take one
want-istemek-infinitive | istiyorum and the -mak infinitive | grammar | A1 | present-continuous-iyor | cando.a1.grammar, cando.a1.interaction | istemek with a noun (accusative if specific) or with a -mak/-mek infinitive
simple-past-di | Past -dı | grammar | A1 | present-continuous-iyor, suffix-consonant-alternation | cando.a1.grammar, cando.a1.speaking | -dı with its harmony and t forms plus the short person endings (geldim, gittin, oldu); fully regular and taught at late A1 for telling what you did
imperative-and-in | Commands: gel, gelin | grammar | A1 | i-type-vowel-harmony | cando.a1.grammar, cando.a1.listening | The bare stem for sen (gel, bak, dur) and -(y)ın for siz and politeness (gelin, buyurun), with lütfen; the negative with -ma/-me for both (gelme, gelmeyin), for don't in instructions and signs
coordinating-conjunctions | ve, ama, ya da, and de for also | grammar | A1 | e-type-vowel-harmony | cando.a1.grammar, cando.a1.writing | ve, ama and fakat, veya and ya da; de/da for also and too, written as a separate word, unlike the locative ending
need-lazim-gerek | lazım and gerek for need | grammar | A1 | var-and-yok | cando.a1.interaction | lazım and gerek after a noun for I need (the frame noun + lazım), as chunks; the verb forms come at A2
everyday-vocab | Everyday words | vocabulary | A1 | - | cando.a1.vocabulary | Core words for people, things and daily life, each learnt with its object form where the stem changes (kitap, kitabı)
numbers-time | Numbers and time | vocabulary | A1 | plural-lar-ler | cando.a1.vocabulary, cando.a1.listening | Numbers (regular tens and units, bin without bir), prices in lira and kuruş, saat üç, buçuk for half, çeyrek with geçiyor and var, and endings on numbers written in digits after an apostrophe (5'te)
family-vocab | Family | vocabulary | A1 | possessive-suffixes | cando.a1.vocabulary | Family words with possessive endings (annem, babam), separate words for older siblings (abla, ağabey) and different words for the mother's and father's siblings (teyze, hala, dayı, amca)
food-drink-vocab | Food and drink | vocabulary | A1 | noun-compounds-si | cando.a1.vocabulary | Foods, drinks and meals as on menus and in the corner shop, with tea (çay) at the centre of the day
home-vocab | Home | vocabulary | A1 | locative-da | cando.a1.vocabulary | Rooms, furniture and household objects, with the locative
colors-vocab | Colours | vocabulary | A1 | - | cando.a1.vocabulary | Basic colours, with siyah and kara both meaning black and lacivert for navy blue
body-vocab | Body | vocabulary | A1 | possessive-suffixes | cando.a1.vocabulary | Parts of the body, usually with a possessive ending, and ağrımak with a possessed body part for pain
clothing-vocab | Clothes | vocabulary | A1 | accusative-specific-object | cando.a1.vocabulary | Everyday clothes, sizes and colours when shopping
weather-vocab | Weather | vocabulary | A1 | present-continuous-iyor | cando.a1.vocabulary | Weather words: hava with an adjective (sıcak, soğuk, güzel), yağmak with yağmur and kar, and güneş, rüzgâr and bulut
places-town-vocab | Places in town | vocabulary | A1 | locative-da | cando.a1.vocabulary, cando.a1.reading | Shops, services and places as named on signs (eczane, bakkal, durak), with the locative
directions-vocab | Directions | vocabulary | A1 | dative-a | cando.a1.vocabulary, cando.a1.listening | sağ, sol, düz and position words inside instructions, with the dative (sağa, sola with dönmek)
jobs-vocab | Jobs | vocabulary | A1 | personal-endings-copula | cando.a1.vocabulary | Job titles, many in -cı (aşçı, şoför as a loan), gender-neutral in form, and saying what you do with the person endings (doktorum)
days-months-seasons | Days, months, seasons | vocabulary | A1 | locative-da | cando.a1.vocabulary | Days, months and seasons, with capitals for a day or month only inside a full date
common-adjectives | Common adjectives | vocabulary | A1 | personal-endings-copula | cando.a1.vocabulary | Frequent adjectives, placed before the noun and never agreeing with it
common-verbs | Common verbs | vocabulary | A1 | present-continuous-iyor | cando.a1.vocabulary | The most frequent verbs, each with its -mak/-mek infinitive
eight-vowels | Eight vowels | pronunciation | A1 | - | cando.a1.phonology | a, e, ı, i, o, ö, u, ü: front and back, rounded and unrounded, the system vowel harmony is built on
dotless-i | ı and i are two sounds and two letters | pronunciation | A1 | eight-vowels | cando.a1.phonology, cando.a1.reading | ı is a close back unrounded vowel, separate from i; the capitals are I and İ; mixing them changes the word (kır and kir)
front-rounded-vowels | ö and ü | pronunciation | A1 | eight-vowels | cando.a1.phonology | ö and ü kept apart from o and u and from each other
soft-g | ğ | pronunciation | A1 | eight-vowels | cando.a1.phonology, cando.a1.reading | ğ is never a hard g: after a back vowel it lengthens the vowel (dağ), between front vowels it sounds like a light y (değil); no word starts with it
c-c-s-letters | c, ç, ş and j | pronunciation | A1 | - | cando.a1.phonology, cando.a1.reading | c is the j of jam, ç the ch of church, ş the sh of ship, j the s of measure (rare, mostly in loans): the main reading traps
word-stress-and-exceptions | Final stress and its exceptions | pronunciation | A1 | - | cando.a1.phonology | Stress usually on the last syllable, moving as endings are added; exceptions are many place names (Ankara), loanwords, some adverbs, noun compounds (stress on the first member), and the syllable before -ma/-me and mi
spoken-turkish-reductions | Frequent spoken forms | pronunciation | A1 | present-continuous-iyor | cando.a1.listening, cando.a1.phonology | bi for bir, -iyo, -iyom and -iyosun for -iyor, -iyorum and -iyorsun, napıyosun: heard from the start, produced in casual speech, never required in writing; the contracted future (gelcem) comes with future-acak at A2
alphabet-and-spelling-aloud | Alphabet and spelling aloud | pronunciation | A1 | dotless-i, c-c-s-letters | cando.a1.phonology, cando.a1.writing | The 29 letters and their names, no q, w or x, and the symbols needed to spell an email address
question-intonation | Yes/no question melody | pronunciation | A1 | question-particle-mi, word-stress-and-exceptions | cando.a1.phonology, cando.a1.interaction | The pitch peak sits on the syllable before mi, not on mi; question-word questions need no mi and fall
introducing-yourself | Introducing yourself | phrasing | A1 | personal-endings-copula, question-words, greetings-politeness, sen-vs-siz | cando.a1.speaking, cando.a1.interaction | Name, where you are from (İstanbulluyum, Brezilyalıyım), where you live, age (kaç yaşındasın?), job and languages, and asking the same with sen or siz
likes-and-dislikes | Likes and dislikes | phrasing | A1 | want-istemek-infinitive, accusative-specific-object | cando.a1.speaking | Saying what you like and do not like with seviyorum, severim and sevmiyorum, and with hoşuma gidiyor
everyday-transactions | Everyday transactions | phrasing | A1 | numbers-time, need-lazim-gerek, want-istemek-infinitive | cando.a1.interaction, cando.a1.listening | Ordering, asking prices and paying (the frames X var mı?, X lütfen, ne kadar? and hesap lütfen)
simple-online-posts | Simple online posts | phrasing | A1 | introducing-yourself, likes-and-dislikes, simple-past-di | cando.a1.online, cando.a1.writing | Short posts about what you did or liked, reacting to posts, and the field labels of Turkish forms (ad, soyad, doğum tarihi)
relaying-simple-information | Relaying simple information | phrasing | A1 | numbers-time, locative-da | cando.a1.mediation, cando.a1.reading | Passing on a name, number, price, time or place from a sign, notice or another person
greetings-politeness | Greetings and politeness | register | A1 | - | cando.a1.interaction | merhaba, selam, günaydın, iyi akşamlar, hoş geldiniz and the reply hoş bulduk, teşekkürler, teşekkür ederim and sağ ol, rica ederim, görüşürüz, kolay gelsin and afiyet olsun as chunks; pardon and affedersiniz for excuse me and to get someone's attention, and efendim for answering the phone, answering when called and asking sorry? when you did not hear
sen-vs-siz | sen and siz | register | A1 | personal-pronouns-and-drop | cando.a1.interaction, cando.a1.grammar | sen with friends, family, children and online; siz for strangers, older people, service and writing, and for more than one person
hanim-bey-titles | Hanım and Bey | register | A1 | greetings-politeness | cando.a1.interaction | Given name plus Hanım or Bey (Ayşe Hanım, Mehmet Bey) as the polite way to address and refer to adults; surnames alone are rare in speech
typing-turkish-letters | Typing Turkish letters | pronunciation | A1 | alphabet-and-spelling-aloud, dotless-i | cando.a1.writing, cando.a1.online | Typing ç, ğ, ı, İ, ö, ş and ü on the iOS Turkish keyboard (long press, and the separate ı key) and the Turkish Q and F layouts, keeping I and İ apart when capitalising, and when chat without Turkish letters is accepted
```

### A2 (47 concepts)

```concepts
future-acak | Future -acak/-ecek | grammar | A2 | present-continuous-iyor, consonant-softening | cando.a2.grammar | -(y)acak/-(y)ecek with softening before a vowel (geleceğim, gelecek); the spoken gelcem and yapcam recognised and accepted informally
aorist-ir-ar | The broad present (aorist) | grammar | A2 | present-continuous-iyor, verb-negation-and-degil | cando.a2.grammar | Habits, general truths and offers (the aorist question as an offer); -r after vowel-final stems (okur, bekler), -ar/-er after most one-syllable stems, with thirteen exceptions taking -ır (gelir, alır, olur), -ır after longer stems; the negative -maz/-mez
ability-abil | Can and cannot: -abil, -ama | grammar | A2 | aorist-ir-ar | cando.a2.grammar | -(y)abil/-(y)ebil for can (gelebilirim) and -(y)ama/-(y)eme for cannot (gelemem)
necessity-mali-lazim | Must: -malı, gerek, lazım | grammar | A2 | need-lazim-gerek, personal-verbal-noun-ma | cando.a2.grammar | -malı/-meli for must, gerek or lazım after a verbal noun with a person ending (gitmem lazım, gitmen gerek), the everyday spoken form, and -mak zorunda for have to
optative-alim | Let's and shall I: -alım, -ayım mı | grammar | A2 | imperative-and-in | cando.a2.grammar, cando.a2.interaction | -(y)alım/-(y)elim for let's (gidelim) and -(y)ayım mı? for shall I (açayım mı?)
past-continuous-iyordu | Was doing: -iyordu | grammar | A2 | simple-past-di | cando.a2.grammar, cando.a2.speaking | -iyordu for was doing and used to (geliyordum)
copula-past-ydi | Was: -(y)dı on nouns | grammar | A2 | personal-endings-copula, simple-past-di | cando.a2.grammar | -(y)dı on nouns, adjectives and places (evdeydim, yorgundum, öğrenciydi)
reported-past-mis | Past -mış: heard or found out | grammar | A2 | simple-past-di | cando.a2.grammar, cando.a2.listening | -mış for what you did not witness or have just found out (gelmiş, olmuş), heard constantly, produced in simple cases
spatial-nouns-ust-alt | Location nouns: üst, alt, ön, yan | grammar | A2 | genitive-possessive-construction, locative-da | cando.a2.grammar | Noun with genitive plus üst, alt, ön, arka, yan, iç or ara with a possessive and a case (masanın üstünde, evin önüne)
postpositions-case-governed | için, gibi, kadar, göre, sonra, önce | grammar | A2 | ablative-dan, dative-a | cando.a2.grammar | için, gibi, kadar and ile, and the case each takes; -dan sonra, -dan önce, -a göre, -a kadar
comparative-superlative | daha, en and -dan | grammar | A2 | ablative-dan | cando.a2.grammar | daha for more, en for most, -dan for than (-dan daha büyük, en iyi), and kadar and gibi for as ... as and like
pronoun-case-forms | bana, sana, beni, benden | grammar | A2 | dative-a, accusative-specific-object, ablative-dan | cando.a2.grammar | Pronouns with case endings, with the irregular bana and sana (beni, seni, onu, ona, benden, bende)
case-governing-verbs | Verbs that take -a or -dan | grammar | A2 | dative-a, ablative-dan | cando.a2.grammar | Verbs that take the dative or ablative where English has an object: binmek and inanmak with -a, korkmak and hoşlanmak with -dan
personal-verbal-noun-ma | Verbal noun -ma/-me | grammar | A2 | possessive-suffixes | cando.a2.grammar | -ma/-me with a possessive ending, the form behind gitmem lazım, and nouns made from verbs (dondurma)
purpose-mak-icin | -mak için and -maya | grammar | A2 | want-istemek-infinitive, postpositions-case-governed | cando.a2.grammar | -mak/-mek için for in order to, -ması için when the subject differs, and the dative infinitive -maya/-meye after başlamak and çalışmak
hic-and-negative-pronouns | hiç, kimse, hiçbir şey | grammar | A2 | verb-negation-and-degil | cando.a2.grammar | hiç, kimse, hiçbir şey, hiçbir yer and hiçbir zaman with a negative verb (negative concord), and hiç for ever in questions
adverbs-and-ca | -ca/-ce: Türkçe, yavaşça | grammar | A2 | suffix-consonant-alternation | cando.a2.grammar | -ca/-ce for language names and manner (Türkçe, yavaşça), adjectives used as adverbs (iyi, güzel), and olarak for as and in adverbs (genel olarak, öğretmen olarak)
productive-suffixes-ci-li-siz-lik | -cı, -lı, -sız, -lık | grammar | A2 | i-type-vowel-harmony, suffix-consonant-alternation | cando.a2.grammar, cando.a2.vocabulary | -cı for a person who does or sells (çaycı), -lı with (şekerli), -sız without (şekersiz), -lık for things and abstracts (gözlük, güzellik): the first words learners can build themselves
question-particle-with-tenses | mi with every tense | grammar | A2 | question-particle-mi, future-acak, aorist-ir-ar | cando.a2.grammar, cando.a2.interaction | Where the person ending goes with mi in each tense (geliyor musun, gelecek misin, geldin mi, gelir misin), the tag değil mi? for checking, and alternative questions with two mi particles (X mi, Y mi?) and yoksa for or in questions
light-verbs-etmek-olmak | Noun plus etmek, olmak, yapmak | grammar | A2 | case-governing-verbs | cando.a2.grammar, cando.a2.vocabulary | Very frequent noun-plus-verb pairs (teşekkür etmek, yardım etmek, memnun olmak) and the case each one takes
shopping-money-vocab | Shopping and money | vocabulary | A2 | everyday-transactions | cando.a2.vocabulary | Shops, markets, quantities, prices, discounts and paying by card
travel-transport-vocab | Travel and transport | vocabulary | A2 | case-governing-verbs | cando.a2.vocabulary, cando.a2.listening | Tickets, the city transport card, buses, dolmuş, ferries and long-distance coaches, delays and announcements
health-vocab | Health | vocabulary | A2 | body-vocab | cando.a2.vocabulary | Illness and pain, the doctor's, the pharmacy (eczane) and geçmiş olsun
daily-routine-vocab | Daily routine | vocabulary | A2 | aorist-ir-ar | cando.a2.vocabulary | The day's routine verbs, told with the aorist for habits
leisure-sports-vocab | Leisure and sports | vocabulary | A2 | likes-and-dislikes | cando.a2.vocabulary | Hobbies, football and its clubs, going out, tea gardens
describing-people | Describing people | vocabulary | A2 | productive-suffixes-ci-li-siz-lik | cando.a2.vocabulary | Appearance and character, many adjectives in -lı and -sız (gözlüklü, sakallı)
feelings-vocab | Feelings | vocabulary | A2 | pronoun-case-forms | cando.a2.vocabulary | Feelings and moods, with the frequent idiom canı sıkılmak and the case each feeling word takes
nature-and-animals-vocab | Nature and animals | vocabulary | A2 | noun-compounds-si | cando.a2.vocabulary | Seas, mountains, plants and animals
circumflex-and-loan-vowel-length | The circumflex and long vowels in loans | pronunciation | A2 | eight-vowels | cando.a2.phonology, cando.a2.reading | The circumflex marks a long vowel or a palatal consonant in some loans (kâr and kar, hâlâ and hala); long vowels in Arabic and Persian loans heard, not marked in spelling
stress-shifting-suffixes | Endings that move the stress | pronunciation | A2 | word-stress-and-exceptions | cando.a2.phonology | Endings that are never stressed and put the stress before them: negative -ma/-me, mi, the person endings of the copula, -ken, -ca in adverbs
focus-stress | Stress on the focused word | pronunciation | A2 | sov-word-order, word-stress-and-exceptions | cando.a2.phonology | The focused word before the verb carries the sentence stress and the verb after it is said low
everyday-connectors | Everyday connectors | phrasing | A2 | coordinating-conjunctions, postpositions-case-governed | cando.a2.writing, cando.a2.speaking | ve, ama, sonra, çünkü, yani, o yüzden and -dan sonra to join simple sentences
invitations-and-arrangements | Invitations and arrangements | phrasing | A2 | optative-alim, future-acak | cando.a2.interaction | Inviting (-alım mı?, gelir misin?), accepting, declining with a reason, setting a time and place
online-transactions | Online transactions | phrasing | A2 | simple-online-posts, everyday-transactions | cando.a2.online | Booking, ordering and registering online, and the confirmation messages
relaying-the-main-point | Relaying the main point | phrasing | A2 | relaying-simple-information, reported-past-mis | cando.a2.mediation, cando.a2.reading | Passing on the main point of a short notice, message or announcement, with -mış for what you read or heard
group-task-language | Group task language | phrasing | A2 | optative-alim, ability-abil | cando.a2.mediation, cando.a2.online | Asking what others think (sen ne dersin?), suggesting with -alım, agreeing and dividing up a simple task
telling-what-you-did | Telling what you did | phrasing | A2 | simple-past-di, everyday-connectors | cando.a2.speaking, cando.a2.writing | A short series of past events about the weekend, a trip or work, with simple time words
situational-formulas | Formulas for the moment | phrasing | A2 | greetings-politeness | cando.a2.interaction, cando.a2.online | The fixed wishes Turkish uses constantly, with their replies: kolay gelsin, geçmiş olsun, afiyet olsun, elinize sağlık, hayırlı olsun, başınız sağ olsun
polite-requests | Polite requests | register | A2 | imperative-and-in, ability-abil, aorist-ir-ar | cando.a2.interaction | Requests with -abilir misiniz?, the aorist question (verir misiniz?), rica etsem and lütfen; apologising with özür dilerim and kusura bakma (sen) or kusura bakmayın (siz), and the replies önemli değil and, for recognition, estağfurullah
informal-messages | Informal messages | register | A2 | spoken-turkish-reductions, simple-online-posts, typing-turkish-letters | cando.a2.writing, cando.a2.online | Short chats in written colloquial Turkish: spoken forms, abbreviations (slm, tmm, nbr) and typing without ç, ğ, ı, ö, ş, ü
fictive-kin-address | abi, abla, hocam | register | A2 | hanim-bey-titles, family-vocab | cando.a2.interaction | abi, abla, amca, teyze, kardeşim and hocam used to address people who are not relatives, and when each fits
olmak-as-be | olmak: be outside the present, and become | grammar | A2 | personal-endings-copula, future-acak, want-istemek-infinitive | cando.a2.grammar, cando.a2.speaking | olmak supplies be where the person endings cannot: the future (olacak), the infinitive (olmak), the aorist (olur), the imperative (ol, olun) and necessity (olmalı); it also means become, and var and yok take olacak and olmuş the same way
third-person-imperative-sin | Let him, may it: -sın; negative commands | grammar | A2 | imperative-and-in | cando.a2.grammar, cando.a2.interaction | -sın/-sınlar for let him or let them (gelsin, olsun), the form inside kolay gelsin and geçmiş olsun; -(y)ınız in written instructions (bekleyiniz); and the urging -sana/-sene of casual speech (baksana, gelsene), recognised at A2 and produced in casual tasks from B1
duration-dir-and-dan-beri | For and since: -dır, -dan beri, önce | grammar | A2 | ablative-dan, numbers-time | cando.a2.grammar, cando.a2.speaking | -dır/-dir after a time span for how long so far (iki yıldır), -dan beri for since, önce for ago and sonra for later (üç gün önce), and frequency words (her gün, bazen, hep)
ordinals-distributives-tane | Ordinals, each, and counting with tane | grammar | A2 | numbers-time, plural-lar-ler | cando.a2.grammar, cando.a2.vocabulary | -(ı)ncı for ordinals (birinci, ikinci), -(ş)ar for each or apiece (birer, ikişer), tane as the everyday counter, yarım beside buçuk, and yüzde for per cent
holidays-and-religious-expressions | Holidays and everyday religious formulas | vocabulary | A2 | situational-formulas, days-months-seasons | cando.a2.vocabulary, cando.a2.interaction | Bayram, Ramazan and kandil, the national days (23 Nisan, 29 Ekim), the greeting for each, and formulas of religious origin used by religious and secular speakers alike (inşallah, maşallah, Allah rahmet eylesin), with when each fits
double-consonants | Double consonants | pronunciation | A2 | eight-vowels, alphabet-and-spelling-aloud | cando.a2.phonology, cando.a2.reading | A doubled letter is a held consonant (anne, elli, dikkat): said longer, never simplified, and spelt as heard
```

### B1 (49 concepts)

```concepts
conditional-sa | If: -sa/-se and ise | grammar | B1 | aorist-ir-ar, copula-past-ydi | cando.b1.grammar | The aorist or another tense plus -sa/-se for real conditions (gelirsen, istersen); bare -sa on the stem (gelsen) for hypotheses, wishes and suggestions; ise or -ysa after nouns (evdeysen)
unreal-conditional | Unreal and past conditions; keşke | grammar | B1 | conditional-sa | cando.b1.grammar | -sa plus -dı for unreal conditions (gelseydim), the aorist past in the main clause (gelirdim), and keşke for wishes
subject-relative-an | Relative participle -an | grammar | B1 | sov-word-order, present-continuous-iyor | cando.b1.grammar, cando.b1.reading | -(y)an/-(y)en before a noun for the one who does (gelen adam, Türkçe konuşan öğrenciler); Turkish has no relative pronoun
object-relative-dik | Relative participle -dık | grammar | B1 | subject-relative-an, possessive-suffixes, consonant-softening | cando.b1.grammar, cando.b1.reading | -dık/-dik plus a possessive for object and other relatives (okuduğum kitap, yaşadığımız şehir), and -acağı for the future
nominal-complements-dik-ma | That-clauses: -dığını, -masını | grammar | B1 | object-relative-dik, personal-verbal-noun-ma | cando.b1.grammar | -dığını with verbs of knowing, saying and hearing for facts, and -masını with istemek, rica etmek and similar verbs for wishes and requests
converbs-ip-arak | Linking verbs: -ıp, -arak, -madan | grammar | B1 | simple-past-di | cando.b1.grammar, cando.b1.speaking | -(y)ıp for and then, -(y)arak for by or while, -madan for without (gülerek, söylemeden)
temporal-clauses | When, while, after, before | grammar | B1 | converbs-ip-arak, postpositions-case-governed | cando.b1.grammar, cando.b1.speaking | -ken (okurken), -ınca (gelince), -dıktan sonra, -madan önce, -dığında, and -(y)ana kadar and -(y)ıncaya kadar for until
reason-clauses | Because: -dığı için | grammar | B1 | nominal-complements-dik-ma | cando.b1.grammar | -dığı için, çünkü, -dan dolayı and diye for reasons
passive-il-in | Passive -ıl, -ın | grammar | B1 | aorist-ir-ar | cando.b1.grammar, cando.b1.reading | -ıl/-il after consonants, -n after vowels and -ın/-in after l (yapıldı, söylenir, bilinir), and the impersonal passive of signs and rules (-ılmaz, -ılır)
causative | Causative: having something done | grammar | B1 | simple-past-di | cando.b1.grammar | -dır/-tır, -t, -ır and -ar for having something done or making someone do it (yaptırmak, bekletmek, pişirmek, çıkarmak)
reflexive-reciprocal | kendi, birbiri, -ın and -ış verbs | grammar | B1 | pronoun-case-forms | cando.b1.grammar | kendi and kendim, birbiri, and verbs in -ın and -ış (yıkanmak, görüşmek)
evidential-imis | -mış for hearsay and surprise | grammar | B1 | reported-past-mis | cando.b1.grammar, cando.b1.listening | -(y)mış after nouns and other tenses for what you were told or have just realised (yorgunmuş, geliyormuş)
ki-adjective-suffix | -ki: evdeki, bugünkü, benimki | grammar | B1 | locative-da | cando.b1.grammar | -ki after the locative and time words to make adjectives (evdeki, bugünkü), and the pronoun -ki (benimki)
ki-conjunction-and-diye | ki, diye and reported speech | grammar | B1 | nominal-complements-dik-ma | cando.b1.grammar, cando.b1.mediation | ki as a conjunction (dedi ki, öyle ki), diye for quotes and intentions, and reporting what someone said in speech
future-in-past-acakti | Was going to: -acaktı | grammar | B1 | future-acak, simple-past-di | cando.b1.grammar | -acaktı for plans that did not happen (gidecektim)
possibility-abilir-and-dir | May: -abilir; probably: -dır | grammar | B1 | ability-abil | cando.b1.grammar | -abilir for may (gelebilir), and -dır for probability in speech (evdedir) and for statements of fact in writing
post-verbal-elements | Words after the verb in speech | grammar | B1 | sov-word-order | cando.b1.grammar, cando.b1.listening | Words placed after the verb for afterthoughts and background (a subject, demonstrative or adverb after the verb, said low), understood and produced in casual speech
reduplication | Doubling: yavaş yavaş, kıpkırmızı | grammar | B1 | adverbs-and-ca | cando.b1.grammar | Repeated words (yavaş yavaş), the intensive prefix (kıpkırmızı) and the m-doubling for and the like (kitap mitap)
indefinite-pronouns | biri, bir şey, herkes | grammar | B1 | hic-and-negative-pronouns | cando.b1.grammar | biri, bir şey, bir yer, herkes, her şey, bazı and birkaç
work-and-study-vocab | Work and study | vocabulary | B1 | everyday-connectors | cando.b1.vocabulary | Workplaces, schooling, exams, applications and meetings
technology-internet-vocab | Technology and the internet | vocabulary | B1 | online-transactions | cando.b1.vocabulary, cando.b1.online | Devices, apps and online life, with English loans in Turkish spelling and Turkish coinages (bilgisayar)
housing-vocab | Housing | vocabulary | B1 | home-vocab | cando.b1.vocabulary | Renting, apartment blocks and the building's shared costs, bills and repairs
everyday-admin-vocab | Everyday admin | vocabulary | B1 | polite-requests | cando.b1.vocabulary, cando.b1.reading | Offices, forms, identity documents, residence permits and the government portal as word fields
false-friends | False friends | vocabulary | B1 | everyday-vocab | cando.b1.vocabulary | Words that mislead, keyed by native language (contrast notes)
everyday-slang-and-loans | Everyday slang | vocabulary | B1 | informal-messages | cando.b1.vocabulary, cando.b1.listening | aynen, valla, harbiden, cidden, kanka, efsane: the colloquial words in every vlog
connected-speech-reductions | Fast-speech reductions | pronunciation | B1 | spoken-turkish-reductions, soft-g | cando.b1.phonology, cando.b1.listening | Dropped and merged sounds of fast speech (r dropped at the end of a syllable, ğ vowels merged, n becoming m before b, the vowel of a short ending lost), recognised and never required
intonation-patterns | Intonation patterns | pronunciation | B1 | question-intonation, focus-stress | cando.b1.phonology | Falling statements, the mi question, lists, and the melody of surprise and politeness
loanword-pronunciation | Loanwords | pronunciation | B1 | c-c-s-letters | cando.b1.phonology | French and English loans said and spelt the Turkish way (otobüs, şoför, kuaför), and foreign names
discourse-particles | Discourse particles | phrasing | B1 | everyday-connectors | cando.b1.interaction, cando.b1.listening | yani, işte, hani, ya, şey, zaten, artık, bari, sanki and acaba as they shape everyday talk, and sentence-final ya, be (very familiar) and ki
spoken-fillers | Spoken fillers | phrasing | B1 | discourse-particles | cando.b1.interaction | şey, yani, ee, işte and nasıl desem to hold the floor while thinking
idioms | Idioms | phrasing | B1 | everyday-vocab | cando.b1.vocabulary | Frequent idioms of everyday speech, many built on göz, baş, el, kafa and can
sequencing-a-story | Sequencing a story | phrasing | B1 | telling-what-you-did, converbs-ip-arak | cando.b1.speaking | Telling a story or a film plot in order with önce, sonra, ondan sonra and en sonunda
expressing-opinion | Expressing an opinion | phrasing | B1 | nominal-complements-dik-ma | cando.b1.speaking, cando.b1.online | bence, bana göre, -dığını düşünüyorum, and asking sence?
cause-and-consequence | Cause and consequence | phrasing | B1 | reason-clauses | cando.b1.speaking, cando.b1.writing | Giving reasons and results with çünkü, bu yüzden, -dığı için and -dan dolayı
complaints-and-problems | Complaints and problems | phrasing | B1 | polite-requests | cando.b1.interaction | Explaining a problem and complaining politely in a shop, office or flat
hopes-plans-ambitions | Hopes, plans, ambitions | phrasing | B1 | future-acak, conditional-sa, olmak-as-be | cando.b1.speaking | Talking about plans and hopes with -mak istiyorum, umarım and the conditional
online-comments-and-replies | Online comments and replies | phrasing | B1 | informal-messages | cando.b1.online | Commenting and replying on social media and forums
summarising-a-short-text | Summarising a short text | phrasing | B1 | relaying-the-main-point | cando.b1.mediation, cando.b1.reading | Passing on the main information of a clear text
checking-understanding | Checking understanding | phrasing | B1 | ki-conjunction-and-diye, question-particle-with-tenses, indirect-questions | cando.b1.interaction, cando.b1.mediation | Repeating back, asking doğru mu anladım? and confirming with değil mi?
informal-go-between | Informal go-between | phrasing | B1 | checking-understanding | cando.b1.mediation | Relaying the main sense of what is said between people informally
formal-register | Formal register | register | B1 | sen-vs-siz, polite-requests | cando.b1.writing, cando.b1.interaction | Formal letters and emails with siz, Sayın and Saygılarımla
spoken-vs-written-turkish | Spoken and written Turkish | register | B1 | spoken-turkish-reductions, post-verbal-elements | cando.b1.speaking, cando.b1.writing | What changes between speech and writing (-iyo forms, gelcem, bi, words after the verb), which forms writing avoids and why, without mocking speakers
indirect-politeness | Indirect politeness | register | B1 | conditional-sa, polite-requests | cando.b1.interaction | Softening with acaba, rica etsem, mümkünse and -sa iyi olur
paired-conjunctions | hem … hem, ne … ne, ya … ya | grammar | B1 | coordinating-conjunctions, verb-negation-and-degil | cando.b1.grammar, cando.b1.writing | hem ... hem for both, ne ... ne for neither with a positive verb, ya ... ya for either, and gerek ... gerek(se) in writing
focus-particles-bile-de-ise | Focus words: de, bile, sadece, ise | grammar | B1 | coordinating-conjunctions, sov-word-order | cando.b1.grammar, cando.b1.listening | de/da for also and even, bile for even, sadece, yalnız and ancak for only, and ise or -sa for a contrasting topic (ben ise); where each sits and what it puts in focus
diminutives-cik | Diminutives and endearments: -cık, -cağız | grammar | B1 | productive-suffixes-ci-li-siz-lik, consonant-softening | cando.b1.grammar, cando.b1.vocabulary | -cık/-cik and -cağız for small, dear or pitiable (kedicik, küçücük), -cığım in address (annecim), and the stem k dropped before them
indirect-questions | Indirect questions: whether, who, when | grammar | B1 | nominal-complements-dik-ma, question-words | cando.b1.grammar, cando.b1.mediation | Questions inside a sentence as nominal clauses: a question word with -dığını or -acağını (ne zaman geleceğini), and -ıp -madığını for whether (gelip gelmediğini)
pluperfect-misti | Had done: -mıştı | grammar | B1 | reported-past-mis, copula-past-ydi | cando.b1.grammar, cando.b1.speaking | -mış plus the past copula -tı/-dı (gelmiştim, görmüştük) for the past before the past in narratives and explanations
confusable-verbs | Verbs that learners confuse | vocabulary | B1 | common-verbs, case-governing-verbs | cando.b1.vocabulary | Verb pairs learners confuse, each learnt with its case frame: knowing a fact or a skill versus knowing a person or place (bilmek, tanımak), bringing versus taking (getirmek, götürmek), and leaving a place versus leaving something behind or letting (ayrılmak with -dan, bırakmak)
```

### B2 (36 concepts)

```concepts
complex-participles | Complex participles and headless relatives | grammar | B2 | object-relative-dik | cando.b2.grammar, cando.b2.reading | -mış olan and -acak olan, and participles used as nouns (gelenler, söylediklerim)
nominal-style-news | Nominal style of news and official writing | grammar | B2 | nominal-complements-dik-ma, passive-il-in | cando.b2.grammar, cando.b2.reading | Nominalised clauses stacked into noun phrases (yapılmasının ardından, artırılması kararı), and how to unpack them
formal-continuous-makta | -makta and -maktadır | grammar | B2 | present-continuous-iyor, possibility-abilir-and-dir | cando.b2.grammar, cando.b2.reading | The continuous of news, science and official texts (devam etmektedir), read and written, rarely said
verb-derivation | Making verbs: -la, -laş, -lan, -al | grammar | B2 | productive-suffixes-ci-li-siz-lik, passive-il-in, reflexive-reciprocal | cando.b2.grammar, cando.b2.vocabulary | -la, -laş, -lan, -al and -sa build verbs from nouns and adjectives (temizlemek, güzelleşmek, sinirlenmek, azalmak, susamak)
noun-adjective-derivation | Making nouns and adjectives | grammar | B2 | productive-suffixes-ci-li-siz-lik | cando.b2.grammar, cando.b2.vocabulary | -sal/-sel, -ım, -gı, -ıntı, -msı and the verbal noun -(y)ış (toplumsal, seçim, sevgi, kırıntı, yeşilimsi, gidiş)
advanced-converbs | -dıkça, -casına, -maksızın | grammar | B2 | temporal-clauses | cando.b2.grammar | -dıkça for the more, -casına for as if, -maksızın for without, -dığı halde, -mak üzere, and -acağına and -mak yerine for instead of (-maktansa for rather than, recognition)
concessive-clauses | Although: -sa da, -masına rağmen | grammar | B2 | conditional-sa, nominal-complements-dik-ma | cando.b2.grammar | -sa da, -masına rağmen, her ne kadar ... -sa da, and -dığı halde
reported-speech-in-news | Reporting in news style | grammar | B2 | ki-conjunction-and-diye, evidential-imis | cando.b2.grammar, cando.b2.mediation | -dığını söyledi, -dığı belirtildi, iddia edildi, and -mış to keep distance from a claim
stacked-voice | Causative plus passive | grammar | B2 | causative, passive-il-in | cando.b2.grammar | Voice endings stacked in one verb (yaptırıldı), and double causatives
epistemic-modality | Must have, might have, as if | grammar | B2 | possibility-abilir-and-dir, evidential-imis | cando.b2.grammar | Stacked mood and aspect: gelmiş olmalı, gelmiş olabilir, gelmiş olsaydı, -mış gibi, and -mış olacak for will have done (gelmiş olacağım) and, in speech, for must have done
marked-word-order | Marked and inverted word order | grammar | B2 | post-verbal-elements | cando.b2.grammar, cando.b2.reading | Inverted sentences (devrik cümle) in writing, songs and poetry, and orders that mark topic and contrast
participle-case-chains | Participles with case endings | grammar | B2 | object-relative-dik, spatial-nouns-ust-alt | cando.b2.grammar, cando.b2.reading | -dığı and -acağı with case endings and postpositions (geldiğinde, söylediğine göre, -dığı kadarıyla)
news-and-media-vocab | News and media | vocabulary | B2 | everyday-admin-vocab | cando.b2.vocabulary, cando.b2.listening | The vocabulary of news, broadcasting and the press
society-politics-vocab | Society and politics | vocabulary | B2 | news-and-media-vocab | cando.b2.vocabulary | Government, parliament, elections, municipalities and public debate
business-and-economy-vocab | Business and economy | vocabulary | B2 | work-and-study-vocab | cando.b2.vocabulary | Companies, markets, inflation, prices and exchange rates
science-environment-vocab | Science and environment | vocabulary | B2 | nature-and-animals-vocab | cando.b2.vocabulary | Science, climate, the environment and earthquake preparedness
arts-culture-vocab | Arts and culture | vocabulary | B2 | leisure-sports-vocab | cando.b2.vocabulary | Literature, film, television series, music and the visual arts
word-building | Word building | vocabulary | B2 | noun-adjective-derivation, verb-derivation | cando.b2.vocabulary | Growing vocabulary from roots and suffixes, and guessing unknown words
loanword-doublets | Older loans and newer Turkish words | vocabulary | B2 | everyday-vocab, formal-register | cando.b2.vocabulary | Arabic- and Persian-origin words beside newer Turkish ones (cevap and yanıt, sebep and neden, hatıra and anı, imkân and olanak), and what choosing one signals
regional-pronunciation-recognition | Regional pronunciation | pronunciation | B2 | intonation-patterns | cando.b2.listening, cando.b2.phonology | Regionally coloured speech on national media and in series (Black Sea, Eastern, Aegean), recognised and never marked wrong
reading-aloud-fluency | Reading aloud | pronunciation | B2 | word-stress-and-exceptions, stress-shifting-suffixes | cando.b2.phonology, cando.b2.speaking | Fluent rhythm and stress across long suffix chains when reading aloud
argument-connectors | Argument connectors | phrasing | B2 | cause-and-consequence, paired-conjunctions | cando.b2.writing, cando.b2.speaking | bir yandan, öte yandan, ayrıca, üstelik, buna rağmen, sonuç olarak
concession-and-opposition | Concession and opposition | phrasing | B2 | concessive-clauses | cando.b2.writing, cando.b2.interaction | Conceding a point and opposing it
facilitating-a-discussion | Facilitating a discussion | phrasing | B2 | checking-understanding | cando.b2.mediation, cando.b2.interaction | Inviting reactions, developing others' ideas and keeping a discussion moving
hedging-and-nuance | Hedging and nuance | phrasing | B2 | indirect-politeness, epistemic-modality | cando.b2.speaking, cando.b2.interaction | galiba, sanırım, herhalde, belki and bir ölçüde to soften claims
online-collaboration | Online collaboration | phrasing | B2 | online-comments-and-replies | cando.b2.online | Working with several people online, linking contributions and handling disagreement
polite-disagreement | Polite disagreement | phrasing | B2 | expressing-opinion | cando.b2.interaction | katılıyorum ama, haklısınız ama, bence öyle değil
reformulating | Reformulating | phrasing | B2 | spoken-fillers | cando.b2.interaction, cando.b2.speaking | yani, başka bir deyişle, demek istediğim
relaying-detailed-arguments | Relaying detailed arguments | phrasing | B2 | summarising-a-short-text, reported-speech-in-news | cando.b2.mediation | Passing on detailed information and arguments from complex texts
structuring-an-argument | Structuring an argument | phrasing | B2 | argument-connectors | cando.b2.writing, cando.b2.speaking | Laying out an argument with its advantages and disadvantages
verb-noun-collocations | Verb-noun collocations | phrasing | B2 | light-verbs-etmek-olmak, nominal-style-news | cando.b2.vocabulary, cando.b2.writing | Fixed noun-verb pairs (karar vermek, soru sormak, rol oynamak, önem taşımak)
professional-writing-register | Professional writing | register | B2 | formal-register | cando.b2.writing | Reports, applications and professional emails
everyday-colloquial-turkish | Colloquial Turkish | register | B2 | spoken-vs-written-turkish, everyday-slang-and-loans | cando.b2.listening, cando.b2.interaction | Fast colloquial speech of vlogs, podcasts and talk shows, followed and answered in kind
media-register | Media register | register | B2 | news-and-media-vocab | cando.b2.reading, cando.b2.listening | The styles of the public broadcaster, commercial channels, online outlets and tabloids, and how each signals its stance
compound-verbs-iver-adur | Helper verbs: -ıver, -adur, -akal, -ayaz | grammar | B2 | converbs-ip-arak, ability-abil | cando.b2.grammar, cando.b2.listening | A verb plus a helper for manner and aspect: -(y)ıver for quick or casual action (bakıver), -(y)adur and -ıp dur for keep on, -(y)akal for stuck, -(y)ayaz for nearly, -(y)agel for has long been; -ıver is used in everyday requests, the rest mostly read
suspended-affixation | One ending for several words | grammar | B2 | coordinating-conjunctions, possessive-suffixes, copula-past-ydi | cando.b2.grammar, cando.b2.writing | An ending shared by coordinated words is written once, on the last (anne ve babamız), common in writing and careful speech, and which endings can and cannot be shared this way
```

### C1 (26 concepts)

```concepts
colloquial-grammar-recognition | Colloquial grammar | grammar | C1 | spoken-vs-written-turkish, epistemic-modality | cando.c1.listening, cando.c1.grammar | The full range of fast and casual forms (contracted futures such as gelcez, -iyo with every person, dropped question particles and endings), recognised with their social meaning, never mocked; recognition only
complex-sentence-architecture | Complex sentences | grammar | C1 | nominal-style-news, complex-participles | cando.c1.grammar, cando.c1.writing | Long left-branching sentences with stacked participles and nominal clauses, written and read
aspectual-and-modal-nuance | Aspect and mood nuance | grammar | C1 | epistemic-modality, formal-continuous-makta | cando.c1.grammar | Fine choices between -iyor, the aorist and -makta, -dı and -mış, -malı and -sa iyi olur
legal-and-official-style | Legal and official style | grammar | C1 | nominal-style-news, formal-continuous-makta | cando.c1.reading, cando.c1.grammar | The grammar of laws, decisions and official letters (-dığı takdirde, -mak kaydıyla)
academic-lexicon | Academic lexicon | vocabulary | C1 | word-building, loanword-doublets | cando.c1.vocabulary, cando.c1.reading | Academic and abstract vocabulary, including the coinages of the language reform and their older equivalents
proverbs-and-references | Proverbs and references | vocabulary | C1 | idioms | cando.c1.vocabulary | Proverbs (atasözleri) and idioms (deyimler), Nasreddin Hoca stories and shared cultural references
synonym-precision | Synonym precision | vocabulary | C1 | word-building | cando.c1.vocabulary | Choosing between near-synonyms, including loan and native doublets
colloquial-lexicon | Colloquial lexicon | vocabulary | C1 | everyday-colloquial-turkish | cando.c1.vocabulary, cando.c1.listening | Slang, youth language and the language of forums and social media
expressive-intonation | Expressive intonation | pronunciation | C1 | intonation-patterns | cando.c1.phonology | Intonation for irony, surprise, emphasis and attitude
dialect-pronunciation | Dialect pronunciation | pronunciation | C1 | regional-pronunciation-recognition | cando.c1.listening, cando.c1.phonology | Recognising the main regional pronunciations: Black Sea, Eastern and Southeastern, Aegean, Cypriot and Balkan Turkish
debate-and-persuasion | Debate and persuasion | phrasing | C1 | structuring-an-argument | cando.c1.speaking, cando.c1.interaction | Persuading and debating complex subjects
explaining-cultural-references | Explaining cultural references | phrasing | C1 | proverbs-and-references | cando.c1.mediation | Explaining cultural references and managing ambiguity
idiomatic-fluency | Idiomatic fluency | phrasing | C1 | idioms, colloquial-lexicon | cando.c1.interaction | Using idiom naturally and spontaneously
irony-and-understatement | Irony and understatement | phrasing | C1 | expressive-intonation | cando.c1.listening, cando.c1.online | Recognising and using irony and understatement
steering-a-discussion | Steering a discussion | phrasing | C1 | facilitating-a-discussion | cando.c1.mediation, cando.c1.interaction | Guiding a group with open questions and weighing viewpoints
storytelling-and-anecdote | Storytelling and anecdote | phrasing | C1 | sequencing-a-story | cando.c1.speaking | Telling a vivid anecdote or a short joke (fıkra) with timing and listener involvement
synthesis-of-sources | Synthesis of sources | phrasing | C1 | relaying-detailed-arguments | cando.c1.writing, cando.c1.mediation | Combining several sources into one account, attributing each claim
wordplay-and-humour | Wordplay and humour | phrasing | C1 | idioms, productive-suffixes-ci-li-siz-lik | cando.c1.listening, cando.c1.reading | Puns, suffix wordplay, Nasreddin Hoca and the styles of Turkish stand-up and sketch comedy
written-cohesion | Written cohesion | phrasing | C1 | argument-connectors, marked-word-order | cando.c1.writing | Linking a long text with connectors, participial clauses and word order
register-switching | Register switching | register | C1 | formal-register, everyday-colloquial-turkish | cando.c1.speaking, cando.c1.interaction | Moving between siz and sen, formal and colloquial Turkish as the situation changes
online-tone-and-register | Online tone and register | register | C1 | informal-messages, formal-register | cando.c1.online | Adapting tone and register to platform and audience online
strong-language-awareness | Strong language awareness | register | C1 | colloquial-lexicon | cando.c1.vocabulary, cando.c1.listening | Recognising swearing and insults, frequent in casual speech, and how strong each is; pejorative labels for groups and the contexts that make them so (Almancı can be one); taboo topics and references, including what Turkish law protects (Law 5816 on Atatürk's memory); recognition only
literary-and-journalistic-register | Literary and journalistic register | register | C1 | complex-participles, media-register | cando.c1.reading | The conventions of literary prose, columns and quality journalism
dialect-awareness | Dialect awareness | register | C1 | dialect-pronunciation | cando.c1.listening, cando.c1.mediation | The main dialect groups of Türkiye and the Turkish of Cyprus, the Balkans and the diaspora, recognised as full varieties; Azerbaijani and other Turkic languages as related languages, not dialects
official-turkish | Official Turkish | register | C1 | everyday-admin-vocab, legal-and-official-style | cando.c1.reading, cando.c1.mediation | Reading letters and decisions from authorities and explaining them in plain Turkish
code-switching-recognition | Code-switching and contact Turkish | register | C1 | dialect-awareness, register-switching | cando.c1.listening, cando.c1.online | English in office and tech talk (plaza dili), German-Turkish mixing in the diaspora, and Turkish in contact with Kurdish, Arabic and the other languages of Türkiye, recognised without judging speakers: what the mix signals and when to avoid it; recognition only
```

### C2 (17 concepts)

```concepts
archaic-and-ottoman-forms-recognition | Older and Ottoman-era forms | grammar | C2 | legal-and-official-style, loanword-doublets | cando.c2.reading | Persian-style noun phrases in fixed names and older texts, Arabic plural and word patterns, older suffixes and the vocabulary of late Ottoman and early Republican writing; the Arabic-script Ottoman alphabet is not taught; recognition only
stylistic-word-order | Stylistic word order | grammar | C2 | marked-word-order, complex-sentence-architecture | cando.c2.grammar, cando.c2.writing | Marked orders for rhythm and emphasis across long sentences
orthography-and-norm-points | Spelling norms | grammar | C2 | apostrophe-proper-nouns, coordinating-conjunctions, spoken-vs-written-turkish | cando.c2.writing, cando.c2.grammar | TDK points natives also look up: de/da and ki written apart or joined, mi written apart, compounds, the apostrophe (inflection only, also after numbers and abbreviations, never before derivational suffixes), the circumflex and capitals in dates
connotation-and-nuance | Connotation and nuance | vocabulary | C2 | synonym-precision | cando.c2.vocabulary | The connotations of near-synonyms, including loan and native doublets
rare-and-literary-lexicon | Rare and literary lexicon | vocabulary | C2 | academic-lexicon | cando.c2.vocabulary, cando.c2.reading | Rare, literary and dated words met in literature and essays
prosody-for-precision | Prosody for precision | pronunciation | C2 | expressive-intonation | cando.c2.phonology, cando.c2.speaking | Full control of stress and melody for fine distinctions of meaning
regional-accents | Regional accents | pronunciation | C2 | dialect-pronunciation | cando.c2.listening, cando.c2.phonology | Following regional speech at natural speed
allusion-and-wordplay | Allusion and wordplay | phrasing | C2 | wordplay-and-humour, proverbs-and-references | cando.c2.reading, cando.c2.interaction | Understanding and making allusions and sophisticated wordplay
building-consensus | Building consensus | phrasing | C2 | steering-a-discussion | cando.c2.mediation | Guiding discussion of complex topics towards agreement
explaining-how-a-text-works | Explaining how a text works | phrasing | C2 | synthesis-of-sources, irony-and-understatement | cando.c2.mediation | Explaining how a text presents facts and arguments, including slant and irony
fine-modification | Fine modification | phrasing | C2 | hedging-and-nuance, discourse-particles, focus-particles-bile-de-ise | cando.c2.interaction, cando.c2.speaking | Conveying finer shades of meaning with particles, modifiers and degree words
genre-conventions | Genre conventions | phrasing | C2 | written-cohesion, professional-writing-register | cando.c2.writing | The structure and style of reports, reviews, essays and complex letters
managing-online-friction | Managing online friction | phrasing | C2 | online-tone-and-register | cando.c2.online | Anticipating and defusing misunderstandings and emotional reactions online
self-repair-and-restructuring | Self-repair and restructuring | phrasing | C2 | reformulating | cando.c2.interaction, cando.c2.speaking | Restructuring around a difficulty so smoothly that listeners hardly notice
social-meaning-of-variation | Social meaning of variation | register | C2 | dialect-awareness, colloquial-grammar-recognition | cando.c2.listening, cando.c2.mediation | What regional, social and generational variation signals, including the long debate over older loans and newer Turkish words, without ranking speakers
institutional-and-diplomatic-register | Institutional and diplomatic register | register | C2 | official-turkish, professional-writing-register | cando.c2.writing, cando.c2.online | The register of institutions, diplomacy and formal public speech
cross-cultural-mediation | Cross-cultural mediation | register | C2 | explaining-cultural-references, hanim-bey-titles | cando.c2.mediation | Mediating between Turkish and other norms of address, hospitality, directness and the formulas of the moment
```
