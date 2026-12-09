```gate
language: kea
concepts: 190
written_by: Claude (AI), session 8 (languages B): author draft and resolver pass 9 Dec 2026; migrated to docs/languages/STANDARD.md §2.2 on 2026-12-09
```

# Cape Verdean Creole (kea, Kriolu): grammar and usage notes

**Status:** reviewed draft, session 8 (languages B), 9 December 2026. Written by Claude (AI). No
native speaker or Cape Verdean linguist has reviewed it, and none is promised: two independent AI
reviewer passes and a resolver (`docs/curriculum/reviews/kea.md`) stand in, and what they cannot
settle is an owner row there. Standard followed: `docs/languages/STANDARD.md` §2.2 (migrated from
the interim `docs/curriculum/notes/README.md` format the same day; see "Migration" below).

**Variety taught** (from the map, `docs/curriculum/kea.md`, decisions 1–3): Santiago (Badiu)
Kriolu, written in ALUPEC; São Vicente recognised from B1 and accepted in production at every
level; the other islands recognised at C2; Portuguese-style and chat spellings recognised and
accepted, never required; Portuguese-leaning and diaspora (English, French) insertions accepted as
real usage. Kriolu has **no tone** and **no noun classes, classifiers or evidentials**; its
grammar is carried by preverbal markers (*ta*, *sa ta*, *ka*, *dja*, *ál*), the suffixes *-ba*
and *-du*, verb clitics and word order.

**What was verified today (9 December 2026).**
- The map was re-read in full and re-validated after the additions below
  (`python3 docs/curriculum/validate.py docs/curriculum/kea.md`: 190 concepts, OK) [V computed].
- Licences read at the source: the FineWeb-2 dataset card and the ODC-By 1.0 licence text, the
  Common Crawl Terms of Use, the FLEURS dataset card, the APiCS CLDF `LICENSE` file (`frequency/kea.md`; sources at the end of this file) [V].
- Files listed at the source: FineWeb-2 `data/kea_Latn/train/000_00000.parquet` (5,058,045
  bytes) and, found by the resolver, `data/kea_Latn/test/000_00000.parquet` (72,820 bytes); FLEURS
  `data/kea_cv/{train,dev,test}.tsv` [V]. The counts below cover the **train split only**.
- Counted today from those files (`frequency/kea.md`) [V computed]: FLEURS 1,931 unique sentences, 42,042
  tokens, 8,006 forms; FineWeb-2 `kea_Latn` 2,880 documents, 2,094 kept after my filter,
  1,077,039 tokens, 77,757 forms.
- Searched and not found: no `kea` corpus among the 104 corpora the Leipzig Corpora Collection
  API lists; no Universal Dependencies repository matching "UD_Cape" in the UniversalDependencies
  GitHub organisation [V].
- **Not re-read today:** the APiCS datasets (AP30, AP32). Forms and example numbers cited from
  them are carried from the map, which read them on 8 December 2026, and are tagged [V-doc
  `kea.md`] here.

