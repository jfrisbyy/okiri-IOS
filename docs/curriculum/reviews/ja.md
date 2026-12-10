```gate
language: ja
reviewer_a: workflow reviewA:ja 2026-12-09 (linguistic accuracy)
reviewer_b: workflow reviewB:ja 2026-12-09 (pedagogy and completeness)
independent: yes
resolver: workflow resolver:ja 2026-12-09; migrated to STANDARD.md §2.6 by the session 8 migration agent 2026-12-09
reviewer_c: workflow post-migration check:ja 2026-12-09 (linguistic accuracy and evidence honesty, migration additions only; 8 findings, 8 applied, 0 owner)
findings_a: 14
findings_b: 11
applied: 22
rejected: 0
owner: 3
open: 0
evidence_pass: 2026-12-09
evidence_sources_fetched: 9
evidence_sources_unreachable: 2
evidence_tags_upgraded: 4
evidence_claims_corrected: 0
q2_check: 5 sampled, 0 errors, upgrades stand
```

# Japanese (ja): reviews and disagreement log

**Status:** resolver's file, session 8 (languages B), 9 December 2026, migrated the same day to
the shared standard (`docs/languages/STANDARD.md` §2.6). Files reviewed and resolved:
`docs/curriculum/ja.md` (the map: 259 concepts as reviewed, 267 after the resolver) and the
interim `docs/curriculum/notes/ja.md` (259 blocks, then 267), whose pronunciation and frequency
sections are now `docs/curriculum/phonology/ja.md` and `docs/curriculum/frequency/ja.md`.
Changes made after the reviews are listed at the end ("Post-review changes (migration)").

**Who reviewed.** Both reviewers and the resolver were AI. Reviewer A (linguistic accuracy) and
reviewer B (learning design and evidence) worked independently and did not see each other's
findings. **No native speaker of Japanese and no Japanese-language teacher checked the author's
work, the reviews or the resolution, and none is promised.** Every Japanese form in the files is
still [I] unless a [V] or [V computed] tag says otherwise. Where the AI passes could not settle a
point, it is logged below with status `owner` (an owner decision or a later check is needed) and
added to the map's "Judgement calls to verify" (calls 10 and 13–24), not hidden.

**What each pass opened.** Reviewer A's reference inventories (JLPT N5–N1 conventional grammar
lists, JF Standard and *Marugoto* A1–B1, Makino and Tsutsui DBJG, the Agency for Cultural
Affairs 敬語の指針 (2007), Vance 2008) are [I]; it opened the jlpt.jp CEFR page, which served a
maintenance notice only [V: failure only]. Reviewer B re-opened the wordfreq README, LICENSE.txt
and NOTICE.md, the FrequencyWords 2016 and 2018 Japanese paths, the Tatoeba, UniDic,
SudachiDict and UD_Japanese-GSD pages [V], and recomputed the wordfreq coverage [V computed]. The
resolver re-read the wordfreq README sections and jlpt.jp (maintenance again) and reproduced
reviewer B's coverage figures [V computed]. No reference grammar was opened in any pass.

**Severity and outcome mapping.** The interim review used `major` and `minor`; no finding was a
`blocker`, and the interim verdict was PASS WITH OPEN ITEMS, so no blocker had to be resolved in
the migration. Outcomes: `applied` (the interim "accepted", 22 findings); `owner` for the three
interim "partly" decisions whose remaining part needs an owner decision or a later check (A14,
B1, B4; each has a log row). No finding was rejected.

---

