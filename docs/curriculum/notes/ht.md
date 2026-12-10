```gate
language: ht
concepts: 197
written_by: Claude (AI), session 8 (languages B): author draft and resolver pass 9 Dec 2026; migrated to docs/languages/STANDARD.md §2.2 on 2026-12-09
```

# Haitian Creole (ht, Kreyòl ayisyen): grammar and usage notes

**Status:** reviewed draft, session 8 (languages B), 9 December 2026; migrated the same day to `docs/languages/STANDARD.md` §2.2. Written by Claude (AI). No
native speaker or Haitian linguist has reviewed it, and none is promised: two independent AI
reviewer passes (`docs/curriculum/reviews/ht.md`, written by the resolver on 9 Dec 2026) stand in, and
what they cannot settle is an owner row in that file. Standard followed:
`docs/languages/STANDARD.md` §2.2 (migrated from the interim `docs/curriculum/notes/README.md`
format the same day; see "Migration" below).

**Variety taught** (from the map, `docs/curriculum/ht.md`): Port-au-Prince (central) Kreyòl,
written in the official 1979 IPN orthography. Northern (Cap-Haïtien) and southern features are
recognised in listening from A1, named at B1 (`regional-variety-recognition`) and accepted by
the grader; diaspora speech with English or French insertions is recognised at B1
(`code-switching-awareness`). Kreyòl has **no tone, no noun classes, no classifiers, no case, no
grammatical gender, no verb inflection and no evidentials**. Its grammar lives in preverbal
tense-mood-aspect (TMA) markers (*te*, *ap*, *pral*, *va*, *ta*, *konn*, *fin*, *sot*, *fèk*),
the postposed determiner and its shapes (*la*, *a*, *an*, *lan*, *nan*) with plural *yo*,
pronoun short forms, serial verbs, the copula split (zero, *se*, clause-final *ye*), and focus
by *se* clefts and predicate doubling.

**What was verified today (9 December 2026).**
- The map was re-read in full, 14 concepts were added and one re-levelled, and it was
  re-validated (`python3 docs/curriculum/validate.py docs/curriculum/ht.md`: 197 concepts, OK)
  [V computed].
- Licences read at the source: the FineWeb-2 dataset card, the ODC-By 1.0 licence text, the
  Common Crawl Terms of Use, and the CMU Haitian Creole `COPYING` file (`frequency/ht.md`; sources at the end of this file) [V].
- Files downloaded and counted today (`frequency/ht.md`) [V computed]: FineWeb-2 `data/hat_Latn/train/000_00000.parquet`
  (296,986,097 bytes, 224,472 documents) and `test/000_00000.parquet` (2,900,727 bytes, 2,282
  documents); CMU `newswire-all.ht` and `1600_medical_domain_sentences.ht`; the Leipzig
  `hat_community_2017` archive.
- Searched: the Leipzig Corpora Collection API lists 104 corpora and no Haitian one, but the
  download server serves `hat_community_2017` and `hat_wikipedia_2021_10K` (HTTP 206, gzip)
  [V]; the Leipzig licence page sits behind an anti-bot challenge that I did not get around, so
  Leipzig's licence is **not** verified today.
- **Not re-read today:** Valdman 2015 (V15), the Valdman dictionary (VD07), Lefebvre 1998
  (L98), DeGraff, APiCS 49. Grammar claims below rest on my knowledge of those works, tagged
  [I], or on the map, tagged [V-doc `ht.md`].

**Resolver pass (9 December 2026, after two independent AI reviews;
`docs/curriculum/reviews/ht.md`).** Corrected: the determiner rule (checked today against
https://en.wikipedia.org/wiki/Haitian_Creole, a secondary source [V]), the *va*/*pral* gloss,
the elapsed-time frames, particles vs clause-initial markers, the orthography inventory, the
*ka*/*kapab* and *konn* folding rules, the ODC-By reading of a bundled table (re-read today at
https://opendatacommons.org/licenses/by/1-0/ [V]). Added: the mastery and feed-path rule (notes
header), answerable items for the sound concepts, rubric criteria, recognition-only flags,
fallback item sources. No native speaker checked any of it.

**Rules kept here.** No Kreyòl sentences: forms are morphemes, markers, particles, single
citation forms and frame labels such as "*pi* + adjective + *pase*". Tags: [V] read today at a
named source; [V computed] computed today from a named file; [V-doc] from another Okiri
document (named); [I] my own knowledge, unchecked; *(judgement)* a placement or policy choice.
FineWeb-2 ranks quoted below ("FW2 rank n") are form ranks in my filtered count of 77,791
documents (`frequency/ht.md`) [V computed]; they rank spelling forms, not lemmas.

**Migration (9 December 2026, STANDARD.md §2.2).** This file was written in the interim format of
`docs/curriculum/notes/README.md` and has been converted to `docs/languages/STANDARD.md` §2.2
without dropping content. What moved: the old §1 completeness table and language-specific list are
now the coverage block in the map's `## Completeness checklist`; the old §3 (pronunciation) is
`docs/curriculum/phonology/ht.md`; the old §4 (frequency plan) is `docs/curriculum/frequency/ht.md`;
the old §5 open questions are owner rows in `docs/curriculum/reviews/ht.md` and the map's judgement
calls 12–24; the old §6 sources are at the end of this file. Each interim block was mapped field by
field: *Form, Scope, Contrast, Entry data, Frame by label, Content, Families* → **Form**; *Meaning
and use, Situation, Register boundary* → **Use**; *Typical errors, Notes, Native notes* →
**Pitfalls**; *Teach and test, Scoring, Content rule, Grader* → **Teach and prove**; the original
sub-labels are kept in italics inside each field. Where an interim block had no use or pitfall
line, the migration filled the field from the map row (marked "Map row": its description and the
can-do ids it serves) and from the map's contrast notes per native language (marked "map contrast
notes", added to 31 entries, the only pitfall source for 8), or with a general note tagged [I]
(111 entries, where no concept-specific pitfall had been recorded); 12 entries take their **Form**
from the map row; every vocabulary entry gains a frequency-band line from `frequency/ht.md`.
**Sources** lists the map row's source column and every tag the entry carries. Cross-references to
the old §1, §3, §4 and §5 now point to the map's coverage block, `phonology/ht.md`,
`frequency/ht.md` and `reviews/ht.md`. These fills are logged in `reviews/ht.md` (post-review
changes).

**Entries.** 197 entries, one per concept id, by level then category, in map order. Forms are labels only.
Native-language keys: en, es, zh-Hans (zh), hi, pt-BR (pt), fr. "Heritage" means
English-dominant diaspora learners (map header).

**How mastery is proven (applies to every block; added by the resolver after review, 9 Dec
2026).** The engine decides mastery, not these notes [V-doc `ios/Okiri/Services/MasteryRule.swift`,
`Tuning.masteryEarnThreshold` ≈ 0.85]: correct answers on at least two different days, both
**recognition** (picking the answer) and **recall** (producing it), and for a grammar concept
one **productive use** (a typed answer, or correct use in a Talk/Text scene marked by the
SceneJudge). A concept whose map description ends "recognition only" is mastered on
recognition alone, on two days. In the entries below (field **Teach and prove**), "Mastery" names the items that carry that
proof and the bar on them; the bar is the engine's earn line (85%), and figures written lower
before the review were raised to it. Where a block names only one item type, the other comes
from the same forms: recognition = pick among options on the block's listed forms; recall =
type or arrange the form. **Feed path:** after a clip, a proving card can book recognition (tap
the form the clip used, or a comprehension card) and recall (fill the form, for example *te*
against the bare verb); watching never counts. Productive use comes only from the lesson path
or a Talk/Text scene, so productive concepts finish there, and recognition-only concepts can be
finished on the feed alone. A block says "lesson-only" or names another feed item only where
this default does not fit. **Rubric tasks** list 2–4 criteria the SceneJudge scores 0–4; pass =
every criterion ≥3 on two tasks on different days.

---

## A1

### `invariant-verbs`
- **Form:** one form per word; no person, tense, gender or number endings [V Wikipedia "Haitian Creole" (Grammar), en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09]; V15 [I].
- **Use:** frames the course: time and aspect are separate preverbal words, number and definiteness are postposed words.
- **Pitfalls:** fr, es, pt: conjugating or adding gender agreement by analogy; en: a past *-ed* reflex on French-derived verbs; hi: expecting gender on verbs. *Contrast:* es (map contrast notes): `invariant-verbs`: no conjugation, no gender, no agreement; Spanish natives over-mark. zh-Hans (map contrast notes): `invariant-verbs`, `bare-verb-reading`, `completive-fin-sot`: like Mandarin, time and aspect are separate words, a real transfer advantage; but a bare Mandarin action verb does not by itself read as completed (Mandarin marks completion with *le*), so the Kreyòl completed reading must still be taught [I] (reviewer C). hi (map contrast notes): `invariant-verbs`: no gender or agreement, unlike Hindi verbs. pt-BR (map contrast notes): `invariant-verbs`, `postposed-determiner-la`: no conjugation; the article after the noun. fr (map contrast notes): `invariant-verbs`, `bare-verb-reading`, `anterior-te`, `tma-combinations`: no conjugation; French natives look for tense in the verb and misread unmarked action verbs.
- **Teach and prove:** opening contrast card "French changes the verb / Kreyòl adds a word"; recognition first (spot the unchanged word). Mastery: no invented endings or agreement in 20 productive turns.
- **Sources:** *Map row source:* V15 ch. on morphology; APiCS 49 [I] [V-doc `docs/curriculum/ht.md`, A1 table]. *Tags carried in this entry:* [I, V15].

### `pronouns-and-short-forms`
- **Form:** *mwen/m*, *ou/w*, *li/l*, *nou/n*, *yo/y*; one set for subject, object and possessor (FW2 ranks: *yo* 2, *li* 9, *ou* 15, *nou* 16, *mwen* 26, *m* 37) [I; ranks V computed].
- **Use:** *nou* is both "we" and plural "you"; no gender; short forms in fast speech and in most writing.
- **Pitfalls:** en, fr: looking for "he/she" and "tu/vous"; all: reading *nou* only as "we"; fr: using French *je/moi*. *Contrast:* en (map contrast notes): `pronouns-and-short-forms`: one pronoun for "we" and plural "you"; no he/she. fr (map contrast notes): `pronouns-and-short-forms`, `address-and-respect-terms`: no tu/vous; using French politeness formulas sounds stiff.
- **Teach and prove:** chunk full forms first, short forms as listening variants; item types: identify referent of *nou* from context, choose full vs short form. Mastery: 85% correct referents in listening.
- **Sources:** *Map row source:* V15; APK; FSI [I] [V-doc `docs/curriculum/ht.md`, A1 table]. *Tags carried in this entry:* [I; ranks V computed].

### `bare-verb-reading`
- **Form:** verb with no marker [I, V15; map judgement call 3].
- **Use:** state verbs (know, want, love, have) read as present; action verbs read as completed past unless context says otherwise.
- **Pitfalls:** en, fr, es, pt: reading a bare action verb as present; zh: positive transfer for separate time words, not for the completed reading (Mandarin marks completion with *le*) [I; reviewer C]. *Contrast:* en (map contrast notes): `bare-verb-reading`: an unmarked action verb is past, not present. en (map contrast notes): **Heritage learners** (English-dominant): strong `bare-verb-reading`, `progressive-ap`, `greetings-politeness` and listening; gaps in `anterior-te` and `tma-combinations`, in `official-1979-spelling` (they often write by English or French intuition), in `formal-register` and `address-and-respect-terms` beyond the family, and in `academic-lexicon`. Place by level check; offer spelling and register tracks early *(judgement)*. zh-Hans (map contrast notes): `invariant-verbs`, `bare-verb-reading`, `completive-fin-sot`: like Mandarin, time and aspect are separate words, a real transfer advantage; but a bare Mandarin action verb does not by itself read as completed (Mandarin marks completion with *le*), so the Kreyòl completed reading must still be taught [I] (reviewer C). fr (map contrast notes): `invariant-verbs`, `bare-verb-reading`, `anterior-te`, `tma-combinations`: no conjugation; French natives look for tense in the verb and misread unmarked action verbs.
- **Teach and prove:** contrast pairs (bare state verb vs bare action verb) from captioned clips, tagged by time; never invented pairs. If no captioned clip exists yet, items come from recorded, licence-clear audio and text: CMU Haitian Creole speech and its transcripts (permissive, acknowledgement required) and VOA Kreyòl audio and transcripts (public domain) [V-doc `african-creole.md` §3.2; CMU licence `frequency/ht.md`]; never invented (resolver, 9 Dec 2026). Mastery: correct time readings on listening items at the earn line.
- **Sources:** *Map row source:* V15; L98 [I]; APiCS 49 (verify feature) [V-doc `docs/curriculum/ht.md`, A1 table]. *Tags carried in this entry:* [I, V15; map judgement call 3]; [V-doc `african-creole.md` §3.2; CMU licence `frequency/ht.md`]. Placement or policy choices marked *(judgement)*.

### `zero-copula`
- **Form:** subject + adjective, subject + place phrase, no linking word [I, V15].
- **Use:** adjectives work like state verbs and take TMA markers (*te* for past states).
- **Pitfalls:** en, fr: inserting *se* or *ye* before adjectives; hi: adding a final copula. *Contrast:* en (map contrast notes): `zero-copula`, `se-identity`: English "be" everywhere; learners insert *se* before adjectives. zh-Hans (map contrast notes): `zero-copula`: Mandarin also uses no copula with adjectives; positive transfer. fr (map contrast notes): `zero-copula`, `se-identity`, `ye-clause-final`: *se* is not French *c'est* in all uses.
- **Teach and prove:** taught with `se-identity` as a sorting task (noun after → *se*; adjective or place → nothing). Mastery: no inserted copula in 85% of productive descriptions.
- **Sources:** *Map row source:* V15; APiCS 49 [I] [V-doc `docs/curriculum/ht.md`, A1 table]. *Tags carried in this entry:* [I, V15].

### `se-identity`
- **Form:** *se* (FW2 rank 12) before a noun predicate; presentative "it is / this is" [I, V15; DeGraff].
- **Use:** names, jobs, nationalities, what something is; dropped before adjectives and places.
- **Pitfalls:** fr: treating *se* as *c'est* everywhere, including before adjectives; en: *se* before adjectives. *Contrast:* en (map contrast notes): `zero-copula`, `se-identity`: English "be" everywhere; learners insert *se* before adjectives. fr (map contrast notes): `zero-copula`, `se-identity`, `ye-clause-final`: *se* is not French *c'est* in all uses.
- **Teach and prove:** paired with `zero-copula`; items: choose *se* or nothing; production in `introducing-yourself`. Mastery: 85% correct choice.
- **Sources:** *Map row source:* V15; DeGraff [I] [V-doc `docs/curriculum/ht.md`, A1 table]. *Tags carried in this entry:* [I, V15; DeGraff].

### `postposed-determiner-la`
- **Form:** noun (+ modifiers) + determiner; bare noun for generic and non-specific [I, V15, L98].
- **Use:** the determiner closes the whole noun phrase, after adjectives, possessors and (B1) relative clauses.
- **Pitfalls:** fr, es, pt: article before the noun; en, hi, zh: leaving it out on specific nouns; heritage: generally strong. *Contrast:* en (map contrast notes): `postposed-determiner-la`, `determiner-allomorphs`: the article after the noun, and after a relative clause (`relative-clauses-ki-zero`), is the most persistent error. es (map contrast notes): `postposed-determiner-la`: the article goes after the noun. zh-Hans (map contrast notes): `postposed-determiner-la`, `plural-yo`: no articles in Mandarin; the determiner is new. hi (map contrast notes): `postposed-determiner-la`: no articles in Hindi; the determiner and its shapes are new. pt-BR (map contrast notes): `invariant-verbs`, `postposed-determiner-la`: no conjugation; the article after the noun. fr (map contrast notes): `postposed-determiner-la`, `determiner-allomorphs`, `plural-yo`: the French article before the noun is the strongest interference; agglutinated French articles in Kreyòl nouns (`word-building`) are part of the noun, not an article.
- **Teach and prove:** visual "the article goes last" bracket; items: place the determiner, choose bare vs marked for generic vs specific. Mastery: 85% correct placement in productive noun phrases.
- **Sources:** *Map row source:* V15; L98 [I] [V-doc `docs/curriculum/ht.md`, A1 table]. *Tags carried in this entry:* [I, V15, L98].

### `determiner-allomorphs`
- **Form:** *la* after an oral consonant or glide that follows an oral vowel; *lan* after an oral consonant that follows a nasal vowel (the "lamp", "bank" type); *a* after an oral vowel (also after a nasal consonant + oral vowel other than *i*/*ou*, the "pineapple" type); *an* after a nasal vowel and after final *mi*, *mou*, *ni*, *nou* (the "family" type); *nan* after a nasal consonant, with *lan* as a free variant [V Wikipedia "Haitian Creole" (Articles), en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09; V15 and VD07 check still open, `reviews/ht.md` (owner rows)]. FW2: *la* 8, *a* 4, *an* 13, *lan* 49 (all ambiguous with other words) [V computed].
- **Use:** one determiner, five shapes; written as a separate word.
- **Pitfalls:** all: *la* everywhere; *a* on the "family" type (the *mi/mou/ni/nou* rule); fr: writing it joined or before the noun; en: not hearing the nasal trigger. *Contrast:* en (map contrast notes): `postposed-determiner-la`, `determiner-allomorphs`: the article after the noun, and after a relative clause (`relative-clauses-ki-zero`), is the most persistent error. fr (map contrast notes): `postposed-determiner-la`, `determiner-allomorphs`, `plural-yo`: the French article before the noun is the strongest interference; agglutinated French articles in Kreyòl nouns (`word-building`) are part of the noun, not an article.
- **Teach and prove:** taught on sound (after `nasal-vowels-ht`): listen to the noun's last sound, pick the shape. **A1 mastery proof:** recognition of all five shapes as "the" (pick the meaning), recall and productive use of *la*/*a* by oral consonant vs vowel; other shapes produced at A1 are corrected, not failed. **From A2:** full five-way choice on known nouns at the earn line. Vocabulary entries carry a determiner-shape field so "family"-type nouns are flagged. No content on the nasal cases until V15 confirms the table (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* V15; VD07 [I]; rule table [V Wikipedia "Haitian Creole" (Orthography), en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09]; V15 check open [V-doc `docs/curriculum/ht.md`, A1 table]. *Tags carried in this entry:* [V Wikipedia "Haitian Creole" (Articles), en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09; V15 and VD07 check still open, `reviews/ht.md` (owner rows)]; [V computed].

