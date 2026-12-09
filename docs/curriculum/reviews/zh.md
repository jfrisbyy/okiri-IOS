# Chinese, Mandarin (zh): reviews, resolution and verdict

**Status:** resolver pass, session 8 (languages B), 9 December 2026.
**Files reviewed:** `docs/curriculum/zh.md` (the map) and `docs/curriculum/notes/zh.md` (the
teaching notes), as written by the session 8 author (251 concepts, 19 added, 251 notes blocks).
**Format:** `docs/curriculum/notes/README.md` §4. This is the interim format. `notes/README.md`
says that `docs/languages/STANDARD.md` (session 7) now supersedes it. This review was checked
against the interim format, and migrating to STANDARD.md is an open item.

**Both reviewers were AI.** No native speaker of Mandarin, Chinese linguist or Chinese-language
teacher checked the author's work, the reviews or the resolution, and none is promised. Reviewer
A (linguistic accuracy) and Reviewer B (learning design and evidence) worked independently and
did not see each other's findings. The resolver checked each finding on its merits. "Verified"
below means checked against the resolver's own knowledge [I], against Okiri documents and code
[V-doc], or at a source opened today [V]. The resolver re-downloaded `hsk30-grammar.csv` and
`hsk30.csv` from https://github.com/ivankra/hsk30 and re-read the wordfreq README
(https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md) today [V]. No reference
grammar (Li & Thompson, Chao, Duanmu) was opened in any of the three passes, so every claim
resting on them stays [I]. Every Chinese form in the two files, including the labels the
resolver added, is [I].

---

## 1. Reviewer A: linguistic accuracy

Reference inventory: HSK 3.0 (GF 0025-2021) through the `hsk30` dataset, downloaded by the
reviewer [V]; phonology and usage from Duanmu 2007, Li & Thompson 1981 and Chao 1968 [I].

| # | Severity | Finding (summary) | Where |
|---|---|---|---|
| A1 | major | 已经, 刚, 刚刚 and 刚才 appear nowhere in the map or the notes, though they are HSK level 2 time adverbs and words; 已经…了 is the main "already" frame and 刚 against 刚才 is a known learner error. G6, G8 and G16 are marked covered without them. | map; notes §1 |
| A2 | major | G17 is marked covered, but none of the HSK paired coordination frames is present: 一边…一边 (level 1), 又…又, 一会儿…一会儿, 不是…就是 (level 3), 不是…而是 and 既…又/也 (level 4). | map; notes §1 |
| A3 | major | Modality gaps: 可能 and 也许 (HSK level 2) appear only in B2 `hedging-and-nuance`; 愿意, 该 / 该…了, 敢 and 需要 are in no concept. | map `modal-obligation`, `hedging-and-nuance` |
| A4 | major | `want-xiang-yao` says 不要 means "don't", lists 不要 for "I don't want to" as an error and sets "不想 for refusal of a wish" as mastery. 不要 + N, bare 不要 and 不要了 are the normal way to decline an object; 不想 + N means "not miss". | map row; notes block |
| A5 | major | Native forms marked as errors: (a) `a-not-a-questions` flags 没 in place of 不, though V没V and V了没有 are standard past-event questions (and `guo-experience` already uses V过没有); (b) `negation-bu-mei` flags 没 + 了, though 没(有) + N + 了 "none left" is grammatical. | notes blocks; grading note 6 |
| A6 | major | `complex-modifier-order` gives one fixed order and flags "demonstrative placed after the clause" as an error; clause-的 + 那 + MW + N is grammatical and frequent (restrictive against descriptive). | notes block |
| A7 | major | Normalisation in notes §4.4 would corrupt counts: folding 着/著 after simplification merges 著 (著名, 显著) into 着; merging 哪儿 → 哪 confuses "where" with "which"; erhua words with their own meaning (头儿, 信儿) must not be merged. The same rule is in `docs/languages/zh.md` §E.3. | notes §4.4 items 3 and 5 |
| A8 | major | The English aspiration note is backwards: English word-initial b d g are voiceless unaspirated, close to pinyin b d g; the "hear b as p" trap belongs to es, fr and pt-BR speakers. The map, the §2 block and §3 disagree. | map contrast notes; notes |
| A9 | minor | Adjective reduplication (AA, AABB) is HSK level 2 but appears only at B2; 挺…的, 多(么)…啊 (level 1–2) and measure-word reduplication 个个/天天 (level 3) are absent. | map; notes §1 G26 |
| A10 | minor | `yi-bu-tone-changes` omits the neutral 不/一 in A-not-A, V一V and potential complements; `third-tone-sandhi` flags "over-applying to 3 + neutral", though underlying-3 neutral syllables do trigger sandhi in doubled verbs and some words (想想, 小姐) but not kin terms (姐姐). | map; notes |
| A11 | minor | Pinyin letters with unexpected values are not taught: ian/yan, the four values of e, the hidden vowels in iu/ui/un, ong/iong. | `script-pinyin-finals`, `script-pinyin-spelling-rules` |
| A12 | minor | 零 for internal zeros is in no number concept; the 多 placement rule in `quantifiers-and-approximation` is garbled. | `numbers-time`, `big-numbers-wan-yi`, notes |
| A13 | minor | Coverbs 对于, 关于, 对…来说, 按照/根据, 为/替 and 自从 are missing; `bi-comparison` lacks the 得 orders (比较句4); 差点儿 is absent. | map |
| A14 | minor | `purpose-weile` says 为了 "never means 'because'", but 为(了) + NP before feeling and dispute verbs gives the cause. | notes block |
| A15 | minor | Some "fixed formulas" are full clauses with a subject: 我没听清楚, 我考虑一下, 我不太同意, 请再说一遍, 有个问题, 认识你很高兴 (author open question 9). | map and notes, several rows |
| A16 | minor | (a) `separable-verbs` flags 了 after the whole word, though sentence-final 结婚了 is fine; (b) the pt-BR x [ʃ] note contradicts itself across map, block and §3; (c) `modal-obligation` omits 不必. | notes blocks |

