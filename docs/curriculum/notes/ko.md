# Korean (ko): grammar and usage notes

```gate
language: ko
concepts: 263
written_by: session 8 author agent, 9 Dec 2026 (interim notes, resolved against reviews A and B); migrated to STANDARD.md §2.2 by the session 8 migration agent, 9 Dec 2026
```

**Status:** one entry per concept of `docs/curriculum/ko.md` (263), grouped by level and, inside a
level, in the order of the map's level bullets, in the format of `docs/languages/STANDARD.md`
§2.2. Written by the session 8 author agent on 9 December 2026, resolved the same day against two
independent AI reviews (`docs/curriculum/reviews/ko.md`), then migrated from the interim format
(`docs/curriculum/notes/README.md`) to the standard on the same day. **AI only:** no native
speaker, Korean linguist or Korean-language teacher has checked any of this, and none is assumed
or promised. Documents only; no code changes.

**What moved in the migration.** The interim §1 completeness check is now the map's
`## Completeness checklist` (coverage block); the interim §3 pronunciation, tone and phoneme notes
are `docs/curriculum/phonology/ko.md`; the interim §4 frequency plan is
`docs/curriculum/frequency/ko.md`; the interim §5 open questions are rows with status `owner` in
the review file's disagreement log and in the map's "Judgement calls to verify". The per-concept
blocks were converted field by field:
- grammar: Form → **Form**; Meaning and use → **Use**; Typical errors → **Pitfalls**; Teach and
  test plus the mastery profile → **Teach and prove**;
- vocabulary: Scope and Entry data → **Form**; the map row's description → **Use**; Size and band,
  Teach and test and the profile → **Teach and prove**;
- pronunciation: Contrast and Minimal-pair families → **Form**; the map row's description and the
  Scoring line → **Use**; Teach and test and the profile → **Teach and prove**;
- phrasing and register: Frame → **Form**; Situation and Register boundary → **Use**; Teach and
  test and the profile → **Teach and prove**;
- **Sources** is the map row's Source cell with its evidence tags, plus the map and the review file.

The vocabulary, pronunciation, phrasing and register blocks had no error line, so their
**Pitfalls** were written in the migration [I] (one line each), followed by the map's contrast
notes for that id where it has any ("Map contrast notes", all [I] in the map). These pitfall lines
were not seen by the reviewers (`reviews/ko.md`, Post-review changes). No concept was added,
renamed, removed or re-levelled in the migration.

**Variety taught** (from the map header): Standard Korean as spoken in Seoul (표준어), written in
Hangul in the 1988 orthography maintained by the National Institute of the Korean Language (NIKL).
Spoken Seoul forms are taught where they differ from the written standard (the ㅐ/ㅔ merger,
particle dropping, the contractions). Speech levels are taught explicitly: haeyo produced from A1,
hapnida from A2, banmal recognised at A2 and produced at B1. Regional dialects, the northern
standard (문화어), literary grammar and Hanja are recognition only.

**Evidence.** [V] read at a source on 9 December 2026; [V computed] computed that day from a named
file; [V-doc] another Okiri document, named; [I] the author's knowledge, unverified;
*(judgement)* a placement or policy choice. **Every linguistic statement below not tagged
otherwise is [I]**, and every Korean form is [I]: the forms come from the map, whose forms are all
[I]. No Korean example sentences appear in this file: only particles, endings, morphemes, function
words, citation forms, jamo and pronunciation-spelling labels (`can-do.md` §3).

Native-language codes: en, es, zh-Hans, hi, pt-BR, fr. "Mastery profile X" refers to the table
below; a block's own "mastery =" clause sets the content and any stricter threshold.

## Mastery profiles

The mastery profiles (added by the resolver, 9 Dec 2026, reviews B3 and B4). Every block ends
with a profile. The block's own "mastery =" clause sets the content and any stricter threshold;
the profile sets the item types, the two-day rule and what the feed can supply. The engine rule is
two different days, recognition and recall, and for grammar one productive use
(`docs/curriculum-map.md` item 3 [V-doc]). Today the feed proves nothing on its own: micro lessons
are multiple choice only, quick checks carry no concept tags and scenes are not built (same item);
the "feed" column says what counts once those items are tagged.