### `plural-yo`
- **Form:** noun phrase + *yo* replacing the singular determiner: definite nouns are made plural by following *yo*, indefinite plural nouns are unmarked [V Wikipedia "Haitian Creole" (Plural of nouns), en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09]; V15 [I].
- **Use:** definite plural; bare nouns stay number-neutral; the noun never changes.
- **Pitfalls:** fr, es, pt, en: adding *-s* or using *yo* plus *la*; all: confusing plural *yo* with the pronoun *yo*. *Contrast:* zh-Hans (map contrast notes): `postposed-determiner-la`, `plural-yo`: no articles in Mandarin; the determiner is new. fr (map contrast notes): `postposed-determiner-la`, `determiner-allomorphs`, `plural-yo`: the French article before the noun is the strongest interference; agglutinated French articles in Kreyòl nouns (`word-building`) are part of the noun, not an article.
- **Teach and prove:** contrast "one known / several known / any" with pictures; items: choose *la*-shape vs *yo* vs bare. Mastery: 85% correct.
- **Sources:** *Map row source:* V15; APiCS 49 [I] [V-doc `docs/curriculum/ht.md`, A1 table]. *Tags carried in this entry:* [I, V15].

### `indefinite-yon`
- **Form:** *yon* and *on*, both used only with singular nouns [V Wikipedia "Haitian Creole" (Articles), en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09] (*on* in fast speech [I]); numerals before the noun [I, V15]; FW2 *yon* rank 6.
- **Use:** "a, one"; no plural indefinite article (bare noun or *kèk*).
- **Pitfalls:** fr: *des*-style plural article; all: *yon* plus a postposed determiner on the same noun.
- **Teach and prove:** contrast card "before = a/one, after = the"; items: place *yon* and numbers. Mastery: 85% correct placement.
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, A1 table]. *Tags carried in this entry:* [I]; [I, V15].

### `possession-postposed-pronoun`
- **Form:** possessed + possessor (pronoun or noun), optional determiner at the end [I, V15]; the possessor or possessive pronoun follows the thing possessed [V Wikipedia "Haitian Creole" (Possession), en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09]; northern (Capois) variant with *a* or *an* before the possessive pronoun, "not considered the standard Kreyòl most often heard in the media or used in writing" [V Wikipedia "Haitian Creole" (Possession), en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09].
- **Use:** "my X", "X's Y" with no "of" word.
- **Pitfalls:** fr, es, pt: possessor first (*mon*-style); en: *'s* order; all: misreading a noun + noun sequence.
- **Teach and prove:** chunk with family words; items: order possessor and possessed, add the determiner. Mastery: 85% correct order in production.
- **Sources:** *Map row source:* V15; APiCS 49 [I] [V-doc `docs/curriculum/ht.md`, A1 table]. *Tags carried in this entry:* [I, V15; northern form (verify)].

### `negation-pa`
- **Form:** *pa* (FW2 rank 14) before the predicate and every marker; *p* before *ap* in speech [I, V15].
- **Use:** one negator for verbs, adjectives, places and (with *se*) nouns.
- **Pitfalls:** fr: two-part *ne… pas*; es, pt: correct position but adding *no/não*; all: *pa* after a marker.
- **Teach and prove:** position drills with the A1 markers; error spotting. Mastery: correct position in 90% of productive negatives.
- **Sources:** *Map row source:* V15; FSI [I] [V-doc `docs/curriculum/ht.md`, A1 table]. *Tags carried in this entry:* [I, V15].

### `progressive-ap`
- **Form:** *ap* "present progressive" [V Wikipedia "Haitian Creole" (tense markers), en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09] (FW2 19), variants *ape* (4796), *pe* (1930) [I, V15; ranks V computed].
- **Use:** action in progress; with a time word, a planned future; rarely with state verbs.
- **Pitfalls:** en: *ap* with state verbs; fr: missing the future reading. *Contrast:* en (map contrast notes): **Heritage learners** (English-dominant): strong `bare-verb-reading`, `progressive-ap`, `greetings-politeness` and listening; gaps in `anterior-te` and `tma-combinations`, in `official-1979-spelling` (they often write by English or French intuition), in `formal-register` and `address-and-respect-terms` beyond the family, and in `academic-lexicon`. Place by level check; offer spelling and register tracks early *(judgement)*.
- **Teach and prove:** timeline cards (now vs later with a time word); items: choose reading. Mastery: 85% correct readings and productive use for "now".
- **Sources:** *Map row source:* V15; APiCS 49 [I] [V-doc `docs/curriculum/ht.md`, A1 table]. *Tags carried in this entry:* [I, V15; ranks V computed]. Placement or policy choices marked *(judgement)*.

### `near-future-pral`
- **Form:** *pral* "near or definite future", "going to" [V Wikipedia "Haitian Creole" (tense markers), en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09] (FW2 48); *prale*, *apral*, *pra* [I, V15].
- **Use:** imminent or planned future, "going to".
- **Pitfalls:** fr: *aller* + infinitive calque with *ale*; all: confusing *pral* with *pa* in fast speech.
- **Teach and prove:** contrast with `progressive-ap` + time word; recognition of variants. Mastery: productive *pral* for plans in 85% of slots.
- **Sources:** *Map row source:* V15; FSI [I] [V-doc `docs/curriculum/ht.md`, A1 table]. *Tags carried in this entry:* [I, V15].

### `questions-eske-and-question-words`
- **Form:** initial *èske* (FW2 293; unaccented *eske* 562, accepted in reading) or intonation; *ki sa*, *ki moun*, *ki kote*, *ki lè*, *kijan*/*kouman*, *konbyen*, *poukisa* [I; ranks V computed].
- **Use:** question word first, no inversion, no auxiliary.
- **Pitfalls:** fr, es, en: inversion or *do*-support calques; fr: *qu'est-ce que* calque.
- **Teach and prove:** chunk the question words with picture prompts; the where/who/how frames that end in clause-final *ye* are taught here as whole chunks (analysed in `ye-clause-final`, A2); items: choose word, build question frame. Mastery: correct question words in role-play at the earn line, with the *ye* frames scored as chunks (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* V15; APK [I] [V-doc `docs/curriculum/ht.md`, A1 table]. *Tags carried in this entry:* [I; ranks V computed].

### `gen-have-and-there-is`
- **Form:** *gen* (FW2 18), long form *genyen* (FW2 65) [I, V15].
- **Use:** possession; without a subject, existence; long form at clause end.
- **Pitfalls:** fr: *il y a* calque; en: inserting a dummy subject; all: short form clause-finally.
- **Teach and prove:** contrast "who has" vs "there is"; items: choose *gen*/*genyen* by position. Mastery: 85% correct.
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, A1 table]. *Tags carried in this entry:* [I, V15].

### `modals-vle-ka-dwe`
- **Form:** *vle* (FW2 62), *ka* (24) / *kab* (1355) / *kapab* (69), *dwe* (51) + bare verb [I; ranks V computed].
- **Use:** want, can, must; no "to" or infinitive marker.
- **Pitfalls:** fr, es, pt: inserting a preposition (*de*, *a*); en: "to" calque with *pou*.
- **Teach and prove:** chunks in transactions; items: fill the modal, choose short or long "can". Mastery: 85% correct.
- **Sources:** *Map row source:* V15; FSI [I] [V-doc `docs/curriculum/ht.md`, A1 table]. *Tags carried in this entry:* [I; ranks V computed].

### `imperative-and-ann`
- **Form:** bare verb; *ann* "let's"; *pa* + verb "don't"; softeners *tanpri*, *souple* [I].
- **Use:** commands, instructions, suggestions; politeness via softeners and tone of voice.
- **Pitfalls:** fr: *vous*-style plural imperative; en: bare commands without softener (sound rude).
- **Teach and prove:** follow-the-instruction listening tasks; items: choose command vs "let's". Mastery: 85% in listening; softener present in 85% of productive requests.
- **Sources:** *Map row source:* FSI; APK [I] [V-doc `docs/curriculum/ht.md`, A1 table]. *Tags carried in this entry:* [I].

### `prepositions-nan-sou-ak`
- **Form:** *nan* (FW2 rank 1), *sou*, *ak*/*avèk*, *pou* (FW2 3) [I; ranks V computed].
- **Use:** location, accompaniment, "and", "for"; *nan* is also a determiner shape.
- **Pitfalls:** fr: *à*/*dans* split imported; all: confusing preposition *nan* with determiner *nan*. *Contrast:* hi (map contrast notes): word order: Kreyòl is SVO with prepositions; Hindi is SOV with postpositions (`prepositions-nan-sou-ak`, `object-pronoun-position`).
- **Teach and prove:** picture-location items; disambiguation items for *nan*. Mastery: 85% correct.
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, A1 table]. *Tags carried in this entry:* [I; ranks V computed].

### `everyday-vocab`
- **Form:** *Scope and size:* ~300 core lemmas from FW2 ranks 1–1,000 plus clip-pool counts (`frequency/ht.md`) *(judgement)*. *Entry data:* official spelling, short/long variant, French etymon flagged for fr/es/pt learners, false-friend flag. *Frequency band:* draws first on ranks 1–1,000 of the folded list (`frequency/ht.md`, Targets and bands) *(judgement)*.
- **Use:** *Map row:* Core words for people, things and daily life; most are recognisably French-derived in form but not always in meaning. Serves `cando.a1.vocabulary`, `cando.a1.reading`.
- **Pitfalls:** *Notes:* *moun* (FW2 22), *bagay*, *nèg* (FW2 430: everyday "man/guy"; flagged for en learners as a false friend, see `false-friends`) [I].
- **Teach and prove:** picture and listening recognition, then recall; mastery = 85% recall on the set.
- **Sources:** *Map row source:* CEFR; frequency list [I] [V-doc `docs/curriculum/ht.md`, A1 table]. *Tags carried in this entry:* [I]. Placement or policy choices marked *(judgement)*.

