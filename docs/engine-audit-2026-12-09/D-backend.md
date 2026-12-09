# D — Backend learning-engine accuracy audit (feed / lessons / lexicon / enrich)

Repo: branch `claude/p24-engine`. Read-only on the repo; nothing in it was edited.
Paths below are relative to `backend/supabase/functions/` unless they start with `backend/` or `ios/`.

**How the findings were checked.** Every CONFIRMED finding was run with Deno 2.1.4 (installed in the scratchpad),
importing the repo's own modules. The probe scripts are in `backend/tools/engine-eval/probes/`
(`p1_feed.ts`, `p2_lex.ts`, `p3_outlet.ts`, `p4_ctx.ts`, `p5_taste.ts`), and each finding quotes its probe output.
The existing suites `tests/feed_v2_select_test.ts` and `tests/lexicon_test.ts` pass (28/28). None of them tests
the defects below.

Severity: **High** means the learner gets wrong or missing learning content in normal use. **Medium** means it is
wrong in common situations. **Low** means an edge case, or a latent problem that is not live yet.

---

## D1 — High — CONFIRMED: the post-assembly merges cut the page's tail, which deletes news, official, discover, search and vocab items

**Evidence**
- `_shared/feed_v2_select.ts:593` fills sources in the order `[...POOL_SOURCES, "news"]`. News is therefore
  always last in `chosen`, and search and vocab come just before it.
- `_shared/feed_v2_select.ts:821-824` adds the discover quota to `interest`: "their slots fill here first, so a
  short discover shelf never shortens the page".
- `_shared/official_accounts.ts:235-236`:
  `const room = Math.max(0, req.limit - picked.length); const items = [...response.items.slice(0, room), ...picked];`
- `_shared/first_open.ts:226-227` does the same slice-the-tail step.
- `_shared/reverse.ts:291`: `const kept = response.items.slice(0, Math.max(0, req.limit - picked.length));`
- `feed/index.ts:111-115` applies them in this order: official, then discover, then reverse.

**Mechanism.** Each merge makes room by dropping the last items of the page. Those are the news items first,
then search and vocab, then whatever the previous merge just added. Discover takes its slot twice: once as extra
`interest` inside assembly, and again by displacing the tail.

**Failure scenario.** Probe p1 D: a French A1 request, limit 30, kinds short, clip and news.
- After assembly: `news:4, search:1, vocab:1`.
- After the official merge, the official item replaces one news item.
- After the discover merge, the discover item replaces the official item.
- After the reverse merge (6 slots at A1), the final page is
  `{"follows":9,"reverse":6,"interest":7,"adjacent":2,"trending":2,"fresh":2,"explore":2}`. That is **0 news,
  0 official, 0 discover, 0 search and 0 vocab**.
- At B1 the 4 news items fall to 2.

The vocab source is the one source that serves the learner's own learning lemmas, and it is always removed at
A1 and A2.

**Test coverage.** No test covers this. `first_open_test.ts:220` asserts that the discover piece lands at index
19 (the tail drop), and `feed_v2_select_test.ts:337` only asserts news ≤ quota.

**Golden expectation.**
- Input: the A1 fr request above, ample pool rows for every source, 12 versioned intl stories, 5 official rows,
  3 discover rows and 20 reverse rows.
- Expected final page: 30 items, with `news == plan.quotas.news` (4), official = 1, discover = 1, reverse = 6,
  vocab ≥ 1 and search ≥ 1.
- The room must come from the sources that over-filled (`interest`), not from the tail.

---

## D2 — High — CONFIRMED: œ and æ words never match the lexicon (OOV everywhere, null from the lexicon function, misspelt core-pack targets)

**Evidence**
- `ios/tools/build_frequency_resource.py:91-93` writes every form and lemma through
  `s.replace("’", "'").replace("œ", "oe").replace("Œ", "oe").replace("æ", "ae")`.
