```gate
language: ko
reviewer_a: workflow reviewA:ko 2026-12-09 (linguistic accuracy)
reviewer_b: workflow reviewB:ko 2026-12-09 (pedagogy and completeness)
independent: yes
resolver: workflow resolver:ko 2026-12-09; migrated to STANDARD.md §2.6 by the session 8 migration agent 2026-12-09
findings_a: 10
findings_b: 13
applied: 20
rejected: 0
owner: 3
open: 0
log_rows: 22
log_owner: 14
evidence_pass: 2026-12-09
evidence_sources_fetched: 11
evidence_sources_unreachable: 2
evidence_tags_upgraded: 4
evidence_claims_corrected: 1
q2_check: 5 sampled, 0 errors, upgrades stand
```

# Korean (ko): reviews and disagreement log

**Status:** resolver's file, session 8 (languages B), 9 December 2026, migrated the same day to
the shared standard (`docs/languages/STANDARD.md` §2.6). Files reviewed and resolved:
`docs/curriculum/ko.md` (the map, then 250 concepts; 263 after the resolution) and the interim
`docs/curriculum/notes/ko.md` (one block per concept), whose pronunciation and frequency sections
are now `docs/curriculum/phonology/ko.md` and `docs/curriculum/frequency/ko.md`. Changes made after
the reviews are listed at the end ("Post-review changes (migration)").

**Who reviewed.** Both reviewers and the resolver were AI. Reviewer A (linguistic accuracy) and
reviewer B (learning design and evidence; the B lens of the interim format, which included the
frequency-source licence) worked independently and did not see each other's findings. The resolver
checked each finding on its merits. **No native speaker of Korean, Korean linguist or
Korean-language teacher checked the author's work, the reviews or the resolution, and none is
promised.** "Verified" below means checked against the resolver's own knowledge [I], against Okiri
documents and code [V-doc], or at a source opened that day [V]. No reference grammar (Sohn, Yeon &
Brown) and no NIKL International Standard Curriculum (ISC) inventory was opened in any of the three
passes, so every level placement against the ISC or TOPIK stays [I]. Every Korean form in the map
and the notes, including the labels the resolver added, is [I].

**What each pass opened.** Reviewer A opened no external source; all its level judgements are
[I]. Reviewer B re-checked the licences at the source: the Korean NIKL Excel page carries the KOGL
type 1 statement word for word; KOGL type 1 allows commercial use and derivatives with attribution
and no share-alike; Leipzig's API declares CC BY 4.0 while its usage page returns an anti-bot
challenge; the Hugging Face mirrors are tagged cc-by-nc-4.0 [V]. It found no [V] in the notes that
could not have been read. The resolver re-read the English NIKL page (HTTP 200, KOGL type 1
statement present) and retried the Leipzig usage page (anti-bot page again) [V].

**Reviewer confirmations.** Reviewer A judged the rest of the linguistics mostly sound: the sound
inventory, the three stop series with the pitch cue, the seven final sounds, the sound changes and
their pronunciation spellings, the stem irregulars, the honorific system and the particle and
ending descriptions. Reviewer B confirmed that `validate.py` passed (250 concepts), that there was
exactly one notes block per id with matching level and category, in map order, that all 60 can-do
ids and all 103 shared ids were cited, and that the §1 coverage table was honest on spot checks.

**Severity and outcome mapping.** The interim review used `major` and `minor`; **no finding was a
`blocker`** (reviewer A asked whether A1 should be escalated; both reviewers rated it major and it
was fixed in full, log D1). The interim verdict was PASS WITH OPEN ITEMS, not FAIL, so no blocker
had to be resolved in the migration. Outcomes: `applied` = the interim "accepted"; `owner` = the
interim "partly" decisions whose remaining part needs an owner decision or a later check (A2, B6,
B11; each has a log row). No finding was rejected. Every former open item (O1–O11 of the interim
verdict) is now a log row with status `owner` (or `resolved` for the migration itself, D21) and an
item in the map's "Judgement calls to verify" (11–23).

---