### `numbers-time`
- **Form:** *Scope and size:* 0–1,000, prices, clock times, dates; ~60 lemmas. *Entry data:* fused forms before "year" and "hour" (the *-z-*/*-n-* forms) taught as units [I, V15]; the gourde (FW2 *goud* 917) and the informal "Haitian dollar" of five gourdes (verify current use, map call 11). *Frequency band:* draws first on ranks 1–1,000 of the folded list (`frequency/ht.md`, Targets and bands) *(judgement)*.
- **Use:** *Map row:* Numbers, prices, clock times and dates; the gourde and the informal "Haitian dollar" (five gourdes) used when quoting prices; numbers that fuse with the following word for "year" and "hour". Serves `cando.a1.vocabulary`, `cando.a1.listening`, `cando.a1.mediation`.
- **Pitfalls:** fr: French number liaison; all: the dollar convention misread as US dollars.
- **Teach and prove:** listening for prices and times from clips; mastery = 90% on dictated numbers.
- **Sources:** *Map row source:* CEFR; VD07 [I]; dollar convention (verify current use) [V-doc `docs/curriculum/ht.md`, A1 table]. *Tags carried in this entry:* [I, V15]. Placement or policy choices marked *(judgement)*.

### `family-vocab`
- **Form:** *Scope:* ~40 lemmas: parents, siblings, children, extended kin, godparents. *Entry data:* kin terms used as address for elders (*tonton*, *matant*) flagged for `address-and-respect-terms` [I]. *Frequency band:* draws first on ranks 1–1,000 of the folded list (`frequency/ht.md`, Targets and bands) *(judgement)*.
- **Use:** *Map row:* Family and extended-kin terms, including kin words used as respectful address to elders. Serves `cando.a1.vocabulary`, `cando.a1.speaking`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are French-derived look-alikes whose meaning shifted (`false-friends`), nouns with an agglutinated French article (`agglutinated-article-nouns`) and French spellings (`official-1979-spelling`).
- **Teach and prove:** family-tree tasks with `possession-postposed-pronoun`; mastery = 85% recall.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/ht.md`, A1 table]. *Tags carried in this entry:* [I]. Placement or policy choices marked *(judgement)*.

### `food-drink-vocab`
- **Form:** *Scope:* ~60 lemmas: staples (rice and beans, plantain, maize, fish), drinks, meals, market words [I]. *Entry data:* Haitian dish names kept as cultural items with a short note; no recipes invented. *Frequency band:* draws first on ranks 1–1,000 of the folded list (`frequency/ht.md`, Targets and bands) *(judgement)*.
- **Use:** *Map row:* Everyday Haitian foods, drinks, meals and the market. Serves `cando.a1.vocabulary`, `cando.a1.reading`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are French-derived look-alikes whose meaning shifted (`false-friends`), nouns with an agglutinated French article (`agglutinated-article-nouns`) and French spellings (`official-1979-spelling`).
- **Teach and prove:** market-scene recognition; mastery = 85% recall.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/ht.md`, A1 table]. *Tags carried in this entry:* [I]. Placement or policy choices marked *(judgement)*.

### `home-vocab`
- **Form:** *Scope:* ~40 lemmas: house, yard, rooms, everyday objects. *Entry data:* agglutinated nouns flagged (`agglutinated-article-nouns`). *Frequency band:* draws first on ranks 1–1,000 of the folded list (`frequency/ht.md`, Targets and bands) *(judgement)*.
- **Use:** *Map row:* The house, the yard and everyday objects. Serves `cando.a1.vocabulary`, `cando.a1.speaking`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are French-derived look-alikes whose meaning shifted (`false-friends`), nouns with an agglutinated French article (`agglutinated-article-nouns`) and French spellings (`official-1979-spelling`).
- **Teach and prove:** picture recognition then recall; mastery 85%.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, A1 table]. Placement or policy choices marked *(judgement)*.

### `colors-vocab`
- **Form:** *Scope:* ~12 basic colour terms, invariable. *Entry data:* colour words used for skin tone are flagged as socially loaded (see `strong-language-awareness`) [I]. *Frequency band:* draws first on ranks 1–1,000 of the folded list (`frequency/ht.md`, Targets and bands) *(judgement)*.
- **Use:** *Map row:* The basic colour terms, invariable like all adjectives. Serves `cando.a1.vocabulary`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are French-derived look-alikes whose meaning shifted (`false-friends`), nouns with an agglutinated French article (`agglutinated-article-nouns`) and French spellings (`official-1979-spelling`).
- **Teach and prove:** picture tasks; mastery 90%.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, A1 table]. *Tags carried in this entry:* [I]. Placement or policy choices marked *(judgement)*.

### `body-vocab`
- **Form:** *Scope:* ~35 lemmas; *tèt* (FW2 76) and *kò* (223) also serve the reflexive (`reflexive-tet-ko`) [V computed ranks]. *Frequency band:* draws first on ranks 1–1,000 of the folded list (`frequency/ht.md`, Targets and bands) *(judgement)*.
- **Use:** *Map row:* Body parts and saying where it hurts. Serves `cando.a1.vocabulary`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are French-derived look-alikes whose meaning shifted (`false-friends`), nouns with an agglutinated French article (`agglutinated-article-nouns`) and French spellings (`official-1979-spelling`).
- **Teach and prove:** point-and-name; "where it hurts" frame with *fè mal* (label) [I]; mastery 85%.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, A1 table]. *Tags carried in this entry:* [V computed ranks]; [I]. Placement or policy choices marked *(judgement)*.

### `places-town-vocab`
- **Form:** *Scope:* ~35 lemmas: market, church, school, clinic, bus station, town, countryside. *Entry data:* many are agglutinated (*lekòl*, *lavil*, *lari*); taught with `locatives-and-zero-preposition`. *Frequency band:* draws first on ranks 1–1,000 of the folded list (`frequency/ht.md`, Targets and bands) *(judgement)*.
- **Use:** *Map row:* Places in town and in the countryside: market, church, school, clinic, bus station. Serves `cando.a1.vocabulary`, `cando.a1.reading`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are French-derived look-alikes whose meaning shifted (`false-friends`), nouns with an agglutinated French article (`agglutinated-article-nouns`) and French spellings (`official-1979-spelling`).
- **Teach and prove:** map tasks; mastery 85%.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/ht.md`, A1 table]. Placement or policy choices marked *(judgement)*.

### `directions-vocab`
- **Form:** *Scope:* ~20 lemmas: left, right, straight, up, down, near, far. *Frequency band:* draws first on ranks 1–1,000 of the folded list (`frequency/ht.md`, Targets and bands) *(judgement)*.
- **Use:** *Map row:* Asking and giving simple directions, left, right, up, down, near and far; the where-is frame with clause-final ye is a chunk here (analysed at A2). Serves `cando.a1.vocabulary`, `cando.a1.listening`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are French-derived look-alikes whose meaning shifted (`false-friends`), nouns with an agglutinated French article (`agglutinated-article-nouns`) and French spellings (`official-1979-spelling`).
- **Teach and prove:** follow directions on a map from recorded speech; the where-is frame with clause-final *ye* is a chunk here. Mastery: listening items at the earn line (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, A1 table]. Placement or policy choices marked *(judgement)*.

### `jobs-vocab`
- **Form:** *Scope:* ~30 lemmas, with *se*. *Frequency band:* draws first on ranks 1–1,000 of the folded list (`frequency/ht.md`, Targets and bands) *(judgement)*.
- **Use:** *Map row:* Naming common jobs (with se). Serves `cando.a1.vocabulary`, `cando.a1.speaking`.
- **Pitfalls:** fr: gendered job nouns (Kreyòl has none in most cases [I]).
- **Teach and prove:** "what does X do" items; mastery 85%.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, A1 table]. *Tags carried in this entry:* [I]. Placement or policy choices marked *(judgement)*.

### `days-months-seasons`
- **Form:** *Scope:* days, months, dates; rainy and dry seasons instead of four seasons [I]. *Frequency band:* draws first on ranks 1–1,000 of the folded list (`frequency/ht.md`, Targets and bands) *(judgement)*.
- **Use:** *Map row:* Days, months, dates, and the rainy and dry seasons in place of four seasons. Serves `cando.a1.vocabulary`, `cando.a1.writing`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are French-derived look-alikes whose meaning shifted (`false-friends`), nouns with an agglutinated French article (`agglutinated-article-nouns`) and French spellings (`official-1979-spelling`).
- **Teach and prove:** calendar items; mastery 90%.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/ht.md`, A1 table]. *Tags carried in this entry:* [I]. Placement or policy choices marked *(judgement)*.

### `common-adjectives`
- **Form:** *Scope:* ~60 most frequent adjectives (FW2: *bon* 50, *ti* 53, *gwo*, *bèl* 220, *gran* 353, *piti* 431) [V computed]. *Entry data:* prenominal or postnominal position flag (`adjective-placement`). *Frequency band:* draws first on ranks 1–1,000 of the folded list (`frequency/ht.md`, Targets and bands) *(judgement)*.
- **Use:** *Map row:* The most frequent describing words, used as predicates with no linking verb. Serves `cando.a1.vocabulary`, `cando.a1.speaking`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are French-derived look-alikes whose meaning shifted (`false-friends`), nouns with an agglutinated French article (`agglutinated-article-nouns`) and French spellings (`official-1979-spelling`).
- **Teach and prove:** describe-the-picture with zero copula; mastery 85%.
- **Sources:** *Map row source:* CEFR; frequency list [V-doc `docs/curriculum/ht.md`, A1 table]. *Tags carried in this entry:* [V computed]. Placement or policy choices marked *(judgement)*.

### `common-verbs`
- **Form:** *Scope:* ~100 most frequent verbs (FW2: *fè*, *di*, *bay*, *pran*, *konnen*, *vle*, *wè* 92). *Entry data:* short/long pair where one exists (`verb-short-and-long-forms`). *Frequency band:* draws first on ranks 1–1,000 of the folded list (`frequency/ht.md`, Targets and bands) *(judgement)*.
- **Use:** *Map row:* The most frequent verbs, each with one invariable form (some with short and long variants). Serves `cando.a1.vocabulary`, `cando.a1.speaking`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are French-derived look-alikes whose meaning shifted (`false-friends`), nouns with an agglutinated French article (`agglutinated-article-nouns`) and French spellings (`official-1979-spelling`).
- **Teach and prove:** picture-action recognition, then recall in TMA frames; mastery 85%.
- **Sources:** *Map row source:* CEFR; frequency list [V-doc `docs/curriculum/ht.md`, A1 table]. Placement or policy choices marked *(judgement)*.

### `oral-vowels-ht`
- **Form:** *Contrast:* seven oral vowels *i e è a ò o ou*; *e/è* and *o/ò* are phonemic [V AKA Dezyèm Rezolisyon sou Òtograf (Sept 2023) §1.3 (/e/ against /ε/, /o/ against /ɔ/), akademikreyol.net, read 2026-12-09]; V15 [I]. *Minimal-pair families:* closed vs open mid vowel, front and back; drawn from recorded clips, never invented.
- **Use:** *Map row:* i, e, è, a, ò, o, ou: the open and closed mid vowels are distinct sounds and distinct letters, and each letter has one value. Serves `cando.a1.phonology`.
- **Pitfalls:** *Native notes:* es, en: no open/closed distinction (es) or diphthongs (en); pt, fr: positive transfer. *Contrast:* en (map contrast notes): `oral-vowels-ht`, `nasal-vowels-ht`: nasal vowels are new; English diphthongises *e* and *o*. es (map contrast notes): `oral-vowels-ht`: Spanish has five vowels; *è*/*e* and *ò*/*o* are new contrasts. zh-Hans (map contrast notes): `oral-vowels-ht`, `r-w-y-glides`: the *è*/*e* contrast and the glide *r*. pt-BR (map contrast notes): `oral-vowels-ht`: the open/closed *e* and *o* contrast transfers well.
- **Teach and prove:** *Scoring:* transcript-only today (did the word come out right); later phoneme scoring of the mid-vowel pairs. recognition = listen to a recorded word (CMU or VOA audio, or a clip slice) and pick the vowel letter (*e*/*è*, *o*/*ò*); recall = spell the heard word. Both are answerable today without phoneme scoring. Mastery evidence: those items on two days at the earn line; production scoring waits for forced alignment (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* V15; APiCS 49 [I] [V-doc `docs/curriculum/ht.md`, A1 table]. *Tags carried in this entry:* [I, V15].

### `nasal-vowels-ht`
- **Form:** *Contrast:* three nasal vowels *an*, *en*, *on*; the rare *oun* in a few words [V Wikipedia "Haitian Creole" (Orthography), en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09: "rarely", example *oungan*], mostly of African origin [I; not stated on the page: Q2 2026-12-09]; other marginal high nasal vowels (verify); nasal colouring next to nasal consonants [V-doc `ht.md`: APiCS "present in a limited way"]. *Families:* oral vowel + *n* (written *èn*, *àn*) vs nasal vowel (*en*, *an*).
- **Use:** *Map row:* The three nasal vowels written an, en, on, the marginal oun (a few words, mostly of African origin) and other rare high nasal vowels, and the nasal colouring that oral vowels take next to a nasal consonant. Serves `cando.a1.phonology`, `cando.a1.reading`.
- **Pitfalls:** *Native notes:* en, es, zh: pronounce a following [n]; hi, pt, fr: positive transfer. *Contrast:* en (map contrast notes): `oral-vowels-ht`, `nasal-vowels-ht`: nasal vowels are new; English diphthongises *e* and *o*. es (map contrast notes): `nasal-vowels-ht`: Spanish has no nasal vowels; learners pronounce *n* after the vowel. hi (map contrast notes): `nasal-vowels-ht`: Hindi has nasal vowels; positive transfer. pt-BR (map contrast notes): `nasal-vowels-ht`: positive transfer, but Kreyòl nasal vowels are not diphthongs.
- **Teach and prove:** *Scoring:* transcript-only today; later oral vs nasal vowel identity. recognition = listen to a recorded word and pick oral vowel + *n* or nasal vowel (*àn*/*an*, *èn*/*en*); recall = spell the heard word. Answerable today. Mastery evidence: those items on two days at the earn line. This concept gates `determiner-allomorphs`, `official-1979-spelling` and `nasal-assimilation`, so it must always have answerable items (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* V15; APiCS 49 ("present in a limited way") [V]; marginal vowels (verify) [V-doc `docs/curriculum/ht.md`, A1 table]. *Tags carried in this entry:* [V Wikipedia "Haitian Creole" (Orthography), en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09]; [V-doc `ht.md`: APiCS "present in a limited way"].

### `no-front-rounded-vowels`
- **Form:** *Contrast:* French [y ø œ] correspond to Kreyòl *i*, *e*, *è* [I, V15].
- **Use:** *Map row:* The French front rounded vowels correspond to unrounded i, e, è in everyday Kreyòl; rounded pronunciations are a Frenchified, socially marked variant (C2). Serves `cando.a1.phonology`.
- **Pitfalls:** *Native notes:* fr: the main transfer; others: no issue. *Contrast:* fr (map contrast notes): `no-front-rounded-vowels`: French natives keep [y], [ø], [œ]; in Kreyòl this sounds Frenchified and socially marked (`social-meaning-of-variation`).
- **Teach and prove:** *Scoring:* transcript-only today; later, flag rounded realisations as "Frenchified", not wrong (the social reading is taught at C2 in `social-meaning-of-variation`). recognition = hear a Kreyòl word and pick its 1979 spelling against a French-shaped one (*i* vs *u*, *e* vs *eu*); recall = spell the heard word. Answerable today. Mastery evidence: those items on two days at the earn line (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, A1 table]. *Tags carried in this entry:* [I, V15].

### `r-w-y-glides`
- **Form:** *Contrast:* *r* a light velar/uvular approximant, never trilled; written *w* before rounded vowels; *w* and *y* glides [I, V15].
- **Use:** *Map row:* r as a light velar or uvular glide, never trilled, which becomes w before rounded vowels; w and y glides; no final r after vowels in Port-au-Prince speech (verify). Serves `cando.a1.phonology`.
- **Pitfalls:** *Native notes:* es: tap/trill; fr: heavy uvular; en: retroflex *r*. *Contrast:* es (map contrast notes): `r-w-y-glides`: no tapped or trilled *r*. zh-Hans (map contrast notes): `oral-vowels-ht`, `r-w-y-glides`: the *è*/*e* contrast and the glide *r*. pt-BR (map contrast notes): `r-w-y-glides`: the Brazilian guttural *r* is close in place but must not be strong. fr (map contrast notes): `r-w-y-glides`: French uvular *r* is close but heavier; *r* before rounded vowels is *w*.
- **Teach and prove:** *Scoring:* transcript-only; a trilled or heavy uvular *r* is not an error for ASR. recognition = pick the *w* or *r* spelling of a heard word before a rounded vowel; recall = spell it. Mastery evidence: those items on two days (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* V15; VD07 [I] [V-doc `docs/curriculum/ht.md`, A1 table]. *Tags carried in this entry:* [I, V15].

### `official-1979-spelling`
- **Form:** *Contrast:* 32 symbols, one letter or digraph per sound: *ch*, *j*, *ou*, *ng*, *è*, *ò*, *an/en/on*, *àn/èn*, the rare *ui* ([ɥi]; the AKA 2023 list writes the sound *u*, named "ui", and gives *uit*, *kuit*, *pwodui*, *sue* as examples [V AKA Dezyèm Rezolisyon sou Òtograf (Sept 2023) §1.7, akademikreyol.net, read 2026-12-09]) and *oun* (nasal, a few words), *h* in a few words [V Wikipedia "Haitian Creole" (Orthography), en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09; I for the rest].
- **Use:** *Map row:* The 1979 spelling: 32 symbols, one letter or digraph per sound, no silent letters; accented è and ò; ch, j, ou, ng, the rare ui and oun, and h in a few words; en (nasal) against èn (oral vowel plus n), the grave accent on à before n for an oral vowel; no French spellings. Below C1, older printed spellings appear only as labelled images beside the 1979 form. Serves `cando.a1.phonology`, `cando.a1.writing`, `cando.a1.reading`.
- **Pitfalls:** *Native notes:* fr: silent letters, *u*, *qu*, *é*; en: double letters; heritage: writes by English or French intuition. *Contrast:* en (map contrast notes): `official-1979-spelling`: no silent letters; English spelling habits (*ou* for /u/ is shared, but double letters and final *e* are not). en (map contrast notes): **Heritage learners** (English-dominant): strong `bare-verb-reading`, `progressive-ap`, `greetings-politeness` and listening; gaps in `anterior-te` and `tma-combinations`, in `official-1979-spelling` (they often write by English or French intuition), in `formal-register` and `address-and-respect-terms` beyond the family, and in `academic-lexicon`. Place by level check; offer spelling and register tracks early *(judgement)*. fr (map contrast notes): `official-1979-spelling`, `standard-orthography-in-writing`: the main production risk. French natives write French spellings (silent letters, *u* for /i/, *qu*, *c*, *é*) and French word divisions; the grader must flag these, not silently accept them *(judgement)*.
- **Teach and prove:** *Scoring:* spelling items graded against the 1979 norm from A2. At A1 a missing grave accent is corrected and **does not count against** the spelling score; a wrong letter does (map call 6) (resolver, 9 Dec 2026). sound-to-letter dictation from recorded words. Mastery: correct spelling of known words at the earn line (accents excluded at A1, included from A2). Older printed spellings (Rhymes & tales: Sylvain, Durand) appear below C1 only as a labelled image beside the 1979 text, never as text to learn (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* ORT79; V15 [I] [V-doc `docs/curriculum/ht.md`, A1 table]. *Tags carried in this entry:* [V Wikipedia "Haitian Creole" (Orthography), en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09; I for the rest]. Placement or policy choices marked *(judgement)*.

### `alphabet-and-spelling-aloud`
- **Form:** *Contrast:* letter names, accents and digraphs for spelling names aloud [I].
- **Use:** *Map row:* Letter names, accents and digraphs needed to spell a name or an address aloud, including foreign names. Serves `cando.a1.phonology`, `cando.a1.writing`.
- **Pitfalls:** *Common errors (from `phonology/ht.md`, concept notes; written at the migration, checked by reviewer C):* fr natives: French letter names; en natives: English letter names for vowels; all: naming the accent on *è*, *ò* [I].
- **Teach and prove:** *Scoring:* transcript match of spelled sequences. spell a name or street from a recording; mastery 85%.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/ht.md`, A1 table]. *Tags carried in this entry:* [I].

### `question-intonation`
- **Form:** *Contrast:* final rise turns a statement into a yes/no question when *èske* is dropped [I, V15].
- **Use:** *Map row:* The final rise that makes a statement a yes/no question when èske is left out. Serves `cando.a1.phonology`, `cando.a1.interaction`.
- **Pitfalls:** *Common errors (from `phonology/ht.md`, concept notes; written at the migration, checked by reviewer C):* en: inversion or *do*-support habits instead of relying on the rise; fr, es: largely positive transfer (spoken French and Spanish also mark yes/no questions by a final rise), the risk being inversion carried over from formal French or from Spanish verb-subject order; zh-Hans: adding a question particle by analogy [I].
- **Teach and prove:** *Scoring:* coarse rise detection only; items use recorded pairs, never invented pairs. If no captioned clip exists yet, items come from recorded, licence-clear audio and text: CMU Haitian Creole speech and its transcripts (permissive, acknowledgement required) and VOA Kreyòl audio and transcripts (public domain) [V-doc `african-creole.md` §3.2; CMU licence `frequency/ht.md`]; never invented (resolver, 9 Dec 2026). listen and classify statement vs question; mastery 85%.
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, A1 table]. *Tags carried in this entry:* [I, V15]; [V-doc `african-creole.md` §3.2; CMU licence `frequency/ht.md`].

### `typing-kreyol-accents`
- **Form:** *Contrast:* typing *è*, *ò*, *à* (long-press on phones, French or international layouts) and short forms without apostrophes [I; *(judgement)*].
- **Use:** *Map row:* Typing è, ò and à by long-press or a French or international layout, and the short forms; the grader corrects missing accents at A1 and requires them from A2. Serves `cando.a1.writing`, `cando.a1.online`.
- **Pitfalls:** *Common errors (from `phonology/ht.md`, concept notes; written at the migration, checked by reviewer C):* all: dropping the accent; fr: typing *é* or French spellings; en: apostrophes in short forms [I].
- **Teach and prove:** *Scoring:* grader corrects missing accents at A1, requires them from A2 (map call 6); French-style spellings flagged, not silently accepted. one setup card per platform; typed answers. Mastery: accents present in A1 typed answers that need them, on two days at the earn line (the A1 grader corrects them for spelling but this concept counts whether the learner typed them) (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* ORT79 [I]; *(judgement)* [V-doc `docs/curriculum/ht.md`, A1 table]. *Tags carried in this entry:* [I; *(judgement)*].

### `introducing-yourself`
- **Form:** *Frame by label:* greeting + *se*-name + origin with place phrase + job with *se*; age with the fused "year" form [I].
- **Use:** *Situation:* first meeting, class, community event. *Register boundary:* neutral; with elders add titles (`address-and-respect-terms`, A2).
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** guided role-play; mastery = all five facts given intelligibly.
- **Sources:** *Map row source:* CEFR (as French D3) [V-doc `docs/curriculum/ht.md`, A1 table]. *Tags carried in this entry:* [I].

### `likes-and-dislikes`
- **Form:** *Frame by label:* *renmen* / *pa renmen* + bare or determined noun (generic vs specific) [I].
- **Use:** *Situation:* chatting about food, music, sport.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** preference surveys; mastery = 85% correct bare vs determined noun.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/ht.md`, A1 table]. *Tags carried in this entry:* [I].

### `everyday-transactions`
- **Form:** *Frame by label:* *konbyen* + price; *vle* + item; pointing at goods with a *sa* chunk (analysed at A2 in `demonstrative-sa`); polite bargaining softeners [I].
- **Use:** *Situation:* market, shop, tap-tap, moto-taxi. *Register boundary:* bargaining is normal and friendly; no rudeness formulas taught.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** scripted market scenes from clips; mastery = complete transaction with correct numbers.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/ht.md`, A1 table]. *Tags carried in this entry:* [I].

### `simple-online-posts`
- **Form:** *Frame by label:* greeting + reaction words; personal details on a form (forms often in French: `kreyol-french-diglossia`).
- **Use:** *Situation:* group chats (WhatsApp is dominant [I]), short posts, forms.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** write a three-line post; mastery = official spelling of known words.
- **Sources:** *Map row source:* CEFR (as French D9) [V-doc `docs/curriculum/ht.md`, A1 table]. *Tags carried in this entry:* [I].

### `relaying-simple-information`
- **Form:** *Frame by label:* reporting verb *di* + fact; an imperative passed on [I].
- **Use:** *Situation:* passing on a time, price or place from a notice or a person.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** listen and relay one fact; mastery = fact correct.
- **Sources:** *Map row source:* CEFR (as French D9) [V-doc `docs/curriculum/ht.md`, A1 table]. *Tags carried in this entry:* [I].

### `greetings-politeness`
- **Form:** *Frame by label:* *bonjou* (morning) / *bonswa* (from about midday; the switch time is (verify), map call 11), asking after health and family, *mèsi*; the door-call *onè* answered by *respè* [I].
- **Use:** *Situation:* arriving, meeting, leaving; greeting everyone present. *Register boundary:* skipping a greeting is rude; elders and strangers get titles.
- **Pitfalls:** *Contrast:* en (map contrast notes): **Heritage learners** (English-dominant): strong `bare-verb-reading`, `progressive-ap`, `greetings-politeness` and listening; gaps in `anterior-te` and `tma-combinations`, in `official-1979-spelling` (they often write by English or French intuition), in `formal-register` and `address-and-respect-terms` beyond the family, and in `academic-lexicon`. Place by level check; offer spelling and register tracks early *(judgement)*.
- **Teach and prove:** situational choice items; the how-are-you frame with clause-final *ye* is a whole chunk at A1 (analysed at A2 in `ye-clause-final`). Mastery = correct greeting for time and person (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* FSI; APK [I]; time-of-day switch (verify) [V-doc `docs/curriculum/ht.md`, A1 table]. *Tags carried in this entry:* [I]. Placement or policy choices marked *(judgement)*.

### `kreyol-french-diglossia`
- **Form:** *Content:* both official (1987 Constitution art. 5) [V-doc map]; virtually all Haitians speak Kreyòl, a minority French [I].
- **Use:** *Situation:* signs, forms, schools and official life in French; daily life in Kreyòl. *Register boundary:* never present Kreyòl as "broken French"; learners must not switch to French to sound polite.
- **Pitfalls:** *Contrast:* fr (map contrast notes): `kreyol-french-diglossia`, `diglossia-in-practice`, `formal-register`: French is the prestige language in Haiti; a French speaker who switches to French can be taken as claiming status, and one who speaks Frenchified Kreyòl can sound distant *(judgement, verify with native reviewers)*.
- **Teach and prove:** culture card plus "which language would you see here" sorting. **Recognition only** (map flag). Mastery: recognition items on two days at the earn line (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* Const. 1987; V15 [I] [V-doc `docs/curriculum/ht.md`, A1 table]. *Tags carried in this entry:* [V-doc map]; [I].


## A2

### `anterior-te`
- **Form:** *te* "simple past" and the short *t* in *t ap* "past progressive" [V Wikipedia "Haitian Creole" (tense markers), en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09] (FW2 11, short *t* 81); V15, L98 [I].
- **Use:** past for state verbs and adjectives; past-before-past for action verbs; background in narratives.
- **Pitfalls:** en, fr: *te* on every past action verb (overmarking); heritage: under-use in writing. *Contrast:* en (map contrast notes): **Heritage learners** (English-dominant): strong `bare-verb-reading`, `progressive-ap`, `greetings-politeness` and listening; gaps in `anterior-te` and `tma-combinations`, in `official-1979-spelling` (they often write by English or French intuition), in `formal-register` and `address-and-respect-terms` beyond the family, and in `academic-lexicon`. Place by level check; offer spelling and register tracks early *(judgement)*. fr (map contrast notes): `invariant-verbs`, `bare-verb-reading`, `anterior-te`, `tma-combinations`: no conjugation; French natives look for tense in the verb and misread unmarked action verbs.
- **Teach and prove:** contrast bare action verb vs *te* + action verb in captioned clips; items: choose reading. Mastery: 85% correct readings, 85% correct productive choice.
- **Sources:** *Map row source:* V15; L98 [I] [V-doc `docs/curriculum/ht.md`, A2 table]. *Tags carried in this entry:* [I, V15, L98]. Placement or policy choices marked *(judgement)*.

### `tma-combinations`
- **Form:** order anterior > future/mood > progressive: *te ap* / *t ap* (past progressive), *te pral* ("was going to"), *te va* / *t a* → *ta* ("would", "was going to"; `conditional-ta`) [I, V15].
- **Use:** past progressive and "was going to" readings; *te konn* (past habitual) is taught in `habitual-konn`.
- **Pitfalls:** all: wrong order; fr: tense in the verb instead. *Contrast:* en (map contrast notes): **Heritage learners** (English-dominant): strong `bare-verb-reading`, `progressive-ap`, `greetings-politeness` and listening; gaps in `anterior-te` and `tma-combinations`, in `official-1979-spelling` (they often write by English or French intuition), in `formal-register` and `address-and-respect-terms` beyond the family, and in `academic-lexicon`. Place by level check; offer spelling and register tracks early *(judgement)*. fr (map contrast notes): `invariant-verbs`, `bare-verb-reading`, `anterior-te`, `tma-combinations`: no conjugation; French natives look for tense in the verb and misread unmarked action verbs.
- **Teach and prove:** order-the-markers items, then listening for the combination. Mastery: correct order in 90%.
- **Sources:** *Map row source:* V15; APiCS 49 [I] [V-doc `docs/curriculum/ht.md`, A2 table]. *Tags carried in this entry:* [I, V15]. Placement or policy choices marked *(judgement)*.

### `future-va`
- **Form:** *va*, *a*, *ava*, *av* (FW2: *va* 521, *av* 3333) [I; ranks V computed].
- **Use:** the plain or indefinite future, intentions and promises, less tied to a plan than *pral*; *pral* is the near or definite planned future; *ap* + time word for scheduled plans [V Wikipedia "Haitian Creole" (tense-marker table), en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09: *pral* "near or definite future", *a* "future" with "some limitations on use"; the finer contrast is (verify) against V15]. In written news *pral* and *ap* outnumber it [V computed ranks] (resolver, 9 Dec 2026).
- **Pitfalls:** all: confusing *a* (future) with *a* (determiner) and *a* (preposition).
- **Teach and prove:** contrast with *pral* (planned/near vs plain/promise); disambiguation items for *a*. Mastery: correct choice at the earn line; content on the fine contrast waits for the V15 check.
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, A2 table]. *Tags carried in this entry:* [I; ranks V computed]; [V Wikipedia "Haitian Creole" (tense-marker table), en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09: *pral* "near or definite future", *a* "future" with "some limitations on use"; the finer contrast is (verify) against V15]; [V computed ranks].

### `negation-with-tma`
- **Form:** *pa* + marker(s) + verb; contractions *p ap*, *pa t* in speech [I].
- **Use:** negating every combination.
- **Pitfalls:** all: *pa* after the marker.
- **Teach and prove:** transform items (marker given, add negation); mastery 90% correct position.
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, A2 table]. *Tags carried in this entry:* [I].

### `negative-words-ht`
- **Form:** *pa* with *anyen* (FW2 314), *pèsonn* (1537), *janm*, *poko* (582), *ankò*, *okenn* (180), *pyès* (796) [I; ranks V computed].
- **Use:** negative concord: the negative word keeps *pa*.
- **Pitfalls:** en: dropping *pa*; fr: *ne… rien* calque with French word.
- **Teach and prove:** listening first, then fill items; mastery 85% with *pa* kept.
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, A2 table]. *Tags carried in this entry:* [I; ranks V computed].

### `ye-clause-final`
- **Form:** *ye* (FW2 177) at clause end only [I, V15, DeGraff].
- **Use:** where the predicate has been fronted: question words for where, who, how; some focus structures.
- **Pitfalls:** all: *ye* mid-clause or before an adjective; fr: *est* calque. *Contrast:* fr (map contrast notes): `zero-copula`, `se-identity`, `ye-clause-final`: *se* is not French *c'est* in all uses.
- **Teach and prove:** the how-are-you, where-is and who-is frames are already known as A1 chunks (`greetings-politeness`, `directions-vocab`, `questions-eske-and-question-words`); here they are analysed: pattern recognition, then new frames. Mastery: correct *ye* placement in new frames at the earn line (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* V15; DeGraff [I] [V-doc `docs/curriculum/ht.md`, A2 table]. *Tags carried in this entry:* [I, V15, DeGraff].

### `demonstrative-sa`
- **Form:** noun + *sa* (+ determiner, often *sa a*); *sa* alone as pronoun; *sila* (*sila a*) as the emphatic or distal form, for recognition [I, V15; *sila* (verify)].
- **Use:** "this/that"; no near–far contrast in the basic form; *sa* is also "what/which" in *ki sa*.
- **Pitfalls:** fr, es, pt: demonstrative before the noun; all: forgetting the determiner shape after *sa*.
- **Teach and prove:** the pointing chunk is already used at A1 in `everyday-transactions`; here it is analysed. Pointing tasks; *sila* recognised only. Mastery at the earn line (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, A2 table]. *Tags carried in this entry:* [I, V15; *sila* (verify)].

### `object-pronoun-position`
- **Form:** verb + pronoun, same forms as subjects; short forms attach in speech [I, V15].
- **Use:** direct and indirect objects; recipient first with two objects (verify).
- **Pitfalls:** fr, es, pt: object pronoun before the verb; all: missing short object forms in listening. *Contrast:* hi (map contrast notes): word order: Kreyòl is SVO with prepositions; Hindi is SOV with postpositions (`prepositions-nan-sou-ak`, `object-pronoun-position`).
- **Teach and prove:** segmentation of verb + short pronoun in captions; then production. If no captioned clip exists yet, items come from recorded, licence-clear audio and text: CMU Haitian Creole speech and its transcripts (permissive, acknowledgement required) and VOA Kreyòl audio and transcripts (public domain) [V-doc `african-creole.md` §3.2; CMU licence `frequency/ht.md`]; never invented (resolver, 9 Dec 2026). Mastery: correct position at the earn line.
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, A2 table]. *Tags carried in this entry:* [I, V15]; [V-doc `african-creole.md` §3.2; CMU licence `frequency/ht.md`].

### `reflexive-tet-ko`
- **Form:** *tèt* (FW2 76) or *kò* (223) + possessive pronoun; plain pronouns with some verbs [I; distribution (verify), map call 5].
- **Use:** "myself" etc.; which verbs prefer *tèt* vs *kò* is lexical.
- **Pitfalls:** fr: *se*-style clitic; all: literal "head" reading.
- **Teach and prove:** taught verb by verb as chunks; recognition before production. Mastery: correct chunk for the taught verbs.
- **Sources:** *Map row source:* V15; APiCS 49 [I]; distribution (verify) [V-doc `docs/curriculum/ht.md`, A2 table]. *Tags carried in this entry:* [I; distribution (verify), map call 5].

### `comparatives-pase`
- **Form:** *pi* (FW2 30) + adjective + *pase* (47); *mwens* (661); *menm jan* / *osi … ke* for equality; superlative *pi* + determiner [I].
- **Use:** comparing people, prices, places.
- **Pitfalls:** fr: *que* for *pase*; all: superlative without the determiner.
- **Teach and prove:** compare-two-pictures items; mastery 85%.
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, A2 table]. *Tags carried in this entry:* [I].

### `adjective-placement`
- **Form:** most adjectives after the noun; a closed set before it (*gwo*, *ti*, *bon*, *bèl*, *vye*, *gran*) [I, V15].
- **Use:** determiner still closes the phrase.
- **Pitfalls:** en, zh, hi: all adjectives before; fr: French positions imported for other adjectives.
- **Teach and prove:** sort adjectives by slot; mastery 85%.
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, A2 table]. *Tags carried in this entry:* [I, V15].

### `serial-verbs-motion`
- **Form:** verb + verb with one subject: motion verbs *ale/al*, *vin/vini*, *soti*, *pote* in sequence [I, L98].
- **Use:** direction and path; no linking word.
- **Pitfalls:** fr, es, en: inserting *pou* or *e*; zh: positive transfer. *Contrast:* zh-Hans (map contrast notes): `serial-verbs-motion`, `serial-verbs-arguments`: Mandarin serial verbs transfer well. hi (map contrast notes): `serial-verbs-motion`: Hindi compound verbs give some intuition for verb sequences.
- **Teach and prove:** listening with movement pictures; then build sequences. Mastery: 85% in listening.
- **Sources:** *Map row source:* L98; V15 [I] [V-doc `docs/curriculum/ht.md`, A2 table]. *Tags carried in this entry:* [I, L98].

### `completive-fin-sot`
- **Form:** *fin* (FW2 213), *sot* (517), *fèk* (1745); *gen tan* (with *deja*) "already, managed to" [I; ranks V computed; *gen tan* (verify)].
- **Use:** finished vs just done; *te fin* for "had finished".
- **Pitfalls:** fr: *venir de* calque with *vin*; all: confusing *sot* "just" with *soti* "leave". *Contrast:* zh-Hans (map contrast notes): `invariant-verbs`, `bare-verb-reading`, `completive-fin-sot`: like Mandarin, time and aspect are separate words, a real transfer advantage; but a bare Mandarin action verb does not by itself read as completed (Mandarin marks completion with *le*), so the Kreyòl completed reading must still be taught [I] (reviewer C).
- **Teach and prove:** timeline items; mastery 85%.
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, A2 table]. *Tags carried in this entry:* [I; ranks V computed; *gen tan* (verify)].

### `habitual-konn`
- **Form:** *konn* (FW2 152), *te konn* [I].
- **Use:** habit and experience ("tends to", "has ever"); *te konn* "used to"; the bare verb also gives routine.
- **Pitfalls:** all: reading *konn* only as "know".
- **Teach and prove:** disambiguation items (know vs habit); mastery 85%.
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, A2 table]. *Tags carried in this entry:* [I].

### `time-clauses-le`
- **Form:** *lè* (FW2 36), *avan*, *apre*, *depi*, *pandan*, *jiskaske* [I].
- **Use:** each clause carries its own markers; no sequence-of-tense rule.
- **Pitfalls:** fr: subjunctive or *quand* + future calques; all: dropping *te* in the second clause.
- **Teach and prove:** match clause pairs from clips; mastery 85%.
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, A2 table]. *Tags carried in this entry:* [I].

### `quantifiers-ht`
- **Form:** *chak*, *tout*, *kèk* (FW2 89), *plizyè* (117), *anpil*, *okenn* [I].
- **Use:** pre- vs post-nominal positions; *tout* in both.
- **Pitfalls:** fr: *beaucoup de* calque; all: *anpil* before vs after.
- **Teach and prove:** picture quantity items; mastery 85%.
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, A2 table]. *Tags carried in this entry:* [I].

### `yes-no-answers-and-tags-ht`
- **Form:** *wi* (FW2 372), *non* (104); short answers repeating the marker or verb; tags and checks such as *pa vre*, *tande* (244) [I; forms (verify)].
- **Use:** answering politely (a bare *wi*/*non* can be curt to elders: verify); checking agreement.
- **Pitfalls:** en: "yes/no" only; fr: *si* to contradict a negative question (Kreyòl usage (verify)).
- **Teach and prove:** listening to recorded exchanges; answer-choice items. Mastery: appropriate answer type in 85% of role-play turns.
- **Sources:** *Map row source:* V15 [I]; forms (verify) [V-doc `docs/curriculum/ht.md`, A2 table]. *Tags carried in this entry:* [I; forms (verify)].

### `independent-possessive-pa`
- **Form:** *pa* + pronoun ("mine", "yours"), alone or after a noun with the determiner [I, V15].
- **Use:** standalone possession, contrast.
- **Pitfalls:** all: confusing possessive *pa* with negative *pa*; fr: *le mien* calque.
- **Teach and prove:** whose-is-it items; disambiguation of the two *pa*. Mastery 85%.
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, A2 table]. *Tags carried in this entry:* [I, V15].

### `indefinite-pronouns-ht`
- **Form:** *yon moun*, *yon bagay* (*bagay* FW2 79), *yon kote*, *nenpòt* (167), *lòt* (40), *menm* (38), *kichòy* (6430, rare in writing) [I; ranks V computed].
- **Use:** someone, something, somewhere, any, other, same; negative versions are in `negative-words-ht`.
- **Pitfalls:** fr: *quelqu'un* calque; all: *menm* "same" vs emphatic *menm*.
- **Teach and prove:** fill items in context; mastery 85%.
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, A2 table]. *Tags carried in this entry:* [I; ranks V computed].

