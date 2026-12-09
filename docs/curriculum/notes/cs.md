```gate
language: cs
concepts: 225
written_by: session 8 author agent (languages B) 2026-12-09; resolver 2026-12-09; migrated to STANDARD.md §2.2 by the session 8 migration agent 2026-12-09
```

# Czech (cs): grammar and usage notes

**Status:** author draft, session 8 (languages B), 9 December 2026, revised by the resolver the
same day after two independent AI reviews (`docs/curriculum/reviews/cs.md`), and **migrated the
same day to the shared standard** (`docs/languages/STANDARD.md` §2.2). AI-drafted only: no native
speaker or Czech linguist has reviewed it, and none is assumed or promised.

**What the migration changed.** The interim blocks (`notes/README.md`) are now one entry per
concept with the five standard fields, in map order under `## A1` … `## C2`. Grammar fields map
one to one (Form; Meaning and use → Use; Typical errors → Pitfalls; Teach and test → Teach and
prove). Vocabulary: Scope, Band and Entry data → Form. Pronunciation: Contrast and Minimal-pair
families → Form, Scoring → Teach and prove. Phrasing and register: Frame by label → Form,
Situation and Register boundary → Use, Mastery → Teach and prove. **Added at the migration, not
seen by the reviewers** (logged in `reviews/cs.md`, "Post-review changes (migration)"): the Use
line of every vocabulary and pronunciation entry, the Pitfalls line of every vocabulary,
pronunciation, phrasing and register entry that had none, every Sources line (built from the
map's Source column, with tags), and the entry for the new concept `vedet-znat-umet`. Existing
lines were moved, not rewritten. The completeness table moved into the map (`## Completeness
checklist`), the pronunciation section to `docs/curriculum/phonology/cs.md`, the frequency plan
to `docs/curriculum/frequency/cs.md`; the open questions of the old §5 are the map's judgement
calls and the owner rows of the review log.

**Variety taught:** Standard Czech in its real spoken use: the written standard (*spisovná
čeština*) for writing and formal tasks, with Common Czech (*obecná čeština*) recognised from A1
and its endings produced in casual speech and chat from A2; Moravian and Silesian speech heard
without penalty from B2 [V-doc: `docs/curriculum/cs.md`, "Variety, orthography and the Common
Czech decision"].

**Evidence tags.** [V] opened today at a URL named in the file that cites it; [V computed]
computed today from a named file; [V-doc] from another Okiri document (named); [I] my own
knowledge, unchecked; *(judgement)* a placement or policy choice. **Every Czech form in this
file is a label** (morpheme, ending, particle, function word or single citation form) and is [I]
unless tagged: there are no example sentences (`can-do.md` §3). Two- or three-word frames (a verb
with its particle, preposition or clitic) are named as labels, as the map does; longer frames are
described in English (review B11). Every entry's Sources line repeats the [I] status of its
forms.

**Reference descriptions** (map, "Reference descriptions used"): PMČ (Karlík, Nekula, Rusínová,
*Příruční mluvnice češtiny*), NA (Naughton, *Czech: An Essential Grammar*), RP (the MŠMT reference
level descriptions A1–B2 and RP-TP), SH (Sgall, Hronek et al.; Hronek, *Obecná čeština*), NES
(*Nový encyklopedický slovník češtiny*), PAL (Palková, *Fonetika a fonologie češtiny*), ÚJČ and
PČP (the ÚJČ handbook and *Pravidla českého pravopisu*), ORT (ORTOFON). None was opened at the
inventory level in this pass [I].

---

## How entries are proven

**Evidence convention (applies to every block; review B1, B2)** [V-doc: `MasteryRule.swift` and
`FeedProving.swift` headers]. A concept is mastered only when the estimate reaches the earn line
(about 85%) **and** correct answers have landed on **two different days**, including
**recognition** (choosing among options) and **recall** (producing the answer: typed or
arranged), plus, for a grammar concept, one **productive use** (a typed answer, or correct use in
a Talk or Text scene). A recognition-only concept (the `productive = false` list in the map's
grading notes) is mastered on recognition alone, on two days. Both paths book the same
evidence: the full lesson path through its questions; the feed path through proving cards
(typed recall quick checks on authored items) and scenes. **Say it is practice and proves
nothing**, so no block relies on it. Every percentage or "N of M" in a block is a content-QA
target for the item set, not the engine's threshold. Shorthand defaults: "recognition" means
multiple-choice or tap items; "recall" a typed fill-blank or tile build on unseen items; for
vocabulary, "recall in context" means a picture or definition prompt answered with the typed
lemma in the right form, on a later day than first recognition; "rubric" means an AI-scored
Text scene or typed task whose criteria name the concept. Answer formats follow the map: tiles
and single-word typed answers from A1, free composition from A2.

**Where the rest of each level's vocabulary lives (review B7).** The vocabulary blocks below
carry about 960 (A1), 470 (A2), 480 (B1), 690 (B2), 780 (C1) and 550 (C2) themed lemmas or items (summed from the Scope lines; themed items overlap the frequency band, so the sums are not additive to it). The rest of
each cumulative target (~1,000 / 2,000 / 3,000 / 5,000 / 8,000+ / 12,000+) is the frequency band
of `docs/curriculum/frequency/cs.md`, taught through the frequency stream (feed tap-to-learn and per-lemma review). It counts
toward the receptive lemma estimate, not toward level-up, which counts concepts only
*(judgement, as D8)*.

---

## A1

### `noun-gender-and-animacy`
- **Form:** masculine in a hard or soft consonant; feminine in *-a*, *-e* and some consonants (*-ost*); neuter in *-o*, *-e*, *-í*; masculine animate against inanimate as a separate split.
- **Use:** gender and animacy drive adjective, pronoun, past-tense and case forms; animacy matters from the accusative onward.
- **Pitfalls:** en, zh-Hans: no gender, so agreement is skipped; fr, es, pt-BR: transfer their own genders; hi: two genders, no animacy; all: *-e* nouns assumed feminine or neuter, though masculine animates in *-e* (*soudce* type) and in *-a* (*předseda*, *kolega*, *táta* types) exist and natural gender wins for agreement.
- **Teach and prove:** gender colour on every noun card; sort-by-ending recognition, then agreement with *ten*, *ta*, *to*. Mastery: correct gender on 90% of new A1 nouns in agreement items.
- **Sources:** RP A1 [I]; NA [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `no-articles`
- **Form:** none; *ten*, *ta*, *to* and *jeden* are not articles.
- **Use:** definiteness comes from context and word order (known first, new last); spoken Czech uses *ten* often, more than writing.
- **Pitfalls:** en, es, fr, pt-BR: inserting *ten* or *jeden* for every article; zh-Hans: none (positive transfer).
- **Teach and prove:** one contrast card; error-spotting items with surplus *ten* or *jeden*. Mastery (A1 formats): recognition by error-spotting, recall by tile-building five noun phrases with no article word; the productive use is a typed single-word answer or a Text scene line without a surplus article word.
- **Sources:** PMČ [I]; NES [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `personal-pronouns-and-drop`
- **Form:** *já*, *ty*, *on*, *ona*, *ono*, *my*, *vy*, *oni*, and the written *ony*, *ona* for plural non-masculine-animate.
- **Use:** the verb ending carries person; the pronoun signals contrast or emphasis. Spoken Czech uses *oni* for all plurals [I].
- **Pitfalls:** en, fr, zh-Hans: always stating the pronoun (sounds emphatic); es, pt-BR: drop correctly.
- **Teach and prove:** listen for person from the ending; produce without the pronoun. Mastery: pronoun omitted where neutral in 4 of 5 productions.
- **Sources:** RP A1 [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `byt-present`
- **Form:** *jsem*, *jsi*, *je*, *jsme*, *jste*, *jsou*; negative *nejsem* … *není*, *nejsou*; spoken *jseš* and *sem* recognised.
- **Use:** identity, description, location and existence; *je* and *jsou* also mean "there is/are".
- **Pitfalls:** zh-Hans: omitting the copula before adjectives; all: *neje* for *není*; en: pronouncing the initial *j* of *jsem* in fast speech (natives drop it).
- **Teach and prove:** paradigm as a chant (irregular, very frequent), with the dropped *j* in audio. Mastery: all six forms and *není* in recall.
- **Sources:** RP A1 [I]; SH [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `present-conjugation-types`
- **Form:** *-ám/-áš* (*dělat*), *-ím/-íš* (*mluvit*), *-uju/-uje* (*pracovat*, written also *-uji*), *-u/-eš* or *-i/-eš* (*číst*, *psát*), *-nu/-neš* (*-nout* verbs, *začít*: *začnu*), *-ju/-ješ* (*pít*: *piju*, also *-iji*); *mít*: *mám*, *máš*.
- **Use:** the 1sg and 3pl forms predict the rest; *-ovat* verbs are the large productive class. *-uju* and *-uji* both standard, *-uju* the spoken norm [I].
- **Pitfalls:** en, zh-Hans: one form for all persons; all: *-ovat* conjugated as *-ovám*.
- **Teach and prove:** verbs carded with infinitive, 1sg, 3pl; ending tiles. Mastery: correct ending across the six types in 20 items (typed endings count as the productive use).
- **Sources:** RP A1 [I]; NA [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `negation-ne-and-double`
- **Form:** *ne-* written together with the verb (*nemám*); negative concord with *nikdo*, *nic*, *nikde*, *nikdy*, *žádný*.
- **Use:** every negative word plus *ne-* on the verb; never a single negative.
- **Pitfalls:** en, zh-Hans, hi: dropping *ne-* when *nic* is present; all: writing *ne* apart; es, pt-BR, fr: close transfer.
- **Teach and prove:** contrast with English single negation; production with two negatives. Mastery: concord in 5 of 5 items, written together.
- **Sources:** RP A1 [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `yes-no-questions`
- **Form:** statement order with rising melody, or verb first; answers *ano*, *jo*, *ne*; tags *ne?* and *viď?* (*viďte* to *vy*).
- **Use:** no question particle in the standard (*zda*, *jestli* only in indirect questions); *jo* is the everyday yes, *ano* neutral and formal.
- **Pitfalls:** en: an invented question word at the start; zh-Hans: a final particle added; all: answering *ano* in casual chat (fine, but stiff) or *jo* to an official.
- **Teach and prove:** listening for the rise; tag-question choice by register. Mastery: correct yes/no question in 4 of 5 speaking prompts; *jo*/*ano* matched to register.
- **Sources:** PMČ [I]; SH [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `question-words`
- **Form:** *co*, *kdo*, *kde*, *kam*, *odkud*, *kdy*, *jak*, *kolik*, *proč*, *který*, *jaký*, *čí*.
- **Use:** *kde* (where at) against *kam* (where to) and *odkud* (from where) mirrors the case split of location and direction.
- **Pitfalls:** all: *kde* for *kam*; en: *jaký* and *který* confused.
- **Teach and prove:** *kde/kam/odkud* contrast with pictures; recall. Mastery: correct word in 9 of 10 gap items, including the three-way location set.
- **Sources:** RP A1 [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `nominative-plural`
- **Form:** *-y*, *-i* (masculine animate, with alternations), *-ové* (one-syllable animates and names, *synové* type), *-é* (*učitel* and *-an* types: *učitelé*, *občané*), *-e*/*-ě*, *-a* (neuter); irregular *lidé* (spoken *lidi*) and *děti*.
- **Use:** plural subjects; masculine animate *-i* triggers stem changes (`consonant-and-vowel-alternations`, A2).
- **Pitfalls:** en, es, fr, pt-BR: *-s*; all: *-y* on animate masculines; all: *-i* overgeneralised where *-ové* or *-é* is due.
- **Teach and prove:** recognition first; recall for frequent A1 nouns; animate set (with *-ové*, *-é* and alternating forms such as *kluci*) taught as words. The *-i*/*-y* ending is graded here (map grading notes). Mastery at A1 is limited to forms without a stem alternation plus the taught animate list; alternating forms on unseen nouns wait for `consonant-and-vowel-alternations` (review B8).
- **Sources:** RP A1 [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `accusative-singular`
- **Form:** feminine *-a* → *-u*; soft feminine *-e* → *-i* (*ulice* type); consonant-final feminines (*-ost*, *-eň* types) unchanged; masculine animate *-a* (soft *-e*); inanimate and neuter unchanged.
- **Use:** direct objects after *mít*, *chtít*, *potřebovat*, *vidět* and in shopping and ordering.
- **Pitfalls:** en, zh-Hans: nominative everywhere; all: *-a* on inanimate masculines; all: soft feminine *-e* left unchanged or given *-u*.
- **Teach and prove:** ending tiles on the learner's own wants; animate/inanimate sort. Mastery: 85% correct object forms across genders in 20 items.
- **Sources:** RP A1 [I]; NA [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `adjective-agreement-basic`
- **Form:** hard *-ý*, *-á*, *-é*; soft *-í* for all genders; object forms *-ého* (animate), *-ou*.
- **Use:** adjectives agree in gender, number, case and animacy; soft adjectives look the same across genders.
- **Pitfalls:** en, zh-Hans: no agreement; all: *-ou* on masculine objects; Common Czech *-ej* produced in formal writing.
- **Teach and prove:** colour-matched noun and adjective tiles; spoken *-ej* heard but written *-ý*. Mastery: 85% agreement in nominative and accusative.
- **Sources:** RP A1 [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `possessives-muj-tvuj`
- **Form:** *můj*, *má/moje*, *mé/moje*; *tvůj*; invariable *jeho*, *jejich*; *její* (soft adjective); *náš*, *váš*.
- **Use:** agree with the thing owned, not the owner; *moje* is the everyday form for feminine and neuter [I].
- **Pitfalls:** fr, es: agreement with the owner; en: *jeho* for "her"; all: inflecting *jeho*.
- **Teach and prove:** owner-object picture items; recall. Mastery: correct possessive in 9 of 10 items, *jeho*/*její* never confused.
- **Sources:** RP A1 [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `demonstratives-ten-ta-to`
- **Form:** *ten*, *ta*, *to*; *tenhle*, *tahle*, *tohle* (near); *tamten* (far); *to* as the pointing subject.
- **Use:** pointing and, in speech, a near-article; *to* introduces anything regardless of gender.
- **Pitfalls:** all: *ten* agreeing with the predicate noun after *to*; en: overuse as "the".
- **Teach and prove:** pointing tasks with gendered objects; the *to* frame as a fixed label. Mastery: correct form in 9 of 10 items.
- **Sources:** PMČ [I]; SH [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `locative-basic`
- **Form:** *v*/*ve* and *na* with the locative endings *-e*/*-ě*, *-u*, *-i*, learnt in the chunks the map lists.
- **Use:** where something is; which places take *na* (post office, station, events, islands) is lexical.
- **Pitfalls:** all: *v* for every place; en: no case change; all: *ve* before clusters forgotten.
- **Teach and prove:** chunk cards for the learner's own city, work and errands; the full locative waits for `locative-case-full`. Mastery: 10 frequent place chunks in recall.
- **Sources:** RP A1 [I]; chunk-first placement *(judgement)*; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `motion-to-places`
- **Form:** *do* with the genitive, *na* with the accusative, *k* with the dative, as chunks.
- **Use:** direction mirrors location: places with *v* take *do*, places with *na* take *na*, people take *k*.
- **Pitfalls:** all: locative after *na* for direction; en: *do* for people.
- **Teach and prove:** paired *kde*/*kam* chunk drills; picture of a trip. Mastery: correct direction chunk for 8 of 10 places learnt in `locative-basic`.
- **Sources:** RP A1 [I]; chunk-first placement *(judgement)*; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `genitive-after-quantities`
- **Form:** genitive plural after *kolik*, *hodně*, *málo*, *pět* and up, in chunks; *-ů*, *-0*, *-í* endings by gender.
- **Use:** prices, counts, ages from five upward; shopping amounts.
- **Pitfalls:** all: nominative plural after five; en: no change at all.
- **Teach and prove:** shopping-list chunks; the paradigm logic is postponed to `numerals-and-case`. Mastery: correct form in 8 of 10 price and count items.
- **Sources:** RP A1 [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `instrumental-s`
- **Form:** *s*/*se* with instrumental *-em*, *-ou*; pronouns *mnou*, *tebou*.
- **Use:** company and accompaniment, food with something; *se* before *s*/*z* clusters and *mnou*.
- **Pitfalls:** all: nominative after *s*; en: *s* for instrument (that is the bare instrumental, A2).
- **Teach and prove:** "with whom" chunk cards; listen for *se*. Mastery: 5 frequent chunks in recall.
- **Sources:** RP A1 [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `vocative`
- **Form:** masculine *-e* (with alternation), *-u* (after velars), *-i* (soft); feminine *-a* → *-o*; female surnames in *-ová* unchanged.
- **Use:** every direct address, including strangers with *pane* and a surname; omitting it sounds abrupt.
- **Pitfalls:** en, fr, es, zh-Hans, pt-BR: nominative in address; all: vocative on female surnames.
- **Teach and prove:** address the learner's contacts by name; listening for the vocative. Mastery at A1: correct vocative for 8 of 10 names and titles drawn from forms without a stem alternation (*-o*, *-u*, *-i*, *-e* after a hard consonant) plus a taught list of frequent alternating names (*Petře* type); alternation on unseen names waits for `consonant-and-vowel-alternations` (review B8).
- **Sources:** RP A1 [I]; NA [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `modal-verbs`
- **Form:** *chtít* (*chci*), *moct* (*můžu*, and the more formal *mohu*; both standard), *muset*, *mít* for should, *smět*; infinitive in *-t*.
- **Use:** want, can, must, should, may; *nemuset* means "not have to", *nesmět* "must not".
- **Pitfalls:** en: *nemuset* for "must not"; all: *mohu* in casual speech (formal, accepted).
- **Teach and prove:** contrast card *nemuset*/*nesmět*; production with infinitive. Mastery: correct modal and negation in 8 of 10 items.
- **Sources:** RP A1 [I]; SH [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `mit-rad-and-libit-se`
- **Form:** *mít rád* (*rád*, *ráda*, *rádi* agreeing with the subject); *líbit se* with dative *mi*; *chutnat* with dative.
- **Use:** *mít rád* for people and things you like; *rád* plus a verb for liking to do; *líbit se* for looks and impressions; *chutnat* for taste.
- **Pitfalls:** es, pt-BR, fr: using *líbit se* everywhere (calque of *gustar*/*plaire*); en: *rád* not agreeing.
- **Teach and prove:** three-way contrast with pictures; agreement of *rád*. Mastery: correct frame in 8 of 10 items.
- **Sources:** RP A1 [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `reflexive-se-si`
- **Form:** *se* (accusative) and *si* (dative) with reflexive verbs; lexically fixed (*jmenovat se*, *dát si*).
- **Use:** inherent reflexives, self-benefit with *si*, and later the reflexive passive.
- **Pitfalls:** all: dropping *se*/*si*; en: *se* and *si* confused; all: placing them after the verb (see `clitic-second-position`).
- **Teach and prove:** verbs carded with their *se*/*si*. Mastery: correct clitic in 9 of 10 verb items.
- **Sources:** RP A1 [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `clitic-second-position`
- **Form:** clitics *jsem*, *jsi*, *se*, *si*, *mi*, *ti*, *ho*, *mu*, *bych* after the first stressed unit.
- **Use:** fixed position regardless of the verb's place; a first-person past with an initial adverb puts *jsem* second.
- **Pitfalls:** en, fr, es: clitic after the verb or at the end; all: splitting the first phrase wrongly.
- **Teach and prove:** word-tile ordering with one clitic. Mastery: recognition (choose the correctly ordered line), recall by tile ordering on a later day, and the productive use as a typed past-tense answer whose gap is the second slot after an initial adverb, or correct placement in a Text scene (review B1).
- **Sources:** PMČ [I]; NA [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `past-tense-l-participle`
- **Form:** *-l*, *-la*, *-lo*, *-li* (masculine animate plural) or *-ly* (other plurals) with *jsem*, *jsi*, *jsme*, *jste*; no auxiliary in the 3rd person; 2sg contractions *-s* (*byls*, *ses*, *sis*, standard) recognised at A1 and accepted in production; spoken *sem* and dropped *-l* after consonants recognised.
- **Use:** the only past tense; gender agrees with the subject.
- **Pitfalls:** all: auxiliary in the 3rd person; en, zh-Hans: no gender agreement; all: *jsem* in the wrong slot.
- **Teach and prove:** "what I did" posts with own gender; listening to *-l* drop; the *-li*/*-ly* choice taught here as a gender rule (graded here before `i-y-spelling`). Mastery: correct *-l* form and auxiliary in 8 of 10 items, typed.
- **Sources:** RP A1 [I]; SH [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `imperative-basic`
- **Form:** high-frequency forms as chunks: *dejte*, *řekněte*, *pojďte*, *počkejte* and their *ty*-forms.
- **Use:** instructions, service and signs; *-te* for *vy*.
- **Pitfalls:** all: *ty*-form to strangers; en: using the infinitive.
- **Teach and prove:** recognition in instruction audio; four or five productive chunks; full formation is A2 (`imperative-full-and-at`). Mastery: correct register form for the A1 chunks.
- **Sources:** RP A1 [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `motion-verbs-jit-jet`
- **Form:** *jít* (*jdu*), *jet* (*jedu*); future *půjdu*, *pojedu*.
- **Use:** on foot against by vehicle; Czech insists on the choice.
- **Pitfalls:** en, es, fr, pt-BR, zh-Hans: one "go" verb for both; all: *budu jít* for the future.
- **Teach and prove:** picture sort foot/vehicle; future forms as words. Mastery: correct verb in 9 of 10 trip items.
- **Sources:** RP A1 [I]; NA [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `conjunctions-a-ale-nebo`
- **Form:** *a*, *ale*, *nebo*, *taky* (written *také*), *i*.
- **Use:** joining words and clauses; no comma before *a* and *nebo* in simple joins, comma before *ale*.
- **Pitfalls:** all: comma rules; en: *taky* at clause end only.
- **Teach and prove:** sentence joining with tiles. Mastery: correct conjunction and comma in 8 of 10 items.
- **Sources:** RP A1 [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `everyday-vocab`
- **Form:** core people, things and daily-life nouns; ~300 lemmas inside the A1 ~1,000 receptive target. Band: lemma ranks 1–1,000 of the primary list (`docs/curriculum/frequency/cs.md`), pinned hand items first. Entry data: lemma, gender and animacy, genitive singular (shows the stem alternation and the paradigm), nominative plural if irregular, audio with length marked, Common Czech variant if any.
- **Use:** Naming people, things and places in the first conversations, scenes and clips; the core of every A1 scene.
- **Pitfalls:** Gender guessed from meaning rather than ending; masculine animate and inanimate not told apart in the object form; Common Czech forms in clips taken for separate words.
- **Teach and prove:** picture and audio recall; gender in agreement. Mastery: recall plus correct gender.
- **Sources:** Frequency list; frequency plan [V-doc: `docs/curriculum/frequency/cs.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Use and Pitfalls lines added at the migration [I]

### `numbers-time`
- **Form:** ~60 lemmas: 0–1,000, *jeden/jedna/jedno*, *dva/dvě*, crowns, the 24-hour clock, *v*/*ve* + hour (standard). Band: all numerals pinned; frequency not used. Entry data: gendered forms for 1 and 2, the case after the number (`genitive-after-quantities`), audio.
- **Use:** Prices, phone numbers, ages, times and timetables in shops, stations and appointments.
- **Pitfalls:** all: *dva* for *dvě* with feminine and neuter nouns; a nominative plural after five instead of the genitive plural; en: the 12-hour clock carried over.
- **Teach and prove:** dictation of prices and times; listening at natural speed. Mastery: 9 of 10 prices and times understood and produced.
- **Sources:** RP A1 [I]; frequency plan [V-doc: `docs/curriculum/frequency/cs.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Use and Pitfalls lines added at the migration [I]

### `family-vocab`
- **Form:** ~30 lemmas: parents, siblings, children, grandparents, partner, with the affectionate *-ka* forms used in families. Band: most in ranks 1–2,000; affectionate forms pinned. Entry data: gender, vocative (families address each other), possessive frame.
- **Use:** Talking about one's family in introductions and small talk, and addressing relatives.
- **Pitfalls:** The vocative left out in direct address; possessives not agreeing with the relative's gender; affectionate forms used outside the family.
- **Teach and prove:** the learner's own family tree. Mastery: recall and correct vocative.
- **Sources:** CEFR; frequency plan [V-doc: `docs/curriculum/frequency/cs.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Use and Pitfalls lines added at the migration [I]

### `food-drink-vocab`
- **Form:** ~80 lemmas on menus and shopping lists, including national dishes and *pivo* culture. Band: ranks 1–3,000; menu items pinned by can-do. Entry data: gender, accusative singular (ordering), countable or mass.
- **Use:** Ordering in cafés, pubs and restaurants; menus and shopping lists.
- **Pitfalls:** The nominative instead of the accusative when ordering; mass nouns counted; length dropped in menu words.
- **Teach and prove:** ordering simulations. Mastery: recall in the accusative.
- **Sources:** CEFR; frequency plan [V-doc: `docs/curriculum/frequency/cs.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Use and Pitfalls lines added at the migration [I]

### `home-vocab`
- **Form:** ~50 lemmas: rooms, furniture, household objects. Band: ranks 1–3,000. Entry data: gender, locative chunk (*v* or *na*), plural if irregular.
- **Use:** Describing where one lives and where things are in a flat or house.
- **Pitfalls:** *v* and *na* chosen wrongly with rooms and parts of a building; locative endings guessed.
- **Teach and prove:** "where is it" items. Mastery: recall with the right preposition.
- **Sources:** CEFR; frequency plan [V-doc: `docs/curriculum/frequency/cs.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Use and Pitfalls lines added at the migration [I]

### `colors-vocab`
- **Form:** ~12 colour adjectives. Band: pinned. Entry data: hard/soft type, three gender forms.
- **Use:** Describing clothes and objects and choosing when shopping.
- **Pitfalls:** Colour adjectives left in one form without agreement; soft adjectives given hard endings.
- **Teach and prove:** agreement with gendered nouns. Mastery: agreeing colour in 9 of 10.
- **Sources:** CEFR; frequency plan [V-doc: `docs/curriculum/frequency/cs.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Use and Pitfalls lines added at the migration [I]

### `body-vocab`
- **Form:** ~35 lemmas, with the irregular plurals the map names (eyes, ears, hands) and the old dual oblique forms of the regular plural *nohy*. Band: ranks 1–3,000. Entry data: gender, irregular plural flag (old dual), locative for pain items later.
- **Use:** Describing appearance, and pain and illness (with `health-vocab` at A2).
- **Pitfalls:** The irregular plurals *oči*, *uši*, *ruce* regularised; the dual oblique forms (*nohama*, *rukama*) taken for errors.
- **Teach and prove:** picture labelling. Mastery: recall including the irregular plurals.
- **Sources:** CEFR; [I]; frequency plan [V-doc: `docs/curriculum/frequency/cs.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Use and Pitfalls lines added at the migration [I]

### `clothing-vocab`
- **Form:** ~35 lemmas, sizes, colours; plural-only nouns flagged. Band: ranks 1–4,000. Entry data: gender, plural-only flag (*kalhoty*), accusative.
- **Use:** Shopping for clothes, sizes, and saying what someone wears.
- **Pitfalls:** Plural-only nouns (*kalhoty* type) given a singular; the nominative after *mít* or *chtít*.
- **Teach and prove:** shopping role-play. Mastery: recall in the accusative.
- **Sources:** CEFR; frequency plan [V-doc: `docs/curriculum/frequency/cs.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Use and Pitfalls lines added at the migration [I]

### `weather-vocab`
- **Form:** ~25 lemmas and the subjectless verbs (*prší*, *sněží*). Band: ranks 1–4,000. Entry data: subjectless flag, the *je* + adverb frame.
- **Use:** Small talk, forecasts and weekend plans.
- **Pitfalls:** en, fr: a subject pronoun added to subjectless verbs; the adjective instead of the adverb or noun after *je*.
- **Teach and prove:** forecast listening. Mastery: understanding a forecast; one-line description.
- **Sources:** CEFR; frequency plan [V-doc: `docs/curriculum/frequency/cs.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Use and Pitfalls lines added at the migration [I]

### `places-town-vocab`
- **Form:** ~50 lemmas from signs and maps. Band: ranks 1–3,000; sign words pinned. Entry data: gender, *v* or *na* flag, locative and direction chunks.
- **Use:** Reading signs, asking the way, and saying where one is or is going.
- **Pitfalls:** *v* against *na* with places guessed from English; location and direction forms mixed.
- **Teach and prove:** sign reading; "where are you going". Mastery: recall with the right preposition.
- **Sources:** CEFR; frequency plan [V-doc: `docs/curriculum/frequency/cs.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Use and Pitfalls lines added at the migration [I]

### `directions-vocab`
- **Form:** ~20 items: *vlevo*, *vpravo*, *rovně*, *naproti*, *vedle*, *za*, *před*. Band: pinned. Entry data: adverb or preposition flag, the case a preposition takes.
- **Use:** Giving and following directions on foot and on public transport.
- **Pitfalls:** *vlevo* and *vpravo* replaced by the adjectives; prepositions given the wrong case.
- **Teach and prove:** map-following listening. Mastery: follow a 3-step route.
- **Sources:** CEFR; frequency plan [V-doc: `docs/curriculum/frequency/cs.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Use and Pitfalls lines added at the migration [I]

### `jobs-vocab`
- **Form:** ~40 job titles, masculine and feminine *-ka*/*-ice* pairs. Band: ranks 1–5,000; the learner's own job pinned. Entry data: both gender forms, the instrumental for "I work as" frames later.
- **Use:** Introducing oneself and others and talking about work.
- **Pitfalls:** The masculine title used for a woman; *-ka* or *-ice* formed by rule where the pair is irregular.
- **Teach and prove:** the learner's own job first. Mastery: own job and five others with the right gender form.
- **Sources:** CEFR; RP A1 [I]; frequency plan [V-doc: `docs/curriculum/frequency/cs.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Use and Pitfalls lines added at the migration [I]

### `days-months-seasons`
- **Form:** ~25 lemmas: days, Czech month names (*leden* … *prosinec*), seasons; the date chunk for a birthday and today (ordinal with the genitive month), full dates in `numerals-ordinal-and-dates` (A2). Band: pinned. Entry data: lower-case spelling, the *v*/*ve* + accusative frame for days, the *v* + locative for months.
- **Use:** Appointments, opening hours, birthdays and plans.
- **Pitfalls:** en: capital letters carried over (fr, es and pt-BR already write days and months in lower case); Latin-based month names expected; *v* with the wrong case for days and months.
- **Teach and prove:** calendar items; the Slavic month names drilled against Latin ones. Mastery: all twelve months in recall.
- **Sources:** CEFR; ÚJČ [I]; frequency plan [V-doc: `docs/curriculum/frequency/cs.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Use and Pitfalls lines added at the migration [I]

### `common-adjectives`
- **Form:** ~80 adjectives. Band: ranks 1–2,000. Entry data: hard/soft type, Common Czech *-ej* variant for listening, antonym.
- **Use:** Describing people, things and places from the first lessons.
- **Pitfalls:** Common Czech *-ej* forms produced in written tasks; hard and soft types confused.
- **Teach and prove:** antonym pairs; agreement. Mastery: recall and agreement.
- **Sources:** CEFR; SH [I]; frequency plan [V-doc: `docs/curriculum/frequency/cs.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Use and Pitfalls lines added at the migration [I]

### `common-verbs`
- **Form:** ~120 verbs. Band: ranks 1–1,500. Entry data: conjugation type, 1sg and 3pl, aspect partner linked (`verbal-aspect-pairs`), *se*/*si*, case or preposition governed.
- **Use:** The verbs of every A1 scene and clip.
- **Pitfalls:** Conjugation type guessed from the infinitive; *se* or *si* dropped; the aspect partner treated as an unrelated word.
- **Teach and prove:** present forms first; partner shown greyed until A2. Mastery: recall and correct person ending.
- **Sources:** Frequency list; frequency plan [V-doc: `docs/curriculum/frequency/cs.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Use and Pitfalls lines added at the migration [I]

### `vowel-length`
- **Form:** five short against five long vowels (*a/á*, *e/é*, *i,y/í,ý*, *o/ó*, *u/ú,ů*); length independent of stress. Reading aid: length colour on cards, off after B1 (one fade schedule, `docs/curriculum/phonology/cs.md`). Minimal-pair families: short/long in stems and in case endings (by label: *-a/-á*, *-e/-é*, *-i/-í*).
- **Use:** Every word: length tells words and case endings apart, so it carries meaning in speech and is graded in writing.
- **Pitfalls:** en, pt-BR, fr: long vowels shortened when unstressed and stressed short vowels lengthened; es, zh-Hans: no length contrast, so length is ignored; hi: positive transfer.
- **Teach and prove:** length highlighted on cards to B1; discrimination before production. Mastery: 90% discrimination on pairs. Scoring: transcript-only today (length shows in the written word); duration ratio when phoneme scoring arrives. Full target, errors and scoring: `docs/curriculum/phonology/cs.md`.
- **Sources:** PAL [I]; PAL [I]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls from the hard-contrast notes (`docs/curriculum/phonology/cs.md`) [I]; Use and Pitfalls lines added at the migration [I]

### `letter-sound-correspondence`
- **Form:** *c* /ts/, *ch* /x/ against *h* /ɦ/, *ě* after *b, p, v, f* /je/ and after *m* /ɲe/, *i* = *y*, *ů* = *ú*. Minimal-pair families: *ch*/*h*, *c*/*č*, *s*/*š*, *z*/*ž*.
- **Use:** Reading any word aloud, and spelling from sound, from the first lesson.
- **Pitfalls:** en: *c* read as /k/, *j* and *ch* as in English; es, pt-BR: *h* silent; all: *ě* read as a vowel of its own.
- **Teach and prove:** letter-to-sound cards; read-aloud single words. Mastery: 95% correct reading of single A1 words. Scoring: transcript-only today; *ch*/*h* later by phoneme. Full target, errors and scoring: `docs/curriculum/phonology/cs.md`.
- **Sources:** PAL [I]; ÚJČ [I]; PAL [I]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls from the hard-contrast notes (`docs/curriculum/phonology/cs.md`) [I]; Use and Pitfalls lines added at the migration [I]

### `palatal-consonants`
- **Form:** *ď*, *ť*, *ň* against *d*, *t*, *n*; written *di*, *ti*, *ni*, *dě*, *tě*, *ně* are soft; *mě* said as *mně*. Reading aid: soft-syllable hint, off after B1 (one fade schedule, `docs/curriculum/phonology/cs.md`). Minimal-pair families: *di/dy*, *ti/ty*, *ni/ny*.
- **Use:** Frequent in stems and endings (the soft syllables *dě*, *tě*, *ně*, *di*, *ti*, *ni*, *mě*).
- **Pitfalls:** en, es, fr: *d*, *t*, *n* kept hard before *i* and *ě*; pt-BR: Brazilian palatalised *t*, *d* confused with *ť*, *ď*, so *ti* and *ty* are not kept apart; hi: *ť* and *ď* are new.
- **Teach and prove:** reading rule first, then listening; *dy*/*di* spelling explained. Mastery: correct reading of soft syllables in 9 of 10 words. Scoring: feedback with care (`docs/curriculum/phonology/cs.md`, Speech technology notes); not a gate. Full target, errors and scoring: `docs/curriculum/phonology/cs.md`.
- **Sources:** PAL [I]; PAL [I]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls from the hard-contrast notes (`docs/curriculum/phonology/cs.md`) [I]; Use and Pitfalls lines added at the migration [I]

### `r-hacek`
- **Form:** *ř* against *r* and *ž*; voiced and voiceless variants by neighbour. Minimal-pair families: *ř/r*, *ř/ž* by label.
- **Use:** In many frequent words and names; the most marked Czech sound, practised but never a gate.
- **Pitfalls:** all: *ř* replaced by *r*, *ž* or *r* plus *ž*; en: an English *r*; es: the trill is a positive bridge. An approximation is accepted.
- **Teach and prove:** weekly short practice; an approximation is accepted. Mastery: none counted *(judgement)*. Scoring: feedback only, never scored for progress (map placement). Full target, errors and scoring: `docs/curriculum/phonology/cs.md`.
- **Sources:** PAL [I]; PAL [I]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls from the hard-contrast notes (`docs/curriculum/phonology/cs.md`) [I]; Use and Pitfalls lines added at the migration [I]

### `syllabic-r-and-l`
- **Form:** *r*, *l* as syllable nuclei without an inserted vowel. Minimal-pair families: none; syllable-count items.
- **Use:** Frequent words and place names in which *r* or *l* is the only syllable nucleus.
- **Pitfalls:** en, es, zh-Hans, pt-BR: a vowel inserted before or after the syllabic *r* or *l*.
- **Teach and prove:** syllable clapping; place names. Mastery: correct syllable count read aloud in 8 of 10 words. Scoring: transcript-only today; vowel insertion later detectable. Full target, errors and scoring: `docs/curriculum/phonology/cs.md`.
- **Sources:** PAL [I]; PAL [I]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls from the hard-contrast notes (`docs/curriculum/phonology/cs.md`) [I]; Use and Pitfalls lines added at the migration [I]

### `first-syllable-stress`
- **Form:** fixed initial stress; a one-syllable preposition normally carries the stress of the following word (*do Prahy* type), though the noun may keep it with long or emphasised words; both accepted. Reading aid: stress dot, off after A2 (one fade schedule, `docs/curriculum/phonology/cs.md`). Minimal-pair families: none; stress placement in loans and names.
- **Use:** Every word; fixed stress also marks word boundaries in fast speech.
- **Pitfalls:** en, es, pt-BR: stress carried over in names and loans; fr: phrase-final stress; all: stress moved onto a long vowel.
- **Teach and prove:** contrast with the learner's own stress; long vowels heard unstressed. Mastery: no stress on long vowels in read-aloud items. Scoring: feedback; not tied to length. Full target, errors and scoring: `docs/curriculum/phonology/cs.md`.
- **Sources:** PAL [I]; PAL [I]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls from the hard-contrast notes (`docs/curriculum/phonology/cs.md`) [I]; Use and Pitfalls lines added at the migration [I]

### `voicing-assimilation`
- **Form:** final devoicing and regressive assimilation inside words. Minimal-pair families: final *d/t*, *z/s*, *h/ch* neutralised.
- **Use:** Every word with a final obstruent or a mixed cluster; spelling and sound differ there.
- **Pitfalls:** en, fr: final voiced consonants kept voiced; spelling errors from sound (a devoiced final written voiceless).
- **Teach and prove:** "spelt X, said Y" cards; dictation. Mastery: correct spelling of devoiced finals in 8 of 10 dictation items. Scoring: transcript-only today; listening items. Full target, errors and scoring: `docs/curriculum/phonology/cs.md`.
- **Sources:** PAL [I]; PAL [I]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls from the hard-contrast notes (`docs/curriculum/phonology/cs.md`) [I]; Use and Pitfalls lines added at the migration [I]

### `common-czech-sound-changes`
- **Form:** *ej* for *ý* in endings and stems (*bejt*, *mlejn* type), *ý*/*í* for *é*, prothetic *v-* before *o-*, recognised. Minimal-pair families: standard/Common doublets by label (*-ý/-ej*).
- **Use:** Heard in most unscripted speech in Bohemia; recognised from A1 and accepted, never required.
- **Pitfalls:** Common Czech forms taken for different words; produced in formal writing; heard as the only real Czech, though Moravia differs.
- **Teach and prove:** tap shows the standard form beside the Common one in A1 clips. Mastery: recognition in 8 of 10 listening items. Scoring: listening only; Common Czech produced is accepted, never marked wrong. Full target, errors and scoring: `docs/curriculum/phonology/cs.md`.
- **Sources:** SH [I]; NES [I]; ORT [V corpus exists]; PAL [I]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls from the hard-contrast notes (`docs/curriculum/phonology/cs.md`) [I]; Use and Pitfalls lines added at the migration [I]

### `alphabet-and-spelling-aloud`
- **Form:** letter names, *s háčkem*, *s čárkou*, *s kroužkem*, *tvrdé y*, *měkké i*, *zavináč* (@), *tečka*. Minimal-pair families: *tvrdé*/*měkké* i.
- **Use:** Spelling names, emails and addresses on the phone and at offices.
- **Pitfalls:** English letter names used; diacritics not named; *ch* forgotten as one letter.
- **Teach and prove:** spell own name and email. Mastery: one email address spelt and one taken down correctly. Scoring: transcript match on dictated names and emails. Full target, errors and scoring: `docs/curriculum/phonology/cs.md`.
- **Sources:** CEFR; [I]; PAL [I]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls from the hard-contrast notes (`docs/curriculum/phonology/cs.md`) [I]; Use and Pitfalls lines added at the migration [I]

### `question-intonation`
- **Form:** final rise in yes/no questions, fall in question-word questions. Minimal-pair families: statement against question with the same words.
- **Use:** Yes/no questions without a question word depend on melody alone.
- **Pitfalls:** zh-Hans: a final particle added; en: a rise added to question-word questions.
- **Teach and prove:** listening discrimination first. Mastery: 9 of 10 discrimination items. Scoring: feedback only (pitch tracking later). Full target, errors and scoring: `docs/curriculum/phonology/cs.md`.
- **Sources:** PAL [I]; PAL [I]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls from the hard-contrast notes (`docs/curriculum/phonology/cs.md`) [I]; Use and Pitfalls lines added at the migration [I]

### `typing-czech-diacritics`
- **Form:** typing *háček* (č, ř, š, ž, ě, ď, ť, ň), *čárka* (á, é, í, ó, ú, ý) and *kroužek* (ů); phone long-press, the Czech keyboard layout's top row. Minimal-pair families: words told apart only by a diacritic (by label: *byt/být* type).
- **Use:** Every typed answer and message; diacritics change words and are graded in formal tasks.
- **Pitfalls:** all: diacritics left out in formal tasks; *ů* and *ú* swapped; *ě* typed as *e*.
- **Teach and prove:** one setup card at onboarding; a typing check in the first writing task. Proof is typed-only on both paths (never Say it): recognition by choosing the correctly accented word, recall and use by typing 10 single words with diacritics, on two days. Excluded from level-up as pronunciation (D8) *(judgement; category as `pl`; open cross-language item, map judgement call 14)*. Scoring: formal tasks require diacritics; informal chat without them accepted with a note when restoration is unambiguous (map, "Proving content"). Full target, errors and scoring: `docs/curriculum/phonology/cs.md`.
- **Sources:** [I]; added 9 Dec 2026 (S2) *(judgement)*; PAL [I]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls from the hard-contrast notes (`docs/curriculum/phonology/cs.md`) [I]; Use and Pitfalls lines added at the migration [I]

### `introducing-yourself`
- **Form:** *jmenuju se*, *jsem z* + genitive, *bydlím v* + locative, the job, age with *je mi* + number + *rok* / *roky* / *let* by the numeral rule (1 / 2–4 / 5 and up, as `genitive-after-quantities` and `nominative-plural`).
- **Use:** first meetings, forms read aloud, classes, work. Register: *ty* frames with peers, *vy* with strangers; the question back in matching form.
- **Pitfalls:** all: the nominative after *jsem z* instead of the genitive; *rok*, *roky* and *let* mixed; *ty* and *vy* mixed in the question back.
- **Teach and prove:** Mastery: a 5-item self-introduction and the same questions asked, in both registers.
- **Sources:** CEFR (as French D3); CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `likes-and-dislikes`
- **Form:** *mít rád*, *rád* + verb, *líbit se* + dative, *nemám rád*.
- **Use:** small talk, food, hobbies. Register: neutral everywhere.
- **Pitfalls:** en: *líbit se* with the liker in the nominative instead of the dative *mi*; *rád* not agreeing with the speaker (*ráda*).
- **Teach and prove:** Mastery: three likes and two dislikes with the correct frame.
- **Sources:** CEFR (as French D3); CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `everyday-transactions`
- **Form:** the conditional chunk *chtěl/chtěla bych*, *dám si* + accusative, *prosím*, price question with *kolik*.
- **Use:** shop, café, pub, ticket machine. Register: *vy* with staff; *prosím* as please, here you are and pardon.
- **Pitfalls:** The nominative after *dám si*; *chtěl* or *chtěla* not matched to the speaker; *ahoj* to staff.
- **Teach and prove:** Mastery: complete an order and payment in a simulation with the right accusative.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `simple-online-posts`
- **Form:** past *-l* forms, *líbí se mi*, form labels (*jméno*, *příjmení*).
- **Use:** short posts, reactions, form fields. Register: informal online; form fields standard.
- **Pitfalls:** Past *-l* forms without gender agreement; *jsem* dropped in the first person; form labels misread (*jméno* against *příjmení*).
- **Teach and prove:** A1 formats: Mastery: a guided post template with three slots (what, where, liked it) filled with typed single words or tiles, and a correctly filled form.
- **Sources:** CEFR (as French D9); CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `relaying-simple-information`
- **Form:** numbers, *v* + locative, *v* + hour.
- **Use:** passing on a time, price, place from a notice or person. Register: neutral.
- **Pitfalls:** Numbers and times misheard; location prepositions (*v* against *na*) mixed.
- **Teach and prove:** Mastery: 4 of 5 relay items correct.
- **Sources:** CEFR (as French D9); CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `greetings-politeness`
- **Form:** *dobrý den* (to anyone with *vy*, at any daytime), *ahoj* and *čau* (with *ty*), *na shledanou*/*nashle*, *děkuju*/*díky*, *prosím*, *promiňte*/*promiň*.
- **Use:** entering shops, meeting, leaving, thanking, apologising. Register: *ahoj* to a shop assistant you do not know is a T/V error; greeting on entering small shops is expected [I].
- **Pitfalls:** en: *ahoj* to strangers; *dobrý den* used for goodbye; *prosím* not recognised in its several uses.
- **Teach and prove:** Mastery: greeting chosen correctly for 9 of 10 pictured situations.
- **Sources:** CEFR; [I]; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `tykani-vs-vykani`
- **Form:** *vy* + plural verb; for one person the *-l* form and the adjective stay singular (*byl jste*, *jste unavený*); *ty* + 2sg; *tykat si* offered by the older or senior person.
- **Use:** every interaction. Register: switching to *ty* uninvited is rude; staying with *vy* after the offer is cold.
- **Pitfalls:** all: plural *-li* with polite *vy* to one person; es, pt-BR: 3sg verb for polite address.
- **Teach and prove:** Mastery: correct *ty*/*vy* verb form in 9 of 10 items; the mixed agreement (*byl jste*) is recognised here and produced in `titles-and-address` (A2), after the past tense and adjective agreement (review B8).
- **Sources:** RP A1 [I]; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `spisovna-and-obecna-cestina`
- **Form:** the two layers named, their main markers (*-ej*, *-ý* for *-é*, *v-*), writing in the standard; the A1–A2 particles *no*, *tak*, *hele*, *teda* recognised on tap cards (G27; production from `discourse-particles`).
- **Use:** every clip outside news; every written form. Register: standard for writing and formal speech; Common Czech for casual speech in Bohemia; Moravia differs (map rule 5).
- **Pitfalls:** Common Czech forms written in formal tasks; Common Czech taken for bad Czech; Moravian speech judged by Bohemian norms.
- **Teach and prove:** Mastery: recognition: identify which layer a short clip uses in 4 of 5 items.
- **Sources:** SH [I]; NES [I]; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

---

## A2

### `verbal-aspect-pairs`
- **Form:** pairs by prefix (*psát/napsat*), by suffix (*dávat/dát*, *kupovat/koupit*) or suppletive (*brát/vzít*).
- **Use:** imperfective for process, repetition and description; perfective for one completed whole; the perfective present is future.
- **Pitfalls:** en: imperfective for every past event; es, pt-BR, fr: preterite mapped mechanically onto perfective; zh-Hans: aspect from particles, not stems; all: perfective present used as present.
- **Teach and prove:** pairs carded together; timeline items (process against result); choice tiles. Mastery: correct aspect in 8 of 10 context items across past and future.
- **Sources:** RP A2 [I]; NA [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `future-tense`
- **Form:** *budu*, *budeš* … + imperfective infinitive; perfective present as future; *půjdu*, *pojedu* for motion.
- **Use:** plans and predictions; *budu* never with a perfective.
- **Pitfalls:** all: *budu* + perfective; en: present for future without aspect cue.
- **Teach and prove:** contrast card (process against single result in the future). Mastery: correct future form in 8 of 10 items.
- **Sources:** RP A2 [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `genitive-case`
- **Form:** singular *-a*/*-u* (masculine, lexical), *-y*/*-e*/*-ě* (feminine), *-a*/*-e*/*-í* (neuter); after *do*, *z*, *od*, *u*, *bez*, *vedle*, *kromě*.
- **Use:** origin, possession, absence, the citation of many prepositions; masculine inanimate *-a* or *-u* is lexical.
- **Pitfalls:** all: *-u* versus *-a* on inanimate masculines; en: possessive *'s* calque in place of the postposed genitive.
- **Teach and prove:** genitive given on every masculine noun card; preposition-case tiles. Mastery: 80% correct genitive forms in 20 items.
- **Sources:** RP A2 [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `dative-case`
- **Form:** masculine *-ovi*/*-u*, feminine *-e*/*-ě*/*-i*, neuter *-u*/*-i*; after *k*, *proti*, *kvůli*, *díky*; with *dát*, *říct*, *pomoct*, *zavolat*.
- **Use:** recipient, beneficiary, experiencer (`dative-experiencer`), direction towards people.
- **Pitfalls:** en, fr: preposition calques (*pro* for the recipient); all: *-ovi* on inanimates.
- **Teach and prove:** giving and telling scenes; recall. Mastery: typed fill-blank on unseen nouns, 16 of 20, at least 5 typed on a later day than first recognition, plus one Text-scene line with a dative person.
- **Sources:** RP A2 [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `locative-case-full`
- **Form:** *-e*/*-ě* (with stem alternation), *-u*, *-i*; masculine animate *-ovi*; after *v*, *na*, *o*, *po*, *při*.
- **Use:** location, "about" with *o*, "after/along" with *po*.
- **Pitfalls:** all: wrong choice of *-e*/*-u* on masculine and neuter (largely lexical); all: missing alternation (*-ha* → *-ze*).
- **Teach and prove:** locative listed on noun cards where unpredictable; `consonant-and-vowel-alternations` alongside. Mastery: typed fill-blank after *v*, *na*, *o*, *po* on unseen nouns, 16 of 20, recall on a later day than recognition, plus one Text-scene line placing something.
- **Sources:** RP A2 [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `instrumental-case-full`
- **Form:** *-em*, *-ou*, *-í*; after *s*, *před*, *za*, *nad*, *pod*, *mezi*; bare instrumental for means and roles.
- **Use:** company, position, means of transport, being or becoming something.
- **Pitfalls:** all: *s* for the instrument (bare instrumental needed); all: nominative after *stát se* (the instrumental is required there). *být* + nominative is the neutral form for jobs and identity; *být* + instrumental is formal or marks a role or function, and both are accepted.
- **Teach and prove:** transport and position pictures. Mastery: typed fill-blank on unseen nouns after *s*, *před*, *za*, *nad*, *pod*, *mezi* and for means, 16 of 20, on two days, plus one typed *stát se* item.
- **Sources:** RP A2 [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `pronoun-case-forms`
- **Form:** clitic and full forms (*mi/mně*, *ti/tobě*, *ho/jeho*, *mu/jemu*); *n-* after prepositions (*něj*, *ní*, *nim*).
- **Use:** clitic for neutral, full form for emphasis or after prepositions.
- **Pitfalls:** all: clitic after a preposition; all: missing *n-*; en: full form everywhere (emphatic).
- **Teach and prove:** paradigm grid filled over weeks; placement tiles with `clitic-second-position`. Mastery: 85% correct form in 20 items.
- **Sources:** RP A2 [I]; NA [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `plural-cases-basic`
- **Form:** frequent plural accusative and locative chunks; spoken instrumental *-ma* (standard *-mi*/*-y*) recognised.
- **Use:** plurals in shopping, places and company before full paradigms (B1).
- **Pitfalls:** all: nominative plural after prepositions; all: producing *-ma* in formal writing.
- **Teach and prove:** chunk cards; *-ma* tap note. Mastery: 10 frequent plural chunks in recall.
- **Sources:** RP A2 [I]; SH [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `adjective-declension-singular`
- **Form:** hard *-ého*, *-ému*, *-ém*, *-ým*, *-é*, *-ou*; soft *-ího*, *-ímu*, *-ím*, *-í*.
- **Use:** agreement in every singular case; soft endings are fewer and repeat.
- **Pitfalls:** all: hard endings on soft adjectives; Common Czech *-ým* for *-ém* in writing.
- **Teach and prove:** grid by case with colour; adjective plus noun tiles. Mastery: 80% correct in 20 items.
- **Sources:** RP A2 [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `common-czech-endings`
- **Form:** *-ej* (for *-ý*), *-ý* (for *-é*), plural *-ý* for all genders, instrumental plural *-ma*, *-ejch*/*-ejm* adjective plurals, 3pl *-aj*/*-ej* for *-ají*/*-ejí*.
- **Use:** everyday Bohemian speech and chat; accepted in informal tasks, flagged in formal ones from B1.
- **Pitfalls:** all: mixing layers inside a formal email; learners overgeneralising *-ej* to soft adjectives.
- **Teach and prove:** paired tap cards standard/Common; choose-the-register items. Mastery: recognition of the markers, recall by typing the Common form when the item asks how a friend would say it, and the productive use as a Common Czech ending in an informal Text scene (map rule 2: produced from A2; standard forms are still accepted in every informal task, so only these items prove it) (review B3).
- **Sources:** SH [I]; NES [I]; frequency *(judgement)*; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `motion-verbs-determinate`
- **Form:** *jít/chodit*, *jet/jezdit*, *letět/létat*, *nést/nosit*, *vézt/vozit*; the *po-* future of one-way verbs (*půjdu*, *pojedu*, *poletím*, *ponesu*, *povezu*); prefixed perfectives (*přijít*, *odejít*, *vejít*, *dojet*).
- **Use:** one trip in progress against habitual or round trips; prefixes add direction and make perfectives.
- **Pitfalls:** all: *jít* for habits; en: *chodit* for a single trip now.
- **Teach and prove:** timeline pictures; prefix wheel. Mastery: correct verb in 8 of 10 items.
- **Sources:** RP A2 [I]; NA [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `comparative-superlative`
- **Form:** *-ější*/*-ejší*, *-ší*, *-čí*; *nej-* prefix; irregular *lepší*, *horší*, *větší*, *menší*; *než*; equality *stejně … jako*, *tak … jako*.
- **Use:** comparing things and people; *než* takes the case of the compared element (the nominative when subjects are compared).
- **Pitfalls:** en: *více* + adjective calque; all: *nej-* forgotten; all: *jako* for *než* ("than"); all: nominative after *než* when an object is compared.
- **Teach and prove:** comparison items with pictures. Mastery: 8 of 10 correct comparatives including irregulars.
- **Sources:** RP A2 [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `dative-experiencer`
- **Form:** dative person + *je* + adverb or noun; reflexive impersonals *chce se*, *daří se*.
- **Use:** feeling cold, hot, sorry, sick; wanting to; doing well.
- **Pitfalls:** en, es, fr, pt-BR: a nominative subject calqued from their own language; all: *je mi* agreement errors.
- **Teach and prove:** feelings faces; frame tiles. Mastery: 8 of 10 correct dative frames.
- **Sources:** RP A2 [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `subordinators-basic`
- **Form:** *že*, *protože*, *když*, *jestli*, *až*, *aby* (as a chunk); comma before each.
- **Use:** *když* for when/if-general, *až* for when in the future; *jestli* for if/whether.
- **Pitfalls:** all: *když* for future "when" (needs *až*); all: missing comma.
- **Teach and prove:** *když/až* contrast card; joining tasks. Mastery: correct subordinator and comma in 8 of 10.
- **Sources:** RP A2 [I]; ÚJČ [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `conditional-polite`
- **Form:** *-l* form + *bych*, *bys*, *by*, *byste* as units; impersonal *bylo by*.
- **Use:** polite wants and requests before the full conditional (B1).
- **Pitfalls:** all: the *-l* form not agreeing with the speaker's gender (*chtěl*/*chtěla*); en: *bych* placed after the verb or at the end; all: *by* in the wrong slot.
- **Teach and prove:** request chunks in service scenes. Mastery: three polite chunks produced in context.
- **Sources:** RP A2 [I]; placement *(judgement)*; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `numerals-and-case`
- **Form:** 1 agrees; 2–4 + nominative plural; 5+ + genitive plural; with numeral subjects of five and up the verb is neuter singular (*-lo*).
- **Use:** prices, ages, counts.
- **Pitfalls:** all: nominative plural after five; all: plural verb with *pět*.
- **Teach and prove:** shopping and age items; verb agreement tiles. Mastery: 8 of 10 correct across the three bands.
- **Sources:** RP A2 [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `time-expressions`
- **Form:** *v*/*ve* + accusative (days, hours), *o* + locative (weekend, holidays), *za* + accusative (in time), *před* + instrumental (ago), *od* … *do* + genitive.
- **Use:** each frame has its case; *za* means "in" (future) and *před* "ago".
- **Pitfalls:** en: *v* for every time; all: *za* and *před* swapped.
- **Teach and prove:** calendar tasks. Mastery: 8 of 10 frames.
- **Sources:** RP A2 [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `possessive-adjectives`
- **Form:** *-ův*, *-ova*, *-ovo* (from masculine nouns), *-in*, *-ina*, *-ino* (from feminine); declined like nouns and adjectives mixed.
- **Use:** owner named by a single person's name; the genitive is used when the owner is modified.
- **Pitfalls:** all: genitive everywhere (accepted, sounds formal); all: *-ův* agreeing with the owner.
- **Teach and prove:** recognition first; production with names. Mastery: correct form in 4 of 5 production items.
- **Sources:** RP A2 [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `relative-ktery-and-co`
- **Form:** *který* agreeing in gender and number with its noun, case by its role; spoken invariable *co* with a resumptive pronoun.
- **Use:** written and neutral *který*; *co* in speech, recognised.
- **Pitfalls:** en: *co* for things in writing; all: case of *který* taken from the main clause.
- **Teach and prove:** sentence-joining tiles; case marking (prerequisite `adjective-declension-singular`, since *který* declines like a hard adjective). Mastery: correct *který* form in 8 of 10, typed.
- **Sources:** PMČ [I]; SH [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `diminutives`
- **Form:** *-ek*, *-ka*, *-ko*; second degree *-íček*, *-ička*, *-ečko*.
- **Use:** small size, affection, and politeness softening; very frequent in service and family speech.
- **Pitfalls:** all: taking every *-ka* noun as a diminutive; en: missing the softening function.
- **Teach and prove:** recognition to base word; usage notes. Mastery: base word identified for 8 of 10 diminutives (recognition), and the diminutive typed from 5 known bases in a service or family context (recall and productive use) (review B3).
- **Sources:** PMČ [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `imperative-full-and-at`
- **Form:** from the 3pl present stem: *-0* (after one consonant), *-i* (after clusters), *-ej* (from *-ají*); *-me*, *-te*; *ať* + present for third persons and wishes.
- **Use:** instructions, suggestions (*pojďme*), third-person commands and wishes with *ať*.
- **Pitfalls:** all: imperative from the infinitive stem; en: *ať* omitted; all: perfective in negative commands (see `aspect-in-narrative-and-commands`).
- **Teach and prove:** formation rule with 20 frequent verbs; *ať* recognition before production. Mastery: correct imperative of 8 of 10 unseen regular verbs.
- **Sources:** RP A2 [I]; NA [I]; added 9 Dec 2026 (G11, G23); PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `adverbs-from-adjectives`
- **Form:** *-e*/*-ě* and *-o* adverbs; comparatives in *-eji*/*-ěji*; irregular *líp* (colloquial; formal *lépe*), *víc*/*více* and *dřív*/*dříve* (both standard, the longer more formal), *míň*/*méně*.
- **Use:** how things are done; predicative weather and feelings with *je* + adverb.
- **Pitfalls:** en, fr: adjective for adverb; all: colloquial *líp* in formal writing (*lépe*); *víc* and *dřív* are never errors.
- **Teach and prove:** pair cards adjective-adverb. Mastery: 8 of 10 adverbs formed correctly.
- **Sources:** RP A2 [I]; added 9 Dec 2026 (G13); PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `consonant-and-vowel-alternations`
- **Form:** *k*→*c*, *h*→*z*, *ch*→*š*, *r*→*ř* before *-e*/*-ě*/*-i*; *d, t, n* softening; stem vowel shortening *ů*→*o*, *í*→*e*, *á*→*a*; the fleeting *e* (*pohyblivé e*), lost in oblique cases of *-ek*, *-ec* and similar nouns (*pes*/*psa*, *den*/*dne*, *dárek*/*dárku*) and inserted in the genitive plural of *-ka*, *-la*, *-lo*, *-no* nouns (*sestra*/*sester*, *okno*/*oken*).
- **Use:** locative and dative singular, nominative plural animate, vocative, every oblique case of fleeting-*e* nouns; why case forms look unlike the dictionary form. The `diminutives` in *-ek* depend on it.
- **Pitfalls:** all: endings added without alternation; all: the fleeting *e* kept (*peso* type) or not inserted in the genitive plural; all: failing to find the dictionary form when reading.
- **Teach and prove:** alternation table taught with the locative; the genitive singular on every masculine card (`everyday-vocab`) as the hook for the fleeting *e*; reverse lookup items (form → lemma) for both alternations and the fleeting *e*. Mastery: correct alternation in 8 of 10 typed production items.
- **Sources:** PMČ [I]; NA [I]; added 9 Dec 2026 *(judgement)*; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `numerals-ordinal-and-dates`
- **Form:** ordinals as adjectives; dates with genitive month (written with a full stop after the day number); *kolikátého*; *oba*/*obě*; collective *dvoje*, *troje* for plural-only nouns (recognised at A2, produced from B1).
- **Use:** dates, floors, rankings; collectives with *kalhoty*, *dveře* type nouns. Re-levelled from B1 (review A17): dates are needed for forms, appointments and birthdays at A1–A2.
- **Pitfalls:** all: cardinal for the date; en: month in the nominative; all: collectives missing.
- **Teach and prove:** the A1 chunk in `days-months-seasons` first; dates read, heard and typed. Mastery: 9 of 10 dates, recognition from audio and typed recall on two days.
- **Sources:** RP A2 [I]; re-levelled B1 → A2 on 9 Dec 2026 (review A17) *(judgement)*; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `shopping-money-vocab`
- **Form:** ~60 lemmas: shops, quantities, offers, card payment, receipts. Band: ranks 1,001–3,000; transaction words pinned. Entry data: gender, genitive (quantities), the amount frame.
- **Use:** Shops, markets, offers, paying by card and returning goods.
- **Pitfalls:** Quantity words without the genitive; *koruna* not following the numeral rule (1, 2–4, 5 and up).
- **Teach and prove:** shopping simulations. Mastery: recall in the right case.
- **Sources:** CEFR; frequency plan [V-doc: `docs/curriculum/frequency/cs.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Use and Pitfalls lines added at the migration [I]

### `travel-transport-vocab`
- **Form:** ~70 lemmas: tickets, passes, apps, platforms, delays, announcements. Band: ranks 1,001–4,000; announcement words pinned. Entry data: gender, the instrumental for means, direction chunk.
- **Use:** Buying tickets and passes, using transport apps and following announcements.
- **Pitfalls:** *jít* for travel by vehicle instead of *jet*; the instrumental of means left out.
- **Teach and prove:** announcement listening. Mastery: key facts from 4 of 5 announcements.
- **Sources:** CEFR; frequency plan [V-doc: `docs/curriculum/frequency/cs.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Use and Pitfalls lines added at the migration [I]

### `health-vocab`
- **Form:** ~50 lemmas: illness, pain, surgery, pharmacy. Band: ranks 1,001–5,000; emergency words pinned. Entry data: gender, the *bolí mě* frame (accusative experiencer).
- **Use:** Describing symptoms at the doctor's surgery and the pharmacy.
- **Pitfalls:** en, fr: the person put in the nominative with *bolet* instead of the accusative (*bolí mě* type); es, pt-BR: the dative (*mi*) calqued from *me duele*/*me dói* instead of the accusative; the verb not agreeing with the body part.
- **Teach and prove:** doctor role-play. Mastery: describe two symptoms correctly.
- **Sources:** CEFR; frequency plan [V-doc: `docs/curriculum/frequency/cs.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Use and Pitfalls lines added at the migration [I]

### `daily-routine-vocab`
- **Form:** ~40 lemmas (verbs), many reflexive. Band: ranks 1–3,000. Entry data: *se*/*si*, aspect partner, time frame.
- **Use:** Describing one's day, habits and schedule.
- **Pitfalls:** *se* or *si* dropped or swapped; perfective verbs used for routines.
- **Teach and prove:** a day described. Mastery: 8 routine verbs with the right clitic.
- **Sources:** CEFR; frequency plan [V-doc: `docs/curriculum/frequency/cs.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Use and Pitfalls lines added at the migration [I]

### `leisure-sports-vocab`
- **Form:** ~60 lemmas: sports, hiking, the cottage (*chata*, *chalupa*), going out. Band: ranks 1,001–5,000. Entry data: gender, the verb it goes with (*hrát* + accusative, *jezdit na* + locative).
- **Use:** Hobbies, sports, weekend plans and the cottage.
- **Pitfalls:** *hrát* with the wrong pattern (accusative for games, *na* with the accusative for instruments) [I]; *jezdit na* with the wrong case.
- **Teach and prove:** hobby talk. Mastery: four hobbies with correct verb frames.
- **Sources:** CEFR; frequency plan [V-doc: `docs/curriculum/frequency/cs.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Use and Pitfalls lines added at the migration [I]

### `describing-people`
- **Form:** ~50 lemmas (adjectives and nouns) for looks and character. Band: ranks 1,001–4,000. Entry data: hard/soft type, connotation tag.
- **Use:** Describing the looks and character of friends, family and public figures.
- **Pitfalls:** Agreement errors with masculine animate plurals; neutral and negative words for the same trait confused (connotation tag).
- **Teach and prove:** describe a picture. Mastery: five agreeing descriptors.
- **Sources:** CEFR; frequency plan [V-doc: `docs/curriculum/frequency/cs.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Use and Pitfalls lines added at the migration [I]

### `feelings-vocab`
- **Form:** ~40 items, many with a dative person. Band: ranks 1,001–4,000. Entry data: frame type (nominative, dative experiencer, reflexive).
- **Use:** Saying how one feels and reacting to news and events.
- **Pitfalls:** en: the person in the nominative where Czech uses the dative experiencer; reflexive verbs of feeling without *se*.
- **Teach and prove:** feeling faces. Mastery: frame correct in 8 of 10.
- **Sources:** CEFR; frequency plan [V-doc: `docs/curriculum/frequency/cs.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Use and Pitfalls lines added at the migration [I]

### `nature-and-animals-vocab`
- **Form:** ~60 lemmas. Band: ranks 1,001–5,000. Entry data: gender, animacy (animals are animate masculines), irregular plurals.
- **Use:** Trips, hiking, the countryside and children's content.
- **Pitfalls:** Animals treated as inanimate masculines in the accusative and plural.
- **Teach and prove:** picture recall. Mastery: recall with gender.
- **Sources:** CEFR; frequency plan [V-doc: `docs/curriculum/frequency/cs.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Use and Pitfalls lines added at the migration [I]

### `holidays-and-customs-vocab`
- **Form:** ~40 items: Christmas Eve and its customs, Easter, name days (*svátek*, *jmeniny*), state holidays. Band: placed by can-do, not rank; tagged so they do not distort coverage (`docs/curriculum/frequency/cs.md`). Entry data: gender, date, short cultural note.
- **Use:** Talking about holidays and name days, the greetings and foods that go with them, and the customs seen in clips.
- **Pitfalls:** en: Christmas Day expected as the main day rather than Christmas Eve [I]; *svátek* read only as a public holiday, though it also means a name day.
- **Teach and prove:** calendar and greeting-card items. Mastery: recognise and name five holidays; greet correctly for a name day.
- **Sources:** CEFR; [I]; added 9 Dec 2026 (V4); frequency plan [V-doc: `docs/curriculum/frequency/cs.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Use and Pitfalls lines added at the migration [I]

### `vedet-znat-umet`
- **Form:** *vědět* (irregular present: *vím*, *víš*, *ví*, *víme*, *víte*, *vědí*) with *že* or a question word; *znát* (*znám*, *znáš*) with the accusative; *umět* (*umím*, *umíš*) with the infinitive or a language; against *moct* (`modal-verbs`) for being able or allowed. Entry data: the verb, its object pattern (clause, accusative, infinitive) and its contrast partner.
- **Use:** Saying what one knows, whom and what one knows, and what one can do (languages, skills); asking whether someone knows a place, a person or an answer.
- **Pitfalls:** en: one verb for know, so *znát* gets a *že* clause and *vědět* a person, and *can* for a skill gives *moct* where Czech uses *umět*; hi: *jānnā* covers both a fact and a person, so *znát* and *vědět* are swapped [I]; zh-Hans: *zhīdào*, *rènshi* and *huì* line up roughly with *vědět*, *znát* and *umět*, a partial bridge [I]; fr, es, pt-BR: *savoir*/*saber* against *connaître*/*conhecer* is a partial bridge, but *savoir*/*saber* + infinitive for a skill is carried over as *vědět* + infinitive, where Czech uses *umět*; all: *moct* for skills and *umět* for permission.
- **Teach and prove:** contrast cards by object type (fact, person or place, skill), then choose-the-verb items and typed fill-blank in the right person; productive use in a Talk or Text scene about skills and acquaintances. Mastery: QA target 9 of 10 choose-the-verb items, on two days.
- **Sources:** RP A2 [I]; NA [I]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; whole entry written at the migration (domain `v-confusable-verbs`), not seen by the reviewers [I]; Pitfalls line corrected by the post-migration check (reviewer C, `reviews/cs.md`) [I]

### `vowel-length-contrasts`
- **Form:** length in endings and stems that changes the word or the case. Minimal-pair families: *-a/-á* endings, *-e/-é*, stems with *i/í*.
- **Use:** Length in endings changes case and meaning in frequent words.
- **Pitfalls:** As `vowel-length`; length dropped in endings in fast speech.
- **Teach and prove:** minimal-pair listening then reading. Mastery: 90% discrimination; correct length in read-aloud pairs. Scoring: duration ratios when available; transcript today. Full target, errors and scoring: `docs/curriculum/phonology/cs.md`.
- **Sources:** PAL [I]; PAL [I]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls from the hard-contrast notes (`docs/curriculum/phonology/cs.md`) [I]; Use and Pitfalls lines added at the migration [I]

### `consonant-clusters`
- **Form:** long initial clusters without inserted vowels. Minimal-pair families: none; cluster ladder (two to four consonants).
- **Use:** Many frequent words begin with long clusters.
- **Pitfalls:** es: an *e* inserted before *s* clusters; zh-Hans, pt-BR, hi: vowels inserted inside clusters.
- **Teach and prove:** build-up drills. Mastery: 8 of 10 cluster words read without an inserted vowel. Scoring: transcript today; epenthesis later detectable. Full target, errors and scoring: `docs/curriculum/phonology/cs.md`.
- **Sources:** PAL [I]; PAL [I]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls from the hard-contrast notes (`docs/curriculum/phonology/cs.md`) [I]; Use and Pitfalls lines added at the migration [I]

### `glottal-stop-and-linking`
- **Form:** glottal stop before vowel-initial words (Bohemian) against linking (Moravian); both accepted. Minimal-pair families: preposition + vowel-initial word.
- **Use:** Heard in every Bohemian clip before vowel-initial words; Moravian speakers link instead.
- **Pitfalls:** The Bohemian glottal stop heard as a pause or a word break; either variant marked wrong.
- **Teach and prove:** listening; no production requirement. Mastery: none counted. Scoring: feedback only. Full target, errors and scoring: `docs/curriculum/phonology/cs.md`.
- **Sources:** PAL [I]; PAL [I]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls from the hard-contrast notes (`docs/curriculum/phonology/cs.md`) [I]; Use and Pitfalls lines added at the migration [I]

### `everyday-connectors`
- **Form:** *a*, *ale*, *nebo*, *protože*, *když*, *pak*, *potom*.
- **Use:** joining simple sentences in speech and short writing. Register: neutral.
- **Pitfalls:** *a* used for contrast; *protože* and *když* confused; the comma before subordinators left out.
- **Teach and prove:** Mastery: a 5-sentence text with three connectors.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `invitations-and-arrangements`
- **Form:** negative questions (*nechceš?*), the future *půjdeme?*, *bohužel* with a reason.
- **Use:** invitations, accepting, declining, setting time and place. Register: *ty* with friends, *vy* with colleagues.
- **Pitfalls:** A refusal without a reason (sounds blunt); *ty* and *vy* mixed in one invitation.
- **Teach and prove:** Mastery: complete an arrangement with a decline and a counter-offer.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `online-transactions`
- **Form:** form labels, confirmation words, *objednávka*, *rezervace*.
- **Use:** booking, ordering, registering online. Register: written standard.
- **Pitfalls:** Informal forms in booking messages; form labels misread.
- **Teach and prove:** Mastery: complete a booking flow and understand its confirmation.
- **Sources:** CEFR (as French D9); CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `relaying-the-main-point`
- **Form:** *píše*, *říká* + *že*.
- **Use:** passing on a notice, message or announcement. Register: neutral.
- **Pitfalls:** The comma before *že* dropped; the reporting verb in the wrong person.
- **Teach and prove:** Mastery: main point of 4 of 5 notices relayed.
- **Sources:** CEFR (as French D9); CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `group-task-language`
- **Form:** *pojďme*, *můžeme*, *co myslíš/myslíte*, *souhlasím*.
- **Use:** small group tasks. Register: *ty*/*vy* by group.
- **Pitfalls:** *pojďme* with the wrong verb form; *ty* and *vy* mixed in a group.
- **Teach and prove:** Mastery: propose, ask opinion and assign one task in a role-play.
- **Sources:** CEFR (as French D9); CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `telling-what-you-did`
- **Form:** past *-l* forms, aspect per event, *pak*, *potom*.
- **Use:** the weekend, a trip, work. Register: neutral.
- **Pitfalls:** One aspect for every event; past *-l* forms without gender agreement.
- **Teach and prove:** Mastery: 5 past events with correct aspect in 4.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `polite-requests`
- **Form:** *prosím vás*, the conditional (`conditional-polite`), the conditional of *vadit* with dative *vám*.
- **Use:** asking strangers, offices, service. Register: the imperative alone is blunt with strangers.
- **Pitfalls:** A bare imperative to strangers; the conditional without the polite *vy* form; *vadit* with the wrong case.
- **Teach and prove:** Mastery: 4 of 5 requests in the conditional to strangers.
- **Sources:** CEFR; [I]; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `informal-messages`
- **Form:** Common Czech spellings, diacritics often omitted, abbreviations (*jj*, *nn*, *dik*) [I].
- **Use:** chat with friends. Register: never in formal emails.
- **Pitfalls:** Informal spellings in emails; abbreviations with strangers.
- **Teach and prove:** Mastery: reply to 5 chat messages naturally; formal tasks unaffected.
- **Sources:** CEFR; [I]; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `titles-and-address`
- **Form:** *pane* or *paní* + title in the vocative; academic abbreviations (*Ing.*, *Mgr.*, *MUDr.*, *PhDr.*); *slečna* dated; female surnames in *-ová* (and *-á* from adjectival surnames), and first names and surnames declined in every case on forms and in letters; the *vy* + singular *-l* form and adjective to one person (from `tykani-vs-vykani`).
- **Use:** offices, doctors, universities, letters. Register: titles used in address far more than in English-speaking countries; female titles in *-ka*.
- **Pitfalls:** Titles left out where expected; surnames left undeclined; *-ová* surnames dropped or treated as masculine.
- **Teach and prove:** Mastery: correct address for 8 of 10 title cards; the mixed agreement typed in 4 of 5 items; a surname given in the right case in 4 of 5 form items.
- **Sources:** RP A2 [I]; [I]; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

---

## B1

### `conditional-full`
- **Form:** *-l* form + *bych*, *bys*, *by*, *bychom* (spoken *bysme*), *byste*, *by*; *byl bych* is the present conditional of *být*; the past conditional, *byl*/*byla bych* + the *-l* form of the main verb, recognised here (produced in `past-conditional-and-concession`).
- **Use:** hypotheses, wishes, advice (*měl bys*), politeness.
- **Pitfalls:** all: *bysme* in formal writing; en: *by* placed by the verb, not in second position; all: the past conditional built without the second *-l* form.
- **Teach and prove:** full paradigm with clitic placement; advice and wish prompts. Mastery: 8 of 10 correct forms and placements.
- **Sources:** RP B1 [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `if-clauses-kdyby-jestli`
- **Form:** *jestli*/*když* + indicative (real); *kdybych*, *kdybys*, *kdyby*, *kdybychom* (spoken *kdybysme*, same register note as *bysme*), *kdybyste* + *-l* (unreal), main clause in the conditional.
- **Use:** real against unreal conditions; *kdyby* already contains *by*.
- **Pitfalls:** all: *kdyby bych* doubling; en: future after *jestli* missing when the meaning is future.
- **Teach and prove:** real/unreal sorting; tile building. Mastery: 8 of 10 correct conditionals.
- **Sources:** RP B1 [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `aby-clauses`
- **Form:** *abych*, *abys*, *aby*, *abychom*, *abyste* + *-l* form.
- **Use:** purpose, wishes and indirect requests after *chtít*, *říct*, *prosit*.
- **Pitfalls:** es, pt-BR, fr: indicative or infinitive (subjunctive transfer partly helps); en: infinitive after *chtít* with a different subject.
- **Teach and prove:** "want someone to" prompts. Mastery: typed *aby* form with the right person and *-l* form in 8 of 10 fill-blank items, on two days, plus one Text-scene request.
- **Sources:** RP B1 [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `plural-declension-full`
- **Form:** all plural cases of nouns and adjectives: *-ů*, *-ům*, *-ech*/*-ích*/*-ách*, *-y*/*-mi*; adjectives *-ých*, *-ým*, *-ými*.
- **Use:** writing requires them; speech merges many (Common Czech *-ma*, *-ejch*).
- **Pitfalls:** all: spoken *-ma* in writing; all: locative plural endings chosen by gender wrongly.
- **Teach and prove:** grids, then writing tasks; spoken forms shown beside. Mastery: 80% correct in a 20-item written set.
- **Sources:** RP B1 [I]; SH [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `reflexive-passive-and-byt`
- **Form:** *se* + 3rd person; *být* + passive participle agreeing with the subject.
- **Use:** reflexive passive for general and impersonal statements (signs, recipes); *být* passive in news and formal writing.
- **Pitfalls:** en: *být* passive overused in speech; all: agreement of the participle.
- **Teach and prove:** sign and recipe reading; transform tasks. Mastery: 8 of 10 correct.
- **Sources:** RP B1 [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `passive-participles`
- **Form:** *-n*/*-en*/*-t* long (*-ný*, *-tý*) and short (*-n*, *-na*, *-no*) forms.
- **Use:** short forms on notices and in the *být* passive; long forms as adjectives.
- **Pitfalls:** all: long form after *být* in formal writing (short is standard there [I]).
- **Teach and prove:** sign reading; formation from frequent verbs. Mastery: recognition 9 of 10; production 7 of 10.
- **Sources:** RP B1 [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `aspect-in-narrative-and-commands`
- **Form:** perfective for sequence events, imperfective for background; imperfective in negative commands; perfective in positive one-off commands.
- **Use:** narrative grounding and politeness of commands.
- **Pitfalls:** all: perfective negative imperative (sounds like a warning); en: imperfective for every narrative event.
- **Teach and prove:** story timeline tasks; command pairs. Mastery: correct aspect in 8 of 10 narrative and command items.
- **Sources:** RP B1 [I]; NA [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `prefixed-verbs-meaning`
- **Form:** prefixes *na-*, *po-*, *pře-*, *při-*, *vy-*, *za-*, *od-*, *do-*, *roz-*, *s-*/*z-*, *u-*, *v-*, *pod-*.
- **Use:** prefixes both perfectivise and add meaning; secondary imperfectives in *-ovat*/*-ávat*.
- **Pitfalls:** all: assuming every prefix is "empty".
- **Teach and prove:** prefix wheels with one root at a time. Mastery: meaning of 8 of 10 new prefixed verbs inferred (recognition), and the right prefixed verb typed for a described action in 4 of 5 items (recall and productive use) (review B3).
- **Sources:** PMČ [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `indefinite-and-negative-pronouns`
- **Form:** *ně-* series, *-koli*/*-koliv* series, *ni-* series; the bookish *-si* series (*kdosi*, *cosi*, *jakýsi*) recognised in writing; spoken Common Czech *nějakej* for *nějaký*; *leda-* (*ledaco*, *ledakdo*) recognised.
- **Use:** someone, anyone at all, no one; *-koli* for free choice.
- **Pitfalls:** en: *ně-* for "anyone" in negatives (needs *ni-*); all: *-koli* overused.
- **Teach and prove:** grid of series; context choice. Mastery: choice items for recognition, then the right pronoun typed in 8 of 10 negative and free-choice contexts on a later day.
- **Sources:** RP B1 [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `indirect-speech-and-questions`
- **Form:** *že* + original tense; *jestli* (speech) and *zda*/*zdali* (writing) for yes/no; question word for others.
- **Use:** no backshift; person shifts only.
- **Pitfalls:** en, fr, es, pt-BR: backshifting tense; all: *že* plus a question word.
- **Teach and prove:** report tasks. Mastery: 8 of 10 without backshift.
- **Sources:** RP B1 [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `verbal-nouns-ni`
- **Form:** *-ní*/*-tí* from the passive stem; neuter soft declension.
- **Use:** activities, processes, signs and forms.
- **Pitfalls:** all: formation from the infinitive stem; all: hard endings.
- **Teach and prove:** formation from 20 verbs; notice reading. Mastery: 8 of 10 formed.
- **Sources:** PMČ [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `connector-adverbs`
- **Form:** *proto*, *tedy*, *totiž*, *přesto*, *však*, *sice … ale*.
- **Use:** cohesion; *totiž* and *však* are second-position.
- **Pitfalls:** all: *totiž* placed first; en: *však* as clause-initial "but".
- **Teach and prove:** paragraph joining. Mastery: 4 connectors used correctly in a 100-word text.
- **Sources:** RP B1 [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `word-order-and-emphasis`
- **Form:** theme first, rheme last; clitics second; marked orders for contrast.
- **Use:** new information at the end; fronting for contrast.
- **Pitfalls:** en: SVO kept regardless of information; all: clitics moved with the verb.
- **Teach and prove:** answer-to-question ordering tasks. Mastery: 8 of 10 natural orders.
- **Sources:** PMČ [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `reflexive-svuj`
- **Form:** *svůj*, *svá*/*svoje*, *své*/*svoje*, declined like *můj*.
- **Use:** refers back to the subject; *jeho*/*její* then means someone else.
- **Pitfalls:** all learners: *můj* for the subject's own in 3rd-person clauses; en: *jeho* ambiguity missed.
- **Teach and prove:** picture pairs (own against other's). Mastery: picture choice for recognition, then *svůj* or *jeho*/*její* typed in 8 of 10 third-person items on a later day.
- **Sources:** RP B1 [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `verb-government`
- **Form:** verb + case or preposition as one unit: *čekat na* + acc., *bát se* + gen., *zeptat se* + gen., *věřit* + dat., *starat se o* + acc.
- **Use:** lexical; cannot be guessed from English.
- **Pitfalls:** en, fr, es: calqued prepositions.
- **Teach and prove:** verb cards carry their government. Mastery: the preposition and case typed after 16 of 20 verbs, on two days, plus one Text-scene use.
- **Sources:** RP B1 [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `relative-jenz-recognition`
- **Form:** *jenž*, *jež*, *jehož*, *jemuž*, *nějž* and others.
- **Use:** formal relative in writing and news; recognition only.
- **Pitfalls:** reading *jež* as a conjunction.
- **Teach and prove:** reading items only; recognition-only. Mastery: antecedent identified in 8 of 10 reading items.
- **Sources:** PMČ [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `i-y-spelling`
- **Form:** hard consonants + *y*, soft + *i*, ambiguous (*b, f, l, m, p, s, v, z*) by listed words; *-i*/*-y* in plural and past agreement.
- **Use:** spelling only (same sound); marked hard by natives.
- **Pitfalls:** all: past-tense *-li*/*-ly* agreement; listed words.
- **Teach and prove:** rule cards and short dictations. Mastery: 27 of 30 typed words correct in a dictation, on two days. Before B1 (review B5): stem *i*/*y* errors are flagged with a note, not marked wrong; the *-i*/*-y* of the past tense and of the nominative plural is graded from A1 with those concepts. From here the listed words and the ambiguous consonants are graded in formal tasks.
- **Sources:** ÚJČ [I]; PČP [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `two-way-prepositions`
- **Form:** *na* + locative (where) or accusative (where to); *před*, *za*, *nad*, *pod*, *mezi* + instrumental (where) or accusative (where to); *v* is location-only (direction into a place is *do* + genitive, `motion-to-places`; *v* + accusative only in time and abstract uses). Posture pairs of state and change: *sedět*/*sednout si*, *ležet*/*lehnout si*, *stát*/*stoupnout si*.
- **Use:** location against motion towards with the same preposition; the state verb takes the location case, the change verb the direction case.
- **Pitfalls:** all: instrumental with motion verbs; all: *v* + accusative for "into" (needs *do*); all: *sedět* for "sit down"; en: no case change.
- **Teach and prove:** motion/position picture pairs. Mastery: picture choice for recognition, then the case form typed in 8 of 10 location/direction pairs on a later day, plus one posture pair in a Text scene.
- **Sources:** RP B1 [I]; added 9 Dec 2026 (G15); PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `time-clauses-nez-dokud`
- **Form:** *než*, *dokud*, *dokud ne*, *zatímco*, *jakmile*, *sotva*, *až* + future.
- **Use:** before, as long as, until, while, as soon as; perfective usual after *než* and *jakmile*.
- **Pitfalls:** en: *dokud* without *ne* for "until"; all: *když* for future "as soon as".
- **Teach and prove:** timeline items; aspect choice. Mastery: conjunction and aspect typed in 8 of 10 timeline items, on two days.
- **Sources:** RP B1 [I]; added 9 Dec 2026 (G18); PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `reflexive-sebe-and-reciprocals`
- **Form:** *sebe*/*se*, *sobě*/*si*, *sebou*; reciprocal *se*, *si* with *navzájem*.
- **Use:** self-reference in all cases; each other.
- **Pitfalls:** all: personal pronoun for the subject's self; en: reciprocal *se* misread as reflexive.
- **Teach and prove:** pronoun choice items. Mastery: choice items for recognition, then the form of *sebe* typed in 8 of 10 prepositional items on a later day.
- **Sources:** PMČ [I]; added 9 Dec 2026 (G3, G22); PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `causation-nechat-dat`
- **Form:** *nechat* (*si*) + infinitive; *dát* (*si*) + infinitive.
- **Use:** having something done by others; letting something happen.
- **Pitfalls:** en: *mít* calque of "have something done"; all: *si* omitted.
- **Teach and prove:** service situations (hair, repairs). Mastery: 4 of 5.
- **Sources:** PMČ [I]; added 9 Dec 2026 (G22); PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `impersonal-modal-predicates`
- **Form:** *je třeba*, *je potřeba*, *je nutné*, *je možné*, *lze*, *dá se*, *nedá se*.
- **Use:** general necessity and possibility; *dá se* very frequent in speech, *lze* written.
- **Pitfalls:** en: personal subject added; all: *lze* in casual speech.
- **Teach and prove:** notice and instruction reading; register choice. Mastery: register choice for recognition, then the frame typed in 8 of 10 items (the dative person where needed), plus one Text-scene use of *dá se*.
- **Sources:** RP B1 [I]; added 9 Dec 2026 (G12); PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `work-and-study-vocab`
- **Form:** ~120 lemmas: workplaces, schooling, applications, meetings. Band: ranks 2,001–5,000. Entry data: gender, collocating verbs, formal/informal tag.
- **Use:** Job applications, workplace talk, school and university.
- **Pitfalls:** Formal and informal words mixed in applications; English loans where formal Czech expects a Czech word.
- **Teach and prove:** CV and meeting tasks. Mastery: 20 sampled lemmas recognised, then typed from a definition or picture prompt in the right form on a later day (16 of 20).
- **Sources:** CEFR; frequency plan [V-doc: `docs/curriculum/frequency/cs.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Use and Pitfalls lines added at the migration [I]

### `technology-internet-vocab`
- **Form:** ~100 lemmas; many English loans with Czech endings. Band: ranks 2,001–6,000; pool captions as a check. Entry data: loan flag, gender assigned by Czech ending, Czech-root alternative if any.
- **Use:** Devices, apps, social media and support chats.
- **Pitfalls:** Loans left uninflected; the gender of a loan guessed from English rather than from its Czech ending.
- **Teach and prove:** app instructions. Mastery: recall and correct inflection of loans.
- **Sources:** CEFR; frequency plan [V-doc: `docs/curriculum/frequency/cs.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Use and Pitfalls lines added at the migration [I]

### `housing-vocab`
- **Form:** ~80 lemmas: renting, panel blocks, bills, repairs. Band: ranks 2,001–6,000. Entry data: gender, abbreviations from listings (*2+kk*), locative chunk.
- **Use:** Renting, flat listings, bills, landlords and repairs.
- **Pitfalls:** Listing abbreviations (*2+kk*) misread; *v* against *na* with buildings and floors.
- **Teach and prove:** listing reading. Mastery: understand a flat listing.
- **Sources:** CEFR; frequency plan [V-doc: `docs/curriculum/frequency/cs.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Use and Pitfalls lines added at the migration [I]

### `everyday-admin-vocab`
- **Form:** ~80 lemmas: offices, forms, residence, birth number. Band: ranks 2,001–8,000; can-do placed. Entry data: gender, formal register tag.
- **Use:** Offices, forms, residence and registration.
- **Pitfalls:** Informal words in forms and letters; identity and residence terms confused.
- **Teach and prove:** form reading. Mastery: complete a residence-style form.
- **Sources:** CEFR; [I]; frequency plan [V-doc: `docs/curriculum/frequency/cs.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Use and Pitfalls lines added at the migration [I]

### `false-friends`
- **Form:** ~40 pairs per native language. Band: n/a (contrast set). Entry data: misleading partner by native language, real meaning.
- **Use:** Avoiding misunderstandings in every topic; each pair is tagged by the native language it misleads.
- **Pitfalls:** The false friend itself, by native language (each pair carries its tag).
- **Teach and prove:** contrast items. Mastery: 9 of 10.
- **Sources:** CEFR; frequency plan [V-doc: `docs/curriculum/frequency/cs.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Use and Pitfalls lines added at the migration [I]

### `everyday-slang-and-loans`
- **Form:** ~60 colloquial words from vlogs. Band: pool-caption rank (`docs/curriculum/frequency/cs.md`), not the written list. Entry data: register tag, standard equivalent.
- **Use:** Following vlogs and chat, and casual talk with friends.
- **Pitfalls:** Slang used with strangers or in writing; loans pronounced as in English.
- **Teach and prove:** clip-based recognition. Mastery: recognition 9 of 10, then typed recall of the neutral items (offensive ones excluded) in an informal context, 8 of 10 (review B3).
- **Sources:** SH [I]; frequency *(judgement)*; frequency plan [V-doc: `docs/curriculum/frequency/cs.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Use and Pitfalls lines added at the migration [I]

### `connected-speech-reductions`
- **Form:** fast-speech reductions of frequent words and greetings. Minimal-pair families: full against reduced forms of fillers.
- **Use:** Fast speech in clips, especially greetings and particles.
- **Pitfalls:** Reduced forms not recognised at speed; reduced forms produced in careful speech.
- **Teach and prove:** slowed/normal clip pairs. Mastery: recognition 8 of 10. Scoring: recognition only; never required. Full target, errors and scoring: `docs/curriculum/phonology/cs.md`.
- **Sources:** PAL [I]; ORT [I]; PAL [I]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls from the hard-contrast notes (`docs/curriculum/phonology/cs.md`) [I]; Use and Pitfalls lines added at the migration [I]

### `intonation-patterns`
- **Form:** statement fall, question rise, list, surprise and polite melodies. Minimal-pair families: same words, different melody.
- **Use:** Statements, questions, lists and attitudes in every conversation.
- **Pitfalls:** zh-Hans: pitch used to mark words; en: the Bohemian rise-fall misheard as surprise.
- **Teach and prove:** listening discrimination. Mastery: 8 of 10. Scoring: feedback only. Full target, errors and scoring: `docs/curriculum/phonology/cs.md`.
- **Sources:** PAL [I]; PAL [I]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls from the hard-contrast notes (`docs/curriculum/phonology/cs.md`) [I]; Use and Pitfalls lines added at the migration [I]

### `assimilation-across-words`
- **Form:** voicing across word boundaries, prepositions *v*, *s*, *z*, *k*. Minimal-pair families: preposition + voiced/voiceless onset.
- **Use:** At every word boundary in normal speech, above all with the one-letter prepositions.
- **Pitfalls:** *v*, *s*, *z*, *k* said as spelt, separated from the next word; en: no voicing across words.
- **Teach and prove:** listening then shadowing. Mastery: none counted *(judgement)*. Scoring: feedback; transcript cannot show it. Full target, errors and scoring: `docs/curriculum/phonology/cs.md`.
- **Sources:** PAL [I]; PAL [I]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls from the hard-contrast notes (`docs/curriculum/phonology/cs.md`) [I]; Use and Pitfalls lines added at the migration [I]

### `discourse-particles`
- **Form:** *no*, *jako*, *prostě*, *vlastně*, *teda*, *hele*, *jo*, *fakt*, the tag *že jo*; persuasive *přece*, *vždyť*, softening *snad*.
- **Use:** everyday talk. Register: spoken; *jako* overuse marked in formal talk.
- **Pitfalls:** *jako* overused; particles translated literally; *přece* and *vždyť* sounding reproachful in the wrong tone.
- **Teach and prove:** Mastery: function identified in 8 of 10 clip items; two particles used naturally.
- **Sources:** SH [I]; ORT [I]; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `spoken-fillers`
- **Form:** *ehm*, *no*, *jako*, *prostě*.
- **Use:** holding the floor. Register: spoken only.
- **Pitfalls:** English fillers carried over; *jako* overused in formal talk.
- **Teach and prove:** Mastery: fillers used in a 1-minute monologue instead of silence.
- **Sources:** CEFR; [I]; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `idioms`
- **Form:** ~60 frequent idioms, taught by meaning and register.
- **Use:** everyday speech. Register: tagged neutral/informal.
- **Pitfalls:** Literal translation; informal idioms in formal tasks.
- **Teach and prove:** Mastery: meaning of 8 of 10 in context.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `sequencing-a-story`
- **Form:** *nejdřív*, *pak*, *potom*, *nakonec*, *mezitím*.
- **Use:** stories, plots. Register: neutral.
- **Pitfalls:** Aspect not matched to the sequence of events; *pak* overused.
- **Teach and prove:** Mastery: a 6-event story with sequencers and aspect.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `expressing-opinion`
- **Form:** *myslím, že*; *podle mě*; *mám pocit, že*.
- **Use:** discussions, posts. Register: neutral.
- **Pitfalls:** The comma before *že* dropped; *podle* without the genitive.
- **Teach and prove:** Mastery: opinion with a reason, and a question back.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `cause-and-consequence`
- **Form:** *protože*, *proto*, *takže*, *totiž*.
- **Use:** explaining. Register: neutral.
- **Pitfalls:** *protože* and *proto* confused; *totiž* put first in its clause.
- **Teach and prove:** Mastery: 4 correct cause/result links.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `complaints-and-problems`
- **Form:** conditional requests, *bohužel*, *nefunguje*.
- **Use:** shop, office, flat. Register: *vy*, polite.
- **Pitfalls:** Blunt imperatives; *ty* with staff.
- **Teach and prove:** Mastery: a complaint role-play with a requested solution.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `hopes-plans-ambitions`
- **Form:** future, conditional, *chtěl bych*, *doufám, že*.
- **Use:** plans. Register: neutral.
- **Pitfalls:** *chtěl bych* without gender agreement; the future of a perfective verb formed with *budu*.
- **Teach and prove:** Mastery: three plans and one hope.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `online-comments-and-replies`
- **Form:** reactions, agreement, questions.
- **Use:** social media, forums. Register: informal online.
- **Pitfalls:** A tone too formal or too blunt for the platform.
- **Teach and prove:** Mastery: three appropriate replies.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `summarising-a-short-text`
- **Form:** impersonal *psát se*, *hlavní*, *podle* + genitive.
- **Use:** relaying a text. Register: neutral.
- **Pitfalls:** Whole sentences copied; *podle* with the wrong case.
- **Teach and prove:** Mastery: 3-sentence summary with the main points.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `checking-understanding`
- **Form:** the map's clarification frame (*jestli* with *rozumět*); *myslet tím*; repeating back a number or date.
- **Use:** clarifying. Register: neutral.
- **Pitfalls:** Direct question order kept after *jestli*; a bare *co?* to strangers (blunt).
- **Teach and prove:** Mastery: two clarifications in a role-play.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `informal-go-between`
- **Form:** *říká, že*; *ptá se, jestli*.
- **Use:** relaying between people. Register: informal.
- **Pitfalls:** Tense shifted back as in English; *jestli* dropped in reported yes/no questions.
- **Teach and prove:** Mastery: relay a 4-point exchange.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `formal-register`
- **Form:** *Vážený pane*, *Vážená paní* + vocative, *S pozdravem*, capitalised *Vy* in letters.
- **Use:** formal letters and emails. Register: no Common Czech; diacritics required.
- **Pitfalls:** Common Czech or missing diacritics in letters; the salutation not in the vocative.
- **Teach and prove:** Mastery: a formal email with correct openings and closings.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `spoken-vs-written-czech`
- **Form:** standard, colloquial standard, Common Czech, with markers per layer. *Hovorová čeština* is a codified label; linguists also describe the everyday spoken continuum (*běžně mluvená čeština*) between the standard and Common Czech; the three layers are a teaching simplification *(judgement)*.
- **Use:** choosing a layer. Register: writing keeps the standard; formal speech close to it.
- **Pitfalls:** Common Czech in written tasks; strictly written forms in casual chat, which sound stiff.
- **Teach and prove:** Mastery: convert 5 Common Czech forms to standard; identify layers in clips.
- **Sources:** SH [I]; NES [I]; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `indirect-politeness`
- **Form:** conditional, *asi*, *možná*, diminutives in requests.
- **Use:** softening requests and refusals. Register: neutral to formal.
- **Pitfalls:** Requests too direct; diminutives overused.
- **Teach and prove:** Mastery: soften 4 of 5 blunt requests.
- **Sources:** [I]; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

---

## B2

### `passive-and-nominal-style`
- **Form:** *být* passive, reflexive passive, verbal nouns, genitive chains, *-ní* + genitive.
- **Use:** news, reports, administration; impersonal and dense.
- **Pitfalls:** all: personal active style in reports (fine but informal); all: genitive chains with wrong case.
- **Teach and prove:** active-to-nominal rewriting; reading news. Mastery: rewrite 4 of 5 sentences in nominal style (learner-written, not shown).
- **Sources:** PMČ [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `adjectival-participles`
- **Form:** present active *-oucí*, *-ící*; past active *-vší* (recognised); long participial phrases before the noun.
- **Use:** written style; compresses relative clauses.
- **Pitfalls:** all: wrong stem (*-oucí* versus *-ící* by verb class).
- **Teach and prove:** relative-clause-to-participle transformation; reading. Mastery: recognition 9 of 10; formation 7 of 10.
- **Sources:** PMČ [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `past-conditional-and-concession`
- **Form:** past conditional *byl*/*byla bych* + the *-l* form of the main verb (in speech often the present conditional with a past adverb, accepted); *přestože*, *i když*, *ačkoli*/*ačkoliv*, *byť*.
- **Use:** regret, counterfactuals; concessions, *byť* formal.
- **Pitfalls:** all: the past conditional built without the second *-l* form, or used for present hypotheses; all: *byť* in speech.
- **Teach and prove:** regret prompts; concession joining. Mastery: 8 of 10.
- **Sources:** RP B2 [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `prefix-figurative-meanings`
- **Form:** prefix + *se* combinations meaning "to one's fill" or "enough" (*na-* … *se*, *vy-* … *se*), figurative prefixed verbs.
- **Use:** idiomatic and very frequent in speech.
- **Pitfalls:** all: literal reading of the prefix.
- **Teach and prove:** meaning-inference items. Mastery: 8 of 10.
- **Sources:** PMČ [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `word-formation`
- **Form:** suffixes *-ost*, *-tel*, *-ník*, *-ský*, *-ový*, *-ka*; prefixes *ne-*, *pra-*, *před-*, *nad-*.
- **Use:** decoding and building words.
- **Pitfalls:** all: *-ský* against *-ový* chosen wrongly.
- **Teach and prove:** word families. Mastery: meaning of 8 of 10 derived words inferred (recognition), and the derived form typed from a known base in 4 of 5 items (recall and productive use) (review B3).
- **Sources:** PMČ [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `irregular-and-mixed-nouns`
- **Form:** *oko/oči*, *ucho/uši*, *ruka/ruce*, *dítě/děti*, *člověk/lidé*, *-ě/-ete* neuters (*kuře*), masculine *-ce* (*soudce*), loans in *-um*, *-ie*; old dual *-ma* in *očima*, *rukama*.
- **Use:** frequent exceptions; the dual instrumental is standard for body parts.
- **Pitfalls:** all: regular endings on these nouns.
- **Teach and prove:** paradigm cards for each. Mastery: 80% correct in 20 items.
- **Sources:** RP B2 [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `correlative-structures`
- **Form:** *to, co*; *ten, kdo*; *tam, kde*; *tak, aby*; *to, že* in all cases.
- **Use:** heading a clause with a case-marked *to* when a verb or preposition needs it.
- **Pitfalls:** en: omitting the case-marked *to* after a preposition.
- **Teach and prove:** joining with prepositions. Mastery: the case-marked *to* typed in 8 of 10 joining items, on two days.
- **Sources:** PMČ [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `iterative-verbs-and-aspect-nuance`
- **Form:** *-va-* iteratives (*chodívat*, *dělávat*); resultative *mít* + passive participle.
- **Use:** habitual past nuance, "used to"; finer aspect choices (general-factual imperfective).
- **Pitfalls:** all: iteratives overused; en: perfective in general-factual questions.
- **Teach and prove:** recognition in narrative; contrast items. Mastery: 7 of 10.
- **Sources:** PMČ [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `reported-speech-pry`
- **Form:** *prý*, *údajně*, *prý že*; reporting verbs *tvrdit*, *uvádět*, *popírat*.
- **Use:** hearsay and distance; *prý* is a sentence particle, free in position (often clause-initial or after the first constituent), not a clitic.
- **Pitfalls:** en: *prý* with a first-person source; all: *prý* added to a reporting verb redundantly in writing; en: neutral *říkat* for every report.
- **Teach and prove:** news reporting tasks. Mastery: correct use in 4 of 5.
- **Sources:** PMČ [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `clitic-cluster-order`
- **Form:** auxiliaries (*bych*, *jsem*) → reflexive (*se*, *si*) → dative → accusative; 2sg contractions *-s* (*byls*, *ses*, *sis*) replace *jsi* in the cluster.
- **Use:** fixed cluster order in second position.
- **Pitfalls:** all: dative and accusative swapped; *se* before *bych*.
- **Teach and prove:** cluster tiles. Mastery: 8 of 10 correct clusters.
- **Sources:** PMČ [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `numeral-declension`
- **Form:** *dvou*, *dvěma*, *tří*, *třem*, *třemi*, *čtyř*, *pěti*; compound numerals.
- **Use:** numbers after prepositions, in writing and read aloud.
- **Pitfalls:** all: nominative numerals after prepositions.
- **Teach and prove:** read-aloud of figures in texts (feedback only). Mastery: the numeral typed in the right case after 8 of 10 prepositions, on two days.
- **Sources:** PMČ [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `news-and-media-vocab`
- **Form:** ~150 lemmas. Band: ranks 3,001–8,000 of the written list (`docs/curriculum/frequency/cs.md`). Entry data: gender, collocations, register tag.
- **Use:** Following news broadcasts, articles and media reports.
- **Pitfalls:** Collocations translated word for word; register tags ignored.
- **Teach and prove:** news listening. Mastery: gist and key facts.
- **Sources:** CEFR; frequency plan [V-doc: `docs/curriculum/frequency/cs.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Use and Pitfalls lines added at the migration [I]

### `society-politics-vocab`
- **Form:** ~150 lemmas: government, parliament, regions, elections. Band: ranks 3,001–8,000. Entry data: gender, Czech institution names.
- **Use:** Following public debate, elections and regional affairs.
- **Pitfalls:** Czech institutions mapped one to one onto another country's institutions.
- **Teach and prove:** news reading. Mastery: 20 sampled lemmas recognised, then typed from a definition prompt in the right form on a later day (16 of 20).
- **Sources:** CEFR; frequency plan [V-doc: `docs/curriculum/frequency/cs.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Use and Pitfalls lines added at the migration [I]

### `business-and-economy-vocab`
- **Form:** ~150 lemmas. Band: ranks 3,001–8,000. Entry data: gender, collocations.
- **Use:** Work, companies, prices and the economy in news and meetings.
- **Pitfalls:** Collocations calqued from English.
- **Teach and prove:** business news. Mastery: 20 sampled lemmas recognised, then typed from a definition prompt in the right form on a later day (16 of 20).
- **Sources:** CEFR; frequency plan [V-doc: `docs/curriculum/frequency/cs.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Use and Pitfalls lines added at the migration [I]

### `science-environment-vocab`
- **Form:** ~120 lemmas. Band: ranks 3,001–9,000. Entry data: gender, Latin/Greek cognate flag.
- **Use:** News, explainers and documentaries on science and climate.
- **Pitfalls:** Latin and Greek cognates given English stress or vowel length.
- **Teach and prove:** explainer clips. Mastery: 20 sampled lemmas recognised, then typed from a definition prompt in the right form on a later day (16 of 20).
- **Sources:** CEFR; frequency plan [V-doc: `docs/curriculum/frequency/cs.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Use and Pitfalls lines added at the migration [I]

### `arts-culture-vocab`
- **Form:** ~120 lemmas, including Czech animation and film traditions. Band: ranks 3,001–9,000. Entry data: gender, culture note.
- **Use:** Talking about films, books, music, theatre and animation.
- **Pitfalls:** Titles and names left undeclined.
- **Teach and prove:** review reading. Mastery: 20 sampled lemmas recognised, then typed from a definition prompt in the right form on a later day (16 of 20).
- **Sources:** CEFR; frequency plan [V-doc: `docs/curriculum/frequency/cs.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Use and Pitfalls lines added at the migration [I]

### `word-building`
- **Form:** strategies: root families, prefixes, suffixes, guessing; no lemma target of its own (it serves the frequency band). Band: n/a. Entry data: root family links in the lexicon.
- **Use:** Guessing and building unknown words from roots and affixes in reading and listening.
- **Pitfalls:** A suffix over-applied; prefixes read as aspect markers only, missing the change of meaning.
- **Teach and prove:** guess-the-meaning items. Mastery: 7 of 10 unknown words guessed.
- **Sources:** CEFR; frequency plan [V-doc: `docs/curriculum/frequency/cs.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Use and Pitfalls lines added at the migration [I]

### `moravian-and-bohemian-speech`
- **Form:** Moravian vowel length and *ý* kept, melody; Bohemian *ej*, glottal stop. Minimal-pair families: none; regional clip pairs.
- **Use:** Following speakers from both regions in clips and national media.
- **Pitfalls:** Moravian speech heard as non-standard or wrong; one region taken as the real Czech.
- **Teach and prove:** tagged regional clips. Mastery: region identified in 7 of 10. Scoring: recognition only; never marked wrong. Full target, errors and scoring: `docs/curriculum/phonology/cs.md`.
- **Sources:** PAL [I]; NES [I]; PAL [I]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls from the hard-contrast notes (`docs/curriculum/phonology/cs.md`) [I]; Use and Pitfalls lines added at the migration [I]

### `reading-aloud-standard`
- **Form:** standard length, assimilation and stress in read text. Minimal-pair families: length in endings.
- **Use:** Reading news or a formal text aloud.
- **Pitfalls:** Common Czech sounds in formal reading; length dropped.
- **Teach and prove:** news paragraphs read aloud. Mastery: 95% word accuracy on a 100-word text. Scoring: transcript match plus length feedback. Full target, errors and scoring: `docs/curriculum/phonology/cs.md`.
- **Sources:** PAL [I]; PAL [I]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls from the hard-contrast notes (`docs/curriculum/phonology/cs.md`) [I]; Use and Pitfalls lines added at the migration [I]

### `argument-connectors`
- **Form:** *jednak … jednak*, *navíc*, *nicméně*, *z toho vyplývá*.
- **Use:** arguments. Register: written and formal spoken.
- **Pitfalls:** *jednak … jednak* used halfway; *nicméně* in casual talk.
- **Teach and prove:** Mastery: 4 connectors in a 200-word argument.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `concession-and-opposition`
- **Form:** *sice … ale*, *přestože*, *na druhou stranu*.
- **Use:** debates. Register: neutral.
- **Pitfalls:** *sice* without *ale*; a concession not followed by the counter-point.
- **Teach and prove:** Mastery: concede and counter in a role-play.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `facilitating-a-discussion`
- **Form:** inviting views, summarising.
- **Use:** groups. Register: *vy* with mixed groups.
- **Pitfalls:** *ty* and *vy* mixed in mixed groups; interrupting without a frame.
- **Teach and prove:** Mastery: run a 5-minute discussion task.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `hedging-and-nuance`
- **Form:** *asi*, *pravděpodobně*, *do jisté míry*, conditional.
- **Use:** claims. Register: neutral to formal.
- **Pitfalls:** Over-hedging; *asi* read only as about.
- **Teach and prove:** Mastery: hedge 4 of 5 claims.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `online-collaboration`
- **Form:** linking contributions, polite disagreement in writing.
- **Use:** shared documents, chats. Register: semi-formal online.
- **Pitfalls:** Blunt disagreement in writing; an informal tone in work channels.
- **Teach and prove:** Mastery: a collaborative thread task.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `polite-disagreement`
- **Form:** *nesouhlasit*, *úplně*, the conditional for softening, *ale* after a concession.
- **Use:** disagreeing. Register: neutral.
- **Pitfalls:** A blunt *ne* first; no concession before *ale*.
- **Teach and prove:** Mastery: disagree and defend in a role-play.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `reformulating`
- **Form:** *tedy*, *to znamená*, *jinými slovy*, *chci říct*.
- **Use:** clarifying oneself. Register: neutral.
- **Pitfalls:** Colloquial *teda* where *tedy* is expected; repetition instead of reformulation.
- **Teach and prove:** Mastery: two reformulations in a monologue.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `relaying-detailed-arguments`
- **Form:** reporting verbs, *prý*, *podle autora*.
- **Use:** mediation of complex texts. Register: neutral to formal.
- **Pitfalls:** *prý* added to a clause that already has a reporting verb; sources not attributed.
- **Teach and prove:** Mastery: relay an argument with its main supports.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `structuring-an-argument`
- **Form:** *za prvé*, *za druhé*, *výhodou je*, *nevýhodou je*.
- **Use:** essays, talks. Register: formal.
- **Pitfalls:** Ordinal frames (*za prvé*) mixed with English order; no visible structure.
- **Teach and prove:** Mastery: a structured 250-word argument.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `verb-noun-collocations`
- **Form:** ~100 fixed pairs (*přijmout* + *rozhodnutí* type).
- **Use:** formal writing. Register: formal.
- **Pitfalls:** Verbs calqued from English (a light verb such as *dělat* where Czech has a fixed partner) [I].
- **Teach and prove:** Mastery: correct verb for 8 of 10 nouns.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `professional-writing-register`
- **Form:** nominal style, formulae, capitalised *Vy*.
- **Use:** reports, applications, professional emails. Register: standard only.
- **Pitfalls:** Common Czech forms; the capitalised *Vy* forgotten; English email formulae calqued.
- **Teach and prove:** Mastery: a cover letter scored by rubric.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `everyday-colloquial-czech`
- **Form:** Common Czech endings, particles, slang.
- **Use:** vlogs, podcasts, talk shows. Register: answering in kind is accepted in informal tasks.
- **Pitfalls:** Common Czech and standard endings mixed inside one phrase; reductions not recognised at speed.
- **Teach and prove:** Mastery: follow a 3-minute vlog; answer naturally.
- **Sources:** SH [I]; ORT [I]; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `media-register`
- **Form:** headline style, loaded vocabulary.
- **Use:** public service news, commercial TV, portals, tabloids. Register: recognition of stance.
- **Pitfalls:** The stance of tabloid, commercial and public-service sources not told apart.
- **Teach and prove:** Mastery: identify outlet type and stance in 4 of 5 items.
- **Sources:** [I]; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

---

## C1

### `transgressives-recognition`
- **Form:** present: masculine singular *-a* (*nesa* type) or *-e*/*-ě* (*prose* type), feminine and neuter singular *-ouc* or *-íc*, plural *-ouce* or *-íce*; past: masculine singular *-v* (vowel stems) or *-0* (consonant stems, *přines* type), feminine and neuter singular *-vši*/*-ši*, plural *-vše*/*-še*; fixed phrases.
- **Use:** literature and fixed phrases; recognition only.
- **Pitfalls:** misreading as nouns or adverbs.
- **Teach and prove:** reading items only. Mastery: meaning in 8 of 10 reading items.
- **Sources:** PMČ [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `complex-sentence-architecture`
- **Form:** multiple subordination, correlatives, participial phrases, embedded clauses.
- **Use:** formal writing and reading.
- **Pitfalls:** comma errors; lost agreement across long distances.
- **Teach and prove:** sentence combining; parsing tasks. Mastery: parsing items for recognition, then 4 of 5 typed sentence-combining items with correct correlatives and commas on two days.
- **Sources:** PMČ [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `colloquial-syntax`
- **Form:** *co* as universal relative, left dislocation with *ten*, ellipsis, broken-off clauses.
- **Use:** real conversation; recognition first, production in casual tasks.
- **Pitfalls:** learners treating it as error.
- **Teach and prove:** transcript analysis of clips with Okiri's own captions (ORTOFON data is not licensed for this, `docs/curriculum/frequency/cs.md`). Mastery: recognition 8 of 10, then relative *co* or a left-dislocated topic used in an informal Text scene (review B3).
- **Sources:** SH [I]; ORT [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `academic-lexicon`
- **Form:** ~400 lemmas. Band: ranks 5,001–12,000, weighted to the non-fiction (O) column of the primary list (`docs/curriculum/frequency/cs.md`). Entry data: collocations, register tag.
- **Use:** Academic reading, lectures and essays.
- **Pitfalls:** Everyday words in academic writing; abstract nouns with the wrong case or preposition.
- **Teach and prove:** academic reading. Mastery: 20 sampled lemmas recognised, then typed from a definition prompt in the right form on a later day (16 of 20).
- **Sources:** CEFR; frequency plan [V-doc: `docs/curriculum/frequency/cs.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Use and Pitfalls lines added at the migration [I]

### `proverbs-and-references`
- **Form:** ~80 proverbs and references, including film quotations. Band: placed by culture, not rank. Entry data: literal gloss, meaning, source note.
- **Use:** Understanding and using proverbs and shared references in conversation, comedy and media.
- **Pitfalls:** Literal translation; the fixed wording misquoted.
- **Teach and prove:** explain in context. Mastery: 7 of 10.
- **Sources:** CEFR; [I]; frequency plan [V-doc: `docs/curriculum/frequency/cs.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Use and Pitfalls lines added at the migration [I]

### `synonym-precision`
- **Form:** ~150 near-synonym sets. Band: ranks 3,001–12,000. Entry data: register and connotation tags.
- **Use:** Choosing the right word in writing and careful speech.
- **Pitfalls:** Near-synonyms swapped without regard to register or connotation.
- **Teach and prove:** best-fit items. Mastery: 8 of 10.
- **Sources:** CEFR; frequency plan [V-doc: `docs/curriculum/frequency/cs.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Use and Pitfalls lines added at the migration [I]

### `colloquial-lexicon`
- **Form:** ~150 slang and colloquial words. Band: pool-caption rank (`docs/curriculum/frequency/cs.md`). Entry data: register, strength, standard equivalent.
- **Use:** Following fast casual speech and talking with friends.
- **Pitfalls:** Strong words used unknowingly (those are recognition only); slang in formal tasks.
- **Teach and prove:** clip recognition. Mastery: recognition 9 of 10, then typed recall of the neutral items in an informal context, 8 of 10; offensive items stay recognition-only (`strong-language-awareness`) (review B3).
- **Sources:** SH [I]; frequency plan [V-doc: `docs/curriculum/frequency/cs.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Use and Pitfalls lines added at the migration [I]

### `expressive-intonation`
- **Form:** irony, surprise, emphasis, attitude. Minimal-pair families: same words, different attitude.
- **Use:** Irony, surprise and attitude in conversation and comedy.
- **Pitfalls:** Irony missed; a flat melody heard as rude or bored.
- **Teach and prove:** listening. Mastery: attitude identified in 7 of 10. Scoring: feedback only. Full target, errors and scoring: `docs/curriculum/phonology/cs.md`.
- **Sources:** CEFR; PAL [I]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls from the hard-contrast notes (`docs/curriculum/phonology/cs.md`) [I]; Use and Pitfalls lines added at the migration [I]

### `dialect-pronunciation`
- **Form:** Central Bohemian, Central Moravian (Hanák), East Moravian, Silesian features. Minimal-pair families: none.
- **Use:** Following regional speakers in clips, films and interviews.
- **Pitfalls:** Dialect features taken for errors, or picked up and produced unknowingly.
- **Teach and prove:** tagged clips. Mastery: region identified in 6 of 10. Scoring: recognition only. Full target, errors and scoring: `docs/curriculum/phonology/cs.md`.
- **Sources:** NES [I]; PAL [I]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls from the hard-contrast notes (`docs/curriculum/phonology/cs.md`) [I]; Use and Pitfalls lines added at the migration [I]

### `debate-and-persuasion`
- **Form:** rhetorical questions, concessions, emphasis particles.
- **Use:** debates. Register: formal spoken.
- **Pitfalls:** An aggressive tone; rhetorical questions taken as real ones.
- **Teach and prove:** Mastery: rubric-scored debate turn.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `explaining-cultural-references`
- **Form:** paraphrase, background notes.
- **Use:** mediation. Register: neutral.
- **Pitfalls:** References explained too literally, losing the point.
- **Teach and prove:** Mastery: explain 3 references to an outsider.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `idiomatic-fluency`
- **Form:** idioms and colloquial words in context.
- **Use:** natural conversation. Register: informal to neutral.
- **Pitfalls:** Idioms in the wrong register, or overused.
- **Teach and prove:** Mastery: idioms used appropriately in a conversation task.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `irony-and-understatement`
- **Form:** understatement, deadpan, ironic particles.
- **Use:** humour, comment threads. Register: informal.
- **Pitfalls:** Irony taken literally; understatement read as a lack of enthusiasm.
- **Teach and prove:** Mastery: irony detected in 7 of 10 clips.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `steering-a-discussion`
- **Form:** open questions, weighing views.
- **Use:** chairing. Register: formal.
- **Pitfalls:** Closed questions; a register that does not fit the group.
- **Teach and prove:** Mastery: rubric-scored chairing task.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `storytelling-and-anecdote`
- **Form:** historic present, aspect, particles for suspense.
- **Use:** anecdotes. Register: informal.
- **Pitfalls:** Historic present and past mixed without control; aspect errors.
- **Teach and prove:** Mastery: a 2-minute anecdote scored by rubric.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `synthesis-of-sources`
- **Form:** attribution, *podle*, *jak uvádí*.
- **Use:** combining sources. Register: formal.
- **Pitfalls:** Claims not attributed; *jak uvádí* not agreeing with its source.
- **Teach and prove:** Mastery: a 300-word synthesis of three sources.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `wordplay-and-humour`
- **Form:** puns, diminutive play, deadpan.
- **Use:** comedy, memes. Register: informal.
- **Pitfalls:** Puns explained; diminutive play misread as childish.
- **Teach and prove:** Mastery: explain 3 jokes.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `written-cohesion`
- **Form:** reference words, connectors, theme-rheme order.
- **Use:** long texts. Register: written.
- **Pitfalls:** Ambiguous pronoun reference; word order that breaks given-before-new.
- **Teach and prove:** Mastery: rubric-scored long text.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `register-switching`
- **Form:** standard, colloquial standard, Common Czech switched by context.
- **Use:** changing settings. Register: the learner chooses deliberately.
- **Pitfalls:** Unintended switches in mid-text; Common Czech in formal settings.
- **Teach and prove:** Mastery: the same message in three layers.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `online-tone-and-register`
- **Form:** tone markers, emoji norms, diacritics choice.
- **Use:** platforms and audiences. Register: platform-dependent.
- **Pitfalls:** Diacritics and emoji norms that do not fit the platform.
- **Teach and prove:** Mastery: adapt one post to three platforms.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `strong-language-awareness`
- **Form:** strength scale; *vole* as a friendly filler versus an insult.
- **Use:** casual speech, films. Register: recognition only; never taught for production.
- **Pitfalls:** Strength misjudged; *vole* as a friendly filler confused with an insult.
- **Teach and prove:** Mastery: strength rating in 8 of 10 items.
- **Sources:** CEFR; SH [I]; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `literary-and-journalistic-register`
- **Form:** participles, *jenž*, nominal style.
- **Use:** literary prose, quality journalism. Register: written.
- **Pitfalls:** *jenž* and participles produced in casual talk.
- **Teach and prove:** Mastery: identify register features in a text.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `dialect-awareness`
- **Form:** dialect groups named and characterised.
- **Use:** regional speech. Register: recognition only.
- **Pitfalls:** Dialect forms produced; dialect taken for errors.
- **Teach and prove:** Mastery: group identified in 6 of 10.
- **Sources:** NES [I]; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `official-czech`
- **Form:** nominal style, legal formulae, passive.
- **Use:** letters and decisions from authorities. Register: formal written.
- **Pitfalls:** Passive and nominal style misread, so deadlines and obligations are missed.
- **Teach and prove:** Mastery: explain an official letter in plain Czech.
- **Sources:** [I]; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

---

## C2

### `literary-and-archaic-forms`
- **Form:** productive transgressives, genitive object, older forms.
- **Use:** older literature; recognition.
- **Pitfalls:** misparsing archaic case uses.
- **Teach and prove:** reading only; recognition-only (the full transgressive paradigm included). Mastery: meaning in 7 of 10 items, on two days.
- **Sources:** PMČ [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `stylistic-word-order`
- **Form:** marked orders for rhythm and emphasis.
- **Use:** literary and rhetorical style.
- **Pitfalls:** unnatural fronting.
- **Teach and prove:** rewriting for emphasis. Mastery: choice of the natural order in 8 of 10 items, then 4 of 5 typed rewrites scored for the named order (AI-scored).
- **Sources:** PMČ [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `orthography-and-norm-points`
- **Form:** *s-*/*z-* prefixes, *mě*/*mně*, capitals, commas, deliberate Common Czech spellings.
- **Use:** points natives check in the ÚJČ handbook.
- **Pitfalls:** *mě*/*mně*; comma before *a*.
- **Teach and prove:** proofreading tasks. Mastery: errors found in 18 of 20 proofreading items, and the corrected form typed in 9 of 10, on two days.
- **Sources:** ÚJČ [I]; PČP [I]; PMČ [I] and NA [I] (the interim notes' default); map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]

### `connotation-and-nuance`
- **Form:** ~150 near-synonym sets with connotation, including historically loaded words. Band: ranks 5,001–12,000+. Entry data: connotation, period, register.
- **Use:** Precise writing, and reading slant and historical overtones.
- **Pitfalls:** Historically loaded words used as neutral.
- **Teach and prove:** best-fit items. Mastery: 8 of 10.
- **Sources:** CEFR; frequency plan [V-doc: `docs/curriculum/frequency/cs.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Use and Pitfalls lines added at the migration [I]

### `rare-and-literary-lexicon`
- **Form:** ~400 rare and literary words. Band: ranks 8,001–20,000, weighted to the fiction (B) column of the primary list. Entry data: literary/dated tag.
- **Use:** Reading literature and essays.
- **Pitfalls:** Dated or literary words used in everyday speech.
- **Teach and prove:** reading. Mastery: 20 sampled lemmas recognised in context on two days, then 10 typed from a definition prompt (8 of 10).
- **Sources:** CEFR; frequency plan [V-doc: `docs/curriculum/frequency/cs.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Use and Pitfalls lines added at the migration [I]

### `prosody-for-precision`
- **Form:** length, stress and melody for fine meaning. Minimal-pair families: contrastive stress and length.
- **Use:** Fine distinctions of meaning in careful speech.
- **Pitfalls:** Length and stress traded off against each other.
- **Teach and prove:** shadowing. Mastery: none counted. Scoring: feedback only. Full target, errors and scoring: `docs/curriculum/phonology/cs.md`.
- **Sources:** CEFR; PAL [I]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls from the hard-contrast notes (`docs/curriculum/phonology/cs.md`) [I]; Use and Pitfalls lines added at the migration [I]

### `regional-accents`
- **Form:** regional speech at natural speed. Minimal-pair families: none.
- **Use:** Following natural regional speech at full speed.
- **Pitfalls:** Comprehension breaks on unfamiliar vowels and melody.
- **Teach and prove:** tagged clips. Mastery: comprehension of regional clips. Scoring: recognition only. Full target, errors and scoring: `docs/curriculum/phonology/cs.md`.
- **Sources:** CEFR; PAL [I]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls from the hard-contrast notes (`docs/curriculum/phonology/cs.md`) [I]; Use and Pitfalls lines added at the migration [I]

### `allusion-and-wordplay`
- **Form:** allusions, wordplay.
- **Use:** sophisticated texts. Register: varied.
- **Pitfalls:** Allusions missed or explained literally.
- **Teach and prove:** Mastery: explain 3 allusions.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `building-consensus`
- **Form:** summarising agreement, proposing compromise.
- **Use:** complex discussions. Register: formal.
- **Pitfalls:** Pushing one view; a register that does not fit the group.
- **Teach and prove:** Mastery: rubric-scored consensus task.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `explaining-how-a-text-works`
- **Form:** slant, irony, framing.
- **Use:** analysis. Register: formal.
- **Pitfalls:** Slant missed; irony read literally.
- **Teach and prove:** Mastery: analysis of a text's framing.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `fine-modification`
- **Form:** particles (*ani*, *snad*, *přece*), diminutives, degree words.
- **Use:** fine nuance. Register: varied.
- **Pitfalls:** Particles overused; *ani* used as English neither in every position.
- **Teach and prove:** Mastery: nuance matched in 8 of 10.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `genre-conventions`
- **Form:** genre structure.
- **Use:** reports, reviews, essays, letters. Register: written.
- **Pitfalls:** Formulae of one genre carried into another (letter, essay, review).
- **Teach and prove:** Mastery: rubric-scored genre text.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `managing-online-friction`
- **Form:** de-escalation phrases.
- **Use:** online conflict. Register: online.
- **Pitfalls:** Replying in kind to hostility; irony misread online.
- **Teach and prove:** Mastery: defuse a conflict thread.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `self-repair-and-restructuring`
- **Form:** restructuring without breakdown.
- **Use:** spontaneous speech. Register: spoken.
- **Pitfalls:** Long pauses; restarting the whole sentence.
- **Teach and prove:** Mastery: rubric-scored monologue.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `social-meaning-of-variation`
- **Form:** what Common Czech, Moravian or standard choices signal.
- **Use:** variation. Register: analytical.
- **Pitfalls:** Variation judged as correct or incorrect rather than for what it signals.
- **Teach and prove:** Mastery: explain the social signal of 3 clips.
- **Sources:** SH [I]; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `institutional-and-diplomatic-register`
- **Form:** formal public speech conventions.
- **Use:** institutions, diplomacy. Register: formal.
- **Pitfalls:** Everyday words in formal speech; titles left out.
- **Teach and prove:** Mastery: rubric-scored formal text.
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]

### `cross-cultural-mediation`
- **Form:** address, titles, humour, directness compared.
- **Use:** mediating norms. Register: neutral.
- **Pitfalls:** The learner's own norms of directness and address applied; titles dropped.
- **Teach and prove:** Mastery: mediate a misunderstanding role-play. ---
- **Sources:** CEFR; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/cs.md`]; Czech forms named here [I]; Pitfalls line added at the migration [I]
