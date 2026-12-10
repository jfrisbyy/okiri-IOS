# Arabic (ar): grammar and usage notes

```gate
language: ar
concepts: 238
written_by: workflow author:ar (session 8, languages B) 2026-12-09, revised by the resolver after two AI reviews; migrated to STANDARD.md §2.2 on 2026-12-09
```

**Status:** resolved, 9 December 2026 (session 8, languages B): author draft, two independent AI
reviews and the resolver's fixes (`docs/curriculum/reviews/ar.md`: 23 findings, none rejected),
then migrated the same day from the interim format (`docs/curriculum/notes/README.md`) to the
shared standard `docs/languages/STANDARD.md` §2.2. Documents only; nothing here changes code. The
concept map is `docs/curriculum/ar.md` (238 concepts; passes `validate.py` [V computed]). The
readiness brief is `docs/languages/ar.md`. **AI only:** no native speaker, Arabic linguist or
Arabic teacher has reviewed these notes, and none is assumed or promised.

**What moved in the migration.** The completeness table of the old §1 is now the map's
`## Completeness checklist` coverage block. The pronunciation section (old §3) is
`docs/curriculum/phonology/ar.md`. The frequency plan (old §4, with its sources from old §6) is
`docs/curriculum/frequency/ar.md`. The open questions (old §5) are owner rows OW1–OW13 in
`docs/curriculum/reviews/ar.md` and items 13–25 of the map's "Judgement calls to verify". The old
per-concept blocks are below, one entry per concept, in the order of the map's level bullets
(grammar, vocabulary, pronunciation, phrasing, register within each level), with their fields
renamed to the five of the standard:
- **Form** = old Form (grammar); Scope and size plus Each entry carries (vocabulary); Contrast
  (pronunciation); Frame by label (phrasing and register).
- **Use** = old Meaning and use (grammar); Situation (phrasing and register). The old vocabulary
  and pronunciation blocks had no use field: their **Use** is the "What it covers" text of the
  map row, quoted in the migration.
- **Pitfalls** = old Typical errors (grammar, vocabulary, `script-dagger-alif-and-wasla`); old
  Register boundary (phrasing and register, where the register and track limit is the main
  trap). For the other 39 pronunciation concepts the old blocks had no errors field: their
  **Pitfalls** were **written in the migration** [I] and are the same text as the Common errors
  field of `phonology/ar.md`.
- **Teach and prove** = old Teach and test (with its Mastery profile); for pronunciation also the
  old Scoring and Families fields.
- **Sources** = the map row's Source column with its tags, plus the standing [I] statement.

Four concepts were added in the migration, with full entries written then:
`manner-adverbs-egy` (A2), `past-perfect-kaan-egy` and `confusable-verbs-egy` (B1),
`future-perfect-yikuun` (B2) (map header, "Migration to the shared standard"; review file,
"Post-review changes (migration)").

**Variety taught** (from the map header): a dual track. **Cairene Egyptian Arabic**
(il-3ammiyya il-masriyya) for listening, speaking and informal writing; **Modern Standard Arabic**
(MSA, il-fuS7a) for reading, news and formal writing, read aloud in pausal form. Both are written
in Arabic script, right to left. Other Egyptian speech (Sa'idi, Alexandrian), Levantine, Gulf and
Maghrebi Arabic, classical and religious Arabic, and MSA case endings in production are
recognition only until the levels the map sets. Track tags: `-egy` ids are Egyptian, `msa-` ids
are MSA, `script-` ids are the script track, the rest are shared ("Both").

**No invented Arabic sentences.** Only letters, clitics, suffixes, prefixes, particles, function
words, single citation forms, fixed formulas and pattern labels appear (`can-do.md` §3). Item
types are described, not written out. Transliteration follows the map's learner scheme (2 hamza,
3 ع, 7 ح, kh, sh, gh, doubled long vowels; capital S D T Z for the emphatics where it matters).

**Evidence tags.** [V] read at a named source on the date given; [V computed] computed from a
named file; [V-doc] from another Okiri document (named); [I] the author's knowledge, unchecked;
*(judgement)* a placement or policy choice. **Every linguistic statement not tagged otherwise is
[I]**; the Arabic forms come from the map, whose forms are all [I]. No Arabic reference grammar
was opened by the author, the reviewers or the resolver (owner row OW6). Native-language
abbreviations: en, es, zh-Hans, hi, pt-BR, fr.

**Counts.** 238 entries, one per concept id of the map, none extra [V computed: acceptance suite
check C3].

## Preamble

**Mastery profiles** (added by the resolver, 9 December 2026). Okiri's mastery rule is correct
answers on two different days, recognition and recall, and for grammar one productive use, with
the lesson path and the feed path each able to meet it [V-doc `docs/curriculum-map.md` §8]. Every
entry's "Teach and prove" field ends with its profile. The block's own "mastery =" clause sets the
content and any stricter threshold; the profile says which items count and how the two days and
the feed path work.

| Profile | Used for | Lesson path evidence | Feed path evidence (once feed items carry concept tags) | Default mastery |
|---|---|---|---|---|
| **G** | Grammar (productive) | Recognition item, then on a later day a recall item, plus one productive use (typed, joined tiles or Say it) | Recall quick checks for recall; a Say-it line or scene target whose transcript uses the form correctly (pattern check) for the productive use | ≥ 80% recognition and recall on two different days, plus one correct productive use |
| **R** | Recognition-only concepts (8, map "Proving content" item 1) | Recognition items on clips and print | Tap-check items on tagged clips | ≥ 90% recognition on two different days; no production |
| **V** | Vocabulary | Recognition (picture, listening pick), then recall on a later day | Tap-to-learn and recall quick checks | The block's count recalled on two different days |
| **S** | Script track | Recognition, tracing or tiles, typing after `script-keyboard-input` | Caption-reading tap checks | Two days correct; the gate test for `script-reading-fluency` |
| **P** | Pronunciation (not script) | Hear-and-pick discrimination, then Say it graded on the transcript where the error changes the word | Say-it lines graded the same way | Today: ≥ 90% discrimination on two days plus the transcript check (interim evidence wherever a block says "audio later"); production scoring joins when the pronunciation card scores audio |
| **F** | Phrasing and register, A1–B1 | Frame recognition, recall, and one use in a scene or Say it | Scene prompts and Say-it lines with the frame-match check | Two days correct plus one productive use |
| **O** | Phrasing and register, B2–C2 (open tasks) | A task graded with the open-task rubric below | Recognition and recall only, until a source-plus-free-response feed item exists | Rubric pass on two tasks on different days |