### `necessity-fok-bezwen`
- **Form:** *fò* (FW2 399), *fòk* (522), *bezwen* (101), *oblije*, *gen pou* [I; ranks V computed].
- **Use:** impersonal necessity with *fòk*; personal need with *bezwen*; obligation with *oblije*; *dwe* for duty and (B1) probability.
- **Pitfalls:** fr: *il faut que* calque with *ke*; en: "need to" with *pou*.
- **Teach and prove:** situation-choice items (rule, need, duty); mastery 85%.
- **Sources:** *Map row source:* V15 [I]; [V computed] ranks in FineWeb-2 [V-doc `docs/curriculum/ht.md`, A2 table]. *Tags carried in this entry:* [I; ranks V computed].

### `locatives-and-zero-preposition`
- **Form:** *anba* (FW2 128), *anwo*, *devan* (178), *dèyè* (503), *anndan* (563), *deyò* (474), *bò kote*, *ant*; zero preposition after motion verbs with *lakay* (234), *lekòl* (134), *lavil* [I; ranks V computed].
- **Use:** where things are; going home, to school, to town with no preposition.
- **Pitfalls:** fr: *à*/*chez* calques; all: adding *nan* before *lakay*.
- **Teach and prove:** picture-location and route items; mastery 85%.
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, A2 table]. *Tags carried in this entry:* [I; ranks V computed].

### `duration-and-frequency-ht`
- **Form:** *depi* (FW2 98), *pandan* (71); elapsed time and "ago" with **both** native frames, *gen* + time (*sa gen* …) and *fè* + time (*sa fè* …); frequency *chak* (83), *toujou* (94), *souvan* (346), *detanzantan*, *kèk fwa*. *janm* ("ever"; *pa janm* "never") belongs to `negative-words-ht` [I; distribution of the two frames (verify) against V15; ranks V computed] (resolver, 9 Dec 2026).
- **Use:** how long, since, ago, how often.
- **Pitfalls:** en: "for" calque with *pou*; fr: French word order or a French *il y a* token (the *gen* frame itself is native Kreyòl and is never marked wrong).
- **Teach and prove:** timeline and calendar items; mastery 85%.
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, A2 table]. *Tags carried in this entry:* [I; distribution of the two frames (verify) against V15; ranks V computed].

### `verb-short-and-long-forms`
- **Form:** pairs such as *al/ale* (FW2 153/119), *vin/vini* (86/189), *konn/konnen* (152/64), *gen/genyen*, *ka/kapab* [I; list (verify); ranks V computed].
- **Use:** short form before a complement or a following verb; long form clause-finally or stressed.
- **Pitfalls:** all: treating them as different verbs; short form at clause end.
- **Teach and prove:** listening first (same word, two shapes); then slot choice. Mastery 85%.
- **Sources:** *Map row source:* V15; VD07 [I]; list (verify) [V-doc `docs/curriculum/ht.md`, A2 table]. *Tags carried in this entry:* [I; list (verify); ranks V computed].

### `shopping-money-vocab`
- **Form:** *Scope:* ~50 lemmas: shops, change, gourdes and US dollars, mobile money (*lajan* FW2 122) [I]. *Entry data:* the "Haitian dollar" convention noted (verify). *Frequency band:* draws first on ranks 1,001–2,000 of the folded list (`frequency/ht.md`, Targets and bands) *(judgement)*.
- **Use:** *Map row:* Shops, markets, prices, gourdes and US dollars, mobile money and change. Serves `cando.a2.vocabulary`, `cando.a2.interaction`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are French-derived look-alikes whose meaning shifted (`false-friends`), nouns with an agglutinated French article (`agglutinated-article-nouns`) and French spellings (`official-1979-spelling`).
- **Teach and prove:** shopping role-play; mastery 85%.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/ht.md`, A2 table]. *Tags carried in this entry:* [I]. Placement or policy choices marked *(judgement)*.

### `travel-transport-vocab`
- **Form:** *Scope:* ~45 lemmas: tap-tap, bus, moto-taxi, road, ticket (*machin* FW2 224) [I]. *Frequency band:* draws first on ranks 1,001–2,000 of the folded list (`frequency/ht.md`, Targets and bands) *(judgement)*.
- **Use:** *Map row:* Tap-taps, buses, moto-taxis, roads, tickets and travel between towns. Serves `cando.a2.vocabulary`, `cando.a2.listening`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are French-derived look-alikes whose meaning shifted (`false-friends`), nouns with an agglutinated French article (`agglutinated-article-nouns`) and French spellings (`official-1979-spelling`).
- **Teach and prove:** route and ticket tasks; mastery 85%.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/ht.md`, A2 table]. *Tags carried in this entry:* [I]. Placement or policy choices marked *(judgement)*.

### `health-vocab`
- **Form:** *Scope:* ~50 lemmas: symptoms, clinic, pharmacy, traditional remedies; CMU medical sentences give a check list (`frequency/ht.md`) [V computed count]. *Frequency band:* draws first on ranks 1,001–2,000 of the folded list (`frequency/ht.md`, Targets and bands) *(judgement)*.
- **Use:** *Map row:* Symptoms, the clinic and the pharmacy, and traditional remedies. Serves `cando.a2.vocabulary`, `cando.a2.speaking`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are French-derived look-alikes whose meaning shifted (`false-friends`), nouns with an agglutinated French article (`agglutinated-article-nouns`) and French spellings (`official-1979-spelling`).
- **Teach and prove:** symptom description; mastery 85%.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/ht.md`, A2 table]. *Tags carried in this entry:* [V computed count]. Placement or policy choices marked *(judgement)*.

### `daily-routine-vocab`
- **Form:** *Scope:* ~40 lemmas of daily actions and chores. *Frequency band:* draws first on ranks 1,001–2,000 of the folded list (`frequency/ht.md`, Targets and bands) *(judgement)*.
- **Use:** *Map row:* Daily activities, chores and the order of the day. Serves `cando.a2.vocabulary`, `cando.a2.speaking`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are French-derived look-alikes whose meaning shifted (`false-friends`), nouns with an agglutinated French article (`agglutinated-article-nouns`) and French spellings (`official-1979-spelling`).
- **Teach and prove:** sequence-the-day items with `habitual-konn`; mastery 85%.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, A2 table]. Placement or policy choices marked *(judgement)*.

### `leisure-sports-vocab`
- **Form:** *Scope:* ~40 lemmas: football, music, dance, games, church and community events. *Frequency band:* draws first on ranks 1,001–2,000 of the folded list (`frequency/ht.md`, Targets and bands) *(judgement)*.
- **Use:** *Map row:* Football, music, dance, games and church and community events. Serves `cando.a2.vocabulary`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are French-derived look-alikes whose meaning shifted (`false-friends`), nouns with an agglutinated French article (`agglutinated-article-nouns`) and French spellings (`official-1979-spelling`).
- **Teach and prove:** preference tasks; mastery 85%.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/ht.md`, A2 table]. Placement or policy choices marked *(judgement)*.

### `describing-people`
- **Form:** *Scope:* ~45 lemmas for appearance and character. *Entry data:* skin-colour and hair terms flagged as socially loaded (`strong-language-awareness`) [I]. *Frequency band:* draws first on ranks 1,001–2,000 of the folded list (`frequency/ht.md`, Targets and bands) *(judgement)*.
- **Use:** *Map row:* Appearance and character. Serves `cando.a2.vocabulary`, `cando.a2.speaking`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are French-derived look-alikes whose meaning shifted (`false-friends`), nouns with an agglutinated French article (`agglutinated-article-nouns`) and French spellings (`official-1979-spelling`).
- **Teach and prove:** describe-the-picture; mastery 85%.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, A2 table]. *Tags carried in this entry:* [I]. Placement or policy choices marked *(judgement)*.

### `feelings-vocab`
- **Form:** *Scope:* ~35 lemmas; *grangou* (FW2 1334) and similar body-state words take the zero copula [I]. *Frequency band:* draws first on ranks 1,001–2,000 of the folded list (`frequency/ht.md`, Targets and bands) *(judgement)*.
- **Use:** *Map row:* Emotions and states, and how to ask how someone feels. Serves `cando.a2.vocabulary`, `cando.a2.online`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are French-derived look-alikes whose meaning shifted (`false-friends`), nouns with an agglutinated French article (`agglutinated-article-nouns`) and French spellings (`official-1979-spelling`).
- **Teach and prove:** emoji-to-word items; mastery 85%.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, A2 table]. *Tags carried in this entry:* [I]. Placement or policy choices marked *(judgement)*.

### `nature-and-animals-vocab`
- **Form:** *Scope:* ~50 lemmas: mountains, sea, crops, farm animals (*zwazo* FW2 3491). *Frequency band:* draws first on ranks 1,001–2,000 of the folded list (`frequency/ht.md`, Targets and bands) *(judgement)*.
- **Use:** *Map row:* Countryside, mountains, sea, crops and farm animals. Serves `cando.a2.vocabulary`, `cando.a2.reading`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are French-derived look-alikes whose meaning shifted (`false-friends`), nouns with an agglutinated French article (`agglutinated-article-nouns`) and French spellings (`official-1979-spelling`).
- **Teach and prove:** picture recognition; mastery 85%.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/ht.md`, A2 table]. Placement or policy choices marked *(judgement)*.

### `weather-vocab`
- **Form:** *Scope:* ~25 lemmas: rain, heat, wind, storm, hurricane season. Moved from A1 (map note). *Frequency band:* draws first on ranks 1,001–2,000 of the folded list (`frequency/ht.md`, Targets and bands) *(judgement)*.
- **Use:** *Map row:* Rain, heat, wind, storms and hurricane season. Serves `cando.a2.vocabulary`, `cando.a2.listening`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are French-derived look-alikes whose meaning shifted (`false-friends`), nouns with an agglutinated French article (`agglutinated-article-nouns`) and French spellings (`official-1979-spelling`).
- **Teach and prove:** weather report listening; mastery 85%.
- **Sources:** *Map row source:* CEFR; moved from A1 [I] [V-doc `docs/curriculum/ht.md`, A2 table]. Placement or policy choices marked *(judgement)*.

### `clothing-vocab`
- **Form:** *Scope:* ~30 lemmas. Moved from A1 (map note). *Frequency band:* draws first on ranks 1,001–2,000 of the folded list (`frequency/ht.md`, Targets and bands) *(judgement)*.
- **Use:** *Map row:* Clothes, shoes and colours of clothes. Serves `cando.a2.vocabulary`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are French-derived look-alikes whose meaning shifted (`false-friends`), nouns with an agglutinated French article (`agglutinated-article-nouns`) and French spellings (`official-1979-spelling`).
- **Teach and prove:** picture recall; mastery 85%.
- **Sources:** *Map row source:* CEFR; moved from A1 [I] [V-doc `docs/curriculum/ht.md`, A2 table]. Placement or policy choices marked *(judgement)*.

### `agglutinated-article-nouns`
- **Form:** *Scope:* ~60 frequent nouns with a fused French article or liaison consonant (*lekòl*, *lari*, *dlo*, *zwazo*, *lavil*, *lakay*) [I, V15, VD07]. *Entry data:* flag "fused article"; the Kreyòl determiner follows as for any noun. *Frequency band:* draws first on ranks 1,001–2,000 of the folded list (`frequency/ht.md`, Targets and bands) *(judgement)*.
- **Use:** *Map row:* Frequent nouns that swallowed a French article or liaison consonant (school, street, water, bird, town, home) and take the Kreyòl determiner after them like any noun. Serves `cando.a2.vocabulary`, `cando.a2.reading`.
- **Pitfalls:** fr: splitting off the *la*/*le*/*z* and putting the article before; es, pt: same.
- **Teach and prove:** spot-the-fused-noun items; production with the postposed determiner. Mastery: 90% correct with the taught set.
- **Sources:** *Map row source:* V15; VD07 [I] [V-doc `docs/curriculum/ht.md`, A2 table]. *Tags carried in this entry:* [I, V15, VD07]. Placement or policy choices marked *(judgement)*.

### `final-stress-and-rhythm`
- **Form:** *Contrast:* stress on the final syllable of the word or phrase; no lexical tone, no vowel reduction [I, V15].
- **Use:** *Map row:* Stress on the last syllable of a word or phrase, with no lexical tone and no reduced vowels. Serves `cando.a2.phonology`.
- **Pitfalls:** *Native notes:* en, es, pt: stress placed by native word habits (often penultimate); en, pt: reduced unstressed vowels (Spanish does not reduce them; corrected by reviewer C) [I]; zh: must not add tones. *Contrast:* zh-Hans (map contrast notes): `final-stress-and-rhythm`: no tone; learners must not assign tones.
- **Teach and prove:** *Scoring:* transcript-only; later coarse stress placement. recognition = tap the stressed syllable of a heard word or phrase. Mastery evidence: recognition items on two days; no production scoring yet (pronunciation stays outside level-up) (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, A2 table]. *Tags carried in this entry:* [I, V15].

### `short-forms-in-speech`
- **Form:** *Contrast:* pronoun, marker and negator short forms fusing at normal speed (*m*, *w*, *l*, *n*, *y*, *t*, *p*) [I].
- **Use:** *Map row:* How pronouns, markers and the negator shorten and fuse with neighbouring words at normal speed, and how the official spelling writes them; reading aid: short forms expanded inline at A1, on tap at A2–B1, off from B2. Serves `cando.a2.phonology`, `cando.a2.listening`.
- **Pitfalls:** *Native notes:* all: under-segmenting; heritage: strong.
- **Teach and prove:** *Scoring:* listening comprehension items (segment the fused chunk). clip slices slowed then normal. If no captioned clip exists yet, items come from recorded, licence-clear audio and text: CMU Haitian Creole speech and its transcripts (permissive, acknowledgement required) and VOA Kreyòl audio and transcripts (public domain) [V-doc `african-creole.md` §3.2; CMU licence `frequency/ht.md`]; never invented (resolver, 9 Dec 2026). Reading aid: short forms expanded inline at A1, on tap at A2–B1, off from B2 (map). Mastery: segmentation at the earn line.
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, A2 table]. *Tags carried in this entry:* [I]; [V-doc `african-creole.md` §3.2; CMU licence `frequency/ht.md`].

### `everyday-connectors`
- **Form:** *Frame by label:* *epi* (FW2 28), *men* (32), *oswa* (45), *paske* (80), *kidonk*, *apre*, *tou* [V computed ranks].
- **Use:** *Situation:* joining simple sentences.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** connect-two-ideas items; mastery 85%.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, A2 table]. *Tags carried in this entry:* [V computed ranks].

### `invitations-and-arrangements`
- **Form:** *Frame by label:* *pral* / *ap* + time word; *vle* + verb; polite declining with a reason [I].
- **Use:** *Situation:* inviting, accepting, declining, fixing a time.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** message exchange tasks; mastery = complete arrangement.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, A2 table]. *Tags carried in this entry:* [I].

### `online-transactions`
- **Form:** *Frame by label:* confirmation and problem words; French form-field labels recognised.
- **Use:** *Situation:* mobile money, ordering, booking; forms often in French.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** simulated order flow; mastery = task completed.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/ht.md`, A2 table].

### `relaying-the-main-point`
- **Form:** *Frame by label:* reporting verb *di* + gist; connectors.
- **Use:** *Situation:* passing on a notice or announcement (church, community, radio).
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** listen and relay; mastery = main point correct.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, A2 table].

### `group-task-language`
- **Form:** *Frame by label:* *ann* + verb; asking opinions with *kisa* … *panse* (labels) [I].
- **Use:** *Situation:* planning something together.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** shared-task simulation; mastery = suggestion and question each used.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, A2 table]. *Tags carried in this entry:* [I].

### `polite-requests`
- **Form:** *Frame by label:* *tanpri* (FW2 605), *souple* (3610), *silvouplè* (7361, more French-like), *ka* + verb, conditional softener *ta* (B1) [V computed ranks; register I].
- **Use:** *Situation:* asking a favour, permission, service. *Register boundary:* *silvouplè* sounds French-leaning; bare imperatives to strangers are rude.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are switching to French to sound polite and treating Kreyòl as "broken French" (`kreyol-french-diglossia`, map contrast notes, fr).
- **Teach and prove:** situation-choice items; mastery 85%.
- **Sources:** *Map row source:* V15; FSI [I] [V-doc `docs/curriculum/ht.md`, A2 table]. *Tags carried in this entry:* [V computed ranks; register I].

### `informal-messages`
- **Form:** *Content:* abbreviations, unaccented and French-influenced spellings (*eske* vs *èske*: FW2 562 vs 293) recognised, never produced [V computed].
- **Use:** *Situation:* WhatsApp and social media. *Register boundary:* official spelling expected in school, work and Okiri production.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are switching to French to sound polite and treating Kreyòl as "broken French" (`kreyol-french-diglossia`, map contrast notes, fr).
- **Teach and prove:** read real (licensed) chat screenshots. **Recognition only** (map flag): non-standard spellings are recognised, never produced. Mastery: recognition items on two days at the earn line (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* [I] [V-doc `docs/curriculum/ht.md`, A2 table]. *Tags carried in this entry:* [V computed].

### `address-and-respect-terms`
- **Form:** *Frame by label:* *madan* (FW2 1725), *mesye* (449), *msye* (1607; "the guy", often third person), *tonton*, *matant* as respectful address [I; ranks V computed].
- **Use:** *Situation:* addressing elders, strangers, officials. *Register boundary:* no T/V pronouns; respect is carried by titles, greetings and indirectness.
- **Pitfalls:** *Contrast:* en (map contrast notes): **Heritage learners** (English-dominant): strong `bare-verb-reading`, `progressive-ap`, `greetings-politeness` and listening; gaps in `anterior-te` and `tma-combinations`, in `official-1979-spelling` (they often write by English or French intuition), in `formal-register` and `address-and-respect-terms` beyond the family, and in `academic-lexicon`. Place by level check; offer spelling and register tracks early *(judgement)*. hi (map contrast notes): `address-and-respect-terms`: Hindi's three-way pronoun politeness does not exist; respect comes from titles. fr (map contrast notes): `pronouns-and-short-forms`, `address-and-respect-terms`: no tu/vous; using French politeness formulas sounds stiff.
- **Teach and prove:** pick-the-address items by age and status; mastery 85%.
- **Sources:** *Map row source:* V15; APK [I] [V-doc `docs/curriculum/ht.md`, A2 table]. *Tags carried in this entry:* [I; ranks V computed]. Placement or policy choices marked *(judgement)*.


## B1

### `conditional-ta`
- **Form:** *ta* (FW2 46), from *te* + *a*; *te ta* "would have" [I, V15, L98].
- **Use:** "would", polite wishes and requests, hypothetical results.
- **Pitfalls:** fr, es: conditional ending reflex; all: *ta* vs *te* in fast speech.
- **Teach and prove:** polite-wish chunks first; then hypothetical outcomes. Mastery 85%.
- **Sources:** *Map row source:* V15; L98 [I] [V-doc `docs/curriculum/ht.md`, B1 table]. *Tags carried in this entry:* [I, V15, L98].

### `si-clauses`
- **Form:** *si* + clause; *te* in the *si* clause for unreal conditions; *ta* in the result [I, V15].
- **Use:** real and unreal conditions.
- **Pitfalls:** fr: *si* + future rule imported in reverse; en: "would" in both clauses.
- **Teach and prove:** match condition to result from clips; mastery 85%.
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, B1 table]. *Tags carried in this entry:* [I, V15].

### `relative-clauses-ki-zero`
- **Form:** *ki* (FW2 5) for subject relatives; no relativiser for object relatives; determiner after the whole clause [I, V15, L98].
- **Use:** identifying people and things; the clause-final determiner is the key learner signal.
- **Pitfalls:** all: determiner on the head noun before the clause; fr: *que* calque with *ke* for objects.
- **Teach and prove:** bracket the relative clause and place the determiner; mastery 85%.
- **Sources:** *Map row source:* V15; L98 [I] [V-doc `docs/curriculum/ht.md`, B1 table]. *Tags carried in this entry:* [I, V15, L98].

### `se-ki-cleft`
- **Form:** *se* + focused phrase (+ *ki* after a focused subject) [I, V15, DeGraff].
- **Use:** contrastive focus and focused questions.
- **Pitfalls:** fr: *c'est… qui/que* both imported; en: overuse.
- **Teach and prove:** identify the focused element in clips; mastery 85%.
- **Sources:** *Map row source:* V15; DeGraff [I] [V-doc `docs/curriculum/ht.md`, B1 table]. *Tags carried in this entry:* [I, V15, DeGraff].

### `causative-fe`
- **Form:** *fè* + causee + verb; *fè* in fixed phrases [I, V15, L98].
- **Use:** "make/have someone do"; frequent light-verb uses.
- **Pitfalls:** fr: *faire faire* order transferred with extra prepositions.
- **Teach and prove:** who-did-what items; mastery 85%.
- **Sources:** *Map row source:* V15; L98 [I] [V-doc `docs/curriculum/ht.md`, B1 table]. *Tags carried in this entry:* [I, V15, L98].

### `serial-verbs-arguments`
- **Form:** serial *bay* (beneficiary/recipient), *pran* (handled object), similar verbs [I, L98].
- **Use:** they do the work of prepositions ("for", "with").
- **Pitfalls:** fr, en: *pou* everywhere instead of serial *bay*; zh: positive transfer. *Contrast:* zh-Hans (map contrast notes): `serial-verbs-motion`, `serial-verbs-arguments`: Mandarin serial verbs transfer well.
- **Teach and prove:** role identification in clips; mastery 85%.
- **Sources:** *Map row source:* L98; V15 [I] [V-doc `docs/curriculum/ht.md`, B1 table]. *Tags carried in this entry:* [I, L98].

### `complement-clauses`
- **Form:** verbs of saying, thinking, knowing + optional *ke* (FW2 27) or zero [I, V15].
- **Use:** opinions, reports, beliefs; markers chosen freely in the complement.
- **Pitfalls:** fr: obligatory *que* and subjunctive reflex.
- **Teach and prove:** opinion frames; mastery 85%.
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, B1 table]. *Tags carried in this entry:* [I, V15].

### `pou-purpose-obligation`
- **Form:** *pou* + verb (purpose); subject + *pou* + verb (obligation, "supposed to") [I, V15].
- **Use:** one of the most frequent words (FW2 3); several roles.
- **Pitfalls:** all: reading obligation *pou* as purpose; en: "for" calque.
- **Teach and prove:** role-disambiguation items; mastery 85%.
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, B1 table]. *Tags carried in this entry:* [I, V15].

### `reported-speech-ht`
- **Form:** reporting verbs + complement; *si* for "whether"; question words for indirect questions [I; no forced backshift (verify)].
- **Use:** relaying messages between people (`informal-go-between`).
- **Pitfalls:** fr, en: forced tense backshift.
- **Teach and prove:** relay tasks from recorded messages; mastery 85%.
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, B1 table]. *Tags carried in this entry:* [I; no forced backshift (verify)].

### `impersonal-yo`
- **Form:** *yo* with no antecedent [I, V15, APiCS 49].
- **Use:** "people/they" in general; the everyday passive equivalent.
- **Pitfalls:** all: searching for an antecedent; en: building a passive.
- **Teach and prove:** "who did it?" items with unknown agent; mastery 85%.
- **Sources:** *Map row source:* V15; APiCS 49 [I] [V-doc `docs/curriculum/ht.md`, B1 table]. *Tags carried in this entry:* [I, V15, APiCS 49].

### `reduplication-ht`
- **Form:** repeated adjective, adverb or verb; *piti piti* type adverbs [I, V15, APiCS 49].
- **Use:** intensity, distribution, attenuation, depending on word and intonation.
- **Pitfalls:** all: one meaning for all reduplications.
- **Teach and prove:** listening with meaning choice (recognition); recall = complete a reduplicated form from a known adjective; productive = one intensifying reduplication of a known adjective in a typed description. Mastery: all three at the earn line (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* V15; APiCS 49 [I] [V-doc `docs/curriculum/ht.md`, B1 table]. *Tags carried in this entry:* [I, V15, APiCS 49].

### `modal-nuance`
- **Form:** *dwe* (probability), *ka* (possibility, permission), *sanble* (FW2 371), *petèt* (1224) [I].
- **Use:** degrees of certainty.
- **Pitfalls:** en: *dwe* read only as obligation.
- **Teach and prove:** certainty-scale items; mastery 85%.
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, B1 table]. *Tags carried in this entry:* [I].

### `kite-let-and-se-pou-wishes`
- **Form:** *kite* (FW2 130) + person + verb; *se pou* + subject + verb for third-person commands, wishes, blessings [I, V15].
- **Use:** permission, letting happen, optative formulas in prayers and speeches.
- **Pitfalls:** fr: *laisser* vs *que* + subjunctive split; all: *se pou* read as purpose.
- **Teach and prove:** situation-choice (allow vs wish); mastery 85%.
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, B1 table]. *Tags carried in this entry:* [I, V15].

### `reciprocal-youn-lot`
- **Form:** *youn* (FW2 106) … *lòt* (40) frames [I, V15].
- **Use:** "each other"; contrast with reflexive *tèt*.
- **Pitfalls:** fr: *se* reciprocal; all: using *tèt* for reciprocal.
- **Teach and prove:** picture pairs (self vs each other); mastery 85%.
- **Sources:** *Map row source:* V15; APiCS 49 [I] [V-doc `docs/curriculum/ht.md`, B1 table]. *Tags carried in this entry:* [I, V15].

### `sentence-final-particles`
- **Form:** sentence-final particles and tags only: final *non* and *wi* as emphatics, *tande* (244), *pa vre*, *menm*, *kanmenm* (3417), address words such as *monchè* (9207) [I; ranks V computed; written text under-counts them]. Clause-initial *atò*, *enben*, *alò*, *bon* moved to `spoken-fillers` (resolver, 9 Dec 2026).
- **Use:** insistence, softening, surprise, shared knowledge. Re-levelled from C1 (map revision).
- **Pitfalls:** all: ignoring them in listening; overusing them in writing.
- **Teach and prove:** **recognition only** (map flag; grammar, so the FE-21 exemption is needed): function choice from recorded clips, position stated as "at the end". Production is welcome in Talk scenes and modelled at C1 in `idiomatic-fluency`, never required. Mastery: recognition items on two days at the earn line (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, B1 table]. *Tags carried in this entry:* [I; ranks V computed; written text under-counts them].

### `work-and-study-vocab`
- **Form:** *Scope:* ~80 lemmas: work, school, exams, job search (*travay* FW2 ~60). *Frequency band:* draws first on ranks 2,001–3,000 of the folded list (`frequency/ht.md`, Targets and bands) *(judgement)*.
- **Use:** *Map row:* Work, school, exams and the vocabulary of a job search. Serves `cando.b1.vocabulary`, `cando.b1.writing`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are French-derived look-alikes whose meaning shifted (`false-friends`), nouns with an agglutinated French article (`agglutinated-article-nouns`) and French spellings (`official-1979-spelling`).
- **Teach and prove:** CV and interview tasks; mastery 85%.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, B1 table]. Placement or policy choices marked *(judgement)*.

### `technology-internet-vocab`
- **Form:** *Scope:* ~60 lemmas, many English loans with Kreyòl spelling [I]. *Entry data:* loan origin flag; accepted variant spellings. *Frequency band:* draws first on ranks 2,001–3,000 of the folded list (`frequency/ht.md`, Targets and bands) *(judgement)*.
- **Use:** *Map row:* Phones, apps, social media and mobile money, with many English loans. Serves `cando.b1.vocabulary`, `cando.b1.online`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are French-derived look-alikes whose meaning shifted (`false-friends`), nouns with an agglutinated French article (`agglutinated-article-nouns`) and French spellings (`official-1979-spelling`).
- **Teach and prove:** phone/app tasks; mastery 85%.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/ht.md`, B1 table]. *Tags carried in this entry:* [I]. Placement or policy choices marked *(judgement)*.

### `housing-vocab`
- **Form:** *Scope:* ~50 lemmas: renting, rooms, water, electricity, repairs. *Frequency band:* draws first on ranks 2,001–3,000 of the folded list (`frequency/ht.md`, Targets and bands) *(judgement)*.
- **Use:** *Map row:* Renting, rooms, water, electricity and repairs. Serves `cando.b1.vocabulary`, `cando.b1.interaction`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are French-derived look-alikes whose meaning shifted (`false-friends`), nouns with an agglutinated French article (`agglutinated-article-nouns`) and French spellings (`official-1979-spelling`).
- **Teach and prove:** problem-report tasks; mastery 85%.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/ht.md`, B1 table]. Placement or policy choices marked *(judgement)*.

### `everyday-admin-vocab`
- **Form:** *Scope:* ~60 lemmas; French equivalents shown because forms are often in French. *Frequency band:* draws first on ranks 2,001–3,000 of the folded list (`frequency/ht.md`, Targets and bands) *(judgement)*.
- **Use:** *Map row:* Documents, offices and forms, often met in French, with their Kreyòl equivalents. Serves `cando.b1.vocabulary`, `cando.b1.reading`, `cando.b1.mediation`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are French-derived look-alikes whose meaning shifted (`false-friends`), nouns with an agglutinated French article (`agglutinated-article-nouns`) and French spellings (`official-1979-spelling`).
- **Teach and prove:** form-reading tasks; mastery 85%.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/ht.md`, B1 table]. Placement or policy choices marked *(judgement)*.

### `false-friends`
- **Form:** *Scope:* ~80 items keyed by native language; fr content starts in A1 contrast notes [V-doc map]. *Entry data:* each item checked against VD07 before content (map note); *nèg* (everyday "man/person", neutral) is the key en item and must be explained, never avoided [I]. *Frequency band:* draws first on ranks 2,001–3,000 of the folded list (`frequency/ht.md`, Targets and bands) *(judgement)*.
- **Use:** *Map row:* French-derived words whose meaning or use has shifted, and lookalikes with English, Spanish and Portuguese; contents keyed by native language. Serves `cando.b1.vocabulary`, `cando.b1.reading`.
- **Pitfalls:** *Contrast:* es (map contrast notes): `false-friends`: many Kreyòl words look Spanish-like through shared Romance roots; meanings follow French, not Spanish. pt-BR (map contrast notes): `false-friends`: Romance-root lookalikes whose meaning follows French. fr (map contrast notes): `false-friends`: the core list. Words that look French but have shifted meaning or use, from the first lesson (contents keyed by native language; (verify) each item against VD07).
- **Teach and prove:** meaning-choice items with the lookalike as distractor; mastery 85%.
- **Sources:** *Map row source:* VD07; V15 [I] [V-doc `docs/curriculum/ht.md`, B1 table]. *Tags carried in this entry:* [V-doc map]; [I]. Placement or policy choices marked *(judgement)*.

### `community-and-belief-vocab`
- **Form:** *Scope:* ~60 lemmas: church, *lakou*, *konbit* (collective work), festivals, Vodou terms [I]. *Frequency band:* draws first on ranks 2,001–3,000 of the folded list (`frequency/ht.md`, Targets and bands) *(judgement)*.
- **Use:** *Register boundary:* Vodou treated factually and respectfully; no caricature; stigma noted.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are French-derived look-alikes whose meaning shifted (`false-friends`), nouns with an agglutinated French article (`agglutinated-article-nouns`) and French spellings (`official-1979-spelling`).
- **Teach and prove:** culture listening. **Recognition only** (map flag). Mastery: recognition items on two days at the earn line; production of church and community words is practised in other concepts, never required here (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, B1 table]. *Tags carried in this entry:* [I]. Placement or policy choices marked *(judgement)*.

### `diaspora-and-remittances-vocab`
- **Form:** *Scope:* ~40 lemmas: *dyaspora* (FW2 1770), *transfè* (1633), *viza* (1718), papers, visits home, the words each side uses about the other [I; ranks V computed]. *Frequency band:* draws first on ranks 2,001–3,000 of the folded list (`frequency/ht.md`, Targets and bands) *(judgement)*.
- **Use:** *Register boundary:* "diaspora" can be affectionate or teasing; noted, not taught as insult.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are French-derived look-alikes whose meaning shifted (`false-friends`), nouns with an agglutinated French article (`agglutinated-article-nouns`) and French spellings (`official-1979-spelling`).
- **Teach and prove:** remittance and visit scenarios; mastery 85%.
- **Sources:** *Map row source:* [I] [V-doc `docs/curriculum/ht.md`, B1 table]. *Tags carried in this entry:* [I; ranks V computed]. Placement or policy choices marked *(judgement)*.

### `connected-speech-reductions`
- **Form:** *Contrast:* fast-speech reductions of markers, pronouns and frequent words; determiner fusion [I].
- **Use:** *Map row:* Fast-speech reductions of markers, pronouns and frequent words, and how the determiner fuses in rapid speech. Serves `cando.b1.phonology`, `cando.b1.listening`.
- **Pitfalls:** *Common errors (from `phonology/ht.md`, concept notes; written at the migration, checked by reviewer C):* all: missing the marker in fused *t ap*, *p ap*; fr natives: expecting French liaison patterns [I].
- **Teach and prove:** *Scoring:* listening comprehension only. dictation of reduced chunks from clips; mastery 85%.
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, B1 table]. *Tags carried in this entry:* [I].

### `nasal-assimilation`
- **Form:** *Contrast:* nasality spreading from nasal consonants and vowels, including the progressive nasalisation of a final vowel after *m* or *n* (the *mi*, *mou*, *ni*, *nou* endings that take *an*); why the determiner becomes *an*/*nan*/*lan* [I; determiner conditions V, secondary, see `determiner-allomorphs`].
- **Use:** *Map row:* How nasality spreads from a nasal consonant or vowel to neighbouring sounds, including the progressive nasalisation of a final vowel after m or n (the mi, mou, ni, nou endings), and why the determiner changes shape. Serves `cando.b1.phonology`.
- **Pitfalls:** *Common errors (from `phonology/ht.md`, concept notes; written at the migration, checked by reviewer C):* en, es: not hearing the nasal trigger; all: *a* on the "family" type (final *mi*, *mou*, *ni*, *nou*) [I; interim notes].
- **Teach and prove:** *Scoring:* transcript; later nasal identity. predict the determiner from the heard noun; mastery 85%.
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, B1 table]. *Tags carried in this entry:* [I; determiner conditions V, secondary, see `determiner-allomorphs`].

### `spoken-fillers`
- **Form:** *Frame by label:* fillers and agreement tokens, and clause-initial discourse markers *atò* (FW2 5539), *enben* (4443), *alò* (3757), *bon* that open a turn or clause [I; ranks V computed]; inventory to be completed from corrected captions, not invented.
- **Use:** *Situation:* hesitation, back-channelling on the phone and radio.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** **recognition only** (map flag): listening identification of function and position (turn-opening vs back-channel). Mastery: recognition items on two days at the earn line (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/ht.md`, B1 table]. *Tags carried in this entry:* [I; ranks V computed].

### `idioms`
- **Form:** *Map row:* Frequent fixed expressions, many built on body parts and everyday verbs.
- **Use:** *Situation:* everyday fixed expressions, many with body parts and *fè*, *bay*, *pran*.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** *Content rule:* idioms taken from attested clips or VD07, never coined. meaning-choice; mastery 85%.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/ht.md`, B1 table].

### `sequencing-a-story`
- **Form:** *Frame by label:* bare verbs for events, *te* for background, *apre* / *lè* / *answit* connectors [I].
- **Use:** *Situation:* telling what happened.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** retell a clip; mastery = events in order with correct marking.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/ht.md`, B1 table]. *Tags carried in this entry:* [I].

### `expressing-opinion`
- **Form:** *Frame by label:* opinion verbs + complement; reasons with *paske*.
- **Use:** *Situation:* radio call-ins, family debates.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** opinion tasks; mastery = opinion plus reason.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, B1 table].

### `cause-and-consequence`
- **Form:** *Frame by label:* *paske* (FW2 80), *kòm* (70), *kidonk* (512), *donk* (1119), *se pou sa* [I; ranks V computed].
- **Use:** *Map row:* Because, since, so and that is why. Serves `cando.b1.speaking`, `cando.b1.writing`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** link cause and effect; mastery 85%.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, B1 table]. *Tags carried in this entry:* [I; ranks V computed].

### `complaints-and-problems`
- **Form:** *Frame by label:* problem + request with *ka* / *ta* softeners.
- **Use:** *Situation:* shop, landlord, service, phone company. *Register boundary:* indirectness preferred (`polite-disagreement`).
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** complaint role-play; mastery = problem stated and fix requested politely.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, B1 table].

### `hopes-plans-ambitions`
- **Form:** *Frame by label:* *ta renmen* (label), *pral*, *va*, *espere* [I].
- **Use:** *Map row:* Talking about wishes, plans and what you would like to do. Serves `cando.b1.speaking`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** future-plans task; mastery = two plans and one wish.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, B1 table]. *Tags carried in this entry:* [I].

### `online-comments-and-replies`
- **Form:** *Content:* recognise non-standard spellings; produce official spelling.
- **Use:** *Situation:* Facebook and YouTube comments, group chats.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** reply-to-a-post tasks; mastery = relevant, polite reply.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, B1 table].

### `summarising-a-short-text`
- **Form:** *Map row:* Summarising a short article or message in Kreyòl, including one read in French or English.
- **Use:** *Situation:* summarising Kreyòl, French or English short texts in Kreyòl.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** summary tasks with key-point checklist; mastery = 3 of 4 key points.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/ht.md`, B1 table].

### `checking-understanding`
- **Form:** *Frame by label:* repeat-back frames, tags (`yes-no-answers-and-tags-ht`).
- **Use:** *Map row:* Repeating back, asking for confirmation and checking a detail. Serves `cando.b1.interaction`, `cando.b1.mediation`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** clarification role-play; mastery = one successful check per exchange.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, B1 table].

### `informal-go-between`
- **Form:** *Map row:* Relaying between two people, such as a relative in Haiti and a diaspora visitor.
- **Use:** *Situation:* relative in Haiti and diaspora visitor; one side may be French- or English-dominant.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** three-way relay simulation; mastery = message relayed accurately.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/ht.md`, B1 table].

### `formal-register`
- **Form:** *Content:* French-leaning vocabulary and formulas; *silvouplè*-type politeness; recognition first, then polite use.
- **Use:** *Situation:* meetings, sermons, offices. *Register boundary:* over-Frenchified speech can sound distant (map fr notes, verify).
- **Pitfalls:** *Contrast:* en (map contrast notes): **Heritage learners** (English-dominant): strong `bare-verb-reading`, `progressive-ap`, `greetings-politeness` and listening; gaps in `anterior-te` and `tma-combinations`, in `official-1979-spelling` (they often write by English or French intuition), in `formal-register` and `address-and-respect-terms` beyond the family, and in `academic-lexicon`. Place by level check; offer spelling and register tracks early *(judgement)*. fr (map contrast notes): `kreyol-french-diglossia`, `diglossia-in-practice`, `formal-register`: French is the prestige language in Haiti; a French speaker who switches to French can be taken as claiming status, and one who speaks Frenchified Kreyòl can sound distant *(judgement, verify with native reviewers)*.
- **Teach and prove:** plain vs formal sorting (recognition); recall = pick and type the formal formula for a slot; productive = a short formal turn in a meeting or office Talk scene, judged on (1) formal address, (2) a formal politeness formula, (3) no chat forms. Mastery at the earn line (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, B1 table]. Placement or policy choices marked *(judgement)*.

### `regional-variety-recognition`
- **Form:** *Content:* northern possessive with *a*, other pronoun and marker variants, southern lexical items [I; features (verify), map call 4].
- **Use:** *Map row:* Recognising common Cap-Haïtien (northern) and southern features in pronouns, possessives, markers and words, accepted in answers; recognition only. Serves `cando.b1.listening`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are switching to French to sound polite and treating Kreyòl as "broken French" (`kreyol-french-diglossia`, map contrast notes, fr).
- **Teach and prove:** *Grader:* accepts listed regional forms in production. recorded northern and southern clips. **Recognition only** (map flag; the grader still accepts listed regional forms anywhere). Mastery: recognition items on two days at the earn line (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* V15; APiCS 49 (verify features) [V-doc `docs/curriculum/ht.md`, B1 table]. *Tags carried in this entry:* [I; features (verify), map call 4].

### `code-switching-awareness`
- **Form:** *Content:* French insertions in formal and educated speech; English insertions in diaspora and online speech.
- **Use:** *Register boundary:* both are real usage, not errors; Okiri production stays Kreyòl.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are switching to French to sound polite and treating Kreyòl as "broken French" (`kreyol-french-diglossia`, map contrast notes, fr).
- **Teach and prove:** spot-the-switch in clips. **Recognition only** (map flag). Mastery: recognition items on two days at the earn line (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, B1 table].


## B2

### `predicate-cleft`
- **Form:** *se* + verb or adjective fronted, repeated in place [I, L98, DeGraff, V15].
- **Use:** emphasis, "really", cause or manner readings; very frequent in speech.
- **Pitfalls:** all: reading the doubled verb as a typo or two events; en: no equivalent.
- **Teach and prove:** recognition from B1 listening; at B2 production in emphatic replies. Mastery: 85% correct reading, attested productive use.
- **Sources:** *Map row source:* L98; DeGraff; V15 [I] [V-doc `docs/curriculum/ht.md`, B2 table]. *Tags carried in this entry:* [I, L98, DeGraff, V15].

### `patient-subjects`
- **Form:** patient as subject of an ordinary verb; impersonal *yo*; rare written agent phrase [I, V15, L98].
- **Use:** passive equivalents.
- **Pitfalls:** fr, en, es: building a passive with *te* + "be".
- **Teach and prove:** rewrite headlines' agentless meaning; mastery 85%.
- **Sources:** *Map row source:* V15; L98 [I] [V-doc `docs/curriculum/ht.md`, B2 table]. *Tags carried in this entry:* [I, V15, L98].

### `tma-full-system`
- **Form:** all combinations of *te*, *ap*, *pral*, *va*, *ta*, *konn*, *fin*, *sot* [I, V15].
- **Use:** narrative and hypothetical sequencing.
- **Pitfalls:** all: over-marking every clause; heritage: gaps in *te ta* and *te konn*.
- **Teach and prove:** cloze from real narratives; mastery 85%.
- **Sources:** *Map row source:* V15; APiCS 49 [I] [V-doc `docs/curriculum/ht.md`, B2 table]. *Tags carried in this entry:* [I, V15].

### `topic-and-dislocation`
- **Form:** fronted or right-dislocated phrase with resumptive pronoun; emphatic *menm* [I, V15].
- **Use:** topic setting in conversation and radio.
- **Pitfalls:** all: missing the resumptive pronoun.
- **Teach and prove:** identify topic in clips; mastery 85%.
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, B2 table]. *Tags carried in this entry:* [I, V15].

### `concessive-clauses`
- **Form:** *malgre* (FW2 354), *menm si*, *kwak*, *sepandan* (369) [I; ranks V computed].
- **Use:** concession and contrast.
- **Pitfalls:** fr: subjunctive reflex after *bien que*-type words.
- **Teach and prove:** connect contrasting ideas; mastery 85%.
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, B2 table]. *Tags carried in this entry:* [I; ranks V computed].

### `advanced-relatives`
- **Form:** relatives on prepositions and possessors, resumptive pronoun or stranded preposition [I, V15, L98].
- **Use:** dense description in news and writing.
- **Pitfalls:** fr: *dont*/*auquel* calques.
- **Teach and prove:** parse relatives in news text; mastery 85%.
- **Sources:** *Map row source:* V15; L98 [I] [V-doc `docs/curriculum/ht.md`, B2 table]. *Tags carried in this entry:* [I, V15, L98].

