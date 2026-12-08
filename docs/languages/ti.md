# Tigrinya (`ti`): launch readiness brief

**Status:** for owner review, 8 December 2026. Documents only; nothing here changes code.
The concept map is `docs/curriculum/ti.md` (216 concepts, A1–C2, passes `validate.py`),
including the Pre-A1/A1 script track for the fidel.

**Why this brief exists.** Tigrinya is one of five languages "under measured review (not yet on
the list)" (`redesign-pass3-notes.md`, 8 December 2026, with Amharic, Yoruba, Hausa and Oromo).
The owner asked how well Okiri could serve it **at full launch level** (no beta label, content as
immersive as French or Spanish) and what is available online to close each gap. Owner constraints
applied throughout:
- **no native or volunteer reviewer panel**: where a gap cannot be closed without a human expert,
  this brief says so and proposes the cheapest compliant option as an owner decision;
- **no AI likeness of real people** (voices, faces);
- **licences must allow commercial use**, or are flagged.

A separate agent measured ASR, writing (LLM/MT) and TTS availability for the five languages this
round (`ios/tools/language-readiness/round4/RESULTS.md`, 8 December 2026). Its numbers are filled in below
and tagged **[M round 4]**. Limits: read or elicited speech only (FLEURS, WAXAL, Common Voice;
no real feed clips), open models only (no vendor API was measured), writing scored with chrF++
on 40 FLORES-200 devtest sentences against open MT (Google Translate not measured), no TTS audio
generated, and no native speaker involved.

**Evidence tags.**
- **[V]** read today (8 December 2026), with the source in §9.
- **[V, secondary]** read today through a secondary summary or search result, not the primary.
- **[M]** measured here (counts and checks run in a scratch folder; §9 method).
- **[V-doc]** verified in an earlier Okiri study or document (the file is named).
- **[I]** my knowledge or judgement, to be checked.

Shared non-Latin mechanics (script cards, fading aids, segmenter plug-ins, tiles, grading
pipeline) follow `docs/non-latin-foundation.md`. Tigrinya shares its script engine with Amharic
(`docs/languages/am.md`), but **not** its fold table, its letter order or its speech vendors.

**Never scored before.** `african-languages.md` covered Latin-script languages only, and
`language-expansion.md` has no Tigrinya row [V-doc]. This is Okiri's first look at the language.

---

## 0. Summary

**Tigrinya is the harder of the two Ge'ez-script languages.** Content and demand are strong; the
speech and text stacks are thin, and the community is split between two countries.

What exists:
- **Content is large and lively:** Eri-TV 729K subscribers, HDMONA NEBARIT (films and series)
  713K, Tigrai TV 585K, Dimtsi Weyane 527K, ATV Asena 349K; Tigrinya music videos with 2–42M
  views; children's channels with million-view songs; daily sports news; podcasts and audiobooks
  [V S25].
- **Open speech data is now usable:** WAXAL `tir_asr` (Digital Umuganda, CC BY-SA 4.0; about 9.9
  GB labelled and 21.2 GB unlabelled parquet [M S10]); Afrivoice Ethiopia, the same collector's
  release, with a card that says CC BY 4.0 (gated; a repack reports about 180 h) [V S12]; Lesan's
  Horn-ASR **spontaneous** test set (1,000 Tigrinya utterances, 3.44 h, 320 speakers, CC BY-SA
  4.0) [V S12]. Omnilingual ASR trained on 88.7 h of `tir_Ethi` and reports CER 9.8 [V S8].
- **Two speech vendors outside the big clouds:** **Addis AI** sells Tigrinya STT (and publishes
  its streaming model under OpenMDW 1.1) and Tigrinya TTS voices [V S13, S24]; **Intron** lists
  Tigrinya with a vendor-run WER of 31.2% [V S24]. **Gemini 3.8 Flash TTS** lists Tigrinya [V S6].
- **Text:** FineWeb-2 `tir_Ethi` has 35.0M words (Bible share 2.7%) [V S14]; TLMD 40M tokens; NLLB
  mined 1.4M English pairs [V S15, S30]; HornMorpho analyses Tigrinya (GPL-3.0) [V S17].
- **Demand:** about 9.9–10M native speakers [V, secondary S27; V S30]; a large refugee and
  heritage diaspora in Germany, Sweden, Norway, the Netherlands, Switzerland, the UK, Israel and
  North America (§3.6); **no Duolingo course** [I].

What is missing or hard, in order:
1. **No big-cloud speech.** Google STT, Azure (speech and TTS), AWS, Deepgram and ElevenLabs
   (Scribe, TTS, Agents) all have **no Tigrinya** [V S1–S5, S7]. Every speech leg depends on
   Addis AI, Gemini TTS or Okiri's own models.
2. **Two varieties and two spelling habits.** Eritrean and Tigray Tigrinya differ in frequent
   words (ሕጂ/ሕዚ "now"), calendars and spelling (ጸ in Eritrea, ፀ in Tigray, measured [M]). Choosing
   one as "correct" would alienate half the audience (§1).
3. **The script, more than for Amharic.** Gemination is unwritten [V S30], and **no open Tigrinya
   gemination lexicon exists** (two do for Amharic). The pharyngeal and spirant letters must
   **not** be folded as Amharic folds them.
4. **Generated-text quality** is the weakest of the five, measured: in 2024 Claude 3 Opus scored
   chrF++ 23.0 English→Tigrinya on FLORES, below NLLB (26.05) and Google (25.70) [V S22]. Today
   Okiri's writer model scored **24.5** (95% CI 21.9–27.5) on 40 devtest
   sentences, ahead of NLLB-600M (20.9; paired +3.6, +1.3 to +6.0) but the lowest of the five
   languages; some sentences are probably wrong, not just phrased differently [M round 4; I].
5. **Politics:** the Eritrea–Ethiopia wars, the 2020–22 Tigray war, today's tensions, Eritrea's
   government and its diaspora opposition. Web text and YouTube are heavily political (§6).
6. **No iOS system keyboard** [V S19], **no captions** on sampled videos (0 of about 250 [M S25]),
   **no tracing data** with a commercial licence [V-doc am.md].