## Reviewer A (linguistic accuracy)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | map (header, 19 rows) | Example-forms column | major | The map's Example-forms column holds invented Korean clauses and question-and-answer pairs (for example under `sov-verb-final`, `existence-itda-eopda`, `topic-vs-subject-contrast`, `conjecture-geot-gatda`, `even-if-ado`, `banmal-production`), against `can-do.md` §3. The header promised "two- or three-word chunks". The notes file is clean. (Reviewer A asked whether to escalate to blocker.) | applied |
| A2 | map, notes §1 | G12, G18; new concepts | major | Core intermediate patterns are missing: -기 위해(서), -기 때문에 as grammar (only a word inside a B1 phrasing frame), -(으)면 되다, -아/어야겠다, -(으)ㄴ/는 편이다, -(으)ㄹ 뻔하다, -는 척하다, -(으)ㄹ 만하다, -는 김에, -는 데다가 / -는 반면에, -(으)ㄹ 테니까. G12 and G18 are thinner than §1 claims. | owner |
| A3 | map | C1 grammar rows, summary table | major | The two C1 grammar concepts (-느라고, -길래, -더니, -다가는, -는 바람에; -다니, -(으)ㄹ 리가 없다, -는 셈이다, -(으)ㄹ 뿐이다) are intermediate (ISC/TOPIK 3–4) material, and their "ISC level 5" labels are probably wrong. Real C1–C2 grammar (-기 마련이다, -는 법이다, -(으)ㄹ 지경이다, -(으)ㄴ들, -건만, -거니와, -(으)ㄹ망정) is absent. | applied |
| A4 | map | seven B1 rows (Source column) | major | Seven B1 rows labelled "ISC level 3" (-(으)니까, -(으)려고, -(으)면서, -아/어도, -기로 하다 / -게 되다, -아/어지다, -는 것 같다) are level-2 material in the common sequences, so the Source column asserts something probably false. Judgement call 3 flags only -는데 and -거든요. | applied |
| A5 | map, notes | `reported-speech` | major | Reported speech is given only as -다고, which would generate *가다고. Action verbs in the present take -ㄴ/는다고 (contracted -ㄴ/는대요), nouns take -(이)라고 (-(이)래요). The prerequisite is `hapnida-style`, although the quotative is built on the plain style. | applied |
| A6 | map, notes | `speech-levels-overview`, `literary-grammar-recognition` | minor | The middle speech levels 하오체 (-오/-소) and 하게체 (-네/-게) and the 해라체 imperative are named nowhere, though C1–C2 drama and literature need them for recognition. | applied |
| A7 | notes, map | `sino-korean-roots`, `tensification`, `palatalisation-and-n-insertion` | minor | 두음법칙 (initial-sound rule) and 사이시옷 (compound interfix ㅅ) are missing; `sino-korean-roots` would present one root as two unrelated forms, and `tensification` gives no spelling cue. | applied |
| A8 | map, notes | `palatalisation-and-n-insertion` | minor | Palatalisation is stated without its morpheme-boundary condition (no change inside a morpheme: 마디, 견디다). | applied |
| A9 | map | `hapnida-set-phrases`, `seoul-colloquial-sound-shifts`, `nominalisers-gi-geot`, header | minor | Mislabelled forms: (a) 어서 오세요 filed under `hapnida-set-phrases` (it is haeyo-honorific; hapnida is 어서 오십시오); (b) 했어요 → 했어여 is an online spelling, not a Seoul sound shift; (c) the -기 frame illustrated with a line that has no -기; (d) the header "돼요 over 해야 해요" garbles the point. | applied |
| A10 | notes, map | `location-particle-e`, `obligation-aya-hada`, `polite-haeyo-present`, `script-basic-consonants` | minor | (a) `location-particle-e` "said and often heard as [에]" is vacuous; (b) `obligation-aya-hada` calls -아/어야 해요 "bookish"; (c) `polite-haeyo-present` omits ㅚ+어 → ㅙ (돼요); (d) ㅍ described as ㅂ plus a stroke. | applied |