### `degree-and-intensifiers`
- **Form:** *twò*, *ase*, *tèlman … ke*, *anpil*, *trè* (French-leaning) [I].
- **Use:** degree and result clauses.
- **Pitfalls:** all: *trè* overuse (sounds formal).
- **Teach and prove:** grading-scale items; mastery 85%.
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, B2 table]. *Tags carried in this entry:* [I].

### `aspectual-verbs`
- **Form:** *kòmanse*, *sispann*, *kontinye* ("keep on"), *rive* ("manage"), inchoative *vin* ("become", "come to"), *toujou* + verb ("still") in serial position [I; (verify)].
- **Use:** begin, stop, continue, manage, become, still.
- **Pitfalls:** fr: *à*/*de* inserted.
- **Teach and prove:** cloze; mastery 85%.
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, B2 table]. *Tags carried in this entry:* [I; (verify)].

### `comparison-advanced`
- **Form:** *plis … plis*, *pi plis*, comparison of actions with *pase* [I].
- **Use:** *Map row:* The more … the more, more and more, and comparisons of actions. Serves `cando.b2.grammar`, `cando.b2.writing`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the course-wide traps apply (map contrast notes): fr, es and pt natives look for inflection and put determiners before the noun, en natives insert a copula or an article.
- **Teach and prove:** proportional comparisons in argument tasks; mastery 85%.
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, B2 table]. *Tags carried in this entry:* [I].

### `reference-and-ellipsis-ht`
- **Form:** *li* and *sa* for things and propositions; anaphoric determiner for known referents; dropped objects and verbs recoverable from context [I, V15].
- **Use:** cohesion in conversation and news.
- **Pitfalls:** fr, es: *il/elle* gender search; en: inserting "it" everywhere.
- **Teach and prove:** reference-tracking items on real texts; mastery 85%.
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, B2 table]. *Tags carried in this entry:* [I, V15].

### `news-and-media-vocab`
- **Form:** *Scope:* ~120 lemmas from VOA Kreyòl (the largest FW2 domain, 17,803 documents) [V computed]. *Frequency band:* draws first on ranks 3,001–5,000 of the folded list (`frequency/ht.md`, Targets and bands) *(judgement)*.
- **Use:** *Map row:* Radio, press and online news vocabulary. Serves `cando.b2.vocabulary`, `cando.b2.listening`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are French-derived look-alikes whose meaning shifted (`false-friends`), nouns with an agglutinated French article (`agglutinated-article-nouns`) and French spellings (`official-1979-spelling`).
- **Teach and prove:** headline comprehension; mastery 85%.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, B2 table]. *Tags carried in this entry:* [V computed]. Placement or policy choices marked *(judgement)*.

### `society-politics-vocab`
- **Form:** *Scope:* ~150 lemmas: government, elections, rights, migration, security. *Frequency band:* draws first on ranks 3,001–5,000 of the folded list (`frequency/ht.md`, Targets and bands) *(judgement)*.
- **Use:** *Register boundary:* current politics and gang violence handled factually; no partisan content.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are French-derived look-alikes whose meaning shifted (`false-friends`), nouns with an agglutinated French article (`agglutinated-article-nouns`) and French spellings (`official-1979-spelling`).
- **Teach and prove:** news listening; mastery 85%.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/ht.md`, B2 table]. Placement or policy choices marked *(judgement)*.

### `business-and-economy-vocab`
- **Form:** *Scope:* ~100 lemmas: trade, prices, remittances, small business, the informal market. *Frequency band:* draws first on ranks 3,001–5,000 of the folded list (`frequency/ht.md`, Targets and bands) *(judgement)*.
- **Use:** *Map row:* Trade, prices, remittances and small business. Serves `cando.b2.vocabulary`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are French-derived look-alikes whose meaning shifted (`false-friends`), nouns with an agglutinated French article (`agglutinated-article-nouns`) and French spellings (`official-1979-spelling`).
- **Teach and prove:** market-report tasks; mastery 85%.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/ht.md`, B2 table]. Placement or policy choices marked *(judgement)*.

### `science-environment-vocab`
- **Form:** *Scope:* ~100 lemmas: deforestation, disasters, health science; MIT-Haiti terms checked for licence before use (CC BY-NC-SA on video credits [V-doc `african-creole.md` §3.2, itself I/secondary]). *Frequency band:* draws first on ranks 3,001–5,000 of the folded list (`frequency/ht.md`, Targets and bands) *(judgement)*.
- **Use:** *Map row:* Environment, deforestation, disasters and health science, with the MIT-Haiti Initiative's Kreyòl terms. Serves `cando.b2.vocabulary`, `cando.b2.reading`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are French-derived look-alikes whose meaning shifted (`false-friends`), nouns with an agglutinated French article (`agglutinated-article-nouns`) and French spellings (`official-1979-spelling`).
- **Teach and prove:** reading short science texts; mastery 85%.
- **Sources:** *Map row source:* CEFR; MIT-HI [I] [V-doc `docs/curriculum/ht.md`, B2 table]. *Tags carried in this entry:* [V-doc `african-creole.md` §3.2, itself I/secondary]. Placement or policy choices marked *(judgement)*.

### `arts-culture-vocab`
- **Form:** *Scope:* ~100 lemmas: *konpa*, *rasin*, painting, literature; *kanaval* (carnival, before Lent) and *rara* (the separate Lenten street-procession music up to Easter) as two items [I] (resolver, 9 Dec 2026). *Frequency band:* draws first on ranks 3,001–5,000 of the folded list (`frequency/ht.md`, Targets and bands) *(judgement)*.
- **Use:** *Map row:* Music genres, painting, literature, carnival (kanaval) and the separate Lenten rara processions. Serves `cando.b2.vocabulary`, `cando.b2.listening`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are French-derived look-alikes whose meaning shifted (`false-friends`), nouns with an agglutinated French article (`agglutinated-article-nouns`) and French spellings (`official-1979-spelling`).
- **Teach and prove:** music and art clips; mastery 85%.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/ht.md`, B2 table]. *Tags carried in this entry:* [I]. Placement or policy choices marked *(judgement)*.

### `word-building`
- **Form:** *Scope:* productive affixes (agent, abstract and action nouns), compounding, verbs used as nouns, agglutinated articles [I, V15, VD07]. *Frequency band:* draws first on ranks 3,001–5,000 of the folded list (`frequency/ht.md`, Targets and bands) *(judgement)*.
- **Use:** *Map row:* Productive suffixes and prefixes, compounding, verbs used as nouns (zero derivation) and agglutinated French articles in nouns. Serves `cando.b2.vocabulary`, `cando.b2.writing`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are French-derived look-alikes whose meaning shifted (`false-friends`), nouns with an agglutinated French article (`agglutinated-article-nouns`) and French spellings (`official-1979-spelling`).
- **Teach and prove:** derive-and-guess items; mastery 85%.
- **Sources:** *Map row source:* V15; VD07 [I] [V-doc `docs/curriculum/ht.md`, B2 table]. *Tags carried in this entry:* [I, V15, VD07]. Placement or policy choices marked *(judgement)*.

### `focus-and-emphasis-prosody`
- **Form:** *Contrast:* pitch and stress on focused words with clefts and doubling [I].
- **Use:** *Map row:* Pitch and stress on focused words, alongside clefts and doubling. Serves `cando.b2.phonology`.
- **Pitfalls:** *Common errors (from `phonology/ht.md`, concept notes; written at the migration, checked by reviewer C):* en: stressing the focused word without the cleft; fr: relying on *c'est … que* calques [I].
- **Teach and prove:** *Scoring:* recognition items only; no automatic scoring planned. find-the-focus in clips; mastery 85%.
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, B2 table]. *Tags carried in this entry:* [I].

### `argument-connectors`
- **Form:** *Frame by label:* *anplis*, *sepandan*, *poutan*, *kidonk*, *alòs* (FW2 3356), *sinon* (2874) [I; ranks V computed].
- **Use:** *Map row:* Moreover, however, therefore and on the other hand, many of them French-derived. Serves `cando.b2.writing`, `cando.b2.speaking`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** argument outlines; mastery 85%.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, B2 table]. *Tags carried in this entry:* [I; ranks V computed].

### `concession-and-opposition`
- **Form:** *Frame by label:* concessive clauses + opposing connector.
- **Use:** *Map row:* Conceding a point and opposing it. Serves `cando.b2.speaking`, `cando.b2.writing`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** debate turns; mastery = concession then counter.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, B2 table].

### `facilitating-a-discussion`
- **Form:** *Map row:* Inviting reactions, giving the floor and developing others' ideas.
- **Use:** *Situation:* community meeting, class, radio panel.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** chair a simulated meeting; mastery = invites and summarises.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, B2 table].

### `hedging-and-nuance`
- **Form:** *Frame by label:* *petèt*, *sanble*, *dwe* (probability), conditional *ta*.
- **Use:** *Map row:* Softening claims and marking uncertainty. Serves `cando.b2.speaking`, `cando.b2.interaction`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** soften strong claims; mastery 85%.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, B2 table].

### `online-collaboration`
- **Form:** *Map row:* Linking to others' contributions and handling misunderstandings in group chats.
- **Use:** *Situation:* group chats and shared documents.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** collaborative task; mastery = references others and resolves a misunderstanding.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, B2 table].

### `polite-disagreement`
- **Form:** *Map row:* Disagreeing without giving offence, as Haitian norms of indirectness expect.
- **Use:** *Situation:* disagreeing with elders, colleagues, online. *Register boundary:* indirectness and proverbs often preferred to bald contradiction [I].
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** disagreement role-play rated for politeness; mastery = no face-threat flags.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/ht.md`, B2 table]. *Tags carried in this entry:* [I].

### `reformulating`
- **Form:** *Frame by label:* "in other words", "I mean" frames [I].
- **Use:** *Map row:* Saying it another way and clarifying. Serves `cando.b2.speaking`, `cando.b2.mediation`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** paraphrase tasks; mastery 85%.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, B2 table]. *Tags carried in this entry:* [I].

### `relaying-detailed-arguments`
- **Form:** *Map row:* Passing on detailed arguments from texts in Kreyòl, French or English.
- **Use:** *Situation:* French or English article relayed in Kreyòl.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** argument relay with checklist; mastery = main argument and two supports.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, B2 table].

### `structuring-an-argument`
- **Form:** *Frame by label:* introduce, develop, conclude with connectors.
- **Use:** *Map row:* Introducing, developing and concluding an argument. Serves `cando.b2.writing`, `cando.b2.speaking`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** short argued text (≥150 words). Criteria: (1) a stated position in the opening, (2) at least two supporting points, each introduced by a connector from `argument-connectors`, (3) a conclusion that restates the position, (4) official spelling of known words. **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, B2 table].

### `verb-noun-collocations`
- **Form:** *Scope:* fixed *fè*, *bay*, *pran*, *mete* + noun combinations, taken from FW2 bigram counts and VD07, never invented [I].
- **Use:** *Map row:* Fixed verb plus noun combinations, many with fè, bay, pran and mete. Serves `cando.b2.vocabulary`, `cando.b2.writing`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** collocation-choice items; mastery 85%.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/ht.md`, B2 table]. *Tags carried in this entry:* [I].

### `professional-writing-register`
- **Form:** *Map row:* Letters, reports and emails in Kreyòl, and when the reader expects French.
- **Use:** *Situation:* letters, reports, emails; when French is expected. *Register boundary:* choose Kreyòl or French by reader; Okiri teaches the Kreyòl side.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are switching to French to sound polite and treating Kreyòl as "broken French" (`kreyol-french-diglossia`, map contrast notes, fr).
- **Teach and prove:** short formal email. Criteria: (1) formal opening and closing formulas, (2) titles, not first names, for the addressee, (3) no chat abbreviations or French-style spellings, (4) the request carries a softener. **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/ht.md`, B2 table].

### `standard-orthography-in-writing`
- **Form:** *Content:* word division, hyphenation, the determiner written separately, the 1979 norm and the AKA resolutions of 2017 (First) and 2023 (Second, which takes priority where unclear) [V AKA Dezyèm Rezolisyon sou Òtograf (Sept 2023) Introduction, akademikreyol.net, read 2026-12-09] (adoption by writers (verify), map call 7).
- **Use:** *Map row:* Word division, hyphenation and the determiner in careful writing; the 1979 spelling as the norm and the AKA's 2017 and 2023 orthography resolutions. Serves `cando.b2.writing`, `cando.b2.reading`.
- **Pitfalls:** *Contrast:* fr (map contrast notes): `official-1979-spelling`, `standard-orthography-in-writing`: the main production risk. French natives write French spellings (silent letters, *u* for /i/, *qu*, *c*, *é*) and French word divisions; the grader must flag these, not silently accept them *(judgement)*.
- **Teach and prove:** proofreading tasks; mastery 85%.
- **Sources:** *Map row source:* ORT79 [I]; AKA First Resolution (June 2017) and Second Resolution (Sept 2023) [V AKA Dezyèm Rezolisyon sou Òtograf (Sept 2023) Introduction, akademikreyol.net, read 2026-12-09] [V-doc `docs/curriculum/ht.md`, B2 table]. *Tags carried in this entry:* [V-doc map]. Placement or policy choices marked *(judgement)*.

### `media-kreyol-register`
- **Form:** *Content:* radio news style, French-derived terms and calques; VOA Kreyòl as the main model (PD, [V-doc african-creole.md §3.2]).
- **Use:** *Map row:* The Kreyòl of radio news and the press, with French-derived terms and calques. Serves `cando.b2.listening`, `cando.b2.reading`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are switching to French to sound polite and treating Kreyòl as "broken French" (`kreyol-french-diglossia`, map contrast notes, fr).
- **Teach and prove:** news listening and style spotting; mastery 85%.
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, B2 table]. *Tags carried in this entry:* [V-doc african-creole.md §3.2].


## C1

### `counterfactual-and-irrealis`
- **Form:** *te ta*, *ta*, *te* in wishes, regrets, unreal reasoning [I, V15, L98].
- **Use:** fine readings in argument and storytelling.
- **Pitfalls:** all: one counterfactual form for everything.
- **Teach and prove:** interpret regrets and wishes in clips; mastery 85%.
- **Sources:** *Map row source:* V15; L98 [I] [V-doc `docs/curriculum/ht.md`, C1 table]. *Tags carried in this entry:* [I, V15, L98].

### `complex-noun-phrases`
- **Form:** stacked modifiers and relatives; one final determiner or *yo* for the whole phrase [I, V15, L98].
- **Use:** *Map row:* Long noun phrases with stacked modifiers and relatives, and where the determiner and plural marker go. Serves `cando.c1.grammar`, `cando.c1.reading`.
- **Pitfalls:** all: determiner inside the phrase.
- **Teach and prove:** parse long noun phrases in news; mastery 85%.
- **Sources:** *Map row source:* V15; L98 [I] [V-doc `docs/curriculum/ht.md`, C1 table]. *Tags carried in this entry:* [I, V15, L98].

### `literary-and-older-forms-recognition-ht`
- **Form:** etymological spellings of Sylvain (1901) and Durand (1883), pre-1979 orthographies, archaic and rural forms, French-modelled literary syntax [I; sources V-doc african-creole.md §3.1].
- **Use:** reading the public-domain texts behind Okiri's Rhymes & tales; recognition only (FE-21 exemption needed).
- **Pitfalls:** *Concept-specific [I] (reviewer C, replacing a general note that did not fit a recognition-only spelling concept):* reading etymological pre-1979 spellings with French letter values, and taking them as a model for the learner's own writing; fr natives are most exposed, since the older spellings look French.
- **Teach and prove:** match an older spelling to its 1979 form. Mastery: recognition items on two days at the earn line. No production. Below C1, Rhymes & tales items show the 1979 respelling as the text to read and learn and the printed spelling only as a labelled image (map C1 note) (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* V15 [I]; *(judgement)* [V-doc `docs/curriculum/ht.md`, C1 table]. *Tags carried in this entry:* [I; sources V-doc african-creole.md §3.1].

### `academic-lexicon`
- **Form:** *Scope:* ~500 lemmas of academic and technical Kreyòl; MIT-Haiti materials are NC-licensed, so terms are checked, not copied [V-doc `african-creole.md` §3.2, itself I/secondary]. *Frequency band:* draws first on ranks 5,001–7,000 of the folded list (`frequency/ht.md`, Targets and bands) *(judgement)*.
- **Use:** *Map row:* Academic and technical terms in Kreyòl, as developed in the MIT-Haiti Initiative's STEM materials. Serves `cando.c1.vocabulary`, `cando.c1.reading`.
- **Pitfalls:** *Contrast:* en (map contrast notes): **Heritage learners** (English-dominant): strong `bare-verb-reading`, `progressive-ap`, `greetings-politeness` and listening; gaps in `anterior-te` and `tma-combinations`, in `official-1979-spelling` (they often write by English or French intuition), in `formal-register` and `address-and-respect-terms` beyond the family, and in `academic-lexicon`. Place by level check; offer spelling and register tracks early *(judgement)*.
- **Teach and prove:** academic reading; mastery 85%.
- **Sources:** *Map row source:* MIT-HI [I] [V-doc `docs/curriculum/ht.md`, C1 table]. *Tags carried in this entry:* [V-doc `african-creole.md` §3.2, itself I/secondary]. Placement or policy choices marked *(judgement)*.

### `proverbs-and-references`
- **Form:** *Scope:* ~100 *pwovèb* from PD sources (Bigelow 1877 in the backlog) and attested speech, never coined [V-doc african-creole.md §3.2a]. *Frequency band:* draws first on ranks 5,001–7,000 of the folded list (`frequency/ht.md`, Targets and bands) *(judgement)*.
- **Use:** *Map row:* The pwovèb tradition, which carries much argument and humour, and cultural and historical references. Serves `cando.c1.vocabulary`, `cando.c1.listening`, `cando.c1.mediation`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are French-derived look-alikes whose meaning shifted (`false-friends`), nouns with an agglutinated French article (`agglutinated-article-nouns`) and French spellings (`official-1979-spelling`).
- **Teach and prove:** meaning and use-in-context items; mastery 85%.
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, C1 table]. *Tags carried in this entry:* [V-doc african-creole.md §3.2a]. Placement or policy choices marked *(judgement)*.

### `synonym-precision`
- **Form:** *Scope:* near synonyms, French-derived vs older Kreyòl words. *Frequency band:* draws first on ranks 5,001–7,000 of the folded list (`frequency/ht.md`, Targets and bands) *(judgement)*.
- **Use:** *Map row:* Choosing between near synonyms, French-derived and older Kreyòl words. Serves `cando.c1.vocabulary`, `cando.c1.writing`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are French-derived look-alikes whose meaning shifted (`false-friends`), nouns with an agglutinated French article (`agglutinated-article-nouns`) and French spellings (`official-1979-spelling`).
- **Teach and prove:** choose-the-best-word; mastery 85%.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/ht.md`, C1 table]. Placement or policy choices marked *(judgement)*.

### `ideophones-and-expressives`
- **Form:** *Scope:* sound-symbolic and expressive words in speech and storytelling, from attested clips only [I]. *Frequency band:* draws first on ranks 5,001–7,000 of the folded list (`frequency/ht.md`, Targets and bands) *(judgement)*.
- **Use:** *Map row:* Sound-symbolic and expressive words used in speech and storytelling; recognition only. Serves `cando.c1.vocabulary`, `cando.c1.listening`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are French-derived look-alikes whose meaning shifted (`false-friends`), nouns with an agglutinated French article (`agglutinated-article-nouns`) and French spellings (`official-1979-spelling`).
- **Teach and prove:** recognition in tales. **Recognition only** (map flag). Mastery: recognition items on two days at the earn line (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, C1 table]. *Tags carried in this entry:* [I]. Placement or policy choices marked *(judgement)*.

### `expressive-intonation`
- **Form:** *Contrast:* irony, surprise, emotion carried by pitch.
- **Use:** *Map row:* Intonation for irony, surprise and emotion. Serves `cando.c1.phonology`.
- **Pitfalls:** *Common errors (from `phonology/ht.md`, concept notes; written at the migration, checked by reviewer C):* all: missing irony carried by pitch alone; fr natives: assuming French contours [I].
- **Teach and prove:** *Scoring:* none automatic; listening items only. identify attitude in clips; mastery 85%.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, C1 table].

### `debate-and-persuasion`
- **Form:** *Map row:* Persuading and rebutting in an extended debate.
- **Use:** *Situation:* radio debate, community meeting.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** extended debate in a Talk scene (≥6 learner turns). Criteria: (1) position stated, (2) the opponent's last point rebutted directly, (3) at least one concession followed by a counter, (4) a reason, proverb or reference given for each claim. **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, C1 table].

### `explaining-cultural-references`
- **Form:** *Map row:* Explaining Haitian references and proverbs to outsiders, and outside references to Haitians.
- **Use:** *Situation:* explaining proverbs, history (1804), music to outsiders and back.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** explanation tasks on attested references. Criteria: (1) literal meaning stated, (2) intended meaning stated, (3) context or history given, (4) explanation adapted to the listener (outsider vs Haitian). **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, C1 table].

### `idiomatic-fluency`
- **Form:** *Content:* natural use of attested idioms.
- **Use:** *Map row:* Using idioms and colloquial language naturally. Serves `cando.c1.interaction`, `cando.c1.vocabulary`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** Talk scene of ≥8 learner turns. Criteria: (1) at least two attested idioms used in a fitting context, (2) no idiom used in a wrong context, (3) colloquial register held without switching to French. **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, C1 table].

### `irony-and-understatement`
- **Form:** *Content:* recognising irony in comedy (Regis Skits-type channels) and talk radio [V-doc african-creole.md].
- **Use:** *Map row:* Recognising and using irony and understatement. Serves `cando.c1.listening`, `cando.c1.online`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** literal vs intended meaning items; mastery 85%.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, C1 table]. *Tags carried in this entry:* [V-doc african-creole.md].

### `steering-a-discussion`
- **Form:** *Map row:* Guiding a group with open questions, summarising and weighing views.
- **Use:** *Map row:* Serves `cando.c1.mediation`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** chair a contested discussion (Talk scene with ≥2 AI participants). Criteria: (1) opens with an open question, (2) invites a quiet participant, (3) summarises two opposing views, (4) closes with a next step. **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, C1 table].

### `storytelling-and-anecdote`
- **Form:** *Content:* the *krik? krak!* opening and call-and-response of the *kont* tradition [V-doc african-creole.md §3.1].
- **Use:** *Map row:* Telling a story well, including the call-and-response of the krik krak tradition. Serves `cando.c1.speaking`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** tell a tale with audience cues. Criteria: (1) a genre opening such as *krik? krak!*, (2) events in order, bare verb for events and *te* for background, (3) at least one audience call-and-response, (4) a closing formula or moral. **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/ht.md`, C1 table]. *Tags carried in this entry:* [V-doc african-creole.md §3.1].

### `synthesis-of-sources`
- **Form:** *Content:* combine French, English and Kreyòl sources into one Kreyòl text.
- **Use:** *Map row:* Combining sources, often in French and English, into a Kreyòl text. Serves `cando.c1.writing`, `cando.c1.mediation`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** synthesis of two given sources, one in French or English. Criteria: (1) the main point of each source, (2) a point where they agree or differ, (3) written in Kreyòl with no copied French or English sentence, (4) official spelling. **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/ht.md`, C1 table].

### `wordplay-and-humour`
- **Form:** *Content:* puns and teasing in comedy and songs, from attested sources only.
- **Use:** *Map row:* Puns, teasing and humour. Serves `cando.c1.listening`, `cando.c1.interaction`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** explain-the-joke items; mastery 85%.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, C1 table].

### `written-cohesion`
- **Form:** *Content:* paragraph-level cohesion (builds on `reference-and-ellipsis-ht`).
- **Use:** *Map row:* Cohesion across paragraphs in long written Kreyòl. Serves `cando.c1.writing`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** long text (≥250 words). Criteria: (1) each paragraph linked to the previous one by a connector or a reference, (2) referents tracked without ambiguity (`reference-and-ellipsis-ht`), (3) *li*/*sa* used where a repeated noun would be heavy, (4) clear paragraph structure. **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, C1 table].

