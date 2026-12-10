```gate
language: zh
reviewer_a: workflow reviewA:zh 2026-12-09 (linguistic accuracy)
reviewer_b: workflow reviewB:zh 2026-12-09 (pedagogy and completeness)
independent: yes
resolver: workflow resolver:zh 2026-12-09; migrated to STANDARD.md §2.6 by the session 8 migration agent 2026-12-09
findings_a: 16
findings_b: 14
applied: 27
rejected: 0
owner: 3
open: 0
evidence_pass: 2026-12-09
evidence_sources_fetched: 15
evidence_sources_unreachable: 2
evidence_tags_upgraded: 15
evidence_claims_corrected: 3
q2_check: 5 sampled, 0 errors, upgrades stand
```

# Chinese, Mandarin (zh): reviews and disagreement log

**Status:** resolver's file, session 8 (languages B), 9 December 2026, migrated the same day to
the shared standard (`docs/languages/STANDARD.md` §2.6). Files reviewed and resolved:
`docs/curriculum/zh.md` (the map: 251 concepts as reviewed, 257 after the resolver) and the
interim `docs/curriculum/notes/zh.md` (251 blocks, then 257), whose pronunciation and frequency
sections are now `docs/curriculum/phonology/zh.md` and `docs/curriculum/frequency/zh.md`.
Changes made after the reviews are listed at the end ("Post-review changes (migration)").
Counts: 30 findings (A 16, B 14); 27 applied (A15 and B10 with a part rejected and logged in D1),
0 rejected outright, 3 ending as owner (B3, B7, B11); no blocker was raised.

**Who reviewed.** Both reviewers and the resolver were AI. Reviewer A (linguistic accuracy) and
Reviewer B (learning design and evidence) worked independently and did not see each other's
findings. **No native speaker of Mandarin, Chinese linguist or Chinese-language teacher checked
the author's work, the reviews or the resolution, and none is promised.** The resolver checked
each finding on its merits. "Verified" means checked against the resolver's own knowledge [I],
against Okiri documents and code [V-doc], or at a source opened that day [V]. Where the AI passes
could not settle a point, it is logged below with status `owner` and added to the map's
"Judgement calls to verify" (calls 12–23), not hidden.

**What each pass opened.** Reviewer A's reference inventory was HSK 3.0 (GF 0025-2021) through
the `hsk30` dataset, downloaded by the reviewer [V]; phonology and usage from Duanmu 2007, Li &
Thompson 1981 and Chao 1968 [I]. Reviewer B re-checked at the source: wordfreq data CC BY-SA 4.0
and code Apache-2.0; the SUBTLEX and OpenSubtitles wording; FrequencyWords CC BY-SA 4.0 content
and MIT code; hsk30, jieba and pkuseg MIT; OpenSLR 121 CC BY 4.0; CC-CEDICT and UD GSDSimp CC
BY-SA 4.0 [V]; it confirmed `validate.py` OK at 251 and reproduced the wordfreq and
FrequencyWords measurements. The resolver re-downloaded `hsk30-grammar.csv` and `hsk30.csv` from
https://github.com/ivankra/hsk30 and re-read the wordfreq README today [V]. No reference grammar
(Li & Thompson, Chao, Duanmu) was opened in any pass, so every claim resting on them stays [I].

**Reviewer A's other checks.** It sampled the HSK citations and found them correct (可以 L2,
得 děi L4, 进行态 L1, 存现句 L2/L4, 离合词 L3, 竟然 L4, 居然/毕竟/倒是 L5, 将 L5, 一点儿也不 L3), and
judged the tone values, the 21 initials, the three sibilant series, ü spelling, the 啊 variants,
the 一/不 basics, 东西 dōngxi/dōngxī, 堂/表, 送钟/送终, the cross-strait pairs and the traditional
forms correct. It found no invented sentences beyond A15. Its verdict: FAIL until A1–A8 are
resolved (all eight were resolved; log D12).