## Reviewer A (linguistic accuracy)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | map | `koto-ni-naru-suru`, `aspect-tokoro`, `uchi-ni-while`, `zu-ni-and-written-negatives` (B2 rows) | major | These are N4–N3 patterns with DBJG Basic entries, placed at B2 with "DBJG Intermediate" sources; a learner reaches B1 unable to say "I decided to" or "I just did". | applied |
| A2 | map, notes | A1–B1; notes `te-miru-try` | major | Missing high-frequency A1–A2 patterns: -てから, -ようとする (cited by the notes but no concept), ごろ and ぐらい/くらい, ずつ, 〜目/〜番目, counters beyond the A1 set (冊, 台, 匹, 頭, 羽, 着, 足, 件), まま. | applied |
| A3 | map | B1–C1 grammar; `advanced-formal-patterns` | major | Grammar thin from B2 up (C1 has 2 grammar concepts, C2 has 1); missing N3–N2 evaluative and risk patterns (おかげで/せいで, に違いない/はずがない, とは限らない, わりに, 一方だ, かねない/おそれがある, ばかりか/だけでなく); `advanced-formal-patterns` names only four forms. | applied |
| A4 | map, notes | `keigo-forms`, `business-keigo`, `o-go-beautifying-prefix`, `politeness-levels-overview` | minor | Keigo descriptions lump the 2007 five-way classes: 参る and 申す are 謙譲語II (丁重語), listener-directed; 伺う, 拝見する, お〜する are 謙譲語I. お名前 and ご住所 for the addressee's things are 尊敬語, not 美化語. Notes call 参ります simply "humble". | applied |
| A5 | notes | `copula-desu`, `existence-aru-iru` | minor | "です for location" listed as an error, but X は [place] です is correct and common; the errors are です for existence and after a に phrase. | applied |
| A6 | map, notes | contrast notes (en); `japanese-r-flap` | minor | The en note calls the flap "new"; North American English has the same tap for t/d between vowels (butter, ladder), the standard teaching hook. | applied |
| A7 | notes | §3 (now `phonology/ja.md`); `tsu-fu-and-palatal-consonants` | minor | pt-BR lists ち as hard; Brazilian [tʃi] is close to [tɕi] (positive transfer). Real risks: ティ/ディ palatalised, final e raised to i, epenthetic i. | applied |
| A8 | map, notes | `moraic-n` | minor | `moraic-n` omits [n] before t, d, n, r, z and the utterance-final uvular [ɴ]. | applied |
| A9 | notes | §3, §1 P1 | minor | No concept for the voiced/voiceless contrast (か/が etc.), which §3 names as hardest for zh-Hans; affricated ざ and nasal が appear only in prose. | applied |
| A10 | map, notes | `object-particle-o` | minor | を for the route and for the place left (出る, 降りる, 卒業する) is missing; a classic から/を error at A1–A2. | applied |
| A11 | map, notes | `renyou-chuushi-written-linking` | minor | Omits the i-adjective -く、 suspended form. | applied |
| A12 | map | `script-historical-orthography` source cell | minor | Dated pre-1946 but sourced to the 1986 notice; the 1946 現代かなづかい and the 1946/1949 当用漢字 notices did the change. | applied |
| A13 | map | A1–B2 example cells | minor | Invented clauses remain in example cells (昨日買った本, 安いし近いし, 読むのが好き, 寒くなった, 寝る前に, 食べた後で, 環境について); fixed service phrases and the proverb are acceptable if tagged as citations. | applied |
| A14 | map | Reference descriptions (JLPT) | minor | The claim that the JLPT "does not claim CEFR equivalence" may be out of date; JEES/the Japan Foundation may have published CEFR reference levels [I, uncertain]; jlpt.jp was in maintenance. | owner |

Reviewer A's overall view (interim): forms, conjugations, kana inventories, counter readings,
pitch pattern names, orthographic norms and dialect markers are correct; no wrong form at blocker
level. Verdict from accuracy: PASS WITH OPEN ITEMS once A1–A3 are resolved.

