# Korean (ko): reviews, resolution and verdict

**Status:** resolver pass, session 8 (languages B), 9 December 2026.
**Files reviewed:** `docs/curriculum/ko.md` (the map) and `docs/curriculum/notes/ko.md` (the
teaching notes), as written by the session 8 author (250 concepts, 31 added, 250 notes blocks).
**Format:** `docs/curriculum/notes/README.md` §4. This is the interim format. `notes/README.md`
says that `docs/languages/STANDARD.md` (session 7) now supersedes it. This review was checked
against the interim format, and migrating to STANDARD.md is an open item.

**Both reviewers were AI.** No native speaker of Korean, Korean linguist or Korean-language
teacher checked the author's work, the reviews or the resolution, and none is promised. Reviewer A
(linguistic accuracy) and Reviewer B (learning design and evidence) worked independently and did
not see each other's findings. The resolver checked each finding on its merits. "Verified" below
means checked against the resolver's own knowledge [I], against Okiri documents and code [V-doc],
or at a source opened today [V]. No reference grammar (Sohn, Yeon & Brown) and no NIKL
International Standard Curriculum (ISC) inventory was opened in any of the three passes, so every
level placement against the ISC or TOPIK stays [I]. Every Korean form in the two files, including
the labels the resolver added, is [I].

---

## 1. Reviewer A: linguistic accuracy

| # | Severity | Finding (summary) | Where |
|---|---|---|---|
| A1 | major (A asked whether to escalate to blocker) | The map's Example-forms column holds invented Korean clauses and question-and-answer pairs (for example under `sov-verb-final`, `existence-itda-eopda`, `topic-vs-subject-contrast`, `conjecture-geot-gatda`, `even-if-ado`, `banmal-production`), against `can-do.md` §3. The header promised "two- or three-word chunks". The notes file is clean. | map, 19 rows and the header |
| A2 | major | Core intermediate patterns are missing: -기 위해(서), -기 때문에 as grammar (only a word inside a B1 phrasing frame), -(으)면 되다, -아/어야겠다, -(으)ㄴ/는 편이다, -(으)ㄹ 뻔하다, -는 척하다, -(으)ㄹ 만하다, -는 김에, -는 데다가 / -는 반면에, -(으)ㄹ 테니까. G12 and G18 are thinner than §1 claims. | map; notes §1 |
| A3 | major | The two C1 grammar concepts (-느라고, -길래, -더니, -다가는, -는 바람에; -다니, -(으)ㄹ 리가 없다, -는 셈이다, -(으)ㄹ 뿐이다) are intermediate (ISC/TOPIK 3–4) material, and their "ISC level 5" labels are probably wrong. Real C1–C2 grammar (-기 마련이다, -는 법이다, -(으)ㄹ 지경이다, -(으)ㄴ들, -건만, -거니와, -(으)ㄹ망정) is absent. | map C1 rows, summary table |
| A4 | major | Seven B1 rows labelled "ISC level 3" (-(으)니까, -(으)려고, -(으)면서, -아/어도, -기로 하다 / -게 되다, -아/어지다, -는 것 같다) are level-2 material in the common sequences, so the Source column asserts something probably false. Judgement call 3 flags only -는데 and -거든요. | map B1 rows |
| A5 | major | Reported speech is given only as -다고, which would generate *가다고. Action verbs in the present take -ㄴ/는다고 (contracted -ㄴ/는대요), nouns take -(이)라고 (-(이)래요). The prerequisite is `hapnida-style`, although the quotative is built on the plain style. | notes and map `reported-speech` |
| A6 | minor | The middle speech levels 하오체 (-오/-소) and 하게체 (-네/-게) and the 해라체 imperative are named nowhere, though C1–C2 drama and literature need them for recognition. | `speech-levels-overview`, `literary-grammar-recognition` |
| A7 | minor | 두음법칙 (initial-sound rule) and 사이시옷 (compound interfix ㅅ) are missing; `sino-korean-roots` would present one root as two unrelated forms, and `tensification` gives no spelling cue. | notes `sino-korean-roots`, `tensification`, `palatalisation-and-n-insertion` |
| A8 | minor | Palatalisation is stated without its morpheme-boundary condition (no change inside a morpheme: 마디, 견디다). | notes and map `palatalisation-and-n-insertion` |
| A9 | minor | Mislabelled forms: (a) 어서 오세요 filed under `hapnida-set-phrases` (it is haeyo-honorific; hapnida is 어서 오십시오); (b) 했어요 → 했어여 is an online spelling, not a Seoul sound shift; (c) the -기 frame illustrated with a line that has no -기; (d) the header "돼요 over 해야 해요" garbles the point. | map rows, map header |
| A10 | minor | (a) `location-particle-e` "said and often heard as [에]" is vacuous; (b) `obligation-aya-hada` calls -아/어야 해요 "bookish"; (c) `polite-haeyo-present` omits ㅚ+어 → ㅙ (돼요); (d) ㅍ described as ㅂ plus a stroke. | notes blocks; map `script-basic-consonants` and script-track step 3 |

