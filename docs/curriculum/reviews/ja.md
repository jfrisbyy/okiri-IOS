# Japanese (ja): reviews, resolution and verdict

**Status:** resolver pass, session 8 (languages B), 9 December 2026.
**Files reviewed:** `docs/curriculum/ja.md` (the map) and `docs/curriculum/notes/ja.md` (the
teaching notes), as written by the session 8 author (259 concepts, 20 added, 259 notes blocks).
**Format:** `docs/curriculum/notes/README.md` §4. This is the interim format. `notes/README.md`
says that `docs/languages/STANDARD.md` (session 7) now supersedes it. This review was checked
against the interim format, and migrating to STANDARD.md is an open item.

**Both reviewers were AI.** No native speaker of Japanese and no Japanese-language teacher
checked the author's work, the reviews or the resolution, and none is promised. Reviewer A
(linguistic accuracy) and Reviewer B (learning design and evidence) worked independently and did
not see each other's findings. Every Japanese form in the two files is still [I] unless a [V] or
[V computed] tag says otherwise. The resolver checked each finding on its merits. "Verified"
below means checked against the resolver's own knowledge [I], against Okiri documents [V-doc],
or at a source opened today [V]. No reference grammar (DBJG, Martin, Vance, the 2007 keigo
guidelines) was opened in any of the three passes; Reviewer A's reference inventories are [I].

---

## 1. Reviewer A: linguistic accuracy

Inventories used, all [I] unless marked: JLPT N5–N1 conventional grammar lists (unofficial),
JF Standard and *Marugoto* A1–B1, Makino and Tsutsui DBJG Basic/Intermediate/Advanced, the
Agency for Cultural Affairs 敬語の指針 (2007), Vance 2008. Opened: jlpt.jp CEFR page
(maintenance notice only) [V: failure only].

| # | Severity | Finding (summary) | Where |
|---|---|---|---|
| A1 | major | `koto-ni-naru-suru`, `aspect-tokoro`, `uchi-ni-while` and `zu-ni-and-written-negatives` are N4–N3 patterns with DBJG Basic entries, placed at B2 with "DBJG Intermediate" sources; a learner reaches B1 unable to say "I decided to" or "I just did". | map B2 rows |
| A2 | major | Missing high-frequency A1–A2 patterns: -てから, -ようとする (cited by the notes but no concept), ごろ and ぐらい/くらい, ずつ, 〜目/〜番目, counters beyond the A1 set (冊, 台, 匹, 頭, 羽, 着, 足, 件), まま. | map A1–B1; notes `te-miru-try` |
| A3 | major | Grammar thin from B2 up (C1 has 2 grammar concepts, C2 has 1); missing N3–N2 evaluative and risk patterns (おかげで/せいで, に違いない/はずがない, とは限らない, わりに, 一方だ, かねない/おそれがある, ばかりか/だけでなく); `advanced-formal-patterns` names only four forms. | map B1–C1 |
| A4 | minor | Keigo descriptions lump the 2007 five-way classes: 参る and 申す are 謙譲語II (丁重語), listener-directed; 伺う, 拝見する, お〜する are 謙譲語I. お名前 and ご住所 for the addressee's things are 尊敬語, not 美化語. Notes call 参ります simply "humble". | `keigo-forms`, `business-keigo`, `o-go-beautifying-prefix`, `politeness-levels-overview` |
| A5 | minor | "です for location" listed as an error, but X は [place] です is correct and common; the errors are です for existence and after a に phrase. | notes `copula-desu`, `existence-aru-iru` |
| A6 | minor | The en note calls the flap "new"; North American English has the same tap for t/d between vowels (butter, ladder), the standard teaching hook. | map contrast notes, `japanese-r-flap` |
| A7 | minor | pt-BR lists ち as hard; Brazilian [tʃi] is close to [tɕi] (positive transfer). Real risks: ティ/ディ palatalised, final e raised to i, epenthetic i. | notes §3, `tsu-fu-and-palatal-consonants` |
| A8 | minor | `moraic-n` omits [n] before t, d, n, r, z and the utterance-final uvular [ɴ]. | `moraic-n` |
| A9 | minor | No concept for the voiced/voiceless contrast (か/が etc.), which §3 names as hardest for zh-Hans; affricated ざ and nasal が appear only in prose. | notes §3, §1 P1 |
| A10 | minor | を for the route and for the place left (出る, 降りる, 卒業する) is missing; a classic から/を error at A1–A2. | `object-particle-o` |
| A11 | minor | `renyou-chuushi-written-linking` omits the i-adjective -く、 suspended form. | map, notes |
| A12 | minor | `script-historical-orthography` is dated pre-1946 but sourced to the 1986 notice; the 1946 現代かなづかい and the 1946/1949 当用漢字 notices did the change. | map source cell |
| A13 | minor | Invented clauses remain in example cells (昨日買った本, 安いし近いし, 読むのが好き, 寒くなった, 寝る前に, 食べた後で, 環境について); fixed service phrases and the proverb are acceptable if tagged as citations. | map A1–B2 rows |
| A14 | minor | The claim that the JLPT "does not claim CEFR equivalence" may be out of date; JEES/the Japan Foundation may have published CEFR reference levels [I, uncertain]; jlpt.jp was in maintenance. | map Reference descriptions |