## Reviewer B (pedagogy and completeness)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| B1 | map, notes | `script-historical-orthography` (C1); notes P5/S1 | major | The new C1 id has the `script-` prefix, which the engine uses to identify script-track concepts (`non-latin-foundation.md` §2.1), so it would get script cards; the foundation's ja count (18, A1–A2 only) becomes wrong. Proposes renaming it (no content uses it yet) or logging an engine exclusion. | owner |
| B2 | notes | §2, all blocks | major | Mastery notes cover only the lesson path; D6 requires both paths to level a learner up, and no block says which feed items prove it or that the feed cannot (long writing tasks, recognition-only, pronunciation). | applied |
| B3 | notes, map | `omission-and-particle-dropping`, `keigo-forms`, `compound-verbs`, `jibun-reflexive`, `te-iru`, `spoken-contractions`, `deshou-probability`, `imperative-and-prohibitive-forms`; map grading note 1 | major | Seven counted grammar concepts have recognition-only mastery but are not on the exemption list (plus `imperative-and-prohibitive-forms`, already flagged). | applied |
| B4 | notes | §2 mastery lines | major | Many mastery statements cannot be scored ("natural flow", "fine shading", "smooth repair", "de-escalates", "correct choice" with no threshold, "natural phrasing in recording", which the transcript cannot judge); thresholds vary with no rationale; `everyday-vocab` has no mastery line. | owner |
| B5 | notes | §4.1, §4.6, §6 (now `frequency/ja.md`) | major | Licence quote correct, but making wordfreq primary contradicts `vocabulary-frequency-plan.md` §1.3 item 6 ("Do not use wordfreq") and `languages/ja.md` §2.1 (pool primary, wordfreq a server-side cross-check) without saying so; the planned in-app table goes against the README's CSV answer, which the notes misreport; NOTICE.md's naming rule is missing. | applied |
| B6 | map | implementation list, `cando.c2.grammar` | major | `cando.c2.grammar` is served only by `classical-japanese-recognition`, which is recognition-only and still needs an exemption. | applied |
| B7 | map | A1 prerequisites | major | No A1 grammar, vocabulary or register concept depends on any kana concept, although romaji is allowed only inside the script track; `kanji-set-a1` does not depend on `script-furigana-reading`. | applied |
| B8 | notes | §4.1 coverage figures | minor | The [V computed] coverage figures (70.6% and 77.0%) do not reproduce; reviewer B got 72.0% and 78.4% of raw mass (72.7% and 79.2% normalised). | applied |
| B9 | notes | §4.1 FrequencyWords | minor | FrequencyWords' 2018 Japanese path is 404, but the 2016 file loads; its top entries are kana fragments, a better reason for rejecting it. | applied |
| B10 | map, notes | example cells; `facilitating-a-discussion`, `checking-understanding`, `time-clauses-toki-mae-ato` | minor | Composed utterances remain: 休ませてください, 九時から五時まで, 読むのが好き, 買いに行く (map); どう思われますか, いかがでしょうか, 〜って何ですか (notes). | applied |
| B11 | notes | §1 R4, §5 | minor | R4 is met only at C1, although B1 media (anime, dramas) are full of お前, てめえ and plain imperatives; §5.3 misses the stale count in `non-latin-foundation.md`. | applied |

Reviewer B confirmed as sound (interim): `validate.py` passed (259; 76/60/49/34/24/16); the 239
earlier concepts unchanged; 259 blocks matching ids, levels and categories in map order; all 103
shared ids present at default levels; the wordfreq licence quote, Japanese source row and
share-alike reasoning; the Tatoeba, UniDic, SudachiDict and UD_Japanese-GSD pages.

## Disagreement log

Every point where the reviewers' findings overlapped or interacted, every finding the resolver
did not take exactly as proposed, and every item the interim file left open. The two reviewers
did not contradict each other. Status `owner` rows are also judgement calls in the map (the
call number is given).