- `_shared/lexicon.ts:101-103` normalises the transcript side differently:
  `form.normalize("NFC").replace(/[’ʼ‘`´]/gu, "'").toLowerCase()`. There is no œ→oe fold here.

**Mechanism.** `lemma_forms.form` stores "coeur" while transcripts and articles say "cœur". The lookup misses, so
the token is OOV and is counted in band 8 and as rare.

**Failure scenario.** Probe p2 P1:
- `normaliseForm('cœur')` returns `cœur`.
- "Mon cœur bat pour ma sœur." gives OOV for both cœur and sœur.
- `answerForms(["cœur","coeur","Cœur"])` returns `[null, 2, null]`.

Consequences:
- Common A1 and A2 words count as rare: cœur, sœur, œuf, œil, bœuf, œuvre, vœu, nœud, manœuvre.
- Difficulty is overestimated, tap-to-learn returns no lemma, and the words never reach `lex.forms`.
- The core-words track takes `lemma` straight from `lemmas` (`_shared/lesson_runtime.ts:23-25`, then
  `core_packs.ts` `normalizeTarget(row.lemma)`), so the pack target is "coeur". `corePackProblems` either
  rejects a correct "cœur" entry or accepts the misspelling "coeur", which is then taught.

**Test coverage.** None. `lemmatise_test.ts` and `lexicon_test.ts` have no œ case.

**Golden expectation.**
- `normaliseForm("Cœur")` → `"coeur"` (or the loader stops folding; the two sides must agree).
- Profile of "Mon cœur." with lexicon rows `{mon, coeur}` → `stats.oov == 0`, `forms == {mon: id, coeur: id}`.
- `answerForms(["cœur"])` → the "coeur" lemma id.
- The core pack target for the lemma "coeur" is displayed and checked as "cœur". This needs a display form.

---

## D3 — Medium-High — CONFIRMED (code); impact depends on outlet names: the "never name the outlet" check rejects stories from outlets whose name is an everyday phrase

**Evidence**
- `_shared/rewrite_checks.ts:126-131`: a case-insensitive whole-phrase regex on the outlet name.
- It is used at serve time in `_shared/feed_v2_select.ts:732`, and at write time in `rewrite_checks.ts:116` and
  `headline_lines.ts:91`.
- The test pins lower-case matching: `tests/level_versions_test.ts:121` asserts
  `namesOutlet("selon  le monde,", "Le Monde")`.

**Failure scenario.** Probe p3:

| Text | Outlet | Result |
|---|---|---|
| "Tout le monde parle de ce match." | Le Monde | true |
| "L'équipe a gagné hier soir." | L'Équipe | true |
| "Le point important est simple." | Le Point | true |
| "Il a attendu 20 minutes." | 20 Minutes | true |
| "Le pays fête sa libération." | Libération | true |
| "L’équipe a gagné." (typographic apostrophe) | L'Équipe | **false** |

So stories from these major French outlets are rejected whenever the A1–B1 rewrite uses a very common phrase.
L'Équipe sports summaries almost always say "l'équipe", so they get rejected or their versions fail and are
re-queued for ever. The reverse is also true: a genuine "L’Équipe" mention with ’ gets through.

**Test coverage.** Only the "AP" and "le monde" positive cases are tested.

**Golden expectation.**
- `namesOutlet("Tout le monde est là.", "Le Monde")` → false.
- `namesOutlet("L'équipe a gagné.", "L'Équipe")` → false, because "l'équipe" is the common noun.
- `namesOutlet("Selon Le Monde, …", "Le Monde")` → true.
- `namesOutlet("L’Équipe rapporte", "L'Équipe")` → true. Apostrophes must be normalised on both sides, and the
  match must be case-sensitive (or use a stop-phrase list) for multi-word names that start with an article.

---

## D4 — Medium — CONFIRMED: a story that appears in two news buckets costs a news slot

**Evidence**
- `backend/migrations/0034_news_quality.sql:178-181`: `picked` is a `union all` of `b_country`, `b_interests`
  and `b_intl`, and the buckets overlap. A FR story is in `country`, and in `intl` when
  `cardinality(countries) <> 1`, or in `interests`.
- `_shared/feed_v2_select.ts:807-817` counts `served` per bucket before any dedupe.
- `assemble` (`:605`) then drops the duplicate id, and the slot is never refilled from the over-fetched rows.

**Failure scenario.** Probe p1 B: `newsSlots {intl:3, country:3}`, with story #1 ranked in both buckets.
`served news=5` against a quota of 6, even though more stories were available.

**Test coverage.** None.

**Golden expectation.**
- Input: rows `[S1/country, S2/country, S3/country, S1/intl, S4/intl, S5/intl, S6/intl]` and slots country 3,
  intl 3.
- Expected: 6 news items, S1 to S6, with each original id taken once.

---

## D5 — Medium — CONFIRMED: a news item that fails `newsItemV2` after assembly shortens the page

**Evidence**
- `_shared/feed_v2_select.ts:811` treats a row as servable when it has a headline and paragraphs.
- But `newsItemV2` (`:727-732`) can still return null after assembly, for a missing or non-https `url`, an empty
  outlet name, or an outlet named in the text (see D3).
- `buildResponse:830-833` then drops the item (`if (item) items.push(item)`), and nothing refills the slot.

**Failure scenario.** Probe p1 C: a news-only request with limit 20 and 32 stories, the first naming its outlet
and the second with no URL. **18 items are served instead of 20.**

**Golden expectation.** Same input → 20 news items, skipping the two unservable rows. Run the `newsItemV2`
validity check inside the servable filter.

---

## D6 — Medium — CONFIRMED: dislikes are not honoured in server-side nomination

**Evidence**
- `_shared/feed_v2_select.ts:451` expands each sampled node to all its descendants at the ancestor's affinity:
  `for (const id of keep(expandNodes(tree, [t.id]))) interest.set(id, …t.a)`. A descendant the request marks
  negative is still included.
- `:306-307`: `for (const t of req.topics) if (t.a >= min) pool.set(...)`, followed by
  `for (const p of req.profileTopics) if (p.w >= min && !pool.has(p.id)) pool.set(p.id, p.w)`. A negative
  session or long-term affinity does not stop a declared-interest weight.

**Failure scenario.** Probe p5:
- topics `[{football 1201, a: 0.9}, {club_football 12011, a: -1}]` → `plan.params.interest` contains
  `{id: 12011, a: 0.9}`.
- topics `[{1201, a: -0.9}]` with profileTopics `[{1201, w: 0.6}]` → `sampleTopics` returns `[{1201, 0.6}]`.

The `interest` source, the largest quota, then nominates the disliked subtree.

**Test coverage.** None. The "positive-only" test only checks the top-level `a`.

**Golden expectation.**
- First request above: `interest` contains no 12011.
- Second request: `sampleTopics` returns `[]`, because the request affinity (−0.9) overrides the profile weight.

---

## D7 — Medium — CONFIRMED: official items ignore blocked topics and blocked creators

**Evidence**
- `backend/migrations/0023_official_items.sql:105-150` (`official_candidates`) has no `blockedTopics` or
  `blockedCreators` clause.
- `_shared/official_accounts.ts:120-135` (`officialParams`) does not pass either.
- `withOfficialItems:216-233` has no block check. By contrast, `withReverseItems` checks blocked creators and
  discover passes `blockedTopics`.

**Failure scenario.** A learner blocks a sensitive topic, or the Okiri Sports channel id. An official item tagged
with that topic, or from that channel, is still served.

**Golden expectation.**
- Input: request `blocked {topics: [T], creators: [UCokiri…]}`; official rows with topics `[{id: T}]` or
  channel `UCokiri…`.
- Expected: `withOfficialItems` adds none of them. `officialParams` carries both lists, and the SQL filters them
  (topics expanded to descendants, as `planRequest` does).

---

## D8 — Medium — CONFIRMED: an object pronoun (le, la, les) is read as a determiner, so the verb after it is lemmatised as a noun

**Evidence**
- `_shared/lemmatise.ts:155-166` (`chooseReading`): after PRON, VERB or AUX readings are preferred.
- "le" has no VERB reading, so the top reading (DET) wins, and `previousPos` becomes DET (`:196`).
- The next token then prefers NOUN or ADJ (`config.ts` `nominalContextPos: ["DET"]`).

**Failure scenario.** Probe p4, with a lexicon where fait is VERB 0.9 / NOUN 0.1 and le is DET 0.8 / PRON 0.2:
- "On le fait." → `fait:5/NOUN`. It should be faire.
- "Je le porte." → `porte:8/NOUN` (the door) instead of porter.

Every subject + object-clitic + verb sentence ("je la vois", "on les aime", "il le dit") can get a wrong lemma.
That distorts lemma ids, the vocab source and tap-to-learn.

**Test coverage.** No. `lemmatise_test.ts:78` only tests "Pp zz" (pronoun followed directly by the word).

**Golden expectation.**
- "On le fait." → readings `[on/PRON, le/PRON, fait→faire/VERB]`.
- Rule: after a PRON, a token with a PRON reading at or above `preferenceMinShare` takes PRON, and the
  verbal-context preference carries over to the next token.

---

## D9 — Medium — CONFIRMED (active only while the legacy `word_frequency` list is loaded and `lexiconVersion` is null, which is the current config): the frequency-list rarity counts elided words, numbers and names as rare

**Evidence**
- `enrich/index.ts:113` sets `hasFrequencyList = !lex && …`. `config.ts:69` has `lexiconVersion: null`, so this
  is the active path.
- `enrich/index.ts:430-437` looks up `tokens(s.text)`.
- `_shared/difficulty.ts:42-47` `tokens` does not split elision, does not normalise ’ to ', and keeps digits.
- `:140-143`: `rank === undefined || rank > threshold` counts the token as rare.

**Failure scenario.** Probe p2 P4:
- `tokens("L’homme qu'il a vu, c'est 2024 !")` → `["l’homme","qu'il","a","vu","c'est","2024"]`.
- Every elided token, every number and every proper noun misses the list and counts as rare.
- 40 words of "L'homme qu'il a vu c'est bien.", with l', homme, qu', il, a, vu, c' and est all in the top 100,
  give `rareShare = 0.667` and band **B1**. Only "bien" is genuinely absent from that list.

So difficulty is biased upward for exactly the most French-looking speech.

**Test coverage.** No. `difficulty_test.ts:64` uses only plain tokens.

**Golden expectation.**
- With ranks for {le, l', homme, que, qu', il, a, vu, ce, c', est, bien}, the same transcript gives
  `rareShare == 0`.
- Numbers and capitalised names are excluded from the denominator, as `rareShareOf` already does on the lexicon
  path (`lemmatise.ts:355-363`).

---

## D10 — Medium — CONFIRMED: lesson comprehensibility ignores out-of-lexicon tokens, so coverage is overestimated

**Evidence**
- `_shared/lesson_runtime.ts:47-60` (`bandProfiler`) builds `bandCounts` from the wire `lex.bands` and
  `lex.counts`. Those are the kept lemmas only.
- `profileOfResolved` (`lemmatise.ts:259`) counts OOV tokens in `stats.oov` but never in `counts`.
- `expectedCoverage` (`lesson_fit.ts:101-112`) therefore never sees the unknown words.
- The video side keeps OOV in band 8 (`freq_profile`, `lemmatise.ts:303`), so the two disagree.

**Failure scenario.** An item has 8 band-1 tokens and 2 OOV tokens, and the learner's `coverageByBand` is
`[1,0,0,0,0,0,0,0]`.
- True coverage is 0.8, which gives a comprehensibility term of 0.
- The computed coverage is 1.0, which gives a term of 1.
- So a 0.15-weight term flips, and items full of unknown words are reused as "comprehensible".

**Golden expectation.** For the same input, `bandProfiler` returns `[8,0,0,0,0,0,0,2]` (OOV in band 8), and
`expectedCoverage` returns 0.8.

---

## D11 — Medium (latent until a second language is configured) — CONFIRMED: enrich's queue and promotions are not language-scoped

**Evidence**
- `backend/migrations/0031_source_pages.sql:85-104`: `enrich_queue(p_limit, p_include_shorts)` has no
  `language` filter.
- `enrich/index.ts:85-95`: the "ready without transcript" and Shorts updates have no `.eq("language", …)`.
- The per-video work then uses `lang.code` (`:124` `fetchNativeTranscript(client, v.id, lang.code)`).

**Failure scenario.**
- Once `?language=xx` runs, it pulls fr candidates and asks Supadata for xx captions, which returns `none`.
- A fr video that requires a target transcript is then deleted (`removeVideo … "no_target_transcript"`, `:155`).
- Any other fr video is marked ready with `transcript_status: "none"` and a fallback window.
- Running fr enrich over xx videos does the same in reverse.
- Relatedly, `search_pool` (`0018_follows.sql:597-600`) hard-codes the `'french'::regconfig`.

**Golden expectation.** `enrich_queue(…, p_language 'fr')` with fr and xx candidates returns only fr rows. The
promotion updates touch only `language = lang.code`.

---

## D12 — Low-Medium — CONFIRMED (mechanism; depends on the lexicon holding these forms): fixed elided expressions are never looked up whole

**Evidence**
- `_shared/lemmatise.ts:95` calls `splitClitics(lower)` before any lookup.
- The hyphen rule keeps a compound whole when it is listed (`expandCompounds:131`), but there is no equivalent
  for elision.
- Lexique lists forms such as "d'accord", "d'abord", "d'ailleurs" and "c'est-à-dire" (multi-word forms are only
  dropped when they contain a space: `build_frequency_resource.py:274`).

**Failure scenario.** Probe p2 P2, with the lexicon holding `d'accord` (id 9) and `c'est-à-dire` (id 13):
- The profile resolves to `d'`, `accord`, `c'`, `est`, `à`, `dire`, and lemma ids 9 and 13 are never used.
- `answerForms(["d'accord"])` returns the *accord* lemma.

**Golden expectation.**
- "D'accord." with `d'accord` in the lexicon → one lemma, `d'accord`.
- `answerForms(["d'accord"])` → the `d'accord` id.
- Rule: try the whole elided form before splitting.