Reviewer A's overall view: forms, conjugations, kana inventories, counter readings, pitch
pattern names, orthographic norms and dialect markers are correct; no wrong form at blocker
level. Verdict from accuracy: PASS WITH OPEN ITEMS once A1–A3 are resolved.

## 2. Reviewer B: learning design and evidence

| # | Severity | Finding (summary) | Where |
|---|---|---|---|
| B1 | major | The new C1 id `script-historical-orthography` has the `script-` prefix, which the engine uses to identify script-track concepts (`non-latin-foundation.md` §2.1), so it would get script cards; the foundation's ja count (18, A1–A2 only) becomes wrong. Proposes renaming it (no content uses it yet) or logging an engine exclusion. | map C1; notes P5/S1 |
| B2 | major | Mastery notes cover only the lesson path; D6 requires both paths to level a learner up, and no block says which feed items prove it or that the feed cannot (long writing tasks, recognition-only, pronunciation). | notes §2 |
| B3 | major | Seven counted grammar concepts have recognition-only mastery but are not on the exemption list: `omission-and-particle-dropping`, `keigo-forms`, `compound-verbs`, `jibun-reflexive`, `te-iru`, `spoken-contractions`, `deshou-probability` (plus `imperative-and-prohibitive-forms`, already flagged). | notes blocks; map grading note 1 |
| B4 | major | Many mastery statements cannot be scored ("natural flow", "fine shading", "smooth repair", "de-escalates", "correct choice" with no threshold, "natural phrasing in recording", which the transcript cannot judge); thresholds vary with no rationale; `everyday-vocab` has no mastery line. | notes §2 |
| B5 | major | Licence quote correct, but making wordfreq primary contradicts `vocabulary-frequency-plan.md` §1.3 item 6 ("Do not use wordfreq") and `languages/ja.md` §2.1 (pool primary, wordfreq a server-side cross-check) without saying so; the planned in-app table goes against the README's CSV answer, which the notes misreport; NOTICE.md's naming rule is missing. | notes §4.1, §4.6, §6 |
| B6 | major | `cando.c2.grammar` is served only by `classical-japanese-recognition`, which is recognition-only and still needs an exemption. | map implementation list |
| B7 | major | No A1 grammar, vocabulary or register concept depends on any kana concept, although romaji is allowed only inside the script track; `kanji-set-a1` does not depend on `script-furigana-reading`. | map A1 prerequisites |
| B8 | minor | The [V computed] coverage figures (70.6% and 77.0%) do not reproduce; Reviewer B got 72.0% and 78.4% of raw mass (72.7% and 79.2% normalised). | notes §4.1 |
| B9 | minor | FrequencyWords' 2018 Japanese path is 404, but the 2016 file loads; its top entries are kana fragments, a better reason for rejecting it. | notes §4.1 |
| B10 | minor | Composed utterances remain: 休ませてください, 九時から五時まで, 読むのが好き, 買いに行く (map); どう思われますか, いかがでしょうか, 〜って何ですか (notes). | map, notes |
| B11 | minor | R4 is met only at C1, although B1 media (anime, dramas) are full of お前, てめえ and plain imperatives; §5.3 misses the stale count in `non-latin-foundation.md`. | notes §1 R4, §5 |

Reviewer B confirmed as sound: `validate.py` passed (259; 76/60/49/34/24/16); the 239 earlier
concepts unchanged; 259 blocks matching ids, levels and categories in map order; all 103 shared
ids present at default levels; the wordfreq licence quote, Japanese source row and share-alike
reasoning; the Tatoeba, UniDic, SudachiDict and UD_Japanese-GSD pages.