## Reviewer B (pedagogy and completeness)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| B1 | map, notes | `hapnida-style` ← `nasalisation-assimilation` | major | `hapnida-style` (A2 grammar, counted) has the pronunciation concept `nasalisation-assimilation` as a prerequisite. The app blocks Foundation items until every prerequisite is mastered, so 29 downstream concepts wait on a pronunciation concept, and its mastery ("nasalised pronunciation in a read-aloud") cannot be scored from a transcript (`AppStore.isPrerequisiteBlocked`). | applied |
| B2 | map, notes | `irony-and-understatement` chain, `liquid-l-and-flap` | major | `irony-and-understatement` (C1, counted) depends on `expressive-intonation` ← `phrase-intonation-ko` ← `question-intonation`, all scored "audio later"; two of them, and `liquid-l-and-flap`, state no mastery criterion. | applied |
| B3 | notes §2 | all blocks | major | Mastery evidence covers only the lesson path: 248 of 250 blocks never mention the feed or how the mastery rule (two days, recognition plus recall, one productive use for grammar) is met there. | applied |
| B4 | notes §2 | B2–C2 blocks (14 named) | major | Mastery evidence collapses above B1: some blocks state none, and many criteria are not gradable ("engaging two-minute story", "natural hedges", "appropriate contributions"). C2 blocks are too thin to teach from. | applied |
| B5 | map | Example-forms column | major | Same as A1: invented full sentences and mini-dialogues remain in the map's Example column while the header claims compliance. | applied |
| B6 | map | can-do column: `cando.c2.grammar`, `cando.b2.phonology` | major | `cando.c2.grammar` is cited only by the recognition-only `literary-grammar-recognition`, and `cando.b2.phonology` only by `seoul-colloquial-sound-shifts` ("production not required"): two can-dos served in name only. | owner |
| B7 | notes | `personal-pronouns-ko` | minor | `personal-pronouns-ko` (A1) asks for self-introduction at two speech levels, i.e. banmal production at A1, before `banmal-production` (B1). | applied |
| B8 | map | `reported-speech` | minor | `reported-speech` is built on the plain forms but does not list `plain-written-style` as a prerequisite. | applied |
| B9 | map | `likes-and-dislikes`, `worry-eulkka-bwa` | minor | `likes-and-dislikes` frames 을/를 + 좋아하다 but lists only `subject-particle-i-ga`; `worry-eulkka-bwa` hangs off `soft-questions-nayo-eunga` rather than the -(으)ㄹ까 concept. | applied |
| B10 | notes | `particle-dropping-in-speech`, `question-intonation` | minor | `particle-dropping-in-speech` (counted A1 grammar) has no mastery criterion and no productive item, and is not on the recognition-only list; `question-intonation` says production is checked by the pronunciation card, which §3 says cannot score pitch. | applied |
| B11 | notes §2 | B1–B2 blocks | minor | Native-language error notes thin out above A1 (blocks naming a native language: A1 16/27, A2 9/35, B1 4/26, B2 1/15). | owner |
| B12 | notes §4 (now `frequency/ko.md`) | frequency plan | minor | Leipzig is conditional in §5 but unconditional in the §4.5 rank bands and the §4.6 shipping recommendation; the CC BY 4.0 field describes the API, not explicitly the downloads. | applied |
| B13 | map header, notes §4.1 | stdict and the NIKL English page | minor | The map tags stdict "reachable today [V]" as support for its role as the spelling standard; reviewer B could not re-fetch the English NIKL page (connection reset). | applied |

**Totals:** 23 findings (A 10, B 13): 20 applied, 3 owner (A2: all ten patterns added, the
placement of -기 위해(서) is D3; B6: `cando.c2.grammar` fixed, `cando.b2.phonology` is D9; B11:
contrasts added to 14 blocks and the new ones, the rest is D12), 0 rejected.

---

## Resolution (the resolver's record, unchanged)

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

## Disagreement log

The two reviewers did not contradict each other. The rows cover where their findings interact,
every point where the resolver did not take a finding exactly as proposed, the former open items
of the interim verdict (D14–D20), the migration itself (D21) and the frequency-primary change made
in the migration (D22). Status is `resolved` or `owner`; every `owner` row is also a judgement
call in the map. None is `open`.

