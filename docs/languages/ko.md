# Korean (`ko`): launch readiness brief

**Status:** for owner review, 8 December 2026. Documents only; nothing here changes code.
The concept map is `docs/curriculum/ko.md` (219 concepts, A1–C2, passes `validate.py`),
including the Pre-A1/A1 script track.

**Owner decision, 8 December 2026:** Korean launches at **full launch level**, with no beta label
and content as immersive as French or Spanish; it is in the first non-Latin group, with Russian
(`redesign-pass3-notes.md`, "Non-Latin languages added"). This brief takes that as given and lists
what full launch still needs. The shared non-Latin layer (script cards, fading reading aids,
segmentation plug-ins, tile and romanised answer formats, per-script grading) is the owner's
decision; where another document (`docs/non-latin-foundation.md`, being written in parallel)
specifies it, that document wins on shared mechanics.

**Evidence tags.**
- **[V]** read today (8 December 2026), with the source in §9.
- **[V-doc]** verified in an earlier Okiri study (the file is named).
- **[I]** my knowledge or judgement, to be checked.

---

## 0. Summary

**Korean is rich in vendors and content. The work is in the script track, the speech levels, and
segmenting an agglutinative language for tap-to-learn and grading.**

**Demand.** Korean is Duolingo's sixth-largest course from English (11.9M learners) and sixth
across all source languages (37.8M) [V-doc: `language-opportunity-research.md` S1]; it is among
the fastest-growing [V-doc: same]. US home speakers: 1.09M [V-doc: same].

**Every speech capability has a commercial vendor:**
- **Captions:** YouTube captions (manual and automatic), then ElevenLabs Scribe, which puts Korean
  (`kor`) in its "Good" bucket (>10% to ≤20% WER) [V S1]. WER overstates errors for Korean,
  because one spoken word carries particles and endings; Okiri measures CER [I].
- **Live ASR:** Deepgram Nova-3 lists Korean (`ko`, `ko-KR`) in its monolingual set and in its
  multilingual code-switching set (`multi`) [V S3].
- **TTS:** ElevenLabs v4 family, v3 and Multilingual v2 all list Korean [V S2]; the voice library
  has many native voices labelled `ko-seoul` or `ko-standard` [V S8]; Azure `ko-KR` has standard,
  multilingual and HD voices [V S4].
- **Pronunciation assessment:** Azure lists `ko-KR` among its 33 pronunciation-assessment locales
  [V S4], a benchmark; the owner chose MMS-based scoring for every language.
- **Open ASR:** Omnilingual `kor_Hang`: 5,711.6 training hours, CER 5.8 [V S5]; MMS covers `kor`
  for ASR, TTS and language ID [V S6].
- **Okiri config:** `ko` is in neither `agentLanguages` nor `recognisers` [V S7].

**The real work:**
1. **The script track** (Hangul in days, not weeks) with finger tracing and reading aids that fade
   by mastery (map, § Script track).
2. **Speech levels** tagged on every generated line and graded with social reasons (map,
   § Proving content and grading).
3. **Morpheme segmentation** for tap-to-learn, the frequency list and grading (§E).
4. **Spelling against sound:** the pronunciation-spelling layer for the A2 sound changes.

**What full launch still needs, in order** (§8): native review (owner decision pending on paid
reviewers); the Korean analyser and spoken frequency list; the script-track cards and tracing
data; a `ko` recogniser entry after a bake-off, and an Agents test; allowlists; few-shots with
speech-level tags; the pronunciation card.

---

## 1. Dialect and orthography

- **Variety taught:** Standard Korean as spoken in Seoul (표준어), with the spoken forms natives
  use from A1: the ㅐ/ㅔ merger, particle dropping, contractions such as 뭐, 거, 근데, -대요 (map,
  header) [I].
- **Speech levels taught explicitly:** haeyo produced from A1, hapnida from A2, banmal recognised
  at A2 and produced at B1; honorific -(으)시- and honorific words from A2 (map, header).
