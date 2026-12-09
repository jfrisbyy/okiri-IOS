# Indonesian (id): grammar and usage notes

```gate
language: id
concepts: 222
written_by: workflow author:id (session 8, languages B) 2026-12-09; migrated to STANDARD.md §2.2 on 2026-12-09
```

**Status:** resolved, 9 December 2026 (session 8, languages B): author draft, two independent AI
reviews and the resolver's fixes (`docs/curriculum/reviews/id.md`), then migrated the same day
from the interim format (`docs/curriculum/notes/README.md`) to the shared standard
`docs/languages/STANDARD.md` §2.2. Documents only; nothing here changes code. The concept map is
`docs/curriculum/id.md` (222 concepts; passes `validate.py`). The readiness brief is
`docs/languages/id.md`.

**What moved in the migration.** The completeness table of the old §1 is now the
`## Completeness checklist` coverage block of the map. The pronunciation section (old §3) is
`docs/curriculum/phonology/id.md`. The frequency plan (old §4) is
`docs/curriculum/frequency/id.md`. The open questions (old §5) are owner rows in
`docs/curriculum/reviews/id.md` and items in the map's §6. The old per-concept blocks are below,
one entry per concept in map order, with their fields renamed to the five of the standard:
Form (old Form, Scope with Size and band, Frame, Contrast); Use (old Meaning and use,
Situation); Pitfalls (old Typical errors, Register boundary); Teach and prove (old Teach and test,
Card shows, Scoring, Feed, Recognition only); Sources (the map row's source, with tags). For
vocabulary and pronunciation entries the Use and Pitfalls fields were written in the migration
(the old blocks had none) and are [I]. One concept, `tahu-kenal-and-confusable-verbs`, was added
in the migration.

**Variety taught (from the map).** Standard Indonesian (*baku*, EYD V spelling, KBBI VI) for
reading, writing and formal speech, taught together with neutral colloquial Indonesian (KBBI
label *cak*) from A1; Jakarta-only forms (*gue*/*lo*, *-in*, accidental *ke-*, prokem) are
recognised from A1 and produced optionally from A2–B2. Regional accents, Malaysian Malay,
literary markers and old spellings are recognition only.

**AI only.** These notes were written by an AI author. No native speaker has checked them and
none is promised; two independent AI reviewers stand in (`docs/curriculum/reviews/id.md`).

**No invented Indonesian sentences.** Forms appear only as labels: morphemes, particles, affixes,
function words and single citation forms (`can-do.md` §3). Item types are described, not
written out.

**Evidence.** All linguistic claims are [I] (the AI author's knowledge, from TBBBI, SAD and CJI
as recalled, not re-read) unless tagged. [V-doc: map] means a KBBI VI or EYD V look-up recorded
in the map on 8 December 2026. The resolver read at the source on 9 December 2026 [V]: KBBI VI
*dong*, *sih*, *deh*; EYD V *Huruf Vokal* and *Partikel*. Native-language abbreviations: en, es,
zh (Simplified Chinese), hi, pt (Brazilian Portuguese), fr.

**Mastery evidence.** Every non-pronunciation entry names a countable criterion; pronunciation
entries say how they are scored. Where the author gave none, the resolver added the category
default (reviewer B1) *(judgement)*: grammar 8 of 10 recognition and 4 of 5 productive items;
vocabulary 80% recall plus recognition in 8 of 10 clip taps; phrasing the task done in 4 of 5
attempts with frame and register scored; register 8 of 10 scene choices; recognition-only 7 of
10 comprehension items.

**Feed-path evidence (defaults; reviewer B2)** *(judgement)*. A learner who works mainly through
the feed shows mastery this way unless an entry says otherwise: grammar, tap-card look-ups of the
form plus an in-clip comprehension check on it (two correct clip checks on different days count
as one test item); vocabulary, a tap on the word in a clip, then later recall of it in review;
phrasing and register, a Say-it or reply task triggered from a clip that shows the situation;
recognition-only and Jakarta-form concepts, the **Feed:** sentence in the entry.

**Recognition-only ids** (for `ConceptTaxonomy.recognitionOnlyIds`; reviewer B6). Set
`productive = false` for: `literary-forms-recognition`, `old-spellings-and-classical-texts`,
`malaysian-malay-recognition`, `regional-accent-recognition`, `regional-accents`,
`strong-language-awareness`, `taboo-topics-and-sara`, `legal-and-official-formulas`,
`regional-languages-in-indonesian`, `titles-and-acronyms-in-the-news`. `formal-copulas` is
productive from B2 (recognised from A1 inside `zero-copula`). Recognition of sub-forms inside
productive concepts (*-kah*, *ku-*/*kau-* from B1, *gue*/*lo* before A2) does not change the
concept's flag.

---

## A1

### `no-verb-inflection`
- **Form:** one verb form for all persons, numbers and times; no endings, no auxiliaries of agreement.
- **Use:** who acts is shown by a pronoun, name or title; when, by context or a time word (`time-words-not-tense`).
- **Pitfalls:** es, pt, fr, hi learners try to mark person or tense (adding a time word to every clause, or inventing endings); en learners over-use *sudah* as a past tense.
- **Teach and prove:** contrast card (one form, many subjects) before any verb list; recognition (pick the person from the pronoun, not the verb), then productive tile ordering. Mastery: no spurious markers across 20 productive items.
- **Sources:** map row: TBBBI [I]; SAD [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `svo-word-order`
- **Form:** subject, verb, object; time words at the start or end of the clause.
- **Use:** the default for statements in both registers; voice changes (A2–B1) move the object first.
- **Pitfalls:** hi learners put the verb last; zh learners place time words between subject and verb, which is also possible in Indonesian, so accept it.
- **Teach and prove:** tile ordering with three to four tiles; accept either time-word position. Mastery: 90% correct order in tile and typed tasks.
- **Sources:** map row: TBBBI [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `head-first-noun-phrase`
- **Form:** noun, then adjective, owner, number-free modifiers, then *ini*/*itu*.
- **Use:** every noun phrase; the most persistent early error for en, zh and hi learners.
- **Pitfalls:** en, zh, hi put the describer first; es, pt, fr transfer correctly for adjectives but not for owners.
- **Teach and prove:** colour-coded tiles (noun first), then mixed tile tasks with adjective, owner and demonstrative together. Mastery: correct order with two modifiers.
- **Sources:** map row: TBBBI [I]; SAD [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `personal-pronouns`
- **Form:** *saya*, *aku*, *kamu*, *Anda*, *dia*, *ia* (written), *kami*, *kita*, *mereka*; recognition of *gue*, *lo*/*lu* (KBBI *cak* [V-doc: map]) and of *kau*/*engkau* (songs, prayers, subtitles: *kau* is rank 2 in the subtitle list [V computed: `frequency/id.md` Checks]).
- **Use:** one form for subject, object and owner. *saya* is the safe "I" with strangers; *aku* with friends and family; *Anda* is for ads, forms and announcements, rarely face to face. **Pro-drop:** subject and object are left out whenever context shows who is meant, from the first exchanges [I]; omission is recognised and accepted from A1 (resolver, 9 Dec 2026, reviewer B5).
- **Pitfalls:** en learners use *kamu* to elders and *Anda* in conversation; everyone over-uses pronouns where Indonesians use names, titles or nothing.
- **Teach and prove:** pronoun card with a register badge; situational choice items (who is speaking to whom); short exchanges with no pronoun where the learner picks who did what. Mastery: correct register choice in 8 of 10 scene items and the right doer in 8 of 10 pronoun-free exchanges; a dropped pronoun is never marked wrong.
- **Sources:** map row: TBBBI [I]; KBBI gue, lu (cak) [V]; pro-drop and kau re-described, resolver 9 Dec 2026; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `kami-vs-kita`
- **Form:** *kita* (listener included) vs *kami* (listener excluded).
- **Use:** standard distinction; Jakarta speech often uses *kita* for both, so *kita* is never marked wrong for exclusive "we" in casual tasks.
- **Pitfalls:** en, es, pt, fr have one "we"; zh speakers map to their inclusive/exclusive pair if they use it; hi has no clusivity distinction in standard speech [I].
- **Teach and prove:** picture items (who is in the group); productive choice only in formal tasks. Mastery: correct *kami* in formal-letter items.
- **Sources:** map row: SAD [I]; CJI [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `zero-copula`
- **Form:** subject followed directly by a noun, adjective or place; *adalah* recognised only.
- **Use:** everyday statements of identity and description need no "be"; *adalah* belongs to definitions and formal writing (`formal-copulas`, B2).
- **Pitfalls:** es, pt, fr, en learners insert *adalah* everywhere; hi learners look for a sentence-final copula.
- **Teach and prove:** contrast card (with and without *adalah*, register badge); error spotting on over-used *adalah*. Mastery: no inserted copula in 10 spoken-style items.
- **Sources:** map row: TBBBI [I]; spoken list (verify); notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `ada-existential`
- **Form:** *ada*; negative *tidak ada* / *nggak ada*.
- **Use:** "there is", "have", "be present / be in"; also answers "is X there?".
- **Pitfalls:** en learners use *punya* for existence; es, pt, fr learners confuse it with a copula.
- **Teach and prove:** shop and room scenes (is there / is there not); recall the negative pair. Mastery: correct use in existence, possession and presence items.
- **Sources:** map row: TBBBI [I]; LL §3.4 [V-doc]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `negation-tidak-nggak-bukan`
- **Form:** *tidak* (written), *nggak* / *enggak* (spoken; KBBI lists *enggak* with variant *nggak* [V-doc: map]), *tak* (short, written and songs), *bukan*; chat spellings *gak*, *ga* read only.
- **Use:** *tidak*/*nggak* negate verbs and adjectives; *bukan* negates nouns and corrects ("not X but Y") and is the tag "right?".
- **Pitfalls:** all groups use *tidak* before nouns; en learners over-use *bukan* as "no".
- **Teach and prove:** two-column sort (verb/adjective vs noun); accept *tidak* and *nggak* everywhere. Mastery: correct *bukan*/*tidak* split in 9 of 10 items.
- **Sources:** map row: TBBBI [I]; KBBI enggak, variant nggak (cak) [V]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `time-words-not-tense`
- **Form:** *sudah*/*udah*, *sedang*/*lagi*, *akan*/*mau*, *tadi*, *kemarin*, *besok*, *nanti*.
- **Use:** aspect and time by words, added only when context does not make time clear; *lagi* is the spoken progressive.
- **Pitfalls:** en, es, pt, fr learners mark every past clause with *sudah*; zh learners map *sudah* onto *le* (close but not identical).
- **Teach and prove:** timeline cards; choose the word or none. Mastery: appropriate omission as well as use.
- **Sources:** map row: TBBBI [I]; KBBI udah (cak) [V]; LL §3.4 [V-doc]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `yes-no-questions`
- **Form:** rising intonation; *apa* (formal *apakah*) at the start; tags *ya*, *kan*, *nggak*; written *-kah* recognised.
- **Use:** intonation alone is the commonest spoken pattern; answers use *ya*, *iya*, *tidak*/*nggak*, *belum*, or repeat the verb.
- **Pitfalls:** en learners answer with *ya* alone where repeating the verb is natural; learners treat *belum* (not yet) as rude rather than polite.
- **Teach and prove:** listening items on intonation; reply-choice items. Mastery: natural short answers, including *belum*.
- **Sources:** map row: TBBBI [I]; EYD particles [V]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `question-words`
- **Form:** *apa*, *siapa*, *di mana*, *ke mana*, *dari mana*, *kapan*, *kenapa*/*mengapa*, *bagaimana*/*gimana*, *berapa*, *yang mana*.
- **Use:** in speech often left in the answer slot; *di*/*ke*/*dari mana* choose location vs direction.
- **Pitfalls:** en, es, fr learners say *di mana* for "where to"; all front the word every time (accepted).
- **Teach and prove:** match the question word to the answer type; accept both positions. Mastery: correct *di*/*ke*/*dari* choice.
- **Sources:** map row: TBBBI [I]; KBBI gimana [V]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `no-plural-and-reduplication`
- **Form:** bare noun for one or many; full doubling with a hyphen (EYD [V-doc: map]); *banyak*, *semua*, numerals.
- **Use:** doubling signals plurality or variety and is not used after a number or *banyak*.
- **Pitfalls:** en, es, pt, fr learners double after numbers or *banyak*; zh learners are already comfortable with bare plurals. Spelling (from `eyd-spelling-and-capitals`): a double is written with a hyphen; a missing hyphen is a spelling note, not an error (reviewer B10).
- **Teach and prove:** error spotting (number plus double); recognition of doubled forms in signs. Mastery: no doubling after a quantity word.
- **Sources:** map row: TBBBI [I]; EYD hyphen [V]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `numeral-classifiers`
- **Form:** *orang*, *buah*, *ekor*, *lembar*, *biji*, *batang*; *se-* for one (*seorang*, *sebuah*, *seekor*).
- **Use:** standard counting; speech often uses *satu* or drops the classifier (accepted). Builds on `numbers-time` (prerequisite order fixed, reviewer B3).
- **Pitfalls:** zh learners transfer their larger set (positive, but over-specify); en, es, pt, fr, hi learners omit classifiers (accepted in speech, noted in writing).
- **Teach and prove:** picture counting with the three core classifiers first. Mastery: *orang*/*buah*/*ekor* correct in writing tasks.
- **Sources:** map row: TBBBI [I]; usage (judgement); notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `demonstratives-ini-itu`
- **Form:** *ini*, *itu* after the noun or alone; spoken emphatic *nih*, *tuh* (KBBI *cak* [V-doc: map]); *sini*, *situ*, *sana* for places.
- **Use:** *itu* also marks a known referent ("the"); *nih*/*tuh* hand things over or point in speech.
- **Pitfalls:** en learners put *ini* first; all confuse *sini*/*situ*/*sana*.
- **Teach and prove:** distance pictures; tile order. Mastery: noun-first order with *ini*/*itu*.
- **Sources:** map row: TBBBI [I]; KBBI nih, tuh (cak) [V]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `possession-and-nya`
- **Form:** thing + owner; *-nya* joined (EYD [V-doc: map]); *-ku*, *-mu* recognised; spoken *punya* recognised.
- **Use:** *-nya* = his/her/its, and also "the" (A2, `nya-functions`).
- **Pitfalls:** en, hi, zh learners put the owner first; learners write *-nya* apart.
- **Teach and prove:** family-tree items; spelling check on joined *-nya*. Mastery: correct order and joined spelling.
- **Sources:** map row: TBBBI [I]; EYD -nya joined [V]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `modal-words-mau-bisa-harus`
- **Form:** *mau*, *ingin* (written), *bisa*, *boleh*, *harus*, *perlu*, *pengin* (spoken, recognised).
- **Use:** before the bare verb; *bisa* covers ability and possibility; *boleh* permission; *mau* also "about to".
- **Pitfalls:** en learners use *bisa* for permission requests where *boleh* is the polite form; fr, es learners look for a conjugated modal.
- **Teach and prove:** situational choice (can / may / must). Mastery: *boleh* vs *bisa* in permission items.
- **Sources:** map row: TBBBI [I]; spoken list (verify); notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `imperatives-and-ayo`
- **Form:** bare verb; *tolong*, *coba*, *jangan*, *ayo*, *yuk*, *silakan*, *mari*.
- **Use:** bare imperatives are blunt; *tolong* for favours, *silakan* for "go ahead", *jangan* for prohibition.
- **Pitfalls:** en learners use *silakan* as "please" for requests (it offers; it does not ask).
- **Teach and prove:** sort by function (asking, offering, forbidding, inviting). Mastery: *tolong* vs *silakan* distinction.
- **Sources:** map row: TBBBI [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `basic-prepositions-di-ke-dari`
- **Form:** *di*, *ke*, *dari*, *dengan* / spoken *sama*, *untuk*, *pada* (written); *di*/*ke*/*dari* written apart (EYD [V-doc: map]).
- **Use:** location, direction, source; *sama* as "with" is colloquial and accepted.
- **Pitfalls:** hi learners look for postpositions; en learners use *di* for direction.
- **Teach and prove:** map items (where, to where, from where). Mastery: correct choice in 9 of 10.
- **Sources:** map row: TBBBI [I]; EYD kata depan [V]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `particle-ya-and-tags`
- **Form:** *ya* (softener, tag, "yes"), *kan* ("right?"), tag *nggak*.
- **Use:** *ya* softens requests and checks agreement in almost every polite turn.
- **Pitfalls:** learners omit *ya* and sound curt; over-use of *kan* can sound presumptuous.
- **Teach and prove:** pairs of turns with and without *ya*; learner picks the politer one. Mastery: *ya* in request items.
- **Sources:** map row: CJI [I]; usage [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `verbs-as-whole-words`
- **Form:** frequent verbs as units, both prefixed and bare (*makan*, *minum*, *pergi*, *membeli*/*beli*).
- **Use:** spoken Indonesian drops *meN-* on frequent verbs; both are accepted before the prefix is taught (A2).
- **Pitfalls:** learners treat the prefixed and bare form as different verbs.
- **Teach and prove:** paired word cards; listening recognition of both. Mastery: links the two forms in recognition.
- **Sources:** map row: TBBBI [I]; CJI [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `adjective-predicates`
- **Form:** subject + adjective; intensifiers *sangat* (before), *sekali* (after), *banget* (after, spoken), *agak*, *kurang*, *terlalu*.
- **Use:** no copula; position of the intensifier depends on the word.
- **Pitfalls:** en learners place *sekali* before the adjective; mixing *sangat* and *sekali* in one phrase.
- **Teach and prove:** placement tiles. Mastery: correct position for *sangat*/*sekali*/*banget*.
- **Sources:** map row: TBBBI [I]; KBBI banget [V]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `yang-the-one`
- **Form:** *yang* + adjective or noun phrase, as a chunk.
- **Use:** picking out "the big one", "the red one" in shops and menus.
- **Pitfalls:** omitting *yang* (understood); putting it before the noun.
- **Teach and prove:** shop scenes with two options; choose and say. Mastery: *yang* chunk in transaction tasks.
- **Sources:** map row: TBBBI [I]; placement (judgement); notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `everyday-vocab`
- **Form:** the core high-frequency words for people, things and daily life not covered by a themed id. Size and band: ~300 lemmas from rank band 1–1,000 (`frequency/id.md`), colloquial and standard members of a pair counted once.
- **Use:** Every A1 scene and the first feed clips; the words a learner taps most often.
- **Pitfalls:** Learning the standard member of a pair only and missing its colloquial partner in clips (`formal-and-colloquial-pairs`); reading *e* words with the wrong vowel; Malaysian forms from Malay materials (`indonesia-malaysia-differences`) [I].
- **Teach and prove:** word taps in feed clips, spaced recall; mastery = recall plus recognition in a clip. Each word card carries: root, register badge (*baku* / *cakapan* / *Jakarta*), the paired form where one exists, the schwa/é vowel on every *e*, and a Malaysian-only flag where relevant.
- **Sources:** map row: Frequency list (brief §2) [V-doc: `docs/languages/id.md` §2; `docs/curriculum/frequency/id.md`]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `numbers-time`
- **Form:** *satu* to *sepuluh*, *se-*, *belas*, *puluh*, *ratus*, *ribu*, *juta*; clock times with *jam*/*pukul*; *setengah* before the hour (confirmed [I] by AI reviewer A and the resolver); rupiah with a dot for thousands (EYD [V-doc: map]). Size and band: ~40 items; pinned to the top of the list regardless of rank.
- **Use:** Prices, phone numbers, dates and clock times in shops, transport and messages. Order: taught before `numeral-classifiers`, which now depends on it (resolver, reviewer B3); no prerequisite.
- **Pitfalls:** en, es, pt learners read *setengah* + hour as half past (it is half before) [I]; reading the dot in prices as a decimal point; leaving out *se-* in *sepuluh*, *seratus*, *seribu*.
- **Teach and prove:** dictation of prices and times; *setengah* rule tested explicitly (en, es, pt learners read "half past"). Mastery: 9 of 10 prices and times. Each word card carries: figure, word, spoken short forms (prices often said with *ribu* dropped in markets [I]).
- **Sources:** map row: TBBBI [I]; EYD numbers [V]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `family-vocab`
- **Form:** parents, siblings by relative age (*kakak*, *adik*), children, spouse, grandparents, in-laws; the same words used as address terms. Size and band: ~30 lemmas; band 1–2,000.
- **Use:** Talking about family; the same words serve as address terms (`address-terms`).
- **Pitfalls:** en, es, fr learners look for separate brother and sister words where *kakak*/*adik* mark relative age, not sex; using a kin term as a title to the wrong age group.
- **Teach and prove:** family-tree items; en, es, fr learners look for "brother/sister" words. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps. Each word card carries: gender-neutral sibling terms with the optional *laki-laki*/*perempuan*; the address use.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `food-drink-vocab`
- **Form:** rice, noodles, common dishes, drinks, tastes (*pedas*, *manis*), ordering words, *bungkus* for takeaway. Size and band: ~60 lemmas; band 1–3,000, with dish names pinned.
- **Use:** Ordering at a warung, on a delivery app, at home.
- **Pitfalls:** Translating dish names that are used as names; en learners say *panas* (hot in temperature) for spicy food, where Indonesian uses *pedas*; not knowing *bungkus* for takeaway; halal context missed [I].
- **Teach and prove:** warung and delivery-app scenes. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps. Each word card carries: whether the item is a dish name (not translated), the halal context where relevant.
- **Sources:** map row: CEFR; setting (judgement) [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `home-vocab`
- **Form:** rooms, furniture, household objects, including the *kamar mandi* and *kos* room. Size and band: ~40 lemmas; band 1–3,000.
- **Use:** Describing a house or a rented room (*kos*); finding things at home.
- **Pitfalls:** Treating compounds such as *kamar mandi* as two separate words; putting the place noun before *di* (`place-nouns-atas-bawah-dalam`).
- **Teach and prove:** picture labelling with `place-nouns-atas-bawah-dalam`. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps. Each word card carries: compound nouns as one entry.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `colors-vocab`
- **Form:** basic colours, often after *warna*; *tua*/*muda* for dark/light. Size and band: ~15 lemmas.
- **Use:** Describing and choosing things in shops.
- **Pitfalls:** en, zh, hi learners put the colour before the noun; missing *tua*/*muda* for dark/light.
- **Teach and prove:** shop items with `yang-the-one`. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps. Each word card carries: noun-first order note.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `body-vocab`
- **Form:** body parts; *sakit* + body part for pain (A2 health). Size and band: ~30 lemmas; band 1–3,000.
- **Use:** Pain and health (with *sakit*), describing people.
- **Pitfalls:** Wrong vowel on *e* words in body vocabulary; mapping English idioms with body parts literally.
- **Teach and prove:** picture labelling; listening. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps. Each word card carries: schwa/é marking (several body words contain *e*).
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `clothing-vocab`
- **Form:** everyday clothes, *batik*, *kebaya*, *sarung*, *jilbab*/*kerudung* by name; verbs of wearing with *pakai* and *ber-* (recognised). Size and band: ~30 lemmas.
- **Use:** Shopping, describing what someone wears, formal and religious dress.
- **Pitfalls:** Joking about religious dress items; missing *pakai* as the everyday wear verb.
- **Teach and prove:** picture items; shop dialogues. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps. Each word card carries: religious-dress items tagged for respectful presentation.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `weather-vocab`
- **Form:** heat, rain, *banjir*, *musim hujan*, *musim kemarau*; no four-season system. Size and band: ~20 lemmas.
- **Use:** Small talk, forecasts and flood news.
- **Pitfalls:** en, es, pt, fr learners look for four seasons; Indonesia has a rainy and a dry season (*musim hujan*, *musim kemarau*).
- **Teach and prove:** forecast cards; en, es, pt, fr learners look for four seasons. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps. Each word card carries: the tropical-climate setting note.
- **Sources:** map row: CEFR; setting [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `places-town-vocab`
- **Form:** *warung*, *pasar*, *minimarket*, *masjid*, *gereja*, *stasiun*, *puskesmas*, *apotek*, *bank*, *sekolah*; the most frequent *ke-...-an* sign nouns (health, cleanliness, security) recognised as whole words (reviewer A14). Size and band: ~40 lemmas; band 1–3,000.
- **Use:** Finding places and reading signs in town.
- **Pitfalls:** Not recognising the frequent *ke-...-an* sign nouns as whole words; reading acronyms on signs letter by letter.
- **Teach and prove:** sign reading; map tasks. Mastery: 8 of 10 signs matched to the place. Each word card carries: sign forms and common acronyms (recognised; full treatment B1–B2).
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `directions-vocab`
- **Form:** *kiri*, *kanan*, *lurus*, *belok*, *dekat*, *jauh*, *sebelah*, *perempatan*. Size and band: ~20 lemmas.
- **Use:** Giving and following directions, with an ojek driver or on foot.
- **Pitfalls:** Using *di* where *ke* is needed for direction; *kiri* and *kanan* swapped under time pressure.
- **Teach and prove:** route-following listening tasks. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps. Each word card carries: pairing with `imperatives-and-ayo`.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `jobs-vocab`
- **Form:** common jobs; *pe-* words recognised as job words before `pe-and-an-nouns`. Size and band: ~30 lemmas.
- **Use:** Introducing yourself and others; forms.
- **Pitfalls:** Not seeing *pe-* job words as derived from a root; Malaysian job titles from Malay materials.
- **Teach and prove:** introduce-yourself scenes. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps. Each word card carries: root link where the job word is derived.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `days-months-seasons`
- **Form:** days (*Senin* to *Minggu*), months, *hari ini*, *minggu depan*; dates in day–month–year order. Size and band: ~30 items, pinned.
- **Use:** Dates, appointments and schedules.
- **Pitfalls:** en learners write the month first; day and month names written without a capital.
- **Teach and prove:** calendar dictation; en learners write month first. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps. Each word card carries: capitalisation of day and month names.
- **Sources:** map row: CEFR; setting [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `common-adjectives`
- **Form:** frequent adjectives and opposites (*besar*/*kecil*, *mahal*/*murah*, *enak*, *capek*, *gede* spoken). Size and band: ~60 lemmas from band 1–1,000.
- **Use:** Describing things and people in every scene.
- **Pitfalls:** Using the colloquial *gede* in formal writing; placing *sekali* before the adjective (`adjective-predicates`).
- **Teach and prove:** opposite pairs; description tasks. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps. Each word card carries: paired colloquial form where one exists, register badge.
- **Sources:** map row: Frequency list [V-doc: `docs/languages/id.md` §2; `docs/curriculum/frequency/id.md`]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `common-verbs`
- **Form:** the most frequent verbs, each with spoken and written forms (*bikin*/*membuat*, *pakai*/*memakai*). Size and band: ~80 lemmas from band 1–1,000.
- **Use:** Every scene; the spoken and the written form are both heard from day one.
- **Pitfalls:** Treating the bare spoken form (*beli*) and the prefixed form (*membeli*) as two verbs; writing *bikin* in formal tasks.
- **Teach and prove:** clip taps; recall of both forms. Mastery: recognition of the prefixed and bare form as one verb. Each word card carries: root, prefixed form, bare spoken form, nasal spoken form where common.
- **Sources:** map row: Frequency list; KBBI bikin (cak) [V]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `six-vowels`
- **Form:** *a*, *i*, *u*, *o*, schwa and *é*; the letter *e* writes both mid vowels; EYD V gives one optional diacritic, *ê* for the schwa [V, read 9 Dec 2026, ejaan.kemendikdasmen.go.id/eyd/penggunaan-huruf/huruf-vokal/].
- **Use:** Every word with *e*; reading aloud and listening.
- **Pitfalls:** en, es, pt, fr, zh learners read every *e* as one vowel; es learners have no schwa [I].
- **Teach and prove:** Card shows: the vowel on every *e* word (*ê* for schwa, an Okiri-only *é* badge for the mid vowel, labelled as a learner aid, not EYD); **introduces the S3 reading aid at A1** (reviewer B8), faded at B1 *(judgement)*. Minimal-pair family: schwa vs *é* in otherwise identical spellings (labelled by meaning on the card, A2 `two-e-sounds`). Scoring: transcript-only today (word recognised or not); phoneme scoring on Omnilingual later. Full entry: `docs/curriculum/phonology/id.md`.
- **Sources:** map row: EYD vowels [V]; SAD [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `full-final-a`
- **Form:** final *-a* as a full [a] vs the reduced Malaysian final vowel.
- **Use:** Learners who studied Malaysian Malay or hear Malaysian clips.
- **Pitfalls:** Reducing final *-a* to a schwa-like vowel from Malaysian models; pt learners reduce final *a* [I].
- **Teach and prove:** Card shows: a note for learners who studied Malaysian Malay. Minimal-pair family: none; an accent marker, not a meaning contrast. Scoring: feedback only for learners coming from Malay; never an error otherwise. Full entry: `docs/curriculum/phonology/id.md`.
- **Sources:** map row: SAD [I]; ms map [V-doc]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `final-k-glottal-stop`
- **Form:** word-final *k* in native words = glottal stop; final *p*, *t* unreleased.
- **Use:** Word-final *k* in native words, in every clip.
- **Pitfalls:** en, es, fr, pt learners release final *k*; zh learners drop final consonants altogether [I].
- **Teach and prove:** Card shows: the glottal symbol on final *k*. Minimal-pair family: final glottal stop vs open vowel (word with and without final *k*). Scoring: transcript-only; a released *k* rarely blocks recognition, so feedback only. Full entry: `docs/curriculum/phonology/id.md`.
- **Sources:** map row: SAD [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `digraphs-ng-ny-kh-sy`
- **Form:** *ng* and *ny* single nasals, also word-initially; *kh*, *sy* in Arabic loans, often said *k*/*h* and *s* (both accepted).
- **Use:** Words starting with *ng* or *ny*; Arabic loans.
- **Pitfalls:** en, fr learners cannot start a word with *ng*; reading *ng* as *n* + *g*; forcing a guttural *kh* where speakers say *k* or *h* [I].
- **Teach and prove:** Card shows: the digraph highlighted as one sound. Minimal-pair family: *ng* vs *n* initial; *ng* vs *ngg* medial. Scoring: word-initial *ng* scored once phoneme scoring exists; today transcript-only. Full entry: `docs/curriculum/phonology/id.md`.
- **Sources:** map row: EYD consonant digraphs [V]; usage [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `r-sound`
- **Form:** tapped or trilled *r*, pronounced in every position.
- **Use:** Every *r*, including word-final.
- **Pitfalls:** en learners drop final *r* or use an approximant; fr learners use a uvular *r*; pt-BR learners use their *h*-like *r* at the start and end of a word; zh learners confuse *r* and *l* [I].
- **Teach and prove:** Card shows: "pronounce final *r*". Minimal-pair family: *r* vs *l*. Scoring: feedback only; en, fr, pt (uvular or approximant *r*) and zh learners helped with audio. Full entry: `docs/curriculum/phonology/id.md`.
- **Sources:** map row: SAD [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `even-stress`
- **Form:** light stress, often penultimate unless the vowel is schwa; phrase-final prominence.
- **Use:** Listening for phrase prominence; never scored.
- **Pitfalls:** en learners transfer strong word stress and vowel reduction; zh learners carry lexical tone onto syllables [I].
- **Teach and prove:** Card shows: a phrase-level contour, not word stress marks. Minimal-pair family: none. Scoring: never scored (placement disputed in the literature [I]). Full entry: `docs/curriculum/phonology/id.md`.
- **Sources:** map row: SAD [I] (stress is disputed; verify); notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `alphabet-and-spelling-aloud`
- **Form:** Indonesian letter names differ from English (*ce*, *je*, *ka*, *ki* for q, *fe* for v, *ye* for y; EYD [V-doc: map]).
- **Use:** Spelling names, emails and plates.
- **Pitfalls:** en learners use English letter names (*e*/*i*, *j*, *y*, *v*) [I].
- **Teach and prove:** Card shows: the letter-name table; email and plate dictation. Minimal-pair family: *e* vs *i* names (en learners confuse them). Scoring: transcript match of spelled letters. Full entry: `docs/curriculum/phonology/id.md`.
- **Sources:** map row: EYD letter names [V]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `question-intonation`
- **Form:** final rise on statement-form yes/no questions; level or falling contour with a question word.
- **Use:** Yes/no questions that look like statements.
- **Pitfalls:** Rising at the end of questions with a question word; flat statements heard as questions [I].
- **Teach and prove:** Card shows: contour line. Minimal-pair family: statement vs question with identical words (described, not written). Scoring: not scored; feedback only. Full entry: `docs/curriculum/phonology/id.md`.
- **Sources:** map row: SAD [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `introducing-yourself`
- **Form:** name with *nama*; origin with *dari*; residence with *tinggal di*; job; asking back with a title rather than *kamu*.
- **Use:** first meetings, forms, class.
- **Pitfalls:** Register slips: *saya* with strangers; *aku* among peers.
- **Teach and prove:** scripted role play with an AI partner; mastery = complete exchange with correct address term.
- **Sources:** map row: CEFR (as French D3) [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `likes-and-dislikes`
- **Form:** *suka*, *nggak suka*, *senang*, intensifiers *banget*/*sekali*.
- **Use:** food, hobbies, music.
- **Pitfalls:** Register slips: *banget* spoken; *sekali*/*sangat* written.
- **Teach and prove:** preference cards; short spoken answer. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.
- **Sources:** map row: CEFR (as French D3) [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `everyday-transactions`
- **Form:** *mau*, *berapa*, *yang* + choice, *bungkus*, *kurang* for bargaining, *pas* for exact money.
- **Use:** warung, market, minimarket, delivery app.
- **Pitfalls:** Register slips: titles (*Pak*, *Bu*, *Mas*, *Mbak*) to the seller.
- **Teach and prove:** scene simulation; mastery = order, price and payment completed.
- **Sources:** map row: CEFR; setting [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `simple-online-posts`
- **Form:** *tadi*, *suka*, emoji reactions; *wkwk* recognised.
- **Use:** short posts, reactions, Indonesian form fields (*nama*, *NIK*/passport, *alamat*, *kode pos*).
- **Pitfalls:** Register slips: chat spelling read but not required.
- **Teach and prove:** fill a form; write a two-line post. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.
- **Sources:** map row: CEFR (as French D9) [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `relaying-simple-information`
- **Form:** *kata*, *di*, *jam*, number words.
- **Use:** passing on a name, number, price, time or place.
- **Pitfalls:** Register slips: neutral.
- **Teach and prove:** listen to a notice, tell a third person; mastery = all key facts relayed.
- **Sources:** map row: CEFR (as French D9) [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `greetings-politeness`
- **Form:** *permisi* to pass or interrupt; *maaf* to apologise.
- **Use:** greetings by time of day (*pagi*, *siang*, *sore*, *malam*), *halo*, *apa kabar*, *terima kasih*, *sama-sama*, *maaf*, *permisi*.
- **Pitfalls:** Register slips: religious greetings recognised here, taught at A2 (`everyday-religious-formulas`).
- **Teach and prove:** time-of-day choice items; the *siang*/*sore* boundary is fuzzy [I], so accept both near 3 pm. Mastery: the right register choice in 8 of 10 scene items.
- **Sources:** map row: CEFR; usage [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `address-terms`
- **Form:** *Bapak*/*Pak*, *Ibu*/*Bu*, *Mas*, *Mbak*, *Kak*, *Bang*, *Dik*, *Om*, *Tante* used where English says "you"; *Anda* in ads and forms. Because the title replaces "you", the pronoun itself is often dropped (see `personal-pronouns`).
- **Use:** speaking to anyone older, unknown or of standing.
- **Pitfalls:** Register slips: *Mas*/*Mbak* are Javanese in origin and very common in Jakarta; *Bang* (*abang*) is Betawi and everyday Jakarta usage (ojek drivers, vendors) as well as Malay/Sumatran; *Kak* is spreading as a gender-neutral term in shops and online service; *Om*/*Tante* to older strangers, common in cities and in Chinese-Indonesian settings [I, all]; *kamu* only to friends and younger people. Spelling (from `eyd-spelling-and-capitals`): titles used in address are written with a capital (*Bapak*, *Ibu*, *Pak*, *Bu*) [I; EYD huruf kapital not re-read]; graded as a spelling note, not an error.
- **Teach and prove:** scene choice items; mastery = no *kamu* to elders in 10 scenes and the right title for 8 of 10 listeners.
- **Sources:** map row: SAD [I]; usage [I]; Om, Tante and capitals added, resolver 9 Dec 2026; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `formal-and-colloquial-pairs`
- **Form:** the pair table (*tidak*/*nggak*, *sudah*/*udah*, *saja*/*aja*, *bagaimana*/*gimana*, *seperti*/*kayak*, *membuat*/*bikin*), KBBI *cak* [V-doc: map].
- **Use:** every day; the gap between written and spoken Indonesian.
- **Pitfalls:** Register slips: both accepted in any answer; formal tasks show the *baku* form as the model.
- **Teach and prove:** paired cards with register badge; listening items in colloquial speech. Mastery: recognises both members of the top 30 pairs.
- **Sources:** map row: KBBI cak labels [V]; CJI [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `place-nouns-atas-bawah-dalam`
- **Form:** *di*/*ke*/*dari* + *atas*, *bawah*, *dalam*, *luar*, *depan*, *belakang*, *samping*, *sebelah*, *antara*, *dekat*; added today.
- **Use:** Indonesian expresses on, under, in, behind with a preposition plus a place noun; the noun can stand alone in answers.
- **Pitfalls:** en, es, fr learners treat *atas* as a preposition and drop *di*; hi learners place it after the noun.
- **Teach and prove:** room picture items, then direction items with *ke*. Mastery: correct *di* + place noun in 9 of 10.
- **Sources:** map row: TBBBI [I]; SAD [I]; added 9 Dec 2026 (G15); notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `unaspirated-stops-and-final-h`
- **Form:** unaspirated *p*, *t*, *k* (en and zh learners aspirate); *h* audible between like vowels and lightly at word end; added today.
- **Use:** Every *p*, *t*, *k*; *h* between like vowels and at word end.
- **Pitfalls:** en learners aspirate initial stops; zh learners map *p*, *t*, *k* onto pinyin's aspirated *p*, *t*, *k* (hi learners already have unaspirated stops, a positive transfer); fr learners drop *h* [I].
- **Teach and prove:** Card shows: "no puff of air" hint for en, hi, zh speakers. Minimal-pair family: none in Indonesian; the contrast is accent, not meaning. Scoring: feedback only; aspiration does not change meaning. Full entry: `docs/curriculum/phonology/id.md`.
- **Sources:** map row: SAD [I]; added 9 Dec 2026 (P1); notes text by the AI author from the reference grammars as recalled, not re-read [I].

## A2

### `men-prefix`
- **Form:** *meN-* with allomorphs *me-*, *mem-*, *men-*, *meng-*, *meny-*, *menge-*; root-initial *p*, *t*, *k*, *s* drop (*meny-* + root without *s*); *menge-* before one-syllable roots.
- **Use:** active transitive and many intransitive verbs; the voice that keeps the doer first; dominant in writing.
- **Pitfalls:** all groups keep the dropped consonant or pick the wrong nasal; looking up the prefixed form in a dictionary.
- **Teach and prove:** root-finding drills (strip the prefix, restore the consonant), then forming. Mastery: root recovered for 18 of 20 prefixed verbs, including *k*/*p*/*t*/*s* loss.
- **Sources:** map row: TBBBI [I]; MAL [V, secondary]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `ber-prefix`
- **Form:** *ber-* (*be-* before *r* and some roots, *bel-* in one fixed word).
- **Use:** intransitive activity, having or wearing, doing together, and state.
- **Pitfalls:** learners add an object after a *ber-* verb; confuse *ber-* and *meN-* forms of one root.
- **Teach and prove:** sort *ber-* vs *meN-* by whether there is an object. Mastery: correct choice in pair items.
- **Sources:** map row: TBBBI [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `di-passive`
- **Form:** *di-* + root (plus *-kan*/*-i*), doer with *oleh* or spoken *sama*, often omitted.
- **Use:** used when the patient is the topic, with third-person or unspecified doers; very common in signs, news and speech.
- **Pitfalls:** en, fr, es learners avoid it; learners use *di-* with first- or second-person doers (B1 `object-focus` fixes this).
- **Teach and prove:** sign and notice reading; transform active to *di-* in topic-shift items. Mastery: recognition in authentic signs; production with third-person doers.
- **Sources:** map row: TBBBI [I]; SAD [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `di-joined-or-apart`
- **Form:** *di-* joined to verbs; *di* written apart before places (EYD [V-doc: map]).
- **Use:** a spelling rule that also marks the grammar; native writers often slip.
- **Pitfalls:** all groups, and natives online; graded as a spelling note, not a grammar error (brief §2.3).
- **Teach and prove:** proofreading items. Mastery: correct spacing in 9 of 10.
- **Sources:** map row: EYD kata depan [V]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `suffix-kan`
- **Form:** *-kan* on verbs and adjectives, with *meN-* or *di-*.
- **Use:** causative (make something X), benefactive (do for someone), and in requests with *tolong*.
- **Pitfalls:** over-use with intransitive meanings; confusion with *-i* (B1).
- **Teach and prove:** pairs of root and *-kan* form with meaning choice. Mastery: causative and benefactive readings recognised.
- **Sources:** map row: TBBBI [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `ter-prefix`
- **Form:** *ter-*.
- **Use:** accidental action, resulting state, ability in negatives, and the superlative with adjectives.
- **Pitfalls:** reading every *ter-* as superlative; en learners miss the accidental sense.
- **Teach and prove:** sort by sense with picture support. Mastery: correct sense in context for 8 of 10.
- **Sources:** map row: TBBBI [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `belum-pernah-masih`
- **Form:** *belum*, *pernah*, *tidak pernah*, *masih*, *baru*.
- **Use:** not yet (polite, leaves the door open), ever/never, still, just.
- **Pitfalls:** answering "no" where *belum* is expected (sounds final or rude); en learners use *pernah* for "once upon a time" only.
- **Teach and prove:** reply-choice items (is it *belum* or *tidak*?). Mastery: *belum* in experience and plan questions.
- **Sources:** map row: TBBBI [I]; usage [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `yang-relative-clauses`
- **Form:** noun + *yang* + clause; the relativised noun must be subject, so objects need a *di-* or object-focus verb.
- **Use:** who, which, that; very frequent in writing.
- **Pitfalls:** zh, hi, en learners put the clause before the noun; all use an active verb when the noun is the object.
- **Teach and prove:** combining items (two facts into one noun phrase). Mastery: correct voice inside the clause.
- **Sources:** map row: TBBBI [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `comparatives`
- **Form:** *lebih ... daripada*/spoken *dari*, *kurang*, *paling*, *ter-*, *sama ... dengan*, *se-*.
- **Use:** comparison, superlative, equality.
- **Pitfalls:** omitting *lebih*; double marking *paling* + *ter-*.
- **Teach and prove:** compare two items; ranking three. Mastery: all three degrees.
- **Sources:** map row: TBBBI [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `conjunctions-and-sequence`
- **Form:** *dan*, *tapi*/*tetapi*, *atau*, *karena*/spoken *soalnya*, *jadi*, *terus*, *habis itu*, *lalu*.
- **Use:** joining clauses; *terus* and *habis itu* dominate spoken narration.
- **Pitfalls:** clause-initial *dan* over-used by en learners.
- **Teach and prove:** joining tasks with spoken and written variants. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.
- **Sources:** map row: TBBBI [I]; CJI [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `kalau-and-waktu`
- **Form:** *kalau*/*jika*/*apabila* (if), *waktu*/*ketika*/spoken *pas* (when).
- **Use:** conditions and time clauses with no verb change; *kalau* also "as for" and "when (future)".
- **Pitfalls:** en, es, fr look for a tense shift; confusing *kalau* and *waktu* for future "when".
- **Teach and prove:** choose the connector by meaning. Mastery: correct choice in 8 of 10. *pas* flagged for AI-reviewer and corpus check (map §6 item 11).
- **Sources:** map row: TBBBI [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `nya-functions`
- **Form:** *-nya* as object pronoun, owner, definite marker, and in fixed words (*kayaknya*, *katanya*).
- **Use:** one of the most frequent forms in the language.
- **Pitfalls:** reading every *-nya* as "his/her".
- **Teach and prove:** tap-to-explain items on authentic text; classify the function. Mastery: correct function in 8 of 10.
- **Sources:** map row: TBBBI [I]; SAD [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `doubling-for-meaning`
- **Form:** full doubling for intensity, manner and "every"; words that exist only doubled; sound-symbolic doubles.
- **Use:** meaning varies with the root class.
- **Pitfalls:** treating every double as plural.
- **Teach and prove:** sense classification with context. Mastery: correct sense in 8 of 10.
- **Sources:** map row: TBBBI [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `juga-and-pun`
- **Form:** *juga*; *pun* (even, also), written apart; *pun* after question words for "any" (*apa pun*, *siapa pun*). EYD V's joined list [V, read 9 Dec 2026, ejaan.kemendikdasmen.go.id/eyd/penulisan-kata/partikel/]: *adapun*, *andaipun*, *ataupun*, *bagaimanapun*, *biarpun*, *jikapun*, *kalaupun*, *kendatipun*, *maupun*, *meskipun*, *sekalipun*, *sementangpun*, *sungguhpun*, *walaupun*.
- **Use:** *juga* is spoken and written; *pun* mainly written.
- **Pitfalls:** joining *pun* outside the list; writing *bagaimanapun* apart by analogy with *apa pun*.
- **Teach and prove:** spelling and placement items. Mastery: 8 of 10 spellings correct, including *bagaimanapun*.
- **Sources:** map row: TBBBI [I]; EYD pun [V]; EYD partikel [V 9 Dec 2026]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `purpose-untuk-and-biar`
- **Form:** *untuk*, *buat* (spoken), *supaya*, *agar*, *biar* (spoken).
- **Use:** in order to (with a verb), for (with a noun), so that (with a clause).
- **Pitfalls:** *untuk* with a full clause; *biar* in formal writing. *biar* flagged for AI-reviewer and corpus check (map §6 item 11).
- **Teach and prove:** connector choice by register. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.
- **Sources:** map row: TBBBI [I]; CJI [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `pe-and-an-nouns`
- **Form:** *peN-* (doer, tool), *-an* (result, thing).
- **Use:** reading aid: word families from one root.
- **Pitfalls:** assuming every *pe-* word is a person.
- **Teach and prove:** guess the meaning from root plus affix. Mastery: 7 of 10 unseen derived nouns.
- **Sources:** map row: TBBBI [I]; MAL [V, secondary]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `nasal-prefix-colloquial`
- **Form:** bare nasal *ng-*, *ny-*, *m-*, *n-* on the root, following the *meN-* sound rules (KBBI *ngomong* *cak* [V-doc: map]).
- **Use:** the commonest verb form in casual video; recognised from A2, produced only in casual tasks.
- **Pitfalls:** failing to find the root; producing it in formal writing.
- **Teach and prove:** listening root-finding; the tap card shows root and *meN-* form. Mastery: root found for 8 of 10 heard forms. Feed: tap-card look-ups plus an in-clip check that the standard form is recovered; production only in casual Say-it tasks.
- **Sources:** map row: CJI [I]; KBBI ngomong (cak) [V]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `shopping-money-vocab`
- **Form:** prices, discounts (*diskon*), cash, QR payment (*QRIS* [I]), e-wallets, receipts, quantities; the commonest *ke-...-an* too-X forms (too big, too small, too expensive) as recognised whole words ahead of `ke-an-nouns` (reviewer A3). Size and band: ~50 lemmas; band 1,000–3,000.
- **Use:** Paying, bargaining, QR and e-wallet payment.
- **Pitfalls:** Reading the dot in prices as a decimal point; not recognising the *ke-...-an* too-X forms (too expensive) as whole words.
- **Teach and prove:** checkout scenes; price dictation. Mastery: 8 of 10 prices taken down correctly and 80% recall of the set. Each word card carries: loan spelling, register.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `travel-transport-vocab`
- **Form:** *kereta*, *KRL*, *bus*, *ojek*, ride-hailing, ferries, flights, tickets, announcements. Size and band: ~60 lemmas.
- **Use:** Commuting, booking rides and tickets, listening to announcements.
- **Pitfalls:** *kereta* means train in Indonesia but car in Malaysia [I]; Malaysian transport words from Malay materials.
- **Teach and prove:** announcement listening. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps. Each word card carries: Malaysian flag where meaning differs (*kereta* is "car" in Malaysia [I]).
- **Sources:** map row: CEFR; setting [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `health-vocab`
- **Form:** illness, *puskesmas*, *klinik*, *apotek*, *sakit* + body part, *masuk angin* as a culture-bound complaint. Size and band: ~50 lemmas.
- **Use:** At the puskesmas, the clinic or the pharmacy.
- **Pitfalls:** Treating culture-bound complaints such as *masuk angin* as a literal cold wind; *sakit* + body part order.
- **Teach and prove:** pharmacy role play. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps. Each word card carries: culture note for culture-bound conditions.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `daily-routine-vocab`
- **Form:** the day's routine with *ber-* verbs and time words; *mandi*, *sholat*/*salat* (recognised). Size and band: ~40 lemmas.
- **Use:** Describing a day, habits and times.
- **Pitfalls:** Adding *sudah* to every past action; dropping *ber-* in writing where the routine verb needs it.
- **Teach and prove:** describe a day. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps. Each word card carries: *ber-*/bare verb pairing.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `leisure-sports-vocab`
- **Form:** hobbies, badminton, football, *nongkrong*, going out. Size and band: ~50 lemmas.
- **Use:** Hobbies, invitations and weekend plans.
- **Pitfalls:** Using colloquial leisure words (*nongkrong*) in formal writing; English sports words said the English way when an Indonesian form is current.
- **Teach and prove:** preference and invitation tasks. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps. Each word card carries: register badge for colloquial items.
- **Sources:** map row: CEFR; usage [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `describing-people`
- **Form:** appearance, character; polite euphemisms for weight and age. Size and band: ~50 lemmas.
- **Use:** Describing appearance and character.
- **Pitfalls:** Imitating direct comments on weight and age, which are common in Indonesian small talk but risky from a learner [I].
- **Teach and prove:** describe a person card. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps. Each word card carries: politeness note on body comments (common in Indonesian small talk [I], but learners should not imitate it with strangers).
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `feelings-vocab`
- **Form:** feelings with *ter-* states, spoken *kesel*, *bete*, *seneng*; *malu* (shy/ashamed) as a culture-weighted word. Size and band: ~40 lemmas.
- **Use:** Saying how you feel, reacting to news and clips.
- **Pitfalls:** Using spoken *kesel*, *bete*, *seneng* in formal writing; reading *malu* as only embarrassed (it covers shy and ashamed).
- **Teach and prove:** emotion-matching clips. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps. Each word card carries: register badge.
- **Sources:** map row: CEFR; usage [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `nature-and-animals-vocab`
- **Form:** forest, sea, volcano, plants, animals, doubled names. Size and band: ~50 lemmas.
- **Use:** Travel, documentaries and children's media.
- **Pitfalls:** Halving names that exist only doubled (*kupu-kupu* type); dropping the hyphen in doubles.
- **Teach and prove:** picture labelling; documentary clips. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps. Each word card carries: whether the name is only doubled.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `two-e-sounds`
- **Form:** schwa vs *é* in words spelled alike (EYD V's *ê* examples [V, read 9 Dec 2026]).
- **Use:** Telling apart words written alike with schwa or *é*.
- **Pitfalls:** Reading by the spelling alone; es and pt learners have no schwa [I].
- **Teach and prove:** Card shows: the vowel mark; **tests** the S3 reading aid that `six-vowels` introduces, before the fade at B1. Minimal-pair family: homographs differing only in the *e* vowel. Scoring: transcript-only today: a wrong vowel can yield a different word, which the transcript reveals; phoneme scoring later. Full entry: `docs/curriculum/phonology/id.md`.
- **Sources:** map row: EYD ê examples [V]; SAD [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `diphthongs-ai-au-ei-oi`
- **Form:** written *ai*, *au*, *ei*, *oi*; spoken monophthongs *e*, *o* for final *-ai*, *-au* (EYD [V-doc: map]; CJI [I]).
- **Use:** Final *-ai* and *-au* in speech and writing.
- **Pitfalls:** Writing the spoken monophthong in formal tasks; not recognising the spoken form in clips [I].
- **Teach and prove:** Card shows: both pronunciations with badge. Minimal-pair family: none; a register marker. Scoring: both accepted. Full entry: `docs/curriculum/phonology/id.md`.
- **Sources:** map row: EYD diphthongs [V]; CJI [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `loanword-sounds`
- **Form:** *f*, *v*, *z* in loans (*v* usually said as *f*); clusters kept or broken; English insertions said the English way.
- **Use:** Loans with *f*, *v*, *z* and clusters; English insertions.
- **Pitfalls:** Saying *v* as an English *v* where speakers say *f*; inserting or deleting vowels in clusters [I].
- **Teach and prove:** Card shows: the common variants. Minimal-pair family: *f*/*p* in older loans (variant spellings). Scoring: feedback only. Full entry: `docs/curriculum/phonology/id.md`.
- **Sources:** map row: EYD letter v [V]; usage [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `everyday-connectors`
- **Form:** *dan*, *tapi*, *karena*, *jadi*, *terus*.
- **Use:** short messages and spoken accounts.
- **Pitfalls:** Register slips: *terus* spoken; *lalu* written.
- **Teach and prove:** join three facts; mastery = two different connectors used correctly.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `invitations-and-arrangements`
- **Form:** *yuk*, *ayo*, *mau nggak*, *boleh*; *nanti* as a non-committal deferral; *belum* + *tahu* as a soft not-yet answer (labels replace the clause-like frames, reviewer A13).
- **Use:** inviting, accepting, declining softly.
- **Pitfalls:** Register slips: indirect refusal is the norm [I]; a flat *tidak* sounds harsh.
- **Teach and prove:** decline-with-reason role play; mastery = soft refusal with a reason in 4 of 5 role plays.
- **Sources:** map row: CEFR; usage [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `online-transactions`
- **Form:** *pesan*, *bayar*, *kirim*, *konfirmasi*, *resi*.
- **Use:** booking, ordering and paying in apps; confirmation messages.
- **Pitfalls:** Register slips: app language is neutral-formal; chat with sellers is colloquial.
- **Teach and prove:** read a confirmation, answer questions. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.
- **Sources:** map row: CEFR (as French D9) [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `relaying-the-main-point`
- **Form:** *katanya*, *kata* + person, *yang penting*.
- **Use:** passing on a notice or announcement.
- **Pitfalls:** Register slips: neutral.
- **Teach and prove:** listen, summarise in one line. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.
- **Sources:** map row: CEFR (as French D9) [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `group-task-language`
- **Form:** *gimana kalau*, *menurut kamu*, *setuju*, *bagi*.
- **Use:** simple shared tasks.
- **Pitfalls:** Register slips: peer register; *Anda* never used here.
- **Teach and prove:** collaborative task with the AI partner. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.
- **Sources:** map row: CEFR (as French D9) [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `telling-what-you-did`
- **Form:** *udah*, *tadi*, *kemarin*, *terus*, *habis itu*; verb chains.
- **Use:** recounting the day or weekend.
- **Pitfalls:** Register slips: spoken narration.
- **Teach and prove:** picture-sequence narration; mastery = five events in order.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `polite-requests`
- **Form:** *tolong* + verb (*-kan*), *minta*, *bisa ... nggak*, *boleh*, softeners *ya*, *dong*, *sebentar*; *silakan*/*tolong* + a *di-* verb (with *-nya* on the object) as a polite request or offer (reviewer A12) [I].
- **Use:** asking for things and favours.
- **Pitfalls:** Register slips: *dong* is intimate and can sound pushy to strangers [I].
- **Teach and prove:** request scenes by interlocutor; recognising the *di-* request form in service clips. Mastery: right softener for the listener in 8 of 10 scenes.
- **Sources:** map row: CEFR; usage [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `informal-messages`
- **Form:** chat spellings (*gak*, *yg*, *dgn*, *udh*, *bgt*), *wkwk*, emoji, English insertions.
- **Use:** chat and social media.
- **Pitfalls:** Register slips: accepted in informal-message tasks only.
- **Teach and prove:** read chat threads; write a reply. Spellings flagged for AI-reviewer and corpus check (map §6 item 11). Mastery: the right register choice in 8 of 10 scene items.
- **Sources:** map row: IndoCollex [V licence]; usage [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `everyday-religious-formulas`
- **Form:** recognition first; when a learner may use them.
- **Use:** greetings and formulas heard daily (*Insyaallah*, *Alhamdulillah*, *Assalamualaikum*) and those of other faiths.
- **Pitfalls:** Register slips: never in jokes; never assumed of the learner's faith.
- **Teach and prove:** recognition and appropriate-response items; reviewed by AI reviewers for balance across faiths. Mastery: the right register choice in 8 of 10 scene items.
- **Sources:** map row: Usage [I]; respect (judgement); notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `indonesia-malaysia-differences`
- **Form:** frequent differing words and false friends; Indonesian produced, Malaysian recognised.
- **Use:** online material from Malaysia.
- **Pitfalls:** Register slips: Malaysian words flagged, not marked as grammar errors.
- **Teach and prove:** sort words by country; mastery = no Malaysian forms in production.
- **Sources:** map row: ms map [V-doc]; MAL [V, secondary]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `jakarta-gue-lo`
- **Form:** *gue*, *lo*/*lu* (KBBI *cak* [V-doc: map]); *aku*/*kamu* as the safe informal pair.
- **Use:** peers, online, Jakarta settings.
- **Pitfalls:** Register slips: brash to elders and outside Jakarta [I]; peer scenes only.
- **Teach and prove:** scene-appropriateness items. Mastery: the right register choice in 8 of 10 scene items. Feed: tap-card look-ups plus an in-clip check that the standard form is recovered; production only in casual Say-it tasks.
- **Sources:** map row: KBBI gue, lu (cak) [V]; CJI [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `negative-pronouns-and-scope`
- **Form:** *tidak ada yang*, doubled *apa-apa*/*siapa-siapa* after a negative, *sama sekali*, *bukan* placed before the negated part; added today.
- **Use:** nobody, nothing, not at all; and correcting one element.
- **Pitfalls:** es, pt, fr learners look for a negative pronoun word; en learners use *tidak* + *siapa* without doubling.
- **Teach and prove:** answer-transform items ("nothing" answers); scope items with *bukan*. Mastery: 8 of 10.
- **Sources:** map row: TBBBI [I]; added 9 Dec 2026 (G9); notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `frequency-and-habit-words`
- **Form:** *selalu*, *sering*, *biasanya*, *kadang-kadang*, *jarang*, *tidak pernah*; *setiap*/*tiap*; *selama*; spoken habitual *suka* recognised; added today.
- **Use:** habits and frequency without a verb form; *suka* as "tend to" is colloquial [I].
- **Pitfalls:** reading spoken *suka* as "like".
- **Teach and prove:** routine descriptions; placement tiles. Mastery: routine description with three frequency words.
- **Sources:** map row: TBBBI [I]; usage [I]; added 9 Dec 2026 (G8, G16); notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `ordinals-fractions-and-approximates`
- **Form:** *pertama*; *ke-* + numeral after the noun (figure form *ke-2*); *setengah*, *seperempat*, *per*; *puluhan*, *ratusan*, *ribuan*; *kedua-duanya*, *ketiganya*; added today.
- **Use:** dates, floors, rankings, recipes and news numbers.
- **Pitfalls:** placing the ordinal before the noun; confusing *kedua* (second / both).
- **Teach and prove:** floor and ranking items; recipe fractions. Mastery: 8 of 10. The hyphen rule for *ke-* with figures is [I] (verify in EYD V).
- **Sources:** map row: TBBBI [I]; added 9 Dec 2026 (G14); notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `verb-chains`
- **Form:** two verbs in a row without a linker (motion verb + activity verb is the commonest type).
- **Use:** everyday speech; re-levelled B2 → A2 today because it appears in the simplest narration.
- **Pitfalls:** en learners insert *dan* or *untuk* everywhere (accepted, but noted as heavy).
- **Teach and prove:** listening recognition, then productive narration. Mastery: natural chains in `telling-what-you-did`.
- **Sources:** map row: TBBBI [I]; re-levelled B2 to A2, 9 Dec 2026; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `holidays-and-calendar-vocab`
- **Form:** national days; *Lebaran*/*Idulfitri*, *Natal*, *Nyepi*, *Waisak*, *Imlek*; *puasa*, *mudik*, *THR*, *cuti bersama*; Islamic month names recognised; added today. Size and band: ~40 items, pinned.
- **Use:** Greetings and plans around holidays, news about *mudik* and *THR*.
- **Pitfalls:** Naming only Muslim holidays; joking about religious observance; not knowing *cuti bersama*. Reviewed for balance across faiths (never-auto list).
- **Teach and prove:** calendar items and news headlines; reviewed for religious balance (map §6 item 8). Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps. Each word card carries: which community observes it; respectful framing.
- **Sources:** map row: Usage [I]; setting (judgement); added 9 Dec 2026 (V4); notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `tahu-kenal-and-confusable-verbs`
- **Form:** *tahu* (know a fact, know that or whether) against *kenal* (know a person, place or thing by acquaintance); *pinjam* and *meminjam* (borrow) against *meminjamkan* (lend); *membawa*/spoken *bawa* for both bring and take; *pergi* (go away, leave) against *berangkat* (set off, depart on a trip). Size and band: about eight verbs; in `id_50k.txt` *tahu* (form rank 19), *pergi* (36), *membawa* (223), *bawa* (281), *kenal* (565) and *berangkat* (993) are in the top 1,000 forms, but the borrow/lend family is not (*meminjam* 3,394, *pinjam* 4,011, *meminjamkan* 7,189) [V computed, 9 Dec 2026], so that pair is pinned.
- **Use:** Talking about knowing facts and people, borrowing and lending, bringing and leaving; daily from A2.
- **Pitfalls:** en learners use *tahu* for knowing a person; es, pt and fr learners can map their own split (*saber*/*conocer*, *saber*/*conhecer*, *savoir*/*connaître*), and zh and hi learners theirs (*zhīdào*/*rènshi*, *jānnā*/*pahcānnā*), though the boundaries are not identical; en learners use *pinjam* for lend; looking for two verbs for bring and take [I].
- **Teach and prove:** Contrast card per pair with a meaning picture; choose-the-form items in scenes (a fact or a person; borrow or lend); typed fill-blank for *meminjamkan*. Mastery: the right member of each pair in 8 of 10 scene items and one productive use of *kenal* and of *meminjamkan*. Feed: a tap on the verb plus an in-clip check of what is known or lent.
- **Sources:** TBBBI [I]; SAD [I]; *tahu*/*kenal* split as in the reference grammars as recalled, not re-read [I]; added in the migration to `docs/languages/STANDARD.md`, 9 Dec 2026, not seen by the two reviewers (`reviews/id.md`, post-review changes).

### `beliau-and-respectful-reference`
- **Form:** *beliau*; *Bapak*/*Ibu* + name in the third person.
- **Use:** talking about elders, teachers, officials; added today.
- **Pitfalls:** Register slips: *dia* for people of standing sounds disrespectful [I]; *beliau* never for oneself or for children.
- **Teach and prove:** choose the reference form by person; news listening. Mastery: the right register choice in 8 of 10 scene items.
- **Sources:** map row: TBBBI [I]; SAD [I]; added 9 Dec 2026 (G29, R1); notes text by the AI author from the reference grammars as recalled, not re-read [I].

## B1

### `suffix-i`
- **Form:** *-i* with *meN-*/*di-*.
- **Use:** acting on a location or person (locative/goal object), repeated action; contrasts with *-kan*, which moves or causes the object.
- **Pitfalls:** swapping *-i* and *-kan* on the same root (the most common affix error at B1 [I]).
- **Teach and prove:** minimal-meaning pairs on one root with picture support. Mastery: correct choice in 8 of 10.
- **Sources:** map row: TBBBI [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `memper-verbs`
- **Form:** *memper-*, *memper-...-kan*, *memper-...-i*; passive *diper-*.
- **Use:** make more X (with adjectives), treat as, make happen; formal register.
- **Pitfalls:** reading *memper-* as *meN-* + *per-* root.
- **Teach and prove:** recognition first; production in formal writing tasks. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.
- **Sources:** map row: TBBBI [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `ke-an-nouns`
- **Form:** *ke-...-an*.
- **Use:** abstract nouns from adjectives and verbs; adversative "be affected by" (caught by rain, left behind); and on adjectives, **too X** (too big, too expensive), everyday in shops and clothing in both registers (resolver, 9 Dec 2026, reviewer A3) [I].
- **Pitfalls:** missing the adversative sense; reading the too-X form as an abstract noun.
- **Teach and prove:** classify abstract noun vs adversative vs too-X reading; the too-X forms already met as whole words in `shopping-money-vocab` are the bridge. Mastery: 8 of 10.
- **Sources:** map row: TBBBI [I]; too-X sense added, resolver 9 Dec 2026; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `pe-an-and-per-an-nouns`
- **Form:** *peN-...-an* (process, from *meN-* verbs), *per-...-an* (from *ber-* verbs or roots).
- **Use:** the process and result nouns of news and forms.
- **Pitfalls:** confusing the two shapes; wrong nasal.
- **Teach and prove:** link noun to verb family. Mastery: correct verb partner for 8 of 10.
- **Sources:** map row: TBBBI [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `object-focus`
- **Form:** object first, then a pronoun doer (or its clitic *ku-*/*kau-*) directly before the bare verb; no *di-* with first or second person.
- **Use:** topicalised object with a pronoun doer; frequent in speech and writing; the joined *ku-*/*kau-* doers are recognised here (songs, captions, writing) [I].
- **Pitfalls:** *di-* with *saya*; inserting a word between pronoun and verb.
- **Teach and prove:** transform items with pronoun doers; error spotting. Mastery: no *di-* + first-person doer in 10 items.
- **Sources:** map row: SAD [I]; TBBBI [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `ke-accidental-colloquial`
- **Form:** spoken *ke-* (sometimes *ke-...-an*) for *ter-*; *kena* + verb for an unpleasant event.
- **Use:** recognised from B1, produced optionally in casual tasks.
- **Pitfalls:** confusing with the preposition *ke*.
- **Teach and prove:** listening items with *ter-* equivalents shown on the card. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct. Feed: tap-card look-ups plus an in-clip check that the standard form is recovered; production only in casual Say-it tasks.
- **Sources:** map row: CJI [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `suffix-in-colloquial`
- **Form:** *-in* replacing *-kan* and *-i* on spoken verbs; the Jakarta *-an* on adjectives and verbs for "more X" or "get on with it" (recognised, reviewer A12) [I; CJI].
- **Use:** Jakarta speech and online; never in formal writing.
- **Pitfalls:** using it in formal tasks; failing to map it back to *-kan* or *-i*.
- **Teach and prove:** listening root and suffix recovery; register-choice items. Mastery: standard form recovered for 8 of 10 *-in* verbs; *-in* never produced in formal tasks. Feed: tap-card look-ups plus an in-clip check that the standard form is recovered; production only in casual Say-it tasks.
- **Sources:** map row: CJI [I]; IndoCollex [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `reporting-bilang-and-bahwa`
- **Form:** *kata*, *bilang* (spoken), *mengatakan*, *bahwa* (written, often omitted in speech), *katanya*.
- **Use:** reported speech with no tense or person shift beyond pronouns; *katanya* for hearsay.
- **Pitfalls:** en, es, fr learners shift time words; overusing *bahwa* in speech.
- **Teach and prove:** report a short exchange. *bilang* flagged for AI-reviewer and corpus check (map §6 item 11). Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.
- **Sources:** map row: TBBBI [I]; CJI [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `time-clauses`
- **Form:** *waktu*, *ketika*, *sebelum*, *sesudah*/*setelah*, *sejak*, *sampai*, *sambil*, *selama*.
- **Use:** temporal subordination without verb change; *sambil* for simultaneous action.
- **Pitfalls:** *sejak* vs *selama* confusion.
- **Teach and prove:** timeline items. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.
- **Sources:** map row: TBBBI [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `concession-and-condition`
- **Form:** *walaupun*, *meskipun*, *biarpun* (joined, EYD [V-doc: map]), *kalau nggak*, *seandainya*, *andaikan*.
- **Use:** although, otherwise, hypotheses.
- **Pitfalls:** adding *tapi* after *walaupun* (common in speech too [I]; accepted in speaking, noted in writing).
- **Teach and prove:** connector choice; writing tasks. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.
- **Sources:** map row: TBBBI [I]; EYD pun joined [V]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `reciprocal-and-rhyming-doubles`
- **Form:** *saling*; doubled verbs with affixes for "each other"; rhyming and partial doubles; *ber-...-an* for many doers or scattered action (recognised, reviewer A12).
- **Use:** reciprocity, variety, playful pairs, crowds arriving or running.
- **Pitfalls:** using *saling* with a reflexive meaning.
- **Teach and prove:** recognition in context. Mastery: meaning type (each other, variety, many doers) chosen for 8 of 10 forms.
- **Sources:** map row: TBBBI [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `quantifiers`
- **Form:** *semua*, *setiap*, *tiap*, *beberapa*, *sebagian*, *segala*, *para*.
- **Use:** before nouns; *para* only for people.
- **Pitfalls:** doubling after a quantifier.
- **Teach and prove:** cloze items. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.
- **Sources:** map row: TBBBI [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `se-prefix-uses`
- **Form:** *se-* for one, as ... as, the same, as soon as; *se-...-nya* adverbs are in `adverbs-dengan-secara-and-se-nya`.
- **Use:** multiple senses from one prefix.
- **Pitfalls:** reading every *se-* as "one".
- **Teach and prove:** sense classification. Mastery: sense chosen for 8 of 10 *se-* words.
- **Sources:** map row: TBBBI [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `nya-exclamations-and-topics`
- **Form:** adjective + *-nya* (exclamation); topic *-nya* in *masalahnya*, *sebenarnya*, *rupanya*.
- **Use:** spoken emphasis and framing.
- **Pitfalls:** reading these as possessives.
- **Teach and prove:** tap-to-explain on clips. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.
- **Sources:** map row: TBBBI [I]; usage [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `guessing-and-advice-words`
- **Form:** *mungkin*, *kayaknya*, *sepertinya*, *pasti*, *harusnya*, *sebaiknya*, spoken *mending*.
- **Use:** epistemic and advisory modality.
- **Pitfalls:** *pasti* over-used for "probably". *mending* flagged for AI-reviewer and corpus check (map §6 item 11).
- **Teach and prove:** certainty scale items. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.
- **Sources:** map row: TBBBI [I]; usage [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `sendiri-and-diri`
- **Form:** *sendiri*, *diri*, *diri sendiri*, *dirinya*.
- **Use:** own, by oneself, the self (reflexive).
- **Pitfalls:** using *sendiri* for "alone" vs "oneself" interchangeably.
- **Teach and prove:** sense items. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.
- **Sources:** map row: TBBBI [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `pronoun-clitics-ku-mu`
- **Form:** *-ku*, *-mu* joined; *ku-*, *kau-* joined before a bare verb, and the free *kau*/*engkau*, recognised from B1 (moved from C1 by the resolver, 9 Dec 2026, reviewer A2; EYD writes them joined [V-doc: map]).
- **Use:** casual speech, chat, songs, social captions; *ku-*/*kau-* + bare verb is also the written object-focus form with a first- or second-person doer. Productive with *aku*/*kamu*, never with *saya*; *ku-*/*kau-* are recognised, not required in production.
- **Pitfalls:** mixing *saya* with *-ku*; reading *ku-* + verb as a noun.
- **Teach and prove:** register-consistency items; song-lyric and caption lines where the learner names the doer of a *ku-*/*kau-* verb. Mastery: no *saya* + *-ku* mixes in 10 items and the doer named in 8 of 10 *ku-*/*kau-* lines.
- **Sources:** map row: EYD kata ganti [V]; SAD [I]; ku-/kau- moved here from C1, resolver 9 Dec 2026; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `work-and-study-vocab`
- **Form:** jobs, offices, applications, schools, universities, *skripsi*, *magang*. Size and band: ~80 lemmas; band 2,000–4,000.
- **Use:** Job ads, applications, school and university.
- **Pitfalls:** Not linking acronyms to their full forms; Malaysian school and work terms.
- **Teach and prove:** job-ad reading; interview role play. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps. Each word card carries: acronym links where relevant.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `technology-internet-vocab`
- **Form:** devices, apps, online services; English loans in Indonesian spelling and the English forms in use. Size and band: ~60 lemmas.
- **Use:** Apps, devices, online services.
- **Pitfalls:** Assuming every English tech word is used as is; not recognising the Indonesian-spelt loan of an English word.
- **Teach and prove:** app-instruction reading. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps. Each word card carries: whether the Indonesian coinage or the English form is more common [I, check on the list].
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `housing-vocab`
- **Form:** *kos*, *kontrakan*, deposits, utilities, *RT*/*RW* neighbourhood units. Size and band: ~50 lemmas.
- **Use:** Renting a *kos* or *kontrakan*, utilities, the neighbourhood units.
- **Pitfalls:** Not knowing what *RT* and *RW* are; reading rental abbreviations letter by letter.
- **Teach and prove:** rental ad reading. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps. Each word card carries: culture note on *RT*/*RW*.
- **Sources:** map row: CEFR; setting [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `everyday-admin-vocab`
- **Form:** *KTP*, *KK*, permits, banks, forms, official letters. Size and band: ~50 lemmas.
- **Use:** Forms, offices, banks and official letters.
- **Pitfalls:** Reading *KTP* and *KK* as plain letters without knowing the documents; informal register in official letters.
- **Teach and prove:** form filling; notice reading. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps. Each word card carries: acronym expansion.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `false-friends`
- **Form:** look-alikes per native language (en, es, pt, fr loans with shifted meaning; Malaysian look-alikes). Size and band: ~20 per native language.
- **Use:** Reading and listening wherever loans from the learner's language appear.
- **Pitfalls:** Loans spelt the Indonesian way that shifted meaning, keyed by native language; Malaysian look-alikes with a different Indonesian sense [I].
- **Teach and prove:** meaning-choice items. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps. Each word card carries: the native language it applies to; built with reviewers, not intuition.
- **Sources:** map row: CEFR; contrast notes [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `root-word-families`
- **Form:** one root and its derived family, to guess unknown words. Size and band: the top 200 productive roots.
- **Use:** Guessing unknown derived words while reading and listening.
- **Pitfalls:** Over-stripping (taking a root-like ending for an affix); not reversing the meN- nasal change to find the root.
- **Teach and prove:** guess-the-meaning of unseen derived words. Mastery: 7 of 10. Each word card carries: root, affixed members, transparent vs own-meaning flag (counting rule, map §3).
- **Sources:** map row: TBBBI [I]; MAL [V, secondary]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `connected-speech-reductions`
- **Form:** dropped first syllables, *gitu*/*gini*, *emang*, fused forms.
- **Use:** Fast speech in vlogs, podcasts and talk shows.
- **Pitfalls:** Not recognising a reduced form as the full word; producing reductions in formal speech [I].
- **Teach and prove:** Card shows: the full form under the reduced one. Minimal-pair family: full vs reduced form of the same word. Scoring: recognition only; full or reduced production accepted. Full entry: `docs/curriculum/phonology/id.md`.
- **Sources:** map row: CJI [I]; KBBI gimana [V]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `particle-intonation`
- **Form:** pitch on *ya*, *kan*, *dong*, *sih* changes the attitude read.
- **Use:** Particles *ya*, *kan*, *dong*, *sih* in speech.
- **Pitfalls:** Flat pitch on particles, which can read as curt or presumptuous [I].
- **Teach and prove:** Card shows: contour per particle use. Minimal-pair family: same particle with rising vs falling pitch (described). Scoring: not scored; feedback only. Full entry: `docs/curriculum/phonology/id.md`.
- **Sources:** map row: SAD [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `discourse-particles`
- **Form:** *sih*, *dong*, *kok*, *deh*, *kan*, *lho*/*loh*, *nih*, *tuh*, *kek*; spoken *-lah* after verbs and particles for giving in or settling a matter (recognised; reviewer A12). KBBI labels re-read today [V, 9 Dec 2026]: *dong* *cak*, *sih* *cak*, *deh* *Jk* (Melayu Jakarta).
- **Use:** almost every spoken turn.
- **Pitfalls:** Register slips: spoken and chat only; never in formal writing. *deh* is Jakarta-labelled, so it is recognised everywhere and produced only in casual tasks.
- **Teach and prove:** clip-based "what does the particle add" items; mastery = attitude identified for 7 of 10.
- **Sources:** map row: KBBI dong *cak*, sih *cak*, deh Jk (Melayu Jakarta) [V 9 Dec 2026]; CJI [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `spoken-fillers`
- **Form:** *apa namanya*, *gitu*, *kayak*, *eh*, *anu*.
- **Use:** buying time in speech.
- **Pitfalls:** Register slips: spoken only.
- **Teach and prove:** speaking tasks scored on fluency, not filler count. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.
- **Sources:** map row: CEFR; usage [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `idioms`
- **Form:** idioms by citation form only on cards; body-part idioms (*besar kepala*, *panjang tangan*) are a large family [I].
- **Use:** everyday fixed expressions.
- **Pitfalls:** Register slips: each idiom badged.
- **Teach and prove:** meaning-choice from clips. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `sequencing-a-story`
- **Form:** time clauses, *pertama*, *terus*, *akhirnya*.
- **Use:** telling a story or film plot.
- **Pitfalls:** Register slips: spoken and written variants.
- **Teach and prove:** picture-sequence retell. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `expressing-opinion`
- **Form:** *menurut saya*, *rasanya*, *kayaknya*, *setuju*.
- **Use:** giving and asking for opinions.
- **Pitfalls:** Register slips: *menurut saya* neutral; *kayaknya* casual.
- **Teach and prove:** opinion with one reason. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `cause-and-consequence`
- **Form:** *karena*, *soalnya*, *jadi*, *makanya*, *akibatnya*.
- **Use:** explaining reasons and results.
- **Pitfalls:** Register slips: *soalnya*, *makanya* spoken.
- **Teach and prove:** reason-result chains. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `complaints-and-problems`
- **Form:** *maaf*; *ada* + the problem noun; *ter-* for what happened (prerequisite since the resolver pass, reviewer B9), with the accidental *ke-* accepted; *tolong*.
- **Use:** shops, offices, a *kos*, online stores.
- **Pitfalls:** Register slips: indirectness; open anger loses face [I].
- **Teach and prove:** complaint role play; mastery = problem, cause and requested fix all stated, with an address term and no bare imperative, in 4 of 5 role plays.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `hopes-plans-ambitions`
- **Form:** *semoga*, *mudah-mudahan*, *berharap*, *pengin*, *rencana*.
- **Use:** plans and wishes.
- **Pitfalls:** Register slips: *pengin* spoken (AI-reviewer and corpus check, map §6 item 11).
- **Teach and prove:** short plan description. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `online-comments-and-replies`
- **Form:** *setuju*, *maksudnya*, *kak* as online address.
- **Use:** comments and replies.
- **Pitfalls:** Register slips: *kak* is the default polite online address [I].
- **Teach and prove:** reply to a comment thread. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `summarising-a-short-text`
- **Form:** *intinya*, *jadi*, *katanya*.
- **Use:** passing on a clear, short text.
- **Pitfalls:** Register slips: neutral.
- **Teach and prove:** summary scored on key facts. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `checking-understanding`
- **Form:** *maksudnya*, *jadi*, *ya*, *gimana*, *sekali lagi*.
- **Use:** confirming details.
- **Pitfalls:** Register slips: neutral.
- **Teach and prove:** repeat-back tasks. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `informal-go-between`
- **Form:** *katanya*; *bilang* after a third-person subject; address terms for both sides (labels replace the clause-like frame, reviewer A13).
- **Use:** relaying between two people.
- **Pitfalls:** Register slips: keeps each side's address term.
- **Teach and prove:** three-party simulation; mastery = the main point relayed with each side's address term kept, in 4 of 5 simulations.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `formal-register`
- **Form:** *Bapak*/*Ibu*/*Anda*, standard forms only, letter layout, *dengan hormat*.
- **Use:** formal emails and letters.
- **Pitfalls:** Register slips: no colloquial forms or particles.
- **Teach and prove:** write a formal email; graded for register. Mastery: the right register choice in 8 of 10 scene items.
- **Sources:** map row: CEFR; TBBBI [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `code-switching-with-english`
- **Form:** recognising English insertions, their frequency and social meaning.
- **Use:** urban youth, work, social media.
- **Pitfalls:** Register slips: never required of the learner; mixed clips tagged.
- **Teach and prove:** listening; no production target. Mastery: the right register choice in 8 of 10 scene items.
- **Sources:** map row: Usage [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `titles-and-acronyms-in-the-news`
- **Form:** *Presiden*, *Menteri*, *Gubernur*, *Bapak*/*Ibu* before names, institution acronyms (EYD [V-doc: map]).
- **Use:** news reports.
- **Pitfalls:** Register slips: recognition.
- **Teach and prove:** headline reading. Mastery: 7 of 10 comprehension items correct (recognition only; no productive item). Recognition only (`productive = false` in the app; list in the header of this file). Feed: a clip-triggered comprehension check counts as evidence; no Say-it task.
- **Sources:** map row: Usage [I]; EYD acronyms [V]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `aspect-telah-sempat-baru`
- **Form:** *telah*, *sempat*, *baru*, *terlanjur*, spoken *keburu*; KBBI marks *telanjur* as non-standard (*bentuk tidak baku*) and refers to *terlanjur* [V KBBI VI Daring, kbbi.kemendikdasmen.go.id/entri/telanjur, read 2026-12-09]; added today.
- **Use:** written perfect, "managed to / had the chance", "just / only then", "already past undoing", "before one could".
- **Pitfalls:** using *telah* in casual speech; missing *sempat*'s opportunity sense.
- **Teach and prove:** recognition in news (*telah*) and vlogs (*sempat*, *keburu*). Spelling checked: *terlanjur* is the standard form, *telanjur* the non-standard one [V KBBI VI Daring, kbbi.kemendikdasmen.go.id/entri/telanjur, read 2026-12-09] (corrected from the earlier 'often spelt'). Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.
- **Sources:** map row: TBBBI [I]; CJI [I]; added 9 Dec 2026 (G8); notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `si-and-sang`
- **Form:** *si*, *sang*, *kaum*; added today.
- **Use:** *si* before a name or adjective in familiar speech, nicknames and stories; *sang* for honour, irony or literary weight.
- **Pitfalls:** using *si* for elders (disrespectful [I]); reading *sang* as neutral.
- **Teach and prove:** recognition in folk tales and news; register items. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.
- **Sources:** map row: TBBBI [I]; added 9 Dec 2026 (G2); notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `relatives-whose-and-where`
- **Form:** *yang* + noun + *-nya* (whose); *tempat*; headless *yang*; *di mana*/*yang mana* as relatives; added today.
- **Use:** the *di mana* relative is common in news speech and translation but discouraged by style guides [I]; understood, not modelled.
- **Pitfalls:** en, es, fr learners calque "where/which" relatives.
- **Teach and prove:** combining items; editing items that replace the calque. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.
- **Sources:** map row: TBBBI [I]; usage [I]; added 9 Dec 2026 (G19); notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `embedded-questions`
- **Form:** *apakah* / spoken *apa* (whether); question words in place after *tahu*, *tanya*, *lupa*; added today.
- **Use:** indirect questions without word-order change.
- **Pitfalls:** en learners invert or add *bahwa*.
- **Teach and prove:** report a question; mastery = 8 of 10.
- **Sources:** map row: TBBBI [I]; added 9 Dec 2026 (G20); notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `yang-clefts-and-fronting`
- **Form:** noun + *yang* cleft; fronted predicate; *-lah* on the fronted part (written); added today.
- **Use:** "it is X who", contrastive focus, headline style.
- **Pitfalls:** missing the focus reading; zh learners transfer their own cleft (close).
- **Teach and prove:** answer "who did it" items; recognition of fronted predicates in clips. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.
- **Sources:** map row: TBBBI [I]; SAD [I]; added 9 Dec 2026 (G25); notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `eyd-spelling-and-capitals`
- **Form:** capitals for titles and address *Bapak*/*Ibu*; hyphens in doubles and before figures and capitals; loanword spelling; italics for foreign words; dot and comma in numbers; added today.
- **Use:** the S1 orthography concept for writing tasks. Hyphen and number rules are [V-doc: map, EYD V read 8 Dec]; capitals and italics are [I].
- **Pitfalls:** English capitalisation habits; missing hyphens in doubles.
- **Teach and prove:** proofreading items; graded as spelling notes. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.
- **Sources:** map row: EYD hyphen and numbers [V-doc: map header]; capitals and italics [I]; added 9 Dec 2026 (S1); notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `adverbs-dengan-secara-and-se-nya`
- **Form:** *dengan* + adjective and *secara* + adjective for manner; circumfix *se-...-nya* (*secepatnya*, *sebaiknya*, *sebenarnya*, *setidaknya*, *sebisanya*); *ber-* + doubled time word (*berjam-jam*, *bertahun-tahun*). Added by the resolver, 9 Dec 2026 (reviewer A4; G26).
- **Use:** *dengan* is the everyday manner link; *secara* is very frequent in news and formal speech [I]; *se-...-nya* gives "as X as possible" and sentence adverbs; *ber-* + double gives "for hours/years on end".
- **Pitfalls:** en learners put a bare adjective where writing wants *dengan* or *secara*; *se-...-nya* read as "one"; *secara* over-used in speech.
- **Teach and prove:** sort by meaning (manner, as X as possible, sentence adverb, duration); register-choice items for *dengan* vs *secara*. Mastery: 8 of 10 sorted and *secara* kept out of casual tasks.
- **Sources:** map row: TBBBI [I]; added by the resolver, 9 Dec 2026 (reviewer A4, G26); notes text by the AI author from the reference grammars as recalled, not re-read [I].

## B2

### `stacked-affixes`
- **Form:** combinations such as *ke-...-an* with a prefixed base, *di-per-...-kan*, negated abstract nouns.
- **Use:** dense written vocabulary; reading back to the root.
- **Pitfalls:** stripping in the wrong order.
- **Teach and prove:** stepwise root-recovery items. Mastery: 8 of 10.
- **Sources:** map row: TBBBI [I]; MAL [V, secondary]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `formal-copulas`
- **Form:** *adalah*, *ialah*, *merupakan*, *yaitu*/*yakni*.
- **Use:** definitions, formal writing and broadcast; *ialah* mainly before definitions [I].
- **Pitfalls:** using them in speech; *adalah* before adjectives.
- **Teach and prove:** formal-writing tasks; error spotting in spoken-style text. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.
- **Sources:** map row: TBBBI [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `nominal-style`
- **Form:** *peN-an*, *per-an*, *ke-an* nominalisations with *melakukan*, *mengadakan*.
- **Use:** reports and news.
- **Pitfalls:** over-nominalising in speech; unpacking failures in reading.
- **Teach and prove:** rewrite between verbal and nominal style. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.
- **Sources:** map row: TBBBI [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `formal-clause-linking`
- **Form:** *sedangkan*, *sementara*, *sekalipun*, *seolah-olah*, *seakan-akan*, *agar*, *supaya*, *padahal*; result *sehingga*, *oleh karena itu* (now in the map row, reviewer B7).
- **Use:** written cohesion and argument.
- **Pitfalls:** *sehingga* used for purpose rather than result.
- **Teach and prove:** connector choice in formal paragraphs. Mastery: 8 of 10 connectors right, with no purpose *sehingga*.
- **Sources:** map row: TBBBI [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `written-focus-particles`
- **Form:** *-lah*, *-kah*, *-tah* joined; *pun* apart except in EYD V's list of fourteen joined conjunctions [V, read 9 Dec 2026; list under `juga-and-pun`].
- **Use:** emphasis and question focus in writing; *-lah* softens imperatives. Spoken *-lah* is in `discourse-particles`.
- **Pitfalls:** spacing; over-use of *-lah*.
- **Teach and prove:** proofreading and recognition. Mastery: 8 of 10 spacing decisions right in a proofreading task.
- **Sources:** map row: EYD partikel [V]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `choosing-the-voice`
- **Form:** active, *di-*, object focus, *ter-*, spoken *ke-*.
- **Use:** keeping the topic first across sentences.
- **Pitfalls:** en learners default to active and break topic continuity.
- **Teach and prove:** paragraph rewriting for topic continuity. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.
- **Sources:** map row: TBBBI [I]; SAD [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `large-numbers-and-figures`
- **Form:** *ribu*, *juta*, *miliar*, *triliun*, *persen*; dot for thousands, comma for decimals (EYD [V-doc: map]).
- **Use:** news figures read aloud.
- **Pitfalls:** reading *5,5* as five thousand five hundred; English *billion* vs *miliar*.
- **Teach and prove:** dictation of news figures. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.
- **Sources:** map row: EYD tanda titik, tanda koma [V]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `hedging-adverbs`
- **Form:** *barangkali*, *kemungkinan besar*, *rupanya*, *tampaknya*, *agaknya*, *konon* (*seakan-akan* moved to `formal-clause-linking`, reviewer A11).
- **Use:** hedges and hearsay in writing.
- **Pitfalls:** register mismatch.
- **Teach and prove:** certainty scale with formal items. Mastery: 8 of 10 placed on the scale.
- **Sources:** map row: TBBBI [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `news-and-media-vocab`
- **Form:** broadcast and press vocabulary, reporting verbs. Size and band: ~150 lemmas; band 3,000–6,000 (written sources weigh more here, `frequency/id.md`).
- **Use:** Following broadcast and press news.
- **Pitfalls:** Taking written news words into casual speech; missing reporting verbs that carry stance.
- **Teach and prove:** news clip comprehension. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps. Each word card carries: formal register badge.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `society-politics-vocab`
- **Form:** institutions, *DPR*, *MPR*, parties, elections, regional autonomy. Size and band: ~150 lemmas.
- **Use:** Headlines and articles on institutions and elections.
- **Pitfalls:** Reading political acronyms letter by letter; mixing Malaysian institution names.
- **Teach and prove:** headline and article reading. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps. Each word card carries: acronym expansion; SARA flag where relevant.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `business-and-economy-vocab`
- **Form:** companies, jobs market, prices, finance, trade, *UMKM*. Size and band: ~120 lemmas.
- **Use:** Business news, workplace talk, small business (*UMKM*).
- **Pitfalls:** Using English business words where an Indonesian term is standard in writing.
- **Teach and prove:** business news. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps. Each word card carries: loan vs native coinage.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `science-environment-vocab`
- **Form:** climate, floods, earthquakes, volcanoes, energy, health research. Size and band: ~120 lemmas.
- **Use:** Explainers and news on floods, earthquakes, climate.
- **Pitfalls:** Calquing English technical terms; not recognising the Indonesian loan spelling.
- **Teach and prove:** explainer clips (Kok Bisa? type). Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps. Each word card carries: domain tag.
- **Sources:** map row: CEFR; setting [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `arts-culture-vocab`
- **Form:** film, *sinetron*, music, literature, reviews, *wayang*, *gamelan*. Size and band: ~100 lemmas.
- **Use:** Reviews, film, music, *wayang* and *gamelan*.
- **Pitfalls:** Translating culture terms that are used as names.
- **Teach and prove:** review reading. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps. Each word card carries: culture note.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `word-building`
- **Form:** forming and understanding unseen words from affixes. Size and band: productive affix-root combinations, not a list.
- **Use:** Understanding unseen derived words in reading.
- **Pitfalls:** Applying an affix where Indonesian uses a separate word; reading a lexicalised derivative literally.
- **Teach and prove:** coinage interpretation; mastery = 7 of 10 unseen forms. Each word card carries: n/a (skill concept).
- **Sources:** map row: TBBBI [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `acronyms-and-blends`
- **Form:** syllable blends and acronyms read as words (EYD *singkatan dan akronim* [V-doc: map]). Size and band: ~150 high-frequency items, counted as lemmas from B2.
- **Use:** News, administration, signs and daily speech.
- **Pitfalls:** Reading a blend letter by letter or the reverse; guessing the expansion wrongly from English.
- **Teach and prove:** expand-the-acronym items. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps. Each word card carries: expansion, spoken form, domain.
- **Sources:** map row: EYD singkatan dan akronim [V]; usage [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `contrastive-emphasis`
- **Form:** moving prominence; particles and *pun* for contrast or correction.
- **Use:** Correcting and contrasting in speech.
- **Pitfalls:** en learners stress a word heavily instead of using a particle or *pun* [I].
- **Teach and prove:** Card shows: prominence marking. Minimal-pair family: same words, different focus (described). Scoring: not scored; feedback only. Full entry: `docs/curriculum/phonology/id.md`.
- **Sources:** map row: SAD [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `broadcast-pronunciation`
- **Form:** careful news-reader speech: full diphthongs, clear finals, few reductions.
- **Use:** News readers and formal speeches; optional model for formal speaking.
- **Pitfalls:** Using broadcast forms in casual chat, which sounds stiff [I].
- **Teach and prove:** Card shows: both forms. Minimal-pair family: casual vs broadcast forms. Scoring: optional; never required. Full entry: `docs/curriculum/phonology/id.md`.
- **Sources:** map row: Usage [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `argument-connectors`
- **Form:** *selain itu*, *namun*, *meskipun demikian*, *oleh karena itu*, *kesimpulannya*.
- **Use:** argumentative speech and writing.
- **Pitfalls:** Register slips: written-formal.
- **Teach and prove:** structured paragraph. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `concession-and-opposition`
- **Form:** *memang ... tetapi*, *di sisi lain*, *sebaliknya*.
- **Use:** conceding and countering.
- **Pitfalls:** Register slips: neutral-formal.
- **Teach and prove:** for-and-against writing. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `facilitating-a-discussion`
- **Form:** *silakan*, *bagaimana menurut*, *ada tambahan*.
- **Use:** group discussion.
- **Pitfalls:** Register slips: titles for elders even in discussion.
- **Teach and prove:** moderated AI-group simulation. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `hedging-and-nuance`
- **Form:** modal words, *agak*, *cenderung*, particles.
- **Use:** softening claims.
- **Pitfalls:** Register slips: spoken and written variants.
- **Teach and prove:** rewrite a blunt claim. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `online-collaboration`
- **Form:** *setuju dengan*, *menambahkan*, *maksud saya*.
- **Use:** online group work.
- **Pitfalls:** Register slips: neutral; *kak* address.
- **Teach and prove:** collaborative thread task. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `polite-disagreement`
- **Form:** *mungkin*, *tapi*, *kalau menurut saya*, *maaf*.
- **Use:** disagreeing without loss of face.
- **Pitfalls:** Register slips: direct refusal avoided [I].
- **Teach and prove:** disagreement role play scored on politeness. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.
- **Sources:** map row: CEFR; usage [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `reformulating`
- **Form:** *maksudnya*, *dengan kata lain*, *eh*, *maksud saya*.
- **Use:** clarifying and self-correction.
- **Pitfalls:** Register slips: neutral.
- **Teach and prove:** paraphrase tasks. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `relaying-detailed-arguments`
- **Form:** *menurut*, *bahwa*, *disebutkan*.
- **Use:** passing on complex arguments.
- **Pitfalls:** Register slips: formal.
- **Teach and prove:** article summary scored on arguments. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `structuring-an-argument`
- **Form:** *pertama*, *kedua*, *akhirnya*, *jadi*.
- **Use:** essays and talks.
- **Pitfalls:** Register slips: formal.
- **Teach and prove:** outline and essay. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `verb-noun-collocations`
- **Form:** *mengambil keputusan*, *melakukan*, *mengadakan*, *memberikan*.
- **Use:** formal writing.
- **Pitfalls:** Register slips: formal.
- **Teach and prove:** collocation cloze. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `professional-writing-register`
- **Form:** standard forms, formal copulas, nominal style.
- **Use:** reports, minutes, work email.
- **Pitfalls:** Register slips: no particles or colloquial forms.
- **Teach and prove:** write minutes; graded for register. Mastery: the right register choice in 8 of 10 scene items.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `jakarta-slang-and-prokem`
- **Form:** prokem and youth words (KBBI *cak* entries [V-doc: map]); Hokkien-origin number slang [I].
- **Use:** films, TV, youth media.
- **Pitfalls:** Register slips: dates fast; list refreshed every six months.
- **Teach and prove:** recognition from clips; optional production in peer scenes. Mastery: the right register choice in 8 of 10 scene items. Feed: tap-card look-ups plus an in-clip check that the standard form is recovered; production only in casual Say-it tasks.
- **Sources:** map row: KBBI bokap, cewek, kepo, mager, baper, gabut, santuy (cak) [V]; CJI [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `counterfactual-conditionals`
- **Form:** *seandainya*, *andaikan*, *kalau saja* + *sudah*/*tadi*; *pasti*, *tentu*, *mungkin* in the result; added today.
- **Use:** unreal and past-unreal conditions without verb change.
- **Pitfalls:** es, pt, fr learners look for a mood; en learners miss that context and *sudah* carry the meaning.
- **Teach and prove:** interpret real vs unreal readings from context; produce with the markers. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.
- **Sources:** map row: TBBBI [I]; SAD [I]; added 9 Dec 2026 (G21); notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `tersebut-and-written-reference`
- **Form:** *tersebut*, *hal ini*, *hal itu*, *berikut*, anaphoric *-nya*; added today.
- **Use:** written reference chains in news and reports.
- **Pitfalls:** using *tersebut* in speech; missing the antecedent in reading.
- **Teach and prove:** resolve-the-reference items on news text. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.
- **Sources:** map row: TBBBI [I]; added 9 Dec 2026 (G28); notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `compounds-and-their-spelling`
- **Form:** compounds written apart; the fixed joined list; compounds joined when circumfixed; added today.
- **Use:** spelling and word formation in writing (EYD *gabungan kata* rules [I], to verify).
- **Pitfalls:** joining open compounds; splitting circumfixed ones.
- **Teach and prove:** proofreading items. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.
- **Sources:** map row: EYD gabungan kata [I]; added 9 Dec 2026 (G26); notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `borrowed-affixes`
- **Form:** Sanskrit *-wan*/*-wati*, *-man*, *pra-*, *pasca-*; Arabic *-i*/*-iah*; Dutch or English *-isme*, *-isasi*, *-is*, *non-*; and *antar-*, a native bound form from *antara*, taught beside them, not as a loan (reviewer A6) [I, all origins]. Size and band: ~15 affixes with ~5 high-frequency words each.
- **Use:** Formal, academic and news vocabulary.
- **Pitfalls:** Treating *antar-* as a loan; over-producing *-isasi* and *-isme* coinages.
- **Teach and prove:** meaning-from-affix items on unseen words. Mastery: meaning chosen for 7 of 10 unseen words. Each word card carries: origin layer and register.
- **Sources:** map row: TBBBI [I]; added 9 Dec 2026 (G26, V3); notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `taboo-topics-and-sara`
- **Form:** SARA (ethnicity, religion, race, inter-group relations), euphemisms, avoidance strategies.
- **Use:** conversation and online; added today.
- **Pitfalls:** Register slips: recognition and awareness only; content on these topics is on the never-auto list (brief §0 [V-doc]).
- **Teach and prove:** scenario judgement items; reviewed by both AI reviewers. Mastery: 7 of 10 comprehension items correct (recognition only; no productive item). Recognition only (`productive = false` in the app; list in the header of this file). Feed: a clip-triggered comprehension check counts as evidence; no Say-it task.
- **Sources:** map row: Usage [I]; brief §0 [V-doc]; added 9 Dec 2026 (R4); notes text by the AI author from the reference grammars as recalled, not re-read [I].

## C1

### `legal-and-official-formulas`
- **Form:** formulas of notices, contracts, regulations, court reports (*menimbang*, *mengingat*, *memutuskan* as section labels [I]).
- **Use:** reading official documents.
- **Pitfalls:** reading formulaic markers as content.
- **Teach and prove:** structure-mapping on a regulation excerpt (recognition). Mastery: 7 of 10 comprehension items correct (recognition only; no productive item). Recognition only (`productive = false` in the app; list in the header of this file). Feed: a clip-triggered comprehension check counts as evidence; no Say-it task.
- **Sources:** map row: TBBBI [I]; EYD numbers in laws [V]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `ellipsis-in-speech`
- **Form:** dropped subjects, objects and affixes.
- **Use:** fast conversation; context fills the gaps.
- **Pitfalls:** losing track of reference.
- **Teach and prove:** who-did-what items on fast clips. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.
- **Sources:** map row: CJI [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `literary-forms-recognition`
- **Form:** *maka*, *adapun*, *hatta*; literary pronoun forms (*dikau*, *engkau* in verse). The everyday *ku-*/*kau-* verb forms moved to B1 (`pronoun-clitics-ku-mu`).
- **Use:** old and ceremonial texts, literature. **Recognition only.**.
- **Pitfalls:** reading *maka* as "so" in every case.
- **Teach and prove:** comprehension items on literary excerpts. Mastery: the function of the marker identified in 7 of 10 excerpts. Feed: a clip-triggered comprehension check counts as evidence; no Say-it task.
- **Sources:** map row: EYD kata ganti [V]; TBBBI [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `academic-lexicon`
- **Form:** university and specialist vocabulary. Size and band: ~500 lemmas; band 5,000–8,000.
- **Use:** University reading and writing, specialist texts.
- **Pitfalls:** English calques where an established Indonesian term exists; register too casual.
- **Teach and prove:** academic text reading. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps. Each word card carries: domain tag; loan layer.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `proverbs-and-references`
- **Form:** *peribahasa*, *pantun*. Size and band: ~100 proverbs by citation; pantun as form.
- **Use:** Speeches, essays, *pantun* in ceremonies and media.
- **Pitfalls:** Translating a proverb literally; producing a proverb in the wrong setting.
- **Teach and prove:** meaning and context matching. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps. Each word card carries: meaning, usage context.
- **Sources:** map row: TBBBI [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `synonym-precision`
- **Form:** near-synonyms of different origin and register. Size and band: ~100 sets.
- **Use:** Choosing the right near-synonym in writing and formal speech.
- **Pitfalls:** Choosing by the English gloss instead of register and origin.
- **Teach and prove:** best-fit choice. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps. Each word card carries: register and connotation.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `loanword-layers`
- **Form:** Sanskrit, Tamil, Arabic, Persian, Portuguese, Dutch, Chinese, Javanese, English layers (Tamil and Persian added, reviewer A11). Size and band: illustrative sets per layer.
- **Use:** Reading for register: which layer a word comes from and what it signals.
- **Pitfalls:** Assuming all Arabic or Sanskrit loans are formal; origin claims are [I].
- **Teach and prove:** origin and register sorting; hi and pt learners benefit (map §5). Mastery: layer chosen for 7 of 10 words. Each word card carries: origin tag (verify each etymology [I]).
- **Sources:** map row: SAD [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `expressive-intonation`
- **Form:** surprise, irony, impatience, warmth.
- **Use:** Surprise, irony, impatience and warmth in speech.
- **Pitfalls:** Transferring native-language irony contours that read differently [I].
- **Teach and prove:** Card shows: contour examples by label. Minimal-pair family: none. Scoring: not scored. Full entry: `docs/curriculum/phonology/id.md`.
- **Sources:** map row: SAD [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `regional-accent-recognition`
- **Form:** Javanese-influenced (*medok*), Sundanese, Batak/Medan, Makassar, Balinese, Ambonese, Papuan accents.
- **Use:** Clips from regions outside Jakarta.
- **Pitfalls:** Treating a regional accent as wrong or comic; misreading *medok* vowels [I].
- **Teach and prove:** Card shows: accent tag on clips. Minimal-pair family: n/a. Scoring: recognition only; accents never marked wrong. Full entry: `docs/curriculum/phonology/id.md`. Recognition only (`productive = false` in the app; list in the header of this file). Feed: a clip-triggered comprehension check counts as evidence; no Say-it task.
- **Sources:** map row: Usage [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `debate-and-persuasion`
- **Form:** formal connectors, rhetorical questions.
- **Use:** debate, persuasion, holding the floor.
- **Pitfalls:** Register slips: formal-neutral.
- **Teach and prove:** debate simulation. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `explaining-cultural-references`
- **Form:** *gotong royong*, *mudik*, *musyawarah* as citation forms.
- **Use:** explaining customs to outsiders.
- **Pitfalls:** Register slips: neutral.
- **Teach and prove:** explain-to-a-visitor task. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `idiomatic-fluency`
- **Form:** idioms, slang.
- **Use:** natural colloquial use.
- **Pitfalls:** Register slips: register badges.
- **Teach and prove:** natural-use judgement. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `irony-and-understatement`
- **Form:** particles, intonation.
- **Use:** comedy, social media.
- **Pitfalls:** Register slips: spoken and online.
- **Teach and prove:** literal vs ironic reading. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `steering-a-discussion`
- **Form:** open questions, summaries.
- **Use:** guiding a group.
- **Pitfalls:** Register slips: titles for seniors.
- **Teach and prove:** moderated simulation. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `storytelling-and-anecdote`
- **Form:** sequence words, *ceritanya*.
- **Use:** stories with timing.
- **Pitfalls:** Register slips: spoken.
- **Teach and prove:** told story scored on structure. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `synthesis-of-sources`
- **Form:** reporting verbs, *menurut*.
- **Use:** combining several sources.
- **Pitfalls:** Register slips: formal.
- **Teach and prove:** multi-source summary. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `wordplay-and-humour`
- **Form:** *plesetan*, puns.
- **Use:** stand-up, sketches, memes.
- **Pitfalls:** Register slips: satire can be political; tag.
- **Teach and prove:** explain-the-joke items. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.
- **Sources:** map row: CEFR; usage [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `written-cohesion`
- **Form:** connectors, reference words (`tersebut-and-written-reference`).
- **Use:** long texts.
- **Pitfalls:** Register slips: formal.
- **Teach and prove:** cohesion rating. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `register-switching`
- **Form:** pair table, address terms, particles.
- **Use:** moving between formal, neutral and colloquial in one exchange.
- **Pitfalls:** Register slips: the full range.
- **Teach and prove:** multi-party scene. Mastery: the right register choice in 8 of 10 scene items.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `online-tone-and-register`
- **Form:** tone markers, chat spelling, emoji.
- **Use:** online writing.
- **Pitfalls:** Register slips: platform-dependent.
- **Teach and prove:** adapt one message to three platforms. Mastery: the right register choice in 8 of 10 scene items.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `strong-language-awareness`
- **Form:** rude words and softened forms by citation, strength scale.
- **Use:** films, comments.
- **Pitfalls:** Register slips: never taught for use.
- **Teach and prove:** strength-ranking recognition only. Mastery: 7 of 10 comprehension items correct (recognition only; no productive item). Feed: a clip-triggered comprehension check counts as evidence; no Say-it task.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `literary-and-journalistic-register`
- **Form:** style markers.
- **Use:** literature and journalism.
- **Pitfalls:** Register slips: written.
- **Teach and prove:** register identification. Mastery: the right register choice in 8 of 10 scene items.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `regional-languages-in-indonesian`
- **Form:** recognised and placed by region. **Recognition only.**.
- **Use:** Javanese, Sundanese, Betawi words in everyday Indonesian.
- **Pitfalls:** Register slips: respectful; these are languages in their own right.
- **Teach and prove:** region tagging of words in clips. Mastery: region tagged for 7 of 10 words. Feed: a clip-triggered comprehension check counts as evidence; no Say-it task.
- **Sources:** map row: Usage [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `malaysian-malay-recognition`
- **Form:** differing words, pronouns, final *a*.
- **Use:** Malaysian and Singapore clips.
- **Pitfalls:** Register slips: recognition only.
- **Teach and prove:** comprehension of tagged `ms` clips. Mastery: 7 of 10 comprehension items correct (recognition only; no productive item). Feed: a clip-triggered comprehension check counts as evidence; no Say-it task.
- **Sources:** map row: ms map [V-doc]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

## C2

### `old-spellings-and-classical-texts`
- **Form:** pre-1972 spellings: *oe* = *u*, *dj* = *j*, *tj* = *c*, *j* = *y*, *nj* = *ny*, *sj* = *sy*, *ch* = *kh*; classical Malay excerpts.
- **Use:** names, older print, history. **Recognition only.**.
- **Pitfalls:** "correcting" names.
- **Teach and prove:** match an old-spelling name or word to its modern spelling (multiple choice; no free transliteration). Mastery: 8 of 10 matched. Feed: a clip-triggered comprehension check counts as evidence; no Say-it task.
- **Sources:** map row: Usage [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `stylistic-choice`
- **Form:** voice, affix and order choices.
- **Use:** style and emphasis.
- **Pitfalls:** monotone style.
- **Teach and prove:** rewrite for effect. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.
- **Sources:** map row: TBBBI [I]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `connotation-and-nuance`
- **Form:** connotation across near-synonyms and loan layers. Size and band: sets, not counts.
- **Use:** Fine choices in writing and persuasion.
- **Pitfalls:** Missing the connotation that one loan layer carries over another.
- **Teach and prove:** nuance judgement. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps. Each word card carries: connotation tag.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `rare-and-literary-lexicon`
- **Form:** literary, archaic, specialist words. Size and band: band 8,000–12,000+.
- **Use:** Literary reading, classical texts, specialist prose.
- **Pitfalls:** Producing archaic words in everyday speech.
- **Teach and prove:** literary reading. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps. Each word card carries: domain, register.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `prosody-for-precision`
- **Form:** fine prosodic meaning.
- **Use:** Fine prosodic meaning at C2.
- **Pitfalls:** Over-marking emphasis [I].
- **Teach and prove:** Card shows: contour notes. Minimal-pair family: n/a. Scoring: not scored. Full entry: `docs/curriculum/phonology/id.md`.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `regional-accents`
- **Form:** regional Indonesian at natural speed, including eastern varieties of Malay.
- **Use:** Regional Indonesian at natural speed, including eastern varieties of Malay.
- **Pitfalls:** Mistaking an eastern Malay variety for wrong Indonesian [I].
- **Teach and prove:** Card shows: region tags. Minimal-pair family: n/a. Scoring: recognition only. Full entry: `docs/curriculum/phonology/id.md`. Feed: a clip-triggered comprehension check counts as evidence; no Say-it task.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `allusion-and-wordplay`
- **Form:** allusion by citation.
- **Use:** allusions to pantun, films, songs, memes.
- **Pitfalls:** Register slips: varies.
- **Teach and prove:** explain the allusion. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `building-consensus`
- **Form:** *musyawarah*, *mufakat*.
- **Use:** guiding towards agreement.
- **Pitfalls:** Register slips: formal.
- **Teach and prove:** consensus simulation. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `explaining-how-a-text-works`
- **Form:** analysis vocabulary.
- **Use:** analysing slant, register, irony.
- **Pitfalls:** Register slips: formal.
- **Teach and prove:** text analysis. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `fine-modification`
- **Form:** hedges, intensifiers.
- **Use:** precise qualification.
- **Pitfalls:** Register slips: all.
- **Teach and prove:** precision rewrite. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `genre-conventions`
- **Form:** genre openings and closings, including the formal address formulas of speeches (recognised).
- **Use:** speeches to reviews.
- **Pitfalls:** Register slips: genre-specific.
- **Teach and prove:** genre conversion. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `managing-online-friction`
- **Form:** de-escalation moves.
- **Use:** heated threads.
- **Pitfalls:** Register slips: online.
- **Teach and prove:** reply to a hostile comment. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `self-repair-and-restructuring`
- **Form:** repair markers.
- **Use:** smooth restructuring.
- **Pitfalls:** Register slips: spoken.
- **Teach and prove:** fluency under constraint. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `social-meaning-of-variation`
- **Form:** sociolinguistic awareness.
- **Use:** what accents, Jakarta speech, English mixing signal.
- **Pitfalls:** Register slips: analysis, not production.
- **Teach and prove:** discuss variation in clips. Mastery: the right register choice in 8 of 10 scene items.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `institutional-and-diplomatic-register`
- **Form:** formulas and protocol of address.
- **Use:** institutions, ceremonies, diplomacy.
- **Pitfalls:** Register slips: formal.
- **Teach and prove:** ceremonial speech analysis. Mastery: the right register choice in 8 of 10 scene items.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].

### `cross-cultural-mediation`
- **Form:** explaining norms, avoiding SARA pitfalls.
- **Use:** mediating between Indonesian communities and with Malaysia.
- **Pitfalls:** Register slips: sensitive; reviewed.
- **Teach and prove:** mediation scenarios. Mastery: the right register choice in 8 of 10 scene items. ---.
- **Sources:** map row: CEFR [V-doc: CEFR can-do layer, `can-do.md` §1–§2]; notes text by the AI author from the reference grammars as recalled, not re-read [I].