### `register-switching`
- **Form:** *Content:* moving between plain, formal and Frenchified Kreyòl.
- **Use:** *Map row:* Moving between plain, formal and Frenchified Kreyòl as the situation demands. Serves `cando.c1.speaking`, `cando.c1.interaction`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are switching to French to sound polite and treating Kreyòl as "broken French" (`kreyol-french-diglossia`, map contrast notes, fr).
- **Teach and prove:** rewrite one message for two audiences (a friend; an office). Criteria: (1) address terms switched, (2) vocabulary switched between plain and French-leaning, (3) chat spellings removed in the formal version, (4) content kept. **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* CEFR; V15 [I] [V-doc `docs/curriculum/ht.md`, C1 table].

### `online-tone-and-register`
- **Form:** *Content:* tone online, including *pwen*-style indirect jabs.
- **Use:** *Map row:* Adapting tone and register in online exchanges. Serves `cando.c1.online`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are switching to French to sound polite and treating Kreyòl as "broken French" (`kreyol-french-diglossia`, map contrast notes, fr).
- **Teach and prove:** tone-identification items (recognition) and a rewrite of a hostile reply. Criteria: (1) tone identified correctly, (2) the rewrite drops *pwen*-style jabs, (3) the point is kept. **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, C1 table].

### `strong-language-awareness`
- **Form:** *Content:* insults and swearing and their force; colour and class terms; *nèg* neutral vs loaded uses [I].
- **Use:** *Register boundary:* recognition only; never required in production.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are switching to French to sound polite and treating Kreyòl as "broken French" (`kreyol-french-diglossia`, map contrast notes, fr).
- **Teach and prove:** force-rating items from attested clips. **Recognition only** (map flag): the planner never asks for recall or production of insults. Mastery: recognition items on two days at the earn line (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, C1 table]. *Tags carried in this entry:* [I].