| # | topic | reviewer A | reviewer B | resolution | reason | status |
|---|---|---|---|---|---|---|
| D1 | Invented sentences in the map (A1 = B5) | Major; asked whether it should be a blocker | Major; same fix proposed | Fixed in full: 30 Example-forms cells now hold endings, particles or single citation forms; the header states the rule | A hard-rule breach treated as a must-fix; with the fix in, nothing is open | resolved |
| D2 | Reported speech (A5 and B8) | Wrong form line; the quotative is built on the plain style | Add `plain-written-style` as a prerequisite | Both applied; `hapnida-style` stays a prerequisite | `hapnida-style` is A2, so it delays nothing at B1, and learners meet the formal style before reporting it | resolved |
| D3 | Level of -기 위해(서) (A2) | A2 | No view | Placed at B1 (`purpose-gi-wihae`) | A2 is already the largest level without a script track, and -(으)러 and -(으)려고 cover purpose at A2–B1; settled by the NIKL ISC grammar inventory or learner data (map judgement call 11) | owner |
| D4 | Relabel or re-level the seven B1 rows (A4) | Offered both: re-level to A2, or keep at B1 with an honest source label | No view | Relabelled "ISC level 2 [I]; placed at B1 to limit A2 size" | Keeps A2 at 60; the same evidence as D3 settles whether to re-level (judgement calls 3 and 11) | owner |
| D5 | What C2 grammar serves `cando.c2.grammar` (A3 and B6) | A C1–C2 recognition concept for the written concessives | `cando.c2.grammar` served by a productive concept | One productive C2 concept (`written-concessives-eundeul-geonman`), plus `cando.c2.grammar` on two productive C2 phrasing rows | Avoids a new FE-21 exemption; can become recognition only later with an index entry *(judgement)* | resolved |
| D6 | Removing prerequisites (B1, B2) | No view | Asked for two removals | Removed `nasalisation-assimilation` from `hapnida-style` and `expressive-intonation` from `irony-and-understatement`; no id changed (the el resolver did the same, `reviews/el.md` B7) | The interim standard lists "add, re-level, re-describe or add prerequisites" only; keeping unprovable prerequisites blocks 29 counted concepts. Flagged for the owner (former open item O8; judgement call 12) | owner |
| D7 | New prerequisite for `irony-and-understatement` (B2) | No view | `exclamatory-and-rhetorical-endings` or `ending-gunyo-and-ne` | Both added | After A3 the first is B2, so it can still precede a C1 concept | resolved |
| D8 | Mastery evidence per block (B3, B4) | No view | One line per block, or a per-category default with exceptions | Seven mastery profiles, a profile on every block, bespoke criteria where B4 named a block | Every block now states its evidence; whether the owner wants per-concept thresholds beyond the defaults is open to the owner (judgement call 13) | owner |
| D9 | `cando.b2.phonology` (B6, partly) | No view | Cite it from a productive concept, or log it | Left cited only by `seoul-colloquial-sound-shifts` (recognition) | No Korean concept can score pronunciation production until the pronunciation card scores audio; settled when audio scoring ships or if the owner accepts recognition evidence (former O1; judgement call 14) | owner |
| D10 | `particle-dropping-in-speech` (B10) | No view | A productive criterion, or recognition only with an index entry | Productive: restore the particle ≥ 90% over 10 items on two days, plus one casual production | Avoids an index change | resolved |
| D11 | `worry-eulkka-bwa` prerequisite (B9) | No view | Add `suggestions-eulkkayo-eupsida`, keeping or dropping the soft-questions link | Added it and kept the link | -(으)ㄹ까 (하다) is taught in `soft-questions-nayo-eunga` too | resolved |
| D12 | Native-language error coverage (B11, partly) | No view | Contrasts on the transfer-heavy B1–B2 blocks | Added to the five named blocks, nine others and all 13 new blocks | The remaining B1–B2 blocks keep generic errors; settled at authoring time, ideally from learner-error data (former O6; judgement call 15) | owner |
| D13 | 어서 오세요 (A9a) | Move it to `greetings-politeness`, or replace it with 어서 오십시오 | No view | Both | Each form now sits in the concept whose style it has | resolved |
| D14 | Recognition-only ids and the engine | Not raised | Implied by B10 and the FE-21 rule | The seven other profile-R ids must be on the engine's recognition-only list in `docs/curriculum/README.md` | That file is outside this session's scope (former O2; judgement call 16) | owner |
| D15 | ISC placements in general (A3, A4, author §5.5) | All level claims [I] | All level claims [I] | Kept as [I] | Settled only by opening the NIKL ISC grammar inventory (or a TOPIK-aligned list under a readable licence) and re-tagging the Source column [V] (former O4; judgement call 17) | owner |
| D16 | Stale concept counts outside the ko files (former O3) | No view | No view | `docs/curriculum/README.md` (219; 67/46/37/30/23/16) and `docs/languages/ko.md` (219) need the map's 263 (69/60/52/42/23/17), 235 counted | Those files are outside this session's scope (judgement call 18) | owner |
| D17 | Leipzig download licence (B12; former O5) | No view | Licence field describes the API, not the downloads | Leipzig is an internal cross-check only; ranks above 6,000 come from FrequencyWords and the pool captions | A person reads `wortschatz-leipzig.de/usage` in a browser or emails the contact (judgement call 19) | owner |
| D18 | Feed evidence (B3; former O7) | No view | The feed should be able to prove concepts | The profile table says what counts once feed items carry concept tags | The feed proves no concept today (`curriculum-map.md` item 3); B2–C2 open tasks are lesson-only until a source-plus-free-response item exists (judgement call 20) | owner |
| D19 | International age (author §5.6; former O9) | No view | No view | Kept as [I] | 만 나이 as the legal standard since 2023 must be checked before the age items ship (judgement call 21) | owner |
| D20 | Native review (former O11) | AI only | AI only | None exists or is promised; every Korean form is [I] | An owner decision whether AI-only review is enough for release (judgement call 23) | owner |
| D21 | Format migration (former O10) | Reviewed against the interim format | Reviewed against the interim format | Migrated to `docs/languages/STANDARD.md` on 9 December 2026 (this file, the map's coverage block, `notes/`, `phonology/`, `frequency/`) | Done; the migration changes are listed in Post-review changes | resolved |
| D22 | Frequency primary licence (migration; relates to B12, B13) | No view | Re-checked the KOGL type 1 statement at the source | Primary switched from the NIKL list (KOGL type 1) to FrequencyWords 2018 (CC BY-SA 4.0); NIKL kept as the companion level anchor | KOGL type 1 is attribution-only but is not in the standard's allowed set for a primary; the owner may add it (judgement call 22) | owner |

---

## Verdict

**Curriculum gate: C1–C6 pass** (acceptance suite, 9 December 2026, after the migration). The
interim verdict was **PASS WITH OPEN ITEMS**: no blocker, ten of the eleven majors fixed in the ko
files, and one major (B6) only partly fixed because `cando.b2.phonology` can only be cited by a
recognition concept until Korean pronunciation production can be scored (D9). The open items are
now owner decisions (log rows with status `owner`; map judgement calls 11–23); none blocks the
curriculum gate, and no concept is marked pending.

## Post-review changes (migration)

Made on 9 December 2026 by the session 8 migration agent, **not seen by either reviewer**:
1. **Map:** added `## Completeness checklist` with the coverage block (every §3.3 domain, six
   `specific` rows, one `late:` row for `g-reflexive-middle`); added a migration note to the
   header, a pointer to `phonology/ko.md` and `frequency/ko.md`, and judgement calls 11–23. No
   concept added, renamed, removed or re-levelled; no row, prerequisite or description changed.
   The domain notes in the coverage block (for example "no articles", "no subjunctive", "no
   future-perfect tense", "no sequence-of-tenses rule") are the migration's wording [I].
2. **Notes:** rewritten to the standard entry format (Form / Use / Pitfalls / Teach and prove /
   Sources) from the interim blocks, keeping their content. **New text:** the **Pitfalls** of the
   144 vocabulary, pronunciation, phrasing and register entries (one line each, [I]), which the
   interim blocks did not have, followed by the map's contrast notes for the id; the **Sources**
   field (the map row's Source cell plus the map and this file).
3. **Phonology (`phonology/ko.md`):** built from the interim §3, the pronunciation blocks and the
   map's inventory notes. **New text:** IPA vowel and consonant tables with their source named
   (Lee 1993 JIPA Illustration and Sohn 1999, both [I], not opened), the Sound and spelling,
   Varieties ("accepted in answers") and Speech technology notes on numbers and Latin-script loans
   ([I], not measured), a rhythm note, and the per-concept "Common errors" lines (the same lines as
   the notes' Pitfalls).
4. **Frequency (`frequency/ko.md`):** built from the interim §4. **Changed:** the primary source is
   now FrequencyWords 2018 `ko` (CC BY-SA 4.0), because KOGL type 1 (the interim primary's licence)
   is not in the standard's allowed set; the NIKL list stays as the companion level anchor (D22).
   The CC BY-SA 4.0 legal code, the FrequencyWords README, the NIKL English page and the KOGL type 1
   terms were re-read with curl on 9 December 2026 [V]; `ko_50k.txt` was downloaded, checksummed
   and lemmatised with Kiwi 0.25.1 for the coverage figures [V computed]. **New text:** the band
   edges (1,000 / 2,000 / 3,500 / 6,000 / 9,000 / 12,000), the Licence obligations for a CC BY-SA
   primary, the Build caveat on context-free lemmatisation, and the translated-subtitle data
   problem (당신 in the top 20 lemmas [V computed]).
5. **This file:** rewritten to the standard tables; every original finding kept; the interim
   resolution table kept unchanged; the disagreement log split into the standard columns, with
   rows D16–D22 added for the former open items, the migration and the frequency-primary change.

## Post-migration check (reviewer C)

Made on 9 December 2026 by a third, independent AI checker (workflow reviewer C; lens: linguistic
accuracy and evidence honesty), over **only** the material listed in "Post-review changes
(migration)" above, plus any line next to it that the check touched. It saw this standard, the
five ko files and the review file, not the reviewers' working context. **AI only**: no native
speaker checked this pass either; every Korean form it added is a label [I].

**What was checked.** The map's coverage block (all 71 domain and `specific` rows) and judgement
calls 11–23; in `notes/ko.md` all 144 Pitfalls lines written in the migration (vocabulary,
pronunciation, phrasing, register) and the Pitfalls of all 119 grammar entries; in
`phonology/ko.md` the vowel and consonant tables, the allophone notes, the hard-contrasts table,
the Sound and spelling, Prosody, Connected speech, Varieties and Speech technology sections and
every Minimal pairs line; the whole of `frequency/ko.md`. **Re-checked with curl today** [V]: the
CC BY-SA 4.0 legal code (HTTP 200; the grant to "produce, reproduce, and Share Adapted Material"
present; no NonCommercial term), the FrequencyWords README ("MIT License for code. CC-by-sa-4.0 for
content."), `ko_50k.txt` (sha256 `8d00401b…d99d`, 695,053 bytes, 50,000 lines, 5,182,889 tokens, top
forms 내가 and 난 in the top three: all as the gate block says) and the KOGL type 1 terms page
(commercial use and derivatives statements present). The primary did change in the migration
(NIKL → FrequencyWords, log D22); the new primary's licence and commercial-use claim are accurate.
The `speech technology` [V-doc] figures match `docs/languages/ko.md` (CER 5.8, "Good" bucket).

**Found sound** [I]: the IPA tables (seven monophthongs with ㅐ/ㅔ merged, the three stop series,
alveolo-palatal affricates, ㅅ/ㅆ palatalised before /i/, ㄹ flap and lateral, the seven coda
sounds, ㅢ by position); the 27 written finals; the accentual-phrase description; the sound-change
table. Every Minimal pairs line is a family label, not a pair of invented words; the one concrete
set (불/풀/뿔 in Speech technology notes) is three real words differing only in the stop series.
No invented Korean sentence was found in any migration text. No id was renamed or removed.

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| C1 | notes | `cause-and-consequence` (Pitfalls, migration text) | major | Said -(으)니까 before a request is the error "where -아/어서 is softer". False: -아/어서 cannot take a request or suggestion at all; that is the error to name. Rewritten: -아/어서 before a request (needs -(으)니까 or a separate sentence); 덕분에 for bad causes (때문에, 탓에) | applied |
| C2 | notes | `workplace-honorifics` (Pitfalls, migration text) | major | Named raising a superior in front of a higher one as the error, while the same line says 압존법 is relaxed; current workplace etiquette raises both, so the pitfall was inverted. Rewritten: applying 압존법 in the workplace; forgetting -님 | applied |
| C3 | notes | `body-vocab`, `health-vocab` (Pitfalls, migration text) | minor | Claimed en and es speakers make the person the subject of 아프다; Spanish *me duele* and English *my … hurts* already make the body part the subject. Rewritten: fr and pt-BR "have a pain" frames are the transfer risk; es and en transfer well [I] | applied |
| C4 | notes | `common-verbs` (Pitfalls, migration text) | minor | Gave the correct form 공부 안 하다 as the example of the error. Now *안 공부하다 is marked as the error, 공부 안 하다 as correct | applied |
| C5 | notes | `hanja-in-headlines-recognition` (Pitfalls, migration text) | minor | Vague ("a different abbreviation (e.g. single characters for countries)"), and single characters for countries (美, 中, 日) mostly match Chinese use. Rewritten: traditional forms, and headline senses that are Korean (北 for North Korea, 與/野 for ruling and opposition parties) [I] | applied |
| C6 | map | Completeness checklist, `g-copula-existential` (migration text) | minor | "Copula only for identity" is too narrow: 이다 is the predicate for every noun predicate (identity and classification). Reworded | applied |
| C7 | frequency | Checks, known data problems (migration text) | minor | The CC BY-SA 4.0 grant is FrequencyWords' own; the upstream OpenSubtitles corpus has no formal licence, which the French plan records (`vocabulary-frequency-plan.md`, OPUS row) but this file did not. Added as data problem (4), [V-doc]; Okiri uses counts only. Does not change the primary or the gate values | applied |
| C8 | notes | `past-tense-ass-eoss` (Pitfalls; interim text, converted in the migration) | minor | "en speakers using past for present states of 결혼하다-type verbs the other way round" is garbled. Rewritten: en speakers use the present for states Korean expresses with the past of a change verb (결혼하다, 닮다 type) | applied |
| C9 | notes, phonology | `script-double-batchim` (Teach and prove / Scoring; interim text) | minor | Listed 있 among the two-letter finals; its ㅆ is a doubled (tense) letter, not a two-letter final (ㄳ ㄵ …). Now listed apart, in both files | applied |

**Totals:** 9 findings (2 major, 7 minor), 9 applied, 0 owner, 0 rejected. No owner row asked for
this check (the log has none), so no row was closed; no new log row or judgement call is needed.
The gate block counts above cover reviewers A and B and are unchanged; `open` stays 0.

## Evidence pass (sources fetched)

| # | source | URL | result | claims checked | upgraded | corrected |
|---|---|---|---|---|---|---|
| 1 | KOGL licence types page | https://www.kogl.or.kr/info/licenseTypeInfo.do | fetched 2026-12-09 | type 1: attribution only, commercial use and derivatives allowed | 0 (frequency gate already [V]) | 0 |
| 2 | KOGL type 1 page | https://www.kogl.or.kr/info/licenseType1.do | fetched 2026-12-09 | same terms; attribution, commercial use, derivatives | 0 | 0 |
| 3 | NIKL learner vocabulary list (English page) | https://www.korean.go.kr/front_eng/down/down_02V.do?etc_seq=70 | fetched 2026-12-09 | 5,965 words, A 982 / B 2,111 / C 2,872, May 2003, KOGL type 1 | 0 (map [V] tags re-sourced with URL and date: 3) | 0 |
| 4 | NIKL learner vocabulary list (Korean page) | https://www.korean.go.kr/front/etcData/etcDataView.do?mn_id=46&etc_seq=71 | fetched 2026-12-09 | same counts and licence | 0 | 0 |
| 5 | NIKL newsletter 2018 no. 2, Kim Jungseop, ISC levels | https://www.korean.go.kr/nkview/nklife/2018_2/28_0202.pdf | fetched 2026-12-09 (PDF text read with pdftotext) | level grouping 1-2 / 3-4 / 5-6; stages 2010-2017; no CEFR mapping | 1 ([V, secondary] re-tagged as read) | 1 |
| 6 | FrequencyWords README | https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md | fetched 2026-12-09 | MIT for code, CC-by-sa-4.0 for content; 2018 lists from OpenSubtitles2018 | 0 (already [V]) | 0 |
| 7 | CC BY-SA 4.0 legal code | https://creativecommons.org/licenses/by-sa/4.0/legalcode.en | fetched 2026-12-09 | grant not limited to noncommercial; ShareAlike 3(b) | 0 (already [V]) | 0 |
| 8 | Kiwi LICENSE | https://raw.githubusercontent.com/bab2min/Kiwi/main/LICENSE | fetched 2026-12-09 | Apache License 2.0 | 0 (gate tag cites PyPI metadata) | 0 |
| 9 | Leipzig API description | https://api.wortschatz-leipzig.de/ws/v3/api-docs | fetched 2026-12-09 | API licensed CC BY 4.0; no Korean corpus named | 0 | 0 |
| 10 | Help:IPA/Korean (English Wikipedia; secondary, built on Lee 1999) | https://en.wikipedia.org/wiki/Help:IPA/Korean | fetched 2026-12-09 | lax-stop voicing, ㅅ palatalisation, coda neutralisation, vowel length | 4 | 0 |
| 11 | PHOIBLE source page, Lee (1993) | https://phoible.org/sources/kor_lee1993 | fetched 2026-12-09 | Lee 1993 JIPA 23 is PHOIBLE's Korean source; inventory UZ 2197 | 0 (citation only) | 0 |
| 12 | JIPA Lee 1993 illustration (Cambridge) | https://www.cambridge.org/core/journals/journal-of-the-international-phonetic-association/article/korean/ | unreachable: HTTP 404 | the illustration's own inventory | 0 | 0 |
| 13 | Leipzig usage page | https://wortschatz-leipzig.de/usage | unreachable: Anubis anti-bot challenge | download licence (D17 stays open as an owner item) | 0 | 0 |

Not fetched: TOPIK level descriptions (no URL cited), stdict.korean.go.kr (reachability only claim).

### Corrections and downgrades

| # | file | concept or section | before | after | source |
|---|---|---|---|---|---|
| 1 | ko.md | Reference descriptions, ISC | "four stages from 2010 to 2017, six levels" | 2010-2011 model study, four research stages, 2016 revision, 2017 application study; six levels plus an open-ended 6+; no CEFR equivalence stated | NIKL newsletter 2018 (row 5) |

No tag was downgraded. The mapping of ISC levels to A1-C2 in the map remains the author's judgement; the article gives no mapping.

## Q2 spot-check (Fable 5.1, 2026-12-09)

**Q2: 5 sampled, 0 errors, upgrades stand.** Claims upgraded by the evidence pass were listed by diff of the four content files between `d0240afd` and the branch head (9 new `[V]`/`[V-att]` tags, duplicates on one line counted separately); sample = `random.Random("Q2-ko-2026-12-09").sample`, at least 10 % and at least 5. Each cited source was re-fetched by the checker itself with curl (WebFetch was not available in the session); PDFs were read with pdftotext or rendered to images; Wikipedia pages as raw wikitext. Error = the fetched text does not state the tagged claim or the cited section. Gate: at most 5 % errors.

| # | file:line | tag (short) | result | what the source says |
|---|---|---|---|---|
| 0 | `ko.md:146` | [V NIKL 새국어생활 2018 no. 2 (Kim Jungseop), korean.go.kr/nkview… | hold | NIKL 새국어생활 PDF: 7-grade system operated as 6 grades; TOPIK 6 grades; CEFR described only as a 6-level scale, no per-grade equivalence |
| 1 | `ko.md:152` | [V NIKL list page, korean.go.kr/front_eng/down/down_02V.do?e… | hold | NIKL list page: 공공누리 제1유형; kogl.or.kr type 1: 영리 목적 이용 가능, 2차적 저작물 가능, 출처 표시 |
| 2 | `ko.md:694` | [V NIKL list page, korean.go.kr/front_eng/down/down_02V.do?e… | hold | NIKL list page: 1단계 982개, 2단계 2,111개 |
| 3 | `ko.md:923` | [V NIKL list page, korean.go.kr, read 2026-12-09]… | hold | as [1] |
| 6 | `phonology/ko.md:58` | [V Help:IPA/Korean, en.wikipedia.org/wiki/Help:IPA/Korean, r… | hold | Help:IPA/Korean raw: plain stops and affricate voiced between voiced sounds |
