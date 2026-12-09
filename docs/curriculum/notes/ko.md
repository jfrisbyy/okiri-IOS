# Korean (ko): teaching notes, completeness check and frequency plan

**Status:** resolved draft, session 8 (languages B), 9 December 2026. AI only: no native speaker,
Korean linguist or Korean-language teacher has reviewed these notes, and none is assumed or
promised. Two independent AI reviewers checked the author's draft and the resolver applied the
accepted findings (`docs/curriculum/reviews/ko.md`). This file uses the interim format of
`docs/curriculum/notes/README.md`, which `docs/languages/STANDARD.md` (session 7) now supersedes;
migrating to it is an open item (§5).

**Variety taught** (from the map, `docs/curriculum/ko.md` header): Standard Korean as spoken in
Seoul (표준어), written in Hangul in the 1988 orthography maintained by the National Institute of
the Korean Language (NIKL). Spoken Seoul forms are taught where they differ from the written
standard (the ㅐ/ㅔ merger, particle dropping, the contractions). Speech levels are taught
explicitly: haeyo produced from A1, hapnida from A2, banmal recognised at A2 and produced at B1.
Regional dialects, the northern standard (문화어), literary grammar and Hanja are recognition only.

**What was verified today (9 December 2026):**
- the map validates after this session's 31 author additions and the resolver's 13
  (`python3 docs/curriculum/validate.py docs/curriculum/ko.md`: 263 concepts, OK) [V computed];
- the licence of the NIKL 2003 learner vocabulary list, on both NIKL download pages, and the
  Korea Open Government Licence (KOGL, 공공누리) type 1 terms on kogl.or.kr [V], §4;
- the licence the Leipzig Corpora Collection declares in its own API description, and that the
  Korean news and Wikipedia corpora are downloadable (the human-readable usage page sits behind an
  anti-bot challenge and was **not** read) [V], §4;
- the FrequencyWords README and LICENSE, and the wordfreq README licence section [V], §4;
- the licence metadata of `kiwipiepy` 0.25.1 and `kiwipiepy_model` 0.25.0 (installed today) and
  the Kiwi C++ LICENSE file [V], §4;
- lemma counts, coverage and overlap with the NIKL list, computed with Kiwi on the Leipzig
  `kor_news_2022_10K` sample [V computed], §4.

**Evidence tags.** [V] read today at a source listed in §6; [V computed] computed today from a
named file; [V-doc] from another Okiri document (named); [I] my own knowledge, unchecked;
*(judgement)* a placement or policy choice. **In §2, every linguistic statement not tagged
otherwise is [I]**; the forms come from the map, whose forms are all [I]. No Korean example
sentences appear in this file: only particles, endings, morphemes, function words, citation
forms, jamo and pronunciation-spelling labels (`can-do.md` §3).

**Counts.** The map has **263** concepts (A1 69, A2 60, B1 52, B2 42, C1 23, C2 17; 235 counted
for level-up) and §2 has **263** notes blocks, one per id, grouped by level and then by category
(grammar, vocabulary, pronunciation, phrasing, register), in the order of the map's level bullets.
The resolver added 13 concepts and re-levelled two from C1 to B2 (map "Resolver pass" note).

---

## §1 Completeness check

