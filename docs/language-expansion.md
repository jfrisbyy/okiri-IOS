# Language expansion: how far Okiri can go, language by language

**Status:** research and proposal for owner review, 7 December 2026. Nothing here changes code.
Another job is building the language plumbing now (FE-21: `TargetLanguageConfig`,
`CONFIG.languages`, `0007_languages.sql`); §4.4 lists what that work covers and what it does
not.

**The question.** Okiri is a language app, not a French app. The owner wants it to work for many
languages, including lesser-resourced ones such as Lingala, and wants to know concretely how far
we can get. This document answers with measurements where they could be taken, and with
published numbers where they could not.

**How to read it.** §0 is the summary (five minutes). §1 is the readiness framework: what each
Okiri feature needs from a language, how to measure it with public benchmarks, and the scoring
rubric. §2 surveys providers. §3 is the Lingala deep dive, with measured numbers. §4 scores 53
candidate languages, proposes an expansion order, and lists what in the code must become
per-language. §5 holds the owner decisions, §6 the sources, and §7 the method.

**Evidence tags.** As in `pronunciation-scoring-design.md`:
- **[V]** verified on 7 December 2026 against a primary source (a vendor's docs or pricing
  page, a dataset card, a paper's table, or an API response), linked in §6;
- **[M]** measured by me in this study (method in §7);
- **[I]** inferred: my judgement or an estimate, to be checked.

---

## 0. Summary

### What a language needs

Each Okiri feature leans on one or two outside capabilities. They differ a lot in how
replaceable they are.

| Okiri feature | Depends on | If the language lacks it |
|---|---|---|
| For you feed of native video | Native video volume (YouTube) | No product. Not fixable by Okiri |
| Captions you can tap, clip-finding | Native captions, or ASR good enough to make them | Okiri must caption every clip itself (ASR, then LLM correction) |
| News rewritten at level, Kiri, Talk/Text scenes, glosses | An LLM that writes the language well | Native review of generated text; weaker languages need it on every item |
| Audio for words, lines, news | TTS | Record a native voice; or skip audio |
| Say it, Talk by voice | ASR on short learner speech | Production cards are skipped (§2.15 of the build plan already degrades this way) |
| Concept map, levels | A CEFR-style syllabus | Author one with a native linguist |
| Core words, comprehensibility | A frequency list | Build one from Okiri's own transcripts and web text |
| Pronunciation scoring (optional) | Phone-level scoring | Skip |

### Measured numbers

**Speech recognition on FLEURS** (read speech; 40 test utterances of the same sentences in each
language; CPU, int8, beam 5) [M]:

| Model | Lingala WER | Lingala CER | French WER | French CER |
|---|---|---|---|---|
| Whisper small | 109.0% | 28.6% | 11.4% | 4.8% |
| Whisper medium | 94.3% | 22.5% | 6.1% | 2.4% |
| Whisper large-v3 | 74.7% | 16.3% | 5.0% | 1.9% |
| Meta MMS-1b-all + Lingala adapter | **11.2%** | **3.4%** | 10.8% | 3.4% |

- **Whisper cannot do Lingala.** Its language detector never picked Lingala: Swahili, Yoruba and
  Haitian Creole instead. The Whisper paper reports 75.6% WER for large-v2 on all of FLEURS
  Lingala, against 8.3% for French [V]. Lingala is missing from the paper's list of
  speech-recognition training data; it appears only under translation, with 20 hours of Lingala
  audio paired with English text [V].
  Large-v3 is no better: 74.7% WER here [M].
- **A small, dedicated Lingala model can.** MMS-1b-all, with a Lingala adapter trained on a
  few tens of hours [I], matches its own French score. Its licence is non-commercial (CC-BY-NC 4.0)
  [V], so Okiri cannot ship it. It shows that fine-tuning a commercially licensed model on the
  open Lingala data (§2.4) is a realistic path. MMS was trained on FLEURS's training split, so
  this test favours it [V].
- **ASR plus LLM correction.** On 15 further Lingala utterances that I had not seen in any
  language, Whisper large-v3 scored 76.7% WER (18.0% CER). Correcting its output as an LLM
  post-editor would, seeing only the hypothesis, brought it to **33.7% WER (14.2% CER)** [M].
  That halves the word errors but is not caption quality, and the corrector also invented words
  where the audio was unclear (§3.2). Correction helps a good first pass; it cannot rescue a bad
  one.

**Translation and writing** [V and M]:
- Published FLORES-200 results, English → Lingala, chrF++: ChatGPT (2023) 14.8, NLLB 48.0,
  Google Translate 48.4. English → French: ChatGPT 71.1, GPT-4 71.7 [V].
- My own check, labelled as such: I (Claude Opus 5.5) translated 20 FLORES sentences each way
  without seeing the references. English → Lingala chrF++ **52.7**; Lingala → English chrF++
  **54.3** [M]. Twenty sentences is a rough indicator, and FLORES may be in my training data.
  It says frontier models in late 2026 write usable Lingala, unlike 2023's ChatGPT. It does not
  say the Lingala is natural; only native speakers can.

**Native video and captions (Lingala)** [M]:
- Lingala video exists: daily state-TV news (RTNC "Ba sango na biso", about 15 minutes, a few
  hundred views each), Top Congo FM, *théâtre congolais*, rumba and gospel music, children's
  songs, church teaching.
- Captions almost never do. YouTube's "Subtitles/CC" filter keeps 0.02–0.6% of results for
  Lingala queries, against 25–155% for French queries. Only 4 of 156 sampled Lingala-query
  videos carried a CC badge. YouTube has no automatic captions for Lingala [V].
- Most of those videos have French or English titles (only 19 of 156 titles were mainly
  Lingala).

### Tiers

The rubric (§1.2) scores seven capabilities from 0 to 3 and weights them to 100. On 53
candidate languages (§4.2):

| Tier | Score | Meaning | Languages (score) |
|---|---|---|---|
| **1. Launch with vendors** | ≥ 80 | Every Okiri feature works with off-the-shelf providers; content and curriculum are the work | Spanish, French, German, Italian, Russian, Portuguese (100); Dutch, Polish, Ukrainian (97); Japanese, Mandarin, Greek, Vietnamese, Czech, Cantonese (93); Hindi, Turkish, Swedish, Norwegian, Indonesian, Finnish, Danish, Romanian (90); Korean (88); Tagalog, Persian, Bengali, Tamil (87); Arabic, Thai (85); Hungarian, Catalan (83); Swahili (80) |
| **2. Launch with gaps patched** | 60–79 | One capability is weak (usually captions or TTS) and a vendor can patch it | Hebrew (78), Urdu (62) |
| **3. Funded data work** | 40–59 | Two or more gaps; Okiri must caption its own clips, review all generated text, and often record a voice | Welsh, Hausa (58), Zulu (52), Irish, Amharic (45), Somali (42) |
| **4. Research project** | < 40 | No usable ASR or TTS, little video, little text | Yoruba (38), **Lingala (35)**, Yiddish (33), Haitian Creole (32), Kinyarwanda (28), Igbo (25), Scottish Gaelic (20), Wolof (18), Twi (12), Navajo, Quechua (7), Hawaiian (3) |

### The Lingala verdict

**Feasible as a funded pilot, A1 to B1, labelled beta; not feasible on vendors alone.**

- What works today: Kiri and Talk/Text scenes and news rewrites, through a frontier LLM, with
  native review; enough native video for a small feed (news, music, theatre, church, vlogs);
  TTS, if ElevenLabs's newly listed Lingala voice passes native review.
- What is missing: captions on almost every clip; usable open ASR; a CEFR syllabus; a
  frequency list; a concept map (the French one does not transfer: Lingala has noun classes,
  concord and verb extensions).
- With the pilot work done (§3.9), Lingala would score about 53 (Tier 3), and about 66 (Tier 2)
  once its own ASR reaches about 10% WER on real clips and the syllabus is complete.
- Cost estimate [I]: about **$13,000–33,000 one-off** plus **2–3 engineer-months**, then about
  **$20 per 1,000 clip-minutes** to caption. The work also builds the self-captioning pipeline
  that every Tier 3 and 4 language needs.

### What the owner needs to decide (details in §5)

1. **Expansion order.** Recommended: Spanish, German, Italian and Portuguese first (Latin
   script, Tier 1, highest demand); then Japanese, Korean and Mandarin once a segmenter and
   romanisation exist; Lingala as the parallel low-resource pilot.
2. **Native language.** Most Lingala learners are likely French speakers or heritage learners.
   Okiri teaches from English only today.
3. **Lingala variety and tones:** Kinshasa urban Lingala with French code-switching, or the
   more formal register; tone marks shown or not.
4. **The pilot budget** (about $13–33k).
5. **Licences:** no non-commercial models (MMS, Seamless, XTTS) in the product; a lawyer's view
   on training with share-alike data (WAXAL Lingala, BibleTTS).

---

## 1. Language readiness framework

### 1.1 What each capability needs, and how to measure it

Every measurement below can be run for a new language in about a day, for under $50, with
public data. FLEURS (speech) and FLORES-200 (text) cover the same 2,009 English sentences
translated into about 200 languages, so the two benchmarks line up sentence by sentence.

| Capability | Okiri features | Measure | Public benchmark | Data source and licence |
|---|---|---|---|---|
| **ASR for captions** (long, natural speech) | Feed captions, tap-a-word, clip-finding, comprehensibility | WER (CER for languages without spaces, such as Mandarin, Japanese, Thai) | FLEURS test (read speech) [V]; plus 30 minutes of real Okiri-type clips transcribed by a native speaker, because read speech flatters ASR [I] | FLEURS, CC-BY 4.0 [V] |
| **ASR for learners** (short, accented speech) | Say it, Talk by voice | Transcript match rate on learner lines | No public benchmark; record 50 learner attempts [I] | Own recordings |
| **LLM writing** | Kiri, scenes, news rewrite, micro packs | chrF++ English → X; native rating of 20 outputs on a 1–5 naturalness scale | FLORES-200 devtest [V] | FLORES-200, CC-BY-SA 4.0 [I] |
| **LLM reading** | Tap-to-translate, glosses, transcript translation | chrF++ X → English | FLORES-200 devtest | Same |
| **TTS** | Word audio, lines, news read-out | Vendor list; native MOS of 20 lines (1–5); licence of the voice | None standard | Vendor docs |
| **Native video volume** | The feed | Channels with ≥ 20 target-language videos; YouTube `estimatedResults` for 10 topic queries | None | YouTube search (no key needed for sampling; the Data API for counts) |
| **Native captions** | The feed without ASR | Share of results passing YouTube's "Subtitles/CC" filter; YouTube automatic-caption support | YouTube's auto-caption language list [V] | YouTube |
| **Frequency corpus** | Core words, packs, comprehensibility | Size of subtitle or web corpus; lemmatiser availability | OPUS OpenSubtitles, CC-100, CulturaX, MADLAD-400, Wikipedia | Licences vary: OpenSubtitles carries no formal licence; CC-100 and Wikipedia are usable with attribution [I] |
| **CEFR syllabus** | Concept map, levels | Existence of CEFR reference descriptions, CEFR-aligned exams or national curricula | Council of Europe Reference Level Descriptions | Varies |

**Bible-free where possible.** Many low-resource corpora are Bible translations (MMS, BibleTTS,
JW300). Bible text has an archaic, religious register that a feed of everyday video does not
match, and some sources carry restrictive licences (JW300 was withdrawn from OPUS [I]). Use them
to bootstrap acoustic models, never to rank words or to set a register.

### 1.2 The rubric

Each capability scores 0 to 3. Weights reflect how central the capability is to a feed-first app
and how hard it is for Okiri to fix alone.

| Capability (weight) | 3 | 2 | 1 | 0 |
|---|---|---|---|---|
| **ASR** (15) | A vendor reports ≤ 10% WER (ElevenLabs Scribe "excellent" or "high") or Whisper ≤ 10% on FLEURS | 10–20% | 20–50%, or listed by a major vendor with no published number | Nothing usable |
| **LLM** (20) | Best LLM's chrF++ ≥ 95% of the best MT system's on FLORES English → X | ≥ 75% | ≥ 40% | < 40% |
| **TTS** (10) | ElevenLabs plus a second neural vendor (Azure or Google) | One commercial vendor | Only non-commercial open voices | None |
| **Native video** (20) | Large national media industry online | Medium | Small: news, music, church, niche creators | Almost none |
| **Captions** (15) | YouTube automatic captions and strong ASR | YouTube automatic captions, or strong ASR to make them | Weak ASR only | None |
| **Frequency** (10) | Subtitle corpus (OpenSubtitles) | Web corpus with ≥ 100,000 Wikipedia articles | ≥ 5,000 Wikipedia articles | Less |
| **CEFR** (10) | Official reference descriptions and CEFR-aligned exams | CEFR-aligned exams or national curricula | University or government courses only | Nothing usable |

**Score** = Σ (sub-score × weight) / 3, out of 100. **Tiers:** 1 ≥ 80; 2 = 60–79; 3 = 40–59;
4 < 40.

**How the numbers were filled in for §4.2:**
- ASR from ElevenLabs's published Scribe v2 WER buckets [V] and the Whisper paper's FLEURS table
  (large-v2) [V], taking the better. Other vendors (AWS, Deepgram, Google) set a floor where the
  two are silent [V lists, I floor].
- LLM from Robinson et al. (2023), FLORES-200 English → X, ChatGPT and GPT-4 against NLLB and
  Google Translate [V]. That is 2023 data, so it is a **relative** signal of how much of the
  language an LLM has seen; absolute quality is much better now. Lingala's LLM score uses my
  2026 check instead (§3.3). **Before committing to any language, rerun §1.3's 40-sentence check
  on the model Okiri will use.**
- TTS from ElevenLabs's v4 and v3 lists [V] and Azure's and Google's tables [V where read, I
  otherwise].