- **Orthography:** the 1988 Hangeul orthography maintained by the National Institute of the
  Korean Language (NIKL); NIKL's Standard Korean Dictionary as spelling reference
  (https://stdict.korean.go.kr, HTTP 200 today [V S17]).
- **Accepted:** spacing errors (shown as notes), ㅐ/ㅔ spelling slips, common non-standard loanword
  spellings, chat abbreviations in informal tasks. **Recognition only:** regional dialects
  (Gyeongsang, Jeolla, Chungcheong; Jeju subtitled), the northern standard, literary grammar,
  Hanja in headlines.
- **Romanisation:** the Revised Romanization of Korean (2000) [I], shown only in the script track
  and on request (map, § Reading aids).
- **Name in the app:** "Korean" / 한국어.

---

## 2. Frequency list plan

**Principle: real speech first**, as `lingala-frequency.md` did. The list is server-side, never
shown, and ranks **morphemes and dictionary stems** from the analyser (§E), with particles and
endings counted as grammar.

### 2.1 Sources, in build order

| # | Source | What it gives | Size | Licence | Use |
|---|---|---|---|---|---|
| 1 | **Okiri pool captions** (manual Korean captions first, then YouTube automatic captions through Supadata) | What learners actually hear: variety shows, vlogs, dramas, news | Target ≥ 3M eojeol [I] | Counting only, never redistributed [I] | Primary ranking source once large enough |
| 2 | **NIKL Modu Corpus** (모두의 말뭉치): spoken corpus and daily-conversation corpus | Transcribed real speech | Large [I] | Download by online agreement after approval; published as open to researchers and developers [V, secondary S15]; **commercial use not confirmed** | Seed ranking **if** the agreement allows commercial derived lists; otherwise internal checking only |
| 3 | **NIKL 2003 learner vocabulary list** (한국어 학습용 어휘 목록) | 5,965 words in grades A/B/C, ranked by the 2002 frequency survey | 5,965 | Korea Open Government Licence type 1 (attribution) [V S13] | Level check for the A1–B1 bands; can be bundled with attribution |
| 4 | **Korean Basic Dictionary** (한국어기초사전, krdict) | Learner dictionary with grades, definitions, open API | ~50K entries [I] | CC BY-SA 2.0 KR per its policy [V, secondary S14; one mirror says 3.0] | Glosses cross-check, level hints; share-alike applies only to files derived from it (`vocabulary-frequency-plan.md` §1.2 logic) |
| 5 | **AI Hub** (aihub.or.kr, HTTP 200 [V S17]) conversational speech sets, for example KsponSpeech | Spontaneous speech with transcripts | ~1,000 h [I] | AI Hub terms; some sets restricted to Korean nationals or non-commercial use [I] | ASR evaluation only unless terms allow more |
| 6 | **OpenSubtitles `ko`** (OPUS) | Film and TV dialogue | Large [I] | Subtitle rights unclear | Volume source, down-weighted [I] |
| 7 | **FLEURS `ko_kr`** | Read speech | Small | CC BY 4.0 [V S12] | ASR test material |
| 8 | **Zeroth-Korean** | Read speech, 51.6 h of transcribed training audio | 51.6 h | CC BY 4.0 [V S12] | ASR test and alignment material |
| 9 | **Common Voice `ko`** | Read speech | 2.3 validated h, 219 speakers [V S11] | CC0 | Smoke tests only |

### 2.2 What to build first

1. **Analyser** (§E): Kiwi, with MeCab-ko as cross-check. Split eojeol into stem + particles +
   endings; lemmatise verb and adjective stems to the -다 form; keep the 하다 noun-verbs as
   units. **Effort:** 3–4 days [I].
2. **First list** from source 1 (pool) plus source 2 if cleared; otherwise pool plus FLEURS and
   Zeroth transcripts, checked against the NIKL 2003 grades. **Effort:** 2–3 days.
3. **Loanword and English-span tagging:** loanwords in Hangul are Korean vocabulary
   (`loanwords-and-konglish`); English written in Latin letters inside captions is tagged as a
   span and not counted. **Effort:** 1 day.
4. **Hand lists pinned:** both number systems and counters, particles and endings (as grammar),
   honorific verbs and nouns, kinship terms, greetings and set phrases.

---

## E. Engine requirements (non-Latin script)

Korean uses the shared non-Latin components (as Russian in `docs/languages/ru.md` §E) with one
difference that drives most of the work: it is agglutinative, so taps, counts and grading run on
morphemes from an analyser, not on space-separated words. Hangul is an alphabet written in
syllable blocks, left to right.

### E.1 Tokeniser, segmenter and lemmatiser

Server-side; tap-to-learn segments are cached per clip and article version.

- **Kiwi** (`kiwipiepy` 0.25.1, Apache-2.0 [V S9]): first choice; fast, pure pip install,
  handles spoken and online text [I].
- **MeCab-ko** through `python-mecab-ko` 1.3.7 (BSD-3-Clause [V S9]) with mecab-ko-dic
  (Apache-2.0 [I]): cross-check and fallback.
- **Avoid shipping:** KoNLPy 0.6.0 (GPL-3.0 [V S9]) and soynlp (GPL-3.0 [V S9]); usable for
  internal experiments only.
- **What a tap returns:** the eojeol split into stem + particles + endings, the dictionary form
  (가다 for 갔어요), the gloss, the speech level of the ending, and the pronunciation spelling.

### E.2 Reading aids: romanisation and pronunciation spelling

- **Revised Romanization (2000)** implemented in-house from the official rules (small and
  deterministic) [I]; `korean-romanizer` is GPL-3.0 [V S9] and not used; `hangul-romanize` has no
  licence metadata on PyPI [V S9] and is not used until checked.
- **Pronunciation spelling** (같이 → [가치]) from a G2P: `g2pk` / `g2pk2` (Apache-2.0 [V S9])
  apply the standard pronunciation rules; reviewed against the NIKL dictionary's pronunciation
  field for the top 5,000 words [I].
- **Fade rules:** map, § Reading aids.

### E.3 Normalisation for grading

- **Unicode NFC** for comparison; Hangul syllables decomposed to jamo (NFD, or `jamo` 0.4.1 /
  `hgtk` 0.2.1, both Apache-2.0 [V S9]) for partial credit and typo detection (one wrong jamo is
  a spelling note, not a wrong answer).
- **Spacing-insensitive** comparison, with spacing differences shown as notes.
- **ㅐ/ㅔ, ㅙ/ㅚ/ㅞ** and sound-change spellings: spelling notes, never grammar errors.
- **Contractions** treated as equal: 뭐/무엇, 거/것, 그럼/그러면, 근데/그런데, 돼요/되어요, 해요/하여요.
- **Speech-level matching:** the expected level is part of the answer key; a different level is
  scored by the rules in the map (§ Proving content and grading).
- **Particles:** optional where natives drop them (casual tasks).
- Compatibility jamo (ㄱ U+3131) and conjoining jamo (U+1100) normalised before comparison.

### E.4 Input and answer formats

- **Tiles** at A1–A2 for particles and endings (stem tile + particle tile), and for word order.
- **Typed Hangul** through the iOS Korean keyboards (two-set 두벌식 and ten-key 천지인) [I];
  romanised input only inside the script track.
- **Speaking** through the speech stack; **tracing** for the script track.

### E.5 Layout, direction and fonts

**RTL:** none. **Line breaking:** Korean wraps by eojeol (keep-all) in captions so words are not
split mid-word [I].

**Fonts:** Apple SD Gothic Neo (iOS system font for Korean) [I]; Noto Sans KR / Noto Sans CJK
(SIL OFL 1.1) [I] or Pretendard (OFL 1.1) [I] for marketing and the web site. Tracing guides need a
font with clean, upright strokes (Noto Sans KR) [I].

### E.6 Finger-tracing data

- **Hangul Writer** (`hangul-writer` 1.0.1 on npm, MIT [V S10]): a fork of Hanzi Writer (MIT [V
  S10]) with stroke medians for all 51 jamo and generated data for all 11,172 syllables; its
  author says the stroke orders were cross-checked against Adam Stone's diagrams and that all
  data was created for the project [V S10]. Published in October 2026 with no track record: audit
  every jamo against a Korean school primer before use [I].
- **hangeul-stroke-order** (Adam Stone, CC BY-SA 4.0 [V S10]): SVG diagrams for 35 of 40 letters;
  reference for checking, not data to ship (share-alike on the images).
- **Fallback:** author medians for the 40 jamo in the Hanzi Writer format (2 days), composing
  syllables by rule as Hangul Writer does.
- The tracing engine itself is shared across scripts (Hanzi Writer's matcher, MIT); on iOS it runs
  in a lightweight web view or is ported to Swift (`non-latin-foundation.md`, if present) [I].

### E.7 Feed cards

**Feed cards that apply:** the standard set (word taps, phrase cards, pronunciation card, music,
news, discover) plus script cards (letter, block-building, confusable pairs, tracing,
sound-change reveal) and a speech-level card ("same sentence in banmal, haeyo and hapnida").

---

## 3. Content sources for the feed and marketing

Subscriber counts were read from YouTube's channel search results today [V S16]; rounded. Every
channel is a candidate for the allowlist, to be checked by a reviewer.

### 3.1 YouTube by category

| Category | Channel | Subscribers [V S16] | Level | Notes |
|---|---|---|---|---|
| Learner | Talk To Me In Korean (`@talktomeinkorean`), Talk To Me In 100% Korean (`@TalkToMeIn100Korean`) | 2.16M, 68.3K | A1–B1 | The second is all-Korean comprehensible input |
| Learner | GO! Billy Korean (`@GoBillyKorean`), Korean Unnie (`@KoreanUnnie`), Korean with Miss Vicky (`@KoreanwithMissVicky`), Daily Korean with Jaerim (`@DailyKoreanwithJaerim`) | 831K, 1.28M, 601K, 135K | A1–B1 | English-medium; clip the Korean parts |
| Children | 핑크퐁 (`@핑크퐁`), Hogi (`@Hogi_Korean`), Pororo Korean Official (`@뽀로로공식채널`), EBS 키즈 (`@EBSKids`) | 16.7M, 5.69M, 8.29M, 5.04M | A1–A2 | Songs and cartoons; very clear speech |
| News | YTN (`@ytnnews24`), MBCNEWS (`@MBCNEWS11`), SBS 뉴스 (`@sbsnews8`), JTBC News (`@jtbc_news`), KBS News (`@newskbs`) | 5.44M, 6.22M, 5.32M, 4.93M, 3.75M | B1–C1 | Note: `@SBSNews` (660K) is Australia's SBS, not Korean |
| Variety | SBS Running Man (`@SBSRunningMan`), 워크맨-Workman (`@workman`), KBS WORLD TV (`@kbsworldtv`) | 3.36M, 4.32M, 20.6M | B1–C1 | Captions on screen help; fast banmal |
| Comedy | 피식대학 Psick Univ (`@피식대학`), 숏박스 (`@shortbox`), 침착맨 (`@ChimChakMan_Official`) | 2.84M, 4.07M, 3.36M | B2–C1 | Sketches, dialects, slang; review content rules (§6) |
| Cooking | 백종원 PAIK JONG WON (`@paik_jongwon`), Maangchi (`@Maangchi`) | 5.8M, 6.53M | A2–B1 / A1 | Maangchi is mostly English; use Korean segments |
| Food | Eat with Boki (`@EatwithBoki`) | 11.1M | A1 | Little speech; mukbang clips for food vocabulary |
| Culture (bilingual) | 영국남자 Korean Englishman (`@koreanenglishman`) | 6.18M | A2–B2 | Korean and English mixed; tag spans |
| Radio | KBS 1라디오 (`@KBS_1Radio`), KBS CoolFM (`@KBS_CoolFM`), YTN 라디오 (`@ytnradio`) | 1.4M, 1.5M, 945K | B1–C1 | Talk radio and interviews |

### 3.2 Radio and TV

- **KBS** (public broadcaster; https://www.kbs.co.kr and https://news.kbs.co.kr, HTTP 200 [V S17]),
  **KBS World** (https://world.kbs.co.kr, 200), **MBC** (https://imnews.imbc.com, 200; the main
  www.imbc.com did not answer the script), **SBS** (https://www.sbs.co.kr, 200), **JTBC**
  (https://news.jtbc.co.kr, 200), **YTN** (https://www.ytn.co.kr, 200), **EBS**
  (https://www.ebs.co.kr, 200; educational TV).
- Drama and film clips only from official channels (KBS, MBC, SBS, JTBC, tvN), with the two-line
  lyric and clip-length rules of `social-song` and the feed [I].

### 3.3 News outlets (for `social-news` and the News feed type)

All returned HTTP 200 today [V S17]:
- **Yonhap** https://www.yna.co.kr (national news agency) and the broadcasters above: first choice.
- **Hankyoreh** https://www.hani.co.kr, **Kyunghyang** https://www.khan.co.kr (centre-left);
  **Chosun Ilbo** https://www.chosun.com, **JoongAng** https://www.joongang.co.kr, **Dong-A**
  https://www.donga.com (centre-right) [I on leanings]. Balance on political stories.
- **BBC News Korean** https://www.bbc.com/korean and **VOA Korean** https://www.voakorea.com.
- **Easy news:** no Korean equivalent of NHK Easy found [I]; Okiri's graded rewrites fill A2–B1.

Per `redesign-pass3-notes.md`, news and discover come from Perplexity search with cited outlets;
this list is the allowlist and trust ranking.

### 3.4 Music scene and artists

K-pop is the main reason many learners start [I]. Official channels found today [V S16]: HYBE
LABELS (`@HYBELABELS`, 83.4M), BANGTANTV (`@BTS`, 86.6M), 1theK (`@1theK`, 25.1M), Mnet K-POP
(`@Mnet`, 22.8M), KBS Kpop (`@KBSKpop`, 10.5M), NewJeans (8.74M). Ballads, indie and hip-hop
(heavy slang, B2–C1) too. Lyrics mix English; tag spans. Embed official uploads only; two-line
lyric limit (`social-song`). K-pop fandoms are protective; never mock idols or fandoms (§6).

### 3.5 Podcasts

- Talk To Me In Korean's podcasts and "Talk To Me In 100% Korean" (learner, A2–B2) [I].
- Korean talk and current-affairs podcasts are popular and often political [I]; never
  auto-published (§6). Radio-show YouTube uploads (§3.1) are the safer B2–C1 source.

### 3.6 Marketing fit

- **Audiences** [I]: K-pop and K-drama fans (the largest group, young); heritage learners; people
  moving to Korea for work or study; partners in mixed families; travellers.
- **Competition:** Duolingo, Talk To Me In Korean, LingoDeer and others teach Korean [I]; Okiri's
  edge is real clips with taps, speech-level teaching and live talk.
- `social-viral` hooks: what the drama line really means (banmal against haeyo), why 했어요 sounds
  like [해써요], counters, -대요 contractions. Affectionate, never mocking.

---

## 4. Speech routing

| Capability | Route (in order) | Evidence |
|---|---|---|
| **Caption ASR** | 1. **YT** manual captions, then automatic. 2. **ElevenLabs Scribe v3** (Korean "Good", >10–≤20% WER). 3. **Deepgram Nova-3** `ko`. 4. **Azure** `ko-KR`. 5. **Own:** Omnilingual `kor_Hang`. Score CER, not WER | [V S1], [V S3], [V S4], [V S5]; YT automatic Korean captions [I] |
| **Open ASR** (alignment, scoring) | **Omnilingual** `kor_Hang` (5,711.6 h, CER 5.8, Apache-2.0); **MMS** `kor` (CC BY-NC, benchmark only) | [V S5], [V S6] |
| **Live / learner ASR** | Not yet in `speak.routing.recognisers` [V S7]. Candidates: (a) **Deepgram Nova-3 `multi`**, which now lists `ko` [V S3]; if it returns per-word language tags for Korean, set `ko: "liveTagged"` (learners mix English and Korean); (b) **Nova-3 `ko`** as `liveTarget`; (c) **Scribe Live** (realtime) [I]. The `config.ts` comment still calls `multi` a 10-language set; Deepgram now lists 60+ codes, so test per-word tags | [V S3]; per-word tags to test [I] |
| **Code-switching** | Learner Korean with English spans; natives mix English loans in Hangul (counted as Korean) and occasional English phrases (spans). LLM span pass after every session, as every tier | [I] |
| **ElevenLabs Agents** | Not in `agentLanguages` [V S7]. Korean has not been tested by creating a test agent; test before launch; until then the chunked journal path | [V S7] |
| **TTS** | 1. **ElevenLabs v4** (v4 Turbo or Flash for live). Library voices found today with Seoul or standard labels: Taehyung (young male), JiYoung (warm female, Seoul), Yooni (clear female, Seoul), Han Aim (casual conversational female), Harry Kim (conversational male), JISOO (news-style female), Teo (calm male), Rumi Oh (news and reading female) [V S8, read-only, no credits]. Casual voices for banmal scenes, clear ones for teaching. 2. **Azure** SunHi, InJoon, Hyunsu (multilingual), JiMin, SeoHyeon, and HD voices. 3. **MMS-TTS** `kor` (CC BY-NC; benchmark only) | [V S2], [V S8], [V S4], [V S6] |
| **Pronunciation feedback** | **MMS-based scoring at the Practice level** (owner decision), Omnilingual as the commercial replacement. Scored: the three-way stop contrast (word level), ㅓ/ㅗ and ㅡ/ㅜ, missing linking and nasalisation in reading-aloud items. Feedback only: phrase intonation, ㅐ/ㅔ (merged). Azure `ko-KR` assessment as a benchmark | Owner decision [V-doc: `redesign-pass3-notes.md`]; [V S4]; approach [I] |
| **Translation** | LLM first; Google Translate and DeepL as cross-checks (both support Korean [I]); Papago as an extra check [I] | [I] |

**Bake-off before launch:** 40 real clips (news, variety with on-screen captions, vlogs, a drama
scene in banmal, a Busan-accent clip), 40 FLEURS `ko_kr` sentences and 50 learner lines; systems:
YT captions, Scribe v3, Deepgram Nova-3 (`ko` and `multi`), Azure, Omnilingual. Score CER, the
CER on particles and endings separately, and English-span tagging.

---

## 5. LLM quality tier and translation

**Recommendation: tier 2, "frontier writer", with no label** (`launch-languages.md` §2.4).
Korean's 2023 LLM/MT ratio was 0.90 [V-doc: `language-expansion.md`, row 24], below the tier-1
rule (within 5% of the best MT system). Current frontier models are strong in Korean [I], so
tier 2 is a writing rule, not a quality warning.

**Known failure modes** [I], checked by automated audits:
- **speech-level drift** inside one dialogue (haeyo, then banmal, then hapnida) and wrong
  honorifics (-시- on the speaker's own actions, missing -시- for an elder): the speech-level tag
  on every line, checked by a second model;
- **translationese** (too many pronouns 당신 and 그녀, explicit subjects, literal English idioms);
- **unnatural written style in dialogue** (-ㄴ다 in speech);
- **wrong counters and number systems**;
- **spacing and loanword spelling** inconsistency.

**Kiri's Korean persona** *(judgement)*: haeyo with the learner by default, the learner's name
plus 씨 or no address term (never 당신); offers to switch to banmal only if the learner asks and
is at B1 or above; explains speech levels when it uses them.

**Translation:** Google Translate, DeepL and Papago support Korean [I]; cross-checks only.

---

## 6. Cultural sensitivity and community partners

**Sensitivity notes** [I]:
- **Hierarchy and age** shape every exchange; teach speech levels as respect, not as strictness.
- **Inter-Korean politics, the Japanese colonial period, comfort women, Dokdo/Takeshima, the
  Korean War**: never auto-published; neutral, sourced treatment only.
- **Domestic politics** (party conflict, impeachments, gender politics online): never
  auto-published; balanced outlets.
- **K-pop and fandoms:** no mockery of idols, no dating rumours, no "fan war" content.
- **Mental health, beauty standards and exam pressure:** handle with care; no glamorising.
- **The northern standard and North Korean speakers:** respectful; no caricature.
- **Dialects:** affectionate (Busan and Jeolla speech are loved on TV), never the butt of jokes.
- **Food and customs:** no exoticising (dog meat clichés, "weird food" framing are out).
- **Names:** family name first; 씨 never with one's own name.

**Community partners:** Korean-language teachers at King Sejong Institutes and university
programmes as potential paid reviewers [I]; NIKL as the reference for spelling and pronunciation (a
source, not an endorser); Korean creators for clip permissions.

---

## 7. Risks, and what full launch needs that does not exist yet

| Risk | Impact | Mitigation |
|---|---|---|
| **Speech-level errors** in generated content | Rude or odd Korean, noticed at once | Level tag on every line; second-model check; few-shots per level |
| **Segmentation errors** in tap-to-learn | Wrong glosses on particles and endings | Kiwi with MeCab-ko cross-check; cache; report button |
| **Romanisation dependence** | Learners who never read Hangul | Script gate; per-letter fade |
| **Tracing data quality** (new, unproven Hangul Writer) | Wrong stroke order taught | Audit all jamo; own medians as fallback |
| **Corpus licences** (Modu, AI Hub) | Legal exposure if derived lists ship | Use KOGL and CC sources for anything shipped; ask NIKL |
| **Agents untested** | Calls may not run on Agents | Test now; chunked path fallback |
| **Sensitive history and politics** | Trust and reputational risk | Never-auto list; native review of samples |
| **Example forms unverified** (every form in the map is [I]) | Errors in core content | Native verification first |

**Full launch needs, none of which exist yet:** native review; analyser and spoken frequency list;
script cards, tracing data and the gate; bake-off results and the `ko` recogniser entry; Agents
test; allowlists and never-auto rules; few-shots with level tags; the pronunciation card;
content for 219 concepts; store listing and the Korean social accounts.

---

## 8. Build checklist (in order, with effort)

Effort in engineer or reviewer days, rough planning figures [I].

| # | Step | Effort | Depends on |
|---|---|---|---|
| 1 | **Native review** of the map's forms and judgement calls (owner decision: paid reviewer or automated checks plus learner reports) | 3–5 days reviewer time | — |
| 2 | **Add `ko` to the language config** (device `TargetLanguageConfig`, server `CONFIG.languages`): Hangul, keep-all line breaking, speech-level field | 1 day | — |
| 3 | **Analyser service** (Kiwi + MeCab-ko), tap payload with stem, gloss, level and pronunciation spelling | 3–4 days | 2 |
| 4 | **Script track:** cards, confusable drills, gate rule, per-letter romanisation fade | 5–7 days (shared non-Latin layer reused) | 2 |
| 5 | **Tracing data:** audit Hangul Writer or author 40 jamo; block proportions for the top 100 syllables | 2–3 days | 4 |
| 6 | **Agents test** for `ko`; record next to `agentLanguages` | 0.5 day | 2 |
| 7 | **Allowlists** from §3, reviewed; level band and speech-level tags | 2 days | 1 |
| 8 | **Caption pipeline:** YT through Supadata, Scribe fallback, LLM correction, English-span tagging | 1–2 days | 3 |
| 9 | **Frequency list** (licence checks, pool, Modu if cleared, NIKL grades) | 5–7 days | 3, 8 |
| 10 | **Bake-off** → set `speak.routing.recognisers.ko` | 2–3 days | 8 |
| 11 | **LLM setup:** few-shots per speech level, level tag, honorific and counter audits | 3 days | 1, 9 |
| 12 | **Grader rules:** jamo diff, spacing, contractions, particle dropping, level matching | 3–4 days | 3 |
| 13 | **Concept bundle and content:** load 219 rows; author A1–B1 first (150 concepts), then B2–C2 | 18–25 days authoring plus review | 1, 11, 12 |
| 14 | **Kiri and Agents:** persona, voices, scenarios with level rules | 2 days | 6, 10, 11 |
| 15 | **Pronunciation card:** MMS or Omnilingual scoring, reference audio | 4–6 days | 9 |
| 16 | **Marketing:** Korean accounts, first items through `social-checks` with the never-auto rules, store listing | 3–5 days | 7, 14 |
| 17 | **Launch audit:** native sample review of every content type | 2 days | all |

**Rough total:** about 60–85 working days across parallel tracks [I]. The script-track engine,
tracing engine and fading rules are shared with the other non-Latin languages and are counted here
only for their Korean data.

---

## 9. Sources (read 8 December 2026)

| Key | Source |
|---|---|
| S1 | ElevenLabs speech-to-text accuracy buckets (Korean `kor` in "Good (>10% to ≤20% WER)"; Hindi `hin` in "High Accuracy (>5% to ≤10% WER)"): https://elevenlabs.io/docs/capabilities/speech-to-text |
| S2 | ElevenLabs models (Korean `ko` in the Eleven v4 family list, the Eleven v3 list and Multilingual v2's 29 languages): https://elevenlabs.io/docs/overview/models |
| S3 | Deepgram models and languages (Nova-3 multilingual list includes `ko`; Nova-3 monolingual `ko`, `ko-KR`): https://developers.deepgram.com/docs/models-languages-overview |
| S4 | Azure Speech language support: `ko-KR` STT; TTS SunHi, InJoon, HyunsuMultilingual, BongJin, GookMin, Hyunsu, JiMin, SeoHyeon, SoonBok, YuJin, HD voices; `ko-KR` among 33 pronunciation-assessment locales: https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support |
| S5 | Omnilingual ASR per-language results (`kor_Hang` 5,711.6 h, CER 5.8): https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/per_language_results_table_7B_llm_asr.csv |
| S6 | MMS coverage table (`kor`: ASR, TTS, LID): https://dl.fbaipublicfiles.com/mms/misc/language_coverage_mms.html |
| S7 | Okiri `backend/supabase/functions/_shared/config.ts`, `speak.routing` (read only): `ko` in neither `agentLanguages` nor `recognisers` |
| S8 | ElevenLabs voice library through the ElevenLabs connector (language `ko`, professional voices, sorted by use; read-only, no credits): 40 voices on the first page, more available |
| S9 | PyPI metadata: `kiwipiepy` 0.25.1 (Apache-2.0), `python-mecab-ko` 1.3.7 (BSD-3-Clause), `konlpy` 0.6.0 (GPL-3.0+), `soynlp` (GPL-3.0), `korean-romanizer` 0.28.0 (GPL-3.0+), `hangul-romanize` 0.1.0 (no licence field), `g2pk` 0.9.4 and `g2pk2` 0.0.3 (Apache-2.0), `jamo` 0.4.1 (Apache-2.0), `hgtk` 0.2.1 (Apache-2.0): https://pypi.org/pypi/<name>/json |
| S10 | Hangul Writer README and licence (MIT; all 51 jamo and 11,172 syllables; data created for the project, cross-checked against hangeul-stroke-order): https://github.com/mirodn/hangul-writer ; npm `hangul-writer` 1.0.1 (MIT, created 8 October 2026) and `hanzi-writer` 3.7.3 (MIT): https://registry.npmjs.org/ ; hangeul-stroke-order (CC BY-SA 4.0, 35 of 40 letters): https://github.com/MagisterAdamus/hangeul-stroke-order |
| S11 | Common Voice language stats (`ko`: 2.3 validated hours, 219 speakers): https://commonvoice.mozilla.org/api/v1/stats/languages |
| S12 | Hugging Face: FLEURS `data/ko_kr` present (CC BY 4.0): https://huggingface.co/api/datasets/google/fleurs/tree/main/data ; Zeroth-Korean (CC BY 4.0, 51.6 h training audio): https://huggingface.co/datasets/Bingsu/zeroth-korean |
| S13 | NIKL learner vocabulary list (2003; 5,965 words, grades A/B/C 982/2,111/2,872; KOGL type 1): https://www.korean.go.kr/front_eng/down/down_02V.do?etc_seq=70 (via search) |
| S14 | Korean Basic Dictionary licence (CC BY-SA 2.0 per a dataset card citing the dictionary's policy; the card's metadata says 3.0): https://huggingface.co/datasets/hac541309/basic_korean_dict ; open API: https://krdict.korean.go.kr (did not answer the script today) |
| S15 | NIKL Modu Corpus access (online agreement and approval; open to researchers and developers): NIKL newsletter https://www.korean.go.kr/nkview/news_pdf/2022_7.pdf (via search; commercial terms not found) |
| S16 | YouTube channel search result pages (channel filter), parsed by script for titles, handles and subscriber counts |
| S17 | Sites fetched by script for HTTP status: yna.co.kr, news.kbs.co.kr, imnews.imbc.com, news.sbs.co.kr, news.jtbc.co.kr, hani.co.kr, chosun.com, joongang.co.kr, donga.com, khan.co.kr, ytn.co.kr, world.kbs.co.kr, korean.go.kr, stdict.korean.go.kr, kli.korean.go.kr, corpus.korean.go.kr, aihub.or.kr, ebs.co.kr, bbc.com/korean, voakorea.com, kbs.co.kr, sbs.co.kr (all 200); krdict.korean.go.kr, topik.go.kr, imbc.com (no answer) |
| S18 | NIKL International Standard Curriculum for Korean (development 2010–2017): https://www.korean.go.kr/nkview/nklife/2018_2/28_0202.pdf (via search) |
| — | Repository: `docs/language-opportunity-research.md`, `docs/language-expansion.md` (row 24), `docs/launch-languages.md` §2, `docs/vocabulary-frequency-plan.md`, `docs/lingala-frequency.md`, `docs/redesign-pass3-notes.md`, `docs/curriculum/ko.md`, `docs/languages/ms.md` (format) |

**Method.** Web pages and API listings were downloaded into a private scratch folder, treated as
untrusted data and parsed with `python3 -I`. No ASR or TTS was run and no credits were spent.
Nothing in the repository changed except this file and `docs/curriculum/ko.md`.
