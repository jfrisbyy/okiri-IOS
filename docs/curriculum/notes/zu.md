# isiZulu (zu): grammar and usage notes

```gate
language: zu
concepts: 216
written_by: Claude (AI), session 8 (languages B), 9 Dec 2026 (author draft, then resolver revision); migrated to docs/languages/STANDARD.md §2.2 on 2026-12-09
```

**Status.** Teaching notes for `docs/curriculum/zu.md`, one entry per concept id in map order,
in the five fields of `docs/languages/STANDARD.md` §2.2. AI-written; **no native speaker or
isiZulu linguist has checked them, and none is promised.** Two independent AI reviews and their
resolution are in `docs/curriculum/reviews/zu.md`.

**Migration (9 December 2026).** These notes were written and reviewed in the interim format of
`docs/curriculum/notes/README.md`. In the migration:
- the completeness table (interim §1) became the map's `## Completeness checklist` coverage
  block; the table itself is kept below as an appendix for the record;
- the pronunciation notes (interim §3) moved to `docs/curriculum/phonology/zu.md`, the frequency
  plan (interim §4) to `docs/curriculum/frequency/zu.md`, and the open questions (interim §5) to
  the owner rows of `reviews/zu.md`;
- each interim block was converted without dropping text. Field mapping: grammar *Form* →
  **Form**, *Meaning and use* → **Use**, *Typical errors* → **Pitfalls**, *Teach and test* →
  **Teach and prove**; vocabulary *Scope*, *Size target* and *Each entry carries* → **Form**,
  *Typical errors* or *Typical trap* → **Pitfalls**; pronunciation *Contrast* and *Families by
  label* → **Form**, *Scoring* → **Teach and prove**; phrasing and register *Frame by label* →
  **Form**, *Situation* → **Use**, *Register boundary* → **Pitfalls** ("register slips");