- Captions from YouTube's automatic-caption list [V], plus 1 when ASR scores ≥ 2.
- Frequency from Wikipedia article counts (API, 7 December 2026) [V] and OpenSubtitles
  availability [I].
- Native video and CEFR are judgements [I], stated per language.

### 1.3 The one-day readiness check for a new language

1. **ASR:** run the candidate vendors on 40 FLEURS test utterances and on 30 minutes of real
   clips a native speaker has transcribed. Record WER and CER. Cost: about $5 of API time plus
   about $60–100 of transcription [I].
2. **LLM:** translate 20 FLORES devtest sentences each way with the model Okiri will use; score
   chrF++ with `sacrebleu`. Have one native speaker rate 20 generated A2 sentences and 5 Kiri
   messages for naturalness. Cost: under $1 of tokens plus 1 hour of a speaker's time.
3. **TTS:** synthesise 20 lines (words, a dialogue, a news paragraph) per vendor; one native
   speaker rates them 1–5.
4. **Video and captions:** sample 10 topic queries on YouTube with and without the Subtitles/CC
   filter (`sp=EgIoAQ%3D%3D`), and list channels with 20+ videos in the language.
5. **Text:** record Wikipedia, CC-100 and OPUS sizes; check for an OpenSubtitles corpus.
6. **Syllabus:** look for CEFR descriptions, exams and published courses.
7. Score it with the rubric; store the result in the `languages` table (§4.4).

The scripts used here (§7) do steps 1, 2 and 4.

---

## 2. Provider survey

### 2.1 Speech recognition