**Verdict in one line** (§7.4): **feasible with work, not now**: about 120–160 working days of
engine, data and content work, **plus a paid professional linguist engagement** covering both
varieties, **plus a commercial agreement or a validated open route for speech** (Addis AI terms,
Gemini TTS quality, or Okiri's own ASR fine-tune). The round-4 writing score is the
lowest of the five (chrF++ 24.5) [M round 4]; if a paid linguist's check confirms it is weak, shared
content must be human-written, which is not feasible without paid writers (owner decision).

---

## 1. Dialect and orthography

- **Variety taught: one grammar core and two home varieties.** Wikipedia says dialects differ
  "phonetically, lexically, and grammatically", none is accepted as a standard, and the Asmara
  dialect is the one most used in books, films and news [V, secondary S27].
  - **Proposal (owner decision 1):** the learner picks **Eritrean** or **Tigray** at onboarding;
    "not sure" defaults to Eritrean, the variety of most media and of most measured web text [M];
    Okiri's own text and reference audio follow the choice; **the grader accepts both
    everywhere**; the other variety's frequent words are taught for recognition from A2
    (`eritrean-and-tigray-forms`).
  - **Measured differences by source domain** [M]: "now" ሕጂ on Eritrean sites (10,701 against
    1,351 ሕዚ), ሕዚ on Tigray sites (1,446 against 133 ሕጂ); injera ጣይታ on Eritrean sites only.
  - **Recognition only:** regional speech (C2), urban youth slang (C1), Ge'ez church phrases (C2).
- **Orthography: the fidel as Tigrinya writers use it.**
  - 32 base consonants × 7 orders plus 5 labialised sets × 5 orders = 249 characters [V S30].
  - **Gemination not written:** ቀረበ *qäräbä* "he approached" / *qärräbä* "he offered" [V S30].
  - **Distinct sounds, never folded:** ሀ (h) / ሐ (ħ), አ (ʔ) / ዐ (ʕ), ከ / ኸ (x), ቀ / ቐ (fricative
    q') [V, secondary S27]. This is the opposite of Amharic, where ሀ/ሐ and አ/ዐ are homophones.
  - **Variant letters, folded:** ሰ/ሠ (ሠ is 0.04% of letters) and ጸ/ፀ. On Eritrean sites ጸ is
    14.5‰ of letters and ፀ 0.83‰; on Tigray sites ጸ is 1.73‰ and ፀ 15.97‰ [M]. Wikipedia: in
    Eritrea one of the s/s' series is now old-fashioned [V, secondary S27]. ኀ is 0.03% [M].
  - **Punctuation** [M]: ። 1.32M, the word divider ፡ 1.03M (still common), ፣ 361K, ፥ 82K, ፤ 63K,
    ? 65K and ፧ 16K for questions, "::" 12K in chat.
  - **Dates:** Eritrean media give Gregorian dates with Tigrinya month names ("29 ጥሪ 2026", BBC
    News ትግርኛ); Tigray media use the Ethiopian calendar and clock ("ሕዳር 28/2019 ዓ.ም", "ምሸት
    ሰዓት 1፡00", Tigrai Media Corporation) [V S25]. The same month name means different dates.
- **Naming:** "Tigrinya" / ትግርኛ; also spelt Tigrigna. Not Tigre (ትግረ), a different Eritrean
  language. Presented as a language of Eritrea and of Tigray, never as "Eritrean" or "Ethiopian"
  alone. Official in Eritrea; recognised nationally in Ethiopia since 2020 [V, secondary S27].
- **Code-switching:** diaspora speech mixes English (and Swedish, German, Norwegian), Asmara
  speech has Italian loans (ማኪና, ብሽክለታ, ባኒ [M-att]), Tigray speech Amharic loans [I]. Spans are
  tagged in captions, accepted, never required.

---

## 2. Frequency list plan

**Principle: real speech first.** The list is server-side, ranks **lemmas** from HornMorpho after
ሰ/ሠ and ጸ/ፀ folding, tags English and Italian spans, and **keeps a variety tag per source** so
that each home variety gets its own ranking of the words that differ. OpenSubtitles has **no**
English–Tigrinya corpus [V S15], so subtitle counts, the usual seed, do not exist.

### 2.1 Sources, in build order

| # | Source | What it gives | Size | Licence | Use |
|---|---|---|---|---|---|
| 1 | **Okiri pool captions** (the §4 caption route plus an LLM correction pass) | Films and series, music, kids, podcasts, news, comedy | Target ≥ 2M running words [I] | Counting only, never redistributed [I] | **Primary ranking source**, split by variety |
| 2 | **WAXAL `tir_asr`** transcripts | Transcribed speech (image descriptions and similar registers [V S12]) | ~9.9 GB labelled parquet [M S10]; hours not stated | **CC BY-SA 4.0** [V S10] | **First spoken seed**; counting is not a derived work in the copyleft sense [I; confirm with legal]. Collected in Ethiopia [I], so Tigray-leaning |
| 3 | **Afrivoice Ethiopia** (Digital Umuganda), if access is granted | Scripted and spontaneous speech | ~180 h per a repack card [V S12] | Card says CC BY 4.0, gated [V S12]; WAXAL lists the same provider as CC BY-SA [V S10]: **check** | Probably the same clips as WAXAL [V S12]; do not double count |
| 4 | **Radio and TV transcribed by the speech worker** (BBC and VOA Tigrinya, Radio Erena, Eri-TV, Tigrai TV, Dimtsi Weyane) | Broadcast talk and news, both varieties | Target 20–50 h, balanced by country [I] | Counting only; rights stay with broadcasters [I] | Balances WAXAL with Eritrean speech |
| 5 | **Horn-ASR `ti`** (Lesan) | Spontaneous interview speech, dialect-labelled | 1,000 utterances, 3.44 h [V S12] | CC BY-SA 4.0 [V S12] | Check list, not ranking (too small) |
| 6 | **FineWeb-2 `tir_Ethi`** | Web text | 35.0M words, 72,033 documents [V S14]; 29.2M Ethiopic tokens [M] | ODC-By 1.0 + Common Crawl terms [V-doc] | Spelling-variant table, analyser lexicon, attestation. **Never the ranking source:** ten domains give 47.7% of words, ten religious domains 17.2%, VOA and BBC 13.8%; politics dominates the top words [M] |
| 7 | **TLMD** (Gaim et al. 2021) | News-heavy text | 2M sentences, 40M tokens [V S30] | Zenodo; licence not read [I] | Optional; overlaps FineWeb-2 |
| 8 | **TigrinyaLargeText** (`mewaeltsegay/TigrinyaLargeText`) | Haddas Ertra and other articles, 2020–24 | 12,374 articles, 5.9M words [V S12] | MIT on the card; newspaper copyright unclear [I] | Eritrean written register check only |
| 9 | **Tigrinya Wikipedia** | Encyclopaedic text | Not read (API rate-limited today) | CC BY-SA | Not for ranking |

### 2.2 What to build first

1. **Variant and punctuation normaliser** (§E.3): ሰ/ሠ, ጸ/ፀ, word-initial ኣ/አ, the copula, ፡ as
   space; about 1 day.
2. **HornMorpho behind the `lang-nlp` service** (§E.1), with a clitic-splitting fallback; 4–6 days
   (Tigrinya support is older and less tested than Amharic's [V S17]).
3. **Source tagger:** country of origin (Eritrean, Tigray, international) per domain or channel,
   so that variety-specific ranks and the political balance can be computed; 1–2 days.
4. **English and Italian span tagger** (Latin-script spans are easy; loans in fidel such as ማኪና
   are Tigrinya words and counted): 2 days.
5. **First list** from WAXAL, the first 300–500 pool videos (balanced by variety) and radio;
   compared with FineWeb-2 after removing the ten largest domains.
6. **Hand lists, pinned:** numbers (with feminine ሓንቲ), pronouns with gender in the plural,
   greetings by gender and number, both month systems, kin terms, titles.

---

## E. Engine requirements (non-Latin script)

Tigrinya uses the shared non-Latin components and the Ethiopic engine built for Amharic, with its
own data. Its script profile (`non-latin-foundation.md` §1):

| Field | `ti` |
|---|---|
| Script class | abugida |
| Direction | LTR |
| Spaces between words | yes; ብ-, ን-, ዝ-, ከም-, possessives, object suffixes and -ን attach to the word |
| Letter case | no |
| Main reading aid | learner romanisation, plus a separate gemination hint |
| Unit of fade | fidel character (gemination hint: per word) |
| Analyser | HornMorpho, Tigrinya mode (server only) |
| Tracing data | authored (shared with `am`, plus ቐ and ኸ rows) |
| Text language tag | `ti` (with `ti-ER` / `ti-ET` for variety-specific audio) |
| Gate concept | `script-reading-fluency` |
| Normaliser id | `ti-fidel-v1` (not `am-fidel-v1`) |

### E.1 Segmenter, morphological analyser and lemmatiser

- **HornMorpho** (hltdi/HornMorpho, **GPL-3.0**, version 5.3.6 of 8 April 2026) [V S17]:
  Tigrinya analysis with `anal()` and morpheme segmentation (`seg`); verb lemmas are the
  third-person singular masculine perfective, noun lemmas the stem; the lexicon comes from Kane's
  *Tigrinya-English Dictionary*, the rules mainly from Leslau (1941) and Sahle (1998) [V S17].
  - **Caveats** [V S17]: version 5 documentation centres on Amharic and points to version 4.3 for
    other languages; most names are unknown words; the constraint-grammar rules are experimental.
    **Measure coverage** on 2,000 tokens of pool captions before relying on it [I].
  - **Licence class: server only** (`non-latin-foundation.md` §10), as for Amharic; shared
    deployment.
- **Fallback** for unanalysed words: a clitic splitter for ብ-, ን-, ካብ-/ኣብ- fused forms
  (ኣብቲ, ካብቲ, ብምባል), ዝ-, ከም-, -ን, -ውን and the possessive and object suffixes [I]; about 2 days.
- **Open alternatives checked:** the Gebremeskel et al. 2023 hybrid analyser and Tedla et al.
  segmentation work are papers, with no released tool confirmed here [V S30, availability I];
  the `Tsegayesemere/*-tigrigna-decomposer` models on Hugging Face have no card text [V S13].
- **What a tap returns:** the word, its segments (each linked to a concept), the lemma, gender for
  nouns, person, gender and number for verbs, the gloss, the romanisation with gemination where
  known, the register, and **the variety** (shared, Eritrean, Tigray).
- **Gloss source:** LLM glosses checked against the lemma and the NLLB-mined pairs. Open
  dictionaries found: `hopegeb/English-amharic-Tigrigna-Dict` (MIT, a 424 KB text file [V S12]);
  a Tigrinya–French dictionary PDF mirrored as `FrancophonIA/Dictionnaire_Tigrigna-Francais`
  (origin memhr.org; licence not stated, **do not use** until checked [V S12]); Wiktionary (CC
  BY-SA [I]). Kane (2000) is copyrighted [I]. Gap noted in §7.

### E.2 Reading aids: romanisation and gemination

- **Learner romanisation:** in-house, deterministic, table-driven (the scheme in the map: e, a, ē,
  ə where said; ḥ and ʿ for the pharyngeals; kh and qh for ኸ and ቐ; apostrophe ejectives; doubled
  geminates). Not generated by an LLM (`non-latin-foundation.md` §12, decision 4).
- **Gemination: the weak point.** No Tigrinya gemination lexicon was found on Hugging Face or in
  the survey of Tigrinya NLP resources [V S12, S30] (Amharic has two, CC BY 4.0 [V-doc am.md]).
  Plan:
  1. HornMorpho's Tigrinya output with gemination kept, where it gives it (to test [I]);
  2. an Okiri gemination list for the 3,000 most frequent lemmas and their frequent inflected
     forms, drafted by rule and model, **checked by the paid linguist** (§7.3);
  3. words not covered show no doubling and a "length not checked" flag, never a guess.
- **Accuracy gate:** 99% of a 500-word sample right for gemination and sixth-order vowels before
  launch *(judgement, as for Amharic)*. **This needs a human expert**; see §7.3.
- **Other schemes:** **BGN/PCGN 2007** for Tigrinya place names (the UK and US standard; no UN
  system approved) [V, secondary S23]; **SERA** for typing [V-doc am.md]; the **informal Latin
  spelling** people type, with x for ጸ ("Hixanat" for ህጻናት, "Xbah" for ጽባሕ in channel names read
  today [V S25]), handled by the romanised-input converter (§E.4).

### E.3 Normalisation for grading

A `ScriptNormaliser` with id `ti-fidel-v1` (`non-latin-foundation.md` §7). **It must not reuse
`am-fidel-v1`**, because Amharic's homophone folds would merge real Tigrinya contrasts.
1. **NFC** (a no-op for Ethiopic [V-doc am.md], kept for mixed text).
2. **Remove** ZWJ/ZWNJ and the combining marks U+135D–U+135F.
3. **Variant folds, silent,** by row and order (order = (code point − U+1200) mod 8):
   - ሠ row → ሰ row; ፀ row → ጸ row [M: both spellings frequent; V-doc: round-4 scorer];
   - ኀ row → ሐ row [I: rare spelling variant, 0.03% [M]; verify with the linguist];
   - word-initial አ → ኣ (ኣብ/አብ) [M];
   - the labialised ue forms ኵ ጕ ዅ ቍ → the sixth-order forms they vary with (ኵሉ/ኩሉ) [M-att;
     verify].
4. **Never folded:** ሀ/ሐ, አ/ዐ (except word-initially as above), ከ/ኸ, ቀ/ቐ, a different
   consonant row (ተ/ጠ, ሰ/ሸ), a different order, a missing suffix letter.
5. **Punctuation:** ። = :: = . ; ፣ = , ; ፤ and ፥ = ; ; ፧ = ? ; ፡ → space (but kept inside clock
   times) [M usage].
6. **Variant table:** the copula written whole or fused (እዩ, ኢዩ, ዩ, 'ዩ); -ዉ/-ው endings
   (ኣለዉ/ኣለው); Eritrean and Tigray lexical pairs (ሕጂ/ሕዚ), accepted both ways, reviewed.
7. **Numbers:** Ethiopic numerals parsed (additive, no zero) and compared with Western digits.
8. **Dates:** an answer in the other calendar is converted and accepted with a note.
9. **Romanised answers** (chat tasks): converted with several candidates (SERA-like, informal x
   for ጸ, h/hh), compared in fidel.
10. **Morpheme feedback** through HornMorpho: gender and number of address, person, negation
    ኣይ-…-ን, object and possessive suffixes, each linked to its concept.

### E.4 Input and answer formats

- **Keyboards: no built-in iOS Tigrinya keyboard.** Apple's feature list has an Amharic keyboard
  and no Tigrinya one [V S19]. Third-party keyboards exist: **Keyman `gff_tigrinya_eritrea`**
  (Ge'ez Frontier Foundation, **MIT**, v2.0.4 of 5 September 2025, iPhone and iPad) [V S20];
  GeezIME, EthioType, "Tigrinya Keyboard" and others on the App Store (terms not read) [V,
  secondary S19]. The iOS Amharic keyboard may lack ቐ and ኸ [I: test on device].
- **Consequence:** Okiri needs its own **in-app fidel input**: a row-and-order builder (tap the
  consonant, then the vowel), shared with Amharic, with Tigrinya rows (ቐ, ኸ, the labialised sets)
  enabled; plus the romanised-input converter. Estimated 4–6 days on top of the shared tile
  engine (`non-latin-foundation.md` §6).
- **Tiles** at A1–A2: the fidel builder, and affix tiles (article, ን-, ዝ-, ኣይ-…-ን, gendered
  endings, possessives).
- **Romanised input** accepted in chat tasks at every level.
- **Speaking** through the speech stack; **tracing** for the script track.

### E.5 Layout, direction and fonts

- **Direction:** LTR.
- **Fonts:** **Noto Sans Ethiopic** (OFL 1.1; Google Fonts page HTTP 200 today [V S18]) and
  **Abyssinica SIL** (OFL) [V-doc am.md]; the iOS system Ethiopic font [I: Kefa, verify]. **Check
  that ቐ, ኸ, ዀ–ዅ and the -ua forms render** in every font used; they are less common than the
  Amharic set.
- **Metrics:** the Ethiopic row of `ScriptMetrics` shared with Amharic.
- **Line breaking:** at spaces only; ። stays with the preceding word; ፡ inside "1፡00" never
  breaks.

### E.6 Finger-tracing data and licences

- **No open fidel stroke-order dataset with a commercial licence** was found [V-doc am.md]. The
  Tigrinya OCR resources (GLOCR, 710K text-image pairs [V S30]; TrOCR models for printed and
  handwritten Tigrinya [V S13]) are images, not strokes.
- **Plan:** extend Okiri's own medians (Hanzi Writer format) over **Noto Sans Ethiopic**
  outlines (OFL), authored once for Amharic. Extra Tigrinya work: the ቐ and ኸ rows in seven orders,
  the frequent -ua forms (ዃ ቋ ጓ ኳ) and the variety's ጸ or ፀ; about 2–3 days beyond the Amharic
  set (7–10 days if Amharic is not built first).
- **Stroke order is not standardised** [I]: score direction and stroke count, accept `altOrders`,
  and have the linguist check direction for the traced set (§7.3).

### E.7 Feed cards

The standard set plus script cards: `letter` (a row, sound first), `build` (row + order mark),
`reveal` (gemination and the sixth order on a real line), `confusable` (ሀ/ሐ, አ/ዐ, ከ/ኸ, ቀ/ቐ,
ejective against plain), a **variant card** ("ጸ or ፀ: two spellings, one sound"), `trace` and
`gate`; a **two-calendar card** (the same date in Eritrean and Ethiopian form), and a
**gender-and-number-of-address card** (four ways to say "how are you").

---

## 3. Content sources for the feed and marketing

Subscriber counts were read from YouTube's channel search pages today, and video views from 15
native-language and English search queries (about 250 results, `yt_search.py`) [V S25]; rounded.
**Tag every channel by country and outlet type** (state, regional government, party-affiliated,
diaspora independent or opposition, international, private entertainment) *(judgement)*; the
labels below are [I] and need checking.

### 3.1 YouTube by category

| Category | Channels (subscribers) [V S25] | Level | Notes |
|---|---|---|---|
| News, Eritrea | Eri-TV, Eritrea (Official) `@EriTVEritreaOfficial` (729K; state [I]); ERISAT (156K), ATV Asena (349K), Radio Erena `@radioerena1` (73.4K) (diaspora, independent or opposition [I]); ZENA TIGRIGNA (277K, aggregator [I]) | B1–C1 | Eri-TV news in Tigrinya daily; median first-page views on the Eri-TV query 19,542 [M] |
| News, Tigray | Tigrai Tv `@TigraiTv` (585K; regional [I]), Dimtsi Weyane Television `@DimtsiWeyaneTV` (527K; party-affiliated [I]), Tigray Media Network (109K), Tigrai Media Corporation (19.9K) | B1–C1 | Ethiopian calendar and clock in titles [V S25] |
| News, international | BBC News ትግርኛ `@BBCNewsTigrinya` (58K), VOA Tigrigna `@VOATigrigna` (52.4K) | B1–C1 | First choice for neutral rewrites [I]; median views on the news query 12,072 [M] |
| Films and series | HDMONA NEBARIT (713K), Hidmona TV (239K), Mara Entertainment (242K), Awra Tube (178K; a sitcom past part 139), many smaller studios (Momona, Trgta, Tufah, Best Media Eri) | B1–C1 | Median views 81,125 on the film query [M]; new full films and series weekly; clip only from the rights holder's channel |
| Music | Nahom Records Inc (3.16M, shared with Amharic), Adulis Natna (208K), 17Studio (95.9K), Kal Kin, Maeken Bahli, Suzan Multimedia, Merhawi Mezgebo, Helen Berhe | A2–C1 | Median views 6.65M on the song query; single videos up to 41.6M [M]; official uploads only, two-line lyric limit |
| Children | Beles Bubu (96.2K; one song 4.4M views), Mesob Hixanat (59.9K), Milen TV (6.98K; 649K-view fable), Laza Hxanat (5.11K; 808K-view rhyme), Kowakbti Hixanat (4.36K; 1.17M-view song) | A1–A2 | Clear, slow speech; the best early feed |
| Comedy | Waka TM (Dawit Eyob sketches, 188K–498K views each), Eri One Touch, Eri-Star TV, a re-uploaded Eri-TV comedy (668K views) | B2–C1 | Median views 226,276 on the comedy query [M]; slang; content filter |
| Stories and audiobooks | Eri Meskerem (60.7K; stories 41K–137K views), Mosaic Bahli, Bana Books (a 299K-view audiobook), Digital ትግርኛ | B1–C1 | Read-aloud fiction: clear speech, good for B1 listening |
| Podcasts | Kezahta (an episode at 238K views), Hidmona TV's Xbah Podcast, BBBB De Podcast Tigrinya edition (Netherlands), Meazn Podcast, AAN Media Network (141K) | B1–C1 | Topics vary (relationships, mental health); review |
| Sports | EMMA TUBE (daily sports news, 63K–83K views per episode), COMSHTATO TUBE | B1–B2 | European football in Tigrinya; Eritrean cycling coverage exists but the cycling query returned mostly political videos [M] |
| Learner | Bemnet Berhe Meried (11.6K; one lesson 378K views), Rahel Yemane (3.95K; 153K-view greetings lesson), The Habby (237K-view phrases), Fidel TV (8.86K) | A1 | English-medium; clip the Tigrinya parts. Habteab Academy (99.4K) teaches English **to** Tigrinya speakers, a sign of audience size |

**Captions:** none of the about 250 sampled results carried a CC badge [M]. Plan on Okiri's own
transcription for every clip (§4).

### 3.2 Radio and TV

Eri-TV and Tigrai TV broadcast and stream through their YouTube channels [V S25]. Radio: BBC
Tigrinya's live radio is streamed on YouTube [V S25]; Radio Erena (Paris-based) [I]; Dimtsi
Weyane radio (4.09K on YouTube) [V S25]. Sites: `dimtsiweyane.com` returned an error today and
`tigraitv.com`, `ena.et` did not answer [V S26].

### 3.3 News outlets (for `social-news` and the News feed type)

HTTP 200 today [V S26]: **BBC News Tigrinya** https://www.bbc.com/tigrinya, **VOA Tigrigna**
https://tigrigna.voanews.com, **Shabait** https://shabait.com (Eritrea's Ministry of Information
[I]), **Fana Tigrigna** https://www.fanabc.com/tigrigna, **Assenna** https://www.assenna.com and
**Awate** https://awate.com (diaspora, opposition-leaning [I]), **Vatican News Tigrinya**
https://www.vaticannews.va/ti.html. `erena.org` answered 403 to the script [V S26].
**First choice for neutral rewrites:** BBC and VOA Tigrinya, which together are 13.8% of web text
[M] and report both countries [I]. **Rule:** every Eritrea–Ethiopia or Tigray political story is
balanced across at least two outlet types and never auto-published (§6). **Easy news:** none
found [I]; Okiri's graded rewrites fill A2–B1.

### 3.4 Music scene

Very strong on both sides: Eritrean pop and guayla dance music, Tigray pop and traditional
styles, and Orthodox mezmur [I]. Song lyrics often carry political or nationalist themes; tag and
filter [I]. Official uploads only; two-line lyric limit; **no AI likeness of real artists** (real
photos with credits only).

### 3.5 Podcasts

The interview and life podcasts above, BBC Tigrinya radio, audiobooks. Political podcasts are
never auto-published.

### 3.6 Marketing fit

- **Audiences** [I]: heritage learners (children of Eritrean and Tigrayan families in Europe,
  North America, Israel and the Gulf); partners in mixed families; caseworkers, teachers and
  volunteers working with Eritrean refugees (Sweden and France publish public information in
  Tigrinya: informationsverige.se and refugies.info give 641,534 words of the web split [M]);
  aid and health workers; learners of Amharic or Ge'ez.
- **Diaspora sizes** [V, secondary S28]: Germany at least 75,735 Eritreans (2020); Sweden 45,734
  Eritrea-born (2019); Norway 27,855 of Eritrean origin (2020); Israel about 20,500 (undated);
  Leeds alone has 2,042 residents with Tigrinya as main language (ONS FOI, Census 2021). The
  national England and Wales figure (Census table TS024) and US figures were not read.
- **Competition:** no Duolingo course [I]; Pimsleur and phrase apps exist [I]. Okiri's edge: real
  clips from both communities, the script taught sound first, and live talk.
- `social-viral` hooks: "four ways to say how are you" (man, woman, men, women); "ጸ or ፀ? Ask
  where your parents are from"; "ሕዳር is November… or is it?" (two calendars); ደኺመ "I am tired"
  is a past tense. Affectionate, never mocking, never political.

---

## 4. Speech routing

`config.ts` has no recogniser entry for `ti`, and `ti` is not in `agentLanguages` [V S29].

| Capability | Route (in order) | Evidence |
|---|---|---|
| **Caption ASR** | 1. **YT** captions (none found on sampled clips [M]). 2. Bake-off winner among **Addis AI** Addis Scribe `language=ti` (API, or its open streaming model), **Intron** Sahara (vendor benchmark WER 31.2%), **Omnilingual** `tir_Ethi` (Apache-2.0), **Ethio-ASR** w2v-BERT (WER 35.2 on WAXAL test), and an **own fine-tune** (§7.1). 3. LLM correction pass with HornMorpho attestation; variant-folded output. Measured [M round 4]: Omnilingual 1B **52.0% WER / 19.6% CER** on 40 spontaneous WAXAL test utterances (MMS 71.0 / 29.1; paired −19.0); 60.7 / 28.6 on all 17 Common Voice 24 test clips (6 speakers), where it **wrote 2 clips in Arabic script**. Addis Scribe, Intron and Ethio-ASR not measured | [V S8, S13, S24] |
| **Open ASR** (alignment, scoring) | **Omnilingual** `tir_Ethi` (88.7 h, CER 9.8, Apache-2.0); MMS (CC BY-NC, benchmark only). Real-clip WER: not measured on feed clips. On WAXAL spontaneous speech, the closest set to real speech, Omnilingual 52.0% WER (51.1 after the ሰ/ሠ, ጸ/ፀ fold). It has no language conditioning, so an Ethiopic-only output mask is required (untested) [M round 4] | [V S8] |
| **Live / learner ASR** | Proposed **`liveTarget`** on **Addis Scribe Streaming** (0.32 s or 1.12 s chunks [V S13]) if the bake-off passes and terms allow; else **`chunked`** on the own model. No Deepgram, Azure, Google or AWS route exists [V S3–S5, S7] | [V S13] |
| **ElevenLabs Agents** | **Not possible:** ElevenLabs supports no Tigrinya in Scribe or TTS [V S1, S2]. Okiri's own turn-based loop (chunked recogniser → LLM → TTS), shared with jam, pcm, kea and tw | [V S1, S2] |
| **TTS** | Candidates: **Gemini 3.8 Flash TTS** (lists Tigrinya; Flash-Lite does not) [V S6]; **Addis Voices 2** (Tigrinya voices announced) [V S24]; **edesy.in** (small vendor; claims commercial licence, from $0.07/min; unverified) [V, secondary S24]. **No Azure, Google Cloud or ElevenLabs voice** [V S1, S4]. MMS-TTS `tir` is CC BY-NC [V S13]. Measured [M round 4]: availability only, no audio: Gemini 3.8 Flash TTS is the only commercial voice the round-4 check found (Flash-Lite, ElevenLabs, Azure and Chirp 3 HD have none); Addis Voices was not in that check. MMS-TTS and OmniVoice are non-commercial. Designed or stock voices only; **no cloning of a real person** | [V S6, S13, S24] |
| **Variety in TTS** | Vendor voices are not labelled Eritrean or Tigray [I]; test both varieties' word lists with each voice; reference audio for the pronunciation card is recorded or chosen per variety (§7.3) | [I] |
| **Pharyngeals and gemination in TTS** | Test each voice on a 60-item minimal-pair list (ሀ/ሐ, አ/ዐ, ከ/ኸ, geminate/single); a voice that merges ሐ into h (an Amharic habit) fails | [I] |
| **Pronunciation feedback** | **No vendor** (Azure has no Tigrinya speech locale [V S4]). Okiri's own forced-alignment scorer on Omnilingual, scoring pharyngeal against h or glottal, ejective against plain, geminate against single where that makes another word; prosody feedback only | [V S4, S8]; approach [I] |
| **Translation** | LLM first; **Google Translate** and **Microsoft Translator** both list Tigrinya [V S24]; **Lesan** (English, Tigrinya, Amharic) [V S24]; NLLB-200 (CC BY-NC) as an open baseline only. Azure speech translation lists Tigrinya as a text language [V S4] | [V S4, S24] |

**Bake-off before launch:** Horn-ASR `ti` (1,000 spontaneous utterances, 320 speakers, CC BY-SA
4.0, evaluation only) [V S12]; the WAXAL `tir` test split [V S10]; **40 Eritrean and 40 Tigray
real clips** (news, film, kids' song, comedy, podcast, a regional accent), because WAXAL and
Afrivoice were collected in Ethiopia [I] and may under-serve Eritrean speech; and 50 learner lines
with English words. Score WER and CER **after the `ti` fold** (ሰ/ሠ, ጸ/ፀ only, as the round-4
scorer does [V-doc]) and check separately that ሀ/ሐ, አ/ዐ and ከ/ኸ survive in the output.

---

## 5. LLM quality tier and translation

**Measured quality [M round 4]:** on 40 FLORES-200 `tir_Ethi` devtest sentences (sacrebleu 2.6
chrF++, `round4/score_mt.py`), Okiri's writer model scored **24.5** (95% CI
21.9–27.5) and NLLB-200-distilled-600M 20.9 (18.1–24.1); paired difference +3.6 (+1.3, +6.0). That
beats open MT, but it is the lowest of the five languages, and Google Translate (25.70 in 2024)
was not measured. The measuring agent judges that some of its sentences are likely wrong or
unidiomatic, with Amharic interference a plausible cause [I: to check with a linguist]. Belebele
was not run. **No automatic score can say whether this Tigrinya is acceptable; only the paid
linguist can (§7.3).**

**Signals read today:**
- **FLORES-200, 2024** (arXiv 2404.13813, Table 6): English→Tigrinya chrF++ Claude 3 Opus 23.00,
  Google Translate 25.70, NLLB-54B 26.05; Tigrinya→English 50.60, 51.68, 50.69 [V S22]. Generating
  Tigrinya was weak for every system then; understanding it was much better. The authors flag
  possible contamination.
- **Tigrinya number verbalization** (Gaim and Tesfamariam, arXiv 2601.03403, January 2026): the
  abstract reports "significant gaps" for frontier LLMs [V S22]; a search summary gives Claude Opus
  4.5 65%, Gemini 3 Flash 44% and GPT-5 Mini about 1% [V, secondary; recheck against the paper].
  Numbers, dates and clock times need a rule-based verbaliser, not the LLM (the paper releases one
  [V S22]; licence not read).
- **Benchmarks with Tigrinya:** Belebele `tir_Ethi` (900 questions), FLORES-200, MasakhaNEWS,
  TiQuAD (10.6K QA pairs), TiALD, AfriHate [V S30]. AfroBench publishes per-language results only
  in figures [V S22]; IrokoBench does not include Tigrinya [I].
- **Community models:** TiRoBERTa, TiBERT and TiELECTRA (encoders) [V S13, S30];
  `luel/gemma-3-4b-tigrinya` (Gemma licence, news-tuned) [V S13]; the Qal project
  (`farefaine/tigrinya-pretraining`) [V S12]; `Hailay/entimt-en-tigrinya-mt` (CC BY 4.0 on the card
  but fine-tuned from NLLB-200, which is CC BY-NC: **licence chain fails**) [V S13]. Useful for
  perplexity and attestation checks, not as writers.

**Recommendation (after the round-4 measurement, which ties or beats open MT; Google Translate
was not measured, so "close to the best MT system" is unconfirmed):** the **tier-3 process without the label** (frontier
writer, native-written few-shots per variety, second-model cross-check, round trip, attestation,
review queue for shared items), as `so`, `tw` and `kea`, **plus a variety check** (the output
must not mix Eritrean and Tigray forms in one text) and an **Amharic-leak check**. If the measured
chrF++ is below the best MT system by more than 5 points, shared content (news rewrites, packs,
scenes) should be human-written or MT-plus-post-edit by paid writers (owner decision; §7.3).

**Known failure modes to audit** [I]:
- **Amharic leaking in** (Amharic words, Amharic spellings with ሀ for ሐ, Amharic verb endings): the
  most likely error for models trained on far more Amharic;
- **variety mixing** within a text (ሕጂ and ሕዚ, ጸ and ፀ);
- **gender and number of address** wrong in the plural;
- **calques and invented words**: attestation against FineWeb-2, TLMD and HornMorpho;
- **numbers and dates** verbalised wrongly [V S22];
- **political framing** in news rewrites (naming of parties, forces, regions, the wars).

**Kiri's Tigrinya persona** *(judgement)*: the respectful plural with a new learner until invited
otherwise; gender from the learner's choice; the learner's home variety; mixes English only as a
diaspora speaker would; uses greeting formulas of every faith naturally; **never asks origin,
ethnicity, religion, politics or immigration status**, and declines to discuss the wars beyond
neutral facts.

---

## 6. Cultural sensitivity and community partners

**Sensitivity notes** [I unless marked]:
- **Two countries, one language.** Never present Tigrinya as only Eritrean or only Ethiopian;
  never call Eritrea part of Ethiopia or Tigray part of Eritrea; show both flags only where both
  communities are addressed, otherwise none.
- **The wars.** The 1998–2000 Eritrea–Ethiopia war, the 2020–22 Tigray war (in which Eritrean
  forces took part [I]), displacement and famine, and current tension (titles read today discuss
  military mobilisation and a "war on Eritrea's borders" [V S25]): **never auto-published**; no
  maps of disputed borders; neutral naming; balance across outlet types; comments moderated.
- **Eritrean politics:** the government (PFDJ, ህግደፍ, 59th most frequent word in web text [M]),
  national service, the diaspora 2% tax and opposition media are divisive [I]; never
  auto-published, never joked about.
- **Tigray politics:** the TPLF (ህወሓት), the interim administration, party splits; the same rule.
- **Refugees and asylum:** many learners or their families are refugees; use neutral, dignified
  wording; never ask status; route admin vocabulary (B1) through practical tasks, not stories of
  suffering.
- **Religion:** Orthodox Tewahedo, Catholic, Protestant (including persecuted Pentecostal
  communities in Eritrea [I]) and Muslim life shown evenly; no religious jokes.
- **Abusive comments:** TiALD (13,717 annotated comments from 51 popular channels) exists
  because abuse is common in Tigrinya comment sections [V S12]; Okiri's comment and social
  moderation should use a Tigrinya abuse classifier trained on it (CC BY 4.0, research-only
  warning on the card: **check commercial use** [V S12]).
- **People:** no AI likeness of real people (artists, politicians, creators, cyclists).

**Community partners and sources** (HTTP 200 today unless marked [V S26]). **Neutrality first:**
prefer universities and NLP groups to political or diaspora bodies, and pair any Eritrean partner
with a Tigray one *(judgement)*.
- **Mekelle University** (https://www.mu.edu.et; its ITYOPIS journal has published on Tigrinya
  punctuation differences between Tigray and Eritrea [V, secondary S30]) and **Addis Ababa
  University** (https://www.aau.edu.et), for a paid linguist;
- **Eritrea Institute of Technology** (eit.edu.er did not answer today [V S26]); Eritrean
  institutions are hard to contract from abroad [I];
- **Fitsum Gaim and colleagues** (TLMD, TiQuAD, TiALD, GeezSwitch, the Tigrinya NLP anthology,
  CC BY-SA) [V S12, S30];
- **Lesan AI** (https://lesan.ai): Tigrinya translation, the Horn-ASR test set [V S12, S24];
- **Addis AI** (https://www.addisassistant.com): Tigrinya STT and TTS [V S24];
- **Digital Umuganda** (https://digitalumuganda.com): WAXAL's and Afrivoice's Tigrinya provider
  [V S10];
- **TigrinyaNLP** (https://tigrinyanlp.github.io): open guides for Tigrinya TTS (Piper,
  espeak-ng phonemizer), OCR and spell-checking [V S24];
- **Ge'ez Frontier Foundation** (Keyman keyboards, MIT) [V S20] and **GeezLab**
  (https://geezlab.com) [V S26];
- **Masakhane** (https://www.masakhane.io), **Lacuna Fund** (https://lacunafund.org);
- **Diaspora associations** in Germany, Sweden, Norway and the UK, for heritage-learner outreach
  only, never content review (owner constraint), and only in pairs across the two communities
  [I].

---

## 7. Risks, and what full launch needs that does not exist yet

| Risk | Impact | Mitigation |
|---|---|---|
| **No big-cloud speech vendor** | Captions, live talk, TTS and scoring all depend on small vendors or own models | Addis AI terms; Gemini TTS; Omnilingual fine-tune; bake-off (§7.1) |
| **Variety politics** | Half the audience feels excluded or offended | Home-variety choice, both accepted, neutral content rules (§1, §6) |
| **Amharic leakage** (models, fold tables, keyboards) | Wrong spellings and sounds taught | `ti-fidel-v1` fold table; minimal-pair TTS and ASR tests; Amharic-leak audit |
| **Gemination aid without a lexicon** | Learners learn wrong lengths from the first week | Okiri list checked by the paid linguist; "length not checked" flag |
| **Generated Tigrinya quality** | Content errors | chrF++ 24.5, the lowest of the five, above NLLB-600M (20.9) [M round 4]; tier-3 process; paid writers if weak |
| **Caption ASR on real clips unmeasured, Eritrean speech under-represented in open data** | Wrong captions, Tigray-skewed frequency list | Bake-off split by variety; Eritrean fine-tune data (DataOcean, paid) |
| **No Agents** | No vendor live-call loop | Own turn-based loop (shared) |
| **No iOS keyboard** | Learners cannot type | In-app fidel builder; Keyman (MIT) recommended |
| **Share-alike data** (WAXAL, Horn-ASR, Belebele, FLORES) | Copyleft on derived models | Owner decision (as `african-languages.md` §5.2) |
| **Licence chains** (Ethio-ASR on CC BY-SA data, EnTiMT on NLLB, unlicensed Hugging Face sets) | Unusable models | Benchmark only until checked |
| **Political content and abusive comments** | Trust and safety risk | Never-auto list, outlet balance, TiALD-based moderation |
| **GPL analyser** | Distribution risk | Server only |

### 7.1 Gap-closing resources

What is available online to close each gap, read today. "Commercial OK?" is the licence's answer
for shipping a product or a model trained on it; share-alike and unclear provenance are flagged.

**Speech data (ASR and TTS training and tests)**

| Item | URL | What it is | Licence (commercial OK?) | Size / quality | Gap it closes |
|---|---|---|---|---|---|
| WAXAL `tir_asr` / `tir_asr_v2` | https://huggingface.co/datasets/google/WaxalNLP | Natural speech with transcripts (Digital Umuganda), speaker-disjoint splits | CC BY-SA 4.0 (yes, **share-alike**) [V S10] | 9.87 GB train + 0.92 GB validation + 1.13 GB test labelled, 21.16 GB unlabelled parquet [M]; hours not stated | ASR fine-tune; spoken frequency seed |
| Afrivoice Ethiopia (Tigrinya part) | https://huggingface.co/datasets/DigitalUmuganda/Afrivoice_Ethiopia | The collector's own release; scripted, read and spontaneous registers | Card: CC BY 4.0, gated [V S12]; **conflicts** with WAXAL's CC BY-SA listing [V S10] | ~180 h, 40,689 clips per a repack card (`Professor/tigrinya-speech-data`, CC BY 4.0) [V S12]; likely the same clips as WAXAL [V S12] | ASR fine-tune without share-alike, if the CC BY licence holds |
| Horn-ASR `ti` (Lesan) | https://huggingface.co/datasets/LesanAI/Horn-ASR | **Spontaneous** interview speech, post-edited by native annotators, dialect labels D, L, Z | CC BY-SA 4.0 (evaluation use) [V S12] | 1,000 utterances, 3.44 h, 320 speakers, 500 male / 498 female [V] | **Real-speech bake-off** |
| DataOcean King-ASR-845 | https://dataoceanai.com/datasets/asr/eritrean-tigrinya-speech-recognition-corpus-mobile/ | **Eritrean** Tigrinya read speech on mobile phones | Commercial licence, price on request [V S24] | 54.7 h, 73 speakers (46 male, 27 female) [V] | **Eritrean** speech for the fine-tune and the bake-off |
| Labari `ti-ET` | https://huggingface.co/datasets/labari-voice/tigrinya-speech-ethiopia | Contracted native speakers in Ethiopia, studio, phone and field, with transcripts and translations | Commercial, request access [V S12] | Size not public [V] | Phone-audio robustness; Tigray speech |
| Common Voice `ti` | https://commonvoice.mozilla.org | Crowd read speech | CC0 (yes) [V S9]; the 24.0 release on Mozilla Data Collective forbids re-hosting [V, secondary S9] | 0.7 h recorded, 0.1 h validated, 17 speakers, 4,571 sentences; open for contribution [V] | Tiny; Okiri could sponsor a drive (both varieties) |
| Leyu Tigrinya 2026 | https://huggingface.co/datasets/SoundWaveET/leyu-tigrinya-speech-corpus-2026 | Competition submission | CC BY 4.0 [V S12] | Under 1,000 rows [V] | Small test set |
| Research corpora | Abera and H/Mariam 2018 (130 speakers); Abate et al. 2020 (about 22 h, WER 31.03%); Ghebregiorgis et al. 2024 (30 h, WER 36.01%) | Read speech | Availability and licence not found [V, secondary S31] | As stated [V, secondary] | Ask the authors; evaluation if released |
| Tacotron TTS corpus (Mihreteab et al. 2025) | — | 17.3 h single speaker, MOS 3.41 | Availability not found [V S30] | As stated | Own voice, if released and licensed |
| Unlicensed Hugging Face sets | `badrex/tigrinya-speech` (14,780 utterances, WAXAL repack), `hagos1/tigrinya-mms-tts` (2,115 rows), `Harbidel/tigrinya-asr-merged` (gated) | Repacks and merges | **No licence or unclear (no)** [V S12] | — | Do not use |
| **No Tigrinya single-speaker TTS corpus with a commercial licence** | — | WAXAL has no Tigrinya TTS config [V S10]; BibleTTS has none [V-doc] | — | — | Own voice would need paid recording (§7.3) |

**Speech models**

| Item | URL | What it is | Licence | Quality evidence | Gap |
|---|---|---|---|---|---|
| Omnilingual ASR | https://github.com/facebookresearch/omnilingual-asr | Meta's open ASR | Apache-2.0 (yes) [V-doc] | `tir_Ethi`: 88.7 training h, CER 9.8 [V S8]; WER 48.7% in Intron's monolingual benchmark [V S24] | Alignment, scorer, fine-tune base |
| Addis Scribe Streaming: Tigrinya | https://huggingface.co/addisai/addis-scribe-tigrinya-streaming | 0.6B FastConformer RNNT+CTC, streaming, no punctuation | **OpenMDW 1.1** [V S13] (a permissive model licence [I: read the terms]) | No WER on the card [V]; notes ጸ/ፀ and ሰ/ሠ spelling noise | **Live and caption candidate, self-hostable** |
| Ethio-ASR (Tigrinya) | https://huggingface.co/badrex/Ethio-ASR-tigrinya | w2v-BERT 2.0 fine-tuned on WAXAL Tigrinya | CC BY 4.0, trained on CC BY-SA data (**check**) [V S13] | WER 35.22 on WAXAL test (multilingual 600M) [V] | Candidate |
| Whisper fine-tunes (`Aregay01/*`) | Hugging Face | Many experiments | No licence stated (no) [V S13] | No numbers [V] | — |
| `Samuael/tigrinya-asr-characters` | Hugging Face | Fine-tune of an Amharic phoneme model | Apache-2.0 [V S13] | WER 57.2% on an Amharic set [V] | — |
| MMS-1b-all, MMS-TTS `tir` | https://huggingface.co/facebook/mms-tts-tir | Meta MMS | **CC BY-NC 4.0 (no)** [V S13] | — | Benchmark only |
| Piper / espeak-ng recipes | https://tigrinyanlp.github.io | Open TTS training guides, a Tigrinya phonemizer | Not stated [V S24] | No quality numbers; training cost about $150 on cloud GPU [V] | Own voice pipeline, if data exists |

**Commercial and regional vendors**

| Vendor | Tigrinya offer | Pricing (public?) | Evidence |
|---|---|---|---|
| **Addis AI** | STT (`language=ti`, speaker labels, word timestamps, captions), TTS (Addis Voices 2 with Tigrinya voices); **no Tigrinya translation** | **Not public** ("contact us") | [V S24]; model card [V S13] |
| **Intron** (Sahara) | Tigrinya in its monolingual African ASR benchmark | Not read | Vendor benchmark: Sahara v2.5 WER 31.24, Omnilingual LLM 7B 48.67 [V S24] |
| **Google Gemini TTS** | 3.8 Flash TTS lists Tigrinya; Flash-Lite does not | Per token [I] | [V S6] |
| **Google Translate**, **Microsoft Translator** | Text translation lists Tigrinya | Public per-character pricing [I] | [V S24] |
| **Lesan AI** | English–Tigrinya–Amharic translation | Not public | [V S24] |
| **DataOcean AI** | 54.7 h Eritrean Tigrinya corpus | On request | [V S24] |
| **edesy.in** | Tigrinya TTS, claims a commercial licence | From $0.07/min [V, secondary S24] | Unverified; small vendor |
| Google Cloud STT, Azure STT/TTS, AWS Transcribe, Deepgram, ElevenLabs (Scribe, TTS, Agents) | **No Tigrinya** | — | [V S1–S5, S7] |
| Spitch, Lelapa AI, GhanaNLP (Khaya), AssemblyAI, Gladia, Speechmatics | **No Tigrinya** on the pages read | — | [V S24, absence on pages read] |

**Text, tools, fonts, keyboards**

| Item | URL | What | Licence | Size / quality | Gap |
|---|---|---|---|---|---|
| FineWeb-2 `tir_Ethi` | https://huggingface.co/datasets/HuggingFaceFW/fineweb-2 | Web text | ODC-By 1.0 [V-doc] | 35.0M words; news, politics, church skew [V S14, M] | Lexicon, variants, attestation |
| TLMD | Zenodo record 5139094 [V S12] | Language-modelling corpus | Not read [I] | 40M tokens [V S30] | Extra text |
| TigrinyaLargeText | https://huggingface.co/datasets/mewaeltsegay/TigrinyaLargeText | Articles incl. Haddas Ertra | MIT on card; newspaper rights unclear [V S12, I] | 5.9M words [V] | Eritrean written register |
| OPUS (en–ti) | https://opus.nlpl.eu | Parallel corpora | Per corpus | NLLB 1,398,173; CCAligned 7,658; tico-19 6,142; translatewiki 4,776; wikimedia 475; Tatoeba 111; **no OpenSubtitles** [V S15] | MT checks, glossing; **no subtitle seed** |
| Travis Foundation parallel corpus, HornMT | via the EnTiMT card | Human-collected pairs | Not read [I] | 126,930 and 2,030 pairs [V S13] | Few-shot sources after licence check |
| HornMorpho | https://github.com/hltdi/HornMorpho | Analyser | GPL-3.0 (server only) [V S17] | Tigrinya support older, partly experimental [V] | **Segmenter, lemmas** |
| TiRoBERTa, TiELECTRA, GeezSwitch | https://huggingface.co/fgaim | Encoders, script-language ID | Not read [I] | [V S13, S30] | Language ID (Tigrinya vs Amharic vs Tigre), attestation |
| TiALD | https://huggingface.co/datasets/fgaim/tigrinya-abusive-language-detection | 13,717 annotated YouTube comments | CC BY 4.0 with a research-only warning [V S12] | NeurIPS 2025 [V] | Comment moderation |
| Dictionaries | `hopegeb/English-amharic-Tigrigna-Dict`; Wiktionary | Word lists | MIT; CC BY-SA [V S12, I] | 424 KB [V] | Glossing checks |
| Number verbaliser (Gaim and Tesfamariam 2026) | arXiv 2601.03403 | Rules and open implementation | Paper CC BY-SA; code licence not read [V S22] | — | Numbers, dates, times in TTS and content |
| BGN/PCGN 2007 | NGA romanisation PDF | Place-name romanisation | Public specification [I] | — | Place names |
| Noto Sans Ethiopic, Abyssinica SIL | Google Fonts; SIL | Fonts | OFL 1.1 (yes) [V S18, V-doc] | — | Fonts, tracing outlines |
| Keyman `gff_tigrinya_eritrea` | https://keyman.com/keyboards/gff_tigrinya_eritrea | Phonetic keyboard for iOS and others | MIT [V S20] | v2.0.4, 2025-09-05 [V] | **Input** (no iOS system keyboard [V S19]) |
| GLOCR, TrOCR Tigrinya | Hugging Face | OCR images and models | Not read | 710K text-image pairs [V S30] | **Not** tracing data |

**LLM support signals**

| Item | URL | Finding |
|---|---|---|
| FLORES-200 with Claude 3 Opus | https://arxiv.org/html/2404.13813 | eng→tir chrF++ 23.00 (Google 25.70, NLLB 26.05); tir→eng 50.60 [V S22] |
| Number verbalization | https://arxiv.org/abs/2601.03403 | "Significant gaps" for frontier LLMs [V]; per-model scores via search only [V, secondary] |
| Belebele `tir_Ethi`, FLORES-200 | — | Round-4 measurement [M]: FLORES chrF++ 24.5 against 20.9 (NLLB-600M) on 40 devtest sentences; Belebele not run |
| AfroBench | https://mcgill-nlp.github.io/AfroBench | Closed models lead; per-language data in figures only [V S22] |
| Community LLMs | Hugging Face | Gemma-3-4B Tigrinya (Gemma licence), Qal, many small fine-tunes without cards [V S13] |

### 7.2 Gap table

| Gap | Best available fix | Cost / effort [I] | Residual risk |
|---|---|---|---|
| **Caption ASR on real clips** | Bake-off of Addis Scribe, Intron, Omnilingual, Ethio-ASR on Horn-ASR + 80 clips split by variety; then fine-tune Omnilingual (Apache-2.0) on Afrivoice (if CC BY holds) or WAXAL (if share-alike is approved), plus DataOcean's Eritrean set | Bake-off 3–4 days; DataOcean licence (price unknown); fine-tune 8–12 days + GPU (a few hundred dollars) | Real-clip WER unknown; Eritrean speech thin in open data |
| **Live / learner ASR** | Addis Scribe Streaming as `liveTarget` (API or self-hosted under OpenMDW); else `chunked` own model | 2–3 days | Learner speech unmeasured; vendor terms unknown |
| **Agents (live calls)** | Okiri's own turn-based loop (shared with jam, pcm, kea, tw) | Shared build; 1 day to wire `ti` | Latency higher than Agents |
| **Pronunciation scoring** | Own forced-alignment scorer on Omnilingual with pharyngeal, ejective and gemination checks; 200 attempts rated by the paid linguist | 6–8 days + linguist rating | No vendor benchmark |
| **TTS** | Shortlist Gemini 3.8 Flash TTS and Addis Voices 2; minimal-pair test (ሀ/ሐ, አ/ዐ, ከ/ኸ, geminates) per variety; rule-based number verbaliser in front | 3–4 days | Only two serious vendors; neither labels variety; Addis AI terms unknown |
| **Generated text** | Tier-3 process; native-written few-shots per variety (from BBC/VOA Tigrinya, adapted by the linguist); attestation, round trip, Amharic-leak and variety-mixing checks; Google and Lesan MT cross-checks | 5–7 days + linguist few-shots | chrF++ 24.5, weakest of the five [M round 4]; a short linguist check decides; if weak, paid writers |
| **Frequency list** | Spoken seed (WAXAL), pool captions and radio balanced by variety; web text for checks only | 6–8 days | WAXAL is Tigray-leaning [I] |
| **Segmenter and lemmas** | HornMorpho Tigrinya mode in `lang-nlp`, clitic fallback, coverage test | 4–6 days | GPL (server only); older Tigrinya support |
| **Romanisation and gemination aid** | Deterministic scheme + HornMorpho + an Okiri gemination list for the top 3,000 lemmas | 6–9 days + linguist check | **Cannot be signed without a human expert**; no lexicon exists |
| **Variety handling** | Onboarding choice, variant table, source tagging, variety-labelled content | 3–4 days | Political reading of defaults |
| **Glossing dictionary** | LLM glosses checked against lemmas and NLLB pairs; MIT word list | 2–3 days | Gloss errors at C-levels |
| **Input** | In-app fidel builder with Tigrinya rows; romanised-input converter (incl. informal x for ጸ); Keyman recommended | 4–6 days | — |
| **Tracing data** | Extend the Amharic medians with ቐ, ኸ and -ua forms | 2–3 days (7–10 alone) | OFL-outline legal question; stroke order not standardised |
| **Content supply** | Allowlists from §3, tagged by country and outlet type; official uploads only | 3–4 days | Polarised media; no captions |
| **Moderation** | TiALD-based abuse filter for comments and social | 2–3 days | TiALD research-only warning |
| **Example forms in the map** | Attestation in FineWeb-2 (done for most) + linguist pass | Linguist time | Glosses and unattested forms |

### 7.3 What cannot be closed without a human expert, and the cheapest compliant option

The owner has ruled out a native or volunteer **reviewer panel**. Five things cannot be signed off
from text sources and models alone, because the script does not record the information, the two
varieties disagree, or no open resource exists:
1. the **gemination and sixth-order vowel accuracy** of the reading aid (no lexicon exists);
2. **Okiri's variety policy, spelling table and variant list**, and the unattested example forms
   in the map;
3. **stroke direction** for the traced set;
4. **native-written few-shots** for each variety and a native-rated pronunciation test set;
5. **reference audio per variety** for the pronunciation card, if no vendor voice passes.

**Cheapest compliant option (owner decision):** a **one-off paid engagement of one professional
Tigrinya linguist or certified teacher who works in both varieties** (for example through Mekelle
or Addis Ababa University, or a translation agency with Eritrean and Tigrayan staff), for a fixed
scope: the 500-word aid sample and the 3,000-lemma gemination list, the variant table, the map's
example forms, the stroke-direction sheet, 30–40 few-shot passages (half per variety), and 200
rated pronunciation attempts. About **12–16 working days** of their time [I]. If no single person
is accepted by both communities, split it into **two shorter engagements** (one Eritrean, one
Tigrayan), about the same total days. This is a contractor deliverable, not a standing panel;
after launch, learner reports and automated checks take over (`launch-languages.md` §4.3).

**Voice, if no vendor passes (owner decision):** a paid studio recording of core lesson audio by
contracted speakers of each variety, **used as recordings, not to train a synthetic voice**:
cloning one contracted speaker would create an AI likeness of a real person, which the owner's
rule excludes even with consent *(judgement; owner to confirm)*.

### 7.4 Verdict

**Full launch is feasible with work, not feasible now, and harder than Amharic.**
- **Feasible now:** content supply and demand. Nothing in the feed, music, film, kids or news
  supply blocks a launch.
- **Feasible with work X:** about **120–160 working days** (§8): the ASR bake-off and an own
  fine-tune with Eritrean data, the own live-call loop, the pronunciation scorer, the HornMorpho
  service with a coverage test, the `ti-fidel-v1` normaliser, the variety layer, the gemination
  list and reading aid, the in-app fidel input, tracing additions, the frequency list, the tier-3
  content process, moderation and the allowlists.
- **Not feasible without Y:**
  1. **one paid linguist engagement covering both varieties** (§7.3); without it the reading aid,
     the variant table and the variety policy ship unverified;
  2. **at least one commercially usable speech vendor or self-hosted model that passes the
     bake-off**: Addis AI under acceptable terms (or its OpenMDW streaming model) for ASR, and
     Gemini Flash TTS or Addis Voices for TTS. If none passes, own models plus paid recordings,
     adding about 20–30 days and the recording cost;
  3. **adequate generated Tigrinya**: round 4 measured chrF++ 24.5, above open MT but the lowest
     of the five [M round 4]. A score cannot say whether that is acceptable; if the linguist's
     check of about 50 generated sentences finds it weak, shared content needs paid writers or
     post-editors, a standing cost the owner has not approved.
- **Round 4 strengthens the "not now":** out-of-the-box open ASR is 52–61% WER with a wrong-script
  failure, writing is the weakest of the five, and only one commercial voice (Gemini Flash TTS)
  was confirmed [M round 4]. **Recommendation: hold** until the speech route and the writing
  check pass.

---

## 8. Build checklist (in order, with effort)

Effort in engineer or reviewer days, rough planning figures [I]. Steps marked (shared) reuse
Amharic work if Amharic is built first.

| # | Step | Effort | Depends on |
|---|---|---|---|
| 1 | **Owner decisions** (§0, §1, §7.3): variety policy, paid linguist, share-alike data, vendor contact (Addis AI, DataOcean), launch | — | — |
| 2 | **Add `ti` as a target** (device `TargetLanguageConfig`, server `CONFIG.languages`), script profile, home-variety field | 1–2 days | — |
| 3 | **`ti-fidel-v1` normaliser** (variant folds, never-fold tests against Amharic folds, punctuation, numerals, dates) and fixtures | 2–3 days | 2 |
| 4 | **HornMorpho Tigrinya in `lang-nlp`** with clitic fallback and a 2,000-token coverage test | 4–6 days (shared service) | 2 |
| 5 | **Variety layer:** source tagger, variant table, variety-labelled content, onboarding choice | 3–4 days | 2, 3 |
| 6 | **Reading aid:** romanisation table, HornMorpho gemination path, draft gemination list, "length not checked" flag | 6–9 days | 4 |
| 7 | **Script track:** cards, builder, confusable sets (ሀ/ሐ, አ/ዐ, ከ/ኸ, ቀ/ቐ), variant and two-calendar cards, gate | 4–6 days (shared layer reused) | 2, 6 |
| 8 | **In-app fidel input** with Tigrinya rows; romanised-input converter | 4–6 days (shared builder) | 3 |
| 9 | **Tracing data** additions | 2–3 days (7–10 alone) | 7 |
| 10 | **Linguist engagement:** aid sample, gemination list, variant table, example forms, stroke sheet, few-shots, rated attempts | 12–16 days of their time, in parallel | 5, 6, 9 |
| 11 | **ASR bake-off** (Horn-ASR, WAXAL test, 80 clips by variety, learner lines) | 3–4 days | 3 |
| 12 | **Own ASR fine-tune** (Omnilingual on Afrivoice or WAXAL plus DataOcean) if no vendor passes | 8–12 days | 11 |
| 13 | **Live route** (`liveTarget` on Addis Scribe Streaming or `chunked`) in `config.ts`; own call loop wired for `ti` | 2–3 days | 11 |
| 14 | **TTS shortlist** with minimal-pair and variety tests; number verbaliser in front | 3–4 days | 3 |
| 15 | **Caption pipeline** (winner, LLM correction, span and variety tagging) | 2–3 days | 4, 11 |
| 16 | **Frequency list** (spoken seed, pool, radio; by variety) | 6–8 days | 4, 5, 15 |
| 17 | **Allowlists**, outlet-type tags and the never-auto rules (§6) | 3–4 days | 1 |
| 18 | **Moderation:** TiALD-based abuse filter | 2–3 days | 1 |
| 19 | **LLM setup:** tier-3 process, few-shots per variety, Amharic-leak and variety-mixing audits | 5–7 days | 10, 16 |
| 20 | **Pronunciation scorer** on Omnilingual with pharyngeal, ejective and gemination checks | 6–8 days | 10, 11 |
| 21 | **Concept bundle and content:** 216 rows; A1–B1 first (152 concepts), then B2–C2 | 22–30 days authoring | 10, 19 |
| 22 | **Kiri and voices** (designed or stock voices only) | 2 days | 13, 14 |
| 23 | **Marketing:** accounts, first items through `social-checks` (with the political never-auto list), store listing | 3–5 days | 17, 22 |
| 24 | **Launch audit** | 2 days | all |

**Rough total:** about **120–160 working days** across parallel tracks [I], more than Amharic
(90–125 [V-doc am.md]) because of the variety layer, the missing gemination lexicon, the missing
vendors and keyboard, and the heavier content review. If Amharic is built first, about 20–25 days
of the shared engine work (normaliser framework, script track layer, fidel builder, tracing,
HornMorpho service, scorer) are saved.

---

## 9. Sources (read 8 December 2026)

| Key | Source |
|---|---|
| S1 | ElevenLabs models (no Tigrinya in Eleven v4, v3, Multilingual v2 or Flash; Amharic in v4): https://elevenlabs.io/docs/overview/models |
| S2 | ElevenLabs speech-to-text (no Tigrinya among Scribe languages): https://elevenlabs.io/docs/capabilities/speech-to-text |
| S3 | Deepgram models and languages (no Tigrinya on the page): https://developers.deepgram.com/docs/models-languages-overview |
| S4 | Azure Speech language support (Tigrinya `ti` only in the speech-translation text-language table; no speech-to-text, TTS or pronunciation locale): https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support |
| S5 | Google Speech-to-Text V2 supported languages (no Tigrinya; `am-ET` present): https://docs.cloud.google.com/speech-to-text/v2/docs/speech-to-text-supported-languages |
| S6 | Gemini API speech generation (Tigrinya for Gemini 3.8 Flash TTS, not Flash-Lite TTS): https://ai.google.dev/gemini-api/docs/speech-generation |
| S7 | AWS Transcribe supported languages (no Tigrinya): https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html |
| S8 | Omnilingual ASR per-language results (`tir_Ethi` 88.7 h, CER 9.8): https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/per_language_results_table_7B_llm_asr.csv |
| S9 | Common Voice language stats (`ti`: 0.7 h recorded, 0.1 h validated, 17 speakers, 4,571 sentences, contributable): https://commonvoice.mozilla.org/api/v1/stats/languages ; Common Voice Scripted Speech 24.0 Tigrinya on Mozilla Data Collective (no re-hosting), via search |
| S10 | WAXAL dataset card and file listing (`tir_asr`, `tir_asr_v2`; Digital Umuganda CC BY-SA 4.0; no Tigrinya TTS; parquet sizes measured): https://huggingface.co/datasets/google/WaxalNLP |
| S11 | FLEURS data directory (no Tigrinya; `am_et`, `om_et`, `so_so` present): https://huggingface.co/datasets/google/fleurs/tree/main/data |
| S12 | Hugging Face dataset API and cards: `LesanAI/Horn-ASR`, `DigitalUmuganda/Afrivoice_Ethiopia` (gated), `Professor/tigrinya-speech-data`, `badrex/tigrinya-speech`, `hagos1/tigrinya-mms-tts`, `Harbidel/tigrinya-asr-merged` (gated), `SoundWaveET/leyu-tigrinya-speech-corpus-2026`, `labari-voice/tigrinya-speech-ethiopia`, `mewaeltsegay/TigrinyaLargeText`, `farefaine/tigrinya-pretraining`, `SIMBA9657/haddas-tigrinya-corpus`, `fgaim/tigrinya-abusive-language-detection`, `hopegeb/English-amharic-Tigrigna-Dict`, `FrancophonIA/Dictionnaire_Tigrigna-Francais` |
| S13 | Hugging Face model API and cards: `badrex/Ethio-ASR-tigrinya`, `badrex/Ethio-ASR-multilingual-600M`, `addisai/addis-scribe-tigrinya-streaming`, `Samuael/tigrinya-asr-characters`, `Aregay01/*`, `facebook/mms-tts-tir`, `luel/gemma-3-4b-tigrinya`, `Hailay/entimt-en-tigrinya-mt`, `fgaim/*` (TiRoBERTa, TiELECTRA, GeezSwitch), `Yonatanhaile2026/tigrinya-trocr*` |
| S14 | FineWeb-2 language distribution (`tir_Ethi` 35,040,995 words, 72,033 documents, Bible ratio 0.027; 2,521,276 documents removed by filters): https://raw.githubusercontent.com/huggingface/fineweb-2/main/fineweb2-language-distribution.csv ; the whole train split counted [M] |
| S15 | OPUS API, en–ti corpora: https://opus.nlpl.eu/opusapi/?source=en&target=ti&preprocessing=moses&version=latest |
| S16 | Tigrinya Wikipedia statistics: not read (API rate-limited today) |
| S17 | HornMorpho repository page (GPL-3.0, v5.3.6, 8 April 2026; Tigrinya analysis and segmentation; Kane's dictionary; Leslau 1941 and Sahle 1998; version 4.3 note): https://github.com/hltdi/HornMorpho |
| S18 | Noto Sans Ethiopic on Google Fonts (HTTP 200): https://fonts.google.com/noto/specimen/Noto+Sans+Ethiopic ; licences as in `docs/languages/am.md` S18 |
| S19 | Apple iOS feature availability (Amharic keyboard listed, no Tigrinya): https://www.apple.com/ios/feature-availability/ ; App Store third-party Tigrinya keyboards (GeezIME, EthioType, Tigrinya Keyboard), via search |
| S20 | Keyman GFF Tigrinya-Eritrean keyboard (MIT, v2.0.4, 2025-09-05, iPhone and iPad): https://keyman.com/keyboards/gff_tigrinya_eritrea |
| S21 | Stroke data: as `docs/languages/am.md` S21 (no commercial fidel stroke-order data) |
| S22 | LLM signals: https://arxiv.org/html/2404.13813 (Table 6, Tigrinya chrF++); https://arxiv.org/abs/2601.03403 (number verbalization; per-model scores via search summary); https://mcgill-nlp.github.io/AfroBench |
| S23 | Romanisation: BGN/PCGN 2007 Tigrinya (https://geonames.nga.mil/geonames/GNSSearch/GNSDocs/romanization/ROMANIZATION_OF_TIGRINYA.pdf), UK romanisation systems page, UNGEGN status, via search |
| S24 | Vendors: Addis AI docs (https://docs.addisassistant.com: STT and TTS list Tigrinya, translation does not, no public pricing); Lesan (https://lesan.ai, Tigrinya translator); Intron (https://www.intron.io, monolingual benchmark rows); Spitch, Lelapa, GhanaNLP, AssemblyAI, Gladia, Speechmatics pages (no Tigrinya); DataOcean King-ASR-845 page; edesy.in (via search); Google Translate languages (https://cloud.google.com/translate/docs/languages) and Microsoft Translator language support (both list Tigrinya); TigrinyaNLP (https://tigrinyanlp.github.io) |
| S25 | YouTube search pages (15 queries, about 250 results, `ios/tools/language-readiness/yt_search.py`) and channel search pages (subscriber counts), read by script |
| S26 | Sites fetched for HTTP status: 200 for bbc.com/tigrinya, tigrigna.voanews.com, shabait.com, assenna.com, awate.com, fanabc.com/tigrigna, vaticannews.va/ti.html, informationsverige.se/ti, mu.edu.et, aau.edu.et, lesan.ai, addisassistant.com, masakhane.io, lacunafund.org, digitalumuganda.com, tigrinyanlp.github.io, geezlab.com, keyman.com, hdmona.com; 403 for erena.org; error or no answer for dimtsiweyane.com, tigraitv.com, ena.et, eit.edu.er |
| S27 | Wikipedia, Tigrinya language (speakers, status, dialects, Asmara dialect, phonology, s/s' series, gemination, grammar): https://en.wikipedia.org/wiki/Tigrinya_language |
| S28 | Diaspora figures: Wikipedia articles on Eritreans in Germany, Sweden and Norway and the Eritreans article, via search; ONS FOI response on languages in Leeds (Tigrinya 2,042), via search |
| S29 | Okiri `backend/supabase/functions/_shared/config.ts` (read only): no `ti` recogniser; `ti` not in `agentLanguages` |
| S30 | Gaim, F. and Park, J. C., *Natural Language Processing for Tigrinya: Current State and Future Directions*, arXiv 2507.17974v3 (PDF read: script count, gemination example, input methods, resource table with sizes, ASR and TTS literature); anthology README (CC BY-SA): https://raw.githubusercontent.com/fgaim/tigrinya-nlp-anthology/main/README.md |
| S31 | ASR and TTS literature via S30 and search: Abera and H/Mariam 2018 (W18-3811); Abate et al. 2020 (LREC); Ghebregiorgis et al. 2024; Mihreteab et al. 2025 |
| — | Repository: `docs/african-languages.md`, `docs/omnilingual-vs-mms.md`, `docs/language-expansion.md`, `docs/language-opportunity-research.md`, `docs/launch-languages.md` §2, `docs/non-latin-foundation.md`, `docs/languages/README.md`, `docs/languages/so.md`, `hi.md` and `am.md` (format), `docs/redesign-pass3-notes.md` (round 4), `ios/tools/language-readiness/round4/score_ethiopic_folded.py`, `docs/curriculum/ti.md` |

**Method.** Web pages, API listings and the FineWeb-2 `tir_Ethi` text files (the 130.7 MB train
split and the 1.4 MB test split) were downloaded into a private scratch folder, treated as
untrusted data and parsed with `python3 -I`. No audio or model weights were downloaded, no ASR or
TTS was run and no credits were spent. Nothing in the repository changed except this file and
`docs/curriculum/ti.md`.