| Profile | Applies to | Lesson evidence | Feed evidence (once tagged) | Default mastery |
|---|---|---|---|---|
| **G** | productive grammar | recognition (choose the form or meaning), recall (fill the ending or particle, typed or tiles), productive (a sentence of the learner's own in a task, graded by pattern match on the target label, then the D7 LLM check) | micro-lesson MC/TF on a tagged clip line = recognition; quick check "fill the ending" = recall; Say-it line or Talk/Text scene target = productive | ≥ 80% over 8+ recognition and recall items on two days, plus one correct productive use |
| **S** | `script-` concepts and `alphabet-and-spelling-aloud` | hear-and-pick the letter or block (recognition), hear-and-type (recall and production) | feed script cards (`non-latin-foundation.md` §2 [V-doc]) | ≥ 85% over 12 items on two days; feeds the reading gate |
| **P** | pronunciation (outside level-up, D8) | hear-and-pick minimal pairs, predict the pronunciation spelling | micro MC on a tagged clip line | ≥ 90% recognition over 10 items on two days; production only once the pronunciation card scores audio. No counted concept has a P concept as a prerequisite after this pass |
| **V** | vocabulary | per lemma in `VocabularyModel`: meaning recognition, then recall (type or say the word) on the block's core set | tap-to-learn and quick checks, per lemma | ≥ 80% recognition and ≥ 60% recall of the core set on two days |
| **F** | phrasing and register, A1–B1 | a scenario task (role play or message) in which the frame's labels and the speech level must appear and be correct (pattern match, then D7), plus a recognition item on choosing the frame | scene prompt or Say-it line tagged to the concept = productive; micro MC on the frame = recognition | two scenario tasks on different days with the target labels correct, plus ≥ 80% recognition |
| **O** | phrasing and register, B2–C2 (open tasks) | AI rubric (D7): task achieved; named target labels present and correct; register and speech level right; coherence; 0–4 each | lesson only until a source-plus-free-response feed item (D7) exists; feed MC counts as recognition only | ≥ 11/16 with no criterion below 2, on two tasks on different days, plus ≥ 80% recognition |
| **R** | recognition-only concepts (listed in the map § Proving content) | listening or reading MC, hear-and-pick | micro MC on tagged clip lines | ≥ 85% over 12 items on two days; never recall or production. The engine honours this only once the id is on the recognition-only list (`docs/curriculum/README.md`) |

## A1

### `sov-verb-final`
- **Form:** predicate last; arguments before it in a free order marked by particles; pro-drop of any argument recoverable from context.
- **Use:** the frame every other concept fills. Natives omit 저 and 너-type pronouns in most turns; order shifts mark emphasis (B2 `scrambling-afterthought-and-clefts`).
- **Pitfalls:** en, es, fr, pt-BR speakers put the verb second and keep every pronoun; zh-Hans speakers keep verb–object order. hi speakers transfer verb-final order well. Map contrast notes: en: verb-final order and relative clauses before the noun reverse English order; es: Spanish also drops subjects (positive transfer for pronoun dropping), but word order and particles are new; zh-Hans: Mandarin relatives also precede the noun (positive transfer); Mandarin is verb-medial; hi: both languages are verb-final with postpositions (strong positive transfer).
- **Teach and prove:** Tile ordering with particle-marked chunks; recognition that two orders mean the same; mastery = verb-final in free production across 10 items. Mastery profile G (see Mastery profiles).
- **Sources:** Yeon & Brown ch. 1 [I]; ISC level 1 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `copula-ieyo-yeyo`
- **Form:** 이에요 after a consonant-final noun, 예요 after a vowel; negative 아니에요 (with 이/가 on the noun); 입니다 in set formal phrases.
- **Use:** "X is Y" for identity and classification only; never for adjectives (they are predicates) or location (있다).
- **Pitfalls:** using the copula with adjectives (all native languages); 이에요/예요 allomorph swapped; es and pt-BR speakers reach for the copula for location (ser/estar transfer).
- **Teach and prove:** Contrast cards copula vs 있다 vs adjective predicate; allomorph choice by final consonant; mastery = correct allomorph and no copula on adjectives in production. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 1 [I]; Yeon & Brown [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `topic-particle-eun-neun`
- **Form:** 은 after a consonant, 는 after a vowel; spoken contraction ㄴ on some pronouns (recognition).
- **Use:** A1 scope is "as for me", changing topic and simple contrast; the full topic/subject split is B1 (`topic-vs-subject-contrast`).
- **Pitfalls:** treating 은/는 as a subject marker (all); overuse in every clause (en, es); zh-Hans speakers sometimes do better by analogy with topic-prominence. Map contrast notes: en: no equivalent; the most persistent error at every level; hi: Hindi has no topic marker.
- **Teach and prove:** Chunk in self-introduction first, then contrast pairs; mastery = correct allomorph and topic use in self-introduction and topic change. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 1 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `subject-particle-i-ga`
- **Form:** 이 after a consonant, 가 after a vowel; irregular 제가, 내가, 네가 (often said like 니가), 누가.
- **Use:** subject of 있다/없다, adjectives and new information; question-word subjects always take 이/가.
- **Pitfalls:** 저가 for 제가 (all); answering a 누가 question with 은/는 (en, es, fr). Map contrast notes: en: no equivalent; the most persistent error at every level.
- **Teach and prove:** Fill-the-particle tiles with 있다 and adjectives; the irregular forms as whole words; mastery = 이/가 with question-word subjects and existence predicates. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 1 [I]; Sohn 1999 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `object-particle-eul-reul`
- **Form:** 을 after a consonant, 를 after a vowel; spoken ㄹ contraction after vowels (recognition).
- **Use:** direct object; also with some motion goals and in 좋아하다 vs 좋다 (`likes-and-dislikes`). Dropped constantly in casual speech.
- **Pitfalls:** marking objects of 좋다/싫다 with 을/를 instead of 이/가 (all); allomorph errors.
- **Teach and prove:** Tiles with transitive verbs; contrast with 좋다; mastery = correct particle with the 20 commonest transitive verbs. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 1 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `particle-dropping-in-speech`
- **Form:** zero in place of 이/가, 을/를 and sometimes 은/는 and 의 in casual speech.
- **Use:** natural in casual and messenger registers; dropping in formal writing or with 에/에서 changes meaning or sounds wrong.
- **Pitfalls:** learners either never drop (stiff) or drop 에/에서 too (es, pt-BR by analogy with prepositions omitted in fast speech). Map contrast notes: es: Spanish also drops subjects (positive transfer for pronoun dropping), but word order and particles are new.
- **Teach and prove:** Listening first: restore the dropped particle in a caption line (recall); then one casual-register task in which drops of 이/가 and 을/를 are accepted and a dropped 에/에서 is marked. Mastery = restore the dropped particle at ≥ 90% over 10 items on two days, plus one casual production with no 에/에서 drop. Mastery profile G (see Mastery profiles).
- **Sources:** Spoken-corpus frequency (judgement) [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `predicate-stem-and-dictionary-form`
- **Form:** stem + -다 (dictionary form); stem + ending in use; vowel-final vs consonant-final stems drive allomorphy.
- **Use:** the analysis the dictionary, tap-to-learn and every ending rely on; adjectives are descriptive verbs.
- **Pitfalls:** looking up conjugated forms (all); adding a copula to adjectives (en, fr, es, pt-BR, hi). Map contrast notes: en: adjectives conjugate; English speakers add a copula; zh-Hans: Mandarin has no inflection; the ending system is the main load.
- **Teach and prove:** Stem-extraction drills from tapped words; mastery = correct stem and -다 form for 20 common predicates. Mastery profile G (see Mastery profiles).
- **Sources:** Yeon & Brown [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `polite-haeyo-present`
- **Form:** -아요 after stems with ㅏ or ㅗ in the last syllable, -어요 elsewhere, 해요 for 하다; contractions ㅏ+아 → ㅏ, ㅓ+어 → ㅓ, ㅗ+아 → ㅘ, ㅜ+어 → ㅝ, ㅣ+어 → ㅕ, ㅚ+어 → ㅙ (되어요 → 돼요), ㅐ and ㅔ absorb 어; the ㅡ-drop stems (바빠요-type) are irregular and wait for A2 (`irregular-eu-reu-and-l`).
- **Use:** the default polite style for adults; one form for statement, question, command and suggestion, separated by intonation and context. Present covers habitual and near future.
- **Pitfalls:** uncontracted forms (all; readable but marked); vowel-harmony choice after ㅗ vs ㅜ; 되요 for 돼요 (all, and many natives: spelling note); zh-Hans learners leaving the bare stem.
- **Teach and prove:** Contraction table as a reveal card, then 30 frequent verbs; mastery = correct contracted form for unseen regular stems. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 1 [I]; Yeon & Brown [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `past-tense-ass-eoss`
- **Form:** -았- / -었- / 했- + 어요, with the same contractions as the present.
- **Use:** completed events and also states now holding after a change for some verbs (marrying, resembling, putting on), noted for recognition.
- **Pitfalls:** harmony slips; tensing the next consonant missed in pronunciation; en speakers using the present for states that Korean expresses with the past of a change verb (결혼하다, 닮다 type).
- **Teach and prove:** "what I did" posts; mastery = correct past on unseen regular stems and in a short post. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 1 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `future-eul-geoyeyo`
- **Form:** -(으)ㄹ 거예요, spoken with tensing on the 거 [꺼]; spoken short -(으)ㄹ 거야 in banmal (recognition).
- **Use:** plans and predictions about others; with first person it states a plan, not a promise (`promise-eulgeyo`).
- **Pitfalls:** omitting the ㄹ; writing 꺼 for 거 (spelling note only); confusing with -(으)ㄹ게요 later.
- **Teach and prove:** Plans for the weekend from a picture schedule; mastery = correct form for unseen stems incl. ㄹ-final stems. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 1 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `negation-an-mot`
- **Form:** 안 + predicate, 못 + verb; for noun+하다 verbs the negator goes before 하다; 못 + ㅎ sounds [모태] (`h-aspiration-and-weakening`).
- **Use:** 안 = will not / does not; 못 = cannot or could not. 못 is not used with adjectives.
- **Pitfalls:** 안 before the noun of a 하다 verb (all); 못 with adjectives; es speakers using 안 for inability.
- **Teach and prove:** Paired pictures (did not want vs could not); mastery = correct placement with 하다 verbs and the 안/못 choice. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 1 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `existence-itda-eopda`
- **Form:** 있다 / 없다 with 이/가; honorific 계시다 for people (A2).
- **Use:** there is, is located, have; 맛있다 / 재미있다 compounds as lexical items.
- **Pitfalls:** using the copula for location (es, pt-BR); using 가지다 for "have" (en) where natives use 있다.
- **Teach and prove:** Convenience-store "do you have" items; mastery = 있다/없다 for possession and location in role play. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 1 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `location-particle-e`
- **Form:** 에 after any noun, with no spoken variant of its own (the possessive 의 is the particle said [에], `possessive-ui-and-je`).
- **Use:** static location with 있다, destination with motion verbs, time points (not with 오늘, 어제, 내일).
- **Pitfalls:** 에 on 오늘/어제 (all); 에 for place of action (en, fr, es "in/à/en"); 에 and 의 confused in spelling because they sound alike (all; spelling note).
- **Teach and prove:** Sort cards by function; mastery = correct 에 for location, destination and clock time. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 1 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `action-place-eseo`
- **Form:** 에서; spoken 서 after 여기, 거기, 어디 (recognition).
- **Use:** place where an action happens and source "from"; contrast with 에 is the A1 classic.
- **Pitfalls:** 에 with action verbs (all); 에서 with 있다 (overcorrection).
- **Teach and prove:** Minimal contrast pairs by verb type; mastery = 85% correct on 에 vs 에서 choice across verbs. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 1 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `particles-do-man`
- **Form:** 도 and 만 replace 이/가 and 을/를; stack after other particles (에도, 에서만).
- **Use:** also / even; only.
- **Pitfalls:** keeping 을/를 before 도 (all); 만 with a negative where 밖에 is natural (A2 `indefinites-and-negative-polarity`).
- **Teach and prove:** "me too" chunk first; mastery = replacement vs stacking correct. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 1 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `particles-hago-rang-wa`
- **Form:** 하고; (이)랑 by final consonant; 와/과 written (과 after consonant); with 같이 for "together with".
- **Use:** noun coordination and companion; speech uses 하고/랑, news and writing 와/과.
- **Pitfalls:** using these to join clauses (all; that is -고); allomorph swap in 와/과 (reversed to the usual pattern).
- **Teach and prove:** Register-sorted chunk cards; mastery = choose spoken vs written form for the task register. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 1 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `possessive-ui-and-je`
- **Form:** 의 [에] in speech, often dropped; 제 (저+의), 내 (나+의), 네 (너+의, said 니).
- **Use:** possession and relation; 우리 replaces "my" for family and home (`personal-pronouns-ko`).
- **Pitfalls:** overusing 의 in every phrase (all; sounds written); 저의 in speech where 제 is natural.
- **Teach and prove:** Name and family introduction; mastery = 제 / 내 by speech level, 의 dropped in simple pairs. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 1 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `demonstratives-i-geu-jeo`
- **Form:** 이 / 그 / 저 + noun; spoken 이거, 그거, 저거; places 여기, 거기, 저기; subject forms 이게, 그게, 저게.
- **Use:** near the speaker / near the listener or already mentioned / far from both. 그 also refers back in discourse.
- **Pitfalls:** two-way systems (en, zh-Hans, fr) collapse 그 and 저; es and pt-BR speakers map este/ese/aquel well.
- **Teach and prove:** Pointing tasks in a picture with two people; mastery = correct three-way choice and 그 for previously mentioned items. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 1 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `question-words-ko`
- **Form:** 뭐 (무엇), 누구 (누가 as subject), 어디, 언제, 왜, 어떻게, 몇 + counter, 얼마, 어느, 무슨.
- **Use:** in situ, with rising or falling intonation; the same words are indefinites at A2.
- **Pitfalls:** fronting the question word (en, es, fr, pt-BR); 몇 without a counter; 무슨 vs 어느 confusion.
- **Teach and prove:** Information-gap tasks; mastery = in-situ questions with correct 누가 and 몇 + counter. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 1 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `want-to-go-sipda`
- **Form:** -고 싶다 (first and second person); -고 싶어 하다 (third person).
- **Use:** desire to do; with nouns natives use other frames (원하다 is formal).
- **Pitfalls:** -고 싶다 directly with nouns (en); -고 싶다 for third persons (all).
- **Teach and prove:** Wish lists; mastery = person restriction respected. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 1 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `can-eul-su-itda`
- **Form:** -(으)ㄹ 수 있다 / 없다; 수 is a bound noun (spacing note).
- **Use:** possibility and ability; natives often use 못 for "cannot" in speech.
- **Pitfalls:** ㄹ-stem allomorph errors; overuse where -(으)ㄹ 줄 알다 is natural for skills (A2).
- **Teach and prove:** "can you" survey; mastery = correct form for vowel, consonant and ㄹ stems. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 1-2 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `please-juseyo-and-seyo`
- **Form:** noun + 주세요; stem + -(으)세요 as an unanalysed chunk.
- **Use:** ordering and polite instructions; the honorific -시- analysis waits for A2.
- **Pitfalls:** -(으)세요 used about oneself (all; it honours the subject); 주세요 added after a verb without -아/어 (A2 `doing-for-a-juda`).
- **Teach and prove:** Café and convenience-store role plays; mastery = correct requests in a transaction task. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 1 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `connective-go-and`
- **Form:** stem + -고; tense marked once at the end (in sequence use).
- **Use:** and / and then; tense-neutral clause linking.
- **Pitfalls:** using 하고 or 그리고 inside a clause chain (all); putting past on every clause.
- **Teach and prove:** Daily-routine chains; mastery = two-clause chains with the tense at the end. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 1 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `counters-and-native-numbers`
- **Form:** noun + native number (한, 두, 세, 네, 스무 before counters) + counter (개, 명, 살, 시, 잔, 병).
- **Use:** counting things, people, age, hours and drinks; order is noun–number–counter.
- **Pitfalls:** Sino-Korean numbers with native counters (all); 하나 for 한 before a counter; zh-Hans and ja-speakers' number–counter–noun order (zh is a positive transfer for the classifier idea).
- **Teach and prove:** Shopping and café counts; mastery = correct number system and shortened forms for the six counters. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 1 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `adjectives-before-nouns`
- **Form:** adjective stem + -(으)ㄴ; 있다/없다 compounds take -는 (맛있는-type).
- **Use:** attributive adjectives; the same ending family as relative clauses (A2).
- **Pitfalls:** using the haeyo form before the noun (all); -는 on ordinary adjectives.
- **Teach and prove:** Describe-the-picture; mastery = correct ending for consonant, vowel and 있다-type stems. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 1-2 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `personal-pronouns-ko`
- **Form:** 저 / 나, 저희 / 우리, 제가 / 내가; 너 (banmal only), 그 and 그녀 (written), 이 분 / 그 사람 in speech.
- **Use:** humble 저 in haeyo and hapnida, 나 in banmal; 우리 for "my" with family, home, country; second person is usually a name or title (`address-terms-and-titles`).
- **Pitfalls:** 당신 for "you" (all, from dictionaries); 나 in polite speech; 그녀 in speech (en, fr); 저희 for "our country" (it humbles the nation, avoided).
- **Teach and prove:** Self-introduction in haeyo and hapnida. A1 mastery = 저, 저희 and 제가 produced correctly in polite tasks and no 당신; 나 and 내가 recognised only (picking the speech level of a line). Producing 나 forms is proved in `banmal-production` (B1). Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 1 [I]; Sohn 1999 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `polite-yo-on-fragments`
- **Form:** 요 after a noun, adverb, particle phrase or connective ending (after a consonant often heard as 이요 in speech).
- **Use:** keeps short answers and follow-up questions polite in haeyo; very frequent in service talk.
- **Pitfalls:** bare-noun answers to elders (heritage learners, all); adding 요 to banmal forms inconsistently.
- **Teach and prove:** Short-answer drills in transactions; mastery = polite fragments in role play. Mastery profile G (see Mastery profiles).
- **Sources:** Yeon & Brown [I]; spoken frequency (judgement); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `everyday-vocab`
- **Form:** core nouns, pronouns, adverbs and set words for daily life not owned by a topic concept. Each entry carries: lemma, part of speech, native / Sino-Korean / loan origin, audio, pronunciation spelling where it differs from spelling, gloss per native language.
- **Use:** Situations of the map row: Core high-frequency words for people, objects and daily life, from the spoken frequency list.
- **Pitfalls:** Glossing a word with the learner's one-word translation when Korean splits or merges the sense (e.g. 아니요 vs 아니에요); spelling a word as it sounds once sound changes apply (all).
- **Teach and prove:** Size and band: part of the ~1,000-lemma A1 target, ranks 1–1,000 of the Okiri list (`frequency/ko.md`); survival words taught whatever their rank. Tap-to-learn plus spaced review; mastery = recognition and recall in context. Mastery profile V (see Mastery profiles).
- **Sources:** CEFR; frequency list (§ Vocabulary targets); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `two-number-systems`
- **Form:** native 하나 to 아흔아홉 and Sino-Korean 일 to 억; which domain takes which system. Each entry carries: both systems, the shortened attributive forms, the domain list (age, hours, counters vs money, dates, minutes, floors, phone numbers).
- **Use:** Situations of the map row: Native Korean numbers (to 99) for counting things, age and hours; Sino-Korean numbers for money, dates, minutes, phone numbers and floors.
- **Pitfalls:** Using Sino-Korean numbers for hours and counted objects, or native numbers for minutes, money and dates (all); reading 만 groupings as thousands (all; en, es, fr, pt-BR group by three).
- **Teach and prove:** Size and band: about 40 forms, pinned as a hand list (`frequency/ko.md`). Domain sorting; mastery = correct system across 20 mixed items. International age (만 나이) is the legal standard since 2023 [I]; note it in the age item. Mastery profile V (see Mastery profiles).
- **Sources:** ISC level 1 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `numbers-time`
- **Form:** prices with 원, 천 and 만 (ten-thousand grouping), clock time, dates in year–month–day order. Each entry carries: numeral, unit, the 만 grouping shown as a reading aid for large numbers.
- **Use:** Situations of the map row: Prices in won with 만 as the ten-thousand unit, dates, and telling the time with native hours and Sino-Korean minutes.
- **Pitfalls:** Reading large prices by thousands instead of 만 (all); date order day–month instead of year–month–day (es, fr, pt-BR, hi); 시 with Sino-Korean numbers.
- **Teach and prove:** Size and band: hand list, ~25 items. Price listening; mastery = correct reading of prices up to 100,000 won and clock times. Mastery profile V (see Mastery profiles).
- **Sources:** ISC level 1 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `family-vocab`
- **Form:** immediate family; older-sibling words by speaker's gender (언니, 오빠, 누나, 형); honorific forms for others' family from A2. Each entry carries: lemma, who says it (speaker gender), plain vs honorific counterpart, use as an address term.
- **Use:** Situations of the map row: Family words, which differ by the speaker's gender for older siblings, and the honorific forms for others' families met at A2.
- **Pitfalls:** Choosing the older-sibling word by the sibling's gender instead of the speaker's (all); using plain family words for someone else's family where honorific forms (어머님, 아버님) are expected.
- **Teach and prove:** Size and band: ~25 lemmas; mostly top 2,000. Family-tree tasks from the learner's own perspective; mastery = correct sibling term for speaker gender. Mastery profile V (see Mastery profiles).
- **Sources:** ISC level 1 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `food-drink-vocab`
- **Form:** dishes, drinks, meals (밥 as meal), restaurant words, side dishes. Each entry carries: lemma, loan or native origin, counter used (`counters-and-native-numbers`).
- **Use:** Situations of the map row: Common dishes, drinks and meals, and restaurant words.
- **Pitfalls:** Treating 밥 only as rice and missing its sense of a meal (all); bare noun orders without a counter or 주세요.
- **Teach and prove:** Size and band: ~80 lemmas, A1–A2 bands. Menu reading; mastery = order and understand a menu. Mastery profile V (see Mastery profiles).
- **Sources:** ISC level 1 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `home-vocab`
- **Form:** rooms, furniture, objects, floor heating, shoes off at the entrance. Each entry carries: lemma, origin, image.
- **Use:** Situations of the map row: Rooms, furniture and everyday objects, including floor heating and shoes-off customs.
- **Pitfalls:** Mapping 방 onto any room and missing the 거실/주방 split; forgetting that 집 also means household or home (all).
- **Teach and prove:** Size and band: ~50 lemmas. Picture labelling; mastery = recall of 30 items. Mastery profile V (see Mastery profiles).
- **Sources:** ISC level 1 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `colors-vocab`
- **Form:** colour adjectives (빨갛다-type, ㅎ irregular, B1) and colour nouns with 색. Each entry carries: adjective and 색 noun forms; irregular flag.
- **Use:** Situations of the map row: Colour words as adjectives and as nouns with 색.
- **Pitfalls:** Using colour nouns where colour adjectives are needed and vice versa; regular endings on the ㅎ-irregular adjectives (빨갛다 type) before B1.
- **Teach and prove:** Size and band: ~15 lemmas. Colour nouns first, adjective forms after `adjectives-before-nouns`; mastery = describing clothes by colour. Mastery profile V (see Mastery profiles).
- **Sources:** ISC level 1 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `body-vocab`
- **Form:** body parts; 아프다 with the body part as subject. Each entry carries: lemma, image; homonym notes (배 belly / boat / pear).
- **Use:** Situations of the map row: Body parts, and saying where something hurts.
- **Pitfalls:** Building "have a pain" frames (fr avoir mal à, pt-BR estar com dor de) instead of the body part + 이/가 as the subject of 아프다; es (me duele) and en (my … hurts) already make the body part the subject (positive transfer) [I]; 머리 for both head and hair not noticed.
- **Teach and prove:** Size and band: ~30 lemmas. Pharmacy role play; mastery = say where it hurts. Mastery profile V (see Mastery profiles).
- **Sources:** ISC level 1 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `clothing-vocab`
- **Form:** garments and the wearing verbs by body part (입다, 신다, 쓰다, 끼다, 차다, 하다). Each entry carries: lemma, the wearing verb it takes, loan origin.
- **Use:** Situations of the map row: Clothes and the different verbs for putting on by body part (입다, 신다, 쓰다).
- **Pitfalls:** One wearing verb for everything (all; en "wear", es "llevar", fr "porter"); 입다 for shoes or glasses.
- **Teach and prove:** Size and band: ~35 lemmas. Match garment to verb; mastery = correct verb for 15 items. Mastery profile V (see Mastery profiles).
- **Sources:** ISC level 1 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `weather-vocab`
- **Form:** weather, temperature (Celsius), seasons, fine dust (미세먼지) [I]. Each entry carries: lemma, irregular flag (덥다, 춥다 are ㅂ irregular).
- **Use:** Situations of the map row: Weather, seasons and temperature words.
- **Pitfalls:** Translating weather idioms word for word; treating 덥다/춥다 (weather, body) and 뜨겁다/차갑다 (things) as the same (all).
- **Teach and prove:** Size and band: ~30 lemmas. Weather app reading; mastery = describe today's weather. Mastery profile V (see Mastery profiles).
- **Sources:** ISC level 1 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `places-town-vocab`
- **Form:** shops, transit, public buildings and their signs. Each entry carries: lemma, Sino-Korean root marks for later `sino-korean-roots`.
- **Use:** Situations of the map row: Shops, the convenience store, the subway, the bus stop, the hospital and their signs.
- **Pitfalls:** Loan words for places the learner already knows that Korean names with a Sino-Korean word (병원, 은행), or the reverse.
- **Teach and prove:** Size and band: ~50 lemmas; mostly Sino-Korean compounds. Sign reading after the script gate; mastery = find places on a map task. Mastery profile V (see Mastery profiles).
- **Sources:** ISC level 1 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `directions-vocab`
- **Form:** position nouns (앞, 뒤, 옆, 위, 아래, 안, 밖) + 에, left/right, exit numbers. Each entry carries: lemma; the noun–position–particle order.
- **Use:** Situations of the map row: Left, right, front, behind, next to and straight on with position nouns and 에.
- **Pitfalls:** Putting the position noun before the reference noun (en, es, fr, pt-BR prepositional order); leaving out 에 after the position noun.
- **Teach and prove:** Size and band: ~20 lemmas. Follow directions on a map; mastery = give and follow two-step directions. Mastery profile V (see Mastery profiles).
- **Sources:** ISC level 1 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `jobs-vocab`
- **Form:** common jobs; titles used as address (선생님, 기사님). Each entry carries: lemma, whether used as an address term with 님.
- **Use:** Situations of the map row: Common jobs, and the habit of addressing people by job title.
- **Pitfalls:** Using a job word without -님 as a term of address; calling oneself by an honorific title (선생님 for oneself).
- **Teach and prove:** Size and band: ~30 lemmas. Introductions; mastery = state own and others' jobs. Mastery profile V (see Mastery profiles).
- **Sources:** ISC level 1 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `days-months-seasons`
- **Form:** weekdays, months (Sino-Korean + 월, irregular 유월, 시월), dates, seasons. Each entry carries: lemma, pronunciation spelling for 유월 and 시월.
- **Use:** Situations of the map row: Days of the week, months as Sino-Korean numbers plus 월 (with the irregular 유월 and 시월), and year-month-day order.
- **Pitfalls:** Regular 육월 and 십월 for the irregular 유월 and 시월 (all); native numbers for months.
- **Teach and prove:** Size and band: ~30 items, hand list. Calendar tasks; mastery = read and say dates. Mastery profile V (see Mastery profiles).
- **Sources:** ISC level 1 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `common-adjectives`
- **Form:** the 60 most frequent descriptive verbs and opposites. Each entry carries: lemma (-다), haeyo form, irregular class.
- **Use:** Situations of the map row: Frequent descriptive verbs and their opposites.
- **Pitfalls:** Adding a copula to adjectives (en, fr, es, pt-BR, hi); treating 있다/없다 compounds (재미있다) as phrases rather than words.
- **Teach and prove:** Size and band: ranks within the A1 band. Opposite pairs; mastery = recall plus correct haeyo form. Mastery profile V (see Mastery profiles).
- **Sources:** CEFR; frequency list; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `common-verbs`
- **Form:** the 80 most frequent action verbs, including the noun + 하다 family. Each entry carries: lemma, haeyo form, transitivity, irregular class.
- **Use:** Situations of the map row: The most frequent verbs, including the 하다 family that turns nouns into verbs.
- **Pitfalls:** Putting 안 before the whole noun + 하다 verb when negating (*안 공부하다 for the correct 공부 안 하다); using 가지다 for have where Korean uses 있다 (en).
- **Teach and prove:** Size and band: ranks within the A1 band; 하다 verbs counted as one lemma (`frequency/ko.md`). Picture-verb matching; mastery = recall plus correct haeyo and past forms. Mastery profile V (see Mastery profiles).
- **Sources:** CEFR; frequency list; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `script-hangul-blocks`
- **Form:** the block principle: initial + vowel (+ final); silent ㅇ in the empty initial slot. Minimal-pair families: blocks differing in layout only (tall vs flat vowel placement).
- **Use:** Hangul is an alphabet of 24 basic letters written in syllable blocks: an initial consonant, a vowel and sometimes a final; a block reads left to right, then top to bottom; a silent ieung fills an empty initial slot. Scoring today: recognition and build items (`build` card, `non-latin-foundation.md` §2.2) [V-doc].
- **Pitfalls:** Reading a block in letter order rather than left-right then top-bottom; writing an empty initial without ㅇ.
- **Teach and prove:** Sound first with three vowel blocks; mastery = build any CV block from jamo. Mastery profile S (see Mastery profiles); details in `phonology/ko.md` (Concept notes) where the concept has an entry there.
- **Sources:** Hangeul orthography (한글 맞춤법) [I]; Sohn 1999 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `script-basic-vowels`
- **Form:** ㅏ ㅓ ㅗ ㅜ ㅡ ㅣ and the y-glide set ㅑ ㅕ ㅛ ㅠ. Minimal-pair families: ㅓ/ㅗ, ㅜ/ㅡ, plain/y-glide.
- **Use:** The six simple vowels and their y-glide partners; tall vowels sit to the right of the initial, flat vowels sit under it; taught sound first, with the stroke that marks the y-glide. Scoring today: recognition by sound and shape; audio scoring of ㅓ/ㅗ and ㅡ/ㅜ later (`korean-vowel-contrasts`).
- **Pitfalls:** Placing a tall vowel under the consonant or a flat vowel to its right; confusing ㅓ/ㅕ and ㅗ/ㅛ by stroke direction.
- **Teach and prove:** Per-letter romanisation for three exposures; mastery = two correct recognitions per letter (map, § Reading aids). Mastery profile S (see Mastery profiles); details in `phonology/ko.md` (Concept notes) where the concept has an entry there.
- **Sources:** Hangeul orthography [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `script-basic-consonants`
- **Form:** 14 basic consonants by shape family; ㅋ, ㅌ and ㅊ are ㄱ, ㄷ and ㅈ with an added stroke, and ㅍ is a related shape learnt on its own (it is not ㅂ plus a stroke). Minimal-pair families: ㄱ/ㅋ, ㄷ/ㅌ, ㅂ/ㅍ, ㅈ/ㅊ; ㅇ initial vs final.
- **Use:** The basic consonants taught by shape family and frequency (ㄱ ㄴ ㅇ ㄹ ㅅ ㄷ ㅈ ㅁ ㅂ ㅎ first, then ㅋ ㅌ ㅍ ㅊ); ㅋ, ㅌ and ㅊ add a stroke to ㄱ, ㄷ and ㅈ for aspiration, and ㅍ is a related shape learnt on its own; ㅇ is silent as an initial and ng as a final. Scoring today: recognition; production through typing.
- **Pitfalls:** Reading ㄹ as an English r or l in every position; treating ㅇ as a sound at the start of a block.
- **Teach and prove:** Frequency order from the map; mastery = two correct recognitions per letter, plus hear-and-type for each letter (profile S). Mastery profile S (see Mastery profiles); details in `phonology/ko.md` (Concept notes) where the concept has an entry there.
- **Sources:** Hangeul orthography [I]; letter frequency (judgement); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `script-tense-consonants`
- **Form:** ㄲ ㄸ ㅃ ㅆ ㅉ as one tense sound. Minimal-pair families: plain / aspirated / tense triplets.
- **Use:** The doubled letters for the tense series, read as one tense sound, not two; recognised in blocks next to their plain and aspirated partners. Scoring today: recognition; the sound is scored in `three-way-stop-contrast`.
- **Pitfalls:** Reading a doubled letter as two consonants or a long consonant (all).
- **Teach and prove:** Shape is easy, so one round; mastery = triplet identification in reading. Mastery profile S (see Mastery profiles); details in `phonology/ko.md` (Concept notes) where the concept has an entry there.
- **Sources:** Hangeul orthography [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `script-compound-vowels`
- **Form:** ㅐ ㅔ ㅒ ㅖ ㅘ ㅙ ㅚ ㅝ ㅞ ㅟ ㅢ; ㅐ=ㅔ and ㅙ=ㅚ=ㅞ in Seoul speech; ㅢ varies by position (said [이] after a consonant, [에] as the possessive). Minimal-pair families: none for ㅐ/ㅔ in sound; spelling pairs by word.
- **Use:** The eleven compound vowels: ㅐ and ㅔ (said alike in Seoul speech), ㅒ ㅖ, the w-vowels and ㅢ, whose sound depends on position; ㅙ ㅚ ㅞ said alike. Scoring today: reading recognition only; merged pairs are spelling knowledge, not a sound test.
- **Pitfalls:** Expecting ㅐ and ㅔ, or ㅙ, ㅚ and ㅞ, to sound different in Seoul speech; reading ㅢ the same in every position.
- **Teach and prove:** Built from known parts; mastery = reading and typing compound vowels. Mastery profile S (see Mastery profiles); details in `phonology/ko.md` (Concept notes) where the concept has an entry there.
- **Sources:** Standard pronunciation rules (표준 발음법) [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `script-batchim-basics`
- **Form:** final consonants neutralise to seven sounds [k̚ n t̚ l m p̚ ŋ]. Minimal-pair families: finals that sound alike (ㅅ ㅈ ㅊ ㅌ ㄷ ㅎ as [t̚]).
- **Use:** A final consonant is written under or after the vowel, and every final is said as one of seven sounds, so several letters sound alike at the end of a syllable. Scoring today: reading-aloud recognition; ASR cannot see neutralisation (spelling transcript).
- **Pitfalls:** Releasing finals or adding a vowel after them (pt-BR, es); saying the written final instead of one of the seven final sounds (all). Map contrast notes: zh-Hans: Mandarin allows only nasal finals; Korean stop and ㄹ finals are new; pt-BR: Brazilian speakers add epenthetic vowels after final consonants (also in loanwords: `loanwords-and-konglish`).
- **Teach and prove:** "which final do you hear" with spelling reveal; mastery = predict the final sound. Mastery profile S (see Mastery profiles); details in `phonology/ko.md` (Concept notes) where the concept has an entry there.
- **Sources:** Standard pronunciation rules ch. 4 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `script-linking-resyllabification`
- **Form:** final consonant moves into a following silent-ㅇ syllable. Minimal-pair families: word + particle pairs (consonant-final noun + vowel particle).
- **Use:** When a syllable ending in a consonant is followed by one starting with silent ㅇ, the final is said at the start of the next syllable; the first rule of reading aloud. Scoring today: listening–reading match; the pronunciation spelling shows it.
- **Pitfalls:** Pausing between a final and a following vowel instead of linking (all).
- **Teach and prove:** Reading aloud with the `reveal` card; mastery = read linked forms aloud at normal speed. Mastery profile S (see Mastery profiles); details in `phonology/ko.md` (Concept notes) where the concept has an entry there.
- **Sources:** Standard pronunciation rules ch. 5 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `script-confusable-letters`
- **Form:** the confusable sets in the map (ㅓ/ㅗ, ㅜ/ㅡ, ㅐ/ㅔ, triplets, ㅇ/ㅎ, ㄹ/ㄷ handwriting). Minimal-pair families: as listed; drawn only from real high-frequency words.
- **Use:** Minimal-pair reading and listening for the confusable sets: ㅓ/ㅗ, ㅜ/ㅡ, ㅐ/ㅔ, the plain, aspirated and tense triplets, ㅇ/ㅎ and ㄹ/ㄷ in handwriting. Scoring today: recognition, timed.
- **Pitfalls:** Confusing ㄹ and ㄷ in handwriting, and ㅇ and ㅎ, under time pressure.
- **Teach and prove:** `confusable` card; mastery = 90% under time. Mastery profile S (see Mastery profiles); details in `phonology/ko.md` (Concept notes) where the concept has an entry there.
- **Sources:** Confusability sets (judgement); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `script-sound-change-preview`
- **Form:** the nasalised -ㅂ니다 [-ㅁ니다] and ㅎ weakening, previewed. Minimal-pair families: spelling vs pronunciation-spelling pairs.
- **Use:** The few sound changes a beginner meets in every sentence, previewed for recognition: the nasalised polite ending and h weakening; the full rules come at A2. Scoring today: recognition only.
- **Pitfalls:** Reading -ㅂ니다 as written instead of [-ㅁ니다]; pronouncing every ㅎ in full.
- **Teach and prove:** `reveal` card on real captions; mastery = recognise the two changes in listening. Mastery profile S (see Mastery profiles); details in `phonology/ko.md` (Concept notes) where the concept has an entry there.
- **Sources:** Standard pronunciation rules ch. 6 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `script-handwriting-strokes`
- **Form:** stroke order and direction; block proportions. Minimal-pair families: n/a.
- **Use:** Strokes go top to bottom and left to right; ㅇ is one stroke from the top; letters shrink to fit a square block; practised by finger tracing over the letter and then the block. Scoring today: tracing matcher (`non-latin-foundation.md` §3.2) [V-doc]; not counted for level-up.
- **Pitfalls:** Writing strokes in the wrong order or direction, which distorts block proportions.
- **Teach and prove:** Tracing the 24 basic letters and 100 frequent blocks (map table); mastery = matcher pass on all basic letters. Mastery profile S (see Mastery profiles); details in `phonology/ko.md` (Concept notes) where the concept has an entry there.
- **Sources:** Stroke order references (brief §E) [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `script-keyboard-input`
- **Form:** two-set layout (consonants left, vowels right, Shift for doubles); ten-key recognised. Minimal-pair families: n/a.
- **Use:** The standard two-set keyboard: consonants on the left, vowels on the right, Shift for doubled letters; the phone assembles blocks automatically; the ten-key layout recognised. Scoring today: typed answers in Hangul.
- **Pitfalls:** Typing letters in visual order rather than the initial–vowel–final sequence; not using Shift for doubles.
- **Teach and prove:** Typing races on known words; mastery = type 10 dictated words without romanised input. Mastery profile S (see Mastery profiles); details in `phonology/ko.md` (Concept notes) where the concept has an entry there.
- **Sources:** iOS Korean keyboards [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `script-reading-fluency`
- **Form:** whole-word decoding without romanisation. Minimal-pair families: n/a.
- **Use:** Decoding whole words, signs, menus and captions at speed with no romanisation; the checkpoint where reading aids switch off by default. Scoring today: timed reading of signs and captions; the A1 reading gate.
- **Pitfalls:** Relying on romanisation and reading letter by letter instead of block by block.
- **Teach and prove:** After all letter groups are proved; mastery = the gate in `non-latin-foundation.md` §2.4 [V-doc]. Mastery profile S (see Mastery profiles); details in `phonology/ko.md` (Concept notes) where the concept has an entry there.
- **Sources:** Okiri script gate (judgement); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `alphabet-and-spelling-aloud`
- **Form:** letter names (기역, 니은, 디귿 …) and spelling by block. Minimal-pair families: irregular letter names (기역, 디귿, 시옷).
- **Use:** The names of the consonant letters, spelling a name block by block, and writing foreign names in Hangul as natives do. Scoring today: listening recognition of spelled names; transcript check of spelled-out input.
- **Pitfalls:** Using English letter names; spelling by letter where Koreans spell by block.
- **Teach and prove:** Spell your name, then write foreign names in Hangul; mastery = spell and understand a spelled name. Mastery profile S (see Mastery profiles); details in `phonology/ko.md` (Concept notes) where the concept has an entry there.
- **Sources:** Hangeul orthography ch. 1 [I]; loanword orthography [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `three-way-stop-contrast`
- **Form:** lax / aspirated / tense for ㄱ ㄷ ㅂ ㅈ; in Seoul speech lax vs aspirated is carried mainly by pitch on the following vowel (low after lax, high after aspirated and tense) [I]. Minimal-pair families: ㅂ/ㅍ/ㅃ + vowel; ㄷ/ㅌ/ㄸ + vowel; ㄱ/ㅋ/ㄲ + vowel; ㅈ/ㅊ/ㅉ + vowel; word-medial voicing of lax stops.
- **Use:** The three-way contrast in stops and affricates; in Seoul speech pitch on the following vowel helps separate plain from aspirated and tense; scored at the pronunciation card. Scoring today: transcript only where the series change yields another word; audio scoring later.
- **Pitfalls:** Hearing lax stops as voiced or aspirated (en, es, fr, pt-BR); the tense series matches no native series (all six). Map contrast notes: en: English has two series; plain stops are heard as aspirated or voiced; es: Spanish has a voicing contrast and no aspiration; all three series are new categories; zh-Hans: Mandarin contrasts aspiration (helps with aspirated against plain) but has no tense series; hi: Hindi has aspiration and voicing contrasts; the Korean tense series matches neither (often heard as unaspirated voiceless); pt-BR: no aspiration in Portuguese; fr: French has no aspiration.
- **Teach and prove:** Hear-and-pick triplets, then shadowing; mastery tracked but outside level-up (D8). Mastery profile P (see Mastery profiles); details in `phonology/ko.md` (Concept notes) where the concept has an entry there.
- **Sources:** Sohn 1999 ch. 7 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `korean-vowel-contrasts`
- **Form:** ㅓ [ʌ] vs ㅗ [o], ㅡ [ɯ] vs ㅜ [u]; ㅐ/ㅔ merged. Minimal-pair families: 어/오 and 으/우 in one-syllable words.
- **Use:** ㅓ against ㅗ, ㅡ against ㅜ, and the ㅐ and ㅔ merger in Seoul speech (spelled apart, said alike). Scoring today: transcript where a different word results; otherwise audio later.
- **Pitfalls:** Rounding ㅡ or merging it with ㅜ; merging ㅓ with ㅗ (en, es, fr, pt-BR, hi). Map contrast notes: en: ㅓ and ㅡ do not exist in English; es: five Spanish vowels against seven Korean; ㅓ, ㅡ and ㅐ/ㅔ are new; pt-BR: nasal vowels and vowel reduction do not transfer; ㅓ and ㅡ are new; fr: French /ø œ/ do not help with ㅓ; French speakers may round ㅡ.
- **Teach and prove:** Lip-rounding cue cards; mastery = 85% hear-and-pick. Mastery profile P (see Mastery profiles); details in `phonology/ko.md` (Concept notes) where the concept has an entry there.
- **Sources:** Sohn 1999 ch. 7 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `liquid-l-and-flap`
- **Form:** ㄹ as flap [ɾ] between vowels and initially, [l] in finals and for ㄹㄹ. Minimal-pair families: single vs double ㄹ across a syllable boundary.
- **Use:** One letter, two sounds: a flap between vowels and at the start of a syllable, a clear l at the end of a syllable and when doubled. Scoring today: audio later; transcript cannot see it.
- **Pitfalls:** An English dark l or approximant r for ㄹ (en); a trilled r (es); a single [l] where ㄹㄹ is needed. Map contrast notes: es: the Spanish tap transfers to intervocalic ㄹ; zh-Hans: Mandarin allows only nasal finals; Korean stop and ㄹ finals are new; hi: Hindi distinguishes r and l; Korean has one liquid.
- **Teach and prove:** Es and hi speakers transfer the flap; en speakers need final [l] without velarisation. Mastery (recognition, achievable today) = hear-and-pick single vs double ㄹ at ≥ 90% over 10 items on two days; production waits for audio scoring. Mastery profile P (see Mastery profiles); details in `phonology/ko.md` (Concept notes) where the concept has an entry there.
- **Sources:** Standard pronunciation rules [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `question-intonation`
- **Form:** final rise (yes/no question) vs fall (statement) on the same haeyo form; wh-questions often fall. Minimal-pair families: same form, two melodies.
- **Use:** In the polite haeyo style a statement and a yes/no question have the same form; a final rise makes the question, a fall the statement. Scoring today: pitch from audio later; transcript cannot score it.
- **Pitfalls:** Rising on wh-questions where the haeyo form usually falls; a flat question that is heard as a statement.
- **Teach and prove:** Hear-and-pick statement vs question; mastery = 90% recognition on two days. Production is practised by shadowing and is not part of mastery until the pronunciation card can score pitch. Mastery profile P (see Mastery profiles); details in `phonology/ko.md` (Concept notes) where the concept has an entry there.
- **Sources:** Sohn 1999 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `introducing-yourself`
- **Form:** Frames by label: name + copula, nationality, job, the set greetings for "nice to meet you" (hapnida chunk).
- **Use:** Situation: first meeting; age and job are asked early because they set speech levels. Register boundary: haeyo or hapnida with strangers; never banmal.
- **Pitfalls:** Giving name and nationality but not job or age, which Korean speakers use to set the speech level; using banmal with strangers.
- **Teach and prove:** Role play with an AI partner; mastery = four facts plus set phrases at the right level. Mastery profile F (see Mastery profiles).
- **Sources:** CEFR (shared id); ISC level 1 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `likes-and-dislikes`
- **Form:** Frames by label: object + 을/를 + 좋아하다 / 싫어하다 vs subject + 이/가 + 좋다 / 싫다.
- **Use:** Situation: small talk about food, music, hobbies. Register boundary: both in haeyo; 싫다 to someone's face is blunt.
- **Pitfalls:** 을/를 with 좋다 or 이/가 with 좋아하다 (all); 싫다 said bluntly to someone's face.
- **Teach and prove:** Survey tasks; mastery = correct particle for each verb. Mastery profile F (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `everyday-transactions`
- **Form:** Frames by label: noun + counter + 주세요; 얼마 questions; 네 / 아니요 short answers with 요.
- **Use:** Situation: café, convenience store, card payment, the cashier's set questions (bag, receipt, points). Register boundary: customers speak haeyo; staff speak hapnida and honorific forms, often hyper-polite (recognition).
- **Pitfalls:** Ordering without a counter or 주세요; answering a cashier's set question with banmal or silence.
- **Teach and prove:** Listen-and-respond simulation; mastery = complete a purchase. Mastery profile F (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `simple-online-posts`
- **Form:** Frames by label: past haeyo + liking verbs; reaction chunks.
- **Use:** Situation: a short post, a reaction, a sign-up form (family name first). Register boundary: haeyo to the public; chat abbreviations are A2.
- **Pitfalls:** Writing the family name last on forms (en, es, fr, pt-BR); chat abbreviations before A2.
- **Teach and prove:** Write a three-line post; mastery = understandable post with correct tense. Mastery profile F (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `relaying-simple-information`
- **Form:** Frames by label: noun + copula / 있어요 with numbers.
- **Use:** Situation: passing on a time, price or place from a sign or message. Register boundary: haeyo.
- **Pitfalls:** Reading numbers in the wrong system when relaying a time or price.
- **Teach and prove:** Sign-to-friend mediation items; mastery = accurate relay of one fact. Mastery profile F (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `greetings-politeness`
- **Form:** Frames by label: the 안녕하세요 family; different goodbye for the one leaving vs the one staying; the everyday welcome 어서 오세요 (haeyo with honorific -세요), heard on entering any shop.
- **Use:** Situation: greeting, thanks, apology, leave-taking, the shop welcome; bows. Register boundary: hapnida chunks for thanks and apology with strangers; banmal greetings recognised only.
- **Pitfalls:** One goodbye for both parties (all); 안녕 with strangers; translating "you're welcome" literally.
- **Teach and prove:** Scenario choice of goodbye; mastery = correct leaving/staying goodbye. Mastery profile F (see Mastery profiles).
- **Sources:** ISC level 1 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `speech-levels-overview`
- **Form:** Frames by label: haeyo (default), hapnida (formal, public), banmal (close or younger), shown on the speech-level card. Sohn describes six levels; the two middle ones, 하오체 and 하게체, survive in historical drama and with some older speakers and are recognised at C2 (`literary-grammar-recognition`). Okiri produces three [I].
- **Use:** Situation: every utterance chooses a level for the listener. Register boundary: learner produces haeyo; hears all three.
- **Pitfalls:** Treating haeyo as informal, or hapnida as rude; using banmal by default because it is heard most in dramas. Map contrast notes: en: English "you" and one verb form for everyone; English speakers overuse 당신 and 너; es: tú and usted map partly onto banmal and haeyo, but Korean marks respect in verb endings and words, not pronouns; pt-BR: você/o senhor map partly onto haeyo and honorifics; fr: tu/vous maps onto banmal against haeyo only partly.
- **Teach and prove:** Identify the level of a caption line; mastery = 90% level identification. Mastery profile F (see Mastery profiles).
- **Sources:** Sohn 1999 ch. 9 [I]; Yeon & Brown [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `hapnida-set-phrases`
- **Form:** Frames by label: fixed -ㅂ니다 chunks (감사합니다, 죄송합니다), not analysed until A2; the formal welcome 어서 오십시오 recognised (the everyday 어서 오세요 is haeyo-style and sits in `greetings-politeness`).
- **Use:** Situation: thanks, apologies, the formal shop welcome, announcements. Register boundary: usable with anyone as set phrases.
- **Pitfalls:** Analysing the chunks before A2 and inventing other -ㅂ니다 forms; confusing 어서 오십시오 and 어서 오세요.
- **Teach and prove:** Chunk recall in transactions; mastery = right chunk for the moment. Mastery profile F (see Mastery profiles).
- **Sources:** ISC level 1 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `address-terms-and-titles`
- **Form:** Frames by label: name + 씨 (peers and juniors in polite speech; not for seniors), title + 님, kinship terms for non-relatives (언니, 이모), 저기요 to get attention.
- **Use:** Situation: addressing people without "you". Register boundary: 씨 is wrong upward; 당신 and 너 avoided.
- **Pitfalls:** Using 당신 or 너 for "you" (en, es, fr, pt-BR); name + 씨 for a senior; first names alone for seniors. Map contrast notes: en: English "you" and one verb form for everyone; English speakers overuse 당신 and 너; hi: Hindi's three-level address and जी map partly onto Korean respect, but Korean marks respect on the verb.
- **Teach and prove:** Pick the address for a pictured person; mastery = no 씨 upward, no 당신. Mastery profile F (see Mastery profiles).
- **Sources:** Sohn 1999 [I]; ISC level 1 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

## A2

### `honorific-si`
- **Form:** -(으)시- after the stem; haeyo -(으)세요, past -(으)셨어요, hapnida -(으)십니다; 이시다 after nouns.
- **Use:** raises the subject (an elder, a customer, a stranger's family), not the listener; used even when the listener is the subject.
- **Pitfalls:** honouring oneself (all); omitting it for elders (en, es, fr: politeness is in pronouns there); heritage learners strong in family use, weak with strangers. Map contrast notes: en: English "you" and one verb form for everyone; English speakers overuse 당신 and 너; hi: Hindi's three-level address and जी map partly onto Korean respect, but Korean marks respect on the verb.
- **Teach and prove:** Contrast cards "who is the subject"; mastery = -시- for elder subjects and never for self across 15 items. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2 [I]; Sohn 1999 ch. 9 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `honorific-vocabulary`
- **Form:** suppletive verbs (드시다, 계시다, 주무시다, 돌아가시다) and nouns (연세, 댁, 성함, 진지); particles 께서 (subject), 께 (to), 께서는.
- **Use:** obligatory with elders in family and service talk; 께서 mostly formal.
- **Pitfalls:** 있으시다 vs 계시다 confusion (있으시다 for possessions, 계시다 for presence); 드시다 on oneself.
- **Teach and prove:** Paired plain/honorific cards; mastery = choose the honorific word for an elder subject. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `hapnida-style`
- **Form:** -(스)ㅂ니다, -(스)ㅂ니까, past -았/었습니다; imperative -(으)십시오 and hortative -(으)ㅂ시다 (recognised); said nasalised ([-ㅁ니다]), shown with the pronunciation spelling on the card (`nasalisation-assimilation` is a teaching link, not a prerequisite).
- **Use:** news, announcements, presentations, military and service scripts; men in formal settings use it more in speech [I].
- **Pitfalls:** using it in every sentence and sounding cold (all); -습니다 vs -ㅂ니다 allomorph; hi and pt-BR learners transfer a single formal "you" form and add 당신 (avoid).
- **Teach and prove:** Convert haeyo to hapnida for a presentation. Mastery = correct -습니다/-ㅂ니다 allomorph in recall and production on two days, and the spoken form [-ㅁ니다] recognised in listening. Pronunciation is not part of mastery until audio scoring exists. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `long-negation-ji-anta`
- **Form:** -지 않다, -지 못하다, -지 마세요 / -지 마십시오; also -지 말고.
- **Use:** written and formal negation; long forms are needed with long 하다 verbs in writing; -지 말다 for prohibitions.
- **Pitfalls:** 안 with imperatives (all); writing short negation in formal essays.
- **Teach and prove:** Register-switch tasks; mastery = prohibition with -지 마세요 and long negation in formal writing. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `irregular-b-and-d`
- **Form:** ㅂ → 우 (고마워요-type), ㅂ → 오 for 돕다 and 곱다; ㄷ → ㄹ before vowels for 듣다, 걷다, 묻다 (ask).
- **Use:** frequent adjectives (hot, cold, difficult, easy) and listening verbs.
- **Pitfalls:** regularising (all); applying the rule to regular stems (입다, 받다, 닫다).
- **Teach and prove:** Irregular flag on vocabulary entries; mastery = correct forms for the 15 commonest irregulars and no overgeneralisation. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `irregular-eu-reu-and-l`
- **Form:** ㅡ drops before 아/어; 르 → ㄹㄹ; ㄹ drops before ㄴ, ㅂ, ㅅ and does not take 으.
- **Use:** very frequent stems (바쁘다, 모르다, 살다, 만들다).
- **Pitfalls:** 살으세요-type forms (all); 몰라요 mis-segmented in tap-to-learn (engine note).
- **Teach and prove:** Rule reveal then drills; mastery = correct forms for 20 common stems. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `progressive-go-itda`
- **Form:** -고 있다; honorific -고 계시다.
- **Use:** action in progress; also a worn state for wearing verbs (입고 있다-type, ambiguous with progressive). Korean uses plain present for much of what English puts in progressive.
- **Pitfalls:** overuse for every English -ing (en); confusion with resultative -아/어 있다 (B1).
- **Teach and prove:** Picture description; mastery = appropriate use, not mapped from English. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `reason-sequence-aseo`
- **Form:** -아서/-어서/해서; no tense marker before it.
- **Use:** reason (not with commands or suggestions) and tightly linked sequence (go and then, sit and then).
- **Pitfalls:** past tense before -아서 (all); using it with imperatives.
- **Teach and prove:** Contrast with -고; mastery = no tense before -아서 and no imperative after it. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `but-jiman`
- **Form:** -지만, tense allowed before it; spoken 근데 / 그런데 between sentences.
- **Use:** contrast; also softening before a request.
- **Pitfalls:** using 그렇지만 mid-clause; overuse in speech where 는데 is natural (B1).
- **Teach and prove:** Opinion pairs; mastery = correct attachment and tense. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `if-eumyeon`
- **Form:** -(으)면; with past -았/었으면 for hypotheticals (B2).
- **Use:** real conditions, habitual "whenever".
- **Pitfalls:** 으 insertion with ㄹ stems; using 때 for if.
- **Teach and prove:** Advice tasks; mastery = correct form across stem types. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `purpose-eureo`
- **Form:** -(으)러 + 가다 / 오다 / 다니다.
- **Use:** going somewhere to do something; only with motion verbs.
- **Pitfalls:** using it with non-motion verbs (all; that is -(으)려고, B1).
- **Teach and prove:** Errand planning; mastery = correct motion-verb restriction. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `try-and-experience-a-boda`
- **Form:** -아/어 보다; past -아/어 봤어요; imperative -아/어 보세요.
- **Use:** try; with past, "have tried / have done before" overlaps `experience-eun-jeogi-itda`.
- **Pitfalls:** reading 보다 as "see" (all); 보다 with 보다 (보아 보다 contracted).
- **Teach and prove:** Recommendation tasks; mastery = suggestions with -아/어 보세요. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `doing-for-a-juda`
- **Form:** -아/어 주다; requests -아/어 주세요; honorific -아/어 드리다 (B1 humble).
- **Use:** benefactive; the polite way to ask for an action.
- **Pitfalls:** 주세요 without -아/어 (all); 주다 for actions done for elders (should be 드리다).
- **Teach and prove:** Request scenarios; mastery = action requests with -아/어 주세요. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `obligation-aya-hada`
- **Form:** -아/어야 하다 / 되다; spoken -아/어야 돼요.
- **Use:** must, have to; both auxiliaries are spoken, and -아/어야 돼요 is more casual and more frequent in conversation [I].
- **Pitfalls:** using only one auxiliary (fine, but learners should recognise both); negative "don't have to" formed wrongly (see `permission-and-prohibition`); es and fr learners map tener que / il faut to 하다 only.
- **Teach and prove:** Rules and schedules; mastery = obligation with either auxiliary. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `permission-and-prohibition`
- **Form:** -아/어도 되다 (may), -(으)면 안 되다 (must not), 안 -아/어도 되다 / -지 않아도 되다 (need not).
- **Use:** asking and giving permission; prohibition signs; not-having-to.
- **Pitfalls:** negating -아/어야 하다 for "don't have to" (en, es, fr, pt-BR: it means "must not do", not "need not") [I].
- **Teach and prove:** Sign reading and permission requests; mastery = three-way distinction correct. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `suggestions-eulkkayo-eupsida`
- **Form:** -(으)ㄹ까요 (shall we / shall I), haeyo -아/어요 as let's, -(으)ㅂ시다 (formal, avoid to seniors), banmal -자 (recognition).
- **Use:** proposing, offering, asking opinion.
- **Pitfalls:** -(으)ㅂ시다 to a teacher or boss (all); -(으)ㄹ까요 as a plain future.
- **Teach and prove:** Plan-making with a friend and with a senior; mastery = level-appropriate suggestion forms. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `sentence-endings-neyo-jiyo`
- **Form:** -네요; -지요, spoken -죠; question -죠 with rising tone.
- **Use:** -네요 reacts to something just noticed; -죠 seeks or presumes agreement, also softens answers.
- **Pitfalls:** -네요 about one's own long-known facts (all); -죠 heard as a question when it is a confirmation.
- **Teach and prove:** Reaction tasks to pictures; mastery = -네요 for fresh perception only. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2 [I]; spoken frequency (judgement); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `promise-eulgeyo`
- **Form:** -(으)ㄹ게요, said with tensing [-ㄹ께요]; first person only.
- **Use:** promising or announcing an action that takes the listener into account, vs -(으)ㄹ 거예요 for plain plans.
- **Pitfalls:** writing 께 (spelling note); using it for third persons or questions (all).
- **Teach and prove:** Contrast pairs in role play; mastery = correct choice in 8 of 10 scenarios. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `relative-clauses-neun-eun-eul`
- **Form:** verb -는 (present), -(으)ㄴ (past), -(으)ㄹ (future/unrealised); adjective -(으)ㄴ; past-habitual -던 (B1).
- **Use:** all modification precedes the noun; no relative pronoun; gaps are subject, object or adverbial.
- **Pitfalls:** clause after the noun (en, es, fr, pt-BR, hi); tense of the relative confused (all); zh-Hans speakers transfer the prenominal order. Map contrast notes: en: verb-final order and relative clauses before the noun reverse English order; zh-Hans: Mandarin relatives also precede the noun (positive transfer); Mandarin is verb-medial.
- **Teach and prove:** Tile building of noun phrases; mastery = correct tense marker in 10 relatives. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `nominalisers-gi-geot`
- **Form:** -는 것 (spoken 거, 게, 걸), -기; frames with -기 (hobbies, difficulty, before, decide).
- **Use:** turning clauses into nouns; -는 것 for facts and actions as objects, -기 in fixed frames.
- **Pitfalls:** -기 where -는 것 is needed and vice versa; dictionary form used as a noun (all).
- **Teach and prove:** Hobby and opinion statements; mastery = correct nominaliser in the taught frames. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `comparison-boda-deo`
- **Form:** 보다 (더), 제일 / 가장; 덜 for less.
- **Use:** comparative and superlative; 더 often omitted when 보다 is present.
- **Pitfalls:** word order (보다 after the standard noun); 더 doubled.
- **Teach and prove:** Compare two products; mastery = correct 보다 placement. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `time-clauses-ttae-jeon-hu`
- **Form:** -(으)ㄹ 때, -기 전에, -(으)ㄴ 후에 / 다음에 / 뒤에; noun + 때 / 전에 / 후에.
- **Use:** ordering events; -(으)ㄹ 때 is used for past events too.
- **Pitfalls:** past tense before -기 전에 (all); -았을 때 vs -(으)ㄹ 때 nuance (later).
- **Teach and prove:** Daily-routine timeline; mastery = correct non-finite form before each time noun. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `particles-buteo-kkaji-ege-euro`
- **Form:** 부터, 까지, 에서 … 까지; 에게 (written), 한테 (spoken), 께 (honorific); (으)로 with ㄹ-final nouns taking 로.
- **Use:** start, end, recipient, means, direction, choice, change into.
- **Pitfalls:** 에 for recipients (all); 으로 after ㄹ (all). Map contrast notes: hi: both languages are verb-final with postpositions (strong positive transfer).
- **Teach and prove:** Transport and gift tasks; mastery = recipient and means particles correct. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `experience-eun-jeogi-itda`
- **Form:** -(으)ㄴ 적이 있다 / 없다; often with -아/어 보다.
- **Use:** life experience; not for routine actions.
- **Pitfalls:** used for recent single events (en present perfect transfer).
- **Teach and prove:** "have you ever" interviews; mastery = correct form and scope. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `conjecture-and-intent-gess`
- **Form:** pre-final -겠-; in set phrases of service and response (I see / I understand / I don't know, all with -겠-); hapnida -겠습니다.
- **Use:** speaker's intention (formal), conjecture from evidence (it must be…), softening (I don't know with -겠-), and announcements.
- **Pitfalls:** treating -겠- as a plain future (all; overlaps -(으)ㄹ 거예요 only partly); using it for third-person intention.
- **Teach and prove:** The set phrases as chunks first, then conjecture reactions to pictures; mastery = conjecture and set-phrase use in role play. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2 [I]; Sohn 1999 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `indefinites-and-negative-polarity`
- **Form:** 뭐, 누구, 어디, 언제 as indefinites (often with -(이)나 / -든지 later); 아무도, 아무것도, 아무 데도 + negative; 밖에 + negative; 전혀, 별로, 절대 + negative.
- **Use:** "nobody / nothing / only / not at all"; question words double as "something / somewhere" by intonation.
- **Pitfalls:** 밖에 with a positive verb (all); 만 where 밖에 + negative is natural; misreading an indefinite as a question (en, es, fr).
- **Teach and prove:** Listening pairs with intonation; mastery = correct negative agreement in 10 items. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `equality-mankeum-cheoreom`
- **Form:** 만큼 (as much as), 처럼 / 같이 (like), noun + 와/과 같다, 비슷하다.
- **Use:** equality and resemblance; 같이 also means together (homograph, context).
- **Pitfalls:** 같이 read as together where it means like; 만큼 with the wrong noun.
- **Teach and prove:** Describe resemblances; mastery = correct particle choice. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `counters-ordinals-and-quantifiers`
- **Form:** counters 마리, 권, 장, 대, 번, 층, 벌, 켤레; Sino-Korean with 원, 분, 층, 년, 번 (number); ordinals 첫째 / 둘째 and -번째; quantifiers 다, 모두, 여러, 몇, 많이, 조금.
- **Use:** extends A1 counting; 번 is native for times and Sino-Korean for numbers (bus, line).
- **Pitfalls:** wrong system with 번 and 층 (all); quantifier placement before the noun vs after (both occur).
- **Teach and prove:** Shopping and building tasks; mastery = correct system and counter for 15 items. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `directional-compound-verbs`
- **Form:** stem + -아/어 + 가다 / 오다 lexicalised (in, out, up, down, back, over); written as one word.
- **Use:** direction and deixis; 가다 away from the speaker, 오다 toward.
- **Pitfalls:** 가다 vs 오다 chosen by English come/go (en, es); spaced writing (spelling note).
- **Teach and prove:** Map and building tasks with a fixed speaker position; mastery = correct deixis. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `duration-dongan-eunji`
- **Form:** noun + 동안, -는 동안; -(으)ㄴ 지 + time + 되다 / 넘다; time + 만에; 마다, 번.
- **Use:** for how long, since when, after a gap, how often.
- **Pitfalls:** -(으)ㄴ 지 with present -는 (all); 동안 for time since (en for/since).
- **Teach and prove:** Life-timeline questions; mastery = since vs for distinction. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `alternatives-geona-ina`
- **Form:** -거나 (clauses), (이)나 (nouns; also approximately / as many as), 아니면 between sentences, 또는 written.
- **Use:** offering choices; (이)나 also means "or something" (softener) and "as many as".
- **Pitfalls:** 하고 for "or" (all); (이)나's amount sense missed.
- **Teach and prove:** Weekend plans; mastery = clause vs noun "or" correct. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `know-how-eul-jul-alda`
- **Form:** -(으)ㄹ 줄 알다 / 모르다.
- **Use:** learned skills (languages, driving, cooking); -(으)ㄹ 수 있다 is the broader possibility.
- **Pitfalls:** the skill sense vs the belief sense -는 줄 알다 (B1) confused later; spacing.
- **Teach and prove:** Skill surveys; mastery = skill frame used for learned abilities. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `adverbs-ge-and-hi`
- **Form:** adjective stem + -게; lexical -이 / -히 adverbs; irregular adverbs as words.
- **Use:** manner adverbs; -게 also for result with verbs like 만들다, 하다 (B1 `purpose-dorok-and-ge`).
- **Pitfalls:** adjective form used as adverb (all); -게 vs -히 choice (learn as words).
- **Teach and prove:** Describe how someone does something; mastery = -게 adverbs from 15 adjectives. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `preference-eullaeyo`
- **Form:** -(으)ㄹ래요 (first person statement, second person question); banmal -(으)ㄹ래 (recognition).
- **Use:** feel like / want to (spontaneous choice); offers and invitations among equals.
- **Pitfalls:** asking a senior with it (sounds too direct; -(으)실래요 is softer); third-person use (all).
- **Teach and prove:** Menu-choice dialogues; mastery = person restriction and senior softening. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2 [I]; spoken frequency (judgement); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `plural-deul`
- **Form:** -들 after nouns and pronouns (우리들, 저희들); spreads to adverbs and verbs in speech (recognition).
- **Use:** optional; used for people and when plurality matters; numbers and counters make it unnecessary.
- **Pitfalls:** adding -들 to every plural (en, es, fr, pt-BR, hi); zh-Hans transfer of 们 is close.
- **Teach and prove:** Recognition of number-neutral nouns; mastery = no -들 with numerals and counters. Mastery profile G (see Mastery profiles).
- **Sources:** Sohn 1999 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `reason-gi-ttaemune`
- **Form:** N 때문에 after a noun; -기 때문에 after a predicate stem (past -았/었기 때문에); sentence-final -기 때문이다 in writing.
- **Use:** stating a cause, neutral to formal, frequent in explanations, news and essays; it cannot be followed by a command or suggestion (as with -아서), and N 때문에 often implies a bad cause, where 덕분에 is used for a good one.
- **Pitfalls:** -기 때문에 + imperative (all); N 때문에 on a predicate without -기 (en, es "because of" vs "because"); 때문에 for a good cause where 덕분에 is natural (all); hi learners map क्योंकि to a clause-initial word and forget the -기.
- **Teach and prove:** Contrast cards against -아서 and -(으)니까; mastery = noun vs clause form correct and no command after it, recall and one productive explanation. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `just-need-to-eumyeon-doeda`
- **Form:** -(으)면 되다 (spoken -(으)면 돼요); question 어떻게 하면 돼요; negative counterpart -(으)면 안 되다 sits in `permission-and-prohibition`.
- **Use:** "you just have to / all it takes is", giving and asking simple instructions (where to go, what to press); much softer than -아/어야 하다.
- **Pitfalls:** -아/어야 해요 for every instruction (all; sounds stricter than meant); 되다 spelled 되요 (spelling note); es and pt-BR learners map basta con / é só onto -기만 하면 and over-complicate.
- **Teach and prove:** Directions and app-instruction tasks; mastery = recall the frame and give one instruction with it in a scenario. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `shopping-money-vocab`
- **Form:** prices, discounts (할인, 1+1), card, transfer, sizes, exchange and refund. Each entry carries: lemma, origin (many loans), counter.
- **Use:** Situations of the map row: Prices, discounts, card and transfer payment, sizes and refunds.
- **Pitfalls:** Using English-style loans for shop words Korean expresses differently (1+1, 할인); misreading 만 in prices.
- **Teach and prove:** Size and band: ~60 lemmas, A2 band (1,001–2,000) with survival words pinned. Shopping app tasks; mastery = complete an exchange request. Mastery profile V (see Mastery profiles).
- **Sources:** CEFR (shared id); ISC level 2 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `travel-transport-vocab`
- **Form:** subway lines, transfers, buses, taxis, the transit card, exits. Each entry carries: lemma, Sino-Korean roots, sign images.
- **Use:** Situations of the map row: Subway lines and transfers, buses, taxis, the transit card and directions by exit number.
- **Pitfalls:** 타다 with 을/를 vs 에 slips; using 내리다 and 갈아타다 interchangeably; exit numbers read with native numbers.
- **Teach and prove:** Size and band: ~60 lemmas. Route planning from a map; mastery = follow an announcement. Mastery profile V (see Mastery profiles).
- **Sources:** CEFR (shared id); ISC level 2 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `health-vocab`
- **Form:** symptoms, clinic and pharmacy words, 아프다 frames. Each entry carries: lemma, honorific forms used by staff (recognition).
- **Use:** Situations of the map row: Symptoms, the pharmacy and the clinic; where it hurts with 아프다.
- **Pitfalls:** Building "have a pain" frames (fr avoir mal à, pt-BR estar com dor de) instead of the body part + 이/가 as the subject of 아프다 (es and en transfer well) [I]; taking medicine with 마시다 where Korean says 약을 먹다 (en, fr, es, pt-BR).
- **Teach and prove:** Size and band: ~50 lemmas. Pharmacy role play; mastery = describe two symptoms. Mastery profile V (see Mastery profiles).
- **Sources:** CEFR (shared id); ISC level 2 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `daily-routine-vocab`
- **Form:** getting up, commuting, meals, work, sleep. Each entry carries: lemma, transitivity, 하다-verb flag.
- **Use:** Situations of the map row: Getting up, commuting, meals, work and sleep.
- **Pitfalls:** Translating "take a shower" or "have breakfast" word for word instead of the Korean collocation (샤워하다, 아침을 먹다).
- **Teach and prove:** Size and band: ~50 lemmas. Routine narration; mastery = describe a day. Mastery profile V (see Mastery profiles).
- **Sources:** CEFR (shared id); ISC level 2 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `leisure-sports-vocab`
- **Form:** hobbies, sports, hiking, karaoke rooms (노래방), PC rooms. Each entry carries: lemma, the verb each activity takes (하다, 치다, 타다).
- **Use:** Situations of the map row: Hobbies, baseball and football, hiking, karaoke rooms and PC rooms.
- **Pitfalls:** Using 하다 for every sport where some take 치다 or 타다; mapping loans directly.
- **Teach and prove:** Size and band: ~60 lemmas. Hobby interviews; mastery = correct activity verb. Mastery profile V (see Mastery profiles).
- **Sources:** CEFR (shared id); ISC level 2 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `describing-people`
- **Form:** appearance and character; -게 생기다 recognised. Each entry carries: lemma, sensitivity flag (appearance comments are common in Korean talk but flagged for learners) *(judgement)*.
- **Use:** Situations of the map row: Appearance and character, with -게 생기다 recognised.
- **Pitfalls:** Describing appearance with 이에요 + adjective instead of the adjective predicate; missing that -게 생기다 describes looks.
- **Teach and prove:** Size and band: ~50 lemmas. Describe a photo; mastery = five descriptors. Mastery profile V (see Mastery profiles).
- **Sources:** CEFR (shared id); ISC level 2 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `feelings-vocab`
- **Form:** emotion adjectives and -아/어하다 for others' feelings. Each entry carries: lemma, the -아/어하다 form, person restriction.
- **Use:** Situations of the map row: Emotion adjectives and the -아/어하다 form for other people's feelings.
- **Pitfalls:** Stating another person's feelings with the bare emotion adjective instead of -아/어하다 (all); first-person restriction not noticed.
- **Teach and prove:** Size and band: ~40 lemmas. Reaction cards; mastery = third-person feelings with -아/어하다. Mastery profile V (see Mastery profiles).
- **Sources:** CEFR (shared id); ISC level 2 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `nature-and-animals-vocab`
- **Form:** mountains, sea, rivers, seasons, animals (counter 마리). Each entry carries: lemma, counter.
- **Use:** Situations of the map row: Mountains, sea, seasons and common animals.
- **Pitfalls:** Counting animals with 개 or 명 instead of 마리.
- **Teach and prove:** Size and band: ~50 lemmas. Picture tasks; mastery = recall 30 items. Mastery profile V (see Mastery profiles).
- **Sources:** CEFR (shared id); ISC level 2 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `loanwords-and-konglish`
- **Form:** English loans in Hangul and Korean-made English; sound adaptation (epenthetic ㅡ, f → ㅍ, final -t → 트). Each entry carries: lemma, source word, loan-orthography spelling, accepted non-standard spellings.
- **Use:** Situations of the map row: English loanwords respelled in Hangul and Korean-made English words, with how their sounds change.
- **Pitfalls:** Pronouncing loans as in English instead of with Korean syllable structure (epenthetic ㅡ, ㅍ for f); trusting Konglish meanings (en). Map contrast notes: en: many English loans with shifted meaning or sound.
- **Teach and prove:** Size and band: loans are ranked like any lemma; a "loan" tag lets the feed prioritise them early. Decode loans on menus and signs; mastery = recognise 50 loans by sound. Mastery profile V (see Mastery profiles).
- **Sources:** Loanword orthography (외래어 표기법) [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `holidays-and-customs-vocab`
- **Form:** 설날, 추석 and their foods and rituals (세배, 차례, 성묘), birthdays, 돌, lunar vs solar dates (음력, 양력). Each entry carries: lemma, short culture note, the holiday it belongs to.
- **Use:** Situations of the map row: The lunar holidays 설날 and 추석 with their foods and rituals, birthdays and the first birthday 돌, and the words for lunar and solar dates.
- **Pitfalls:** Mixing up 설날 and 추석 customs; treating lunar dates as solar.
- **Teach and prove:** Size and band: ~40 lemmas; many outside the top 2,000 but taught for culture *(judgement)*. Holiday feed items around the calendar; mastery = explain one holiday's customs. Mastery profile V (see Mastery profiles).
- **Sources:** ISC level 2 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `script-double-batchim`
- **Form:** two-letter finals (ㄳ ㄵ ㄶ ㄺ ㄻ ㄼ ㄽ ㄾ ㄿ ㅀ ㅄ): one said before a consonant, both before a vowel. Minimal-pair families: the same stem before a consonant vs a vowel ending.
- **Use:** Two-letter finals in frequent words: which letter is said before a consonant, and both before a vowel. Scoring today: reading recognition; pronunciation spelling.
- **Pitfalls:** Saying both consonants of a two-letter final before a consonant; picking the wrong one of the pair.
- **Teach and prove:** The frequent ones only (없, 읽, 많, 앉, 괜찮; 있 has the doubled letter ㅆ, not a two-letter final, and is taught beside them); mastery = read 15 frequent forms correctly. Mastery profile S (see Mastery profiles); details in `phonology/ko.md` (Concept notes) where the concept has an entry there.
- **Sources:** Standard pronunciation rules ch. 4 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `nasalisation-assimilation`
- **Form:** stop finals before ㄴ/ㅁ become ㅇ/ㄴ/ㅁ. Minimal-pair families: -ㅂ니다 forms; compounds with stop + nasal.
- **Use:** A stop before a nasal becomes a nasal: the rule behind the formal ending and many common words. Scoring today: transcript cannot see it; audio later; recognition by listening–reading match.
- **Pitfalls:** Reading stop finals before ㄴ/ㅁ as written (all); not recognising the nasalised word in listening.
- **Teach and prove:** `reveal` card; mastery = predict the pronunciation spelling (≥ 90% over 10 items on two days). It is a teaching link for `hapnida-style`, not its prerequisite. Mastery profile P (see Mastery profiles); details in `phonology/ko.md` (Concept notes) where the concept has an entry there.
- **Sources:** Standard pronunciation rules ch. 5 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `tensification`
- **Form:** lax → tense after stop finals, after the ㄹ of -(으)ㄹ forms, and in compounds; in a compound the spelling often shows it with 사이시옷, the interfix ㅅ written under the first part when it ends in a vowel (the 바닷가 and 햇빛 type) [I]. Minimal-pair families: stop-final + lax initial; -(으)ㄹ + lax initial; compounds with and without 사이시옷.
- **Use:** A plain consonant becomes tense after a stop final, after the ㄹ of the future and relative endings, and in compounds, where the spelling often shows it with 사이시옷. Scoring today: audio later.
- **Pitfalls:** Leaving lax consonants lax after stop finals or after -(으)ㄹ; missing the 사이시옷 cue in compounds.
- **Teach and prove:** Listening–spelling match, with 사이시옷 taught as the spelling cue; mastery = recognition (≥ 90% on two days); reading aloud waits for audio scoring. A missing or extra 사이시옷 in typed answers is a spelling note, not an error. Mastery profile P (see Mastery profiles); details in `phonology/ko.md` (Concept notes) where the concept has an entry there.
- **Sources:** Standard pronunciation rules ch. 6 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `h-aspiration-and-weakening`
- **Form:** ㅎ + lax → aspirate; ㅎ between voiced sounds weak or silent. Minimal-pair families: ㅎ-final stems + endings; 못 + ㅎ verbs.
- **Use:** ㅎ next to a plain stop makes it aspirated; ㅎ between voiced sounds weakens or disappears in normal speech. Scoring today: audio later.
- **Pitfalls:** Pronouncing ㅎ fully between voiced sounds; not aspirating the neighbour of ㅎ.
- **Teach and prove:** `reveal` card; mastery = read 좋다-type forms correctly. Mastery profile P (see Mastery profiles); details in `phonology/ko.md` (Concept notes) where the concept has an entry there.
- **Sources:** Standard pronunciation rules ch. 5 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `phrase-intonation-ko`
- **Form:** accentual phrases with a rising pattern (initial pitch depends on the first consonant in Seoul speech); boundary tones on endings [I]. Minimal-pair families: phrasing that changes attachment (where the break falls).
- **Use:** No lexical stress: Seoul speech groups words into short phrases with a rising pitch pattern; a final ending carries the sentence melody. Scoring today: audio later; not transcript-scorable.
- **Pitfalls:** Putting English-style word stress on Korean words (en, es, pt-BR); a falling contour on every phrase. Map contrast notes: fr: both languages lack lexical stress; French phrase-final rises partly resemble Korean phrasing (some positive transfer).
- **Teach and prove:** Shadowing; outside level-up. Mastery (recognition, achievable today) = hear-and-pick where the phrase break falls, ≥ 90% over 10 items on two days. Mastery profile P (see Mastery profiles); details in `phonology/ko.md` (Concept notes) where the concept has an entry there.
- **Sources:** Jun 1993/2005 on Seoul Korean intonation [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `everyday-connectors`
- **Form:** Frames by label: 그리고, 그래서, 그런데 (근데), 그러면 (그럼), 그래도.
- **Use:** Situation: linking sentences in speech and messages. Register boundary: spoken contractions in casual speech; full forms in writing.
- **Pitfalls:** Spoken contractions (근데, 그럼) in formal writing; 그리고 used to join clauses where a connective ending is expected.
- **Teach and prove:** Sentence-linking tasks; mastery = five connectors used appropriately. Mastery profile F (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `invitations-and-arrangements`
- **Form:** Frames by label: -(으)ㄹ까요, -(으)ㄹ래요, time clauses; declining with reason + -아서 and an apology rather than a bare no.
- **Use:** Situation: inviting, fixing a time, declining indirectly. Register boundary: with seniors use -(으)실래요 / honorifics.
- **Pitfalls:** A bare "no" to an invitation; -(으)ㄹ래요 to a senior without honorifics.
- **Teach and prove:** Chat-based scheduling; mastery = arrange and decline politely. Mastery profile F (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `online-transactions`
- **Form:** Frames by label: request memos to riders, order notes, form fields.
- **Use:** Situation: delivery apps, online orders, identity verification (본인인증). Register boundary: haeyo in memos; hapnida in app text (recognition).
- **Pitfalls:** Banmal in rider memos; reading app hapnida text as a request for hapnida in reply.
- **Teach and prove:** App screenshot tasks; mastery = complete an order with a delivery note. Mastery profile F (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `relaying-the-main-point`
- **Form:** Frames by label: key noun + time/place + 해요 / 있어요.
- **Use:** Situation: pass on a short notice or announcement. Register boundary: haeyo.
- **Pitfalls:** Leaving out the time or place unit; mixed number systems in the relayed notice.
- **Teach and prove:** Mediation items; mastery = main point correct. Mastery profile F (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `group-task-language`
- **Form:** Frames by label: -(으)ㄹ까요, 어때요, 좋아요, 그럼.
- **Use:** Situation: small-group planning. Register boundary: haeyo among peers; honorifics to seniors.
- **Pitfalls:** Using -(으)ㄹ까요 with seniors without -(으)실까요; bare imperatives to peers.
- **Teach and prove:** Group simulation; mastery = suggest and agree. Mastery profile F (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `polite-requests`
- **Form:** Frames by label: 혹시 + -아/어 주시겠어요 / 주실 수 있어요, 좀 as softener.
- **Use:** Situation: asking favours of strangers and seniors. Register boundary: -아/어 주세요 is fine with staff; seniors need the longer forms.
- **Pitfalls:** 주세요 to a senior where 주시겠어요 is expected; leaving out softeners (혹시, 좀).
- **Teach and prove:** Request scenarios by listener; mastery = softened request to a senior. Mastery profile F (see Mastery profiles).
- **Sources:** CEFR (shared id); ISC level 2 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `informal-messages`
- **Form:** Frames by label: ㅋㅋ, ㅎㅎ, consonant abbreviations, 넹 / 네넹, emoticons; haeyo to non-friends.
- **Use:** Situation: messenger chats. Register boundary: abbreviations only with close contacts; never to seniors.
- **Pitfalls:** Consonant abbreviations (ㅋㅋ, ㅇㅋ) with seniors or strangers; reading 넹-type spellings as errors.
- **Teach and prove:** Reply-to-chat tasks; mastery = register-appropriate reply. Mastery profile F (see Mastery profiles).
- **Sources:** CEFR (shared id); real chat (judgement); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `banmal-recognition`
- **Form:** Frames by label: -아/어 endings, -(이)야, -니 / -냐, -자, 너 / 나 / 내가 / 니가.
- **Use:** Situation: dramas, variety shows, songs. Register boundary: understood, not produced until B1.
- **Pitfalls:** Taking banmal in dramas as the default and producing it before B1.
- **Teach and prove:** Convert-to-haeyo recognition; mastery = identify banmal lines and their meaning. Mastery profile R (see Mastery profiles).
- **Sources:** Sohn 1999 ch. 9 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

## B1

### `topic-vs-subject-contrast`
- **Form:** 은/는 vs 이/가; 이/가 inside subordinate and relative clauses; 은/는 for contrast; question words and their answers with 이/가.
- **Use:** given/contrastive vs new/exhaustive information; the most persistent particle problem at every level.
- **Pitfalls:** 은/는 in subordinate clauses (all); 은/는 on answers to 누가 questions; zh-Hans and ja-aware learners do better. Map contrast notes: en: no equivalent; the most persistent error at every level.
- **Teach and prove:** Discourse-level items (which particle fits the second mention); mastery = 80% on mixed discourse items, accepted as ongoing. Mastery profile G (see Mastery profiles).
- **Sources:** Sohn 1999 [I]; ISC level 3 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `reported-speech`
- **Form:** declaratives -다고 after adjectives, 있다/없다 and the past, -ㄴ/는다고 after action verbs in the present (-ㄴ다고 after a vowel, -는다고 after a consonant), -(이)라고 after nouns; questions -(으)냐고 (formal -느냐고); suggestions -자고; commands -(으)라고, with 달라고 (give me) and 주라고 (give them); contracted -대요, -ㄴ/는대요, -(이)래요, -냬요, -재요, -래요. The plain present -ㄴ/는다 is built here and in `plain-written-style`.
- **Use:** reporting statements, questions, suggestions, commands; contracted forms dominate speech; also hearsay ("they say").
- **Pitfalls:** quoting with the original ending (all); *가다고-type forms on action verbs (all); 주라고 vs 달라고 confusion; -래요 vs -대요 (command vs statement); en, es, fr and pt-BR learners shift tense and person as in their own reported speech, which Korean does not do for tense.
- **Teach and prove:** Relay tasks from audio; mastery = correct reported form for four sentence types, including action verbs and nouns. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 3 [I]; spoken frequency (judgement); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `background-neunde`
- **Form:** -는데 (verbs, 있다), -(으)ㄴ데 (adjectives), past -았/었는데; sentence-final -는데요.
- **Use:** background before a request or question, contrast, hesitant or soft endings (on the phone, in service).
- **Pitfalls:** wrong allomorph by predicate type (all); overuse as "but" in writing; en and fr learners read it as a plain "but" and miss the softening; zh-Hans learners map it to 但是 and drop the background use.
- **Teach and prove:** Request scenarios needing background; mastery = correct allomorph and a soft -는데요 ending. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 3 [I]; spoken frequency (judgement); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `reason-eunikka`
- **Form:** -(으)니까 (spoken 니깐), tense allowed before it; also discovery "when I did …".
- **Use:** reason with commands and suggestions; sounds more speaker-centred than -아서.
- **Pitfalls:** -(으)니까 in thanks and apologies (sounds like an excuse); -아서 with imperatives.
- **Teach and prove:** Contrast set; mastery = right connective in 10 scenarios. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2 [I]; placed at B1 to limit A2 size *(judgement)*; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `conjecture-geot-gatda`
- **Form:** -는 / -(으)ㄴ / -(으)ㄹ 것 같다; noun 같다.
- **Use:** guess and soften opinion; natives use it even for their own feelings.
- **Pitfalls:** tense choice in the modifier (all); overuse noted by teachers but natural in speech.
- **Teach and prove:** Guess-from-picture tasks; mastery = correct modifier by time reference. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2 [I]; placed at B1 to limit A2 size *(judgement)*; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `intention-euryeogo`
- **Form:** -(으)려고 (purpose with any verb), -(으)려고 하다 (intend), spoken -(으)ㄹ려고 (spelling note).
- **Use:** intention and purpose, not limited to motion verbs.
- **Pitfalls:** -(으)러 with non-motion verbs; imperatives after -(으)려고.
- **Teach and prove:** Plan explanations; mastery = -(으)러 vs -(으)려고 choice. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2 [I]; placed at B1 to limit A2 size *(judgement)*; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `while-eumyeonseo`
- **Form:** -(으)면서; same subject.
- **Use:** simultaneous actions; also concessive "while / although" (later).
- **Pitfalls:** different subjects (use -는 동안).
- **Teach and prove:** Describe a scene; mastery = same-subject restriction. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2 [I]; placed at B1 to limit A2 size *(judgement)*; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `even-if-ado`
- **Form:** -아/어도; 아무리 … -아/어도.
- **Use:** concession, even if.
- **Pitfalls:** mixing with -아/어도 되다 permission.
- **Teach and prove:** Advice with concession; mastery = concessive use apart from permission. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2 [I]; placed at B1 to limit A2 size *(judgement)*; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `decide-and-become-ge-doeda`
- **Form:** -기로 하다 (decide), -게 되다 (come to, end up).
- **Use:** decisions and outcomes not fully under one's control; -게 되다 softens announcements of change.
- **Pitfalls:** -게 되다 read as passive (en); 하기로 해요 vs 했어요 tense.
- **Teach and prove:** Life-change narration; mastery = both frames in a narrative. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2 [I]; placed at B1 to limit A2 size *(judgement)*; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `change-of-state-ajida`
- **Form:** adjective stem + -아/어지다.
- **Use:** becoming (colder, better); with verbs it forms passives (B2).
- **Pitfalls:** -게 되다 vs -아/어지다 with adjectives; 되다 used with adjectives (all).
- **Teach and prove:** Before/after pictures; mastery = change of state with 15 adjectives. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2 [I]; placed at B1 to limit A2 size *(judgement)*; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `spoken-endings-geodeun-janayo`
- **Form:** -거든요 (explaining, new info to the listener), -잖아요 (shared knowledge).
- **Use:** extremely frequent in conversation; -잖아요 can sound accusatory if misused.
- **Pitfalls:** -잖아요 for information the listener does not have (all); -거든요 as a conditional.
- **Teach and prove:** Audio-based choice; mastery = correct choice by listener knowledge. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 3 [I]; spoken frequency (judgement); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `ending-gunyo-and-ne`
- **Form:** -군요 / -구나 / -구먼 (recognition), -네 (banmal).
- **Use:** realisation from new information; -구나 is common in self-talk and to juniors.
- **Pitfalls:** -군요 for facts the speaker always knew.
- **Teach and prove:** Reaction to news cards; mastery = realisation reactions in role play. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 3 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `passive-verbs-common`
- **Form:** the 15 commonest lexical passives (seen, heard, opened, closed, sold, caught, used) as words.
- **Use:** Korean prefers intransitives and active sentences; passives for spontaneous perception and states.
- **Pitfalls:** forcing English-style passives (en, fr, es, pt-BR).
- **Teach and prove:** Sign and notice reading; mastery = recognise and use 15 passives. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 3 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `irregular-s-and-h`
- **Form:** ㅅ drop (낫다, 짓다, 붓다; 씻다 and 웃다 regular); ㅎ adjectives (colours, 그렇다, 어떻다) losing ㅎ and changing vowel.
- **Use:** frequent descriptive and demonstrative predicates.
- **Pitfalls:** regularising (all); confusing 낫다 forms with 나다.
- **Teach and prove:** Colour and demonstrative descriptions; mastery = correct forms for 12 stems. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 3 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `retrospective-deon-recognition`
- **Form:** -더라고요, -더라, -던 (modifier); recognition only at B1.
- **Use:** reporting what the speaker witnessed or felt in the past; -던 for interrupted or habitual past.
- **Pitfalls:** reading -더- as plain past; not noticing the first-hand evidential sense.
- **Teach and prove:** Listening items from vlogs and variety shows; recognition-only at this level. Mastery profile R (see Mastery profiles).
- **Sources:** ISC level 3-4 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `resultative-a-itda`
- **Form:** -아/어 있다 with intransitive and passive verbs; honorific -아/어 계시다.
- **Use:** resulting state (sitting, open, written, lying); contrast with -고 있다 (ongoing action) and with wearing verbs (-고 있다 for worn states).
- **Pitfalls:** -고 있다 with intransitive state verbs (all); -아/어 있다 with transitive verbs.
- **Teach and prove:** Picture contrast pairs; mastery = correct auxiliary in 10 pairs. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2-3 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `reflexive-jagi-jasin`
- **Form:** 자기, 자신, 자기 자신, 스스로, 서로; 당신 as a third-person honorific reflexive (recognition).
- **Use:** reflexive and reciprocal reference; 자기 / 자기야 also a term of endearment between partners.
- **Pitfalls:** using 저 or 나 for third-person reflexives; missing the endearment sense in dramas.
- **Teach and prove:** Reading comprehension; mastery = correct referent resolution. Mastery profile G (see Mastery profiles).
- **Sources:** Sohn 1999 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `completive-a-beorida`
- **Form:** -아/어 버리다 (written as one word with the stem in common verbs; fast-speech reductions recognised from clips only), -고 말다.
- **Use:** completion with emotional colour (relief, regret, finality); -고 말다 also "end up".
- **Pitfalls:** using it neutrally for every past action.
- **Teach and prove:** Narrative with emotional framing; mastery = appropriate use in a story. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 3 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `past-perfect-asseot`
- **Form:** -았/었었-.
- **Use:** discontinuity: a past state that no longer holds, or a remote past; not an English-style pluperfect for sequence.
- **Pitfalls:** using it for every "had done" (en, es, fr, pt-BR map their pluperfect onto it); zh-Hans learners, with no tense inflection, tend to avoid it or over-use 已经-style adverbs instead; hi learners map the Hindi past perfect -ā thā onto it for sequence [I].
- **Teach and prove:** "used to live / used to have" contrasts; mastery = discontinuous past only. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 3 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `preparatory-a-nota-duda`
- **Form:** -아/어 놓다 (spoken 놔), -아/어 두다.
- **Use:** doing in advance and leaving the result in place; -아/어 두다 more long-term.
- **Pitfalls:** omitting it where natives expect it (booking, saving, opening a window).
- **Teach and prove:** Trip-preparation tasks; mastery = use in planning dialogues. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 3 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `purpose-dorok-and-ge`
- **Form:** -도록, -게; -도록 하다 (instruction), -도록 하겠습니다 (formal promise).
- **Use:** so that / to the point of; instructions in notices and workplaces.
- **Pitfalls:** -(으)러 or -(으)려고 where the subjects differ (-도록/-게 needed).
- **Teach and prove:** Notice reading and rewriting; mastery = subject-difference rule. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 3 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `transfer-daga`
- **Form:** -다가 (spoken 다), -았/었다가.
- **Use:** switching from one action to another, interruption, cause of an accident during an action; -았/었다가 for going and coming back or doing then undoing.
- **Pitfalls:** -고 for interrupted actions; tense errors with -았/었다가.
- **Teach and prove:** Incident narration; mastery = both forms in a story. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 3 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `embedded-question-neunji`
- **Form:** -는지 (verbs), -(으)ㄴ지 (adjectives, copula), -(으)ㄹ지; with 알다, 모르다, 궁금하다, 물어보다.
- **Use:** indirect questions, whether; polite "do you know where…" frames.
- **Pitfalls:** direct question inside the clause (all); wrong allomorph by predicate type.
- **Teach and prove:** Asking for directions politely; mastery = correct embedded question in 10 items. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 3 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `belief-neun-jul-alda`
- **Form:** -(으)ㄴ / -는 / -(으)ㄹ 줄 알았다; 줄 몰랐다.
- **Use:** mistaken belief ("I thought that", now false) and surprise ("I had no idea").
- **Pitfalls:** confusing with the A2 skill sense; using 생각했다 where natives use 줄 알았다.
- **Teach and prove:** Surprise reactions in drama clips; mastery = recognition plus production in reactions. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 3 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `soft-questions-nayo-eunga`
- **Form:** -나요 (verbs), -(으)ㄴ가요 (adjectives, copula), -(으)ㄹ까 (wondering), -(으)ㄹ까 하다 (tentative plan).
- **Use:** gentler questions in service, radio and to strangers; wondering aloud.
- **Pitfalls:** allomorph by predicate type; using -나요 in banmal.
- **Teach and prove:** Customer-service role plays; mastery = soft question forms with strangers. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 3 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `humble-object-honorifics`
- **Form:** 드리다, 여쭙다 / 여쭤보다, 뵙다 / 뵈다, 모시다; 께; humble 저 and 저희, 말씀 (also humble speech).
- **Use:** honouring the person who receives the action; obligatory with teachers, bosses, customers.
- **Pitfalls:** 주다 to elders (all); 뵙다 vs 보다 with seniors; 저희 used to an in-group listener; hi learners carry over respect marked on the pronoun (आप) and miss it on the verb; en, es and fr learners have no grammatical object honorific and leave it out.
- **Teach and prove:** Workplace and family scenarios; mastery = humble verbs for four actions. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 3 [I]; Sohn 1999 ch. 9 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `purpose-gi-wihae`
- **Form:** -기 위해(서) after a verb stem; N을/를 위해(서) after a noun; N을/를 위한 + noun before a noun.
- **Use:** purpose in writing, speeches and formal explanation, with any main verb (unlike -(으)러, which needs going or coming); -(으)려고 is the spoken everyday alternative.
- **Pitfalls:** -기 위해서 with adjectives (all); -(으)러 with non-motion verbs (all, carried over from A2); en and fr learners over-use it in speech where -(으)려고 is natural; zh-Hans learners map 为了 and front the clause correctly (positive transfer).
- **Teach and prove:** Goal statements in a cover-letter or study-plan task; mastery = choose -(으)러 / -(으)려고 / -기 위해서 by verb and register, recall plus one productive use. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 2–3 [I]; B1 to limit A2 size *(judgement)*; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `resolve-aya-getda`
- **Form:** -아/어야겠다 (spoken -아/어야겠어요, -아/어야지).
- **Use:** the speaker deciding on the spot that something must be done ("I'd better"); first person, or second person as gentle advice; not a general rule.
- **Pitfalls:** using it for third-person obligation (all); confusing it with -아/어야 하다 as a neutral rule; en learners translate "I should" with -아/어야 해요 only.
- **Teach and prove:** Reaction scenarios (it's late, the battery is low); mastery = first-person resolve in production on two days. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 3 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `tendency-eun-pyeonida`
- **Form:** -(으)ㄴ 편이다 after adjectives, -는 편이다 after verbs, often with an adverb such as 잘 or 많이; past -(으)ㄴ 편이었다.
- **Use:** describing yourself or others by tendency, softening a self-description or an evaluation; very frequent in interviews and small talk.
- **Pitfalls:** adjective vs verb allomorph swapped (all); using it for one-off events (all); en learners translate "kind of / rather" with 좀 only.
- **Teach and prove:** Self-description and comparison tasks; mastery = correct allomorph and a tendency statement in production. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 3 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `work-and-study-vocab`
- **Form:** company ranks, school stages, exams (수능), job hunting. Each entry carries: lemma, Sino-Korean root marks, honorific title forms.
- **Use:** Situations of the map row: Company ranks, school stages, the exam calendar and job hunting.
- **Pitfalls:** Addressing colleagues by name instead of rank title; mapping school stages one to one from the learner's system.
- **Teach and prove:** Size and band: ~80 lemmas, B1 band (2,001–3,500). CV and interview tasks; mastery = describe study and work. Mastery profile V (see Mastery profiles).
- **Sources:** CEFR (shared id); ISC level 3 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `technology-internet-vocab`
- **Form:** apps, messengers, streaming, online services; many loans. Each entry carries: lemma, loan source, clipped forms.
- **Use:** Situations of the map row: Apps, messengers, streaming and online services.
- **Pitfalls:** Assuming every tech loan keeps its English meaning or form; English word order in compound loans.
- **Teach and prove:** Size and band: ~70 lemmas. Troubleshooting dialogues; mastery = explain a tech problem. Mastery profile V (see Mastery profiles).
- **Sources:** CEFR (shared id); ISC level 3 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `housing-vocab`
- **Form:** 전세, 월세, deposits, 원룸, 오피스텔, apartment complexes. Each entry carries: lemma, culture note on the deposit systems.
- **Use:** Situations of the map row: The key-money and monthly-rent systems, studio flats and apartment complexes.
- **Pitfalls:** Translating 전세 and 월세 as rent and lease without the deposit system; 원룸 read as one room only.
- **Teach and prove:** Size and band: ~50 lemmas. Listing reading; mastery = compare two listings. Mastery profile V (see Mastery profiles).
- **Sources:** CEFR (shared id); ISC level 3 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `everyday-admin-vocab`
- **Form:** banks, residence card, phone contracts, health insurance. Each entry carries: lemma, form-field forms.
- **Use:** Situations of the map row: Banks, the foreign residence card, phone contracts and the health insurance office.
- **Pitfalls:** Expecting loanwords for admin terms that are Sino-Korean; mixing up residence-card and ID terms.
- **Teach and prove:** Size and band: ~60 lemmas, mostly Sino-Korean. Form filling; mastery = complete a simulated form. Mastery profile V (see Mastery profiles).
- **Sources:** CEFR (shared id); ISC level 3 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `false-friends`
- **Form:** loans with shifted meaning, keyed by native language; en list first, then fr, es, pt-BR, hi; zh-Hans list of Sino-Korean vs Chinese meaning shifts. Each entry carries: Korean lemma, the false source meaning, the actual meaning.
- **Use:** Situations of the map row: Loanwords whose meaning shifted, keyed by native language (for English speakers, words such as 원룸, 아르바이트, 파이팅).
- **Pitfalls:** Trusting a loan's English meaning (en) or a Sino-Korean word's Chinese meaning (zh-Hans) where the Korean sense has shifted. Map contrast notes: en: many English loans with shifted meaning or sound.
- **Teach and prove:** Size and band: ~40 items per native language. Misunderstanding vignettes; mastery = recognise 30 items. Mastery profile V (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `sino-korean-roots`
- **Form:** the 100 most productive roots, taught in Hangul with meaning; no Hanja. Includes the initial-sound rule (두음법칙): a root beginning with ㄹ or with ㄴ before i/y is spelled with ㅇ or ㄴ at the start of a word, so one root has two shapes (녀/여, 력/역, 로/노 as labels) [I]. Each entry carries: root, meaning, member lemmas, the 두음법칙 alternants as a pair where they exist, homophonous roots flagged.
- **Use:** Situations of the map row: About half the dictionary is Sino-Korean; recognising frequent roots (학, 생, 국, 인, 대) speeds vocabulary growth, including the initial-sound rule (두음법칙) that gives one root two spellings (녀/여, 력/역); no Chinese characters required.
- **Pitfalls:** Treating the two shapes of one root under 두음법칙 (녀/여, 력/역) as unrelated; assuming every Sino-Korean word has a native synonym of the same register. Map contrast notes: zh-Hans: strong positive transfer; many Sino-Korean words are cognate, with regular sound correspondences.
- **Teach and prove:** Size and band: roots chosen by how many ranked lemmas contain them (`frequency/ko.md`). Guess-the-word from roots, with the alternant pairs shown together; mastery = infer meanings of unseen compounds (≥ 70% over 10 items on two days). zh-Hans learners transfer roots well but must learn the Korean readings. Mastery profile V (see Mastery profiles).
- **Sources:** Sohn 1999 ch. 5 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `mimetic-words`
- **Form:** onomatopoeia and mimetic words (의성어, 의태어), mostly reduplicated, with light/dark vowel pairs (ㅏ/ㅗ vs ㅓ/ㅜ) and tense or aspirated consonants for intensity; verbs with 하다 and 거리다. Each entry carries: form, vowel-pair partner, verb it forms, sound/image cue.
- **Use:** Situations of the map row: Onomatopoeia and mimetic words, mostly reduplicated, with vowel contrasts for size and feel, used with 하다 and 거리다 in captions, comics and children's media.
- **Pitfalls:** Swapping light and dark vowel forms without noticing the nuance change; inventing reduplications that are not attested.
- **Teach and prove:** Size and band: ~80 items attested in captions; frequency in subtitles is high relative to written ranks *(judgement)*. Caption and comic-panel matching; mastery = recognise 50, use 15. Mastery profile V (see Mastery profiles).
- **Sources:** Sohn 1999 ch. 5 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `palatalisation-and-n-insertion`
- **Form:** a final ㄷ/ㅌ before a grammatical morpheme (ending or particle) beginning with 이 → [ㅈ]/[ㅊ], and ㄷ + 히 → [ㅊ]; never inside a single morpheme (the 마디 and 견디다 type stays [디]); ㄴ insertion in compounds before 이, 야, 여, 요, 유, often at a boundary written with 사이시옷 [I]. Minimal-pair families: stem + 이 forms against single morphemes with 디/티; compound boundaries.
- **Use:** A final ㄷ or ㅌ before a grammatical ending or particle beginning with 이 (and ㄷ before 히) becomes ㅈ or ㅊ, but not inside a single morpheme; an n sound is inserted in some compounds, often where 사이시옷 is written. Scoring today: audio later; pronunciation spelling.
- **Pitfalls:** Palatalising inside a single morpheme (마디, 견디다 type); leaving out n-insertion in compounds.
- **Teach and prove:** `reveal` card; mastery = predict the pronunciation spelling (≥ 90% on two days); reading aloud waits for audio scoring. pt-BR speakers already palatalise /t d/ before /i/ and must not do it inside morphemes. Mastery profile P (see Mastery profiles); details in `phonology/ko.md` (Concept notes) where the concept has an entry there.
- **Sources:** Standard pronunciation rules ch. 5, 7 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `liquidisation-and-rare-changes`
- **Form:** ㄴ + ㄹ / ㄹ + ㄴ → ㄹㄹ; Sino-Korean ㄹ → ㄴ after some finals. Minimal-pair families: Sino-Korean compounds.
- **Use:** ㄴ next to ㄹ becomes ㄹ, and the rarer changes of Sino-Korean words. Scoring today: audio later.
- **Pitfalls:** Reading ㄴ + ㄹ as written instead of [ㄹㄹ].
- **Teach and prove:** Reading aloud; mastery = read 20 such words. Mastery profile P (see Mastery profiles); details in `phonology/ko.md` (Concept notes) where the concept has an entry there.
- **Sources:** Standard pronunciation rules ch. 5 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `spoken-fillers`
- **Form:** Frames by label: 어, 음, 그, 저기, 뭐랄까, 약간, 막, 좀, 그냥.
- **Use:** Situation: buying time, hedging in speech. Register boundary: natural in speech; out of formal writing.
- **Pitfalls:** Overusing 막 or 약간 until every sentence has one; fillers in formal writing.
- **Teach and prove:** Listening and shadowing; mastery = fillers in a 1-minute monologue. Mastery profile F (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `idioms`
- **Form:** Frames by label: attested idioms only (captions or a cited dictionary).
- **Use:** Situation: everyday idioms with body parts and food. Register boundary: most are neutral; flag vulgar ones.
- **Pitfalls:** Translating idioms from the learner's language; using unattested idioms.
- **Teach and prove:** Idiom-in-context items; mastery = understand 30. Mastery profile F (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `sequencing-a-story`
- **Form:** Frames by label: 처음에, 그다음에, 그래서, 결국, time clauses, -다가.
- **Use:** Situation: telling what happened. Register boundary: haeyo for telling; plain style for written stories.
- **Pitfalls:** Using 그리고 for every step instead of 그래서, 그다음에, 결국; tense shifts inside -다가.
- **Teach and prove:** Picture-story narration; mastery = coherent five-step story. Mastery profile F (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `expressing-opinion`
- **Form:** Frames by label: -는 것 같아요, 제 생각에는, -다고 생각해요.
- **Use:** Situation: giving views. Register boundary: softened opinions are the norm with seniors.
- **Pitfalls:** Direct statements of opinion to seniors without softening (-는 것 같아요); 제 생각에 at every turn.
- **Teach and prove:** Opinion prompts; mastery = softened opinions. Mastery profile F (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `cause-and-consequence`
- **Form:** Frames by label: -아서, -(으)니까, N 때문에 / -기 때문에 (`reason-gi-ttaemune`), 덕분에 (good cause), 탓에 (blame, recognition).
- **Use:** Situation: explaining why. Register boundary: 때문에 neutral; 덕분에 positive.
- **Pitfalls:** -아/어서 before a request or suggestion, which it cannot take (-(으)니까 or a separate sentence is needed) (all) [I]; 덕분에 for bad causes (때문에 or 탓에).
- **Teach and prove:** Explain events; mastery = choose cause frame by valence. Mastery profile F (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `complaints-and-problems`
- **Form:** Frames by label: background -는데요 + request; 혹시, 좀.
- **Use:** Situation: problems with orders, housing, services. Register boundary: polite haeyo; avoid direct blame.
- **Pitfalls:** Direct blame instead of background -는데요 plus a request.
- **Teach and prove:** Complaint simulations; mastery = resolve a problem politely. Mastery profile F (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `hopes-plans-ambitions`
- **Form:** Frames by label: -(으)면 좋겠다, -았/었으면 좋겠다, -(으)려고 하다, -고 싶다.
- **Use:** Situation: wishes and plans. Register boundary: neutral.
- **Pitfalls:** -고 싶다 for third persons (use -고 싶어 하다); -(으)면 좋겠다 misread as a plain conditional.
- **Teach and prove:** Future-plan monologue; mastery = three frames used. Mastery profile F (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `online-comments-and-replies`
- **Form:** Frames by label: short reactions, haeyo or noun-ending styles.
- **Use:** Situation: comment culture on video and community sites. Register boundary: avoid banmal to strangers; recognise hostile styles.
- **Pitfalls:** Banmal to strangers in comments; copying hostile styles seen in threads.
- **Teach and prove:** Reply-to-comment tasks; mastery = appropriate reply. Mastery profile F (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `summarising-a-short-text`
- **Form:** Frames by label: reported speech and -다고 해요.
- **Use:** Situation: passing on an article's gist. Register boundary: haeyo summary.
- **Pitfalls:** Quoting direct speech instead of reporting it; quotative form errors (*가다고).
- **Teach and prove:** Summary items; mastery = main points correct. Mastery profile F (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `checking-understanding`
- **Form:** Frames by label: -다고요 (rising), a request to repeat built on 다시 + 말씀 + -아/어 주시겠어요, and a meaning question with 무슨 뜻.
- **Use:** Situation: confirming what was said. Register boundary: -다고요 with rising tone is neutral; with falling tone it can sound irritated.
- **Pitfalls:** -다고요 with a falling tone, which sounds irritated; asking to repeat without 다시 + 말씀.
- **Teach and prove:** Listening-confirm items; mastery = confirm a detail. Mastery profile F (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `informal-go-between`
- **Form:** Frames by label: -대요 / -래요 contractions.
- **Use:** Situation: relaying between a Korean speaker and someone else. Register boundary: keep the original's honorifics when reporting about elders.
- **Pitfalls:** Dropping the original speaker's honorifics when reporting about elders.
- **Teach and prove:** Three-party simulation; mastery = accurate relay. Mastery profile F (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `formal-register`
- **Form:** Frames by label: hapnida, honorific and humble verbs, set openings and closings.
- **Use:** Situation: interviews, presentations, emails to professors or companies. Register boundary: haeyo acceptable in many meetings; hapnida in openings and closings.
- **Pitfalls:** Mixing haeyo and hapnida inside a formal email; banmal-like abbreviations.
- **Teach and prove:** Email writing; mastery = level-consistent formal email. Mastery profile F (see Mastery profiles).
- **Sources:** CEFR (shared id); ISC level 3 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `banmal-production`
- **Form:** Frames by label: -아/어, -(이)야, -자, 너 / 나; calling by name + 아/야.
- **Use:** Situation: after being invited to drop formality (말 놓다), with close friends and younger people. Register boundary: never uninvited with strangers, elders or seniors; mixing banmal and honorifics (반존대) recognised.
- **Pitfalls:** Using banmal before being invited (말 놓다); mixing banmal with honorific vocabulary in the wrong direction.
- **Teach and prove:** Role play only after an explicit invitation in the scenario; mastery = consistent banmal and no banmal outside the invitation. Mastery profile F (see Mastery profiles).
- **Sources:** Sohn 1999 ch. 9 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `plain-written-style`
- **Form:** Frames by label: -ㄴ다 / -는다 / -다, questions -는가 / -(으)ㄴ가, -냐 (spoken).
- **Use:** Situation: diaries, books, essays, headlines. Register boundary: read at B1, written at B2; never spoken to a person as politeness.
- **Pitfalls:** Speaking to a person in the plain style as if it were polite; -는다 vs -ㄴ다 vs -다 allomorph errors.
- **Teach and prove:** Reading graded texts; mastery = identify and convert plain-style forms. Mastery profile F (see Mastery profiles).
- **Sources:** ISC level 3 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

## B2

### `passive-suffixes`
- **Form:** -이-, -히-, -리-, -기- passives; -아/어지다 passives; 되다 for 하다 nouns; 받다 / 당하다 with nouns.
- **Use:** passives exist but are less frequent than in English; agent with 에게 / 한테 / 에 의해 (formal).
- **Pitfalls:** choosing the wrong suffix (learn by verb); double passives (-아/어지다 on a suffixed passive), which natives also produce but style guides flag [I]; en, fr and pt-BR learners translate every be-passive and overuse 에 의해; zh-Hans learners map 被 to 당하다 or a suffix where Korean prefers an active clause or a lexical passive; es learners map the se-passive onto -아/어지다.
- **Teach and prove:** News-sentence rewriting; mastery = recognise all four suffixes, produce 20 common passives. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 4 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `causative-suffixes`
- **Form:** -이-, -히-, -리-, -기-, -우-, -구-, -추- causatives; -게 하다; 시키다 for 하다 nouns.
- **Use:** lexical causatives (direct) vs -게 하다 (indirect, permission); several suffixes are homophonous with passives.
- **Pitfalls:** passive/causative confusion when forms coincide; overuse of -게 하다; en learners use -게 하다 for every make/let; fr and es learners map faire/hacer + infinitive onto -게 하다 and miss the lexical causative; zh-Hans learners map 让/使 onto -게 하다; hi learners have suffix causatives of their own (-ā-, -vā-) and transfer the idea well [I].
- **Teach and prove:** Parenting and workplace scenarios; mastery = distinguish direct and indirect causation. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 4 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `retrospective-deon-production`
- **Form:** -더라고요, -더라, -던, -았/었던.
- **Use:** reporting first-hand past observation and feelings; -던 vs -(으)ㄴ for interrupted or repeated past.
- **Pitfalls:** first-person intentional actions with -더- (restricted) [I]; -던 vs -았던 nuance; en, es, fr and pt-BR learners have no evidential past and use -았/었어요 everywhere, or use -더라고요 as a plain past tense; zh-Hans learners map it to 原来 or 发现 and over-restrict it.
- **Teach and prove:** Travel-story telling; mastery = correct evidential use in a narrative. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 4 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `concession-deorado-eundedo`
- **Form:** -더라도, -는데도 / -(으)ㄴ데도, -(으)ㄴ/는데도 불구하고 (formal).
- **Use:** hypothetical concession (-더라도) vs factual concession (-는데도).
- **Pitfalls:** using -더라도 for real past facts.
- **Teach and prove:** Argument writing; mastery = factual vs hypothetical concession. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 4 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `degree-and-extent`
- **Form:** -(으)ㄹ 정도로, -(으)ㄹ수록, -(으)면 -(으)ㄹ수록, -(으)ㄹ 만큼.
- **Use:** degree and proportional "the more … the more".
- **Pitfalls:** -(으)ㄹ수록 without the conditional half in formal writing; spacing.
- **Teach and prove:** Description with intensity; mastery = both frames in writing. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 4 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `seems-na-boda-na-yo`
- **Form:** -나 보다 / -(으)ㄴ가 보다, -는 모양이다, -(으)ㄴ/는 듯하다 (written).
- **Use:** inference from evidence, mostly about others; not for the speaker's own state.
- **Pitfalls:** using -나 보다 about oneself; register of -는 듯하다.
- **Teach and prove:** Inference from clips; mastery = evidence-based inference. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 4 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `regret-eul-geol`
- **Form:** -(으)ㄹ걸 (그랬다), -지 말걸; -(으)ㄹ걸 as a conjecture (recognition).
- **Use:** regret about one's own past actions; banmal-like intimacy.
- **Pitfalls:** confusing the regret and conjecture senses; en and fr learners reach for a should-have frame with -아/어야 했다 only; es and pt-BR learners map debería haber / deveria ter to -았/었어야 했는데 and miss -(으)ㄹ걸 entirely.
- **Teach and prove:** Reflection tasks; mastery = regret statements. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 4 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `as-soon-as-jamaja`
- **Form:** -자마자, -는 대로, -자 (written).
- **Use:** immediate sequence; -는 대로 for promises and instructions ("as soon as").
- **Pitfalls:** tense before -자마자.
- **Teach and prove:** Procedure and promise tasks; mastery = both forms. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 4 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `written-connectives`
- **Form:** -(으)며, -(으)나, -고자, -(으)므로, -(으)ㄴ바, -는 한편.
- **Use:** written argument, reports, news.
- **Pitfalls:** using them in casual speech (sounds stilted).
- **Teach and prove:** Essay paragraphs; mastery = three used correctly in writing. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 4 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `nominal-ending-eum`
- **Form:** -(으)ㅁ, -았/었음; also -기 in notices.
- **Use:** memos, minutes, notices, résumé lines, online summary style (`online-tone-and-register`).
- **Pitfalls:** -음 vs -기 choice in notices; using it in polite speech.
- **Teach and prove:** Memo writing; mastery = notice in -음 style. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 4 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `counterfactual-and-hypothetical`
- **Form:** -았/었으면, -았/었더라면, -(으)ㄹ 텐데, -았/었을 텐데; -거든 (if, before a command or suggestion; recognition).
- **Use:** unreal past and present conditions, wishes and regret; -(으)ㄹ 텐데 also expectation ("surely, so …").
- **Pitfalls:** plain -(으)면 for unreal past conditions (all); -(으)ㄹ 텐데 misread as future.
- **Teach and prove:** "what if" discussions; mastery = counterfactual past in production; -거든 recognition only. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 4 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `worry-eulkka-bwa`
- **Form:** -(으)ㄹ까 봐 (서), -(으)ㄹ까 봐 걱정이다; built on the -(으)ㄹ까 of `suggestions-eulkkayo-eupsida`.
- **Use:** precautionary action or worry.
- **Pitfalls:** reading 봐 as "see"; tense inside; en learners use -(으)ㄹ 수도 있어서 (in case) instead; es and fr learners map por si / au cas où onto -(으)면 and lose the worry; zh-Hans learners map 怕 / 万一 and put the worry verb first.
- **Teach and prove:** Precaution scenarios; mastery = use in explanations. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 4 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `aspectual-auxiliaries-b2`
- **Form:** -아/어 가다, -아/어 오다, -곤 하다; -아/어 대다 (recognition).
- **Use:** progression toward a point or continuing up to now; habitual past; repetitive or excessive action.
- **Pitfalls:** reading 가다 / 오다 literally as motion; -곤 하다 for present habits.
- **Teach and prove:** Life-history narratives; mastery = -아/어 오다 and -곤 하다 in writing; -아/어 대다 recognition only. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 4 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `scrambling-afterthought-and-clefts`
- **Form:** fronting of objects and adverbials; post-verbal afterthoughts in speech; -는 것은 … 이다 cleft.
- **Use:** emphasis and focus; afterthoughts are common in conversation and drama.
- **Pitfalls:** reading post-verbal phrases as errors; over-using clefts in speech.
- **Teach and prove:** Transcript reading; mastery = identify the focused element in 10 items. Mastery profile G (see Mastery profiles).
- **Sources:** Sohn 1999 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `ellipsis-and-zero-reference`
- **Form:** zero subjects and objects across sentences; honorific -시- and speech level as reference clues.
- **Use:** Korean drops whatever context supplies; learners must recover referents and know when to restate a name or title.
- **Pitfalls:** restating pronouns in every sentence (en, fr, es, pt-BR); losing track of who did what (all).
- **Teach and prove:** "who did it" questions on dialogues and stories; mastery = 85% referent recovery. Mastery profile G (see Mastery profiles).
- **Sources:** Sohn 1999 [I]; discourse (judgement); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `nuanced-connectives-c1`
- **Form:** -느라고, -길래, -더니, -다가는, -는 바람에.
- **Use:** excuse (busy doing), discovered reason, observed change, warning of consequence, unexpected cause. Re-levelled C1 → B2 by the resolver (ISC 3–4 material [I]); the id keeps its old suffix.
- **Pitfalls:** subject and person restrictions (-느라고 same subject and no past inside, -더니 observation, -는 바람에 not for good outcomes); en and fr learners use -아서 for all of them.
- **Teach and prove:** Narrative and excuse tasks; mastery = correct use of three. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 3–4 [I]; re-levelled C1 → B2 (resolver, 9 Dec 2026); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `exclamatory-and-rhetorical-endings`
- **Form:** -다니, -(으)ㄹ 리가 없다, -는 셈이다, -(으)ㄹ 뿐이다.
- **Use:** disbelief, impossibility, approximation, limitation. Re-levelled C1 → B2 by the resolver (ISC 3–4 material [I]).
- **Pitfalls:** literal reading of rhetorical forms.
- **Teach and prove:** Reactions in drama clips; mastery = recognition plus use of two. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 3–4 [I]; re-levelled C1 → B2 (resolver, 9 Dec 2026); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `near-miss-and-pretence`
- **Form:** -(으)ㄹ 뻔했다 (always past in use); -(으)ㄴ/는 척하다 with -(으)ㄴ for past and adjectives, -는 for present verbs; 체하다 recognised as the more written synonym.
- **Use:** near misses in stories and complaints; pretending (to know, to be asleep, to be fine).
- **Pitfalls:** present tense on 뻔하다 (all); 척하다 allomorph by predicate type; en learners use -(으)ㄹ 수 있었다 for "almost"; es and fr learners map casi / faillir onto 거의 + past and miss the construction.
- **Teach and prove:** Mishap and anecdote tasks; mastery = both constructions recalled and one used in a short story. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 3–4 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `worth-eul-manhada`
- **Form:** -(으)ㄹ 만하다 (spoken -(으)ㄹ 만해요); -(으)ㄹ 만한 + noun.
- **Use:** worth doing (a film worth seeing), bearable (it's manageable), good enough; reviews and recommendations.
- **Pitfalls:** reading 만 as "only" (all); allomorph after ㄹ stems; en learners use -(으)면 좋겠어요 for recommendations instead.
- **Teach and prove:** Review and recommendation tasks; mastery = recall plus one recommendation in production. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 3–4 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `while-at-it-neun-gime`
- **Form:** -는 김에 (present), -(으)ㄴ 김에 (already done), N 김에 with a few nouns (recognition).
- **Use:** doing something extra because the occasion is there ("since I'm out anyway"); everyday plans and offers.
- **Pitfalls:** using it for unrelated purpose (all); tense inside; en learners use -(으)면서 (while) instead.
- **Teach and prove:** Errand and offer scenarios; mastery = one productive use plus recognition of the past form. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 4 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `additive-and-contrastive-neun-de-daga-banmyeon`
- **Form:** -(으)ㄴ/는 데다(가) and N인 데다가; -(으)ㄴ/는 반면(에), 반면에 at the start of a sentence.
- **Use:** stacking reasons or qualities (on top of that) and setting two facts against each other (whereas), in reviews, comparisons and argument writing.
- **Pitfalls:** allomorph by predicate type (all); -는데 used where -는 데다가 is meant (all); zh-Hans learners map 而 to -지만 and miss the balanced contrast.
- **Teach and prove:** Product comparison and pros-and-cons writing; mastery = each frame used correctly once in a written task, plus recall. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 4 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `assumption-eul-tenikka`
- **Form:** -(으)ㄹ 테니까 (spoken -(으)ㄹ 테니), past -았/었을 테니까; related -(으)ㄹ 텐데 kept in `counterfactual-and-hypothetical`.
- **Use:** a reason based on what the speaker expects (it will surely be so, so…) or on the speaker's own commitment (I will, so you…), usually followed by a suggestion or command.
- **Pitfalls:** confusing it with -(으)ㄹ 텐데 (all); third-person commitment reading; en learners use -(으)니까 and lose the expectation.
- **Teach and prove:** Planning and offer scenarios; mastery = both readings recognised, one productive use. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 4 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `news-and-media-vocab`
- **Form:** news vocabulary, mostly Sino-Korean. Each entry carries: lemma, roots.
- **Use:** Situations of the map row: News vocabulary, much of it Sino-Korean.
- **Pitfalls:** Using written Sino-Korean news words in casual speech where a native word is expected.
- **Teach and prove:** Size and band: B2 band (3,501–6,000); Leipzig news ranks would fit this band once their download licence is confirmed; until then they are an internal cross-check only (`frequency/ko.md`). News reading; mastery = follow a short news item. Mastery profile V (see Mastery profiles).
- **Sources:** CEFR (shared id); ISC level 4 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `society-politics-vocab`
- **Form:** parties, elections, the National Assembly, social issues. Each entry carries: lemma, roots, neutrality note.
- **Use:** Situations of the map row: Parties, elections, the National Assembly, social issues.
- **Pitfalls:** Translating institution names word for word instead of using the Korean name (국회).
- **Teach and prove:** Size and band: ~100 lemmas. Explain an issue neutrally; mastery = summarise a news story. Mastery profile V (see Mastery profiles).
- **Sources:** CEFR (shared id); ISC level 4 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `business-and-economy-vocab`
- **Form:** companies, the economy, prices, real estate. Each entry carries: lemma, roots.
- **Use:** Situations of the map row: Companies, the economy, prices, real estate.
- **Pitfalls:** Using English loans where Korean business language prefers Sino-Korean terms, or the reverse.
- **Teach and prove:** Size and band: ~100 lemmas. Business news; mastery = explain a chart in words. Mastery profile V (see Mastery profiles).
- **Sources:** CEFR (shared id); ISC level 4 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `science-environment-vocab`
- **Form:** climate, energy, health, technology. Each entry carries: lemma, roots, loan doublets.
- **Use:** Situations of the map row: Climate, energy, health and technology terms.
- **Pitfalls:** Using loans where a Sino-Korean term is standard in the news (and vice versa).
- **Teach and prove:** Size and band: ~100 lemmas. Science news; mastery = summarise an article. Mastery profile V (see Mastery profiles).
- **Sources:** CEFR (shared id); ISC level 4 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `arts-culture-vocab`
- **Form:** film, drama, music industry, literature. Each entry carries: lemma, loans.
- **Use:** Situations of the map row: Film, drama, music industry and literature words.
- **Pitfalls:** Mapping genre names one to one from English; mixing up 드라마 and 영화 usage.
- **Teach and prove:** Size and band: ~80 lemmas. Review writing; mastery = a short review. Mastery profile V (see Mastery profiles).
- **Sources:** CEFR (shared id); ISC level 4 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `word-building`
- **Form:** Sino-Korean compounding; suffixes -적, -화, -성, -님, -들, -가, -자, -권; prefixes 비-, 불-, 무-, 재-. Each entry carries: affix, meaning, register.
- **Use:** Situations of the map row: Sino-Korean compounding and the productive suffixes -적, -화, -성, -님, -들.
- **Pitfalls:** Attaching -적 to any noun; forgetting that -님, -들 and -적 change register as well as meaning. Map contrast notes: zh-Hans: strong positive transfer; many Sino-Korean words are cognate, with regular sound correspondences.
- **Teach and prove:** Size and band: affix families, not counted as lemmas. Decompose unseen words; mastery = infer meaning of 20 unseen derivatives. Mastery profile V (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `seoul-colloquial-sound-shifts`
- **Form:** 오 → 우 in endings and particles (하고 → 하구, 나도 → 나두 as labels), shortened forms, fast-speech reductions. Online spellings such as 여 for 요 are a written style and belong to `informal-messages`, not to speech. Minimal-pair families: standard vs colloquial forms of the same ending.
- **Use:** 오 becoming 우 in endings and particles, shortened forms and fast-speech reductions in Seoul speech; recognition in listening, production waits for audio scoring. Scoring today: recognition only in listening; production not required.
- **Pitfalls:** Producing the 오 → 우 shift in formal speech or writing; reading online spellings as speech.
- **Teach and prove:** Caption vs audio comparison; mastery = recognise 15 shifts. `cando.b2.phonology` production (clear, natural pronunciation) waits for audio scoring (review log D9). Mastery profile P (see Mastery profiles); details in `phonology/ko.md` (Concept notes) where the concept has an entry there.
- **Sources:** Spoken Seoul observation [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `argument-connectors`
- **Form:** Frames by label: 우선, 게다가, 반면에, 따라서, 결론적으로.
- **Use:** Situation: structuring an argument. Register boundary: written and formal spoken.
- **Pitfalls:** Spoken connectives in written arguments; overusing 그리고.
- **Teach and prove:** Argument outlines; mastery = connectors in a 200-word essay. Mastery profile O (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `concession-and-opposition`
- **Form:** Frames by label: -기는 하지만, -더라도, 물론 … 지만.
- **Use:** Situation: conceding and opposing. Register boundary: softened with seniors.
- **Pitfalls:** Blunt opposition to seniors; -지만 for every concession.
- **Teach and prove:** Debate tasks; mastery = concede then oppose. Mastery profile O (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `facilitating-a-discussion`
- **Form:** Frames by label: honorific questions to participants, 그럼 다음으로.
- **Use:** Situation: inviting views and moving on. Register boundary: hapnida and honorifics in meetings.
- **Pitfalls:** Leaving out honorifics to participants; banmal prompts.
- **Teach and prove:** Meeting simulation; mastery = run a 5-minute discussion. Mastery profile O (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `hedging-and-nuance`
- **Form:** Frames by label: -는 것 같다, -나 보다, 좀, 약간, -(으)ㄹ 수도 있다, -(으)ㄴ/는 편이다.
- **Use:** Situation: softening claims. Register boundary: expected in most registers.
- **Pitfalls:** Too many hedges stacked in one sentence; no hedge with seniors.
- **Teach and prove:** Rewrite blunt statements; mastery = at least 3 of the listed hedge labels used correctly across 2 rewrites on different days (pattern match, then the D7 LLM check for fit). Mastery profile O (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `online-collaboration`
- **Form:** Frames by label: haeyo with -(으)시-; confirmation chunks (알겠습니다, 확인했습니다); -(으)ㄹ게요 for taking on a task; no consonant-only abbreviations with seniors.
- **Use:** Situation: work group chats. Register boundary: no chat abbreviations with seniors.
- **Pitfalls:** Chat abbreviations with seniors; -(으)ㄹ게요 used for others' tasks.
- **Teach and prove:** Group-chat tasks; mastery = in 2 tasks on different days, haeyo or hapnida throughout, -시- for seniors, one -(으)ㄹ게요 commitment and no ㅋㅋ-type abbreviations to a senior (pattern match + D7 check). Mastery profile O (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `polite-disagreement`
- **Form:** Frames by label: agree-then-redirect, background -는데요, questions instead of statements.
- **Use:** Situation: disagreeing with seniors. Register boundary: never blunt contradiction upward.
- **Pitfalls:** Direct contradiction of a senior; English-style "I disagree".
- **Teach and prove:** Role play with a senior; mastery = disagreement without face loss. Mastery profile O (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `reformulating`
- **Form:** Frames by label: 그러니까, 다시 말해서, 즉, -다는 거예요.
- **Use:** Situation: saying it another way. Register boundary: 즉 is written.
- **Pitfalls:** 즉 in casual speech; -다는 거예요 overused.
- **Teach and prove:** Paraphrase tasks; mastery = paraphrase a statement. Mastery profile O (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `relaying-detailed-arguments`
- **Form:** Frames by label: reported speech with written connectives.
- **Use:** Situation: passing on detailed arguments. Register boundary: keep the original's stance markers.
- **Pitfalls:** Losing the original's stance markers (-다고 주장하다 vs -다고 하다).
- **Teach and prove:** Mediation from articles; mastery = accurate relay. Mastery profile O (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `structuring-an-argument`
- **Form:** Frames by label: introduction–body–conclusion with written connectives; plain style.
- **Use:** Situation: essays and talks. Register boundary: plain style in writing, hapnida in talks.
- **Pitfalls:** Haeyo in an essay; no plain-style consistency.
- **Teach and prove:** Essay; mastery = structured 300-word essay. Mastery profile O (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `verb-noun-collocations`
- **Form:** Frames by label: noun + 을/를 + light verb.
- **Use:** Situation: fixed noun–verb pairs (decisions, attention, effort). Register boundary: neutral.
- **Pitfalls:** Wrong light verb (하다 for every noun); translating English verb–noun pairs.
- **Teach and prove:** Collocation matching; mastery = 40 collocations. Mastery profile O (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `professional-writing-register`
- **Form:** Frames by label: hapnida, -(으)시-, humble verbs, set greetings and closings.
- **Use:** Situation: work emails, reports. Register boundary: consistent level throughout.
- **Pitfalls:** Switching speech level within one document; missing set openings and closings.
- **Teach and prove:** Email tasks; mastery = professional email. Mastery profile O (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `news-broadcast-style`
- **Form:** Frames by label: hapnida, written syntax, clipped headline style with noun endings.
- **Use:** Situation: TV news and headlines. Register boundary: recognition-heavy; production in mock reports.
- **Pitfalls:** Reproducing headline noun-ending style in speech.
- **Teach and prove:** News listening; mastery = summarise a broadcast. Mastery profile O (see Mastery profiles).
- **Sources:** ISC level 4 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `workplace-honorifics`
- **Form:** Frames by label: title + 님, speaking about a superior to a superior (압존법, now relaxed) [I].
- **Use:** Situation: office hierarchy. Register boundary: modern offices vary; teach the safe default.
- **Pitfalls:** Applying 압존법 (not raising a superior when talking to a still higher one) in the workplace, where current etiquette guidance raises both [I]; forgetting -님 on titles.
- **Teach and prove:** Office scenarios; mastery = correct titles and honorifics. Mastery profile O (see Mastery profiles).
- **Sources:** Sohn 1999 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

## C1

### `inevitability-gi-maryeonida`
- **Form:** -기 마련이다; -는 법이다 (verbs), -(으)ㄴ 법이다 (adjectives).
- **Use:** general truths and what naturally happens; essays, advice, commentary and proverb-like statements.
- **Pitfalls:** using it for one-off events (all); -는 법이다 confused with 법 (law) or with -는 방법 (way of); en learners use -(으)ㄹ 수밖에 없다 for every "bound to".
- **Teach and prove:** Advice and essay tasks; mastery = one correct use of each in writing on two days (pattern match + D7 check). Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 5 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `extreme-degree-eul-jigyeongida`
- **Form:** -(으)ㄹ 지경이다; -다시피 하다 (almost to the point of doing); -다시피 with 알다 / 보다 (as you know, as you see).
- **Use:** extreme degree in complaints and stories; near-total action; the -다시피 discourse frame in speeches and writing.
- **Pitfalls:** the two -다시피 uses confused (all); -(으)ㄹ 지경이다 with positive states (it is mostly negative) [I].
- **Teach and prove:** Complaint and anecdote tasks; mastery = each frame recognised and two used correctly in production. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 5 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `sajaseongeo-idioms`
- **Form:** four-character idioms in news and speeches. Each entry carries: idiom, literal and figurative meaning, register.
- **Use:** Situations of the map row: Sino-Korean four-character idioms in news and speeches.
- **Pitfalls:** Using four-character idioms in casual chat, where they sound stiff; misreading them as compositional. Map contrast notes: zh-Hans: strong positive transfer; many Sino-Korean words are cognate, with regular sound correspondences.
- **Teach and prove:** Size and band: ~100 attested items. News-headline items; mastery = recognise 60. Mastery profile V (see Mastery profiles).
- **Sources:** ISC level 5 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `neologisms-and-abbreviations`
- **Form:** clipped words and internet coinages; recognition only. Each entry carries: form, expansion, date first attested, register.
- **Use:** Situations of the map row: Clipped words and internet coinages that change fast; recognition only, attested in captions.
- **Pitfalls:** Producing internet coinages to people who would not use them; reading clipped words as full words.
- **Teach and prove:** Size and band: attested in captions, refreshed often. Recognition only. Mastery profile R (see Mastery profiles).
- **Sources:** Captions (judgement); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `hanja-in-headlines-recognition`
- **Form:** single Hanja for countries and parties in headlines. Each entry carries: character, Hangul reading, meaning.
- **Use:** Situations of the map row: The single Chinese characters newspapers use in headlines for countries and parties; recognition only.
- **Pitfalls:** zh-Hans readers meeting traditional character forms, and single-character abbreviations whose headline sense is Korean (北 for North Korea, 與 and 野 for the ruling and opposition parties) [I]. Map contrast notes: zh-Hans: readable at once.
- **Teach and prove:** Size and band: ~30 characters. Recognition only. Mastery profile R (see Mastery profiles).
- **Sources:** Newspaper usage [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `academic-lexicon`
- **Form:** Sino-Korean academic words. Each entry carries: lemma, roots, register.
- **Use:** Situations of the map row: Shared C1 id, Korean content: the Sino-Korean academic vocabulary of essays and lectures.
- **Pitfalls:** Using spoken native words in academic writing; mixing registers inside one sentence.
- **Teach and prove:** Size and band: C1 band (6,001–9,000). Lecture and essay reading; mastery = use 50 in writing. Mastery profile V (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `proverbs-and-references`
- **Form:** 속담 and references to well-known films and dramas. Each entry carries: proverb, meaning, typical context.
- **Use:** Situations of the map row: Shared C1 id, Korean content: 속담 and references to well-known films and dramas.
- **Pitfalls:** Translating a proverb word for word from the learner's language; using a drama reference the listener may not know.
- **Teach and prove:** Size and band: ~80 attested. Context matching; mastery = recognise 50. Mastery profile V (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `synonym-precision`
- **Form:** native vs Sino-Korean synonyms and register. Each entry carries: set, register notes.
- **Use:** Situations of the map row: Shared C1 id, Korean content: native against Sino-Korean synonyms and their register.
- **Pitfalls:** Treating native and Sino-Korean synonyms as interchangeable when they differ in register or collocation.
- **Teach and prove:** Size and band: synonym sets. Choose the right word for register; mastery = 80% choices. Mastery profile V (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `expressive-intonation`
- **Form:** pitch and lengthening for surprise, sarcasm, aegyo, emphasis. Minimal-pair families: same ending, different attitude.
- **Use:** Intonation for surprise, sarcasm, whining (aegyo) and emphasis. Scoring today: audio later; listening recognition now.
- **Pitfalls:** Using aegyo-style lengthening in neutral or formal speech; missing sarcasm carried by contour only.
- **Teach and prove:** Recognition then shadowing. Mastery profile P (see Mastery profiles); details in `phonology/ko.md` (Concept notes) where the concept has an entry there.
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `debate-and-persuasion`
- **Form:** Frames by label: indirect openings, concession then argument.
- **Use:** Situation: panels and comment threads. Register boundary: hapnida in panels.
- **Pitfalls:** Opening with a direct claim instead of an indirect opening; haeyo in a formal panel.
- **Teach and prove:** Debate simulation; mastery = persuasive turn. Mastery profile O (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `explaining-cultural-references`
- **Form:** Frames by label: background + reported meaning.
- **Use:** Situation: explaining dramas, memes, history. Register boundary: neutral.
- **Pitfalls:** Assuming the listener knows the drama or meme; reported meaning given as fact.
- **Teach and prove:** Mediation tasks; mastery = clear explanation. Mastery profile O (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `idiomatic-fluency`
- **Form:** Frames by label: attested idioms only (from `idioms` and `proverbs-and-references`).
- **Use:** Situation: natural idiom use. Register boundary: avoid in formal writing.
- **Pitfalls:** Unattested idioms; idioms in formal writing.
- **Teach and prove:** Conversation tasks; mastery = 3 attested idioms used in a fitting context across 2 tasks on different days (pattern match on the idiom, D7 check for context). Mastery profile O (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `irony-and-understatement`
- **Form:** Frames by label: intonation and endings (-네요, -거든요, -군요 with ironic tone; -다니).
- **Use:** Situation: sarcasm and understatement. Register boundary: recognition mostly.
- **Pitfalls:** Missing ironic -네요/-군요; using ironic endings with seniors.
- **Teach and prove:** Clip-based recognition; mastery = ≥ 80% on "sincere or ironic" items over 10 clips on two days, plus one short explanation of an ironic line (D7 check). It no longer waits for `expressive-intonation`. Mastery profile O (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `steering-a-discussion`
- **Form:** Frames by label: honorific invitations, summaries.
- **Use:** Situation: leading a meeting with seniority. Register boundary: hapnida and honorifics.
- **Pitfalls:** Leaving out honorific invitations; summarising in banmal.
- **Teach and prove:** Meeting simulation; mastery = steer to a decision. Mastery profile O (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `storytelling-and-anecdote`
- **Form:** Frames by label: -더라고요, -았/었는데, -거든요, -다가, -는 바람에, punchline timing.
- **Use:** Situation: variety-show style anecdotes. Register boundary: haeyo.
- **Pitfalls:** Losing -더라고요 (the teller's own observation) for plain past; no build-up to the punchline.
- **Teach and prove:** Anecdote telling; mastery = profile O rubric on 2 anecdotes on different days, with at least 3 of the frame labels present and correct. Mastery profile O (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `synthesis-of-sources`
- **Form:** Frames by label: reported speech (-다고 하다, -에 따르면), written connectives (-(으)며, 반면에, 따라서), plain written style.
- **Use:** Situation: combining articles or clips. Register boundary: plain written style.
- **Pitfalls:** Merging sources without reporting forms (-에 따르면); haeyo in a written synthesis.
- **Teach and prove:** Synthesis writing from two short sources; mastery = profile O rubric on 2 tasks, with both sources reported with a quotative and the plain style held throughout. Lesson only until a source-plus-free-response feed item (D7) exists. Mastery profile O (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `wordplay-and-humour`
- **Form:** Frames by label: attested jokes only.
- **Use:** Situation: puns on Sino-Korean homophones, variety-show captions. Register boundary: recognition mostly.
- **Pitfalls:** Inventing puns; missing Sino-Korean homophone jokes.
- **Teach and prove:** Caption-based recognition; mastery = ≥ 80% on "what is the joke" items over 10 captions on two days, plus one explanation of a pun (D7 check). Mastery profile O (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `written-cohesion`
- **Form:** Frames by label: written connectives, plain style, zero reference.
- **Use:** Situation: long texts. Register boundary: written.
- **Pitfalls:** Repeating nouns where Korean uses zero reference; spoken connectives in long texts.
- **Teach and prove:** Essay revision; mastery = cohesive essay. Mastery profile O (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `register-switching`
- **Form:** Frames by label: banmal, haeyo, hapnida, 반존대.
- **Use:** Situation: switching levels for effect within one conversation. Register boundary: switching downward needs licence.
- **Pitfalls:** Switching down without licence; switching for effect with strangers.
- **Teach and prove:** Clip analysis then role play; mastery = explain and perform a switch. Mastery profile O (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `online-tone-and-register`
- **Form:** Frames by label: -음 style, aggressive styles recognised.
- **Use:** Situation: community and comment styles. Register boundary: aggressive styles recognition only.
- **Pitfalls:** Producing aggressive community styles; the -음 style to strangers in replies.
- **Teach and prove:** Classify comment styles. Mastery profile O (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `strong-language-awareness`
- **Form:** Frames by label: recognition of strength and target.
- **Use:** Situation: swearing in film and online. Register boundary: never produced.
- **Pitfalls:** Producing swear words; misjudging the strength of a word heard in film.
- **Teach and prove:** Recognition only. Mastery profile R (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `literary-and-journalistic-register`
- **Form:** Frames by label: plain style, written connectives.
- **Use:** Situation: editorials, columns, fiction. Register boundary: written.
- **Pitfalls:** Haeyo in an editorial-style text; spoken forms in written registers.
- **Teach and prove:** Reading; mastery = identify stance. Mastery profile O (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `regional-dialect-recognition`
- **Form:** Frames by label: endings and pitch features.
- **Use:** Situation: Gyeongsang and Jeolla speech in film and TV. Register boundary: recognition only.
- **Pitfalls:** Treating dialect forms as errors or jokes; producing them.
- **Teach and prove:** Dialect identification; recognition only. Mastery profile R (see Mastery profiles).
- **Sources:** Dialect descriptions [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

## C2

### `literary-grammar-recognition`
- **Form:** older and literary endings (e.g. -노라, -도다, -(으)리라, -(으)ㅂ니다 variants in period speech, -사옵-), the middle speech levels 하오체 (-오, -소, -(으)시오) and 하게체 (-네, -게, -나, -세), and the 해라체 imperative -아라/-어라 and -거라, all as labels [I].
- **Use:** historical dramas, classic fiction, poetry; 하게체 from older speakers to adult juniors (a son-in-law, a former student) and 하오체 on older signs and in period drama.
- **Pitfalls:** reading them as modern forms; taking 하오체 as rude or 하게체 as banmal.
- **Teach and prove:** Recognition only (FE-21 exemption requested); mastery = ≥ 85% on identifying the level and meaning of a line over 12 items on two days. Mastery profile R (see Mastery profiles).
- **Sources:** Sohn 1999 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `written-concessives-eundeul-geonman`
- **Form:** -(으)ㄴ들 (even if, rhetorical), -건만 (although, literary), -거니와 (not only … but also), -(으)ㄹ망정 (even if it means), as labels [I].
- **Use:** essays, editorials, speeches and literary prose; rare in speech.
- **Pitfalls:** reading -(으)ㄴ들 as a plural; using them in conversation (all).
- **Teach and prove:** Reading items, then formal writing; mastery = ≥ 85% recognition over 12 items on two days, plus two of the four used correctly in formal writing tasks (pattern match + D7 check). Cites `cando.c2.grammar`. Mastery profile G (see Mastery profiles).
- **Sources:** ISC level 6 [I]; Sohn 1999 [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `connotation-and-nuance`
- **Form:** connotation of native, Sino-Korean and loan synonyms. Each entry carries: set, connotation notes.
- **Use:** Situations of the map row: Shared C2 id: connotation of native, Sino-Korean and loan synonyms.
- **Pitfalls:** Missing the connotation that a loan or a Sino-Korean synonym carries against the native word.
- **Teach and prove:** Size and band: synonym sets at C2 band (9,001–12,000). Choose for connotation; mastery = 85%. Mastery profile V (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `rare-and-literary-lexicon`
- **Form:** rare and literary words. Each entry carries: lemma, register, native / Sino-Korean origin.
- **Use:** Situations of the map row: Shared C2 id: rare and literary words.
- **Pitfalls:** Using literary words in speech, where they sound affected.
- **Teach and prove:** Size and band: C2 band (9,001–12,000), filtered for literary and rare items (`frequency/ko.md`, Targets and bands). Literary reading; mastery = recognise ≥ 80% of a 50-word set in context on two days, and use 10 correctly in writing tasks (profile V). Mastery profile V (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `prosody-for-precision`
- **Form:** phrasing and pitch to disambiguate long sentences. Minimal-pair families: attachment ambiguities by phrasing.
- **Use:** Using phrasing and pitch to separate meanings in long sentences. Scoring today: audio later.
- **Pitfalls:** Phrasing a long sentence in a way that attaches a modifier to the wrong noun.
- **Teach and prove:** Shadowing; outside level-up. Mastery profile P (see Mastery profiles); details in `phonology/ko.md` (Concept notes) where the concept has an entry there.
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `regional-accents`
- **Form:** fast regional speech, Gyeongsang pitch accent, Jeju in subtitled clips. Minimal-pair families: pitch-distinguished words in Gyeongsang [I].
- **Use:** Following fast regional speech, including Jeju speech in subtitled clips; recognition only. Scoring today: recognition only.
- **Pitfalls:** Treating regional speech as an error or a joke; expecting Gyeongsang pitch to carry Seoul meanings.
- **Teach and prove:** Recognition only. Mastery profile R (see Mastery profiles); details in `phonology/ko.md` (Concept notes) where the concept has an entry there.
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `allusion-and-wordplay`
- **Form:** Frames by label: attested sources.
- **Use:** Situation: allusions and layered wordplay. Register boundary: recognition-led.
- **Pitfalls:** Inventing allusions; using them where the listener lacks the reference.
- **Teach and prove:** Explanation tasks; mastery = identify the source of 8 of 10 attested allusions, and explain 2 in writing (D7 check). Mastery profile O (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `building-consensus`
- **Form:** Frames by label: summaries, honorific invitations, face-saving.
- **Use:** Situation: agreement in a hierarchy. Register boundary: hapnida and honorifics.
- **Pitfalls:** Pushing a decision without face-saving moves; banmal in hierarchy.
- **Teach and prove:** Simulation; mastery = consensus reached. Mastery profile O (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `explaining-how-a-text-works`
- **Form:** Frames by label: analytical labels: -다고 주장하다, -(으)ㄴ/는 것으로 보이다, 반면에, 따라서; the plain written style.
- **Use:** Situation: slant and framing in news and essays. Register boundary: written.
- **Pitfalls:** Paraphrasing instead of naming the framing device; haeyo in a written analysis.
- **Teach and prove:** Analysis writing; mastery = profile O rubric on 2 analyses on different days, each naming the stance and at least two framing devices with a quotative frame. Lesson only until D7 feed items exist. Mastery profile O (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `fine-modification`
- **Form:** Frames by label: endings and hedges by label: -(으)ㄹ 것이다, -(으)ㄹ지도 모르다, -는 셈이다, -기 마련이다, -(으)ㄹ 뿐이다, 다소, 어느 정도.
- **Use:** Situation: shades of certainty and attitude. Register boundary: all registers.
- **Pitfalls:** Using -(으)ㄹ 뿐이다 and -는 셈이다 interchangeably; stacking hedges.
- **Teach and prove:** Rewrite tasks that change one claim's certainty; mastery = 3 of the listed labels used correctly in 2 rewrites on different days (pattern match + D7 check). Cites `cando.c2.grammar`. Mastery profile O (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `genre-conventions`
- **Form:** Frames by label: genre templates by label: 자기소개서 structure, condolence formulae (삼가, 명복), speech openings in hapnida, column style in the plain written style.
- **Use:** Situation: cover letters, condolences, speeches, columns. Register boundary: genre-specific.
- **Pitfalls:** Using a cover-letter template for a speech, or condolence formulae in casual messages.
- **Teach and prove:** Genre writing; mastery = profile O rubric on 2 genres on different days, with the genre's required labels present. Mastery profile O (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `managing-online-friction`
- **Form:** Frames by label: de-escalation moves by label: acknowledging (-(으)ㄴ/는 것 같아요, 그렇죠), redirecting (-는데요), polite haeyo, no -음 style or banmal.
- **Use:** Situation: calming heated threads. Register boundary: polite haeyo.
- **Pitfalls:** Replying in -음 style or banmal; direct blame.
- **Teach and prove:** Simulation; mastery = profile O rubric on 2 threads on different days, with haeyo held throughout and at least one acknowledging move. Mastery profile O (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `self-repair-and-restructuring`
- **Form:** Frames by label: repair markers by label: 아니, 그러니까, 다시 말하면, 뭐랄까; restarting the clause with a new verb.
- **Use:** Situation: restructuring mid-sentence when verb-final order traps you. Register boundary: speech.
- **Pitfalls:** Abandoning the sentence instead of restarting the clause with a repair marker.
- **Teach and prove:** Spontaneous speaking (transcript-scored); mastery = 2 completed repairs that end in a grammatical verb-final clause across 2 tasks on different days (D7 check). Cites `cando.c2.grammar`. Mastery profile O (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `social-meaning-of-variation`
- **Form:** Frames by label: analysis of a clip by label: speech level, dialect endings, loanword choice.
- **Use:** Situation: what dialect, level and loan choices signal. Register boundary: n/a.
- **Pitfalls:** Treating a dialect or speech-level choice as a mistake rather than a signal.
- **Teach and prove:** Discussion tasks; mastery = for 8 of 10 clips, name the level or variety and one social reading, plus one written explanation (profile O). Mastery profile O (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `institutional-and-diplomatic-register`
- **Form:** Frames by label: hapnida, written connectives (-(으)며, -고자), formal vocabulary, -(으)ㅂ니다 closings.
- **Use:** Situation: official statements, ceremonies. Register boundary: formal only.
- **Pitfalls:** Haeyo in official statements; casual connectives.
- **Teach and prove:** Statement writing; mastery = profile O rubric on 2 statements on different days, with hapnida or the plain written style held throughout and no haeyo. Mastery profile O (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `cross-cultural-mediation`
- **Form:** Frames by label: explanation and reframing with -다고 하다, -는 편이다, -(으)ㄹ 수도 있다.
- **Use:** Situation: hierarchy, age, directness across cultures. Register boundary: n/a.
- **Pitfalls:** Presenting Korean hierarchy norms as fixed or universal; translating directness one to one.
- **Teach and prove:** Mediation tasks (source plus free response); mastery = profile O rubric on 2 tasks on different days. Lesson only until D7 feed items exist. Mastery profile O (see Mastery profiles).
- **Sources:** CEFR (shared id); map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `northern-standard-recognition`
- **Form:** Frames by label: vocabulary, spelling and loan differences (e.g. initial ㄹ and ㄴ retained where the south applies the initial-sound rule 두음법칙, `sino-korean-roots`) [I].
- **Use:** Situation: news and defector interviews. Register boundary: recognition only; respectful framing.
- **Pitfalls:** Treating northern forms as errors or jokes.
- **Teach and prove:** Recognition only. Mastery profile R (see Mastery profiles).
- **Sources:** Comparative descriptions [I]; map row and contrast notes, `docs/curriculum/ko.md` [V-doc]; reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

## Open questions

The interim §5 list is now tracked in two places: the disagreement log of
`docs/curriculum/reviews/ko.md` (every item with status `owner`) and the map's "Judgement calls to
verify" (items 11 onward). Nothing is left with status `open`.

## Sources

**From other Okiri documents [V-doc]:** `docs/curriculum/ko.md` (map, 263 concepts; its Source
column is copied into each entry), `docs/curriculum/reviews/ko.md`, `docs/languages/ko.md` (§E
engine, §9 sources S1–S18), `docs/non-latin-foundation.md` (§2 script cards and reading gate, §3
tracing, §4 reading aids), `docs/curriculum-map.md` (item 3, D7, D8), `docs/curriculum/can-do.md`
§2–4, `docs/curriculum/README.md`, `docs/languages/STANDARD.md` §2.2.

**From knowledge, not checked [I]:** Sohn, H.-M. (1999) *The Korean Language*, Cambridge University
Press; Yeon, J. & Brown, L. *Korean: A Comprehensive Grammar*, Routledge; NIKL's International
Standard Curriculum for Korean (국제 통용 한국어 표준 교육과정; its inventories were not read); the
1988 Hangeul orthography (한글 맞춤법) and standard pronunciation rules (표준 발음법); Jun, S.-A. on
Seoul Korean intonational phonology.

Pronunciation sources are listed in `docs/curriculum/phonology/ko.md`, frequency and licence
sources in `docs/curriculum/frequency/ko.md`.