| # | topic | reviewer A | reviewer B | resolution | reason | status |
|---|---|---|---|---|---|---|
| D1 | Invented clauses (A13, B10) | Keep attested service phrases and the proverb as tagged citations; replace composed clauses | The same service formulae are "defensible as citation forms"; replace composed utterances | Both lists applied; citations kept and marked "cited whole" | No conflict | resolved |
| D2 | `script-historical-orthography` id (B1) | No finding | Rename now (no content uses it), or log an engine exclusion | Id kept (this pass forbids renaming); the exclusion is logged for the `non-latin-foundation.md` owner | Settled by the foundation owner limiting the prefix rule to A1–A2 ids or listing this id, or by the owner allowing a rename before content exists (map call 13) | owner |
| D3 | Level of `additive-dake-de-naku` (A3) | B2 for the additive pattern | No finding | Placed at B1: spoken だけじゃなく is everyday and N3-level [I]; ばかりか stays recognition only inside the concept | Settled by the JF Standard or *Marugoto* B1 grammar inventory, which no pass opened (map call 14) | owner |
| D4 | Where ごろ and まま go (A2) | ごろ in `time-clauses-toki-mae-ato` (A2); まま as a new B1 concept or folded into `te-oku-te-aru` | No finding | ごろ joins ぐらい in `counters-and-numbers` (A1: telling the time is an A1 can-do, ごろ is N5 [I]); まま folded into `te-oku-te-aru` | *(judgement)*; a separate まま concept can be added later if items show the need | resolved |
| D5 | Splitting `zu-ni-and-written-negatives` (A1) | Split: spoken ないで/ずに to B1, written ず/ぬ kept at B2 for recognition | No finding | An id cannot be split: the id moved to B1 (spoken forms) and the written forms joined `renyou-chuushi-written-linking` (B2) | Same effect as the split without a new id; the display name is kept | resolved |
| D6 | Bespoke mastery per block (B4) | No finding | Item type, count, threshold, day spread and scorer in every mastery line | Eight evidence profiles with defaults and scorers; about 30 vague lines rewritten; block-level counts where given | Every entry is scorable through its profile; whether the owner wants bespoke thresholds for every concept is open (map call 15) | owner |
| D7 | wordfreq as the interim source (B5) | No finding | Follow the brief and the plan: pool primary, wordfreq a server-side check; the plan says do not use it | Pool primary as the brief says; wordfreq an interim server-side bootstrap until the pool reaches 5M characters, then a cross-check; no wordfreq-derived table ships | Still departs from the plan's "do not use"; owner accepts the bootstrap or chooses Tatoeba-only ranks until the pool is built (map call 16) | owner |
| D8 | JLPT and CEFR (A14) | The claim may be outdated [I, uncertain] | No finding | Hedged: the JLPT line says the question could not be checked and no placement relies on a JLPT-to-CEFR mapping | The resolver could not open jlpt.jp either; settled by reading the JLPT CEFR reference page once the site is back (map call 17) | owner |
| D9 | Level load (A1–A3 additions) | Additions at A2 and B1 | No finding | One concept added at A2; seven moved or added at B1 (49 to 56) | Settled by learner pacing data; candidates to move are in notes, Open questions item 2 (map call 18) | owner |
| D10 | Kana gating against sound-first (B7) | No finding | Prerequisites or a rendering rule | Both: prerequisites for grammar, greetings and `kanji-set-a1`; the romaji-line rule for vocabulary roots | Sound-first words are not blocked; `validate.py` passes with the new edges | resolved |
| D11 | Feed cannot prove long-writing concepts (B2 residue, interim O2) | No finding | Both paths must be able to prove a concept | Applied in the notes (each entry says so); the gap is outside the documents | The owner accepts lesson-only proof for `written-cohesion`, `structuring-an-argument`, `professional-writing-register`, `synthesis-of-sources`, `genre-conventions` and the email half of `business-keigo`, or a feed writing task is built (map call 19) | owner |
| D12 | Index counts (interim O4) | No finding | No finding (resolver's own check) | `docs/curriculum/README.md` still lists ja at 239; outside this session's files | Owner of the index updates it to 267 (77/61/56/33/24/16), 228 for level-up (map call 20) | owner |
| D13 | Recognition-only exemption (B3, B6; interim O5) | No finding | Exemption list should stay short | Seven concepts made productive; `headline-grammar-recognition` and `classical-japanese-recognition` remain recognition only | The owner confirms the exemption for these two (map call 21) | owner |
| D14 | Sources never checked (interim O8) | Reference inventories [I] | Leipzig blocked; BCCWJ restricted | Not used; logged | A person opens Leipzig's terms page; NINJAL is asked about BCCWJ; pitch-accent data stay "predicted" (map call 22) | owner |
| D15 | Gendered-speech framing (interim O9) | No objection | No objection | Kept as "choices, not rules" in `first-person-and-speech-styles` and `casual-sentence-particles` | No Japanese speaker has read it (map call 10) | owner |
| D16 | No native review (interim O11) | Forms correct at blocker level, from knowledge [I] | Evidence tags honest | Every Japanese form stays [I] | The keigo classes, counter sound changes, re-levelled placements and the eight resolver additions need a reference check before content is authored (map call 23) | owner |
| D17 | Migration to STANDARD.md (interim O10) | — | — | Done on 9 Dec 2026: five files, gate blocks, coverage block, standard tables | This pass; the suite reports C1–C6 | resolved |
| D18 | Migration choices nobody reviewed | — | — | The coverage block's domain choices, the phonology file's IPA tables and minimal pairs, and the frequency version pin are new (post-review changes below); checked by reviewer C after the migration (section at the end), 8 fixes applied | Done by a third independent AI pass on 9 Dec 2026; no new owner item (map call 24, marked resolved) | resolved |

**Counts:** 25 findings (A 14, B 11; 10 major, 15 minor, no blocker): 22 applied, 3 owner (A14,
B1, B4), 0 rejected. Disagreement log: 18 rows, 6 resolved, 12 owner, 0 open (D18 resolved by the post-migration check, reviewer C).

---

## Resolution detail (resolver, 9 Dec 2026)

The interim resolution table, unchanged. "accepted" is `applied` above; "partly" is `owner` with a log row.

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

## Post-review changes (migration)

Made at the migration to `docs/languages/STANDARD.md` on 9 December 2026 by the session 8
migration agent. **Neither reviewer saw these.** The interim verdict was PASS WITH OPEN ITEMS
with no blocker, so no blocker had to be resolved; nothing below reverses a reviewed decision.
No concept was added, renamed, removed or re-levelled: every universal domain of STANDARD §3.3
already had a concept or a true `n/a`.

1. **Map: `## Completeness checklist`** with the ```` ```coverage ```` block before the
   implementation list: one row for each of the 65 domains; one `n/a` (`g-future-simple`: no
   future tense distinct from the non-past); one `late:` row (`g-reflexive-middle`: 自分 and the
   transitive/intransitive pairs at B1); domains Japanese realises differently are mapped to the
   concepts that do the work, with the difference stated (articles, case by particles, no
   subjunctive, no pluperfect, no future perfect, no tense agreement); no `shared:` rows (all 103
   shared ids are in the map); seven `specific` rows for the 38 concepts no domain names. The
   interim completeness tables (G1–G30, P/V/R/S, the Japanese-specific list) moved under it.
   Judgement calls 13–24 added (the former open items and this migration). A migration paragraph
   added to the map header; pointers to `phonology/ja.md` and `frequency/ja.md` added.
2. **Notes reformatted to the five standard fields** (`notes/ja.md`). Existing text was moved,
   not reworded: Form → Form; Meaning and use → Use; Typical errors → Pitfalls; Teach and test
   plus the Evidence line → Teach and prove. New: every **Sources** line (the map row's source
   cell with its tags, plus "[I]" for the entry itself); section references renamed (the old
   "§2 preamble" is Conventions, §5 is Open questions). The open questions were kept with their
   numbers.
3. **Phonology file** (`phonology/ja.md`, from interim notes §3 and the 39 pronunciation blocks).
   New: IPA vowel and consonant tables checked against Wikipedia, "Japanese phonology", read
   today, which adapts them from Okada (1999) in the *Handbook of the IPA*, with Vance (2008) and
   Labrune (2012) [V, secondary; the primaries were not opened]; the Varieties section; a
   **Minimal pairs** line for every pronunciation concept (single words or labels; the length,
   gemination and pitch pairs from the same page [V, secondary], the rest [I]); three new [I]
   speech-technology lines (numbers and counters, loanwords and abbreviations, TTS accent), each
   "not measured". **One correction of emphasis found:** the source says utterance-final ん is
   only traditionally described as uvular [ɴ] and varies in instrumental studies; the inventory
   now says so (the `moraic-n` entry keeps the reviewed wording).
4. **Frequency file** (`frequency/ja.md`, from interim notes §4). The CC BY-SA 4.0 legal code,
   the wordfreq README and NOTICE.md were read again today [V]. The interim primary for today's
   build (wordfreq, data CC-BY-SA-4.0) passes the licence rule and stays the gate's primary; the
   caption pool remains the long-term primary as the brief says. New: the version pin (wordfreq
   3.1.1 `large_ja.msgpack.gz` sha256) and coverage at all six band ends [V computed]; band edges
   1,000 / 2,000 / 3,500 / 6,000 / 10,000 / 15,000 (the map's targets, not the D5 defaults)
   *(judgement)*; the per-level band mapping of the vocabulary concepts [I].
5. **This file** rewritten to the standard tables: every finding kept with its severity;
   outcomes mapped (accepted → applied; partly → owner with a log row); every former open item
   (O1–O11) made an `owner` row or, for the migration itself, a `resolved` row.

## Interim verdict (before the migration)

Kept as written by the resolver. After the migration every open item below is an `owner` row in the
disagreement log (O1 = D2, O2 = D11, O3 = D7, O4 = D12, O5 = D13, O6 = D3, D8 and D9, O7 = D6,
O8 = D14, O9 = D15, O11 = D16) and O10 is done (D17); the gate counts `open: 0`.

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

## Post-migration check (reviewer C)

**Who and what.** A third independent AI pass (workflow post-migration check, 9 December 2026;
lens: linguistic accuracy and evidence honesty), given only STANDARD.md §2, the post-review
section above and the five ja files, never the reviewers' working context. Scope: only the
material the migration added (post-review changes 1–5). **AI only:** no native speaker,
phonetician or teacher checked this pass either; every Japanese form stays [I] unless tagged.

**What was checked, with no change needed.**
- **Coverage block** (map): all 65 domain rows read against the concept levels in the
  implementation list; levels quoted in the notes (A1/A2/B1/B2/C1/C2) match the concept rows, the
  `late:` row (`g-reflexive-middle`, B1) and the one `n/a` (`g-future-simple`) are sound
  *(judgement)*. Two rows over-claimed (findings 1–2). No concept was added at the migration, so
  no new prerequisite or notes entry needed checking.
- **Notes** (`notes/ja.md`): a script compared every Form/Use/Pitfalls/Teach-and-prove sentence
  with the interim file (commit 27a7682): apart from section-reference renames and the
  "Evidence profile X (Conventions)" pointers, the only new field text is the `everyday-vocab`
  Form line, which is correct. The 267 new **Sources** lines were compared with the map's source
  cells by script: all 267 match, tags carried over unchanged [V computed]. Spot-checked for
  accuracy (moved text, mostly grammar, 49 entries): `sov-predicate-final`, `copula-desu`,
  `topic-particle-wa`, `subject-particle-ga`, `object-particle-o`, `particles-ni-e`, `particle-de`,
  `particle-no`, `particles-to-mo`, `particles-kara-made`, `question-particle-ka`,
  `question-words-ja`, `ko-so-a-do`, `masu-form-present`, `masu-past-and-negative`,
  `i-adjectives`, `na-adjectives`, `existence-aru-iru`, `tai-want-to`, `counters-and-numbers`,
  `verb-groups-dictionary-form`, `te-form`, `te-iru`, `plain-forms`, `potential-form`,
  `kara-node-reason`, `conditionals-tara-to`, `experience-ta-koto-ga-aru`,
  `time-clauses-toki-mae-ato`, `to-omou-thinking`, `feelings-vocab`, `conditionals-ba-nara`,
  `passive-form`, `causative-form`, `te-shimau`, `te-oku-te-aru`, `evidentials-sou-rashii-mitai`,
  `keigo-forms`, `jibun-reflexive`, `imperative-and-prohibitive-forms`, `koto-ni-naru-suru`,
  `zu-ni-and-written-negatives`, `you-to-suru-attempt`, `okage-sei-cause`,
  `additive-dake-de-naku`, `causative-passive`, `certainty-ni-chigainai`, `risk-kanenai-osore`,
  `moraic-n`. No invented Japanese sentence was found; the forms are labels or single words. Two
  pitfall lines and one form line corrected (findings 3, 6, 7).
- **Phonology** (`phonology/ja.md`): the Wikipedia page "Japanese phonology" was re-read today
  (raw wikitext, 9 Dec 2026) [V, secondary]. The vowel and consonant tables, the allophone rules
  (ひ [ç], ふ [ɸ], し/じ/ち, つ [ts]), the lateral variants of /r/, the aspiration note, the
  consonant counts (Smith 12, Okada 16, Vance 21) and the utterance-final ん note match it. Every
  minimal pair tagged [V, secondary] is on that page with the stated reading: 伯母さん/お祖母さん,
  怪訝/軽減, 蛭/ヒール, 都会/倒壊 (length); 垢/悪化, 異才/一歳, 幸/察知 (gemination); 箸が/橋が/端が
  (pitch). The [I] pairs are real words and true contrasts as stated [I]: 病院/美容院 (small
  against full-size よ), ビル/ビール, 天気/電気 and 金/銀 (voicing), 雨/飴 (head-high against flat),
  単位/谷 and 禁煙/記念 (ん + vowel against the な row), いっぽん/にほん/さんぼん and
  いっぷん/にふん/さんぷん, けふ/きょう. Pairs that are not sound contrasts are already labelled as
  such. No pair needed replacing.
- **Frequency** (`frequency/ja.md`): the primary did not change in substance (the caption pool is
  still the long-term primary; the gate names wordfreq as today's interim bootstrap, as the
  interim plan did; call 16 still covers the deviation). Re-checked today with curl: the
  `licence_url` (CC BY-SA 4.0 legal code, HTTP 200) grants "reproduce and Share the Licensed
  Material, in whole or in part; and produce, reproduce, and Share Adapted Material" and has no
  NonCommercial or NoDerivatives term, so `commercial_use: yes` and `share_alike: yes` are
  accurate [V]; the wordfreq README (licence section, "unlikely to be updated again", the CSV
  answer, the Japanese source row: Wikipedia, subtitles, web, Twitter, Reddit) and NOTICE.md
  (Robyn Speer naming rule) read as quoted [V]. The version pin was reproduced from the installed
  wordfreq 3.1.1: sha256 `e6ab743b…ef26d8`, 1,217,884 bytes, 214,960 forms, total 0.990, and the
  coverage at all six band ends (72.0 / 78.4 / 83.4 / 87.9 / 91.5 / 93.8%) [V computed]. No change.

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| C1 | `ja.md` | coverage `g-core-irregular-verbs` | minor | "Only する and 来る are irregular" over-claims: 行く has an irregular te/ta form (行って) and ある an irregular plain negative (ない) [I]. Reworded: the two fully irregular verbs, with the single irregular forms named | applied |
| C2 | `ja.md` | coverage `g-object-reference` | minor | "No object pronouns in normal use" is false: demonstrative and personal pronouns take を like any noun (それを) [I]; what Japanese lacks is object agreement and separate object forms. Reworded | applied |
| C3 | `notes/ja.md`, `phonology/ja.md` | `moraic-n` (Form; Target) | minor | "uvular [ɴ] at the end of an utterance (the most frequent position)" is unsupported and contradicts the migration's own Inventory correction (traditional description; instrumental studies find the place variable [V, secondary]). Both lines now say so; the reviewed map row (which says uvular without the frequency claim) is unchanged | applied |
| C4 | `phonology/ja.md` | Inventory, /u/ | minor | The source page cites a contrary study (Nogita and Yamane 2019: slight protrusion, fronted [ʉ]); the line stated only the compressed-lips view. Added with its tag | applied |
| C5 | `phonology/ja.md` | Inventory, hard contrasts | minor | Duplicated heading line before the table removed | applied |
| C6 | `notes/ja.md` | `particle-de` (Pitfalls) | minor | "es and pt-BR map both to *en*": the Portuguese preposition is *em*. Corrected | applied |
| C7 | `notes/ja.md` | `particles-to-mo` (Pitfalls) | minor | をも was listed as a wrong stacking like はも; をも exists as a literary emphatic [I]. The error is now をも produced in speech | applied |
| C8 | `reviews/ja.md`, `ja.md` | log D18, judgement call 24 | minor | The check D18 asked for is done: D18 is `resolved`, call 24 marked resolved, log counts updated (6 resolved, 12 owner) | applied |

**Counts (reviewer C):** 8 findings (0 blocker, 0 major, 8 minor): 8 applied, 0 owner, 0
rejected. The gate block's `findings_a`, `findings_b`, `applied`, `rejected` and `owner` keep
counting the two original reviews; `open` stays 0. No id was renamed, removed or re-levelled; no
target-language sentence was added.

## Evidence pass (sources fetched)

| # | source | URL | result | claims checked | upgraded | corrected |
|---|---|---|---|---|---|---|
| 1 | Okada 1991, "Japanese", Illustrations of the IPA, JIPA 21(2) 94–96 | https://doi.org/10.1017/S002510030000445X (PDF: https://www.cambridge.org/core/services/aop-cambridge-core/content/view/EF0E01DD40A1B2779F3ADFF96B5D97E3/S002510030000445Xa.pdf/japanese.pdf) | fetched 2026-12-09 (3-page PDF, text extracted) | five vowels, compressed /u/, vowel length, /ɡ/ as [ŋ], /N/ allophones, aspiration, devoicing, pitch-accent description | 4 | 0 |
| 2 | Wikipedia, Japanese phonology | https://en.wikipedia.org/wiki/Japanese_phonology | fetched 2026-12-09 (first 100,000 of 135,122 characters, plus the devoicing/pitch passage after it) | consonant and vowel tables, Smith/Okada/Vance counts, /N/, /Q/, aspiration, devoicing, /h/ /t/ /s/ allophones, centralisation | 0 (existing [V, secondary] confirmed) | 0 |
| 3 | Jōyō kanji table (Cabinet notice, 30 Nov 2010) | https://www.bunka.go.jp/kokugo_nihongo/sisaku/joho/joho/kijun/naikaku/kanji/ and https://www.bunka.go.jp/kokugo_nihongo/sisaku/joho/joho/kijun/naikaku/pdf/joyokanjihyo_20101130.pdf | fetched 2026-12-09 | notice date; 2,136 characters ("字種 2136 字" in the PDF front matter) | 0 (secondary tag replaced by the primary) | 0 |
| 4 | JF Standard site | https://www.jfstandard.jpf.go.jp/ (redirects to http://www.jfstandard.jpf.go.jp/top/ja/render.do) | fetched 2026-12-09 | CEFR as basis, Minna no Can-do site; levels A1–C2 and Marugoto not listed on the page | 0 (existing [V] confirmed) | 0 |
| 5 | wordfreq README | https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md | fetched 2026-12-09 (also curl) | licence section, "snapshot ... through about 2021 ... unlikely to be updated again", CSV answer, ja row (Large, WP, Subs, Web, Twitter, Reddit) | 0 (existing [V] confirmed) | 0 |
| 6 | wordfreq NOTICE.md | https://raw.githubusercontent.com/rspeer/wordfreq/master/NOTICE.md | fetched 2026-12-09 | credit naming, "serious violation" | 0 (confirmed) | 0 |
| 7 | BCCWJ frequency list | https://clrd.ninjal.ac.jp/bccwj/freq-list.html | fetched 2026-12-09 | free for research and education; commercial use not stated on the page; Version 1.0, marked obsolete | 0 (confirmed) | 0 |
| 8 | Tatoeba terms of use | https://tatoeba.org/en/terms_of_use | fetched 2026-12-09 | CC BY 2.0 FR default, CC0 rule, "not generally opposed to ... commercial purposes" | 0 (confirmed) | 0 |
| 9 | NINJAL UniDic commercial use | https://clrd.ninjal.ac.jp/unidic/commerce_use.html | fetched 2026-12-09 | GPL 2.0 / LGPL 2.1 / modified BSD triple licence, commercial use free | 0 (confirmed) | 0 |
| 10 | JLPT CEFR reference page (English) | https://www.jlpt.jp/e/about/cefr_reference.html | unreachable: HTTP 302 to a maintenance page | JLPT/CEFR claim (map call 17) | 0 | 0 |
| 11 | JLPT CEFR reference page (Japanese) | https://www.jlpt.jp/about/cefr_reference.html | unreachable: HTTP 302 to https://www.jlpt.jp/maintenance.html | same | 0 | 0 |

Not fetched: the CC BY-SA 4.0 legal code (the `licence_checked` date stays as recorded by the
migration, which read it with curl); Okada 1999, Vance 2008, Labrune 2012 (print); Leipzig and the
Reference Framework PDF (earlier failures, not retried). The brief named Okada 1991; the
phonology gate cited Okada 1999 through Wikipedia, so both now appear.

| # | file | concept or section | before | after | source |
|---|---|---|---|---|---|
| 1 | phonology/ja.md | Inventory, /ɡ/ | "[ŋ] word-internally is older Tokyo usage ... [I]" | "[ŋ] medially except among younger speakers, who often use [ɣ] between vowels" [V Okada 1991] | Okada 1991 p. 95 |
| 2 | phonology/ja.md | Prosody, pitch accent | first two morae differ, lexical fall, flat words have no fall (untagged [I]) | tagged [V Okada 1991]; "four patterns" stays [I] | Okada 1991 pp. 95–96 |

No claim was contradicted by a fetched source. Rows 1–2 are upgrades with a refined wording, not
corrections. Two additions of nuance, not tag changes: Okada 1991 says /p t ts k/ are "weakly if
ever aspirated" (Wikipedia: "slightly aspirated"), recorded beside the existing tag; and devoicing
does not occur in accented or lengthened syllables, final unaccented /su/ often reduces to [s].
The JLPT hedge (log D8) stays open to the owner because jlpt.jp was in maintenance again.

## Q2 spot-check (Fable 5.1, 2026-12-09)

**Q2: 5 sampled, 0 errors, upgrades stand.** Claims upgraded by the evidence pass were listed by diff of the four content files between `d0240afd` and the branch head (13 new `[V]`/`[V-att]` tags, duplicates on one line counted separately); sample = `random.Random("Q2-ja-2026-12-09").sample`, at least 10 % and at least 5. Each cited source was re-fetched by the checker itself with curl (WebFetch was not available in the session); PDFs were read with pdftotext or rendered to images; Wikipedia pages as raw wikitext. Error = the fetched text does not state the tagged claim or the cited section. Gate: at most 5 % errors.

| # | file:line | tag (short) | result | what the source says |
|---|---|---|---|---|
| 1 | `ja.md:1035` | [V]… | hold | bunka.go.jp PDF: '字種 2136 字' |
| 2 | `phonology/ja.md:4` | [V Okada 1991 JIPA Japanese, doi.org/10.1017/S00251003000044… | hold | Okada 1991 PDF reachable (JIPA 21(2)) |
| 4 | `phonology/ja.md:59` | [V Okada 1991 JIPA Japanese, doi.org/10.1017/S00251003000044… | hold | Okada 1991 PDF: '/p, t, ts, k/ are weakly if ever aspirated' |
| 7 | `phonology/ja.md:110` | [V Okada 1991 JIPA Japanese, doi.org/10.1017/S00251003000044… | hold | Okada 1991 PDF: two pitch levels; accented mora high, following moras low; unaccented word begins low and continues high from the second mora |
| 12 | `phonology/ja.md:467` | [V, secondary]… | hold | page reachable |