### `literary-and-journalistic-register`
- **Form:** *Content:* columns, editorials, literature (Frankétienne, Morisseau-Leroy) [V-doc map].
- **Use:** *Map row:* The style of Kreyòl literature, columns and editorials. Serves `cando.c1.reading`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are switching to French to sound polite and treating Kreyòl as "broken French" (`kreyol-french-diglossia`, map contrast notes, fr).
- **Teach and prove:** style identification; mastery 85%.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/ht.md`, C1 table]. *Tags carried in this entry:* [V-doc map].

### `indirectness-and-pwen`
- **Form:** *Content:* *pwen*: veiled criticism in speech, song (*rara*, *konpa*) and online [I].
- **Use:** *Map row:* Veiled criticism and "pointed" remarks aimed at someone without naming them, in speech, song and online. Serves `cando.c1.listening`, `cando.c1.online`, `cando.c1.mediation`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are switching to French to sound polite and treating Kreyòl as "broken French" (`kreyol-french-diglossia`, map contrast notes, fr).
- **Teach and prove:** identify target and intent in attested examples; mastery 85%.
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, C1 table]. *Tags carried in this entry:* [I].

### `academic-kreyol-register`
- **Form:** *Content:* Kreyòl-medium academic prose (MIT-Haiti model; NC licence noted).
- **Use:** *Map row:* Writing and reading academic Kreyòl, as in MIT-Haiti materials and Kreyòl-medium education. Serves `cando.c1.writing`, `cando.c1.reading`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are switching to French to sound polite and treating Kreyòl as "broken French" (`kreyol-french-diglossia`, map contrast notes, fr).
- **Teach and prove:** academic summary (≥150 words) of a short academic text. Criteria: (1) defined terms used consistently, (2) no chat or oral markers, (3) claims attributed to the source, (4) official spelling and word division. **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* MIT-HI [I] [V-doc `docs/curriculum/ht.md`, C1 table].

### `diglossia-in-practice`
- **Form:** *Content:* when Kreyòl, French or English is expected or marked; what a switch signals.
- **Use:** *Map row:* When Kreyòl, French or English is expected or marked, and what a switch signals. Serves `cando.c1.mediation`, `cando.c1.interaction`.
- **Pitfalls:** *Contrast:* fr (map contrast notes): `kreyol-french-diglossia`, `diglossia-in-practice`, `formal-register`: French is the prestige language in Haiti; a French speaker who switches to French can be taken as claiming status, and one who speaks Frenchified Kreyòl can sound distant *(judgement, verify with native reviewers)*.
- **Teach and prove:** scenario judgement items; mastery 85%.
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, C1 table].


## C2

### `stylistic-syntax`
- **Form:** extended clefts, doubling and fronting for rhetorical effect [I, V15, L98].
- **Use:** oratory, sermons, literature.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the course-wide traps apply (map contrast notes): fr, es and pt natives look for inflection and put determiners before the noun, en natives insert a copula or an article.
- **Teach and prove:** name the device (cleft, doubling, fronting) in recorded speeches (recognition), then one emphatic paragraph (productive). Criteria: (1) at least one cleft or predicate doubling used for effect, (2) structure correct, (3) the effect fits the content. **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* V15; L98 [I] [V-doc `docs/curriculum/ht.md`, C2 table]. *Tags carried in this entry:* [I, V15, L98].

### `connotation-and-nuance`
- **Form:** *Scope:* connotations of near synonyms; French-derived vs older words. *Frequency band:* draws first on ranks 7,001–10,000+ of the folded list (`frequency/ht.md`, Targets and bands) *(judgement)*.
- **Use:** *Map row:* The connotations of near synonyms and of French-derived against older words. Serves `cando.c2.vocabulary`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are French-derived look-alikes whose meaning shifted (`false-friends`), nouns with an agglutinated French article (`agglutinated-article-nouns`) and French spellings (`official-1979-spelling`).
- **Teach and prove:** connotation judgement items; mastery 85%.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, C2 table]. Placement or policy choices marked *(judgement)*.

### `rare-and-literary-lexicon`
- **Form:** *Scope:* FW2 ranks beyond 10,000 plus literary and rural words; ~2,000 receptive lemmas. *Frequency band:* draws first on ranks 7,001–10,000+ of the folded list (`frequency/ht.md`, Targets and bands) *(judgement)*.
- **Use:** *Map row:* Literary vocabulary of writers such as Frankétienne and Félix Morisseau-Leroy, and archaic and rural words; recognition only. Serves `cando.c2.vocabulary`, `cando.c2.reading`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are French-derived look-alikes whose meaning shifted (`false-friends`), nouns with an agglutinated French article (`agglutinated-article-nouns`) and French spellings (`official-1979-spelling`).
- **Teach and prove:** literary reading. **Recognition only** (map flag). Mastery: recognition items on two days at the earn line (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/ht.md`, C2 table]. Placement or policy choices marked *(judgement)*.