Reviewer A sampled the HSK citations and found them correct (可以 L2, 得 děi L4, 进行态 L1, 存现句
L2/L4, 离合词 L3, 竟然 L4, 居然/毕竟/倒是 L5, 将 L5, 一点儿也不 L3), and judged the tone values, the
21 initials, the three sibilant series, ü spelling, the 啊 variants, the 一/不 basics, 东西
dōngxi/dōngxī, 堂/表, 送钟/送终, the cross-strait pairs and the traditional forms correct. It found
no invented sentences beyond A15. Its verdict: FAIL until A1–A8 are resolved.

## 2. Reviewer B: learning design and evidence

| # | Severity | Finding (summary) | Where |
|---|---|---|---|
| B1 | major | Teachable order is broken for location: `zai-location` (A1) defers localizers to A2, yet 在 with a common noun needs one; `directions-vocab` (A1) already teaches position words after the noun; HSK puts 方位名词 at level 1. | map; notes |
| B2 | major | Spoken numbers, prices and dates are gated behind handwriting: `numbers-time` ← `script-first-characters` (mastery includes tracing) ← `script-basic-strokes`, and prerequisites are hard gates in the app (`ConceptSelector.isPrerequisiteBlocked`), so seven number-dependent concepts wait on tracing. | map; app code |
| B3 | major | Mastery evidence is not stated in terms the engine proves (`MasteryRule`: two days, recognition and recall, productive use for grammar, both lesson and feed paths); 140 of 251 "Mastery:" lines have no count; several are unmeasurable; only about 15 name a feed item. | notes §2 |
| B4 | major | Recognition-only concepts are not flagged for `productive = false`. `ConceptTaxonomy.recognitionOnlyIds` holds only two French ids, so at least ten zh concepts (e.g. `strong-language-awareness`, a counted C1 concept) can never be mastered. | notes; app code |
| B5 | major | Pronunciation mastery requires production that no scorer can grade today (`third-tone-sandhi`, `neutral-tone`, `four-tones`), and these sit at the head of prerequisite chains. | notes |
| B6 | major | Notes §4.6 misreads the wordfreq README: the README refuses CSV conversion even with header attribution, which is exactly the notes' fix. The SUBTLEX permission is "to distribute these wordlists in wordfreq", so its scope outside wordfreq is a counsel question, not settled. Every other licence claim re-checked correct. | notes §4.1, §4.6 |
| B7 | major | Four Okiri documents name different Chinese frequency sources (notes §4, map character plan, readiness brief §2, `docs/curriculum/README.md`:182); the switch to an OpenSubtitles-derived list as primary is not logged as a decision and ignores the brief's "rights unclear" flag. | map; notes; brief; index |
| B8 | minor | "A documented licence chain for every source" overstates wordfreq: only SUBTLEX and OpenSubtitles permissions are documented. | notes §4.1 |
| B9 | minor | The reading gate is defined three ways; `non-latin-foundation.md` §2.4 (two passes, 10 known words, 9 of 10, time budget) should be quoted. | notes `script-reading-fluency`; map |
| B10 | minor | Same as A15: 我没听清楚, 我考虑一下, 我不太同意, 请再说一遍 read as composed sentences; 不客气, 改天吧 and 认识你很高兴 are defensible set phrases. | map; notes |
| B11 | minor | Placements depart from cited HSK levels without a *(judgement)* note: 存现句1 is level 2 but the concept is B1; 要不是 (HSK 7–9) is produced at B2; 最 and 常常 (level 1) arrive only at A2. | map; notes |
| B12 | minor | R3 code-switching is covered only by letter words; Chinese–English mixing in speech and Mandarin–Cantonese/Hokkien switching are absent. | notes §1 R3 |
| B13 | minor | Measurement wording: the 81.8M tokens are the sum of the 50k list, not the corpus; "130 English tokens" is 130 non-Han (124 Latin); the blend mixes two segmentations while §4.3 claims consistency. | notes §4.2, §4.3 |
| B14 | minor | `simple-online-posts` (A1) demands a typed post but does not require `script-pinyin-typing`. | map |