Reviewer A judged the rest of the linguistics mostly sound: the sound inventory, the three stop
series with the pitch cue, the seven final sounds, the sound changes and their pronunciation
spellings, the stem irregulars, the honorific system and the particle and ending descriptions.
Reviewer A opened no external source; all its level judgements are [I].

## 2. Reviewer B: learning design and evidence

| # | Severity | Finding (summary) | Where |
|---|---|---|---|
| B1 | major | `hapnida-style` (A2 grammar, counted) has the pronunciation concept `nasalisation-assimilation` as a prerequisite. The app blocks Foundation items until every prerequisite is mastered, so 29 downstream concepts wait on a pronunciation concept, and its mastery ("nasalised pronunciation in a read-aloud") cannot be scored from a transcript. | map; notes; `AppStore.isPrerequisiteBlocked` |
| B2 | major | `irony-and-understatement` (C1, counted) depends on `expressive-intonation` ← `phrase-intonation-ko` ← `question-intonation`, all scored "audio later"; two of them, and `liquid-l-and-flap`, state no mastery criterion. | map; notes |
| B3 | major | Mastery evidence covers only the lesson path: 248 of 250 blocks never mention the feed or how the mastery rule (two days, recognition plus recall, one productive use for grammar) is met there. | notes §2 |
| B4 | major | Mastery evidence collapses above B1: some blocks state none, and many criteria are not gradable ("engaging two-minute story", "natural hedges", "appropriate contributions"). C2 blocks are too thin to teach from. 14 blocks named. | notes §2, B2–C2 |
| B5 | major | Same as A1: invented full sentences and mini-dialogues remain in the map's Example column while the header claims compliance. | map |
| B6 | major | `cando.c2.grammar` is cited only by the recognition-only `literary-grammar-recognition`, and `cando.b2.phonology` only by `seoul-colloquial-sound-shifts` ("production not required"): two can-dos served in name only. | map can-do column |
| B7 | minor | `personal-pronouns-ko` (A1) asks for self-introduction at two speech levels, i.e. banmal production at A1, before `banmal-production` (B1). | notes |
| B8 | minor | `reported-speech` is built on the plain forms but does not list `plain-written-style` as a prerequisite. | map |
| B9 | minor | `likes-and-dislikes` frames 을/를 + 좋아하다 but lists only `subject-particle-i-ga`; `worry-eulkka-bwa` hangs off `soft-questions-nayo-eunga` rather than the -(으)ㄹ까 concept. | map |
| B10 | minor | `particle-dropping-in-speech` (counted A1 grammar) has no mastery criterion and no productive item, and is not on the recognition-only list; `question-intonation` says production is checked by the pronunciation card, which §3 says cannot score pitch. | notes |
| B11 | minor | Native-language error notes thin out above A1 (blocks naming a native language: A1 16/27, A2 9/35, B1 4/26, B2 1/15). | notes §2 |
| B12 | minor | Leipzig is conditional in §5 but unconditional in the §4.5 rank bands and the §4.6 shipping recommendation; the CC BY 4.0 field describes the API, not explicitly the downloads. | notes §4 |
| B13 | minor | The map tags stdict "reachable today [V]" as support for its role as the spelling standard; reviewer B could not re-fetch the English NIKL page (connection reset). | map header; notes §4.1 |