---

## D13 — Low-Medium — CONFIRMED: a `teaching_hold` lemma stays in its coverage band's core track instead of moving down a band

**Evidence**
- `backend/migrations/0010_lexicon.sql:219-226` computes `teaching_rank` from
  `band + hold, rank`. The hold moves the rank, but `lemmas.band` keeps the coverage band.
- `_shared/lesson_runtime.ts:23-25` (`bandSlice`) filters on `.eq("band", band)` and orders by `teaching_rank`.
- The vocabulary plan §3.6 (`docs/vocabulary-frequency-plan.md:662`) says these lemmas are "moved down
  `vocabTeachingHoldBands` bands".

**Failure scenario.** Band 1 holds a (rank 1), *meurtre* (rank 2, held) and b (rank 3). Band 2 holds c (rank 600).
- Teaching order is a, b, meurtre, c.
- The band-1 track is `[a, b, meurtre]`, so the held word is still taught in band 1 (only at its end).

**Golden expectation.** The band-1 track is `[a, b]` and the band-2 track is `[meurtre, c]`. Either filter on the
teaching band (band + hold) or store a `teaching_band`.

---

## D14 — Low-Medium — SUSPECTED (needs volume): the lesson candidate SQL caps at 60 before the TypeScript gates

**Evidence**
- `backend/migrations/0016_lesson_library.sql:78-101` orders by `promoted, judge_score, created_at` and limits
  to 60.