Checklist from `docs/curriculum/notes/README.md` §5. "added" marks a concept added to the map on
9 December 2026 (the map's "Revision (9 Dec 2026, session 8)" note); "resolver:" marks a concept
the resolver added or moved on the same day (the map's "Resolver pass" note).

### Grammar

| # | Area | Covered by | Note |
|---|---|---|---|
| G1 | Identity, description, existence, location | `copula-ieyo-yeyo`, `predicate-stem-and-dictionary-form`, `existence-itda-eopda`, `location-particle-e` | Adjectives are predicates with no copula; 있다/없다 do existence, location and possession |
| G2 | Nominal marking | `topic-particle-eun-neun`, `subject-particle-i-ga`, `object-particle-eul-reul`, `possessive-ui-and-je`, `particles-buteo-kkaji-ege-euro`, `counters-and-native-numbers`, `topic-vs-subject-contrast`, added: `plural-deul`, `counters-ordinals-and-quantifiers` | No gender, noun class or articles (N/A); case is particles; classifiers are counters; plural optional |
| G3 | Pronouns, possessives, demonstratives, reflexives, pro-drop | `demonstratives-i-geu-jeo`, `possessive-ui-and-je`, `address-terms-and-titles`, `sov-verb-final` (pro-drop), added: `personal-pronouns-ko`, `reflexive-jagi-jasin` | Humble against plain first person; "you" avoided |
| G4 | Verb agreement and person marking | N/A as person agreement [I]. Subject honorific agreement instead: `honorific-si`; person restrictions on endings in `want-to-go-sipda`, `promise-eulgeyo`, `preference-eullaeyo`, `feelings-vocab` | |
| G5 | Present / non-past | `polite-haeyo-present`, `hapnida-style`, `plain-written-style` | |
| G6 | Past / perfective | `past-tense-ass-eoss`, added: `past-perfect-asseot`, `completive-a-beorida` | |
| G7 | Future / intention | `future-eul-geoyeyo`, `promise-eulgeyo`, `intention-euryeogo`, added: `conjecture-and-intent-gess`, `preference-eullaeyo` | |
| G8 | Aspect | `progressive-go-itda`, `try-and-experience-a-boda`, `experience-eun-jeogi-itda`, `change-of-state-ajida`, added: `resultative-a-itda`, `completive-a-beorida`, `preparatory-a-nota-duda`, `aspectual-auxiliaries-b2` | Aspect is carried by auxiliary verb constructions |
| G9 | Negation, negative pronouns, scope | `negation-an-mot`, `long-negation-ji-anta`, `existence-itda-eopda` (없다), added: `indefinites-and-negative-polarity` | |
| G10 | Questions | `question-words-ko`, `question-intonation`, `sentence-endings-neyo-jiyo` (tag-like -죠), added: `soft-questions-nayo-eunga`, `embedded-question-neunji` | Wh-in-situ |
| G11 | Imperatives, requests, prohibitions, hortatives | `please-juseyo-and-seyo`, `doing-for-a-juda`, `long-negation-ji-anta` (-지 마세요), `suggestions-eulkkayo-eupsida`, `polite-requests`, `banmal-production` | -(으)십시오 is covered in the `hapnida-style` notes |
| G12 | Modality | `can-eul-su-itda`, `want-to-go-sipda`, `obligation-aya-hada`, `permission-and-prohibition` (re-described: not having to), `conjecture-geot-gatda`, added: `know-how-eul-jul-alda`; resolver: `just-need-to-eumyeon-doeda`, `resolve-aya-getda`, `worth-eul-manhada`, `inevitability-gi-maryeonida` | |
| G13 | Comparison | `comparison-boda-deo`, `degree-and-extent`, added: `equality-mankeum-cheoreom`; resolver: `extreme-degree-eul-jigyeongida`, `tendency-eun-pyeonida` | |
| G14 | Quantity | `two-number-systems`, `numbers-time`, `counters-and-native-numbers`, added: `counters-ordinals-and-quantifiers` | |
| G15 | Spatial relations, motion | `location-particle-e`, `action-place-eseo`, `directions-vocab`, `particles-buteo-kkaji-ege-euro`, added: `directional-compound-verbs` | |
| G16 | Time expressions | `numbers-time`, `days-months-seasons`, `time-clauses-ttae-jeon-hu`, `as-soon-as-jamaja`, added: `duration-dongan-eunji` | |
| G17 | Coordination | `connective-go-and`, `particles-hago-rang-wa`, `everyday-connectors`, added: `alternatives-geona-ina` | |
| G18 | Adverbial subordination | `reason-sequence-aseo`, `reason-eunikka`, `but-jiman`, `purpose-eureo`, `intention-euryeogo`, `while-eumyeonseo`, `even-if-ado`, `concession-deorado-eundedo`, `nuanced-connectives-c1` (resolver: re-levelled to B2), added: `purpose-dorok-and-ge`, `transfer-daga`, `worry-eulkka-bwa`; resolver: `reason-gi-ttaemune`, `purpose-gi-wihae`, `while-at-it-neun-gime`, `additive-and-contrastive-neun-de-daga-banmyeon`, `assumption-eul-tenikka`, `written-concessives-eundeul-geonman` | Cause (-아서, -(으)니까, -기 때문에), purpose (-(으)러, -(으)려고, -기 위해서, -도록), concession (-아/어도, -더라도, -는데도, -(으)ㄴ들) |
| G19 | Relative clauses | `adjectives-before-nouns`, `relative-clauses-neun-eun-eul`, `retrospective-deon-recognition`, `retrospective-deon-production` | Prenominal, no relative pronoun |
| G20 | Complement clauses, reported speech, indirect questions | `nominalisers-gi-geot`, `reported-speech`, `nominal-ending-eum`, added: `embedded-question-neunji`, `belief-neun-jul-alda` | |
| G21 | Conditionals | `if-eumyeon`, `regret-eul-geol`, added: `counterfactual-and-hypothetical` | |
| G22 | Voice and valency | `passive-verbs-common`, `passive-suffixes`, `causative-suffixes`, `doing-for-a-juda` (benefactive) | Reciprocal 서로 in `reflexive-jagi-jasin` (added) |
| G23 | Mood, evidentials | `retrospective-deon-recognition`/`-production` (-더-), `ending-gunyo-and-ne`, `sentence-endings-neyo-jiyo`, `seems-na-boda-na-yo`, `reported-speech` (hearsay -대요), added: `conjecture-and-intent-gess` | Korean has evidential-like endings rather than a subjunctive |
| G24 | Non-finite forms | `nominalisers-gi-geot`, `nominal-ending-eum`, `relative-clauses-neun-eun-eul`, the connective (converb) concepts, added: `adverbs-ge-and-hi` | |
| G25 | Information structure | `sov-verb-final`, `topic-particle-eun-neun`, `topic-vs-subject-contrast`, `particles-do-man`, added: `scrambling-afterthought-and-clefts` | |
| G26 | Word formation | `sino-korean-roots`, `word-building`, `common-verbs` (하다 verbs), `nominalisers-gi-geot`, added: `mimetic-words` (reduplicated ideophones) | |
| G27 | Discourse and sentence-final particles | `sentence-endings-neyo-jiyo`, `spoken-endings-geodeun-janayo`, `ending-gunyo-and-ne`, `background-neunde`, `exclamatory-and-rhetorical-endings` (resolver: re-levelled to B2), `spoken-fillers`, added: `polite-yo-on-fragments`, `soft-questions-nayo-eunga`; resolver: `near-miss-and-pretence` | |
| G28 | Ellipsis, cohesion, reference | `particle-dropping-in-speech`, `written-cohesion`, `reformulating`, added: `ellipsis-and-zero-reference` | |
| G29 | Honorific and politeness morphology | `speech-levels-overview`, `honorific-si`, `honorific-vocabulary`, `hapnida-style`, `workplace-honorifics`, added: `humble-object-honorifics` | Subject, object and addressee honorifics all covered; the middle levels 하오체 and 하게체 are recognised at C2 in `literary-grammar-recognition` (resolver) |
| G30 | Literary, archaic, formal-written grammar | `plain-written-style`, `written-connectives`, `literary-and-journalistic-register`, `literary-grammar-recognition` (re-described: 하오체, 하게체, 해라체 imperative), `hanja-in-headlines-recognition`; resolver: `written-concessives-eundeul-geonman`, `inevitability-gi-maryeonida` | C1–C2 grammar now has productive concepts too (review A3) |

### Pronunciation

| # | Area | Covered by | Note |
|---|---|---|---|
| P1 | Segments and hard contrasts | `three-way-stop-contrast`, `korean-vowel-contrasts`, `liquid-l-and-flap`, `script-batchim-basics` | |
| P2 | Stress, length, tone, pitch accent | `phrase-intonation-ko` | Seoul Korean has no lexical stress or tone; vowel length is lost for most younger speakers [I]; Gyeongsang pitch accent is recognition (`regional-accents`) |
| P3 | Connected speech | `script-linking-resyllabification`, `script-sound-change-preview`, `nasalisation-assimilation`, `tensification`, `h-aspiration-and-weakening`, `palatalisation-and-n-insertion`, `liquidisation-and-rare-changes`, `seoul-colloquial-sound-shifts` | 사이시옷 is the spelling cue for compound tensification and n-insertion (resolver) |
| P4 | Intonation | `question-intonation`, `phrase-intonation-ko`, `expressive-intonation`, `prosody-for-precision` | Recognition mastery only until audio scoring exists. `cando.b2.phonology` (clear, natural pronunciation) is cited only by `seoul-colloquial-sound-shifts`, which is recognition: B2 pronunciation production waits for the pronunciation card's audio scoring (open item, §5) |
| P5 | Script–sound mapping, reading aloud | The 12 `script-` concepts at A1, `script-double-batchim` (A2), `alphabet-and-spelling-aloud` | |
| P6 | Regional accents | `regional-dialect-recognition`, `regional-accents` | |

### Vocabulary

| # | Area | Covered by | Note |
|---|---|---|---|
| V1 | Shared vocabulary ids | All 103 shared ids of `can-do.md` §2 are in the map [V computed] | |
| V2 | Cumulative lemma targets | Map § Vocabulary targets: ~1,000 / 2,000 / 3,500 / 6,000 / 9,000+ / 12,000+ | Rank bands in §4 |
| V3 | Word formation and collocation | `sino-korean-roots`, `word-building`, `verb-noun-collocations`, `sajaseongeo-idioms`, added: `mimetic-words` | 두음법칙 root alternants taught in `sino-korean-roots` (resolver) |
| V4 | Culture-bound vocabulary | `family-vocab`, `address-terms-and-titles`, `food-drink-vocab`, `housing-vocab` (전세, 월세), added: `holidays-and-customs-vocab` | Religion is left to the topic vocabularies *(judgement)* |

### Register

| # | Area | Covered by | Note |
|---|---|---|---|
| R1 | Address and politeness | `greetings-politeness`, `speech-levels-overview`, `address-terms-and-titles`, `hapnida-set-phrases`, `banmal-recognition`, `banmal-production`, `workplace-honorifics` | |
| R2 | Spoken vs written, online writing | `informal-messages`, `plain-written-style`, `online-comments-and-replies`, `online-tone-and-register`, `nominal-ending-eum` | |
| R3 | Varieties and code-switching | `regional-dialect-recognition`, `regional-accents`, `northern-standard-recognition`, `loanwords-and-konglish`, `social-meaning-of-variation` | English insertions are covered by the loanword concepts |
| R4 | Strong language and taboo | `strong-language-awareness` | Recognition only |

### Script and orthography

| # | Area | Covered by | Note |
|---|---|---|---|
| S1 | Script track | `script-hangul-blocks` … `script-reading-fluency` (12 at A1), `script-double-batchim` (A2), `alphabet-and-spelling-aloud`; reading gate on `script-reading-fluency` | Filed as pronunciation (outside level-up, D8) |
| S2 | Typing and input | `script-keyboard-input` | Two-set and ten-key layouts |
| S3 | Reading aids and fading | Map § Reading aids; `script-reading-fluency` | Revised Romanization fades per letter; the pronunciation spelling stays on tap |

### Korean-specific needs beyond the checklist

- **Speech levels as grammar:** `speech-levels-overview`, `hapnida-set-phrases`, `hapnida-style`,
  `banmal-recognition`, `banmal-production`, `plain-written-style`, `register-switching`.
- **Three honorific axes** (subject, object, addressee): `honorific-si`, `honorific-vocabulary`,
  `humble-object-honorifics` (added), speech-level concepts.
- **Two number systems and counters:** `two-number-systems`, `counters-and-native-numbers`,
  `counters-ordinals-and-quantifiers` (added).
- **Particle system and particle dropping:** the A1 particle concepts,
  `particle-dropping-in-speech`, `topic-vs-subject-contrast`.
- **Stem irregulars:** `irregular-b-and-d`, `irregular-eu-reu-and-l`, `irregular-s-and-h`.
- **Spelling against sound:** the seven sound-change concepts (P3).
- **Evidential-like endings:** -네요, -군요, -더라고요, -대요, -나 보다, -겠-.
- **Reduplication and ideophones:** `mimetic-words` (added).
- **Sino-Korean layer and Hanja:** `sino-korean-roots`, `word-building`, `sajaseongeo-idioms`,
  `hanja-in-headlines-recognition`.
- **Konglish:** `loanwords-and-konglish`, `false-friends`.
- **Not applicable:** grammatical gender, noun classes, articles, lexical tone, serial verbs
  (Korean chains verbs with connective endings instead, covered under G18 and G24).

---

## §2 Grammar and usage notes, per concept

**Mastery profiles** (added by the resolver, 9 Dec 2026, reviews B3 and B4). Every block ends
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

### A1

#### `sov-verb-final` · A1 · grammar
- **Form:** predicate last; arguments before it in a free order marked by particles; pro-drop of any argument recoverable from context.
- **Meaning and use:** the frame every other concept fills. Natives omit 저 and 너-type pronouns in most turns; order shifts mark emphasis (B2 `scrambling-afterthought-and-clefts`).
- **Typical errors:** en, es, fr, pt-BR speakers put the verb second and keep every pronoun; zh-Hans speakers keep verb–object order. hi speakers transfer verb-final order well.
- **Teach and test:** tile ordering with particle-marked chunks; recognition that two orders mean the same; mastery = verb-final in free production across 10 items.
- **Mastery profile:** G.

#### `copula-ieyo-yeyo` · A1 · grammar
- **Form:** 이에요 after a consonant-final noun, 예요 after a vowel; negative 아니에요 (with 이/가 on the noun); 입니다 in set formal phrases.
- **Meaning and use:** "X is Y" for identity and classification only; never for adjectives (they are predicates) or location (있다).
- **Typical errors:** using the copula with adjectives (all native languages); 이에요/예요 allomorph swapped; es and pt-BR speakers reach for the copula for location (ser/estar transfer).
- **Teach and test:** contrast cards copula vs 있다 vs adjective predicate; allomorph choice by final consonant; mastery = correct allomorph and no copula on adjectives in production.
- **Mastery profile:** G.

#### `topic-particle-eun-neun` · A1 · grammar
- **Form:** 은 after a consonant, 는 after a vowel; spoken contraction ㄴ on some pronouns (recognition).
- **Meaning and use:** A1 scope is "as for me", changing topic and simple contrast; the full topic/subject split is B1 (`topic-vs-subject-contrast`).
- **Typical errors:** treating 은/는 as a subject marker (all); overuse in every clause (en, es); zh-Hans speakers sometimes do better by analogy with topic-prominence.
- **Teach and test:** chunk in self-introduction first, then contrast pairs; mastery = correct allomorph and topic use in self-introduction and topic change.
- **Mastery profile:** G.

#### `subject-particle-i-ga` · A1 · grammar
- **Form:** 이 after a consonant, 가 after a vowel; irregular 제가, 내가, 네가 (often said like 니가), 누가.
- **Meaning and use:** subject of 있다/없다, adjectives and new information; question-word subjects always take 이/가.
- **Typical errors:** 저가 for 제가 (all); answering a 누가 question with 은/는 (en, es, fr).
- **Teach and test:** fill-the-particle tiles with 있다 and adjectives; the irregular forms as whole words; mastery = 이/가 with question-word subjects and existence predicates.
- **Mastery profile:** G.

#### `object-particle-eul-reul` · A1 · grammar
- **Form:** 을 after a consonant, 를 after a vowel; spoken ㄹ contraction after vowels (recognition).
- **Meaning and use:** direct object; also with some motion goals and in 좋아하다 vs 좋다 (`likes-and-dislikes`). Dropped constantly in casual speech.
- **Typical errors:** marking objects of 좋다/싫다 with 을/를 instead of 이/가 (all); allomorph errors.
- **Teach and test:** tiles with transitive verbs; contrast with 좋다; mastery = correct particle with the 20 commonest transitive verbs.
- **Mastery profile:** G.

#### `particle-dropping-in-speech` · A1 · grammar
- **Form:** zero in place of 이/가, 을/를 and sometimes 은/는 and 의 in casual speech.
- **Meaning and use:** natural in casual and messenger registers; dropping in formal writing or with 에/에서 changes meaning or sounds wrong.
- **Typical errors:** learners either never drop (stiff) or drop 에/에서 too (es, pt-BR by analogy with prepositions omitted in fast speech).
- **Teach and test:** listening first: restore the dropped particle in a caption line (recall); then one casual-register task in which drops of 이/가 and 을/를 are accepted and a dropped 에/에서 is marked. Mastery = restore the dropped particle at ≥ 90% over 10 items on two days, plus one casual production with no 에/에서 drop.
- **Mastery profile:** G.

#### `predicate-stem-and-dictionary-form` · A1 · grammar
- **Form:** stem + -다 (dictionary form); stem + ending in use; vowel-final vs consonant-final stems drive allomorphy.
- **Meaning and use:** the analysis the dictionary, tap-to-learn and every ending rely on; adjectives are descriptive verbs.
- **Typical errors:** looking up conjugated forms (all); adding a copula to adjectives (en, fr, es, pt-BR, hi).
- **Teach and test:** stem-extraction drills from tapped words; mastery = correct stem and -다 form for 20 common predicates.
- **Mastery profile:** G.

#### `polite-haeyo-present` · A1 · grammar
- **Form:** -아요 after stems with ㅏ or ㅗ in the last syllable, -어요 elsewhere, 해요 for 하다; contractions ㅏ+아 → ㅏ, ㅓ+어 → ㅓ, ㅗ+아 → ㅘ, ㅜ+어 → ㅝ, ㅣ+어 → ㅕ, ㅚ+어 → ㅙ (되어요 → 돼요), ㅐ and ㅔ absorb 어; the ㅡ-drop stems (바빠요-type) are irregular and wait for A2 (`irregular-eu-reu-and-l`).
- **Meaning and use:** the default polite style for adults; one form for statement, question, command and suggestion, separated by intonation and context. Present covers habitual and near future.
- **Typical errors:** uncontracted forms (all; readable but marked); vowel-harmony choice after ㅗ vs ㅜ; 되요 for 돼요 (all, and many natives: spelling note); zh-Hans learners leaving the bare stem.
- **Teach and test:** contraction table as a reveal card, then 30 frequent verbs; mastery = correct contracted form for unseen regular stems.
- **Mastery profile:** G.

#### `past-tense-ass-eoss` · A1 · grammar
- **Form:** -았- / -었- / 했- + 어요, with the same contractions as the present.
- **Meaning and use:** completed events and also states now holding after a change for some verbs (marrying, resembling, putting on), noted for recognition.
- **Typical errors:** harmony slips; tensing the next consonant missed in pronunciation; en speakers using past for present states of 결혼하다-type verbs the other way round.
- **Teach and test:** "what I did" posts; mastery = correct past on unseen regular stems and in a short post.
- **Mastery profile:** G.

#### `future-eul-geoyeyo` · A1 · grammar
- **Form:** -(으)ㄹ 거예요, spoken with tensing on the 거 [꺼]; spoken short -(으)ㄹ 거야 in banmal (recognition).
- **Meaning and use:** plans and predictions about others; with first person it states a plan, not a promise (`promise-eulgeyo`).
- **Typical errors:** omitting the ㄹ; writing 꺼 for 거 (spelling note only); confusing with -(으)ㄹ게요 later.
- **Teach and test:** plans for the weekend from a picture schedule; mastery = correct form for unseen stems incl. ㄹ-final stems.
- **Mastery profile:** G.

#### `negation-an-mot` · A1 · grammar
- **Form:** 안 + predicate, 못 + verb; for noun+하다 verbs the negator goes before 하다; 못 + ㅎ sounds [모태] (`h-aspiration-and-weakening`).
- **Meaning and use:** 안 = will not / does not; 못 = cannot or could not. 못 is not used with adjectives.
- **Typical errors:** 안 before the noun of a 하다 verb (all); 못 with adjectives; es speakers using 안 for inability.
- **Teach and test:** paired pictures (did not want vs could not); mastery = correct placement with 하다 verbs and the 안/못 choice.
- **Mastery profile:** G.

#### `existence-itda-eopda` · A1 · grammar
- **Form:** 있다 / 없다 with 이/가; honorific 계시다 for people (A2).
- **Meaning and use:** there is, is located, have; 맛있다 / 재미있다 compounds as lexical items.
- **Typical errors:** using the copula for location (es, pt-BR); using 가지다 for "have" (en) where natives use 있다.
- **Teach and test:** convenience-store "do you have" items; mastery = 있다/없다 for possession and location in role play.
- **Mastery profile:** G.

#### `location-particle-e` · A1 · grammar
- **Form:** 에 after any noun, with no spoken variant of its own (the possessive 의 is the particle said [에], `possessive-ui-and-je`).
- **Meaning and use:** static location with 있다, destination with motion verbs, time points (not with 오늘, 어제, 내일).
- **Typical errors:** 에 on 오늘/어제 (all); 에 for place of action (en, fr, es "in/à/en"); 에 and 의 confused in spelling because they sound alike (all; spelling note).
- **Teach and test:** sort cards by function; mastery = correct 에 for location, destination and clock time.
- **Mastery profile:** G.

#### `action-place-eseo` · A1 · grammar
- **Form:** 에서; spoken 서 after 여기, 거기, 어디 (recognition).
- **Meaning and use:** place where an action happens and source "from"; contrast with 에 is the A1 classic.
- **Typical errors:** 에 with action verbs (all); 에서 with 있다 (overcorrection).
- **Teach and test:** minimal contrast pairs by verb type; mastery = 85% correct on 에 vs 에서 choice across verbs.
- **Mastery profile:** G.

#### `particles-do-man` · A1 · grammar
- **Form:** 도 and 만 replace 이/가 and 을/를; stack after other particles (에도, 에서만).
- **Meaning and use:** also / even; only.
- **Typical errors:** keeping 을/를 before 도 (all); 만 with a negative where 밖에 is natural (A2 `indefinites-and-negative-polarity`).
- **Teach and test:** "me too" chunk first; mastery = replacement vs stacking correct.
- **Mastery profile:** G.

#### `particles-hago-rang-wa` · A1 · grammar
- **Form:** 하고; (이)랑 by final consonant; 와/과 written (과 after consonant); with 같이 for "together with".
- **Meaning and use:** noun coordination and companion; speech uses 하고/랑, news and writing 와/과.
- **Typical errors:** using these to join clauses (all; that is -고); allomorph swap in 와/과 (reversed to the usual pattern).
- **Teach and test:** register-sorted chunk cards; mastery = choose spoken vs written form for the task register.
- **Mastery profile:** G.

#### `possessive-ui-and-je` · A1 · grammar
- **Form:** 의 [에] in speech, often dropped; 제 (저+의), 내 (나+의), 네 (너+의, said 니).
- **Meaning and use:** possession and relation; 우리 replaces "my" for family and home (`personal-pronouns-ko`).
- **Typical errors:** overusing 의 in every phrase (all; sounds written); 저의 in speech where 제 is natural.
- **Teach and test:** name and family introduction; mastery = 제 / 내 by speech level, 의 dropped in simple pairs.
- **Mastery profile:** G.

#### `demonstratives-i-geu-jeo` · A1 · grammar
- **Form:** 이 / 그 / 저 + noun; spoken 이거, 그거, 저거; places 여기, 거기, 저기; subject forms 이게, 그게, 저게.
- **Meaning and use:** near the speaker / near the listener or already mentioned / far from both. 그 also refers back in discourse.
- **Typical errors:** two-way systems (en, zh-Hans, fr) collapse 그 and 저; es and pt-BR speakers map este/ese/aquel well.
- **Teach and test:** pointing tasks in a picture with two people; mastery = correct three-way choice and 그 for previously mentioned items.
- **Mastery profile:** G.

#### `question-words-ko` · A1 · grammar
- **Form:** 뭐 (무엇), 누구 (누가 as subject), 어디, 언제, 왜, 어떻게, 몇 + counter, 얼마, 어느, 무슨.
- **Meaning and use:** in situ, with rising or falling intonation; the same words are indefinites at A2.
- **Typical errors:** fronting the question word (en, es, fr, pt-BR); 몇 without a counter; 무슨 vs 어느 confusion.
- **Teach and test:** information-gap tasks; mastery = in-situ questions with correct 누가 and 몇 + counter.
- **Mastery profile:** G.

#### `want-to-go-sipda` · A1 · grammar
- **Form:** -고 싶다 (first and second person); -고 싶어 하다 (third person).
- **Meaning and use:** desire to do; with nouns natives use other frames (원하다 is formal).
- **Typical errors:** -고 싶다 directly with nouns (en); -고 싶다 for third persons (all).
- **Teach and test:** wish lists; mastery = person restriction respected.
- **Mastery profile:** G.

#### `can-eul-su-itda` · A1 · grammar
- **Form:** -(으)ㄹ 수 있다 / 없다; 수 is a bound noun (spacing note).
- **Meaning and use:** possibility and ability; natives often use 못 for "cannot" in speech.
- **Typical errors:** ㄹ-stem allomorph errors; overuse where -(으)ㄹ 줄 알다 is natural for skills (A2).
- **Teach and test:** "can you" survey; mastery = correct form for vowel, consonant and ㄹ stems.
- **Mastery profile:** G.

#### `please-juseyo-and-seyo` · A1 · grammar
- **Form:** noun + 주세요; stem + -(으)세요 as an unanalysed chunk.
- **Meaning and use:** ordering and polite instructions; the honorific -시- analysis waits for A2.
- **Typical errors:** -(으)세요 used about oneself (all; it honours the subject); 주세요 added after a verb without -아/어 (A2 `doing-for-a-juda`).
- **Teach and test:** café and convenience-store role plays; mastery = correct requests in a transaction task.
- **Mastery profile:** G.

#### `connective-go-and` · A1 · grammar
- **Form:** stem + -고; tense marked once at the end (in sequence use).
- **Meaning and use:** and / and then; tense-neutral clause linking.
- **Typical errors:** using 하고 or 그리고 inside a clause chain (all); putting past on every clause.
- **Teach and test:** daily-routine chains; mastery = two-clause chains with the tense at the end.
- **Mastery profile:** G.

#### `counters-and-native-numbers` · A1 · grammar
- **Form:** noun + native number (한, 두, 세, 네, 스무 before counters) + counter (개, 명, 살, 시, 잔, 병).
- **Meaning and use:** counting things, people, age, hours and drinks; order is noun–number–counter.
- **Typical errors:** Sino-Korean numbers with native counters (all); 하나 for 한 before a counter; zh-Hans and ja-speakers' number–counter–noun order (zh is a positive transfer for the classifier idea).
- **Teach and test:** shopping and café counts; mastery = correct number system and shortened forms for the six counters.
- **Mastery profile:** G.

#### `adjectives-before-nouns` · A1 · grammar
- **Form:** adjective stem + -(으)ㄴ; 있다/없다 compounds take -는 (맛있는-type).
- **Meaning and use:** attributive adjectives; the same ending family as relative clauses (A2).
- **Typical errors:** using the haeyo form before the noun (all); -는 on ordinary adjectives.
- **Teach and test:** describe-the-picture; mastery = correct ending for consonant, vowel and 있다-type stems.
- **Mastery profile:** G.

#### `personal-pronouns-ko` · A1 · grammar
- **Form:** 저 / 나, 저희 / 우리, 제가 / 내가; 너 (banmal only), 그 and 그녀 (written), 이 분 / 그 사람 in speech.
- **Meaning and use:** humble 저 in haeyo and hapnida, 나 in banmal; 우리 for "my" with family, home, country; second person is usually a name or title (`address-terms-and-titles`).
- **Typical errors:** 당신 for "you" (all, from dictionaries); 나 in polite speech; 그녀 in speech (en, fr); 저희 for "our country" (it humbles the nation, avoided).
- **Teach and test:** self-introduction in haeyo and hapnida. A1 mastery = 저, 저희 and 제가 produced correctly in polite tasks and no 당신; 나 and 내가 recognised only (picking the speech level of a line). Producing 나 forms is proved in `banmal-production` (B1).
- **Mastery profile:** G.

#### `polite-yo-on-fragments` · A1 · grammar
- **Form:** 요 after a noun, adverb, particle phrase or connective ending (after a consonant often heard as 이요 in speech).
- **Meaning and use:** keeps short answers and follow-up questions polite in haeyo; very frequent in service talk.
- **Typical errors:** bare-noun answers to elders (heritage learners, all); adding 요 to banmal forms inconsistently.
- **Teach and test:** short-answer drills in transactions; mastery = polite fragments in role play.
- **Mastery profile:** G.

#### `everyday-vocab` · A1 · vocabulary
- **Scope:** core nouns, pronouns, adverbs and set words for daily life not owned by a topic concept.
- **Size and band:** part of the ~1,000-lemma A1 target, ranks 1–1,000 of the Okiri list (§4); survival words taught whatever their rank.
- **Entry data:** lemma, part of speech, native / Sino-Korean / loan origin, audio, pronunciation spelling where it differs from spelling, gloss per native language.
- **Teach and test:** tap-to-learn plus spaced review; mastery = recognition and recall in context.
- **Mastery profile:** V.

#### `two-number-systems` · A1 · vocabulary
- **Scope:** native 하나 to 아흔아홉 and Sino-Korean 일 to 억; which domain takes which system.
- **Size and band:** about 40 forms, pinned as a hand list (§4).
- **Entry data:** both systems, the shortened attributive forms, the domain list (age, hours, counters vs money, dates, minutes, floors, phone numbers).
- **Teach and test:** domain sorting; mastery = correct system across 20 mixed items. International age (만 나이) is the legal standard since 2023 [I]; note it in the age item.
- **Mastery profile:** V.

#### `numbers-time` · A1 · vocabulary
- **Scope:** prices with 원, 천 and 만 (ten-thousand grouping), clock time, dates in year–month–day order.
- **Size and band:** hand list, ~25 items.
- **Entry data:** numeral, unit, the 만 grouping shown as a reading aid for large numbers.
- **Teach and test:** price listening; mastery = correct reading of prices up to 100,000 won and clock times.
- **Mastery profile:** V.

#### `family-vocab` · A1 · vocabulary
- **Scope:** immediate family; older-sibling words by speaker's gender (언니, 오빠, 누나, 형); honorific forms for others' family from A2.
- **Size and band:** ~25 lemmas; mostly top 2,000.
- **Entry data:** lemma, who says it (speaker gender), plain vs honorific counterpart, use as an address term.
- **Teach and test:** family-tree tasks from the learner's own perspective; mastery = correct sibling term for speaker gender.
- **Mastery profile:** V.

#### `food-drink-vocab` · A1 · vocabulary
- **Scope:** dishes, drinks, meals (밥 as meal), restaurant words, side dishes.
- **Size and band:** ~80 lemmas, A1–A2 bands.
- **Entry data:** lemma, loan or native origin, counter used (`counters-and-native-numbers`).
- **Teach and test:** menu reading; mastery = order and understand a menu.
- **Mastery profile:** V.

#### `home-vocab` · A1 · vocabulary
- **Scope:** rooms, furniture, objects, floor heating, shoes off at the entrance.
- **Size and band:** ~50 lemmas.
- **Entry data:** lemma, origin, image.
- **Teach and test:** picture labelling; mastery = recall of 30 items.
- **Mastery profile:** V.

#### `colors-vocab` · A1 · vocabulary
- **Scope:** colour adjectives (빨갛다-type, ㅎ irregular, B1) and colour nouns with 색.
- **Size and band:** ~15 lemmas.
- **Entry data:** adjective and 색 noun forms; irregular flag.
- **Teach and test:** colour nouns first, adjective forms after `adjectives-before-nouns`; mastery = describing clothes by colour.
- **Mastery profile:** V.

#### `body-vocab` · A1 · vocabulary
- **Scope:** body parts; 아프다 with the body part as subject.
- **Size and band:** ~30 lemmas.
- **Entry data:** lemma, image; homonym notes (배 belly / boat / pear).
- **Teach and test:** pharmacy role play; mastery = say where it hurts.
- **Mastery profile:** V.

#### `clothing-vocab` · A1 · vocabulary
- **Scope:** garments and the wearing verbs by body part (입다, 신다, 쓰다, 끼다, 차다, 하다).
- **Size and band:** ~35 lemmas.
- **Entry data:** lemma, the wearing verb it takes, loan origin.
- **Teach and test:** match garment to verb; mastery = correct verb for 15 items.
- **Mastery profile:** V.

#### `weather-vocab` · A1 · vocabulary
- **Scope:** weather, temperature (Celsius), seasons, fine dust (미세먼지) [I].
- **Size and band:** ~30 lemmas.
- **Entry data:** lemma, irregular flag (덥다, 춥다 are ㅂ irregular).
- **Teach and test:** weather app reading; mastery = describe today's weather.
- **Mastery profile:** V.

#### `places-town-vocab` · A1 · vocabulary
- **Scope:** shops, transit, public buildings and their signs.
- **Size and band:** ~50 lemmas; mostly Sino-Korean compounds.
- **Entry data:** lemma, Sino-Korean root marks for later `sino-korean-roots`.
- **Teach and test:** sign reading after the script gate; mastery = find places on a map task.
- **Mastery profile:** V.

#### `directions-vocab` · A1 · vocabulary
- **Scope:** position nouns (앞, 뒤, 옆, 위, 아래, 안, 밖) + 에, left/right, exit numbers.
- **Size and band:** ~20 lemmas.
- **Entry data:** lemma; the noun–position–particle order.
- **Teach and test:** follow directions on a map; mastery = give and follow two-step directions.
- **Mastery profile:** V.

#### `jobs-vocab` · A1 · vocabulary
- **Scope:** common jobs; titles used as address (선생님, 기사님).
- **Size and band:** ~30 lemmas.
- **Entry data:** lemma, whether used as an address term with 님.
- **Teach and test:** introductions; mastery = state own and others' jobs.
- **Mastery profile:** V.

#### `days-months-seasons` · A1 · vocabulary
- **Scope:** weekdays, months (Sino-Korean + 월, irregular 유월, 시월), dates, seasons.
- **Size and band:** ~30 items, hand list.
- **Entry data:** lemma, pronunciation spelling for 유월 and 시월.
- **Teach and test:** calendar tasks; mastery = read and say dates.
- **Mastery profile:** V.

#### `common-adjectives` · A1 · vocabulary
- **Scope:** the 60 most frequent descriptive verbs and opposites.
- **Size and band:** ranks within the A1 band.
- **Entry data:** lemma (-다), haeyo form, irregular class.
- **Teach and test:** opposite pairs; mastery = recall plus correct haeyo form.
- **Mastery profile:** V.

#### `common-verbs` · A1 · vocabulary
- **Scope:** the 80 most frequent action verbs, including the noun + 하다 family.
- **Size and band:** ranks within the A1 band; 하다 verbs counted as one lemma (§4).
- **Entry data:** lemma, haeyo form, transitivity, irregular class.
- **Teach and test:** picture-verb matching; mastery = recall plus correct haeyo and past forms.
- **Mastery profile:** V.

#### `script-hangul-blocks` · A1 · pronunciation
- **Contrast:** the block principle: initial + vowel (+ final); silent ㅇ in the empty initial slot.
- **Scoring:** recognition and build items (`build` card, `non-latin-foundation.md` §2.2) [V-doc].
- **Minimal-pair families:** blocks differing in layout only (tall vs flat vowel placement).
- **Teach and test:** sound first with three vowel blocks; mastery = build any CV block from jamo.
- **Mastery profile:** S.

#### `script-basic-vowels` · A1 · pronunciation
- **Contrast:** ㅏ ㅓ ㅗ ㅜ ㅡ ㅣ and the y-glide set ㅑ ㅕ ㅛ ㅠ.
- **Scoring:** recognition by sound and shape; audio scoring of ㅓ/ㅗ and ㅡ/ㅜ later (`korean-vowel-contrasts`).
- **Minimal-pair families:** ㅓ/ㅗ, ㅜ/ㅡ, plain/y-glide.
- **Teach and test:** per-letter romanisation for three exposures; mastery = two correct recognitions per letter (map, § Reading aids).
- **Mastery profile:** S.

#### `script-basic-consonants` · A1 · pronunciation
- **Contrast:** 14 basic consonants by shape family; ㅋ, ㅌ and ㅊ are ㄱ, ㄷ and ㅈ with an added stroke, and ㅍ is a related shape learnt on its own (it is not ㅂ plus a stroke).
- **Scoring:** recognition; production through typing.
- **Minimal-pair families:** ㄱ/ㅋ, ㄷ/ㅌ, ㅂ/ㅍ, ㅈ/ㅊ; ㅇ initial vs final.
- **Teach and test:** frequency order from the map; mastery = two correct recognitions per letter, plus hear-and-type for each letter (profile S).
- **Mastery profile:** S.

#### `script-tense-consonants` · A1 · pronunciation
- **Contrast:** ㄲ ㄸ ㅃ ㅆ ㅉ as one tense sound.
- **Scoring:** recognition; the sound is scored in `three-way-stop-contrast`.
- **Minimal-pair families:** plain / aspirated / tense triplets.
- **Teach and test:** shape is easy, so one round; mastery = triplet identification in reading.
- **Mastery profile:** S.

#### `script-compound-vowels` · A1 · pronunciation
- **Contrast:** ㅐ ㅔ ㅒ ㅖ ㅘ ㅙ ㅚ ㅝ ㅞ ㅟ ㅢ; ㅐ=ㅔ and ㅙ=ㅚ=ㅞ in Seoul speech; ㅢ varies by position (said [이] after a consonant, [에] as the possessive).
- **Scoring:** reading recognition only; merged pairs are spelling knowledge, not a sound test.
- **Minimal-pair families:** none for ㅐ/ㅔ in sound; spelling pairs by word.
- **Teach and test:** built from known parts; mastery = reading and typing compound vowels.
- **Mastery profile:** S.

#### `script-batchim-basics` · A1 · pronunciation
- **Contrast:** final consonants neutralise to seven sounds [k̚ n t̚ l m p̚ ŋ].
- **Scoring:** reading-aloud recognition; ASR cannot see neutralisation (spelling transcript).
- **Minimal-pair families:** finals that sound alike (ㅅ ㅈ ㅊ ㅌ ㄷ ㅎ as [t̚]).
- **Teach and test:** "which final do you hear" with spelling reveal; mastery = predict the final sound.
- **Mastery profile:** S.

#### `script-linking-resyllabification` · A1 · pronunciation
- **Contrast:** final consonant moves into a following silent-ㅇ syllable.
- **Scoring:** listening–reading match; the pronunciation spelling shows it.
- **Minimal-pair families:** word + particle pairs (consonant-final noun + vowel particle).
- **Teach and test:** reading aloud with the `reveal` card; mastery = read linked forms aloud at normal speed.
- **Mastery profile:** S.

#### `script-confusable-letters` · A1 · pronunciation
- **Contrast:** the confusable sets in the map (ㅓ/ㅗ, ㅜ/ㅡ, ㅐ/ㅔ, triplets, ㅇ/ㅎ, ㄹ/ㄷ handwriting).
- **Scoring:** recognition, timed.
- **Minimal-pair families:** as listed; drawn only from real high-frequency words.
- **Teach and test:** `confusable` card; mastery = 90% under time.
- **Mastery profile:** S.

#### `script-sound-change-preview` · A1 · pronunciation
- **Contrast:** the nasalised -ㅂ니다 [-ㅁ니다] and ㅎ weakening, previewed.
- **Scoring:** recognition only.
- **Minimal-pair families:** spelling vs pronunciation-spelling pairs.
- **Teach and test:** `reveal` card on real captions; mastery = recognise the two changes in listening.
- **Mastery profile:** S.

#### `script-handwriting-strokes` · A1 · pronunciation
- **Contrast:** stroke order and direction; block proportions.
- **Scoring:** tracing matcher (`non-latin-foundation.md` §3.2) [V-doc]; not counted for level-up.
- **Minimal-pair families:** n/a.
- **Teach and test:** tracing the 24 basic letters and 100 frequent blocks (map table); mastery = matcher pass on all basic letters.
- **Mastery profile:** S.

#### `script-keyboard-input` · A1 · pronunciation
- **Contrast:** two-set layout (consonants left, vowels right, Shift for doubles); ten-key recognised.
- **Scoring:** typed answers in Hangul.
- **Minimal-pair families:** n/a.
- **Teach and test:** typing races on known words; mastery = type 10 dictated words without romanised input.
- **Mastery profile:** S.

#### `script-reading-fluency` · A1 · pronunciation
- **Contrast:** whole-word decoding without romanisation.
- **Scoring:** timed reading of signs and captions; the A1 reading gate.
- **Minimal-pair families:** n/a.
- **Teach and test:** after all letter groups are proved; mastery = the gate in `non-latin-foundation.md` §2.4 [V-doc].
- **Mastery profile:** S.

#### `alphabet-and-spelling-aloud` · A1 · pronunciation
- **Contrast:** letter names (기역, 니은, 디귿 …) and spelling by block.
- **Scoring:** listening recognition of spelled names; transcript check of spelled-out input.
- **Minimal-pair families:** irregular letter names (기역, 디귿, 시옷).
- **Teach and test:** spell your name, then write foreign names in Hangul; mastery = spell and understand a spelled name.
- **Mastery profile:** S.

#### `three-way-stop-contrast` · A1 · pronunciation
- **Contrast:** lax / aspirated / tense for ㄱ ㄷ ㅂ ㅈ; in Seoul speech lax vs aspirated is carried mainly by pitch on the following vowel (low after lax, high after aspirated and tense) [I].
- **Scoring:** transcript only where the series change yields another word; audio scoring later.
- **Minimal-pair families:** ㅂ/ㅍ/ㅃ + vowel; ㄷ/ㅌ/ㄸ + vowel; ㄱ/ㅋ/ㄲ + vowel; ㅈ/ㅊ/ㅉ + vowel; word-medial voicing of lax stops.
- **Teach and test:** hear-and-pick triplets, then shadowing; mastery tracked but outside level-up (D8).
- **Mastery profile:** P.

#### `korean-vowel-contrasts` · A1 · pronunciation
- **Contrast:** ㅓ [ʌ] vs ㅗ [o], ㅡ [ɯ] vs ㅜ [u]; ㅐ/ㅔ merged.
- **Scoring:** transcript where a different word results; otherwise audio later.
- **Minimal-pair families:** 어/오 and 으/우 in one-syllable words.
- **Teach and test:** lip-rounding cue cards; mastery = 85% hear-and-pick.
- **Mastery profile:** P.

#### `liquid-l-and-flap` · A1 · pronunciation
- **Contrast:** ㄹ as flap [ɾ] between vowels and initially, [l] in finals and for ㄹㄹ.
- **Scoring:** audio later; transcript cannot see it.
- **Minimal-pair families:** single vs double ㄹ across a syllable boundary.
- **Teach and test:** es and hi speakers transfer the flap; en speakers need final [l] without velarisation. Mastery (recognition, achievable today) = hear-and-pick single vs double ㄹ at ≥ 90% over 10 items on two days; production waits for audio scoring.
- **Mastery profile:** P.

#### `question-intonation` · A1 · pronunciation
- **Contrast:** final rise (yes/no question) vs fall (statement) on the same haeyo form; wh-questions often fall.
- **Scoring:** pitch from audio later; transcript cannot score it.
- **Minimal-pair families:** same form, two melodies.
- **Teach and test:** hear-and-pick statement vs question; mastery = 90% recognition on two days. Production is practised by shadowing and is not part of mastery until the pronunciation card can score pitch.
- **Mastery profile:** P.

#### `introducing-yourself` · A1 · phrasing
- **Situation:** first meeting; age and job are asked early because they set speech levels.
- **Frame:** name + copula, nationality, job, the set greetings for "nice to meet you" (hapnida chunk).
- **Register boundary:** haeyo or hapnida with strangers; never banmal.
- **Teach and test:** role play with an AI partner; mastery = four facts plus set phrases at the right level.
- **Mastery profile:** F.

#### `likes-and-dislikes` · A1 · phrasing
- **Situation:** small talk about food, music, hobbies.
- **Frame:** object + 을/를 + 좋아하다 / 싫어하다 vs subject + 이/가 + 좋다 / 싫다.
- **Register boundary:** both in haeyo; 싫다 to someone's face is blunt.
- **Teach and test:** survey tasks; mastery = correct particle for each verb.
- **Mastery profile:** F.

#### `everyday-transactions` · A1 · phrasing
- **Situation:** café, convenience store, card payment, the cashier's set questions (bag, receipt, points).
- **Frame:** noun + counter + 주세요; 얼마 questions; 네 / 아니요 short answers with 요.
- **Register boundary:** customers speak haeyo; staff speak hapnida and honorific forms, often hyper-polite (recognition).
- **Teach and test:** listen-and-respond simulation; mastery = complete a purchase.
- **Mastery profile:** F.

#### `simple-online-posts` · A1 · phrasing
- **Situation:** a short post, a reaction, a sign-up form (family name first).
- **Frame:** past haeyo + liking verbs; reaction chunks.
- **Register boundary:** haeyo to the public; chat abbreviations are A2.
- **Teach and test:** write a three-line post; mastery = understandable post with correct tense.
- **Mastery profile:** F.

#### `relaying-simple-information` · A1 · phrasing
- **Situation:** passing on a time, price or place from a sign or message.
- **Frame:** noun + copula / 있어요 with numbers.
- **Register boundary:** haeyo.
- **Teach and test:** sign-to-friend mediation items; mastery = accurate relay of one fact.
- **Mastery profile:** F.

#### `greetings-politeness` · A1 · register
- **Situation:** greeting, thanks, apology, leave-taking, the shop welcome; bows.
- **Frame:** the 안녕하세요 family; different goodbye for the one leaving vs the one staying; the everyday welcome 어서 오세요 (haeyo with honorific -세요), heard on entering any shop.
- **Register boundary:** hapnida chunks for thanks and apology with strangers; banmal greetings recognised only.
- **Teach and test:** scenario choice of goodbye; mastery = correct leaving/staying goodbye.
- **Mastery profile:** F.

#### `speech-levels-overview` · A1 · register
- **Situation:** every utterance chooses a level for the listener.
- **Frame:** haeyo (default), hapnida (formal, public), banmal (close or younger), shown on the speech-level card. Sohn describes six levels; the two middle ones, 하오체 and 하게체, survive in historical drama and with some older speakers and are recognised at C2 (`literary-grammar-recognition`). Okiri produces three [I].
- **Register boundary:** learner produces haeyo; hears all three.
- **Teach and test:** identify the level of a caption line; mastery = 90% level identification.
- **Mastery profile:** F.

#### `hapnida-set-phrases` · A1 · register
- **Situation:** thanks, apologies, the formal shop welcome, announcements.
- **Frame:** fixed -ㅂ니다 chunks (감사합니다, 죄송합니다), not analysed until A2; the formal welcome 어서 오십시오 recognised (the everyday 어서 오세요 is haeyo-style and sits in `greetings-politeness`).
- **Register boundary:** usable with anyone as set phrases.
- **Teach and test:** chunk recall in transactions; mastery = right chunk for the moment.
- **Mastery profile:** F.

#### `address-terms-and-titles` · A1 · register
- **Situation:** addressing people without "you".
- **Frame:** name + 씨 (peers and juniors in polite speech; not for seniors), title + 님, kinship terms for non-relatives (언니, 이모), 저기요 to get attention.
- **Register boundary:** 씨 is wrong upward; 당신 and 너 avoided.
- **Teach and test:** pick the address for a pictured person; mastery = no 씨 upward, no 당신.
- **Mastery profile:** F.

### A2

#### `honorific-si` · A2 · grammar
- **Form:** -(으)시- after the stem; haeyo -(으)세요, past -(으)셨어요, hapnida -(으)십니다; 이시다 after nouns.
- **Meaning and use:** raises the subject (an elder, a customer, a stranger's family), not the listener; used even when the listener is the subject.
- **Typical errors:** honouring oneself (all); omitting it for elders (en, es, fr: politeness is in pronouns there); heritage learners strong in family use, weak with strangers.
- **Teach and test:** contrast cards "who is the subject"; mastery = -시- for elder subjects and never for self across 15 items.
- **Mastery profile:** G.

#### `honorific-vocabulary` · A2 · grammar
- **Form:** suppletive verbs (드시다, 계시다, 주무시다, 돌아가시다) and nouns (연세, 댁, 성함, 진지); particles 께서 (subject), 께 (to), 께서는.
- **Meaning and use:** obligatory with elders in family and service talk; 께서 mostly formal.
- **Typical errors:** 있으시다 vs 계시다 confusion (있으시다 for possessions, 계시다 for presence); 드시다 on oneself.
- **Teach and test:** paired plain/honorific cards; mastery = choose the honorific word for an elder subject.
- **Mastery profile:** G.

#### `hapnida-style` · A2 · grammar
- **Form:** -(스)ㅂ니다, -(스)ㅂ니까, past -았/었습니다; imperative -(으)십시오 and hortative -(으)ㅂ시다 (recognised); said nasalised ([-ㅁ니다]), shown with the pronunciation spelling on the card (`nasalisation-assimilation` is a teaching link, not a prerequisite).
- **Meaning and use:** news, announcements, presentations, military and service scripts; men in formal settings use it more in speech [I].
- **Typical errors:** using it in every sentence and sounding cold (all); -습니다 vs -ㅂ니다 allomorph; hi and pt-BR learners transfer a single formal "you" form and add 당신 (avoid).
- **Teach and test:** convert haeyo to hapnida for a presentation. Mastery = correct -습니다/-ㅂ니다 allomorph in recall and production on two days, and the spoken form [-ㅁ니다] recognised in listening. Pronunciation is not part of mastery until audio scoring exists.
- **Mastery profile:** G.

#### `long-negation-ji-anta` · A2 · grammar
- **Form:** -지 않다, -지 못하다, -지 마세요 / -지 마십시오; also -지 말고.
- **Meaning and use:** written and formal negation; long forms are needed with long 하다 verbs in writing; -지 말다 for prohibitions.
- **Typical errors:** 안 with imperatives (all); writing short negation in formal essays.
- **Teach and test:** register-switch tasks; mastery = prohibition with -지 마세요 and long negation in formal writing.
- **Mastery profile:** G.

#### `irregular-b-and-d` · A2 · grammar
- **Form:** ㅂ → 우 (고마워요-type), ㅂ → 오 for 돕다 and 곱다; ㄷ → ㄹ before vowels for 듣다, 걷다, 묻다 (ask).
- **Meaning and use:** frequent adjectives (hot, cold, difficult, easy) and listening verbs.
- **Typical errors:** regularising (all); applying the rule to regular stems (입다, 받다, 닫다).
- **Teach and test:** irregular flag on vocabulary entries; mastery = correct forms for the 15 commonest irregulars and no overgeneralisation.
- **Mastery profile:** G.

#### `irregular-eu-reu-and-l` · A2 · grammar
- **Form:** ㅡ drops before 아/어; 르 → ㄹㄹ; ㄹ drops before ㄴ, ㅂ, ㅅ and does not take 으.
- **Meaning and use:** very frequent stems (바쁘다, 모르다, 살다, 만들다).
- **Typical errors:** 살으세요-type forms (all); 몰라요 mis-segmented in tap-to-learn (engine note).
- **Teach and test:** rule reveal then drills; mastery = correct forms for 20 common stems.
- **Mastery profile:** G.

#### `progressive-go-itda` · A2 · grammar
- **Form:** -고 있다; honorific -고 계시다.
- **Meaning and use:** action in progress; also a worn state for wearing verbs (입고 있다-type, ambiguous with progressive). Korean uses plain present for much of what English puts in progressive.
- **Typical errors:** overuse for every English -ing (en); confusion with resultative -아/어 있다 (B1).
- **Teach and test:** picture description; mastery = appropriate use, not mapped from English.
- **Mastery profile:** G.

#### `reason-sequence-aseo` · A2 · grammar
- **Form:** -아서/-어서/해서; no tense marker before it.
- **Meaning and use:** reason (not with commands or suggestions) and tightly linked sequence (go and then, sit and then).
- **Typical errors:** past tense before -아서 (all); using it with imperatives.
- **Teach and test:** contrast with -고; mastery = no tense before -아서 and no imperative after it.
- **Mastery profile:** G.

#### `but-jiman` · A2 · grammar
- **Form:** -지만, tense allowed before it; spoken 근데 / 그런데 between sentences.
- **Meaning and use:** contrast; also softening before a request.
- **Typical errors:** using 그렇지만 mid-clause; overuse in speech where 는데 is natural (B1).
- **Teach and test:** opinion pairs; mastery = correct attachment and tense.
- **Mastery profile:** G.

#### `if-eumyeon` · A2 · grammar
- **Form:** -(으)면; with past -았/었으면 for hypotheticals (B2).
- **Meaning and use:** real conditions, habitual "whenever".
- **Typical errors:** 으 insertion with ㄹ stems; using 때 for if.
- **Teach and test:** advice tasks; mastery = correct form across stem types.
- **Mastery profile:** G.

#### `purpose-eureo` · A2 · grammar
- **Form:** -(으)러 + 가다 / 오다 / 다니다.
- **Meaning and use:** going somewhere to do something; only with motion verbs.
- **Typical errors:** using it with non-motion verbs (all; that is -(으)려고, B1).
- **Teach and test:** errand planning; mastery = correct motion-verb restriction.
- **Mastery profile:** G.

#### `try-and-experience-a-boda` · A2 · grammar
- **Form:** -아/어 보다; past -아/어 봤어요; imperative -아/어 보세요.
- **Meaning and use:** try; with past, "have tried / have done before" overlaps `experience-eun-jeogi-itda`.
- **Typical errors:** reading 보다 as "see" (all); 보다 with 보다 (보아 보다 contracted).
- **Teach and test:** recommendation tasks; mastery = suggestions with -아/어 보세요.
- **Mastery profile:** G.

#### `doing-for-a-juda` · A2 · grammar
- **Form:** -아/어 주다; requests -아/어 주세요; honorific -아/어 드리다 (B1 humble).
- **Meaning and use:** benefactive; the polite way to ask for an action.
- **Typical errors:** 주세요 without -아/어 (all); 주다 for actions done for elders (should be 드리다).
- **Teach and test:** request scenarios; mastery = action requests with -아/어 주세요.
- **Mastery profile:** G.

#### `obligation-aya-hada` · A2 · grammar
- **Form:** -아/어야 하다 / 되다; spoken -아/어야 돼요.
- **Meaning and use:** must, have to; both auxiliaries are spoken, and -아/어야 돼요 is more casual and more frequent in conversation [I].
- **Typical errors:** using only one auxiliary (fine, but learners should recognise both); negative "don't have to" formed wrongly (see `permission-and-prohibition`); es and fr learners map tener que / il faut to 하다 only.
- **Teach and test:** rules and schedules; mastery = obligation with either auxiliary.
- **Mastery profile:** G.

#### `permission-and-prohibition` · A2 · grammar
- **Form:** -아/어도 되다 (may), -(으)면 안 되다 (must not), 안 -아/어도 되다 / -지 않아도 되다 (need not).
- **Meaning and use:** asking and giving permission; prohibition signs; not-having-to.
- **Typical errors:** negating -아/어야 하다 for "don't have to" (en, es, fr, pt-BR: it means "must not do", not "need not") [I].
- **Teach and test:** sign reading and permission requests; mastery = three-way distinction correct.
- **Mastery profile:** G.

#### `suggestions-eulkkayo-eupsida` · A2 · grammar
- **Form:** -(으)ㄹ까요 (shall we / shall I), haeyo -아/어요 as let's, -(으)ㅂ시다 (formal, avoid to seniors), banmal -자 (recognition).
- **Meaning and use:** proposing, offering, asking opinion.
- **Typical errors:** -(으)ㅂ시다 to a teacher or boss (all); -(으)ㄹ까요 as a plain future.
- **Teach and test:** plan-making with a friend and with a senior; mastery = level-appropriate suggestion forms.
- **Mastery profile:** G.

#### `sentence-endings-neyo-jiyo` · A2 · grammar
- **Form:** -네요; -지요, spoken -죠; question -죠 with rising tone.
- **Meaning and use:** -네요 reacts to something just noticed; -죠 seeks or presumes agreement, also softens answers.
- **Typical errors:** -네요 about one's own long-known facts (all); -죠 heard as a question when it is a confirmation.
- **Teach and test:** reaction tasks to pictures; mastery = -네요 for fresh perception only.
- **Mastery profile:** G.

#### `promise-eulgeyo` · A2 · grammar
- **Form:** -(으)ㄹ게요, said with tensing [-ㄹ께요]; first person only.
- **Meaning and use:** promising or announcing an action that takes the listener into account, vs -(으)ㄹ 거예요 for plain plans.
- **Typical errors:** writing 께 (spelling note); using it for third persons or questions (all).
- **Teach and test:** contrast pairs in role play; mastery = correct choice in 8 of 10 scenarios.
- **Mastery profile:** G.

#### `relative-clauses-neun-eun-eul` · A2 · grammar
- **Form:** verb -는 (present), -(으)ㄴ (past), -(으)ㄹ (future/unrealised); adjective -(으)ㄴ; past-habitual -던 (B1).
- **Meaning and use:** all modification precedes the noun; no relative pronoun; gaps are subject, object or adverbial.
- **Typical errors:** clause after the noun (en, es, fr, pt-BR, hi); tense of the relative confused (all); zh-Hans speakers transfer the prenominal order.
- **Teach and test:** tile building of noun phrases; mastery = correct tense marker in 10 relatives.
- **Mastery profile:** G.

#### `nominalisers-gi-geot` · A2 · grammar
- **Form:** -는 것 (spoken 거, 게, 걸), -기; frames with -기 (hobbies, difficulty, before, decide).
- **Meaning and use:** turning clauses into nouns; -는 것 for facts and actions as objects, -기 in fixed frames.
- **Typical errors:** -기 where -는 것 is needed and vice versa; dictionary form used as a noun (all).
- **Teach and test:** hobby and opinion statements; mastery = correct nominaliser in the taught frames.
- **Mastery profile:** G.

#### `comparison-boda-deo` · A2 · grammar
- **Form:** 보다 (더), 제일 / 가장; 덜 for less.
- **Meaning and use:** comparative and superlative; 더 often omitted when 보다 is present.
- **Typical errors:** word order (보다 after the standard noun); 더 doubled.
- **Teach and test:** compare two products; mastery = correct 보다 placement.
- **Mastery profile:** G.

#### `time-clauses-ttae-jeon-hu` · A2 · grammar
- **Form:** -(으)ㄹ 때, -기 전에, -(으)ㄴ 후에 / 다음에 / 뒤에; noun + 때 / 전에 / 후에.
- **Meaning and use:** ordering events; -(으)ㄹ 때 is used for past events too.
- **Typical errors:** past tense before -기 전에 (all); -았을 때 vs -(으)ㄹ 때 nuance (later).
- **Teach and test:** daily-routine timeline; mastery = correct non-finite form before each time noun.
- **Mastery profile:** G.

#### `particles-buteo-kkaji-ege-euro` · A2 · grammar
- **Form:** 부터, 까지, 에서 … 까지; 에게 (written), 한테 (spoken), 께 (honorific); (으)로 with ㄹ-final nouns taking 로.
- **Meaning and use:** start, end, recipient, means, direction, choice, change into.
- **Typical errors:** 에 for recipients (all); 으로 after ㄹ (all).
- **Teach and test:** transport and gift tasks; mastery = recipient and means particles correct.
- **Mastery profile:** G.

#### `experience-eun-jeogi-itda` · A2 · grammar
- **Form:** -(으)ㄴ 적이 있다 / 없다; often with -아/어 보다.
- **Meaning and use:** life experience; not for routine actions.
- **Typical errors:** used for recent single events (en present perfect transfer).
- **Teach and test:** "have you ever" interviews; mastery = correct form and scope.
- **Mastery profile:** G.

#### `conjecture-and-intent-gess` · A2 · grammar
- **Form:** pre-final -겠-; in set phrases of service and response (I see / I understand / I don't know, all with -겠-); hapnida -겠습니다.
- **Meaning and use:** speaker's intention (formal), conjecture from evidence (it must be…), softening (I don't know with -겠-), and announcements.
- **Typical errors:** treating -겠- as a plain future (all; overlaps -(으)ㄹ 거예요 only partly); using it for third-person intention.
- **Teach and test:** the set phrases as chunks first, then conjecture reactions to pictures; mastery = conjecture and set-phrase use in role play.
- **Mastery profile:** G.

#### `indefinites-and-negative-polarity` · A2 · grammar
- **Form:** 뭐, 누구, 어디, 언제 as indefinites (often with -(이)나 / -든지 later); 아무도, 아무것도, 아무 데도 + negative; 밖에 + negative; 전혀, 별로, 절대 + negative.
- **Meaning and use:** "nobody / nothing / only / not at all"; question words double as "something / somewhere" by intonation.
- **Typical errors:** 밖에 with a positive verb (all); 만 where 밖에 + negative is natural; misreading an indefinite as a question (en, es, fr).
- **Teach and test:** listening pairs with intonation; mastery = correct negative agreement in 10 items.
- **Mastery profile:** G.

#### `equality-mankeum-cheoreom` · A2 · grammar
- **Form:** 만큼 (as much as), 처럼 / 같이 (like), noun + 와/과 같다, 비슷하다.
- **Meaning and use:** equality and resemblance; 같이 also means together (homograph, context).
- **Typical errors:** 같이 read as together where it means like; 만큼 with the wrong noun.
- **Teach and test:** describe resemblances; mastery = correct particle choice.
- **Mastery profile:** G.

#### `counters-ordinals-and-quantifiers` · A2 · grammar
- **Form:** counters 마리, 권, 장, 대, 번, 층, 벌, 켤레; Sino-Korean with 원, 분, 층, 년, 번 (number); ordinals 첫째 / 둘째 and -번째; quantifiers 다, 모두, 여러, 몇, 많이, 조금.
- **Meaning and use:** extends A1 counting; 번 is native for times and Sino-Korean for numbers (bus, line).
- **Typical errors:** wrong system with 번 and 층 (all); quantifier placement before the noun vs after (both occur).
- **Teach and test:** shopping and building tasks; mastery = correct system and counter for 15 items.
- **Mastery profile:** G.

#### `directional-compound-verbs` · A2 · grammar
- **Form:** stem + -아/어 + 가다 / 오다 lexicalised (in, out, up, down, back, over); written as one word.
- **Meaning and use:** direction and deixis; 가다 away from the speaker, 오다 toward.
- **Typical errors:** 가다 vs 오다 chosen by English come/go (en, es); spaced writing (spelling note).
- **Teach and test:** map and building tasks with a fixed speaker position; mastery = correct deixis.
- **Mastery profile:** G.

#### `duration-dongan-eunji` · A2 · grammar
- **Form:** noun + 동안, -는 동안; -(으)ㄴ 지 + time + 되다 / 넘다; time + 만에; 마다, 번.
- **Meaning and use:** for how long, since when, after a gap, how often.
- **Typical errors:** -(으)ㄴ 지 with present -는 (all); 동안 for time since (en for/since).
- **Teach and test:** life-timeline questions; mastery = since vs for distinction.
- **Mastery profile:** G.

#### `alternatives-geona-ina` · A2 · grammar
- **Form:** -거나 (clauses), (이)나 (nouns; also approximately / as many as), 아니면 between sentences, 또는 written.
- **Meaning and use:** offering choices; (이)나 also means "or something" (softener) and "as many as".
- **Typical errors:** 하고 for "or" (all); (이)나's amount sense missed.
- **Teach and test:** weekend plans; mastery = clause vs noun "or" correct.
- **Mastery profile:** G.

#### `know-how-eul-jul-alda` · A2 · grammar
- **Form:** -(으)ㄹ 줄 알다 / 모르다.
- **Meaning and use:** learned skills (languages, driving, cooking); -(으)ㄹ 수 있다 is the broader possibility.
- **Typical errors:** the skill sense vs the belief sense -는 줄 알다 (B1) confused later; spacing.
- **Teach and test:** skill surveys; mastery = skill frame used for learned abilities.
- **Mastery profile:** G.

#### `adverbs-ge-and-hi` · A2 · grammar
- **Form:** adjective stem + -게; lexical -이 / -히 adverbs; irregular adverbs as words.
- **Meaning and use:** manner adverbs; -게 also for result with verbs like 만들다, 하다 (B1 `purpose-dorok-and-ge`).
- **Typical errors:** adjective form used as adverb (all); -게 vs -히 choice (learn as words).
- **Teach and test:** describe how someone does something; mastery = -게 adverbs from 15 adjectives.
- **Mastery profile:** G.

#### `preference-eullaeyo` · A2 · grammar
- **Form:** -(으)ㄹ래요 (first person statement, second person question); banmal -(으)ㄹ래 (recognition).
- **Meaning and use:** feel like / want to (spontaneous choice); offers and invitations among equals.
- **Typical errors:** asking a senior with it (sounds too direct; -(으)실래요 is softer); third-person use (all).
- **Teach and test:** menu-choice dialogues; mastery = person restriction and senior softening.
- **Mastery profile:** G.

#### `plural-deul` · A2 · grammar
- **Form:** -들 after nouns and pronouns (우리들, 저희들); spreads to adverbs and verbs in speech (recognition).
- **Meaning and use:** optional; used for people and when plurality matters; numbers and counters make it unnecessary.
- **Typical errors:** adding -들 to every plural (en, es, fr, pt-BR, hi); zh-Hans transfer of 们 is close.
- **Teach and test:** recognition of number-neutral nouns; mastery = no -들 with numerals and counters.
- **Mastery profile:** G.

#### `reason-gi-ttaemune` · A2 · grammar
- **Form:** N 때문에 after a noun; -기 때문에 after a predicate stem (past -았/었기 때문에); sentence-final -기 때문이다 in writing.
- **Meaning and use:** stating a cause, neutral to formal, frequent in explanations, news and essays; it cannot be followed by a command or suggestion (as with -아서), and N 때문에 often implies a bad cause, where 덕분에 is used for a good one.
- **Typical errors:** -기 때문에 + imperative (all); N 때문에 on a predicate without -기 (en, es "because of" vs "because"); 때문에 for a good cause where 덕분에 is natural (all); hi learners map क्योंकि to a clause-initial word and forget the -기.
- **Teach and test:** contrast cards against -아서 and -(으)니까; mastery = noun vs clause form correct and no command after it, recall and one productive explanation.
- **Mastery profile:** G.

#### `just-need-to-eumyeon-doeda` · A2 · grammar
- **Form:** -(으)면 되다 (spoken -(으)면 돼요); question 어떻게 하면 돼요; negative counterpart -(으)면 안 되다 sits in `permission-and-prohibition`.
- **Meaning and use:** "you just have to / all it takes is", giving and asking simple instructions (where to go, what to press); much softer than -아/어야 하다.
- **Typical errors:** -아/어야 해요 for every instruction (all; sounds stricter than meant); 되다 spelled 되요 (spelling note); es and pt-BR learners map basta con / é só onto -기만 하면 and over-complicate.
- **Teach and test:** directions and app-instruction tasks; mastery = recall the frame and give one instruction with it in a scenario.
- **Mastery profile:** G.

#### `shopping-money-vocab` · A2 · vocabulary
- **Scope:** prices, discounts (할인, 1+1), card, transfer, sizes, exchange and refund.
- **Size and band:** ~60 lemmas, A2 band (1,001–2,000) with survival words pinned.
- **Entry data:** lemma, origin (many loans), counter.
- **Teach and test:** shopping app tasks; mastery = complete an exchange request.
- **Mastery profile:** V.

#### `travel-transport-vocab` · A2 · vocabulary
- **Scope:** subway lines, transfers, buses, taxis, the transit card, exits.
- **Size and band:** ~60 lemmas.
- **Entry data:** lemma, Sino-Korean roots, sign images.
- **Teach and test:** route planning from a map; mastery = follow an announcement.
- **Mastery profile:** V.

#### `health-vocab` · A2 · vocabulary
- **Scope:** symptoms, clinic and pharmacy words, 아프다 frames.
- **Size and band:** ~50 lemmas.
- **Entry data:** lemma, honorific forms used by staff (recognition).
- **Teach and test:** pharmacy role play; mastery = describe two symptoms.
- **Mastery profile:** V.

#### `daily-routine-vocab` · A2 · vocabulary
- **Scope:** getting up, commuting, meals, work, sleep.
- **Size and band:** ~50 lemmas.
- **Entry data:** lemma, transitivity, 하다-verb flag.
- **Teach and test:** routine narration; mastery = describe a day.
- **Mastery profile:** V.

#### `leisure-sports-vocab` · A2 · vocabulary
- **Scope:** hobbies, sports, hiking, karaoke rooms (노래방), PC rooms.
- **Size and band:** ~60 lemmas.
- **Entry data:** lemma, the verb each activity takes (하다, 치다, 타다).
- **Teach and test:** hobby interviews; mastery = correct activity verb.
- **Mastery profile:** V.

#### `describing-people` · A2 · vocabulary
- **Scope:** appearance and character; -게 생기다 recognised.
- **Size and band:** ~50 lemmas.
- **Entry data:** lemma, sensitivity flag (appearance comments are common in Korean talk but flagged for learners) *(judgement)*.
- **Teach and test:** describe a photo; mastery = five descriptors.
- **Mastery profile:** V.

#### `feelings-vocab` · A2 · vocabulary
- **Scope:** emotion adjectives and -아/어하다 for others' feelings.
- **Size and band:** ~40 lemmas.
- **Entry data:** lemma, the -아/어하다 form, person restriction.
- **Teach and test:** reaction cards; mastery = third-person feelings with -아/어하다.
- **Mastery profile:** V.

#### `nature-and-animals-vocab` · A2 · vocabulary
- **Scope:** mountains, sea, rivers, seasons, animals (counter 마리).
- **Size and band:** ~50 lemmas.
- **Entry data:** lemma, counter.
- **Teach and test:** picture tasks; mastery = recall 30 items.
- **Mastery profile:** V.

#### `loanwords-and-konglish` · A2 · vocabulary
- **Scope:** English loans in Hangul and Korean-made English; sound adaptation (epenthetic ㅡ, f → ㅍ, final -t → 트).
- **Size and band:** loans are ranked like any lemma; a "loan" tag lets the feed prioritise them early.
- **Entry data:** lemma, source word, loan-orthography spelling, accepted non-standard spellings.
- **Teach and test:** decode loans on menus and signs; mastery = recognise 50 loans by sound.
- **Mastery profile:** V.

#### `holidays-and-customs-vocab` · A2 · vocabulary
- **Scope:** 설날, 추석 and their foods and rituals (세배, 차례, 성묘), birthdays, 돌, lunar vs solar dates (음력, 양력).
- **Size and band:** ~40 lemmas; many outside the top 2,000 but taught for culture *(judgement)*.
- **Entry data:** lemma, short culture note, the holiday it belongs to.
- **Teach and test:** holiday feed items around the calendar; mastery = explain one holiday's customs.
- **Mastery profile:** V.

#### `script-double-batchim` · A2 · pronunciation
- **Contrast:** two-letter finals (ㄳ ㄵ ㄶ ㄺ ㄻ ㄼ ㄽ ㄾ ㄿ ㅀ ㅄ): one said before a consonant, both before a vowel.
- **Scoring:** reading recognition; pronunciation spelling.
- **Minimal-pair families:** the same stem before a consonant vs a vowel ending.
- **Teach and test:** the frequent ones only (있, 없, 읽, 많, 앉, 괜찮); mastery = read 15 frequent forms correctly.
- **Mastery profile:** S.

#### `nasalisation-assimilation` · A2 · pronunciation
- **Contrast:** stop finals before ㄴ/ㅁ become ㅇ/ㄴ/ㅁ.
- **Scoring:** transcript cannot see it; audio later; recognition by listening–reading match.
- **Minimal-pair families:** -ㅂ니다 forms; compounds with stop + nasal.
- **Teach and test:** `reveal` card; mastery = predict the pronunciation spelling (≥ 90% over 10 items on two days). It is a teaching link for `hapnida-style`, not its prerequisite.
- **Mastery profile:** P.

#### `tensification` · A2 · pronunciation
- **Contrast:** lax → tense after stop finals, after the ㄹ of -(으)ㄹ forms, and in compounds; in a compound the spelling often shows it with 사이시옷, the interfix ㅅ written under the first part when it ends in a vowel (the 바닷가 and 햇빛 type) [I].
- **Scoring:** audio later.
- **Minimal-pair families:** stop-final + lax initial; -(으)ㄹ + lax initial; compounds with and without 사이시옷.
- **Teach and test:** listening–spelling match, with 사이시옷 taught as the spelling cue; mastery = recognition (≥ 90% on two days); reading aloud waits for audio scoring. A missing or extra 사이시옷 in typed answers is a spelling note, not an error.
- **Mastery profile:** P.

#### `h-aspiration-and-weakening` · A2 · pronunciation
- **Contrast:** ㅎ + lax → aspirate; ㅎ between voiced sounds weak or silent.
- **Scoring:** audio later.
- **Minimal-pair families:** ㅎ-final stems + endings; 못 + ㅎ verbs.
- **Teach and test:** `reveal` card; mastery = read 좋다-type forms correctly.
- **Mastery profile:** P.

#### `phrase-intonation-ko` · A2 · pronunciation
- **Contrast:** accentual phrases with a rising pattern (initial pitch depends on the first consonant in Seoul speech); boundary tones on endings [I].
- **Scoring:** audio later; not transcript-scorable.
- **Minimal-pair families:** phrasing that changes attachment (where the break falls).
- **Teach and test:** shadowing; outside level-up. Mastery (recognition, achievable today) = hear-and-pick where the phrase break falls, ≥ 90% over 10 items on two days.
- **Mastery profile:** P.

#### `everyday-connectors` · A2 · phrasing
- **Situation:** linking sentences in speech and messages.
- **Frame:** 그리고, 그래서, 그런데 (근데), 그러면 (그럼), 그래도.
- **Register boundary:** spoken contractions in casual speech; full forms in writing.
- **Teach and test:** sentence-linking tasks; mastery = five connectors used appropriately.
- **Mastery profile:** F.

#### `invitations-and-arrangements` · A2 · phrasing
- **Situation:** inviting, fixing a time, declining indirectly.
- **Frame:** -(으)ㄹ까요, -(으)ㄹ래요, time clauses; declining with reason + -아서 and an apology rather than a bare no.
- **Register boundary:** with seniors use -(으)실래요 / honorifics.
- **Teach and test:** chat-based scheduling; mastery = arrange and decline politely.
- **Mastery profile:** F.

#### `online-transactions` · A2 · phrasing
- **Situation:** delivery apps, online orders, identity verification (본인인증).
- **Frame:** request memos to riders, order notes, form fields.
- **Register boundary:** haeyo in memos; hapnida in app text (recognition).
- **Teach and test:** app screenshot tasks; mastery = complete an order with a delivery note.
- **Mastery profile:** F.

#### `relaying-the-main-point` · A2 · phrasing
- **Situation:** pass on a short notice or announcement.
- **Frame:** key noun + time/place + 해요 / 있어요.
- **Register boundary:** haeyo.
- **Teach and test:** mediation items; mastery = main point correct.
- **Mastery profile:** F.

#### `group-task-language` · A2 · phrasing
- **Situation:** small-group planning.
- **Frame:** -(으)ㄹ까요, 어때요, 좋아요, 그럼.
- **Register boundary:** haeyo among peers; honorifics to seniors.
- **Teach and test:** group simulation; mastery = suggest and agree.
- **Mastery profile:** F.

#### `polite-requests` · A2 · register
- **Situation:** asking favours of strangers and seniors.
- **Frame:** 혹시 + -아/어 주시겠어요 / 주실 수 있어요, 좀 as softener.
- **Register boundary:** -아/어 주세요 is fine with staff; seniors need the longer forms.
- **Teach and test:** request scenarios by listener; mastery = softened request to a senior.
- **Mastery profile:** F.

#### `informal-messages` · A2 · register
- **Situation:** messenger chats.
- **Frame:** ㅋㅋ, ㅎㅎ, consonant abbreviations, 넹 / 네넹, emoticons; haeyo to non-friends.
- **Register boundary:** abbreviations only with close contacts; never to seniors.
- **Teach and test:** reply-to-chat tasks; mastery = register-appropriate reply.
- **Mastery profile:** F.

#### `banmal-recognition` · A2 · register
- **Situation:** dramas, variety shows, songs.
- **Frame:** -아/어 endings, -(이)야, -니 / -냐, -자, 너 / 나 / 내가 / 니가.
- **Register boundary:** understood, not produced until B1.
- **Teach and test:** convert-to-haeyo recognition; mastery = identify banmal lines and their meaning.
- **Mastery profile:** R.

### B1

#### `topic-vs-subject-contrast` · B1 · grammar
- **Form:** 은/는 vs 이/가; 이/가 inside subordinate and relative clauses; 은/는 for contrast; question words and their answers with 이/가.
- **Meaning and use:** given/contrastive vs new/exhaustive information; the most persistent particle problem at every level.
- **Typical errors:** 은/는 in subordinate clauses (all); 은/는 on answers to 누가 questions; zh-Hans and ja-aware learners do better.
- **Teach and test:** discourse-level items (which particle fits the second mention); mastery = 80% on mixed discourse items, accepted as ongoing.
- **Mastery profile:** G.

#### `reported-speech` · B1 · grammar
- **Form:** declaratives -다고 after adjectives, 있다/없다 and the past, -ㄴ/는다고 after action verbs in the present (-ㄴ다고 after a vowel, -는다고 after a consonant), -(이)라고 after nouns; questions -(으)냐고 (formal -느냐고); suggestions -자고; commands -(으)라고, with 달라고 (give me) and 주라고 (give them); contracted -대요, -ㄴ/는대요, -(이)래요, -냬요, -재요, -래요. The plain present -ㄴ/는다 is built here and in `plain-written-style`.
- **Meaning and use:** reporting statements, questions, suggestions, commands; contracted forms dominate speech; also hearsay ("they say").
- **Typical errors:** quoting with the original ending (all); *가다고-type forms on action verbs (all); 주라고 vs 달라고 confusion; -래요 vs -대요 (command vs statement); en, es, fr and pt-BR learners shift tense and person as in their own reported speech, which Korean does not do for tense.
- **Teach and test:** relay tasks from audio; mastery = correct reported form for four sentence types, including action verbs and nouns.
- **Mastery profile:** G.

#### `background-neunde` · B1 · grammar
- **Form:** -는데 (verbs, 있다), -(으)ㄴ데 (adjectives), past -았/었는데; sentence-final -는데요.
- **Meaning and use:** background before a request or question, contrast, hesitant or soft endings (on the phone, in service).
- **Typical errors:** wrong allomorph by predicate type (all); overuse as "but" in writing; en and fr learners read it as a plain "but" and miss the softening; zh-Hans learners map it to 但是 and drop the background use.
- **Teach and test:** request scenarios needing background; mastery = correct allomorph and a soft -는데요 ending.
- **Mastery profile:** G.

#### `reason-eunikka` · B1 · grammar
- **Form:** -(으)니까 (spoken 니깐), tense allowed before it; also discovery "when I did …".
- **Meaning and use:** reason with commands and suggestions; sounds more speaker-centred than -아서.
- **Typical errors:** -(으)니까 in thanks and apologies (sounds like an excuse); -아서 with imperatives.
- **Teach and test:** contrast set; mastery = right connective in 10 scenarios.
- **Mastery profile:** G.

#### `conjecture-geot-gatda` · B1 · grammar
- **Form:** -는 / -(으)ㄴ / -(으)ㄹ 것 같다; noun 같다.
- **Meaning and use:** guess and soften opinion; natives use it even for their own feelings.
- **Typical errors:** tense choice in the modifier (all); overuse noted by teachers but natural in speech.
- **Teach and test:** guess-from-picture tasks; mastery = correct modifier by time reference.
- **Mastery profile:** G.

#### `intention-euryeogo` · B1 · grammar
- **Form:** -(으)려고 (purpose with any verb), -(으)려고 하다 (intend), spoken -(으)ㄹ려고 (spelling note).
- **Meaning and use:** intention and purpose, not limited to motion verbs.
- **Typical errors:** -(으)러 with non-motion verbs; imperatives after -(으)려고.
- **Teach and test:** plan explanations; mastery = -(으)러 vs -(으)려고 choice.
- **Mastery profile:** G.

#### `while-eumyeonseo` · B1 · grammar
- **Form:** -(으)면서; same subject.
- **Meaning and use:** simultaneous actions; also concessive "while / although" (later).
- **Typical errors:** different subjects (use -는 동안).
- **Teach and test:** describe a scene; mastery = same-subject restriction.
- **Mastery profile:** G.

#### `even-if-ado` · B1 · grammar
- **Form:** -아/어도; 아무리 … -아/어도.
- **Meaning and use:** concession, even if.
- **Typical errors:** mixing with -아/어도 되다 permission.
- **Teach and test:** advice with concession; mastery = concessive use apart from permission.
- **Mastery profile:** G.

#### `decide-and-become-ge-doeda` · B1 · grammar
- **Form:** -기로 하다 (decide), -게 되다 (come to, end up).
- **Meaning and use:** decisions and outcomes not fully under one's control; -게 되다 softens announcements of change.
- **Typical errors:** -게 되다 read as passive (en); 하기로 해요 vs 했어요 tense.
- **Teach and test:** life-change narration; mastery = both frames in a narrative.
- **Mastery profile:** G.

#### `change-of-state-ajida` · B1 · grammar
- **Form:** adjective stem + -아/어지다.
- **Meaning and use:** becoming (colder, better); with verbs it forms passives (B2).
- **Typical errors:** -게 되다 vs -아/어지다 with adjectives; 되다 used with adjectives (all).
- **Teach and test:** before/after pictures; mastery = change of state with 15 adjectives.
- **Mastery profile:** G.

#### `spoken-endings-geodeun-janayo` · B1 · grammar
- **Form:** -거든요 (explaining, new info to the listener), -잖아요 (shared knowledge).
- **Meaning and use:** extremely frequent in conversation; -잖아요 can sound accusatory if misused.
- **Typical errors:** -잖아요 for information the listener does not have (all); -거든요 as a conditional.
- **Teach and test:** audio-based choice; mastery = correct choice by listener knowledge.
- **Mastery profile:** G.

#### `ending-gunyo-and-ne` · B1 · grammar
- **Form:** -군요 / -구나 / -구먼 (recognition), -네 (banmal).
- **Meaning and use:** realisation from new information; -구나 is common in self-talk and to juniors.
- **Typical errors:** -군요 for facts the speaker always knew.
- **Teach and test:** reaction to news cards; mastery = realisation reactions in role play.
- **Mastery profile:** G.

#### `passive-verbs-common` · B1 · grammar
- **Form:** the 15 commonest lexical passives (seen, heard, opened, closed, sold, caught, used) as words.
- **Meaning and use:** Korean prefers intransitives and active sentences; passives for spontaneous perception and states.
- **Typical errors:** forcing English-style passives (en, fr, es, pt-BR).
- **Teach and test:** sign and notice reading; mastery = recognise and use 15 passives.
- **Mastery profile:** G.

#### `irregular-s-and-h` · B1 · grammar
- **Form:** ㅅ drop (낫다, 짓다, 붓다; 씻다 and 웃다 regular); ㅎ adjectives (colours, 그렇다, 어떻다) losing ㅎ and changing vowel.
- **Meaning and use:** frequent descriptive and demonstrative predicates.
- **Typical errors:** regularising (all); confusing 낫다 forms with 나다.
- **Teach and test:** colour and demonstrative descriptions; mastery = correct forms for 12 stems.
- **Mastery profile:** G.

#### `retrospective-deon-recognition` · B1 · grammar
- **Form:** -더라고요, -더라, -던 (modifier); recognition only at B1.
- **Meaning and use:** reporting what the speaker witnessed or felt in the past; -던 for interrupted or habitual past.
- **Typical errors:** reading -더- as plain past; not noticing the first-hand evidential sense.
- **Teach and test:** listening items from vlogs and variety shows; recognition-only at this level.
- **Mastery profile:** R.

#### `resultative-a-itda` · B1 · grammar
- **Form:** -아/어 있다 with intransitive and passive verbs; honorific -아/어 계시다.
- **Meaning and use:** resulting state (sitting, open, written, lying); contrast with -고 있다 (ongoing action) and with wearing verbs (-고 있다 for worn states).
- **Typical errors:** -고 있다 with intransitive state verbs (all); -아/어 있다 with transitive verbs.
- **Teach and test:** picture contrast pairs; mastery = correct auxiliary in 10 pairs.
- **Mastery profile:** G.

#### `reflexive-jagi-jasin` · B1 · grammar
- **Form:** 자기, 자신, 자기 자신, 스스로, 서로; 당신 as a third-person honorific reflexive (recognition).
- **Meaning and use:** reflexive and reciprocal reference; 자기 / 자기야 also a term of endearment between partners.
- **Typical errors:** using 저 or 나 for third-person reflexives; missing the endearment sense in dramas.
- **Teach and test:** reading comprehension; mastery = correct referent resolution.
- **Mastery profile:** G.

#### `completive-a-beorida` · B1 · grammar
- **Form:** -아/어 버리다 (written as one word with the stem in common verbs; fast-speech reductions recognised from clips only), -고 말다.
- **Meaning and use:** completion with emotional colour (relief, regret, finality); -고 말다 also "end up".
- **Typical errors:** using it neutrally for every past action.
- **Teach and test:** narrative with emotional framing; mastery = appropriate use in a story.
- **Mastery profile:** G.

#### `past-perfect-asseot` · B1 · grammar
- **Form:** -았/었었-.
- **Meaning and use:** discontinuity: a past state that no longer holds, or a remote past; not an English-style pluperfect for sequence.
- **Typical errors:** using it for every "had done" (en, es, fr, pt-BR map their pluperfect onto it); zh-Hans learners, with no tense inflection, tend to avoid it or over-use 已经-style adverbs instead; hi learners map the Hindi past perfect -ā thā onto it for sequence [I].
- **Teach and test:** "used to live / used to have" contrasts; mastery = discontinuous past only.
- **Mastery profile:** G.

#### `preparatory-a-nota-duda` · B1 · grammar
- **Form:** -아/어 놓다 (spoken 놔), -아/어 두다.
- **Meaning and use:** doing in advance and leaving the result in place; -아/어 두다 more long-term.
- **Typical errors:** omitting it where natives expect it (booking, saving, opening a window).
- **Teach and test:** trip-preparation tasks; mastery = use in planning dialogues.
- **Mastery profile:** G.

#### `purpose-dorok-and-ge` · B1 · grammar
- **Form:** -도록, -게; -도록 하다 (instruction), -도록 하겠습니다 (formal promise).
- **Meaning and use:** so that / to the point of; instructions in notices and workplaces.
- **Typical errors:** -(으)러 or -(으)려고 where the subjects differ (-도록/-게 needed).
- **Teach and test:** notice reading and rewriting; mastery = subject-difference rule.
- **Mastery profile:** G.

#### `transfer-daga` · B1 · grammar
- **Form:** -다가 (spoken 다), -았/었다가.
- **Meaning and use:** switching from one action to another, interruption, cause of an accident during an action; -았/었다가 for going and coming back or doing then undoing.
- **Typical errors:** -고 for interrupted actions; tense errors with -았/었다가.
- **Teach and test:** incident narration; mastery = both forms in a story.
- **Mastery profile:** G.

#### `embedded-question-neunji` · B1 · grammar
- **Form:** -는지 (verbs), -(으)ㄴ지 (adjectives, copula), -(으)ㄹ지; with 알다, 모르다, 궁금하다, 물어보다.
- **Meaning and use:** indirect questions, whether; polite "do you know where…" frames.
- **Typical errors:** direct question inside the clause (all); wrong allomorph by predicate type.
- **Teach and test:** asking for directions politely; mastery = correct embedded question in 10 items.
- **Mastery profile:** G.

#### `belief-neun-jul-alda` · B1 · grammar
- **Form:** -(으)ㄴ / -는 / -(으)ㄹ 줄 알았다; 줄 몰랐다.
- **Meaning and use:** mistaken belief ("I thought that", now false) and surprise ("I had no idea").
- **Typical errors:** confusing with the A2 skill sense; using 생각했다 where natives use 줄 알았다.
- **Teach and test:** surprise reactions in drama clips; mastery = recognition plus production in reactions.
- **Mastery profile:** G.

#### `soft-questions-nayo-eunga` · B1 · grammar
- **Form:** -나요 (verbs), -(으)ㄴ가요 (adjectives, copula), -(으)ㄹ까 (wondering), -(으)ㄹ까 하다 (tentative plan).
- **Meaning and use:** gentler questions in service, radio and to strangers; wondering aloud.
- **Typical errors:** allomorph by predicate type; using -나요 in banmal.
- **Teach and test:** customer-service role plays; mastery = soft question forms with strangers.
- **Mastery profile:** G.

#### `humble-object-honorifics` · B1 · grammar
- **Form:** 드리다, 여쭙다 / 여쭤보다, 뵙다 / 뵈다, 모시다; 께; humble 저 and 저희, 말씀 (also humble speech).
- **Meaning and use:** honouring the person who receives the action; obligatory with teachers, bosses, customers.
- **Typical errors:** 주다 to elders (all); 뵙다 vs 보다 with seniors; 저희 used to an in-group listener; hi learners carry over respect marked on the pronoun (आप) and miss it on the verb; en, es and fr learners have no grammatical object honorific and leave it out.
- **Teach and test:** workplace and family scenarios; mastery = humble verbs for four actions.
- **Mastery profile:** G.

#### `purpose-gi-wihae` · B1 · grammar
- **Form:** -기 위해(서) after a verb stem; N을/를 위해(서) after a noun; N을/를 위한 + noun before a noun.
- **Meaning and use:** purpose in writing, speeches and formal explanation, with any main verb (unlike -(으)러, which needs going or coming); -(으)려고 is the spoken everyday alternative.
- **Typical errors:** -기 위해서 with adjectives (all); -(으)러 with non-motion verbs (all, carried over from A2); en and fr learners over-use it in speech where -(으)려고 is natural; zh-Hans learners map 为了 and front the clause correctly (positive transfer).
- **Teach and test:** goal statements in a cover-letter or study-plan task; mastery = choose -(으)러 / -(으)려고 / -기 위해서 by verb and register, recall plus one productive use.
- **Mastery profile:** G.

#### `resolve-aya-getda` · B1 · grammar
- **Form:** -아/어야겠다 (spoken -아/어야겠어요, -아/어야지).
- **Meaning and use:** the speaker deciding on the spot that something must be done ("I'd better"); first person, or second person as gentle advice; not a general rule.
- **Typical errors:** using it for third-person obligation (all); confusing it with -아/어야 하다 as a neutral rule; en learners translate "I should" with -아/어야 해요 only.
- **Teach and test:** reaction scenarios (it's late, the battery is low); mastery = first-person resolve in production on two days.
- **Mastery profile:** G.

#### `tendency-eun-pyeonida` · B1 · grammar
- **Form:** -(으)ㄴ 편이다 after adjectives, -는 편이다 after verbs, often with an adverb such as 잘 or 많이; past -(으)ㄴ 편이었다.
- **Meaning and use:** describing yourself or others by tendency, softening a self-description or an evaluation; very frequent in interviews and small talk.
- **Typical errors:** adjective vs verb allomorph swapped (all); using it for one-off events (all); en learners translate "kind of / rather" with 좀 only.
- **Teach and test:** self-description and comparison tasks; mastery = correct allomorph and a tendency statement in production.
- **Mastery profile:** G.

#### `work-and-study-vocab` · B1 · vocabulary
- **Scope:** company ranks, school stages, exams (수능), job hunting.
- **Size and band:** ~80 lemmas, B1 band (2,001–3,500).
- **Entry data:** lemma, Sino-Korean root marks, honorific title forms.
- **Teach and test:** CV and interview tasks; mastery = describe study and work.
- **Mastery profile:** V.

#### `technology-internet-vocab` · B1 · vocabulary
- **Scope:** apps, messengers, streaming, online services; many loans.
- **Size and band:** ~70 lemmas.
- **Entry data:** lemma, loan source, clipped forms.
- **Teach and test:** troubleshooting dialogues; mastery = explain a tech problem.
- **Mastery profile:** V.

#### `housing-vocab` · B1 · vocabulary
- **Scope:** 전세, 월세, deposits, 원룸, 오피스텔, apartment complexes.
- **Size and band:** ~50 lemmas.
- **Entry data:** lemma, culture note on the deposit systems.
- **Teach and test:** listing reading; mastery = compare two listings.
- **Mastery profile:** V.

#### `everyday-admin-vocab` · B1 · vocabulary
- **Scope:** banks, residence card, phone contracts, health insurance.
- **Size and band:** ~60 lemmas, mostly Sino-Korean.
- **Entry data:** lemma, form-field forms.
- **Teach and test:** form filling; mastery = complete a simulated form.
- **Mastery profile:** V.

#### `false-friends` · B1 · vocabulary
- **Scope:** loans with shifted meaning, keyed by native language; en list first, then fr, es, pt-BR, hi; zh-Hans list of Sino-Korean vs Chinese meaning shifts.
- **Size and band:** ~40 items per native language.
- **Entry data:** Korean lemma, the false source meaning, the actual meaning.
- **Teach and test:** misunderstanding vignettes; mastery = recognise 30 items.
- **Mastery profile:** V.

#### `sino-korean-roots` · B1 · vocabulary
- **Scope:** the 100 most productive roots, taught in Hangul with meaning; no Hanja. Includes the initial-sound rule (두음법칙): a root beginning with ㄹ or with ㄴ before i/y is spelled with ㅇ or ㄴ at the start of a word, so one root has two shapes (녀/여, 력/역, 로/노 as labels) [I].
- **Size and band:** roots chosen by how many ranked lemmas contain them (§4).
- **Entry data:** root, meaning, member lemmas, the 두음법칙 alternants as a pair where they exist, homophonous roots flagged.
- **Teach and test:** guess-the-word from roots, with the alternant pairs shown together; mastery = infer meanings of unseen compounds (≥ 70% over 10 items on two days). zh-Hans learners transfer roots well but must learn the Korean readings.
- **Mastery profile:** V.

#### `mimetic-words` · B1 · vocabulary
- **Scope:** onomatopoeia and mimetic words (의성어, 의태어), mostly reduplicated, with light/dark vowel pairs (ㅏ/ㅗ vs ㅓ/ㅜ) and tense or aspirated consonants for intensity; verbs with 하다 and 거리다.
- **Size and band:** ~80 items attested in captions; frequency in subtitles is high relative to written ranks *(judgement)*.
- **Entry data:** form, vowel-pair partner, verb it forms, sound/image cue.
- **Teach and test:** caption and comic-panel matching; mastery = recognise 50, use 15.
- **Mastery profile:** V.

#### `palatalisation-and-n-insertion` · B1 · pronunciation
- **Contrast:** a final ㄷ/ㅌ before a grammatical morpheme (ending or particle) beginning with 이 → [ㅈ]/[ㅊ], and ㄷ + 히 → [ㅊ]; never inside a single morpheme (the 마디 and 견디다 type stays [디]); ㄴ insertion in compounds before 이, 야, 여, 요, 유, often at a boundary written with 사이시옷 [I].
- **Scoring:** audio later; pronunciation spelling.
- **Minimal-pair families:** stem + 이 forms against single morphemes with 디/티; compound boundaries.
- **Teach and test:** `reveal` card; mastery = predict the pronunciation spelling (≥ 90% on two days); reading aloud waits for audio scoring. pt-BR speakers already palatalise /t d/ before /i/ and must not do it inside morphemes.
- **Mastery profile:** P.

#### `liquidisation-and-rare-changes` · B1 · pronunciation
- **Contrast:** ㄴ + ㄹ / ㄹ + ㄴ → ㄹㄹ; Sino-Korean ㄹ → ㄴ after some finals.
- **Scoring:** audio later.
- **Minimal-pair families:** Sino-Korean compounds.
- **Teach and test:** reading aloud; mastery = read 20 such words.
- **Mastery profile:** P.

#### `spoken-fillers` · B1 · phrasing
- **Situation:** buying time, hedging in speech.
- **Frame:** 어, 음, 그, 저기, 뭐랄까, 약간, 막, 좀, 그냥.
- **Register boundary:** natural in speech; out of formal writing.
- **Teach and test:** listening and shadowing; mastery = fillers in a 1-minute monologue.
- **Mastery profile:** F.

#### `idioms` · B1 · phrasing
- **Situation:** everyday idioms with body parts and food.
- **Frame:** attested idioms only (captions or a cited dictionary).
- **Register boundary:** most are neutral; flag vulgar ones.
- **Teach and test:** idiom-in-context items; mastery = understand 30.
- **Mastery profile:** F.

#### `sequencing-a-story` · B1 · phrasing
- **Situation:** telling what happened.
- **Frame:** 처음에, 그다음에, 그래서, 결국, time clauses, -다가.
- **Register boundary:** haeyo for telling; plain style for written stories.
- **Teach and test:** picture-story narration; mastery = coherent five-step story.
- **Mastery profile:** F.

#### `expressing-opinion` · B1 · phrasing
- **Situation:** giving views.
- **Frame:** -는 것 같아요, 제 생각에는, -다고 생각해요.
- **Register boundary:** softened opinions are the norm with seniors.
- **Teach and test:** opinion prompts; mastery = softened opinions.
- **Mastery profile:** F.

#### `cause-and-consequence` · B1 · phrasing
- **Situation:** explaining why.
- **Frame:** -아서, -(으)니까, N 때문에 / -기 때문에 (`reason-gi-ttaemune`), 덕분에 (good cause), 탓에 (blame, recognition).
- **Register boundary:** 때문에 neutral; 덕분에 positive.
- **Teach and test:** explain events; mastery = choose cause frame by valence.
- **Mastery profile:** F.

#### `complaints-and-problems` · B1 · phrasing
- **Situation:** problems with orders, housing, services.
- **Frame:** background -는데요 + request; 혹시, 좀.
- **Register boundary:** polite haeyo; avoid direct blame.
- **Teach and test:** complaint simulations; mastery = resolve a problem politely.
- **Mastery profile:** F.

#### `hopes-plans-ambitions` · B1 · phrasing
- **Situation:** wishes and plans.
- **Frame:** -(으)면 좋겠다, -았/었으면 좋겠다, -(으)려고 하다, -고 싶다.
- **Register boundary:** neutral.
- **Teach and test:** future-plan monologue; mastery = three frames used.
- **Mastery profile:** F.

#### `online-comments-and-replies` · B1 · phrasing
- **Situation:** comment culture on video and community sites.
- **Frame:** short reactions, haeyo or noun-ending styles.
- **Register boundary:** avoid banmal to strangers; recognise hostile styles.
- **Teach and test:** reply-to-comment tasks; mastery = appropriate reply.
- **Mastery profile:** F.

#### `summarising-a-short-text` · B1 · phrasing
- **Situation:** passing on an article's gist.
- **Frame:** reported speech and -다고 해요.
- **Register boundary:** haeyo summary.
- **Teach and test:** summary items; mastery = main points correct.
- **Mastery profile:** F.

#### `checking-understanding` · B1 · phrasing
- **Situation:** confirming what was said.
- **Frame:** -다고요 (rising), a request to repeat built on 다시 + 말씀 + -아/어 주시겠어요, and a meaning question with 무슨 뜻.
- **Register boundary:** -다고요 with rising tone is neutral; with falling tone it can sound irritated.
- **Teach and test:** listening-confirm items; mastery = confirm a detail.
- **Mastery profile:** F.

#### `informal-go-between` · B1 · phrasing
- **Situation:** relaying between a Korean speaker and someone else.
- **Frame:** -대요 / -래요 contractions.
- **Register boundary:** keep the original's honorifics when reporting about elders.
- **Teach and test:** three-party simulation; mastery = accurate relay.
- **Mastery profile:** F.

#### `formal-register` · B1 · register
- **Situation:** interviews, presentations, emails to professors or companies.
- **Frame:** hapnida, honorific and humble verbs, set openings and closings.
- **Register boundary:** haeyo acceptable in many meetings; hapnida in openings and closings.
- **Teach and test:** email writing; mastery = level-consistent formal email.
- **Mastery profile:** F.

#### `banmal-production` · B1 · register
- **Situation:** after being invited to drop formality (말 놓다), with close friends and younger people.
- **Frame:** -아/어, -(이)야, -자, 너 / 나; calling by name + 아/야.
- **Register boundary:** never uninvited with strangers, elders or seniors; mixing banmal and honorifics (반존대) recognised.
- **Teach and test:** role play only after an explicit invitation in the scenario; mastery = consistent banmal and no banmal outside the invitation.
- **Mastery profile:** F.

#### `plain-written-style` · B1 · register
- **Situation:** diaries, books, essays, headlines.
- **Frame:** -ㄴ다 / -는다 / -다, questions -는가 / -(으)ㄴ가, -냐 (spoken).
- **Register boundary:** read at B1, written at B2; never spoken to a person as politeness.
- **Teach and test:** reading graded texts; mastery = identify and convert plain-style forms.
- **Mastery profile:** F.

### B2

#### `passive-suffixes` · B2 · grammar
- **Form:** -이-, -히-, -리-, -기- passives; -아/어지다 passives; 되다 for 하다 nouns; 받다 / 당하다 with nouns.
- **Meaning and use:** passives exist but are less frequent than in English; agent with 에게 / 한테 / 에 의해 (formal).
- **Typical errors:** choosing the wrong suffix (learn by verb); double passives (-아/어지다 on a suffixed passive), which natives also produce but style guides flag [I]; en, fr and pt-BR learners translate every be-passive and overuse 에 의해; zh-Hans learners map 被 to 당하다 or a suffix where Korean prefers an active clause or a lexical passive; es learners map the se-passive onto -아/어지다.
- **Teach and test:** news-sentence rewriting; mastery = recognise all four suffixes, produce 20 common passives.
- **Mastery profile:** G.

#### `causative-suffixes` · B2 · grammar
- **Form:** -이-, -히-, -리-, -기-, -우-, -구-, -추- causatives; -게 하다; 시키다 for 하다 nouns.
- **Meaning and use:** lexical causatives (direct) vs -게 하다 (indirect, permission); several suffixes are homophonous with passives.
- **Typical errors:** passive/causative confusion when forms coincide; overuse of -게 하다; en learners use -게 하다 for every make/let; fr and es learners map faire/hacer + infinitive onto -게 하다 and miss the lexical causative; zh-Hans learners map 让/使 onto -게 하다; hi learners have suffix causatives of their own (-ā-, -vā-) and transfer the idea well [I].
- **Teach and test:** parenting and workplace scenarios; mastery = distinguish direct and indirect causation.
- **Mastery profile:** G.

#### `retrospective-deon-production` · B2 · grammar
- **Form:** -더라고요, -더라, -던, -았/었던.
- **Meaning and use:** reporting first-hand past observation and feelings; -던 vs -(으)ㄴ for interrupted or repeated past.
- **Typical errors:** first-person intentional actions with -더- (restricted) [I]; -던 vs -았던 nuance; en, es, fr and pt-BR learners have no evidential past and use -았/었어요 everywhere, or use -더라고요 as a plain past tense; zh-Hans learners map it to 原来 or 发现 and over-restrict it.
- **Teach and test:** travel-story telling; mastery = correct evidential use in a narrative.
- **Mastery profile:** G.

#### `concession-deorado-eundedo` · B2 · grammar
- **Form:** -더라도, -는데도 / -(으)ㄴ데도, -(으)ㄴ/는데도 불구하고 (formal).
- **Meaning and use:** hypothetical concession (-더라도) vs factual concession (-는데도).
- **Typical errors:** using -더라도 for real past facts.
- **Teach and test:** argument writing; mastery = factual vs hypothetical concession.
- **Mastery profile:** G.

#### `degree-and-extent` · B2 · grammar
- **Form:** -(으)ㄹ 정도로, -(으)ㄹ수록, -(으)면 -(으)ㄹ수록, -(으)ㄹ 만큼.
- **Meaning and use:** degree and proportional "the more … the more".
- **Typical errors:** -(으)ㄹ수록 without the conditional half in formal writing; spacing.
- **Teach and test:** description with intensity; mastery = both frames in writing.
- **Mastery profile:** G.

#### `seems-na-boda-na-yo` · B2 · grammar
- **Form:** -나 보다 / -(으)ㄴ가 보다, -는 모양이다, -(으)ㄴ/는 듯하다 (written).
- **Meaning and use:** inference from evidence, mostly about others; not for the speaker's own state.
- **Typical errors:** using -나 보다 about oneself; register of -는 듯하다.
- **Teach and test:** inference from clips; mastery = evidence-based inference.
- **Mastery profile:** G.

#### `regret-eul-geol` · B2 · grammar
- **Form:** -(으)ㄹ걸 (그랬다), -지 말걸; -(으)ㄹ걸 as a conjecture (recognition).
- **Meaning and use:** regret about one's own past actions; banmal-like intimacy.
- **Typical errors:** confusing the regret and conjecture senses; en and fr learners reach for a should-have frame with -아/어야 했다 only; es and pt-BR learners map debería haber / deveria ter to -았/었어야 했는데 and miss -(으)ㄹ걸 entirely.
- **Teach and test:** reflection tasks; mastery = regret statements.
- **Mastery profile:** G.

#### `as-soon-as-jamaja` · B2 · grammar
- **Form:** -자마자, -는 대로, -자 (written).
- **Meaning and use:** immediate sequence; -는 대로 for promises and instructions ("as soon as").
- **Typical errors:** tense before -자마자.
- **Teach and test:** procedure and promise tasks; mastery = both forms.
- **Mastery profile:** G.

#### `written-connectives` · B2 · grammar
- **Form:** -(으)며, -(으)나, -고자, -(으)므로, -(으)ㄴ바, -는 한편.
- **Meaning and use:** written argument, reports, news.
- **Typical errors:** using them in casual speech (sounds stilted).
- **Teach and test:** essay paragraphs; mastery = three used correctly in writing.
- **Mastery profile:** G.

#### `nominal-ending-eum` · B2 · grammar
- **Form:** -(으)ㅁ, -았/었음; also -기 in notices.
- **Meaning and use:** memos, minutes, notices, résumé lines, online summary style (`online-tone-and-register`).
- **Typical errors:** -음 vs -기 choice in notices; using it in polite speech.
- **Teach and test:** memo writing; mastery = notice in -음 style.
- **Mastery profile:** G.

#### `counterfactual-and-hypothetical` · B2 · grammar
- **Form:** -았/었으면, -았/었더라면, -(으)ㄹ 텐데, -았/었을 텐데; -거든 (if, before a command or suggestion; recognition).
- **Meaning and use:** unreal past and present conditions, wishes and regret; -(으)ㄹ 텐데 also expectation ("surely, so …").
- **Typical errors:** plain -(으)면 for unreal past conditions (all); -(으)ㄹ 텐데 misread as future.
- **Teach and test:** "what if" discussions; mastery = counterfactual past in production; -거든 recognition only.
- **Mastery profile:** G.

#### `worry-eulkka-bwa` · B2 · grammar
- **Form:** -(으)ㄹ까 봐 (서), -(으)ㄹ까 봐 걱정이다; built on the -(으)ㄹ까 of `suggestions-eulkkayo-eupsida`.
- **Meaning and use:** precautionary action or worry.
- **Typical errors:** reading 봐 as "see"; tense inside; en learners use -(으)ㄹ 수도 있어서 (in case) instead; es and fr learners map por si / au cas où onto -(으)면 and lose the worry; zh-Hans learners map 怕 / 万一 and put the worry verb first.
- **Teach and test:** precaution scenarios; mastery = use in explanations.
- **Mastery profile:** G.

#### `aspectual-auxiliaries-b2` · B2 · grammar
- **Form:** -아/어 가다, -아/어 오다, -곤 하다; -아/어 대다 (recognition).
- **Meaning and use:** progression toward a point or continuing up to now; habitual past; repetitive or excessive action.
- **Typical errors:** reading 가다 / 오다 literally as motion; -곤 하다 for present habits.
- **Teach and test:** life-history narratives; mastery = -아/어 오다 and -곤 하다 in writing; -아/어 대다 recognition only.
- **Mastery profile:** G.

#### `scrambling-afterthought-and-clefts` · B2 · grammar
- **Form:** fronting of objects and adverbials; post-verbal afterthoughts in speech; -는 것은 … 이다 cleft.
- **Meaning and use:** emphasis and focus; afterthoughts are common in conversation and drama.
- **Typical errors:** reading post-verbal phrases as errors; over-using clefts in speech.
- **Teach and test:** transcript reading; mastery = identify the focused element in 10 items.
- **Mastery profile:** G.

#### `ellipsis-and-zero-reference` · B2 · grammar
- **Form:** zero subjects and objects across sentences; honorific -시- and speech level as reference clues.
- **Meaning and use:** Korean drops whatever context supplies; learners must recover referents and know when to restate a name or title.
- **Typical errors:** restating pronouns in every sentence (en, fr, es, pt-BR); losing track of who did what (all).
- **Teach and test:** "who did it" questions on dialogues and stories; mastery = 85% referent recovery.
- **Mastery profile:** G.

#### `nuanced-connectives-c1` · B2 · grammar
- **Form:** -느라고, -길래, -더니, -다가는, -는 바람에.
- **Meaning and use:** excuse (busy doing), discovered reason, observed change, warning of consequence, unexpected cause. Re-levelled C1 → B2 by the resolver (ISC 3–4 material [I]); the id keeps its old suffix.
- **Typical errors:** subject and person restrictions (-느라고 same subject and no past inside, -더니 observation, -는 바람에 not for good outcomes); en and fr learners use -아서 for all of them.
- **Teach and test:** narrative and excuse tasks; mastery = correct use of three.
- **Mastery profile:** G.

#### `exclamatory-and-rhetorical-endings` · B2 · grammar
- **Form:** -다니, -(으)ㄹ 리가 없다, -는 셈이다, -(으)ㄹ 뿐이다.
- **Meaning and use:** disbelief, impossibility, approximation, limitation. Re-levelled C1 → B2 by the resolver (ISC 3–4 material [I]).
- **Typical errors:** literal reading of rhetorical forms.
- **Teach and test:** reactions in drama clips; mastery = recognition plus use of two.
- **Mastery profile:** G.

#### `near-miss-and-pretence` · B2 · grammar
- **Form:** -(으)ㄹ 뻔했다 (always past in use); -(으)ㄴ/는 척하다 with -(으)ㄴ for past and adjectives, -는 for present verbs; 체하다 recognised as the more written synonym.
- **Meaning and use:** near misses in stories and complaints; pretending (to know, to be asleep, to be fine).
- **Typical errors:** present tense on 뻔하다 (all); 척하다 allomorph by predicate type; en learners use -(으)ㄹ 수 있었다 for "almost"; es and fr learners map casi / faillir onto 거의 + past and miss the construction.
- **Teach and test:** mishap and anecdote tasks; mastery = both constructions recalled and one used in a short story.
- **Mastery profile:** G.

#### `worth-eul-manhada` · B2 · grammar
- **Form:** -(으)ㄹ 만하다 (spoken -(으)ㄹ 만해요); -(으)ㄹ 만한 + noun.
- **Meaning and use:** worth doing (a film worth seeing), bearable (it's manageable), good enough; reviews and recommendations.
- **Typical errors:** reading 만 as "only" (all); allomorph after ㄹ stems; en learners use -(으)면 좋겠어요 for recommendations instead.
- **Teach and test:** review and recommendation tasks; mastery = recall plus one recommendation in production.
- **Mastery profile:** G.

#### `while-at-it-neun-gime` · B2 · grammar
- **Form:** -는 김에 (present), -(으)ㄴ 김에 (already done), N 김에 with a few nouns (recognition).
- **Meaning and use:** doing something extra because the occasion is there ("since I'm out anyway"); everyday plans and offers.
- **Typical errors:** using it for unrelated purpose (all); tense inside; en learners use -(으)면서 (while) instead.
- **Teach and test:** errand and offer scenarios; mastery = one productive use plus recognition of the past form.
- **Mastery profile:** G.

#### `additive-and-contrastive-neun-de-daga-banmyeon` · B2 · grammar
- **Form:** -(으)ㄴ/는 데다(가) and N인 데다가; -(으)ㄴ/는 반면(에), 반면에 at the start of a sentence.
- **Meaning and use:** stacking reasons or qualities (on top of that) and setting two facts against each other (whereas), in reviews, comparisons and argument writing.
- **Typical errors:** allomorph by predicate type (all); -는데 used where -는 데다가 is meant (all); zh-Hans learners map 而 to -지만 and miss the balanced contrast.
- **Teach and test:** product comparison and pros-and-cons writing; mastery = each frame used correctly once in a written task, plus recall.
- **Mastery profile:** G.

#### `assumption-eul-tenikka` · B2 · grammar
- **Form:** -(으)ㄹ 테니까 (spoken -(으)ㄹ 테니), past -았/었을 테니까; related -(으)ㄹ 텐데 kept in `counterfactual-and-hypothetical`.
- **Meaning and use:** a reason based on what the speaker expects (it will surely be so, so…) or on the speaker's own commitment (I will, so you…), usually followed by a suggestion or command.
- **Typical errors:** confusing it with -(으)ㄹ 텐데 (all); third-person commitment reading; en learners use -(으)니까 and lose the expectation.
- **Teach and test:** planning and offer scenarios; mastery = both readings recognised, one productive use.
- **Mastery profile:** G.

#### `news-and-media-vocab` · B2 · vocabulary
- **Scope:** news vocabulary, mostly Sino-Korean.
- **Size and band:** B2 band (3,501–6,000); Leipzig news ranks are a good fit here (§4).
- **Entry data:** lemma, roots.
- **Teach and test:** news reading; mastery = follow a short news item.
- **Mastery profile:** V.

#### `society-politics-vocab` · B2 · vocabulary
- **Scope:** parties, elections, the National Assembly, social issues.
- **Size and band:** ~100 lemmas.
- **Entry data:** lemma, roots, neutrality note.
- **Teach and test:** explain an issue neutrally; mastery = summarise a news story.
- **Mastery profile:** V.

#### `business-and-economy-vocab` · B2 · vocabulary
- **Scope:** companies, the economy, prices, real estate.
- **Size and band:** ~100 lemmas.
- **Entry data:** lemma, roots.
- **Teach and test:** business news; mastery = explain a chart in words.
- **Mastery profile:** V.

#### `science-environment-vocab` · B2 · vocabulary
- **Scope:** climate, energy, health, technology.
- **Size and band:** ~100 lemmas.
- **Entry data:** lemma, roots, loan doublets.
- **Teach and test:** science news; mastery = summarise an article.
- **Mastery profile:** V.

#### `arts-culture-vocab` · B2 · vocabulary
- **Scope:** film, drama, music industry, literature.
- **Size and band:** ~80 lemmas.
- **Entry data:** lemma, loans.
- **Teach and test:** review writing; mastery = a short review.
- **Mastery profile:** V.

#### `word-building` · B2 · vocabulary
- **Scope:** Sino-Korean compounding; suffixes -적, -화, -성, -님, -들, -가, -자, -권; prefixes 비-, 불-, 무-, 재-.
- **Size and band:** affix families, not counted as lemmas.
- **Entry data:** affix, meaning, register.
- **Teach and test:** decompose unseen words; mastery = infer meaning of 20 unseen derivatives.
- **Mastery profile:** V.

#### `seoul-colloquial-sound-shifts` · B2 · pronunciation
- **Contrast:** 오 → 우 in endings and particles (하고 → 하구, 나도 → 나두 as labels), shortened forms, fast-speech reductions. Online spellings such as 여 for 요 are a written style and belong to `informal-messages`, not to speech.
- **Scoring:** recognition only in listening; production not required.
- **Minimal-pair families:** standard vs colloquial forms of the same ending.
- **Teach and test:** caption vs audio comparison; mastery = recognise 15 shifts. `cando.b2.phonology` production (clear, natural pronunciation) waits for audio scoring (notes §1, open item).
- **Mastery profile:** P.

#### `argument-connectors` · B2 · phrasing
- **Situation:** structuring an argument.
- **Frame:** 우선, 게다가, 반면에, 따라서, 결론적으로.
- **Register boundary:** written and formal spoken.
- **Teach and test:** argument outlines; mastery = connectors in a 200-word essay.
- **Mastery profile:** O.

#### `concession-and-opposition` · B2 · phrasing
- **Situation:** conceding and opposing.
- **Frame:** -기는 하지만, -더라도, 물론 … 지만.
- **Register boundary:** softened with seniors.
- **Teach and test:** debate tasks; mastery = concede then oppose.
- **Mastery profile:** O.

#### `facilitating-a-discussion` · B2 · phrasing
- **Situation:** inviting views and moving on.
- **Frame:** honorific questions to participants, 그럼 다음으로.
- **Register boundary:** hapnida and honorifics in meetings.
- **Teach and test:** meeting simulation; mastery = run a 5-minute discussion.
- **Mastery profile:** O.

#### `hedging-and-nuance` · B2 · phrasing
- **Situation:** softening claims.
- **Frame:** -는 것 같다, -나 보다, 좀, 약간, -(으)ㄹ 수도 있다, -(으)ㄴ/는 편이다.
- **Register boundary:** expected in most registers.
- **Teach and test:** rewrite blunt statements; mastery = at least 3 of the listed hedge labels used correctly across 2 rewrites on different days (pattern match, then the D7 LLM check for fit).
- **Mastery profile:** O.

#### `online-collaboration` · B2 · phrasing
- **Situation:** work group chats.
- **Frame:** haeyo with -(으)시-; confirmation chunks (알겠습니다, 확인했습니다); -(으)ㄹ게요 for taking on a task; no consonant-only abbreviations with seniors.
- **Register boundary:** no chat abbreviations with seniors.
- **Teach and test:** group-chat tasks; mastery = in 2 tasks on different days, haeyo or hapnida throughout, -시- for seniors, one -(으)ㄹ게요 commitment and no ㅋㅋ-type abbreviations to a senior (pattern match + D7 check).
- **Mastery profile:** O.

#### `polite-disagreement` · B2 · phrasing
- **Situation:** disagreeing with seniors.
- **Frame:** agree-then-redirect, background -는데요, questions instead of statements.
- **Register boundary:** never blunt contradiction upward.
- **Teach and test:** role play with a senior; mastery = disagreement without face loss.
- **Mastery profile:** O.

#### `reformulating` · B2 · phrasing
- **Situation:** saying it another way.
- **Frame:** 그러니까, 다시 말해서, 즉, -다는 거예요.
- **Register boundary:** 즉 is written.
- **Teach and test:** paraphrase tasks; mastery = paraphrase a statement.
- **Mastery profile:** O.

#### `relaying-detailed-arguments` · B2 · phrasing
- **Situation:** passing on detailed arguments.
- **Frame:** reported speech with written connectives.
- **Register boundary:** keep the original's stance markers.
- **Teach and test:** mediation from articles; mastery = accurate relay.
- **Mastery profile:** O.

#### `structuring-an-argument` · B2 · phrasing
- **Situation:** essays and talks.
- **Frame:** introduction–body–conclusion with written connectives; plain style.
- **Register boundary:** plain style in writing, hapnida in talks.
- **Teach and test:** essay; mastery = structured 300-word essay.
- **Mastery profile:** O.

#### `verb-noun-collocations` · B2 · phrasing
- **Situation:** fixed noun–verb pairs (decisions, attention, effort).
- **Frame:** noun + 을/를 + light verb.
- **Register boundary:** neutral.
- **Teach and test:** collocation matching; mastery = 40 collocations.
- **Mastery profile:** O.

#### `professional-writing-register` · B2 · register
- **Situation:** work emails, reports.
- **Frame:** hapnida, -(으)시-, humble verbs, set greetings and closings.
- **Register boundary:** consistent level throughout.
- **Teach and test:** email tasks; mastery = professional email.
- **Mastery profile:** O.

#### `news-broadcast-style` · B2 · register
- **Situation:** TV news and headlines.
- **Frame:** hapnida, written syntax, clipped headline style with noun endings.
- **Register boundary:** recognition-heavy; production in mock reports.
- **Teach and test:** news listening; mastery = summarise a broadcast.
- **Mastery profile:** O.

#### `workplace-honorifics` · B2 · register
- **Situation:** office hierarchy.
- **Frame:** title + 님, speaking about a superior to a superior (압존법, now relaxed) [I].
- **Register boundary:** modern offices vary; teach the safe default.
- **Teach and test:** office scenarios; mastery = correct titles and honorifics.
- **Mastery profile:** O.

### C1

#### `inevitability-gi-maryeonida` · C1 · grammar
- **Form:** -기 마련이다; -는 법이다 (verbs), -(으)ㄴ 법이다 (adjectives).
- **Meaning and use:** general truths and what naturally happens; essays, advice, commentary and proverb-like statements.
- **Typical errors:** using it for one-off events (all); -는 법이다 confused with 법 (law) or with -는 방법 (way of); en learners use -(으)ㄹ 수밖에 없다 for every "bound to".
- **Teach and test:** advice and essay tasks; mastery = one correct use of each in writing on two days (pattern match + D7 check).
- **Mastery profile:** G.

#### `extreme-degree-eul-jigyeongida` · C1 · grammar
- **Form:** -(으)ㄹ 지경이다; -다시피 하다 (almost to the point of doing); -다시피 with 알다 / 보다 (as you know, as you see).
- **Meaning and use:** extreme degree in complaints and stories; near-total action; the -다시피 discourse frame in speeches and writing.
- **Typical errors:** the two -다시피 uses confused (all); -(으)ㄹ 지경이다 with positive states (it is mostly negative) [I].
- **Teach and test:** complaint and anecdote tasks; mastery = each frame recognised and two used correctly in production.
- **Mastery profile:** G.

#### `sajaseongeo-idioms` · C1 · vocabulary
- **Scope:** four-character idioms in news and speeches.
- **Size and band:** ~100 attested items.
- **Entry data:** idiom, literal and figurative meaning, register.
- **Teach and test:** news-headline items; mastery = recognise 60.
- **Mastery profile:** V.

#### `neologisms-and-abbreviations` · C1 · vocabulary
- **Scope:** clipped words and internet coinages; recognition only.
- **Size and band:** attested in captions, refreshed often.
- **Entry data:** form, expansion, date first attested, register.
- **Teach and test:** recognition only.
- **Mastery profile:** R.

#### `hanja-in-headlines-recognition` · C1 · vocabulary
- **Scope:** single Hanja for countries and parties in headlines.
- **Size and band:** ~30 characters.
- **Entry data:** character, Hangul reading, meaning.
- **Teach and test:** recognition only.
- **Mastery profile:** R.

#### `academic-lexicon` · C1 · vocabulary
- **Scope:** Sino-Korean academic words.
- **Size and band:** C1 band (6,001–9,000).
- **Entry data:** lemma, roots, register.
- **Teach and test:** lecture and essay reading; mastery = use 50 in writing.
- **Mastery profile:** V.

#### `proverbs-and-references` · C1 · vocabulary
- **Scope:** 속담 and references to well-known films and dramas.
- **Size and band:** ~80 attested.
- **Entry data:** proverb, meaning, typical context.
- **Teach and test:** context matching; mastery = recognise 50.
- **Mastery profile:** V.

#### `synonym-precision` · C1 · vocabulary
- **Scope:** native vs Sino-Korean synonyms and register.
- **Size and band:** synonym sets.
- **Entry data:** set, register notes.
- **Teach and test:** choose the right word for register; mastery = 80% choices.
- **Mastery profile:** V.

#### `expressive-intonation` · C1 · pronunciation
- **Contrast:** pitch and lengthening for surprise, sarcasm, aegyo, emphasis.
- **Scoring:** audio later; listening recognition now.
- **Minimal-pair families:** same ending, different attitude.
- **Teach and test:** recognition then shadowing.
- **Mastery profile:** P.

#### `debate-and-persuasion` · C1 · phrasing
- **Situation:** panels and comment threads.
- **Frame:** indirect openings, concession then argument.
- **Register boundary:** hapnida in panels.
- **Teach and test:** debate simulation; mastery = persuasive turn.
- **Mastery profile:** O.

#### `explaining-cultural-references` · C1 · phrasing
- **Situation:** explaining dramas, memes, history.
- **Frame:** background + reported meaning.
- **Register boundary:** neutral.
- **Teach and test:** mediation tasks; mastery = clear explanation.
- **Mastery profile:** O.

#### `idiomatic-fluency` · C1 · phrasing
- **Situation:** natural idiom use.
- **Frame:** attested idioms only (from `idioms` and `proverbs-and-references`).
- **Register boundary:** avoid in formal writing.
- **Teach and test:** conversation tasks; mastery = 3 attested idioms used in a fitting context across 2 tasks on different days (pattern match on the idiom, D7 check for context).
- **Mastery profile:** O.

#### `irony-and-understatement` · C1 · phrasing
- **Situation:** sarcasm and understatement.
- **Frame:** intonation and endings (-네요, -거든요, -군요 with ironic tone; -다니).
- **Register boundary:** recognition mostly.
- **Teach and test:** clip-based recognition; mastery = ≥ 80% on "sincere or ironic" items over 10 clips on two days, plus one short explanation of an ironic line (D7 check). It no longer waits for `expressive-intonation`.
- **Mastery profile:** O.

#### `steering-a-discussion` · C1 · phrasing
- **Situation:** leading a meeting with seniority.
- **Frame:** honorific invitations, summaries.
- **Register boundary:** hapnida and honorifics.
- **Teach and test:** meeting simulation; mastery = steer to a decision.
- **Mastery profile:** O.

#### `storytelling-and-anecdote` · C1 · phrasing
- **Situation:** variety-show style anecdotes.
- **Frame:** -더라고요, -았/었는데, -거든요, -다가, -는 바람에, punchline timing.
- **Register boundary:** haeyo.
- **Teach and test:** anecdote telling; mastery = profile O rubric on 2 anecdotes on different days, with at least 3 of the frame labels present and correct.
- **Mastery profile:** O.

#### `synthesis-of-sources` · C1 · phrasing
- **Situation:** combining articles or clips.
- **Frame:** reported speech (-다고 하다, -에 따르면), written connectives (-(으)며, 반면에, 따라서), plain written style.
- **Register boundary:** plain written style.
- **Teach and test:** synthesis writing from two short sources; mastery = profile O rubric on 2 tasks, with both sources reported with a quotative and the plain style held throughout. Lesson only until a source-plus-free-response feed item (D7) exists.
- **Mastery profile:** O.

#### `wordplay-and-humour` · C1 · phrasing
- **Situation:** puns on Sino-Korean homophones, variety-show captions.
- **Frame:** attested jokes only.
- **Register boundary:** recognition mostly.
- **Teach and test:** caption-based recognition; mastery = ≥ 80% on "what is the joke" items over 10 captions on two days, plus one explanation of a pun (D7 check).
- **Mastery profile:** O.

#### `written-cohesion` · C1 · phrasing
- **Situation:** long texts.
- **Frame:** written connectives, plain style, zero reference.
- **Register boundary:** written.
- **Teach and test:** essay revision; mastery = cohesive essay.
- **Mastery profile:** O.

#### `register-switching` · C1 · register
- **Situation:** switching levels for effect within one conversation.
- **Frame:** banmal, haeyo, hapnida, 반존대.
- **Register boundary:** switching downward needs licence.
- **Teach and test:** clip analysis then role play; mastery = explain and perform a switch.
- **Mastery profile:** O.

#### `online-tone-and-register` · C1 · register
- **Situation:** community and comment styles.
- **Frame:** -음 style, aggressive styles recognised.
- **Register boundary:** aggressive styles recognition only.
- **Teach and test:** classify comment styles.
- **Mastery profile:** O.

#### `strong-language-awareness` · C1 · register
- **Situation:** swearing in film and online.
- **Frame:** recognition of strength and target.
- **Register boundary:** never produced.
- **Teach and test:** recognition only.
- **Mastery profile:** R.

#### `literary-and-journalistic-register` · C1 · register
- **Situation:** editorials, columns, fiction.
- **Frame:** plain style, written connectives.
- **Register boundary:** written.
- **Teach and test:** reading; mastery = identify stance.
- **Mastery profile:** O.

#### `regional-dialect-recognition` · C1 · register
- **Situation:** Gyeongsang and Jeolla speech in film and TV.
- **Frame:** endings and pitch features.
- **Register boundary:** recognition only.
- **Teach and test:** dialect identification; recognition only.
- **Mastery profile:** R.

### C2

#### `literary-grammar-recognition` · C2 · grammar
- **Form:** older and literary endings (e.g. -노라, -도다, -(으)리라, -(으)ㅂ니다 variants in period speech, -사옵-), the middle speech levels 하오체 (-오, -소, -(으)시오) and 하게체 (-네, -게, -나, -세), and the 해라체 imperative -아라/-어라 and -거라, all as labels [I].
- **Meaning and use:** historical dramas, classic fiction, poetry; 하게체 from older speakers to adult juniors (a son-in-law, a former student) and 하오체 on older signs and in period drama.
- **Typical errors:** reading them as modern forms; taking 하오체 as rude or 하게체 as banmal.
- **Teach and test:** recognition only (FE-21 exemption requested); mastery = ≥ 85% on identifying the level and meaning of a line over 12 items on two days.
- **Mastery profile:** R.

#### `written-concessives-eundeul-geonman` · C2 · grammar
- **Form:** -(으)ㄴ들 (even if, rhetorical), -건만 (although, literary), -거니와 (not only … but also), -(으)ㄹ망정 (even if it means), as labels [I].
- **Meaning and use:** essays, editorials, speeches and literary prose; rare in speech.
- **Typical errors:** reading -(으)ㄴ들 as a plural; using them in conversation (all).
- **Teach and test:** reading items, then formal writing; mastery = ≥ 85% recognition over 12 items on two days, plus two of the four used correctly in formal writing tasks (pattern match + D7 check). Cites `cando.c2.grammar`.
- **Mastery profile:** G.

#### `connotation-and-nuance` · C2 · vocabulary
- **Scope:** connotation of native, Sino-Korean and loan synonyms.
- **Size and band:** synonym sets at C2 band (9,001–12,000).
- **Entry data:** set, connotation notes.
- **Teach and test:** choose for connotation; mastery = 85%.
- **Mastery profile:** V.

#### `rare-and-literary-lexicon` · C2 · vocabulary
- **Scope:** rare and literary words.
- **Size and band:** C2 band (9,001–12,000), filtered for literary and rare items (§4.5).
- **Entry data:** lemma, register, native / Sino-Korean origin.
- **Teach and test:** literary reading; mastery = recognise ≥ 80% of a 50-word set in context on two days, and use 10 correctly in writing tasks (profile V).
- **Mastery profile:** V.

#### `prosody-for-precision` · C2 · pronunciation
- **Contrast:** phrasing and pitch to disambiguate long sentences.
- **Scoring:** audio later.
- **Minimal-pair families:** attachment ambiguities by phrasing.
- **Teach and test:** shadowing; outside level-up.
- **Mastery profile:** P.

#### `regional-accents` · C2 · pronunciation
- **Contrast:** fast regional speech, Gyeongsang pitch accent, Jeju in subtitled clips.
- **Scoring:** recognition only.
- **Minimal-pair families:** pitch-distinguished words in Gyeongsang [I].
- **Teach and test:** recognition only.
- **Mastery profile:** R.

#### `allusion-and-wordplay` · C2 · phrasing
- **Situation:** allusions and layered wordplay.
- **Frame:** attested sources.
- **Register boundary:** recognition-led.
- **Teach and test:** explanation tasks; mastery = identify the source of 8 of 10 attested allusions, and explain 2 in writing (D7 check).
- **Mastery profile:** O.

#### `building-consensus` · C2 · phrasing
- **Situation:** agreement in a hierarchy.
- **Frame:** summaries, honorific invitations, face-saving.
- **Register boundary:** hapnida and honorifics.
- **Teach and test:** simulation; mastery = consensus reached.
- **Mastery profile:** O.

#### `explaining-how-a-text-works` · C2 · phrasing
- **Situation:** slant and framing in news and essays.
- **Frame:** analytical labels: -다고 주장하다, -(으)ㄴ/는 것으로 보이다, 반면에, 따라서; the plain written style.
- **Register boundary:** written.
- **Teach and test:** analysis writing; mastery = profile O rubric on 2 analyses on different days, each naming the stance and at least two framing devices with a quotative frame. Lesson only until D7 feed items exist.
- **Mastery profile:** O.

#### `fine-modification` · C2 · phrasing
- **Situation:** shades of certainty and attitude.
- **Frame:** endings and hedges by label: -(으)ㄹ 것이다, -(으)ㄹ지도 모르다, -는 셈이다, -기 마련이다, -(으)ㄹ 뿐이다, 다소, 어느 정도.
- **Register boundary:** all registers.
- **Teach and test:** rewrite tasks that change one claim's certainty; mastery = 3 of the listed labels used correctly in 2 rewrites on different days (pattern match + D7 check). Cites `cando.c2.grammar`.
- **Mastery profile:** O.

#### `genre-conventions` · C2 · phrasing
- **Situation:** cover letters, condolences, speeches, columns.
- **Frame:** genre templates by label: 자기소개서 structure, condolence formulae (삼가, 명복), speech openings in hapnida, column style in the plain written style.
- **Register boundary:** genre-specific.
- **Teach and test:** genre writing; mastery = profile O rubric on 2 genres on different days, with the genre's required labels present.
- **Mastery profile:** O.

#### `managing-online-friction` · C2 · phrasing
- **Situation:** calming heated threads.
- **Frame:** de-escalation moves by label: acknowledging (-(으)ㄴ/는 것 같아요, 그렇죠), redirecting (-는데요), polite haeyo, no -음 style or banmal.
- **Register boundary:** polite haeyo.
- **Teach and test:** simulation; mastery = profile O rubric on 2 threads on different days, with haeyo held throughout and at least one acknowledging move.
- **Mastery profile:** O.

#### `self-repair-and-restructuring` · C2 · phrasing
- **Situation:** restructuring mid-sentence when verb-final order traps you.
- **Frame:** repair markers by label: 아니, 그러니까, 다시 말하면, 뭐랄까; restarting the clause with a new verb.
- **Register boundary:** speech.
- **Teach and test:** spontaneous speaking (transcript-scored); mastery = 2 completed repairs that end in a grammatical verb-final clause across 2 tasks on different days (D7 check). Cites `cando.c2.grammar`.
- **Mastery profile:** O.

#### `social-meaning-of-variation` · C2 · register
- **Situation:** what dialect, level and loan choices signal.
- **Frame:** analysis of a clip by label: speech level, dialect endings, loanword choice.
- **Register boundary:** n/a.
- **Teach and test:** discussion tasks; mastery = for 8 of 10 clips, name the level or variety and one social reading, plus one written explanation (profile O).
- **Mastery profile:** O.

#### `institutional-and-diplomatic-register` · C2 · register
- **Situation:** official statements, ceremonies.
- **Frame:** hapnida, written connectives (-(으)며, -고자), formal vocabulary, -(으)ㅂ니다 closings.
- **Register boundary:** formal only.
- **Teach and test:** statement writing; mastery = profile O rubric on 2 statements on different days, with hapnida or the plain written style held throughout and no haeyo.
- **Mastery profile:** O.

#### `cross-cultural-mediation` · C2 · register
- **Situation:** hierarchy, age, directness across cultures.
- **Frame:** explanation and reframing with -다고 하다, -는 편이다, -(으)ㄹ 수도 있다.
- **Register boundary:** n/a.
- **Teach and test:** mediation tasks (source plus free response); mastery = profile O rubric on 2 tasks on different days. Lesson only until D7 feed items exist.
- **Mastery profile:** O.

#### `northern-standard-recognition` · C2 · register
- **Situation:** news and defector interviews.
- **Frame:** vocabulary, spelling and loan differences (e.g. initial ㄹ and ㄴ retained where the south applies the initial-sound rule 두음법칙, `sino-korean-roots`) [I].
- **Register boundary:** recognition only; respectful framing.
- **Teach and test:** recognition only.
- **Mastery profile:** R.

---

## §3 Pronunciation, tone and phoneme notes

All [I] unless tagged. The map's § Pronunciation inventory notes are the base; this section adds
what the pronunciation card and the speech stack need.

**Inventory (Seoul, younger speakers).**
- **Vowels:** seven monophthongs in practice /i e a o u ʌ ɯ/; ㅐ and ㅔ merged as /e/; ㅚ and ㅟ
  mostly diphthongs [we] and [wi]; ㅢ is [ɯi] word-initially, [i] after a consonant, [e] as the
  possessive particle, [i] or [ɯi] elsewhere. Vowel length is historically distinctive but lost
  for most speakers under about 50 [I]; not taught.
- **Consonants:** three-way lax / aspirated / tense for stops and affricates (ㄱ ㅋ ㄲ, ㄷ ㅌ ㄸ,
  ㅂ ㅍ ㅃ, ㅈ ㅊ ㅉ); lax stops are voiced between voiced sounds; ㅅ / ㅆ (lax and tense, both
  palatalised before /i/); ㅎ; nasals ㅁ ㄴ ㅇ [ŋ]; one liquid ㄹ ([ɾ] onset, [l] coda and
  geminate). Codas are unreleased and neutralise to seven: [k̚ n t̚ l m p̚ ŋ].
- **Prosody:** no lexical stress and no lexical tone in Seoul Korean. The accentual phrase
  (Jun) has a rising pattern whose first syllable is high after aspirated and tense consonants
  and ㅅ/ㅎ, and low otherwise; this pitch is now the main cue separating lax from aspirated
  stops for younger Seoul speakers (tonogenesis in progress) [I]. Gyeongsang and Hamgyŏng
  dialects have lexical pitch accent (recognition only).

**Hard contrasts by native language.**

| Native language | Hardest contrasts | Notes for the card |
|---|---|---|
| en | lax vs aspirated stops (en voiceless stops are aspirated; lax heard as aspirated or voiced); tense series; ㅓ/ㅗ, ㅡ/ㅜ; unreleased finals; final ㄹ | Show the pitch cue on the next vowel; cue "no puff, no voice, tight throat" for tense |
| es | aspiration is new; tense is new; ㅓ, ㅡ new; final consonants | Spanish tap transfers to intervocalic ㄹ (positive) |
| zh-Hans | tense series (Mandarin has aspirated vs unaspirated only); stop and ㄹ codas | Mandarin aspiration contrast helps lax vs aspirated |
| hi | the tense series matches neither Hindi series (often heard as unaspirated voiceless); ㅓ, ㅡ | Hindi has voicing contrast; Korean lax stops are voiceless initially |
| pt-BR | aspiration and tense new; epenthetic vowels after codas; palatalisation of /t d/ before /i/ transfers wrongly to ㅌ/ㄷ in non-palatalising contexts | Flag inserted vowels in loanwords |
| fr | no aspiration; ㅓ vs ㅗ; ㅡ unrounded | French lack of stress is a positive transfer for phrasing |

**Connected speech.** Linking, nasalisation, tensification, aspiration and ㅎ weakening,
palatalisation, n-insertion and liquidisation (P3 concepts). These make spelling and sound
diverge in almost every sentence, so the tap-to-read **pronunciation spelling** (g2pk output,
reviewed against the NIKL dictionary pronunciation field; `docs/languages/ko.md` §E.2 [V-doc])
is shown from A2 on.

**Intonation.** Final boundary tone carries sentence type in haeyo (rise for yes/no questions,
fall for statements, varied for wh-questions); endings like -는데요, -거든요, -잖아요 carry
characteristic final contours; aegyo and sarcasm use lengthening and exaggerated contours
(`expressive-intonation`).

**Script–sound mapping.** Hangul is close to phonemic at the morpheme level (morphophonemic
spelling): the spelling keeps the stem shape and the sound changes apply on top. Reading aloud
therefore needs both the letters (A1 track) and the rules (A2–B1 P3 concepts). Revised
Romanization is a reading aid in the script track only.

**What ASR and TTS can and cannot do.** Omnilingual reports CER 5.8 for `kor_Hang` [V-doc:
`docs/languages/ko.md` S5]; ElevenLabs Scribe puts Korean in its "Good" bucket [V-doc: same,
S1]. A transcript is in standard spelling, so it cannot show sound changes, the ㅐ/ㅔ merger,
aspiration or tenseness when the word is still recognised, or pitch. It can weakly show a
series or vowel error only when that yields another word, and only if decoding is not biased to
the expected answer (map, § Pronunciation inventory notes). TTS voices are Seoul standard and
produce sound changes correctly in most cases [I]; review a sample of the pronunciation-spelling
layer against TTS output for the top 1,000 words *(judgement)*.

**What the pronunciation card must show.** The Hangul spelling, the pronunciation spelling in
brackets where it differs, audio at normal and slow speed, the three-way series badge for stop
syllables (lax / aspirated / tense) with a pitch sketch of the following vowel, and the named
sound change that applies (one rule name per card) *(judgement)*.

---

## §4 Frequency vocabulary plan

### 4.1 Decision

**Primary source, licence verified at the source today: the NIKL learner vocabulary list
(국립국어연구원, 한국어 학습용 어휘 목록, May 2003)**, which carries a frequency rank (순위) from
the 2002 *Survey of the frequency of modern Korean* (『현대 국어 사용 빈도 조사』) and a grade
A/B/C for each of 5,965 words [V].
- **Licence:** both NIKL download pages (the English "Other Public Sources" page and the Korean
  기타 자료 page for the Excel file, last modified 2 March 2015) state: "공공저작물 자유이용허락
  표시 기준(공공누리, KOGL) 제1 유형 조건에 따라 저작물의 출처를 구체적으로 표시한 후 이용할 수
  있습니다" [V, read 9 December 2026; the resolver re-read the English page the same day and found
  the same KOGL type 1 statement, after reviewer B had a connection reset on it].
- **KOGL type 1 terms** (kogl.or.kr, read today): "온·오프라인을 통하여 공유 및 이용 가능",
  "2차적 저작물로 변경하여 이용 가능", "이 저작물은 영리 목적으로 이용할 수 있습니다", with the
  condition "저작물의 출처를 표시하셔야 합니다" and the warning not to imply sponsorship or a special
  relationship with the public body; the licence ends automatically on breach [V]. In short:
  commercial use and derivatives allowed, attribution required, **no share-alike**.
- **What the file holds** [V computed from `한국어 학습용 어휘 목록.txt`, cp949, downloaded today]:
  5,966 lines including the header; 5,897 rows with a numeric rank (1 to 57,151). Grade A has 960
  ranked rows (median rank 1,100; 47.7% within rank 1,000), grade B 2,081 (median 2,499), grade C
  2,856 (median 4,449). 4,632 rows rank within the survey's top 6,000.
- **Why it is primary despite its age:** it is the only Korean frequency-ranked list with a
  clear commercial licence and no share-alike that I could verify at the source today, and its
  ranks and grades cover the A1–B2 targets (~6,000). Its limits: 2002 data, mostly written
  sources [I], no modern loans or internet vocabulary, and a cap at 5,965 words.

**Extension and re-ranking source: the Leipzig Corpora Collection, Korean** (`kor_news_2022_1M`,
262 MB, and `kor_wikipedia_2021_1M`, 220 MB, both answering HTTP 200 today; `kor_news_2020_1M`
also present) [V].
- **Licence, as far as it could be checked:** Leipzig's own API description
  (`https://api.wortschatz-leipzig.de/ws/v3/api-docs`, read today) declares
  `"license":{"name":"CC BY 4.0","url":"http://creativecommons.org/licenses/by/4.0/"}` with terms
  of service at `https://wortschatz-leipzig.de/usage` [V]. That field describes the REST API (the
  web service); it does not name the downloadable corpus archives, so it is weaker evidence for
  the downloads than for the API. **Not verified:** the usage page and
  the download pages are behind an anti-bot challenge that I did not get around, and the
  downloaded `kor_news_2022_10K` archive contains no licence file [V computed: file list]. Some
  third-party mirrors of other Leipzig subsets on Hugging Face are tagged `cc-by-nc-4.0` [V: the
  mirrors' tags]; that is the mirror's claim, not Leipzig's, but it is a reason to confirm.
- **Use, conditional on §4.7:** ranks above 6,000 (B2–C2 bands), modern vocabulary missing from
  the 2002 list, and a check on the NIKL ranks. Written register only (news, encyclopaedia).
  Until the download licence is confirmed, Leipzig is for internal checks only and feeds no
  shipped or ranked file.
- **If confirmed CC BY 4.0:** attribution only, no share-alike, server-side or bundled.

**Spoken re-weighting: Okiri's own pool captions** (`docs/languages/ko.md` §2.1 source 1
[V-doc]): counts from what learners hear, server-side, never redistributed. Becomes the main
ranking signal once the pool reaches about 3M eojeol [V-doc], with the NIKL grades as the level
anchor.

**Fallbacks and cross-checks (not primary):**
- **FrequencyWords** (hermitdave): README "MIT License for code. CC-by-sa-4.0 for content."; the
  LICENSE file is the MIT text [V]. OpenSubtitles-derived, spoken-like, but **eojeol forms, not
  lemmas**, and share-alike on any shipped derivative. The Korean file request returned HTTP 429
  today, so its presence is [I]. Cross-check only.
- **wordfreq:** README "data files that may be redistributed under a Creative Commons
  Attribution-ShareAlike 4.0 license"; Korean is listed and tokenised with `mecab-ko-dic` [V].
  Sunset, form-based, share-alike: not used (`vocabulary-frequency-plan.md` §1.3 reasoning [V-doc]).
- **NIKL Modu Corpus, Korean Basic Dictionary (CC BY-SA), AI Hub, OpenSubtitles:** as in
  `docs/languages/ko.md` §2.1 [V-doc]; commercial terms for Modu are unconfirmed.

### 4.2 What the sample shows

[V computed] from `kor_news_2022_10K-sentences.txt` (10,000 sentences, 154,406 eojeol) with
Kiwi 0.25.1, counting content morphemes (nouns, numerals, pronouns, verb, adjective and
auxiliary stems with -다, determiners, adverbs, interjections, roots) and keeping particles and
endings apart as grammar:
- 169,144 content tokens, 19,907 lemma types (lemma + tag; homographs across tags not yet
  merged, so 있다 appears three times);
- the top 1,000 / 2,000 / 3,500 / 6,000 lemmas cover 59.6% / 72.2% / 81.3% / 88.6% of content
  tokens. These are low because the sample is small and written news; they are a floor, not a
  plan number;
- the most frequent grammar morphemes are the verbaliser 하-, the declarative -다, 을/를, past
  -었-, the modifier -ㄴ, 에, 의, 이/가;
- overlap with the NIKL list: 82.8% of grade A words occur in the sample, but only 27.4% are in
  the sample's top 1,000 and 54.9% in its top 3,500 (grade B: 16.4% and 38.0%; grade C: 10.5% and
  30.2%). **News ranks are a poor guide to A1–A2 spoken vocabulary**, which is why NIKL grades and
  the pool captions lead below B2 and Leipzig leads above it.

### 4.3 Lemmatiser and segmenter

- **Kiwi** via `kiwipiepy` 0.25.1, licence metadata `License-Expression: Apache-2.0`; the model
  package `kiwipiepy_model` 0.25.0 is also Apache-2.0; the Kiwi C++ repository LICENSE is the
  Apache License 2.0 text [V]. Bundled third-party code (Eigen MPL-2.0, others) is listed in its
  dist-info [V]; it runs server-side, so nothing is redistributed.
- **Cross-check:** MeCab-ko through `python-mecab-ko` (BSD-3-Clause) with mecab-ko-dic
  (Apache-2.0) [V-doc: `docs/languages/ko.md` S9; mecab-ko-dic licence I].
- **Not shipped:** KoNLPy, soynlp (GPL-3.0) [V-doc].

### 4.4 Normalisation rules

1. Unicode NFC; compatibility jamo mapped to conjoining jamo before analysis.
2. **Lemma** = Kiwi stem; verbs, adjectives and auxiliaries get -다 (가다 from any inflected form).
3. **Noun + 하다 / 되다 / 시키다** (NNG + XSV/XSA) are joined into one verb lemma (공부하다), and the
   noun is also counted on its own *(judgement)*; the NIKL list lists both kinds of entries.
4. **Grammar is not vocabulary:** particles (J*), endings (E*), the copula (VCP) and affixes (XS*,
   XP*) are counted in a separate grammar table that feeds the grammar concepts, not lemma ranks.
5. **Homographs:** merge the same form across VV/VA/VX tags into one lemma for ranking; keep
   sense distinctions (NIKL's numbered homonyms such as 가구03 / 가구04) in the gloss layer keyed
   to Standard Korean Dictionary sense numbers.
6. **Contractions and spoken forms** map to their full lemma for ranking (뭐 → 무엇, 거 → 것,
   근데 → 그런데, 그럼 → 그러면) and keep the spoken form for display.
7. **Excluded from ranks:** Latin-script spans (SL), Hanja (SH), digits (SN), URLs and emoji;
   proper nouns (NNP) go to a separate names list.
8. **Loanwords** in Hangul are ranked as Korean lemmas, tagged `loan`; non-standard loan
   spellings fold to the loanword-orthography form.
9. **Hand lists pinned** regardless of rank: both number systems, counters, honorific and
   humble verbs, kinship terms, greetings and set phrases (`docs/languages/ko.md` §2.2 [V-doc]).

### 4.5 Rank bands per level

Cumulative lemma targets from the map; "owned" band as in `vocabulary-frequency-plan.md` §3.7
[V-doc].

| Level | Cumulative target | Rank band owned | Source that leads |
|---|---|---|---|
| A1 | ~1,000 | 1–1,000 | NIKL grade A ranks, re-weighted by pool captions; survival words pinned |
| A2 | ~2,000 | 1,001–2,000 | NIKL grades A–B ranks plus captions |
| B1 | ~3,500 | 2,001–3,500 | NIKL grade B–C ranks plus captions |
| B2 | ~6,000 | 3,501–6,000 | NIKL grade C ranks; Leipzig news ranks **conditional on §4.7** |
| C1 | ~9,000+ | 6,001–9,000 | Leipzig news and Wikipedia ranks, **conditional on §4.7**; otherwise pool captions |
| C2 | ~12,000+ | 9,001–12,000 | Leipzig ranks filtered for literary and rare items, **conditional on §4.7**; otherwise pool captions |

### 4.6 Share-alike consequence

- **NIKL list (KOGL type 1):** no share-alike. A derived rank table may ship in the app bundle
  without releasing it. Obligation: the attribution in KOGL's format (agency, year, title, link,
  the KOGL type 1 mark), and no wording that implies NIKL endorses Okiri [V].
- **Leipzig (CC BY 4.0, if confirmed):** no share-alike; attribution, licence link and a
  "modified" note in About → Credits.
- **If FrequencyWords, wordfreq or the Korean Basic Dictionary (CC BY-SA) feed a shipped file:**
  share-alike applies to that derived file only; release it under CC BY-SA 4.0 and keep Okiri's
  glosses in a separate file (`vocabulary-frequency-plan.md` §1.2 [V-doc]). Server-side use for
  ordering does not trigger share-alike (same section).
- **Recommendation:** keep ranks server-side in `word_frequency` either way; ship only what the
  offline mode needs, built from the NIKL layer, and from the Leipzig layer only once §4.7 is
  settled.

### 4.7 What would fully clear the plan

1. A readable copy of `https://wortschatz-leipzig.de/usage` (a browser session or an email to
   `wort@informatik.uni-leipzig.de`, the contact in the API description [V]) confirming CC BY 4.0
   for the downloadable Korean corpora.
2. If Leipzig cannot be confirmed: the NIKL list alone covers A1–B2; C1–C2 would wait for the
   pool captions or for the Modu Corpus commercial terms.

---

## §5 Open questions and owner decisions

1. **Leipzig licence confirmation** (§4.7). Until then Leipzig is used only for internal checks.
2. **A2 size (58 concepts).** The session 8 additions make A2 the largest non-script level;
   the map's judgement call 2 names what moves to B1 if learners stall.
3. **Recognition-only parts inside productive concepts:** -거든 in
   `counterfactual-and-hypothetical` and -아/어 대다 in `aspectual-auxiliaries-b2`. No new
   recognition-only grammar concept was added, so the FE-21 exemption list in
   `docs/curriculum/README.md` is unchanged for ko.
4. **`docs/curriculum/README.md` and `docs/languages/ko.md` still say 219 concepts.** This
   session may not edit them; the resolver or the synthesiser should update the ko row (69 / 58 /
   49 / 35 / 23 / 16 / 250).
5. **ISC placements remain [I].** The ISC inventories were not read in this pass; the NIKL
   site may host the ISC PDF under KOGL, which a reviewer could check.
6. **International age** (만 나이 as the legal standard since 2023) is [I]; check before the age
   items ship.
7. **Northern standard at C2** (map judgement call 8) is unchanged.
8. **No native speaker review exists or is promised.** The two AI reviewer passes are the check.
9. **Resolver additions (9 Dec 2026).** 13 concepts added and two re-levelled C1 → B2
   (`reviews/ko.md`). The index row in `docs/curriculum/README.md` should now read
   69 / 60 / 52 / 42 / 23 / 17 / 263, and `docs/languages/ko.md` still says 219; both are outside
   this session's files.
10. **Recognition-only list for the engine.** `docs/curriculum/README.md` lists
    `retrospective-deon-recognition` and `literary-grammar-recognition` for ko. The other
    recognition-only ids (profile R: `banmal-recognition`, `neologisms-and-abbreviations`,
    `hanja-in-headlines-recognition`, `strong-language-awareness`, `regional-dialect-recognition`,
    `regional-accents`, `northern-standard-recognition`) must also be on the engine's list, or the
    engine will ask for recall.
11. **Feed evidence.** The profiles in §2 say what the feed can supply once its items carry concept
    tags; today it proves no concept (`curriculum-map.md` item 3). B2–C2 open tasks (profile O)
    are lesson-only until a source-plus-free-response item exists.
12. **`cando.b2.phonology` production** waits for the pronunciation card's audio scoring.
13. **ISC grammar inventory.** The B1 rows now labelled "ISC level 2; placed at B1", the two
    C1 → B2 re-levels and the new rows' ISC levels are all [I]; opening the NIKL ISC grammar list
    would settle them.
14. **Format migration** to `docs/languages/STANDARD.md` (session 7).

---

## §6 Sources

**Read today (9 December 2026):**
- Resolver re-check: https://www.korean.go.kr/front_eng/down/down_02V.do?etc_seq=70 (HTTP 200, KOGL
  type 1 statement present) [V]; https://wortschatz-leipzig.de/usage returned the anti-bot
  challenge page again (not read).
- NIKL, 한국어 학습용 어휘 목록 (text file page, English site):
  https://www.korean.go.kr/front_eng/down/down_02V.do?etc_seq=70 — description, column
  definitions and the KOGL type 1 statement [V].
- NIKL, 한국어 학습용 어휘 목록 (Excel file page, Korean site):
  https://www.korean.go.kr/front/etcData/etcDataView.do?mn_id=46&etc_seq=71 — the same text,
  last modified 2015-03-02, KOGL type 1 statement and logo [V].
- The list itself, downloaded from the text-file page's attachment link
  (https://www.korean.go.kr/common/download.do?file_path=etcData&c_file_name=b73a8438-4713-4436-8481-ec26fd0dce2a_0.txt) [V computed].
- KOGL type 1 terms: https://www.kogl.or.kr/info/licenseType1.do [V].
- Leipzig Wortschatz API description: https://api.wortschatz-leipzig.de/ws/v3/api-docs [V];
  corpus downloads https://downloads.wortschatz-leipzig.de/corpora/kor_news_2022_10K.tar.gz
  (downloaded), `kor_news_2022_1M`, `kor_news_2022_300K`, `kor_wikipedia_2021_1M`,
  `kor_news_2020_1M` (HTTP 200 on HEAD) [V]; https://wortschatz.uni-leipzig.de/en/usage and
  /en/download/Korean returned an anti-bot page (not read).
- FrequencyWords README and LICENSE:
  https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md and /LICENSE [V];
  the Korean content file returned HTTP 429.
- wordfreq README (licence and Korean tokenisation sections):
  https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md [V].
- Kiwi LICENSE: https://raw.githubusercontent.com/bab2min/Kiwi/main/LICENSE [V]; `kiwipiepy`
  0.25.1 and `kiwipiepy_model` 0.25.0 installed from PyPI, licence metadata in their dist-info [V].
- Hugging Face dataset search for Leipzig mirrors: https://huggingface.co/api/datasets?search=leipzig
  [V: tags only].

**From other Okiri documents [V-doc]:** `docs/curriculum/ko.md` (map, now 250 concepts),
`docs/languages/ko.md` (§2 frequency plan, §E engine, §9 sources S1–S18),
`docs/non-latin-foundation.md` (§2 script cards and reading gate, §3 tracing, §4 reading aids,
§5 segmenter, §7 normalisation), `docs/vocabulary-frequency-plan.md` §1 and §3.7,
`docs/content-sources/by-language/asian.md` §2, `docs/curriculum/can-do.md` §2–4,
`docs/curriculum/README.md`, `docs/curriculum/notes/README.md`.

**From knowledge, not checked [I]:** Sohn, H.-M. (1999) *The Korean Language*, CUP; Yeon, J. &
Brown, L. *Korean: A Comprehensive Grammar*, Routledge; NIKL's International Standard Curriculum
for Korean; the 1988 Hangeul orthography and standard pronunciation rules; Jun, S.-A. on Seoul
Korean intonational phonology; work on the pitch-based lax/aspirated contrast in Seoul Korean.

**Method.** Downloads went into a private scratch folder, were treated as untrusted data and
parsed with `python3 -I`; Kiwi was installed into that folder. Nothing in the repository changed
except `docs/curriculum/ko.md` and this file.