Reviewer B confirmed: `validate.py` passed (250 concepts); exactly one notes block per id with
matching level and category, in map order; all 60 can-do ids and all 103 shared ids cited; the
§1 coverage table is honest on spot checks. It re-checked the licences at the source: the Korean
NIKL Excel page carries the KOGL type 1 statement word for word; KOGL type 1 allows commercial use
and derivatives with attribution and no share-alike; Leipzig's API declares CC BY 4.0 while its
usage page returns an anti-bot challenge; the Hugging Face mirrors are tagged cc-by-nc-4.0. It
found no [V] in the notes that could not have been read.

---

## 3. Resolution table

| Finding | Decision | What changed | Why |
|---|---|---|---|
| A1 | accepted | 30 Example-forms cells that held clauses with arguments or question-and-answer pairs now hold endings, particles or single citation forms (for example `sov-verb-final` "— (order label: S–O–V)", `topic-vs-subject-contrast` 은/는 vs 이/가, `even-if-ado` -아/어도, `regret-eul-geol` -(으)ㄹ걸, `banmal-production` 말(을) 놓다). The header now says which label types are allowed and that no cell holds a clause or a Q-and-A pair. The Revision note records the clean-up. | Verified by reading every cell [V computed: script over the map today]. It breaks a hard rule, so it was treated as a must-fix; once fixed, it does not hold the verdict. |
| A2 | partly | Ten grammar concepts added: A2 `reason-gi-ttaemune`, `just-need-to-eumyeon-doeda`; B1 `purpose-gi-wihae`, `resolve-aya-getda`, `tendency-eun-pyeonida`; B2 `near-miss-and-pretence`, `worth-eul-manhada`, `while-at-it-neun-gime`, `additive-and-contrastive-neun-de-daga-banmyeon`, `assumption-eul-tenikka`. `reason-gi-ttaemune` added as a prerequisite of `cause-and-consequence`. Notes blocks written; §1 G12, G13, G18 and G27 updated. | Correct [I]: these are standard intermediate patterns, and -기 때문에 and -기 위해서 are among the most frequent connectives in writing. **Partly** only because -기 위해(서) was placed at B1, not A2, to hold A2 at 60 (D3). |
| A3 | accepted | `nuanced-connectives-c1` and `exclamatory-and-rhetorical-endings` re-levelled C1 → B2 with a dated note (ids kept; the first keeps its "-c1" suffix), Source "ISC level 3–4 [I]". Added C1 `inevitability-gi-maryeonida` (-기 마련이다, -는 법이다) and `extreme-degree-eul-jigyeongida` (-(으)ㄹ 지경이다, -다시피 하다), and C2 `written-concessives-eundeul-geonman` (-(으)ㄴ들, -건만, -거니와, -(으)ㄹ망정), productive in formal writing. | Agrees with the resolver's knowledge of TOPIK-aligned sequences [I]. C1 grammar stays at 2 concepts, but they are now C1 material; C2 grammar has a productive concept (D5). |
| A4 | accepted | The seven B1 rows now read "ISC level 2 [I]; placed at B1 to limit A2 size *(judgement)*". The B1 Placement paragraph and judgement call 3 list them, with the note that the high-frequency ones could move to A2 if A2 is split. | Reviewer A offered relabel or re-level. Relabelling fixes the false Source claim without making A2 larger (D4). |
| A5 | accepted | Notes and map `reported-speech`: the full paradigm (-다고 for adjectives, 있다/없다 and the past; -ㄴ/는다고 for action verbs in the present; -(이)라고 for nouns; -(으)냐고 / -느냐고; -자고; -(으)라고 with 달라고 / 주라고; contracted -대요, -ㄴ/는대요, -(이)래요, -냬요, -재요, -래요). *가다고-type errors added. `plain-written-style` added as a prerequisite (same level). | Correct [I]. The old form line would have generated wrong forms. |
| A6 | accepted | Map and notes `literary-grammar-recognition` now cover recognition of 하오체 (-오, -소), 하게체 (-네, -게) and the 해라체 imperative -아라/-어라, -거라, as labels. `speech-levels-overview` notes say Sohn describes six levels and Okiri produces three; the map row says the older middle levels are recognised at C2. G29 note updated. | Correct [I]. Kept inside the existing recognition-only concept, so no new FE-21 entry is needed. |
| A7 | accepted | Notes and map `sino-korean-roots`: 두음법칙 with root alternants as pairs in Entry data (녀/여, 력/역). Notes and map `tensification` and `palatalisation-and-n-insertion`: 사이시옷 as the spelling cue. Map grading note: a missing or extra 사이시옷 and 두음법칙 slips are spelling notes. `northern-standard-recognition` notes now point to 두음법칙. | Correct [I]. |
| A8 | accepted | Notes and map `palatalisation-and-n-insertion`: final ㄷ/ㅌ before a grammatical morpheme beginning with 이 (and ㄷ + 히), never inside a single morpheme. | Correct [I]; the old rule overgeneralised. |
| A9 | accepted | (a) `hapnida-set-phrases` now has 어서 오십시오 (recognised), and 어서 오세요 moved to `greetings-politeness` (map example and notes frame). (b) `seoul-colloquial-sound-shifts`: 하고 → 하구, 나도 → 나두; 여-for-요 spellings sent to `informal-messages`. (c) `nominalisers-gi-geot` example: -는 거, -기, 요리하기. (d) Header: "-아/어야 돼요 alongside -아/어야 해요 … the 돼요 form more casual and more frequent". | Correct [I]. |
| A10 | accepted | (a) `location-particle-e`: 에 has no spoken variant; 의 is the one said [에]. (b) `obligation-aya-hada`: both spoken, 돼요 more casual and frequent. (c) `polite-haeyo-present`: ㅚ+어 → ㅙ (돼요) and the ㅡ-drop pointer to A2. (d) Map row, implementation line and script-track step 3: ㅋ ㅌ ㅊ add a stroke; ㅍ is a related shape learnt on its own. | Correct [I]. |
| B1 | accepted | `nasalisation-assimilation` removed from `hapnida-style`'s prerequisites (kept as a teaching link: the card shows [-ㅁ니다]). Mastery rewritten: correct -습니다/-ㅂ니다 allomorph in recall and production on two days, and [-ㅁ니다] recognised in listening. | Verified in code [V-doc: `AppStore.swift` `arePrerequisitesMet` l.515, `isPrerequisiteBlocked` l.3158]. After the change no counted concept has a non-script pronunciation prerequisite [V computed]; the only one left is `loanwords-and-konglish` ← `script-reading-fluency`, which is provable (profile S). See D6. |
| B2 | accepted | `irony-and-understatement` now depends on `exclamatory-and-rhetorical-endings` and `ending-gunyo-and-ne` instead of `expressive-intonation`. `phrase-intonation-ko`, `expressive-intonation`'s chain and `liquid-l-and-flap` have a recognition mastery achievable today (hear-and-pick ≥ 90% on two days; single vs double ㄹ for the flap). `irony-and-understatement` has a checkable criterion. | Correct (D7). |
| B3 | accepted | Notes §2 opens with a "Mastery profiles" table (G, S, P, V, F, O, R), each with lesson evidence, what the feed can supply once tagged, and the default mastery, tied to `curriculum-map.md` item 3 and D7. Every one of the 263 blocks ends "Mastery profile: X"; a block's own "mastery =" clause sets content and stricter thresholds. B2–C2 open tasks (profile O) are lesson-only until a source-plus-free-response feed item exists. | Reviewer B allowed a per-category default with block exceptions. This states the feed route for every block without 263 bespoke clauses (D8). |
| B4 | accepted | All 14 named blocks rewritten with frames by label and checkable criteria (counts, thresholds, two days, pattern match plus the D7 check, or the profile O rubric): `fine-modification`, `genre-conventions`, `managing-online-friction`, `self-repair-and-restructuring`, `social-meaning-of-variation`, `institutional-and-diplomatic-register`, `cross-cultural-mediation`, `explaining-how-a-text-works`, `rare-and-literary-lexicon`, `storytelling-and-anecdote`, `synthesis-of-sources`, `hedging-and-nuance`, `online-collaboration`, `idiomatic-fluency`. `wordplay-and-humour` and `allusion-and-wordplay` were tightened too. | Correct. Blocks such as `debate-and-persuasion` keep their short criterion and are graded by the profile O rubric. |
| B5 | accepted | As A1. | Same defect (D1). |
| B6 | partly | `cando.c2.grammar` added to `fine-modification`, `self-repair-and-restructuring` and the new productive C2 grammar `written-concessives-eundeul-geonman`. `cando.b2.phonology` is unchanged: notes §1 P4 and §5 item 12 say B2 pronunciation production waits for the pronunciation card's audio scoring. | No B2 concept can prove pronunciation production today, so citing the can-do from another row would only move the problem. Open (D9). |
| B7 | accepted | Notes `personal-pronouns-ko`: A1 mastery = 저, 저희, 제가 in polite production and no 당신; 나 and 내가 recognised only, produced in `banmal-production`. The map description says the same. | Correct. |
| B8 | accepted | `plain-written-style` added as a prerequisite of `reported-speech`; the notes say the plain present is built there and in `plain-written-style`. | Correct, and the same fix as A5 (D2). |
| B9 | accepted | `likes-and-dislikes` ← `subject-particle-i-ga`, `object-particle-eul-reul`, `polite-haeyo-present`. `worry-eulkka-bwa` ← `soft-questions-nayo-eunga`, `suggestions-eulkkayo-eupsida`; the notes say it builds on -(으)ㄹ까. | Correct. The soft-questions link was kept, since -(으)ㄹ까 (하다) is taught there too (D11). |
| B10 | accepted | `particle-dropping-in-speech`: restore the dropped particle ≥ 90% over 10 items on two days, plus one casual production with no 에/에서 drop. `question-intonation`: mastery is recognition only until pitch can be scored. | The productive option was chosen, so no recognition-only list change is needed (D10). |
| B11 | partly | Native-language contrasts added to the five named blocks (`passive-suffixes`, `causative-suffixes`, `retrospective-deon-production`, `worry-eulkka-bwa`, `regret-eul-geol`) and to `reported-speech`, `background-neunde`, `past-perfect-asseot`, `humble-object-honorifics`, `hapnida-style`, `obligation-aya-hada`, `nuanced-connectives-c1` and all 13 new blocks. | The transfer-heavy concepts are covered. Other B1–B2 blocks still list generic errors only (D12). |
| B12 | accepted | Notes §4.1: the CC BY 4.0 field describes the API, not the downloads; Leipzig use is "conditional on §4.7" and internal-only until then. §4.5 B2, C1 and C2 rows marked conditional, with pool captions as the fallback above B2. §4.6: ship only the NIKL layer until §4.7 is settled. | Verified: §5.1 and §4.5/§4.6 were inconsistent. The resolver retried `wortschatz-leipzig.de/usage` today and got the anti-bot page again. |
| B13 | accepted | Map: stdict is "reachable on 8 December [V: reachable only]; its status as the reference is [I]". The resolver re-read the English NIKL page today (HTTP 200, KOGL type 1 statement present [V]), recorded in map Sources and notes §4.1 and §6. | Both licence pages now confirm KOGL type 1. |