Reviewer B confirmed: `validate.py` OK at 251; exactly one notes block per id with matching
level and category; the §1 claims hold on spot-checks; every HSK level cited for the 19 additions
matches `hsk30-grammar.csv`; the wordfreq and FrequencyWords measurements reproduce exactly; the
[V] tags are honest. It re-checked at the source: wordfreq data CC BY-SA 4.0 and code Apache-2.0;
the SUBTLEX and OpenSubtitles wording; FrequencyWords CC BY-SA 4.0 content and MIT code; hsk30,
jieba and pkuseg MIT; OpenSLR 121 CC BY 4.0; CC-CEDICT and UD GSDSimp CC BY-SA 4.0. Its verdict:
hold PASS until B1–B7 are resolved or logged as open owner items.

---

## 3. Resolution table

| Finding | Decision | What changed | Why |
|---|---|---|---|
| A1 | accepted | Added A2 `already-and-just-yijing-gang` (已经…了; 刚/刚刚 against 刚才; 都…了 recognised), prerequisites `le-change-of-state`, `jiu-and-cai-time`; notes block; §1 G6, G8, G16. | Verified [V]: `hsk30-grammar.csv` row 63 (level 2 时间副词 刚, 刚刚, 还2, 忽然, 一直, 已经), row 209 (level 3 都……了); `hsk30.csv` 已经, 刚, 刚才 all level 2. |
| A2 | accepted | Added A2 `yibian-and-paired-coordination` (一边…一边, 又…又, 一会儿…一会儿) and B1 `bushi-ershi-and-ji-you` (不是…而是, 不是…就是, 既…又/也); notes blocks; §1 G17. | Verified [V]: row 39 (level 1 一边……一边), row 94 (level 2 又……又), rows 191, 193, 197 (level 3), rows 254, 255 (level 4). One correction to the reviewer: 又…又 first appears at level 2 (row 94), not 3 (D10). |
| A3 | accepted | Added A2 `possibility-and-willingness` (可能, 也许, 愿意, 敢, 需要 and negatives); `modal-obligation` re-described (该, 该…了, 不必); `hedging-and-nuance` notes now say it covers softening only; §1 G12. | Verified [V]: rows 49 (可能), 50 (该, 应该), 51 (愿意), 67 (也许), 129 (该……了), 133 (敢), 134 (需要). |
| A4 | accepted | `want-xiang-yao` re-described in map and notes: 不想 + V; 不要 + N / 不要 / 不要了 to decline; 不要 + V as a command, blunt after 我 (register, not error). Error line and the "不想 for refusal" mastery removed. `everyday-transactions` now tests declining with 不要. Grading note 8 lists it as never wrong. | Correct [I]; the old note would have penalised the normal refusal at a till. |
| A5 | accepted | `a-not-a-questions`: V没V and V(了)没有 recognised at A1, produced at A2; error line replaced. `negation-bu-mei`: the error narrowed to 没 + V + 了1, with 没(有) + N + 了 explained. Map grading note 6 and new note 8 tell the grader. | Correct [I], and the old text contradicted `guo-experience`. |
| A6 | accepted | `complex-modifier-order`: both orders stated with the restrictive/descriptive nuance, both accepted in tiles (grading note 8); the false error replaced by real ones (的 after every modifier, 的 inside close compounds). Map description extended. | Correct [I] (Chao; Li & Thompson, unopened). |
| A7 | accepted | Notes §4.4 item 3: no blanket 着/著 or 台/臺 fold; OpenCC phrase conversion only. Item 5: 哪儿 with 哪里 (这儿/这里, 那儿/那里), never with 哪; a reviewed list of erhua words with their own meaning (头儿, 信儿, 眼儿, 白面儿) is never merged. §4.3 points to it. §5 item 8 asks the owner of `docs/languages/zh.md` §E.3 to change the same rule there. | Correct [I]: 著 is a standard simplified character. The brief was not edited (outside this session's files; open item O4). |
| A8 | accepted | Map row and implementation description of `aspiration-contrast-zh`; map contrast notes for en, es, pt-BR and fr; notes block and §3 en, pt-BR and fr lines now agree: English maps b/p fairly well but thinks "voicing"; es, fr, pt-BR hear pinyin b d g as their p t k. | Correct [I]; the three places contradicted each other. |
| A9 | accepted | Added A2 `adjective-reduplication-and-degree` (AA, AABB with 的/地 and never 很; 挺…的; 多(么)…啊). `four-character-patterns` re-described (ABB and rarer forms; AA/AABB now A2). MW reduplication (个个, 天天) added to `quantifiers-and-approximation`. §1 G13 and G26. | Verified [V]: rows 35 (level 1 感叹句), 56 (level 2 形容词重叠 AA, AABB), 61 (level 2 多么, 挺), 141 (level 3 量词重叠). Reviewer A offered re-describe or a new concept; a new concept keeps `adjective-predicates-hen` an A1 concept (D3). |
| A10 | accepted | `yi-bu-tone-changes` (map and notes) and map § Reading aids item 7: neutral 不/一 in A-not-A, V一V and potential complements, shown as said; citation tones accepted when typed (grading note 8). `third-tone-sandhi`: the error re-described, with a 3 + neutral word list (想想, 等等, 走走, 小姐 rise; 姐姐, 奶奶 do not). `verb-reduplication` points to it. | Correct [I]. Kept as a word list, as the reviewer advised. |
| A11 | accepted | `script-pinyin-finals` (map and notes): ian/yan, the four values of e, iu/ui/un as iou/uei/uen, ong/iong; yan/yang perception items. | Correct [I]. |
| A12 | accepted | 零 added to `numbers-time` (HSK level 1 [V], row 7) and to `big-numbers-wan-yi` with 两百/二百 and 两千; the 多 rule rewritten in `quantifiers-and-approximation` (二十多个 against 一个多月, 三斤多). | Correct [I]; 零 at HSK level 1 verified [V]. |
| A13 | accepted | Added B1 `coverbs-duiyu-guanyu-anzhao` (对…来说, 对于, 关于, 按照, 根据, 为, 替, 自从). `bi-comparison` gains both 得 orders (map and notes). `attitude-adverbs` gains 差点儿 and 差点儿没. `coverbs-cong-dao-li-wang` points to the B1 set. | Verified [V]: rows 76, 153 (为), 151 (自从), 159 (按照), 170 (对……来说), 188 (比较句4), 225–228 (对于, 关于, 替, 根据 at level 4), 295 (差（一）点儿, level 5). The reviewer's "levels 2–3" is 2–4 (D10). |
| A14 | accepted | `purpose-weile` (map and notes): 为了 + clause is a purpose, not "because" for clauses; 为(了) + NP before feeling and dispute verbs gives the cause, recognised. | Verified [V]: row 76 (为1 引出目的、原因, level 2). |
| A15 | partly | Subject pronouns cut: 没听清楚, 考虑一下, 不太 + 同意, 请 + 再 + V + 一遍 (map rows and notes). The greeting is the frame 认识 + 你/您 + 很高兴. Kept as set formulas: 不客气, 改天吧, 再说吧, 不太方便, 有个问题 (no subject, no open slot) and the frames 你的意思是…, 我叫 + name. Ruling logged in notes §5 item 9. | Partly, because the reviewer listed 有个问题 and asked for the greeting to be stripped to 很高兴认识; the resolver judged subjectless existential chunks and slot frames to be labels (D1). |
| A16 | accepted | (a) `separable-verbs`: the error is 了1, duration or count after the whole word; sentence-final 结婚了 is correct (grading note 8). (b) One pt-BR statement in map contrast notes, `sibilant-series-zh-z-j` and §3: [ʃ] between [ɕ] and [ʂ], usable start for both, wrong for q. (c) 不必 recognised in `modal-obligation`. | Correct [I]. |
| B1 | accepted | `localizers-shang-li` re-levelled A2 → A1 with a dated note (map row source, notes block, A1 placement bullet, revision note); the A1 and A2 bullets, counts and summary table updated. `zai-location` and `directions-vocab` notes now point to it as the next A1 concept. Prerequisites (`zai-location`, `directions-vocab`) are both A1, so `validate.py` stays OK. | Verified [V]: row 1 (level 1 方位名词). Re-level was preferred over the alternative (fold into `zai-location`) because the localizer is its own pattern (D4). |
| B2 | accepted | `numbers-time` prerequisite `script-first-characters` removed (now none), with a note in the map Source column and notes block. `script-first-characters` mastery no longer includes tracing (tracing is practice, never proof). | Verified [V-doc]: `ConceptSelector.swift` `isPrerequisiteBlocked` (never-observed concept with unmastered prerequisites is ineligible). Removing a prerequisite is a resolver judgement under the "add only" rule (D5). |
| B3 | partly | Notes §2 now opens with a mastery-profile table (G, V, C, S, P, F, O, RO), each giving the recognition, recall and productive item and the feed-path proof, tied to `MasteryRule.swift`; every one of the 257 blocks ends with its profile (G 97, V 46, O 35, F 30, S 17, P 14, RO 10, C 8). Unmeasurable criteria rewritten in `taiwan-and-southern-accent-recognition`, `regional-accents`, `regional-mandarin-recognition`, `classical-chinese-recognition`, `introducing-yourself`, `erhua-recognition`, `checking-understanding`, `everyday-transactions`, `simple-online-posts` and the pronunciation blocks. | Partly: the profile default fills the 140 blocks without a count; bespoke per-concept thresholds are left to tuning with data (D6). |
| B4 | accepted | Ten ids named as recognition-only in map grading note 1, notes §2 preamble and §5 item 1, and each block's profile line says "RO (recognition-only, productive = false)": `classical-chinese-recognition`, `classical-fragments-in-modern-text`, `connected-speech-reductions`, `erhua-recognition`, `internet-slang-recognition`, `regional-mandarin-recognition`, `regional-accents`, `strong-language-awareness`, `taiwan-and-southern-accent-recognition`, `traditional-characters-recognition`. | Verified [V-doc]: `ConceptTaxonomy.swift` l.640 holds only `passe-simple` and `literary-tenses`; `MasteryRule.swift` asks recall unless `productive == false`. The engine list itself is Swift code outside this session (open item O1, D7). |
| B5 | accepted | Pronunciation mastery split into "today" (perception plus typed or chosen pinyin: profile P) and "when the F0 scorer ships" (imitation adds evidence, never replaces it) in `four-tones`, `neutral-tone`, `third-tone-sandhi`, `tone-pairs`, `sentence-intonation-and-tones`, `aspiration-contrast-zh`, `yi-bu-tone-changes`; stated once in the §2 preamble. | Correct: notes §3 says transcripts cannot score tones, so the old criteria stalled the chain `four-tones` → `tone-pairs` → `sentence-intonation-and-tones` → `prosody-and-stress-zh`. |
| B6 | accepted | Notes §4.1 condition 2 quotes the CSV answer in full and says the author rules out header attribution; CC BY-SA 4.0 allows reasonable attribution [I], so it is the author's position, which Okiri follows. §4.6: the plan is server-side only for anything wordfreq-derived; a bundled table only from FrequencyWords or after counsel, never as CSV. The SUBTLEX permission is quoted with its scope and its use outside wordfreq sent to counsel (§5 item 4b). | Verified [V]: README lines 510–515 (CSV) and the SUBTLEX permission ("to distribute these wordlists in wordfreq … Wordfreq and code derived from it must credit the SUBTLEX authors"), re-read today. |
| B7 | partly | Owner decision logged (notes §5 item 2). Map § Character-frequency plan step 1 and § Vocabulary targets now name the interim source (FrequencyWords `zh_cn` for characters, the wordfreq blend for words) until the pool reaches 3M characters, and say the brief and the index still name the earlier plan. Notes §4.2 explains why FrequencyWords' content licence is relied on despite the unlicensed OpenSubtitles upstream, and that it is interim and server-side; counsel question 4c. | Partly: `docs/languages/zh.md` §2 and `docs/curriculum/README.md`:182 are outside this session's files and still differ (open item O2, D8). |
| B8 | accepted | §4.1 reworded: the only checked list whose overall data licence is stated, with explicit SUBTLEX and OpenSubtitles permissions; other component sources not individually licensed; tagged *(judgement)*. | Verified [V]: README source and licence sections. |
| B9 | accepted | `script-reading-fluency` notes and map § Reading aids item 4 quote `non-latin-foundation.md` §2.4: two passes on different days, 10 known words drawn from the proved A1 characters, pinyin off, 9 of 10, with a zh time budget of 3 seconds per word *(judgement; tune with data)*. | Verified [V-doc]: `non-latin-foundation.md` §2.4 and acceptance test A3. |
| B10 | partly | As A15. | Same defect (D1). |
| B11 | partly | 最 added to `adjective-predicates-hen` at A1 (map, notes, placement bullet); 常常 noted as met in A1 captions and taught at A2 *(judgement)*; `counterfactual-conditionals`: 要不是 recognised at B2, produced from C1 (map description, Source, B2 placement, notes); `existential-sentences` keeps B1 for production with a *(judgement)* note that place + V着 is recognised in A2 captions. | Verified [V]: rows 9 (最, level 1), 12 (常常, level 1), 104 (存现句1, level 2), 433 (要不是, 7–9). Partly: existential sentences not split into a new A2 concept, to keep A2 at 64 (D9). |
| B12 | accepted | `taiwan-and-southern-accent-recognition` re-described (English words in Mandarin speech; switches into Cantonese or Hokkien in clips, recognised); `social-meaning-of-variation` re-described (what code-switching signals); §1 R3 updated. | Correct; R3 asks for code-switching. |
| B13 | accepted | §4.2: "the counts in the 50k list sum to 81,775,831 tokens", coverage "within that truncated list"; "130 non-Han (124 Latin-only)". §4.3: units matched by string; FrequencyWords units that jieba would split are mapped to jieba units or dropped before blending. | Reviewer B's recount accepted; the resolver did not recompute (no claim of [V computed] by the resolver). |
| B14 | accepted | `script-pinyin-typing` added as a prerequisite of `simple-online-posts` (A1, so `validate.py` stays OK); notes block says tile-built or typed posts both prove it. | Correct. |

**Totals:** 30 findings (A 16, B 14). 25 accepted, 5 partly (A15, B3, B7, B10, B11), 0 rejected.

**Checks after the resolution** [V computed, today]:
- `python3 docs/curriculum/validate.py docs/curriculum/zh.md` passes: 257 concepts (A1 71, A2 64,
  B1 51, B2 32, C1 23, C2 16), "ids unique, prerequisites resolve, none above its dependent, no
  cycles, can-dos covered, bullets match". 221 count for level-up (pronunciation excluded).
- The notes have 257 `####` blocks, one per map id, in implementation-list order within level and
  category. No id is missing or extra, and every block's level and category match the map. Every
  block ends with a mastery profile.
- The map's level tables and implementation list agree on description and prerequisites for all
  257 ids (script comparison).
- No id was renamed or removed. One id was re-levelled with a dated note (`localizers-shang-li`).
  Six ids were added. One prerequisite was removed and one added.
- No added label is a sentence: the additions are particles, frames with placeholders, number
  phrases and single citation forms.

---

## 4. Disagreement log

The two reviewers did not contradict each other on any point. The entries cover where their
findings interact, every point where the resolver did not take a finding exactly as proposed,
and the corrections the resolver made to a reviewer's evidence.

| # | Topic | Positions | Outcome |
|---|---|---|---|
| D1 | Formula boundary (A15, B10; author open question 9) | A: strip every subject-bearing formula, including 有个问题, and reduce 认识你很高兴 to a chunk. B: strip 我没听清楚, 我考虑一下, 我不太同意, 请再说一遍; 不客气, 改天吧 and 认识你很高兴 are defensible. Resolver: subject pronouns removed; subjectless chunks (有个问题, 改天吧, 不太方便) kept; the greeting given as the frame 认识 + 你/您 + 很高兴. | **Settled** *(judgement)*, ruling recorded in notes §5 item 9. |
| D2 | Where possibility lives (A3 and the B2 `hedging-and-nuance`) | A: 可能 and 也许 are A2 modals. The author had them only as B2 hedges. | Both kept: possibility at A2 (`possibility-and-willingness`), softening at B2. **Settled.** |
| D3 | New concept or re-description (A9) | A offered either a re-description of `adjective-predicates-hen` or a new concept. Author's open question 2 worried about A2 size. Resolver: a new A2 concept, so the A1 concept stays small, and it is listed as a candidate to move to B1 if A2 is too heavy. | **Open:** settled by learner data on whether A2 (now 64) stalls. |
| D4 | Re-level or fold (B1) | B offered re-levelling `localizers-shang-li` to A1, or folding N + 上/里 into `zai-location`. Resolver: re-level. | **Settled.** The localizer is its own pattern and HSK level 1. |
| D5 | Removing a prerequisite (B2) | The standard lists "add prerequisites" and does not mention removing one. B asked for the removal (or an owner log). Resolver: removed, logged in notes §5 item 11, as the ko resolver did (`reviews/ko.md` D6). | **Settled** *(judgement)*, flagged for the owner. |
| D6 | Mastery evidence per block (B3) | B: rewrite every Teach-and-test line with three items and a feed proof. Resolver: one profile table plus a profile line on every block, and bespoke rewrites for the unmeasurable criteria B named. | **Partly settled.** **Open:** per-concept thresholds beyond the defaults, tuned with data. |
| D7 | Engine list for recognition-only ids (B4) | B: name the ids and ask the owner. The docs now do so. The fix that makes them masterable is a Swift change. | **Open:** settled when the ten ids are on the engine's recognition-only list (out of scope here). |
| D8 | Frequency source (B7) | B: log the switch as an owner decision and make the documents agree. Resolver: logged, map and notes agree, brief and index flagged. | **Open:** owner decision; then `docs/languages/zh.md` §2 and `docs/curriculum/README.md` follow. |
| D9 | Existential sentences level (B11) | B offered splitting 存现句1 into A2 recognition. Resolver: kept at B1 for production with a judgement note on A2 recognition, to avoid growing A2. | **Open:** settled by learner data or an owner preference on A2 size. |
| D10 | Reviewer A's HSK levels | A cited 又…又 at level 3 and the A13 coverbs at "levels 2–3". The resolver's download shows 又……又 at level 2 (row 94, 固定格式) as well as level 3 (row 193), and 对于, 关于, 替, 根据 at level 4 (rows 225–228). | **Settled:** the map and notes cite the levels as found; A's substance is unaffected. |
| D11 | Normalisation in the brief (A7) | A asked to flag `docs/languages/zh.md` §E.3 to its owner. The notes are fixed; the brief is outside this session. | **Open:** settled when the brief's owner changes §E.3. |
| D12 | Verdict conditions | A: FAIL until A1–A8 are resolved. B: hold PASS until B1–B7 are resolved or logged as open owner items. | A1–A8 are fixed in the two files. B1–B3, B5, B6 are fixed; B4 and B7 are fixed in the files and logged as owner items for what lies outside them. **Settled** as PASS WITH OPEN ITEMS. |
| D13 | [I] claims no reviewer could check | Neither reviewer opened a reference grammar. Unverified: the restrictive/descriptive reading of clause–demonstrative order, the 3 + neutral sandhi word list, the 差点儿没 reading, the polarity of 又…又, the regional kinship terms and the taboo list. | **Open:** settled by opening Li & Thompson, Chao and Duanmu, or a reviewed teaching grammar, and re-tagging. |

---

## 5. Verdict

**PASS WITH OPEN ITEMS.**

No blocker was raised. All fifteen majors are fixed in the two zh files. Two majors (B4, B7)
have a residue outside this session's files: the engine's recognition-only list and the owner's
choice of frequency source. Those residues, the counsel questions and the absence of any native
review are why the verdict is not a plain PASS.

**Open items:**
1. **O1 (B4, major residue; D7).** Add the ten zh recognition-only ids to `ConceptTaxonomy.recognitionOnlyIds` (or the zh bundle's flag) and confirm the productive-use exemption for the two grammar ids (`classical-chinese-recognition`, `classical-fragments-in-modern-text`). Until then they cannot be mastered.
2. **O2 (B7, major residue; D8).** Owner decision on the interim frequency source (wordfreq blend for words, FrequencyWords `zh_cn` for characters, server-side, until the pool reaches 3M characters). Then update `docs/languages/zh.md` §2 and `docs/curriculum/README.md`:182 ("zh from SUBTLEX-CH").
3. **O3.** The zh row in `docs/curriculum/README.md` (232; 70/52/41/30/23/16) is stale: the map now has 257 concepts (71/64/51/32/23/16), 221 counted for level-up.
4. **O4 (A7; D11).** `docs/languages/zh.md` §E.3 still folds 着/著 and 台/臺; its owner should rely on OpenCC phrase conversion and adopt the erhua rule in notes §4.4 item 5.
5. **O5 (B6, B7).** Counsel: the jieba wordlist's provenance; the scope of the SUBTLEX permission outside wordfreq; FrequencyWords' content licence given the unlicensed OpenSubtitles upstream; the "substantial portion" question. Until answered, nothing derived from wordfreq is bundled.
6. **O6.** Read the WenetSpeech download form (wenet.org.cn) and the Leipzig Chinese terms page in a browser.
7. **O7 (B2; D5).** The owner confirms that removing an unprovable or blocking prerequisite (`numbers-time` ← `script-first-characters`) is acceptable under the "add only" rule.
8. **O8 (D3, D9).** A2 now has 64 concepts; watch for stalls. Candidates to move to B1: `quantifiers-and-approximation`, `ziji-and-reciprocal-pronouns`, `adjective-reduplication-and-degree`. The HSK-to-CEFR mapping (map judgement call 3) is still the author's [I].
9. **O9 (B3, B5; D6).** Per-concept mastery thresholds beyond the profile defaults, and the F0 tone scorer that will add imitation evidence to profile P.
10. **O10 (D13).** Unverified [I] claims: clause–demonstrative reading, the 3 + neutral sandhi list, 差点儿没, 又…又 polarity, regional kinship terms, the taboo list (stereotyping risk).
11. **O11.** Migrate to the format in `docs/languages/STANDARD.md` (session 7). This review was checked against the interim `notes/README.md` format.
12. **O12.** There is no native review, and none is promised. Every Chinese label in the map and the notes, including the resolver's additions, is [I]. Both reviewers and the resolver were AI.