## Reviewer A (linguistic accuracy)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | map, notes | map; notes §1 (now the map's Completeness checklist) | major | 已经, 刚, 刚刚 and 刚才 appear nowhere in the map or the notes, though they are HSK level 2 time adverbs and words; 已经…了 is the main "already" frame and 刚 against 刚才 is a known learner error. G6, G8 and G16 are marked covered without them. | applied |
| A2 | map, notes | map; notes §1 (now the map's Completeness checklist) | major | G17 is marked covered, but none of the HSK paired coordination frames is present: 一边…一边 (level 1), 又…又, 一会儿…一会儿, 不是…就是 (level 3), 不是…而是 and 既…又/也 (level 4). | applied |
| A3 | map | map `modal-obligation`, `hedging-and-nuance` | major | Modality gaps: 可能 and 也许 (HSK level 2) appear only in B2 `hedging-and-nuance`; 愿意, 该 / 该…了, 敢 and 需要 are in no concept. | applied |
| A4 | map, notes | map row; notes block | major | `want-xiang-yao` says 不要 means "don't", lists 不要 for "I don't want to" as an error and sets "不想 for refusal of a wish" as mastery. 不要 + N, bare 不要 and 不要了 are the normal way to decline an object; 不想 + N means "not miss". | applied |
| A5 | notes | notes blocks; grading note 6 | major | Native forms marked as errors: (a) `a-not-a-questions` flags 没 in place of 不, though V没V and V了没有 are standard past-event questions (and `guo-experience` already uses V过没有); (b) `negation-bu-mei` flags 没 + 了, though 没(有) + N + 了 "none left" is grammatical. | applied |
| A6 | notes | notes block | major | `complex-modifier-order` gives one fixed order and flags "demonstrative placed after the clause" as an error; clause-的 + 那 + MW + N is grammatical and frequent (restrictive against descriptive). | applied |
| A7 | notes | `frequency/zh.md` Build (was notes §4.4) | major | Normalisation in notes §4.4 would corrupt counts: folding 着/著 after simplification merges 著 (著名, 显著) into 着; merging 哪儿 → 哪 confuses "where" with "which"; erhua words with their own meaning (头儿, 信儿) must not be merged. The same rule is in `docs/languages/zh.md` §E.3. | applied; residue owner (log D11) |
| A8 | map, notes | map contrast notes; notes | major | The English aspiration note is backwards: English word-initial b d g are voiceless unaspirated, close to pinyin b d g; the "hear b as p" trap belongs to es, fr and pt-BR speakers. The map, the §2 block and §3 disagree. | applied |
| A9 | map, notes | map; notes §1 (now the map's Completeness checklist) G26 | minor | Adjective reduplication (AA, AABB) is HSK level 2 but appears only at B2; 挺…的, 多(么)…啊 (level 1–2) and measure-word reduplication 个个/天天 (level 3) are absent. | applied; level load owner (log D3) |
| A10 | map, notes | map; notes | minor | `yi-bu-tone-changes` omits the neutral 不/一 in A-not-A, V一V and potential complements; `third-tone-sandhi` flags "over-applying to 3 + neutral", though underlying-3 neutral syllables do trigger sandhi in doubled verbs and some words (想想, 小姐) but not kin terms (姐姐). | applied |
| A11 | map, notes | `script-pinyin-finals`, `script-pinyin-spelling-rules` | minor | Pinyin letters with unexpected values are not taught: ian/yan, the four values of e, the hidden vowels in iu/ui/un, ong/iong. | applied |
| A12 | notes | `numbers-time`, `big-numbers-wan-yi`, notes | minor | 零 for internal zeros is in no number concept; the 多 placement rule in `quantifiers-and-approximation` is garbled. | applied |
| A13 | map | map | minor | Coverbs 对于, 关于, 对…来说, 按照/根据, 为/替 and 自从 are missing; `bi-comparison` lacks the 得 orders (比较句4); 差点儿 is absent. | applied |
| A14 | notes | notes block | minor | `purpose-weile` says 为了 "never means 'because'", but 为(了) + NP before feeling and dispute verbs gives the cause. | applied |
| A15 | map, notes | map and notes, several rows | minor | Some "fixed formulas" are full clauses with a subject: 我没听清楚, 我考虑一下, 我不太同意, 请再说一遍, 有个问题, 认识你很高兴 (author open question 9). | applied; part rejected (see log D1) |
| A16 | notes | notes blocks | minor | (a) `separable-verbs` flags 了 after the whole word, though sentence-final 结婚了 is fine; (b) the pt-BR x [ʃ] note contradicts itself across map, block and §3; (c) `modal-obligation` omits 不必. | applied |

## Reviewer B (pedagogy and completeness)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| B1 | map, notes | map; notes | major | Teachable order is broken for location: `zai-location` (A1) defers localizers to A2, yet 在 with a common noun needs one; `directions-vocab` (A1) already teaches position words after the noun; HSK puts 方位名词 at level 1. | applied |
| B2 | map, app code | map; app code | major | Spoken numbers, prices and dates are gated behind handwriting: `numbers-time` ← `script-first-characters` (mastery includes tracing) ← `script-basic-strokes`, and prerequisites are hard gates in the app (`ConceptSelector.isPrerequisiteBlocked`), so seven number-dependent concepts wait on tracing. | applied; owner confirms (log D5) |
| B3 | notes | notes (all entries) | major | Mastery evidence is not stated in terms the engine proves (`MasteryRule`: two days, recognition and recall, productive use for grammar, both lesson and feed paths); 140 of 251 "Mastery:" lines have no count; several are unmeasurable; only about 15 name a feed item. | owner (log D6) |
| B4 | notes, app code | notes; app code | major | Recognition-only concepts are not flagged for `productive = false`. `ConceptTaxonomy.recognitionOnlyIds` holds only two French ids, so at least ten zh concepts (e.g. `strong-language-awareness`, a counted C1 concept) can never be mastered. | applied; residue owner (log D7) |
| B5 | notes | notes | major | Pronunciation mastery requires production that no scorer can grade today (`third-tone-sandhi`, `neutral-tone`, `four-tones`), and these sit at the head of prerequisite chains. | applied |
| B6 | notes | `frequency/zh.md` (was `frequency/zh.md` (was notes §4.1), §4.6) | major | Notes §4.6 misreads the wordfreq README: the README refuses CSV conversion even with header attribution, which is exactly the notes' fix. The SUBTLEX permission is "to distribute these wordlists in wordfreq", so its scope outside wordfreq is a counsel question, not settled. Every other licence claim re-checked correct. | applied |
| B7 | map, notes, brief, index | map; notes; brief; index | major | Four Okiri documents name different Chinese frequency sources (notes §4, map character plan, readiness brief §2, `docs/curriculum/README.md`:182); the switch to an OpenSubtitles-derived list as primary is not logged as a decision and ignores the brief's "rights unclear" flag. | owner (log D8) |
| B8 | notes | `frequency/zh.md` (was notes §4.1) | minor | "A documented licence chain for every source" overstates wordfreq: only SUBTLEX and OpenSubtitles permissions are documented. | applied |
| B9 | map, notes | notes `script-reading-fluency`; map | minor | The reading gate is defined three ways; `non-latin-foundation.md` §2.4 (two passes, 10 known words, 9 of 10, time budget) should be quoted. | applied |
| B10 | map, notes | map; notes | minor | Same as A15: 我没听清楚, 我考虑一下, 我不太同意, 请再说一遍 read as composed sentences; 不客气, 改天吧 and 认识你很高兴 are defensible set phrases. | applied; part rejected (see log D1) |
| B11 | map, notes | map; notes | minor | Placements depart from cited HSK levels without a *(judgement)* note: 存现句1 is level 2 but the concept is B1; 要不是 (HSK 7–9) is produced at B2; 最 and 常常 (level 1) arrive only at A2. | owner (log D9) |
| B12 | notes | notes §1 (now the map's Completeness checklist) R3 | minor | R3 code-switching is covered only by letter words; Chinese–English mixing in speech and Mandarin–Cantonese/Hokkien switching are absent. | applied |
| B13 | notes | `frequency/zh.md` (was notes §4.2, §4.3) | minor | Measurement wording: the 81.8M tokens are the sum of the 50k list, not the corpus; "130 English tokens" is 130 non-Han (124 Latin); the blend mixes two segmentations while §4.3 claims consistency. | applied |
| B14 | map | map | minor | `simple-online-posts` (A1) demands a typed post but does not require `script-pinyin-typing`. | applied |

Reviewer B's verdict: hold PASS until B1–B7 are resolved or logged as owner items (log D12).

## Disagreement log

Every point where the reviewers' findings overlapped or interacted, every finding the resolver
did not take exactly as proposed, every correction the resolver made to a reviewer's evidence,
and every item the interim file left open. The two reviewers did not contradict each other on
any point. Status `owner` rows are also judgement calls in the map (the call number is given);
no row is `open`.

| # | topic | reviewer A | reviewer B | resolution | reason | status |
|---|---|---|---|---|---|---|
| D1 | Formula boundary (A15, B10; author open question 9) | Strip every subject-bearing formula, including 有个问题, and reduce 认识你很高兴 to a chunk | Strip 我没听清楚, 我考虑一下, 我不太同意, 请再说一遍; 不客气, 改天吧 and 认识你很高兴 are defensible | Subject pronouns removed; subjectless chunks (有个问题, 改天吧, 不太方便) kept; the greeting given as the frame 认识 + 你/您 + 很高兴 | *(judgement)*: a subjectless chunk with no open slot is a label under the no-invented-sentences rule; ruling recorded in notes, Open questions item 9 | resolved |
| D2 | Where possibility lives (A3; B2 `hedging-and-nuance`) | 可能 and 也许 are A2 modals; the author had them only as B2 hedges | No finding | Both kept: possibility at A2 (`possibility-and-willingness`), softening at B2 | Different functions, both attested at their levels (HSK rows 49, 67 [V]) | resolved |
| D3 | New concept or re-description (A9) | Re-describe `adjective-predicates-hen` or add a concept | No finding (the author's open question 2 worried about A2 size) | A new A2 concept, `adjective-reduplication-and-degree`, listed as a candidate to move to B1 if A2 is too heavy | Keeps the A1 concept small; whether A2 (64) stalls is settled by learner pacing data (map call 12; former O8) | owner |
| D4 | Re-level or fold (B1) | No finding | Re-level `localizers-shang-li` to A1, or fold N + 上/里 into `zai-location` | Re-levelled to A1, id unchanged | The localizer is its own pattern and HSK level 1 (row 1 [V]) | resolved |
| D5 | Removing a prerequisite (B2) | No finding | Remove `numbers-time` ← `script-first-characters` (or log for the owner) | Removed, logged | The interim rule said "add prerequisites" only; the owner confirms that removing a blocking prerequisite is acceptable (map call 14; former O7) | owner |
| D6 | Mastery evidence per block (B3) | No finding | Rewrite every Teach-and-test line with three items and a feed proof | One profile table (notes, Conventions) plus a profile on every entry, and bespoke rewrites for the unmeasurable criteria B named | Every entry is provable through its profile; per-concept thresholds beyond the defaults and the F0 tone scorer are for the owner and data (map call 15; former O9) | owner |
| D7 | Engine list for recognition-only ids (B4) | No finding | Name the ids and ask the owner | The ten ids named in the map (grading note 1) and the notes (Open questions item 1) | The fix that makes them masterable is a Swift change outside the curriculum documents (map call 16; former O1) | owner |
| D8 | Frequency source (B7) | No finding | Log the switch as an owner decision and make the documents agree | Logged; map, notes and `frequency/zh.md` agree; brief and index flagged | The interim source passes the licence rule (`frequency/zh.md`), but the switch from the brief's plan is the owner's call (map call 17; former O2) | owner |
| D9 | Existential sentences level (B11) | No finding | Split 存现句1 into A2 recognition | Kept at B1 for production with a judgement note on A2 recognition | To avoid growing A2; settled by learner data or an owner preference on A2 size (map call 13) | owner |
| D10 | Reviewer A's HSK levels (A2, A13) | 又…又 at level 3; the A13 coverbs at levels 2–3 | No finding | The map and notes cite 又……又 at level 2 (row 94) and 对于, 关于, 替, 根据 at level 4 (rows 225–228) | The resolver's download [V]; A's substance is unaffected | resolved |
| D11 | Normalisation in the brief (A7) | Flag `docs/languages/zh.md` §E.3 to its owner | No finding | The notes (now `frequency/zh.md`) are fixed; the brief is outside this session | Settled when the brief's owner changes §E.3 (map call 18; former O4) | owner |
| D12 | Verdict conditions | FAIL until A1–A8 are resolved | Hold PASS until B1–B7 are resolved or logged as owner items | A1–A8 fixed in the files; B1–B3, B5, B6 fixed; B4 and B7 fixed in the files with owner residues (D7, D8) | Interim verdict PASS WITH OPEN ITEMS; no blocker was raised | resolved |
| D13 | [I] claims no reviewer could check | No reference grammar opened | No reference grammar opened | Listed: the clause–demonstrative reading, the 3 + neutral sandhi list, 差点儿没, 又…又 polarity, regional kinship terms, the taboo list | Settled by opening Li & Thompson, Chao and Duanmu, or a reviewed teaching grammar, and re-tagging (map call 19; former O10) | owner |
| D14 | Stale index counts (former O3) | No finding | No finding (raised by the resolver) | `docs/curriculum/README.md` still says 232 concepts; it should read 257 (71/64/51/32/23/16) | The index is outside this session's files (map call 20) | owner |
| D15 | Counsel questions (B6, B7; former O5) | No finding | SUBTLEX permission scope; FrequencyWords upstream | Logged; nothing derived from wordfreq is bundled until answered | Legal questions for counsel: jieba wordlist provenance, SUBTLEX scope, OpenSubtitles upstream, "substantial portion" (map call 21) | owner |
| D16 | Terms not read (former O6) | No finding | No finding (author: Leipzig blocked; WenetSpeech form unread) | Neither source is used until a person reads the terms | Automated clients could not read them (map call 22) | owner |
| D17 | Migration to STANDARD.md (former O11) | No finding | No finding | Done 9 Dec 2026: five files per the standard; see Post-review changes | The migration-written content (coverage block, new Pitfalls, Use and Sources fields, phonology tables and minimal pairs, frequency pin and bands) was seen by neither reviewer; checked 9 Dec 2026 by a third independent AI pass (reviewer C, "Post-migration check" below): 22 findings, all applied, none left to the owner (map call 23, resolved) | resolved |
| D18 | No native review (former O12) | No finding | No finding | Stated in every file; every Chinese label is [I] | A standing condition of the standard (AI only), not a decision to make | resolved |
| D19 | HSK 3.0 grammar-point counts and issuer (evidence pass, 9 Dec 2026) | Levels taken from the `hsk30` dataset [M] | No finding | Map: level 2 has 81 grammar points in the standard's table (572 in all), 82 in the dataset (573 rows); the frequency plan and notes said 624 rows (a physical line count); the issuer is the Ministry of Education with the National Language Commission, drafted by the Center for Language Education and Cooperation | The standard's own page-1 and page-2 tables were read as page images; the concepts keep the dataset's levels and ids | resolved |

## Resolution detail (resolver, 9 Dec 2026)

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

**Checks after the resolution** [V computed, 9 Dec 2026]: `validate.py` passes with 257 concepts
(A1 71, A2 64, B1 51, B2 32, C1 23, C2 16); the notes had one block per map id with matching level
and category; no id was renamed or removed; one id was re-levelled with a dated note
(`localizers-shang-li`); six ids were added; one prerequisite was removed and one added; no added
label is a sentence.

## Post-review changes (migration)

Made at the migration to `docs/languages/STANDARD.md` on 9 December 2026 by the session 8
migration agent. **Neither reviewer saw these.** The interim verdict was PASS WITH OPEN ITEMS
with no blocker, so no blocker had to be resolved; nothing below reverses a reviewed decision.
No concept was added, renamed, removed or re-levelled: every universal domain of STANDARD §3.3
already had a concept or a true `n/a`.

1. **Map: `## Completeness checklist`** with the ```` ```coverage ```` block before the
   implementation list: one row for each of the 65 domains; one `n/a` (`g-case-system`: no case
   morphology); no `late:` row (every domain's first concept is at or below its latest level);
   domains Mandarin realises differently (no articles, no tense, no mood inflection, no
   pluperfect, no future perfect, no tense agreement, no irregular verbs) are mapped to the
   concepts that do the work, with the difference stated; one `shared:` row
   (`question-intonation`, n/a: questions are marked by particles); seven `specific` rows for the
   38 concepts no domain names. The interim completeness tables (G1–G30, P/V/R/S, the
   Chinese-specific list) moved under it. Judgement calls 12–23 added (the former open items and
   this migration). A migration paragraph added to the map header; pointers to
   `phonology/zh.md` and `frequency/zh.md` replace the old "notes §4/§5" references.
2. **Notes reformatted to the five standard fields** (`notes/zh.md`). Existing text was moved,
   not reworded: Form → Form; Meaning and use → Use; Typical errors / Errors to expect →
   Pitfalls; Teach and test (plus Scoring for pronunciation) → Teach and prove; vocabulary Scope,
   Size and band and Each entry carries → Form; phrasing and register Frames by label → Form and
   Situation + Register boundary → Use. **New text:** the Pitfalls of the 56 vocabulary and 66
   phrasing and register entries (the interim blocks had no errors field for them), the Use of the
   36 pronunciation entries, the Use of the vocabulary entries (the map description with its
   can-dos) and every Sources line (the map row's source cell with its tags, HSK citations, the
   review marker, plus [I] for the entry itself). All new text is [I] and follows the
   no-invented-sentences rule (labels and single forms only).
3. **Phonology file** (`phonology/zh.md`, from interim notes §3 and the 36 pronunciation blocks).
   New: IPA consonant, vowel and tone tables checked against Wikipedia, "Standard Chinese
   phonology", read today, which adapts them from Lee & Zee (2003, JIPA), Duanmu and Lin [V,
   secondary; the primaries were not opened]; the Varieties section as a section; a **Minimal
   pairs** line for every pronunciation concept (single words or labels [I]; script concepts that
   are not sound contrasts say so); speech-technology lines on numbers, letter words, variety and
   erhua, each "not measured". **One wording made precise:** the inventory gives the e value in
   ei/ie/üe as [e] (also described as [ɛ]), where the reviewed notes say [ɛ] in ie and üe and [e]
   in ei; both are in the literature and the entry keeps the reviewed wording.
4. **Frequency file** (`frequency/zh.md`, from interim notes §4). The CC BY-SA 4.0 legal code and
   the wordfreq and FrequencyWords READMEs were read again today [V]. The interim primary
   (wordfreq blended with FrequencyWords, both CC-BY-SA-4.0) passes the licence rule and stays the
   gate's primary; the caption pool remains the long-term primary as the brief says. New: the
   version pin (wheel and data-file sha256, FrequencyWords file sha256) [V computed]; band edges
   [300, 600, 1,500, 3,000, 5,500, 8,500, 11,000] (the map's targets plus an A1 sub-band, not the
   D5 defaults) *(judgement)*; the per-concept band mapping [I]; the standard source table. **One
   correction:** the interim notes tagged CC BY-SA 4.0's "reasonable manner" attribution clause
   [I]; it is now quoted from §3(a)(2) of the legal code read today [V].
5. **This file** rewritten to the standard tables: every finding kept with its severity and
   text; outcomes mapped (accepted → applied; partly → applied with the rejected part logged
   (A15, B10) or owner with a log row (B3, B7, B11)); every former open item (O1–O12) made an
   `owner` row or, where nothing is left to decide, a `resolved` row (D18) — the migration item
   itself (O11) is done, with its unreviewed content as an `owner` row (D17).

## Interim verdict (before the migration)

Kept as written by the resolver. After the migration every open item below is an `owner` row in the
disagreement log (O1 = D7, O2 = D8, O3 = D14, O4 = D11, O5 = D15, O6 = D16, O7 = D5, O8 = D3 and
D9, O9 = D6, O10 = D13, O11 = D17) or a `resolved` row (O12 = D18); the gate counts `open: 0`.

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

## Post-migration check (reviewer C)

**Who and what.** A third independent AI pass (workflow reviewer C, 9 December 2026; lens:
linguistic accuracy and evidence honesty), run after the migration and given the five zh files,
`docs/languages/STANDARD.md` and the sources named below. It checked **only** the material listed
under "Post-review changes (migration)" (log D17, map judgement call 23). No native speaker was
involved; every Chinese label stays [I] unless tagged otherwise.

**What was opened today [V].** The raw wikitext of the Wikipedia article "Standard Chinese
phonology" (consonant and final tables, tone section, syllable reduction, the j q x note); the
CC BY-SA 4.0 legal code at the frequency file's `licence_url` (HTTP 200; grant to "reproduce and
Share the Licensed Material, in whole or in part; and produce, reproduce, and Share Adapted
Material"; no "NonCommercial" string; "No downstream restrictions"; attribution "in any
reasonable manner requested by the Licensor"); the wordfreq and FrequencyWords READMEs (licence
sentences as quoted in the file); the PyPI JSON for wordfreq 3.1.1 (the wheel sha256 matches the
pin) and the FrequencyWords `zh_cn_50k.txt` file (sha256, 50,000 lines and 565,895 bytes match
the pin) [V computed].

**Checked and found right (no change).** The IPA consonant, vowel and tone tables against the
article (ian/üan [ɛn], ong/iong [ʊŋ], tone 3 214 with low 21 before other tones, the high-vowel
drop in 豆腐-type syllables); the frequency gate (the primary did **not** change at the
migration: the interim notes §4 already named the wordfreq blend; the licence and
`commercial_use: yes` claims are accurate, and the counsel questions stay logged in D15); the
coverage block (every named concept exists, the stated levels match the implementation list,
`n/a` for case is true); the other minimal-pair lines; all 122 new vocabulary, phrasing and
register Pitfalls and all 36 pronunciation Use fields were read, and a sample of grammar Pitfalls
and Sources lines (tags honest: map cells [V-doc], reference grammars "not opened" [I]). No
invented target-language sentence was found; the replacements below are single words, labels or
placeholders.

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| C1 | phonology | `script-pinyin-initials` | minor | Minimal pairs mixed tones: chī/cī/qī was glossed with 次 cì, and shī/sī/xī with 四 sì, so neither triple was a same-tone set of real words. Replaced by 出/粗/区 (chū/cū/qū) and 诗/丝/西 (shī/sī/xī) [I]. | applied |
| C2 | phonology | `sibilant-series-zh-z-j` | minor | shí/sí/xí: sí is not a common standard syllable and 四 is sì, so it was not a minimal set. Replaced by 诗/丝/西 [I]. | applied |
| C3 | phonology | `mandarin-vowels-u-umlaut-e` | minor | qù/cù (去/醋) differs in initial and vowel ([tɕʰy] against [tsʰu]); hé/huó (和/活) differs in medial and nucleus. Neither is a minimal pair for the vowel taught. qù/cù removed; hé/huó replaced by hé/hú (和/湖, e against u) [I]. | applied |
| C4 | phonology | `taiwan-and-southern-accent-recognition` | minor | 吃/次 (chī/cì) differs in tone, so the zh/z merger does not make it homophonous. Replaced by 知/资 (zhī/zī) [I]. | applied |
| C5 | phonology | Varieties (Beijing features) | minor | "palatalised j q x" was imprecise: the cited article says j q x are realised as palatalised dentals [tsʲ tsʰʲ sʲ], reported especially among children and women and officially substandard. Reworded to the source [V, secondary]. | applied |
| C6 | notes | `script-first-characters` Pitfalls | minor | Garbled list "千 and 干 and 十 and 千"; now 千/干 and 十/千. | applied |
| C7 | notes | `everyday-vocab` Pitfalls | minor | The positive-transfer claim for pt-BR named only the es and fr verbs; conhecer added [I]. | applied |
| C8 | notes | `food-drink-vocab` Pitfalls | major | Wrong native-language claim: es and pt-BR say tomar for soup, not 'eat'; and the 吃药 clause called the correct form an error. Now en and fr expect 'eat'; 吃药 is avoided as odd though it is the everyday form [I]. | applied |
| C9 | notes | `colors-vocab` Pitfalls | major | False error claim: a colour modifier before a noun does not need 的 (红衣服 and 红色衣服 are normal). The trap is 的 left out when the colour is a predicate after 是 (是 + 红色的) [I]. | applied |
| C10 | notes | `weather-vocab` Pitfalls | minor | "晴 and 阴 read as adjectives needing 很" was unclear and doubtful; now: used like ordinary adjectives with 很 where 晴天/阴天 and 天晴了 are the usual forms [I]. | applied |
| C11 | notes | `places-town-vocab` Pitfalls | major | Over-general rule: place-type nouns such as 学校 and 银行 take 在 without a localizer; the entry implied every common noun needs one. Narrowed [I]. | applied |
| C12 | notes | `jobs-vocab` Pitfalls | major | 一个 in 是 + job was called an error; it is grammatical and common in speech. Now an en transfer (es, fr and pt-BR use no article there), with bare 是 + job as the neutral form [I]. | applied |
| C13 | notes | `introducing-yourself` Pitfalls | major | Same as C12 for 是 + nationality. Reworded the same way [I]. | applied |
| C14 | notes | `likes-and-dislikes` Pitfalls | major | False error claims: 喜欢吃 alone is natural, and 很 before 喜欢 is optional. Replaced by the real trap, a verb-object word cut to its verb (喜欢唱 for 喜欢唱歌, 喜欢跳 for 喜欢跳舞) [I]. | applied |
| C15 | notes | `leisure-sports-vocab` Pitfalls | minor | "看电影 against 看电视 measure words" named no trap; now measure words for films (部) and episodes (集) [I]. | applied |
| C16 | notes | `feelings-vocab` Pitfalls | minor | "生气 as a verb taking 对 + person" described the form, not the error; now 生气 given a direct object where 对 + person + 生气 or 生 + person + 的气 is used [I]. | applied |
| C17 | notes | `big-numbers-wan-yi` Pitfalls | major | Wrong native-language claim: Hindi does not group digits by three above a thousand (lakh and crore, 1,00,000). hi taken out of the group-by-three list and noted as a different mismatch [I]. | applied |
| C18 | notes | `everyday-connectors` Pitfalls | major | False claim, contradicting `concession-and-opposition`: 虽然 is normally paired with 但是/可是. The trap is the reverse (但是 left out by en speakers) [I]. | applied |
| C19 | notes | `traditional-characters-recognition` Pitfalls | minor | 门/門 is a regular component simplification, not one "not derivable by rule"; replaced by 头/頭 [I]. | applied |
| C20 | notes | `complaints-and-problems` Pitfalls | minor | "被 overused for every problem" was muddled (被 is the adversative passive, so problems are where it fits). Now: 被 put on every passive meaning where a notional passive with no marker is natural (`bei-passive`) [I]. | applied |
| C21 | frequency | Targets and bands (band edges) | minor | The extra edge at 300 was justified as matching the A1 character target, a different unit (characters, not word ranks). Reworded: the configs take seven edges (the French config's A1 split and the edge-count test [V-doc]); 300 is a pacing choice *(judgement)*. Edges unchanged. | applied |
| C22 | map, reviews | judgement call 23; log D17 | minor | The owner row that asked for this check is done: D17 set to `resolved` and call 23 marked resolved, pointing here. No new owner item, so nothing is added to "Judgement calls to verify". | applied |

**Gate counts.** The gate block counts reviewers A and B and is unchanged (the suite does not
require reviewer C's rows to be counted); `open: 0` holds.

## Evidence pass (sources fetched)

Evidence pass of 9 December 2026 (agent for `zh`): the sources the five files cite were fetched and
read; tags were changed only where a passage supports the claim. The Mandarin Chinese standard
itself (GF 0025-2021) is a scanned PDF with no text layer: its cover, foreword and the quantitative
table (pages 1-2) were read as page images; the 260-page word and grammar lists were not read, so
level placements of individual concepts still rest on the `hsk30` dataset.

| # | source | URL | result | claims checked | upgraded | corrected |
|---|---|---|---|---|---|---|
| 1 | Lee & Zee (2003), "Standard Chinese (Beijing)", JIPA 33(1) | https://doi.org/10.1017/S0025100303001208 | fetched 2026-12-09 (landing page; PDF from cambridge.org read with pdftotext, 4 pages) | consonant and vowel inventory, tone descriptions, sandhi, voicing in neutral tone, "no retroflex sounds" note | 0 (added as primary support to existing [V, secondary] lines; also cited in the third-tone-sandhi notes entry) | 0 |
| 2 | Wikipedia, "Standard Chinese phonology" | https://en.wikipedia.org/wiki/Standard_Chinese_phonology | fetched 2026-12-09 (page and raw wikitext) | syllable counts, third-tone chains, 不/一 rules, A-not-A and V一V neutral cases, j q x dental variants, 啊 variants, weak-syllable voicing | 5 (400/1,300 syllables in the map; third-tone chains and the 不/一 neutral cases in the phonology file; the third-tone-sandhi and yi-bu notes entries) | 0 |
| 3 | GF 0025-2021 (HSK 3.0 standard), MOE PDF | http://www.moe.gov.cn/jyb_xwfb/gzdt_gzdt/s5987/202103/W020210329527301787356.pdf | fetched 2026-12-09 (scanned, pages 1-2 read as images) | title, number, issuer, dates, per-level syllables, characters, words, grammar points | 4 | 3 |
| 4 | MOE announcement page for GF 0025-2021 | http://www.moe.gov.cn/jyb_xwfb/gzdt_gzdt/s5987/202103/t20210329_523304.html | unreachable: HTTP 503 and a curl timeout | none | 0 | 0 |
| 5 | `hsk30` dataset (README, `hsk30.csv`, `hsk30-grammar.csv`, `hsk30-chars.csv`, LICENSE) | https://github.com/ivankra/hsk30 | fetched 2026-12-09 | word, character and grammar counts per level, writing levels, MIT licence | 0 | 1 (grammar rows 624 to 573) |
| 6 | Make Me a Hanzi README | https://github.com/skishore/makemeahanzi | fetched 2026-12-09 | PRC stroke order, decomposition, radical, pictophonetic etymology fields, licence split | 6 (decompositions and phonetic hints, in the map, notes and phonology files) | 0 |
| 7 | wordfreq README | https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md | fetched 2026-12-09 | licence section, Chinese source row, jieba, "unlikely to be updated", Oversimplified Chinese | 0 (already [V]; confirmed) | 0 |
| 8 | wordfreq LICENSE.txt | https://raw.githubusercontent.com/rspeer/wordfreq/master/LICENSE.txt | fetched 2026-12-09 | Apache-2.0, "Copyright 2022 Robyn Speer" | 0 (already [V]; confirmed) | 0 |
| 9 | CC BY-SA 4.0 legal code | https://creativecommons.org/licenses/by-sa/4.0/legalcode.en | fetched 2026-12-09 | grant, attribution and ShareAlike terms, no NonCommercial or NoDerivatives term, no downstream restrictions | 0 (`licence_checked` already 2026-12-09 [V]; confirmed) | 0 |
| 10 | FrequencyWords README | https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md | fetched 2026-12-09 | "MIT License for code. CC-by-sa-4.0 for content."; the README does not mention `zh_cn` | 0 (already [V]; confirmed) | 0 |
| 11 | SUBTLEX-CH page (UGent) | https://www.ugent.be/pp/experimentele-psychologie/en/research/documents/subtlexch | fetched 2026-12-09 | no licence stated, citation request, Cai & Brysbaert (2010) | 0 | 0 |
| 12 | jieba LICENSE | https://raw.githubusercontent.com/fxsjy/jieba/master/LICENSE | fetched 2026-12-09 (header "The MIT License (MIT)") | MIT | 0 (already [V]) | 0 |
| 13 | spacy-pkuseg LICENSE | https://raw.githubusercontent.com/explosion/spacy-pkuseg/master/LICENSE | fetched 2026-12-09 (header "MIT License") | MIT | 0 (already [V]) | 0 |
| 14 | OpenSLR SLR121 (WenetSpeech) | https://www.openslr.org/121/ | fetched 2026-12-09 | CC BY 4.0, YouTube and podcasts, 10,000+ h, category shares, download via a form | 0 (already [V]; confirmed) | 0 |
| 15 | UD_Chinese-GSDSimp README; CC-CEDICT page | https://raw.githubusercontent.com/UniversalDependencies/UD_Chinese-GSDSimp/master/README.md ; https://www.mdbg.net/chinese/dictionary?page=cc-cedict | fetched 2026-12-09 | both CC BY-SA 4.0 | 0 (already [V]; confirmed) | 0 |
| 16 | Leipzig Corpora Collection (Chinese) | https://wortschatz.uni-leipzig.de/en/download/Chinese | unreachable: Anubis anti-bot challenge page | none; the row stays [V: failure] | 0 | 0 |

Not fetched: the Azure Speech language-support page cited in the map (not attempted), the Hanyu Pinyin
scheme (1958), GB/T 16159, Duanmu (2007), Chao (1968) and the other books and standards, which have no
fetchable URL; their tags stay [I]. Row 15 counts as one source in the gate (two pages); the gate's
fetched count is 15 and unreachable 2.

### Corrections and downgrades

| # | file | concept or section | before | after | source |
|---|---|---|---|---|---|
| 1 | `frequency/zh.md`, `notes/zh.md` | source table row for the `hsk30` dataset; "What was verified" | 624 grammar rows | 573 grammar rows (624 was the physical line count of a CSV with multi-line fields); the standard's table gives 572 | `hsk30-grammar.csv` parsed with csv; GF 0025-2021 p. 2 |
| 2 | `zh.md` | Reference descriptions, HSK 3.0, grammar points per level | 48, 82, 81, 76, 71, 67, 148 | standard: 48, 81, 81, 76, 71, 67, 148 (572); dataset: 573 rows, one more at level 2; concept levels unchanged | GF 0025-2021 pp. 1-2; `hsk30-grammar.csv` |
| 3 | `zh.md` | Reference descriptions, HSK 3.0 issuer | Ministry of Education of the PRC and the Center for Language Education and Cooperation, 2021 [I] | issued by the Ministry of Education and the National Language Commission (published 2021-03-24, in force 2021-07-01), proposed and drafted by the Center for Language Education and Cooperation | GF 0025-2021 cover and foreword |

No claim was downgraded. Additions that are not corrections: `phonology/zh.md` now records that Lee & Zee's
Note 1 finds "no retroflex sounds" in their Beijing speakers and class zh ch sh r as apical post-alveolar,
so "retroflex" there is the pinyin and teaching label; and that their tone descriptions carry no Chao
numbers (the contour numbers in the file are Wikipedia's).

## Q2 spot-check (Fable 5.1, 2026-12-09)

**Q2: 5 sampled, 0 errors, upgrades stand.** Claims upgraded by the evidence pass were listed by diff of the four content files between `d0240afd` and the branch head (27 new `[V]`/`[V-att]` tags, duplicates on one line counted separately); sample = `random.Random("Q2-zh-2026-12-09").sample`, at least 10 % and at least 5. Each cited source was re-fetched by the checker itself with curl (WebFetch was not available in the session); PDFs were read with pdftotext or rendered to images; Wikipedia pages as raw wikitext. Error = the fetched text does not state the tagged claim or the cited section. Gate: at most 5 % errors.

| # | file:line | tag (short) | result | what the source says |
|---|---|---|---|---|
| 1 | `zh.md:164` | [V GF 0025-2021 scanned PDF, www.moe.gov.cn/jyb_xwfb/gzdt_gz… | hold | GF 0025-2021 PDF pages 7-8 (rendered): 语法 48, 81/129, 81/210, 76/286, 71/357, 67/424, 148/572 |
| 5 | `zh.md:405` | [V Make Me a Hanzi README, https://github.com/skishore/makem… | hold | Make Me a Hanzi README: etymology field with pictophonetic phonetic/semantic/hint |
| 7 | `zh.md:795` | [V GF 0025-2021 scanned PDF, www.moe.gov.cn/jyb_xwfb/gzdt_gz… | hold | GF table: 音节 1110 total |
| 11 | `notes/zh.md:152` | [V Make Me a Hanzi README, https://github.com/skishore/makem… | hold | README: decomposition field |
| 15 | `notes/zh.md:998` | [V Make Me a Hanzi README, https://github.com/skishore/makem… | hold | as [5] |