---

## 3. Resolution table

| Finding | Decision | What changed | Why |
|---|---|---|---|
| A1 | accepted | `koto-ni-naru-suru`, `aspect-tokoro`, `uchi-ni-while` and `zu-ni-and-written-negatives` re-levelled B2 → B1 (table rows, implementation rows with `cando.b1.grammar`, bullets, counts, notes headers), each with "Re-levelled from B2 (9 Dec 2026)" and a dated note in the map header and B1 Placement. Sources now "JFS B1 [I]; DBJG Basic [I]". `zu-ni-and-written-negatives` re-described as spoken -ないで and -ずに/せずに; the written ず、 and ぬ moved into `renyou-chuushi-written-linking` (B2). | Agreed [I]: these are N4–N3 patterns, and B1 planning and narrating can-dos need them. An id cannot be split, so the written half moved to an existing B2 concept (D5). |
| A2 | accepted | `te-form` adds -てから; `time-clauses-toki-mae-ato` adds 間 and 間に; `counters-and-numbers` adds ぐらい/くらい and ごろ; new A2 `counters-extended` (冊, 台, 匹/頭/羽, 着, 足, 件 with sound changes, 〜目/〜番目, 〜ずつ); new B1 `you-to-suru-attempt`; まま folded into `te-oku-te-aru`. Notes blocks and §1 G8, G14, G16 rows updated. | Agreed [I]. ごろ went to the A1 counters concept rather than the A2 time clauses (D4). |
| A3 | accepted | New B1 `okage-sei-cause` and `additive-dake-de-naku`; new B2 `certainty-ni-chigainai`, `partial-negation-towa-kagiranai`, `risk-kanenai-osore`; わりに added to `ba-hodo-and-degree`; 一方だ to `te-iku-te-kuru`; `advanced-formal-patterns` re-described with the N1-type inventory (に際して, を踏まえ, をもって, にかかわらず, ものの, ざるを得ない, にほかならない, に相違ない, とはいえ). Notes blocks; §1 G9, G12, G17, G18, G30. | Agreed [I]: B2 news and argument can-dos had no grammar behind them. `additive-dake-de-naku` placed at B1, not B2 (D3). Grammar now 24/34/32/11/2/1. |
| A4 | accepted | `keigo-forms` names the five classes (尊敬語, 謙譲語I, 謙譲語II/丁重語, 丁寧語, 美化語) with 伺う against 参る as a contrast card and error; `business-keigo` adds the I/II choice; `o-go-beautifying-prefix` separates 美化語 (お茶, ご飯) from 尊敬語 (お名前, ご住所) and its source; notes `politeness-levels-overview` marks 参ります as 謙譲語II. | Agreed [I]; matches the 2007 guidelines as the resolver knows them. |
| A5 | accepted | Notes `copula-desu` and `existence-aru-iru`: the error is です for existence or after a に phrase; X は [place] です is correct and taught as the contrast. | Agreed [I]. The old line would have marked correct Japanese wrong. |
| A6 | accepted | Map en contrast note for `japanese-r-flap` and the notes error line: the North American tap (butter, ladder) is the hook; non-tapping accents meet the flap as new. | Agreed [I]. |
| A7 | accepted | Notes §3 pt-BR row: final e raised to i, epenthetic i, ティ/ディ palatalised; ち moved to positive transfer. `tsu-fu-and-palatal-consonants` pt-BR line likewise. | Agreed [I]. |
| A8 | accepted | `moraic-n` (map and notes) and §3: [m], [n], [ŋ], nasalised vowel or glide, utterance-final [ɴ]; final alveolar n added as an error. | Agreed [I]. |
| A9 | accepted | New A1 pronunciation concept `voicing-contrast-ja` (outside level-up, D8), with affricated ざ and nasal が as recognition notes; §1 P1 and §3 zh-Hans row cite it. | Reviewer A offered a new concept or a re-description; a new id keeps `tsu-fu-and-palatal-consonants` focused. |
| A10 | accepted | `object-particle-o` (map and notes): route (N を歩く, N を渡る) and place left (N を出る, N を降りる), contrasted with から, recognised at A1 and produced from A2; §1 G15. | Agreed [I]. |
| A11 | accepted | `renyou-chuushi-written-linking` (map and notes) adds A-く、. | Agreed [I]. |
| A12 | accepted | Source cell: 現代かなづかい (1946 Cabinet notice), revised as 現代仮名遣い (1986); 当用漢字字体表 (1949). Notes block states the dates. | Agreed [I]. |
| A13 | accepted | About 20 example cells replaced by labels in the map (V-た + N, A-いし A-いし, V-のが好き, A-くなる, V-る前に, V-た後で, N について, V-る つもり, N のために, V-ば V-る ほど, V-る ところ, -ているうちに and others). The service phrases (ちょっと待ってください, 少々お待ちください, お世話になっております) are kept and marked "cited whole"; the proverb stays as a citation. | `can-do.md` §3. A grep for the flagged strings now finds none in either file. |
| A14 | partly | The JLPT line now says the CEFR question could not be checked (jlpt.jp served only a maintenance page today, both the English and Japanese CEFR pages) [V: failure only] and that no placement relies on a JLPT-to-CEFR mapping. Notes §5 item 14. | The resolver re-tried and also failed. The claim is hedged rather than changed in either direction (D8). |
| B1 | partly | The id is **kept**. Map grading note 1 and notes §1 P5/S1, the block and §5 item 11 state that it is C1 reading material and that the engine's prefix rule must exclude it (open item for the `non-latin-foundation.md` owner). §5 item 3 records the stale foundation count. | This pass's rules forbid renaming or deleting any concept id, so option (a) was not available (D2). |
| B2 | accepted | Notes §2 preamble: eight evidence profiles (S, G, V, K, P, F, O, R), each with its lesson-path items and scorer and its feed-path proof from `curriculum-map.md` §8. Every one of the 267 blocks ends with an **Evidence** line. The five long-writing concepts and the email half of `business-keigo` say the feed cannot prove them, logged in §5 item 12. | The gap was real. One profile per block meets "what counts as mastery evidence" for both paths. |
| B3 | accepted | Productive criteria added to all seven blocks and to `imperative-and-prohibitive-forms` (for example `te-iru`: -ている/-てる produced for ongoing and resulting states; `keigo-forms`: four service phrases in a scene; `compound-verbs`: -始める/-終わる/-続ける typed; `jibun-reflexive`: 自分で typed; `omission-and-particle-dropping`: a casual reply with natural omission accepted by the grader). None moved to the exemption list. | Production is achievable for all of them, and the exemption list should stay short. |
| B4 | partly | A default threshold rule (80% over ≥ 10 items on two days; 85% for script and pronunciation discrimination) and the profile scorers in the preamble; about 30 vague mastery lines rewritten with item type, count and scorer (`idiomatic-fluency`, `fine-modification`, `steering-a-discussion`, `storytelling-and-anecdote`, `managing-online-friction`, `self-repair-and-restructuring`, `hedging-and-nuance`, `connotation-and-nuance`, `you-ni-naru-suru`, `hazu-tsumori-beki`, `tame-ni-purpose-cause`, `embedded-questions`, `uchi-ni-while`, `ba-hodo-and-degree`, `koto-ni-naru-suru` and others). `reading-aloud-rhythm` is now feedback only, checked by transcript match and pause timing, with phrasing and pitch unscored until a prosody scorer exists. `everyday-vocab` has a mastery line. | Every block now has a scorable criterion through its profile. Not every block has a bespoke count (D6). |
| B5 | accepted | §4.1 states the deviation: the caption pool is primary (as the brief says), and wordfreq is an interim bootstrap, **server-side only**, until the pool reaches 5M characters, then a cross-check. It is logged as an owner decision (§5 item 10). The README's CSV answer is quoted in full; NOTICE.md's naming rule is quoted and cited. §4.6 rewritten: no wordfreq-derived table ships, and any in-app table comes only from Tatoeba (CC BY/CC0) and pool counts. §6 adds LICENSE.txt and NOTICE.md. | Re-checked today [V: README lines 510–515, NOTICE.md, LICENSE.txt]. The README answers "No" even to a header, so the old §4.6 misread it. |
| B6 | accepted | `cando.c2.grammar` added to `fine-modification`, `self-repair-and-restructuring` and `institutional-and-diplomatic-register`. | Agreed. All three concepts are productive C2 tasks. |
| B7 | accepted | Prerequisites: `sov-predicate-final` ← `script-hiragana-group-1`, `script-particle-spellings`; `greetings-politeness` ← `script-hiragana-group-1`; `kanji-set-a1` ← `script-furigana-reading`. For vocabulary roots, the notes preamble and map A1 Placement add a rendering rule: a romaji line under words with unproved kana, never over kanji, mirroring feed caption rule 2. | This matches the map's own "script track first, then interleaved" design. Vocabulary stays ungated so that sound-first words can start on day one (D10). |
| B8 | accepted | §4.1: 72.0% and 78.4% of raw mass (72.7% and 79.2% of the 0.990 total), with the exact computation stated. The old figures are withdrawn. | The resolver reproduced Reviewer B's numbers today with wordfreq 3.1.1 [V computed]. |
| B9 | accepted | §4.1 cites the 2016 file (200) and its fragment-level top entries; §6 lists both paths. | Re-checked today [V]: top entries い, の, は, て, た, に, な, を, る. |
| B10 | accepted | Map: -させる, -させてください; N から N まで; V-のが好き; V-stem に行く. Notes: `facilitating-a-discussion` uses -でしょうか, -れますか and name + さん as labels; `checking-understanding` uses N って; `time-clauses-toki-mae-ato` uses V-る とき against V-た とき. | Same rule as A13 (D1). |
| B11 | accepted | Rudeness recognition (お前, てめえ, the plain imperative addressed to the learner) added to `first-person-and-speech-styles` and `imperative-and-prohibitive-forms`, both cited in the §1 R4 row. The foundation count is added to §5 item 3. | Agreed. |