**Open-task rubric (ar), for every "rubric pass".** Four criteria, each scored 0, 1 or 2:
(1) **task and content** (the required points covered, the source used correctly); (2) **register
and track** (the variety the task asks for: Egyptian, MSA or the educated mix, and the right
address terms); (3) **cohesion** (connectors, reference, paragraphing or turn-taking); (4)
**accuracy** (agreement, verb forms, the concept's target forms by label). Pass = 6 of 8 or
more, no criterion at 0. Graded by the LLM judge with the rubric and the track tag; the judge's
per-criterion notes are shown to the learner.

**A1 answer modality before typing** (resolver, 9 December 2026). Until `script-keyboard-input`
is proved, productive evidence for A1 Egyptian concepts comes from Say it (graded on the
transcript) and joined-tile building in Arabic script; typed Arabic recall is required only after
it. Arabizi input stays limited to chat-style tasks and the script track [V-doc
`non-latin-foundation.md` §6.2]. Any A1 block that says "recall in Arabic script" means tiles or
Say it before typing is proved.

## A1

### `nominal-sentences-egy`
- **Form:** subject + predicate with no verb "be" in the present: pronoun or noun + adjective, noun, participle or prepositional phrase. Negated with مش.
- **Use:** identity, description and location in the present; the most frequent clause type in speech and print.
- **Pitfalls:** inserting a "be" word (en, es, pt-BR, fr learners reach for كان or a pronoun as copula); hi learners transfer है.
- **Teach and prove:** chunks first (ana + adjective, huwwa + noun), then contrast with كان in the past (A2); mastery = no inserted copula in free production across ten prompts. Mastery profile: G.
- **Sources:** Abdel-Massih et al. [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `pronouns-egy`
- **Form:** ana, inta, inti, huwwa, hiyya, i7na, intu, humma; no dual, no feminine plural in Egyptian.
- **Use:** used for emphasis or contrast, since the verb already shows person (pro-drop); inta/inti marks the addressee's gender.
- **Pitfalls:** using inta to a woman (en, zh-Hans, hi learners with no gendered "you"); overusing pronouns before every verb (all).
- **Teach and prove:** scene cards with the addressee's gender set; mastery = correct inta/inti in 9 of 10 gender-cued prompts and no redundant subject pronoun in short answers. Mastery profile: G.
- **Sources:** Abdel-Massih et al. [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `noun-gender`
- **Form:** masculine unmarked; feminine mostly with ة (-a); a few frequent feminines without it (body pairs, some places, sun, wind) and a few masculines in -a.
- **Use:** drives agreement of adjectives, verbs, pronouns and demonstratives in both tracks.
- **Pitfalls:** es, pt-BR and fr learners assume their own language's gender for the same noun; zh-Hans and en learners skip agreement.
- **Teach and prove:** every noun card shows gender; masculine/feminine pairs for jobs (`jobs-vocab`); mastery = correct gender on 20 mixed nouns including five unmarked feminines. Mastery profile: G.
- **Sources:** Ryding 2005 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `definite-article-il`
- **Form:** ال written on the noun; said il- in Egyptian, al- in MSA reading; assimilates before sun letters (`sun-and-moon-letters`). No indefinite article.
- **Use:** definiteness; also generic reference ("bread in general" takes the article).
- **Pitfalls:** omitting it for generics (en, es); adding a word for "a" (fr, pt-BR, es); writing it as a separate word.
- **Teach and prove:** tap-to-split cards showing ال joined to the noun; mastery = article present or absent correctly in 15 noun phrases, and the article recognised inside joined print words. Mastery profile: G.
- **Sources:** Abdel-Massih et al. [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `adjective-agreement`
- **Form:** adjective after the noun, agreeing in gender, number and definiteness (ال on both or neither).
- **Use:** the definiteness match separates a noun phrase from a sentence (noun with ال + adjective without ال is a nominal sentence).
- **Pitfalls:** adjective before noun (en, zh-Hans, hi); article on the noun only (all); missing feminine ة.
- **Teach and prove:** tile items building noun + adjective with and without ال; contrast item phrase vs sentence; mastery = three-way agreement correct in 8 of 10 productions. Mastery profile: G.
- **Sources:** Ryding 2005 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `possessive-suffixes-egy`
- **Form:** -i, -ak, -ik, -u, -ha, -na, -ku, -hum; after a vowel -ya, -k, -ki, -h; ة becomes -it- before a suffix.
- **Use:** possession on nouns and the base of every other suffix set (prepositions, objects).
- **Pitfalls:** forgetting the -it- of ة (all); -ak/-ik mixed by addressee gender; using a separate word for "my".
- **Teach and prove:** paradigm tiles on three nouns (one with ة), Say it before typing is proved; listening discrimination -ak/-ik; mastery = correct suffix and ة handling in 10 of 12 items. Mastery profile: G.
- **Sources:** Abdel-Massih et al. [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `idafa-construct`
- **Form:** noun + noun; only the last noun can take ال or a suffix; the first noun's ة is pronounced -it (Egyptian) / -at (MSA).
- **Use:** "X of Y", compound names, addresses, signs (station names, street names); very frequent in MSA print.
- **Pitfalls:** putting ال on the first noun (all); inserting a word for "of" (en, es, fr, pt-BR); hi learners reverse the order (Y ka X).
- **Teach and prove:** sign-reading items and tile building; mastery = correct definiteness pattern in 10 constructs, including a ة first noun read with -it. Mastery profile: G.
- **Sources:** Ryding 2005 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `bitaa3-possession`
- **Form:** بتاع (m), بتاعة (f), بتوع (pl) after the possessed noun, with possessive suffixes; agrees with the possessed noun.
- **Use:** the everyday Cairo alternative to suffixes and idafa, preferred with loanwords and long phrases; also "thing, whatsit" in speech. Absent from MSA.
- **Pitfalls:** agreement with the owner instead of the thing owned (es, pt-BR, fr transfer from "su/seu/son" logic is fine, but en learners guess); using it in MSA writing.
- **Teach and prove:** contrast cards suffix vs bitaa3 on the same noun; mastery = correct form and agreement in 8 of 10 and no bitaa3 in MSA-tagged items. Mastery profile: G.
- **Sources:** Abdel-Massih et al. [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `demonstratives-egy`
- **Form:** ده (m), دي (f), دول (pl), placed after a noun with ال, or alone as a pronoun.
- **Use:** pointing in speech; one set for near and far in Egyptian (MSA's near/far split comes at A2).
- **Pitfalls:** placing ده before the noun (all, from MSA or own language); dropping ال on the noun.
- **Teach and prove:** picture-pointing items; contrast with MSA order at A2; mastery = postposed demonstrative with ال in 9 of 10. Mastery profile: G.
- **Sources:** Abdel-Massih et al. [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `plurals-sound-and-broken`
- **Form:** sound masculine -iin (MSA -uun/-iin), sound feminine -aat, and broken plurals (internal patterns such as fu3uul, af3aal, fu3al).
- **Use:** broken plurals are learnt per noun; sound plurals mostly for human masculine participles and feminines in ة.
- **Pitfalls:** applying -aat or -iin to every noun (all); es and fr learners add -s mentally and skip the plural.
- **Teach and prove:** every noun card carries its plural; pattern-family drills later (`roots-and-patterns`); mastery = recall of the plural for 30 high-frequency nouns. Mastery profile: G.
- **Sources:** Ryding 2005 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `prepositions-with-suffixes`
- **Form:** في, على (3alee-), من (minn-), لـ (li-), مع (ma3aa-), عند (3and-) with possessive-type suffixes; stem changes before suffixes.
- **Use:** location, possession (`having-3and-ma3a`), indirect objects; the clitic لـ and بـ join the next word in writing.
- **Pitfalls:** using the free pronoun after the preposition (all); missing the stem change (3ala → 3alee-).
- **Teach and prove:** paradigm cards for each preposition; mastery = correct stem + suffix in 10 of 12 items. Mastery profile: G.
- **Sources:** Abdel-Massih et al. [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `present-tense-egy`
- **Form:** imperfect prefixes a-, ti-, yi-, ni- (with -i, -u endings) plus bi- (ba- for 1sg); written بـ / ب joined to the verb.
- **Use:** bi- imperfect for ongoing and habitual action; the bare imperfect is a separate concept (`bare-imperfect-uses`).
- **Pitfalls:** dropping bi- (learners who know MSA); confusing ti- for "you (m)" and "she" (all).
- **Teach and prove:** person-marking tiles on three verbs; listening "who is doing it"; mastery = correct prefix/ending for all persons on a new regular verb. Mastery profile: G.
- **Sources:** Abdel-Massih et al. [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `past-tense-egy`
- **Form:** perfect suffixes -t (1sg, 2m), -ti (2f), -it (3f), -na, -tu, -u; stem from the citation form.
- **Use:** completed actions; also the base form learners find in dictionaries.
- **Pitfalls:** -t for 3f (MSA -at heard as Egyptian -it is fine, but learners confuse -t "I/you" with -it "she"); dropping -u for "they".
- **Teach and prove:** paradigm on katab, shirib, raa7 (weak forms later); mastery = person correct on 10 of 12 in production, and 3f vs 1sg discriminated by ear. Mastery profile: G.
- **Sources:** Abdel-Massih et al. [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `future-ha-egy`
- **Form:** ha- (also written هـ or ح, heard as 7a-) + imperfect without bi-.
- **Use:** plans and predictions; MSA sa-/sawfa recognised at A2.
- **Pitfalls:** keeping bi- after ha- (all); writing ح and هـ inconsistently (accepted, `script-egyptian-spelling`).
- **Teach and prove:** contrast bi- vs ha- on the same verb; mastery = ha- + bare imperfect in 9 of 10 future prompts. Mastery profile: G.
- **Sources:** Abdel-Massih et al. [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `negation-mish-ma-sh`
- **Form:** مش before nouns, adjectives, participles, the future and bi- verbs (in some uses); ما…ش as a circumfix around perfect and imperfect verbs, and around some prepositions (ma-3andii-sh).
- **Use:** the two Egyptian negators; MSA lam/lan/laa/laysa come at A2–B2.
- **Pitfalls:** mish with perfect verbs (all); forgetting the final -sh; writing ما and ش apart.
- **Teach and prove:** sorting items "which negator"; mastery = correct negator choice in 10 of 12 mixed predicates. Mastery profile: G.
- **Sources:** Abdel-Massih et al. [I]; Woidich 2006 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `questions-egy`
- **Form:** إيه, مين, فين, إمتى, ليه, إزاي, كام, أنهي, usually left in place; yes/no by intonation; tags mish kida and walla eh.
- **Use:** everyday questions; MSA fronted question words come at A2 (`msa-questions-reading`).
- **Pitfalls:** fronting every question word (en, es, fr, pt-BR); using MSA maadhaa in speech.
- **Teach and prove:** answer-slot items (where would the answer go); mastery = in-situ question word in 8 of 10 productions and correct word choice. Mastery profile: G.
- **Sources:** Abdel-Massih et al. [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `having-3and-ma3a`
- **Form:** 3and- + suffix (owning), ma3aa- + suffix (on you now), li- + suffix (relatives, what is owed); negated ma-…-sh; past with كان.
- **Use:** Arabic has no verb "have"; the choice of preposition carries meaning.
- **Pitfalls:** looking for a verb (all); 3and for "I have the keys on me" (all).
- **Teach and prove:** three-way choice items with pictures; mastery = right preposition in 8 of 10, negation included. Mastery profile: G.
- **Sources:** Abdel-Massih et al. [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `fiih-there-is`
- **Form:** فيه (there is/are), مفيش (there is not), كان فيه (there was).
- **Use:** existence and availability (shops, transport); also "is there…?" by intonation.
- **Pitfalls:** using a "be" word or 3and (es hay, fr il y a are fine as a frame); mish fiih instead of mafiish.
- **Teach and prove:** mafiish taught as a chunk first and explained later by `negation-mish-ma-sh` (prerequisite changed 9 December 2026); availability role plays (kiosk); mastery = correct fiih/mafiish/kaan fiih in 9 of 10. Mastery profile: G.
- **Sources:** Abdel-Massih et al. [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `imperative-egy`
- **Form:** imperative stems with -i (f) and -u (pl), often with a prosthetic i-; the frequent irregular imperatives ta3aala, haat, khud, kul and iddi learnt as items; polite wrappers law samaHt, min faDlak.
- **Use:** instructions, directions, offers (itfaDDal); softened with wrappers for strangers.
- **Pitfalls:** bare imperatives to strangers (all); masculine form to a woman.
- **Teach and prove:** addressee-gender cued prompts; mastery = correct gender/number form and a wrapper with strangers in 8 of 10. Mastery profile: G.
- **Sources:** Abdel-Massih et al. [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `bare-imperfect-uses`
- **Form:** the imperfect stems (a-, ti-, yi-, ni-) without bi- after 3aayiz, mumkin, laazim and the other modals, after 3ashaan (purpose) and 2abl ma, in suggestions (yalla, khalliina) and wishes. Re-levelled from B1 on 9 December 2026.
- **Use:** the Egyptian substitute for the infinitive and subjunctive; the bi-/bare contrast (habit or now against dependent verb) is core from the first lessons, because the A1 frames in `wanting-and-can-egy` need it.
- **Pitfalls:** bi- after modals (all, because the bi- form is learnt first); infinitive-like forms invented (en, es, fr, pt-BR look for an infinitive); hi learners transfer the -naa infinitive frame.
- **Teach and prove:** taught with `present-tense-egy` as a contrast pair: bi- or not sorting, then the frame chunks 3aayiz/mumkin/laazim + verb in Say it or tiles; mastery = 9 of 10 correct bi- or bare choices, plus one bare imperfect produced after a modal. Mastery profile: G.
- **Sources:** Abdel-Massih et al. [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `wanting-and-can-egy`
- **Form:** عايز / عايزة / عايزين (participle) + noun or bare imperfect; ممكن + bare imperfect or noun; لازم + bare imperfect.
- **Use:** wanting, asking permission and possibility, obligation; the most useful A1 frames for transactions.
- **Pitfalls:** agreement of 3aayiz with the speaker's gender missed (all); bi- after mumkin.
- **Teach and prove:** shop role plays; mastery = correct agreement and bare imperfect after the modal in 9 of 10. Mastery profile: G.
- **Sources:** Abdel-Massih et al. [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `nisba-adjectives`
- **Form:** -i (m), -iyya (f), plural -iyyiin (Egyptian) / -iyyuun (MSA), sometimes a broken plural; ة of the base dropped.
- **Use:** nationality and origin (masri), and many everyday adjectives from nouns (taHti, 3arabi); also forms the -iyya abstract nouns at B2 (`word-building`).
- **Pitfalls:** missing the feminine -iyya (all); es and pt-BR learners add their own nationality suffix.
- **Teach and prove:** introduce-yourself chunks first; then derive from five country names; mastery = correct m/f/pl for ten nisbas. Mastery profile: G.
- **Sources:** Ryding 2005 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `quantifiers-egy`
- **Form:** kull + indefinite singular (every) or + definite (all of), ba3d (some of), shwayya, kitiir, kaam (+ singular noun).
- **Use:** amounts in shops and daily talk; kitiir and shwayya also as adverbs.
- **Pitfalls:** kull + plural for "every" (all); kaam + plural noun (es, fr, pt-BR, en).
- **Teach and prove:** picture quantity items; mastery = correct definiteness after kull and singular after kaam in 8 of 10. Mastery profile: G.
- **Sources:** Abdel-Massih et al. [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `everyday-vocab`
- **Form:** about 250 core lemmas for people, objects and daily life, Egyptian form first with the MSA word on tap where it differs; frequency band: Egyptian list ranks 1–500 (§4.5). Each entry carries: Arabic script with harakat (script track), transliteration (until faded), gender, plural (broken plural spelled out), root, track tag, the other-track equivalent, audio in Cairo speech.
- **Use:** the situations of the map row: Core high-frequency words for people, objects and daily life, in their Egyptian forms, with the MSA word shown where it differs.
- **Pitfalls:** learning only the MSA word from dictionaries (heritage and textbook learners); ignoring the plural.
- **Teach and prove:** picture recognition, listening pick, then recall (Say it or joined tiles until `script-keyboard-input` is proved, typed Arabic after); mastery = recall plus correct plural for the first 150. Mastery profile: V.
- **Sources:** CEFR (shared id); frequency list (docs/languages/ar.md §2) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `numbers-0-to-100`
- **Form:** Egyptian cardinals wa7id to miyya: the teens in -taashar, the tens in -iin, compounds units-first (wa7id w-3ishriin); Arabic-Indic digits alongside; MSA number words recognised in print only. The duals of time units (yomeen, sa3teen) are met as chunks here, and explain why two + noun is usually a dual; the dual itself is taught at A2 (`dual-forms`). Each entry carries: Egyptian form, digit in both systems, MSA form on tap; for 3–10 the short form used before nouns (talat, arba3) noted.
- **Use:** the situations of the map row: Egyptian number forms (wa7id, itneen, talaata …, the -taashar teens, the tens), with Arabic-Indic digits; MSA number words recognised in print; the duals of time units (yomeen, sa3teen) are met as chunks, and the dual itself is taught at A2 (`dual-forms`).
- **Pitfalls:** tens-first order (en, es, fr, pt-BR, zh-Hans; hi is units-first too, so positive transfer); MSA forms in speech.
- **Teach and prove:** dictation of prices and phone numbers; mastery = 20 random numbers heard and written, 20 said, units-first order kept. Mastery profile: V.
- **Sources:** Abdel-Massih et al. [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `numbers-time`
- **Form:** prices in gineeh and 2irsh, clock time with is-saa3a, wi-nuSS, wi-rub3, wi-tilt, illa, dates with month names (`days-months-seasons`); sa3teen and yomeen as chunks for two hours and two days. Each entry carries: the frame by label, digits in both systems, audio.
- **Use:** the situations of the map row: Prices in pounds and piastres, telling the time with is-saa3a, wi-nuss and wi-rub3 and illa, and dates.
- **Pitfalls:** "it is" before the time (all); confusing illa (to) and wi (past).
- **Teach and prove:** clock and price-tag items; mastery = 10 times and 10 prices understood and produced. Mastery profile: V.
- **Sources:** Abdel-Massih et al. [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `family-vocab`
- **Form:** about 30 lemmas: parents, siblings, children, spouse, grandparents, and the four uncle/aunt words (3amm/3amma paternal, khaal/khaala maternal), cousins as "son of my 3amm" etc. Each entry carries: gender, plural, possessed forms (abuuya, akhuuya: the special stems of abb and akh), polite and child forms.
- **Use:** the situations of the map row: Family words, including the separate words for uncles and aunts on the mother's and the father's side.
- **Pitfalls:** one word for uncle (en, es, fr, pt-BR); hi learners have the paternal/maternal split (positive transfer: chacha/mama).
- **Teach and prove:** family-tree items; mastery = paternal vs maternal choice correct in 8 of 10 and possessed forms of abb/akh produced. Mastery profile: V.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `food-drink-vocab`
- **Form:** about 60 lemmas: everyday Egyptian dishes and staples (3eesh, fuul, Ta3miyya, koshari), drinks (shaay, 2ahwa, 3aSiir), and the MSA menu words. Each entry carries: track tag (menu MSA vs spoken Egyptian), collective/unit status where relevant (`collective-and-unit-nouns`), plural.
- **Use:** the situations of the map row: Everyday Egyptian food and drink (ful, koshari, 3eesh for bread, shaay, ahwa) and the MSA menu words.
- **Pitfalls:** MSA khubz for bread in speech; pronouncing ق in 2ahwa as q in Cairo speech.
- **Teach and prove:** menu reading (MSA) plus ordering (Egyptian); mastery = 30 items recognised in print and 20 produced in speech. Mastery profile: V.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `home-vocab`
- **Form:** about 40 lemmas: rooms (2oDa, Saala, maTbakh, Hammaam), furniture, appliances (many loans). Each entry carries: gender, plural, loan origin where relevant.
- **Use:** the situations of the map row: Rooms, furniture and everyday objects in a flat.
- **Pitfalls:** MSA ghurfa in speech; plural of loans.
- **Teach and prove:** picture labelling; mastery = 25 recalled. Mastery profile: V.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `colors-vocab`
- **Form:** basic colours in the af3al / fa3la / fu3l pattern (masculine, feminine, plural), plus loan colours (beej, bambi) that do not inflect. Each entry carries: all three forms; Egyptian feminine without final hamza (Hamra).
- **Use:** the situations of the map row: Colour words and their masculine, feminine and plural forms.
- **Pitfalls:** using the masculine for every noun (all); inflecting loan colours.
- **Teach and prove:** agreement items with nouns of each gender; mastery = all three forms for eight colours. Mastery profile: V.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `body-vocab`
- **Form:** about 30 lemmas and the frame "my X hurts" (X + suffix + biywga3ni / waja3 by label). Each entry carries: gender (paired body parts are feminine), dual for pairs, plural.
- **Use:** the situations of the map row: Body parts and saying where it hurts.
- **Pitfalls:** masculine agreement with feminine paired parts (all).
- **Teach and prove:** pharmacy role play; mastery = 20 parts plus the pain frame. Mastery profile: V.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `clothing-vocab`
- **Form:** about 25 lemmas, many loans (bantaloon, 2amiiS with MSA qamiiS on tap, jakitta), sizes. Each entry carries: loan origin, plural, gender.
- **Use:** the situations of the map row: Everyday clothes, with the loans Egyptians use.
- **Pitfalls:** fr and en learners use the source-language pronunciation of loans.
- **Teach and prove:** shop scene; mastery = 15 recalled with Egyptian pronunciation. Mastery profile: V.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `weather-vocab`
- **Form:** about 15 lemmas: Harr, bard, shams, hawa, maTar, the frames "it is hot" (id-dunya Harr by label). Each entry carries: whether used as noun or adjective in the frame.
- **Use:** the situations of the map row: Heat, cold, sun, wind and the rare rain.
- **Pitfalls:** adding a subject "it" (en, fr).
- **Teach and prove:** weather-icon items; mastery = 10 recalled in the frame. Mastery profile: V.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `places-town-vocab`
- **Form:** about 40 lemmas: street, square, metro station, pharmacy, mosque, church, market, kiosk, bank, hospital; many appear on MSA signs. Each entry carries: track (sign form vs spoken form where they differ), plural.
- **Use:** the situations of the map row: Street, metro, pharmacy, mosque, church, market, kiosk and other public places.
- **Pitfalls:** only the sign (MSA) form learnt; mispronouncing ق in place names.
- **Teach and prove:** map items and sign reading; mastery = 25 recognised in print and 20 produced. Mastery profile: V.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `directions-vocab`
- **Form:** yimiin, shimaal, 3ala Tuul, 2uddaam, wara, gamb, 2urayyib, b3iid, and the landmark style of Cairo directions. Each entry carries: whether it takes a suffix (gambi, 2uddaamak).
- **Use:** the situations of the map row: Right, left, straight on, near and far, and landmarks as Cairenes give directions.
- **Pitfalls:** shimaal heard as "north" (MSA meaning) instead of "left" (Egyptian); hi and en learners expect street names.
- **Teach and prove:** route-following listening; mastery = a five-step route followed and given. Mastery profile: V.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `jobs-vocab`
- **Form:** about 30 jobs, each with its feminine (mostly ة) and plural. Each entry carries: m/f/pl, the title used in address where one exists (`names-titles-and-kunya`).
- **Use:** the situations of the map row: Common jobs and their feminine forms.
- **Pitfalls:** masculine for women (all).
- **Teach and prove:** introduce-yourself items; mastery = m/f/pl for 15 jobs. Mastery profile: V.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `days-months-seasons`
- **Form:** days (il-7add to is-sabt), the European-derived months used in Egypt (yanaayir…), seasons; Levantine month names and Hijri months recognised. Each entry carries: the day–number link (it-tneen, it-talaat), the Hijri name for Ramadan and the Eids.
- **Use:** the situations of the map row: Days of the week, the month names used in Egypt (the European-derived names; the Levantine names and Hijri months recognised) and seasons.
- **Pitfalls:** expecting the week to start Monday; confusing il-7add (Sunday) with "one".
- **Teach and prove:** calendar items; mastery = all days and months recognised and produced. Mastery profile: V.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `common-adjectives`
- **Form:** about 60 adjectives with opposites (kwayyis/wiHish, kibiir/Sughayyar), with m/f/pl forms. Each entry carries: all forms including broken plurals (kubaar), the elative (`comparatives-and-elatives`).
- **Use:** the situations of the map row: Frequent describing words and their opposites.
- **Pitfalls:** masculine only (all); MSA jayyid in speech.
- **Teach and prove:** opposite pairs, agreement items; mastery = 40 adjectives with correct agreement. Mastery profile: V.
- **Sources:** CEFR (shared id); frequency list [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `common-verbs`
- **Form:** the 80 most frequent Egyptian verbs, each learnt as a past/present pair (raa7/yiruu7, 3amal/yi3mil) with its stem vowel. Each entry carries: both stems, root, verb form (I–X), weak-letter flag, masdar on tap.
- **Use:** the situations of the map row: The most frequent verbs, learnt by their past and present stems.
- **Pitfalls:** guessing the imperfect vowel (all); using MSA citation (3sg perfect) as an infinitive.
- **Teach and prove:** pair recall; mastery = both stems for 50 verbs. Mastery profile: V.
- **Sources:** CEFR (shared id); frequency list [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `signs-and-print-vocab-msa`
- **Form:** about 80 MSA print words: dukhuul, khuruug, maftuuH, mughlaq, mamnuu3, idfa3, isHab, menu headings, price words; read, not spoken. Each entry carries: MSA form, Egyptian spoken equivalent, a photo-style context label.
- **Use:** the situations of the map row: The MSA words of public print: entrance, exit, open, closed, no entry, pull, push, prices and menu headings; read, not spoken.
- **Pitfalls:** reading them with Egyptian vowels (accepted) or not recognising them without harakat.
- **Teach and prove:** sign recognition without harakat after the gate; mastery = 60 of 80 recognised unvowelled. Mastery profile: V.
- **Sources:** Street print (judgement) [V-doc `docs/curriculum/ar.md`, level table]; placement *(judgement)*; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `script-arabic-basics`
- **Form:** abjad vs alphabet: consonants and long vowels written, short vowels optional; joined letters; no capitals.
- **Use:** the map row: Arabic is an abjad written right to left in joined letters: consonants and long vowels are letters, short vowels are optional marks, and there are no capital letters.
- **Pitfalls:** expecting every vowel to be written and reading unvowelled words letter by letter (all, esp. en, es, pt-BR, fr); hi learners expect an inherent vowel as in Devanagari; zh-Hans learners expect one symbol per syllable.
- **Teach and prove:** one explainer card, then real-word reading in set 1; mastery = learner explains why a word can be read two ways (multiple choice). Mastery profile: S. Scoring: recognition items only (no audio scoring); the concept is proved by later letter concepts. Minimal-pair families: word-shape cards showing the same root with and without harakat (by label). (full entry: `docs/curriculum/phonology/ar.md`, Concept notes).
- **Sources:** Ryding 2005 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `script-reading-direction`
- **Form:** right-to-left Arabic, left-to-right digits and Latin inside it.
- **Use:** the map row: Lines, pages and books run right to left; digits and Latin words inside Arabic text run left to right, so a mixed line is read in both directions.
- **Pitfalls:** reading digits inside an Arabic line right to left (all); losing the place when a Latin brand name or price breaks the line (all); assuming a book opens from the left (all except heritage learners).
- **Teach and prove:** order-tapping items; mastery = 10 mixed lines tapped in the right order. Mastery profile: S. Scoring: tap-in-reading-order items; no audio. Minimal-pair families: mixed lines with prices and brand names. (full entry: `docs/curriculum/phonology/ar.md`, Concept notes).
- **Sources:** Unicode bidirectional algorithm, UAX 9 [V UAX 9 Unicode Bidirectional Algorithm v18.0.0 rev 52 (Arabic-Indic digits are class AN, shown left to right), unicode.org/reports/tr9/, read 2026-12-09]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `script-letters-set-1`
- **Form:** ا ل م ن ي و ه ر ب ت in all positions.
- **Use:** the map row: The ten most frequent letters first (ا ل م ن ي و ه ر ب ت), each met in a real word in the first lesson.
- **Pitfalls:** confusing ن ي ب ت in medial position, where only the dots differ (all); reading ه as a vowel ending (en, fr); hearing ر as the learner's own r (uvular for fr, approximant for en).
- **Teach and prove:** `confusable` and `build` cards [V-doc `non-latin-foundation.md` §2]; mastery = two clean recognition proofs per letter. Mastery profile: S. Scoring: letter-to-sound and sound-to-letter recognition; transcript scoring of read-aloud words. Minimal-pair families: real two- and three-letter words from these letters. (full entry: `docs/curriculum/phonology/ar.md`, Concept notes).
- **Sources:** Letter frequency (judgement; recount on the corpus in docs/languages/ar.md §2) [V-doc `docs/curriculum/ar.md`, level table]; placement *(judgement)*; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `script-letters-set-2`
- **Form:** ك س ع د ف ق ح ج; first sounds English lacks (ع ح).
- **Use:** the map row: ك س ع د ف ق ح ج, including the first two sounds English lacks (ع and ح).
- **Pitfalls:** ع read as a vowel or skipped (all, esp. en, zh-Hans, pt-BR); ح merged with ه (all); ق given its Cairo value in MSA words or its MSA value in Egyptian words (all); ج read as English j in Egyptian words.
- **Teach and prove:** as set 1; mastery = two recognition proofs per letter. Mastery profile: S. Scoring: recognition; ع/ح sounds scored only weakly by transcript. Minimal-pair families: set-2 letters against set-1 look-alikes. (full entry: `docs/curriculum/phonology/ar.md`, Concept notes).
- **Sources:** Letter frequency (judgement) [V-doc `docs/curriculum/ar.md`, level table]; placement *(judgement)*; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `script-letters-set-3`
- **Form:** ش ص خ ط ز ث ذ ض غ ظ ء; emphatic vs plain partners.
- **Use:** the map row: The less frequent letters ش ص خ ط ز ث ذ ض غ ظ and the hamza ء, with each emphatic taught against its plain partner.
- **Pitfalls:** emphatics read as their plain partners (all); ث ذ read as t d or s z in MSA reading (es, fr, pt-BR, zh-Hans); خ and غ confused with ح and ر (en, zh-Hans).
- **Teach and prove:** as set 1; mastery = two recognition proofs per letter. Mastery profile: S. Scoring: recognition; emphatics weakly by transcript. Minimal-pair families: ص/س, ط/ت, ض/د, ظ/ز pairs. (full entry: `docs/curriculum/phonology/ar.md`, Concept notes).
- **Sources:** Letter frequency (judgement) [V-doc `docs/curriculum/ar.md`, level table]; placement *(judgement)*; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `script-dot-families`
- **Form:** same base shape, different dots (ب ت ث ن ي; ج ح خ; د ذ; ر ز; س ش; ص ض; ط ظ; ع غ; ف ق).
- **Use:** the map row: One base shape carries different letters by the number and place of dots (ب ت ث ن ي, ج ح خ, د ذ, ر ز, س ش, ص ض, ط ظ, ع غ, ف ق); the main look-alike set for reading.
- **Pitfalls:** miscounting dots (two against three) in ت/ث and ش/س (all); not knowing that Egyptian print often writes final ي without dots as ى, so a final ى can be -ii as well as -aa (all); ف and ق confused in final form (all).
- **Teach and prove:** `confusable` cards; mastery = 90% across 30 mixed items. Mastery profile: S. Scoring: tap-to-place dots; pick the letter. Minimal-pair families: the nine families listed. (full entry: `docs/curriculum/phonology/ar.md`, Concept notes).
- **Sources:** Confusability sets (judgement) [V-doc `docs/curriculum/ar.md`, level table]; placement *(judgement)*; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `script-positional-forms`
- **Form:** isolated, initial, medial, final shapes; large changes for ه ع غ ك ي.
- **Use:** the map row: Each letter has isolated, initial, medial and final shapes; a few change a lot (ه ع غ ك ي), most only gain or lose a tail.
- **Pitfalls:** not recognising medial ه and ع as the same letters (all); not recognising final ـي as the same letter as initial يـ (all); expecting space between letters of one word (all).
- **Teach and prove:** build words from tiles that re-render joined [V-doc `languages/ar.md` §E.4]; mastery = 90% shape identification. Mastery profile: S. Scoring: match-the-shape and `build` items. Minimal-pair families: one letter across four positions in real words. (full entry: `docs/curriculum/phonology/ar.md`, Concept notes).
- **Sources:** Unicode Arabic shaping [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `script-non-joining-letters`
- **Form:** ا د ذ ر ز و (and ة ء) do not join forward; gaps inside a word vs spaces between words.
- **Use:** the map row: ا د ذ ر ز و (and ة and ء) never join the next letter, so words break into pieces; learners must tell gaps inside a word from spaces between words.
- **Pitfalls:** taking the gap after ا د ذ ر ز و as a word boundary (all); trying to join the next letter when writing (all).
- **Teach and prove:** count-the-words items; mastery = 10 lines segmented correctly. Mastery profile: S. Scoring: word-boundary tapping. Minimal-pair families: words with two or three breaks. (full entry: `docs/curriculum/phonology/ar.md`, Concept notes).
- **Sources:** Unicode Arabic shaping [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `script-long-vowels`
- **Form:** ا و ي as aa uu ii and as consonants w y; ى at word end; long aa is usually written with ا, and the dagger-alif words are the exception (`script-dagger-alif-and-wasla`).
- **Use:** the map row: ا و ي as the long vowels aa, uu, ii, the same و and ي as the consonants w and y, and alif maqsura ى at the end of words; long aa is usually written with ا, and the frequent exceptions are taught in `script-dagger-alif-and-wasla`.
- **Pitfalls:** reading و and ي as vowels when they are consonants w and y, or the reverse (all); reading MSA final ى as ii instead of aa (all; in Egyptian print a final ى often stands for -ii); treating every long aa as written with ا (all).
- **Teach and prove:** sound-to-spelling items; mastery = long vowels written in dictation of 10 words. Mastery profile: S. Scoring: read-aloud transcript can catch wrong vowel quality only when it changes the word. Minimal-pair families: short/long pairs (`vowel-length`). (full entry: `docs/curriculum/phonology/ar.md`, Concept notes).
- **Sources:** Ryding 2005 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `script-harakat`
- **Form:** fatha, kasra, damma, sukun.
- **Use:** the map row: Fatha, kasra and damma for short a, i and u, and sukun for no vowel; shown as a reading aid during the script track and faded with mastery.
- **Pitfalls:** pronouncing sukun as a vowel (all); confusing kasra under a letter with a dot (all); taking a haraka for a stress mark (es, pt-BR, whose written accents mark stress).
- **Teach and prove:** full vocalisation in the script track, fading (map § Reading aids); mastery = 90% mark placement on 20 words. Mastery profile: S. Scoring: tap-to-place marks; reading vowelled words aloud. Minimal-pair families: one consonant skeleton read with different harakat. (full entry: `docs/curriculum/phonology/ar.md`, Concept notes).
- **Sources:** Ryding 2005 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `script-shadda-tanwin`
- **Form:** shadda (doubling) and tanwin -an -in -un; tanwin alif in fixed words (shukran, ahlan, jiddan).
- **Use:** the map row: Shadda marks a doubled consonant, which changes meaning; tanwin marks -an, -in and -un, met in MSA and in fixed everyday words such as shukran and ahlan.
- **Pitfalls:** ignoring shadda and so reading a different verb form (all, esp. en, zh-Hans, which have no consonant length); pronouncing tanwin in pausal reading and in Egyptian words (all).
- **Teach and prove:** placement and reading; mastery = shadda placed in 9 of 10 known words. Mastery profile: S. Scoring: placement items; shadda audible through `gemination`. Minimal-pair families: doubled/undoubled verb pairs (darasa/darrasa by label). (full entry: `docs/curriculum/phonology/ar.md`, Concept notes).
- **Sources:** Ryding 2005 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `script-hamza-seats`
- **Form:** hamza on alif (أ إ), waw (ؤ), ya (ئ), on the line (ء), madda (آ).
- **Use:** the map row: The glottal stop hamza written on alif, waw, ya or the line, and alif madda; read at A1, with the hamza often left off in everyday writing (accepted).
- **Pitfalls:** reading the seat letter (و, ي) as a vowel or consonant instead of the hamza (all); treating أ and ا as different words in search and typing (all; dropped hamza is accepted).
- **Teach and prove:** read and match; dropped hamza in answers accepted with a note; mastery = recognition of all seats. Mastery profile: S. Scoring: recognition only at A1; productive seat rules at B1 (`msa-spelling-rules`). Minimal-pair families: common words with each seat. (full entry: `docs/curriculum/phonology/ar.md`, Concept notes).
- **Sources:** Ryding 2005 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `script-dagger-alif-and-wasla`
- **Form:** written against said: the dagger alif (unwritten long aa) in a fixed handful of very frequent words (هذا, هذه, ذلك, لكن, الله, هؤلاء as labels), and hamzat al-wasl, whose vowel is said only at the start of an utterance and drops after a preceding word (the article ال; ابن, اسم, اثنان; Forms VII–X, their verbal nouns and many imperatives), against hamzat al-qat' (أ إ), which is always said. Added 9 December 2026 (resolver pass).
- **Use:** the map row: The long aa that is not written with ا in a few very frequent words (dagger alif, a small superscript alif in vowelled text: هذا, هذه, ذلك, لكن, الله, هؤلاء as labels), and hamzat al-wasl (ٱ): the vowel of the article and the initial i- of ابن, اسم, اثنان, of Forms VII–X and their verbal nouns and of many imperatives drops after a preceding word, unlike hamzat al-qat' (أ إ), which is always said.
- **Pitfalls:** reading هذا as hadha with a short a, and لكن as lakin with a short a (all, since the spelling hides the long vowel); saying the article vowel after wa- and fi (all); dropping the hamza of أ (hamzat al-qat') by analogy.
- **Teach and prove:** shown with the small alif and the wasla sign in fully vowelled text during the script track, then without; listening pick and read-aloud of short phrases; mastery = 9 of 10 dagger-alif words read with long aa, and wasla vs qat' sorted correctly in 9 of 10. Mastery profile: S. Scoring: recognition and read-aloud: a transcript sees a missing long aa only when it makes another word; the wasla elision is not visible in a transcript (audio scoring later). Interim evidence is listening and read-aloud matching. Minimal-pair families: the dagger-alif words by label; wasla words after a particle (wa-, fi, bi-) against the same words utterance-first; وصل and قطع contrasts by label (اسم with wasla against أسماء with hamzat al-qat': same root, not a minimal pair). (full entry: `docs/curriculum/phonology/ar.md`, Concept notes).
- **Sources:** Ryding 2005 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `script-special-shapes`
- **Form:** ة (-a, -it/-at in construct), ى (final alif), the obligatory لا ligature.
- **Use:** the map row: ة (the feminine ending said -a, or -it before a following noun or suffix), ى at the end of a word, and the required ligature لا.
- **Pitfalls:** reading ة as h or t everywhere instead of -a and -it/-at in construct (all); reading MSA final ى as ii (all; Egyptian print often writes final -ii as ى); writing ل + ا without the لا ligature by hand (all).
- **Teach and prove:** reading items; mastery = ة read correctly in isolation and construct in 9 of 10. Mastery profile: S. Scoring: recognition and reading of construct forms. Minimal-pair families: ة words alone and in idafa. (full entry: `docs/curriculum/phonology/ar.md`, Concept notes).
- **Sources:** Unicode Arabic shaping [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `script-egyptian-spelling`
- **Form:** same letters, Cairo sounds (ق as 2, ج as g, ث/ذ as t/s, d/z); colloquial spellings without a standard (ده/دا, إيه/ايه).
- **Use:** the map row: Egyptian is written with the same letters but read with Cairo sounds (ق often a glottal stop, ج as g, ث and ذ as t, s, d or z); colloquial spelling has no fixed standard, so common variants are shown and accepted.
- **Pitfalls:** reading Egyptian captions with MSA values (ق as q, ج as j) (all, esp. learners with MSA classroom background); marking variant spellings as errors (all).
- **Teach and prove:** reveal cards; mastery = 10 Egyptian caption words read with Cairo values. Mastery profile: S. Scoring: reading Egyptian captions aloud scored against Cairo pronunciation; variant spellings accepted. Minimal-pair families: caption words with each correspondence. (full entry: `docs/curriculum/phonology/ar.md`, Concept notes).
- **Sources:** Hinds & Badawi 1986 [I]; Woidich 2006 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `script-eastern-digits`
- **Form:** ٠–٩ against 0–9; look-alikes ٥ (5) vs 0, ٠ (0) as a dot, ٦ vs 7 shapes.
- **Use:** the map row: The digits ٠١٢٣٤٥٦٧٨٩, used in Egypt on prices, number plates, buses and forms alongside 0 to 9; numbers are read left to right.
- **Pitfalls:** confusing ٥ (5) with 0 and ٠ (0) with a dot (all); confusing the mirror shapes ٧ (7) and ٨ (8), and ٢ (2) with ٣ (3) (all); reading ٦ (6) as a Western 7 (all); reading multi-digit numbers right to left (all).
- **Teach and prove:** match and dictation; mastery = 20 multi-digit numbers read. Mastery profile: S. Scoring: recognition and typing. Minimal-pair families: prices, plates, phone numbers. (full entry: `docs/curriculum/phonology/ar.md`, Concept notes).
- **Sources:** Unicode Arabic-Indic digits [V Unicode Arabic chart U+0600–06FF, unicode.org/charts/PDF/U0600.pdf (Unicode 18.0.0): ARABIC-INDIC DIGIT ZERO to NINE at U+0660–0669, read 2026-12-09]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `script-handwriting-strokes`
- **Form:** right-to-left strokes, body first, dots and marks last.
- **Use:** the map row: Tracing each letter right to left, body first and dots and marks last, then joined forms in short words; practised by finger tracing.
- **Pitfalls:** writing letters left to right (all); adding dots before the body (all); joining non-joining letters forward (all).
- **Teach and prove:** tracing; mastery = each traced letter within tolerance twice. Mastery profile: S. Scoring: finger tracing against authored medians [V-doc `languages/ar.md` §E.6]. Minimal-pair families: 28 isolated letters; joins for the 12 most frequent. (full entry: `docs/curriculum/phonology/ar.md`, Concept notes).
- **Sources:** School primers [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `script-keyboard-input`
- **Form:** the iOS Arabic layout; automatic joining; Arabizi in chat tasks.
- **Use:** the map row: The iOS Arabic keyboard (the system joins letters automatically), harakat optional; Arabizi accepted in chat-style tasks.
- **Pitfalls:** looking for positional forms on the keyboard (all); typing ة as ه or ى as ي (accepted with a note); switching keyboards mid-word for digits (all).
- **Teach and prove:** short typing items; mastery = 10 words typed correctly. Mastery profile: S. Scoring: typed answers normalised (map, grading note 3; `languages/ar.md` §E.3). Minimal-pair families: letters in non-obvious key positions. (full entry: `docs/curriculum/phonology/ar.md`, Concept notes).
- **Sources:** iOS Arabic keyboard [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `script-reading-fluency`
- **Form:** decoding without transliteration; the reading gate.
- **Use:** the map row: Decoding signs, menus, prices and short captions without the transliteration layer; the checkpoint where transliteration switches off by default and harakat begin to thin.
- **Pitfalls:** falling back on transliteration (all); guessing unvowelled words from one letter without context (all); losing speed on mixed right-to-left and left-to-right lines (all).
- **Teach and prove:** gate test; mastery = gate passed (transliteration off by default afterwards) [V-doc `non-latin-foundation.md` §2.4]. Mastery profile: S. Scoring: timed recognition of signs, menus and captions without the aid layer. Minimal-pair families: real signage and caption lines (by label). (full entry: `docs/curriculum/phonology/ar.md`, Concept notes).
- **Sources:** Okiri script gate (judgement) [V-doc `docs/curriculum/ar.md`, level table]; placement *(judgement)*; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `alphabet-and-spelling-aloud`
- **Form:** letter names (alif, baa, taa …) and the traditional order (not the teaching order).
- **Use:** the map row: The letter names (alif, ba, ta …) and the usual alphabet order, spelling a name aloud, and writing foreign names in Arabic letters.
- **Pitfalls:** using the teaching order or the learner's own alphabet order for lookups (all); naming ة as taa (it is taa marbuuTa) (all); writing p and v with ب and ف inconsistently in foreign names (all).
- **Teach and prove:** spell-your-name items; mastery = own name and two others spelled and written. Mastery profile: S. Scoring: spelling-aloud transcript checked letter by letter. Minimal-pair families: foreign names written in Arabic letters (p → ب, v → ف conventions). (full entry: `docs/curriculum/phonology/ar.md`, Concept notes).
- **Sources:** Ryding 2005 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `emphatic-consonants`
- **Form:** ص ض ط ظ against س د ت ز; vowel backing around emphatics.
- **Use:** the map row: ص ض ط ظ are said with the tongue root pulled back, which darkens neighbouring vowels; practised in minimal pairs against س د ت and ز.
- **Pitfalls:** emphatics said as plain س د ت ز and the vowels kept front (en, es, pt-BR, fr, zh-Hans); retroflex ट ड substituted for ط ض (hi); over-backing every neighbouring vowel (all).
- **Teach and prove:** listening discrimination first, then production; mastery = 85% discrimination on pairs. Mastery profile: P. Scoring: transcript catches only word-changing errors (صيف/سيف); full scoring needs phoneme audio later. Minimal-pair families: minimal pairs by consonant pair. (full entry: `docs/curriculum/phonology/ar.md`, Concept notes).
- **Sources:** Watson 2002 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `pharyngeals-ain-ha`
- **Form:** ع vs hamza and ا; ح vs ه and خ.
- **Use:** the map row: The voiced pharyngeal ع and the voiceless ح, contrasted with hamza and ه in very frequent words.
- **Pitfalls:** ع dropped or replaced by a glottal stop (en, es, pt-BR, zh-Hans); ح said as h or as خ (en, es: Spanish j is velar, so ح tends to become خ); ه dropped (fr, which has no h).
- **Teach and prove:** discrimination, then production in high-frequency words; mastery = 85% discrimination. Mastery profile: P. Scoring: transcript catches word-changing errors; ع dropped is the commonest failure. Minimal-pair families: pairs with ع/ء and ح/ه. (full entry: `docs/curriculum/phonology/ar.md`, Concept notes).
- **Sources:** Watson 2002 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `khaa-and-ghayn`
- **Form:** خ vs ك, ح; غ vs ر, ق.
- **Use:** the map row: The back fricatives خ (as in Scottish loch) and غ (a gargled r), against ك, ق and ر.
- **Pitfalls:** خ said as k or h (en; zh-Hans pinyin h and es j, both [x], are close to خ: positive transfer); غ said as g or as the learner's r (en, pt-BR; es learners can start from the [ɣ] of g between vowels); fr learners use their uvular r for غ and then use غ for ر (positive transfer with a trap).
- **Teach and prove:** es (j) and fr (r) speakers get positive-transfer hints; mastery = 85% discrimination. Mastery profile: P. Scoring: transcript, weak. Minimal-pair families: pairs by contrast. (full entry: `docs/curriculum/phonology/ar.md`, Concept notes).
- **Sources:** Watson 2002 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `qaf-jim-and-interdentals`
- **Form:** Cairo 2 for ق and g for ج; ث is t in everyday words and s in learned ones, ذ is d (everyday) or z (learned), ظ is D (emphatic d, everyday) or Z (emphatic z, learned); the learned values go with `learned-words-keep-qaf`. MSA values when reading MSA.
- **Use:** the map row: In Cairo speech ق is usually a glottal stop and ج is g; ث is t in everyday words and s in learned ones, ذ is d or z, and ظ is an emphatic d in everyday words and an emphatic z in learned ones (`learned-words-keep-qaf`); MSA reading keeps q, th and dh, with Egyptian g for ج accepted.
- **Pitfalls:** MSA q, j, th, dh used in everyday Egyptian words (learners from MSA courses, heritage learners of other dialects); Cairo 2 and g carried into learned words that keep q (all); English th used for everyday ث words (en).
- **Teach and prove:** reveal cards and listening; mastery = correct value by track in 9 of 10. Mastery profile: P. Scoring: track-aware: Cairo values expected in Egyptian items, MSA values (Egyptian g accepted) in MSA items. Minimal-pair families: everyday words with each letter. (full entry: `docs/curriculum/phonology/ar.md`, Concept notes).
- **Sources:** Woidich 2006 [I]; Watson 2002 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `vowel-length`
- **Form:** short vs long vowels. In Cairo speech a long vowel occurs only in a stressed syllable: it shortens when a suffix moves the stress away, and before two consonants.
- **Use:** the map row: Long and short vowels change meaning; in Egyptian a long vowel is kept only in a stressed syllable, so it shortens when a suffix moves the stress away and before two consonants, and the same word can sound shorter in a phrase.
- **Pitfalls:** no phonemic length, so long and short vowels merge (en, es, pt-BR, fr, zh-Hans); long vowels kept unstressed when a suffix moves the stress (all); hi learners transfer their own long/short pairs well (positive transfer).
- **Teach and prove:** discrimination then production; mastery = 85% discrimination. Mastery profile: P. Scoring: transcript catches word-changing length errors only. Minimal-pair families: short/long pairs (by label). (full entry: `docs/curriculum/phonology/ar.md`, Concept notes).
- **Sources:** Watson 2002 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `gemination`
- **Form:** single vs doubled consonants (form I vs form II verbs, adjectives).
- **Use:** the map row: Holding a doubled (shadda) consonant longer; doubling changes meaning and verb form.
- **Pitfalls:** single consonant for a doubled one, which changes the verb form (en, zh-Hans, es, pt-BR, fr); hi learners transfer their geminates (positive transfer).
- **Teach and prove:** discrimination; mastery = 85%. Mastery profile: P. Scoring: transcript catches verb-form changes. Minimal-pair families: form I/II pairs. (full entry: `docs/curriculum/phonology/ar.md`, Concept notes).
- **Sources:** Watson 2002 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `sun-and-moon-letters`
- **Form:** l of the article assimilated before the 14 sun letters (ت ث د ذ ر ز س ش ص ض ط ظ ل ن: t th d dh r z s sh S D T Z l n) and kept before the moon letters; in Cairo speech it also commonly assimilates to ج (g, ig-g-) and optionally to ك and ق, both accepted in Egyptian items.
- **Use:** the map row: The l of the article merges into a following sun letter (ت ث د ذ ر ز س ش ص ض ط ظ ل ن, 14 letters) and is kept before the moon letters; in Cairo speech it also commonly merges into ج (said g) and optionally into ك and ق; written ال either way.
- **Pitfalls:** saying the l of the article before a sun letter (all); assimilating before moon letters (all, by over-generalising); in Cairo items, failing to recognise ig-g- before ج (all).
- **Teach and prove:** sort items, then reading aloud; mastery = 90% correct sorting. Mastery profile: P. Scoring: read-aloud transcript cannot see it; audio scoring later. Minimal-pair families: sun vs moon noun lists. (full entry: `docs/curriculum/phonology/ar.md`, Concept notes).
- **Sources:** Ryding 2005 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `question-intonation`
- **Form:** rising yes/no question vs falling statement on the same words; MSA adds hal in print.
- **Use:** the map row: Egyptian yes/no questions keep statement order and rise at the end; written MSA adds hal.
- **Pitfalls:** adding a question word or inversion where Egyptian keeps statement order (en, fr); flat contour (zh-Hans: tone used instead of intonation); falling contour on yes/no questions (all).
- **Teach and prove:** listening pick then imitation; mastery = 90% listening discrimination. Mastery profile: P. Scoring: not scorable from transcript; audio later. Minimal-pair families: statement/question pairs by label. (full entry: `docs/curriculum/phonology/ar.md`, Concept notes).
- **Sources:** Watson 2002 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `long-ee-oo-and-diphthongs`
- **Form:** Egyptian ee and oo where MSA reads ay and aw (same written ي and و after fatha).
- **Use:** the map row: The same written ي and و after fatha are read as long ee and oo in Egyptian speech and as the diphthongs ay and aw in MSA reading; both are accepted in their track.
- **Pitfalls:** reading ي and و after fatha as MSA ay and aw in Egyptian speech, or as ee and oo in MSA reading (all, esp. heritage learners); en learners glide ee and oo into diphthongs.
- **Teach and prove:** reveal card with both readings; mastery = right reading for the track in 8 of 10. Mastery profile: P. Scoring: track-aware: either accepted in its track; transcripts cannot see the difference. Minimal-pair families: high-frequency words with the correspondence (house, day, why: by label). (full entry: `docs/curriculum/phonology/ar.md`, Concept notes).
- **Sources:** Watson 2002 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `introducing-yourself`
- **Form:** frames by label: ana + name; ana min + place / ana + nisba; bi- verb + job; ism + suffix + eh as the return question frame.
- **Use:** first meetings in Cairo: name, origin (nisba), work, family and where you live; the questions Egyptians ask early (married? children? religion is rarely asked directly).
- **Pitfalls:** register and track traps: Egyptian speech; with elders add حضرتك; MSA self-introduction only in formal writing (B1).
- **Teach and prove:** scripted role play, then free intro; mastery = five facts given and two asked with correct gender forms. Mastery profile: F.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `likes-and-dislikes`
- **Form:** frames by label: ba7ibb + noun/verb, mish ba7ibb, 3aagibni (agreeing with the thing liked), kamaan (me too), wala ana (me neither, by label); ana la2 means not me / I don't.
- **Use:** food, football, films and music talk.
- **Pitfalls:** register and track traps: Egyptian; MSA uHibbu recognised only.
- **Teach and prove:** preference surveys; mastery = 3aagib agreeing with the liked thing in 8 of 10. Mastery profile: F.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `everyday-transactions`
- **Form:** frames by label: bikaam; 3aayiz + item; mumkin + item; fakka (change); khaliiha 3alayya-type insistence recognised.
- **Use:** kiosk, shop, market, koshari shop, pharmacy; paying cash or by phone wallet; friendly bargaining in markets.
- **Pitfalls:** register and track traps: Egyptian; ya ustaaz / ya madaam to sellers; no bargaining in fixed-price shops (taught as culture).
- **Teach and prove:** role plays with price dictation; mastery = complete purchase with price understood. Mastery profile: F.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `simple-online-posts`
- **Form:** frames by label: perfect verb + place; 3aagibni; emoji; Arabizi accepted.
- **Use:** a short post or comment about what you did or liked.
- **Pitfalls:** register and track traps: colloquial Egyptian in Arabic script or Arabizi; MSA would sound stiff here.
- **Teach and prove:** compose-a-caption items graded on content and track; mastery = two posts with correct past forms. Mastery profile: F.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `relaying-simple-information`
- **Form:** frames by label: biy2uul + info; maktuub + info (it says); in English or the learner's language where the task asks.
- **Use:** passing on a price, time, platform, name or the gist of an MSA sign to a companion.
- **Pitfalls:** register and track traps: reading MSA, relaying in Egyptian or the learner's language.
- **Teach and prove:** sign-to-message items; mastery = 8 of 10 facts relayed correctly. Mastery profile: F.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `everyday-faith-formulas`
- **Form:** frames by label: the formulas as fixed chunks with their social function.
- **Use:** formulas Muslims and Christians in Egypt both use daily: in shaa2 allaah (hope, polite maybe), il-7amdu lillaah (thanks, how are you reply), maa shaa2 allaah (admiring without envy), ya rabb.
- **Pitfalls:** register and track traps: never drilled as jokes, games or wrong-answer distractors (map, grading note 7); learners of any or no faith use them socially.
- **Teach and prove:** situation-to-formula matching; mastery = correct formula in 8 of 10 situations. Mastery profile: F.
- **Sources:** Badawi 1973 [I]; cultural notes (docs/languages/ar.md §6); every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `greetings-politeness`
- **Form:** frames by label: call-and-response pairs, learnt as pairs.
- **Use:** greetings with set replies: ahlan / ahlan biik; SabaaH il-kheer / SabaaH in-nuur; is-salaamu 3aleekum / wa-3aleekum is-salaam; thanks and apologies (shukran, 3afwan, aasif, ma3lesh).
- **Pitfalls:** register and track traps: salaam greeting widely used; replies must match the greeting; gendered biik/biiki.
- **Teach and prove:** reply-to-greeting items; mastery = right reply to 10 greetings. Mastery profile: F.
- **Sources:** Abdel-Massih et al. [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `two-arabics-diglossia`
- **Form:** frames by label: Egyptian = speech; MSA = print and news; one script for both.
- **Use:** why there are two Arabics; which one each card uses (track labels).
- **Pitfalls:** register and track traps: neither is presented as wrong or lesser (map header, point 5).
- **Teach and prove:** sorting items (where would you meet this?); mastery = 9 of 10 contexts sorted. Mastery profile: F.
- **Sources:** Ferguson 1959 [I]; Badawi 1973 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `polite-address-egy`
- **Form:** frames by label: حضرتك (polite you, with 2nd-person verbs), ya ustaaz, ya madaam, ya 7agg/7agga, ya basha, ya ganaab, ya fandim recognised.
- **Use:** strangers, elders, officials, shopkeepers.
- **Pitfalls:** register and track traps: inta/inti with peers and children; ya basha and ya ganaab are street-friendly or ironic in some settings (noted).
- **Teach and prove:** pick-the-address items by addressee age and role; mastery = 8 of 10. Mastery profile: F.
- **Sources:** Abdel-Massih et al. [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

## A2

### `active-participles-egy`
- **Form:** faa3il pattern (and mu- forms for derived verbs) with -a (f) and -iin (pl): raayi7, 3aarif, saakin, waakhid.
- **Use:** states (knowing, living, wanting), going-to with motion verbs, and recent results (perfect-like).
- **Pitfalls:** bi- verb for states (3aarif vs biya3rif); missing agreement.
- **Teach and prove:** contrast cards participle vs bi- verb; mastery = 8 of 10 correct choices. Mastery profile: G.
- **Sources:** Abdel-Massih et al. [I]; Woidich 2006 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `kaan-and-past-habits`
- **Form:** كان (inflected) + noun/adjective/prepositional phrase; كان + bi- imperfect (used to, was doing); 3ammaal + imperfect (going on and on).
- **Use:** past states and past habits; the past of nominal sentences.
- **Pitfalls:** perfect for past habits (es, fr, pt-BR map imperfecto/imparfait well if shown); uninflected kaan.
- **Teach and prove:** then-and-now items; mastery = kaan + bi- for habits in 8 of 10. Mastery profile: G.
- **Sources:** Abdel-Massih et al. [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `object-suffixes-egy`
- **Form:** -ni (me), -ak, -ik, -u/-h, -ha, -na, -ku, -hum on verbs; stress shifts and vowel lengthening before -sh in the negative.
- **Use:** pronoun objects always attach; free pronouns are not objects.
- **Pitfalls:** -i instead of -ni for "me" (all); stress errors in negatives.
- **Teach and prove:** tile building; mastery = 9 of 12 correct, including two negatives. Mastery profile: G.
- **Sources:** Abdel-Massih et al. [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `indirect-object-li`
- **Form:** -li, -lak, -lik, -lu, -laha, -lina, -luku, -luhum attached to the verb; double objects (direct + li-) on one verb.
- **Use:** to/for someone: give, say, bring, send.
- **Pitfalls:** separate li- word; wrong order with two suffixes.
- **Teach and prove:** request items; mastery = 8 of 10 including two double-object forms. Mastery profile: G.
- **Sources:** Abdel-Massih et al. [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `comparatives-and-elatives`
- **Form:** af3al (akbar, a7san) with min (than); af3al + indefinite noun or idafa for superlative. Invariant in Egyptian; MSA has the feminine elative fu3laa (kubraa, uulaa) in attributive use, recognised at A2 and produced in formal writing at B2.
- **Use:** comparison in both tracks.
- **Pitfalls:** a word for "more" with the base adjective (en, es, fr, pt-BR); feminine forms of af3al in Egyptian.
- **Teach and prove:** compare-two-items cards; mastery = 10 elatives formed and used. Mastery profile: G.
- **Sources:** Ryding 2005 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `relative-illi`
- **Form:** اللي (invariant) after a definite noun; resumptive pronoun in the clause for non-subjects.
- **Use:** who, which, that; also free relatives (whoever).
- **Pitfalls:** missing the resumptive pronoun (en, es, fr, pt-BR); illi after an indefinite noun (`indefinite-relative-clauses`).
- **Teach and prove:** combine-two-ideas tiles; mastery = resumptive pronoun present in 8 of 10. Mastery profile: G.
- **Sources:** Abdel-Massih et al. [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `roots-and-patterns`
- **Form:** three-consonant roots on patterns (fa3al, fi3aal, maf3al, faa3il …), by label.
- **Use:** finding families of words and guessing meaning; the dictionary order of MSA dictionaries.
- **Pitfalls:** treating weak letters as root consonants or the reverse.
- **Teach and prove:** root-family cards; extract-the-root items; mastery = root found in 15 of 20 known words. Mastery profile: G.
- **Sources:** Ryding 2005 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `weak-verbs-egy`
- **Form:** hollow (shaaf/yishuuf), defective (mishi/yimshi), doubled (7abb/yi7ibb), and the frequent irregulars (gih, kal, khad).
- **Use:** most of the top 50 verbs are weak; stems change with person.
- **Pitfalls:** regularising the past stem (target shuft, error *shaaft, by label); wrong imperfect vowel.
- **Teach and prove:** paradigm cards for each class; mastery = all persons for five weak verbs. Mastery profile: G.
- **Sources:** Abdel-Massih et al. [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `modals-extended-egy`
- **Form:** il-mafruuD (should), yimkin (maybe), ya reet (I wish), Daruuri (necessary), with the bare imperfect.
- **Use:** advice, possibility, wishes.
- **Pitfalls:** bi- after modals; ya reet with the wrong tense for past regrets (B1).
- **Teach and prove:** advice items; mastery = 8 of 10. Mastery profile: G.
- **Sources:** Abdel-Massih et al. [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `time-clauses-lamma`
- **Form:** لما, قبل ما, بعد ما, أول ما with the perfect (past) or bare imperfect (future/general).
- **Use:** when, before, after, as soon as.
- **Pitfalls:** future ha- inside the time clause (en, fr); missing ma after 2abl/ba3d.
- **Teach and prove:** sequence items; mastery = correct verb form in 8 of 10. Mastery profile: G.
- **Sources:** Abdel-Massih et al. [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `real-conditionals-egy`
- **Form:** law or iza + perfect in the if-clause; result with ha-, imperative or bi-.
- **Use:** real and likely conditions; the perfect does not mean past here.
- **Pitfalls:** imperfect in the if-clause (all); reading the perfect as past.
- **Teach and prove:** if-then tiles; mastery = perfect in the if-clause in 9 of 10. Mastery profile: G.
- **Sources:** Abdel-Massih et al. [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `dual-forms`
- **Form:** -een (Egyptian), -aan/-ayn (MSA), with ة becoming -it-/-at-; agreement in plural in Egyptian.
- **Use:** two of a noun, replacing the number two; frequent with time units.
- **Pitfalls:** itneen + plural (all); dual agreement on Egyptian verbs.
- **Teach and prove:** count-two items; mastery = 10 duals including ة nouns. Mastery profile: G.
- **Sources:** Ryding 2005 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `number-noun-agreement`
- **Form:** 3–10 + plural (short number forms), 11+ + singular; Egyptian simplifications; the MSA gender polarity recognised at B1.
- **Use:** counting things and money.
- **Pitfalls:** plural after 11+ (all); full number forms before nouns.
- **Teach and prove:** price and count items; mastery = 9 of 10. Mastery profile: G.
- **Sources:** Abdel-Massih et al. [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `msa-sentence-types-reading`
- **Form:** verb-first (VS) news sentences, nominal sentences (SV), laysa.
- **Use:** recognising who does what in headlines and notices; at A2 the productive step is rebuilding verb-first order from tiles; free writing from B1.
- **Pitfalls:** reading the first noun as subject in VS order; missing the singular verb before a plural subject.
- **Teach and prove:** who-did-what items on short headlines, then tile rebuilds of verb-first order (singular verb before a plural subject); mastery = 8 of 10 recognised and 8 of 10 correct rebuilds. Mastery profile: G.
- **Sources:** Ryding 2005 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `msa-pronouns-demonstratives`
- **Form:** anaa, anta, anti, huwa, hiya, naHnu, antum, hum; haadhaa, haadhihi, haa2ulaa2, dhaalika, tilka; demonstrative before the noun.
- **Use:** print reference; near/far contrast.
- **Pitfalls:** Egyptian order (noun + ده) carried into MSA; haadhaa with feminine nouns.
- **Teach and prove:** pair cards Egyptian/MSA; productive route: choose and type the MSA demonstrative for a given noun (haadhaa/haadhihi by gender) and rebuild demonstrative + noun order from tiles; mastery = 9 of 10 recognised and 8 of 10 correct productive items. Mastery profile: G.
- **Sources:** Ryding 2005 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `msa-tense-markers-reading`
- **Form:** sa-, sawfa (future), lam (past negative + jussive), lan (future negative), qad (+ perfect: has; + imperfect: may), maa, laa.
- **Use:** time and negation in print.
- **Pitfalls:** reading lam + imperfect as present (all).
- **Teach and prove:** time-of-event items, then the productive route: choose the marker for a given time and polarity (sa-, lam, lan, qad) and place it in a tile frame; mastery = 9 of 10 recognised and 8 of 10 correct choices. Mastery profile: G.
- **Sources:** Ryding 2005 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `collective-and-unit-nouns`
- **Form:** collective (masculine, uncountable) and unit noun in ة, with a sound plural -aat for counted units.
- **Use:** produce, eggs, trees, animals, materials: the general kind vs one or several counted.
- **Pitfalls:** plural for the general kind (en, es, fr, pt-BR); counting with the collective.
- **Teach and prove:** market items by kilo vs by piece; mastery = collective/unit/plural chosen correctly in 8 of 10. Mastery profile: G.
- **Sources:** Ryding 2005 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `reflexive-and-reciprocal`
- **Form:** nafs- + suffix (myself, yourself; also "the same", "want to"); ba3d (each other) in Egyptian, ba3Duhum ba3Dan in MSA.
- **Use:** reflexive and reciprocal reference; derived verb forms V, VI, VIII cover many reflexive/reciprocal verbs (B1).
- **Pitfalls:** nafs- meaning "same" misread as reflexive; es and fr se transfer to verbs.
- **Teach and prove:** contrast items; mastery = 8 of 10. Mastery profile: G.
- **Sources:** Abdel-Massih et al. [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `lissa-duration-frequency-egy`
- **Form:** lissa + participle/perfect (still, just), lissa + negation (not yet), khalaaS (already, done), ba2aa- + suffix + time (for how long), min + time (since/ago), kull, marra, daayman, saa3aat, abadan.
- **Use:** duration, recency and frequency, constant in conversation.
- **Pitfalls:** a present-perfect structure transferred (en, es, fr, pt-BR); lissa read only as "still".
- **Teach and prove:** timeline items; mastery = 8 of 10. Mastery profile: G.
- **Sources:** Abdel-Massih et al. [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `negative-indefinites-egy`
- **Form:** negation + 7add (anyone), 7aaga (anything), wala + noun (not a single), abadan (never), khaaliS (at all); wala … wala (neither … nor).
- **Use:** nobody, nothing, never; negation is still required on the verb.
- **Pitfalls:** dropping the verb negation (en "nobody came" transfer); es/pt-BR/fr negative concord is positive transfer.
- **Teach and prove:** answer-in-the-negative items; mastery = 8 of 10. Mastery profile: G.
- **Sources:** Abdel-Massih et al. [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `msa-questions-reading`
- **Form:** hal, a-; maadhaa (with verbs), maa (with nouns), man, ayna, mataa, kayfa, kam (+ accusative singular), limaadhaa, ayy.
- **Use:** questions in print, headlines, forms and news; each paired with its Egyptian word.
- **Pitfalls:** maadhaa vs maa confusion; using MSA forms in Egyptian speech items (flagged, not failed).
- **Teach and prove:** pair matching and reading items; productive route: build an MSA question from tiles (hal or the question word fronted); mastery = 9 of 10 recognised and 8 of 10 correct tile builds. Mastery profile: G.
- **Sources:** Ryding 2005 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `prohibitions-and-lets-egy`
- **Form:** ma-ti-…-sh (negative imperative), balaash (+ noun or bare imperfect), mamnuu3 (signs); yalla, khalliina (+ bare imperfect); MSA laa + jussive recognised.
- **Use:** telling someone not to do something, signs, and suggesting doing something together.
- **Pitfalls:** mish + imperative (all); bi- after yalla.
- **Teach and prove:** sign reading and role play; mastery = 8 of 10. Mastery profile: G.
- **Sources:** Abdel-Massih et al. [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `similarity-and-equality`
- **Form:** zayy + noun/suffix, zayy ma + clause, nafs il- + noun, mish zayy; MSA mithl, ka- recognised.
- **Use:** like, as, the same as, as … as (zayy for equality).
- **Pitfalls:** an elative with "as" (en "as big as" transfer).
- **Teach and prove:** comparison items; mastery = 8 of 10. Mastery profile: G.
- **Sources:** Ryding 2005 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `msa-suffix-pronouns`
- **Form:** -ii/-nii, -ka, -ki, -hu, -haa, -naa, -kum, -hum, -humaa, -hunna, -kunna (by label); vowel harmony -hi/-him after i.
- **Use:** reading print, where these suffixes differ from Egyptian (-hu vs -u, -kum vs -ku).
- **Pitfalls:** reading ـه as Egyptian -u (accepted aloud in Egyptian items, flagged in MSA items).
- **Teach and prove:** pair cards; productive route: choose and type the MSA suffix on a given noun, verb or preposition; mastery = 9 of 10 recognised and 8 of 10 correct typed suffixes. Mastery profile: G.
- **Sources:** Ryding 2005 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `manner-adverbs-egy`
- **Form:** bi- + noun for manner (bi-sur3a, bi-raa7a by label); a masculine singular adjective after the verb used as an adverb (kwayyis, gamiil); kida (like this) and izzaay (how); degree words awi (after the word it modifies) and giddan (more formal); MSA -an adverbs recognised in print only (produced at B2 in `msa-adverbial-accusatives`).
- **Use:** saying how something is done and how much; awi is the everyday intensifier, giddan sounds more formal or written [I].
- **Pitfalls:** awi placed before the adjective (en, es, fr, pt-BR put "very" first); the adverbial adjective made to agree with the subject (all); MSA -an forms used in speech (learners from MSA courses); zh-Hans learners look for an equivalent of the adverb marker 地; hi learners can map bi- + noun onto noun + से (positive transfer) [I].
- **Teach and prove:** choose-the-form (bi- + noun against adjective), transform an adjective into bi- + noun where both exist, Say it describing how someone does something; mastery = recognition and recall on two different days plus one productive use with awi after the word. Mastery profile: G.
- **Sources:** Abdel-Massih et al. (adverbials) [I]; Ryding 2005 (MSA adverbial accusative) [I]; written in the migration (9 Dec 2026), not seen by the two reviewers [V-doc `docs/curriculum/reviews/ar.md`, Post-review changes].

### `shopping-money-vocab`
- **Form:** about 50 lemmas: price, change (fakka, baa2i), discount, size, return, receipt, phone wallet, instalments; Egyptian list ranks to ~1,500. Each entry carries: track, plural, collocations (by label).
- **Use:** the situations of the map row: Prices, change, sizes, returns, phone wallets and receipts.
- **Pitfalls:** MSA words in market speech; English "cash" style loans not recognised.
- **Teach and prove:** role plays with receipts; mastery = 35 recalled. Mastery profile: V.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `travel-transport-vocab`
- **Form:** about 50 lemmas: metro, microbus, taxi and ride apps, train, ticket, station, stop, platform, fare. Each entry carries: track (station signs are MSA), plural, loans (uubar, taks).
- **Use:** the situations of the map row: Metro, microbus, taxi and ride apps, trains, tickets and stations.
- **Pitfalls:** MSA sign words in speech.
- **Teach and prove:** route and ticket items; mastery = 35 recalled. Mastery profile: V.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `health-vocab`
- **Form:** about 50 lemmas: symptoms, pharmacy, doctor, medicine forms, appointments. Each entry carries: track (prescriptions and leaflets in MSA), gender, plural.
- **Use:** the situations of the map row: Symptoms, the pharmacy and the doctor.
- **Pitfalls:** body-part gender (`body-vocab`); MSA symptom words in speech.
- **Teach and prove:** pharmacy role play; mastery = 35 recalled. Mastery profile: V.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `daily-routine-vocab`
- **Form:** about 50 lemmas: getting up, meals (fiTaar, ghada, 3asha), work, prayer times as daily time markers, evenings out, sleep. Each entry carries: verb pairs (past/present), time collocations.
- **Use:** the situations of the map row: Getting up, meals, work, prayer times as part of the day, evenings out and sleep.
- **Pitfalls:** ghada placed at noon (Egyptian lunch is mid-afternoon: culture note).
- **Teach and prove:** describe-your-day items; mastery = 35 recalled. Mastery profile: V.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `leisure-sports-vocab`
- **Form:** about 50 lemmas, football first (league, national team, goal, match, fan), films, music, outings, cafés. Each entry carries: loans (gool, maatsh), plural.
- **Use:** the situations of the map row: Football first (league and national team), films, music, outings and cafés.
- **Pitfalls:** none specific; register of club rivalry kept light.
- **Teach and prove:** football clip items; mastery = 35 recalled. Mastery profile: V.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `describing-people`
- **Form:** about 40 adjectives for appearance and character, many in colour/defect pattern. Each entry carries: m/f/pl, connotation flags (polite alternatives for weight and age).
- **Use:** the situations of the map row: Appearance and character.
- **Pitfalls:** blunt adjectives where Egyptians soften.
- **Teach and prove:** picture description; mastery = 25 recalled with agreement. Mastery profile: V.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `feelings-vocab`
- **Form:** about 40 lemmas: emotions and states, many as participles (za3laan, mabsuuT, ta3baan, 2al2aan). Each entry carries: m/f/pl, the frame with min or 3ala (by label).
- **Use:** the situations of the map row: Emotions and states, many as participles and adjectives.
- **Pitfalls:** agreement with the speaker's gender missed.
- **Teach and prove:** emoji-to-word items; mastery = 25 recalled. Mastery profile: V.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `nature-and-animals-vocab`
- **Form:** about 40 lemmas: the Nile, sea, desert, seasons, common animals (collective/unit where relevant). Each entry carries: collective/unit status, plural.
- **Use:** the situations of the map row: The Nile, the sea, the desert, the seasons and common animals.
- **Pitfalls:** counting collectives (`collective-and-unit-nouns`).
- **Teach and prove:** picture items; mastery = 25 recalled. Mastery profile: V.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `egy-msa-word-pairs`
- **Form:** the 300 most frequent pairs where the tracks differ (now: dilwa2ti/al-aan; want: 3aayiz/uriidu; how: izzay/kayfa; good: kwayyis/jayyid; where: feen/ayna), linked across the two frequency lists (§4). Each entry carries: both forms, root relation (same root or unrelated), which counts as two lemmas (map, § Vocabulary targets).
- **Use:** the situations of the map row: The everyday words that differ between the tracks (3aayiz/uriidu, dilwa2ti/al-aan, izzay/kayfa, kwayyis/jayyid, feen/ayna), learnt as pairs so reading and speaking reinforce each other.
- **Pitfalls:** MSA words in Egyptian speech (heritage and textbook learners); Egyptian forms in formal writing.
- **Teach and prove:** pair cards in both directions; mastery = 200 pairs recognised both ways. Mastery profile: V.
- **Sources:** Al-Kitaab integrated approach [I]; Badawi 1973 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `loanwords-in-egyptian`
- **Form:** about 100 everyday loans from English, French, Italian and Turkish, with Egyptian sounds and plurals (asanseer, tilifoon, bantaloon). Each entry carries: source language, Egyptian plural, stress.
- **Use:** the situations of the map row: Everyday words from English, French, Italian and Turkish (and their Egyptian sounds and plurals), and English terms in tech and office talk.
- **Pitfalls:** source-language pronunciation (en, fr); fr learners guess French meanings that drifted (`false-friends`).
- **Teach and prove:** listening recognition; mastery = 60 recognised, 30 produced with Egyptian sounds. Mastery profile: V.
- **Sources:** Hinds & Badawi 1986 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `big-numbers-ordinals-fractions`
- **Form:** miyya, miteen, the hundreds (tultumiyya …), alf, alfeen, talat t-alaaf, malyoon; ordinals awwil to 3aashir; fractions nuSS, rub3, tilt. Each entry carries: Egyptian form, digit forms, MSA form on tap, the noun form after each (singular after miyya and alf).
- **Use:** the situations of the map row: miyya, miteen and the hundreds, alf and alfeen, malyoon; ordinals (awwil, taani, taalit) and fractions (nuss, rub3, tilt), for prices, floors, dates and phone numbers.
- **Pitfalls:** tens-first order inside compounds; plural after miyya.
- **Teach and prove:** price, floor and date dictation; mastery = 20 large numbers and 10 ordinals. Mastery profile: V.
- **Sources:** Abdel-Massih et al. [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `word-stress-egy`
- **Form:** Cairo stress by syllable weight: a heavy final syllable (CVVC, CVCC) takes it; otherwise a heavy penult; otherwise the penult or antepenult by the Cairene counting rule. It shifts with suffixes and differs from MSA and Levantine in some word shapes (Cairene madrása against MSA/Levantine mádrasa).
- **Use:** the map row: Cairene stress falls on a heavy final syllable (CVVC, CVCC), otherwise on a heavy penult, otherwise on the penult or antepenult by the Cairene counting rule, and moves when suffixes are added; it differs from MSA and Levantine stress in some word shapes.
- **Pitfalls:** stressing the first syllable by default (en); MSA or Levantine stress on Cairene words such as madrása (learners from MSA courses); not moving stress when a suffix is added (all).
- **Teach and prove:** stress-tap items; mastery = 80% stress placement in listening. Mastery profile: P. Scoring: not visible in transcripts; audio scoring later. Minimal-pair families: a stem with and without suffixes (by label). (full entry: `docs/curriculum/phonology/ar.md`, Concept notes).
- **Sources:** Watson 2002 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `connected-speech-egy`
- **Form:** short-vowel elision, article and prepositions joined to the next word, helping vowels in clusters.
- **Use:** the map row: Dropped short vowels, the article and prepositions running into the next word, and helping vowels between consonant clusters.
- **Pitfalls:** pronouncing every short vowel of the citation form (all); failing to recognise prepositions and the article run into the next word (all); missing helping vowels and hearing a cluster as a new word (all).
- **Teach and prove:** slow-to-normal listening ladders; mastery = 80% comprehension at normal speed on learner clips. Mastery profile: P. Scoring: transcripts tolerate it; listening items test it. Minimal-pair families: citation form vs phrase form (by label). (full entry: `docs/curriculum/phonology/ar.md`, Concept notes).
- **Sources:** Watson 2002 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `msa-reading-aloud-pausal`
- **Form:** reading MSA without case endings at pauses, with the wasla vowel elided across words (`script-dagger-alif-and-wasla`); MSA q, th, dh modelled, Egyptian values accepted at A2.
- **Use:** the map row: Reading print aloud without case endings at a pause (the everyday way), with the wasla vowel elided across words; MSA q, th and dh are modelled, and Egyptian values are accepted until `msa-standard-sounds` (B1).
- **Pitfalls:** pronouncing case endings at a pause (learners from classical-style courses); pronouncing the wasla vowel after a preceding word (all); reading ة as -t at a pause (all).
- **Teach and prove:** read-aloud items; mastery = a short notice read with correct pausal endings and wasla elision; Egyptian consonant values accepted until `msa-standard-sounds` (B1). Mastery profile: P. Scoring: transcript checks words; sounds by later audio scoring. Minimal-pair families: short notices and headlines. (full entry: `docs/curriculum/phonology/ar.md`, Concept notes).
- **Sources:** Ryding 2005 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `learned-words-keep-qaf`
- **Form:** Egyptians say q (and s, z for ث ذ) in learned, religious and news words, but 2 in everyday words.
- **Use:** the map row: Egyptians say q (and often th as s, dh as z) in words from MSA, religion and the news, while keeping the glottal stop in everyday words; both habits are taught.
- **Pitfalls:** using Cairo 2 in learned, religious and news words that keep q (all); using q in everyday words (learners from MSA courses).
- **Teach and prove:** sort items; mastery = 8 of 10. Mastery profile: P. Scoring: track-aware lexicon flag per word. Minimal-pair families: everyday vs learned words from the same root (by label). (full entry: `docs/curriculum/phonology/ar.md`, Concept notes).
- **Sources:** Woidich 2006 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `everyday-connectors`
- **Form:** frames by label: wi, bass, 3ashaan, ba3deen, 3ala fikra, walla (or, in questions) against aw; MSA wa, laakin, li-anna, thumma, aw, am.
- **Use:** linking simple sentences in speech and short messages.
- **Pitfalls:** register and track traps: Egyptian set in speech, MSA set in print.
- **Teach and prove:** link-two-ideas tiles; mastery = five connectors used correctly. Mastery profile: F.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `invitations-and-arrangements`
- **Form:** frames by label: ta3aala/ta3aali, ma tiigi, yalla, in shaa2 allaah (with its polite-maybe reading), maashi, khalliiha marra tanya.
- **Use:** inviting, suggesting a time, accepting, declining politely.
- **Pitfalls:** register and track traps: an invitation is often declined once before acceptance (`hospitality-insistence`).
- **Teach and prove:** role play with a decline; mastery = invite, accept and decline each once. Mastery profile: F.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `online-transactions`
- **Form:** frames by label: fixed app phrases (by label), location sharing, order status words.
- **Use:** delivery and ride apps, phone-wallet payments, app messages in Egyptian with English words.
- **Pitfalls:** register and track traps: colloquial plus English; MSA in app terms and conditions.
- **Teach and prove:** simulated app chats; mastery = complete an order chat. Mastery profile: F.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `relaying-the-main-point`
- **Form:** frames by label: biy2uul inn, il-mawDuu3 inn (by label).
- **Use:** the main point of a short message, announcement or MSA notice, passed on in Egyptian.
- **Pitfalls:** register and track traps: MSA in, Egyptian out.
- **Teach and prove:** notice-to-voice-note items; mastery = main point relayed in 8 of 10. Mastery profile: F.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `group-task-language`
- **Form:** frames by label: ra2y + suffix + eh (asking views), maashi, tamaam, ma3a + suffix (agreeing), khalliina + bare imperfect.
- **Use:** small-group planning.
- **Pitfalls:** register and track traps: Egyptian; politeness to seniors (`polite-address-egy`).
- **Teach and prove:** group simulation; mastery = suggest, ask and agree. Mastery profile: F.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `hospitality-insistence`
- **Form:** frames by label: itfaDDal / itfaDDali; refusal chunks with wallaahi; acceptance after insistence.
- **Use:** itfaDDal, the offer-refuse-insist exchange, accepting or declining food and help.
- **Pitfalls:** register and track traps: a first refusal is polite, not final; guests praise food with set formulas (`occasion-formulas-egy`).
- **Teach and prove:** role play with two refusals; mastery = handles the exchange in three scenes. Mastery profile: F.
- **Sources:** Cultural notes (docs/languages/ar.md §6) [V-doc `docs/curriculum/ar.md`, level table]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `occasion-formulas-egy`
- **Form:** frames by label: wish/reply pairs, gendered and plural forms.
- **Use:** everyday moments with a fixed wish and fixed reply: after a meal (bil-hana wish-shifa), shower or haircut (na3iiman), something new (mabruuk), illness (salaamtak / allaah yisallimak), return from travel (Hamdilla 3as-salaama), thanks for food (tislam iidak).
- **Pitfalls:** register and track traps: used across faiths; MSA equivalents only in formal cards.
- **Teach and prove:** situation-to-pair matching, then reply production; mastery = correct reply in 8 of 10. Mastery profile: F.
- **Sources:** Abdel-Massih et al. [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `polite-requests`
- **Form:** frames by label: law samaHt / law samaHti, min faDlak, mumkin + حضرتك, ma3lesh, baraaHa (take your time).
- **Use:** asking strangers and service staff.
- **Pitfalls:** register and track traps: bare imperatives only with peers and family.
- **Teach and prove:** request role plays; mastery = softened request in 9 of 10. Mastery profile: F.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `informal-messages`
- **Form:** frames by label: greeting openers, voice-note culture noted.
- **Use:** messages as Egyptians write them: colloquial in Arabic script, free spellings, English words, emoji.
- **Pitfalls:** register and track traps: no MSA in personal chats (would sound cold or jokey).
- **Teach and prove:** reply-to-message items graded for track and content; mastery = three natural replies. Mastery profile: F.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `arabizi-chat`
- **Form:** frames by label: digit conventions; English-like spellings of vowels.
- **Use:** Arabic in Latin letters with digits (2 ء, 3 ع, 5 خ, 7 ح, also 8/9 in some usage) in chats and comments.
- **Pitfalls:** register and track traps: chat and comments only; converted to Arabic script for feedback [V-doc `languages/ar.md` §E.2].
- **Teach and prove:** read Arabizi items, then accepted input; mastery = 10 Arabizi messages read. Mastery profile: F.
- **Sources:** Real chat usage (judgement) [V-doc `docs/curriculum/ar.md`, level table]; placement *(judgement)*; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `names-titles-and-kunya`
- **Form:** frames by label: ya + title + first name; kunya by eldest son's name (by label).
- **Use:** name structure (given name + father + grandfather or family), kunya (umm X, abu X) used for parents, titles (doktoor, bashmuhandis, ustaaz/ustaaza, 7agg/7agga, abla).
- **Pitfalls:** register and track traps: titles with professionals and elders; first name alone with peers; Coptic and Muslim naming both present.
- **Teach and prove:** pick-the-address items; mastery = 8 of 10. Mastery profile: F.
- **Sources:** Hinds & Badawi 1986 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `taboo-and-sensitive-topics`
- **Form:** frames by label: maa shaa2 allaah as the praise softener.
- **Use:** topics to avoid early or handle carefully: religion debates, politics, income, a woman's family members by name, criticism of Egypt; praising children or possessions without maa shaa2 allaah (the evil eye); left hand and shoe-sole gestures; alcohol and pork at shared meals.
- **Pitfalls:** register and track traps: awareness only, not rules for natives; strong language stays recognition-only at C1 (`strong-language-awareness`).
- **Teach and prove:** situation judgement items; mastery = 8 of 10 judgements. Mastery profile: F.
- **Sources:** — (judgement) [V-doc `docs/curriculum/ar.md`, level table]; placement *(judgement)*; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

## B1

### `hypothetical-conditionals-egy`
- **Form:** law + (kaan +) perfect or participle in the if-clause; the result takes kaan + ha- imperfect (the most frequent frame, would / would have), kaan + perfect (would have) or kaan + bi- imperfect; all three are accepted, and context decides present or past.
- **Use:** unreal present and past conditions, regrets with ya reet.
- **Pitfalls:** a bare ha- imperfect without kaan in an unreal result; omitting kaan altogether; es, fr, pt-BR learners look for a conditional mood.
- **Teach and prove:** what-if items with unreal premises; mastery = 8 of 10 correct frames. Mastery profile: G.
- **Sources:** Abdel-Massih et al. [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `reported-speech-egy`
- **Form:** 2aal inn + suffix (innu, inn-aha); 2aal li- + suffix; iza / law for reported yes/no questions; question word kept for wh-questions.
- **Use:** reporting statements, questions and requests; tense is not back-shifted.
- **Pitfalls:** back-shifting tenses (en, es, fr, pt-BR); dropping inn.
- **Teach and prove:** pass-the-message items; mastery = 8 of 10. Mastery profile: G.
- **Sources:** Abdel-Massih et al. [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `passive-it-egy`
- **Form:** it- (form I passive: itkatab), in- (inkasar), itfa33al/itfaa3il for derived verbs.
- **Use:** passive and change of state in speech; agent rarely expressed.
- **Pitfalls:** a "by" phrase added (en, es, fr); MSA internal passive used in speech.
- **Teach and prove:** what-happened-to-it items; mastery = 8 of 10. Mastery profile: G.
- **Sources:** Woidich 2006 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `verb-forms-ii-to-x`
- **Form:** forms II (fa33al), III (faa3il), IV (af3al, mostly MSA), V (itfa33al), VI (itfaa3il), VII (infa3al), VIII (ifta3al), X (istaf3al), in both tracks' shapes.
- **Use:** causative, reciprocal, reflexive, middle and "seek/consider" meanings; predictive for new words, not exceptionless.
- **Pitfalls:** assuming every root has every form; Egyptian and MSA prefix shapes mixed.
- **Teach and prove:** root-to-form meaning items; mastery = meaning guessed for 12 of 20 unseen derived verbs. Mastery profile: G.
- **Sources:** Ryding 2005 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `verbal-nouns-masdar`
- **Form:** masdar per form (form I unpredictable; II taf3iil; III mufaa3ala; V tafa33ul; VIII ifti3aal; X istif3aal …).
- **Use:** verbal nouns in headlines and formal speech ("the signing of"), and after modals in MSA.
- **Pitfalls:** not recognising a masdar as an action noun.
- **Teach and prove:** headline-to-verb items; mastery = 15 of 20 masdars linked to their verbs. Mastery profile: G.
- **Sources:** Ryding 2005 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `msa-case-endings-recognition`
- **Form:** -u, -a, -i, tanwin -un -an -in, sound plural -uuna/-iina, dual -aani/-ayni, diptotes; recognition only.
- **Use:** reading fully vowelled text and hearing news; most print omits them.
- **Pitfalls:** treating case vowels as part of the word.
- **Teach and prove:** identify-the-role items on vowelled text; recognition-only exemption [V-doc map grading note 1]; mastery = 8 of 10 roles identified. Mastery profile: R.
- **Sources:** Ryding 2005 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `msa-verb-moods-recognition`
- **Form:** subjunctive -a / dropped nuun after an, lan, li-, kay; jussive (sukun, dropped nuun, shortened weak verbs) after lam, laa (prohibition), li- (command); recognition only.
- **Use:** reading print where the mood shows in the spelling of plural and weak forms.
- **Pitfalls:** reading lam + jussive as present.
- **Teach and prove:** which-particle items; mastery = 8 of 10 recognised. Mastery profile: R.
- **Sources:** Ryding 2005 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `nonhuman-plural-agreement`
- **Form:** MSA non-human plurals take feminine singular agreement; Egyptian often uses plural agreement.
- **Use:** accepted per track.
- **Pitfalls:** plural agreement in MSA writing; marking Egyptian plural agreement wrong.
- **Teach and prove:** track-aware agreement items; mastery = 8 of 10 in MSA items. Mastery profile: G.
- **Sources:** Ryding 2005 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `msa-connectives-reading`
- **Form:** alladhii, allatii, alladhiina; anna, inna; li-anna; Hattaa; also an + subjunctive.
- **Use:** complex print sentences and short formal writing.
- **Pitfalls:** confusing anna (that) and an (to).
- **Teach and prove:** sentence-joining items with labels; mastery = 8 of 10. Mastery profile: G.
- **Sources:** Ryding 2005 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `msa-numbers-reading`
- **Form:** MSA number words, gender polarity for 3–10, accusative singular after 11–99, genitive after 100 and 1,000; years and percentages.
- **Use:** reading numbers in news.
- **Pitfalls:** expecting the noun to match the number's gender.
- **Teach and prove:** read-the-figure items; mastery = 8 of 10. Mastery profile: G.
- **Sources:** Ryding 2005 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `phase-verbs-egy`
- **Form:** ba2a + bi- imperfect (started to, has become), fiDil + imperfect (kept on), ibtada + imperfect, rigi3 + imperfect (did again), 2a3ad + imperfect (stayed doing).
- **Use:** beginnings, continuation and change; frequent in storytelling.
- **Pitfalls:** ba2a read only as "remained" (MSA baqiya); bare/bi- choice.
- **Teach and prove:** story-retelling items; mastery = three phase verbs used correctly. Mastery profile: G.
- **Sources:** Woidich 2006 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `indefinite-relative-clauses`
- **Form:** indefinite noun + clause with resumptive pronoun, no illi / alladhii.
- **Use:** "a man I know", "a place where …" in both tracks.
- **Pitfalls:** inserting illi or alladhii (all, from A2 practice).
- **Teach and prove:** definite vs indefinite antecedent items; mastery = 8 of 10. Mastery profile: G.
- **Sources:** Ryding 2005 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `topic-comment-and-clefts`
- **Form:** fronted topic + resumptive suffix; pronoun + illi (cleft); stressed independent pronoun; MSA ammaa … fa- recognised.
- **Use:** contrast and emphasis; very frequent in Egyptian speech. Also spoken ellipsis and reference across sentences: answering with the bare verb or participle, gapping after wi and bass, and picking a referent up with a suffix in the next sentence (G28).
- **Pitfalls:** fronting without the resumptive pronoun.
- **Teach and prove:** which-is-emphasised items, then production; mastery = 8 of 10. Mastery profile: G.
- **Sources:** Watson 2002 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `msa-verb-conjugation`
- **Form:** MSA perfect and imperfect including dual (-aa, -aani), feminine plural (-na), indicative -uuna; weak and hamzated verbs; the derived forms' MSA shapes.
- **Use:** reading print and writing short formal texts (prerequisite of `formal-register`).
- **Pitfalls:** Egyptian forms in MSA writing (bi-, ha-, -u for "they" without -na); missing silent alif (`msa-spelling-rules`).
- **Teach and prove:** paradigm cards, then cloze in formal notes; mastery = 8 of 10 forms correct in writing. Mastery profile: G.
- **Sources:** Ryding 2005 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `msa-spelling-rules`
- **Form:** productive MSA spelling: hamza seat by the strongest neighbouring vowel (kasra > damma > fatha > sukun), ة against ت (and ة → ت before a suffix), ى against ا at word end, the silent alif after the plural verb ending -uu (ـوا), the tanwin alif (ـًا), and the punctuation ، ؛ ؟. Re-filed from pronunciation to grammar on 9 December 2026, so it counts for level-up and gates `msa-moods-in-writing` and `professional-writing-register`.
- **Use:** writing MSA that an Arab reader accepts as correct; everyday print and typing drop hamza often, which is tolerated in other items [V-doc `languages/ar.md` §E.3], but formal-writing items compare before normalisation.
- **Pitfalls:** Egyptian spelling habits in MSA (ة written ه, ى written ي); missing silent alif after -uu (all); hamza always on alif (all); en, es, fr and pt-BR learners use Latin punctuation (, ; ?) instead of ، ؛ ؟.
- **Teach and prove:** spelling-choice tiles per rule, then typed correction of a given word and short typed formal notes; mastery = 85% on choice items on two days and 8 of 10 correct spellings in a typed formal note. Not a `script-` id, so it stays outside the A1 gate. Mastery profile: G.
- **Sources:** Ryding 2005 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `past-perfect-kaan-egy`
- **Form:** كان (inflected) + perfect verb (had done); كان (inflected) + active participle (had already eaten: a state resulting from an earlier event; with motion verbs such as raayi7 the participle after kaan usually means was going, not had gone); often with lissa (had just) or khalaaS (had already); MSA kaana qad + perfect recognised in print.
- **Use:** an event before a past reference point in stories and explanations; kaan + participle is the usual Cairene way to state a resulting state in the past [I].
- **Pitfalls:** a plain perfect where the order of events matters (all; accepted in speech when context makes the order clear, so graded only in order-of-events items); kaan left uninflected (all); en, es, fr, pt-BR learners look for an auxiliary have; kaan + bi- imperfect (used to) taken for the past perfect (all); kaan + a motion-verb participle (kaan raayi7) read as had gone (all).
- **Teach and prove:** timeline items (which happened first), choose kaan + perfect against kaan + bi- imperfect, transform in a story frame by label, Say it retelling; mastery = recognition and recall on two different days, order-of-events items 8 of 10, plus one productive use. Mastery profile: G.
- **Sources:** Abdel-Massih et al. [I]; Woidich 2006 [I]; Ryding 2005 (kaana qad) [I]; written in the migration (9 Dec 2026), not seen by the two reviewers [V-doc `docs/curriculum/reviews/ar.md`, Post-review changes].

### `work-and-study-vocab`
- **Form:** about 80 lemmas: office, university, exams, applications, interviews; MSA forms in documents. Each entry carries: track, plural, collocations.
- **Use:** the situations of the map row: Office life, university, exams and job hunting.
- **Pitfalls:** English office terms where Egyptians also use English (accepted).
- **Teach and prove:** job-ad and conversation items; mastery = 50 recalled. Mastery profile: V.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `technology-internet-vocab`
- **Form:** about 60 lemmas, many English loans with Egyptian verbs (sayyiv, 2ablood by label). Each entry carries: loan origin, verb derived from it, MSA equivalent on tap.
- **Use:** the situations of the map row: Apps, phones and online services, many as English loans in Egyptian.
- **Pitfalls:** MSA tech terms in speech.
- **Teach and prove:** app-scene items; mastery = 40 recalled. Mastery profile: V.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `housing-vocab`
- **Form:** about 50 lemmas: renting, landlord, deposit, the bawwaab, building life, utilities. Each entry carries: track, plural.
- **Use:** the situations of the map row: Renting, landlords, the doorman (bawwaab) and building life.
- **Pitfalls:** none specific.
- **Teach and prove:** flat-hunting role play; mastery = 35 recalled. Mastery profile: V.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `everyday-admin-vocab`
- **Form:** about 60 lemmas: ID, forms, bank, post, ministry offices; the form words are MSA. Each entry carries: MSA form-field word and spoken equivalent.
- **Use:** the situations of the map row: Banks, ID cards, forms and offices, where the forms are in MSA.
- **Pitfalls:** not recognising form fields unvowelled.
- **Teach and prove:** fill-a-form items; mastery = a form completed. Mastery profile: V.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `false-friends`
- **Form:** loanwords with Egyptian meanings and Arabic words that look like cognates, keyed by native language (fr and en loans especially; es and pt-BR Arabic-origin words that shifted meaning). Each entry carries: native language key, the trap meaning.
- **Use:** the situations of the map row: Loanwords with Egyptian meanings and Arabic words that look like cognates, keyed by native language.
- **Pitfalls:** assuming the source meaning.
- **Teach and prove:** trap items per native language; mastery = 8 of 10. Mastery profile: V.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `easy-news-vocab-msa`
- **Form:** about 300 MSA headline words (announce, government, ministry, president, agreement, price, rise), MSA list ranks to ~1,500. Each entry carries: root, masdar status, Egyptian equivalent.
- **Use:** the situations of the map row: The few hundred MSA words that carry most headlines (announce, government, ministry, president, agreement, price, rise).
- **Pitfalls:** not linking a masdar to its verb.
- **Teach and prove:** headline gist items; mastery = 200 recognised unvowelled. Mastery profile: V.
- **Sources:** Frequency list on news text (docs/languages/ar.md §2) [V-doc `docs/curriculum/ar.md`, level table]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `confusable-verbs-egy`
- **Form:** eleven verbs in four sets, by label: gaab / khad / wadda (bring, take, take someone or something somewhere); saab / mishi / khalla (leave something, leave a place, let or leave behind); 2aal / itkallim / 7aka (say, speak, tell); shaaf / baSS (see, look); each with both stems and the MSA pair on tap; frequency band: Egyptian list ranks 1–2,500 (`docs/curriculum/frequency/ar.md`, Targets and bands).
- **Use:** errands, directions and telling what happened; the verb depends on direction (towards or away from the speaker) and on what is left behind [I].
- **Pitfalls:** one verb for bring and take (en, es, fr, pt-BR split bring and take but have no wadda; zh-Hans 带 covers several); khalla read only as "let" (all); mishi used for leaving a thing (all); MSA verbs used in Egyptian speech (learners from MSA courses).
- **Teach and prove:** choose-the-verb in a scene by direction; picture items; typed fill-blank once `script-keyboard-input` is proved; Say it in errand scenes; mastery = the four sets recalled correctly on two different days and one productive use per set. Mastery profile: V.
- **Sources:** Hinds & Badawi 1986 [I]; Abdel-Massih et al. [I]; written in the migration (9 Dec 2026), not seen by the two reviewers [V-doc `docs/curriculum/reviews/ar.md`, Post-review changes].

### `msa-standard-sounds`
- **Form:** q, th, dh, Z (emphatic dh), j (Egyptian g accepted), MSA stress.
- **Use:** the map row: q, th, dh, the emphatic dh and the j of MSA (Egyptian g accepted), and MSA word stress, for reading aloud and formal speech.
- **Pitfalls:** Cairo values in MSA reading (2 for ق, t/s for ث, d/z for ذ) (all, esp. heritage Egyptian speakers); ظ and ض merged (all); over-correcting Egyptian g to j where g is accepted (none should be marked).
- **Teach and prove:** read-aloud of short MSA texts; mastery = MSA values in 8 of 10 target words. Mastery profile: P. Scoring: track-aware; Egyptian g never marked wrong. Minimal-pair families: words that differ only by Cairo vs MSA value. (full entry: `docs/curriculum/phonology/ar.md`, Concept notes).
- **Sources:** Ryding 2005 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `fast-speech-egy`
- **Form:** heavy vowel loss, contractions (ma-3rafsh by label), run-together phrases.
- **Use:** the map row: Heavy vowel loss, contractions and run-together phrases in films, series and street talk.
- **Pitfalls:** not recognising contracted negatives and run-together phrases (all); imitating fast forms in slow, careful speech (all).
- **Teach and prove:** clip listening at full speed; mastery = 75% gist on unscripted clips. Mastery profile: P. Scoring: listening comprehension only. Minimal-pair families: citation vs fast form pairs. (full entry: `docs/curriculum/phonology/ar.md`, Concept notes).
- **Sources:** Spoken observation [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `spoken-fillers`
- **Form:** frames by label: ya3ni, ba2a, ya3am, Tab, khalaaS, maa, 2umaal, aho.
- **Use:** natural talk.
- **Pitfalls:** register and track traps: speech and chat only.
- **Teach and prove:** clip spotting, then use; mastery = 8 of 10 fillers matched to their function in clips, and three different fillers used in function in Say-it or scene turns on two days (checked against the frame list). Mastery profile: F.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `idioms`
- **Form:** frames by label: idiom cards with literal and real meaning; no invented idioms.
- **Use:** frequent Egyptian idioms attested in Okiri captions (map, grading note 6).
- **Pitfalls:** register and track traps: informal speech; some unsuitable with elders (flagged).
- **Teach and prove:** meaning-in-context items; mastery = 20 recognised, 8 used. Mastery profile: F.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `sequencing-a-story`
- **Form:** frames by label: il-awwil, ba3deen, wi ba3d kida, fi l-aakhir, fag2a.
- **Use:** telling what happened, a film plot.
- **Pitfalls:** register and track traps: Egyptian speech; MSA thumma, ba3da dhaalika in writing.
- **Teach and prove:** picture-story retelling; mastery = a five-step story with past forms. Mastery profile: F.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `expressing-opinion`
- **Form:** frames by label: ana shaayif inn, fi ra2yi, a3ta2id inn (formal), ra2yak eh.
- **Use:** giving and asking for opinions.
- **Pitfalls:** register and track traps: a3taqid sounds formal in speech.
- **Teach and prove:** opinion prompts; mastery = three frames used. Mastery profile: F.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `cause-and-consequence`
- **Form:** frames by label: 3ashaan, 3ashaan kida, bi-sabab, li-anna, fa-.
- **Use:** explaining why and what follows.
- **Pitfalls:** register and track traps: li-anna formal.
- **Teach and prove:** cause-effect tiles; mastery = 8 of 10. Mastery profile: F.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `complaints-and-problems`
- **Form:** frames by label: fii + mushkila, mish + participle (not working), law samaHt + request.
- **Use:** a problem at a shop, office or with a landlord.
- **Pitfalls:** register and track traps: firm but polite; titles used.
- **Teach and prove:** complaint role plays; mastery = problem, request and follow-up. Mastery profile: F.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `hopes-plans-ambitions`
- **Form:** frames by label: nifsi, naawi, ya reet, 3aayiz ba3dein.
- **Use:** wishes and plans.
- **Pitfalls:** register and track traps: in shaa2 allaah naturally added (`everyday-faith-formulas`).
- **Teach and prove:** plan-talk prompts; mastery = three frames used. Mastery profile: F.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `online-comments-and-replies`
- **Form:** frames by label: reaction chunks, tagging, replies.
- **Use:** comment sections in Arabic script and Arabizi.
- **Pitfalls:** register and track traps: informal; hostile styles recognised only (C1).
- **Teach and prove:** reply-to-comment items; mastery = three apt replies. Mastery profile: F.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `summarising-a-short-text`
- **Form:** frames by label: il-maqaal biy2uul inn, il-khulaaSa.
- **Use:** the gist of an MSA article, passed on in Egyptian.
- **Pitfalls:** register and track traps: MSA in, Egyptian out.
- **Teach and prove:** article-to-summary items; mastery = main points in 3 sentences, graded on content. Mastery profile: F.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `checking-understanding`
- **Form:** frames by label: ya3ni + repeated content, 2aSd + suffix, mumkin + bare imperfect of a repeat verb.
- **Use:** confirming and repeating back.
- **Pitfalls:** register and track traps: حضرتك with strangers.
- **Teach and prove:** clarification items; mastery = three checks used. Mastery profile: F.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `informal-go-between`
- **Form:** frames by label: biy2uul inn, 3aayiz yi3raf.
- **Use:** relaying between an Egyptian speaker and someone else.
- **Pitfalls:** register and track traps: Egyptian ↔ learner's language.
- **Teach and prove:** three-party simulation; mastery = 8 of 10 points relayed. Mastery profile: F.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `formal-register`
- **Form:** frames by label: opening and closing formulas (by label), MSA verb forms (`msa-verb-conjugation`).
- **Use:** short formal writing in MSA (emails, forms, notices) and polite formal speech in Egyptian with MSA words.
- **Pitfalls:** register and track traps: no Egyptian forms in formal writing; formal speech stays Egyptian-based.
- **Teach and prove:** write-a-notice items; mastery = a short formal email with no Egyptian forms. Mastery profile: F.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `writing-ammiya-or-fusha`
- **Form:** frames by label: genre-to-variety table.
- **Use:** choosing colloquial or MSA by genre.
- **Pitfalls:** register and track traps: colloquial in chats, ads, some fiction; MSA in news, forms, books.
- **Teach and prove:** sorting and rewriting items; mastery = 9 of 10 genres sorted. Mastery profile: F.
- **Sources:** Badawi 1973 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `religious-occasions-register`
- **Form:** frames by label: greeting/reply pairs (ramaDaan kariim / allaahu akram; kull sana w-inta Tayyib) and condolence formulas.
- **Use:** Ramadan, the two Eids, Coptic Christmas and Easter, condolences.
- **Pitfalls:** register and track traps: no faith assumed; used respectfully.
- **Teach and prove:** occasion-to-formula items; mastery = 8 of 10. Mastery profile: F.
- **Sources:** Cultural notes (docs/languages/ar.md §6) [V-doc `docs/curriculum/ar.md`, level table]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `code-switching-with-english`
- **Form:** frames by label: English nouns with Arabic article and suffixes; English discourse markers.
- **Use:** educated Cairo speech at work, in tech and online mixing English words and phrases.
- **Pitfalls:** register and track traps: natural with peers and at work; kept out with elders and formal settings; it signals class and education (`social-meaning-of-variation`).
- **Teach and prove:** recognition in clips, then judgement items; mastery = 8 of 10 judgements. Mastery profile: F.
- **Sources:** Badawi 1973 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

## B2

### `msa-moods-in-writing`
- **Form:** subjunctive after an, lan, li-, kay, Hattaa; jussive after lam, laa (prohibition), li- (command), in- (conditional).
- **Use:** correct formal writing.
- **Pitfalls:** indicative -uuna after an/lan; missing shortened weak forms.
- **Teach and prove:** cloze in formal texts; mastery = 85%. Mastery profile: G.
- **Sources:** Ryding 2005 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `msa-passive-and-participles`
- **Form:** both passives: the internal passive (kutiba, yuktabu) and participles (faa3il, maf3uul, mu-forms), and tamma + masdar.
- **Use:** news and reports.
- **Pitfalls:** reading the passive as active in unvowelled text.
- **Teach and prove:** who-did-it items on news; mastery = 8 of 10. Mastery profile: G.
- **Sources:** Ryding 2005 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `msa-conditionals-concessive`
- **Form:** idhaa (+ perfect), in (+ jussive or perfect), law … la-; raghma anna, wa-in.
- **Use:** argument and news.
- **Pitfalls:** Egyptian law for every condition in writing.
- **Teach and prove:** rewrite items; mastery = 8 of 10. Mastery profile: G.
- **Sources:** Ryding 2005 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `inna-and-sisters`
- **Form:** inna, anna, laakinna, ka-anna, layta, la3alla + accusative subject (pronoun suffixes attach).
- **Use:** emphasis and complement clauses in formal text.
- **Pitfalls:** nominative subject after inna in vowelled text.
- **Teach and prove:** vowelled cloze; mastery = 8 of 10. Mastery profile: G.
- **Sources:** Ryding 2005 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `kaana-and-sisters`
- **Form:** kaana, laysa, aSbaHa, Zalla, maa zaala, Saara + accusative predicate.
- **Use:** formal past, change and continuation.
- **Pitfalls:** nominative predicate in vowelled text.
- **Teach and prove:** vowelled cloze; mastery = 8 of 10. Mastery profile: G.
- **Sources:** Ryding 2005 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `msa-negation-system`
- **Form:** laa (present), lam (past), lan (future), maa (past, formal speech), laysa (nominal), ghayr (non-, other than), illaa (except).
- **Use:** formal writing and speech.
- **Pitfalls:** maa + perfect where lam is expected in writing; ghayr misread.
- **Teach and prove:** choose-the-negator items; mastery = 9 of 10. Mastery profile: G.
- **Sources:** Ryding 2005 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `hal-circumstantial`
- **Form:** wa- + pronoun + predicate clauses; accusative participle (Haal).
- **Use:** while/as clauses in narrative and news.
- **Pitfalls:** reading the accusative participle as an adjective.
- **Teach and prove:** paraphrase items; mastery = 8 of 10. Mastery profile: G.
- **Sources:** Ryding 2005 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `msa-adverbial-accusatives`
- **Form:** -an adverbs (jiddan, ayDan, ta2kiidan), cognate object (maf3uul muTlaq), purpose accusative, tamyiz.
- **Use:** news and formal emphasis.
- **Pitfalls:** tanwin alif omitted in writing; cognate object read as repetition.
- **Teach and prove:** recognise-and-explain items, then writing; mastery = 8 of 10. Mastery profile: G.
- **Sources:** Badawi, Carter & Gully 2004 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `future-perfect-yikuun`
- **Form:** ha- + yikuun (inflected) + perfect verb or active participle; MSA sa-yakuunu (inflected) + qad + perfect, recognised in print and produced in formal writing.
- **Use:** will have done by a future point, and confident inference about the past (must have done), which is the more frequent use in speech [I]; the MSA form in news and formal writing.
- **Pitfalls:** a plain ha- + imperfect where anteriority matters (all); yikuun left uninflected (all); the inference use read as a future (en, zh-Hans); es, fr and pt use their future perfect the same double way (will have done; must have done), so positive transfer is possible, though the conjectural use is rarer in spoken pt-BR [I].
- **Teach and prove:** choose between ha- + imperfect and ha-yikuun + perfect in timeline items; recognise MSA sa-yakuunu qad in news; Say it guessing why someone is late; mastery = recognition and recall on two different days plus one productive use. Mastery profile: G.
- **Sources:** Abdel-Massih et al. [I]; Ryding 2005 [I]; written in the migration (9 Dec 2026), not seen by the two reviewers [V-doc `docs/curriculum/reviews/ar.md`, Post-review changes].

### `news-and-media-vocab`
- **Form:** about 400 MSA news lemmas; MSA list ranks to ~3,000. Each entry carries: root, masdar and participle family, Egyptian equivalent.
- **Use:** the situations of the map row: News vocabulary in MSA.
- **Pitfalls:** none specific.
- **Teach and prove:** news-clip items; mastery = 250 recognised. Mastery profile: V.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `society-politics-vocab`
- **Form:** about 250 lemmas: elections, government, policy, social issues. Each entry carries: neutral vs loaded synonyms flagged.
- **Use:** the situations of the map row: Elections, government, policy and social issues.
- **Pitfalls:** loaded terms used neutrally.
- **Teach and prove:** article items; mastery = 150 recognised. Mastery profile: V.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `business-and-economy-vocab`
- **Form:** about 250 lemmas: prices, inflation, the pound, companies, work. Each entry carries: MSA and the English term Egyptians use.
- **Use:** the situations of the map row: Prices, inflation, the pound, companies and work.
- **Pitfalls:** none specific.
- **Teach and prove:** report items; mastery = 150 recognised. Mastery profile: V.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `science-environment-vocab`
- **Form:** about 250 lemmas: climate, water, the Nile, health, technology. Each entry carries: root family links.
- **Use:** the situations of the map row: Climate, water, the Nile, health and technology.
- **Pitfalls:** none specific.
- **Teach and prove:** explainer items; mastery = 150 recognised. Mastery profile: V.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `arts-culture-vocab`
- **Form:** about 200 lemmas: film, music, literature, heritage. Each entry carries: track (reviews MSA, talk Egyptian).
- **Use:** the situations of the map row: Film, music, literature and heritage.
- **Pitfalls:** none specific.
- **Teach and prove:** review items; mastery = 120 recognised. Mastery profile: V.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `word-building`
- **Form:** productive patterns: maf3al/maf3ala (place), fa33aal (profession, intensive), -iyya (abstract), mif3aal (instrument), af3al (elative), the diminutive fu3ayyil (Sughayyar, kuwayyis, by label). Each entry carries: pattern label and examples (single words).
- **Use:** the situations of the map row: Deriving nouns, adjectives and places from roots and patterns (maf3al, fa33aal, -iyya), the main way to guess new MSA words.
- **Pitfalls:** over-generating unattested words.
- **Teach and prove:** guess-the-meaning items; mastery = 15 of 20 unseen words guessed. Mastery profile: V.
- **Sources:** CEFR (shared id); Ryding 2005 [I]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `msa-news-reading-aloud`
- **Form:** broadcaster style: case endings where they matter, pausal forms elsewhere.
- **Use:** the map row: Reading a news item aloud as broadcasters do: case endings where they matter, pausal forms elsewhere.
- **Pitfalls:** full case endings on every word (over-correction, all); no case endings where a broadcaster keeps them (all); Egyptian values for MSA sounds in news reading (all).
- **Teach and prove:** read-aloud; mastery = an item read with correct consonants and key endings. Mastery profile: P. Scoring: transcript for words; endings by later audio scoring. Minimal-pair families: short news items. (full entry: `docs/curriculum/phonology/ar.md`, Concept notes).
- **Sources:** Broadcast observation [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `egyptian-regional-sounds`
- **Form:** Sa'idi g for ق and other features; Alexandrian speech; recognition only.
- **Use:** the map row: Upper Egyptian (Sa'idi) g for ق and other features, and Alexandrian speech, recognised without being marked wrong; recognition only.
- **Pitfalls:** taking Sa'idi g for ق as Cairo ج (all); treating regional forms as errors (all); recognition only, so no production pitfall is graded.
- **Teach and prove:** which-region items; mastery = 70% identification. Mastery profile: R. Scoring: listening comprehension; never marked wrong in learner speech. Minimal-pair families: clip sets by region. (full entry: `docs/curriculum/phonology/ar.md`, Concept notes).
- **Sources:** Woidich 2006 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `argument-connectors`
- **Form:** frames by label: kamaan, bi-l-iDaafa li, min naa7ya tanya; MSA bi-l-iDaafa ilaa, min jihatin ukhraa, fa-, idh.
- **Use:** structured talk and writing.
- **Pitfalls:** register and track traps: Egyptian in speech, MSA in writing.
- **Teach and prove:** link-the-argument items; mastery = six connectors used across both tracks. Mastery profile: O.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `concession-and-opposition`
- **Form:** frames by label: ma3a inn, raghma anna, wa-laakin, bi-r-raghm min.
- **Use:** conceding and contrasting.
- **Pitfalls:** register and track traps: raghma anna formal.
- **Teach and prove:** contrast items; mastery = 8 of 10. Mastery profile: O.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `facilitating-a-discussion`
- **Form:** frames by label: ra2y + Hadrit- + suffix + eh, khalliina + bare imperfect (moving on), turn-giving chunks by label.
- **Use:** inviting views and moving on.
- **Pitfalls:** register and track traps: seniority respected.
- **Teach and prove:** chairing simulation; mastery = invite, summarise, move on. Mastery profile: O.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `hedging-and-nuance`
- **Form:** frames by label: yimkin, ghaaliban, taqriiban, ma3 inn, in shaa2 allaah as hedge.
- **Use:** softening claims.
- **Pitfalls:** register and track traps: both tracks.
- **Teach and prove:** soften-the-claim items; mastery = 8 of 10. Mastery profile: O.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `online-collaboration`
- **Form:** frames by label: task, deadline and status chunks.
- **Use:** work group chats in Egyptian with English terms.
- **Pitfalls:** register and track traps: colloquial plus English; MSA for formal announcements.
- **Teach and prove:** group-chat simulation; mastery = coordinate a task. Mastery profile: O.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `polite-disagreement`
- **Form:** frames by label: respect opener (ma3a + iHtiraam + suffix), bass + ana shaayif, mumkin + bare imperfect (offering another angle).
- **Use:** disagreeing with elders and seniors.
- **Pitfalls:** register and track traps: never blunt with seniors.
- **Teach and prove:** disagreement role plays; mastery = two polite disagreements. Mastery profile: O.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `reformulating`
- **Form:** frames by label: ya3ni, bi-ma3naa aakhar, aqSid.
- **Use:** saying it another way.
- **Pitfalls:** register and track traps: aqSid formal.
- **Teach and prove:** rephrase items; mastery = 8 of 10. Mastery profile: O.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `relaying-detailed-arguments`
- **Form:** frames by label: reporting verbs (ashaar, akkad, nafaa by label) mapped to Egyptian 2aal.
- **Use:** passing on arguments from MSA news in Egyptian.
- **Pitfalls:** register and track traps: MSA in, Egyptian out.
- **Teach and prove:** article-to-spoken summary; mastery = all key arguments relayed. Mastery profile: O.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `structuring-an-argument`
- **Form:** frames by label: intro, points, conclusion formulas (by label).
- **Use:** talks and essays in MSA.
- **Pitfalls:** register and track traps: MSA.
- **Teach and prove:** essay outline and short essay; mastery = rubric pass. Mastery profile: O.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `verb-noun-collocations`
- **Form:** frames by label: akhad qaraar, 3amal mushkila, MSA ittakhadha qaraaran (labels).
- **Use:** fixed verb + noun pairs.
- **Pitfalls:** register and track traps: Egyptian and MSA collocations differ.
- **Teach and prove:** collocation matching; mastery = 30 pairs. Mastery profile: O.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `professional-writing-register`
- **Form:** frames by label: opening and closing formulas; request formulas.
- **Use:** office emails and letters in MSA; the colloquial-with-English style of internal chats.
- **Pitfalls:** register and track traps: external letters MSA; internal chats mixed.
- **Teach and prove:** write an email; mastery = rubric pass. Mastery profile: O.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `news-msa-register`
- **Form:** frames by label: VS order, tamma + masdar, set phrases (by label).
- **Use:** headline style and broadcast phrases.
- **Pitfalls:** register and track traps: recognition and short production.
- **Teach and prove:** headline rewrite; mastery = 8 of 10. Mastery profile: O.
- **Sources:** Badawi 1973 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `spoken-msa-on-tv`
- **Form:** frames by label: switch markers (MSA connectors inside Egyptian syntax).
- **Use:** talk shows, interviews and sermons that move between MSA and Egyptian in one turn.
- **Pitfalls:** register and track traps: recognition and following.
- **Teach and prove:** clip comprehension; mastery = 75% gist on mixed clips. Mastery profile: O.
- **Sources:** Badawi 1973 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

## C1

### `formal-irab-production`
- **Form:** case and mood endings produced in formal speech and fully vowelled writing.
- **Use:** speeches and prepared readings; most natives use them selectively.
- **Pitfalls:** over-applying endings at pauses; diptote errors.
- **Teach and prove:** prepared reading; mastery = 85% correct endings in a scored passage. Mastery profile: G.
- **Sources:** Ryding 2005 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `literary-msa-syntax`
- **Form:** long sentences, fronting for emphasis, inverted order, chains of idafa and Haal.
- **Use:** essays and fiction.
- **Pitfalls:** losing the subject in long VS sentences.
- **Teach and prove:** parse-and-paraphrase items; mastery = 8 of 10. Mastery profile: G.
- **Sources:** Badawi, Carter & Gully 2004 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `academic-lexicon`
- **Form:** about 600 academic MSA lemmas; MSA list ranks to ~6,000. Each entry carries: root family, register.
- **Use:** the situations of the map row: Academic MSA vocabulary.
- **Pitfalls:** none specific.
- **Teach and prove:** reading items; mastery = 400 recognised. Mastery profile: V.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `proverbs-and-references`
- **Form:** about 100 attested Egyptian proverbs and references to films, songs and football. Each entry carries: literal and real meaning, source attestation (map, grading note 6).
- **Use:** the situations of the map row: Egyptian proverbs and references to films, songs and football.
- **Pitfalls:** using proverbs out of place.
- **Teach and prove:** meaning-in-context; mastery = 60 recognised, 15 used. Mastery profile: V.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `synonym-precision`
- **Form:** Egyptian, MSA and loan synonym sets by register. Each entry carries: register label per member.
- **Use:** the situations of the map row: Choosing between Egyptian, MSA and loan synonyms by register.
- **Pitfalls:** register mismatch.
- **Teach and prove:** pick-the-word items; mastery = 85%. Mastery profile: V.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `quranic-echoes-recognition`
- **Form:** Quranic and classical phrases that run through speech, songs and speeches; recognition only. Each entry carries: meaning and usual social use; respectful framing.
- **Use:** the situations of the map row: Recognising the Quranic and classical phrases that run through everyday speech, songs and speeches, treated with respect; recognition only.
- **Pitfalls:** using them jokingly (never drilled as jokes or distractors).
- **Teach and prove:** recognition items; mastery = 30 recognised. Mastery profile: R.
- **Sources:** Cultural notes (judgement) [V-doc `docs/curriculum/ar.md`, level table]; placement *(judgement)*; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `expressive-intonation`
- **Form:** sarcasm, surprise, teasing and emphasis contours in Egyptian.
- **Use:** the map row: Intonation for sarcasm, surprise, teasing and emphasis in Egyptian.
- **Pitfalls:** flat contour that hides sarcasm or teasing (en, zh-Hans); reading a wide pitch range as anger (all); recognition first, production feedback only.
- **Teach and prove:** attitude identification; mastery = 80%. Mastery profile: P. Scoring: not transcript-scorable; audio later. Minimal-pair families: same words, different attitudes (by label). (full entry: `docs/curriculum/phonology/ar.md`, Concept notes).
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `debate-and-persuasion`
- **Form:** frames by label: argument and rebuttal formulas.
- **Use:** talk-show style argument mixing MSA and Egyptian.
- **Pitfalls:** register and track traps: educated speech.
- **Teach and prove:** debate simulation; mastery = rubric pass. Mastery profile: O.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `explaining-cultural-references`
- **Form:** frames by label: il-2iSSa inn, min + source (by label).
- **Use:** explaining film, song, football and festival references.
- **Pitfalls:** register and track traps: both tracks.
- **Teach and prove:** explain-the-reference items; mastery = 8 of 10. Mastery profile: O.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `idiomatic-fluency`
- **Form:** frames by label: idiom cards from captions.
- **Use:** attested idioms used naturally.
- **Pitfalls:** register and track traps: informal.
- **Teach and prove:** use-in-context; mastery = 15 idioms used. Mastery profile: O.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `irony-and-understatement`
- **Form:** frames by label: ironic praise markers, understatement chunks.
- **Use:** Egyptian irony and teasing (2afsha).
- **Pitfalls:** register and track traps: among friends; not with seniors.
- **Teach and prove:** literal-or-ironic items; mastery = 80%. Mastery profile: O.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `steering-a-discussion`
- **Form:** frames by label: turn-giving and summarising chunks.
- **Use:** leading a meeting or family discussion.
- **Pitfalls:** register and track traps: seniority respected.
- **Teach and prove:** simulation; mastery = rubric pass. Mastery profile: O.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `storytelling-and-anecdote`
- **Form:** frames by label: openers, suspense markers, punchline timing.
- **Use:** stories as Egyptian storytellers and comics tell them.
- **Pitfalls:** register and track traps: Egyptian.
- **Teach and prove:** tell-a-story items; mastery = rubric pass. Mastery profile: O.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `synthesis-of-sources`
- **Form:** frames by label: attribution formulas.
- **Use:** combining several MSA articles or clips into one account.
- **Pitfalls:** register and track traps: MSA writing or Egyptian speech by task.
- **Teach and prove:** synthesis task; mastery = rubric pass. Mastery profile: O.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `wordplay-and-humour`
- **Form:** frames by label: pun on roots and homophones (labels).
- **Use:** puns, 2afsha battles, nokta.
- **Pitfalls:** register and track traps: informal.
- **Teach and prove:** explain-the-joke items; mastery = 70%. Mastery profile: O.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `written-cohesion`
- **Form:** frames by label: reference chains, connectors, paragraph openers.
- **Use:** linking a long MSA text.
- **Pitfalls:** register and track traps: MSA.
- **Teach and prove:** essay; mastery = rubric pass. Mastery profile: O.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `register-switching`
- **Form:** frames by label: Badawi's levels (map header).
- **Use:** street Egyptian, educated Egyptian and MSA in one conversation.
- **Pitfalls:** register and track traps: switching signals topic and stance.
- **Teach and prove:** switch-identification and production; mastery = 80%. Mastery profile: O.
- **Sources:** CEFR (shared id); Badawi 1973 [I]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `online-tone-and-register`
- **Form:** frames by label: tone markers.
- **Use:** creator, comment and hostile styles in Arabic script and Arabizi.
- **Pitfalls:** register and track traps: hostile styles recognised, not produced.
- **Teach and prove:** tone identification; mastery = 80%. Mastery profile: O.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `strong-language-awareness`
- **Form:** frames by label: severity scale (no forms listed here).
- **Use:** swearing and insults in films and online; recognition only, never produced.
- **Pitfalls:** register and track traps: never in tasks.
- **Teach and prove:** severity judgement items; mastery = 80%. Mastery profile: R.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `literary-and-journalistic-register`
- **Form:** frames by label: genre markers.
- **Use:** editorials, columns, modern fiction.
- **Pitfalls:** register and track traps: MSA, with colloquial dialogue in some fiction.
- **Teach and prove:** genre identification and reading; mastery = 80%. Mastery profile: O.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `educated-spoken-arabic`
- **Form:** frames by label: MSA vocabulary in Egyptian grammar.
- **Use:** lectures, explainers, professional talk mixing MSA and Egyptian.
- **Pitfalls:** register and track traps: educated settings.
- **Teach and prove:** clip comprehension and short talk; mastery = rubric pass. Mastery profile: O.
- **Sources:** Badawi 1973 [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `other-dialects-recognition`
- **Form:** frames by label: signposts (demonstratives, negation, future markers, q/g values by label).
- **Use:** Levantine and Gulf in films, songs and clips; recognition only.
- **Pitfalls:** register and track traps: never marked wrong in learner speech (map, grading note 5).
- **Teach and prove:** which-dialect items; mastery = 75%. Mastery profile: R.
- **Sources:** Dialect descriptions [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

## C2

### `classical-arabic-recognition`
- **Form:** classical prose and poetry structures, religious-text structures; recognition only.
- **Use:** reading quoted classical lines and older prose with respect.
- **Pitfalls:** reading classical structures as MSA errors.
- **Teach and prove:** recognition items; recognition-only exemption; mastery = 70%. Mastery profile: R.
- **Sources:** Wright's grammar [I]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `connotation-and-nuance`
- **Form:** connotation across Egyptian, MSA and loan layers. Each entry carries: connotation and register labels.
- **Use:** the situations of the map row: Connotation across Egyptian, MSA and loan layers.
- **Pitfalls:** loaded word choice.
- **Teach and prove:** pick-the-nuance items; mastery = 85%. Mastery profile: V.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `rare-and-literary-lexicon`
- **Form:** rare and literary MSA words; MSA list ranks 8,000+. Each entry carries: root and pattern.
- **Use:** the situations of the map row: Rare and literary MSA words.
- **Pitfalls:** none specific.
- **Teach and prove:** reading items; mastery = 70% recognition. Mastery profile: V.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `prosody-for-precision`
- **Form:** stress and phrasing that separate meanings.
- **Use:** the map row: Using stress and phrasing to separate meanings.
- **Pitfalls:** phrasing that attaches a modifier to the wrong word (all); placing focus by word order only, without pitch (all).
- **Teach and prove:** listening and imitation; mastery = 85% on listening items on two days (production joins once audio scoring exists). Mastery profile: P. Scoring: audio scoring later; interim evidence is listening only (pick the meaning a phrasing signals) plus the transcript check that the words are right. Minimal-pair families: phrasing-ambiguous pairs (by label). (full entry: `docs/curriculum/phonology/ar.md`, Concept notes).
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `regional-accents`
- **Form:** fast regional and pan-Arab speech, including Maghrebi; recognition only.
- **Use:** the map row: Following fast regional and pan-Arab speech, including Maghrebi Arabic in media; recognition only.
- **Pitfalls:** reading Maghrebi or Gulf features as errors or as a different language (all); recognition only, so no production pitfall is graded.
- **Teach and prove:** comprehension; mastery = 70% gist. Mastery profile: R. Scoring: comprehension. Minimal-pair families: clip sets by region. (full entry: `docs/curriculum/phonology/ar.md`, Concept notes).
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `allusion-and-wordplay`
- **Form:** frames by label: allusion cards (attested only).
- **Use:** allusions to films, songs, poetry, proverbs; layered wordplay.
- **Pitfalls:** register and track traps: informal and literary.
- **Teach and prove:** explain-the-allusion; mastery = 70%. Mastery profile: O.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `building-consensus`
- **Form:** frames by label: consensus chunks, deferring to seniors.
- **Use:** agreement in a family or office hierarchy.
- **Pitfalls:** register and track traps: seniority.
- **Teach and prove:** simulation; mastery = rubric pass. Mastery profile: O.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `explaining-how-a-text-works`
- **Form:** frames by label: analysis vocabulary.
- **Use:** slant, framing and register choice in Arabic news.
- **Pitfalls:** register and track traps: MSA or educated speech.
- **Teach and prove:** analysis task; mastery = rubric pass. Mastery profile: O.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `fine-modification`
- **Form:** frames by label: hedges and intensifiers by strength.
- **Use:** fine shades of certainty and politeness.
- **Pitfalls:** register and track traps: both tracks.
- **Teach and prove:** rank-the-strength items; mastery = 85%. Mastery profile: O.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `genre-conventions`
- **Form:** frames by label: genre templates (labels).
- **Use:** invitations, condolences, speeches, columns.
- **Pitfalls:** register and track traps: mostly MSA.
- **Teach and prove:** genre writing; mastery = rubric pass. Mastery profile: O.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `managing-online-friction`
- **Form:** frames by label: de-escalation chunks.
- **Use:** calming a heated thread.
- **Pitfalls:** register and track traps: informal, Arabic script or Arabizi.
- **Teach and prove:** thread simulation; mastery = rubric pass. Mastery profile: O.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `self-repair-and-restructuring`
- **Form:** frames by label: repair markers (ya3ni, ma3lesh, aqSid).
- **Use:** restructuring mid-sentence smoothly.
- **Pitfalls:** register and track traps: Egyptian speech.
- **Teach and prove:** speaking tasks; mastery = rubric pass. Mastery profile: O.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `social-meaning-of-variation`
- **Form:** frames by label: variation-to-meaning table.
- **Use:** what MSA words, English mixing, Cairo or Sa'idi features and other dialects say about a speaker.
- **Pitfalls:** register and track traps: no variety ranked as better.
- **Teach and prove:** judgement items; mastery = 80%. Mastery profile: O.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `institutional-and-diplomatic-register`
- **Form:** frames by label: ceremonial formulas (labels).
- **Use:** official, parliamentary and ceremonial MSA.
- **Pitfalls:** register and track traps: MSA.
- **Teach and prove:** reading and short production; mastery = rubric pass. Mastery profile: O.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `cross-cultural-mediation`
- **Form:** frames by label: explanation frames.
- **Use:** mediating family, hospitality, faith and directness norms between Egyptians and others.
- **Pitfalls:** register and track traps: respectful.
- **Teach and prove:** mediation task; mastery = rubric pass. Mastery profile: O.
- **Sources:** CEFR (shared id) [V-doc `docs/curriculum/ar.md`, level table]; shared id [V-doc `docs/curriculum/can-do.md` §2]; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

### `pan-arab-dialect-mediation`
- **Form:** frames by label: levelling choices (labels).
- **Use:** shifting towards educated, MSA-leaning speech so speakers of other dialects follow.
- **Pitfalls:** register and track traps: cross-dialect settings.
- **Teach and prove:** simulation with a non-Egyptian partner; mastery = rubric pass. Mastery profile: O.
- **Sources:** Badawi 1973 [I]; judgement; placement *(judgement)*; every linguistic statement and Arabic form in this entry is [I] unless tagged (review owner row OW6).

## Sources

- Unicode, read 2026-12-09 [V]: *Arabic* code chart U+0600–06FF, Unicode 18.0.0
  (https://www.unicode.org/charts/PDF/U0600.pdf, saved and read locally: ARABIC-INDIC DIGIT ZERO
  to NINE at U+0660–0669, ARABIC LETTER SUPERSCRIPT ALEF U+0670, ARABIC TATWEEL U+0640, harakat
  U+064B–0652, hamza letters U+0621–0626); UAX #9, *Unicode Bidirectional Algorithm*, version
  18.0.0, revision 52 (https://www.unicode.org/reports/tr9/: Arabic-Indic digits are bidi class
  AN, and numbers keep left-to-right order inside right-to-left text). The shaping chapter was not
  opened; "Unicode Arabic shaping [I]" tags stay [I].

**Reference descriptions, from knowledge, not checked [I]:** Abdel-Massih, Abdel-Malek & Badawi,
*A Reference Grammar of Egyptian Arabic*; Woidich (2006) *Das Kairenisch-Arabische*; Hinds &
Badawi (1986) *A Dictionary of Egyptian Arabic*; Ryding (2005) *A Reference Grammar of Modern
Standard Arabic*; Badawi, Carter & Gully (2004) *Modern Written Arabic*; Watson (2002) *The
Phonology and Morphology of Arabic*; Badawi (1973) on the levels of Arabic in Egypt; Ferguson
(1959) "Diglossia"; Brustad, Al-Batal & Al-Tonsi, *Al-Kitaab*.

**From other Okiri documents [V-doc]:** `docs/curriculum/ar.md` (the map), `docs/languages/ar.md`
(§1 dialect, §2 frequency plan, §E engine, §4 speech routing, §9 sources), `docs/non-latin-foundation.md`
(§2 script track and reading gate, §6.2 Arabizi input), `docs/curriculum-map.md` §8 (mastery
rule), `docs/curriculum/can-do.md` §1–4, `ios/Okiri/Models/ConceptTaxonomy.swift` (concepts load
by id; ids never renamed; `productive` is the default).

**Computed [V computed], 9 December 2026:** `python3 docs/curriculum/validate.py
docs/curriculum/ar.md` (238 concepts, OK) and `python3 ios/tools/languages/acceptance.py --lang ar
-v` (C1–C6).