### `prosody-for-precision`
- **Form:** *Contrast:* full prosodic control.
- **Use:** *Map row:* Full prosodic control for fine shades of meaning. Serves `cando.c2.phonology`.
- **Pitfalls:** *Common errors (from `phonology/ht.md`, concept notes; written at the migration, checked by reviewer C):* all: flat final contour where a rise or fall carries meaning [I].
- **Teach and prove:** *Scoring:* none automatic. recognition now (pick the meaning a recorded contour signals); once forced alignment exists, shadowing against recordings. Criteria: (1) focus on the intended word, (2) final rise or fall matches the model, (3) pace within the model's range. Pronunciation stays outside level-up. **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, C2 table].

### `regional-accents`
- **Form:** *Contrast:* northern, southern, rural and diaspora accents at speed.
- **Use:** *Map row:* Understanding northern, southern, rural and diaspora accents at speed; recognition only. Serves `cando.c2.phonology`, `cando.c2.listening`.
- **Pitfalls:** *Common errors (from `phonology/ht.md`, concept notes; written at the migration, checked by reviewer C):* all: treating northern possessive and pronoun forms as mistakes [I].
- **Teach and prove:** *Scoring:* listening only. accent identification and comprehension. **Recognition only** (map flag). Mastery: recognition items on two days at the earn line (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/ht.md`, C2 table].

### `allusion-and-wordplay`
- **Form:** *Content:* allusion in literature, song, satire.
- **Use:** *Map row:* Allusion and wordplay in literature, songs and political satire. Serves `cando.c2.reading`, `cando.c2.listening`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** explain allusions in attested texts. Criteria: (1) the source alluded to identified, (2) the double meaning explained, (3) why it is funny or pointed stated. **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, C2 table].

### `building-consensus`
- **Form:** *Map row:* Guiding a discussion towards agreement.
- **Use:** *Map row:* Serves `cando.c2.mediation`, `cando.c2.interaction`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** consensus Talk scene (≥2 AI participants). Criteria: (1) common ground named, (2) a compromise proposed, (3) agreement checked with each party, (4) the decision recorded. **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, C2 table].

### `explaining-how-a-text-works`
- **Form:** *Content:* slant, register, irony in Kreyòl texts.
- **Use:** *Map row:* Explaining slant, register, irony and understatement in a text. Serves `cando.c2.mediation`, `cando.c2.reading`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** text analysis. Criteria: (1) register identified, (2) slant named with evidence, (3) irony or understatement pointed out with the form quoted as a label, (4) intended reader stated. **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, C2 table].

### `fine-modification`
- **Form:** *Content:* precise hedging and qualification.
- **Use:** *Map row:* Precise modification of claims. Serves `cando.c2.speaking`, `cando.c2.interaction`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** rewrite a claim at three given strengths. Criteria: (1) each rewrite matches its target strength, (2) hedges from `hedging-and-nuance` used precisely, (3) no change of meaning beyond strength. **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, C2 table].

### `genre-conventions`
- **Form:** *Content:* reports, reviews, sermons, speeches in Kreyòl.
- **Use:** *Map row:* Conventions of Kreyòl genres: reports, reviews, sermons, speeches. Serves `cando.c2.writing`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** genre writing task (report, review, sermon outline or speech). Criteria: (1) genre opening and closing, (2) genre structure, (3) register fits the genre, (4) official spelling. **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/ht.md`, C2 table].

### `managing-online-friction`
- **Form:** *Content:* de-escalation in heated threads (politics, diaspora vs home).
- **Use:** *Map row:* Handling heated online exchanges with tact. Serves `cando.c2.online`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** reply in a simulated heated thread. Criteria: (1) acknowledges the other view, (2) de-escalates (no insult, no *pwen*), (3) restates own point, (4) proposes moving on or offline. **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, C2 table].

### `self-repair-and-restructuring`
- **Form:** *Content:* smooth restructuring mid-utterance.
- **Use:** *Map row:* Restructuring smoothly around a difficulty. Serves `cando.c2.interaction`, `cando.c2.speaking`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are calqued French or English formulas and word order, and switching to French to sound polite or formal (map contrast notes, fr).
- **Teach and prove:** spontaneous speech in a Talk scene. Criteria: (1) at least one self-correction that restarts cleanly, (2) the restructured sentence is grammatical, (3) no switch to French or English to escape. **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/ht.md`, C2 table].

### `social-meaning-of-variation`
- **Form:** *Content:* front rounded vowels and French insertions signal education and class; regional forms and diaspora English carry identity [I].
- **Use:** *Map row:* What Frenchified pronunciation, regional forms and diaspora English signal socially. Serves `cando.c2.mediation`, `cando.c2.phonology`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are switching to French to sound polite and treating Kreyòl as "broken French" (`kreyol-french-diglossia`, map contrast notes, fr).
- **Teach and prove:** scenario judgement items; mastery 85%.
- **Sources:** *Map row source:* V15 [I] [V-doc `docs/curriculum/ht.md`, C2 table]. *Tags carried in this entry:* [I].

### `institutional-and-diplomatic-register`
- **Form:** *Content:* institutional Kreyòl, still being built; much official writing remains French [I].
- **Use:** *Map row:* Institutional and diplomatic language in Kreyòl, a register still being built. Serves `cando.c2.writing`, `cando.c2.online`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are switching to French to sound polite and treating Kreyòl as "broken French" (`kreyol-french-diglossia`, map contrast notes, fr).
- **Teach and prove:** formal statement writing. Criteria: (1) institutional formulas, (2) neutral impersonal phrasing (`patient-subjects`, impersonal *yo*), (3) no partisan wording, (4) official spelling. **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/ht.md`, C2 table]. *Tags carried in this entry:* [I].

### `cross-cultural-mediation`
- **Form:** *Content:* mediating between Haiti, the diaspora and outsiders.
- **Use:** *Map row:* Mediating between Haitians in Haiti, the diaspora and outsiders. Serves `cando.c2.mediation`.
- **Pitfalls:** *General [I]:* no concept-specific pitfall was recorded; the usual traps are switching to French to sound polite and treating Kreyòl as "broken French" (`kreyol-french-diglossia`, map contrast notes, fr).
- **Teach and prove:** mediation Talk scene (diaspora visitor, Haitian relative, outsider). Criteria: (1) each side relayed accurately, (2) one cultural assumption explained, (3) register adapted to each party, (4) no side taken. **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026). ---
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/ht.md`, C2 table].

---

## Sources

Read today (9 December 2026):
- FineWeb-2 dataset card: https://huggingface.co/datasets/HuggingFaceFW/fineweb-2/raw/main/README.md [V]
- FineWeb-2 `hat_Latn` listings and parquet files: https://huggingface.co/api/datasets/HuggingFaceFW/fineweb-2/tree/main/data/hat_Latn/train and `/test` [V; downloaded and counted]
- Open Data Commons Attribution License v1.0: https://opendatacommons.org/licenses/by/1-0/ [V]
- Common Crawl Terms of Use: https://commoncrawl.org/terms-of-use [V]
- CMU LTI Haitian Creole data page and licence: http://www.speech.cs.cmu.edu/haitian/ and http://www.speech.cs.cmu.edu/haitian/COPYING [V]
- CMU text files: http://www.speech.cs.cmu.edu/haitian/text/newswire-all.ht, http://www.speech.cs.cmu.edu/haitian/text/1600_medical_domain_sentences.ht [V; counted]
- Leipzig Corpora Collection API corpus list: https://api.wortschatz-leipzig.de/ws/corpora/availableCorpora [V; no Haitian corpus listed]
- Leipzig download: https://downloads.wortschatz-leipzig.de/corpora/hat_community_2017.tar.gz [V; counted; licence not verified]
- UD treebank READMEs: https://raw.githubusercontent.com/UniversalDependencies/UD_Haitian_Creole-Autogramm/master/README.md and https://raw.githubusercontent.com/UniversalDependencies/UD_Haitian_Creole-Adolphe/master/README.md [V]
- GitHub repository search, UniversalDependencies organisation, "UD_Haitian" [V; two repositories]

Okiri documents used [V-doc]:
- `docs/curriculum/ht.md` (the map, revised today)
- `docs/curriculum/can-do.md`; `docs/curriculum/README.md`; `docs/curriculum/notes/README.md`
- `docs/launch-languages.md` §2.3, §4.2
- `docs/content-sources/by-language/african-creole.md` §3
- `docs/vocabulary-frequency-plan.md` §1

Cited through the map, not read today [I]: Valdman 2015 (V15); Valdman et al. 2007 dictionary
(VD07); *Ann pale kreyòl* (APK); Lefebvre 1998 (L98); DeGraff (articles; MIT–Haiti Initiative);
Spears & Joseph 2010; Fattier, APiCS 49; FSI *Haitian Creole Basic Course*; the 1987
Constitution; the 1979 IPN orthography; the Akademi Kreyòl Ayisyen.