**Totals:** 25 findings (A: 3 major, 11 minor; B: 7 major, 4 minor; no blockers). 22
accepted, 3 partly (A14, B1, B4), 0 rejected.

**Checks after the resolution** [V computed, today]:
- `python3 docs/curriculum/validate.py docs/curriculum/ja.md` passes with 267 concepts (A1 77, A2 61, B1 56, B2 33, C1 24, C2 16): "ids unique, prerequisites resolve, none above its dependent, no cycles, can-dos covered, bullets match". Summary tables: grammar 24/34/32/11/2/1 (104), pronunciation 27/5/2/1/2/2 (39); 228 counted for level-up (50/56/54/32/22/14).
- The notes have 267 blocks, one per map id, none missing or extra, each with level and category matching the map, grouped by level and category in map order. The order of the untouched blocks is unchanged.
- All 267 blocks end with an Evidence line (profiles: G 102, V 46, F 34, O 34, P 19, S 17, R 9, K 6).
- The map has 267 table rows matching the 267 implementation rows.
- No id was renamed or removed. Four were re-levelled (B2 → B1), each with a note. Eight were added.

---

## 4. Disagreement log

The two reviewers did not contradict each other. The entries below cover where their findings
overlap or interact, and every point where the resolver did not take a finding exactly as
proposed.