| Provider | Languages | Lingala | Licence and price | Notes |
|---|---|---|---|---|
| **OpenAI Whisper** (open weights) | 99 in the tokenizer, `<|ln|>` included [V, tokenizer] | Token exists; 75.6% WER large-v2 on FLEURS [V]; 74.7% (large-v3), 94.3% (medium), 109% (small) in my run [M] | Code MIT [I]; large-v3 weights Apache-2.0 on Hugging Face [V] | Fine-tunable. The best base for a commercial Lingala model alongside w2v-BERT 2.0 |
| **OpenAI API** (`gpt-transcribe`, `whisper-1`) | "Whisper supports 98 languages, but accuracy varies" [V] | As Whisper | Paid | `whisper-1` and the `gpt-4o-*-transcribe` models are deprecated and shut down on 26 February 2027 [V] |
| **Google Cloud Speech-to-Text V2** | Chirp, Chirp 2, Chirp 3 | `ln-CD` on `chirp` and `chirp_2`, in asia-southeast1 and europe-west4; not on `chirp_3` in the table read [V] | Pricing page did not load [I: about $0.016/min standard] | Has the widest African coverage among clouds: Wolof, Yoruba, Hausa, Zulu, Amharic on `chirp_3` [V] |
| **Gemini 3.5 Transcribe** | 85+ locales | `ln-CD` listed, not marked experimental [V] | Paid; price not on that page | Worth testing first for Lingala: one call, timestamps, and an LLM behind it |
| **Azure Speech** | 100+ locales | `ln-CD` only through "Azure LLM Speech", not standard or fast transcription [V] | Standard STT $1.00/audio hour (from the pronunciation study) [V there] | Standard STT covers Afrikaans, Amharic, Somali, Swahili, Zulu [V] |
| **AWS Transcribe** | about 100 | No [V] | Paid | Has Hausa, Kinyarwanda, Wolof, Zulu, Somali, Swahili (batch) [V] |
| **ElevenLabs Scribe v2/v3** | 90+ | Listed, with no WER bucket [V] | $0.20 per audio hour, batch [V] | Okiri uses `scribe_v1` today (`SpeechToText.swift`), which ElevenLabs lists as deprecated [V] |
| **AssemblyAI** | Universal-2: 99 [V] | Listed for Universal (October 2025 page) [V]; not confirmed for current flagship models | Paid | Newer models cover 32 languages and fall back to Universal-2 [V] |
| **Deepgram Nova-3** | about 40 multilingual plus monolingual | No [V] | Paid | Has Akan, Hausa, Kinyarwanda, Swahili, Yoruba, Zulu [V] |
| **Meta MMS-1b-all** (open) | 1,162 | Yes; 11.2% WER on my FLEURS sample [M] | **CC-BY-NC 4.0** [V]: not usable in a paid app | A research baseline and a teacher for pseudo-labels in a non-commercial study only [I] |
| **Supadata** (Okiri's transcript provider) | `mode=generate` makes an AI transcript when a video has none [V] | Model not named; probably Whisper-class, so poor for Lingala [I] | 2 credits per generated minute [V] | Cheap way to caption Tier 1–2 languages without captions |

### 2.2 Text to speech

| Provider | Lingala | Licence and price | Notes |
|---|---|---|---|
| **ElevenLabs** Eleven v4 / v4 Turbo / v3 / v3 Conversational | **Listed** (v4: 90+ languages; v3: 70+) [V]. Quality not verified | $0.08 per 1,000 characters for v4 and v3; $0.04 for v4 Turbo and v3 Conversational [V] | Okiri uses `eleven_multilingual_v2` today (`ElevenLabsTTS.swift`), which has 29 languages and no Lingala [V]. Moving to v4 is required for any language outside those 29 |
| **Azure Neural TTS** | No voice in the table [V] | Paid | Has Amharic, Irish, Welsh [V]; Swahili, Zulu, Somali [I] |
| **Google Cloud TTS** (Chirp 3 HD and others) | Not found [I] | Paid | Has Swahili (Kenya) on Chirp 3 HD [V] |
| **Apple on-device voices** | None [I] | Free | Okiri's fallback today speaks French (`fallbackLanguage: "fr-FR"`). For a language without a system voice, the fallback must be silence, never another language's voice |
| **Meta MMS-TTS** (`facebook/mms-tts-lin`) | Exists [I: model page returned 401] | CC-BY-NC 4.0, like the MMS release [I] | Trained on Bible readings. Not usable in the product |
| **Coqui XTTS-v2** | No | Coqui Public Model License (non-commercial) [V] | Coqui the company closed in 2024 [I] |
| **Piper** | No Lingala voice [I] | The maintained fork `piper1-gpl` is GPL-3.0 [V]; the original `rhasspy/piper` was MIT [I] | Fine for training; keep GPL code out of the app binary |
| **Own VITS-family model** | Trainable from 5–10 h of one clean speaker [I] | Own weights; training code under MIT or MPL-2.0 (Coqui TTS) [I] | The fallback if no vendor voice passes review (§3.9) |

### 2.3 LLMs and machine translation

- **What Okiri uses today.** `openai/gpt-4o-mini` through OpenRouter, for the dictionary,
  lessons, the concept tagger and transcript translation; `ConverseService` takes a model
  parameter [V, code]. A small model is fine for French. For Tier 3–4 languages the
  writing model should be a frontier model: Robinson et al. found 2023's ChatGPT far behind
  NLLB and Google Translate on low-resource targets (Lingala 14.7 vs 48.4 chrF++), and
  IrokoBench (2024) lists Lingala among the five weakest African languages for every LLM tested
  [V].
- **What 2026 frontier models do.** My 20-sentence check gives 52.7 chrF++ into Lingala, about
  Google Translate's level on the full devtest. Running the same check on the model Okiri
  will actually call is step 2 of §1.3.
- **Recommended split per language** [I]:
  - Kiri, scenes and news rewrites: the best available frontier model, with the target language
    and level in the system prompt, and few-shot examples written by a native speaker.
  - Tap-to-translate and glosses: the same model, or Google Translate (Lingala supported since
    2022 [I]) as a cross-check.
  - Every generated text in a Tier 3–4 language goes through native review before it is shared
    across learners (news summaries are cached per story, language and level, so one review
    serves many learners: `feed-engine-build-plan.md` §2.9).
- **Model choice is a per-language config value,** not a constant in each service (§4.4).

### 2.4 Fine-tuning ASR and TTS for a low-resource language

**ASR.** Fine-tune a commercially licensed multilingual encoder on open data [I]:
- **Base models:** Whisper large-v3 (Apache-2.0 weights [V]) or w2v-BERT 2.0 (MIT [V]) with a CTC
  head. MMS is such a CTC model, and it gets 11% WER on Lingala (§3.2) from a small language
  adapter.
- **Data needed:** 20–100 hours of transcribed speech gets read-speech WER into the 10–25% range
  for a Bantu language with a phonemic orthography (MMS's result; Whisper fine-tunes reported
  by the community, for example `whisper-base-ln` at 25% on FLEURS dev [V, model card]). Add
  5–10 hours of in-domain audio (Okiri-type clips) for natural speech.
- **Compute:** one A100 or H100 for 10–30 hours: about $20–120 at cloud rates of $2–4 an hour
  [I].
- **Engineering:** 1–2 weeks for the first language; days for the next [I].

**TTS.** For one good voice [I]:
- 3–10 hours of one native speaker reading a phonetically balanced script, recorded clean
  (studio or a treated room), segmented and transcribed;
- train a VITS-family model, or use a vendor's professional voice clone;
- compute about $50–150; talent and studio about $1,500–5,000.

**Open datasets and their licences:**

| Dataset | Content | Licence | Status |
|---|---|---|---|
| **FLEURS** | 102 languages, about 10–20 h each; Lingala: 18.2 h train, 1.1 h dev, 2.6 h test (3,350 / 209 / 478 utterances) [M] | CC-BY 4.0 [V] | Read FLORES sentences, 2–3 speakers per sentence |
| **Common Voice** | 100+ languages, crowd-read | CC0 [V] | Lingala: locale exists, **0 hours recorded** [V, API]. Kinyarwanda 2,003 validated hours; Swahili 417; French 1,115 [V] |
| **WAXAL** (2026, Google and African partners) | 27 Sub-Saharan languages; about 1,250 h ASR (19 languages), 180+ h TTS (17) [V] | CC-BY 4.0 and CC-BY-SA 4.0 per provider [V] | **Lingala ASR included** (`lin_asr`, 89,000 rows, from Digital Umuganda, CC-BY-SA 4.0) [V]. No Lingala TTS config [V] |
| **BibleTTS** | 10 African languages, studio single-speaker Bible readings | CC-BY-SA 4.0 [V] | Lingala: 71.6 h aligned, 151.7 h unaligned, 15,117 verses [V]. Good for a TTS voice's acoustics, wrong register |
| **open.bible** (Biblica) | Source of BibleTTS | CC-BY-SA [V via BibleTTS] | Same caveat |
| **Lingala-TTS-Dataset** (Mozilla Data Collective, Institute of African Digital Humanities) | Lingala TTS | NOODL-1.0 [V] | Read the licence before use; it sets conditions on some commercial users [I] |
| **MMS-lab / MMS-unlab** | Bible readings in 1,000+ languages | Model release CC-BY-NC [V] | Not usable commercially |

**Share-alike and model weights.** Whether a model trained on CC-BY-SA data is "Adapted Material"
is unsettled [I]. The vocabulary plan's lawyer question (§1.5 there) should be widened to this.

---

## 3. Lingala deep dive

### 3.1 The language, as it matters to Okiri

- **Speakers:** about 40 million, first and second language, in the DR Congo and the Republic of
  the Congo (IrokoBench's figure) [V]; the lingua franca of Kinshasa and Brazzaville, the army,
  and Congolese rumba [I].
- **Varieties.** Kinshasa urban Lingala mixes heavily with French (*code-switching*); there is
  a more formal, older register used in church and some broadcasting [I]. The FLEURS references
  are written in the spoken style (*pe* rather than *mpe*, *eza* rather than *ezali*) [M].
- **Writing.** Latin script, close to phonemic. Lingala is tonal, but everyday writing and both
  FLEURS and FLORES omit tone marks [M]. Learners will need tone in audio, not on the page.
- **Grammar unlike French.** Noun classes with prefix concord (*mo-to / ba-to*), verb
  extensions (applicative *-el-*, causative *-is-*, reciprocal *-an-*), tense and aspect by
  suffix and prefix (*-aka* habitual, *-ki* past) [I]. French concepts do not transfer; a new
  concept map is needed.
- **Who would learn it** [I]: heritage learners in the Congolese diaspora (Belgium, France, the
  UK, the US, Canada), aid and mining workers, missionaries, rumba fans. Many speak French
  already. Duolingo has no Lingala course, so there is no learner-count benchmark [V, API].

### 3.2 ASR, measured

**Setup** [M]: 40 FLEURS test utterances chosen by a hash of the sentence id, one recording per
sentence, the same 40 sentences in Lingala and in French (12.5 minutes of Lingala audio and 6.4
of French). faster-whisper 1.2.1, int8 on 4 CPU cores, beam 5, temperature 0 without fallback,
no voice-activity filter; MMS through `transformers`, greedy CTC. Text lowercased, punctuation
removed, apostrophes split; WER and CER with `jiwer`. Language identification: Whisper run
unforced on the first 10 clips.

| Model | Lingala WER | Lingala CER | French WER | French CER | Lingala detected as | Time, Lingala |
|---|---|---|---|---|---|---|
| Whisper small | 109.0% | 28.6% | 11.4% | 4.8% | Swahili 9, Yoruba 1 | 199 s |
| Whisper medium | 94.3% | 22.5% | 6.1% | 2.4% | Swahili 4, Yoruba 4, Haitian Creole 2 | 370 s |
| Whisper large-v3 | 74.7% | 16.3% | 5.0% | 1.9% | Yoruba 6, Swahili 4 | 673 s |
| MMS-1b-all (Lingala adapter) | 11.2% | 3.4% | 10.8% | 3.4% | (language given) | 279 s |

**Published, for comparison** (Whisper paper, Table 13, all of FLEURS test) [V]:

| Whisper | small | medium | large-v2 |
|---|---|---|---|
| Lingala WER | 91.3 | 83.2 | 75.6 |
| French WER | 15.0 | 8.7 | 8.3 |

Whisper's Lingala → English speech translation scores 1.0 BLEU (French 32.2) [V].

**What the errors look like.** Whisper writes Lingala sounds but not Lingala words: word
boundaries and vowels drift, so WER stays at 75–109% while CER is 16–29%. One small-model line:

> Reference: *Ezalaka mabongo ya kitoko oyo ntango mosusu etondaka na ba magasin na bandelo na
> yango. Kosokola na mai ezalaka na likama te.*
> Whisper small: *Ezzalaka mam bongo yakitoku o utangu mususu atondaka na bamagaze na bandelu ya
> yango. Kosokola na mai ezzalaka na likamate.*

**ASR plus LLM correction** [M]: On 15 more FLEURS utterances, outside the 40 and unseen by me
in any language, Whisper large-v3 scored 76.7% WER and 18.0% CER. I then corrected each
hypothesis as an LLM post-editor would, seeing only the hypothesis (no audio, no reference):
fixing word boundaries, standard spellings and French loanwords. Result: **33.7% WER, 14.2%
CER**.

| Utterance | Text |
|---|---|
| Reference | *Moto nyonso oyo alingi kokumba na bisika ya likolo to na bangomba asengeli kokanisa akokutana na neige, glace to malili ya makasi mpenza.* |
| Whisper large-v3 | *Boto nyo sowe alingi kukumba na bisika ili kolo, tona bangumba, asengeli, kukani sa, a kukuta ananej, glas to manili ya makasi mpenza.* |
| After correction | *Moto nyonso oyo alingi kokumba na bisika ya likolo, to na bangomba, asengeli kokanisa kozala na ba lunettes, glace to manille ya makasi mpenza.* |

- The correction fixed the grammar words and segmentation, but where the audio was unclear it
  invented plausible words (*lunettes* for *neige*, *manille* for *malili*). In a caption that
  a learner taps, an invented word is worse than a missing one. Corrected captions need a
  confidence flag and native spot checks.
- Some sentences were recognisable FLORES sentences with named entities (Great Yarmouth,
  Kirchner), which helped me; real clips will not have that help.
- A real pipeline would give the corrector more context: the video title and description, the
  neighbouring lines, and a Lingala glossary.

**Not measured (no keys in this session):** Gemini 3.5 Transcribe, Google Chirp 2, ElevenLabs
Scribe v3, AssemblyAI Universal-2 and Azure LLM Speech, all of which list Lingala. Step 1 of
§1.3 should run them on the same 40 utterances; the scripts take a provider in a few lines.

**Read speech flatters.** FLEURS is read, clean, single-sentence audio. Kinshasa speech on
YouTube is fast, code-switched with French and often over music. Expect real-clip WER to be
well above these numbers until in-domain data is added [I].

### 3.3 LLM quality

| Direction | System | chrF++ | Source |
|---|---|---|---|
| English → Lingala | ChatGPT (gpt-3.5, 2023), zero-shot / five-shot | 14.8 / 14.7 | Robinson et al. 2023, FLORES-200 devtest [V] |
| | NLLB-200 (MoE) | 48.0 | same [V] |
| | Google Translate | 48.4 | same [V] |
| | **Claude Opus 5.5 (my own output, 20 sentences)** | **52.7** (chrF 56.5, BLEU 14.3) | [M] |
| Lingala → English | **Claude Opus 5.5 (my own output, 20 other sentences)** | **54.3** (chrF 55.6, BLEU 29.2) | [M] |
| English → French (control) | ChatGPT 71.1, GPT-4 71.7, NLLB 69.7, Google 72.7 | | [V] |

- **Read with care.** Twenty sentences per direction is a small sample; FLORES has been public
  since 2022 and may be in my training data; chrF++ rewards surface overlap, not naturalness or
  correct register. A native panel is the real test.
- **Text resources behind the models are thin** [V]: Lingala Wikipedia has 5,364 articles
  (Swahili 140,611, French 2.79 million); MADLAD-400 holds 22 MB of Lingala text against 2.4 GB
  of Swahili (AfroBench, Figure 3); CC-100 holds 2.3 MB compressed (Swahili 332 MB).
- **Example of my English → Lingala output against the reference** [M]:
  > Mine: *Motuka oyo etondaki na bombe epanzanaki na biro monene ya polisi na Gaziantep, na
  > Turquie lobi na tongo, ebomaki bapolisi mibale mpe ezokisaki bato koleka tuku mibale.*
  > Reference: *Motuka moko oyo ezalaki na bombi epanzanaki na biro ya bapolisi na Gaziantep, na
  > Turquie, lobi na ntongo, ebomaki bapolisi mibale pe ezokisaki bato mosusu koleka tuku
  > mibale.*

  Close in content, but the register differs (*mpe* where the reference says *pe*). Okiri must
  pick a register (owner decision 3) and put it in the prompts.

### 3.4 TTS

- **ElevenLabs Eleven v4 and v3 list Lingala** [V]. This is new, and quality is unknown: it must
  be checked for tone, vowel quality and French loanwords by native listeners before use.
- No Azure, Google or Apple voice [V/I]. MMS-TTS is non-commercial [I].
- **Fallback:** record a native voice (§2.4) and either clone it with ElevenLabs or train an own
  VITS model on it. BibleTTS's 71.6 hours could pre-train such a model; fine-tune on the
  recorded everyday speech to fix the register [I].

### 3.5 Content volume and captions, measured

**Method** [M]: YouTube search pages, no API key (watch pages returned "Sign in to confirm
you're not a bot" from this machine, so per-video caption tracks could not be read). Twelve
Lingala topic queries (news, stories, teaching, theatre, learning Lingala, emissions, cooking,
today's events, sport, relationships) and six French controls. For each: YouTube's
`estimatedResults` with and without the "Subtitles/CC" filter, plus the first page of results.

| Query | All results (estimate) | With Subtitles/CC | Share |
|---|---|---|---|
| *nsango na lingala* (news in Lingala) | 635,679 | 122 | 0.02% |
| *lisolo na lingala* (stories) | 154,484 | 118 | 0.08% |
| *theatre congolais na lingala* | 66,526 | 99 | 0.15% |
| *emission na lingala* | 505,716 | 1,221 | 0.24% |
| *makambo ya lelo na lingala* (today's news) | 203,871 | 53 | 0.03% |
| *koyekola lingala* (learn Lingala) | 1,057 | 21 | 2.0% |
| *nsango ya masano lingala* (sport news) | 4,774 | 17 | 0.4% |
| *actualités en français* (control) | 13,309,216 | 11,343,261 | 85% |
| *conseils couple* (control) | 8,651,885 | 3,919,475 | 45% |
| *apprendre le français* (control) | 12,921,342 | 20,122,980 | >100% (estimates are rough) |

Two queries returned nothing, and `estimatedResults` is a loose number that includes partial
matches, so read the ratios, not the totals.

**The first pages** (156 unique videos from 92 channels) [M]:
- median 16,700 views; 90th percentile about 400,000;
- 4 of 156 carried a CC badge;
- only 19 titles were mainly Lingala; the rest were French or English, which makes metadata-based
  language detection unreliable (the audio tag matters more);
- regular sources include RTNC's daily *Ba sango na biso* news, Top Congo FM, *théâtre
  congolais* troupes, rumba and gospel labels, children's song channels and church teaching;
- of 100 videos passing the CC filter, most were music videos with lyric captions, often into
  French; 7 had Lingala titles.

**Estimate** [I]: a few thousand watchable Lingala videos across a few hundred channels, enough
for a curated beginner-to-B1 feed of news, theatre, music, interviews and vlogs, but with almost
no native captions. Every clip Okiri shows with tap-a-word must be captioned by Okiri.

### 3.6 Frequency corpora

| Source | Size (Lingala) | Notes |
|---|---|---|
| OPUS, English–Lingala | 2.94 million sentence pairs, 2.91 million of them NLLB-mined [V, OPUS API] | Web-mined, noisy; NLLB data is distributed under ODC-BY [I] |
| OPUS, French–Lingala | 714,000 pairs (NLLB 692,000; wikimedia 7,900; TICO-19 3,100) [V] | |
| OPUS monolingual | about 8 million tokens, almost all NLLB [V] | |
| OpenSubtitles | **None** [V, not in the OPUS listing] | So no SUBTLEX-style spoken list exists |
| CC-100 | 2.3 MB compressed [V] | Tiny |
| Wikipedia | 5,364 articles [V] | |
| Bible (open.bible, BibleTTS) | 15,117 verses aligned [V] | Exclude from ranking (register) |

**Plan** [I]: build the list from Okiri's own corrected captions (the spoken register the feed
uses), weighted with NLLB-mined web text and Wikipedia; count word forms first, then lemmatise
with a small rule-based prefix and suffix stripper written with a native linguist (no Lingala
lemmatiser is publicly available that I found). The vocabulary plan's server-only rank rule
applies unchanged.

### 3.7 Curriculum

- **No CEFR syllabus for Lingala** was found [I]. INALCO (Paris) maps its Swahili and Hausa
  courses to CEFR levels [V], but no Lingala equivalent surfaced.
- **Usable sources** [I]: the FSI *Lingala Basic Course* (1963, 24 units, US government work,
  likely public domain in the US [I]); the Peace Corps Lingala course; Meeuwis's grammar
  (*A Grammatical Overview of Lingála*, 2010, copyrighted).
- **Plan:** a native linguist writes A1–A2 can-do statements from the CEFR Companion Volume and
  a Lingala concept list (noun classes, concord, tense and aspect, extensions, questions,
  greetings and politeness, numbers, French loanwords), about 60–90 concepts for A1–A2 [I].
  The French map's structure (`ConceptTaxonomy`, proving content, mastery rules) is reused; its
  content is not.

### 3.8 What an Okiri Lingala would look like today

| Feature | Today, with no new work | After the pilot (§3.9) |
|---|---|---|
| For you feed | Thousands of native clips exist; almost none has captions, so tap-a-word, clip-finding and comprehensibility all fail. Watch-only | Self-captioned clips with tap-a-word, ranked by comprehensibility |
| Captions | YouTube: none. Supadata `generate`: probably Whisper-class, so near-unusable [I] | Fine-tuned ASR, then LLM correction, then spot checks by a native reviewer |
| News at level | Works with a frontier model; register drifts; needs native review | Same, with native-written few-shot examples and a review queue |
| Kiri and Talk/Text scenes | Works as text with a frontier model | Same; voice Talk once ASR passes |
| TTS | ElevenLabs v4 if it passes review; else none | A reviewed or recorded voice |
| Say it, voice Talk | Scribe v2/v3 or Gemini might work; unmeasured. Whisper unusable | Fine-tuned model, judged on 50 learner attempts |
| Concept map and levels | None | A1–A2 map with proving content |
| Core words | None | A first frequency list from the pilot's own captions |
| Pronunciation scoring | None (Azure has no Lingala) | Out of scope; tone scoring is research |

### 3.9 The cheapest path for each gap, with costs

All costs are estimates [I]. Rates assume transcribers and reviewers paid $15–40 an hour,
cloud GPUs at $2–4 an hour, and ElevenLabs's published prices.

| Gap | Cheapest path | One-off | Running |
|---|---|---|---|
| **Captions and ASR** | (1) Run Gemini 3.5 Transcribe, Scribe v3 and Chirp 2 on the 40 FLEURS utterances and 30 minutes of real clips; take the best. (2) If none reaches about 25% WER on real clips, fine-tune Whisper large-v3 or w2v-BERT 2.0 on FLEURS (18 h) + WAXAL Lingala + 10 h of transcribed Okiri-type clips. (3) Always follow with LLM correction, and native spot checks on 1 clip in 20 | 10 h of native transcription $900–1,800; GPU $20–120; 1–2 engineer-weeks | ASR about $3.30 per 1,000 minutes at $0.20/h (vendor) or $1–2 self-hosted; LLM correction $3–15 per 1,000 minutes. About **$20 per 1,000 clip-minutes** in all |
| **TTS** | Test ElevenLabs v4 with 3 native listeners first. If it fails, record a native voice (3–5 h) and clone it (ElevenLabs professional clone) or train a VITS model | Review $300; recording $2,000–5,000; training $50–150 | v4: $0.08 per 1,000 characters (1,000 news read-outs of 1,000 characters ≈ $80) |
| **LLM text** | Frontier model; a native panel writes 30 few-shot examples per surface (Kiri, scenes, news, glosses) and reviews generated news and packs before they are shared | Panel set-up $1,000–2,000 | Review about 3–5 minutes per news summary; with summaries shared per (story, level), a few hours a week: $3,000–6,000 for the launch quarter |
| **Concept map and content** | Native linguist + LLM drafting + native review, A1–A2 first (about 900 items, like French A1–A2's 936) | $6,000–15,000 | Content additions as for French |
| **Frequency list** | Own captions + NLLB-mined web text + Wikipedia; native check of the top 2,000 | $600–1,200 | Rebuild monthly from new captions |
| **Native video** | Curate 50–100 channels with a native reviewer; tag variety and register | $1,000–2,000 | Part of the panel's time |
| **Total** | | **about $13,000–33,000** plus 2–3 engineer-months | **under $100 a month** at pilot scale, plus panel time |

**Re-scored with the pilot done:** ASR 2, LLM 2, TTS 2, video 1, captions 2, frequency 1, CEFR 1
gives about **53 (Tier 3)**, up from 35. It reaches about **66 (Tier 2)** if the fine-tuned ASR
gets to about 10% WER on real clips (ASR 3, captions 3) and the A1–B1 syllabus is complete
(CEFR 2). Native video volume (1) is the ceiling Okiri cannot move.

### 3.10 Verdict

- **Okiri Lingala is possible**, but only as a funded pilot: no vendor gives it captions, ASR or
  a syllabus out of the box, and a feed without captions is not Okiri.
- **The binding constraint is captions, not the LLM.** Frontier models now write passable
  Lingala; video exists; captions do not, and the best open ASR gets three words in four wrong
  (74.7% WER), or one in three after LLM correction (33.7%). The pilot's first deliverable is
  therefore the self-captioning pipeline, measured on real clips.
- **Realistic scope:** A1 to B1, Kinshasa Lingala (or the register the owner picks), learners
  whose own language is English or French, labelled beta, with a native panel in the loop.
- **Go/no-go gates for the pilot** [I]: real-clip caption WER ≤ 20% after correction; native
  naturalness ≥ 4/5 on 20 Kiri and news outputs; a TTS voice rated ≥ 4/5; 300 captioned clips
  across A1–B1.

---

## 4. Covering the languages we need

### 4.1 Demand sources

- **Duolingo course learner counts** (its public course-list API, 7 December 2026) [V]. From
  English, in order: Spanish 41.9M, French 22.6M, Japanese 17.7M, German 15.9M, Hindi 13.5M,
  Korean 11.9M, Italian 10.1M, Chinese 9.3M, Russian 8.1M, Arabic 6.5M, Portuguese 4.7M,
  Turkish 4.0M, Dutch 2.7M, Greek 2.5M, Polish 2.2M, Swedish 1.9M, Vietnamese 1.8M, Latin 1.8M,
  Norwegian 1.6M, Irish 1.5M, Hebrew 1.3M, Indonesian 1.3M, Ukrainian 0.95M, Finnish 0.93M,
  Danish 0.91M, Romanian 0.88M, Czech 0.77M, Zulu 0.72M, Hawaiian 0.70M, Swahili 0.66M, Welsh
  0.61M, Hungarian 0.58M, Scottish Gaelic 0.55M, Haitian Creole 0.45M, Navajo 0.28M, Yiddish
  0.28M. Across all source languages, Cantonese adds 9.3M (taught from Chinese) and Catalan 1.1M
  (from Spanish). The field's exact definition is not published; treat it as cumulative
  learners [I].
- **Duolingo Language Report 2025** (October 2024 to September 2025) [V]: top ten English,
  Spanish, French, Japanese, German, Korean, Italian, Chinese, Portuguese, Hindi; Chinese,
  Korean and Portuguese are the fastest growing.
- **MLA, US higher education, fall 2021** [V, via press coverage]: Spanish about 580,000; ASL
  108,000; French and Japanese (66,000) next; Korean up 38%.
- **Lesser-resourced languages** have no app benchmark. They are included for strategic
  reasons (the owner's interest, heritage and diaspora markets, speaker numbers), with speaker
  counts as a rough guide [I].

### 4.2 Candidate scores

Sub-scores are 0–3 (§1.2). "Evidence" shows the inputs. Video and CEFR are judgements [I];
everything else comes from the verified sources in §1.2. Full inputs and the script are in §7.

| # | Language | Tier | Score | ASR | LLM | TTS | Video | Captions | Freq | CEFR | Duolingo (from English) | Evidence |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | Spanish | 1 | 100 | 3 | 3 | 3 | 3 | 3 | 3 | 3 | 41,855,199 | Whisper v2 FLEURS WER 3; Scribe excellent; LLM/MT 2023 1.02; YT auto-captions; Wikipedia 2,154,622 |
| 2 | French | 1 | 100 | 3 | 3 | 3 | 3 | 3 | 3 | 3 | 22,558,002 | Whisper v2 FLEURS WER 8.3; Scribe excellent; LLM/MT 2023 0.99; YT auto-captions; Wikipedia 2,793,136 |
| 3 | German | 1 | 100 | 3 | 3 | 3 | 3 | 3 | 3 | 3 | 15,857,593 | Whisper v2 FLEURS WER 4.5; Scribe excellent; LLM/MT 2023 0.98; YT auto-captions; Wikipedia 3,170,244 |
| 4 | Italian | 1 | 100 | 3 | 3 | 3 | 3 | 3 | 3 | 3 | 10,082,376 | Whisper v2 FLEURS WER 4; Scribe excellent; LLM/MT 2023 1.01; YT auto-captions; Wikipedia 1,999,335 |
| 5 | Russian | 1 | 100 | 3 | 3 | 3 | 3 | 3 | 3 | 3 | 8,067,629 | Whisper v2 FLEURS WER 5.6; Scribe excellent; LLM/MT 2023 0.96; YT auto-captions; Wikipedia 2,000,000 |
| 6 | Portuguese | 1 | 100 | 3 | 3 | 3 | 3 | 3 | 3 | 3 | 4,660,588 | Whisper v2 FLEURS WER 4.3; Scribe excellent; LLM/MT 2023 0.99; YT auto-captions; Wikipedia 1,192,287 |
| 7 | Dutch | 1 | 97 | 3 | 3 | 3 | 3 | 3 | 3 | 2 | 2,700,417 | Whisper v2 FLEURS WER 6.7; Scribe excellent; LLM/MT 2023 0.99; YT auto-captions; Wikipedia 2,233,808 |
| 8 | Polish | 1 | 97 | 3 | 3 | 3 | 3 | 3 | 3 | 2 | 2,159,108 | Whisper v2 FLEURS WER 5.4; Scribe excellent; LLM/MT 2023 0.96; YT auto-captions; Wikipedia 1,717,046 |
| 9 | Ukrainian | 1 | 97 | 3 | 3 | 3 | 3 | 3 | 3 | 2 | 949,626 | Whisper v2 FLEURS WER 8.6; Scribe excellent; LLM/MT 2023 0.96; YT auto-captions; Wikipedia 1,446,102 |
| 10 | Japanese | 1 | 93 | 3 | 2 | 3 | 3 | 3 | 3 | 3 | 17,705,834 | Whisper v2 FLEURS WER 5.3; Scribe excellent; LLM/MT 2023 0.91; YT auto-captions; Wikipedia 1,531,819 |
| 11 | Mandarin | 1 | 93 | 3 | 2 | 3 | 3 | 3 | 3 | 3 | 9,329,463 | Whisper v2 FLEURS WER 14.7; Scribe high; LLM/MT 2023 0.84; YT auto-captions; Wikipedia 1,569,450 |
| 12 | Greek | 1 | 93 | 3 | 3 | 3 | 2 | 3 | 3 | 3 | 2,547,684 | Whisper v2 FLEURS WER 12.5; Scribe excellent; LLM/MT 2023 0.96; YT auto-captions; Wikipedia 275,818 |
| 13 | Vietnamese | 1 | 93 | 3 | 3 | 3 | 3 | 3 | 3 | 1 | 1,811,701 | Whisper v2 FLEURS WER 10.3; Scribe excellent; LLM/MT 2023 0.98; YT auto-captions; Wikipedia 1,306,749 |
| 14 | Czech | 1 | 93 | 3 | 3 | 3 | 2 | 3 | 3 | 3 | 773,799 | Whisper v2 FLEURS WER 13.3; Scribe excellent; LLM/MT 2023 0.96; YT auto-captions; Wikipedia 604,012 |
| 15 | Cantonese | 1 | 93 | 3 | 3 | 3 | 3 | 3 | 3 | 1 | no course | Scribe high; LLM/MT 2023 1.52; YT auto-captions; Wikipedia 154,486 |
| 16 | Hindi | 1 | 90 | 3 | 2 | 3 | 3 | 3 | 3 | 2 | 13,459,016 | Whisper v2 FLEURS WER 21.5; Scribe high; LLM/MT 2023 0.82; YT auto-captions; Wikipedia 172,543 |
| 17 | Turkish | 1 | 90 | 3 | 2 | 3 | 3 | 3 | 3 | 2 | 3,990,256 | Whisper v2 FLEURS WER 8.4; Scribe excellent; LLM/MT 2023 0.93; YT auto-captions; Wikipedia 712,629 |
| 18 | Swedish | 1 | 90 | 3 | 3 | 3 | 2 | 3 | 3 | 2 | 1,898,991 | Whisper v2 FLEURS WER 8.5; Scribe excellent; LLM/MT 2023 0.99; YT auto-captions; Wikipedia 2,631,676 |
| 19 | Norwegian | 1 | 90 | 3 | 3 | 3 | 2 | 3 | 3 | 2 | 1,636,058 | Whisper v2 FLEURS WER 9.5; Scribe excellent; LLM/MT 2023 1.03; YT auto-captions; Wikipedia 696,990 |
| 20 | Indonesian | 1 | 90 | 3 | 2 | 3 | 3 | 3 | 3 | 2 | 1,267,516 | Whisper v2 FLEURS WER 7.1; Scribe excellent; LLM/MT 2023 0.94; YT auto-captions; Wikipedia 806,977 |
| 21 | Finnish | 1 | 90 | 3 | 3 | 3 | 2 | 3 | 3 | 2 | 927,304 | Whisper v2 FLEURS WER 9.7; Scribe excellent; LLM/MT 2023 0.97; YT auto-captions; Wikipedia 629,675 |
| 22 | Danish | 1 | 90 | 3 | 3 | 3 | 2 | 3 | 3 | 2 | 909,891 | Whisper v2 FLEURS WER 13.8; Scribe excellent; LLM/MT 2023 0.99; YT auto-captions; Wikipedia 317,110 |
| 23 | Romanian | 1 | 90 | 3 | 3 | 3 | 2 | 3 | 3 | 2 | 884,967 | Whisper v2 FLEURS WER 14.4; Scribe excellent; LLM/MT 2023 1.00; YT auto-captions; Wikipedia 551,181 |
| 24 | Korean | 1 | 88 | 2 | 2 | 3 | 3 | 3 | 3 | 3 | 11,882,685 | Whisper v2 FLEURS WER 14.3; Scribe good; LLM/MT 2023 0.90; YT auto-captions; Wikipedia 776,244 |
| 25 | Tagalog | 1 | 87 | 3 | 3 | 3 | 3 | 3 | 1 | 1 | no course | Whisper v2 FLEURS WER 13.8; Scribe high; LLM/MT 2023 0.98; YT auto-captions; Wikipedia 50,915 |
| 26 | Persian | 1 | 87 | 3 | 2 | 3 | 3 | 3 | 3 | 1 | no course | Whisper v2 FLEURS WER 32.9; Scribe high; LLM/MT 2023 0.90; YT auto-captions; Wikipedia 1,121,121 |
| 27 | Bengali | 1 | 87 | 3 | 2 | 3 | 3 | 3 | 3 | 1 | no course | Whisper v2 FLEURS WER 104.1; Scribe high; LLM/MT 2023 0.76; YT auto-captions; Wikipedia 193,948 |
| 28 | Tamil | 1 | 87 | 3 | 2 | 3 | 3 | 3 | 3 | 1 | no course | Whisper v2 FLEURS WER 17.5; Scribe high; LLM/MT 2023 0.77; YT auto-captions; Wikipedia 192,815 |
| 29 | Arabic (MSA) | 1 | 85 | 2 | 2 | 3 | 3 | 3 | 3 | 2 | 6,522,382 | Whisper v2 FLEURS WER 16; Scribe good; LLM/MT 2023 0.86; YT auto-captions; Wikipedia 1,341,801 |
| 30 | Thai | 1 | 85 | 2 | 2 | 3 | 3 | 3 | 3 | 2 | no course | Whisper v2 FLEURS WER 11.5; Scribe good; LLM/MT 2023 0.87; YT auto-captions; Wikipedia 190,556 |
| 31 | Hungarian | 1 | 83 | 3 | 2 | 3 | 2 | 3 | 3 | 2 | 579,542 | Whisper v2 FLEURS WER 17; Scribe excellent; LLM/MT 2023 0.94; YT auto-captions; Wikipedia 577,387 |
| 32 | Catalan | 1 | 83 | 3 | 3 | 3 | 2 | 1 | 3 | 3 | no course | Whisper v2 FLEURS WER 7.3; Scribe excellent; LLM/MT 2023 0.97; no YT auto-captions; Wikipedia 809,712 |
| 33 | Swahili | 1 | 80 | 3 | 2 | 3 | 2 | 3 | 2 | 2 | 658,809 | Whisper v2 FLEURS WER 39.3; Scribe high; LLM/MT 2023 0.94; YT auto-captions; Wikipedia 140,611 |
| 34 | Hebrew | 2 | 78 | 2 | 2 | 3 | 2 | 3 | 3 | 2 | 1,300,546 | Whisper v2 FLEURS WER 27.1; Scribe good; LLM/MT 2023 0.84; YT auto-captions; Wikipedia 410,474 |
| 35 | Urdu | 2 | 62 | 1 | 2 | 3 | 3 | 0 | 3 | 1 | no course | Whisper v2 FLEURS WER 22.6; Scribe moderate; LLM/MT 2023 0.84; no YT auto-captions; Wikipedia 737,600 |
| 36 | Welsh | 3 | 58 | 2 | 2 | 3 | 1 | 1 | 2 | 2 | 609,895 | Whisper v2 FLEURS WER 33; Scribe good; LLM/MT 2023 0.87; no YT auto-captions; Wikipedia 280,000 |
| 37 | Hausa | 3 | 58 | 2 | 2 | 2 | 2 | 1 | 2 | 1 | no course | Whisper v2 FLEURS WER 88.9; Scribe good; LLM/MT 2023 0.75; no YT auto-captions; Wikipedia 122,445 |
| 38 | Zulu | 3 | 52 | 1 | 1 | 3 | 2 | 2 | 1 | 1 | 720,728 | Scribe moderate; LLM/MT 2023 0.49; YT auto-captions; Wikipedia 13,116 |
| 39 | Irish | 3 | 45 | 1 | 2 | 3 | 1 | 0 | 1 | 2 | 1,499,506 | Scribe moderate; LLM/MT 2023 0.88; no YT auto-captions; Wikipedia 64,750 |
| 40 | Amharic | 3 | 45 | 1 | 0 | 3 | 2 | 2 | 1 | 1 | no course | Whisper v2 FLEURS WER 140.3; Scribe moderate; LLM/MT 2023 0.25; YT auto-captions; Wikipedia 15,754 |
| 41 | Somali | 3 | 42 | 1 | 1 | 3 | 2 | 0 | 1 | 1 | no course | Whisper v2 FLEURS WER 102.9; Scribe moderate; LLM/MT 2023 0.68; no YT auto-captions; Wikipedia 14,198 |
| 42 | Yoruba | 4 | 38 | 1 | 1 | 2 | 2 | 0 | 1 | 1 | no course | Whisper v2 FLEURS WER 94.8; Scribe moderate; LLM/MT 2023 0.54; no YT auto-captions; Wikipedia 41,393 |
| 43 | Lingala | 4 | 35 | 1 | 2 | 2 | 1 | 0 | 1 | 0 | no course | Whisper v2 FLEURS WER 75.6; LLM/MT 2023 0.31; no YT auto-captions; Wikipedia 5,364 |
| 44 | Yiddish | 4 | 33 | 0 | 3 | 0 | 1 | 0 | 1 | 1 | 280,658 | LLM/MT 2023 0.99; no YT auto-captions; Wikipedia 15,860 |
| 45 | Haitian Creole | 4 | 32 | 1 | 2 | 0 | 1 | 0 | 1 | 1 | 446,536 | LLM/MT 2023 0.88; no YT auto-captions; Wikipedia 72,149 |
| 46 | Kinyarwanda | 4 | 28 | 2 | 0 | 0 | 1 | 1 | 1 | 1 | no course | LLM/MT 2023 0.33; no YT auto-captions; Wikipedia 11,416 |
| 47 | Igbo | 4 | 25 | 1 | 1 | 0 | 1 | 0 | 1 | 1 | no course | Scribe moderate; LLM/MT 2023 0.64; no YT auto-captions; Wikipedia 49,363 |
| 48 | Scottish Gaelic | 4 | 20 | 0 | 1 | 0 | 1 | 0 | 1 | 1 | 547,210 | LLM/MT 2023 0.74; no YT auto-captions; Wikipedia 15,957 |
| 49 | Wolof | 4 | 18 | 1 | 0 | 2 | 1 | 0 | 0 | 0 | no course | Scribe moderate; LLM/MT 2023 0.36; no YT auto-captions; Wikipedia 1,766 |
| 50 | Twi (Akan) | 4 | 12 | 1 | 0 | 0 | 1 | 0 | 0 | 0 | no course | LLM/MT 2023 0.35; no YT auto-captions; Wikipedia 4,749 |
| 51 | Navajo | 4 | 7 | 0 | 0 | 0 | 0 | 0 | 1 | 1 | 281,602 | no YT auto-captions; Wikipedia 22,668 |
| 52 | Quechua | 4 | 7 | 0 | 0 | 0 | 0 | 0 | 1 | 1 | no course | LLM/MT 2023 0.28; no YT auto-captions; Wikipedia 24,773 |
| 53 | Hawaiian | 4 | 3 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 700,673 | no YT auto-captions; Wikipedia 2,901 |

**Notes on surprises:**
- **Catalan** has no YouTube automatic captions [V]; strong ASR makes up for it.
- **Bengali** scores high on ASR only because Scribe rates it "high"; Whisper is unusable
  (104% WER).
- **Urdu** has no YouTube automatic captions [V] and only "moderate" Scribe accuracy.
- **Irish, Welsh, Scottish Gaelic, Hawaiian, Navajo, Yiddish, Haitian Creole** have real learner
  demand on Duolingo (0.3–1.5M each) but little native video and weak or no ASR and TTS. They
  are Tier 3–4 for a feed-first app, whatever their demand.
- **Swahili** is the readiest African language (Scribe "high", YouTube automatic captions, an
  ElevenLabs voice [V], Azure voices [I]). It is the natural first African language.
- **Kinyarwanda** has the largest open ASR set in Africa (2,003 validated Common Voice hours)
  but no TTS vendor and little LLM support.

### 4.3 Recommended expansion order

The order weighs readiness, demand, and the engineering each new script or variety needs.

| Wave | Languages | Why | New engineering |
|---|---|---|---|
| **1** | Spanish, German, Italian, Portuguese | Tier 1, the top of demand, Latin script; French's tokeniser and grader rules adapt with small changes | Per-language prompts, tokeniser, grader rules; Portuguese variety decision (Brazil or Portugal) |
| **2** | Japanese, Korean, Mandarin | High demand, Tier 1, but non-Latin and (Japanese, Chinese) no spaces | Word segmentation for tap-a-word; romanisation and furigana or pinyin layers; CER instead of WER |
| **3** | Russian, Hindi, Arabic, Turkish, Dutch, Polish, Vietnamese, Indonesian, Swedish, Greek | Tier 1 | Cyrillic, Devanagari, Arabic script and right-to-left layout; Arabic dialect decision (MSA or Egyptian or Levantine) |
| **Pilot, in parallel** | **Lingala** | Owner's interest; builds the self-captioning pipeline and native-panel process every Tier 3–4 language needs | §3.9 |
| **4** | Swahili, Hebrew, Ukrainian, Norwegian, Finnish, Danish, Romanian, Czech, Hungarian, Catalan, Tagalog, Thai, Persian | Tier 1–2, smaller demand | Reuse waves 1–3 |
| **5** | Welsh, Irish, Zulu, Hausa, Amharic, Somali, Yoruba | Tier 3–4 with real demand (Duolingo or speaker numbers) | The pilot's pipeline, a native panel each |

Re-score every candidate twice a year: vendor coverage moves fast. ElevenLabs's newest voice
models list Lingala and Wolof, Google's Chirp 3 lists Wolof, Yoruba and Hausa, and the WAXAL
datasets appeared in 2026 [V].

### 4.4 What must become per-language in the architecture

**Already in progress (FE-21, build plan §2.15).** On the device, `TargetLanguageConfig`
(`Models/TargetLanguageConfig.swift`) absorbs `FeedLanguage` and adds varieties, ASR and TTS
locales, the tokeniser id, band edges, vocabulary targets, support defaults and a
`capabilities` set with `LanguageReadiness`; `LanguageKeyed.swift` keys stores by language. On
the server, `CONFIG.languages` (`_shared/config.ts`), language plug-ins in `_shared/lang/`, and
the `languages` table (`0007_languages.sql`). A lint keeps language literals out of the feed
files.

**Not covered by FE-21: French assumptions found in the tree today** (7 December 2026; line
numbers as read, and the tree is moving):

| Area | Where | What is French-specific | What it should become |
|---|---|---|---|
| **LLM prompts** | `ConverseService.swift:116, 150`; `TranslationService.swift:43`; `LessonService.swift:142`; `SpeakFeedbackService.swift:27`; `ScenariosService.swift:29`; `ConceptTagger`; transcript translation in `TranscriptService` | "You are a friendly French conversation tutor", "a precise French dictionary", JSON keys named `french`, `titleFrench`, `correctedFrench` | One prompt template per surface with `{language}`, `{variety}`, `{register}` and native-written few-shot examples per language; JSON keys `target` / `native`; the model id per language (frontier models for Tier 3–4) |
| **Transcripts** | `TranscriptService.swift:131, 136, 153, 158` (`lang: "fr"`, the French-variant retry); `MediaSupport.swift` `TranscriptLanguage` (`.french`, `.english`), `TranscriptOrigin.nativeFrench`; backend `_shared/supadata.ts` | The caption waterfall asks for French and names French | Ask for `config.code`; a new origin `okiriGenerated` (ASR + LLM correction) for languages without captions, shown to learners as such, like today's provenance labels |
| **YouTube fallback** | `YouTubeService.swift:30, 46` | `regionCode=FR`, `relevanceLanguage=fr` hard-coded in the older functions | Use the config (the newer `chartURL`/`searchURL` already take parameters) |
| **Speech recognition** | `SpeechToText.swift:32` | `scribe_v1` (deprecated by ElevenLabs [V]); the language code is optional | Provider and model per language in the config; Scribe v3 for most; a fine-tuned endpoint for Lingala |
| **TTS** | `ElevenLabsTTS.swift:139, 218`; `FrenchSpeech.swift:26`; `DialoguePlayer.swift:54–56`; `TranslationService.swift:271` (`bcp47` "fr-FR") | `eleven_multilingual_v2` (no Lingala, 29 languages); French voice ids; system-voice fallback "fr-FR"; dialogue voices filtered by `hasPrefix("fr")` | Model and voice ids per language; Eleven v4 for languages outside the 29; fallback to silence when there is no system voice for the language |
| **Answer grading** | `AnswerGrader.swift` (elision followers, `leadingArticles`, French thin spaces, accent-slip rule) | French orthography rules | A grader plug-in per language. Lingala: tone marks optional, so a missing tone mark is not an error; French loanwords accepted in both spellings |
| **Tagging and parsing** | `HeuristicTagger.swift:329–332` (French articles), `LessonQuestionParser`, `KeyVocabulary` | French articles and forms | Per-language plug-in, like the server's `_shared/lang/<code>.ts` |
| **Curriculum data** | `ConceptTaxonomy.swift`, `Resources/FoundationContent.json`, `ResourcesData.swift` (idioms, tenses), `ConverseScenario.swift`, `ScenarioGuide.swift` | All French content | Per-language bundles, loaded by `code`; `capabilities.conceptMap` false until one exists |
| **Learn tools** | `TensesView`, `IdiomsView`, the Accent tool, `pronunciation-scoring-design.md`'s French hard sounds | French-only features | Each tool declares the languages it supports; hidden elsewhere |
| **Search** | `0002_clip_pool_schema.sql:148–150, 535–536` (`'french'::regconfig`); `search_normalize.ts:38` (`toLocaleLowerCase("fr")`) | French stemming and lowercasing | `languages.text_search_config` (already in 0007; Lingala and most Tier 3–4 languages: `'simple'`); lowercase with the language's locale |
| **Language lists** | `LanguagePair.swift:17` (`AppLanguage`: six languages, flags) | A fixed enum, English-only native side | Driven by the `languages` table, with the native-language side opened (French natives for Lingala) |
| **Naming and copy** | Target `FluentFrenchIOS`; strings such as "Type it in French" (`FeedCardFlows.swift:115`) | French in names and copy | Copy takes `displayName`; the target rename is cosmetic and can wait |

**Proposed additions to `LanguageCapability`** (for FE-21's owner to consider) [I]:
- split speech into `captionASR` (long-form) and `learnerASR` (short, accented), each with a
  provider and a measured WER;
- `nativeCaptions` vs `generatedCaptions`, so the feed knows whether it must caption clips
  itself;
- `llmTier` (from §1.3's check), which decides whether generated text needs review before it is
  shared;
- store the rubric scores and the date measured in the `languages` table, so the owner's
  dashboard shows readiness per language.

---

## 5. Owner decisions

1. **Expansion order** (§4.3). Recommended: wave 1 Spanish, German, Italian, Portuguese; Lingala
   pilot in parallel.
2. **Lingala pilot budget:** about $13,000–33,000 one-off and 2–3 engineer-months, with the
   go/no-go gates in §3.10.
3. **Native language.** Open French as a native language for Lingala (and later for other
   African languages)? Today only English is offered (`LanguagePair.availableNative`).
4. **Lingala variety and register:** Kinshasa urban Lingala (with French loanwords and
   code-switching, closest to the videos) or the formal register; whether to show tone marks
   (recommended: no, as in everyday writing, with tone taught through audio).
5. **Licences:** no non-commercial models in the product (MMS, Seamless, XTTS, MMS-TTS);
   send the share-alike training-data question (WAXAL Lingala, BibleTTS) to the lawyer with the
   vocabulary plan's questions.
6. **Self-generated captions:** allow Okiri-made captions (ASR + LLM correction) on YouTube
   clips, labelled as Okiri's, for languages without native captions? Check against YouTube's
   terms with the compliance audit (`redesign-pass3-notes.md`, Monetization) [I].
7. **Speech providers:** move `SpeechToText` off the deprecated `scribe_v1`, and TTS to Eleven
   v4 for languages outside Multilingual v2's 29.
8. **Keep the measurement:** commit the scripts and raw results from §7 to the repository (they
   live only in this session's scratch directory now; `docs/README.md` "What was lost").

---

## 6. Sources

Checked 7 December 2026. **[V]** = read at the source; **[I]** = inferred or remembered.

**Benchmarks and papers**
- Radford et al., *Robust Speech Recognition via Large-Scale Weak Supervision* (Whisper), Table 13
  (FLEURS WER), Table 14 (FLEURS BLEU), Figure 11 (training hours): https://arxiv.org/abs/2212.04356 [V]
- Conneau et al., *FLEURS*: https://arxiv.org/abs/2205.12446; dataset card and files:
  https://huggingface.co/datasets/google/fleurs [V]
- Robinson et al., *ChatGPT MT: Competitive for High- (but not Low-) Resource Languages*, Table 11:
  https://arxiv.org/abs/2309.07423 [V]
- NLLB Team, *No Language Left Behind*: https://arxiv.org/abs/2207.04672 [V, fetched]
- Adelani et al., *IrokoBench*: https://arxiv.org/abs/2406.03368 [V]
- Ojo et al., *AfroBench*, Figure 3 (MADLAD sizes): https://arxiv.org/abs/2311.07978 [V]
- Diack et al., *WAXAL*: https://arxiv.org/abs/2602.02734; dataset: https://huggingface.co/datasets/google/WaxalNLP [V]
- Meyer et al., *BibleTTS*: https://masakhane-io.github.io/bibleTTS, https://openslr.org/129 [V]

**Vendors**
- Google Speech-to-Text languages: https://docs.cloud.google.com/speech-to-text/docs/languages [V];
  Chirp 3: https://docs.cloud.google.com/speech-to-text/docs/models/chirp-3 [V]
- Gemini 3.5 Transcribe languages: https://aistudio.google.com/docs/transcribe.md.txt [V]
- Azure Speech language support: https://learn.microsoft.com/azure/ai-services/speech-service/language-support [V]
- AWS Transcribe languages: https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html [V]
- Deepgram models and languages: https://developers.deepgram.com/docs/models-languages-overview [V]
- ElevenLabs models (TTS lists): https://elevenlabs.io/docs/models.md [V]; speech to text:
  https://elevenlabs.io/docs/capabilities/speech-to-text [V]; API pricing: https://elevenlabs.io/pricing/api [V]
- AssemblyAI languages: https://www.assemblyai.com/docs/getting-started/supported-languages [V, search summary]
- OpenAI speech to text: https://developers.openai.com/api/docs/guides/speech-to-text [V]
- Supadata transcript modes: https://docs.supadata.ai/get-transcript [V]
- Meta MMS-1b-all: https://huggingface.co/facebook/mms-1b-all [V]; MMS-TTS Lingala page returned 401 [I]
- Whisper large-v3 card (Apache-2.0), w2v-BERT 2.0 card (MIT), XTTS-v2 card (Coqui Public Model
  License), Seamless M4T v2 (CC-BY-NC): Hugging Face model cards [V]
- Piper: https://github.com/OHF-Voice/piper1-gpl (GPL-3.0) [V]
- YouTube automatic captions: https://support.google.com/youtube/answer/6373554 [V]

**Data and demand**
- OPUS API (Lingala corpora): https://opus.nlpl.eu/opusapi/ [V]
- CC-100 sizes: https://data.statmt.org/cc-100/ [V]
- Wikipedia statistics: each wiki's `api.php?meta=siteinfo&siprop=statistics` [V]; Russian and
  Welsh counts are approximate [I]
- Common Voice stats: https://commonvoice.mozilla.org/api/v1/stats/languages [V]
- Duolingo courses: https://www.duolingo.com/api/1/courses/list [V]; Language Report 2025:
  https://blog.duolingo.com/2025-duolingo-language-report/ [V]
- MLA enrollments, fall 2021: press summaries (Inside Higher Ed, Axios) [V summaries, not the report]
- FSI Lingala Basic Course: https://www.fsi-language-courses.org/fsi-lingala-basic-course/ [V, existence]

---

## 7. Method and reproducibility

All downloads went into this session's scratch directory, treated as untrusted data and read
with `python -I`. Nothing was installed system-wide; nothing in the repository was changed
except this file.

- **FLEURS sample:** `ln_cd` and `fr_fr` test splits from the Hugging Face files; the 269
  sentence ids present in Lingala, French and English were ordered by SHA-1 of the id and the
  first 40 taken; the first recording (by file name) per sentence and language.
- **ASR:** faster-whisper 1.2.1 with the Systran CTranslate2 conversions of Whisper small,
  medium and large-v3; MMS through `transformers` 5.27 and PyTorch 2.15 (CPU).
- **LLM check:** I translated sentences 1–20 of the sample from English into Lingala while
  seeing only the English, and sentences 21–40 from Lingala into English while seeing only the
  Lingala; scored with `sacrebleu` 2.6 (chrF++ = chrF with word order 2).
- **Correction test:** the next 15 sentence ids in the same hash order (never printed in any language before the test); Whisper large-v3 hypotheses printed alone; my corrections written to a file; then scored against the references with the same normalisation.
- **YouTube:** search-result pages parsed for `estimatedResults` and `videoRenderer` entries,
  with and without the Subtitles/CC filter; one-second pauses between requests.
- **Scoring:** a script computes §4.2 from the Whisper table (extracted by position from the
  paper's PDF), the FLORES table (parsed from the paper's text) and the encoded vendor lists.

Scripts and raw results (scratch, not durable):
`/tmp/claude-0/-home-user-okiri-IOS/8aae1715-e437-564e-8035-eab9af92861a/scratchpad/scripts/`
(`select_sample.py`, `run_whisper.py`, `run_mms.py`, `yt_search.py`, `fleurs_table.py`,
`score_languages.py`) and `.../scratchpad/results/`, `.../scratchpad/lang/`.