**Resolver pass (9 December 2026, later the same day).** Two independent AI reviewers checked
this file and the map (`docs/curriculum/reviews/kea.md`); no native speaker checked either. The
resolver re-read today, at the source: the APiCS CLDF `values.csv` and `examples.csv`
(https://raw.githubusercontent.com/cldf-datasets/apics/master/cldf/) for AP30 F17, F19, F22,
F37, F43, F59, F95, F107, F110, F123 and examples 30-29, 30-42, 30-100, 30-108, 30-121, 30-213
[V]; the FLORES licence (https://raw.githubusercontent.com/facebookresearch/flores/main/README.md)
and its language list (`flores200/README.md`, which lists `kea_Latn`) [V]; ODC-By 1.0 §4.2 [V];
the FineWeb-2 `kea_Latn` tree listing, which has `train/` and `test/` [V]. Forms from those
readings are tagged [V AP30 …] below; the rest of the APiCS forms stay [V-doc `kea.md`].

**Rules kept here.** No Kriolu sentences: forms are morphemes, particles, single citation forms
and frame labels such as "ka + verb". APiCS examples are cited by number (*ex 30-115*), never
quoted, here and in the map's implementation list (whose descriptions ship in the app); only the
Forms column of the map's level tables quotes short APiCS examples, always with their number
(map header, policy of 9 December 2026). Tags: [V] read today at a named source; [V computed] computed today; [V-doc] from another
Okiri document (named); [I] my own knowledge, unchecked; *(judgement)* a placement or policy choice.

**Migration (9 December 2026, STANDARD.md §2.2).** This file was written in the interim format of
`docs/curriculum/notes/README.md` and has been converted to `docs/languages/STANDARD.md` §2.2
without dropping content. What moved: the old §1 completeness table is now the coverage block in
the map's `## Completeness checklist`; the old §3 (pronunciation) is
`docs/curriculum/phonology/kea.md`; the old §4 (frequency plan) is
`docs/curriculum/frequency/kea.md`; the old §5 open questions are owner rows in
`docs/curriculum/reviews/kea.md` and the map's judgement calls 14–22; the old §6 sources are at
the end of this file. Each interim block was mapped field by field: *Form, Scope, Contrast, Size,
Entry data, Frame* → **Form**; *Meaning and use, Situation, Register boundary* → **Use**;
*Typical errors, Notes* → **Pitfalls**; *Teach and test, Scoring, Pairs, Mastery evidence,
Blocked* → **Teach and prove**; the original sub-labels are kept in italics inside each field.
Where an interim block had no use or pitfall line, the migration filled the field from the map
row (marked "map row") and the map's contrast notes per native language (marked "map contrast
notes"), or with a general note tagged [I]; vocabulary entries add their frequency band from
`frequency/kea.md`. **Sources** lists the map row's source column and every tag the entry
carries. The map's [M] tag ("counted today") is written [V computed] here, the STANDARD's tag
for the same thing. These fills are logged in `reviews/kea.md` (post-review changes).

**Entries.** 190 entries, one per concept id, by level then category, in map order. Forms are labels only.
Native-language keys: en, es, zh-Hans (zh), hi, pt-BR (pt), fr.

**Mastery evidence (added by the resolver).** Every entry's **Teach and prove** field ends with the *Mastery evidence* line
in the terms of `ios/Okiri/Services/MasteryRule.swift`: the estimate at the earn line, plus
recognition AND recall on 2 different days, plus, for grammar, one productive use (a typed answer
or correct use in a Talk/Text scene judged by `SceneJudge`); a concept flagged "Recognition only."
is mastered on recognition alone. The line also says which items the For you feed can serve
(`FeedProving.swift`: proving cards for recognition and typed recall; Talk/Text scenes for
productive use; Say it proves nothing). Pronunciation concepts stay outside level-up (D8) and are
practice-only until phoneme scoring exists. Figures written as "Mastery: 80%" inside a block are
item-accuracy targets for content authors, not the rule.

---

## A1

### `no-inflection-kea`
- **Form:** one verb form for every person and time; no noun case; plural *-s* and feminine *-a* optional [V-doc `kea.md` AP30 F22, F40, F43].
- **Use:** frames the whole course: meaning sits in separate words before the verb (*ta*, *sa ta*, *ka*, *dja*) and in context.
- **Pitfalls:** pt, es, fr: conjugating (Portuguese person endings on Kriolu verbs); en: adding a past ending. *Contrast:* en (map contrast notes): `no-inflection-kea`, `bare-verb-reading-kea`: an unmarked action verb is past (*bu ben*, you came); English speakers read it as present. zh-Hans (map contrast notes): `no-inflection-kea`, `imperfective-ta`, `progressive-sa-ta`: separate aspect words transfer well (*sa ta* is close to 在). pt-BR (map contrast notes): `no-inflection-kea`, `bare-verb-reading-kea`, `imperfective-ta`: the biggest shift. No conjugation: *N ta bai* is "I go" and "I will go"; *ta* is not Portuguese *está*. fr (map contrast notes): `no-inflection-kea`: the same shift as French → Haitian Creole; learners who know Kreyòl find preverbal markers familiar (`ht.md`), with different words.
- **Teach and prove:** first card with a contrast table "Portuguese changes the verb / Kriolu adds a word before it"; recognition (pick the unchanged verb), then recall in later concepts. Mastery: no conjugated forms in 20 productive turns, Portuguese-leaning forms accepted but flagged once. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 F22, F40, F43 [V] [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [V-doc `kea.md` AP30 F22, F40, F43].

### `pronouns-kea`
- **Form:** short subject set *N, bu, e/el, nu, nhos, es*; stressed set *mi, bo, el, nos, nhos, es*, with topic *a-* (*ami, abo*) [V-doc AP30 F13, F16, F17].
- **Use:** short forms before the verb or marker; stressed forms alone, after prepositions, and for contrast. No gender in the third person.
- **Pitfalls:** pt: *eu/você* for *N/bu*; en: using *mi* as subject everywhere; all: missing the syllabic *N* in fast speech.
- **Teach and prove:** chunk with *ê* and *sta* first; item types: choose short vs stressed form, listen and identify the subject; mastery = correct set in 85% of productive slots. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 F13, F16, F17 [V] [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [V-doc AP30 F13, F16, F17].

### `object-clitics-kea`
- **Form:** *-m, -(b)u, -l, -nu, -s* attached to the verb, hyphenated in ALUPEC [V AP30 F59]. **No clitic** for polite *nhu/nha* or plural *nhos*: the tonic *-nho, -nha, -nhos* follow the verb [V AP30 F17, F59]. **No clitic after a suffixed verb** (*-ba, -du, -da*), nor as a second object: the tonic pronoun follows instead [V AP30 F17].
- **Use:** direct and indirect objects; parsed in captions from the first week.
- **Pitfalls:** pt, es, fr: placing the object before the verb; reading *-l* as part of the verb stem; all: *-bu* to an elder where *-nho/-nha* is needed; clitic attached after *-ba* (meets `anterior-ba` and `tam-combinations-kea` at A2).
- **Teach and prove:** recognition first (segment verb + clitic in captions), then a typed gap item that attaches the right clitic (verb + *-m*, verb + *-l*) on an authored line, and the polite tonic forms with `polite-address-nhu-nha`. Target: segmentation 90% on heard items; correct clitic in 80% of typed gaps. *Mastery evidence:* recognition (segment verb + clitic in a caption) and typed recall (attach the clitic in a gap on an authored line) on 2 different days, plus one productive use (that typed gap, or correct clitic use in a Talk/Text scene); feed: proving cards serve all three.
- **Sources:** *Map row source:* AP30 F17, F59 [V] [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [V AP30 F59]; [V AP30 F17, F59]; [V AP30 F17].

### `bare-verb-reading-kea`
- **Form:** verb with no marker [V-doc AP30 F51].
- **Use:** an action verb reads as completed past; a state verb (*sabe*, *kre*, *ten*, *gosta*) as present. São Vicente reads some state verbs as past (AP32 F51).
- **Pitfalls:** en, zh: reading a bare action verb as present; pt: expecting a past ending. *Contrast:* en (map contrast notes): `no-inflection-kea`, `bare-verb-reading-kea`: an unmarked action verb is past (*bu ben*, you came); English speakers read it as present. pt-BR (map contrast notes): `no-inflection-kea`, `bare-verb-reading-kea`, `imperfective-ta`: the biggest shift. No conjugation: *N ta bai* is "I go" and "I will go"; *ta* is not Portuguese *está*.
- **Teach and prove:** contrast pairs (action vs state verb, both bare), tagged by time meaning; mastery = 85% correct time reading in listening items. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 F51 [V]; São Vicente reads some state verbs as past (AP32 F51) [V] [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [V-doc AP30 F51].

### `imperfective-ta`
- **Form:** *ta* + verb [V-doc AP30 F48; FLEURS rank 2, `frequency/kea.md`].
- **Use:** habits and the future (non-past imperfective); the most frequent grammar word.
- **Pitfalls:** pt, es: reading *ta* as *está*; en: two forms expected for habit and future. *Contrast:* en (map contrast notes): `imperfective-ta`: *ta* covers both "I usually go" and "I will go"; English needs two forms. zh-Hans (map contrast notes): `no-inflection-kea`, `imperfective-ta`, `progressive-sa-ta`: separate aspect words transfer well (*sa ta* is close to 在). pt-BR (map contrast notes): `no-inflection-kea`, `bare-verb-reading-kea`, `imperfective-ta`: the biggest shift. No conjugation: *N ta bai* is "I go" and "I will go"; *ta* is not Portuguese *está*.
- **Teach and prove:** taught with time words that settle habit vs future; item types: choose the reading, fill the marker. Mastery: *ta* produced for habits and plans in 80% of slots. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 F48 [V] [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [V-doc AP30 F48; FLEURS rank 2, `frequency/kea.md`].

### `progressive-sa-ta`
- **Form:** *sa ta* + verb; São Vicente *ti ta* [V-doc AP30 F46–F47, AP32 F47].
- **Use:** action in progress now; *sa* never stands without *ta*.
- **Pitfalls:** all: *sa* alone; pt: *está a* / *estou* calques. *Contrast:* zh-Hans (map contrast notes): `no-inflection-kea`, `imperfective-ta`, `progressive-sa-ta`: separate aspect words transfer well (*sa ta* is close to 在).
- **Teach and prove:** contrast with `imperfective-ta` (now vs usually); SV *ti ta* shown as an accepted alternative. Mastery: correct choice of *ta* vs *sa ta* in 80% of items. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 F46, F47 [V]; AP32 F47 [V] [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [V-doc AP30 F46–F47, AP32 F47].

### `copula-e`
- **Form:** *ê*; negative *ê ka* (the one place *ka* follows) [V-doc AP30 F73–F74, F101].
- **Use:** identity, class, job, nationality.
- **Pitfalls:** en, zh, fr: no ser/estar split; all: *ka ê* by analogy with `negation-ka`. *Contrast:* en (map contrast notes): `copula-e`, `copula-sta`: two verbs for "be", as in Spanish; *ka* goes after *ê* but before everything else. es (map contrast notes): `copula-e`, `copula-sta`: positive transfer from *ser*/*estar*. zh-Hans (map contrast notes): `copula-e`, `copula-sta`: Mandarin has no ser/estar split; the distinction must be taught. fr (map contrast notes): `copula-e`, `copula-sta`: French has one "be"; the split must be taught.
- **Teach and prove:** taught together with `copula-sta`; sorting items (identity vs state/location). Mastery: 85% correct copula and negative order. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 F73, F74, F101 [V] [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [V-doc AP30 F73–F74, F101].

### `copula-sta`
- **Form:** *sta* [V-doc AP30 F75–F76].
- **Use:** location and temporary states and feelings, as Portuguese *estar*.
- **Pitfalls:** es, pt: positive transfer; en, fr, zh: using *ê* for location. *Contrast:* en (map contrast notes): `copula-e`, `copula-sta`: two verbs for "be", as in Spanish; *ka* goes after *ê* but before everything else. es (map contrast notes): `copula-e`, `copula-sta`: positive transfer from *ser*/*estar*. zh-Hans (map contrast notes): `copula-e`, `copula-sta`: Mandarin has no ser/estar split; the distinction must be taught. fr (map contrast notes): `copula-e`, `copula-sta`: French has one "be"; the split must be taught.
- **Teach and prove:** picture sorting with `copula-e`; production in `introducing-yourself` (where you live). Mastery as `copula-e`. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 F75, F76 [V] [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [V-doc AP30 F75–F76].

### `negation-ka`
- **Form:** *ka* before the verb and before every marker; after *ê* [V-doc AP30 F100–F101].
- **Use:** all clause negation.
- **Pitfalls:** pt: *não*; all: *ka* after *ta* or *sa ta*. *Contrast:* pt-BR (map contrast notes): `negation-ka`: *ka*, not *não*.
- **Teach and prove:** position drills with the markers learnt so far; error-detection items. Mastery: correct position in 90% of productive negatives. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 F100, F101 [V] [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [V-doc AP30 F100–F101].

### `ten-have-and-there-is`
- **Form:** *ten*, *tene* [V-doc AP30 F77–F78].
- **Use:** possession; with no subject, existence ("there is"); *tene* for having something on you now.
- **Pitfalls:** pt-BR: *tem* is the same idea, so positive transfer, but adding *há*; en: inserting a dummy subject.
- **Teach and prove:** chunks for family and market; *tene* recognition only at A1 *(judgement)*. Mastery: existence and possession with *ten* in 80% of slots. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 F77, F78 [V] [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [V-doc AP30 F77–F78].

### `questions-kea`
- **Form:** *kusê* 'what' [V AP30 ex 30-29]; *kenha/ken, undi, mó(di)/modi, ki ténpu* (variants *ki dia, ki óra*) [V AP30 F19]; *pamodi* [V-doc AP30 ex 30-161]; *kantu*, *kal* 'which' [I; verify]; often followed by focalising *ki* [V AP30 F19].
- **Use:** question word first; yes/no questions by intonation only [V-doc AP30 F103].
- **Pitfalls:** en: inverting subject and verb; pt: *onde, como, quem*, and *o que* where Kriolu has *kusê*.
- **Teach and prove:** chunk the seven most needed (what, who, where, how, when, why, how much) with `everyday-transactions`; listening items for question vs statement. Mastery: understands and asks the seven in role-play. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 F12, F19, F103 [V] [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [V AP30 ex 30-29]; [V AP30 F19]; [V-doc AP30 ex 30-161]; [I; verify]; [V-doc AP30 F103].

### `yes-no-answers-and-tags-kea`
- **Form:** *sin*, *nau* [I; verify]; short answers that repeat the verb or marker; end-of-statement confirmation tags (forms to verify) *(added 9 Dec 2026)*.
- **Use:** answering and confirming in every first exchange.
- **Pitfalls:** pt: *sim/não* (accepted as Portuguese-leaning); en: bare "yes" where a repeated verb is the natural short answer [I].
- **Teach and prove:** listening first, production in role-play; no content until reviewers confirm the forms (`reviews/kea.md` owner rows). Mastery: answers yes/no questions appropriately in 5 exchanges. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use. *Blocked:* no authored items until the verification task (`reviews/kea.md` log row O1; map judgement call 17), so the concept is out of level certification until then.
- **Sources:** *Map row source:* [I] (verify with L12 and reviewers) [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [I; verify]; [I].

### `no-definite-article`
- **Form:** bare noun; *kel/kes*; *un/uns* [V-doc AP30 F9, F28–F29].
- **Use:** a bare noun can be definite or generic; *kel* points back or out; *un* introduces.
- **Pitfalls:** pt, es, fr: inserting *o/a/el/le*; en: translating "the" with *kel* every time. *Contrast:* es (map contrast notes): `no-definite-article`, `possessor-di`: no articles before every noun, and the possessor after. hi (map contrast notes): `no-definite-article`: no articles in Hindi; *un* and *kel* are new but light. pt-BR (map contrast notes): `no-definite-article`: no *o/a*; *kel* is closer to *aquele*.
- **Teach and prove:** reading items that ask "which one?" from context; production with *un* and bare nouns. Mastery: no Portuguese articles in 20 productive noun phrases. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 F9, F28, F29 [V] [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [V-doc AP30 F9, F28–F29].

### `plural-marking-kea`
- **Form:** *-s* after a vowel, *-is* after a consonant, once per phrase, only when needed [V-doc AP30 F23]; the one marker goes on **the first word that can take it**: a determiner (*kes*), a plural possessive (*nhas* [V AP30 ex 30-213]) or an adjective before the noun [V AP30 F22].
- **Use:** number is often left to numerals and context; with *kes* or *nhas* the noun itself stays bare.
- **Pitfalls:** pt, es, fr, en: marking every word; zh, hi: positive transfer. *Contrast:* zh-Hans (map contrast notes): `plural-marking-kea`: plural only when needed, as in Mandarin.
- **Teach and prove:** recognition of plural with numerals and *kes*; grader never penalises a missing *-s* when plurality is clear. Mastery: no multiple marking in a phrase. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 F22, F23 [V] [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [V-doc AP30 F23]; [V AP30 ex 30-213]; [V AP30 F22].

### `possessive-adjectives-kea`
- **Form:** *nha, bu, si, nos, nhos, ses* [V AP30 F37]; plural-possessum *nhas* 'my (several)' [V AP30 ex 30-213], the rest of the plural set (*bus, sis* …) [I; verify]. **Polite 'your'** has no form before the noun: noun + *di nho* (to a man) / *di nha* (to a woman) [V AP30 F37].
- **Use:** before the noun; *si* is his or her; *bu* is also "you" (subject).
- **Pitfalls:** pt: *si* read as Portuguese *seu* "your"; all: confusing possessive *bu* with subject *bu*; *nhu* or *bu* + noun for 'your' to an elder (needs noun + *di nho/di nha*); marking plural on both *nha* and the noun. *Contrast:* pt-BR (map contrast notes): `possessor-di`, `possessive-adjectives-kea`: *nha kása* (my house) and *kása di Pedru* look familiar, but *si* means "his, her", and *bu* is also the subject "you".
- **Teach and prove:** with `family-vocab` ('my children', 'my parents' with *nhas*); item types: choose the possessor from pictures; polite-possessor items with `polite-address-nhu-nha`. Mastery: 85% correct. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 F37 [V] [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [V AP30 F37]; [V AP30 ex 30-213]; [I; verify].

### `possessor-di`
- **Form:** thing + *di* + owner; thing + *-l* + owner; juxtaposition; São Vicente always *d'* [V-doc AP30 F2, F38; AP32 F38].
- **Use:** possession and association; the possessed comes first.
- **Pitfalls:** en, zh, hi: owner first. *Contrast:* en (map contrast notes): `possessor-di`: the thing comes first (*kása di Pedru*), unlike English *Peter's house*. es (map contrast notes): `no-definite-article`, `possessor-di`: no articles before every noun, and the possessor after. pt-BR (map contrast notes): `possessor-di`, `possessive-adjectives-kea`: *nha kása* (my house) and *kása di Pedru* look familiar, but *si* means "his, her", and *bu* is also the subject "you".
- **Teach and prove:** produce *di* frame first; recognise the other two. Mastery: correct order in 85%. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 F2, F38 [V]; AP32 F38 [V] [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [V-doc AP30 F2, F38; AP32 F38].

### `prepositions-kea`
- **Form:** *na, pa, di, ku, riba, dentu* [V-doc AP30 F69, F79].
- **Use:** basic location, direction, origin, company; none before a named destination after "go".
- **Pitfalls:** pt: *em/no/na* split by gender; en: "to" before a place after "go".
- **Teach and prove:** picture-location items; frequency order *di > na > pa > ku* [V computed FLEURS `frequency/kea.md`]. Mastery: 80% correct in descriptions. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 F69, F79 [V] [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [V-doc AP30 F69, F79]; [V computed FLEURS `frequency/kea.md`].

### `imperative-and-prohibitive`
- **Form:** bare verb; *ka* + subject pronoun + verb; *nhu/nha* in polite commands [V-doc AP30 F56].
- **Use:** instructions, warnings, passing on instructions (mediation).
- **Pitfalls:** pt: Portuguese imperative endings; all: dropping the pronoun in the prohibitive.
- **Teach and prove:** classroom-style instructions in listening; production in relaying tasks. Mastery: follows 8/10 spoken instructions; produces prohibitive correctly. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 F56 [V] [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [V-doc AP30 F56].

### `modals-kre-pode-sabe`
- **Form:** *kre, pode, sabe, ten ki* + bare verb [V-doc AP30 F55, F97].
- **Use:** wanting, ability and permission, know-how, obligation.
- **Pitfalls:** pt, es: infinitive endings; en: "to" inserted.
- **Teach and prove:** chunks in transactions; contrast *pode* (allowed) with *sabe* (know how). Mastery: 80% correct in role-play. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 F55, F97 [V] [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [V-doc AP30 F55, F97].

### `everyday-vocab`
- **Form:** *Scope:* core people, things and daily-life nouns; top of the frequency list after function words. *Size and band:* ~300 lemmas, ranks 1–1,000 of the v0 list (`frequency/kea.md`). *Entry data:* ALUPEC form, accented card form, Portuguese-style variant, etymon note only where it helps, African-origin flag, SV variant where different [I]. *Frequency band:* A1 band, ranks 1–1,000 of the folded list (`frequency/kea.md`, Targets and bands); this concept also owns the residual band lemmas of its level as rank-band packs (review B7).
- **Use:** *Map row:* Core words for people, things and daily life; most are Portuguese in origin but differ in form and often in meaning, with a smaller layer of West African origin.
- **Pitfalls:** es (map contrast notes): `everyday-vocab`, `false-friends`: much vocabulary is recognisable through Portuguese–Spanish cognates, with shifted forms. fr (map contrast notes): `everyday-vocab`: Romance cognates help.
- **Teach and prove:** picture recall and listening; false-cognate flags start here for pt, es, fr learners. *Mastery evidence:* per lemma pack, recognition (meaning pick, listening) and typed recall of the form on 2 different days; no productive use required; feed: proving cards serve both.
- **Sources:** *Map row source:* CEFR; frequency list (to build) [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [I].

### `numbers-time`
- **Form:** *Scope:* cardinals, prices in escudos, clock time, dates; ordinals to about five, then cardinal [V-doc AP30 F35]. *Size and band:* ~60 items; all in ranks 1–1,000. *Entry data:* spelled and digit forms; SV pronunciation note. *Frequency band:* A1 band, ranks 1–1,000 of the folded list (`frequency/kea.md`, Targets and bands); band lemmas no theme claims go to `everyday-vocab` (review B7).
- **Use:** *Map row:* Numbers, prices in escudos, clock times and dates; ordinals only up to about five, then the cardinal number.
- **Pitfalls:** No pitfall specific to this field was recorded by the author or the two reviewers. Traps that apply to every Kriolu word field: Portuguese-cognate forms that differ in shape or meaning (`false-friends`), the optional Portuguese-leaning feminine *-a* (accepted, never required) and Portuguese-style spellings in typed answers (folded by the grader, `typing-alupec-accents`) [I].
- **Teach and prove:** dictation of prices and times (listening), relaying a number (mediation). Mastery: 90% on prices heard at slow speed. *Mastery evidence:* per lemma pack, recognition (meaning pick, listening) and typed recall of the form on 2 different days; no productive use required; feed: proving cards serve both.
- **Sources:** *Map row source:* CEFR; AP30 F35 [V]; currency use [I] [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [V-doc AP30 F35]; [I].

### `family-vocab`
- **Form:** *Scope:* nuclear and extended family, kin terms used as address (links to `titles-and-kin-address`). *Size:* ~40 lemmas. *Entry data:* form, address use, SV variant. *Frequency band:* A1 band, ranks 1–1,000 of the folded list (`frequency/kea.md`, Targets and bands); band lemmas no theme claims go to `everyday-vocab` (review B7).
- **Use:** *Map row:* Family and extended kin, and kin words used as respectful address.
- **Pitfalls:** No pitfall specific to this field was recorded by the author or the two reviewers. Traps that apply to every Kriolu word field: Portuguese-cognate forms that differ in shape or meaning (`false-friends`), the optional Portuguese-leaning feminine *-a* (accepted, never required) and Portuguese-style spellings in typed answers (folded by the grader, `typing-alupec-accents`) [I].
- **Teach and prove:** family-tree labelling; introducing family, with plural possessive *nhas* + noun for 'my children, my parents' [V AP30 ex 30-213] (see `possessive-adjectives-kea`). Content on forms tagged [I] in the map waits for review; *mai* is attested in AP30 ex 30-16 and 30-190 [V-att APiCS AP30 examples.csv, https://raw.githubusercontent.com/cldf-datasets/apics/master/cldf/examples.csv, read 2026-12-09]. *Mastery evidence:* per lemma pack, recognition (meaning pick, listening) and typed recall of the form on 2 different days; no productive use required; feed: proving cards serve both.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [I]; [V AP30 ex 30-213].

### `food-drink-vocab`
- **Form:** *Scope:* everyday food and drink, Cape Verdean dishes and staples [V-doc AP30 ex 30-142; *katxupa, grogu* I]. *Size:* ~60 lemmas. *Entry data:* form, Portuguese-style spelling, culture note. *Frequency band:* A1 band, ranks 1–1,000 of the folded list (`frequency/kea.md`, Targets and bands); band lemmas no theme claims go to `everyday-vocab` (review B7).
- **Use:** *Map row:* Everyday Cape Verdean food and drink: katxupa, beans, maize, cassava, fish, grogu.
- **Pitfalls:** No pitfall specific to this field was recorded by the author or the two reviewers. Traps that apply to every Kriolu word field: Portuguese-cognate forms that differ in shape or meaning (`false-friends`), the optional Portuguese-leaning feminine *-a* (accepted, never required) and Portuguese-style spellings in typed answers (folded by the grader, `typing-alupec-accents`) [I].
- **Teach and prove:** menu reading, ordering role-play. *Mastery evidence:* per lemma pack, recognition (meaning pick, listening) and typed recall of the form on 2 different days; no productive use required; feed: proving cards serve both.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [V-doc AP30 ex 30-142; *katxupa, grogu* I]; [I].

### `home-vocab`
- **Form:** *Scope:* house, yard, rooms, household objects. *Size:* ~50 lemmas. *Entry data:* form, variants. *Frequency band:* A1 band, ranks 1–1,000 of the folded list (`frequency/kea.md`, Targets and bands); band lemmas no theme claims go to `everyday-vocab` (review B7).
- **Use:** *Map row:* The house, the yard and everyday objects.
- **Pitfalls:** No pitfall specific to this field was recorded by the author or the two reviewers. Traps that apply to every Kriolu word field: Portuguese-cognate forms that differ in shape or meaning (`false-friends`), the optional Portuguese-leaning feminine *-a* (accepted, never required) and Portuguese-style spellings in typed answers (folded by the grader, `typing-alupec-accents`) [I].
- **Teach and prove:** picture labelling; describing your home with `copula-sta` and `ten-have-and-there-is`. *Mastery evidence:* per lemma pack, recognition (meaning pick, listening) and typed recall of the form on 2 different days; no productive use required; feed: proving cards serve both.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [I].

### `colors-vocab`
- **Form:** *Scope:* basic colour terms; green and blue distinct [V-doc AP30 F116]. *Size:* ~12. *Entry data:* form; whether it takes feminine *-a* in Portuguese-leaning speech [I]. *Frequency band:* A1 band, ranks 1–1,000 of the folded list (`frequency/kea.md`, Targets and bands); band lemmas no theme claims go to `everyday-vocab` (review B7).
- **Use:** *Map row:* The basic colour terms; green and blue are distinct words.
- **Pitfalls:** No pitfall specific to this field was recorded by the author or the two reviewers. Traps that apply to every Kriolu word field: Portuguese-cognate forms that differ in shape or meaning (`false-friends`), the optional Portuguese-leaning feminine *-a* (accepted, never required) and Portuguese-style spellings in typed answers (folded by the grader, `typing-alupec-accents`) [I].
- **Teach and prove:** picture matching; adjective position after the noun. *Mastery evidence:* per lemma pack, recognition (meaning pick, listening) and typed recall of the form on 2 different days; no productive use required; feed: proving cards serve both.
- **Sources:** *Map row source:* CEFR; AP30 F116 [V] [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [V-doc AP30 F116]; [I].

### `body-vocab`
- **Form:** *Scope:* body parts; hand vs arm distinct, one word for finger and toe [V-doc AP30 F112–F113]. *Size:* ~35. *Frequency band:* A1 band, ranks 1–1,000 of the folded list (`frequency/kea.md`, Targets and bands); band lemmas no theme claims go to `everyday-vocab` (review B7).
- **Use:** *Map row:* Body parts and saying where it hurts; hand and arm are different words, one word covers finger and toe.
- **Pitfalls:** No pitfall specific to this field was recorded by the author or the two reviewers. Traps that apply to every Kriolu word field: Portuguese-cognate forms that differ in shape or meaning (`false-friends`), the optional Portuguese-leaning feminine *-a* (accepted, never required) and Portuguese-style spellings in typed answers (folded by the grader, `typing-alupec-accents`) [I].
- **Teach and prove:** labelling; "where does it hurt" chunk prepared for `health-vocab`. *Mastery evidence:* per lemma pack, recognition (meaning pick, listening) and typed recall of the form on 2 different days; no productive use required; feed: proving cards serve both.
- **Sources:** *Map row source:* CEFR; AP30 F112, F113 [V] [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [V-doc AP30 F112–F113]; [I].

### `clothing-vocab`
- **Form:** *Scope:* clothes, shoes, the *panu* cloth [I]. *Size:* ~30. *Frequency band:* A1 band, ranks 1–1,000 of the folded list (`frequency/kea.md`, Targets and bands); band lemmas no theme claims go to `everyday-vocab` (review B7).
- **Use:** *Map row:* Clothes, shoes and the panu cloth of tradition.
- **Pitfalls:** No pitfall specific to this field was recorded by the author or the two reviewers. Traps that apply to every Kriolu word field: Portuguese-cognate forms that differ in shape or meaning (`false-friends`), the optional Portuguese-leaning feminine *-a* (accepted, never required) and Portuguese-style spellings in typed answers (folded by the grader, `typing-alupec-accents`) [I].
- **Teach and prove:** picture recall; shopping role-play. Culture note on *panu* waits for review. *Mastery evidence:* per lemma pack, recognition (meaning pick, listening) and typed recall of the form on 2 different days; no productive use required; feed: proving cards serve both.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [I].

### `weather-vocab`
- **Form:** *Scope:* sun, wind, heat, rain (rain is a verb) [V-doc AP30 F65]. *Size:* ~20. *Frequency band:* A1 band, ranks 1–1,000 of the folded list (`frequency/kea.md`, Targets and bands); band lemmas no theme claims go to `everyday-vocab` (review B7).
- **Use:** *Map row:* Sun, wind, heat and rain; rain is a verb (it rains) and the rains are awaited and celebrated.
- **Pitfalls:** No pitfall specific to this field was recorded by the author or the two reviewers. Traps that apply to every Kriolu word field: Portuguese-cognate forms that differ in shape or meaning (`false-friends`), the optional Portuguese-leaning feminine *-a* (accepted, never required) and Portuguese-style spellings in typed answers (folded by the grader, `typing-alupec-accents`) [I].
- **Teach and prove:** weather report listening; *sa ta* + rain verb as a chunk. *Mastery evidence:* per lemma pack, recognition (meaning pick, listening) and typed recall of the form on 2 different days; no productive use required; feed: proving cards serve both.
- **Sources:** *Map row source:* CEFR; AP30 F65 [V] [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [V-doc AP30 F65]; [I].

### `places-town-vocab`
- **Form:** *Scope:* market, square, church, school, health centre, port, airport. *Size:* ~40. *Frequency band:* A1 band, ranks 1–1,000 of the folded list (`frequency/kea.md`, Targets and bands); band lemmas no theme claims go to `everyday-vocab` (review B7).
- **Use:** *Map row:* Town and country: market, square, church, school, health centre, port, airport.
- **Pitfalls:** No pitfall specific to this field was recorded by the author or the two reviewers. Traps that apply to every Kriolu word field: Portuguese-cognate forms that differ in shape or meaning (`false-friends`), the optional Portuguese-leaning feminine *-a* (accepted, never required) and Portuguese-style spellings in typed answers (folded by the grader, `typing-alupec-accents`) [I].
- **Teach and prove:** map tasks with `directions-vocab`; signs are often Portuguese (link `relaying-simple-information`). *Mastery evidence:* per lemma pack, recognition (meaning pick, listening) and typed recall of the form on 2 different days; no productive use required; feed: proving cards serve both.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [I].

### `directions-vocab`
- **Form:** *Scope:* *li, la, riba, baxu*, near, far, left, right [V-doc AP30 F33; others I]. *Size:* ~25. *Frequency band:* A1 band, ranks 1–1,000 of the folded list (`frequency/kea.md`, Targets and bands); band lemmas no theme claims go to `everyday-vocab` (review B7).
- **Use:** *Map row:* Asking and giving simple directions: here, there, up, down, near and far.
- **Pitfalls:** No pitfall specific to this field was recorded by the author or the two reviewers. Traps that apply to every Kriolu word field: Portuguese-cognate forms that differ in shape or meaning (`false-friends`), the optional Portuguese-leaning feminine *-a* (accepted, never required) and Portuguese-style spellings in typed answers (folded by the grader, `typing-alupec-accents`) [I].
- **Teach and prove:** follow-the-route listening; giving directions with imperatives. *Mastery evidence:* per lemma pack, recognition (meaning pick, listening) and typed recall of the form on 2 different days; no productive use required; feed: proving cards serve both.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [V-doc AP30 F33; others I]; [I].

### `jobs-vocab`
- **Form:** *Scope:* common jobs, agent nouns in *-dor*, *-dera* [V-doc AP30 ex 30-158]. *Size:* ~30. *Frequency band:* A1 band, ranks 1–1,000 of the folded list (`frequency/kea.md`, Targets and bands); band lemmas no theme claims go to `everyday-vocab` (review B7).
- **Use:** *Map row:* Naming common jobs with ê, including agent nouns in -dor and -dera.
- **Pitfalls:** No pitfall specific to this field was recorded by the author or the two reviewers. Traps that apply to every Kriolu word field: Portuguese-cognate forms that differ in shape or meaning (`false-friends`), the optional Portuguese-leaning feminine *-a* (accepted, never required) and Portuguese-style spellings in typed answers (folded by the grader, `typing-alupec-accents`) [I].
- **Teach and prove:** "what do you do" with `copula-e`; recognising the suffixes prepares `word-building`. *Mastery evidence:* per lemma pack, recognition (meaning pick, listening) and typed recall of the form on 2 different days; no productive use required; feed: proving cards serve both.
- **Sources:** *Map row source:* CEFR; AP30 ex 30-158 [V] [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [V-doc AP30 ex 30-158]; [I].

### `days-months-seasons`
- **Form:** *Scope:* days, months, dates; dry and rainy seasons in place of four seasons [I]. *Size:* ~30. *Frequency band:* A1 band, ranks 1–1,000 of the folded list (`frequency/kea.md`, Targets and bands); band lemmas no theme claims go to `everyday-vocab` (review B7).
- **Use:** *Map row:* Days, months, dates, and the dry season and the rainy season in place of four seasons.
- **Pitfalls:** No pitfall specific to this field was recorded by the author or the two reviewers. Traps that apply to every Kriolu word field: Portuguese-cognate forms that differ in shape or meaning (`false-friends`), the optional Portuguese-leaning feminine *-a* (accepted, never required) and Portuguese-style spellings in typed answers (folded by the grader, `typing-alupec-accents`) [I].
- **Teach and prove:** calendar items; dates in forms (Portuguese on paper). *Mastery evidence:* per lemma pack, recognition (meaning pick, listening) and typed recall of the form on 2 different days; no productive use required; feed: proving cards serve both.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [I].

### `common-adjectives`
- **Form:** *Scope:* most frequent adjectives, mostly after the noun; *pikinóti/pikininu* for small [V-doc AP30 F109–F110]. *Size:* ~60. *Entry data:* form, optional feminine, open/closed vowel (e.g. *sábi* vs verb *sabe*). *Frequency band:* A1 band, ranks 1–1,000 of the folded list (`frequency/kea.md`, Targets and bands); this concept also owns the residual band lemmas of its level as rank-band packs (review B7).
- **Use:** *Map row:* The most frequent describing words, mostly after the noun; small is pikinóti or pikininu in everyday speech.
- **Pitfalls:** No pitfall specific to this field was recorded by the author or the two reviewers. Traps that apply to every Kriolu word field: Portuguese-cognate forms that differ in shape or meaning (`false-friends`), the optional Portuguese-leaning feminine *-a* (accepted, never required) and Portuguese-style spellings in typed answers (folded by the grader, `typing-alupec-accents`) [I].
- **Teach and prove:** opposites; describing with *ê* and *sta*. *Mastery evidence:* per lemma pack, recognition (meaning pick, listening) and typed recall of the form on 2 different days; no productive use required; feed: proving cards serve both.
- **Sources:** *Map row source:* CEFR; AP30 F109 [V] [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [V-doc AP30 F109–F110]; [I].

### `common-verbs`
- **Form:** *Scope:* *bai, ben, fla, odja, faze, kume, obi, txoma, fika* and the rest of the top 50 verbs [V computed, FLEURS counts today; V-doc AP30 F115]. *Size:* ~80 verbs, ranks 1–1,000. *Entry data:* one form, *-ba* form, *-du* participle where common, SV form. *Frequency band:* A1 band, ranks 1–1,000 of the folded list (`frequency/kea.md`, Targets and bands); this concept also owns the residual band lemmas of its level as rank-band packs (review B7).
- **Use:** *Map row:* The most frequent verbs, each with one form: go, come, say, see, do, eat, hear, call, stay, want, know.
- **Pitfalls:** No pitfall specific to this field was recorded by the author or the two reviewers. Traps that apply to every Kriolu word field: Portuguese-cognate forms that differ in shape or meaning (`false-friends`), the optional Portuguese-leaning feminine *-a* (accepted, never required) and Portuguese-style spellings in typed answers (folded by the grader, `typing-alupec-accents`) [I].
- **Teach and prove:** verb + marker combinations; listening for the bare-verb past. *Mastery evidence:* per lemma pack, recognition (meaning pick, listening) and typed recall of the form on 2 different days; no productive use required; feed: proving cards serve both.
- **Sources:** *Map row source:* CEFR; frequency list (to build) [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [V computed, FLEURS counts today; V-doc AP30 F115]; [I].

### `vowels-kea`
- **Form:** *Contrast:* seven oral vowels with open vs closed *e* and *o*, and **closed *a* vs open *á*, which separates words** (*sabe* 'know', closed, vs *sábi* 'nice', open) [V AP30 F110]; the central vowel "rather resembles a closed a" [V AP30 F123]. The accent glyph is not a safe guide to quality: vocative *ó* is closed [V AP30 F107].
- **Use:** *Map row:* Seven oral vowels with open and closed e and o, and open against closed a, which separates words (sabe against sábi); four vowel heights; the accent glyph does not always show vowel quality, so the card takes quality from the word list.
- **Pitfalls:** zh-Hans (map contrast notes): `vowels-kea`, `nasal-vowels-kea`: open against closed *e* and *o*, and nasal vowels, are new. *Hard for (by native language, from the interim pronunciation notes, [I]):* en: open vs closed *e/o*; pure (non-diphthongised) vowels; nasal vowels; unaspirated *p t k*; tap *r*; syllabic *N*; es: *x* [ʃ] and *j* [ʒ]; *z* [z]; open vs closed mid vowels; nasal vowels; zh-Hans: voiced stops *b d g*; [ʒ]; codas *l, r, s*; open vs closed mid vowels; prenasals; hi: [z] and [ʒ] (Hindi has open and closed *e/o*, so that contrast should transfer [I; reviewer C]); nasal vowels transfer well; fr: *u* [u] vs French [y]; tx and dj; stress is lexical and often next-to-last (vowel-final words), unlike French phrase-final stress; nasal vowels close but not identical.
- **Teach and prove:** *Scoring:* transcript-only today (word recognised or not); phoneme scoring with forced alignment later (`phonology/kea.md`). The card takes vowel quality from the lemma table, never from the glyph. *Minimal-pair families:* open vs closed mid vowels in otherwise identical words; closed *a* vs open *á* (*sabe/sábi* type) [I: further pairs to be drawn from the v0 list and checked against L02]. *Mastery evidence:* outside level-up (D8): practice only. Say it writes no proof (`FeedProving`), so nothing is certified until phoneme scoring exists; listening discrimination items may be served as practice.
- **Sources:** *Map row source:* AP30 F107, F110, F121, F123 [V] [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [V AP30 F110]; [V AP30 F123]; [V AP30 F107]; [I]; [I: further pairs to be drawn from the v0 list and checked against L02].

### `nasal-vowels-kea`
- **Form:** *Contrast:* oral vs nasal vowel, written vowel + *n* in ALUPEC [V-doc AP30 F122].
- **Use:** *Map row:* Nasal vowels are prominent and written vowel plus n in ALUPEC (ténpu, nunka).
- **Pitfalls:** *Notes:* fr and hi learners transfer well; en and zh need perception drills first. *Contrast:* zh-Hans (map contrast notes): `vowels-kea`, `nasal-vowels-kea`: open against closed *e* and *o*, and nasal vowels, are new. hi (map contrast notes): `nasal-vowels-kea`: Hindi nasal vowels transfer well. *Hard for (by native language, from the interim pronunciation notes, [I]):* en: open vs closed *e/o*; pure (non-diphthongised) vowels; nasal vowels; unaspirated *p t k*; tap *r*; syllabic *N*; es: *x* [ʃ] and *j* [ʒ]; *z* [z]; open vs closed mid vowels; nasal vowels.
- **Teach and prove:** *Scoring:* transcript-only now; alignment later. *Pairs:* oral vs nasal vowel before a consonant [I]. *Mastery evidence:* outside level-up (D8): practice only. Say it writes no proof (`FeedProving`), so nothing is certified until phoneme scoring exists; listening discrimination items may be served as practice.
- **Sources:** *Map row source:* AP30 F122 [V] [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [V-doc AP30 F122]; [I].

### `tx-dj-x-j-sounds`
- **Form:** *Contrast:* *tx* vs *x*, *dj* vs *j*; *nh* and *lh* [V-doc AP30 F125, F128].
- **Use:** *Map row:* The ALUPEC letters for the sounds of church (tx), judge (dj), shoe (x), measure (j), the palatal nasal (nh) and palatal l (lh).
- **Pitfalls:** *Notes:* es lacks *x/j*; pt has *x/j* but not *tx/dj* as phonemes; read letters, not Portuguese spelling habits. *Contrast:* es (map contrast notes): `tx-dj-x-j-sounds`: the *x* and *j* sounds (as in English *shoe*, *measure*) are new. *Hard for (by native language, from the interim pronunciation notes, [I]):* es: *x* [ʃ] and *j* [ʒ]; *z* [z]; open vs closed mid vowels; nasal vowels; zh-Hans: voiced stops *b d g*; [ʒ]; codas *l, r, s*; open vs closed mid vowels; prenasals; hi: [z] and [ʒ] (Hindi has open and closed *e/o*, so that contrast should transfer [I; reviewer C]); nasal vowels transfer well; pt-BR: Kriolu final *-u, -i* are full vowels in Santiago; *t, d* before *i* stay [t d] (no Brazilian [tʃ dʒ]), while *tx, dj* are palatal plosives [c ɟ] in AP30's analysis of Santiago and affricates only in São Vicente [V APiCS AP30 F139, F140, F145, F146, AP32 F139, F140, apics-online.info/contributions/30 and /32, read 2026-12-09]; *x* is always [ʃ]; Portuguese spelling habits (*c, ç, qu, h*, and *lh* where Santiago has *dj*, as in *fidju* [V AP30 ex 30-213]; *lh* itself is an ALUPEC letter); fr: *u* [u] vs French [y]; tx and dj; stress is lexical and often next-to-last (vowel-final words), unlike French phrase-final stress; nasal vowels close but not identical.
- **Teach and prove:** *Scoring:* transcript-only now. *Pairs:* affricate vs fricative at the same place [I]. *Mastery evidence:* outside level-up (D8): practice only. Say it writes no proof (`FeedProving`), so nothing is certified until phoneme scoring exists; listening discrimination items may be served as practice.
- **Sources:** *Map row source:* AP30 F125, F128 [V]; letter values [V W, secondary] [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [V-doc AP30 F125, F128]; [I].

### `syllabic-n-and-prenasals`
- **Form:** *Contrast:* syllabic *N* (I) before a verb; Santiago prenasalised onsets (*ng, nd, mb*) vs SV without [V-doc AP30 F129, AP32 F129].
- **Use:** *Map row:* N (I) is a syllable of its own before the verb, and Santiago has prenasalised onsets (ng, nd, mb) that São Vicente lacks.
- **Pitfalls:** *Notes:* a missed *N* changes who did it: teach as a listening item first. *Hard for (by native language, from the interim pronunciation notes, [I]):* en: open vs closed *e/o*; pure (non-diphthongised) vowels; nasal vowels; unaspirated *p t k*; tap *r*; syllabic *N*; zh-Hans: voiced stops *b d g*; [ʒ]; codas *l, r, s*; open vs closed mid vowels; prenasals.
- **Teach and prove:** *Scoring:* recognition of *N* as the subject in listening; no production scoring at A1. *Mastery evidence:* outside level-up (D8): practice only. Say it writes no proof (`FeedProving`), so nothing is certified until phoneme scoring exists; listening discrimination items may be served as practice.
- **Sources:** *Map row source:* AP30 F129 [V]; AP32 F129 [V] [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [V-doc AP30 F129, AP32 F129]; [I].

### `alupec-spelling`
- **Form:** *Contrast:* one letter per sound; *k, s, z, x, j, tx, dj, nh, lh*; no *h, c, ç, qu* [V-doc map decision 2, W secondary].
- **Use:** *Map row:* The official alphabet: one letter per sound, k for the k sound, s and z, x and j, tx and dj, nh and lh, no h, no c, ç or qu; stress accents where the dictionary marks them; Okiri's display spelling.
- **Pitfalls:** No pitfall specific to this point was recorded in the interim block; the per-native-language hard contrasts are in `docs/curriculum/phonology/kea.md` (Concept notes) [I]. *Hard for (by native language, from the interim pronunciation notes, [I]):* pt-BR: Kriolu final *-u, -i* are full vowels in Santiago; *t, d* before *i* stay [t d] (no Brazilian [tʃ dʒ]), while *tx, dj* are palatal plosives [c ɟ] in AP30's analysis of Santiago and affricates only in São Vicente [V APiCS AP30 F139, F140, F145, F146, AP32 F139, F140, apics-online.info/contributions/30 and /32, read 2026-12-09]; *x* is always [ʃ]; Portuguese spelling habits (*c, ç, qu, h*, and *lh* where Santiago has *dj*, as in *fidju* [V AP30 ex 30-213]; *lh* itself is an ALUPEC letter).
- **Teach and prove:** *Scoring:* spelling items accept accented and unaccented ALUPEC and Portuguese-style variants through the normalisation table (`frequency/kea.md`). sound-to-letter mapping card; dictation of single words. Mastery: 90% of A1 words read aloud recognisably (transcript check). *Mastery evidence:* outside level-up (D8): practice only. Say it writes no proof (`FeedProving`), so nothing is certified until phoneme scoring exists; listening discrimination items may be served as practice.
- **Sources:** *Map row source:* ALUPEC (Decree-Law 8/2009) [V W, secondary]; rules [I] [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [V-doc map decision 2, W secondary]; [I].

### `portuguese-style-spelling`
- **Form:** *Contrast:* *que/ki, tem/ten, um/un, tch/tx, ch/x* [V-doc FineWeb-2 counts; re-seen today in the head of the list, `frequency/kea.md`]. **Recognition only.**
- **Use:** *Map row:* Reading the Portuguese-style and chat spellings common in lyrics, social media and older texts (que, tem, um, tch, ch); accepted in answers, never required. Recognition only..
- **Pitfalls:** No pitfall specific to this point was recorded in the interim block; the per-native-language hard contrasts are in `docs/curriculum/phonology/kea.md` (Concept notes) [I].
- **Teach and prove:** *Scoring:* reading items only; never required in production; accepted in answers. match-the-spelling cards from lyrics and social media captions. *Mastery evidence:* outside level-up (D8): practice only. Say it writes no proof (`FeedProving`), so nothing is certified until phoneme scoring exists; listening discrimination items may be served as practice. Recognition only.
- **Sources:** *Map row source:* FW2 [V computed]; W [V, secondary] [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [V-doc FineWeb-2 counts; re-seen today in the head of the list, `frequency/kea.md`]; [I].

### `alphabet-and-spelling-aloud`
- **Form:** *Contrast:* letter names and digraph names for spelling names, streets, numbers.
- **Use:** *Map row:* Letter names and the ALUPEC digraphs needed to spell a name, a street or a number aloud.
- **Pitfalls:** No pitfall specific to this point was recorded in the interim block; the per-native-language hard contrasts are in `docs/curriculum/phonology/kea.md` (Concept notes) [I].
- **Teach and prove:** *Scoring:* dictation recognition; letter names [I, from Portuguese letter names; verify]. spelling a name and address aloud; filling a form. *Mastery evidence:* outside level-up (D8): practice only. Say it writes no proof (`FeedProving`), so nothing is certified until phoneme scoring exists; listening discrimination items may be served as practice.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [I]; [I, from Portuguese letter names; verify].

### `question-intonation`
- **Form:** *Contrast:* final rise vs fall turns a statement into a yes/no question [V-doc AP30 F103].
- **Use:** *Map row:* The final rise that alone turns a statement into a yes/no question.
- **Pitfalls:** No pitfall specific to this point was recorded in the interim block; the per-native-language hard contrasts are in `docs/curriculum/phonology/kea.md` (Concept notes) [I].
- **Teach and prove:** *Scoring:* listening classification now; pitch-contour scoring later. same-words pairs heard as question vs statement (pairs come from recorded clips, not invented). *Mastery evidence:* outside level-up (D8): practice only. Say it writes no proof (`FeedProving`), so nothing is certified until phoneme scoring exists; listening discrimination items may be served as practice.
- **Sources:** *Map row source:* AP30 F103 [V] [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [V-doc AP30 F103]; [I].

### `typing-alupec-accents`
- **Form:** *Contrast:* typed accented vowels (*é, ê, ó, ô, á, í, ú*) vs plain; hyphenated clitics *(added 9 Dec 2026)*.
- **Use:** *Map row:* Typing Kriolu on a phone or keyboard: the accented vowels by long-press or a Portuguese layout, hyphenated clitics, and the grader's acceptance of unaccented and Portuguese-style input (added 9 Dec 2026).
- **Pitfalls:** No pitfall specific to this point was recorded in the interim block; the per-native-language hard contrasts are in `docs/curriculum/phonology/kea.md` (Concept notes) [I].
- **Teach and prove:** *Scoring:* never scored as an error: the grader folds accents and Portuguese-style forms (`frequency/kea.md` normalisation). one tip card (long-press, Portuguese keyboard); hyphen for clitics shown at A2 with `alupec-careful-writing` later. *Mastery evidence:* outside level-up (D8): practice only. Say it writes no proof (`FeedProving`), so nothing is certified until phoneme scoring exists; listening discrimination items may be served as practice.
- **Sources:** *Map row source:* *(judgement)* [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [I].

### `introducing-yourself`
- **Form:** *Frame (labels):* name with *ê* or a name verb, island and town of origin with *di*, where you live with *sta* or *mora* [I], languages you speak.
- **Use:** *Situation:* first meeting, video call with relatives, class. *Register boundary:* to elders use `polite-address-nhu-nha`; with peers *bu*.
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** role-play with Kiri; mastery = five facts given without prompts. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR (as French D3) [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [I].

### `likes-and-dislikes`
- **Form:** *Frame:* *gosta di* + noun or verb; *ka gosta di*; *sábi* "nice" [V-doc AP30 F67].
- **Use:** *Situation:* food, music, places. *Register boundary:* neutral.
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** reaction posts and spoken preferences. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR; AP30 F67 [V] [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [V-doc AP30 F67]; [I].

### `everyday-transactions`
- **Form:** *Frame:* greeting first, price question with *kantu*, number, polite thanks.
- **Use:** *Situation:* market stall, shop, aluguer or hiace minibus, taxi [I for transport words]. *Register boundary:* greet before asking; *nhu/nha* to older vendors.
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** scene role-play; mastery = completes a purchase with price understood. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR; transport terms [I] [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [I for transport words]; [I].

### `simple-online-posts`
- **Form:** *Frame:* greeting, short reaction, *gosta* chunk; forms in Portuguese.
- **Use:** *Situation:* group chats, comments under music videos. *Register boundary:* chat spelling accepted (`informal-messages` at A2).
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** write a 2–3 line post; graded for content, not spelling. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR (as French D9) [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [I].

### `relaying-simple-information`
- **Form:** *Frame:* name, number, place in Kriolu; Portuguese source text allowed.
- **Use:** *Situation:* passing on a time, price or place from a Portuguese sign or from another person. *Register boundary:* none.
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** mediation cards (read Portuguese sign, tell in Kriolu). *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR (as French D9) [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [I].

### `greetings-politeness`
- **Form:** *Frame:* greet elders first; ask after the family before business.
- **Use:** *Situation:* greetings by time of day, health and family enquiries, thanks, leave-taking, vocative *ó* [V-doc AP30 F107; formulas I]. *Register boundary:* skipping greetings is rude [I; verify].
- **Pitfalls:** No pitfall specific to this register point was recorded by the author or the two reviewers. Traps that apply to every Kriolu register point: treating Kriolu as broken Portuguese, *bu* to an elder (`polite-address-nhu-nha`), and switching to Portuguese in a setting that expects Kriolu, which can sound distant [I].
- **Teach and prove:** scene openings in every A1 role-play; formulas wait for reviewer confirmation. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene. *Blocked:* no authored items until the verification task (`reviews/kea.md` log row O1; map judgement call 17), so the concept is out of level certification until then.
- **Sources:** *Map row source:* AP30 F107 [V]; norms [I] (verify with reviewers) [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [V-doc AP30 F107; formulas I]; [I; verify]; [I].

### `kriolu-and-portuguese`
- **Form:** *Map row:* Kriolu is the everyday first language of virtually all Cape Verdeans; Portuguese is the only official language and the language of school, forms and most writing; making Kriolu official is debated; no forms listed
- **Use:** *Situation:* who uses which language where: Kriolu at home and in most speech, Portuguese in school, forms and most writing [V-doc AP30, AP32 descriptions; Afrobarometer 2025]. *Register boundary:* never present Kriolu as broken Portuguese.
- **Pitfalls:** pt-BR (map contrast notes): `kriolu-and-portuguese`, `portuguese-continuum`, `diglossia-in-practice-kea`: a Portuguese speaker who answers in Portuguese can sound distant or superior; one who mixes Portuguese grammar into Kriolu sounds like an outsider. Content says this plainly and respectfully *(judgement, verify with reviewers)*.
- **Teach and prove:** culture card plus "which language here?" sorting items (sign, home, radio). *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* AP30, AP32 language descriptions [V]; Afrobarometer 2025 [V] [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [V-doc AP30, AP32 descriptions; Afrobarometer 2025].

### `polite-address-nhu-nha`
- **Form:** *nhu* (tonic *nho*) to a man, *nha* to a woman, *bu* to peers and children, *nhos* any group; SV *bosê* [V-doc AP30 F18, AP32 F13]. As object: tonic *-nho, -nha, -nhos* after the verb (no clitic) [V AP30 F17, F59]; as possessor: noun + *di nho / di nha* [V AP30 F37].
- **Use:** first-day politeness to older strangers.
- **Pitfalls:** en: no polite "you"; pt: *você/o senhor* calques; all: *nhu* to a woman; *nhu* or *bu* + noun for 'your' to an elder; *-bu* as object to an elder. *Contrast:* en (map contrast notes): `polite-address-nhu-nha`: English has no polite "you" and no gendered "you". hi (map contrast notes): `polite-address-nhu-nha`: Hindi's *tu/tum/aap* make a polite "you" familiar; Kriolu's also marks the addressee's sex.
- **Teach and prove:** choose the form from a picture of the addressee; mastery = correct choice in 90% of scenes. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene. ### A2
- **Sources:** *Map row source:* AP30 F18, F37, F59 [V]; AP32 F13 [V] [V-doc `docs/curriculum/kea.md`, A1 table]. *Tags carried in this entry:* [V-doc AP30 F18, AP32 F13]; [V AP30 F17, F59]; [V AP30 F37].

## A2

### `anterior-ba`
- **Form:** verb + *-ba* (*tenba, kreba*) [V-doc AP30 F43, F45].
- **Use:** past of states; with actions, a past before another past.
- **Pitfalls:** pt: Portuguese imperfect endings; en: adding *-ba* to every past action; all: an object clitic attached after *-ba* (the tonic pronoun follows instead [V AP30 F17]; cross-reference `object-clitics-kea`). *Contrast:* pt-BR (map contrast notes): `anterior-ba`, `past-copula-forms`: the past is mostly unmarked or marked with *-ba*, not by Portuguese past endings; *éra* is the past of *ê*.
- **Teach and prove:** contrast with `bare-verb-reading-kea` (bare action = past, *-ba* state = past); narrative listening items. Mastery: *-ba* on state verbs in past contexts in 75% of slots. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 F43, F45 [V] [V-doc `docs/curriculum/kea.md`, A2 table]. *Tags carried in this entry:* [V-doc AP30 F43, F45]; [V AP30 F17].

### `tam-combinations-kea`
- **Form:** *ta* + verb + *-ba*; *sa ta* + verb + *-ba* [V-doc AP30 F49]. Stacking order fixed: *ál* + *sa* + *ta* + verb (+ *-ba*) [V AP30 F43, ex 30-100].
- **Use:** used to / would; was doing.
- **Pitfalls:** all: dropping *-ba* (heritage learners especially); markers in the wrong order; an object clitic after *-ba* (tonic pronoun instead [V AP30 F17]); pt: *estava a* calques.
- **Teach and prove:** childhood memories and interrupted actions; recognition then production. Mastery: 70% correct combination in narratives. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 F43, F49 [V] [V-doc `docs/curriculum/kea.md`, A2 table]. *Tags carried in this entry:* [V-doc AP30 F49]; [V AP30 F43, ex 30-100]; [V AP30 F17].

### `completive-dja`
- **Form:** *dja* before the verb or phrase [V-doc AP30 ex 30-162].
- **Use:** already; a state now reached. Full range of readings [I] (map judgement call 5).
- **Pitfalls:** pt: *já* positive transfer; en: placing it at the end.
- **Teach and prove:** "already vs not yet" pairs with `negation-ka`; mastery = correct use in 75% of slots; readings beyond "already" wait for review. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 ex 30-162 [V]; full range of uses (verify) [V-doc `docs/curriculum/kea.md`, A2 table]. *Tags carried in this entry:* [V-doc AP30 ex 30-162]; [I].

### `past-copula-forms`
- **Form:** *éra*; *stába*; *tenba*; *ser* after markers and prepositions [V-doc AP30 F54].
- **Use:** was, had; frequent in narratives (FineWeb-2 counts in the map).
- **Pitfalls:** pt: *foi/estava* (accepted as Portuguese-leaning, flagged once); all: *ê* + *-ba*. *Contrast:* pt-BR (map contrast notes): `anterior-ba`, `past-copula-forms`: the past is mostly unmarked or marked with *-ba*, not by Portuguese past endings; *éra* is the past of *ê*.
- **Teach and prove:** paradigm card; fill-the-form; mastery 80%. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 F54 [V] [V-doc `docs/curriculum/kea.md`, A2 table]. *Tags carried in this entry:* [V-doc AP30 F54].

### `negative-concord-kea`
- **Form:** *náda, ningen, nunka* + *ka* before the verb [V-doc AP30 F102].
- **Use:** nothing, nobody, never keep *ka*.
- **Pitfalls:** en: dropping *ka* ("double negative" avoidance); pt, es, fr: positive transfer of concord but *não* for *ka*.
- **Teach and prove:** error spotting; production in complaints. Mastery: 85%. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 F102 [V] [V-doc `docs/curriculum/kea.md`, A2 table]. *Tags carried in this entry:* [V-doc AP30 F102].

### `double-object-verbs`
- **Form:** verb + recipient + thing, no preposition; clitic recipient [V-doc AP30 F60–F61].
- **Use:** give, send, tell, show.
- **Pitfalls:** pt, es, fr: *a/pa* before the recipient (accepted as Portuguese-leaning and flagged once *(judgement)*).
- **Teach and prove:** giving tasks; reorder items. Mastery 75%. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 F60, F61 [V] [V-doc `docs/curriculum/kea.md`, A2 table]. *Tags carried in this entry:* [V-doc AP30 F60–F61].

### `adjective-position-kea`
- **Form:** noun + adjective; a few frequent adjectives before the noun; optional feminine *-a* [V-doc AP30 F3, F40].
- **Use:** description; pre-noun position shifts nuance [I].
- **Pitfalls:** en, zh, hi: adjective first; pt: compulsory agreement.
- **Teach and prove:** describing pictures; agreement never marked wrong either way. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 F3, F40 [V] [V-doc `docs/curriculum/kea.md`, A2 table]. *Tags carried in this entry:* [V-doc AP30 F3, F40]; [I].

### `comparatives-kea`
- **Form:** *más* + adjective + *ki / di ki*; *mutu* before, *dimás* after [V-doc AP30 F8, F41–F42].
- **Use:** more than, very, too.
- **Pitfalls:** pt: *do que*; es: *más ... que* positive; en: "more" word order fine.
- **Teach and prove:** comparison of prices and islands; mastery 80%. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 F8, F41, F42 [V] [V-doc `docs/curriculum/kea.md`, A2 table]. *Tags carried in this entry:* [V-doc AP30 F8, F41–F42].

### `demonstratives-es-kel`
- **Form:** *es, kel/kes* + noun + *li / la* [V-doc AP30 F32–F33].
- **Use:** this and that by distance, sharpened by place adverbs; same forms as pronouns.
- **Pitfalls:** pt: *este/esse/aquele* three-way; all: forgetting *li/la*.
- **Teach and prove:** pointing tasks in a market scene; mastery 80%. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 F32, F33 [V] [V-doc `docs/curriculum/kea.md`, A2 table]. *Tags carried in this entry:* [V-doc AP30 F32–F33].

### `independent-possessives`
- **Form:** *di* + pronoun form: *di meu, di bo, di nho, di nha, di sel, di nos, di nhos, di ses* [V-doc AP30 F39].
- **Use:** mine, yours, as predicate or alone.
- **Pitfalls:** pt: *meu/o meu*; all: *nha* (my) for *di meu*.
- **Teach and prove:** "whose is it?" items; mastery 75%. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 F39 [V] [V-doc `docs/curriculum/kea.md`, A2 table]. *Tags carried in this entry:* [V-doc AP30 F39].

### `motion-to-and-from`
- **Form:** go + place with no preposition; come and return + *di* + origin [V-doc AP30 F79–F81].
- **Use:** travel between islands and abroad.
- **Pitfalls:** en, pt: "to/para" inserted (accepted, flagged once); all: missing *di* for origin.
- **Teach and prove:** travel-story listening; mastery 75%. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 F79, F80, F81 [V] [V-doc `docs/curriculum/kea.md`, A2 table]. *Tags carried in this entry:* [V-doc AP30 F79–F81].

### `time-clauses-kea`
- **Form:** *kántu, óra ki, inkuántu, antis di, dipôs di* [V-doc AP30; *óra ki* [V-att APiCS AP30 examples.csv ex 30-200, https://raw.githubusercontent.com/cldf-datasets/apics/master/cldf/examples.csv, read 2026-12-09]].
- **Use:** when, while, before, after.
- **Pitfalls:** pt: *quando* spelling (accepted); all: wrong TAM inside the clause.
- **Teach and prove:** sequencing routines and stories; mastery 70%. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 examples [V]; *óra ki* [V-att APiCS AP30 ex 30-200, read 2026-12-09] [V-doc `docs/curriculum/kea.md`, A2 table]. *Tags carried in this entry:* [V-doc AP30; *óra ki* V-att ex 30-200].

### `quantifiers-kea`
- **Form:** *txeu, tudu, algun, kada, poku* [V computed, FLEURS counts today; V-doc AP30 ex 30-48, 30-106].
- **Use:** amounts; *txeu* follows the noun or verb.
- **Pitfalls:** pt: *muito* before the noun; *txeu* placed first.
- **Teach and prove:** shopping and routine items; mastery 80%. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* FL [V computed]; AP30 [V] [V-doc `docs/curriculum/kea.md`, A2 table]. *Tags carried in this entry:* [V computed, FLEURS counts today; V-doc AP30 ex 30-48, 30-106].

### `y-versus-ku`
- **Form:** *y* (clauses), *ku* (nouns and pronouns) [V-doc AP30 F71–F72].
- **Use:** "and" split by what it joins.
- **Pitfalls:** all: *y* between nouns; pt: *e* (accepted in spelling variant *e/i/y*).
- **Teach and prove:** joining items; mastery 80%. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 F71, F72 [V] [V-doc `docs/curriculum/kea.md`, A2 table]. *Tags carried in this entry:* [V-doc AP30 F71–F72].

### `reflexive-kabesa`
- **Form:** possessive + *kabésa*; reciprocal *kunpanheru* [V-doc AP30 F87, F89].
- **Use:** myself, yourself, each other.
- **Pitfalls:** pt: *se/me* clitics; en: "self" forms translated literally.
- **Teach and prove:** advice and complaint contexts; recognition of the reciprocal first. Mastery 70%. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 F87, F89 [V] [V-doc `docs/curriculum/kea.md`, A2 table]. *Tags carried in this entry:* [V-doc AP30 F87, F89].

### `future-time-reference-kea`
- **Form:** *ta* + verb + time word; *sa ta* for an arranged near future; intention with *kre* or *bai* + verb; conjectural *ál* + verb ('surely will') [readings beyond *ta* I; verify] *(added 9 Dec 2026)*.
- **Use:** plans, appointments, predictions.
- **Pitfalls:** pt: *vou* + infinitive calque; en: "will" sought as a separate word.
- **Teach and prove:** after `imperfective-ta`; schedule and plan tasks. Content on *bai* + verb waits for review (`reviews/kea.md` owner rows). Mastery: future reference made clear in 80% of planning turns. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use. *Blocked:* no authored items until the verification task (`reviews/kea.md` log row O1; map judgement call 17), so the concept is out of level certification until then.
- **Sources:** *Map row source:* AP30 F48 [V-doc]; other readings [I] [V-doc `docs/curriculum/kea.md`, A2 table].

### `hortative-nu-kea`
- **Form:** *nu* + bare verb [I; verify]; polite suggestion with *pode* *(added 9 Dec 2026)*.
- **Use:** "let's", suggestions in arrangements and group tasks.
- **Pitfalls:** pt: *vamos* (accepted as Portuguese-leaning); en: "let" translated.
- **Teach and prove:** listening first; production only after reviewers confirm the frame. Mastery: suggests in 3 arrangement scenes. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use. *Blocked:* no authored items until the verification task (`reviews/kea.md` log row O1; map judgement call 17), so the concept is out of level certification until then.
- **Sources:** *Map row source:* [I] [V-doc `docs/curriculum/kea.md`, A2 table]. *Tags carried in this entry:* [I; verify].

### `superlative-and-equality-kea`
- **Form:** *kel más* + adjective; *más ... di tudu*; *sima*; *tantu ... sima* [I; verify] *(added 9 Dec 2026)*.
- **Use:** the most; as ... as; like.
- **Pitfalls:** pt: *o mais*, *tão ... quanto*; es: *el más*.
- **Teach and prove:** follows `comparatives-kea`; comparison of islands, singers, prices. Mastery 75%. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use. *Blocked:* no authored items until the verification task (`reviews/kea.md` log row O1; map judgement call 17), so the concept is out of level certification until then.
- **Sources:** *Map row source:* [I] (verify with L12) [V-doc `docs/curriculum/kea.md`, A2 table]. *Tags carried in this entry:* [I; verify].

### `duration-and-ago-kea`
- **Form:** *desdi* (since); *dja* with *ten* for duration so far; the "ago" construction [I; verify] *(added 9 Dec 2026)*.
- **Use:** how long you have lived somewhere, how long ago something happened.
- **Pitfalls:** pt: *há ... que* calque; en: "for" translated.
- **Teach and prove:** life-story questions; dictation of durations. Mastery 70%. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use. *Blocked:* no authored items until the verification task (`reviews/kea.md` log row O1; map judgement call 17), so the concept is out of level certification until then.
- **Sources:** *Map row source:* [I] (verify with L12) [V-doc `docs/curriculum/kea.md`, A2 table]. *Tags carried in this entry:* [I; verify].

### `shopping-money-vocab`
- **Form:** *Scope:* shops, prices, escudos and euros, remittance words. *Size:* ~60; ranks 1,001–2,000. *Frequency band:* A2 band, ranks 1,001–2,000 of the folded list (`frequency/kea.md`, Targets and bands); band lemmas no theme claims go to `daily-routine-vocab` (review B7).
- **Use:** *Map row:* Shops, markets, prices, escudos and euros, and sending and receiving money.
- **Pitfalls:** No pitfall specific to this field was recorded by the author or the two reviewers. Traps that apply to every Kriolu word field: Portuguese-cognate forms that differ in shape or meaning (`false-friends`), the optional Portuguese-leaning feminine *-a* (accepted, never required) and Portuguese-style spellings in typed answers (folded by the grader, `typing-alupec-accents`) [I].
- **Teach and prove:** price comparison, sending money scene. *Mastery evidence:* per lemma pack, recognition (meaning pick, listening) and typed recall of the form on 2 different days; no productive use required; feed: proving cards serve both.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/kea.md`, A2 table]. *Tags carried in this entry:* [I].

### `travel-transport-vocab`
- **Form:** *Scope:* boats and planes between islands, minibuses, travel abroad [V-doc AP30 ex 30-118]. *Size:* ~60. *Frequency band:* A2 band, ranks 1,001–2,000 of the folded list (`frequency/kea.md`, Targets and bands); band lemmas no theme claims go to `daily-routine-vocab` (review B7).
- **Use:** *Map row:* Boats and planes between islands, minibuses, and travel to Lisbon, Boston and Paris.
- **Pitfalls:** No pitfall specific to this field was recorded by the author or the two reviewers. Traps that apply to every Kriolu word field: Portuguese-cognate forms that differ in shape or meaning (`false-friends`), the optional Portuguese-leaning feminine *-a* (accepted, never required) and Portuguese-style spellings in typed answers (folded by the grader, `typing-alupec-accents`) [I].
- **Teach and prove:** ticket and timetable reading (often Portuguese); route tasks. *Mastery evidence:* per lemma pack, recognition (meaning pick, listening) and typed recall of the form on 2 different days; no productive use required; feed: proving cards serve both.
- **Sources:** *Map row source:* CEFR; AP30 [V] [V-doc `docs/curriculum/kea.md`, A2 table]. *Tags carried in this entry:* [V-doc AP30 ex 30-118]; [I].

### `health-vocab`
- **Form:** *Scope:* illness, pain, health centre, medicine [V-doc AP30 ex 30-138, 30-96, 30-120]. *Size:* ~50. *Frequency band:* A2 band, ranks 1,001–2,000 of the folded list (`frequency/kea.md`, Targets and bands); band lemmas no theme claims go to `daily-routine-vocab` (review B7).
- **Use:** *Map row:* Illness, pain, the health centre and medicine.
- **Pitfalls:** No pitfall specific to this field was recorded by the author or the two reviewers. Traps that apply to every Kriolu word field: Portuguese-cognate forms that differ in shape or meaning (`false-friends`), the optional Portuguese-leaning feminine *-a* (accepted, never required) and Portuguese-style spellings in typed answers (folded by the grader, `typing-alupec-accents`) [I].
- **Teach and prove:** doctor scene; links to `experiencer-expressions` at B1. *Mastery evidence:* per lemma pack, recognition (meaning pick, listening) and typed recall of the form on 2 different days; no productive use required; feed: proving cards serve both.
- **Sources:** *Map row source:* CEFR; AP30 [V] [V-doc `docs/curriculum/kea.md`, A2 table]. *Tags carried in this entry:* [V-doc AP30 ex 30-138, 30-96, 30-120]; [I].

### `daily-routine-vocab`
- **Form:** *Scope:* waking, work, meals, fetching water, school, evenings. *Size:* ~50. *Frequency band:* A2 band, ranks 1,001–2,000 of the folded list (`frequency/kea.md`, Targets and bands); this concept also owns the residual band lemmas of its level as rank-band packs (review B7).
- **Use:** *Map row:* Waking, work, meals, fetching water, school and evenings.
- **Pitfalls:** No pitfall specific to this field was recorded by the author or the two reviewers. Traps that apply to every Kriolu word field: Portuguese-cognate forms that differ in shape or meaning (`false-friends`), the optional Portuguese-leaning feminine *-a* (accepted, never required) and Portuguese-style spellings in typed answers (folded by the grader, `typing-alupec-accents`) [I].
- **Teach and prove:** routine narration with *ta*; habits vs today with *sa ta*. *Mastery evidence:* per lemma pack, recognition (meaning pick, listening) and typed recall of the form on 2 different days; no productive use required; feed: proving cards serve both.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, A2 table]. *Tags carried in this entry:* [I].

### `leisure-sports-vocab`
- **Form:** *Scope:* football, music, dance, beach, festivals. *Size:* ~50. *Frequency band:* A2 band, ranks 1,001–2,000 of the folded list (`frequency/kea.md`, Targets and bands); band lemmas no theme claims go to `daily-routine-vocab` (review B7).
- **Use:** *Map row:* Football, music, dance, the beach and festivals.
- **Pitfalls:** No pitfall specific to this field was recorded by the author or the two reviewers. Traps that apply to every Kriolu word field: Portuguese-cognate forms that differ in shape or meaning (`false-friends`), the optional Portuguese-leaning feminine *-a* (accepted, never required) and Portuguese-style spellings in typed answers (folded by the grader, `typing-alupec-accents`) [I].
- **Teach and prove:** likes and invitations; music clips from the feed. *Mastery evidence:* per lemma pack, recognition (meaning pick, listening) and typed recall of the form on 2 different days; no productive use required; feed: proving cards serve both.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/kea.md`, A2 table]. *Tags carried in this entry:* [I].

### `describing-people`
- **Form:** *Scope:* appearance and character [V-doc AP30 ex 30-30]. *Size:* ~60. *Frequency band:* A2 band, ranks 1,001–2,000 of the folded list (`frequency/kea.md`, Targets and bands); band lemmas no theme claims go to `daily-routine-vocab` (review B7).
- **Use:** *Map row:* Appearance and character.
- **Pitfalls:** No pitfall specific to this field was recorded by the author or the two reviewers. Traps that apply to every Kriolu word field: Portuguese-cognate forms that differ in shape or meaning (`false-friends`), the optional Portuguese-leaning feminine *-a* (accepted, never required) and Portuguese-style spellings in typed answers (folded by the grader, `typing-alupec-accents`) [I].
- **Teach and prove:** describe a person; sensitivity note: no colourism or body-shaming items *(judgement)*. *Mastery evidence:* per lemma pack, recognition (meaning pick, listening) and typed recall of the form on 2 different days; no productive use required; feed: proving cards serve both.
- **Sources:** *Map row source:* CEFR; AP30 [V] [V-doc `docs/curriculum/kea.md`, A2 table]. *Tags carried in this entry:* [V-doc AP30 ex 30-30]; [I].

### `feelings-vocab`
- **Form:** *Scope:* feelings with `copula-sta`; *sodadi* [I] as a culture key word. *Size:* ~40. *Frequency band:* A2 band, ranks 1,001–2,000 of the folded list (`frequency/kea.md`, Targets and bands); band lemmas no theme claims go to `daily-routine-vocab` (review B7).
- **Use:** *Map row:* Feelings and moods, including the longing of sodadi.
- **Pitfalls:** No pitfall specific to this field was recorded by the author or the two reviewers. Traps that apply to every Kriolu word field: Portuguese-cognate forms that differ in shape or meaning (`false-friends`), the optional Portuguese-leaning feminine *-a* (accepted, never required) and Portuguese-style spellings in typed answers (folded by the grader, `typing-alupec-accents`) [I].
- **Teach and prove:** how-are-you exchanges; song excerpts (lyrics counted, not reproduced). *Mastery evidence:* per lemma pack, recognition (meaning pick, listening) and typed recall of the form on 2 different days; no productive use required; feed: proving cards serve both.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/kea.md`, A2 table]. *Tags carried in this entry:* [I].

### `nature-and-animals-vocab`
- **Form:** *Scope:* islands, sea, mountains, drought, farm animals [V-doc AP30 examples]. *Size:* ~60. *Frequency band:* A2 band, ranks 1,001–2,000 of the folded list (`frequency/kea.md`, Targets and bands); band lemmas no theme claims go to `daily-routine-vocab` (review B7).
- **Use:** *Map row:* Islands, sea, mountains, drought and farm animals.
- **Pitfalls:** No pitfall specific to this field was recorded by the author or the two reviewers. Traps that apply to every Kriolu word field: Portuguese-cognate forms that differ in shape or meaning (`false-friends`), the optional Portuguese-leaning feminine *-a* (accepted, never required) and Portuguese-style spellings in typed answers (folded by the grader, `typing-alupec-accents`) [I].
- **Teach and prove:** picture recall; folk-tale animals prepare `proverbs-and-references`. *Mastery evidence:* per lemma pack, recognition (meaning pick, listening) and typed recall of the form on 2 different days; no productive use required; feed: proving cards serve both.
- **Sources:** *Map row source:* CEFR; AP30 [V] [V-doc `docs/curriculum/kea.md`, A2 table]. *Tags carried in this entry:* [V-doc AP30 examples]; [I].

### `stress-kea`
- **Form:** *Contrast:* stressed syllable placement; open vs closed vowel distinguishing words (*sábi* vs *sabe*) [V AP30 F110]. Default rule: vowel-final words stressed on the next-to-last syllable, consonant- or nasal-final words on the last; exceptions carry the accent in careful ALUPEC [I; verify with L12 and the ALUPEC decree text].
- **Use:** *Map row:* Where stress falls (by default the next-to-last syllable in words ending in a vowel, the last in words ending in a consonant or nasal vowel; exceptions carry an accent in careful ALUPEC) and how the accented letters mark it; open and closed vowels can separate words.
- **Pitfalls:** No pitfall specific to this point was recorded in the interim block; the per-native-language hard contrasts are in `docs/curriculum/phonology/kea.md` (Concept notes) [I]. *Hard for (by native language, from the interim pronunciation notes, [I]):* fr: *u* [u] vs French [y]; tx and dj; stress is lexical and often next-to-last (vowel-final words), unlike French phrase-final stress; nasal vowels close but not identical.
- **Teach and prove:** *Scoring:* transcript-only now; stress placement via alignment later (`phonology/kea.md`). *Pairs:* stress-shift pairs and open/closed pairs from the v0 list [I: to be drawn and native-checked]. *Mastery evidence:* outside level-up (D8): practice only. Say it writes no proof (`FeedProving`), so nothing is certified until phoneme scoring exists; listening discrimination items may be served as practice.
- **Sources:** *Map row source:* AP30 [V]; stress rule [I] (verify with L12) [V-doc `docs/curriculum/kea.md`, A2 table]. *Tags carried in this entry:* [V AP30 F110]; [I; verify with L12 and the ALUPEC decree text]; [I]; [I: to be drawn and native-checked].

### `connected-speech-kea`
- **Form:** *Contrast:* contractions *k'el, p'el, k'ál*; clitics fused to verbs [V-doc AP30 ex 30-113, 30-192, 30-109].
- **Use:** *Map row:* Contractions heard everywhere: ki el becomes k'el, pa el becomes p'el, ka ál becomes k'ál, and clitics attach to verbs.
- **Pitfalls:** No pitfall specific to this point was recorded in the interim block; the per-native-language hard contrasts are in `docs/curriculum/phonology/kea.md` (Concept notes) [I].
- **Teach and prove:** *Scoring:* listening recognition only (dictation with contractions expanded or kept, both accepted). slow vs natural speed clip pairs. *Mastery evidence:* outside level-up (D8): practice only. Say it writes no proof (`FeedProving`), so nothing is certified until phoneme scoring exists; listening discrimination items may be served as practice.
- **Sources:** *Map row source:* AP30 [V] [V-doc `docs/curriculum/kea.md`, A2 table]. *Tags carried in this entry:* [V-doc AP30 ex 30-113, 30-192, 30-109]; [I].

### `everyday-connectors`
- **Form:** *Frame:* *y, más/ma, pamodi, nton* as labels [V-doc].
- **Use:** *Situation:* joining simple sentences in messages and talk. *Register boundary:* *mas* vs *más*: spelling of "but" vs "more" varies in chat [V computed FineWeb-2 head, `frequency/kea.md`]; never penalised.
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** sentence joining; mastery = 3 connectors used in a short text. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, A2 table]. *Tags carried in this entry:* [V-doc]; [V computed FineWeb-2 head, `frequency/kea.md`]; [I].

### `invitations-and-arrangements`
- **Form:** *Frame:* question + `future-time-reference-kea` + `hortative-nu-kea`.
- **Use:** *Situation:* inviting, accepting, refusing, arranging time and place. *Register boundary:* polite refusals to elders [I].
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** chat and voice role-play. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, A2 table]. *Tags carried in this entry:* [I].

### `online-transactions`
- **Form:** *Frame:* Kriolu chat around Portuguese forms.
- **Use:** *Situation:* top-ups, bookings, online purchases (interfaces in Portuguese). *Register boundary:* none.
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** complete a booking with a Kriolu chat explanation. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/kea.md`, A2 table]. *Tags carried in this entry:* [I].

### `relaying-the-main-point`
- **Form:** *Frame:* who, what, when.
- **Use:** *Situation:* passing on a notice or voice message. *Register boundary:* none.
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** mediation from short Portuguese or Kriolu messages. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, A2 table]. *Tags carried in this entry:* [I].

### `group-task-language`
- **Form:** *Frame:* asking what others think, suggesting with *pode* and `hortative-nu-kea`; the opinion frame "opinion verb + *ma*" as a recognition chunk before `complement-ma` (B1) [V AP30 F95].
- **Use:** *Situation:* simple shared task. *Register boundary:* suggestions to elders through *nhu/nha* + *pode*, not bare *nu* + verb [I; verify].
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** pair tasks with Kiri as a Text scene. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, A2 table]. *Tags carried in this entry:* [V AP30 F95]; [I; verify]; [I].

### `polite-requests`
- **Form:** *Frame:* *nhu/nha* + *pode* + verb; please and thanks formulas [I; verify].
- **Use:** *Situation:* asking for things and help. *Register boundary:* *bu* + bare imperative to an older stranger is rude [I]. Typical errors: *nhu* or *bu* + noun for 'your' to an elder (needs noun + *di nho/di nha* [V AP30 F37]); object *-bu* to an elder (needs *-nho/-nha* [V AP30 F59]).
- **Pitfalls:** No pitfall specific to this register point was recorded by the author or the two reviewers. Traps that apply to every Kriolu register point: treating Kriolu as broken Portuguese, *bu* to an elder (`polite-address-nhu-nha`), and switching to Portuguese in a setting that expects Kriolu, which can sound distant [I].
- **Teach and prove:** request scenes graded for address choice. Mastery: polite form in 90% of requests to elders. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene. *Blocked:* no authored items until the verification task (`reviews/kea.md` log row O1; map judgement call 17), so the concept is out of level certification until then.
- **Sources:** *Map row source:* [I] (verify formulas) [V-doc `docs/curriculum/kea.md`, A2 table]. *Tags carried in this entry:* [I; verify]; [I]; [V AP30 F37]; [V AP30 F59].

### `informal-messages`
- **Form:** *Map row:* Chat style: dropped vowels, k for ki, n for N, numbers for words and mixed spellings, read and written; forms *pam, k, n* [V computed FW2 chat samples]
- **Use:** *Situation:* chat style: dropped vowels, *k* for *ki*, *n* for *N*, mixed spellings [V-doc FineWeb-2 samples]. *Register boundary:* fine with peers; not in messages to officials. Comment sections contain strong language from the start: rude words met in chat are glossed for recognition with a force label, never taught for production (full treatment `strong-language-awareness`, C1) *(judgement)*.
- **Pitfalls:** No pitfall specific to this register point was recorded by the author or the two reviewers. Traps that apply to every Kriolu register point: treating Kriolu as broken Portuguese, *bu* to an elder (`polite-address-nhu-nha`), and switching to Portuguese in a setting that expects Kriolu, which can sound distant [I].
- **Teach and prove:** read chat threads; write one; spelling folded by the grader. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* FW2 [V computed]; [I] [V-doc `docs/curriculum/kea.md`, A2 table]. *Tags carried in this entry:* [V computed FW2 chat samples]; [V-doc FineWeb-2 samples]; [I].

### `titles-and-kin-address`
- **Form:** *Map row:* nhu and nha as titles before names and roles, tia and tiu for elders, and the older nhára heard in the interior; forms *nhu pádri, Nhu Lobu* [V AP30 ex 30-46, 30-143]; *nhára* [V AP30 language description]
- **Use:** *Situation:* *nhu/nha* before names and roles; *tia/tiu* for elders; older *nhára* [V-doc AP30]. *Register boundary:* current use in town and diaspora unverified (map judgement call 7).
- **Pitfalls:** No pitfall specific to this register point was recorded by the author or the two reviewers. Traps that apply to every Kriolu register point: treating Kriolu as broken Portuguese, *bu* to an elder (`polite-address-nhu-nha`), and switching to Portuguese in a setting that expects Kriolu, which can sound distant [I].
- **Teach and prove:** address-choice items in scenes. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene. ### B1
- **Sources:** *Map row source:* AP30 [V] [V-doc `docs/curriculum/kea.md`, A2 table]. *Tags carried in this entry:* [V AP30 ex 30-46, 30-143]; [V AP30 language description]; [V-doc AP30]; [I].

## B1

### `relative-clauses-ki`
- **Form:** noun + *ki* + clause; gap for subjects and usually objects; optional resumptive pronoun [V-doc AP30 F92–F93].
- **Use:** identifying people and things.
- **Pitfalls:** pt: *que/quem/onde* split (accepted spelling *ke/que*); en: "who/which" split.
- **Teach and prove:** joining two facts; reading items. Subject relatives with *ki* already appear as recognition in A2 reading items (map A2 placement note). Mastery 75%. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 F92, F93 [V] [V-doc `docs/curriculum/kea.md`, B1 table]. *Tags carried in this entry:* [V-doc AP30 F92–F93].

### `complement-ma`
- **Form:** *ma* (variants *kuma, kumâ*) after verbs of saying, thinking and perception; *ki* elsewhere [V AP30 F95; V-doc F96]. Met as an A2 recognition chunk ("opinion verb + *ma*") in `group-task-language` and `invitations-and-arrangements`.
- **Use:** reported content and opinions; very frequent.
- **Pitfalls:** pt, es, fr: *que* (accepted as Portuguese-leaning, flagged once); all: *ma* read as "but" or "more". *Contrast:* pt-BR (map contrast notes): `complement-ma`: *ma* for "that" after say/think, where Portuguese uses *que*.
- **Teach and prove:** opinion and report tasks; disambiguation of *ma* in listening. Mastery 80%. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 F95, F96 [V] [V-doc `docs/curriculum/kea.md`, B1 table]. *Tags carried in this entry:* [V AP30 F95; V-doc F96].

### `purpose-clauses-pa`
- **Form:** *pa* + verb; *pa* + new subject + verb [V-doc AP30 F97–F98].
- **Use:** in order to; want someone to.
- **Pitfalls:** pt: subjunctive sought; en: "to" infinitive with a new subject.
- **Teach and prove:** plans and requests; mastery 75%. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 F97, F98 [V] [V-doc `docs/curriculum/kea.md`, B1 table]. *Tags carried in this entry:* [V-doc AP30 F97–F98].

### `si-clauses-kea`
- **Form:** *si* + *ta* (real); *si* + *éra* or *-ba* (unreal, developed at B2) [V-doc AP30 ex 30-116].
- **Use:** conditions and promises.
- **Pitfalls:** pt: future subjunctive; en: "will" in the if-clause.
- **Teach and prove:** real conditions only at B1; unreal recognised. Mastery 75%. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 ex 30-116 [V] [V-doc `docs/curriculum/kea.md`, B1 table]. *Tags carried in this entry:* [V-doc AP30 ex 30-116].

### `passive-du`
- **Form:** verb + *-du*; past *-da* [V-doc AP30 F90].
- **Use:** agentless passive in news and notices.
- **Pitfalls:** pt: *ser* + participle (accepted, Portuguese-leaning); all: adding an agent with *pa*.
- **Teach and prove:** reading-first (news headlines retold), then a typed gap that puts *-du* on the verb of a retold headline (authored item), so the concept can be proven at B1; freer production from B2. Target: recognition 85%, typed *-du* 75%. *Mastery evidence:* recognition (read a *-du* headline) and typed recall (put *-du* on the verb of a retold headline) on 2 different days; the typed *-du* item is also the productive use; feed: proving cards.
- **Sources:** *Map row source:* AP30 F90 [V] [V-doc `docs/curriculum/kea.md`, B1 table]. *Tags carried in this entry:* [V-doc AP30 F90].

### `focus-cleft-kea`
- **Form:** (*ê*) + focused phrase + *ki* [V-doc AP30 F104].
- **Use:** contrast and correction; question words use the same *ki*.
- **Pitfalls:** en: stress only; pt: *é que* positive transfer.
- **Teach and prove:** correction dialogues; mastery 70%. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 F104 [V] [V-doc `docs/curriculum/kea.md`, B1 table]. *Tags carried in this entry:* [V-doc AP30 F104].

### `reported-speech-kea`
- **Form:** *fla ma*; *purgunta si*; pronoun shifts [V-doc AP30].
- **Use:** retelling, mediation between relatives.
- **Pitfalls:** pt: *disse que*; all: not shifting pronouns.
- **Teach and prove:** relay tasks (`informal-go-between`). Mastery 75%. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 [V] [V-doc `docs/curriculum/kea.md`, B1 table]. *Tags carried in this entry:* [V-doc AP30].

### `verb-chains-kea`
- **Form:** verbs in sequence for one event; aspect can change inside the chain [V-doc AP30 F53, F85].
- **Use:** motion + action, take + put.
- **Pitfalls:** pt, en: inserting "and" or "to" (accepted but unnatural).
- **Teach and prove:** recognition in stories first; production of 3–4 common chains. Mastery 70%. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 F53, F85 [V] [V-doc `docs/curriculum/kea.md`, B1 table]. *Tags carried in this entry:* [V-doc AP30 F53, F85].

### `indefinites-kea`
- **Form:** *algen, algun kusa, tudu algen*; *ningen, nada* with *ka* [V-doc AP30 F21].
- **Use:** someone, something, everyone, generic "one".
- **Pitfalls:** pt: *alguém/alguma coisa* (spelling variants accepted).
- **Teach and prove:** general statements; mastery 75%. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 F21 [V] [V-doc `docs/curriculum/kea.md`, B1 table]. *Tags carried in this entry:* [V-doc AP30 F21].

### `experiencer-expressions`
- **Form:** *ten médu*, *sta ku médu*, *ten dór di kabésa*, *gosta di* [V-doc AP30 F66–F68].
- **Use:** fear, pain, liking; body part can be subject.
- **Pitfalls:** en: "I am afraid" translated with *ê*.
- **Teach and prove:** health and feelings scenes; mastery 75%. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 F66, F67, F68 [V] [V-doc `docs/curriculum/kea.md`, B1 table]. *Tags carried in this entry:* [V-doc AP30 F66–F68].

### `frequency-and-adverbs`
- **Form:** *txeu bes, sénpri, inda* and positions [V-doc AP30 F11].
- **Use:** often, always, still/yet.
- **Pitfalls:** pt: *muitas vezes*; all: position errors.
- **Teach and prove:** routine descriptions; mastery 75%. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 F11 [V] [V-doc `docs/curriculum/kea.md`, B1 table]. *Tags carried in this entry:* [V-doc AP30 F11].

### `necessity-and-possibility-kea`
- **Form:** *meste, ten ki, debe, talvês* + bare verb [*ten ki* V-doc; *debe* [V-att APiCS AP30 examples.csv ex 30-163, https://raw.githubusercontent.com/cldf-datasets/apics/master/cldf/examples.csv, read 2026-12-09], where AP30 translates it 'must be'; *meste, talvês* I; verify] *(added 9 Dec 2026)*.
- **Use:** need, obligation, advice, possibility; *debe* is Portuguese-leaning.
- **Pitfalls:** pt: *precisar de* calque; en: "must" vs "have to" distinction imported.
- **Teach and prove:** advice and problem-solving tasks; mastery 75%; content waits for verified forms. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use. *Blocked:* no authored items until the verification task (`reviews/kea.md` log row O1; map judgement call 17), so the concept is out of level certification until then.
- **Sources:** *Map row source:* [I] [V-doc `docs/curriculum/kea.md`, B1 table].

### `causatives-and-labile-verbs-kea`
- **Form:** *faze* + verb (make) [I; verify], *dexa* + verb (let) [V-att APiCS AP30 examples.csv ex 30-40, 30-48, https://raw.githubusercontent.com/cldf-datasets/apics/master/cldf/examples.csv, read 2026-12-09]; verbs used with and without an object *(added 9 Dec 2026)*.
- **Use:** causing and allowing; "the door opened" vs "I opened the door" with one verb [I].
- **Pitfalls:** pt: reflexive *se* (flagged as Portuguese-leaning *(judgement)*); en: "get someone to".
- **Teach and prove:** recognition in stories; production of make and let. Mastery 70%. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use. *Blocked:* no authored items until the verification task (`reviews/kea.md` log row O1; map judgement call 17), so the concept is out of level certification until then.
- **Sources:** *Map row source:* [I] (verify with L12, AP30 valency features) [V-doc `docs/curriculum/kea.md`, B1 table]. *Tags carried in this entry:* [I; verify]; [I].

### `work-and-study-vocab`
- **Form:** *Scope:* jobs, school, university, exams, work abroad [V-doc AP30 ex 30-101]. *Size:* ~80; ranks 2,001–3,000. *Frequency band:* B1 band, ranks 2,001–3,000 of the folded list (`frequency/kea.md`, Targets and bands); this concept also owns the residual band lemmas of its level as rank-band packs (review B7).
- **Use:** *Map row:* Jobs, school, university, exams and working abroad.
- **Pitfalls:** No pitfall specific to this field was recorded by the author or the two reviewers. Traps that apply to every Kriolu word field: Portuguese-cognate forms that differ in shape or meaning (`false-friends`), the optional Portuguese-leaning feminine *-a* (accepted, never required) and Portuguese-style spellings in typed answers (folded by the grader, `typing-alupec-accents`) [I].
- **Teach and prove:** CV-style talk; interviews from the feed. *Mastery evidence:* per lemma pack, recognition (meaning pick, listening) and typed recall of the form on 2 different days; no productive use required; feed: proving cards serve both.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, B1 table]. *Tags carried in this entry:* [V-doc AP30 ex 30-101]; [I].

### `technology-internet-vocab`
- **Form:** *Scope:* phones, apps, posts, calls abroad; Portuguese and English loans. *Size:* ~60. *Entry data:* loan source; accepted spellings. *Frequency band:* B1 band, ranks 2,001–3,000 of the folded list (`frequency/kea.md`, Targets and bands); band lemmas no theme claims go to `work-and-study-vocab` (review B7).
- **Use:** *Map row:* Phones, apps, posts and calls abroad; mostly Portuguese and English loans.
- **Pitfalls:** No pitfall specific to this field was recorded by the author or the two reviewers. Traps that apply to every Kriolu word field: Portuguese-cognate forms that differ in shape or meaning (`false-friends`), the optional Portuguese-leaning feminine *-a* (accepted, never required) and Portuguese-style spellings in typed answers (folded by the grader, `typing-alupec-accents`) [I].
- **Teach and prove:** online tasks. *Mastery evidence:* per lemma pack, recognition (meaning pick, listening) and typed recall of the form on 2 different days; no productive use required; feed: proving cards serve both.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/kea.md`, B1 table]. *Tags carried in this entry:* [I].

### `housing-vocab`
- **Form:** *Scope:* renting, building over years with remittances, rooms. *Size:* ~50. *Frequency band:* B1 band, ranks 2,001–3,000 of the folded list (`frequency/kea.md`, Targets and bands); band lemmas no theme claims go to `work-and-study-vocab` (review B7).
- **Use:** *Map row:* Renting, building a house over years with money from abroad, and rooms.
- **Pitfalls:** No pitfall specific to this field was recorded by the author or the two reviewers. Traps that apply to every Kriolu word field: Portuguese-cognate forms that differ in shape or meaning (`false-friends`), the optional Portuguese-leaning feminine *-a* (accepted, never required) and Portuguese-style spellings in typed answers (folded by the grader, `typing-alupec-accents`) [I].
- **Teach and prove:** describe and compare housing. *Mastery evidence:* per lemma pack, recognition (meaning pick, listening) and typed recall of the form on 2 different days; no productive use required; feed: proving cards serve both.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/kea.md`, B1 table]. *Tags carried in this entry:* [I].

### `everyday-admin-vocab`
- **Form:** *Scope:* documents, offices, appointments; forms are in Portuguese. *Size:* ~50. *Frequency band:* B1 band, ranks 2,001–3,000 of the folded list (`frequency/kea.md`, Targets and bands); band lemmas no theme claims go to `work-and-study-vocab` (review B7).
- **Use:** *Map row:* Documents, offices, appointments and forms, which are in Portuguese.
- **Pitfalls:** No pitfall specific to this field was recorded by the author or the two reviewers. Traps that apply to every Kriolu word field: Portuguese-cognate forms that differ in shape or meaning (`false-friends`), the optional Portuguese-leaning feminine *-a* (accepted, never required) and Portuguese-style spellings in typed answers (folded by the grader, `typing-alupec-accents`) [I].
- **Teach and prove:** mediation: explain a Portuguese form in Kriolu. *Mastery evidence:* per lemma pack, recognition (meaning pick, listening) and typed recall of the form on 2 different days; no productive use required; feed: proving cards serve both.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, B1 table]. *Tags carried in this entry:* [I].

### `false-friends`
- **Form:** *Scope:* words that look Portuguese, French or English but differ (*kása* "house" and "marry") [V-doc AP30 F37], keyed by native language. *Size:* ~60 entries per native language. *Scope includes taboo look-alikes:* words harmless in pt, es or fr but vulgar or offensive in Kriolu, and the reverse, recognition only, force ratings from written sources [I; verify]. *Frequency band:* B1 band, ranks 2,001–3,000 of the folded list (`frequency/kea.md`, Targets and bands); band lemmas no theme claims go to `work-and-study-vocab` (review B7).
- **Use:** *Map row:* Words that look Portuguese, French or English but mean something else (kása is also 'marry'), keyed to the learner's native language, including words harmless in Portuguese, Spanish or French but rude in Kriolu and the reverse (recognition).
- **Pitfalls:** es (map contrast notes): `everyday-vocab`, `false-friends`: much vocabulary is recognisable through Portuguese–Spanish cognates, with shifted forms. pt-BR (map contrast notes): `false-friends`: many shifted meanings (*kása* also "marry", *sábi* "nice"), and European Portuguese loans unfamiliar to Brazilians.
- **Teach and prove:** contrast cards; pt learners first. *Mastery evidence:* per lemma pack, recognition (meaning pick, listening) and typed recall of the form on 2 different days; no productive use required; feed: proving cards serve both.
- **Sources:** *Map row source:* AP30 [V]; others [I] [V-doc `docs/curriculum/kea.md`, B1 table]. *Tags carried in this entry:* [V-doc AP30 F37]; [I; verify].

### `diaspora-and-emigration-vocab`
- **Form:** *Scope:* emigration, return, remittances, packages, diaspora places (*Mérka*) [V-doc FineWeb-2 sample]. *Size:* ~50. *Frequency band:* B1 band, ranks 2,001–3,000 of the folded list (`frequency/kea.md`, Targets and bands); band lemmas no theme claims go to `work-and-study-vocab` (review B7).
- **Use:** *Map row:* Emigration, return, remittances, packages from abroad and the places of the diaspora (Merka for the United States, Lisbon, Rotterdam, Paris).
- **Pitfalls:** No pitfall specific to this field was recorded by the author or the two reviewers. Traps that apply to every Kriolu word field: Portuguese-cognate forms that differ in shape or meaning (`false-friends`), the optional Portuguese-leaning feminine *-a* (accepted, never required) and Portuguese-style spellings in typed answers (folded by the grader, `typing-alupec-accents`) [I].
- **Teach and prove:** diaspora vlogs; heritage learners' own stories. *Mastery evidence:* per lemma pack, recognition (meaning pick, listening) and typed recall of the form on 2 different days; no productive use required; feed: proving cards serve both.
- **Sources:** *Map row source:* FW2 [V computed]; [I] [V-doc `docs/curriculum/kea.md`, B1 table]. *Tags carried in this entry:* [V-doc FineWeb-2 sample]; [I].

### `festivals-and-religion-vocab-kea`
- **Form:** *Scope:* Catholic practice, saints' days and June festivals, *tabanka*, baptism, weddings, wakes and mourning (*nojo* [I]) *(added 9 Dec 2026)*. *Size:* ~50. *Entry data:* form, island where the custom is strongest [I]. *Frequency band:* B1 band, ranks 2,001–3,000 of the folded list (`frequency/kea.md`, Targets and bands); band lemmas no theme claims go to `work-and-study-vocab` (review B7).
- **Use:** *Map row:* Religion and festivals: Catholic practice, saints' days and the June festivals, tabanka, baptism, weddings, wakes and mourning customs (added 9 Dec 2026).
- **Pitfalls:** No pitfall specific to this field was recorded by the author or the two reviewers. Traps that apply to every Kriolu word field: Portuguese-cognate forms that differ in shape or meaning (`false-friends`), the optional Portuguese-leaning feminine *-a* (accepted, never required) and Portuguese-style spellings in typed answers (folded by the grader, `typing-alupec-accents`) [I].
- **Teach and prove:** festival clips; culture notes need reviewer framing (`reviews/kea.md` owner rows). *Mastery evidence:* per lemma pack, recognition (meaning pick, listening) and typed recall of the form on 2 different days; no productive use required; feed: proving cards serve both. *Blocked:* no authored items until the verification task (`reviews/kea.md` log row O1; map judgement call 17), so the concept is out of level certification until then.
- **Sources:** *Map row source:* [I] [V-doc `docs/curriculum/kea.md`, B1 table]. *Tags carried in this entry:* [I].

### `final-vowels-and-rhythm`
- **Form:** *Contrast:* Santiago keeps unstressed final vowels; northern varieties drop them [V-doc AP30, AP32].
- **Use:** *Map row:* Santiago speech keeps unstressed final vowels and has its own rhythm, against the vowel-dropping northern varieties.
- **Pitfalls:** No pitfall specific to this point was recorded in the interim block; the per-native-language hard contrasts are in `docs/curriculum/phonology/kea.md` (Concept notes) [I]. *Hard for (by native language, from the interim pronunciation notes, [I]):* pt-BR: Kriolu final *-u, -i* are full vowels in Santiago; *t, d* before *i* stay [t d] (no Brazilian [tʃ dʒ]), while *tx, dj* are palatal plosives [c ɟ] in AP30's analysis of Santiago and affricates only in São Vicente [V APiCS AP30 F139, F140, F145, F146, AP32 F139, F140, apics-online.info/contributions/30 and /32, read 2026-12-09]; *x* is always [ʃ]; Portuguese spelling habits (*c, ç, qu, h*, and *lh* where Santiago has *dj*, as in *fidju* [V AP30 ex 30-213]; *lh* itself is an ALUPEC letter).
- **Teach and prove:** *Scoring:* listening identification of variety; no production scoring. paired clips Santiago vs São Vicente. *Mastery evidence:* outside level-up (D8): practice only. Say it writes no proof (`FeedProving`), so nothing is certified until phoneme scoring exists; listening discrimination items may be served as practice.
- **Sources:** *Map row source:* AP30, AP32 [V]; rhythm [I] [V-doc `docs/curriculum/kea.md`, B1 table]. *Tags carried in this entry:* [V-doc AP30, AP32]; [I].

### `sao-vicente-sounds`
- **Form:** *Contrast:* vowel deletion, complex codas, no prenasals [V-doc AP32 F119, F129]. **Recognition only.**
- **Use:** *Map row:* Unstressed vowels dropped, complex final consonant clusters and no prenasalised onsets in São Vicente speech. Recognition only..
- **Pitfalls:** No pitfall specific to this point was recorded in the interim block; the per-native-language hard contrasts are in `docs/curriculum/phonology/kea.md` (Concept notes) [I].
- **Teach and prove:** *Scoring:* never scored; SV realisations accepted in learner speech. identify the variety; dictation with SV forms accepted. *Mastery evidence:* outside level-up (D8): practice only. Say it writes no proof (`FeedProving`), so nothing is certified until phoneme scoring exists; listening discrimination items may be served as practice. Recognition only.
- **Sources:** *Map row source:* AP32 F119, F129 [V] [V-doc `docs/curriculum/kea.md`, B1 table]. *Tags carried in this entry:* [V-doc AP32 F119, F129]; [I].

### `spoken-fillers`
- **Form:** *Frame:* *bon, nton* as labels [V-doc AP30].
- **Use:** *Situation:* hesitation, back-channel. *Register boundary:* informal speech.
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** spot fillers in clips; use two in a recorded answer. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, B1 table]. *Tags carried in this entry:* [V-doc AP30]; [I].

### `idioms`
- **Form:** *Map row:* Frequent fixed expressions, many built on body parts (water of the eye for tears); forms *águ di odju* [V AP30 F111]
- **Use:** *Situation:* frequent fixed expressions, many body-based (*águ di odju*) [V-doc AP30 F111].
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** meaning-matching from clips; production at C1 (`idiomatic-fluency`). *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR; AP30 F111 [V] [V-doc `docs/curriculum/kea.md`, B1 table]. *Tags carried in this entry:* [V AP30 F111]; [V-doc AP30 F111]; [I].

### `sequencing-a-story`
- **Form:** *Frame:* bare verb for events, *-ba* for background, time words.
- **Use:** *Situation:* telling what happened.
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** retell a folk-tale clip; mastery = coherent 6-event retelling. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR; AP30 examples from da Silva 1987 [V] [V-doc `docs/curriculum/kea.md`, B1 table]. *Tags carried in this entry:* [I].

### `expressing-opinion`
- **Form:** *Frame:* opinion verb + *ma* [V-doc AP30 ex 30-40].
- **Use:** *Situation:* giving and asking opinions. *Register boundary:* soften with elders (`polite-disagreement` at B2).
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** comment on a clip. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, B1 table]. *Tags carried in this entry:* [V-doc AP30 ex 30-40]; [I].

### `cause-and-consequence`
- **Form:** *Frame:* *pamodi, pamô* (because), *nton* (so) [V-doc AP30].
- **Use:** *Map row:* Because, since, so and that is why.
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** explain reasons in a short text. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, B1 table]. *Tags carried in this entry:* [V-doc AP30]; [I].

### `complaints-and-problems`
- **Form:** *Frame:* polite address + problem + request.
- **Use:** *Situation:* shop, landlord, service. *Register boundary:* politeness to elders even when complaining [I].
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** complaint role-play. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, B1 table]. *Tags carried in this entry:* [I].

### `hopes-plans-ambitions`
- **Form:** *Frame:* `future-time-reference-kea`, `purpose-clauses-pa`, *kre*.
- **Use:** *Situation:* emigration, return, studies.
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** short talk on plans. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, B1 table]. *Tags carried in this entry:* [I].

### `online-comments-and-replies`
- **Form:** *Map row:* Commenting on posts and videos and replying, and asking for clarification online; no forms listed
- **Use:** *Situation:* comments under clips and posts; asking for clarification. *Register boundary:* chat spelling accepted.
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** reply threads. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, B1 table]. *Tags carried in this entry:* [I].

### `summarising-a-short-text`
- **Form:** *Map row:* Summarising a short article or message in Kriolu, including one read in Portuguese or English; no forms listed
- **Use:** *Situation:* a short article or message in Kriolu, Portuguese or English summarised in Kriolu.
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** mediation cards; graded on content and Kriolu grammar markers. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, B1 table]. *Tags carried in this entry:* [I].

### `checking-understanding`
- **Form:** *Frame:* question words + tags (`yes-no-answers-and-tags-kea`).
- **Use:** *Situation:* repeating back, confirming a detail. *Register boundary:* confirming with *nhu/nha* to elders; tags with peers.
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** a Talk/Text scene with Kiri in which the learner must confirm a time, price or place before acting (graded by `SceneJudge`). *Mastery evidence:* recognition (pick the confirming question or tag for a situation) and typed recall of the frame on 2 different days; productive evidence from the Talk/Text confirmation scene (`SceneJudge`); feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, B1 table]. *Tags carried in this entry:* [I].

### `informal-go-between`
- **Form:** *Frame:* `reported-speech-kea`.
- **Use:** *Situation:* relaying between a grandmother on Santiago and a grandchild abroad. *Register boundary:* polite forms toward the elder.
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** three-party mediation scene. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, B1 table]. *Tags carried in this entry:* [I].

### `formal-register`
- **Form:** *Map row:* The careful, Portuguese-leaning Kriolu of meetings, radio, church and speeches, against everyday speech; recognising both and using the first politely; no forms listed
- **Use:** *Situation:* meetings, radio, church, speeches: careful, Portuguese-leaning Kriolu. *Register boundary:* recognise both; use polite forms.
- **Pitfalls:** No pitfall specific to this register point was recorded by the author or the two reviewers. Traps that apply to every Kriolu register point: treating Kriolu as broken Portuguese, *bu* to an elder (`polite-address-nhu-nha`), and switching to Portuguese in a setting that expects Kriolu, which can sound distant [I].
- **Teach and prove:** classify clips formal vs everyday. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* [I] [V-doc `docs/curriculum/kea.md`, B1 table]. *Tags carried in this entry:* [I].

### `sao-vicente-variety`
- **Form:** SV *ta* present, *tá/táva* past, *ti ta*, *bosê, bzot, uk* [V-doc AP32]. **Recognition only.**
- **Use:** Mindelo and much of the diaspora; never marked wrong in learner production.
- **Pitfalls:** No pitfall specific to this register point was recorded by the author or the two reviewers. Traps that apply to every Kriolu register point: treating Kriolu as broken Portuguese, *bu* to an elder (`polite-address-nhu-nha`), and switching to Portuguese in a setting that expects Kriolu, which can sound distant [I].
- **Teach and prove:** parallel captions Santiago/SV; identify the variety and meaning. *Mastery evidence:* Recognition only: recognition items (listen or read and pick the meaning) on 2 different days; no recall or productive use is asked; feed: recognition proving cards.
- **Sources:** *Map row source:* AP32 [V] [V-doc `docs/curriculum/kea.md`, B1 table]. *Tags carried in this entry:* [V-doc AP32]; [I].

### `portuguese-continuum`
- **Form:** *Map row:* Recognising the Portuguese-influenced end of the continuum heard in town, media and writing (foi, tinha, pode, ser, feminine agreement), accepted in answers; forms *foi, tinha, ser* [V computed FL 166, 76, 192]; acrolect [V AP30 lect 1301]
- **Use:** *Situation:* Portuguese-leaning forms in town, media and writing (*foi, tinha, pode, ser*) [V computed FLEURS counts today, `frequency/kea.md`]. *Register boundary:* accepted in answers; flagged only where a frequent Kriolu form is avoided.
- **Pitfalls:** pt-BR (map contrast notes): `kriolu-and-portuguese`, `portuguese-continuum`, `diglossia-in-practice-kea`: a Portuguese speaker who answers in Portuguese can sound distant or superior; one who mixes Portuguese grammar into Kriolu sounds like an outsider. Content says this plainly and respectfully *(judgement, verify with reviewers)*.
- **Teach and prove:** spot the Portuguese-leaning form; say it the everyday way. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* AP30 [V]; FL [V computed] [V-doc `docs/curriculum/kea.md`, B1 table]. *Tags carried in this entry:* [V computed FL 166, 76, 192]; [V AP30 lect 1301]; [V computed FLEURS counts today, `frequency/kea.md`].

### `diaspora-code-switching`
- **Form:** *Map row:* English insertions in American diaspora speech and French ones in France and Luxembourg, as natural usage; no forms listed
- **Use:** *Situation:* English insertions in US diaspora speech, French in France and Luxembourg [I]. *Register boundary:* natural usage; not an error.
- **Pitfalls:** fr (map contrast notes): `diaspora-code-switching`: French insertions in the speech of the French and Luxembourg diaspora are natural.
- **Teach and prove:** diaspora clip listening once samples exist (`reviews/kea.md` owner rows). *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene. ### B2
- **Sources:** *Map row source:* [I] (sample in the clip pool) [V-doc `docs/curriculum/kea.md`, B1 table]. *Tags carried in this entry:* [I].

## B2

### `modal-al`
- **Form:** *ál* + verb; *k'ál* [V-doc AP30 F43 comment, ex 30-98, 30-109]; first in a stack: *ál* + *sa* + *ta* + verb (+ *-ba*) [V AP30 F43, ex 30-100].
- **Use:** wishes and blessings; strong inference; with *ka* for shouldn't; a conjectural 'surely will' future [I; verify with L12]. Readings to verify (map judgement call 5).
- **Pitfalls:** pt: *há de* or subjunctive sought; all: confusing *ál* with *la*.
- **Teach and prove:** blessings and inference in clips; recognition first. Mastery: 70% correct reading. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 F43 comment [V]; future reading [I] (verify) [V-doc `docs/curriculum/kea.md`, B2 table]. *Tags carried in this entry:* [V-doc AP30 F43 comment, ex 30-98, 30-109]; [V AP30 F43, ex 30-100]; [I; verify with L12].

### `counterfactual-kea`
- **Form:** *éra* and *-ba* in both clauses [V-doc AP30 ex 30-116].
- **Use:** would have, if it had been.
- **Pitfalls:** pt: pluperfect subjunctive; en: tense backshift only in one clause.
- **Teach and prove:** regrets and hypotheticals; mastery 65%. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 ex 30-116 [V] [V-doc `docs/curriculum/kea.md`, B2 table]. *Tags carried in this entry:* [V-doc AP30 ex 30-116].

### `topic-marking-a`
- **Form:** *ami, abo, ael* first, short form repeated; nouns fronted or moved to the end [V-doc AP30 F16].
- **Use:** topic and contrast in conversation.
- **Pitfalls:** all: reading the repeated pronoun as an error.
- **Teach and prove:** conversation clips; production in debates. Mastery 70%. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 F16 comment [V] [V-doc `docs/curriculum/kea.md`, B2 table]. *Tags carried in this entry:* [V-doc AP30 F16].

### `concessive-clauses-kea`
- **Form:** [I; verify with L12] (map judgement call 11).
- **Use:** even if, although, despite.
- **Pitfalls:** pt: *embora* + subjunctive (Portuguese-leaning, accepted).
- **Teach and prove:** no content until forms are verified; then argument texts. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use. *Blocked:* no authored items until the verification task (`reviews/kea.md` log row O1; map judgement call 17), so the concept is out of level certification until then.
- **Sources:** *Map row source:* [I] (verify forms with L12) [V-doc `docs/curriculum/kea.md`, B2 table]. *Tags carried in this entry:* [I; verify with L12].

### `advanced-relatives-kea`
- **Form:** relatives on indirect objects and instruments keep a pronoun; no preposition stranding [V-doc AP30 F93–F94].
- **Use:** *Map row:* Relatives on indirect objects and instruments, which keep a pronoun inside the clause because prepositions cannot be stranded.
- **Pitfalls:** en: stranded prepositions; pt: *com que / a quem*.
- **Teach and prove:** reading-first; writing tasks. Mastery 65%. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 F93, F94 [V] [V-doc `docs/curriculum/kea.md`, B2 table]. *Tags carried in this entry:* [V-doc AP30 F93–F94].

### `ser-and-serba`
- **Form:** *ser* after markers, verbs and prepositions; past *sérba* [V-doc AP30 F54].
- **Use:** *Map row:* The forms of ê after markers, verbs and prepositions (ser) and their past (sérba).
- **Pitfalls:** pt: conjugated *ser*.
- **Teach and prove:** paradigm card plus clips. Mastery 75%. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 F54 [V] [V-doc `docs/curriculum/kea.md`, B2 table]. *Tags carried in this entry:* [V-doc AP30 F54].

### `reference-and-ellipsis-kea`
- **Form:** short pronouns and clitics; *kel* for what was just mentioned; dropped objects in short answers; repeated pronouns [object dropping I; verify] *(added 9 Dec 2026)*.
- **Use:** cohesion across sentences in speech and writing.
- **Pitfalls:** en: repeating full nouns; pt: Portuguese clitic placement.
- **Teach and prove:** "who is *el* here?" reading items; rewrite tasks. Mastery 70%. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* [I] [V-doc `docs/curriculum/kea.md`, B2 table].

### `news-and-media-vocab`
- **Form:** *Scope:* radio, TV, online news; much shared with Portuguese. *Size:* ~100; ranks 3,001–4,500. *Frequency band:* B2 band, ranks 3,001–4,500 of the folded list (`frequency/kea.md`, Targets and bands); this concept also owns the residual band lemmas of its level as rank-band packs (review B7).
- **Use:** *Map row:* Radio, television and online news vocabulary, much of it shared with Portuguese.
- **Pitfalls:** No pitfall specific to this field was recorded by the author or the two reviewers. Traps that apply to every Kriolu word field: Portuguese-cognate forms that differ in shape or meaning (`false-friends`), the optional Portuguese-leaning feminine *-a* (accepted, never required) and Portuguese-style spellings in typed answers (folded by the grader, `typing-alupec-accents`) [I].
- **Teach and prove:** retold Portuguese news in Kriolu (content-sources plan). *Mastery evidence:* per lemma pack, recognition (meaning pick, listening) and typed recall of the form on 2 different days; no productive use required; feed: proving cards serve both.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, B2 table]. *Tags carried in this entry:* [I].

### `society-politics-vocab`
- **Form:** *Scope:* government, elections, migration, independence history, the language question. *Size:* ~100. *Frequency band:* B2 band, ranks 3,001–4,500 of the folded list (`frequency/kea.md`, Targets and bands); band lemmas no theme claims go to `news-and-media-vocab` (review B7).
- **Use:** *Map row:* Government, elections, migration, independence history and the language question.
- **Pitfalls:** No pitfall specific to this field was recorded by the author or the two reviewers. Traps that apply to every Kriolu word field: Portuguese-cognate forms that differ in shape or meaning (`false-friends`), the optional Portuguese-leaning feminine *-a* (accepted, never required) and Portuguese-style spellings in typed answers (folded by the grader, `typing-alupec-accents`) [I].
- **Teach and prove:** neutral framing; never take sides on officialisation *(judgement)*. *Mastery evidence:* per lemma pack, recognition (meaning pick, listening) and typed recall of the form on 2 different days; no productive use required; feed: proving cards serve both.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/kea.md`, B2 table]. *Tags carried in this entry:* [I].

### `business-and-economy-vocab`
- **Form:** *Scope:* tourism, trade, remittances, small business. *Size:* ~80. *Frequency band:* B2 band, ranks 3,001–4,500 of the folded list (`frequency/kea.md`, Targets and bands); band lemmas no theme claims go to `news-and-media-vocab` (review B7).
- **Use:** *Map row:* Tourism, trade, remittances, prices and small business.
- **Pitfalls:** No pitfall specific to this field was recorded by the author or the two reviewers. Traps that apply to every Kriolu word field: Portuguese-cognate forms that differ in shape or meaning (`false-friends`), the optional Portuguese-leaning feminine *-a* (accepted, never required) and Portuguese-style spellings in typed answers (folded by the grader, `typing-alupec-accents`) [I].
- **Teach and prove:** business clip summaries. *Mastery evidence:* per lemma pack, recognition (meaning pick, listening) and typed recall of the form on 2 different days; no productive use required; feed: proving cards serve both.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/kea.md`, B2 table]. *Tags carried in this entry:* [I].

### `science-environment-vocab`
- **Form:** *Scope:* drought, desertification, sea, Fogo volcano, climate. *Size:* ~80. *Frequency band:* B2 band, ranks 3,001–4,500 of the folded list (`frequency/kea.md`, Targets and bands); band lemmas no theme claims go to `news-and-media-vocab` (review B7).
- **Use:** *Map row:* Drought, desertification, the sea, volcanoes (Fogo) and climate.
- **Pitfalls:** No pitfall specific to this field was recorded by the author or the two reviewers. Traps that apply to every Kriolu word field: Portuguese-cognate forms that differ in shape or meaning (`false-friends`), the optional Portuguese-leaning feminine *-a* (accepted, never required) and Portuguese-style spellings in typed answers (folded by the grader, `typing-alupec-accents`) [I].
- **Teach and prove:** explainer clips; mediation from Portuguese. *Mastery evidence:* per lemma pack, recognition (meaning pick, listening) and typed recall of the form on 2 different days; no productive use required; feed: proving cards serve both.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/kea.md`, B2 table]. *Tags carried in this entry:* [I].

### `arts-culture-vocab`
- **Form:** *Scope:* morna, koladera, funaná, batuku, tabanka, literature, festivals. *Size:* ~80. *Frequency band:* B2 band, ranks 3,001–4,500 of the folded list (`frequency/kea.md`, Targets and bands); band lemmas no theme claims go to `news-and-media-vocab` (review B7).
- **Use:** *Map row:* Music genres (morna, koladera, funaná, batuku, tabanka), dance, literature and festivals.
- **Pitfalls:** No pitfall specific to this field was recorded by the author or the two reviewers. Traps that apply to every Kriolu word field: Portuguese-cognate forms that differ in shape or meaning (`false-friends`), the optional Portuguese-leaning feminine *-a* (accepted, never required) and Portuguese-style spellings in typed answers (folded by the grader, `typing-alupec-accents`) [I].
- **Teach and prove:** music-feed tie-ins; artist interviews. *Mastery evidence:* per lemma pack, recognition (meaning pick, listening) and typed recall of the form on 2 different days; no productive use required; feed: proving cards serve both.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/kea.md`, B2 table]. *Tags carried in this entry:* [I].

### `word-building`
- **Form:** *Scope:* *-inhu*, *-dor/-dera*, *-du*, compounds [V-doc AP30 F109]. *Frequency band:* B2 band, ranks 3,001–4,500 of the folded list (`frequency/kea.md`, Targets and bands); band lemmas no theme claims go to `news-and-media-vocab` (review B7).
- **Use:** *Map row:* Diminutive -inhu, agent -dor and -dera, participles in -du, and compounds.
- **Pitfalls:** No pitfall specific to this field was recorded by the author or the two reviewers. Traps that apply to every Kriolu word field: Portuguese-cognate forms that differ in shape or meaning (`false-friends`), the optional Portuguese-leaning feminine *-a* (accepted, never required) and Portuguese-style spellings in typed answers (folded by the grader, `typing-alupec-accents`) [I].
- **Teach and prove:** derive and parse items; supports receptive growth above B2. *Mastery evidence:* per lemma pack, recognition (meaning pick, listening) and typed recall of the form on 2 different days; no productive use required; feed: proving cards serve both.
- **Sources:** *Map row source:* AP30 F109 comment [V] [V-doc `docs/curriculum/kea.md`, B2 table]. *Tags carried in this entry:* [V-doc AP30 F109]; [I].

### `focus-and-emphasis-prosody`
- **Form:** *Contrast:* pitch and stress on the focused word, with clefts and topic pronouns [I].
- **Use:** *Map row:* Pitch and stress on focused words, alongside clefts and topic pronouns.
- **Pitfalls:** No pitfall specific to this point was recorded in the interim block; the per-native-language hard contrasts are in `docs/curriculum/phonology/kea.md` (Concept notes) [I].
- **Teach and prove:** *Scoring:* listening (which word is focused); production scoring later. paired clips with different focus. *Mastery evidence:* outside level-up (D8): practice only. Say it writes no proof (`FeedProving`), so nothing is certified until phoneme scoring exists; listening discrimination items may be served as practice.
- **Sources:** *Map row source:* [I] [V-doc `docs/curriculum/kea.md`, B2 table]. *Tags carried in this entry:* [I].

### `argument-connectors`
- **Form:** *Frame:* moreover, however, therefore; *entantu* attested [V computed, FLEURS counts]; other connectors as labels only until checked [I; verify]. (*Através* was removed: it is the preposition 'through, by means of', not a connector [I].)
- **Use:** *Register boundary:* written and radio argument; Portuguese-leaning connectors accepted and marked as formal.
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** argument outline in Kriolu. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, B2 table]. *Tags carried in this entry:* [V computed, FLEURS counts]; [I; verify]; [I].

### `concession-and-opposition`
- **Form:** *Frame:* depends on `concessive-clauses-kea`; until verified, taught with *más* (but) and Portuguese-leaning forms marked as such.
- **Use:** *Register boundary:* conceding to an elder before opposing, through *nhu/nha* (`polite-address-nhu-nha`); Portuguese-leaning concessives accepted in formal talk, marked as formal.
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** concede-then-oppose turns. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene. *Blocked:* no authored items until the verification task (`reviews/kea.md` log row O1; map judgement call 17), so the concept is out of level certification until then.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, B2 table]. *Tags carried in this entry:* [I].

### `facilitating-a-discussion`
- **Form:** *Frame:* question words (`questions-kea`) and tags (`yes-no-answers-and-tags-kea`) to invite reactions; *nhu/nha* + *pode* to give an elder the floor (labels; formulas [I; verify]).
- **Use:** *Situation:* inviting reactions, giving the floor. *Register boundary:* address elders first [I].
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** group-discussion simulation. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, B2 table]. *Tags carried in this entry:* [I; verify]; [I].

### `hedging-and-nuance`
- **Form:** *Frame:* *ál* (inference), *talvês*, opinion verbs + *ma*.
- **Use:** *Register boundary:* hedging with elders and in formal talk is expected; flat assertions sound blunt [I; verify]. Forms from `necessity-and-possibility-kea` wait for its verification (`reviews/kea.md` owner rows).
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** soften three claims. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, B2 table]. *Tags carried in this entry:* [I; verify]; [I].

### `online-collaboration`
- **Form:** *Frame:* reply and quote conventions of group chats; *ma* to report what someone wrote (`reported-speech-kea`); clarifying with question words.
- **Use:** *Situation:* group chats, shared documents. *Register boundary:* chat spelling (`informal-messages`) with peers; careful ALUPEC or Portuguese in work groups.
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** linking and clarifying messages. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, B2 table]. *Tags carried in this entry:* [I].

### `polite-disagreement`
- **Form:** *Map row:* Disagreeing without giving offence, especially with elders; no forms listed
- **Use:** *Situation:* disagreeing, especially with elders. *Register boundary:* *nhu/nha* + softeners; never contradict an elder bluntly [I; verify].
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** scene with an elder character. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/kea.md`, B2 table]. *Tags carried in this entry:* [I; verify]; [I].

### `reformulating`
- **Form:** *Frame:* a reformulation marker by label (connectors from `argument-connectors`, forms [I; verify]), then a paraphrase; *ma* for 'meaning that' (`complement-ma`).
- **Use:** *Situation:* saying it another way. *Register boundary:* in formal Kriolu a Portuguese term is an accepted reformulation; with elders, reformulate without correcting them.
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** paraphrase items. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, B2 table]. *Tags carried in this entry:* [I; verify]; [I].

### `relaying-detailed-arguments`
- **Form:** *Frame:* `reported-speech-kea` (*fla ma*), `argument-connectors`; Portuguese terms kept where Kriolu has none.
- **Use:** *Situation:* passing on arguments from Kriolu, Portuguese or English texts. *Register boundary:* retelling Portuguese or English sources into everyday Kriolu, not a word-for-word calque.
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** mediation essays. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, B2 table]. *Tags carried in this entry:* [I].

### `structuring-an-argument`
- **Form:** *Frame:* intro, development, conclusion with `argument-connectors`.
- **Use:** *Register boundary:* written and radio argument is Portuguese-leaning; accepted, and the learner is shown the everyday equivalent.
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** 200-word text. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, B2 table]. *Tags carried in this entry:* [I].

### `verb-noun-collocations`
- **Form:** *Frame:* *faze, da, toma, ten* + noun.
- **Use:** *Register boundary:* everyday collocations are core; Portuguese-style collocations accepted in formal writing.
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** collocation matching from the v0 list (bigram counts, `frequency/kea.md`). *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/kea.md`, B2 table]. *Tags carried in this entry:* [I].

### `professional-writing-register`
- **Form:** *Frame:* greeting and closing formulas by label (to verify from written Kriolu letters and columns), *nhu/nha* titles (`titles-and-kin-address`), careful ALUPEC (`alupec-careful-writing`).
- **Use:** *Situation:* letters, reports, emails in Kriolu; knowing when Portuguese is expected. *Register boundary:* official mail is in Portuguese.
- **Pitfalls:** No pitfall specific to this register point was recorded by the author or the two reviewers. Traps that apply to every Kriolu register point: treating Kriolu as broken Portuguese, *bu* to an elder (`polite-address-nhu-nha`), and switching to Portuguese in a setting that expects Kriolu, which can sound distant [I].
- **Teach and prove:** choose language and write. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* [I] [V-doc `docs/curriculum/kea.md`, B2 table]. *Tags carried in this entry:* [I].

### `alupec-careful-writing`
- **Form:** *Map row:* Word division, hyphenated clitics (kunpanha-m), accents and consistent spelling in careful writing, and the main alternative spellings readers will meet; forms *kunpanha-m, faze-m* [V AP30 ex 30-36, 30-80]
- **Use:** *Situation:* consistent ALUPEC, hyphenated clitics (*kunpanha-m*), accents, word division [V-doc AP30 ex 30-36]. *Register boundary:* careful writing vs chat.
- **Pitfalls:** No pitfall specific to this register point was recorded by the author or the two reviewers. Traps that apply to every Kriolu register point: treating Kriolu as broken Portuguese, *bu* to an elder (`polite-address-nhu-nha`), and switching to Portuguese in a setting that expects Kriolu, which can sound distant [I].
- **Teach and prove:** proofreading tasks. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* ALUPEC [V W, secondary]; conventions [I] [V-doc `docs/curriculum/kea.md`, B2 table]. *Tags carried in this entry:* [V AP30 ex 30-36, 30-80]; [V-doc AP30 ex 30-36]; [I].

### `media-kriolu-register`
- **Form:** *Frame:* Portuguese terms and calques inside Kriolu syntax; *-du* passives (`passive-du`) and *ma* reports (`reported-speech-kea`).
- **Use:** *Situation:* radio talk, interviews, Kriolu columns with Portuguese terms and calques. *Register boundary:* recognised and accepted; the learner is not required to imitate calques.
- **Pitfalls:** No pitfall specific to this register point was recorded by the author or the two reviewers. Traps that apply to every Kriolu register point: treating Kriolu as broken Portuguese, *bu* to an elder (`polite-address-nhu-nha`), and switching to Portuguese in a setting that expects Kriolu, which can sound distant [I].
- **Teach and prove:** clip comprehension and summaries. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene. ### C1
- **Sources:** *Map row source:* [I] [V-doc `docs/curriculum/kea.md`, B2 table]. *Tags carried in this entry:* [I].

## C1

### `discourse-particles-kea`
- **Form:** *nton*, vocative *ó* [V-doc AP30 F107]; others [I].
- **Use:** insistence, softening, surprise, shared knowledge.
- **Pitfalls:** all: omitting them (sounds flat) or overusing.
- **Teach and prove:** clip-based recognition; inventory to be drawn from corrected captions (`reviews/kea.md` owner rows). *Nton* and vocative *ó* are already taught as chunks from A1 (`greetings-politeness`) and B1 (`spoken-fillers`); this concept covers the full system. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 F107 [V]; [I] [V-doc `docs/curriculum/kea.md`, C1 table]. *Tags carried in this entry:* [V-doc AP30 F107]; [I].

### `reduplication-kea`
- **Form:** doubled words for intensity, repetition, sound pictures [V-doc AP30 F26, F52 comment].
- **Use:** vivid speech, stories.
- **Pitfalls:** all: unproductive reduplication of arbitrary words.
- **Teach and prove:** recognition first; produce frequent ones only. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* AP30 F26 [V] [V-doc `docs/curriculum/kea.md`, C1 table]. *Tags carried in this entry:* [V-doc AP30 F26, F52 comment].

### `academic-lexicon`
- **Form:** *Scope:* academic and technical terms in Kriolu, a register still being built; Portuguese loans. *Frequency band:* C1 band, ranks 4,501–6,500 of the folded list (`frequency/kea.md`, Targets and bands); this concept also owns the residual band lemmas of its level as rank-band packs (review B7).
- **Use:** *Map row:* Academic and technical terms in Kriolu, a register still being built.
- **Pitfalls:** No pitfall specific to this field was recorded by the author or the two reviewers. Traps that apply to every Kriolu word field: Portuguese-cognate forms that differ in shape or meaning (`false-friends`), the optional Portuguese-leaning feminine *-a* (accepted, never required) and Portuguese-style spellings in typed answers (folded by the grader, `typing-alupec-accents`) [I].
- **Teach and prove:** mediation of academic texts; ranks 4,501–6,500. *Mastery evidence:* per lemma pack, recognition (meaning pick, listening) and typed recall of the form on 2 different days; no productive use required; feed: proving cards serve both.
- **Sources:** *Map row source:* [I] [V-doc `docs/curriculum/kea.md`, C1 table]. *Tags carried in this entry:* [I].

### `proverbs-and-references`
- **Form:** *Scope:* proverbs, Nhu Lobu and Xibinhu tales, history, famines, emigration [V-doc AP30; FineWeb-2 proverb site]. *Frequency band:* C1 band, ranks 4,501–6,500 of the folded list (`frequency/kea.md`, Targets and bands); band lemmas no theme claims go to `academic-lexicon` (review B7).
- **Use:** *Map row:* Proverbs and the folk-tale world of Nhu Lobu and Xibinhu, Cabral, the famines, emigration and the songs everyone knows.
- **Pitfalls:** No pitfall specific to this field was recorded by the author or the two reviewers. Traps that apply to every Kriolu word field: Portuguese-cognate forms that differ in shape or meaning (`false-friends`), the optional Portuguese-leaning feminine *-a* (accepted, never required) and Portuguese-style spellings in typed answers (folded by the grader, `typing-alupec-accents`) [I].
- **Teach and prove:** meaning and use of proverbs quoted from sources (never invented). *Mastery evidence:* per lemma pack, recognition (meaning pick, listening) and typed recall of the form on 2 different days; no productive use required; feed: proving cards serve both.
- **Sources:** *Map row source:* AP30 [V]; FW2 [V computed]; [I] [V-doc `docs/curriculum/kea.md`, C1 table]. *Tags carried in this entry:* [V-doc AP30; FineWeb-2 proverb site]; [I].

### `synonym-precision`
- **Form:** *Scope:* near synonyms, Portuguese-like vs older words (*pikénu* vs *pikinóti*) [V-doc AP30 F109]. *Frequency band:* C1 band, ranks 4,501–6,500 of the folded list (`frequency/kea.md`, Targets and bands); band lemmas no theme claims go to `academic-lexicon` (review B7).
- **Use:** *Map row:* Choosing between near synonyms, Portuguese-like and older Kriolu words.
- **Pitfalls:** No pitfall specific to this field was recorded by the author or the two reviewers. Traps that apply to every Kriolu word field: Portuguese-cognate forms that differ in shape or meaning (`false-friends`), the optional Portuguese-leaning feminine *-a* (accepted, never required) and Portuguese-style spellings in typed answers (folded by the grader, `typing-alupec-accents`) [I].
- **Teach and prove:** choose-the-best-word items. *Mastery evidence:* per lemma pack, recognition (meaning pick, listening) and typed recall of the form on 2 different days; no productive use required; feed: proving cards serve both.
- **Sources:** *Map row source:* AP30 [V] [V-doc `docs/curriculum/kea.md`, C1 table]. *Tags carried in this entry:* [V-doc AP30 F109]; [I].

### `song-lyric-lexicon`
- **Form:** *Scope:* lyric vocabulary of morna, koladera, funaná, batuku. **Recognition only.** *Frequency band:* C1 band, ranks 4,501–6,500 of the folded list (`frequency/kea.md`, Targets and bands); band lemmas no theme claims go to `academic-lexicon` (review B7).
- **Use:** *Map row:* The vocabulary of morna, koladera, funaná and batuku lyrics: longing, the sea, departure, love and the land, including older and island-specific words. Recognition only..
- **Pitfalls:** No pitfall specific to this field was recorded by the author or the two reviewers. Traps that apply to every Kriolu word field: Portuguese-cognate forms that differ in shape or meaning (`false-friends`), the optional Portuguese-leaning feminine *-a* (accepted, never required) and Portuguese-style spellings in typed answers (folded by the grader, `typing-alupec-accents`) [I].
- **Teach and prove:** lyric listening with glosses; lyrics counted, not reproduced (copyright). *Mastery evidence:* Recognition only: recognition items (listen or read and pick the meaning) on 2 different days; no recall or productive use is asked; feed: recognition proving cards.
- **Sources:** *Map row source:* [I] [V-doc `docs/curriculum/kea.md`, C1 table]. *Tags carried in this entry:* [I].

### `expressive-intonation`
- **Form:** *Contrast:* irony, surprise, emotion [I].
- **Use:** *Map row:* Intonation for irony, surprise and emotion.
- **Pitfalls:** No pitfall specific to this point was recorded in the interim block; the per-native-language hard contrasts are in `docs/curriculum/phonology/kea.md` (Concept notes) [I].
- **Teach and prove:** *Scoring:* listening only; later prosody scoring. comedy clips. *Mastery evidence:* outside level-up (D8): practice only. Say it writes no proof (`FeedProving`), so nothing is certified until phoneme scoring exists; listening discrimination items may be served as practice.
- **Sources:** *Map row source:* [I] [V-doc `docs/curriculum/kea.md`, C1 table]. *Tags carried in this entry:* [I].

### `debate-and-persuasion`
- **Form:** *Frame:* `structuring-an-argument`, `concession-and-opposition`, clefts for emphasis (`focus-cleft-kea`).
- **Use:** *Situation:* extended debate. *Register boundary:* heated debate with peers vs formal debate (Portuguese-leaning); never with an elder as opponent without *nhu/nha*.
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** argue a case with Kiri. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, C1 table]. *Tags carried in this entry:* [I].

### `explaining-cultural-references`
- **Form:** *Frame:* naming the reference, then explaining with `relative-clauses-ki` and `complement-ma`.
- **Use:** *Situation:* explaining proverbs and references to outsiders and back. *Register boundary:* explaining Badiu/Sampadjudu and colonial history neutrally, never ranking islands.
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** mediation tasks. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, C1 table]. *Tags carried in this entry:* [I].

### `idiomatic-fluency`
- **Form:** *Frame:* idioms from `idioms` and `proverbs-and-references`, by label.
- **Use:** *Situation:* idioms in natural use. *Register boundary:* proverbs to elders show respect; body-part idioms can be crude in some uses [I; verify].
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** productive use in free talk. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, C1 table]. *Tags carried in this entry:* [I; verify]; [I].

### `irony-and-understatement`
- **Form:** *Frame:* intonation (`expressive-intonation`) and *ál* inference (`modal-al`) as irony carriers [I].
- **Use:** *Situation:* comedy sketches, social media. *Register boundary:* irony with elders is risky; recognised more than produced.
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** detect irony in clips. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, C1 table]. *Tags carried in this entry:* [I].

### `steering-a-discussion`
- **Form:** *Frame:* open questions (`questions-kea`), summarising with *ma* (`reported-speech-kea`), giving the floor with *nhu/nha*.
- **Use:** *Situation:* guiding a group. *Register boundary:* meetings and radio panels are Portuguese-leaning; community meetings are Kriolu.
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** chair a simulated meeting. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, C1 table]. *Tags carried in this entry:* [I].

### `storytelling-and-anecdote`
- **Form:** *Frame:* background with *-ba* and `tam-combinations-kea`, events with the bare verb, time words (`time-clauses-kea`), and the stória opening and closing formulas by label (to verify).
- **Use:** *Situation:* the *stória* told at night [V-doc AP30 source]. *Register boundary:* the night-time stória style vs a quick anecdote among peers.
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** tell a story with background *-ba* and event verbs. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR; [I] [V-doc `docs/curriculum/kea.md`, C1 table]. *Tags carried in this entry:* [V-doc AP30 source]; [I].

### `synthesis-of-sources`
- **Form:** *Frame:* `reported-speech-kea`, `argument-connectors`, `reference-and-ellipsis-kea`.
- **Use:** *Situation:* combine Portuguese and English sources into Kriolu. *Register boundary:* written synthesis in careful ALUPEC; Portuguese terms allowed where Kriolu has none.
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** synthesis essay. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, C1 table]. *Tags carried in this entry:* [I].

### `wordplay-and-humour`
- **Form:** *Frame:* puns on Portuguese/Kriolu look-alikes (`false-friends`) and São Vicente vs Santiago forms (recognition).
- **Use:** *Situation:* puns, teasing, sketches. *Register boundary:* teasing about islands and accents can offend; recognised more than produced.
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** explain the joke. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, C1 table]. *Tags carried in this entry:* [I].

### `written-cohesion`
- **Form:** *Frame:* `reference-and-ellipsis-kea` (pronouns, *kel*, dropped objects), `argument-connectors`.
- **Use:** *Situation:* long written Kriolu. *Register boundary:* long written Kriolu is careful ALUPEC; chat cohesion rules do not apply.
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** cohesion edits, linked to `reference-and-ellipsis-kea`. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, C1 table]. *Tags carried in this entry:* [I].

### `register-switching`
- **Form:** *Frame:* the same content in everyday, formal (Portuguese-leaning) and chat Kriolu; markers of each by label.
- **Use:** *Situation:* everyday, formal and Portuguese-leaning Kriolu by situation. *Register boundary:* switching to Portuguese with a Kriolu speaker can signal distance (`diglossia-in-practice-kea`).
- **Pitfalls:** No pitfall specific to this register point was recorded by the author or the two reviewers. Traps that apply to every Kriolu register point: treating Kriolu as broken Portuguese, *bu* to an elder (`polite-address-nhu-nha`), and switching to Portuguese in a setting that expects Kriolu, which can sound distant [I].
- **Teach and prove:** rewrite for a new audience. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* [I] [V-doc `docs/curriculum/kea.md`, C1 table]. *Tags carried in this entry:* [I].

### `online-tone-and-register`
- **Form:** *Frame:* chat spelling (`informal-messages`) vs careful ALUPEC; *nhu/nha* in messages to elders.
- **Use:** *Situation:* adapting tone online. *Register boundary:* public comment threads vs family groups.
- **Pitfalls:** No pitfall specific to this register point was recorded by the author or the two reviewers. Traps that apply to every Kriolu register point: treating Kriolu as broken Portuguese, *bu* to an elder (`polite-address-nhu-nha`), and switching to Portuguese in a setting that expects Kriolu, which can sound distant [I].
- **Teach and prove:** reply to the same post in two tones. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, C1 table]. *Tags carried in this entry:* [I].

### `strong-language-awareness`
- **Form:** *Map row:* Recognising insults, swearing and their force, without having to use them; no forms listed
- **Use:** *Situation:* insults and swearing and their force. *Register boundary:* recognition; never required in production.
- **Pitfalls:** No pitfall specific to this register point was recorded by the author or the two reviewers. Traps that apply to every Kriolu register point: treating Kriolu as broken Portuguese, *bu* to an elder (`polite-address-nhu-nha`), and switching to Portuguese in a setting that expects Kriolu, which can sound distant [I].
- **Teach and prove:** glossed recognition from clips; content needs reviewer sign-off on force ratings. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, C1 table]. *Tags carried in this entry:* [I].

### `literary-and-journalistic-register`
- **Form:** *Frame:* columns' Portuguese terms and careful ALUPEC; poetic inversion (`stylistic-syntax-kea`).
- **Use:** *Situation:* poetry, prose, columns. *Register boundary:* reading and analysis; production limited to columns and opinion pieces.
- **Pitfalls:** No pitfall specific to this register point was recorded by the author or the two reviewers. Traps that apply to every Kriolu register point: treating Kriolu as broken Portuguese, *bu* to an elder (`polite-address-nhu-nha`), and switching to Portuguese in a setting that expects Kriolu, which can sound distant [I].
- **Teach and prove:** style analysis. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* [I] [V-doc `docs/curriculum/kea.md`, C1 table]. *Tags carried in this entry:* [I].

### `batuku-and-finason-register`
- **Form:** *Map row:* The sung and improvised speech of batuku and finason, with its proverbs, commentary and call and response. Recognition only.; no forms listed
- **Use:** *Situation:* sung and improvised batuku and finason. **Recognition only.**
- **Pitfalls:** No pitfall specific to this register point was recorded by the author or the two reviewers. Traps that apply to every Kriolu register point: treating Kriolu as broken Portuguese, *bu* to an elder (`polite-address-nhu-nha`), and switching to Portuguese in a setting that expects Kriolu, which can sound distant [I].
- **Teach and prove:** listening with glosses; culture framing by reviewers. *Mastery evidence:* Recognition only: recognition items (listen or read and pick the meaning) on 2 different days; no recall or productive use is asked; feed: recognition proving cards.
- **Sources:** *Map row source:* [I] [V-doc `docs/curriculum/kea.md`, C1 table]. *Tags carried in this entry:* [I].

### `diglossia-in-practice-kea`
- **Form:** *Map row:* When Kriolu, Portuguese or English is expected or marked, and what a switch signals about distance, status and belonging; no forms listed
- **Use:** *Situation:* when Kriolu, Portuguese or English is expected or marked [V-doc Afrobarometer 2025]. *Register boundary:* answering a Kriolu speaker in Portuguese can sound distant [I].
- **Pitfalls:** pt-BR (map contrast notes): `kriolu-and-portuguese`, `portuguese-continuum`, `diglossia-in-practice-kea`: a Portuguese speaker who answers in Portuguese can sound distant or superior; one who mixes Portuguese grammar into Kriolu sounds like an outsider. Content says this plainly and respectfully *(judgement, verify with reviewers)*.
- **Teach and prove:** scenario judgement items. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene. ### C2
- **Sources:** *Map row source:* Afrobarometer 2025 [V]; [I] [V-doc `docs/curriculum/kea.md`, C1 table]. *Tags carried in this entry:* [V-doc Afrobarometer 2025]; [I].

## C2

### `stylistic-syntax-kea`
- **Form:** fronting, clefts and topic pronouns for rhetorical effect [I].
- **Use:** speeches, sermons, literature.
- **Pitfalls:** No pitfall specific to this point was recorded by the author or the two reviewers; Portuguese-leaning forms are accepted and flagged once (map decision 3) [I].
- **Teach and prove:** analyse and imitate structure (not text) of authentic passages. *Mastery evidence:* recognition (pick the form or reading in a caption or gap) and typed recall (fill-blank on an authored item) on 2 different days, plus one productive use (a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`); feed: proving cards for recognition and recall, a Talk/Text scene for the productive use.
- **Sources:** *Map row source:* [I] [V-doc `docs/curriculum/kea.md`, C2 table]. *Tags carried in this entry:* [I].

### `literary-and-older-grammar-kea`
- **Form:** older forms in classic mornas and early prose, Brava and Fogo forms, Portuguese-leaning literary syntax [I]. **Recognition only.** *(added 9 Dec 2026)*.
- **Use:** reading Tavares-era texts and other islands' literature.
- **Pitfalls:** No pitfall specific to this point was recorded by the author or the two reviewers; Portuguese-leaning forms are accepted and flagged once (map decision 3) [I].
- **Teach and prove:** glossed reading of public-domain texts only (`content-sources/by-language/african-creole.md` §8); needs AP31 and literature sources before content. *Mastery evidence:* Recognition only: recognition items (listen or read and pick the meaning) on 2 different days; no recall or productive use is asked; feed: recognition proving cards.
- **Sources:** *Map row source:* AP31 exists [V-doc]; [I] [V-doc `docs/curriculum/kea.md`, C2 table]. *Tags carried in this entry:* [I].

### `connotation-and-nuance`
- **Form:** *Scope:* connotations of near synonyms and Portuguese-like vs older words. *Frequency band:* C2 band, ranks 6,501–9,000+ of the folded list (`frequency/kea.md`, Targets and bands); band lemmas no theme claims go to `rare-and-literary-lexicon` (review B7).
- **Use:** *Map row:* The connotations of near synonyms, and of Portuguese-like against older words.
- **Pitfalls:** No pitfall specific to this field was recorded by the author or the two reviewers. Traps that apply to every Kriolu word field: Portuguese-cognate forms that differ in shape or meaning (`false-friends`), the optional Portuguese-leaning feminine *-a* (accepted, never required) and Portuguese-style spellings in typed answers (folded by the grader, `typing-alupec-accents`) [I].
- **Teach and prove:** connotation ranking items. *Mastery evidence:* per lemma pack, recognition (meaning pick, listening) and typed recall of the form on 2 different days; no productive use required; feed: proving cards serve both.
- **Sources:** *Map row source:* [I] [V-doc `docs/curriculum/kea.md`, C2 table]. *Tags carried in this entry:* [I].

### `rare-and-literary-lexicon`
- **Form:** *Scope:* writers' vocabulary, rural and archaic words; ranks 6,501–9,000+. *Frequency band:* C2 band, ranks 6,501–9,000+ of the folded list (`frequency/kea.md`, Targets and bands); this concept also owns the residual band lemmas of its level as rank-band packs (review B7).
- **Use:** *Map row:* Literary vocabulary of writers such as Eugénio Tavares, Sérgio Frusoni and Kaká Barboza, and rural and archaic words.
- **Pitfalls:** No pitfall specific to this field was recorded by the author or the two reviewers. Traps that apply to every Kriolu word field: Portuguese-cognate forms that differ in shape or meaning (`false-friends`), the optional Portuguese-leaning feminine *-a* (accepted, never required) and Portuguese-style spellings in typed answers (folded by the grader, `typing-alupec-accents`) [I].
- **Teach and prove:** glossed literary reading. *Mastery evidence:* per lemma pack, recognition (meaning pick, listening) and typed recall of the form on 2 different days; no productive use required; feed: proving cards serve both.
- **Sources:** *Map row source:* W [V, secondary] for writers; [I] [V-doc `docs/curriculum/kea.md`, C2 table]. *Tags carried in this entry:* [I].

### `prosody-for-precision`
- **Form:** *Contrast:* full prosodic control.
- **Use:** *Map row:* Full prosodic control for fine shades of meaning.
- **Pitfalls:** No pitfall specific to this point was recorded in the interim block; the per-native-language hard contrasts are in `docs/curriculum/phonology/kea.md` (Concept notes) [I].
- **Teach and prove:** *Scoring:* later, with native-rated data only. *Mastery evidence:* outside level-up (D8): practice only. Say it writes no proof (`FeedProving`), so nothing is certified until phoneme scoring exists; listening discrimination items may be served as practice.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, C2 table]. *Tags carried in this entry:* [I].

### `regional-accents`
- **Form:** *Contrast:* Fogo, Brava, Maio, Santo Antão, São Nicolau, Boa Vista, Sal, rural Santiago, diaspora accents. Recognition.
- **Use:** *Map row:* Understanding Fogo, Brava, Maio, Santo Antão, São Nicolau, Boa Vista and Sal speech, rural Santiago, and diaspora accents at speed.
- **Pitfalls:** No pitfall specific to this point was recorded in the interim block; the per-native-language hard contrasts are in `docs/curriculum/phonology/kea.md` (Concept notes) [I].
- **Teach and prove:** *Scoring:* listening only. identify island from clips once a labelled set exists. *Mastery evidence:* outside level-up (D8): practice only. Say it writes no proof (`FeedProving`), so nothing is certified until phoneme scoring exists; listening discrimination items may be served as practice.
- **Sources:** *Map row source:* W [V, secondary]; AP31 exists [V] [V-doc `docs/curriculum/kea.md`, C2 table]. *Tags carried in this entry:* [I].

### `allusion-and-wordplay`
- **Form:** *Frame:* allusions to proverbs (`proverbs-and-references`), famous mornas and political events, by label.
- **Use:** *Situation:* literature, songs, satire. *Register boundary:* satire of politicians is common; mocking islands or emigrants is sensitive.
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** explain allusions. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, C2 table]. *Tags carried in this entry:* [I].

### `building-consensus`
- **Form:** *Frame:* summarising (`reported-speech-kea`), conceding (`concession-and-opposition`), *nu* + verb suggestions (`hortative-nu-kea`, after verification).
- **Use:** *Situation:* guiding towards agreement. *Register boundary:* elders' views acknowledged first [I; verify].
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** mediation simulation. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, C2 table]. *Tags carried in this entry:* [I; verify]; [I].

### `explaining-how-a-text-works`
- **Form:** *Frame:* naming register (Portuguese-leaning, chat, careful ALUPEC), irony and slant, by label.
- **Use:** *Situation:* slant, register, irony in a text. *Register boundary:* analysis may be given in Kriolu or Portuguese as the reader expects.
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** text analysis. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, C2 table]. *Tags carried in this entry:* [I].

### `fine-modification`
- **Form:** *Frame:* `hedging-and-nuance`, `necessity-and-possibility-kea`, *ál* (`modal-al`), quantifiers (`quantifiers-kea`).
- **Use:** *Situation:* precise modification of claims. *Register boundary:* precision in formal Kriolu often borrows Portuguese terms; accepted.
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** revise claims for precision. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, C2 table]. *Tags carried in this entry:* [I].

### `genre-conventions`
- **Form:** *Frame:* openings and closings of speeches and sermons, review structure, morna verse patterns, by label (to verify from written sources).
- **Use:** *Situation:* speeches, sermons, reviews, morna lyrics. *Register boundary:* sermons and speeches are Portuguese-leaning; morna lyrics use older words (`song-lyric-lexicon`).
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** genre identification and writing. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, C2 table]. *Tags carried in this entry:* [I].

### `managing-online-friction`
- **Form:** *Map row:* Handling heated online exchanges with tact, including island and language arguments; no forms listed
- **Use:** *Situation:* heated threads, including island and language arguments. *Register boundary:* never rank varieties.
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** de-escalation replies. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, C2 table]. *Tags carried in this entry:* [I].

### `self-repair-and-restructuring`
- **Form:** *Frame:* restart with a topic pronoun (`topic-marking-a`) or a paraphrase; fillers from `spoken-fillers`.
- **Use:** *Situation:* restructuring around a gap. *Register boundary:* in formal Kriolu a Portuguese word is an accepted repair [I].
- **Pitfalls:** No pitfall specific to this frame was recorded by the author or the two reviewers. Traps that apply to every Kriolu frame: answering in Portuguese where Kriolu is expected, *bu* to an elder where *nhu/nha* is due (`polite-address-nhu-nha`), and calquing a Portuguese frame word for word [I].
- **Teach and prove:** a Talk/Text scene that blocks a key word and is graded on whether the message still gets through (`SceneJudge`). *Mastery evidence:* recognition (pick the repair that keeps the message) and typed recall of a restart frame on 2 different days; productive evidence from the blocked-word Talk/Text scene (`SceneJudge`).
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, C2 table]. *Tags carried in this entry:* [I].

### `social-meaning-of-variation`
- **Form:** *Map row:* What island accents, Portuguese-leaning forms and diaspora English signal socially, and the Badiu and Sampadjudu identities; no forms listed
- **Use:** *Situation:* what accents, Portuguese-leaning forms and diaspora English signal; Badiu and Sampadjudu identities. *Register boundary:* sensitive; native framing needed (`reviews/kea.md` owner rows).
- **Pitfalls:** No pitfall specific to this register point was recorded by the author or the two reviewers. Traps that apply to every Kriolu register point: treating Kriolu as broken Portuguese, *bu* to an elder (`polite-address-nhu-nha`), and switching to Portuguese in a setting that expects Kriolu, which can sound distant [I].
- **Teach and prove:** discussion tasks, no ranking. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* [I] [V-doc `docs/curriculum/kea.md`, C2 table]. *Tags carried in this entry:* [I].

### `institutional-and-diplomatic-register`
- **Form:** *Frame:* Portuguese institutional terms inside careful Kriolu; *nhu/nha* titles.
- **Use:** *Situation:* institutional Kriolu, a register still being built. *Register boundary:* most institutional writing is in Portuguese; Kriolu statements are a choice with symbolic weight (`kriolu-and-portuguese`).
- **Pitfalls:** No pitfall specific to this register point was recorded by the author or the two reviewers. Traps that apply to every Kriolu register point: treating Kriolu as broken Portuguese, *bu* to an elder (`polite-address-nhu-nha`), and switching to Portuguese in a setting that expects Kriolu, which can sound distant [I].
- **Teach and prove:** formal statements in Kriolu. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* [I] [V-doc `docs/curriculum/kea.md`, C2 table]. *Tags carried in this entry:* [I].

### `cross-cultural-mediation`
- **Form:** *Frame:* `explaining-cultural-references`, `informal-go-between`, `diglossia-in-practice-kea`.
- **Use:** *Situation:* islands, diaspora, outsiders. *Register boundary:* never ranking varieties or presenting Kriolu as broken Portuguese.
- **Pitfalls:** No pitfall specific to this register point was recorded by the author or the two reviewers. Traps that apply to every Kriolu register point: treating Kriolu as broken Portuguese, *bu* to an elder (`polite-address-nhu-nha`), and switching to Portuguese in a setting that expects Kriolu, which can sound distant [I].
- **Teach and prove:** three-party mediation. *Mastery evidence:* recognition (pick the frame or form that fits the situation) and typed recall of the frame on 2 different days; a Talk/Text scene graded by `SceneJudge` adds productive evidence; feed: proving cards plus a Talk/Text scene.
- **Sources:** *Map row source:* CEFR [V-doc `docs/curriculum/kea.md`, C2 table]. *Tags carried in this entry:* [I].

---

## Sources (whole file)

Read today (9 December 2026):
- FineWeb-2 dataset card: https://huggingface.co/datasets/HuggingFaceFW/fineweb-2/raw/main/README.md [V]
- FineWeb-2 `kea_Latn` file listing and parquet: https://huggingface.co/api/datasets/HuggingFaceFW/fineweb-2/tree/main/data/kea_Latn/train [V; counted]
- Open Data Commons Attribution License v1.0: https://opendatacommons.org/licenses/by/1-0/ [V]
- Common Crawl Terms of Use: https://commoncrawl.org/terms-of-use [V]
- FLEURS dataset card: https://huggingface.co/datasets/google/fleurs/raw/main/README.md [V]
- FLEURS `kea_cv` transcripts: https://huggingface.co/datasets/google/fleurs/tree/main/data/kea_cv [V; counted]
- APiCS CLDF licence: https://raw.githubusercontent.com/cldf-datasets/apics/master/LICENSE [V]
- Leipzig Corpora Collection API corpus list: https://api.wortschatz-leipzig.de/ws/corpora/availableCorpora [V; no `kea`]
- GitHub repository search, UniversalDependencies organisation, "UD_Cape" [V; none]

Read in the evidence pass (9 December 2026):
- APiCS Online structure dataset 30 (segment chart): https://apics-online.info/contributions/30 [V]
- APiCS Online structure dataset 32 (segment chart): https://apics-online.info/contributions/32 [V]

Read today by the resolver (9 December 2026):
- APiCS CLDF feature values: https://raw.githubusercontent.com/cldf-datasets/apics/master/cldf/values.csv [V; AP30 F17, F19, F22, F37, F43, F59, F95, F107, F110, F123]
- APiCS CLDF examples: https://raw.githubusercontent.com/cldf-datasets/apics/master/cldf/examples.csv [V; ex 30-29, 30-42, 30-100, 30-108, 30-121, 30-213]
- FLORES README (licences): https://raw.githubusercontent.com/facebookresearch/flores/main/README.md [V]
- FLORES-200 language list: https://raw.githubusercontent.com/facebookresearch/flores/main/flores200/README.md [V; `kea_Latn` listed]
- FineWeb-2 `kea_Latn` tree and test split: https://huggingface.co/api/datasets/HuggingFaceFW/fineweb-2/tree/main/data/kea_Latn and .../kea_Latn/test [V; test parquet opened]
- ODC-By 1.0 §4.2: https://opendatacommons.org/licenses/by/1-0/ [V]

Okiri documents used [V-doc]:
- `docs/curriculum/kea.md` (the map, including its APiCS AP30/AP32 readings of 8 December 2026)
- `docs/curriculum/can-do.md`; `docs/curriculum/README.md`; `docs/curriculum/notes/README.md`
- `docs/languages/kea.md` (§2 frequency plan, §4 speech routing)
- `docs/content-sources/by-language/african-creole.md` §8
- `docs/vocabulary-frequency-plan.md` §1

Cited through the map, not read today: Lang 2013 (APiCS 30); Swolkien 2013 (APiCS 32);
Baptista 2013 (APiCS 31); Lang et al. 2002 dictionary and 2012 grammar; Baptista 2002; Veiga
1982; Wikipedia "Cape Verdean Creole"; Afrobarometer 2025.