- It returns personal items, wrong-native items and seen items. Those are only gated later in TypeScript
  (`lesson_fit.ts:136-149`).

**Failure scenario.** For one concept and level there are 60 paid learners' personal items (judge 0.9) and one
shared item (judge 0.6). A guest gets `no_shared_item` (404), and a free learner gets a regeneration.

**Golden expectation.** Same data → the guest gets the shared item. Filter `personal` (for shared tiers) and
`native_language` in SQL, or page until an ungated candidate is found.

---

## D15 — Low — CONFIRMED: tokenisation edge cases

- **Non-ASCII hyphens.** `_shared/lemmatise.ts:124` and `:137` split on "-" only, so "est‑à‑dire" (U+2011) stays
  one OOV token (probe p2 P3).
  - Golden: `textTokens(["est‑à‑dire"])` after normalisation gives the forms `est`, `à`, `dire`.
- **"M." ends a sentence.** `SENTENCE_END` (`:66`) treats the abbreviation "M." as a sentence end, so "Bonjour
  M. Homme est là" reads `m:name, homme:lemma` (probe p2 P5). A name after a title abbreviation is taken as
  sentence-initial and lemmatised as a common word.
  - Golden: "Homme" after "M." is a name.

---

## D16 — Low — SUSPECTED: news and discover "seen" is keyed by level