**Totals:** 23 findings (A 10, B 13). 20 accepted, 3 partly (A2, B6, B11), 0 rejected.

**Checks after the resolution** [V computed, today]:
- `python3 docs/curriculum/validate.py docs/curriculum/ko.md` passes: 263 concepts (A1 69, A2 60,
  B1 52, B2 42, C1 23, C2 17), "ids unique, prerequisites resolve, none above its dependent, no
  cycles, can-dos covered, bullets match". 235 count for level-up.
- The notes have 263 `####` blocks, one per map id. No id is missing or extra, and every block's
  level and category match the implementation list. Every block has five lines and ends with a
  mastery profile (G 117, V 45, O 35, F 30, S 14, P 13, R 9).
- The map table and the implementation list agree on prerequisites and descriptions for all 263 ids.
- No id was renamed or removed. Two ids were re-levelled with a dated note. 13 ids were added.
- No Example-forms cell holds a clause with its own arguments or a question-and-answer pair.

---

## 4. Disagreement log

The two reviewers did not contradict each other. The entries cover where their findings
interact, and every point where the resolver did not take a finding exactly as proposed.

| # | Topic | Positions | Outcome |
|---|---|---|---|
| D1 | Invented sentences (A1 = B5) | A rated it major and asked whether it should be a blocker; B rated it major. Both proposed the same fix. | Fixed in full. Treated as a must-fix hard-rule item; with the fix in, it holds nothing open. **Settled.** |
| D2 | Reported speech (A5 and B8) | A: wrong form line, and the quotative is built on the plain style. B: add `plain-written-style` as a prerequisite. | Both applied. `hapnida-style` stays a prerequisite as the author set it: it is A2, so it delays nothing at B1, and learners meet the formal style before reporting it. **Settled.** |
| D3 | Level of -기 위해(서) (A2) | A: A2. Resolver: B1, because A2 is already the largest level without a script track (author open question 2; map judgement call 2), and -(으)러 and -(으)려고 already cover purpose at A2–B1. | **Open:** settled by the NIKL ISC grammar inventory, or by learner data on whether A2 stalls. Moving it to A2 needs only a re-level note. |
| D4 | Relabel or re-level (A4) | A offered both: re-level -(으)니까, -(으)려고 and -는 것 같다 to A2, or keep them at B1 with an honest source label. Resolver: relabel, to keep A2 at 60. | **Open:** the same evidence as D3 settles it. Judgement call 3 lists the candidates for A2. |
| D5 | What C2 grammar serves `cando.c2.grammar` (A3 and B6) | A proposed a C1–C2 *recognition* concept for the written concessives. B wanted `cando.c2.grammar` served by a productive concept. Resolver: one productive C2 concept (`written-concessives-eundeul-geonman`: recognition, then use in formal writing), plus `cando.c2.grammar` on two productive C2 phrasing rows. | **Settled** *(judgement)*. This avoids a new FE-21 exemption request. If authors find that C2 learners cannot use these forms in writing, the concept can become recognition only, with an index entry. |
| D6 | Removing prerequisites (B1, B2) | The standard lists "add, re-level, re-describe or add prerequisites" and does not mention removing one. B asked for two removals. Resolver: removed `nasalisation-assimilation` from `hapnida-style` and `expressive-intonation` from `irony-and-understatement`. No id changed, and the el resolver did the same (`reviews/el.md`, B7). | **Settled** *(judgement)*, flagged for the owner: the alternative, keeping unprovable prerequisites, blocks 29 counted concepts in the app. |
| D7 | New prerequisite for `irony-and-understatement` (B2) | B suggested `exclamatory-and-rhetorical-endings` or `ending-gunyo-and-ne`. Resolver: both. After A3, the first is B2, so it can still precede a C1 concept. | **Settled.** |
| D8 | Mastery evidence per block (B3, B4) | B: one line per block, or a per-category default with exceptions. Resolver: seven profiles in the §2 preamble, a profile line on every block, and bespoke criteria where B4 named a block. | **Partly settled.** Every block now states its evidence. **Open:** whether the owner wants bespoke per-concept thresholds beyond the defaults. |
| D9 | `cando.b2.phonology` (B6, partly) | B: cite it from a productive concept, or log it as open. Resolver: open, because no Korean concept can score pronunciation production until the pronunciation card's audio scoring exists. | **Open:** settled when audio scoring ships (then cite it from `hapnida-style`'s read-aloud or a B2 shadowing concept), or if the owner accepts recognition evidence for B2 phonology. |
| D10 | `particle-dropping-in-speech` (B10) | B: a productive criterion, or recognition only with an index entry. Resolver: productive (restore the particle, plus one casual production). | **Settled.** Avoids an index change. |
| D11 | `worry-eulkka-bwa` prerequisite (B9) | B: `suggestions-eulkkayo-eupsida`, keeping or dropping the soft-questions link. Resolver: added it and kept the link. | **Settled.** |
| D12 | Native-language error coverage (B11, partly) | B asked for contrasts on the transfer-heavy B1–B2 blocks. Resolver: added to the named five and nine others, plus the new blocks. | **Open:** the remaining B1–B2 blocks with generic errors; settled at authoring time, ideally from learner-error data per native language. |
| D13 | 어서 오세요 (A9a) | A offered two fixes: move it to `greetings-politeness`, or replace it with 어서 오십시오. Resolver: both. | **Settled.** |
| D14 | Recognition-only ids and the engine | Neither reviewer raised it directly. B's B10 and the FE-21 rule imply it. `docs/curriculum/README.md` lists only `retrospective-deon-recognition` and `literary-grammar-recognition` for ko. | **Open:** the index owner should make sure the other seven profile-R ids (notes §5 item 10) are on the engine's recognition-only list. That file is outside this session's scope. |
| D15 | ISC placements in general (A3, A4, author §5.5) | All level claims against the ISC and TOPIK are [I] for the author, both reviewers and the resolver. | **Open:** settled by opening the NIKL ISC grammar inventory (or a TOPIK-aligned grammar list under a readable licence) and re-tagging the Source column [V]. |

