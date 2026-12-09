```gate
language: pl
concepts: 226
written_by: session 8 author agent (languages B) 2026-12-09; resolver 2026-12-09; migrated to STANDARD.md §2.2 by the session 8 migration agent 2026-12-09
```

# Polish (pl): grammar and usage notes

**Status:** author draft, session 8 (languages B), 9 December 2026, revised by the resolver the
same day after two independent AI reviews (`docs/curriculum/reviews/pl.md`), and **migrated the
same day to the shared standard** (`docs/languages/STANDARD.md` §2.2). AI-drafted only: no native
speaker or Polish linguist has reviewed it, and none is assumed or promised.

**What the migration changed.** The interim blocks (`notes/README.md`) are now one entry per
concept with the five standard fields, in map order under `## A1` … `## C2`. Grammar fields map
one to one (Form; Meaning and use → Use; Typical errors → Pitfalls; Teach and test → Teach and
prove). Vocabulary: Scope and Entry data → Form. Pronunciation: Contrast and Minimal-pair
families → Form, Scoring → Teach and prove. Phrasing and register: Frame → Form, Situation and
Register boundary → Use. **Added at the migration, not seen by the reviewers** (logged in
`reviews/pl.md`, "Post-review changes"): the Use line of every vocabulary and pronunciation entry,
the Pitfalls line of every phrasing, register and pronunciation entry that had none, every
Sources line (built from the map's Source column, with tags), and the entry for the new concept
`wiedziec-znac-umiec`. The completeness table moved into the map (`## Completeness checklist`),
the pronunciation section to `docs/curriculum/phonology/pl.md`, and the frequency plan to
`docs/curriculum/frequency/pl.md`.

**Variety taught:** Standard Polish (*polszczyzna ogólna*) as it is actually spoken, with the
general pronunciation of national media, written to the spelling rules in force from 1 January
2026, earlier spellings accepted [V-doc: `docs/curriculum/pl.md`, "Variety, orthography and the
frequency-first rules"].

**Evidence tags.** [V] opened today at a URL in Sources; [V computed] computed today from a named
file; [V-doc] from another Okiri document (named); [I] my own knowledge, unchecked;
*(judgement)* a placement or policy choice. **Every Polish form in this file is a label**
(morpheme, ending, particle, function word or single citation form) and is [I] unless tagged:
there are no example sentences (`can-do.md` §3). Every entry's Sources line repeats this.

---

## How entries are proven

**Mastery evidence in engine terms (resolver, 9 Dec 2026).** Mastery is decided by one rule,
`MasteryRule` [V-doc: `ios/Okiri/Services/MasteryRule.swift`, header]: the engine's estimate at
the earn line (about 85%), correct answers on at least two days, both **recognition** (picking:
multiple choice, true/false, match) and **recall** (producing: typed fill-blank or translation, or
arranged tiles), and for a **grammar** concept one **productive use** (a typed answer, or correct
use in a Talk or Text scene judged by `SceneJudge`). A recognition-only concept (`productive ==
false`) is mastered on recognition alone, on two days. Say it is practice and proves nothing
[V-doc: `ios/Okiri/Services/FeedProving.swift`, header]. The feed proves concepts through the
same evidence (typed-recall cards, MC recognition, Talk and Text scenes), so a learner who only
scrolls can master every concept below. The shorthand in the "Mastery" lines maps onto that rule
as follows; **any percentage in a block is a content-QA target for the item set, not the mastery
threshold**:

| Shorthand in a block | Engine evidence | Feed card |
|---|---|---|
| recognition, discrimination, AXB, comprehension, listening item | recognition (MC or true/false; AXB is MC with three audio options) | MC recognition card |
| recall, dictation, transformation, derivation, tiles | recall (fill-blank, translation or tiles; dictation is typed fill-blank) | typed-recall card |
| production, free answers, "used in", role-play, rubric | productive use: a typed answer (tiles or fill-blank at A1, free typing from A2), or a Talk or Text scene judged against the block's frame | Talk or Text scene |
| SRS (vocabulary) | per-lemma cards supply recognition (MC) and recall (typed); the concept counts as mastered when its scope's core items reach the rule | tap-to-learn, then MC and typed cards |
| transcript match, read-aloud (pronunciation) | feedback only: Say it proves nothing; pronunciation concepts are proven by discrimination (recognition) items and are excluded from level-up (D8) | Say it (practice), MC discrimination |

So every grammar block below is proven by: recognition of the form in MC; recall of the form in a
fill-blank or tiles item; one productive use in a typed answer or a scene using the block's
frame. Vocabulary, phrasing and register blocks need recognition and recall (no productive use
is required by the rule; phrasing blocks use scenes for recall where the frame is a reply).

**Native-language contrasts.** The map's "Contrast notes per native language" are keyed to the
same ids and apply to the blocks below even where a block names no native language.

---
## A1

### `noun-gender-and-endings`
- **Form:** masculine in a consonant; feminine in *-a* and some soft consonants (*-ść*, *-ń*); neuter in *-o*, *-e*, *-ę*, *-um*; masculine nouns in *-a* (*mężczyzna*, *kolega*) as exceptions.
- **Use:** gender drives every adjective, past-tense and pronoun form; masculine further splits into personal, animate and inanimate later.
- **Pitfalls:** en, zh-Hans: no gender, so agreement is skipped; fr, es, pt-BR: transfer their own gender (Polish *-a* nouns are not all feminine in meaning); hi: two genders only.
- **Teach and prove:** every noun card carries its gender colour; recognition (sort by ending), then agreement with *ten*, *ta*, *to*. Mastery: correct gender on 90% of new A1 nouns in agreement items.
- **Sources:** PSO A1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; SAD [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `no-articles`
- **Form:** none; *ten*, *ta*, *to* and *jeden* are not articles.
- **Use:** definiteness comes from context and word order (known first, new last).
- **Pitfalls:** en, es, fr, pt-BR, hi (via English): overusing *ten* for "the" and *jeden* for "a".
- **Teach and prove:** one short contrast card; error-spotting items with surplus *ten* (recognition); tile-built noun phrases with no surplus *ten* (recall); a typed answer at A2 (productive). Mastery: per the rule; QA target no surplus demonstratives in five tile or fill-blank items.
- **Sources:** SAD [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `personal-pronouns-and-drop`
- **Form:** *ja*, *ty*, *on*, *ona*, *ono*, *my*, *wy*, *oni*, *one*.
- **Use:** the verb ending carries person; the pronoun appears for contrast or emphasis. *oni* for groups with at least one man, *one* otherwise.
- **Pitfalls:** en, fr, zh-Hans: always state the pronoun (sounds emphatic); es, pt-BR: drop correctly (positive transfer).
- **Teach and prove:** listening for person from the ending; production without pronoun. Mastery: pronoun omitted where neutral in 4 of 5 productions.
- **Sources:** PSO A1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `byc-present`
- **Form:** *jestem*, *jesteś*, *jest*, *jesteśmy*, *jesteście*, *są*; negative existence *nie* with *ma* and the genitive.
- **Use:** identity, description, location; existence uses *jest* or *są*, its negation never *nie jest*.
- **Pitfalls:** all: *nie jest* for "there isn't"; zh-Hans: omitting the copula before adjectives.
- **Teach and prove:** paradigm as a chant first (it is irregular and frequent); contrast card for existence versus negated existence. Mastery: all six forms in recall; correct negated existence in context.
- **Sources:** PSO A1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `to-jest-and-instrumental-chunks`
- **Form:** *to* with the nominative for pointing; *być* with the instrumental (*-em*, *-ą*) for roles and jobs.
- **Use:** two "is" frames; *to* identifies, *być* with instrumental classifies.
- **Pitfalls:** all: nominative after *jestem*; en: an article inserted.
- **Teach and prove:** learnt as the learner's own job chunk at onboarding; the case is explained at A2 (`instrumental-case-full`). Mastery: the learner's own job and one other in correct form.
- **Sources:** PSO A1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; chunk-first placement *(judgement)*; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `present-conjugation-types`
- **Form:** *-m/-sz* type (*-am*, *-asz*); *-ę/-isz, -ysz* type; *-ę/-esz* type including *-uję* from *-ować*.
- **Use:** the 1sg and 2sg forms predict the rest; *-ować* verbs are the largest productive class.
- **Pitfalls:** en, zh-Hans: one form for all persons; all: *-ować* conjugated as *-owam*.
- **Teach and prove:** verbs taught with 1sg and 2sg as their citation; ending tiles. Mastery: correct person ending across the three types in 20 items.
- **Sources:** PSO A1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; SAD [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `negation-nie-and-double`
- **Form:** *nie* before the verb (written apart from verbs); negative concord with *nikt*, *nic*, *nigdy*, *nigdzie*.
- **Use:** each negative word plus *nie* on the verb; never a single negative.
- **Pitfalls:** en, zh-Hans, hi: dropping *nie* when *nic* is present; es, pt-BR, fr: close transfer (positive).
- **Teach and prove:** contrast with English single negation; production with two negatives. Mastery: concord kept in 5 of 5 items.
- **Sources:** PSO A1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09: nie-negation at A1; "nigdy nie" first listed at A2]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `case-system-intro`
- **Form:** case names with their question words: nominative *kto/co*, genitive *kogo/czego*, dative *komu/czemu*, accusative *kogo/co*, instrumental *(z) kim/czym*, locative *o kim/o czym*, vocative.
- **Use:** orientation only: endings mark role; prepositions and verbs choose the case.
- **Pitfalls:** learners try to memorise tables first and stall.
- **Teach and prove:** one card and a map of the chunks to come; no test beyond a recognition check that the ending changes meaning. Mastery: none counted on its own *(judgement)*; it unlocks the chunk concepts.
- **Sources:** launch-languages.md §3 (planning id) [V-doc]; *(judgement)*; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `nominative-plural-basic`
- **Form:** *-y*, *-i*, *-e*, *-a* (neuter); irregular *ludzie*, *dzieci*.
- **Use:** non-virile plurals for things, animals and mixed or female groups.
- **Pitfalls:** all: *-s* or no ending; choosing *-y* after *k* or *g* (needs *-i*).
- **Teach and prove:** spelling rule *k/g* + *-i*; recognition then recall. Mastery: 80% correct on unseen A1 nouns.
- **Sources:** PSO A1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `accusative-singular`
- **Form:** feminine *-a* → *-ę*; masculine animate gains *-a*; masculine inanimate and neuter unchanged; adjectives *-ą* (f).
- **Use:** direct objects of *mieć*, *lubić*, *chcieć*, *kupić*, *widzieć*.
- **Pitfalls:** en, zh-Hans, fr: no change; all: animate *-a* forgotten for people and pets.
- **Teach and prove:** stem plus ending tiles; contrast pairs animate and inanimate. Mastery: per the rule, with recall and the productive use in tile or fill-blank items at A1 (free typing from A2).
- **Sources:** PSO A1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; SAD [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `genitive-of-negation`
- **Form:** negated verb + genitive object (*-a*, *-u*, *-y*, *-i*); *nie* with *ma* + genitive.
- **Use:** obligatory in standard speech; met first in high-frequency chunks.
- **Pitfalls:** all: the accusative kept under negation.
- **Teach and prove:** chunks first, then transformation items (affirmative to negative). Mastery: genitive under negation in 4 of 5 transformations; native-like chunks in speech.
- **Sources:** PSO A1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; chunk-first placement *(judgement)*; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `adjective-agreement-basic`
- **Form:** *-y/-i* (m), *-a* (f), *-e* (n) in the nominative; *-ą* feminine and *-ego* animate masculine in the accusative.
- **Use:** adjectives precede the noun in neutral order and agree in gender, number, case.
- **Pitfalls:** fr, es, pt-BR: placing the adjective after the noun; all: *-y* after *k*, *g*.
- **Teach and prove:** agreement tiles; colour words as first set. Mastery: agreement right in 85% of noun phrases.
- **Sources:** PSO A1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `possessives-moj-twoj`
- **Form:** *mój*, *twój*, *nasz*, *wasz* agree; *jego*, *jej*, *ich* invariable.
- **Use:** the agreeing set behaves like adjectives; the invariable set like genitives.
- **Pitfalls:** all: making *jego* or *jej* agree; fr, pt-BR: *jego*/*jej* chosen by the gender of the thing possessed (as *son*/*sa*, *seu*/*sua*), not of the possessor.
- **Teach and prove:** contrast card agreeing vs invariable; family cards. Mastery: 4 of 5 correct in family descriptions.
- **Sources:** PSO A1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `demonstratives-ten-ta-to`
- **Form:** *ten*, *ta*, *to*; *tamten*, *tamta*, *tamto*; accusative *tę* (written norm) beside spoken *tą*.
- **Use:** this or that, often a weak "the"; *to* also the pointing pronoun.
- **Pitfalls:** en: overuse as an article; all: *ta* left unchanged in the accusative.
- **Teach and prove:** pointing tasks with images; *tę* required in writing, *tą* accepted in speech *(judgement)*. Mastery: correct gender and case in 8 of 10.
- **Sources:** SAD [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `yes-no-questions-czy`
- **Form:** *czy* at the start; intonation-only questions; answers *tak*, *nie*, spoken *no*; tags *prawda?*, *nie?*.
- **Use:** *czy* is standard in writing and careful speech; rising intonation dominates casual speech; tags seek agreement.
- **Pitfalls:** en: inverting subject and verb; all: reading *no* as negative.
- **Teach and prove:** listening item for *no* as "yes"; written questions with *czy*. Mastery: forms questions both ways; understands *no* in context.
- **Sources:** PSO A1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `question-words`
- **Form:** *co*, *kto*, *gdzie*, *skąd*, *dokąd*, *kiedy*, *jak*, *ile*, *dlaczego*, *czemu*, *który*, *jaki*, *czyj*.
- **Use:** *dokąd* (where to) is often replaced by *gdzie* in speech; *czemu* is the casual why; *który* selects, *jaki* asks for a quality.
- **Pitfalls:** en: *który* versus *jaki* confused; all: *ile* without the genitive.
- **Teach and prove:** answer-matching items; *gdzie* for direction accepted. Mastery: comprehension of all; production of the first nine.
- **Sources:** PSO A1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `locative-basic`
- **Form:** *w*/*we*, *na* + locative (*-e* with stem change, *-u*, *-i*/*-y*), as chunks.
- **Use:** static location; *na* for open spaces, events, institutions by convention (*poczta*, *uczelnia*, *dworzec*).
- **Pitfalls:** all: *w* for every place; endings guessed.
- **Teach and prove:** place cards list *w* or *na* with the location form; no paradigm yet. Mastery: 10 high-frequency place chunks recalled.
- **Sources:** PSO A1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; chunk-first placement *(judgement)*; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `motion-to-places`
- **Form:** *do* + genitive; *na* + accusative; for people, *u* + genitive for at someone's place and *do* + genitive for going to a person (contrast taught at A2).
- **Use:** direction pairs with `locative-basic`: places that take *na* for location take *na* for direction.
- **Pitfalls:** all: locative after motion verbs; en: *do* read as "do".
- **Teach and prove:** paired cards (where / where to); listening for the difference. Mastery: correct pair for 8 of 10 places.
- **Sources:** PSO A1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; chunk-first placement *(judgement)*; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `genitive-after-quantities`
- **Form:** *ile*, *dużo*, *mało*, *trochę* + genitive; numbers: 1 agrees (*złoty*); a number whose last digit is 2–4, except 12–14, takes the nominative plural (*złote*: 2–4, 22–24, 32–34, 102…); every other number from 5 up, including 12–14 and compounds ending in 1 (21, 31), takes the genitive plural (*złotych*).
- **Use:** prices, shopping, counting people.
- **Pitfalls:** all: nominative plural after five; *złote* versus *złotych* confused; teens (12–14) treated like 2–4; 22–24 treated like 5+; 21 treated like 1.
- **Teach and prove:** price chunks with *złoty* forms; listening at the checkout. Mastery: per the rule; items cover 1, 2–4, 5–21 (incl. 12–14) and 22–24.
- **Sources:** PSO A1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `instrumental-z`
- **Form:** *z*/*ze* + instrumental (*-em*, *-ą*); *ze* before some clusters and in *ze* with *mną*.
- **Use:** accompaniment and food combinations; also "from" with genitive later, which learners must keep apart.
- **Pitfalls:** all: genitive after *z* meaning "with".
- **Teach and prove:** chunks (with a friend, with milk) as labels; minimal contrast with *z* + genitive at A2. Mastery: 4 of 5 accompaniment chunks.
- **Sources:** PSO A2 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09: instrumental after z as noun modifier first listed at A2; Okiri A1 is the chunk-first placement]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `vocative-in-address`
- **Form:** *-e* (with stem change), *-u*, *-o* (fem.), *-iu* or *-u* for soft and diminutive names; *panie* as the vocative of *pan*.
- **Use:** direct address; obligatory with *pan* plus name or title; casual address with a nominative first name accepted.
- **Pitfalls:** all: no vocative with *pan*; overgeneralising *-e* to feminine names.
- **Teach and prove:** listening first (*panie* ranks 118 [V-doc: map, OpenSubtitles ranks]); production for the learner's contacts. Mastery: vocative with *pan*/*pani* in 4 of 5 address items.
- **Sources:** PSO A2 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09: wołacz first listed at A2; Okiri A1 is the chunk-first placement]; OpenSubtitles ranks [V computed]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `modal-verbs`
- **Form:** *chcieć*, *móc*, *musieć*, *mieć* (be supposed to); impersonal *trzeba*, *można* + infinitive.
- **Use:** wants, ability or permission, obligation; *trzeba* is the everyday "one has to".
- **Pitfalls:** en: *móc* versus *umieć* (know how) confused; all: conjugating after *trzeba*.
- **Teach and prove:** modal plus infinitive frames; contrast card *móc*/*umieć*. Mastery: correct frame in 5 situations.
- **Sources:** PSO A1 [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `lubic-and-podobac-sie`
- **Form:** *lubić* + accusative or infinitive; *podobać się* with dative experiencer; *smakować* with dative.
- **Use:** general liking versus appeal on sight versus taste.
- **Pitfalls:** es, pt-BR, fr: *gustar*-type transfer to *lubić*; en: subject and object of *podobać się* reversed.
- **Teach and prove:** picture tasks splitting the three; recognition then production. Mastery: right verb for 4 of 5 situations.
- **Sources:** PSO [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09: dative with podobać się first listed at A2; lubić not listed; Okiri A1 is the chunk-first placement]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `reflexive-sie`
- **Form:** *się*, a clitic; never first in the clause; usually next to its verb, before or after it; clause-final after the verb is normal (the *nazywać się* type in short answers). It is not a strict second-position clitic.
- **Use:** inherent reflexives (*nazywać się*, *uczyć się*), true reflexives, and later impersonal and reciprocal uses.
- **Pitfalls:** en: omitting it; all: *się* put first in the clause, or separated far from its verb in a short clause.
- **Teach and prove:** verbs learnt with *się* as part of the citation; placement tiles. Mastery: *się* present and well placed in 4 of 5.
- **Sources:** SAD [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `past-tense-gender`
- **Form:** *-łem*, *-łam*, *-łeś*, *-łaś*, *-ł*, *-ła*, *-ło*; stem alternations: *-a-* → *-e-* only before the virile *-li* (*miał*, *mieli*; *chciał*, *chcieli*), *ą*/*ę* in *-ął*/*-ęła* verbs (*wziął*, *wzięła*), *ó*/*o* in the masculine singular (*mógł*, *mogła*); see `virile-plural`.
- **Use:** one past tense; the speaker's gender shows in the first person, the listener's in the second.
- **Pitfalls:** all: the masculine as default for female learners; en: forgetting the person ending.
- **Teach and prove:** the learner's own gender from onboarding; listening for the addressee's gender. Mastery: own-gender forms 90% right.
- **Sources:** launch-languages.md §3 (planning id) [V-doc]; PSO A1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `imperative-basic`
- **Form:** frequent 2sg imperatives as chunks; *proszę* + infinitive; *niech* + *pan*/*pani* + 3sg.
- **Use:** instructions, invitations and polite commands in service.
- **Pitfalls:** en: bare infinitive as a command to friends (sounds officious); all: *ty* imperative to strangers.
- **Teach and prove:** recognition in signs and instructions; chunk production. Mastery: understands 10 common commands; produces 3 polite ones.
- **Sources:** PSO A2 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09: tryb rozkazujący first listed at A2; Okiri A1 is the chunk-first placement]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `motion-verbs-isc-jechac`
- **Form:** *iść* (*idę*, *idziesz*), *jechać* (*jadę*, *jedziesz*); futures *pójdę*, *pojadę*.
- **Use:** on foot versus by vehicle, a distinction English does not make.
- **Pitfalls:** en, es, fr, pt-BR: *iść* for any travel; zh-Hans: close bridge (*zǒu* vs *zuò chē*).
- **Teach and prove:** picture choice items (walking vs vehicle). Mastery: right verb in 9 of 10.
- **Sources:** PSO A1 [I]; SAD [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `conjunctions-i-a-ale`
- **Form:** *i*, *a*, *ale*, *albo*, *lub*; *też*, *także*.
- **Use:** *a* is the light contrast or topic shift, *ale* a real "but"; *albo* everyday, *lub* written.
- **Pitfalls:** all: *i* where *a* is needed in contrasts.
- **Teach and prove:** choose-the-connector items in pairs of clauses. Mastery: *a*/*ale*/*i* right in 8 of 10.
- **Sources:** PSO A1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `everyday-vocab`
- **Form:** about 300 lemmas of people, objects and daily life from frequency bands 1–1,000 (`docs/curriculum/frequency/pl.md`). Entry data: lemma, gender (and animacy for masculine), nominative plural, the locative with *w*/*na* when a place, aspect partner for verbs, stress if exceptional.
- **Use:** naming people, things and places in the first conversations and clips; the core of every A1 scene.
- **Pitfalls:** gender guessed from meaning rather than ending.
- **Teach and prove:** tap-to-learn in clips; recall with gender. Mastery: per-lemma SRS.
- **Sources:** frequency plan [V-doc: `docs/curriculum/frequency/pl.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I]

### `numbers-time`
- **Form:** 0–1,000, *dwa*/*dwie*, *złoty* with its three forms, age with *lat*, clock times as fixed chunks (*o* + ordinal, taught as a system in `ordinals-and-dates`, A2). Entry data: each numeral with its case behaviour (1; last digit 2–4 except 12–14; everything else from 5).
- **Use:** prices, ages, phone numbers, clock times and quantities in shops, tickets and appointments.
- **Pitfalls:** cardinal for clock times; *lata* used for ages 5–21 and 25–31, which take *lat* (*lata* only after 2–4 and 22–24, 32–34 and so on).
- **Teach and prove:** dictation of prices and times (typed recall); listening at speed (recognition). Mastery: per the rule; QA target 90% on dictation.
- **Sources:** PSO A1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I]

### `family-vocab`
- **Form:** close and extended family (~30 lemmas) plus affectionate forms *mama*, *tata*, *babcia*, *dziadek*, *ciocia*, *wujek*. Entry data: gender, vocative, virile plural where relevant (*bracia*, *rodzice*).
- **Use:** talking about one's family, introductions, photos and family events.
- **Pitfalls:** *rodzice* (parents) read as "relatives" (*krewni*).
- **Teach and prove:** family-tree tasks with possessives. Mastery: SRS.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I]

### `food-drink-vocab`
- **Form:** ~60 lemmas from menus and shopping, including mass nouns used in the genitive (*chleb*, *mleko*). Entry data: gender, accusative and genitive singular.
- **Use:** ordering in a café or bar mleczny, shopping lists, menus and meals at home.
- **Pitfalls:** accusative versus partitive genitive after *poproszę*.
- **Teach and prove:** ordering chunks; menu reading. Mastery: SRS plus a correct order.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I]

### `home-vocab`
- **Form:** rooms, furniture, objects (~50 lemmas). Entry data: gender, locative with *w*/*na*.
- **Use:** describing one's flat, finding things, renting and visiting.
- **Pitfalls:** *w* versus *na* for surfaces.
- **Teach and prove:** where-is items. Mastery: SRS.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I]

### `colors-vocab`
- **Form:** 12 basic colours as adjectives. Entry data: three gender forms, virile plural forms later.
- **Use:** describing and choosing things when shopping; agreeing adjectives from the first week.
- **Pitfalls:** invariable colour words.
- **Teach and prove:** agreement drills with clothing. Mastery: agreement in 9 of 10.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I]

### `body-vocab`
- **Form:** ~35 lemmas, with the irregular plurals *ręce*, *oczy*, *uszy*. Entry data: gender, irregular plural.
- **Use:** saying what hurts, describing people, sport and the doctor.
- **Pitfalls:** regular plural forms for these nouns.
- **Teach and prove:** pain frames with *boli*. Mastery: SRS.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I]

### `clothing-vocab`
- **Form:** ~30 lemmas; plural-only nouns (*spodnie*, *okulary*). Entry data: gender or plural-only flag.
- **Use:** shopping for clothes, sizes and colours, describing what someone wears.
- **Pitfalls:** singular agreement with plural-only nouns.
- **Teach and prove:** shopping role-plays. Mastery: SRS.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I]

### `weather-vocab`
- **Form:** ~25 lemmas; subjectless verbs (*pada*, *grzmi*) and predicative adverbs (*zimno*, *ciepło*). Entry data: verb or adverb flag.
- **Use:** small talk, plans and forecasts; subjectless sentences from A1.
- **Pitfalls:** a dummy subject inserted.
- **Teach and prove:** forecast listening. Mastery: SRS.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I]

### `places-town-vocab`
- **Form:** ~40 shops and services as on signs. Entry data: gender, *w* or *na*, location form.
- **Use:** finding shops and services, reading signs, saying where one is going.
- **Pitfalls:** wrong preposition for *poczta*, *dworzec*.
- **Teach and prove:** sign reading items. Mastery: SRS.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I]

### `directions-vocab`
- **Form:** *prosto*, *w lewo*, *w prawo*, *na lewo*, *na prawo*, *obok*, *naprzeciwko* (~20 items), as fixed chunks; *za* and *przed* with location or direction are taught in `two-way-prepositions` (B1), and the cases behind *obok* at A2 (`genitive-case`). Entry data: the chunk as a unit; case named but not drilled at A1.
- **Use:** asking the way and following instructions on foot or by tram.
- **Pitfalls:** treating *w lewo* and *na lewo* as fully interchangeable: *w lewo* is the usual turning direction; *na lewo* also gives the side or location (on the left).
- **Teach and prove:** map tasks; recognition and recall of the chunks only. Mastery: per the rule; QA target a 3-step route followed by audio.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I]

### `jobs-vocab`
- **Form:** ~40 jobs with established feminine forms. Entry data: masculine and feminine form, instrumental for *jestem*.
- **Use:** introducing oneself and others, forms and small talk about work.
- **Pitfalls:** masculine only for women.
- **Teach and prove:** onboarding job; matching. Mastery: own job in correct gender and case.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I]

### `days-months-seasons`
- **Form:** 7 days, 12 months (Slavic names), 4 seasons; lower case; a date as a fixed chunk (day ordinal in *-ego* + month in the genitive, the *stycznia* type) for the learner's birthday and today. Entry data: gender, *w*/*we* + accusative for days (`accusative-singular`), *w* + locative for months, the genitive month form.
- **Use:** dates, appointments, birthdays and plans across the week and year.
- **Pitfalls:** capitals (en, fr); Latin month names; nominative month in a date.
- **Teach and prove:** calendar items (recognition); typing one's own birth date chunk (recall). Mastery: per the rule on days, months and the two date chunks; date dictation in general is proven in `ordinals-and-dates` (A2).
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I]

### `common-adjectives`
- **Form:** ~80 frequent adjectives, including colloquial *fajny*. Entry data: three gender forms, virile plural, comparative.
- **Use:** describing people, things and experiences; reacting in conversation.
- **Pitfalls:** *-y* versus *-i* after *k*, *g*.
- **Teach and prove:** describing pictures. Mastery: SRS.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I]

### `common-verbs`
- **Form:** top ~150 verbs from bands 1–1,000. Entry data: conjugation type with 1sg and 2sg, aspect and partner, government (case or preposition).
- **Use:** everyday actions in every scene; the verbs that frame most A1 sentences.
- **Pitfalls:** aspect partner treated as a synonym.
- **Teach and prove:** tap-to-learn with the pair shown. Mastery: SRS.
- **Sources:** frequency plan [V-doc: `docs/curriculum/frequency/pl.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I]

### `letter-sound-correspondence`
- **Form:** digraphs *cz*, *sz*, *rz*, *ch*, *dz*, *dż*, *dź*; *ó* = *u*; *rz* = *ż* (after voiceless: [ʂ]); *ł* = [w]; *w* = [v]; *h* = *ch* = [x]. Minimal-pair families: *ł* vs *l*; *w* vs *ł* read by English speakers.
- **Use:** reading any word aloud from its spelling from the first lesson; the basis of every Say it card.
- **Pitfalls:** en: w read as English w and ł as l; es, pt-BR: h silent; all: ó read as o, rz read as r plus z.
- **Teach and prove:** letter-to-sound cards with audio; read-aloud of 30 words as practice. Mastery: QA target 90% on sound-to-spelling choice items. Scoring: proven by recognition (hear a word, choose its spelling; see a spelling, choose its audio); read-aloud with ASR transcript is feedback only (`docs/curriculum/phonology/pl.md`). Full target, errors and scoring: `docs/curriculum/phonology/pl.md`.
- **Sources:** DUN [I]; PWN [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I], Pitfalls from the hard-contrast table (`docs/curriculum/phonology/pl.md`, Concept notes) [I]

### `sibilant-series`
- **Form:** dental *s z c dz*, retroflex *sz ż/rz cz dż*, alveolo-palatal *ś ź ć dź*. Minimal-pair families: dental vs retroflex vs alveolo-palatal for each of the four manners.
- **Use:** the main intelligibility contrast for most learners: many common words differ only in the series.
- **Pitfalls:** en, fr, pt-BR: two places (s and sh), so ś merges with sz or s; es: a single s and ch, so all three series merge; hi: ś and ć against sz and cz; zh-Hans: a partial bridge from s, sh, x.
- **Teach and prove:** discrimination first (AXB), then production practice. Mastery: QA target 85% discrimination. Scoring: discrimination items (AXB, minimal-pair choice) prove it; production is feedback only until phoneme scoring exists (`docs/curriculum/phonology/pl.md`). Full target, errors and scoring: `docs/curriculum/phonology/pl.md`.
- **Sources:** launch-languages.md §3 (planning id) [V-doc]; DUN [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I], Pitfalls from the hard-contrast table (`docs/curriculum/phonology/pl.md`, Concept notes) [I]

### `soft-consonants-and-i`
- **Form:** softness spelled by acute (*ś*, *ć*, *ń*, *ź*, *dź*) before consonants and word-finally, by *i* before vowels (*si*, *ci*, *ni*, *zi*, *dzi*); *ki*, *gi* palatalised. Minimal-pair families: *n* vs *ń*; *s* vs *ś* before vowels.
- **Use:** reading words where i marks softness before a vowel and is not a vowel of its own.
- **Pitfalls:** all: reading the i before a vowel as an extra syllable; en: s plus i for si.
- **Teach and prove:** reading items where *i* is not a vowel. Mastery: correct reading of *i* as softness in 9 of 10. Scoring: reading-choice and discrimination items; transcript feedback only (`docs/curriculum/phonology/pl.md`). Full target, errors and scoring: `docs/curriculum/phonology/pl.md`.
- **Sources:** DUN [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I], Pitfalls from the hard-contrast table (`docs/curriculum/phonology/pl.md`, Concept notes) [I]

### `y-vs-i-vowel`
- **Form:** *y* [ɨ] versus *i* [i]. Minimal-pair families: *y*/*i* after hard versus soft consonants.
- **Use:** y and i distinguish words and endings (być against bić); also the hard and soft adjective endings.
- **Pitfalls:** en, es, pt-BR, fr, hi: y heard and said as i; zh-Hans: closer, but not identical.
- **Teach and prove:** discrimination, then minimal-pair reading. Mastery: 80% discrimination. Scoring: discrimination items; transcript feedback only, since ASR often "hears" the difference through spelling (`docs/curriculum/phonology/pl.md`). Full target, errors and scoring: `docs/curriculum/phonology/pl.md`.
- **Sources:** DUN [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I], Pitfalls from the hard-contrast table (`docs/curriculum/phonology/pl.md`, Concept notes) [I]

### `nasal-vowels`
- **Form:** *ą*, *ę* nasal before fricatives; vowel + nasal consonant before stops; final *ę* oral in speech. Minimal-pair families: *ę* vs *e* at word end (meaning carried by context).
- **Use:** ą and ę appear in frequent endings (the -ą of the feminine object form, the 1sg -ę); final ę is said as e in everyday speech.
- **Pitfalls:** en, zh-Hans: oral vowels throughout; fr, pt-BR: own nasal vowels carried over (realisations differ); all: final ę over-nasalised in careful reading.
- **Teach and prove:** listening first; accept final *e*. Mastery: recognition in 9 of 10. Scoring: feedback only for realisations; transcript checks the word. Full target, errors and scoring: `docs/curriculum/phonology/pl.md`.
- **Sources:** DUN [I]; MAD [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I], Pitfalls from the hard-contrast table (`docs/curriculum/phonology/pl.md`, Concept notes) [I]

### `penultimate-stress`
- **Form:** stress on the second-last syllable, shifting with suffixes. Minimal-pair families: none lexical; stress-shift pairs (singular vs case form).
- **Use:** every word of more than one syllable; stress moves when an ending adds a syllable.
- **Pitfalls:** fr: phrase-final stress; en: stress kept on the root when an ending is added; es, pt-BR: lexical stress transferred.
- **Teach and prove:** clap-and-say; stress marks on early cards. Mastery: QA target 85% on "which syllable is stressed" choice items; comparison against the TTS model line is feedback only, not counted. Scoring: feedback only today; stress detection later. Full target, errors and scoring: `docs/curriculum/phonology/pl.md`.
- **Sources:** DUN [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I], Pitfalls from the hard-contrast table (`docs/curriculum/phonology/pl.md`, Concept notes) [I]

### `voicing-assimilation`
- **Form:** final devoicing; regressive voicing in clusters; progressive devoicing of *w* and *rz* after voiceless consonants. Minimal-pair families: homophones by devoicing (word-final *-d*/*-t*).
- **Use:** hearing and saying final and cluster consonants as natives do; explains spelling-sound mismatches.
- **Pitfalls:** all: spelling pronunciation of final voiced consonants; en: w after voiceless consonants kept voiced.
- **Teach and prove:** dictation that exposes spelling vs sound. Mastery: dictation accuracy. Scoring: feedback only (transcript cannot see it). Full target, errors and scoring: `docs/curriculum/phonology/pl.md`.
- **Sources:** DUN [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I], Pitfalls from the hard-contrast table (`docs/curriculum/phonology/pl.md`, Concept notes) [I]

### `alphabet-and-spelling-aloud`
- **Form:** letter names including the diacritic letters; spelling an email (*małpa* for @, *kropka* for .). Minimal-pair families: *ż* vs *ź* names.
- **Use:** spelling names, emails and addresses on the phone and at offices.
- **Pitfalls:** all: ż and ź names confused; English letter names used.
- **Teach and prove:** spell own name and email aloud (practice); dictation of spelled-out names (typed recall). Mastery: per the rule on the choice and dictation items. Scoring: recognition (hear a spelled-out sequence, choose the written form); spelling aloud is practice, transcript feedback only. Full target, errors and scoring: `docs/curriculum/phonology/pl.md`.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I], Pitfalls from the hard-contrast table (`docs/curriculum/phonology/pl.md`, Concept notes) [I]

### `question-intonation`
- **Form:** rise on yes/no questions without *czy*; fall on wh-questions. Minimal-pair families: statement vs intonation question with identical words.
- **Use:** yes/no questions without czy in speech are marked by melody alone.
- **Pitfalls:** zh-Hans: pitch used on words instead of the clause; all: a yes/no question without czy said with statement melody, so it is heard as a statement.
- **Teach and prove:** listening: question or statement. Mastery: 85% discrimination. Scoring: feedback only. Full target, errors and scoring: `docs/curriculum/phonology/pl.md`.
- **Sources:** DUN [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I], Pitfalls from the hard-contrast table (`docs/curriculum/phonology/pl.md`, Concept notes) [I]

### `typing-polish-diacritics`
- **Form:** nine letters (*ą ć ę ł ń ó ś ź ż*); iOS long press; the Polish programmer's layout (right Alt + base letter; *ż* on Alt+*z*, *ź* on Alt+*x*).
- **Use:** typing answers, chats and forms; diacritics change words.
- **Pitfalls:** *ż*/*ź* swapped on desktop; combining marks from some keyboards (normalised to NFC).
- **Teach and prove:** one input card at onboarding; key-row in answer fields. Mastery: none counted *(judgement: a skill, not knowledge)*; diacritics accuracy tracked. Scoring: exact match in formal tasks; informal answers without diacritics restored and accepted with a note when unambiguous [V-doc: `docs/languages/pl.md` §2.3]. Full target, errors and scoring: `docs/curriculum/phonology/pl.md`.
- **Sources:** `docs/languages/pl.md` §2.3 [V-doc]; [I]; added 9 Dec 2026; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I]

### `introducing-yourself`
- **Form:** *nazywać się* or *mieć na imię*; *jestem* + instrumental job; *mieszkać* + *w* locative; *mieć* + *lat*.
- **Use:** First meetings, forms, classes. Register: *ty* with peers, *pan*/*pani* with officials and older adults.
- **Pitfalls:** en, fr: nominative after jestem with a job; all: ty with officials or pan with peers; en: być instead of mieć for age; all: *lata* and *lat* confused after the number.
- **Teach and prove:** guided self-introduction; role-play both registers. Mastery: 6 facts given in one turn.
- **Sources:** CEFR can-do layer, as French D3 [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `likes-and-dislikes`
- **Form:** *lubić*, *nie lubić* + genitive, *podobać się*, *uwielbiać*, *nienawidzić* + genitive.
- **Use:** Small talk, online profiles. Register: neutral.
- **Pitfalls:** all: the accusative kept after nie lubić (the genitive is needed); en: lubić used for how something looks (podobać się).
- **Teach and prove:** preference surveys. Mastery: three likes and dislikes with correct case.
- **Sources:** CEFR can-do layer, as French D3 [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `everyday-transactions`
- **Form:** *poproszę* + accusative or genitive; *chciałbym*/*chciałabym*; *ile* with *kosztować*; the uses of *proszę*.
- **Use:** Shop, café, kiosk, ticket app. Register: *pan*/*pani* to staff by default.
- **Pitfalls:** en: bare imperatives to staff; all: the wrong case after poproszę; chcę for chciałbym sounds blunt.
- **Teach and prove:** checkout role-play. Mastery: a complete transaction.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `simple-online-posts`
- **Form:** past tense with gender; form labels (*imię*, *nazwisko*, *data urodzenia*).
- **Use:** Short posts, reactions, simple forms. Register: informal; a post without diacritics is accepted with a note when the restoration is unambiguous; form fields are graded with diacritics (`typing-polish-diacritics`, A1).
- **Pitfalls:** all: the past-tense form of the wrong gender; form labels left without diacritics.
- **Teach and prove:** write a 2-line post in a Text scene; fill a form (typed recall). Mastery: per the rule; the scene judge checks the post is understandable and in the learner's gender.
- **Sources:** CEFR can-do layer, as French D9 [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `relaying-simple-information`
- **Form:** numbers, *o* + locative for times, *w*/*na* locative.
- **Use:** Passing on a time, price or place. Register: neutral.
- **Pitfalls:** all: clock times as cardinals; the place in the wrong case.
- **Teach and prove:** read a sign, tell a friend. Mastery: 4 of 5 facts relayed correctly.
- **Sources:** CEFR can-do layer, as French D9 [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `greetings-politeness`
- **Form:** *dzień dobry* (day, formal and neutral), *dobry wieczór*, *cześć*, *hej*, *do widzenia*, *na razie*, *pa*, *dziękuję*, *dzięki*, *proszę*, *przepraszam*.
- **Use:** All daily contact. Register: *cześć* only with *ty*-relationships; *dzień dobry* doubles as hello.
- **Pitfalls:** en: cześć to strangers; all: dobry wieczór too early or dzień dobry as goodbye.
- **Teach and prove:** choose-the-greeting items by person and time. Mastery: 9 of 10.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `pan-pani-formal`
- **Form:** *pan*, *pani*, *państwo* + 3rd-person verb; *proszę pana*/*pani* (genitive) to get attention.
- **Use:** Strangers, service, work, older people. Register: *wy* to one person is regional or dated; the older or senior person offers *ty* (*przejście na ty*).
- **Pitfalls:** fr: *wy* as polite singular (from *vous*); es, pt-BR: positive transfer from *usted* and *o senhor*/*a senhora* with third-person verbs; en: *ty* to everyone.
- **Teach and prove:** register sorting; conversion items *ty* ↔ *pan*. Mastery: correct address in 9 of 10 scenarios.
- **Sources:** launch-languages.md §3 (planning id) [V-doc]; PSO A1 [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `everyday-spoken-forms`
- **Form:** *no*, *dobra*, *spoko*, *dzięki*, *czemu*, *gdzie* for direction, final *ę* as *e*.
- **Use:** Everything heard in clips. Register: accepted in informal tasks; flagged (not wrong) in formal ones from B1.
- **Pitfalls:** all: no read as English no (it means yes or well); spoken forms used in formal tasks.
- **Teach and prove:** listening first (recognition: what *no* or *dobra* does in a clip); recall by choosing and typing the fitting particle as a reply in an informal chat item. Mastery: per the rule (recognition and recall; not grammar, so no productive use required).
- **Sources:** OpenSubtitles ranks [V computed]; [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]


## A2

### `aspect-pairs`
- **Form:** perfective by prefix (*z-*, *na-*, *po-*, *prze-*), by suffix change (*-ywać/-iwać*, *-ać* vs *-ić*), by suppletion (*brać*/*wziąć*, *mówić*/*powiedzieć*).
- **Use:** imperfective for process, repetition, background; perfective for a single completed result. Perfective has no present.
- **Pitfalls:** en: perfective for "was doing"; es, pt-BR, fr: imperfect/preterite mapping over-trusted; zh-Hans: *le* equated with perfective.
- **Teach and prove:** pairs as one card; timeline tasks; aspect-choice tiles. Mastery: correct aspect in 80% of narrative items.
- **Sources:** launch-languages.md §3 (planning id) [V-doc]; PSO A2 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09: aspect as a category at A2, lexical at A1, formation rules at B1]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `future-tense`
- **Form:** *będę* + imperfective infinitive or *-ł* form; perfective present form = future.
- **Use:** both compound variants are standard; perfective future for one result.
- **Pitfalls:** all: *będę* + perfective; en: present of perfective read as present; es, pt-BR, fr: a synthetic future sought for imperfectives.
- **Teach and prove:** plan items with aspect choice. Mastery: 80% correct.
- **Sources:** PSO A1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09: simple and compound future listed at A1; Okiri A2 placement is its own]; SAD [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `genitive-case`
- **Form:** sg *-a*/*-u* (masc., lexical), *-y*/*-i* (fem.), *-a* (neut.).
- **Use:** possession, after *do*, *z* (from), *od*, *u*, *bez*, *dla*, *obok*, after negation and quantities.
- **Pitfalls:** all: *-a* vs *-u* for masculine inanimates (learn per noun); en, zh-Hans: possession by word order (*Anna dom*); es, pt-BR, fr: *de* calqued as *od*.
- **Teach and prove:** endings with every new masculine noun; preposition sorting. Mastery: 80% correct endings.
- **Sources:** PSO A2 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09: genitive functions already at A1, extended at A2]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `dative-case`
- **Form:** sg *-owi* (masc.; *-u* for a few: *bratu*, *ojcu*), *-e*/*-i*/*-y* (fem.) with alternation, *-u* (neut.).
- **Use:** recipient, beneficiary, experiencer; after *dzięki*, *wbrew*, *ku*, *przeciw*.
- **Pitfalls:** all: accusative for recipient; en: *to* calqued as *do*; hi: *ko* maps well to the dative (positive).
- **Teach and prove:** give and help frames. Mastery: 75% correct.
- **Sources:** PSO A2 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `locative-case-full`
- **Form:** *-e* with alternation (hard stems), *-u* (soft, velar masc. and neut.), *-i*/*-y* (fem. soft).
- **Use:** after *w*, *na*, *o*, *przy*, *po*.
- **Pitfalls:** *-e* without the stem change.
- **Teach and prove:** paired with `consonant-alternations`. Mastery: 80% correct.
- **Sources:** PSO A2 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `consonant-alternations`
- **Form:** *r*→*rz*, *t*→*ci*, *d*→*dzi*, *s*→*si*, *k*→*c*, *g*→*dz*, *ch*→*sz*, *ł*→*l*; vowel *a*→*e*, *o*→*e*, *o*→*ó*, *ę*→*ą*.
- **Use:** predictable stem changes across locative, dative, virile plural, comparatives and verbs.
- **Pitfalls:** all: no change, or the change applied to the wrong ending.
- **Teach and prove:** one table, revisited from each case; generation items. Mastery: change applied in 75% of unseen stems.
- **Sources:** SAD [I]; DUN [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `instrumental-case-full`
- **Form:** sg *-em* (masc., neut.), *-ą* (fem.).
- **Use:** with, means of transport, after *być*/*zostać*, after *przed*, *za*, *nad*, *pod*, *między* (location).
- **Pitfalls:** nominative after *być* with nouns; en, es, fr, pt-BR: *by* or *en*/*em* calqued with *z* or *w* for transport (instead of bare instrumental).
- **Teach and prove:** transport and job items. Mastery: 85%.
- **Sources:** PSO A2 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `pronoun-case-forms`
- **Form:** long and short forms (*mnie*/*mi*, *ciebie*/*cię*/*ci*, *jego*/*go*, *jemu*/*mu*); *n-* forms after prepositions (*niego*, *niej*, *nim*, *nich*).
- **Use:** short forms are unstressed clitics; long forms for emphasis and after prepositions.
- **Pitfalls:** all: short form after a preposition; long form unemphasised.
- **Teach and prove:** pronoun substitution items. Mastery: 80%.
- **Sources:** PSO A2 [I]; SAD [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `virile-plural`
- **Form:** *oni*/*one*; past *-li*/*-ły*; adjectives *-i*/*-y* with alternation; nouns *-i*, *-y*, *-owie*.
- **Use:** groups with at least one man take virile forms; everything else non-virile.
- **Pitfalls:** all: non-virile for mixed groups; en: unaware of the split.
- **Teach and prove:** picture groups sorted; past-tense agreement. Mastery: 85% on group descriptions.
- **Sources:** PSO A2 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; SAD [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `plural-cases-basic`
- **Form:** locative *-ach*, instrumental *-ami* (*-mi* few), dative *-om*.
- **Use:** nearly uniform across genders, so easy wins.
- **Pitfalls:** singular endings in plural phrases.
- **Teach and prove:** chunk then rule. Mastery: 85%.
- **Sources:** PSO A2 [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `adjective-declension-singular`
- **Form:** *-ego*, *-emu*, *-ym* (m/n); *-ej*, *-ą* (f); surnames in *-ski*/*-ska*.
- **Use:** agreement through all singular cases.
- **Pitfalls:** *-ą* vs *-ej* confused.
- **Teach and prove:** noun-phrase tiles. Mastery: 80%.
- **Sources:** PSO A2 [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `motion-verbs-determinate`
- **Form:** *iść*/*chodzić*, *jechać*/*jeździć*, *lecieć*/*latać*, *nieść*/*nosić*; prefixes *przy-*, *wy-*, *w-*, *po-*, *od-*, *do-*, *prze-*, *z-*.
- **Use:** one-way now versus habitual or round trips; prefixed forms form aspect pairs with *-chodzić*.
- **Pitfalls:** *iść* for habitual going; en, es, fr, pt-BR: one verb for go, so the determinate/indeterminate split is new; zh-Hans: a partial bridge in *qù*/*zǒu* versus *zuò chē*.
- **Teach and prove:** timeline pictures; prefix-meaning matching. Mastery: 75%.
- **Sources:** PSO A2 [I]; SAD [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `comparative-superlative`
- **Form:** *-szy*, *-ejszy*; *naj-*; *bardziej*, *najbardziej*; suppletive *lepszy*, *gorszy*, *większy*, *mniejszy*; *niż*, *od* + genitive; equality *tak*… *jak*, *taki sam*.
- **Use:** synthetic for short adjectives, analytic for long or participial ones.
- **Pitfalls:** double comparatives; *od* without the genitive; en: *more* + long adjective over-used with short ones; es, pt-BR, fr: analytic *bardziej* for everything.
- **Teach and prove:** comparison of products and places. Mastery: 80%.
- **Sources:** PSO A2 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `dative-experiencer`
- **Form:** dative + predicative adverb or reflexive verb (*mi*, *ci*, *mu*, *jej*).
- **Use:** feelings and states without a nominative subject.
- **Pitfalls:** en, fr, es: nominative *ja* inserted.
- **Teach and prove:** feelings cards. Mastery: 4 of 5 states expressed.
- **Sources:** PSO A2 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `subordinators-basic`
- **Form:** *że*, *bo*, *ponieważ*, *kiedy*, *gdy*, *jak*, *jeśli*, *jeżeli*; comma before them; *żeby*/*aby* + infinitive for purpose with the same subject, as a chunk (*żeby* ranks 77 in the subtitle list [V computed]).
- **Use:** *bo* is casual and never first; *ponieważ* is written and may lead; *żeby* with a different subject waits for `zeby-clauses` (B1).
- **Pitfalls:** *bo* at sentence start; missing comma.
- **Teach and prove:** clause-joining items. Mastery: 80% with comma.
- **Sources:** PSO A2 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; PWN [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `conditional-polite`
- **Form:** *chciałbym*/*chciałabym*, *mógłby*/*mogłaby* (pan/pani) as chunks.
- **Use:** politeness in requests.
- **Pitfalls:** masculine form by female learners; *-bym* split wrongly.
- **Teach and prove:** request role-plays. Mastery: 3 polite requests in own gender.
- **Sources:** PSO A2 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09: tryb przypuszczający at A2]; OpenSubtitles ranks [V computed]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `numerals-and-case`
- **Form:** 1 agrees; a number whose last digit is 2–4, except 12–14, + nominative plural (2–4, 22–24, 32–34…); every other number from 5 up, including 12–14 and compounds ending in 1 (21, 31…), + genitive plural, with a neuter singular verb when the numeral is the subject; *dwa*/*dwie*/*dwaj*/*dwóch*.
- **Use:** counting people and things; ages; prices.
- **Pitfalls:** plural verb with 5+ subjects; *dwa* with feminine nouns; 12–14 treated like 2–4 and 22–24 like 5+; en, es, pt-BR, fr: number agreement copied from the native language (plural verb after every number above one).
- **Teach and prove:** counting pictures of groups. Mastery: 75%.
- **Sources:** PSO A2 [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `time-expressions`
- **Form:** *w* + accusative (days), *o* + locative (clock), *za* + accusative (in), *temu* (ago), *od*… *do* + genitive, *przez* + accusative (duration).
- **Use:** scheduling and narrating.
- **Pitfalls:** *w* with clock times; *przez* vs *za*.
- **Teach and prove:** calendar tasks. Mastery: 80%.
- **Sources:** PSO A2 [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `relative-ktory`
- **Form:** *który*, *która*, *które*, *którzy* in all cases; spoken *co*.
- **Use:** gender and number from the head noun, case from the relative clause.
- **Pitfalls:** case copied from the head noun; en: relative left out (*the man I saw*); zh-Hans: relative clause placed before the noun.
- **Teach and prove:** sentence-combining tiles (learner's own words). Mastery: 75%.
- **Sources:** PSO B1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09: który as relative conjunction first listed at B1]; [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `diminutives`
- **Form:** *-ek*, *-ik*, *-ka*, *-ko*, *-eczek*, *-eczka*, *-uś*, *-unia*; name diminutives.
- **Use:** smallness, affection, politeness softening; extremely frequent in service speech.
- **Pitfalls:** reading diminutives as different words; overusing them with strangers in formal settings.
- **Teach and prove:** pair with base words; recognition first, then forming the diminutive of known bases (*kawa* → *kawka* type) in fill-blank (recall) and in a typed answer or café scene (productive). Mastery: per the rule; productive items use only transparent, frequent bases.
- **Sources:** SAD [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `imperative-full-and-niech`
- **Form:** 2sg from the 3sg present stem: zero, *-j*, *-ij*/*-yj*; 1pl *-my*; 2pl *-cie*; *niech* + 3rd person; *oby* recognised.
- **Use:** commands, suggestions (*-my*), wishes and polite indirect commands (*niech*).
- **Pitfalls:** imperative built from the infinitive; aspect ignored (see B1).
- **Teach and prove:** derive from 3sg; instruction-writing tasks. Mastery: 75% formation.
- **Sources:** PSO A2 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; SAD [I]; added 9 Dec 2026; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `powinien-should`
- **Form:** *powinienem*, *powinnam*, *powinieneś*, *powinnaś*, *powinien*, *powinna*, *powinno*, *powinni*, *powinny*; *powinno się*.
- **Use:** advice and expectation; past with *był* recognised. Frequent (four forms in the top 700 [V computed: FrequencyWords `pl_full`, recounted by the resolver 9 Dec 2026: *powinieneś* 412, *powinienem* 464, *powinien* 563, *powinnam* 648]).
- **Pitfalls:** treated as a regular verb (*powinię*); gender ignored.
- **Teach and prove:** advice tasks in own gender. Mastery: 4 of 5.
- **Sources:** PSO A2 [I]; OpenSubtitles ranks [V computed 9 Dec 2026]; added 9 Dec 2026; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `adverbs-from-adjectives`
- **Form:** *-o* and *-e*/*-ie* (with alternation); comparatives *-ej*; *lepiej*, *gorzej*, *bardziej*, *mniej*.
- **Use:** manner; also predicative states (`dative-experiencer`).
- **Pitfalls:** adjective used as adverb; *-o* vs *-ie* chosen wrongly.
- **Teach and prove:** describe how things are done. Mastery: 75%.
- **Sources:** PSO B2 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09: adverbs formed from adjectives listed under word formation at B2; only comparison of adverbs at A2]; SAD [I]; added 9 Dec 2026; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `ordinals-and-dates`
- **Form:** ordinals as adjectives (*pierwszy*, *drugi*, *trzeci*, *piąty* …); dates as day ordinal in the genitive + month in the genitive; clock times with *o* + ordinal locative; years read with ordinals (recognised at A2, produced from B1); collective numerals *dwoje*, *troje*; *oba*, *obie*, *obaj*.
- **Use:** dates, times, children and mixed pairs. Re-levelled from B1 on 9 Dec 2026 *(judgement)*: dates are A1–A2 survival content in the certificate tradition [I]; A1 keeps only the date chunk of `days-months-seasons`.
- **Pitfalls:** cardinals in dates; nominative month; collective numerals ignored for children; en, es, pt-BR, fr: cardinal day numbers transferred from the native language.
- **Teach and prove:** date and time dictation (typed recall); calendar choice items (recognition); a booking scene giving a date (productive). Mastery: per the rule.
- **Sources:** PSO A2 [I]; re-levelled from B1 on 9 Dec 2026 *(judgement)*; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `shopping-money-vocab`
- **Form:** ~60 lemmas: quantities, packaging, offers, *BLIK*, card, change. Entry data: gender, genitive after quantities.
- **Use:** shops, markets and online orders; paying by card, phone or BLIK.
- **Pitfalls:** genitive after packaging words.
- **Teach and prove:** shopping list and checkout tasks. Mastery: SRS.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I]

### `travel-transport-vocab`
- **Form:** ~60 lemmas: tickets, platforms, delays, apps. Entry data: gender, instrumental for transport.
- **Use:** buying tickets, finding platforms, following announcements and delays.
- **Pitfalls:** *na* vs *do* with stations.
- **Teach and prove:** announcement listening. Mastery: SRS.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I]

### `health-vocab`
- **Form:** ~50 lemmas; *boli* + accusative person. Entry data: gender; pain frame.
- **Use:** the doctor, the pharmacy and saying what is wrong.
- **Pitfalls:** nominative person with *boli*.
- **Teach and prove:** pharmacy role-play. Mastery: SRS.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I]

### `daily-routine-vocab`
- **Form:** ~40 verbs, many with *się*. Entry data: aspect pair, *się*.
- **Use:** describing one's day and habits.
- **Pitfalls:** *się* dropped.
- **Teach and prove:** describe a day. Mastery: SRS.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I]

### `leisure-sports-vocab`
- **Form:** ~50 lemmas: hobbies, sports, *działka*. Entry data: *grać w* + accusative; *grać na* + locative (instruments).
- **Use:** hobbies, matches, the allotment and plans for free time.
- **Pitfalls:** the two *grać* frames.
- **Teach and prove:** hobby surveys. Mastery: SRS.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I]

### `describing-people`
- **Form:** ~50 adjectives and nouns for appearance and character. Entry data: virile plural forms.
- **Use:** describing appearance and character of friends, family and public figures.
- **Pitfalls:** non-virile adjective for men.
- **Teach and prove:** describe a photo. Mastery: SRS.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I]

### `feelings-vocab`
- **Form:** ~40 lemmas, adjectives and dative predicatives. Entry data: personal vs dative construction.
- **Use:** saying how one feels and reacting to news.
- **Pitfalls:** personal construction where dative is needed.
- **Teach and prove:** emotion cards. Mastery: SRS.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I]

### `nature-and-animals-vocab`
- **Form:** ~60 lemmas. Entry data: gender; animate accusative for animals.
- **Use:** trips, the countryside, pets and the weather outside town.
- **Pitfalls:** inanimate accusative for animals.
- **Teach and prove:** picture description. Mastery: SRS.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I]

### `holidays-and-customs-vocab`
- **Form:** ~40 lemmas: *Wigilia*, *opłatek*, *pasterka*, *Wielkanoc*, *święconka*, *Wszystkich Świętych*, *znicz*, *imieniny*, *andrzejki*, *tłusty czwartek*, *pączek*. Entry data: capitalisation, gender, the occasion and its expected behaviour (what a guest brings, what is said).
- **Use:** Christmas Eve, Easter, All Saints' Day, name days: what to say and do as a guest.
- **Pitfalls:** birthday greetings for name days; capitalisation: feast and holy-day names take capitals (*Wigilia*, *Wielkanoc*, *Boże Narodzenie*, *Wszystkich Świętych*), while customs, celebrations and objects are lower case (*imieniny*, *andrzejki*, *tłusty czwartek*, *opłatek*, *pasterka*, *święconka*) [I; check against PWN and the 2026 RJP rules, open in `reviews/pl.md`].
- **Teach and prove:** placed by can-do, not frequency: *wigilię* ranks about 17,000 and *imieniny* about 120,000 in the subtitle list [V computed]. Mastery: SRS plus one situational item per feast.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; [I]; added 9 Dec 2026; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I]

### `wiedziec-znac-umiec`
- **Form:** three verbs and their complements: *wiedzieć* (irregular present *wiem*, *wiesz*, *wiedzą*) with *że*, *czy* or a question word; *znać* (*-m*, *-sz* type) with the object form; *umieć* (*-m*, *-sz* type, *umiem*, *umieją*) with an infinitive; set against *móc* for being able. Scope: these four verbs and their negatives (the genitive after *nie znać*).
- **Use:** *wiedzieć* for facts and answers, *znać* for people, places, languages and works, *umieć* for learnt skills (swimming, a language as a skill), *móc* for possibility or permission. Neutral in every register.
- **Pitfalls:** en: one verb, *know*, so *znać* is used with a clause or *wiedzieć* with a person, and *móc* or *wiedzieć jak* for know how (the *móc* contrast is already flagged in `modal-verbs`); fr, es, pt-BR: two verbs (*savoir*/*connaître*, *saber*/*conocer*, *saber*/*conhecer*) that map only partly: *savoir* or *saber* + infinitive for a skill is *umieć*, not *wiedzieć*; all: the accusative kept after *nie znać* (the genitive is needed, `genitive-of-negation`).
- **Teach and prove:** a contrast card with the three complements; choose-the-verb items keyed to the complement (recognition); typed fill-blank of the right verb and form (recall). Mastery: per the rule (vocabulary: recognition and recall, no productive use required); QA target the right verb in 9 of 10 mixed items.
- **Sources:** SAD [I]; contrast with `modal-verbs` notes [V-doc: this file]; domain `v-confusable-verbs` [V-doc: `docs/languages/STANDARD.md` §3.3]; concept and entry added at the migration, 9 Dec 2026, not seen by reviewers A and B; Pitfalls corrected and prerequisite `genitive-of-negation` added by the post-migration check (reviewer C, `reviews/pl.md`) [I]

### `nasal-vowel-variants`
- **Form:** *ę*/*ą* before stops (*en*/*on* with *m*, *n*, *ń*, [ŋ]), before *l*/*ł* (denasalised), final *ą* nasal, final *ę* oral. Minimal-pair families: final *-ą* vs *-a*: feminine instrumental or accusative against the nominative (adjective and noun endings).
- **Use:** following natural speech, where ą and ę change with the next consonant; final -ą carries grammar.
- **Pitfalls:** fr, pt-BR: a nasal vowel kept before stops where Polish has a vowel plus a nasal consonant; all: final -ą denasalised, losing the case ending.
- **Teach and prove:** listening to grammar-bearing *-ą*. Mastery: 85% discrimination of final *-ą*. Scoring: feedback only. Full target, errors and scoring: `docs/curriculum/phonology/pl.md`.
- **Sources:** DUN [I]; MAD [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I], Pitfalls from the hard-contrast table (`docs/curriculum/phonology/pl.md`, Concept notes) [I]

### `consonant-clusters`
- **Form:** initial clusters of up to four consonants without epenthesis. Minimal-pair families: none; cluster-length ladders.
- **Use:** frequent words begin with long clusters; inserted vowels make them hard to understand.
- **Pitfalls:** es: e inserted before s-clusters; zh-Hans, hi: vowels inserted inside clusters.
- **Teach and prove:** build-up drills (practice). Mastery: QA target 80% on syllable-count items. Scoring: feedback only (transcript shows dropped or inserted syllables); proven by syllable-count choice items. Full target, errors and scoring: `docs/curriculum/phonology/pl.md`.
- **Sources:** DUN [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I], Pitfalls from the hard-contrast table (`docs/curriculum/phonology/pl.md`, Concept notes) [I]

### `stress-exceptions-and-variation`
- **Form:** careful norm: antepenultimate in past *-liśmy*/*-liście*, in the conditional singular and 3pl (*-łbym*, *-łbyś*, *-łby*, *-liby*) and in *-yka*/*-ika* loans; fourth from the end in the conditional *-libyśmy*/*-libyście*; everyday penultimate accepted throughout. Minimal-pair families: none.
- **Use:** news reading and careful speech use the careful stress; everyday speech uses the regular stress.
- **Pitfalls:** all: the careful stress required where the everyday stress is accepted, or the reverse in reading-aloud tasks.
- **Teach and prove:** recognition in news speech. Mastery: recognition only *(judgement)*. Scoring: both accepted. Full target, errors and scoring: `docs/curriculum/phonology/pl.md`.
- **Sources:** DUN [I]; PWN [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I], Pitfalls from the hard-contrast table (`docs/curriculum/phonology/pl.md`, Concept notes) [I]

### `everyday-connectors`
- **Form:** *i*, *a*, *ale*, *bo*, *więc*, *potem*, *później*.
- **Use:** Short connected messages. Register: *bo* informal.
- **Pitfalls:** all: bo in formal writing; a and ale confused.
- **Teach and prove:** join 3 sentences. Mastery: 3 connectors used correctly.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `invitations-and-arrangements`
- **Form:** *mieć ochotę na* + accusative; *może* + 1pl future; *nie* + *móc* + *bo* for declining.
- **Use:** Plans with friends and colleagues. Register: *ty* vs *pan*/*pani* versions.
- **Pitfalls:** en: a bare nie without a reason when declining; ty and pan versions mixed.
- **Teach and prove:** chat role-play. Mastery: invite, accept, decline with reason.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `online-transactions`
- **Form:** form labels, confirmation messages, imperatives of apps.
- **Use:** Booking, ordering, registering. Register: apps use *ty* or impersonal; banks *pan*/*pani* or impersonal.
- **Pitfalls:** all: app imperatives copied into human messages; form labels misread.
- **Teach and prove:** mock booking flow. Mastery: completed.
- **Sources:** CEFR can-do layer, as French D9 [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `relaying-the-main-point`
- **Form:** *pisać* or *mówić* + *że*.
- **Use:** Passing on a notice. Register: neutral.
- **Pitfalls:** all: reported content with the wrong person ending after pisać, że.
- **Teach and prove:** read and relay. Mastery: main point relayed.
- **Sources:** CEFR can-do layer, as French D9 [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `group-task-language`
- **Form:** 1pl imperatives (*-my*), *może*, *myśleć* in questions.
- **Use:** Simple shared task. Register: *ty* among peers.
- **Pitfalls:** all: a 2sg imperative or a plain 1pl statement where the 1pl imperative (*-my*) is meant; bare imperatives to peers sound bossy.
- **Teach and prove:** planning task. Mastery: 3 moves used.
- **Sources:** CEFR can-do layer, as French D9 [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `telling-what-you-did`
- **Form:** past with gender, aspect, *potem*.
- **Use:** Weekend, trip, work. Register: neutral.
- **Pitfalls:** all: imperfective for one completed event or the reverse; gender endings slip.
- **Teach and prove:** 5-event narrative. Mastery: aspect right in 4 of 5.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `polite-requests`
- **Form:** *czy* + conditional of *móc* + *pan*/*pani*; *chwileczkę*.
- **Use:** Service, offices, neighbours. Register: bare imperative is rude to strangers.
- **Pitfalls:** en: bare imperatives to strangers; fr: wy as polite singular (from vous).
- **Teach and prove:** rewrite rude requests politely. Mastery: 4 of 5.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `informal-messages`
- **Form:** abbreviations (*nwm*, *pzdr*, *xD*), no diacritics, *hej*.
- **Use:** Chats. Register: never in formal emails.
- **Pitfalls:** all: chat abbreviations in formal emails.
- **Teach and prove:** read real-style chats written by Okiri, not quoted (recognition); expand an abbreviation and choose the register (recall); write a short chat message in a Text scene (it serves `cando.a2.writing` and `cando.a2.online`). Mastery: per the rule.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `titles-and-address`
- **Form:** *pan*/*pani* + first name (vocative), surname, or title (*doktor*, *profesor*, *dyrektor*, *mecenas*).
- **Use:** Work, university, medicine. Register: surname-only address is cold or official; first name alone needs a *ty* relationship.
- **Pitfalls:** en: surname alone or first name alone to an adult stranger; the vocative forgotten after pan.
- **Teach and prove:** address choice items. Mastery: 85%.
- **Sources:** PSO A2 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09: vocative at A2]; [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]


## B1

### `conditional-full`
- **Form:** *-ł-* form + *-bym*, *-byś*, *-by*, *-byśmy*, *-byście*; past conditional (*byłby* + *-ł*) recognised. Two cases kept apart: (1) the conjunctions *żeby*, *aby*, *gdyby*, *jakby*, always written as one word and taking the person endings (*gdybym*, *żebyś*); (2) the mobile conditional *by* after other words (pronouns, adverbs, and conjunctions such as *czy*), which carries the person ending in speech and is written apart under the 2026 rules.
- **Use:** hypotheticals, wishes, politeness.
- **Pitfalls:** stress put on *-by-* forms wrongly (careful norm in `stress-exceptions-and-variation`); gender omitted; *gdy by* or *że by* written for the conjunctions *gdyby* and *żeby*; *by* written attached after conjunctions such as *czy*, where the 2026 rules write it apart [V-doc: map, RJP-2026; the RJP rule number is not yet cited, open]; en, fr: *would* rendered by a future form.
- **Teach and prove:** all persons in own gender; *by* placement tiles. Mastery: 80%.
- **Sources:** PSO B1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; SAD [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `if-clauses-jesli-gdyby`
- **Form:** *jeśli*/*jeżeli*/spoken *jak* + indicative; *gdyby* + person ending + *-ł* form, main clause conditional.
- **Use:** real versus unreal; no tense backshift.
- **Pitfalls:** en, fr, es: conditional inside the *gdyby* clause duplicated; *jeśli* with conditional.
- **Teach and prove:** sort real/unreal; transform. Mastery: 75%.
- **Sources:** PSO B1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `zeby-clauses`
- **Form:** *żeby*/*aby* + *-ł* form with person ending (*żebym*, *żebyś*), or + infinitive with the same subject.
- **Use:** purpose, wishes about others, indirect requests (*chcieć*, *prosić*, *powiedzieć* in request sense).
- **Pitfalls:** es, fr, pt-BR: present tense after *żeby* (subjunctive transfer); en: infinitive with a different subject.
- **Teach and prove:** same-subject vs different-subject contrast. Mastery: 75%.
- **Sources:** PSO B1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09: żeby already in the A2 conjunction list]; OpenSubtitles ranks [V computed]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `plural-declension-full`
- **Form:** genitive plural *-ów*, *-i*/*-y*, zero with vowel insertion (*-ek* type); virile accusative = genitive.
- **Use:** writing and numbers 5+.
- **Pitfalls:** *-ów* overused for feminines; zero ending missed; en, zh-Hans: the virile accusative left in the nominative (`virile-plural`).
- **Teach and prove:** noun-type sorting; dictionary look-up habit. Mastery: 70% on unseen nouns.
- **Sources:** PSO B1 [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `passive-and-impersonal`
- **Form:** *-no*/*-to* impersonal; impersonal *się* + 3sg (also on signs); *być*/*zostać* + passive participle **recognised only here**.
- **Use:** *-no*/*-to* and *się* are far more frequent than *zostać* passives in everyday text [I].
- **Pitfalls:** en: *zostać* passive everywhere; a subject added to *-no*/*-to*; plural verb with impersonal *się*.
- **Teach and prove:** recognition of all three in notices (including *zostać* passives); recall and the productive use only on *-no*/*-to* and impersonal *się* (transformation items, a typed notice). Productive *być*/*zostać* passives are proven in `passive-participles`, which teaches the participle. Mastery: per the rule.
- **Sources:** PSO B2 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09: strona bierna and formy bezosobowe, both "w ograniczonym zakresie", first listed at B2]; SAD [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `passive-participles`
- **Form:** *-ny*, *-ony*, *-ty* with alternations; short neuter forms on signs; *być*/*zostać* + participle as the passive, with agreement.
- **Use:** passive voice, adjectives, notices.
- **Pitfalls:** *-ony* vs *-ny* stem choice; participle not agreeing with the subject; en: *zostać* passive where *-no*/*-to* is idiomatic.
- **Teach and prove:** sign reading (recognition); derivation (recall); a typed *zostać* passive in a report-style item (productive). Mastery: per the rule.
- **Sources:** PSO B2 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09: imiesłowy przymiotnikowe czynne i bierne first listed at B2]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `aspect-in-narrative-and-commands`
- **Form:** imperfective imperative under negation; perfective for one-off requests; imperfective for invitations.
- **Use:** narrative background vs events; politeness of the imperfective imperative.
- **Pitfalls:** negated perfective imperative (a warning, not a prohibition); en: aspect chosen by English tense; es, pt-BR, fr: imperfect/preterite mapping used for commands, where it does not apply.
- **Teach and prove:** narrative tagging; command choice. Mastery: 80%.
- **Sources:** PSO B1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09: aspect use at B1]; SAD [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `prefixed-verbs-meaning`
- **Form:** *na-*, *pod-*, *prze-*, *za-*, *wy-*, *od-*, *do-*, *roz-*, *u-* with core meanings.
- **Use:** prefixes perfectivise and add meaning; derived imperfectives in *-ywać*.
- **Pitfalls:** prefixed perfective treated as a synonym of the base.
- **Teach and prove:** family cards from one base verb. Mastery: meaning matched 70%.
- **Sources:** SAD [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `indefinite-and-negative-pronouns`
- **Form:** *-ś* series (*ktoś*, *coś*, *gdzieś*, *kiedyś*, *jakiś*); *-kolwiek*; *byle*; *ni-* series.
- **Use:** some vs any vs none; *-kolwiek* free choice.
- **Pitfalls:** en: "anything" rendered with *nic* without negation.
- **Teach and prove:** choose by context. Mastery: 75%.
- **Sources:** PSO B1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `indirect-speech-and-questions`
- **Form:** *że* for statements, *czy* for yes/no, question word for open questions; tense unchanged.
- **Use:** reporting.
- **Pitfalls:** en: backshift; *że* + *czy* doubled.
- **Teach and prove:** reporting items. Mastery: 80%.
- **Sources:** PSO B2 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09: mowa niezależna i zależna first listed at B2; czy as conjunction at A2]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `verbal-nouns-nie`
- **Form:** *-nie*, *-cie* from the passive participle stem; aspect kept.
- **Use:** activities, nominal style, notices.
- **Pitfalls:** stem formed from the infinitive.
- **Teach and prove:** derivation items. Mastery: 70%.
- **Sources:** SAD [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `connector-adverbs`
- **Form:** *więc*, *dlatego*, *jednak*, *zatem*, *mimo to*, *przecież*.
- **Use:** *przecież* marks shared knowledge, often with mild reproach.
- **Pitfalls:** *przecież* used as "however".
- **Teach and prove:** connector choice; tone listening. Mastery: 75%.
- **Sources:** PSO B1 [I]; [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `word-order-and-emphasis`
- **Form:** neutral SVO; given before new; focus at the end.
- **Use:** order signals information status, not grammatical role.
- **Pitfalls:** en: rigid SVO producing odd focus.
- **Teach and prove:** answer-to-question ordering. Mastery: 70%.
- **Sources:** SAD [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `reflexive-swoj`
- **Form:** *swój* (agrees like *mój*).
- **Use:** subject-oriented possession, obligatory in standard speech in most contexts.
- **Pitfalls:** *jego* where *swój* is needed (changes meaning); en, fr, es, pt-BR: no subject-oriented possessive in the native language, so *mój*/*jego* used throughout; hi: *apnā* is a close bridge (positive).
- **Teach and prove:** ambiguity pictures. Mastery: 75%.
- **Sources:** PSO A2 for swój, B1 for siebie and się [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `verb-government`
- **Form:** verbs + case or preposition (*czekać na*, *pytać o*, *bać się* + genitive, *szukać* + genitive, *interesować się* + instrumental); the partitive genitive after perfective verbs of taking and consuming (*napić się* + genitive; *kupić*, *nalać* + genitive of a mass noun, some of).
- **Use:** learnt as units on each verb card; the partitive genitive means "some of" against the accusative "the whole".
- **Pitfalls:** accusative by default; en, es, fr, pt-BR: the native preposition calqued (*czekać dla*); fr: the partitive article sought.
- **Teach and prove:** verb cards show government. Mastery: 70%.
- **Sources:** PSO B1 [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `mobile-person-endings-recognition`
- **Form:** *-(e)m*, *-(e)ś*, *-śmy*, *-ście* attached to a preceding word.
- **Use:** casual speech only; **recognition only**.
- **Pitfalls:** forms misread as a different word (*gdzieś* "somewhere" vs *gdzie* + *-ś*).
- **Teach and prove:** listening items only; FE-21 exemption needed [V-doc: map, "Proving content"]. Mastery: recognition 80%.
- **Sources:** SAD [I]; [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `spelling-o-u-rz-z-ch-h`
- **Form:** *ó* where it alternates with *o*; *rz* where it alternates with *r*; *ż* with *g*, *z*, *s*; *h* in loans and *ch* elsewhere.
- **Use:** spelling only (no sound difference).
- **Pitfalls:** all learners and many natives.
- **Teach and prove:** word-family items; graded as spelling. Mastery: 80% on dictations.
- **Sources:** PWN [I]; RJP [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `two-way-prepositions`
- **Form:** location *w*/*na* + locative; direction *do* + genitive (w-places) or *na* + accusative (na-places), with *w* + accusative only in fixed chunks (*w prawo*, *w góry*, *w drogę*); *nad*, *pod*, *przed*, *za*, *między* + instrumental (location) or accusative (direction); source *z*, *od*, *spod*, *zza* + genitive. Posture and placement pairs: *stać*/*stawiać*, *leżeć*/*kłaść*, *wisieć*/*wieszać* (location verb + locative or instrumental; placement verb + accusative of direction).
- **Use:** where vs where to vs where from triads; cross-reference `motion-to-places`.
- **Pitfalls:** location case after motion verbs; *w* + accusative produced for going into a shop (the norm is *do* + genitive); *leżeć* used for "put down"; en, es, fr, pt-BR: *in*, *en*, *em* calqued as *w* for direction.
- **Teach and prove:** triad cards; picture-motion items; posture and placement pairs with pictures. Mastery: per the rule.
- **Sources:** PSO B1 [I]; SAD [I]; added 9 Dec 2026; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `time-clauses-zanim-dopoki`
- **Form:** *zanim*, *dopóki* (with *nie* meaning "until"), *odkąd*, *aż*, *jak tylko*, *gdy*.
- **Use:** *dopóki nie* + perfective = until; *aż* also "until"; *zanim* usually perfective.
- **Pitfalls:** en: omitting *nie* after *dopóki*; aspect mismatch. *zanim* ranks 249, *dopóki* 484 in the subtitle list [V computed].
- **Teach and prove:** timeline pictures; clause joining. Mastery: 70%.
- **Sources:** PSO B2 for zanim, C1 for dopóki and aż [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; SAD [I]; added 9 Dec 2026; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `reflexive-siebie-and-reciprocals`
- **Form:** *siebie* (gen./acc.), *sobie* (dat./loc.), *sobą* (instr.); *się*; *nawzajem*; *jeden drugiego*.
- **Use:** reflexive after prepositions and for emphasis; *się* or *siebie* for reciprocals; *sobie* also as an ethical dative in speech.
- **Pitfalls:** *się* after prepositions; *nawzajem* only known as the reply "same to you".
- **Teach and prove:** pronoun choice after prepositions. Mastery: 75%.
- **Sources:** SAD [I]; added 9 Dec 2026; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `causation-kazac-pozwolic`
- **Form:** *kazać* + dative + infinitive; *pozwolić* + dative + infinitive; *dać* + infinitive; *zmusić* + accusative + *do* + genitive.
- **Use:** making, letting and forcing; no causative morphology.
- **Pitfalls:** accusative person with *kazać*; *zrobić* used as "make someone".
- **Teach and prove:** situation items with the four verbs. Mastery: 70%.
- **Sources:** SAD [I]; added 9 Dec 2026; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `work-and-study-vocab`
- **Form:** ~120 lemmas: workplaces, contracts (*umowa o pracę*, *umowa zlecenie* as citation terms), schooling, *matura*. Entry data: gender, government of verbs.
- **Use:** jobs, contracts, school and university, applications and meetings.
- **Pitfalls:** *praca* vs *robota* register.
- **Teach and prove:** CV and meeting tasks. Mastery: SRS.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I]

### `technology-internet-vocab`
- **Form:** ~80 lemmas; English loans with Polish inflection and spelling. Entry data: gender assigned to loans, declension.
- **Use:** phones, apps, accounts and online life.
- **Pitfalls:** loans left uninflected.
- **Teach and prove:** app and settings language. Mastery: SRS.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I]

### `housing-vocab`
- **Form:** ~70 lemmas: *blok*, *kamienica*, *czynsz*, *kaucja*, bills. Entry data: gender, plural-only nouns.
- **Use:** renting, flat viewings, bills and repairs.
- **Pitfalls:** *mieszkanie* vs *pokój*.
- **Teach and prove:** rental ad reading. Mastery: SRS.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I]

### `everyday-admin-vocab`
- **Form:** ~60 lemmas: *urząd*, *wniosek*, *meldunek*, *PESEL*, *NIP*. Entry data: gender, abbreviations and how they are read.
- **Use:** offices, registration, forms and identity numbers.
- **Pitfalls:** abbreviations read letter by letter where a word reading is used.
- **Teach and prove:** form reading. Mastery: SRS.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I]

### `false-friends`
- **Form:** ~40 per native language, e.g. labels *ewentualnie*, *aktualny*, *dokładnie*, *konkurs*, *sympatyczny*, *ordynarny*, *pensja*. Entry data: native-language trap and true meaning.
- **Use:** reading and listening where a familiar-looking word means something else.
- **Pitfalls:** by native language (en: *aktualny*; es, pt-BR: *ewentualnie*; fr: *sympatyczny*).
- **Teach and prove:** keyed contrast cards. Mastery: 85% recognition.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I]

### `everyday-slang-and-loans`
- **Form:** ~50 items (*spoko*, *luz*, *serio*, *ogarnąć*, *masakra*, *beka*). Entry data: register tag, age tag, date checked (slang ages fast).
- **Use:** following vlogs, chats and casual talk among peers.
- **Pitfalls:** slang in formal tasks.
- **Teach and prove:** recognition in vlogs; recall by typing the slang word for a gloss in an informal chat item. Mastery: per the rule.
- **Sources:** OpenSubtitles ranks [V computed]; [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I]

### `connected-speech-reductions`
- **Form:** reduced *jest*, *w ogóle*, cluster simplification (*-ść* + consonant), *trzy* as *czy* in fast speech [I]. Minimal-pair families: none.
- **Use:** following fast speech in clips; recognition only.
- **Pitfalls:** all: reductions imitated in formal tasks; fast forms not recognised.
- **Teach and prove:** fast vs careful listening pairs. Mastery: dictation of fast clips 70%. Scoring: recognition only; never required. Full target, errors and scoring: `docs/curriculum/phonology/pl.md`.
- **Sources:** DUN [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I], Pitfalls from the hard-contrast table (`docs/curriculum/phonology/pl.md`, Concept notes) [I]

### `intonation-patterns`
- **Form:** falling statements, list rises, surprise and polite melodies. Minimal-pair families: neutral vs surprised readings of one word.
- **Use:** statements, lists, surprise and politeness are carried by melody.
- **Pitfalls:** zh-Hans: pitch on words; fr: phrase-final rises transferred; en: rising statements.
- **Teach and prove:** shadowing. Mastery: discrimination 80%. Scoring: feedback only. Full target, errors and scoring: `docs/curriculum/phonology/pl.md`.
- **Sources:** DUN [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I], Pitfalls from the hard-contrast table (`docs/curriculum/phonology/pl.md`, Concept notes) [I]

### `assimilation-across-words`
- **Form:** voicing across word boundaries; one-letter prepositions *w*, *z* assimilating to the next word. Minimal-pair families: *w* read [f] before voiceless consonants.
- **Use:** following speech where prepositions and word ends assimilate to the next word.
- **Pitfalls:** all: one-letter prepositions said as separate syllables; en: voicing kept across word boundaries.
- **Teach and prove:** reading phrases. Mastery: feedback. Scoring: feedback only. Full target, errors and scoring: `docs/curriculum/phonology/pl.md`.
- **Sources:** DUN [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I], Pitfalls from the hard-contrast table (`docs/curriculum/phonology/pl.md`, Concept notes) [I]

### `discourse-particles`
- **Form:** *no*, *przecież*, *chyba*, *właśnie*, *jakby*, *w sumie*, *czyli*, *weź*, *dobra*, enclitic *-że*, focus particles *nawet*, *tylko*, *też*.
- **Use:** Everyday conversation. Register: most are spoken; *przecież* can sound reproachful.
- **Pitfalls:** all: przecież used where it sounds reproachful; particles overused.
- **Teach and prove:** clip-based meaning-in-context items. Mastery: 75% comprehension.
- **Sources:** [I]; OpenSubtitles ranks [V computed]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `spoken-fillers`
- **Form:** *yyy*, *no*, *wiesz*, *znaczy*, *jakby*.
- **Use:** Holding the floor. Register: natural in speech, avoided in presentations.
- **Pitfalls:** all: English fillers in Polish speech; fillers in presentations.
- **Teach and prove:** shadowing. Mastery: used in a 1-minute monologue.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `idioms`
- **Form:** ~60 frequent idioms, each as a citation form with gloss.
- **Use:** Everyday speech. Register: tagged neutral or colloquial.
- **Pitfalls:** all: literal translation of idioms from the native language.
- **Teach and prove:** match meaning; use in context. Mastery: SRS.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `sequencing-a-story`
- **Form:** *najpierw*, *potem*, *następnie*, *w końcu*, aspect contrast.
- **Use:** Telling a story or a plot. Register: neutral.
- **Pitfalls:** all: aspect not changed between background and events.
- **Teach and prove:** retell a clip. Mastery: rated by AI rubric.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `expressing-opinion`
- **Form:** *myśleć* + *że*, *moim zdaniem*, *wydawać się* with dative + *że*.
- **Use:** Discussion. Register: neutral.
- **Pitfalls:** all: wydawać się without the dative person; en: calqued opinion frames.
- **Teach and prove:** opinion prompts. Mastery: 3 frames used.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `cause-and-consequence`
- **Form:** *bo*, *ponieważ*, *dlatego*, *więc*, *przez to*.
- **Use:** Explaining. Register: *bo* informal.
- **Pitfalls:** all: bo in formal writing; dlatego and więc in the wrong clause.
- **Teach and prove:** cause-result chains. Mastery: 4 connectors.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `complaints-and-problems`
- **Form:** conditional requests, *niestety*, *problem z* + instrumental.
- **Use:** Shop, office, landlord. Register: *pan*/*pani* throughout.
- **Pitfalls:** en: directness misjudged in either direction; ty to staff.
- **Teach and prove:** complaint role-play. Mastery: rubric.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `hopes-plans-ambitions`
- **Form:** *mieć nadzieję*, *planować*, *zamierzać*, future, conditional.
- **Use:** Future talk. Register: neutral.
- **Pitfalls:** all: the future in the wrong aspect; mieć nadzieję without że.
- **Teach and prove:** plan description. Mastery: rubric.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `online-comments-and-replies`
- **Form:** reply openers, agreement and disagreement tokens.
- **Use:** Social media, forums. Register: informal; diacritics optional.
- **Pitfalls:** all: formal register in casual threads or the reverse.
- **Teach and prove:** reply to Okiri-written posts. Mastery: rubric.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `summarising-a-short-text`
- **Form:** *mówić o* + locative, reporting verbs + *że*.
- **Use:** Passing on a clear text. Register: neutral.
- **Pitfalls:** all: copying sentences instead of reporting with że.
- **Teach and prove:** 3-sentence summary. Mastery: rubric.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `checking-understanding`
- **Form:** *czyli*, *rozumieć* + *że* in a question, repeat-back with *że*.
- **Use:** Confirming details. Register: neutral.
- **Pitfalls:** all: repeat-back with the wrong person endings.
- **Teach and prove:** dialogue gap tasks. Mastery: used twice.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `informal-go-between`
- **Form:** *mówi*, *pyta*, *czy*, *że*.
- **Use:** Interpreting between friends. Register: informal.
- **Pitfalls:** all: czy dropped in reported yes/no questions; person endings not shifted.
- **Teach and prove:** three-way role-play. Mastery: rubric.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `formal-register`
- **Form:** *Szanowni Państwo*, *Szanowna Pani*, *Szanowny Panie* (vocative), *Z poważaniem*, *Pozdrawiam* (semi-formal); capitalised *Pan*, *Pani* in letters.
- **Use:** Formal letters and emails. Register: *Cześć* never; *Witam* is debated as presumptuous [I].
- **Pitfalls:** en: Cześć or Hej in formal emails; the vocative missed in Szanowny Panie.
- **Teach and prove:** email openers and closers. Mastery: correct frame in 3 emails.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `spoken-vs-written-polish`
- **Form:** relative *co*, *jak* for *jeśli*, particles, *tą* vs *tę*.
- **Use:** Choosing forms by medium. Register: spoken forms flagged in formal writing.
- **Pitfalls:** all: spoken co and jak for jeśli in formal writing; tą for tę in writing.
- **Teach and prove:** convert spoken to written. Mastery: 4 of 5 conversions.
- **Sources:** [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `indirect-politeness`
- **Form:** conditional, *chyba*, *może*, *trochę*, diminutives.
- **Use:** Softening. Register: over-softening sounds insincere in close relationships.
- **Pitfalls:** all: requests without the conditional; over-softening with close friends.
- **Teach and prove:** soften blunt statements. Mastery: rubric.
- **Sources:** [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]


## B2

### `passive-and-nominal-style`
- **Form:** *-no*/*-to*, *zostać* passive, verbal nouns, genitive chains.
- **Use:** news, reports, official text.
- **Pitfalls:** over-nominalised learner prose; genitive chain endings.
- **Teach and prove:** unpacking nominal sentences (recognition); rewriting a verbal clause in the *-no*/*-to* or nominal form in fill-blank (recall); a typed report sentence in nominal style (productive). Mastery: per the rule.
- **Sources:** SAD [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `active-participles`
- **Form:** adjectival *-ący*; adverbial *-ąc*; *-wszy*/*-łszy* recognised.
- **Use:** written style; *-ąc* in speech for simultaneous action.
- **Pitfalls:** *-ąc* from perfective verbs.
- **Teach and prove:** derivation; *-wszy* recognition only. Mastery: 70%.
- **Sources:** PSO B2 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; SAD [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `conditional-past-and-concession`
- **Form:** *byłby* + *-ł*; *chociaż*, *choć*, *mimo że*, *nawet jeśli*, *aczkolwiek*.
- **Use:** regrets, counterfactuals, concessions.
- **Pitfalls:** *mimo* + *że* vs *mimo* + genitive confused.
- **Teach and prove:** regret and concession prompts. Mastery: 70%.
- **Sources:** PSO B2 [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `prefix-figurative-meanings`
- **Form:** *na-* + *się* (to satiety), *wy-* + *się* (thoroughly), *roz-* + *się* (inception), *prze-* (excess).
- **Use:** idiomatic aktionsart.
- **Pitfalls:** literal readings.
- **Teach and prove:** meaning matching. Mastery: 70%.
- **Sources:** SAD [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `word-formation`
- **Form:** *-ość*, *-anie*, *-ciel*, *-nik*, *-ski*, *-owy*, *nie-*, augmentative *-isko*, feminine *-ka*.
- **Use:** productive derivation.
- **Pitfalls:** wrong suffix for agent nouns.
- **Teach and prove:** derive and guess. Mastery: 70%.
- **Sources:** SAD [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `irregular-and-mixed-nouns`
- **Form:** *człowiek*/*ludzie*, *rok*/*lata*, *ręka*, *oko*, *ucho*, *dziecko*, *przyjaciel*, masculine *-a* nouns, *-um* loans.
- **Use:** high frequency, so must be automatic.
- **Pitfalls:** regularisation.
- **Teach and prove:** targeted SRS. Mastery: 85%.
- **Sources:** PSO B2 [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `correlative-structures`
- **Form:** *to*, *co*; *ten*, *kto*; *tam*, *gdzie*; *tak*, *żeby*; *tyle*, *ile*; *to*… *że* with case on *to*; comparative correlative *im* … *tym* + comparatives.
- **Use:** complement clauses after prepositions need *to* in the right case.
- **Pitfalls:** omitted correlative after prepositions; en: *the more … the more* rendered word for word instead of *im* … *tym*.
- **Teach and prove:** sentence-combining. Mastery: 70%.
- **Sources:** SAD [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `iterative-verbs-and-aspect-nuance`
- **Form:** *bywać*, *-ywać* iteratives (*czytywać* recognised); colloquial resultative *mieć* + passive participle recognised.
- **Use:** habitual and stylistic aspect choices.
- **Pitfalls:** iteratives produced where plain imperfective suffices; en: *used to* rendered by an iterative every time.
- **Teach and prove:** recognition of the rarer iteratives and the *mieć* resultative; recall and productive use on *bywać* and on the aspect choices in fill-blank and a typed answer. Mastery: per the rule (the rarer iteratives are never asked for in production).
- **Sources:** SAD [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `reported-speech-podobno`
- **Form:** *podobno*, *ponoć*, *rzekomo*, *jakoby*; reporting verbs (*twierdzić*, *zapewniać*, *zarzucać*).
- **Use:** distance and stance; lexical reportives.
- **Pitfalls:** *rzekomo* read as neutral.
- **Teach and prove:** stance identification in news. Mastery: 75%.
- **Sources:** SAD [I]; [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `sie-and-clitic-placement`
- **Form:** clitic cluster order (dative before accusative pronoun; *się* placement relative to *nie* and short pronouns).
- **Use:** clitics normally sit next to their verb; in long sentences they sound natural near the start of the clause. Clause-final *się* after its verb is normal and never an error.
- **Pitfalls:** in long sentences, a clitic left far from its verb at the end (a style point, flagged with a note, not marked wrong); dative and accusative short pronouns in the wrong order.
- **Teach and prove:** reorder tiles. Mastery: 70%.
- **Sources:** SAD [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `numeral-declension`
- **Form:** *dwóch*, *dwom*, *dwoma*; *trzech*, *trzem*, *trzema*; *pięciu*, *pięcioma*; *stu*; *tysiąca*.
- **Use:** written and read-aloud numbers in all cases; speech simplifies.
- **Pitfalls:** nominative numerals after prepositions.
- **Teach and prove:** reading statistics aloud. Mastery: 65%.
- **Sources:** PSO B2 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `news-and-media-vocab`
- **Form:** ~150 lemmas. Entry data: register tag, collocations.
- **Use:** following news, headlines and broadcasts.
- **Pitfalls:** headline ellipsis misread.
- **Teach and prove:** headline paraphrase. Mastery: SRS.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I]

### `society-politics-vocab`
- **Form:** ~150 lemmas: *Sejm*, *Senat*, *województwo*, *gmina*, *powiat*. Entry data: capitalisation, abbreviations.
- **Use:** public debate, elections, local and national government.
- **Pitfalls:** administrative levels confused.
- **Teach and prove:** neutral, balanced texts written by Okiri (`docs/languages/pl.md` §6). Mastery: SRS.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I]

### `business-and-economy-vocab`
- **Form:** ~120 lemmas. Entry data: collocations.
- **Use:** work, prices, companies and economic news.
- **Pitfalls:** loan vs native term register.
- **Teach and prove:** report reading. Mastery: SRS.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I]

### `science-environment-vocab`
- **Form:** ~120 lemmas. Entry data: Latinate vs native doublets.
- **Use:** science reporting, climate and the environment.
- **Pitfalls:** stress on Latinate words.
- **Teach and prove:** explainer clips. Mastery: SRS.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I]

### `arts-culture-vocab`
- **Form:** ~120 lemmas. Entry data: genre terms.
- **Use:** books, films, music, theatre and games; reviews and recommendations.
- **Pitfalls:** none specific.
- **Teach and prove:** reviews. Mastery: SRS.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I]

### `word-building`
- **Form:** strategy: roots, prefixes, suffixes; guessing unknown words. Entry data: root families linked in the lexicon.
- **Use:** guessing and building words from known roots, prefixes and suffixes in reading.
- **Pitfalls:** false segmentation.
- **Teach and prove:** guess-the-meaning items. Mastery: 70%.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I]

### `regional-standard-pronunciation`
- **Form:** Kraków–Poznań sandhi voicing vs Warsaw devoicing across words; regional melodies. Minimal-pair families: none.
- **Use:** following educated speakers from Kraków and Poznań; recognition only.
- **Pitfalls:** all: regional voicing taken for an error.
- **Teach and prove:** regional clip listening. Mastery: comprehension. Scoring: recognition only; never marked wrong. Full target, errors and scoring: `docs/curriculum/phonology/pl.md`.
- **Sources:** DUN [I]; MAD [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I], Pitfalls from the hard-contrast table (`docs/curriculum/phonology/pl.md`, Concept notes) [I]

### `reading-aloud-standard`
- **Form:** careful nasal vowels, numerals, careful stress of *-liśmy* and the conditional (fourth from the end in *-libyśmy*). Minimal-pair families: none.
- **Use:** reading a text aloud in the careful norm (presentations, formal speech).
- **Pitfalls:** all: spelling pronunciation of nasal vowels; numerals read in the wrong case.
- **Teach and prove:** read a news paragraph (practice). Mastery: QA target 85% on careful-norm choice items. Scoring: feedback only (transcript plus notes); proven by choice items on careful stress and nasal realisation (`docs/curriculum/phonology/pl.md`). Full target, errors and scoring: `docs/curriculum/phonology/pl.md`.
- **Sources:** DUN [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I], Pitfalls from the hard-contrast table (`docs/curriculum/phonology/pl.md`, Concept notes) [I]

### `argument-connectors`
- **Form:** *po pierwsze*, *poza tym*, *co więcej*, *niemniej*, *w związku z tym*.
- **Use:** Argued text. Register: written and formal speech.
- **Pitfalls:** all: written connectors in casual speech.
- **Teach and prove:** essay outlines. Mastery: rubric.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `concession-and-opposition`
- **Form:** *co prawda*… *ale*, *chociaż*, *natomiast*.
- **Use:** Weighing views. Register: neutral to formal.
- **Pitfalls:** all: co prawda without its ale; natomiast used as but in one clause.
- **Teach and prove:** pros and cons. Mastery: rubric.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `facilitating-a-discussion`
- **Form:** inviting turns with *pan*/*pani* or *ty*; summarising.
- **Use:** Meetings. Register: formal meetings use *Państwo*.
- **Pitfalls:** all: ty and Państwo mixed in one meeting.
- **Teach and prove:** chair role-play. Mastery: rubric.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `hedging-and-nuance`
- **Form:** *chyba*, *raczej*, *prawdopodobnie*, *do pewnego stopnia*, conditional.
- **Use:** Careful claims. Register: neutral.
- **Pitfalls:** all: no hedging in formal claims, or stacked hedges.
- **Teach and prove:** hedge strong claims. Mastery: rubric.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `online-collaboration`
- **Form:** linking replies, tagging, disagreement tokens.
- **Use:** Shared online work. Register: platform-dependent.
- **Pitfalls:** all: tone too formal or too blunt for the platform.
- **Teach and prove:** thread task. Mastery: rubric.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `polite-disagreement`
- **Form:** *zgadzać się* with *nie do końca* for partial disagreement, *z jednej strony*.
- **Use:** Discussion. Register: directness is higher than in English small talk [I].
- **Pitfalls:** en: indirectness read as agreement; all: blunt nie.
- **Teach and prove:** debate turns. Mastery: rubric.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `reformulating`
- **Form:** *czyli*, *to znaczy*, *innymi słowy*, *chodzi o to*.
- **Use:** Repair. Register: neutral.
- **Pitfalls:** all: English repair markers in Polish.
- **Teach and prove:** paraphrase items. Mastery: rubric.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `relaying-detailed-arguments`
- **Form:** reporting verbs, *podobno*, *według* + genitive.
- **Use:** Mediating complex texts. Register: neutral.
- **Pitfalls:** all: według with the wrong case; stance verbs used as neutral.
- **Teach and prove:** argument relay. Mastery: rubric.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `structuring-an-argument`
- **Form:** thesis, reasons, counter-argument, conclusion markers.
- **Use:** Essay or talk. Register: formal.
- **Pitfalls:** all: no counter-argument; English essay order transferred without Polish markers.
- **Teach and prove:** essay. Mastery: rubric.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `verb-noun-collocations`
- **Form:** *podjąć decyzję*, *zadać pytanie*, *wziąć pod uwagę*, *zwrócić uwagę* (citation collocations).
- **Use:** Formal and work language. Register: neutral to formal.
- **Pitfalls:** en: calques with robić for podjąć or zadać.
- **Teach and prove:** collocation matching. Mastery: SRS.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `professional-writing-register`
- **Form:** impersonal forms, nominal style, formal openers.
- **Use:** Reports, applications. Register: no colloquial particles.
- **Pitfalls:** all: colloquial particles or ty in professional email.
- **Teach and prove:** cover letter. Mastery: rubric.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `everyday-colloquial-polish`
- **Form:** particles, reductions, slang.
- **Use:** Vlogs, podcasts. Register: answering in kind among peers only.
- **Pitfalls:** all: colloquial forms used with pan or pani.
- **Teach and prove:** clip comprehension (recognition); replying in kind in an informal Talk or Text scene (recall). Mastery: per the rule.
- **Sources:** [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `media-register`
- **Form:** headline style, tabloid vs quality markers.
- **Use:** Broadcasters and portals. Register: balanced presentation of outlets (`docs/languages/pl.md` §6).
- **Pitfalls:** all: tabloid style taken as neutral; outlet stance missed.
- **Teach and prove:** stance identification. Mastery: 75%.
- **Sources:** [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `feminine-titles-and-forms`
- **Form:** *pani* + masculine title vs feminine derivatives (*-ka*, *-yni*, *-ini*).
- **Use:** Naming women's roles. Register: every choice valid; Okiri explains what each signals.
- **Pitfalls:** all: one form presented as the only correct one; masculine only for women.
- **Teach and prove:** recognition of each form and what it signals; recall by typing the form a given speaker or outlet uses in context (both kinds accepted where the context allows either). Mastery: per the rule.
- **Sources:** RJP [I]; [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]


## C1

### `complex-sentence-architecture`
- **Form:** stacked correlatives, participial phrases, embedded *który* and *że* clauses.
- **Use:** academic, legal and literary writing.
- **Pitfalls:** lost agreement across long distance; comma placement.
- **Teach and prove:** parse long sentences; build one from parts. Mastery: comprehension 80%, production rubric.
- **Sources:** SAD [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `colloquial-syntax`
- **Form:** relative *co* with resumptive pronoun; left dislocation with *to*; fragments.
- **Use:** real conversation; never marked wrong in speech.
- **Pitfalls:** learners judge it as error.
- **Teach and prove:** recognition in clips; recall by restoring a colloquial frame in fill-blank; productive use of a topic-first frame or relative *co* in an informal Talk scene (accepted, never required in formal tasks). Mastery: per the rule.
- **Sources:** [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `adverbial-participles-in-writing`
- **Form:** *-ąc*, *-wszy* phrases with shared subject.
- **Use:** written economy; the same-subject rule is a prescriptive norm natives also break.
- **Pitfalls:** dangling participles.
- **Teach and prove:** error-spotting; rewrite. Mastery: 80%.
- **Sources:** PWN [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `academic-lexicon`
- **Form:** ~400 lemmas. Entry data: Latinate vs native pairs, collocations.
- **Use:** study, reports and abstract argument.
- **Pitfalls:** calques from English.
- **Teach and prove:** article reading. Mastery: SRS.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I]

### `proverbs-and-references`
- **Form:** ~80 proverbs and references (school canon, film and cabaret lines) as citations. Entry data: source, period, register.
- **Use:** understanding and placing proverbs, school-canon and film quotations in talk and media.
- **Pitfalls:** literal reading.
- **Teach and prove:** meaning matching. Mastery: SRS.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I]

### `synonym-precision`
- **Form:** near-synonym sets (~100). Entry data: register and collocation per member.
- **Use:** choosing the precise word in writing and careful speech.
- **Pitfalls:** register clash.
- **Teach and prove:** choose-the-best-word. Mastery: 75%.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I]

### `colloquial-lexicon`
- **Form:** ~150 items (*kasa*, *hajs*, *gadać*, *kumpel*, *wkurzać się*). Entry data: register tag, age tag, offensiveness.
- **Use:** following and answering fast colloquial speech among peers.
- **Pitfalls:** used with *pan*/*pani*.
- **Teach and prove:** recognition first; recall by typing the colloquial word for a gloss in an informal context (offensive items are never asked for in recall). Mastery: per the rule.
- **Sources:** [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I]

### `expressive-intonation`
- **Form:** irony, emphasis, surprise contours. Minimal-pair families: sincere vs ironic readings.
- **Use:** irony, emphasis and attitude in conversation and media.
- **Pitfalls:** all: native-language contours for irony transferred; irony missed in flat delivery.
- **Teach and prove:** shadowing; identification. Mastery: 80% identification. Scoring: feedback only. Full target, errors and scoring: `docs/curriculum/phonology/pl.md`.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I], Pitfalls from the hard-contrast table (`docs/curriculum/phonology/pl.md`, Concept notes) [I]

### `dialect-pronunciation`
- **Form:** Silesian, Podhale (*gwara góralska*), Masovian *mazurzenie*, Kashubian-influenced Polish. Minimal-pair families: *mazurzenie* (*sz* → *s*).
- **Use:** following regional and dialect speech in clips; recognition only.
- **Pitfalls:** all: dialect features taken for errors or for the standard.
- **Teach and prove:** tagged regional clips. Mastery: comprehension. Scoring: recognition only. Full target, errors and scoring: `docs/curriculum/phonology/pl.md`.
- **Sources:** MAD [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I], Pitfalls from the hard-contrast table (`docs/curriculum/phonology/pl.md`, Concept notes) [I]

### `debate-and-persuasion`
- **Form:** rhetorical questions, concession-rebuttal.
- **Use:** Debate. Register: formal or semi-formal.
- **Pitfalls:** all: rhetorical questions misread as real questions.
- **Teach and prove:** debate. Mastery: rubric.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `explaining-cultural-references`
- **Form:** explaining references to outsiders.
- **Use:** Mediation. Register: neutral.
- **Pitfalls:** all: references explained literally.
- **Teach and prove:** explain a reference. Mastery: rubric.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `idiomatic-fluency`
- **Form:** idioms in natural positions.
- **Use:** Free conversation. Register: colloquial idioms only with *ty*.
- **Pitfalls:** all: colloquial idioms with pan or pani.
- **Teach and prove:** conversation with AI tutor. Mastery: rubric.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `irony-and-understatement`
- **Form:** ironic *no*, *jasne*, *super*; understatement by *nie* + a negative adjective (litotes).
- **Use:** Humour, criticism. Register: irony is common and dry [I].
- **Pitfalls:** all: ironic no, jasne or super taken literally; litotes missed.
- **Teach and prove:** identification in clips. Mastery: 75%.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `steering-a-discussion`
- **Form:** open questions, summaries.
- **Use:** Chairing. Register: *Państwo* in formal groups.
- **Pitfalls:** all: closed questions that end the discussion.
- **Teach and prove:** chair role-play. Mastery: rubric.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `storytelling-and-anecdote`
- **Form:** historical present, *no i*, direct speech.
- **Use:** Social talk. Register: informal.
- **Pitfalls:** all: historical present mixed with past without a reason.
- **Teach and prove:** anecdote. Mastery: rubric.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `synthesis-of-sources`
- **Form:** *według* + genitive, attribution verbs.
- **Use:** Reports. Register: formal.
- **Pitfalls:** all: claims not attributed; według with the wrong case.
- **Teach and prove:** synthesis writing. Mastery: rubric.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `wordplay-and-humour`
- **Form:** puns, diminutive play.
- **Use:** Cabaret, stand-up, memes. Register: some humour relies on strong language.
- **Pitfalls:** all: diminutive play read literally; humour that relies on strong language reused.
- **Teach and prove:** explain the joke. Mastery: rubric.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `written-cohesion`
- **Form:** reference words, connectors, given-new order.
- **Use:** Long texts. Register: written.
- **Pitfalls:** all: pronoun reference unclear; new information placed first.
- **Teach and prove:** cohesion repair. Mastery: rubric.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `register-switching`
- **Form:** *pan*/*pani* ↔ *ty*; formal ↔ colloquial.
- **Use:** Changing relationships. Register: switching to *ty* unasked is a breach.
- **Pitfalls:** all: switching to ty unasked; pan kept after ty is offered.
- **Teach and prove:** scenario switching. Mastery: rubric.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `online-tone-and-register`
- **Form:** emoji, diacritics, address forms per platform.
- **Use:** Platforms. Register: LinkedIn-style vs chat.
- **Pitfalls:** all: chat tone on professional platforms.
- **Teach and prove:** rewrite across platforms. Mastery: rubric.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `strong-language-awareness`
- **Form:** strength scale of common swear words and euphemisms (named by label in the item bank, not here).
- **Use:** Film and casual speech. Register: **recognition only** (declared in the map description; `productive` false); never taught for use.
- **Pitfalls:** all: the strength of a word misjudged; swearing imitated (never taught for use).
- **Teach and prove:** strength-rating items. Mastery: recognition on two days.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; OpenSubtitles ranks [V computed]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `literary-and-journalistic-register`
- **Form:** participles, inversion, elevated lexicon.
- **Use:** Reading literature and quality press. Register: written.
- **Pitfalls:** all: inversion and elevated words read as errors.
- **Teach and prove:** style identification. Mastery: 75%.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `regions-and-regional-languages`
- **Form:** Kashubian (regional language in law [I]), Silesian status debate, highland speech, borderland Polish.
- **Use:** Regional identity. Register: **recognition only** (declared in the map description); respectful framing; never graded as wrong Polish.
- **Pitfalls:** all: Kashubian or Silesian speech treated as wrong Polish.
- **Teach and prove:** culture cards; tagged clips. Mastery: recognition on two days.
- **Sources:** [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `official-polish`
- **Form:** impersonal and nominal style, legal formulae.
- **Use:** Letters from ZUS, tax office, municipality. Register: mediation into plain Polish.
- **Pitfalls:** all: impersonal and nominal style misread as addressing someone else.
- **Teach and prove:** explain an official letter. Mastery: rubric.
- **Sources:** [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]


## C2

### `literary-forms-recognition`
- **Form:** pluperfect (*-ł* + *był*), short adjectives (*zdrów*, *gotów*, *rad*), older case forms.
- **Use:** **recognition only**, older literature.
- **Pitfalls:** misparsing as modern forms.
- **Teach and prove:** reading items; FE-21 exemption. Mastery: comprehension.
- **Sources:** SAD [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `stylistic-word-order`
- **Form:** marked orders, inversion.
- **Use:** rhythm and emphasis.
- **Pitfalls:** unmarked order in rhetorical text.
- **Teach and prove:** stylistic rewrites. Mastery: rubric.
- **Sources:** SAD [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `orthography-and-norm-points`
- **Form:** *nie* together or apart, capitals, hyphens, commas under the 2026 rules.
- **Use:** points natives look up; pre-2026 spellings accepted.
- **Pitfalls:** old rules applied.
- **Teach and prove:** proofreading. Mastery: 85%.
- **Sources:** RJP 2026 [V]; PWN [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]

### `connotation-and-nuance`
- **Form:** near-synonyms with historical or political loading. Entry data: connotation notes.
- **Use:** choosing words whose historical or political loading fits the purpose.
- **Pitfalls:** neutral reading of loaded words.
- **Teach and prove:** connotation rating. Mastery: 75%.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I]

### `rare-and-literary-lexicon`
- **Form:** rare, literary and dated words beyond rank 12,000. Entry data: period tag.
- **Use:** reading literature, essays and older texts.
- **Pitfalls:** none specific.
- **Teach and prove:** reading. Mastery: SRS.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I]

### `prosody-for-precision`
- **Form:** stress, melody and nasal vowels for fine meaning. Minimal-pair families: contrastive focus placement.
- **Use:** fine distinctions of focus and attitude in careful speech.
- **Pitfalls:** en: focus marked only by moving the accent inside the sentence, where Polish more often moves the focused word to the end.
- **Teach and prove:** shadowing. Mastery: rubric. Scoring: feedback only. Full target, errors and scoring: `docs/curriculum/phonology/pl.md`.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I], Pitfalls from the hard-contrast table (`docs/curriculum/phonology/pl.md`, Concept notes) [I]

### `regional-accents`
- **Form:** regional speech at natural speed. Minimal-pair families: none.
- **Use:** following regional speech at natural speed; recognition only.
- **Pitfalls:** all: regional speech taken for errors.
- **Teach and prove:** regional clips. Mastery: 85% comprehension. Scoring: comprehension. Full target, errors and scoring: `docs/curriculum/phonology/pl.md`.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Use line added at the migration [I], Pitfalls from the hard-contrast table (`docs/curriculum/phonology/pl.md`, Concept notes) [I]

### `allusion-and-wordplay`
- **Form:** allusion to canon and film.
- **Use:** Literature, satire. Register: audience-dependent.
- **Pitfalls:** all: allusions missed without the canon.
- **Teach and prove:** explain allusions. Mastery: rubric.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `building-consensus`
- **Form:** summarising positions, proposals in conditional.
- **Use:** Negotiation. Register: formal.
- **Pitfalls:** all: proposals without the conditional sound like demands.
- **Teach and prove:** consensus task. Mastery: rubric.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `explaining-how-a-text-works`
- **Form:** slant, irony, register analysis vocabulary.
- **Use:** Analysis. Register: formal.
- **Pitfalls:** all: slant and irony missed.
- **Teach and prove:** text analysis. Mastery: rubric.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `fine-modification`
- **Form:** particles, diminutives, degree words.
- **Use:** Nuance. Register: all.
- **Pitfalls:** all: particles and diminutives overused or misplaced.
- **Teach and prove:** nuance rewrites. Mastery: rubric.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `genre-conventions`
- **Form:** genre templates.
- **Use:** Reports, reviews, essays, letters. Register: written.
- **Pitfalls:** all: native genre templates transferred.
- **Teach and prove:** genre writing. Mastery: rubric.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `managing-online-friction`
- **Form:** de-escalation moves.
- **Use:** Heated threads. Register: online.
- **Pitfalls:** all: escalating with ty or sarcasm.
- **Teach and prove:** reply task. Mastery: rubric.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `self-repair-and-restructuring`
- **Form:** restructuring mid-utterance.
- **Use:** Fluent repair. Register: all.
- **Pitfalls:** all: restarting the whole sentence instead of restructuring.
- **Teach and prove:** spontaneous speech. Mastery: rubric.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `social-meaning-of-variation`
- **Form:** regional, social, generational variation.
- **Use:** Sociolinguistic awareness. Register: descriptive, not judgemental.
- **Pitfalls:** all: variation judged as correct or wrong instead of described.
- **Teach and prove:** discussion. Mastery: rubric.
- **Sources:** [I]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `institutional-and-diplomatic-register`
- **Form:** formal speech conventions.
- **Use:** Institutions. Register: formal.
- **Pitfalls:** all: neutral forms in ceremonial contexts.
- **Teach and prove:** formal letter or speech. Mastery: rubric.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

### `cross-cultural-mediation`
- **Form:** address, titles, directness, hospitality norms.
- **Use:** Mediation. Register: both cultures.
- **Pitfalls:** all: own norms of address and directness presented as neutral.
- **Teach and prove:** mediation task. Mastery: rubric. ---
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/pl.md`]; Polish forms named here [I]; Pitfalls line added at the migration [I]

---

## Open questions and owner decisions

1. **Counting rule for aspect pairs, diminutives and feminine forms** in the learner's lemma
   count (map, "Vocabulary targets"): one item or two. Owner decision.
2. **Share-alike or not:** ship a CC BY-SA rank table in the app (case B) or keep ranks
   server-side only. If the owner refuses share-alike entirely, use the NKJP 1M fallback (`docs/curriculum/frequency/pl.md`).
3. **OpenSubtitles provenance:** OPUS gives the subtitles no formal licence [V-doc:
   `vocabulary-frequency-plan.md` §1.1, inferred there]. Counts are facts, but a lawyer should
   confirm the same answer as for Lexique (`vocabulary-frequency-plan.md` §1.5).
4. **NKJP 1M archive:** the licence was read on two web pages, not in the archive; open it and
   record its licence file before use.
5. **Leipzig:** not verified (anti-bot page). If needed as a CC BY news-register check, read the
   terms in a browser and record them.
6. **Concraft-pl or another tagger model licence** if context tagging of Okiri's own captions is
   added later (code BSD-style [V-doc: `docs/languages/pl.md` S18]; model terms unread).
7. **New concepts and one re-level placed by AI judgement only** (map header): especially
   `powinien-should` at A2 (some programmes put it at A1), `two-way-prepositions` at B1 (some at
   A2) and `ordinals-and-dates`, re-levelled from B1 to A2 by the resolver. Neither AI reviewer
   could test these against PRG and the certificate requirements, which no one has read [I].
8. **Accepting *tą* for *tę*** in speech-like tasks (`demonstratives-ten-ta-to`) and the status of
   *Witam* in emails (`formal-register`): stated as [I]; check against PWN *Poradnia*.
9. **FE-21 exemption** for the recognition-only grammar concepts
   (`mobile-person-endings-recognition`, `literary-forms-recognition`), already asked in the map.
   The other recognition-only concepts (`strong-language-awareness`,
   `regions-and-regional-languages` and four pronunciation concepts, listed in the map's grading
   notes) are not grammar and need only the `productive` flag set to false; the index
   `docs/curriculum/README.md` should list them for pl.
10. **`typing-polish-diacritics` category:** placed under pronunciation (excluded from level-up)
    as Amharic's `script-keyboard-input` is; Greek put its typing concept under grammar. The
    shared standard (session 7) should settle one category.
11. **The index `docs/curriculum/README.md`** still lists pl at 216 concepts (60/40/42/…); it is
    outside this session's files, so the integrator updates it to 226 (61/46/45/33/24/17) after the
    migration.
12. **No native-speaker review exists or is planned** for this pass; every Polish label here is
    [I]. The AI reviewers' unresolved items go to the disagreement log in `reviews/pl.md`.
13. **Frequency source order** (frequency plan, reconciliation): FrequencyWords lemmatised through Morfeusz as
    the interim primary, against the brief's pool-captions-first order and
    `vocabulary-frequency-plan.md` §1.3(6). Owner decision: accept the interim order, or wait for
    pool-caption counts before building the lemma table.
14. **Capitalisation of feast and custom names** (`holidays-and-customs-vocab`) and the exact RJP
    2026 rule for *by* after conjunctions (`conditional-full`): check PWN and the RJP rule text
    and cite the item numbers.
15. **Per-block item specifications.** The evidence convention above maps every mastery line onto
    `MasteryRule`; the exact productive frame per grammar block is written with the content.

---
16. **Migration (9 Dec 2026).** Every open item above is now an `owner` row in the disagreement
    log of `docs/curriculum/reviews/pl.md` and an item (12–21) in the map's "Judgement calls to
    verify"; nothing is left with status open.


---

## Sources

Opened today, 9 December 2026 [V]:
- FrequencyWords README: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md
- FrequencyWords LICENSE (MIT, code): https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/LICENSE
- FrequencyWords `pl_full` and `pl_50k`, downloaded and counted:
  https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/pl/pl_full.txt
- National Corpus of Polish, IPI PAN CLIP page (1M subcorpus "available on CC-BY licence"):
  https://clip.ipipan.waw.pl/NationalCorpusOfPolish ; archive header only:
  https://clip.ipipan.waw.pl/NationalCorpusOfPolish?action=AttachFile&do=get&target=NKJP-PodkorpusMilionowy-1.2.tar.gz
- NKJP tools and resources page ("available on CC-BY 4.0"): http://nkjp.pl/index.php?page=14&lang=1
- Morfeusz 2 licence and FAQ (two-clause BSD, program and inflection data):
  http://morfeusz.sgjp.pl/doc/license/
- Creative Commons BY-SA 4.0 legal code, §3(b): https://creativecommons.org/licenses/by-sa/4.0/legalcode.en
- Leipzig Corpora Collection, attempted, anti-bot page returned (not read):
  https://wortschatz.uni-leipzig.de/en/download/Polish

Okiri documents [V-doc]:
- `docs/curriculum/pl.md` (the map, revised today), `docs/curriculum/can-do.md`,
  `docs/curriculum/README.md`, `docs/curriculum/notes/README.md` (the standard)
- `docs/languages/pl.md` (§2 frequency plan, §2.3 engine notes, sources S6, S16–S18)
- `docs/content-sources/by-language/slavic-greek-turkish.md` (Polish section)
- `docs/vocabulary-frequency-plan.md` §1 (licence reasoning, share-alike)
- `ios/Okiri/Models/ConceptTaxonomy.swift` (skimmed: concepts load as
  `Concept(id:name:category:cefrLevel:prerequisites:description:)`, with `productive` set from
  `recognitionOnlyIds`; the file holds the French taxonomy only today). That per-language maps
  load as bundles by code comes from the map's implementation-list note and `lingala-pilot.md`
  §2.1 [V-doc], not from the Swift file.
- `ios/Okiri/Services/MasteryRule.swift`, `ios/Okiri/Services/FeedProving.swift` (headers) and
  `ios/Okiri/Models/Models.swift` (`QuestionType`), for the evidence convention ("How entries are proven")

Reference descriptions named but not opened today [I]: Sadowska (2012); Swan; Dukiewicz and
Sawicka; Wierzchowska; Madelska and Witaszek-Samborska; PRG programmes; PSO certificate
requirements (Dz.U. 2016 poz. 405).