**Evidence.** `0034_news_quality.sql:147` and `0029_first_open.sql:73` match
`s.item_id = 'news:' || id || ':' || language || ':' || level`.

**Failure scenario.** A signed-in learner who completed story X at A2 and is then placed at B1 can be served X
again within 30 days, unless the device's `exclude` (capped at 400) still carries it.

**Golden expectation.** `user_seen` holds `news:X:fr:A2` with `completed = true`, and the request is B1 → X is not
returned. Match on the `news:X:fr:` prefix.

---

## D17 — Low — CONFIRMED: legacy v1 path differences (the app uses v2: `ios/Okiri/Services/PoolFeedService.swift`)

- `feed_candidates` (`backend/migrations/0018_follows.sql:528-560`) does not check `is_embeddable`, age
  restriction, `audio_match`/native transcript, metadata age, region or `user_seen`. All of these are enforced
  on v2.
- Its `order by random()` is unseeded, so `seed` in the response does not reproduce the page.

---

## D18 — Low — SUSPECTED: the exclude cap keeps the first 400 ids

**Evidence.** `_shared/feed_v2_select.ts:78` `strings(...)` does `uniq(...).slice(0, max)`.

**Failure scenario.** If the device sends its seen list oldest-first and it is longer than 400, the newest seen
ids are the ones dropped. Guests are the most affected, since they have no `user_seen` row.