---

## 5. Verdict

**PASS WITH OPEN ITEMS.**

No blocker is open. Ten of the eleven majors are fixed in the two ko files. One major, B6, is only
partly fixed: `cando.b2.phonology` stays cited only by a recognition concept until Korean
pronunciation production can be scored. That residue, and the items below that sit outside this
session's files, are why the verdict is not a plain PASS.

**Open items:**
1. **O1 (B6, major residue; D9).** `cando.b2.phonology` has no productive concept until the pronunciation card scores audio, or until the owner accepts recognition evidence for it.
2. **O2 (D14).** Add the ko profile-R ids to the engine's recognition-only list in `docs/curriculum/README.md`: `banmal-recognition`, `neologisms-and-abbreviations`, `hanja-in-headlines-recognition`, `strong-language-awareness`, `regional-dialect-recognition`, `regional-accents` and `northern-standard-recognition` (beside the two grammar ids already listed).
3. **O3.** The ko row in `docs/curriculum/README.md` (219; 67/46/37/30/23/16) and the count in `docs/languages/ko.md` (219) are stale. The map now has 263 concepts (69/60/52/42/23/17), 235 of them counted for level-up.
4. **O4 (D3, D4, D15).** Check the level placements against the NIKL ISC grammar inventory: the seven B1 rows labelled "ISC level 2", the C1 → B2 re-levels, -기 위해(서) at B1 and the ISC levels of the 13 new rows. All are [I].
5. **O5 (B12).** Leipzig: a person reads `wortschatz-leipzig.de/usage` in a browser, or emails `wort@informatik.uni-leipzig.de`. Until then Leipzig is internal only, and the ranks above 6,000 wait for the pool captions.
6. **O6 (D8, D12).** Per-concept mastery thresholds beyond the profile defaults, and native-language error notes for the remaining B1–B2 blocks, are left to authoring.
7. **O7.** The feed proves no concept today (`curriculum-map.md` item 3). The profile table says what counts once feed items carry concept tags. B2–C2 open tasks are lesson-only until a source-plus-free-response item (D7) exists.
8. **O8 (D6).** The owner confirms that removing an unprovable prerequisite is acceptable under the "add only" rule.
9. **O9 (author §5.6).** International age (만 나이) as the legal standard since 2023 is [I]; check it before the age items ship.
10. **O10.** Migrate to the format in `docs/languages/STANDARD.md` (session 7). This review was checked against the interim `notes/README.md` format.
11. **O11.** There is no native review, and none is promised. Every Korean label in the map and the notes, including the resolver's additions, is [I]. Both reviewers and the resolver were AI.