| # | Topic | Positions | Outcome |
|---|---|---|---|
| D1 | Invented clauses (A13, B10) | Both found remaining composed clauses. A: keep attested service phrases and the proverb as tagged citations. B: the same service formulae are "defensible as citation forms". | No conflict: both lists applied, citations kept and marked "cited whole". **Settled.** |
| D2 | `script-historical-orthography` id (B1, partly) | B prefers renaming now, since `notes/README.md` §2 makes ids permanent only once content uses them, with logging an engine exclusion as the alternative. Resolver: this pass's hard rule forbids renaming any id, so the exclusion route was taken. | **Open:** settled by either the `non-latin-foundation.md` owner limiting the prefix rule to A1–A2 ids (or listing this id as an exception), or the owner allowing a rename before content exists (for example to `historical-orthography-recognition`). Until then the engine would create script cards for it. |
| D3 | Level of `additive-dake-de-naku` (A3) | A proposed B2 for the additive pattern. Resolver: B1, because spoken だけじゃなく is everyday speech and N3-level [I], while ばかりか stays recognition only inside the concept. | **Open** *(judgement)*: settled by the JF Standard or *Marugoto* B1 grammar inventory, which no pass opened. |
| D4 | Where ごろ and まま go (A2) | A proposed ごろ in `time-clauses-toki-mae-ato` (A2), and offered either a new B1 concept or folding まま into `te-oku-te-aru`. Resolver: ごろ joins ぐらい in `counters-and-numbers` (A1), because telling the time is an A1 can-do and ごろ is N5 [I]; まま is folded into `te-oku-te-aru`. | **Settled** *(judgement)*. A separate まま concept can be added later if items show it needs one. |
| D5 | Splitting `zu-ni-and-written-negatives` (A1) | A: split it, with spoken ないで/ずに to B1 and written ず/ぬ kept at B2 for recognition. Resolver: an id cannot be split, so the whole id moved to B1 (spoken forms) and the written forms joined `renyou-chuushi-written-linking` (B2), which already covered ず、. | **Settled.** The display name "Without doing: zu ni, naide, zu" is kept; only its description changed. |
| D6 | Bespoke mastery per block (B4, partly) | B: item type, count, threshold, day spread and scorer in every mastery line. Resolver: eight profiles with defaults and scorers, about 30 vague lines rewritten, and block-level counts where given. | **Partly settled.** Every block is now scorable. **Open:** whether the owner wants bespoke thresholds for every concept at authoring time. |
| D7 | wordfreq as interim source (B5) | B: follow the brief and the plan (pool primary, wordfreq a server-side check; the plan says do not use it). Resolver: pool primary as the brief says; wordfreq kept as an interim server-side bootstrap until the pool reaches 5M characters, which still departs from the plan's "do not use". | **Open:** owner decision (notes §5 item 10). Settled by the owner accepting the bootstrap or choosing Tatoeba-only ranks until the pool is built. |
| D8 | JLPT and CEFR (A14, partly) | A: the claim may be outdated [I, uncertain]. The resolver could not open jlpt.jp either. | **Open:** settled by reading the JLPT CEFR reference page once the site is back, then citing the levels [V] as a cross-check or removing the hedge. |
| D9 | Level load | The author's open question 2 says A2 may be too heavy. A1, A2 and A3 add one concept at A2 and move or add seven at B1 (49 to 56). | **Open:** settled by learner pacing data. Candidates to move first stay those in notes §5 item 2. |
| D10 | Kana gating against sound-first (B7) | B offered prerequisites or a rendering rule. Resolver: both, with prerequisites for grammar, greetings and `kanji-set-a1`, and the romaji-line rule for vocabulary roots so sound-first words are not blocked. | **Settled.** `validate.py` passes with the new edges. |