**Golden expectation.** Document the order and keep the most recent ids: `slice(-max)`, or require newest-first
in the contract.

---

## Checked and found correct

- **CEFR ordering.** Every level comparison uses `CEFR_BANDS.indexOf`, never string order. This covers
  `bandWindow`, `planRequest`, `fitScore`, `comprehensionInNative`, `officialLevels` and `levelsAround`. The SQL
  compares `band_rank` integers or tests level equality and set membership. No `'A2' < 'B1'` comparison exists.
- **Band windows.** A1 → [1, 2], with stretch [1, 3]. C2 → [4, 6]. An unestimated video is always eligible, as
  documented.
- **Rank-to-band arithmetic.** `bandForLemmaRank` matches SQL `lexicon_band` (`edge < rank`, so edges are
  inclusive upper bounds). `commonBandCeiling(2000, fr)` = 3, so "rare" means rank > 2000 on both difficulty
  paths. There is no rank inversion in `lexicon_apply`'s teaching order (band + hold, then rank, then id).
- **Elision splitting.** It handles both ' and ’ (`lang/fr.ts:23`), and `normaliseForm` folds ’ ʼ ‘ ` ´ before
  the split. This is correct on the lexicon path. D9 is the legacy path only.
- **Profile denominators.** `rareShareOf` and `bandShares` use lemma + OOV tokens and exclude names and numbers.
  The wps denominator is all word and number tokens over the speech span.
- **Speech span.** `speechRate`/`segmentSpan` run from the first start to the last end, which handles
  overlapping auto-caption segments.
- **Seeding.** `sampleTopics` (Efraimidis–Spirakis with a seeded mulberry32), `feed_v2_hash01`, and discover's
  md5 shuffle are all deterministic per seed. No test uses unseeded randomness.
- **`apportion`.** Largest-remainder rounding sums exactly to the total. `newsSplit` moves the country share to
  intl when there is no country.
- **Dedupe within each step.** `assemble` dedupes ids across sources and caps channels at 3. The
  official/discover/reverse merges dedupe against present ids and share id schemes (`yt:<id>`,
  `news:<orig>:<lang>:<level>`).
- **Seen exclusion for videos.** It matches the `yt:`-prefixed `user_seen.item_id` and the language. `exclude` is
  stripped to bare ids for pool and reverse, and kept prefixed for official.
- **Per-language scoping.** The feed, news versions, discover versions, official items, item_stats,
  channel_stats, `topic_tag_queue` and `lexicon_backfill_queue` are all language-scoped. (The exceptions are D11.)
- **Blocked topics in the pool.** They are expanded to descendants in TypeScript and excluded in SQL via
  `item_topics` (pool, news, discover). Reverse checks blocked creators.
- **Lesson gates.** Language, type, retired, seen, personal, level more than one band away, native language and
  target match all behave as documented. Set F1 and the threshold logic are correct.
- **Core-pack pagination.** `trackPage` keeps ordinals across windows, and `next` is null at the band's end.
- **Smoothing.** `smoothedRate` is clamped, `k` is handled, and the item is smoothed toward the channel and then
  toward the kind prior. The trending priors in SQL (0.01 share, 0.02 save) match `kindPriors` for short and
  clip.
- **News `exclude`.** `news:<uuid>:…` parses to the uuid, and gentle news applies at A1 and in starter sessions.