- **new text the reviewers did not see:** the **Use** of vocabulary and pronunciation entries
  (taken from the map row's description), the **Pitfalls** of 39 vocabulary and all 18
  pronunciation entries ([I], from the map's contrast notes where one exists), the **Sources**
  field of every entry (the map row's sources and attested forms), and the new entry
  `confusable-verbs-zu`. Listed in `reviews/zu.md`, "Post-review changes (migration)".
- References to "§3" or "§4" inside entries mean `phonology/zu.md` and `frequency/zu.md`; "map
  §5.x" means the map's "Proving content and grading notes".

**Variety taught** (map header): standard isiZulu, the written standard of schools (CAPS),
Isolezwe, Ilanga, SABC Izindaba and Ukhozi FM, spelled by the PanSALB isiZulu spelling and
orthography rules (revised 2023). Urban Durban and Gauteng isiZulu with English mixing, and
English numbers, prices and clock times in speech, are accepted in grading and labelled.
Iscamtho, youth slang, hlonipha avoidance vocabulary and regional accents are recognition only.
Zimbabwean (Northern) Ndebele is recognised at C2 as a closely related, largely mutually
intelligible separate language, not as an isiZulu accent. isiXhosa and isiNdebele are not taught.

**Native languages served:** en, es, zh-Hans, hi, pt-BR, fr.

**Evidence tags.** [V] opened at a source named in Sources, with the date; [V computed] computed
from a named file; [V-doc] from an Okiri document (named); [V-att] a form attested in FLEURS
`zu_za` or in Isolezwe or Ilanga headlines (the map's 8 December reading, carried here as
[V-doc `zu.md`]); [I] the author's knowledge, unchecked; *(judgement)* a placement or policy
choice. **Every grammar, usage and error claim in the entries is [I] unless tagged otherwise**:
no reference grammar (Poulos and Msimang 1998, Doke, *Complete Zulu*) was opened for this file.
The **Sources** field of each entry says which reference the claim leans on and carries the tag.

**No invented isiZulu sentences.** Forms below are morphemes, concords, affixes, particles,
function words and single citation forms, used as labels (`can-do.md` §3). Where the map names
a fixed formula, this file refers to it by label and does not extend it.

**Mastery shorthand.** "rec" = recognition, "recall", "prod" = productive use: the three
evidence kinds of `MasteryRule` (next section).

## Feed path and mastery evidence (resolver addition, 9 Dec 2026)

`MasteryRule` (`ios/Okiri/Services/MasteryRule.swift` [V-doc code]) accepts three evidence kinds:
recognition, recall and productive use, on at least two days. A productive concept needs
recognition and recall; a grammar concept also needs one productive use
(`Tuning.masteryRequiresProductiveUse`). Recognition-only concepts (map §5.1) need recognition
only. Every "Mastery" line in §2 names evidence of these kinds; self-assessment and imitation are
practice, never evidence.

**Feed path (what counts outside lessons):**

| Category | Feed evidence that counts | Kind |
|---|---|---|
| vocabulary | tap on a caption word resolved to its lemma, then answered gloss check; clip comprehension multiple choice on a taught lemma | recognition |
| vocabulary | caption retype or Say-it of a taught word | recall |
| grammar | tap on a **segmented** concord, tense marker, extension or locative affix plus the follow-up check | recognition |
| grammar | Say-it or retype of a feed line containing the form | recall |
| phrasing, register | clip comprehension of the situation (who, how polite, which frame) | recognition |
| pronunciation | listening discrimination built from a clip | recognition (outside level-up, D8) |

**Dependency (open item, owner: the ZulMorph wrapper of `docs/languages/zu.md` §2.2):** until
ZulMorph segments captions into morphemes, a tap on a long conjunctive word cannot be attributed
to a concord or affix, so **grammar concepts earn evidence on the lesson path only**; vocabulary
concepts may earn feed recognition through lemma lookup once the lemma table exists. Pre-teaching
from clip band shares uses the same lemma table.

---

## A1

### `noun-classes-intro-zu`
- **Form:** four pairs: 1/2 um(u)-/aba-, 7/8 isi-/izi-, 5/6 i(li)-/ama-, 9/10 i(n)-/izi(n)-; um- before polysyllabic stems, umu- before monosyllabic ones.
- **Use:** every noun is stored with its singular and plural; the prefix decides every concord that follows. People sit in 1/2; the other pairs mix meanings.
- **Pitfalls:** all: learning nouns without their plural; en, zh-Hans: treating the prefix as removable; es, pt-BR, fr: expecting two genders.
- **Teach and prove:** two pairs at a time with colour per class; sort-by-prefix, singular-to-plural recall, listening for the prefix. Mastery: correct plural for 80% of taught nouns without a hint.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; *Complete Zulu* (CZ), not opened [I]; forms attested in the map's example cell: *umuntu*/*abantu*, *isikhathi*, *izinto*, *indawo*/*izindawo* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `augment-and-vocative-zu`
- **Form:** initial vowel a-, i-, u- before the class prefix; dropped in the vocative, on a noun that follows a first-position (preposed) demonstrative, and after negatives (A2 `negative-indefinites-zu`); kept when the demonstrative follows the noun.
- **Use:** citation forms keep it; calling someone drops it (the kin terms of address are the A1 case).
- **Pitfalls:** all: keeping the vowel when calling someone; dropping it in subject position.
- **Teach and prove:** pairs of citation and vocative for kin terms; choose-the-form items in a greeting frame. Mastery: vocative forms correct in role-play greetings.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; teaching notes AI-written, unchecked [I].

### `personal-pronouns-zu`
- **Form:** mina, wena, yena, thina, nina, bona; short forms after na- (nami, nawe, naye...).
- **Use:** emphasis, contrast and one-word answers; never required as subject because the concord carries it.
- **Pitfalls:** en, fr, pt-BR, es: using the pronoun before every verb; all: expecting he/she distinction in yena.
- **Teach and prove:** contrastive turn pairs (me versus you) as listening; one-word answers. Mastery: pronoun used only for contrast or after na- in short exchanges.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; forms attested in the map's example cell: *wena*, *yena*, *bona* [V-att: FLEURS]; *mina*, *thina* [I] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `subject-concords-zu`
- **Form:** ngi-, u- (you), u- (he/she, class 1), si-, ni-, ba-; class 1 is a- in the subjunctive, e- in the participial, and ka- after the negative a- (aka-).
- **Use:** every finite verb starts with one; the two u- forms differ in tone only (§3).
- **Pitfalls:** en, zh-Hans: leaving the verb bare; all: using ba- for any plural noun subject regardless of class.
- **Teach and prove:** person drills with one stem; listening for who acts. Mastery: right concord for the six persons in free writing.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; *Complete Zulu* (CZ), not opened [I]; teaching notes AI-written, unchecked [I].

### `present-tense-ya-long-form`
- **Form:** disjoint SC + -ya- + stem when the verb is phrase-final; conjoint SC + stem when an object, adverb or complement follows.
- **Use:** the same present tense; -ya- signals that nothing new follows the verb (information structure, see `subject-inversion-and-topic-zu`). Never in the negative.
- **Pitfalls:** all: -ya- before an object (soft error), or dropping it at sentence end; es, fr: reading -ya- as a separate tense.
- **Teach and prove:** paired chunks (verb alone, verb plus object); choose long or short in gap fills. Mastery (form-level, resolver change): rec of SC + -ya- on a phrase-final verb and of SC + stem in the taught verb + object chunks, recall of both on two days, one prod use of a taught chunk. The free conjoint/disjoint choice is soft-graded here (map §5.3) and evidenced at B1 `subject-inversion-and-topic-zu`.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; forms attested in the map's example cell: *ngiyahamba* [I] / SC + stem + following word (conjoint, label); *kahle* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `copulative-ngu-yi`
- **Form:** ngu- before u- nouns (augment dropped); ng- before a- and o- nouns (vowel kept: class 2 and 2a); yi- before i- nouns. Pronoun copulatives as labels: yimi, nguwe, nguye, yithi, yini (you pl.; homograph of 'what'), yibo.
- **Use:** identifying (it is, he is, this is a...); no separate verb in the present.
- **Pitfalls:** en, es, fr, pt-BR, hi: looking for a "to be" word; all: ngu- before i- nouns.
- **Teach and prove:** naming tasks from pictures; choose ngu-/ng-/yi-; pronoun copulatives as answers to ngubani. Mastery: rec + recall of the right prefix on unseen nouns of the four A1 classes; prod use in an introduction.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; forms attested in the map's example cell: *ngumuntu*, *yinto* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `negation-present-a-i`
- **Form:** a- + SC (angi-, awu-, aka-, asi-, ani-, aba-) + stem with final -i; class concords follow the same pattern (aku-, ali-, azi-).
- **Use:** the present negative; -ya- disappears; aka- for class 1 is irregular against u-.
- **Pitfalls:** all: keeping -ya-; keeping final -a; en: adding a separate "no".
- **Teach and prove:** affirmative-to-negative transformation; listening for the a- prefix. Mastery: negative forms correct for six persons and two vowel-initial stems.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; *Complete Zulu* (CZ), not opened [I]; forms attested in the map's example cell: *angazi* 'I don't know' [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `existential-kukhona-akukho`
- **Form:** kukhona / akukho; with persons ngikhona, ukhona, akekho, abakho; class forms with -khona.
- **Use:** there is / isn't, be present; ngikhona also answers "how are you".
- **Pitfalls:** all: using a copulative ngu- for existence; en: building "there" from a locative.
- **Teach and prove:** shop and taxi-rank availability tasks; presence roll-call. Mastery: correct affirmative and negative in a transaction task.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; forms attested in the map's example cell: *akukho* [V-att: FLEURS]; *kukhona* [I] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `yes-no-questions-zu`
- **Form:** statement order with question intonation; optional tags na (enclitic), yini, angithi; answers yebo, cha.
- **Use:** angithi seeks agreement; yebo is also a greeting reply and general acknowledgement.
- **Pitfalls:** en, fr: inverting or adding a question word; zh-Hans: expecting a sentence-final particle to be obligatory.
- **Teach and prove:** intonation discrimination, tag choice, short answers. Mastery: understands and produces tagged and intonation questions in a role-play.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; forms attested in the map's example cell: *yebo* [V-att: FLEURS]; *cha*, *angithi?* [I] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `question-words-zu`
- **Form:** ngubani, -ni (enclitic on the verb) or yini, -phi and kuphi, nini, kanjani, kungani, malini, -ngaki (agreeing).
- **Use:** many attach to the verb (what, where); -ngaki agrees with the counted noun's class.
- **Pitfalls:** en, es, fr, pt-BR: fronting the question word; all: not attaching -ni and -phi.
- **Teach and prove:** answer-matching, attach-the-enclitic items, information-gap tasks. Mastery: correct question form for who, what, where, when, how much.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; *Complete Zulu* (CZ), not opened [I]; forms attested in the map's example cell: *ngubani*, *yini*, *kuphi*, *nini*, *kanjani*, *kungani* [V-att: FLEURS]; *malini?* [I] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `possessive-pronouns-zu`
- **Form:** possessive concord of the possessed noun + -mi, -kho, -khe, -ithu, -inu, -bo (wami, bami, lami, sami, zami, yami). Kin nouns have special possessed forms (labels): umame, ubaba (my/our mother, father), unyoko, uyihlo (your), unina, uyise (his/her), also ubabakho, umamakho; the regular possessive is common in everyday speech too.
- **Use:** agreement with the thing possessed, not the owner.
- **Pitfalls:** fr, es, pt-BR: agreeing with the owner; all: one invariant form; using unyoko and uyihlo casually (unyoko also underlies strong insults, `strong-language-awareness`).
- **Teach and prove:** family and object labelling, class-matching items. Mastery: correct concord on the A1 classes in introductions.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; teaching notes AI-written, unchecked [I].

### `demonstratives-zu`
- **Form:** first position lo, laba, le, leli, la, lesi, lezi, lolu, lobu, lokhu; second position (lowo, labo, lezo, lokho...) for recognition.
- **Use:** pointing and anaphora. Placed before the noun, the demonstrative takes the noun **without** its initial vowel (lo + augmentless noun); placed after the noun, the noun keeps it [I: Doke; PM98] (verify with attested text).
- **Pitfalls:** all: one form for all classes; keeping the noun's initial vowel after a preposed demonstrative (en, es, fr, pt-BR, hi, zh-Hans alike: no parallel); zh-Hans: placing a measure-like word.
- **Teach and prove:** point-and-say; match demonstrative to noun. Mastery: first position correct for the A1 classes.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; forms attested in the map's example cell: *lo*, *laba*, *le*, *lezi*, *leli*, *lesi*, *lokhu*, *lowo* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `adjectives-concord-intro`
- **Form:** attributive adjective concord (om(u)-, aba-, en-, ezin-, esi-, eli-, ama-) + stems -khulu, -ncane, -ningi, -hle, -dala, -sha, -de, -fushane.
- **Use:** the small closed class of true adjectives; most describing words are relatives (A2).
- **Pitfalls:** all: using the noun prefix instead of the adjective concord; nasal assimilation missed in class 9/10 (en- + -khulu).
- **Teach and prove:** colour-coded noun + adjective pairs; build-the-phrase. Mastery: correct concord on two stems across four classes.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; forms attested in the map's example cell: *enkulu*, *ezinkulu*, *eziningi*, *abaningi* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `having-na`
- **Form:** SC + na- + noun, with coalescence na + i > ne, na + u > no, na + a > na; negative a- + SC + na-.
- **Use:** having, being with, and "and/with" between nouns.
- **Pitfalls:** all: no coalescence (na- + noun spelled apart); en, es, fr: looking for a verb "have".
- **Teach and prove:** possessions and family size; coalescence drills by vowel. Mastery: correct coalesced form on unseen nouns.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; forms attested in the map's example cell: *nabo* 'with them' [V-att: FLEURS]; *nginemoto* [I] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `locative-e-ini`
- **Form:** e- + stem + -ini for most nouns including um(u)- (classes 1/3) and ubu- nouns; o- for class 11 u(lu)- nouns and a few others (learn as chunks); with -o > -weni, -u > -wini and palatalisation (-mb- > -nj-, -ph- > -sh-, -b- > -tsh-, -m- > -ny-); some nouns take e- only.
- **Use:** one form covers at, in, to and from; the verb gives direction.
- **Pitfalls:** all: adding a preposition word; skipping palatalisation; en, fr: separate forms for to and from.
- **Teach and prove:** place nouns first as chunks, then rules by final vowel; listening for location. Mastery: correct locative for regular nouns, chunks for the irregular ones.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; forms attested in the map's example cell: *ekhaya*, *esikoleni*, *edolobheni* [V-att: FLEURS]; *eThekwini*, *eGauteng* [V-att: Isolezwe] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `future-zo`
- **Form:** SC + -zo- + stem (contracted from -za uku-); 1sg ngizo-.
- **Use:** near and general future, plans and promises.
- **Pitfalls:** all: keeping uku- in full; using -ya- with -zo-.
- **Teach and prove:** weekend-plan tasks; transformation from present. Mastery: -zo- used correctly for plans in short writing.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; *Complete Zulu* (CZ), not opened [I]; forms attested in the map's example cell: *kuzoba*, *uzoba* [V-att: FLEURS]; *ngizohamba* [I] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `recent-past-ile`
- **Form:** disjoint -ile (phrase-final), conjoint -e (followed). Contracted perfects (labels): -hlala > -hlezi, -lala > -lele, -khathala > -khathele, -ma > -mi.
- **Use:** today's events; on stative verbs the perfect expresses a **present state** (tired, sitting, standing, asleep), the trap `feelings-vocab` flags.
- **Pitfalls:** all: -ile before an object; en: expecting a separate auxiliary.
- **Teach and prove:** "what did you do today" tasks; long/short choice. Mastery: correct alternation in 80% of items.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; teaching notes AI-written, unchecked [I].

### `imperative-zu`
- **Form:** bare stem (sg), stem + -ni (pl); yi- before monosyllabic stems, y- before vowel-initial stems; OC + stem + -e when an object concord is present; woza/wozani for 'come' (yiza heard as a variant, recognition); softeners ake and the ngicela frame.
- **Use:** direct commands are fine among equals and to children; elders get requests (`polite-requests`).
- **Pitfalls:** all: bare commands to elders; missing yi- on -dla; yi- instead of y- on vowel stems; final -a kept after an object concord.
- **Teach and prove:** classroom and direction instructions; plural for groups. Mastery: rec + recall of sg/pl, yi-/y- and OC + -e forms; prod: softener used with an elder in role-play.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; *Complete Zulu* (CZ), not opened [I]; teaching notes AI-written, unchecked [I].

### `infinitive-uku`
- **Form:** uku- + stem + -a; ukw- before a vowel-initial stem; class 15 noun.
- **Use:** after -funa, -thanda, -azi, -ya; also the dictionary-entry form and a noun.
- **Pitfalls:** all: conjugating the second verb; en: separate "to".
- **Teach and prove:** want/like + activity chunks. Mastery: infinitive after the A1 verbs in free speech.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; forms attested in the map's example cell: *ukudla*, *ukuhamba* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `object-concord-chunks`
- **Form:** fixed chunks with -m-, -ku-, -ngi- before the stem (love, know, help).
- **Use:** the high-frequency social chunks before the system (A2).
- **Pitfalls:** all: putting the object concord after the verb; en: free pronoun as object.
- **Teach and prove:** chunk recognition and recall; note that the imperative chunk with an OC ends in -e (`imperative-zu`). Mastery: rec + recall of the taught chunks; prod use of one in a scene.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; forms attested in the map's example cell: *ngiyamthanda* [V-att: FLEURS]; *ngiyakuthanda* [I] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `numbers-with-nouns-zu`
- **Form:** 'one' with a noun is -dwa (oyedwa, eyodwa) or the bare prefix + -nye (munye, inye); counting 'one' is kunye; -bili, -thathu, -ne, -hlanu take the adjective concord (ababili, ezimbili); English numbers accepted.
- **Use:** counting people and things; prices and times mostly in English in speech [I] (map judgement call 3).
- **Pitfalls:** all: invariant numbers; nasal assimilation in class 10; using omunye (another, `quantifiers-onke-nye`) for 'one'.
- **Teach and prove:** count-and-say with pictures; English allowed for prices. Mastery: agreeing 1–5 for the A1 classes.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; English numbers in speech [I] (verify); forms attested in the map's example cell: *ababili*, *ezimbili* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `conjunctions-na-futhi-kodwa`
- **Form:** na- (coalescing), futhi, kanye (na-), kodwa, noma.
- **Use:** joining nouns (na-) and clauses (futhi, kodwa); noma also "even if" later. Among the top FLEURS words [V-doc map]; noma, ukuthi, kanye, uma, futhi head the NCHLT form list too [V computed §4.4].
- **Pitfalls:** all: using na- between clauses; en: "and" as a free word between nouns.
- **Teach and prove:** sentence-joining items with these labels. Mastery: correct choice of na- vs futhi.
- **Sources:** map row: FLEURS count [M]; Poulos and Msimang 1998 (PM98), not opened [I]; forms attested in the map's example cell: *futhi*, *kanye*, *kodwa*, *noma* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `descriptive-copulative-zu`
- **Form:** A1: predicative concord + the eight adjective stems, and SC + se- + locative (ngise-, use-, buse-). Relative-stem predicates (colours, -mnandi) are taught as whole chunks and analysed at A2 `relative-stems-zu`.
- **Use:** saying what something is like and where someone is; the A1 complement to `copulative-ngu-yi`.
- **Pitfalls:** all: using the attributive form (with initial vowel) predicatively; using ngu- for description; dropping se-.
- **Teach and prove:** picture description and "where are you" items; contrast attributive vs predicative. Mastery: correct predicative form for two adjective stems and the se- locative.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; teaching notes AI-written, unchecked [I].

### `everyday-vocab`
- **Form:** the top ~300 lemmas of the frequency plan (§4) that are not owned by a themed id, with function words pinned (futhi, kodwa, uma, lapho, ukuthi, manje, kakhulu). Size target: ~300 lemmas within the A1 band (ranks 1–1,000, §4.6). Each entry carries: lemma (stem + class pair for nouns, root for verbs), citation form, tone pattern (audio, not marked), origin tag (Bantu, English, Afrikaans), register flag.
- **Use:** situations and scope (map): The highest-frequency words of everyday isiZulu, from the spoken frequency list once it exists, with function words pinned.
- **Pitfalls:** all: storing an inflected form (with its concord or locative) as the word instead of the stem with its class pair; trusting raw corpus rank, which the government-heavy NCHLT companion skews (`frequency/zu.md`, Checks); en: expecting one form per word.
- **Teach and prove:** spaced recall from audio and image; morpheme-aware tap glosses. Mastery: rec of 90% in context and recall of 80% from audio or image, on two days.
- **Sources:** map row: frequency plan, `frequency/zu.md` [V-doc]; forms attested in the map's example cell: *kakhulu*, *manje*, *izolo* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `numbers-time`
- **Form:** isiZulu 1–10, ngo- with times and days, isikhathi; English clock times and prices as heard. Size target: ~40 items. Band: A1, survival. Each entry carries: class (numerals 6–10 are nouns), English equivalent used in speech, audio.
- **Use:** situations and scope (map): Counting 1–10 in isiZulu, clock times and prices as heard (often in English), ngo- for at, and isikhathi.
- **Pitfalls:** all: forcing isiZulu numerals for clock times and prices that speakers say in English, or English in formal items; treating numerals 6–10 (nouns) like the agreeing 1–5; missing the coalescence of ngo- with the time word.
- **Teach and prove:** listening for numbers in both languages; prices at a spaza. Mastery: understands prices and times said either way.
- **Sources:** map row: [I]; forms attested in the map's example cell: *isikhathi* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `family-vocab`
- **Form:** umama, ubaba, ugogo, umkhulu, ingane, abazali, umfowethu, udadewethu, umfana, intombazane, kin plurals in 2a (o-); the special kin possessives umame, unyoko, uyihlo, unina, uyise as citation forms. Size target: ~30. Each entry carries: class 1a/2a marking, possessive short forms, address use (vocative) link to `kin-and-respect-address-zu`.
- **Use:** situations and scope (map): umama, ubaba, ugogo, umkhulu, ingane, izingane, abazali, umfowethu and udadewethu, and the special kin possessives (umame, unyoko, uyihlo, unina, uyise) as citation forms; family words double as respectful address (register).
- **Pitfalls:** en: brother/sister terms depend on the speaker's sex in some forms [I] (verify); all: *umfowethu* and *udadewethu* contain -ethu 'our' and are the usual 'my brother', 'my sister' [I].
- **Teach and prove:** family-tree tasks. Mastery: describes own family with correct plurals.
- **Sources:** map row: [I]; forms attested in the map's example cell: *umama*, *ingane*, *izingane*, *umfana*, *indoda* [V-att: FLEURS]; *abazali* [V-att: Ilanga] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `food-drink-vocab`
- **Form:** ukudla, amanzi, inyama, isinkwa, uphuthu (verify), itiye, ubisi, staples and eating verbs. Size target: ~50. Each entry carries: class pair, mass/count note, origin tag.
- **Use:** situations and scope (map): ukudla, amanzi, staple foods (uphuthu, inyama, isinkwa), tea and drinks; eating together.
- **Pitfalls:** all: amanzi (water) is class 6, plural in form, and takes plural concords; loans (itiye) need their class prefix; uphuthu is unverified (map judgement call 2).
- **Teach and prove:** menu and shop recognition. Mastery: orders and names staples.
- **Sources:** map row: [I]; forms attested in the map's example cell: *ukudla*, *amanzi* [V-att: FLEURS]; *uphuthu*, *inyama* [I] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `home-vocab`
- **Form:** ikhaya, indlu, rooms, furniture, household objects; many loans (itafula, ifasitela) [I]. Size target: ~40. Each entry carries: class pair, loan origin, locative form.
- **Use:** situations and scope (map): ikhaya, indlu, rooms, furniture and household objects.
- **Pitfalls:** all: dropping the class prefix of loans (itafula, ifasitela); not applying the -ini sound changes when the room becomes a locative.
- **Teach and prove:** label-the-room; locative practice. Mastery: describes the home with locatives.
- **Sources:** map row: [I]; forms attested in the map's example cell: *ikhaya*, *ekhaya* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `colors-vocab`
- **Form:** -mhlophe, -mnyama, -bomvu, -luhlaza (blue/green, one stem), -phuzi; whole forms first. Size target: ~10 stems. Each entry carries: stem, relative concord pattern, the blue/green note.
- **Use:** situations and scope (map): Colour words are relative stems (-mhlophe, -mnyama, -bomvu, -luhlaza) taking the relative concord; taught as whole forms first.
- **Pitfalls:** en, fr, es, pt-BR, hi, zh-Hans: expecting separate blue and green words; using the adjective concord.
- **Teach and prove:** colour-object matching, then relative concord at A2. Mastery: rec of the stems and whole forms, recall of 8 of 10 whole forms from an image.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; teaching notes AI-written, unchecked [I].

### `body-vocab`
- **Form:** ikhanda, isandla, unyawo, amehlo, and pain with -buhlungu. Size target: ~30. Each entry carries: class pair (irregular plurals flagged), locative.
- **Use:** situations and scope (map): Body parts, saying what hurts (kubuhlungu).
- **Pitfalls:** all: irregular plurals (flagged per entry); -buhlungu is a relative stem, so *kubuhlungu* is a descriptive copulative, not a verb (other complaints do use verbs, such as -qaqamba 'ache' or the passive -phethwe) [I]; en, es, fr, pt-BR: translating 'my head hurts' word for word.
- **Teach and prove:** point-and-name; clinic role-play. Mastery: says what hurts.
- **Sources:** map row: [I]; teaching notes AI-written, unchecked [I].

### `clothing-vocab`
- **Form:** izingubo, shoes, shirt, loan-based items with class prefixes. Size target: ~25. Each entry carries: class pair, origin tag, hyphen rule where vowel-initial loans.
- **Use:** situations and scope (map): Clothes and shoes; many are English loans with a class prefix.
- **Pitfalls:** all: keeping an English plural -s instead of the class plural prefix; forgetting the hyphen before a vowel-initial loan stem.
- **Teach and prove:** shopping image recognition. Mastery: names worn items.
- **Sources:** map row: [I]; teaching notes AI-written, unchecked [I].

### `weather-vocab`
- **Form:** rain (-na with class 5 subject), sun, cold, heat, wind; weather as a greeting topic. Size target: ~20. Each entry carries: verb vs noun use, class.
- **Use:** situations and scope (map): Rain, sun, cold and heat; weather is a standard opener after greetings.
- **Pitfalls:** all: raining is usually the verb -na with the class 5 subject concord li- (of *izulu*), or with *imvula* as subject, never a noun with a verb for 'fall' [I]; en, fr, es, pt-BR: looking for a dummy 'it'.
- **Teach and prove:** weather icons to word; listening to a forecast clip. Mastery: rec 80% on forecast items, recall 80% of the ~20 items from icons.
- **Sources:** map row: [I]; teaching notes AI-written, unchecked [I].

### `places-town-vocab`
- **Form:** idolobha, isikole, isitolo, the taxi rank, umtholampilo (clinic) [I], isonto (church). Size target: ~40. Each entry carries: class pair and locative form (taught together).
- **Use:** situations and scope (map): idolobha, isikole, isitolo, the taxi rank, the clinic and the church, mostly met as locatives.
- **Pitfalls:** all: place nouns are mostly heard as locatives, so learners cannot recover the citation form; isonto is both week and church, iSonto is Sunday.
- **Teach and prove:** map tasks with locatives. Mastery: names and locates places.
- **Sources:** map row: [I]; forms attested in the map's example cell: *edolobheni*, *esikoleni* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `directions-vocab`
- **Form:** left, right, straight on, near (eduze), far (kude), kuphi; landmarks. Size target: ~20. Each entry carries: locative or adverb status.
- **Use:** situations and scope (map): Left, right, straight on, near and far; asking kuphi.
- **Pitfalls:** all: eduze and kude take na- or kwa- when the reference point is named (A2 `locative-adverbs-kwa-zu`), though both also stand alone [I]; -phi attaches to the verb rather than standing first; the left and right terms are unverified [I].
- **Teach and prove:** follow-the-route listening. Mastery: follows and gives two-step directions.
- **Sources:** map row: [I]; forms attested in the map's example cell: *kuphi* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `jobs-vocab`
- **Form:** uthisha, udokotela, iphoyisa [V-att], umshayeli, umhlengikazi; agent nouns in um-...-i preview. Size target: ~25. Each entry carries: class pair, loan origin, -kazi feminine where used.
- **Use:** situations and scope (map): Common jobs; nouns in um-/aba- for people.
- **Pitfalls:** all: class 1a loans (udokotela) take 2a plurals in o-, not aba-; -kazi feminine is not used on every job noun.
- **Teach and prove:** "what do you do" tasks. Mastery: states own and family jobs.
- **Sources:** map row: [I]; forms attested in the map's example cell: *iphoyisa* [V-att: Isolezwe]; *uthisha* [I] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `days-months-seasons`
- **Form:** uMsombuluko, uLwesibili to uLwesihlanu, uMgqibelo, iSonto; month names (English-derived and traditional); four seasons. Size target: ~30. Each entry carries: capital inside the word, class, both month systems tagged.
- **Use:** situations and scope (map): The days of the week (Monday is uMsombuluko; Tuesday to Friday count from it), iSonto for Sunday and week, and English-derived month names alongside the traditional ones.
- **Pitfalls:** all: capitalising the prefix instead of the stem; confusing isonto (week, church) and iSonto (Sunday).
- **Teach and prove:** calendar tasks. Mastery: reads and says days and dates (verify the day names, map judgement call 2).
- **Sources:** map row: [I]; forms attested in the map's example cell: *isonto* [V-att: FLEURS]; *uMsombuluko* [I] (verify) (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `common-adjectives`
- **Form:** the adjective stems plus frequent relative stems (-mnandi, -banzi) and adverbs kahle, kabi. Size target: ~30. Each entry carries: adjective vs relative stem tag (decides the concord).
- **Use:** situations and scope (map): Big, small, many, good, old, new, nice (-mnandi): a mix of adjective and relative stems.
- **Pitfalls:** all: giving a relative stem (-mnandi) the adjective concord or an adjective stem the relative concord; the entry's stem-type tag decides.
- **Teach and prove:** opposites pairs; describe-the-picture. Mastery: uses eight stems with correct concord type.
- **Sources:** map row: [I]; forms attested in the map's example cell: *kahle* [V-att: FLEURS]; *-mnandi* [I] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `common-verbs`
- **Form:** the 40–60 most frequent verb roots (-hamba, -za, -dla, -funa, -azi, -bona, -thi, -enza, -sebenza, -hlala). Size target: ~60. Each entry carries: root, monosyllabic or vowel-initial flag (affects imperative, infinitive, passive), recent-past form.
- **Use:** situations and scope (map): The 40–60 most frequent verb stems (go, come, eat, want, know, see, say, do, work, live).
- **Pitfalls:** all: monosyllabic roots (-dla, -za) change in the imperative (yi-) and passive (-iwa), and vowel-initial roots (-azi, -enza) in the imperative (y-), the infinitive (ukw-) and the passive, and learners apply the regular pattern [I]; en: one English verb for several isiZulu roots (see B1 `confusable-verbs-zu`).
- **Teach and prove:** verb-in-frame recall; conjugation by tap. Mastery: uses 40 roots in the A1 tenses.
- **Sources:** map row: frequency plan, `frequency/zu.md` [V-doc]; forms attested in the map's example cell: *kusho* [V-att: FLEURS]; *-hamba*, *-funa* [I] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `alphabet-and-spelling-aloud`
- **Form:** letter values that differ from en/pinyin/Romance reading: c, q, x as clicks; hl, dl, ph, th, kh, bh, sh, ny as single sounds. Pairs and families: click letters vs k; digraph vs two letters.
- **Use:** The Latin alphabet as isiZulu uses it, letter names, digraphs (hl, dl, ph, th, kh, bh, sh, ny) and conjunctive spelling; capital letters inside words (eThekwini, isiZulu). Full notes: `phonology/zu.md`, Concept notes.
- **Pitfalls:** zh-Hans: pinyin values for c, q, x (affricates, not clicks); hi: Hinglish spelling habits for c, q, x; en, es, fr, pt-BR: reading hl, dl, ph, th, kh, bh as two sounds and th as English th.
- **Teach and prove:** spell your name; read short conjunctive words aloud. Mastery: reads unseen two-syllable words correctly. Scoring today: transcript-only today (did the recogniser hear the right word); spelling-aloud tasks scored by letter sequence.
- **Sources:** map row: PanSALB rules [V existence]; forms attested in the map's example cell: *eThekwini* [V-att: Isolezwe] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `question-intonation`
- **Form:** statement vs untagged yes/no question; contour not confirmed with reference audio (map judgement call 7). Pairs and families: same words, two contours; with and without a tag.
- **Use:** Yes/no questions without a tag are marked by intonation (working hypothesis: less penultimate lengthening and a higher pitch register, to verify with reference audio); hear and imitate the difference from a statement. Full notes: `phonology/zu.md`, Concept notes.
- **Pitfalls:** en, es, fr, pt-BR: a native final rise on every question; en, fr: expecting subject-verb inversion; zh-Hans: expecting a particle to be required.
- **Teach and prove:** "question or statement?" listening. Mastery: 80% discrimination. Scoring today: listening discrimination only at launch; outside level-up (D8).
- **Sources:** map row: [I] (verify the contour); teaching notes AI-written, unchecked [I].

### `five-vowels-zu`
- **Form:** five full vowels in every syllable; final vowels carry grammar (-a, -e, -i, -ile). Pairs and families: final -a vs -e vs -i (indicative, subjunctive, negative).
- **Use:** a, e, i, o, u, with no reduction; e and o vary slightly in height, not scored; final vowels carry grammar (-a, -e, -i, -ile). Full notes: `phonology/zu.md`, Concept notes.
- **Pitfalls:** pt-BR: vowel reduction and nasal vowels; en: unstressed vowels reduced to schwa; fr: nasalising a vowel before n or m [I].
- **Teach and prove:** final-vowel discrimination. Mastery: hears and says the final vowel that marks negation. Scoring today: transcript-level (wrong final vowel = wrong word form); raised e/o variants not scored.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; teaching notes AI-written, unchecked [I].

### `penultimate-stress-zu`
- **Form:** stress and length on the penultimate syllable; shifts with suffixes (-ni, -ile, -yo). Pairs and families: stem vs stem + suffix; syllabic m counted (A2 `syllabic-nasals-and-prenasalised-zu`).
- **Use:** Stress and lengthening on the second-to-last syllable of the word or phrase, which shifts when suffixes are added. Full notes: `phonology/zu.md`, Concept notes.
- **Pitfalls:** fr: final stress; en: stress kept on the stem's syllable; all: not moving the stress when a suffix is added.
- **Teach and prove:** clap-the-stress; imitation as practice only (no evidence). Mastery: 80% on 'which syllable is long' listening discrimination. Scoring today: not scored at launch; modelled in audio.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; penultimate stress with phrase-final lengthening checked against Wikipedia "Zulu language" (Stress) [V Wikipedia "Zulu language", en.wikipedia.org/wiki/Zulu_language, read 2026-12-09]; the shift with suffixes is I; teaching notes AI-written, unchecked [I].

### `clicks-c-q-x`
- **Form:** dental c, postalveolar q, lateral x; and click vs k/t substitution. Pairs and families: c vs q vs x in otherwise similar stems; click vs no click.
- **Use:** Dental c, postalveolar q and lateral x: how each is made, heard and told apart; the feature learners fear most and the one that makes isiZulu recognisable. Full notes: `phonology/zu.md`, Concept notes.
- **Pitfalls:** all six: replacing clicks with k or t; zh-Hans: pinyin c, q, x; en: using the tut-tut noise only in isolation, not inside words.
- **Teach and prove:** articulation videos, then three-way discrimination, then imitation. Mastery: 80% three-way discrimination. Production is reported ('recogniser heard the target word') but not required. Scoring today: transcript-only: the recogniser decides whether the click word was heard; generous at A1 (right click place). Phoneme scoring later (§3).
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; places of articulation checked against Wikipedia "Zulu language" (Phonology, Orthography), read 2026-12-09 [V Wikipedia "Zulu language", en.wikipedia.org/wiki/Zulu_language, read 2026-12-09]; teaching notes AI-written, unchecked [I].

### `lateral-fricatives-hl-dl`
- **Form:** voiceless hl vs voiced dl vs l, sh, s. Pairs and families: hl vs sh; dl vs l.
- **Use:** The voiceless and voiced lateral fricatives, frequent in core words (hlala, hlanu, -dla). Full notes: `phonology/zu.md`, Concept notes.
- **Pitfalls:** all: hl as sh, s or 'thl'/'kl'; dl as l or as d + l.
- **Teach and prove:** contrast listening; production in core words (-hlala, -dla). Mastery: recogniser accepts the taught words. Scoring today: transcript-only.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; hl and dl as lateral fricatives checked against Wikipedia "Zulu language" (consonant table, Orthography) [V Wikipedia "Zulu language", en.wikipedia.org/wiki/Zulu_language, read 2026-12-09]; forms attested in the map's example cell: *ukudla* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `aspiration-p-ph-t-th-k-kh`
- **Form:** plain (often ejective) p, t, k vs aspirated ph, th, kh. Pairs and families: p/ph, t/th, k/kh minimal pairs (to collect from the frequency list, not invented).
- **Use:** Plain (ejective-like) p, t, k against aspirated ph, th, kh; English speakers aspirate everything, French and Spanish speakers nothing. Full notes: `phonology/zu.md`, Concept notes.
- **Pitfalls:** en: aspirating plain p, t, k; es, fr, pt-BR: no aspiration on ph, th, kh; en, es, fr, pt-BR: th as English th or plain t; zh-Hans, hi: an advantage (native contrast).
- **Teach and prove:** en: suppress aspiration on plain stops; es, fr, pt-BR: add it on ph/th/kh; zh-Hans, hi: map from native contrast. Mastery: discrimination 80%. Scoring today: transcript-only.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; plain (ejective) versus aspirated stops checked against Wikipedia "Zulu language" (consonant table notes) [V Wikipedia "Zulu language", en.wikipedia.org/wiki/Zulu_language, read 2026-12-09]; learner-language remarks I; teaching notes AI-written, unchecked [I].

### `introducing-yourself`
- **Form:** name frame (igama + possessive -mi + copulative ngu-), origin (-vela + locative), residence (-hlala + locative), job.
- **Use:** first meeting, class, family visit.
- **Pitfalls:** register slips: greet first; to elders, use the plural of respect from A2.
- **Teach and prove:** guided self-introduction; mastery: a four-part introduction without prompts.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; teaching notes AI-written, unchecked [I].

### `likes-and-dislikes`
- **Form:** -thanda (long form alone, short form + object), negative angi-...-i, -thanda + uku-.
- **Use:** food, music, sport preferences.
- **Pitfalls:** register slips: neutral.
- **Teach and prove:** preference surveys; mastery: three likes and dislikes with correct long/short and negative.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; teaching notes AI-written, unchecked [I].

### `everyday-transactions`
- **Form:** ngicela + noun, -funa, malini, numbers (English accepted), thanks.
- **Use:** spaza shop, market, minibus-taxi fare.
- **Pitfalls:** register slips: greet before asking; kin-term address to the seller.
- **Teach and prove:** role-play with a scripted partner; mastery: completes a purchase and a fare exchange.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; teaching notes AI-written, unchecked [I].

### `simple-online-posts`
- **Form:** recent past -ile, greeting words, emoji; mixed English accepted.
- **Use:** WhatsApp status, short posts about the day.
- **Pitfalls:** register slips: informal only.
- **Teach and prove:** write a two-line post; mastery: understandable post with correct past form.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; teaching notes AI-written, unchecked [I].

### `relaying-simple-information`
- **Form:** -thi (says), locatives, numbers.
- **Use:** passing on a name, number, price, time or place.
- **Pitfalls:** register slips: neutral.
- **Teach and prove:** read a sign, tell a partner; mastery: accurate relay of three facts.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; teaching notes AI-written, unchecked [I].

### `greetings-politeness`
- **Form:** sawubona (one) vs sanibonani (several, or respect), yebo reply, unjani with ngikhona or ngiyaphila, ngiyabonga, the hamba/sala leave-taking pair.
- **Use:** every encounter; greeting before any request is required.
- **Pitfalls:** register slips: the plural greeting to elders is safer; skipping the greeting is rude.
- **Teach and prove:** greeting sequences by picture context; mastery: correct sg/pl choice and full exchange.
- **Sources:** map row: [I]; forms attested in the map's example cell: *sawubona*, *yebo* [V-att: FLEURS]; *sanibonani*, *ngiyabonga* [I] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `kin-and-respect-address-zu`
- **Form:** baba, mama, gogo, mkhulu, bhuti, sisi, mfana, ntombazane (vocatives without the initial vowel; citation form intombazane, variant intombazana).
- **Use:** addressing strangers and elders.
- **Pitfalls:** register slips: never an elder's first name; bhuti and sisi for peers slightly older.
- **Teach and prove:** choose-the-address from age pictures; mastery: right term in 90% of items.
- **Sources:** map row: [I]; teaching notes AI-written, unchecked [I].

### `standard-and-urban-zulu-awareness`
- **Form:** standard (school, Isolezwe, SABC) vs urban (English insertions, slang).
- **Use:** learners hear mixed city speech in the feed from day one.
- **Pitfalls:** register slips: both are real isiZulu; formal items expect the standard.
- **Teach and prove:** label clips as standard or urban (recognition); mastery: 80% correct labelling.
- **Sources:** map row: [I]; teaching notes AI-written, unchecked [I].


## A2

### `noun-classes-full-zu`
- **Form:** adds 1a/2a u-/o- (kin, names, many loans), 3/4 um(u)-/imi-, 11/10 u(lu)-/izi(n)-, 14 ubu- (abstracts), 15 uku- (infinitives), 17 ku- (locative), and loan placement (mostly 5/6, 7/8, 9/10, 1a/2a).
- **Use:** completes the class inventory used for agreement; semantic tendencies are aids only.
- **Pitfalls:** all: 1a plurals with aba- instead of o-; class 11 plurals in class 10 forgotten; class 3 confused with class 1 (same prefix, different concords).
- **Teach and prove:** class 1 vs 3 minimal sets with their concords; plural recall. Mastery: correct class concord on unseen nouns with regular prefixes.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; forms attested in the map's example cell: *abalandeli* [V-att: Ilanga]; *ugogo*/*ogogo* [I] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `class-agreement-zu`
- **Form:** subject concords for all classes (u-, i-, li-, a-, si-, zi-, i-, zi-, lu-, bu-, ku-) and their spread to adjective, relative, possessive, demonstrative and pronoun.
- **Use:** one noun's class runs through the clause; the backbone of reading.
- **Pitfalls:** all: person concords (ba-) for non-human plurals; class 3 nouns given class 1 concords.
- **Teach and prove:** concord-chain building, error spotting in short labelled phrases. Mastery: 85% agreement across a three-word chain in writing.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; forms attested in the map's example cell: *izinto* + *zi-* (verify example) [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `object-concords-zu`
- **Form:** -ngi-, -ku-, -m(u)-, -si-, -ni-, -ba- and class forms (-wu-, -yi-, -li-, -wa-, -si-, -zi-, -lu-, -bu-, -ku-) before the stem. The OC does not itself trigger -ya-: the usual rule holds (phrase-final verb or dislocated object → long form; adverb or new material after the verb → short form).
- **Use:** marks a known or topical object; with a postposed noun it doubles the object (see `subject-inversion-and-topic-zu`).
- **Pitfalls:** all: free pronoun after the verb; wrong class OC; en, fr: object after the verb only.
- **Teach and prove:** replace-the-object items; listening for the OC. Mastery: correct OC for persons and five classes.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; forms attested in the map's example cell: *ngiyamthanda* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `remote-past-a`
- **Form:** SC fused with -a- (nga-, wa-, wa- for class 1, sa-, na-, ba-, kwa-, za-...); final -a.
- **Use:** events before today and narrative; wathi and bathi frame reported speech [V-att].
- **Pitfalls:** all: confusing 2sg and class 1 forms (both wa-, distinguished by tone and context); mixing with -ile for yesterday.
- **Teach and prove:** today vs yesterday sorting; narrative retell with labels. Mastery: correct tense choice by time reference.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; forms attested in the map's example cell: *wathi*, *bathi*, *kwaba* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `negative-past-and-future`
- **Form:** a- + SC + stem + -anga (recent); a- + SC + -a- + stem + -anga (remote); a- + SC + -zuku- + stem (future); ngeke/angeke + subjunctive; emphatic past a- + SC + -zange + subjunctive; 'never (before)' a- + SC + -kaze + subjunctive; 'not yet' (a- + SC + -ka- + stem + -i) as a recognised chunk, analysed at B1 `exclusive-ka-not-yet`.
- **Use:** didn't, won't, will never; -zange is very common in speech and narrative for 'did not (at all)'; -kaze for 'never, not ever'.
- **Pitfalls:** all: -ile kept in the negative; -zo- in the negative future.
- **Teach and prove:** transformation chains; -zange and -kaze as chunks first. Mastery: rec + recall of the negative of the three tenses; prod use of one -zange or -kaze form; 'not yet' chunk rec only.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; forms attested in the map's example cell: *ngeke*, *angeke* [V-att: FLEURS]; *angihambanga* [I] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `possessive-concord-of`
- **Form:** concord of the possessed (wa-, ba-, ya-, la-, a-, sa-, za-, lwa-, ba-, kwa-) + possessor with coalescence; ka- before class 1a possessors.
- **Use:** "of" relations; agrees with the possessed.
- **Pitfalls:** all: no coalescence; agreeing with the possessor; missing ka- with names and kin.
- **Teach and prove:** build-the-possessive from two nouns. Mastery: correct concord and vowel for unseen pairs.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; forms attested in the map's example cell: *zezingozi* [V-att: FLEURS]; *inkinga yamanzi* [V-att: Ilanga] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `locative-ku-people`
- **Form:** ku- + noun without initial vowel (persons, 1a), ki- + pronoun (kimi, kuwe, kuye...), kwa- for "at X's place" and named areas.
- **Use:** to, at, from a person; e-...-ini is never used with people.
- **Pitfalls:** all: e-...-ini on person nouns; wrong pronoun form after ku-.
- **Teach and prove:** going-to-someone tasks. Mastery: correct choice between e-...-ini and ku-.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; forms attested in the map's example cell: *kuye*, *kimi* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `relative-stems-zu`
- **Form:** relative concord (o-, aba-, o-, e-, eli-, a-, esi-, ezi-, e-, ezi-, olu-, obu-, oku-) + relative stem (-mnandi, -bomvu, -banzi, -lula).
- **Use:** the large open class of describing words; colours belong here.
- **Pitfalls:** all: using the adjective concord with relative stems; dropping the concord.
- **Teach and prove:** sort stems into adjective vs relative; describe-the-object. Mastery: correct concord type for ten stems.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; teaching notes AI-written, unchecked [I].

### `subjunctive-zu`
- **Form:** SC + stem + -e; 1sg ngi-, class 1 a-; hortative ma- + SC (masi-, mangi-); negative -nga-...-i (A2 `prohibitions-musa-zu`).
- **Use:** after ukuze, -funa ukuthi, in sequences of commands, polite requests and suggestions.
- **Pitfalls:** all: indicative -a after ukuze; class 1 u- instead of a-.
- **Teach and prove:** purpose and suggestion items. Mastery: correct mood after the three triggers.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; forms attested in the map's example cell: *ukuze* [V-att: FLEURS]; *masihambe* [I] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `potential-nga`
- **Form:** SC + -nga- + stem; negative SC + -nge- + stem + -e; ukwazi for knowing how.
- **Use:** can, could, may, possibility, permission questions.
- **Pitfalls:** all: confusing -nga- potential with negative -nga-; en: separate "can" word.
- **Teach and prove:** permission and ability tasks. Mastery: correct affirmative and negative potential.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; forms attested in the map's example cell: *kungenzeka* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `passive-w`
- **Form:** -w- before final -a; -iwa after monosyllabic and vowel-initial stems; palatalisation of labials (-ph- > -shw-, -b- > -tshw-, -m- > -nyw-).
- **Use:** very frequent in news (kuthiwa, kwenziwa [V-att]); agent at B2 (`passive-agent-ngu`).
- **Pitfalls:** all: no palatalisation; zh-Hans, en: building a passive with an auxiliary.
- **Teach and prove:** active-to-passive on high-frequency stems; news headline reading. Mastery: recognises passives in headlines; produces regular ones.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; forms attested in the map's example cell: *kwenziwa*, *kuthiwa*, *ebizwa* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `applicative-el`
- **Form:** -el- before final vowel (-thengela, -bhalela); -el- + -w- for applied passive.
- **Use:** for, to, at, on behalf of; adds a beneficiary or direction.
- **Pitfalls:** all: separate "for" word; en, fr: putting the beneficiary after a preposition.
- **Teach and prove:** buy-for-someone tasks. Mastery: correct applicative with an OC for the beneficiary.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; teaching notes AI-written, unchecked [I].

### `comparison-kuno`
- **Form:** kuna-/kune-/kuno- (coalesced with the compared noun's initial vowel), kakhulu, -dlula, -ngcono.
- **Use:** more than, better than; often the descriptive copulative + kuno-.
- **Pitfalls:** all: no coalescence; es, fr: separate "more" word.
- **Teach and prove:** compare-two-pictures. Mastery: correct comparative frame with three stems.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; forms attested in the map's example cell: *kakhulu* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `time-clauses-uma-lapho`
- **Form:** uma and lapho + participial verb, taught as chunks for 1sg, 2sg and class 1 (e-); the subjunctive prerequisite in the map is ordering only (the subjunctive is **not** used here).
- **Use:** when and if; taught as patterns before `participial-mood-zu`.
- **Pitfalls:** all: indicative instead of participial; uma with subjunctive.
- **Teach and prove:** routine tasks with "when". Mastery (A2, resolver change): rec + recall of uma/lapho with the participial chunks for 1sg, 2sg and class 1; one prod use. The full participial concord set is mastery evidence for B1 `participial-mood-zu`.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; forms attested in the map's example cell: *uma*, *lapho* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `obligation-kufanele`
- **Form:** kufanele, kumele, kumelwe + subjunctive (or uku-).
- **Use:** must, should, need to; frequent in notices (the NCHLT government corpus ranks kufanele and kumele in its top ten forms [V computed §4.4]).
- **Pitfalls:** all: indicative after kufanele; conjugating kufanele for person.
- **Teach and prove:** rule and advice tasks. Mastery: correct subjunctive after the three triggers.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; forms attested in the map's example cell: *kufanele*, *kumelwe*, *kumele* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `quantifiers-onke-nye`
- **Form:** -onke with concord (wonke, bonke, yonke, zonke, lonke, sonke, konke); -nye with adjective concord (omunye, abanye, ezinye); -phi (which).
- **Use:** all, every, other, some, which.
- **Pitfalls:** all: one form for all classes; -nye vs -dwa confusion.
- **Teach and prove:** concord drills with plural nouns. Mastery: correct -onke for six classes.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; forms attested in the map's example cell: *wonke*, *zonke*, *yonke*, *ezinye*, *abanye* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `reflexive-zi`
- **Form:** -zi- in the OC slot for all persons and classes; lexicalised -zizwa (feel).
- **Use:** self-directed action; feelings.
- **Pitfalls:** all: free reflexive pronoun; zh-Hans, en: "self" as separate word.
- **Teach and prove:** feelings and grooming tasks. Mastery: correct -zi- position.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; forms attested in the map's example cell: *ngizizwa* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `class-pronouns-zu`
- **Form:** wona, yona, lona, sona, zona, lona, bona, khona; with na- (nalo, naso, nazo).
- **Use:** it/they for things; emphasis and after na-.
- **Pitfalls:** all: using yena for things; class mismatch.
- **Teach and prove:** replace-the-noun items. Mastery: correct pronoun for six classes.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; forms attested in the map's example cell: *khona* [V-att: FLEURS]; *yona* [I] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `negative-indefinites-zu`
- **Form:** negative verb + augmentless noun (muntu, lutho as the nothing noun), akekho, akukho, neze, nhlobo, ngeke.
- **Use:** nobody, nothing, not at all, never.
- **Pitfalls:** all: keeping the initial vowel after the negative; es, fr, pt-BR: double negation calqued with an extra word.
- **Teach and prove:** answer-in-the-negative items. Mastery: correct augment drop and lutho use.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; teaching notes AI-written, unchecked [I].

### `prohibitions-musa-zu`
- **Form:** musa (sg), musani (pl) + uku- or subjunctive; negative subjunctive unga-...-i.
- **Use:** don't; softer prohibitions with ake + negative subjunctive; signs and rules.
- **Pitfalls:** all: present negative instead of prohibitive; -a kept after -nga-.
- **Teach and prove:** classroom and safety rules. Mastery: correct sg/pl prohibition.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; teaching notes AI-written, unchecked [I].

### `similarity-njenga-zu`
- **Form:** njenga- + noun with coalescence (njengo-, njenge-), -fana na-, ngokufanayo, njengoba (as, since) [V-att].
- **Use:** equality and likeness; njengoba also as a conjunction (B1).
- **Pitfalls:** all: no coalescence; confusing likeness with comparison kuno-.
- **Teach and prove:** "like X" picture pairs. Mastery: correct coalesced forms.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; forms attested in the map's example cell: *njengoba* [V-att: FLEURS]; *njengo-*, *njenge-* [I] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `numerals-above-five-and-ordinals-zu`
- **Form:** isithupha, isikhombisa, isishiyagalombili, isishiyagalolunye, ishumi; amashumi + numeral; ordinals with possessive concord (-okuqala, -esibili, -esithathu).
- **Use:** news, dates, formal text; English numbers dominate speech [I].
- **Pitfalls:** all: adjective concord on noun numerals; skipping the possessive in ordinals.
- **Teach and prove:** reading numbers in notices; ordinals for floors and dates. Mastery: reads numbers to 100 and ordinals 1–10.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; teaching notes AI-written, unchecked [I].

### `locative-adverbs-kwa-zu`
- **Form:** phezu, ngaphansi, eduze, phakathi, ngaphandle, phambi, emva, ngaphakathi + kwa- + noun (coalesced), or + the possessive pronoun for a pronoun object (the kwa- + -khe, -mi type).
- **Use:** spatial and temporal relations; ngaphandle also "without", emva also "after".
- **Pitfalls:** all: no kwa-; en, fr, es: one-word preposition calque.
- **Teach and prove:** where-is-it pictures. Mastery: six relations correct.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; teaching notes AI-written, unchecked [I].

### `duration-and-frequency-zu`
- **Form:** njalo, kaningi, kanye, kabili, kathathu, kusukela, kuze kube, ngo- + time or day.
- **Use:** how often, since when, until when.
- **Pitfalls:** all: using numerals without ka- for "times"; ngo- coalescence missed.
- **Teach and prove:** routine and schedule tasks. Mastery: describes frequency and duration of three activities.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; teaching notes AI-written, unchecked [I].

### `instrumental-nga-zu`
- **Form:** nga- + noun with coalescence (nge-, ngo-, nga-), ngesi- for languages, ka- adverbs (kahle, kancane, kakhulu), ngoku- + infinitive (manner).
- **Use:** by (transport), with (tool), in (language), manner.
- **Pitfalls:** all: na- (with = together) vs nga- (with = by means of); no coalescence.
- **Teach and prove:** transport and language tasks. Mastery: correct na-/nga- choice.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; forms attested in the map's example cell: *ngesiZulu*, *ngokushesha* [I]; *kahle* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `word-division-and-spelling-zu`
- **Form:** conjunctive word division (concords, markers, locatives, possessives joined); capital inside a word after a prefix; hyphen before vowel-initial loans, capitals and numerals (PanSALB rules, text not read [V-doc map]).
- **Use:** reading long words; writing formally; typing on any keyboard.
- **Pitfalls:** all: writing concords apart (disjunctive habit from Sotho or English); capitalising the prefix; zh-Hans: spacing by morpheme.
- **Teach and prove:** segment-the-word and join-the-morphemes tasks; flagged not failed below B2 (map §5.2). Mastery (A2, resolver change): rec 80% on segment-the-word for unseen words of the taught classes, recall of concord + stem joined in typed items, one prod use in a typed message. The B1 rule 'formal items written conjunctively' is a grading rule, not this concept's mastery. The S3 segmentation aid fades for a learner when this concept is mastered. A1 reading of conjunctive words is carried by `alphabet-and-spelling-aloud` plus the always-on segmentation aid.
- **Sources:** map row: PanSALB rules [V existence]; forms attested in the map's example cell: *eThekwini* [V-att: Isolezwe]; *i-albhamu* [V-att: Ilanga] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `shopping-money-vocab`
- **Form:** imali, change, price, rand and cents, spaza, market, supermarket terms; much English in speech. Size target: ~40. Each entry carries: class pair, English-in-speech flag.
- **Use:** situations and scope (map): imali, prices, rand and cents, change, spaza shops, markets and supermarket words, much of it English in speech.
- **Pitfalls:** all: insisting on isiZulu numerals for prices that are said in English, or the reverse in formal items; en: reading spaza as a generic word for any shop.
- **Teach and prove:** price listening in both languages. Mastery: completes a purchase with change.
- **Sources:** map row: [I]; forms attested in the map's example cell: *imali* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `travel-transport-vocab`
- **Form:** itekisi, ibhasi, imoto, isitimela, the rank, fares, minibus-taxi hand signs (culture note). Size target: ~35. Each entry carries: class, loan origin, locative.
- **Use:** situations and scope (map): Minibus taxis (itekisi) and their hand signs and ranks, buses, cars and trains.
- **Pitfalls:** en: itekisi is the minibus taxi, not a metered cab; all: 'by taxi' uses nga- (instrumental), not the e-...-ini locative.
- **Teach and prove:** route and fare tasks. Mastery: plans a trip by taxi.
- **Sources:** map row: [I]; forms attested in the map's example cell: *imoto*, *ibhasi*, *itekisi* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `health-vocab`
- **Form:** illness, the clinic, medicine, feeling better; -gula, umuthi (also tree and traditional medicine). Size target: ~35. Each entry carries: class, polysemy note (umuthi).
- **Use:** situations and scope (map): Illness, the clinic, medicine, feeling better.
- **Pitfalls:** all: umuthi means tree, medicine and traditional medicine, and context decides; en: doctor and traditional-healer words are not interchangeable [I].
- **Teach and prove:** clinic role-play. Mastery: describes symptoms.
- **Sources:** map row: [I]; forms attested in the map's example cell: *ezempilo* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `daily-routine-vocab`
- **Form:** waking, washing, cooking, working, sleeping verbs and times of day. Size target: ~35. Each entry carries: root, reflexive or applicative forms.
- **Use:** situations and scope (map): Waking, washing, work, school, cooking, sleeping.
- **Pitfalls:** es, fr, pt-BR: carrying the native reflexive over: washing and dressing are usually plain verbs (-geza, -gqoka) without the reflexive -zi- [I]; completed routine steps take the recent past; times of day need their locative or nga- forms.
- **Teach and prove:** routine narration. Mastery: describes a day with time words.
- **Sources:** map row: [I]; teaching notes AI-written, unchecked [I].

### `leisure-sports-vocab`
- **Form:** football (umdlali, umdlalo, abalandeli [V-att]), music, church, visiting. Size target: ~40. Each entry carries: class, loan origin.
- **Use:** situations and scope (map): Football (the PSL clubs and Bafana Bafana), music, church, visiting; sports words from Ilanga's sport pages.
- **Pitfalls:** all: club and team names keep their capital after a prefix; English sport words need a class prefix; en: Bafana Bafana is a name, not a phrase to translate.
- **Teach and prove:** match report listening. Mastery: talks about weekend leisure.
- **Sources:** map row: [I]; forms attested in the map's example cell: *umdlali*, *umdlalo*, *abalandeli* [V-att: Ilanga] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `describing-people`
- **Form:** height, build, age, character with adjective and relative stems. Size target: ~30. Each entry carries: stem type (adjective or relative).
- **Use:** situations and scope (map): Appearance and character with adjective and relative stems.
- **Pitfalls:** all: adjective against relative stem confusion as in `common-adjectives`; describing an elder's age or build bluntly is impolite (register).
- **Teach and prove:** describe-the-person. Mastery: five descriptors with correct concord.
- **Sources:** map row: [I]; teaching notes AI-written, unchecked [I].

### `feelings-vocab`
- **Form:** -jabula, -dabuka, -khathala, -thukuthela, -saba; -zizwa frame. Size target: ~25. Each entry carries: verb (stative recent past for states).
- **Use:** situations and scope (map): Happy, sad, tired, angry, scared; ngizizwa for how you feel.
- **Pitfalls:** states use the recent past, often a contracted perfect (-khathele, -hlezi: present state) [I]; see `recent-past-ile`.
- **Teach and prove:** emoji-to-word. Mastery: correct tense for states.
- **Sources:** map row: [I]; forms attested in the map's example cell: *ngiyajabula* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `nature-and-animals-vocab`
- **Form:** animals, cattle terms, land, rivers, mountains. Size target: ~40. Each entry carries: class (animals mostly 9/10), cultural note for cattle.
- **Use:** situations and scope (map): Animals, the land, mountains, rivers; cattle words matter culturally.
- **Pitfalls:** all: animals are mostly class 9/10, so the plural is izi(n)-, not ama-; cattle terms carry distinctions a generic word misses [I].
- **Teach and prove:** picture naming. Mastery: names 30 items.
- **Sources:** map row: [I]; forms attested in the map's example cell: *izilwane*, *emhlabeni* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `loanword-adaptation-zu`
- **Form:** class assignment of English and Afrikaans loans, vowel insertion into clusters, hyphen rule. Size target: pattern concept, ~30 model loans. Each entry carries: source word, origin tag, class.
- **Use:** situations and scope (map): How English and Afrikaans loans take a class prefix and isiZulu sounds (iphoyisa, ibheyili, inkontileka), and the hyphen before a vowel, a capital or a number (i-albhamu, nge-GNU).
- **Pitfalls:** all: dropping the class prefix on a loan, wrong vowel insertion in consonant clusters, and no hyphen before a vowel-initial stem, a capital or a number; en: assuming the English meaning survived.
- **Teach and prove:** guess-the-loan from audio; adapt an English word. Mastery: rec of adapted loans in headlines (80%), recall: give the class prefix and form for 10 model loans.
- **Sources:** map row: PanSALB hyphen rule [I] (verify); forms attested in the map's example cell: *iphoyisa*, *ibheyili* [V-att: Isolezwe]; *yi-albhamu*, *ngenkontileka*, *nge-GNU* [V-att: Ilanga] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `implosive-b-vs-bh`
- **Form:** implosive b vs depressor bh (slack or breathy-voiced stop that lowers the following tone). Pairs and families: b/bh in stems from the frequency list.
- **Use:** Implosive b against depressor bh (a slack or breathy-voiced stop that also lowers the following tone); the contrast separates words. Full notes: `phonology/zu.md`, Concept notes.
- **Pitfalls:** en: English b for both; hi: Hindi bh as a starting point, not identical (verify with learner-corpus audio); all: not hearing the lowered tone after bh.
- **Teach and prove:** hi: Hindi bh is a closer start than English b but not identical (verify with learner-corpus audio); en: English b is neither; discrimination then imitation. Mastery: 75% discrimination. Scoring today: transcript-only.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; b implosive, bh slack-voiced depressor checked against Wikipedia "Zulu language" (consonant table, Depressor consonants) [V Wikipedia "Zulu language", en.wikipedia.org/wiki/Zulu_language, read 2026-12-09]; teaching notes AI-written, unchecked [I].

### `click-variants-zu`
- **Form:** plain (c, q, x), aspirated (ch, qh, xh), voiced (gc, gq, gx), nasal (nc, nq, nx), and the voiced nasal series (ngc, ngq, ngx). Pairs and families: place-by-manner grid.
- **Use:** Each click in voiced (gc, gq, gx), nasal (nc, nq, nx), voiced nasal (ngc, ngq, ngx) and aspirated (ch, qh, xh) form; recognised at A2, produced as well as possible. Full notes: `phonology/zu.md`, Concept notes.
- **Pitfalls:** all: dropping the nasal of nc, nq, nx or the voicing of gc, gq, gx; inserting a vowel between n and the click.
- **Teach and prove:** grid listening, then production of the nasal series. Mastery: recognises variants in core words. Scoring today: transcript-only; generous until B1.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; the click series and spellings checked against Wikipedia "Zulu language" (Orthography table) [V Wikipedia "Zulu language", en.wikipedia.org/wiki/Zulu_language, read 2026-12-09]; teaching notes AI-written, unchecked [I].

### `tone-awareness-zu`
- **Form:** high vs low tone, unwritten; depressor consonants lower following tones. Pairs and families: the two u- subject concords; tone-only pairs (to be collected with audio).
- **Use:** isiZulu is tonal but writes no tone; some word pairs differ only in tone, and depressor consonants lower tone; heard in reference audio, not scored. Full notes: `phonology/zu.md`, Concept notes.
- **Pitfalls:** zh-Hans: expecting fixed lexical tones per syllable; en, es, fr, pt-BR, hi: hearing pitch as stress or emotion only.
- **Teach and prove:** zh-Hans: reassure but warn tone is grammatical too and shifts in context (high-tone shift, depressors, §3.1); listening discrimination. Mastery: hears the 2sg/class 1 contrast in context (80%). Scoring today: listening only, outside level-up (D8).
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; tonal, tone unwritten, depressors lower pitch checked against Wikipedia "Zulu language" (Tone, Depressor consonants) [V Wikipedia "Zulu language", en.wikipedia.org/wiki/Zulu_language, read 2026-12-09]; teaching notes AI-written, unchecked [I].

### `syllabic-nasals-and-prenasalised-zu`
- **Form:** syllabic m in um- before polysyllabic stems; prenasalised mb, nd, ng, nk, nj, ny word-initially. Pairs and families: um- + consonant vs umu- + consonant.
- **Use:** The syllabic nasal of um- before consonant-initial stems (counted as a syllable, so it can carry the penultimate stress), the prenasalised clusters mb, nd, ng, nk, nj, ny at the start of words and syllables, and the velar nasal; English speakers insert a vowel or drop the nasal. Full notes: `phonology/zu.md`, Concept notes.
- **Pitfalls:** en, es, fr, pt-BR: an epenthetic vowel before the nasal, or the nasal dropped.
- **Teach and prove:** en, es, fr, pt-BR: epenthetic vowel or dropped nasal; count syllables, imitate (practice). Mastery: 80% on 'how many syllables' listening items; production reported, not required. Scoring today: transcript-only.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; syllabic m as a syllable and prenasalisation checked against Wikipedia "Zulu language" (Phonotactics) [V Wikipedia "Zulu language", en.wikipedia.org/wiki/Zulu_language, read 2026-12-09]; the learner errors are I; teaching notes AI-written, unchecked [I].

### `everyday-connectors`
- **Form:** ngoba, ngakho, bese (+ subjunctive), ngemva kwalokho, kodwa, futhi.
- **Use:** joining simple sentences in speech and messages.
- **Pitfalls:** register slips: neutral.
- **Teach and prove:** join-the-sentences; mastery: three connectors used correctly in a short text.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; forms attested in the map's example cell: *ngoba*, *ngakho*, *bese*, *ngemva* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `invitations-and-arrangements`
- **Form:** masi- (let's), -zo- (plans), ngo- (times), potential -nga- for "could you".
- **Use:** inviting, accepting, declining, fixing a time.
- **Pitfalls:** register slips: decline with a reason and thanks.
- **Teach and prove:** message exchange; mastery: completes an arrangement.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; teaching notes AI-written, unchecked [I].

### `online-transactions`
- **Form:** English technical words with isiZulu frames.
- **Use:** airtime, data, mobile money, delivery messages.
- **Pitfalls:** register slips: informal-neutral.
- **Teach and prove:** read and act on service messages; mastery: correct actions.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; teaching notes AI-written, unchecked [I].

### `relaying-the-main-point`
- **Form:** -thi, uthe / bathe (recent past of -thi), remote past for older news.
- **Use:** passing on a voice note or announcement.
- **Pitfalls:** register slips: neutral.
- **Teach and prove:** listen and summarise in one line; mastery: main point correct.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; teaching notes AI-written, unchecked [I].

### `group-task-language`
- **Form:** masi-, -cabanga ukuthi, who-does-what with SC.
- **Use:** working with others on a simple task.
- **Pitfalls:** register slips: let elders speak first.
- **Teach and prove:** collaborative task in app; mastery: suggests and agrees.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; teaching notes AI-written, unchecked [I].

### `polite-requests`
- **Form:** ngicela + subjunctive or noun, ake + subjunctive, ngiyacela, plural of respect.
- **Use:** asking anyone for anything, especially elders.
- **Pitfalls:** register slips: never a bare imperative to an elder.
- **Teach and prove:** rewrite commands as requests; mastery: request form chosen by addressee.
- **Sources:** map row: [I]; teaching notes AI-written, unchecked [I].

### `informal-messages`
- **Form:** shortened spellings, English words, emoji; voice notes as default.
- **Use:** WhatsApp, voice notes.
- **Pitfalls:** register slips: not for elders unknown to you or formal contacts.
- **Teach and prove:** match message to recipient; mastery: register-appropriate reply.
- **Sources:** map row: [I]; teaching notes AI-written, unchecked [I].

### `english-code-switching-zu`
- **Form:** English stems with isiZulu prefixes and concords.
- **Use:** city talk mixing English words into isiZulu frames.
- **Pitfalls:** register slips: accepted in speech and chat; never required; formal items expect isiZulu.
- **Teach and prove:** recognise mixed speech; mastery: understands mixed clips.
- **Sources:** map row: [I]; teaching notes AI-written, unchecked [I].

### `respect-plural-address`
- **Form:** sanibonani, 2pl ni- concords, third-person reference.
- **Use:** elders, strangers, in-laws.
- **Pitfalls:** register slips: singular to peers and children.
- **Teach and prove:** choose sg or pl by addressee picture; mastery: 90% correct.
- **Sources:** map row: [I]; teaching notes AI-written, unchecked [I].


## B1

### `participial-mood-zu`
- **Form:** participial SC: class 1 e-, class 2 be-, class 6 e- (the -a of a-, ba-, a- becomes -e); class 3 keeps u-; other classes and persons unchanged; negative -nga-...-i; used after uma, lapho, njengoba, -bona, and in while-clauses.
- **Use:** subordinate situation (while, when, as); also complements of perception verbs.
- **Pitfalls:** all: indicative u- and a- forms in subordinate clauses; fr, es: subjunctive by analogy.
- **Teach and prove:** link to the A2 patterns, then name the mood; transformation main-to-subordinate. Mastery: correct participial for persons and class 1/2.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; forms attested in the map's example cell: *njengoba* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `relative-clauses-zu`
- **Form:** relative concord + verb, suffix -yo when clause-final (disjoint); subject relatives first; relative concord + coalesced na- for 'who/which has' (labels: one of the most frequent relative types in speech and news).
- **Use:** the person who, the things that; object relatives in `oblique-and-possessive-relatives-zu` (B2).
- **Pitfalls:** all: separate relative pronoun; missing -yo or adding it before an object.
- **Teach and prove:** combine-two-clauses tasks with labels. Mastery: subject relatives for persons and four classes.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; forms attested in the map's example cell: *okuholela* [V-att: FLEURS]; *ofundayo* [I] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `past-continuous-be`
- **Form:** be- + participial SC + stem (bengi-, ubu-, ube-, besi-, beni-, bebe-); bekuyi- for "it was".
- **Use:** was doing, used to (with context), past states.
- **Pitfalls:** all: remote past for ongoing past; wrong participial concord.
- **Teach and prove:** "what were you doing" tasks. Mastery: correct forms for persons.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; teaching notes AI-written, unchecked [I].

### `conditional-uma-ngabe`
- **Form:** real: uma or uma ngabe + participial. Counterfactual: ukube in the if-clause; ngabe + compound past or potential in the main clause. ngabe alone = perhaps, I wonder (hedging).
- **Use:** real and hypothetical conditions; counterfactual refined at C2.
- **Pitfalls:** all: future in the if-clause; building the counterfactual on ngabe alone without ukube; en: would-word calque.
- **Teach and prove:** if-then matching. Mastery: rec + recall of real conditions and prod use of one; ukube … ngabe counterfactual rec + recall (prod refined at C2).
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; teaching notes AI-written, unchecked [I].

### `causative-is`
- **Form:** -is- (-isa); many causatives are lexicalised (regular in form, own meaning: -sebenzisa use, -fundisa teach).
- **Use:** make, let, help do; many causatives are separate dictionary words.
- **Pitfalls:** all: "make" as a separate verb; over-applying to lexicalised stems.
- **Teach and prove:** base vs causative pairs. Mastery: recognises and forms ten pairs.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; forms attested in the map's example cell: *ukusebenzisa* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `reciprocal-an`
- **Form:** -an- (-ana) with plural subjects; with na- for the other party.
- **Use:** each other, together; lexicalised (-hlangana meet).
- **Pitfalls:** all: singular subject without na-.
- **Teach and prove:** relationship descriptions. Mastery: correct plural subject agreement.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; teaching notes AI-written, unchecked [I].

### `stative-ek`
- **Form:** -ek- (-eka); kwenzeka, kudingeka [V-att].
- **Use:** happen, be possible, be needed, get done (agentless).
- **Pitfalls:** all: confusing with the passive; adding an agent.
- **Teach and prove:** passive vs stative contrast. Mastery: rec 80% passive vs stative choice; recall: form the -ek- stative of a taught root in a gap fill; one prod use.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; forms attested in the map's example cell: *kwenzeka*, *kudingeka* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `reported-speech-zu`
- **Form:** -thi (say, think) as quotative; ukuthi (that); kusho (according to); question complements with ukuthi.
- **Use:** reporting statements and questions; tense is not backshifted.
- **Pitfalls:** en, fr, es, pt-BR: backshifting; hi, zh-Hans: omitting ukuthi.
- **Teach and prove:** report a voice note. Mastery: accurate report with ukuthi.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; forms attested in the map's example cell: *ukuthi*, *kusho*, *wathi* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `aspect-sa-se`
- **Form:** persistive -sa- (still), negative -sa- + -i (no longer); exclusive se- (already, now) on SC.
- **Use:** still, no longer, already, by now.
- **Pitfalls:** all: confusing -sa- and se-; adding a separate adverb.
- **Teach and prove:** before-and-after pictures. Mastery: correct choice of still/already/no longer.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; teaching notes AI-written, unchecked [I].

### `exclusive-ka-not-yet`
- **Form:** a- + SC + -ka- + stem + -i; participial e- + -ka-. Re-levelled B2 → B1 by the resolver (9 Dec); the chunk is recognised from A2 (`negative-past-and-future`).
- **Use:** not yet; pairs with se- (already) and -sa- (still); constant in everyday exchanges.
- **Pitfalls:** all: -sa- for not yet; en, fr, es, pt-BR: a past negative plus a separate 'yet' word; final -a kept.
- **Teach and prove:** yet/already/still triads. Mastery: rec 80% choice; recall of the form for persons; one prod use.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; teaching notes AI-written, unchecked [I].

### `copulative-tenses-zu`
- **Form:** future kuzoba + noun, past bekungu-/bekuyi-, negative akusiye, akuyona, akuyiwo.
- **Use:** was, will be, isn't with nouns.
- **Pitfalls:** all: using ngu- in the negative.
- **Teach and prove:** identity across time. Mastery: three tenses and the negative.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; forms attested in the map's example cell: *kuzoba*, *akuyona* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `purpose-and-result-zu`
- **Form:** ukuze + subjunctive; ngakho, ngenxa yalokho; ngenxa ya- (because of).
- **Use:** so that, therefore, because of.
- **Pitfalls:** all: indicative after ukuze; ngoba with a noun.
- **Teach and prove:** cause-purpose sorting. Mastery: correct mood and connector.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; forms attested in the map's example cell: *ukuze*, *ngakho*, *ngenxa* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `superlative-zu`
- **Form:** comparative + kuna- + class pronoun + -onke (than all, agreeing with the compared class; label), kakhulu with relatives.
- **Use:** the most, the best.
- **Pitfalls:** all: missing class agreement in the "all" phrase.
- **Teach and prove:** rank-the-items. Mastery: correct agreement in the superlative frame.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; teaching notes AI-written, unchecked [I].

### `negative-relative-and-participial`
- **Form:** relative or participial concord + -nga- + stem + -i (ongahambi, engazi).
- **Use:** who doesn't, without doing, not knowing.
- **Pitfalls:** all: a- negative inside a relative.
- **Teach and prove:** negate-the-clause items. Mastery: correct -nga- placement.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; teaching notes AI-written, unchecked [I].

### `compound-tenses-intro-zu`
- **Form:** be- + second verb (bengizo-, bengi-...-ile); recognition of others.
- **Use:** had done, was going to.
- **Pitfalls:** all: two independent SCs without be-.
- **Teach and prove:** recognition first, then the two common forms. Mastery: produces "was going to" and "had done".
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; teaching notes AI-written, unchecked [I].

### `auxiliary-deficient-verbs-zu`
- **Form:** -vame, -hlale, -phinde, -buye, -cishe, -sheshe, -ze, -vele + participial, subjunctive or infinitive complement (each verb its own pattern); the negative experiential -kaze and emphatic -zange are taught in A2 `negative-past-and-future` (the earlier '-ke (ever)' entry was a slip for -kaze).
- **Use:** habit (usually, always), repetition (again), near-miss (nearly), sequence (until, eventually); isiZulu's way to express many adverb meanings.
- **Pitfalls:** all: using a free adverb word; wrong complement mood.
- **Teach and prove:** one auxiliary at a time with its complement; meaning-matching. Mastery: five auxiliaries used with correct complements.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; teaching notes AI-written, unchecked [I].

### `subject-inversion-and-topic-zu`
- **Form:** impersonal ku- + verb + postposed subject (no subject agreement with it); OC + verb + postposed object; conjoint form for new information.
- **Use:** introducing new subjects, focusing, topicalising known objects; frequent in news and stories.
- **Pitfalls:** all: agreeing the verb with a postposed subject; en, fr: rigid SVO.
- **Teach and prove:** reading headlines and story openings; choose word order for new vs known. Mastery: rec of inversion in news; recall of the conjoint/disjoint choice at 85% (moved here from A1 `present-tense-ya-long-form`); prod OC doubling.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; teaching notes AI-written, unchecked [I].

### `reduplication-zu`
- **Form:** stem doubling (verb, adjective, ideophone); stress on the penultimate of the whole.
- **Use:** doing a bit, here and there, repeatedly; intensity.
- **Pitfalls:** all: doubling the prefix too; reading as emphasis only.
- **Teach and prove:** meaning-guessing from known stems. Mastery: rec of meaning, recall: form the reduplicated stem of 5 taught verbs; one prod use.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; teaching notes AI-written, unchecked [I].

### `diminutive-and-feminine-suffixes-zu`
- **Form:** -ana, -anyana with palatalisation (-mb- > -nj-, -ph- > -sh-); -kazi (female, big, important); citation intombazane (variant intombazana).
- **Use:** size, affection, contempt; lexicalised diminutives.
- **Pitfalls:** all: no sound change; -kazi read only as "female".
- **Teach and prove:** form and meaning pairs. Mastery: forms diminutives of regular nouns.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; teaching notes AI-written, unchecked [I].

### `discourse-particles-zu`
- **Form:** -ke (enclitic), phela, nje, impela, -bo, angithi, yebo-ke. (-ze removed by the resolver: it is the deficient verb 'until, eventually', `auxiliary-deficient-verbs-zu`.)
- **Use:** stance, softening, emphasis, agreement-seeking; heavy in radio talk and conversation.
- **Pitfalls:** all: overuse; wrong placement of enclitics.
- **Teach and prove:** clip-based recognition, then one particle at a time in dialogues. Mastery: rec 80% particle-meaning in clips; recall of -ke and nje in gap fills; one prod use in a Talk or Text scene.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; forms attested in the map's example cell: *nje* [V-att: FLEURS]; *phela*, *impela* [I] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `work-and-study-vocab`
- **Form:** workplace, school, university, applications (abafundi [V-att]). Size target: ~60. Each entry carries: class, English-in-speech flag.
- **Use:** situations and scope (map): Jobs, the workplace, school, university, applications.
- **Pitfalls:** all: English work words are normal in speech but formal items expect the isiZulu term; agent nouns in um-...-i formed on the wrong root.
- **Teach and prove:** job ad reading. Mastery: discusses work and study.
- **Sources:** map row: [I]; forms attested in the map's example cell: *abafundi* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `technology-internet-vocab`
- **Form:** phone, data, apps, social media; English loans plus coined isiZulu terms (recognised). Size target: ~40. Each entry carries: loan vs coinage tag.
- **Use:** situations and scope (map): Phones, data, apps, social media; mostly English loans in speech, with the coined isiZulu terms recognised.
- **Pitfalls:** all: over-using coined isiZulu terms that speakers rarely say, or giving an English loan no class prefix.
- **Teach and prove:** app-setting tasks. Mastery: rec 80% on tech-message items; recall 80% of the ~40 items (English loan or isiZulu term accepted).
- **Sources:** map row: [I]; teaching notes AI-written, unchecked [I].

### `housing-vocab`
- **Form:** renting, township and suburb housing, water and electricity problems. Size target: ~40. Each entry carries: class, locative.
- **Use:** situations and scope (map): Renting, township and suburb housing, water and electricity problems.
- **Pitfalls:** all: township, suburb and informal-settlement words carry social meaning; English (flat, rent) is common in speech and accepted.
- **Teach and prove:** complaint scenarios. Mastery: describes housing problems.
- **Sources:** map row: [I]; forms attested in the map's example cell: *inkinga yamanzi* [V-att: Ilanga] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `everyday-admin-vocab`
- **Form:** Home Affairs, ID, banks, municipality, grants, forms; the NCHLT government corpus is rich here [V computed §4.4: isicelo, umthetho in the top 25 forms]. Size target: ~50. Each entry carries: formal/English alternates.
- **Use:** situations and scope (map): Home affairs, IDs, banks, municipality and SASSA-type forms; Vuk'uzenzele government notices as reading.
- **Pitfalls:** all: formal government isiZulu differs from what people say (ID, Home Affairs in English); the NCHLT government skew makes these words look more frequent than they are in talk.
- **Teach and prove:** form-filling, notice reading. Mastery: completes a simple form.
- **Sources:** map row: [I]; teaching notes AI-written, unchecked [I].

### `false-friends`
- **Form:** per native language; English loans whose meaning shifted; Xhosa or Sotho look-alikes heard in Gauteng. Size target: ~30 per native language. Each entry carries: native-language key, contrast note.
- **Use:** situations and scope (map): Pairs that mislead per native language (contents keyed by native language; English loans whose meaning shifted in isiZulu).
- **Pitfalls:** all: English loans whose meaning shifted in isiZulu; isiXhosa or Sesotho look-alikes heard in Gauteng taken for isiZulu; the trap list is kept per native language.
- **Teach and prove:** trap items in reading. Mastery: avoids listed traps.
- **Sources:** map row: [I]; teaching notes AI-written, unchecked [I].

### `ideophones-zu`
- **Form:** sound-symbolic words with -thi or -enza; manner, silence, suddenness, colour intensity (examples attested only, map judgement call 2). Size target: ~30. Each entry carries: governing verb, meaning field, audio (prosody matters).
- **Use:** situations and scope (map): Sound-symbolic words used with -thi (to go thi + ideophone) for vivid manner, silence, suddenness and colour; frequent in storytelling and radio.
- **Pitfalls:** all: using an ideophone without its governing verb (-thi, -enza); flat delivery, because the prosody carries the meaning; inventing unattested ideophones (map judgement call 2).
- **Teach and prove:** clip-based recognition from storytelling and radio. Mastery: rec of 20 in context; recall of 10 with their governing verb from a meaning cue.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; teaching notes AI-written, unchecked [I].

### `verb-extension-families`
- **Form:** one root with its extensions and deverbative nouns. Size target: ~20 families. Each entry carries: root, extended forms, nouns, lexicalisation flag.
- **Use:** situations and scope (map): Guessing related words from one stem through its extensions and noun derivations (-sebenza, -sebenzisa, umsebenzi, isisebenzi).
- **Pitfalls:** all: assuming every extended form is predictable; lexicalised forms (-sebenzisa 'use', -fundisa 'teach') are learnt as their own words.
- **Teach and prove:** guess-the-meaning from the root. Mastery: 70% correct guesses on unseen family members.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; forms attested in the map's example cell: *ukusebenzisa* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `confusable-verbs-zu`
- **Form:** verb stems as labels: -azi (know) / -qonda (understand); -zwa (hear, feel; understand a language) / -lalela (listen); -bona (see) / -buka (look at, watch); -letha (bring) / -thatha (take) / -yisa (take to); -hamba, -suka, -shiya (leave: go away, depart, leave behind); -funda (learn, read, study) / -fundisa (teach). Size target: ~12 pairs. Each entry carries: the English verb it splits, the pair, the frame each takes (object, locative, uku-).
- **Use:** choosing the right verb where English (or the learner's language) uses one verb for several isiZulu ones or one for two: knowing against understanding, hearing against listening, bringing against taking, the three ways of leaving.
- **Pitfalls:** en: one 'know', 'leave' or 'take' for every case; fr, es, pt-BR: savoir/connaître-type splits do not map onto -azi/-qonda; all: -zwa used only for 'hear' when speakers also use it for understanding a language [I].
- **Teach and prove:** choose-the-verb items in short frames, then typed fill-blank; Say-it in a scene target (asking someone to bring or take something). Mastery: rec 80% on choose-the-verb items and recall 80% of the pairs from an English cue, on two days.
- **Sources:** [I] (added 9 Dec 2026 in the STANDARD.md migration for the checklist domain `v-confusable-verbs`); stems to be checked against isiZulu.net or Doke and Vilakazi before content (map judgement call 2).

### `tone-pairs-recognition`
- **Form:** lexical tone-only pairs and the subject-concord tone contrast. Pairs and families: pairs to be collected from reference audio (not invented).
- **Use:** Hearing the common minimal pairs that differ only in tone, and the tone of subject concords that separates you and he/she forms; high-tone shift and depressor consonants make the same word sound different in context. Full notes: `phonology/zu.md`, Concept notes.
- **Pitfalls:** all: expecting a pair to sound the same in every context (high-tone shift and depressors change it).
- **Teach and prove:** discrimination with audio; note that high-tone shift (a high tone surfacing to the right of its underlying syllable, often on the antepenult (direction corrected in the migration, `phonology/zu.md` Prosody)) and depressor consonants change how a pair sounds in context [I, verify with reference audio]. Mastery: 70% discrimination. Scoring today: listening only, outside level-up.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I] (verify the pairs with audio); teaching notes AI-written, unchecked [I].

### `connected-speech-zu`
- **Form:** coalescence and elision across morphemes and words; dropped -ya- and initial vowels in fast speech. Pairs and families: a+i, a+u merges; vowel elision at word junctions.
- **Use:** Vowel elision and coalescence across morphemes and words, and the dropped -ya- and initial vowels of fast speech. Full notes: `phonology/zu.md`, Concept notes.
- **Pitfalls:** all: listening for citation forms; not undoing coalescence (ne- = na- + i-).
- **Teach and prove:** slow vs fast versions of the same clip. Mastery: understands fast clips with known words. Scoring today: listening comprehension only.
- **Sources:** map row: [I]; teaching notes AI-written, unchecked [I].

### `spoken-fillers`
- **Form:** manje, nje, phela, angithi, English "so"; see `discourse-particles-zu`.
- **Use:** real conversation and radio.
- **Pitfalls:** register slips: informal speech.
- **Teach and prove:** filler spotting in clips; mastery: natural use in voice replies.
- **Sources:** map row: Okiri caption corpus (planned, not yet built) [I]; forms attested in the map's example cell: *nje*, *manje* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `idioms`
- **Form:** izisho attested in captions or a cited source only.
- **Use:** everyday conversation and media.
- **Pitfalls:** register slips: some idioms are for older speakers.
- **Teach and prove:** meaning-matching; mastery: understands 20 attested idioms.
- **Sources:** map row: attested sources only, map grading note 5 [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `sequencing-a-story`
- **Form:** remote past, ngemva kwalokho, bese, ekugcineni.
- **Use:** telling what happened.
- **Pitfalls:** register slips: neutral.
- **Teach and prove:** picture-story retell; mastery: five-step sequence.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; forms attested in the map's example cell: *ngemva* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `expressing-opinion`
- **Form:** -cabanga ukuthi, ngokubona kwami, -vumelana na- (negative to disagree).
- **Use:** discussions, comments.
- **Pitfalls:** register slips: soften with elders.
- **Teach and prove:** opinion with reason; mastery: two reasons given.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; forms attested in the map's example cell: *ngicabanga* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `cause-and-consequence`
- **Form:** ngoba, ngenxa ya-, ngakho, okuholela ku-.
- **Use:** explaining why.
- **Pitfalls:** register slips: neutral.
- **Teach and prove:** cause-effect chains; mastery: correct connectors.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; forms attested in the map's example cell: *okuholela* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `complaints-and-problems`
- **Form:** greeting, polite request, problem statement, ngicela + resolution.
- **Use:** service cuts, wrong orders, late taxis.
- **Pitfalls:** register slips: politeness even in complaint.
- **Teach and prove:** role-play; mastery: resolves the problem politely.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; teaching notes AI-written, unchecked [I].

### `hopes-plans-ambitions`
- **Form:** -themba, -fisa, -zo-, uma conditions.
- **Use:** future plans.
- **Pitfalls:** register slips: neutral.
- **Teach and prove:** goal description; mastery: three plans with conditions.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; forms attested in the map's example cell: *ngiyethemba* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `online-comments-and-replies`
- **Form:** reactions, agreement particles, mixed isiZulu/English.
- **Use:** social media comments.
- **Pitfalls:** register slips: informal; respect still expected.
- **Teach and prove:** reply to posts; mastery: appropriate replies.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; teaching notes AI-written, unchecked [I].

### `summarising-a-short-text`
- **Form:** reported speech, kusho.
- **Use:** news items and notices.
- **Pitfalls:** register slips: neutral.
- **Teach and prove:** three-line summary; mastery: main points accurate.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; teaching notes AI-written, unchecked [I].

### `checking-understanding`
- **Form:** -sho ukuthi, phinda (repeat), ngiyaxolisa.
- **Use:** clarifying in conversation.
- **Pitfalls:** register slips: neutral.
- **Teach and prove:** clarification turns; mastery: repairs a misunderstanding.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; teaching notes AI-written, unchecked [I].

### `informal-go-between`
- **Form:** -thi, ukuthi, kusho.
- **Use:** relaying between an isiZulu speaker and another.
- **Pitfalls:** register slips: keep respect forms when relaying an elder's words.
- **Teach and prove:** mediation task; mastery: accurate relay.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; teaching notes AI-written, unchecked [I].

### `formal-register`
- **Form:** full forms, isiZulu words over English, plural of respect.
- **Use:** letters, notices, radio, meetings.
- **Pitfalls:** register slips: formal vs urban mixed.
- **Teach and prove:** register sorting; mastery: rewrite an informal note formally.
- **Sources:** map row: [I]; teaching notes AI-written, unchecked [I].

### `hlonipha-respect-basics`
- **Form:** no names for elders, kin terms, plurals, lowered voice and gaze.
- **Use:** behaviour with elders and in-laws.
- **Pitfalls:** register slips: avoidance vocabulary is C1 recognition only.
- **Teach and prove:** scenario judgement; mastery: correct choices in scenarios.
- **Sources:** map row: [I]; teaching notes AI-written, unchecked [I].

### `social-formulas-zu`
- **Form:** siyabonga, ngiyaxolisa, halala, condolence formulas (attested only).
- **Use:** apologies, condolences, congratulations, group thanks.
- **Pitfalls:** register slips: condolence formulas follow the family's practice.
- **Teach and prove:** match formula to event; mastery: 90%.
- **Sources:** map row: [I]; teaching notes AI-written, unchecked [I].

### `euphemisms-and-taboo-topics-zu`
- **Form:** -dlula emhlabeni (pass away) as a label; -khothama for the death of the king and royal or senior traditional leaders [V-att: Ilanga form ekhotheme], never for ordinary people.
- **Use:** death, illness, body, sex; talk before elders.
- **Pitfalls:** register slips: direct words are rude before elders; the royal verb is never used for ordinary people (see B2 `traditional-authority-register`).
- **Teach and prove:** pick the respectful form; mastery: 90% correct register choice.
- **Sources:** map row: [I]; forms attested in the map's example cell: *ukukhothama* [V-att: Ilanga (ekhotheme)] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].


## B2

### `negative-moods-full`
- **Form:** negative subjunctive (-nga-...-i), negative imperative (unga-...-i, musa), negative potential (-nge-...-e), negative infinitive (ukunga-...-i), negative participial.
- **Use:** the full negative system; builds on A2 `prohibitions-musa-zu`.
- **Pitfalls:** all: present-negative a- inside non-indicative moods; -a kept.
- **Teach and prove:** mood-by-mood negation tables, then mixed items. Mastery: 80% correct across five moods.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; teaching notes AI-written, unchecked [I].

### `passive-agent-ngu`
- **Form:** passive verb + copulative ngu-/yi-/ng- + agent noun (coalesced).
- **Use:** done by; news and official text.
- **Pitfalls:** all: a separate "by" word; nga- instead of ngu-.
- **Teach and prove:** headline transformation. Mastery: produces agent passives.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; forms attested in the map's example cell: passive verb + ngu- + agent (label); *kwenziwa* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `extension-stacking`
- **Form:** fixed order of stacked extensions (-isis-, -el-, -an-, -is-, -ek-, -w-), e.g. applicative + reciprocal, causative + passive.
- **Use:** precise valency changes; common in formal text.
- **Pitfalls:** all: wrong order; dropping one extension.
- **Teach and prove:** parse-the-stem tasks. Mastery: rec: parses three-extension forms (80%); recall: build a two-extension stem in the right order; one prod use.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; teaching notes AI-written, unchecked [I].

### `remote-future-yo`
- **Form:** SC + -yo- + stem; negative a- + SC + -yuku-.
- **Use:** remote or less certain future; less frequent than -zo- in speech (verify with the caption corpus).
- **Pitfalls:** all: -yo- in the relative suffix sense.
- **Teach and prove:** recognition in formal and older speech. Mastery: recognises and forms.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; teaching notes AI-written, unchecked [I].

### `concessive-clauses-zu`
- **Form:** nakuba, noma, ngisho noma + participial.
- **Use:** although, even if.
- **Pitfalls:** all: indicative after nakuba.
- **Teach and prove:** concession in argument texts. Mastery: produces two concessive patterns.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; forms attested in the map's example cell: *nakuba*, *ngisho* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `headline-syntax-zu`
- **Form:** verb-first headlines; impersonal ku- + conjoint recent past (-e, passive -we) with a postposed subject (Kuboshwe, Kuqashwe type); disjoint perfect (-ile, passive -iwe) when the verb agrees with a dislocated subject (Ligwetshiwe type) [V-att headlines; analysis I]. See `subject-inversion-and-topic-zu`.
- **Use:** reading Isolezwe and Ilanga.
- **Pitfalls:** all: reading the first noun as subject.
- **Teach and prove:** headline-to-gist items with real headlines (attested only). Mastery: rec: correct gist for 80% of headlines; recall: order tiles (verb, ku-, subject) into headline order; prod: rewrite a gloss as a verb-first headline label in a Text scene.
- **Sources:** map row: Isolezwe and Ilanga headlines read 8 Dec 2026 [V-att, carried as V-doc `zu.md`]; forms attested in the map's example cell: *Kuboshwe ...*, *Kuqashwe izikhulu ...* [V-att: Ilanga]; *Ligwetshiwe iphoyisa ...* [V-att: Isolezwe] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `oblique-and-possessive-relatives-zu`
- **Form:** relative concord of the subject + OC agreeing with the head (object relatives); lapho or locative relatives; possessive relatives with a possessive pronoun agreeing with the head.
- **Use:** the book that I read, the place where, the person whose; news and formal writing.
- **Pitfalls:** all: relative concord of the head instead of the subject; missing resumptive OC.
- **Teach and prove:** combine-two-clauses with labels; reading items. Mastery: object relatives produced, possessive relatives recognised.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; forms attested in the map's example cell: *lapho* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `reversive-and-other-extensions-zu`
- **Form:** reversive -ulul-/-ul-, intensive -isis-, perfective -elel-, positional -am-.
- **Use:** undo, do thoroughly, completely; mostly lexicalised.
- **Pitfalls:** all: reading reversives as base verbs.
- **Teach and prove:** family guessing. Mastery: rec of reversives and intensives (80%); recall: form the reversive of 3 taught stems in a gap fill; one prod use.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; teaching notes AI-written, unchecked [I].

### `news-and-media-vocab`
- **Form:** courts, police, municipalities, SABC and newspaper words (enkantolo, isidumbu [V-att]). Size target: ~120. Each entry carries: class, formal register tag.
- **Use:** situations and scope (map): SABC Izindaba, Ukhozi FM and newspaper vocabulary; courts, police, municipalities.
- **Pitfalls:** all: formal news words used in chat; acronyms take a hyphenated prefix (nge-SABC pattern).
- **Teach and prove:** headline reading. Mastery: recall 80% of the 120 items from headline gloss cards, plus clip gist multiple choice (rec) at 80%.
- **Sources:** map row: [I]; forms attested in the map's example cell: *enkantolo*, *isidumbu* [V-att: Isolezwe] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `society-politics-vocab`
- **Form:** elections, parties, service delivery, protest (abavoti, ababhikishi [V-att]). Size target: ~100. Each entry carries: class, acronym hyphenation.
- **Use:** situations and scope (map): Elections, parties, service delivery, protest and the GNU, as covered in isiZulu news.
- **Pitfalls:** all: acronym hyphenation; politically loaded terms carry connotations and need a sensitivity flag.
- **Teach and prove:** news clips. Mastery: rec 80% on clip gist items; recall 80% of the 100 items from gloss cards.
- **Sources:** map row: [I]; forms attested in the map's example cell: *ababhikishi*, *abavoti* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `business-and-economy-vocab`
- **Form:** prices, taxes, unemployment, business. Size target: ~80. Each entry carries: English alternate.
- **Use:** situations and scope (map): Work, prices, taxes, unemployment.
- **Pitfalls:** all: English alternates dominate in speech, with figures and percentages in English; formal items expect the isiZulu term.
- **Teach and prove:** economy items. Mastery: recall 80% of the 80 items; rec 80% on a price/jobs clip.
- **Sources:** map row: [I]; forms attested in the map's example cell: *abakhokhi bentela* [V-att: Isolezwe] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `science-environment-vocab`
- **Form:** drought, floods, climate, health science. Size target: ~80. Each entry carries: coined vs loan tag.
- **Use:** situations and scope (map): Drought, floods, water, climate, health science.
- **Pitfalls:** all: either a coinage or a loan may be the standard term; word-for-word translation from English produces neither.
- **Teach and prove:** weather and health news. Mastery: rec 80% on report gist items; recall 80% of the 80 items.
- **Sources:** map row: [I]; forms attested in the map's example cell: *iqhwa* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `arts-culture-vocab`
- **Form:** maskandi, isicathamiya, gqom, amapiano; drama, literature. Size target: ~70. Each entry carries: genre tags, loan flags.
- **Use:** situations and scope (map): Music genres (maskandi, isicathamiya, gqom, amapiano), drama and literature.
- **Pitfalls:** all: genre names (maskandi, isicathamiya, gqom, amapiano) are names and are not translated; loans need a class prefix.
- **Teach and prove:** music and TV clips. Mastery: recall 80% of the 70 items plus one prod use in a Text scene.
- **Sources:** map row: [I]; forms attested in the map's example cell: *umculi* [V-att: Ilanga]; *umcimbi kamaskandi* [V-att: Ilanga] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `word-building`
- **Form:** agentive um-...-i, instrumental isi-...-o, abstract ubu-, infinitive nouns, compounds. Size target: pattern concept, ~40 model words. Each entry carries: root, pattern.
- **Use:** situations and scope (map): Deverbative nouns (um-...-i agents, isi-...-o instruments, ubu- abstracts, uku- infinitive nouns) and compounding.
- **Pitfalls:** all: applying a derivation pattern to a root that does not take it; confusing agentive um-...-i with instrumental isi-...-o.
- **Teach and prove:** derive-the-noun tasks. Mastery: correct derivation from known roots.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; teaching notes AI-written, unchecked [I].

### `kzn-and-gauteng-accent-recognition`
- **Form:** KZN rural, KZN urban, Gauteng speech. Pairs and families: vowel quality, click weakening, English insertions.
- **Use:** Hearing KZN rural and urban speech against Gauteng isiZulu, which is influenced by other South African languages; recognition only. Full notes: `phonology/zu.md`, Concept notes.
- **Pitfalls:** all: treating urban or Gauteng features as errors; confusing Gauteng mixed speech with isiXhosa or Sesotho.
- **Teach and prove:** label-the-clip. Mastery: 70% correct. Scoring today: recognition only (listening multiple choice).
- **Sources:** map row: [I]; teaching notes AI-written, unchecked [I].

### `intonation-for-meaning-zu`
- **Form:** emphasis, surprise and politeness contours over lexical tone. Pairs and families: neutral vs emphatic readings.
- **Use:** Using intonation and penultimate lengthening for emphasis, surprise and politeness without disturbing word tone. Full notes: `phonology/zu.md`, Concept notes.
- **Pitfalls:** en: emphatic stress on a word for focus, where isiZulu also uses word order and clefts; all: native politeness contours.
- **Teach and prove:** match contour to meaning. Mastery: 70%. Scoring today: listening only.
- **Sources:** map row: [I]; teaching notes AI-written, unchecked [I].

### `argument-connectors`
- **Form:** okokuqala, ngaphezu kwalokho, nokho, ngakolunye uhlangothi, ekugcineni.
- **Use:** discussion and writing.
- **Pitfalls:** register slips: formal.
- **Teach and prove:** structure an argument; mastery: four connectors used correctly.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; forms attested in the map's example cell: *nokho*, *ngaphezu* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `concession-and-opposition`
- **Form:** nakuba, kodwa-ke, nokho.
- **Use:** debate.
- **Pitfalls:** register slips: neutral.
- **Teach and prove:** concede-then-oppose; mastery: correct patterns.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; forms attested in the map's example cell: *nakuba*, *nokho* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `facilitating-a-discussion`
- **Form:** inviting turns, summarising, respect for elders' order.
- **Use:** group talk.
- **Pitfalls:** register slips: formal-neutral.
- **Teach and prove:** chair a mini discussion; mastery: everyone invited.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; teaching notes AI-written, unchecked [I].

### `hedging-and-nuance`
- **Form:** kungenzeka, mhlawumbe, cishe, kubonakala sengathi.
- **Use:** cautious claims.
- **Pitfalls:** register slips: neutral.
- **Teach and prove:** hedge a claim; mastery: appropriate hedges.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; forms attested in the map's example cell: *cishe*, *kungenzeka* [V-att: FLEURS] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `online-collaboration`
- **Form:** referring to others' messages, clarifying.
- **Use:** group chats, shared tasks.
- **Pitfalls:** register slips: informal-neutral.
- **Teach and prove:** shared task; mastery: misunderstanding resolved.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; teaching notes AI-written, unchecked [I].

### `polite-disagreement`
- **Form:** softeners, hedges, plural of respect.
- **Use:** disagreeing, especially with elders.
- **Pitfalls:** register slips: never blunt with elders.
- **Teach and prove:** role-play; mastery: disagreement without offence.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; teaching notes AI-written, unchecked [I].

### `reformulating`
- **Form:** ngamanye amazwi, ngisho ukuthi.
- **Use:** saying it another way.
- **Pitfalls:** register slips: neutral.
- **Teach and prove:** paraphrase tasks; mastery: accurate paraphrase.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; teaching notes AI-written, unchecked [I].

### `relaying-detailed-arguments`
- **Form:** reported speech, kusho, connectors.
- **Use:** reporting a debate.
- **Pitfalls:** register slips: neutral.
- **Teach and prove:** summarise a radio debate; mastery: both sides relayed.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; teaching notes AI-written, unchecked [I].

### `structuring-an-argument`
- **Form:** introduction, points, conclusion with connectors.
- **Use:** essays and talks.
- **Pitfalls:** register slips: formal.
- **Teach and prove:** short essay; mastery: coherent structure.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; teaching notes AI-written, unchecked [I].

### `verb-noun-collocations`
- **Form:** -thatha + isinqumo (a label pair; attest in the corpus before content uses it), other pairs from the frequency corpus only.
- **Use:** natural phrasing.
- **Pitfalls:** register slips: some formal.
- **Teach and prove:** collocation matching; mastery: 80%.
- **Sources:** map row: corpus collocations (planned) [I]; teaching notes AI-written, unchecked [I].

### `professional-writing-register`
- **Form:** government isiZulu (Vuk'uzenzele; NCHLT's government domain as a model) [V computed §4.4].
- **Use:** reports, emails, notices.
- **Pitfalls:** register slips: standard only.
- **Teach and prove:** write a notice; mastery: correct register.
- **Sources:** map row: [I]; teaching notes AI-written, unchecked [I].

### `code-switching-awareness-zu`
- **Form:** city talk and chat vs news, ceremonies, rural elders.
- **Use:** where mixing is normal vs where pure isiZulu is expected.
- **Pitfalls:** register slips: explicit.
- **Teach and prove:** judge-the-setting; mastery: 85%.
- **Sources:** map row: [I]; teaching notes AI-written, unchecked [I].

### `urban-zulu-iscamtho-recognition`
- **Form:** township slang items, attested only.
- **Use:** comedy, music, youth speech.
- **Pitfalls:** register slips: recognition only.
- **Teach and prove:** clip comprehension; mastery: gist of slang clips.
- **Sources:** map row: [I]; teaching notes AI-written, unchecked [I].

### `traditional-authority-register`
- **Form:** iSilo, iNkosi, amakhosi, -khothama [V-att].
- **Use:** news and speech about the king and amakhosi.
- **Pitfalls:** register slips: respect vocabulary only for these referents.
- **Teach and prove:** news reading; mastery: correct interpretation.
- **Sources:** map row: [I]; forms attested in the map's example cell: *iSilo*, *iNkosi* [V-att: Isolezwe]; *amakhosi*, *ekhotheme* [V-att: Ilanga] (map reading of 8 Dec 2026) [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].


## C1

**Mastery for C1–C2 phrasing and register blocks (resolver rule, 9 Dec):** where a block below
says "mastery: <outcome>", the evidence is rec 80% on a clip or text item about the frame,
recall of the frame's labels in a gap fill, and (productive concepts) one prod use in a Talk or
Text scene judged by the rubric judge at its pass threshold. Recognition-only concepts (map §5.1)
need the rec item only.

### `narrative-consecutive-zu`
- **Form:** chains of remote-past and consecutive forms in storytelling (verify the consecutive forms against Poulos and Msimang).
- **Use:** izinganekwane and oral narrative.
- **Pitfalls:** all: switching tense mid-chain.
- **Teach and prove:** retell a PD tale (Callaway 1868 per `african-creole.md` §11 [V-doc]). Mastery: consistent narrative chain.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; teaching notes AI-written, unchecked [I].

### `emphasis-and-clefts-zu`
- **Form:** ngu-/yi- + noun + relative clause (clefts); topic fronting; right-dislocation with OC.
- **Use:** focus and contrast.
- **Pitfalls:** all: no relative concord after the cleft.
- **Teach and prove:** focus transformation. Mastery: produces clefts.
- **Sources:** map row: Poulos and Msimang 1998 (PM98), not opened [I]; teaching notes AI-written, unchecked [I].

### `academic-lexicon`
- **Form:** university and government terminology; when English is used instead. Size target: ~300. Each entry carries: domain, English alternate.
- **Use:** situations and scope (map): isiZulu academic and terminology words (from university and government terminology lists) and when English is used instead.
- **Pitfalls:** all: the English term is often the one academics use; isiZulu coinages vary between sources, so one is not 'the' word.
- **Teach and prove:** academic reading. Mastery: rec 80% on term-to-definition matching; recall 70% of the 300 items (isiZulu term or the accepted English one).
- **Sources:** map row: [I]; teaching notes AI-written, unchecked [I].

### `proverbs-and-references`
- **Form:** izaga and izisho attested in captions or cited sources. Size target: ~60. Each entry carries: source citation, meaning, usage note.
- **Use:** situations and scope (map): izaga and izisho attested in captions or cited sources, including the umuntu ngumuntu ngabantu saying.
- **Pitfalls:** all: using an unattested proverb or changing a fixed wording; reading it literally.
- **Teach and prove:** meaning-matching. Mastery: interprets 40.
- **Sources:** map row: attested sources only, map grading note 5 [V-doc `zu.md`]; teaching notes AI-written, unchecked [I].

### `synonym-precision`
- **Form:** near-synonyms and register. Size target: ~100 sets. Each entry carries: register tag.
- **Use:** situations and scope (map): Near-synonyms and their register.
- **Pitfalls:** all: register mismatch: a formal or hlonipha synonym in casual talk, a slang synonym in formal writing.
- **Teach and prove:** choose-the-best-word. Mastery: 80%.
- **Sources:** map row: [I]; teaching notes AI-written, unchecked [I].

### `ceremony-and-custom-vocab-zu`
- **Form:** weddings, ilobolo, umemulo, funerals, amadlozi. Size target: ~80. Each entry carries: cultural note, sensitivity flag.
- **Use:** situations and scope (map): Weddings, ilobolo, umemulo, funerals, ancestors (amadlozi) and their vocabulary, explained respectfully.
- **Pitfalls:** all: sensitive topics (amadlozi, funerals, ilobolo) need respectful framing; customs vary by clan and region, so one description is not universal.
- **Teach and prove:** culture texts. Mastery: recall 80% of the 80 items; one prod use explaining a custom in a Text scene (rubric-judged).
- **Sources:** map row: [I]; teaching notes AI-written, unchecked [I].

### `expressive-intonation`
- **Form:** irony, surprise, storytelling, praise contours. Pairs and families: narrative vs conversational delivery.
- **Use:** Intonation for irony, surprise, storytelling and praise. Full notes: `phonology/zu.md`, Concept notes.
- **Pitfalls:** all: flat storytelling delivery; missing irony carried by the contour.
- **Teach and prove:** clip matching. Mastery: 70%. Scoring today: listening only.
- **Sources:** map row: [I]; teaching notes AI-written, unchecked [I].

### `debate-and-persuasion`
- **Form:** persuasion moves with connectors.
- **Use:** talk radio, meetings.
- **Pitfalls:** register slips: formal-neutral.
- **Teach and prove:** debate task; mastery: persuasive turn.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; teaching notes AI-written, unchecked [I].

### `explaining-cultural-references`
- **Form:** definitions, examples.
- **Use:** explaining custom, history, music, sport.
- **Pitfalls:** register slips: respectful.
- **Teach and prove:** explain to an outsider; mastery: clear explanation.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; teaching notes AI-written, unchecked [I].

### `idiomatic-fluency`
- **Form:** attested idioms, ideophones.
- **Use:** natural conversation.
- **Pitfalls:** register slips: register-aware.
- **Teach and prove:** conversation; mastery: natural use.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; teaching notes AI-written, unchecked [I].

### `irony-and-understatement`
- **Form:** intonation, particles.
- **Use:** comedy, talk shows.
- **Pitfalls:** register slips: informal.
- **Teach and prove:** detect irony; mastery: 70%.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; teaching notes AI-written, unchecked [I].

### `steering-a-discussion`
- **Form:** open questions, summaries.
- **Use:** guiding groups.
- **Pitfalls:** register slips: formal-neutral.
- **Teach and prove:** lead a discussion; mastery: goals met.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; teaching notes AI-written, unchecked [I].

### `storytelling-and-anecdote`
- **Form:** narrative chains, ideophones, the folktale opening and closing formulas (attested only).
- **Use:** telling stories.
- **Pitfalls:** register slips: informal-traditional.
- **Teach and prove:** tell a story; mastery: engaging narrative.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; teaching notes AI-written, unchecked [I].

### `synthesis-of-sources`
- **Form:** reported speech, connectors.
- **Use:** combining isiZulu and English sources.
- **Pitfalls:** register slips: formal.
- **Teach and prove:** synthesis task; mastery: accurate synthesis.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; teaching notes AI-written, unchecked [I].

### `wordplay-and-humour`
- **Form:** puns, teasing, tone play.
- **Use:** comedy.
- **Pitfalls:** register slips: informal.
- **Teach and prove:** joke comprehension; mastery: explains jokes.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; teaching notes AI-written, unchecked [I].

### `written-cohesion`
- **Form:** class pronouns, demonstratives, connectors.
- **Use:** long texts.
- **Pitfalls:** register slips: formal.
- **Teach and prove:** cohesive essay; mastery: clear reference.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; teaching notes AI-written, unchecked [I].

### `register-switching`
- **Form:** lexical and phonetic choices.
- **Use:** deep, standard and mixed speech.
- **Pitfalls:** register slips: explicit.
- **Teach and prove:** rewrite for audience; mastery: appropriate switching.
- **Sources:** map row: [I]; teaching notes AI-written, unchecked [I].

### `online-tone-and-register`
- **Form:** humour, respect, call-outs.
- **Use:** online spaces.
- **Pitfalls:** register slips: platform norms.
- **Teach and prove:** judge posts; mastery: 80%.
- **Sources:** map row: [I]; teaching notes AI-written, unchecked [I].

### `strong-language-awareness`
- **Form:** recognition only; no production items. Includes insults built on the kin possessive unyoko (your mother), which are far stronger than any English gloss.
- **Use:** insults and taboo words in media.
- **Pitfalls:** register slips: some words far stronger than their English gloss.
- **Teach and prove:** severity rating; mastery: recognition.
- **Sources:** map row: [I]; teaching notes AI-written, unchecked [I].

### `literary-and-journalistic-register`
- **Form:** formal vocabulary and syntax.
- **Use:** features, editorials, literature.
- **Pitfalls:** register slips: written formal.
- **Teach and prove:** reading; mastery: comprehension.
- **Sources:** map row: [I]; teaching notes AI-written, unchecked [I].

### `youth-slang-recognition-zu`
- **Form:** current slang, attested only, refreshed from captions.
- **Use:** social media and youth speech.
- **Pitfalls:** register slips: recognition only.
- **Teach and prove:** clip comprehension; mastery: gist.
- **Sources:** map row: Okiri caption corpus (planned, not yet built) [I]; teaching notes AI-written, unchecked [I].

### `hlonipha-avoidance-recognition`
- **Form:** avoidance substitutes for in-laws' names and syllables (recognition only; current use to verify).
- **Use:** rural speech and drama.
- **Pitfalls:** register slips: never required of learners.
- **Teach and prove:** recognition in drama clips; mastery: identifies avoidance speech.
- **Sources:** map row: [I] (verify current use); teaching notes AI-written, unchecked [I].

### `clan-names-izithakazelo`
- **Form:** isithakazelo of the addressee's clan.
- **Use:** warmth and respect via clan praise names.
- **Pitfalls:** register slips: use only when invited.
- **Teach and prove:** recognition and appropriate-use judgement; mastery: correct judgement.
- **Sources:** map row: [I]; teaching notes AI-written, unchecked [I].


## C2

### `izibongo-and-poetic-language`
- **Form:** parallelism, praise names, archaic forms in izibongo, isicathamiya and maskandi lyrics.
- **Use:** recognition only; needs the recognition-only exemption for grammar (map §5.1).
- **Pitfalls:** all: literal reading; en, fr: expecting rhyme rather than parallelism.
- **Teach and prove:** analysis of attested public-domain texts. Mastery: rec 80% on device-identification items (parallelism, praise name, archaic form) on two days.
- **Sources:** map row: [I]; teaching notes AI-written, unchecked [I].

### `archaic-and-literary-forms-zu`
- **Form:** older disjunctive spellings, archaic tenses (Doke-era, Bible).
- **Use:** recognition only.
- **Pitfalls:** all: mistaking old spelling for errors.
- **Teach and prove:** reading older texts (Callaway 1868 [V-doc]). Mastery: rec 80% on modern-equivalent matching for the listed older spellings and forms.
- **Sources:** map row: [I]; teaching notes AI-written, unchecked [I].

### `fine-mood-and-aspect-choice-zu`
- **Form:** near-equivalent TAM and mood choices (e.g. -zo- vs -yo-, -ile vs remote past, participial vs indicative, ukube … ngabe counterfactuals with compound forms).
- **Use:** precise distinctions of time distance, certainty and backgrounding in narrative, argument and formal writing.
- **Pitfalls:** all: defaulting to one form; en, fr, es, pt-BR: mapping isiZulu past distance onto their own past tenses; zh-Hans, hi: leaving time to adverbs.
- **Teach and prove:** choose-the-nuance items, then rewriting. Mastery: rec 80% choose-the-nuance; recall: transform 10 forms on cue; one prod use in a Text scene.
- **Sources:** map row: [I]; teaching notes AI-written, unchecked [I].

### `connotation-and-nuance`
- **Form:** shades of meaning and social overtones. Size target: ~150 items. Each entry carries: connotation note.
- **Use:** situations and scope (map): Shades of meaning and social overtones of words.
- **Pitfalls:** all: neutral-looking words with social overtones (ethnic, age and gender terms); carrying English connotations over.
- **Teach and prove:** nuance choice. Mastery: 80%.
- **Sources:** map row: [I]; teaching notes AI-written, unchecked [I].

### `rare-and-literary-lexicon`
- **Form:** literary and deep isiZulu vocabulary. Size target: ranks above ~7,000 (§4.6). Each entry carries: source.
- **Use:** situations and scope (map): Literary and deep isiZulu vocabulary.
- **Pitfalls:** all: treating literary or archaic words as current speech (recognition only).
- **Teach and prove:** literary reading. Mastery (recognition-only, map §5.1 since 9 Dec): rec 80% on gloss matching of listed items in attested texts.
- **Sources:** map row: [I]; teaching notes AI-written, unchecked [I].

### `prosody-for-precision`
- **Form:** full tone, length and intonation control. Pairs and families: tone-sensitive pairs.
- **Use:** Full control of tone, length and intonation for meaning. Full notes: `phonology/zu.md`, Concept notes.
- **Pitfalls:** advanced learners: tone slips that change meaning or politeness; native intonation carried over.
- **Teach and prove:** imitation with feedback later (practice, no evidence). Mastery: 80% on contour matching (which reading carries which meaning) in listening items. Scoring today: not scored at launch.
- **Sources:** map row: [I]; teaching notes AI-written, unchecked [I].

### `regional-accents`
- **Form:** northern and southern KZN and Gauteng isiZulu; recognising Zimbabwean (Northern) Ndebele as a related separate language. Pairs and families: accent features.
- **Use:** Northern KZN, southern KZN and Gauteng isiZulu by ear, plus recognising Zimbabwean (Northern) Ndebele as a closely related, largely mutually intelligible separate language; recognition only. Full notes: `phonology/zu.md`, Concept notes.
- **Pitfalls:** all: treating Northern Ndebele as an isiZulu accent, or as an unintelligible different language.
- **Teach and prove:** label-the-clip. Mastery: 70%. Scoring today: recognition only.
- **Sources:** map row: [I]; teaching notes AI-written, unchecked [I].

### `allusion-and-wordplay`
- **Form:** attested allusions only.
- **Use:** allusions to proverbs, songs, history.
- **Pitfalls:** register slips: varies.
- **Teach and prove:** explain allusions; mastery: accurate explanation.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; teaching notes AI-written, unchecked [I].

### `building-consensus`
- **Form:** consensus moves.
- **Use:** community-meeting style.
- **Pitfalls:** register slips: formal.
- **Teach and prove:** consensus task; mastery: agreement reached.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; teaching notes AI-written, unchecked [I].

### `explaining-how-a-text-works`
- **Form:** analytical vocabulary.
- **Use:** analysing slant and irony.
- **Pitfalls:** register slips: formal.
- **Teach and prove:** text analysis; mastery: insightful analysis.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; teaching notes AI-written, unchecked [I].

### `fine-modification`
- **Form:** hedges, intensifiers, auxiliaries.
- **Use:** precise claims.
- **Pitfalls:** register slips: neutral.
- **Teach and prove:** qualify claims; mastery: precise qualification.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; teaching notes AI-written, unchecked [I].

### `genre-conventions`
- **Form:** genre structures (attested models only).
- **Use:** letters, speeches, eulogies, reviews.
- **Pitfalls:** register slips: genre-specific.
- **Teach and prove:** genre writing; mastery: conventions met.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; teaching notes AI-written, unchecked [I].

### `managing-online-friction`
- **Form:** de-escalation moves.
- **Use:** heated threads.
- **Pitfalls:** register slips: tactful.
- **Teach and prove:** reply to conflict; mastery: de-escalated.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; teaching notes AI-written, unchecked [I].

### `self-repair-and-restructuring`
- **Form:** restarts, reformulation.
- **Use:** speaking around difficulty.
- **Pitfalls:** register slips: neutral.
- **Teach and prove:** spontaneous speech; mastery: smooth repair.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; teaching notes AI-written, unchecked [I].

### `social-meaning-of-variation`
- **Form:** rural, urban, iscamtho, Gauteng forms.
- **Use:** what variation signals.
- **Pitfalls:** register slips: analysis only.
- **Teach and prove:** discuss clips; mastery: accurate analysis.
- **Sources:** map row: [I]; teaching notes AI-written, unchecked [I].

### `institutional-and-diplomatic-register`
- **Form:** formal set phrases (attested only).
- **Use:** parliament, courts, traditional councils.
- **Pitfalls:** register slips: highest formality.
- **Teach and prove:** reading and listening; mastery: comprehension.
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; [I]; teaching notes AI-written, unchecked [I].

### `cross-cultural-mediation`
- **Form:** explanation and respect strategies.
- **Use:** mediating generations, urban-rural, insiders-outsiders.
- **Pitfalls:** register slips: context-dependent.
- **Teach and prove:** mediation task; mastery: successful mediation. ---
- **Sources:** map row: CEFR Companion Volume via `can-do.md` §2 [V-doc `can-do.md`]; teaching notes AI-written, unchecked [I].

---

## Appendix: interim completeness table (superseded, kept for the record)

Checklist from `docs/curriculum/notes/README.md` §5. "added" marks the eighteen concepts added
to the map today (map header, "Revision (9 Dec 2026, session 8)").

**Grammar (G)**

| # | Area | Covered by | Note |
|---|---|---|---|
| G1 | be, there is, location | `copulative-ngu-yi`, `existential-kukhona-akukho`, `having-na`, `copulative-tenses-zu`, added: `descriptive-copulative-zu` | No verb "to be" in the present: identifying ngu-/yi-, descriptive copulatives (concord + adjective or relative stem) and the se- locative copulative were missing as a unit |
| G2 | Nominal marking | `noun-classes-intro-zu`, `noun-classes-full-zu`, `augment-and-vocative-zu`, `class-agreement-zu`, `adjectives-concord-intro`, `relative-stems-zu`, `loanword-adaptation-zu` | No articles, case or gender; the initial vowel (augment) and object-concord doubling carry some definiteness and specificity (`augment-and-vocative-zu`, `subject-inversion-and-topic-zu`) |
| G3 | Pronouns, pro-drop | `personal-pronouns-zu`, `class-pronouns-zu`, `possessive-pronouns-zu`, `demonstratives-zu`, `reflexive-zi`, `subject-concords-zu` | Pro-drop through the subject concord; reflexive -zi- is a verb prefix |
| G4 | Verb agreement | `subject-concords-zu`, `class-agreement-zu`, `object-concords-zu` | Subject and object agreement by person and class |
| G5 | Present | `present-tense-ya-long-form` | The long/short (disjoint/conjoint) alternation is the isiZulu-specific load |
| G6 | Past / perfective | `recent-past-ile`, `remote-past-a`, `negative-past-and-future`, `narrative-consecutive-zu` | |
| G7 | Future | `future-zo`, `remote-future-yo`, `negative-past-and-future` | |
| G8 | Aspect | `aspect-sa-se`, `past-continuous-be`, `compound-tenses-intro-zu`, `exclusive-ka-not-yet` (B1 since 9 Dec), `negative-past-and-future` (-kaze 'never, ever'), `fine-mood-and-aspect-choice-zu`, added: `auxiliary-deficient-verbs-zu` | Habitual and repetitive meaning is carried by deficient verbs (-vame, -hlale, -phinde), which were missing |
| G9 | Negation | `negation-present-a-i`, `negative-past-and-future` (incl. -zange, -kaze, 'not yet' chunk), `negative-relative-and-participial`, `negative-moods-full`, `exclusive-ka-not-yet`, added: `negative-indefinites-zu` | Nobody, nothing and never (the augmentless noun after a negative, lutho, neze) were missing |
| G10 | Questions | `yes-no-questions-zu`, `question-words-zu`, `question-intonation` | Tags na, yini, angithi in `yes-no-questions-zu`; indirect questions with ukuthi in `reported-speech-zu` |
| G11 | Imperatives, hortatives | `imperative-zu`, `subjunctive-zu` (masi-), `polite-requests`, `negative-moods-full`, added: `prohibitions-musa-zu` | "Don't" existed only at B2; added at A2 |
| G12 | Modality | `potential-nga` (can, may, ability with -azi), `obligation-kufanele`, `infinitive-uku` (want, like), `conditional-uma-ngabe` | Desire through -funa and -fisa (`hopes-plans-ambitions`) |
| G13 | Comparison | `comparison-kuno`, `superlative-zu`, added: `similarity-njenga-zu` | Equality and likeness were missing |
| G14 | Quantity | `numbers-with-nouns-zu`, `numbers-time`, `quantifiers-onke-nye`, added: `numerals-above-five-and-ordinals-zu` | No classifiers; numbers above five are nouns, and ordinals use the possessive; English numbers in speech are accepted |
| G15 | Space, motion | `locative-e-ini`, `locative-ku-people`, `directions-vocab`, `descriptive-copulative-zu` (se-), added: `locative-adverbs-kwa-zu`, `instrumental-nga-zu` | Motion verbs (-ya, -vela, -buya) take the same locative; the applicative adds direction (`applicative-el`) |
| G16 | Time | `numbers-time`, `days-months-seasons`, `time-clauses-uma-lapho`, `sequencing-a-story`, added: `duration-and-frequency-zu` | Frequency and duration (njalo, ka- + numeral, kusukela) were missing |
| G17 | Coordination | `conjunctions-na-futhi-kodwa`, `everyday-connectors` | |
| G18 | Adverbial clauses | `time-clauses-uma-lapho`, `participial-mood-zu`, `purpose-and-result-zu`, `concessive-clauses-zu`, `cause-and-consequence` | |
| G19 | Relatives | `relative-stems-zu`, `relative-clauses-zu` (incl. relative + na- 'who has'), `negative-relative-and-participial`, added: `oblique-and-possessive-relatives-zu` | Object, locative and possessor (whose) relatives with resumptive concords were missing |
| G20 | Complements, reported speech | `reported-speech-zu`, `subjunctive-zu` (complement after -funa ukuthi) | -thi as quotative and ukuthi as complementiser |
| G21 | Conditionals | `conditional-uma-ngabe`, `fine-mood-and-aspect-choice-zu` | Real: uma / uma ngabe + participial. Counterfactual: ukube in the if-clause, ngabe + compound past or potential in the main clause (resolver fix: ukube was missing). ngabe alone = perhaps |
| G22 | Voice, valency | `passive-w`, `passive-agent-ngu`, `applicative-el`, `causative-is`, `reciprocal-an`, `stative-ek`, `extension-stacking`, `verb-extension-families`, added: `reversive-and-other-extensions-zu` | Reversive -ulul- was missing |
| G23 | Mood | `subjunctive-zu`, `participial-mood-zu`, `potential-nga`, `negative-moods-full` | No grammatical evidential; hearsay through kuthiwa (`passive-w`) and kusho (`reported-speech-zu`) |
| G24 | Non-finite forms | `infinitive-uku`, `participial-mood-zu`, added: `auxiliary-deficient-verbs-zu` | No serial verbs as such; deficient verbs plus a participial or subjunctive complement fill that role |
| G25 | Information structure | `emphasis-and-clefts-zu`, `headline-syntax-zu`, `present-tense-ya-long-form` (conjoint/disjoint), added: `subject-inversion-and-topic-zu` | Subject inversion with ku- and object-concord doubling needed a B1 home before the C1 clefts |
| G26 | Word formation | `word-building`, `verb-extension-families`, `ideophones-zu`, `loanword-adaptation-zu`, added: `reduplication-zu`, `diminutive-and-feminine-suffixes-zu` | Reduplication and -ana/-kazi were missing |
| G27 | Discourse particles | `spoken-fillers`, added: `discourse-particles-zu` | -ke, phela, nje, impela had only a phrasing mention |
| G28 | Cohesion, reference | `written-cohesion`, `class-pronouns-zu`, `demonstratives-zu` (second position for anaphora), `relaying-detailed-arguments` | Class concords track referents across sentences |
| G29 | Honorific morphology | N/A as dedicated morphology. Respect is carried by the plural of respect (`respect-plural-address`), kin terms (`kin-and-respect-address-zu`), hlonipha (`hlonipha-respect-basics`, `hlonipha-avoidance-recognition`) and clan names (`clan-names-izithakazelo`) | The plural of respect is grammatical in form (2pl concords) but not a separate paradigm |
| G30 | Literary, archaic | `archaic-and-literary-forms-zu`, `izibongo-and-poetic-language`, `literary-and-journalistic-register` | Disjunctive older spellings and Bible-era forms (recognition) |

**Pronunciation (P)**

| # | Area | Covered by |
|---|---|---|
| P1 | Segments, hard contrasts | `clicks-c-q-x`, `click-variants-zu`, `lateral-fricatives-hl-dl`, `aspiration-p-ph-t-th-k-kh`, `implosive-b-vs-bh`, `five-vowels-zu`, added: `syllabic-nasals-and-prenasalised-zu` |
| P2 | Stress, length, tone | `penultimate-stress-zu`, `tone-awareness-zu`, `tone-pairs-recognition`, `prosody-for-precision` |
| P3 | Connected speech | `connected-speech-zu` (coalescence, elision); coalescence also inside `having-na`, `possessive-concord-of`, `instrumental-nga-zu` |
| P4 | Intonation | `question-intonation`, `intonation-for-meaning-zu`, `expressive-intonation` |
| P5 | Script–sound, reading aloud | `alphabet-and-spelling-aloud`, added: `word-division-and-spelling-zu` (reading long conjunctive words) |
| P6 | Regional accents | `kzn-and-gauteng-accent-recognition`, `regional-accents` |

**Vocabulary (V)**

| # | Area | Covered by |
|---|---|---|
| V1 | Shared ids of `can-do.md` §2 | All 103 shared ids used at their default levels [V-doc map "Shared ids"] |
| V2 | Cumulative lemma targets | Map "Vocabulary targets per level": ~1,000 / 2,000 / 3,000 / 5,000 / 7,000+ / 10,000+ (planning numbers); rank bands in §4.6 |
| V3 | Word formation, collocation | `word-building`, `verb-extension-families`, `verb-noun-collocations`, `reduplication-zu`, `diminutive-and-feminine-suffixes-zu`, `loanword-adaptation-zu` |
| V4 | Culture-bound vocabulary | `family-vocab`, `kin-and-respect-address-zu`, `ceremony-and-custom-vocab-zu` (ilobolo, umemulo, funerals, amadlozi), `traditional-authority-register`, `clan-names-izithakazelo`, `nature-and-animals-vocab` (cattle), `ideophones-zu` |

**Register (R)**

| # | Area | Covered by |
|---|---|---|
| R1 | Address, politeness | `greetings-politeness`, `kin-and-respect-address-zu`, `respect-plural-address`, `polite-requests`, `hlonipha-respect-basics`, `clan-names-izithakazelo`, `traditional-authority-register` |
| R2 | Spoken vs written, online | `informal-messages`, `formal-register`, `headline-syntax-zu`, `professional-writing-register`, `literary-and-journalistic-register`, `online-tone-and-register` |
| R3 | Varieties, code-switching | `standard-and-urban-zulu-awareness`, `english-code-switching-zu`, `code-switching-awareness-zu`, `urban-zulu-iscamtho-recognition`, `youth-slang-recognition-zu`, `register-switching`, `social-meaning-of-variation` |
| R4 | Strong language, taboo | added: `euphemisms-and-taboo-topics-zu` (B1), `strong-language-awareness` (C1), `hlonipha-avoidance-recognition` (C1) |

**Script and orthography (S)**

| # | Area | Covered by |
|---|---|---|
| S1 | Orthography | `alphabet-and-spelling-aloud`, added: `word-division-and-spelling-zu`. Latin script with no diacritics; tone and vowel length are not written; conjunctive word division, capitals inside words and hyphens before loans are the conventions to teach. No script track needed |
| S2 | Typing and input | `word-division-and-spelling-zu`: any Latin keyboard; no special characters. The grader must not fold click letters (c, q, x) into other letters |
| S3 | Reading aids and fading | N/A for script aids in running text: there are no marks to fade. Two isiZulu aids: (1) **morpheme segmentation** of long conjunctive words (concord, tense, stem, extension and final vowel coloured), faded per learner when
`word-division-and-spelling-zu` is mastered (not at a fixed level); (2) **tone marks on pronunciation cards only** (acute for high on a citation form, as dictionaries do), never in running text *(judgement)* |

**Language-specific concepts beyond the checklist**

- **Noun classes and agreement:** `noun-classes-intro-zu`, `noun-classes-full-zu`,
  `class-agreement-zu`, `augment-and-vocative-zu`, `class-pronouns-zu`.
- **The verb's slots and moods:** `subject-concords-zu`, `object-concord-chunks`,
  `object-concords-zu`, `present-tense-ya-long-form` (conjoint/disjoint), `participial-mood-zu`,
  `subjunctive-zu`, `potential-nga`, `auxiliary-deficient-verbs-zu`.
- **Vowel coalescence** across morpheme boundaries: `having-na`, `possessive-concord-of`,
  `instrumental-nga-zu`, `similarity-njenga-zu`, `connected-speech-zu`.
- **Locatives:** `locative-e-ini`, `locative-ku-people`, `locative-adverbs-kwa-zu`.
- **Verb extensions:** seven concepts under G22.
- **Clicks and lateral fricatives:** `clicks-c-q-x`, `click-variants-zu`, `lateral-fricatives-hl-dl`.
- **Unwritten tone and depressor consonants:** `tone-awareness-zu`, `tone-pairs-recognition`.
- **Ideophones:** `ideophones-zu`, `storytelling-and-anecdote`.
- **Respect:** kin terms, the plural of respect, hlonipha, clan praise names, traditional
  authority vocabulary.
- **Code-switching with English:** `english-code-switching-zu`, `code-switching-awareness-zu`,
  `loanword-adaptation-zu`.
- **Praise poetry:** `izibongo-and-poetic-language`.
- **Not applicable to isiZulu:** classifiers, grammatical gender, case, articles, grammatical
  evidentials, serial verbs as a construction type, honorific verb paradigms, script tracks.

**Concept count:** 215 ids in the map; 215 blocks in §2 [V computed, checked by script after
writing].

---

## Sources

Opened on 9 December 2026 by the author [V] (the licence pages again in the migration, see `frequency/zu.md`):
- SADiLaR search API: https://repo.sadilar.org/server/api/discover/search/objects?query=NCHLT%20isiZulu
- Wikipedia, "Zulu language" (phonology, orthography, varieties; secondary source), https://en.wikipedia.org/wiki/Zulu_language, read 2026-12-09 in the evidence pass (raw wikitext)
- NCHLT isiZulu Text Corpora: https://hdl.handle.net/20.500.12185/321 (record page
  https://repo.sadilar.org/handle/20.500.12185/321; file via
  https://repo.sadilar.org/server/api/core/bitstreams/ef1ff6be-caad-4280-aa51-9bf30bccda91/content)
- NCHLT isiZulu Annotated Text Corpora: https://repo.sadilar.org/handle/20.500.12185/315
- NCHLT isiZulu Lemmatiser: https://repo.sadilar.org/handle/20.500.12185/317 (file via
  https://repo.sadilar.org/server/api/core/bitstreams/89faeeaa-3c44-47d9-b751-6d3d03136d0b/content)
- NCHLT isiZulu POS and Lemma annotated corpus: https://repo.sadilar.org/handle/20.500.12185/712
- Morphologically annotated corpus for isiZulu: https://repo.sadilar.org/handle/20.500.12185/678
- CC BY 2.5 South Africa legal code: https://creativecommons.org/licenses/by/2.5/za/legalcode
- ZulMorph on PyPI: https://pypi.org/pypi/zulmorph/json
- FineWeb-2 dataset card: https://huggingface.co/datasets/HuggingFaceFW/fineweb-2/raw/main/README.md
- FLEURS dataset card: https://huggingface.co/datasets/google/fleurs/raw/main/README.md
- wordfreq README: https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md
- Leipzig: https://wortschatz.uni-leipzig.de/en/download/Zulu (anti-bot challenge)
- FrequencyWords: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/zu/zu_50k.txt (HTTP 429)

Okiri documents [V-doc]: `docs/curriculum/zu.md`, `docs/curriculum/can-do.md`,
`docs/curriculum/README.md`, `docs/curriculum/notes/README.md`, `docs/curriculum/notes/sw.md`
(format and §4 patterns), `docs/languages/zu.md` (§1, §2, §4, §7),
`docs/content-sources/by-language/african-creole.md` (§0, §11),
`docs/vocabulary-frequency-plan.md` (§1.2, §1.3, §3.7), `docs/omnilingual-vs-mms.md`.

Reference grammars and dictionaries (not read for this file, [I]; entries in the map's
Sources): Poulos and Msimang 1998; Doke, *Textbook of Zulu Grammar*; Wilkes and Nkosi,
*Complete Zulu*; Doke and Vilakazi 1948; CAPS isiZulu FAL and SAL; PanSALB spelling rules
(2023 notice); Callaway 1868 (public-domain tales).