---

## 5. Verdict

**PASS WITH OPEN ITEMS.**

There was no blocker. All ten majors were fixed in the two ja files. Two majors still have a
residue outside this session's files, which is why the verdict is not a plain PASS:
- **B1:** the engine's prefix rule still needs the exclusion.
- **B2:** the feed cannot prove five long-writing concepts.

**Open items:**
1. **O1 (B1, D2; major residue).** The `docs/non-latin-foundation.md` owner either limits "script concept = `script-` prefix" to A1–A2 ids or lists `script-historical-orthography` as an exception, or the owner allows a rename before content exists. The foundation's ja row should also read 19 (18 `script-` ids plus `alphabet-and-spelling-aloud`: 17 at A1, 1 at A2, 1 at C1).
2. **O2 (B2; major residue).** The feed cannot prove `written-cohesion`, `structuring-an-argument`, `professional-writing-register`, `synthesis-of-sources`, `genre-conventions`, or the email half of `business-keigo`. The owner either accepts lesson-only proof for these or a feed writing task is built.
3. **O3 (B5, D7).** The owner decides on the frequency source: wordfreq as an interim, server-side-only bootstrap against the plan's "do not use", with no wordfreq-derived table in the app.
4. **O4.** Index counts in `docs/curriculum/README.md` still say ja has 239 concepts. They should read 267 (77/61/56/33/24/16), with 228 counted for level-up.
5. **O5.** A recognition-only exemption is needed for `headline-grammar-recognition` and `classical-japanese-recognition` (map grading note 1).
6. **O6 (D3, D8, D9).** Still unsettled: the level of `additive-dake-de-naku` (JF Standard/*Marugoto* B1 inventory), the JLPT CEFR reference page, and A2/B1 load once learner data exists.
7. **O7 (D6).** Whether to set bespoke per-concept mastery thresholds at authoring time.
8. **O8.** These were never checked against a source and still need one: Leipzig Japanese licence (blocked for automated clients), BCCWJ commercial use (ask NINJAL), and pitch-accent data (UniDic/pyopenjtalk, predicted only).
9. **O9.** The gendered-speech framing in `first-person-and-speech-styles` and `casual-sentence-particles`. Neither AI reviewer objected, but no Japanese speaker has read it.
10. **O10.** Migrate both files to `docs/languages/STANDARD.md` (session 7). This review was checked against the interim `notes/README.md` format.
11. **O11.** There is no native review. Every Japanese form is [I], and no reference grammar was opened by the author, the reviewers or the resolver. The keigo classes, counter sound changes, re-levelled placements and the eight new concepts most need a reference check before content is authored.
