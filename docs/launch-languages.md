# Launch languages: which languages to teach first, and how each capability is served

**Status:** proposal for owner review, 7 December 2026. Nothing here changes code. It answers
open decision 20 of `feed-engine-build-plan.md` ("Second language") and turns the language
scope decided in `redesign-pass3-notes.md` (8 December 2026) into a launch set, a routing table
and a build order.

**It builds on:**
- `language-expansion.md`: the readiness rubric, the 53-language tiers, the provider survey and
  the Duolingo demand numbers;
- `redesign-pass3-notes.md`: Latin-script targets now; six native languages (en, es, zh-Hans,
  hi, pt-BR, fr); every capability for every supported language, through per-language provider
  routing or Okiri's own models; MMS as the pre-commercial base for Lingala and for African
  languages, with Okiri's collected data as the lasting asset; a pronunciation card for every
  language;
- `speaking-engine-design.md` §1.3–1.5: the live recogniser and code-switch segmentation;
- `curriculum-map.md`: how the French concept map was built (CEFR can-do statements worked
  backwards into concepts, proving content for both paths);
- `lingala-pilot.md`: the pattern this document mirrors for Haitian Creole and Swahili.

**How to read it.** §0 is the summary (five minutes). §1 is the launch set and the waves. §2
is the capability routing table, with the Haitian Creole and Swahili checks and new
measurements. §3 is the per-language curriculum method and the first A1 concepts per language.
§4 is the native-text and model plan for the smaller languages. §5 is the build order. §6 lists
owner decisions, §7 the sources and §8 the method.

**Evidence tags,** as in `language-expansion.md`:
- **[V]** verified on 7 December 2026 against a primary source (vendor docs, a dataset card or
  file listing, a paper's table, an API response), listed in §7;
- **[M]** measured in this study (method in §8);
- **[I]** inferred: my judgement or an estimate, to be checked.

---

## 0. Summary

### The launch set (13 target languages, in three waves, plus the Lingala pilot)

| Wave | Languages | Why this wave |
|---|---|---|
| **A: launch** | **French** (live), **Spanish**, **English** (as a target for es, pt-BR, hi, zh-Hans and fr natives), **Swahili**, plus **Lingala** as a labelled beta (the pilot already under way) | The two biggest demand drivers, the first heart language that vendors already serve end to end, and the pilot that builds the self-captioning pipeline |
| **B: launch + about 6–8 weeks** | **Portuguese** (Brazil), **German**, **Italian**, **Haitian Creole** (beta) | Three more Tier 1 traffic languages with no new engineering; Haitian Creole as soon as the Lingala pipeline (own captions, own speech worker) exists, because no caption vendor covers it |
| **C: launch + about 3–4 months** | **Dutch**, **Turkish**, **Polish**, **Indonesian**, **Vietnamese** | Mid-size demand, Tier 1 readiness; each brings one new grammar or orthography problem (cases, agglutination, tones) that the per-language architecture must absorb |
| Later | Tagalog; the next African languages (Yoruba, Zulu, Hausa, Kinyarwanda) as each is measured ready | Tagalog has no Duolingo course to size demand, a weak CEFR base, and heavy Taglish code-switching in its video |

### The second language: Spanish

Spanish should go live second. It is the largest demand (41.9M Duolingo learners from English,
nearly twice French) [V], every capability is served off the shelf (Tier 1, 100), and it is
also a native language, so Spanish ↔ French and Spanish ↔ English pairs prove the "no pivot"
rule from both sides. Swahili follows it closely as the third language, because it is the one
that proves what Spanish cannot: a non-Indo-European grammar (noun classes, agglutinative
verbs) and a target language outside Deepgram's code-switching set. The owner may prefer
Swahili second on mission grounds; §6 decision 1 lays out the trade.

### Routing highlights

- **Deepgram Nova-3 multilingual now covers 55 languages** [V], not the 10 that
  `speaking-engine-design.md` §1.3 lists. It includes all six native languages (zh and hi
  included) and every Wave A–C target except Swahili. So the per-word code-switching route
  works for every pair in Waves A–C except pairs whose target is Swahili, Haitian Creole or
  Lingala.
- **Swahili is served by vendors for every capability:** YouTube automatic captions [V],
  ElevenLabs Scribe "High accuracy" (5–10% WER) [V], Google Chirp 3 and Gemini 3.5
  Transcribe [V], Azure real-time STT and four neural voices [V], ElevenLabs v4 and Google
  Chirp 3 HD voices [V], AWS Transcribe in five locales [V]. Live code-switching needs a
  second route (Scribe v3 Live's multilingual mode, or two recognisers plus LLM span
  detection), because Swahili is only monolingual on Deepgram [V].
- **Haitian Creole is served by almost nobody.** It is **not in FLEURS** [V], not in
  ElevenLabs Scribe or TTS [V], not in Google Speech-to-Text or Gemini 3.5 Transcribe [V], not
  on Deepgram [V], has no Azure or Google voice [V], and YouTube has no automatic captions for
  it [V]. It does have **AWS Transcribe `ht-HT`** (batch and streaming) [V], **Azure LLM Speech**
  (batch) [V], Google Translate [V], an **MMS recognition adapter and an MMS-TTS voice** (both
  CC-BY-NC) [V], and the **CMU Haitian Creole speech corpus** under a permissive licence [V].
- **Measured on 40 read utterances each** [M]: Swahili (FLEURS) Whisper large-v3
  33.4% WER, MMS 12.7%; Haitian Creole (CMU) Whisper large-v3
  48.4%, MMS 13.1%. Details in §2.3.
- **Writing:** my own 20-sentence FLORES checks give chrF++ 54.2 English → Haitian Creole
  (Google Translate's published full-devtest score is 53.4) and 58.0 English → Swahili (Google
  64.4) [M, V]. Frontier models write both; Haitian Creole needs the review route Lingala uses.
- **Lingala correction:** MMS-TTS has **no Lingala voice**. Lingala is absent from MMS-TTS's
  1,143-language list and the download is refused [V], so the pass-3 plan to use "MMS-TTS for
  Lingala voice" cannot be followed. Lingala's voice must come from ElevenLabs v4 (which lists
  Lingala [V]) or from an own voice. Haitian Creole and Swahili do have MMS-TTS voices [V].

### Curriculum

One shared, language-neutral **CEFR can-do layer** (the same can-do ids at every level in every
language), and a **concept map written per language** from those can-dos backwards. Concept ids
are shared only where the communicative target is the same (`introducing-yourself`,
`numbers-time`); grammar ids are per language (`ser-vs-estar`, `noun-class-m-wa`,
`tma-markers`). Engine, card formats, mastery rule, proving checklist and authoring pipeline
are reused unchanged. §3.4 lists the first A1 concepts that differ for each launch language.

### Build order (§5)

Twelve work packages, LX-0 to LX-11. The critical path to Spanish live is LX-0 (capability
router) → LX-1 (provider adapters) → LX-3 (remove French assumptions) → LX-4 (curriculum
framework) → LX-5 (Spanish bundle) → LX-6 (go-live gate): about **8–10 weeks** [I]. Swahili
(LX-8) starts its curriculum in week 3 and goes live about 4 weeks after Spanish.

### Decisions for the owner (§6)

1. Second language: Spanish (recommended) or Swahili.
2. English as a Wave A target (needs the native-language interface at launch, which is decided).
3. Varieties: Latin American Spanish, Brazilian Portuguese, standard (Tanzanian) Swahili with
   Kenyan recognition, Port-au-Prince Haitian Creole in the official 1979 spelling.
4. Haitian Creole on the Lingala route: MMS pre-commercially, CMU data plus Okiri's own data
   as the asset, AWS Transcribe as the commercial fallback.
5. Lingala's voice: ElevenLabs v4 or an own voice, since MMS-TTS has none.
6. Tagalog deferred; Vietnamese in Wave C with tone and diacritic work.

---

## 1. The launch set

### 1.1 Candidates, side by side

Duolingo learners from English, readiness tier and score from `language-expansion.md` §4
[V there]; Wikipedia articles [V there]; Whisper large-v2 FLEURS WER [V, Whisper paper];
ElevenLabs Scribe accuracy bucket [V]; YouTube automatic captions [V].

| Language | Duolingo (from English) | Tier (score) | Whisper FLEURS WER | Scribe bucket | YouTube auto-captions | Wikipedia | Role |
|---|---|---|---|---|---|---|---|
| Spanish | 41.9M | 1 (100) | 3.0 | Excellent | Yes | 2,154,622 | Main |
| French | 22.6M | 1 (100) | 8.3 | Excellent | Yes | 2,793,136 | Main (live) |
| English (target) | Most-learned language on Duolingo (Language Report 2025) | 1 [I] | 4.2 | Excellent | Yes | — | Main |
| German | 15.9M | 1 (100) | 4.5 | Excellent | Yes | 3,170,244 | Main |
| Italian | 10.1M | 1 (100) | 4.0 | Excellent | Yes | 1,999,335 | Main |
| Portuguese | 4.7M (fastest growing) | 1 (100) | 4.3 | Excellent | Yes | 1,192,287 | Main |
| Turkish | 4.0M | 1 (90) | 8.4 | Excellent | Yes | 712,629 | Mid |
| Dutch | 2.7M | 1 (97) | 6.7 | Excellent | Yes | 2,233,808 | Mid |
| Polish | 2.2M | 1 (97) | 5.4 | Excellent | Yes | 1,717,046 | Mid |
| Vietnamese | 1.8M | 1 (93) | 10.3 | Excellent | Yes | 1,306,749 | Mid |
| Indonesian | 1.3M | 1 (90) | 7.1 | Excellent | Yes | 806,977 | Mid |
| Tagalog | No course | 1 (87) | 13.8 | High (Filipino) | Yes (Filipino) | 50,915 | Mid, deferred |
| Swahili | 0.66M | 1 (80) | 39.3 | High | Yes | 140,611 | Heart |
| Haitian Creole | 0.45M | 4 (32) | Not in FLEURS | Not supported | No | 72,149 | Heart |
| Lingala | No course | 4 (35) | 75.6 | Listed, no bucket | No | 5,364 | Heart (pilot) |

### 1.2 Why each wave holds what it holds

**Wave A.**
- **Spanish** is the single largest source of learners and the easiest new configuration: a
  Romance language close enough to French that the tokeniser, grader and prompt work is small,
  but with enough different grammar (ser/estar, gustar, preterite against imperfect from A2) to
  prove that concept maps are written per language, not translated.
- **English as a target** has the largest audience of all, but only among learners whose own
  language is not English. It depends on the native-language interface (es, pt-BR, hi, zh-Hans,
  fr), which pass 3 already makes a launch requirement. Every capability is best-in-class.
- **Swahili** is the readiest heart language (Tier 1, score 80) and the most-spoken African
  language Okiri can teach today [I]. Vendors cover captions, ASR, TTS and translation. Its
  grammar forces the per-language grader and morpheme-aware scene judge that Lingala also needs.
- **Lingala** continues as the labelled beta already planned (`lingala-pilot.md`), on MMS.

**Wave B.** Portuguese, German and Italian are pure configuration plus content once Spanish has
proved the path: Tier 1 everywhere, Deepgram code-switching for every native pair, ElevenLabs,
Azure and Google voices. **Haitian Creole** joins as a beta once the Lingala pilot's
self-captioning pipeline and speech worker exist, because nothing else can caption it.

**Wave C.** Dutch, Turkish, Polish, Indonesian and Vietnamese are all Tier 1 with 1.3–4.0M
Duolingo learners. Each is in the owner's "easy mainstream adds" list. Each still brings one
new problem:
- Turkish: agglutination and vowel harmony (the grader and lemmatiser must handle suffix
  chains);
- Polish: seven cases and aspect pairs;
- Dutch: little new beyond German's word order (it can ride on the German grader work);
- Indonesian: affixation and reduplication, very little inflection;
- **Vietnamese:** six tones marked by diacritics stacked on vowel diacritics. Tap-a-word needs
  syllable-to-word grouping (Vietnamese writes spaces between syllables, not words), the grader
  must treat a wrong tone mark as a real error (unlike Lingala's optional tones), typing needs
  Telex or VNI input, and the pronunciation card carries tone. Readiness is otherwise excellent
  (Scribe "Excellent", YouTube auto-captions, Azure voices [V]). That is real work, so it goes
  last in Wave C, not out.

**Deferred: Tagalog.** Its tier score (87) is good, but Duolingo has no course from English to
size demand, CEFR material is thin (CEFR score 1), its OpenSubtitles corpus is small (1.07M
English–Tagalog pairs, against 73.8M for Indonesian) [V], and much everyday Filipino video is
Taglish, which makes "the target language" in captions and the speaking engine harder to
define. Revisit after Wave C.

### 1.3 Content volume

| Language | YouTube volume | Native captions | Text for frequency lists |
|---|---|---|---|
| es, en, pt, de, it, nl, pl, tr, id, vi | Large national media industries [I]; YouTube's "Subtitles/CC" filter keeps 85–92% of results for Spanish and French news queries [M] | Yes, plus automatic captions [V] | OpenSubtitles on OPUS (for example 73.8M English–Indonesian and 37.0M English–Vietnamese pairs) [V]; large web corpora |
| Swahili | Medium: 0.4–7.7M estimated results per everyday query; 137 unique videos from 74 channels on 8 first pages; median 32,000 views [M] | Rare (0.02–0.4% of results pass the CC filter on everyday queries) [M], but **YouTube makes automatic captions for Swahili** [V] | FineWeb-2: 569.5M words in 1.21M documents [V]; CC-100 332 MB [V]; OpenSubtitles only 94,636 pairs [V] |
| Haitian Creole | Small to medium: 23,000–475,000 estimated results per everyday query; 181 unique videos from 102 channels on 10 first pages; median 39,000 views [M] | Rare (0.03–0.25% pass the CC filter; 7 of 181 sampled videos had a CC badge) [M], and **no automatic captions** [V] | FineWeb-2: 226,754 documents [V]; CC-100 9.1 MB [V]; no OpenSubtitles [V] |
| Lingala | Small (`language-expansion.md` §3.5) | Almost none, no automatic captions | `lingala-pilot.md` §3.2 |

`estimatedResults` is loose and counts partial matches (two Swahili queries, *taarifa ya habari*
and *mahojiano*, returned implausible totals); read the ranges and ratios, not the totals.

---

## 2. Capability routing per launch language

### 2.1 How routing works

Each language's config (`TargetLanguageConfig` on the device, `CONFIG.languages[code]` on the
server, both landed in FE-21) gains a **provider chain per capability**: an ordered list of
providers, each with the measured score that put it there and the date measured. The router
takes the first provider that is available, allowed by licence for the current release stage
(pre-commercial or commercial), and above the capability's floor. Everything below is the
starting chain. The readiness harness (LX-2) re-measures twice a year and may reorder it.

**Release stage matters.** Pass 3 allows MMS (CC-BY-NC) while Okiri is pre-commercial. Every
chain that starts with MMS also names the commercially usable fallback that replaces it at the
first paid release.

### 2.2 The routing table

Abbreviations: **YT** YouTube captions through Supadata (manual first, then automatic);
**Scribe** ElevenLabs Scribe v3 ($0.20 per audio hour [V]); **DG multi** Deepgram Nova-3
`language=multi` (55 languages [V]); **G-Chirp** Google Speech-to-Text Chirp 3; **G-Transcribe**
Gemini 3.5 Transcribe; **EL v4** ElevenLabs Eleven v4; **own** a model Okiri fine-tunes and serves
from the speech worker. LLM tiers are defined in §2.4.

| Language | Caption ASR | Live / learner ASR with code-switching | TTS | LLM tier | Translation | Frequency list | News and discover | YouTube volume |
|---|---|---|---|---|---|---|---|---|
| **Spanish** (es-419, Spain recognised) | YT → Scribe (Excellent) [V] | DG multi, per-word language, every native pair [V] | EL v4 → Azure → Google [V for EL list; I for the others] | 1 | LLM; Google Translate cross-check [V] | OpenSubtitles (OPUS) counts + pool transcripts, server-side; SUBTLEX-ESP as a check [I] | Any outlet rewritten (pass 3); Spanish Wikipedia 2.15M | Large |
| **English** (target) | YT → Scribe (Excellent) | DG multi: en with es, pt, hi, zh, fr hints [V] | EL v4 → Azure → Google | 1 | LLM; Google cross-check | OpenSubtitles + pool; SUBTLEX-US as a check [I] | Any outlet; English Wikipedia | Largest |
| **French** (live) | YT → Scribe | DG multi [V] | EL v4 → Azure | 1 | LLM | Lexique (existing plan) | Existing | Large |
| **Portuguese** (pt-BR) | YT → Scribe (Excellent) | DG multi (pt; pt-BR and pt-PT monolingual) [V] | EL v4 → Azure → Google | 1 | LLM | OpenSubtitles + pool; SUBTLEX-PT as a check [I] | Any outlet; Wikipedia 1.19M | Large |
| **German** | YT → Scribe (Excellent) | DG multi [V] | EL v4 → Azure → Google | 1 | LLM | OpenSubtitles + pool; SUBTLEX-DE as a check [I] | Any outlet; Wikipedia 3.17M | Large |
| **Italian** | YT → Scribe (Excellent) | DG multi [V] | EL v4 → Azure → Google | 1 | LLM | OpenSubtitles + pool; SUBTLEX-IT as a check [I] | Any outlet; Wikipedia 2.00M | Large |
| **Dutch** | YT → Scribe (Excellent) | DG multi [V] | EL v4 → Azure | 1 | LLM | OpenSubtitles + pool; SUBTLEX-NL as a check [I] | Any outlet; Wikipedia 2.23M | Large |
| **Turkish** | YT → Scribe (Excellent) | DG multi [V] | EL v4 → Azure (incl. MAI-Voice-2 voices) [V] | 1 | LLM | OpenSubtitles + pool; morphological lemmatiser needed [I] | Any outlet; Wikipedia 0.71M | Large |
| **Polish** | YT → Scribe (Excellent) | DG multi [V] | EL v4 → Azure | 1 | LLM | OpenSubtitles + pool; SUBTLEX-PL as a check [I] | Any outlet; Wikipedia 1.72M | Large |
| **Indonesian** | YT → Scribe (Excellent) | DG multi [V] | EL v4 → Azure (6 voices) [V] | 1 | LLM | OpenSubtitles (73.8M pairs) + pool [V] | Any outlet; Wikipedia 0.81M | Large |
| **Vietnamese** | YT → Scribe (Excellent) | DG multi [V] | EL v4 → Azure (3 voices) [V] | 1 | LLM | OpenSubtitles (37.0M pairs) + pool; syllable-to-word segmenter [V sizes, I segmenter] | Any outlet; Wikipedia 1.31M | Large |
| **Swahili** | YT automatic → Scribe (High, 5–10%) → G-Chirp 3 / G-Transcribe [V]; MMS `swh` for alignment only | No per-word code-switching vendor: **Scribe v3 Live `multilang_mode`** [V] or **DG Nova-3 `sw` + DG multi in parallel + LLM span detection** (§2.5); Azure real-time `sw-KE`/`sw-TZ` [V] for learner lines | EL v4 → Azure (Zuri, Rafiki, Rehema, Daudi) → Google Chirp 3 HD `sw-KE` [V]; MMS-TTS `swh` pre-commercial for pronunciation references [V] | 2 | LLM; Google Translate and Google's Translation LLM both list Swahili [V] | FineWeb-2 (569.5M words) + Common Voice and FLEURS transcripts + pool; rule-based prefix stripper (§4.1) | Any outlet; local outlets such as BBC Swahili and DW Kiswahili [I]; Wikipedia 140,611 | Medium, auto-captioned |
| **Haitian Creole** | **No caption vendor in the usual set.** Own: MMS `hat` pre-commercial → own fine-tune (Whisper or w2v-BERT on CMU + Okiri data); vendor fallbacks AWS Transcribe `ht-HT` batch and Azure LLM Speech [V]; then LLM correction and confidence flags (as Lingala) | AWS Transcribe streaming `ht-HT` [V] or own model in chunks, **plus DG multi for the native side, plus LLM span detection** (§2.5) | **No commercial voice** [V]. MMS-TTS `hat` pre-commercial [V] → own VITS voice from the CMU single-speaker set (148 min) [V] or a new recording | 3 | LLM; Google Translate (NMT, plus custom en↔ht models) [V]; not in Google's Translation LLM list [V] | Pool captions + CMU text + FineWeb-2 + NLLB-mined; almost no inflection (§4.2) | Any outlet; Haitian outlets mostly publish in French [I]; Wikipedia 72,149 | Small–medium, no captions |
| **Lingala** (pilot) | MMS `lin` pre-commercial (owner decision) → own fine-tune; G-Transcribe `ln-CD`, Chirp 2, Azure LLM Speech as checks [V] | Own model in chunks + DG multi for French/English spans + LLM span detection | EL v4 (lists `ln`) [V]; **not MMS-TTS** (no Lingala voice [V]); own voice fallback | 3 | LLM; Google Translate and Translation LLM [V] | `lingala-pilot.md` §3.2 | `lingala-pilot.md` §3.4 | Small, no captions |

**Floors** [I]: caption ASR ≤ 10% WER on read speech and ≤ 20% on real clips after correction;
learner ASR checked on 50 learner attempts (`language-expansion.md` §1.1); TTS native-rated
≥ 4/5 where a rater exists, otherwise passing the automatic checks in §4.3.

### 2.3 Haitian Creole and Swahili: what each provider offers

| Check | Swahili | Haitian Creole |
|---|---|---|
| **FLEURS** | Yes, `sw_ke`: 13.5 h train, 0.8 h dev, 1.9 h test (3,070 / 211 / 487 utterances) [V listing, M hours] | **No.** FLEURS has 102 language folders; none is Haitian Creole [V]. (It does include Kabuverdianu, another creole.) |
| **Whisper** | In the language list (`<|sw|>`) [V]. Trained on 5.4 h of Swahili ASR and 282 h of Swahili→English translation [V]. Published FLEURS WER: 39.3% (large-v2) [V] | In the language list (`<|ht|>`) [V]. Trained on 1.0 h of ASR and 74 h of translation [V]. No published FLEURS number (not in FLEURS) [V] |
| **MMS-1b-all** | Adapter `swh` [V]; CC-BY-NC [V] | Adapter `hat` [V]; CC-BY-NC [V] |
| **MMS-TTS** | `swh` in the list; checkpoint downloadable [V] | `hat` in the list; `facebook/mms-tts-hat` public [V] |
| **Google Speech-to-Text** | `sw` and `sw-KE` on `chirp`, `chirp_2` and `chirp_3` [V] | Not listed [V] |
| **Gemini 3.5 Transcribe** | `sw-KE` [V] | Not listed [V] |
| **Azure STT** | `sw-KE` (real-time, batch, fast), `sw-TZ` (real-time, batch) [V] | `ht-HT` only through Azure LLM Speech (batch); no real-time or fast transcription [V] |
| **AWS Transcribe** | `sw-KE`, `sw-TZ`, `sw-UG`, `sw-RW`, `sw-BI`; batch and streaming (streaming not in every region) [V] | `ht-HT`; batch and streaming (same footnote) [V] |
| **Deepgram** | Nova-3 monolingual `sw`; **not** in the 55-language multilingual set [V] | Not supported [V] |
| **ElevenLabs Scribe** | Listed; "High accuracy" (> 5% to ≤ 10% WER) [V] | **Not listed** [V] |
| **ElevenLabs TTS** | Eleven v4, v4 Turbo, v3 [V] | **Not listed** in v4 or v3 [V] |
| **Azure TTS** | 4 neural voices (2 Kenya, 2 Tanzania) [V] | None [V] |
| **Google TTS** | Chirp 3 HD `sw-KE` [V] | None found [V for the Chirp 3 HD list] |
| **YouTube automatic captions** | Yes [V] | No [V] |
| **Google Translate** | Yes; also in the Translation LLM list [V] | Yes (NMT, and en↔ht custom models); not in the Translation LLM list [V] |
| **FLORES-200, English → X chrF++** (Robinson et al. 2023) | ChatGPT 60.1, NLLB 58.6, Google 64.4 [V] | ChatGPT 47.0, NLLB 51.9, Google 53.4 [V] |
| **My own FLORES check** (20 sentences each way, Claude Opus 5.5) | en→sw 58.0 (chrF 60.7, BLEU 31.5); sw→en 75.5 [M] | en→ht 54.2 (chrF 56.3, BLEU 25.1); ht→en 81.4 [M] |
| **Belebele** (reading comprehension) | `swh_Latn` [V] | `hat_Latn` [V] |
| **Common Voice** | 417 validated hours, 1,548 speakers, CC0 [V] | 0 hours (76 sentences, 3 speakers) [V] |

**My FLORES numbers need care** [M]: twenty sentences each way is a small sample; FLORES has
been public since 2022 and may be in my training data (the Haitian Creole → English score of 81.4
looks inflated for that reason); chrF++ rewards surface overlap, not register.

**ASR measured here** [M]. Forty utterances each, CPU, int8 Whisper with beam 5, greedy MMS,
the same normalisation as `language-expansion.md` §3.2.
- **Swahili:** the 40 FLEURS test sentences chosen by the Lingala study's hash rule (38 of the
  40 are the same sentences as the Lingala and French sample), 534 s of audio.
- **Haitian Creole:** 40 CMU read utterances, one each from 40 Haitian-born speakers (region
  codes N, W, E, S), chosen by SHA-1 of the utterance id, 359 s of audio. The CMU
  sentences come from novels, speeches, newspapers, manuals, primers and web pages [V]; 8 of the
  40 are Bible verses [M], which favours MMS (trained on Bible readings).

| Model | Swahili WER | Swahili CER | Haitian Creole WER | Haitian Creole CER | Language detected (first 10, unforced) |
|---|---|---|---|---|---|
| Whisper large-v3 | 33.4% | 7.0% | 48.4% | 12.5% | Swahili: Swahili 10 of 10; Haitian: Haitian Creole 9, French 1 |
| MMS-1b-all + adapter | 12.7% | 3.3% | 13.1% | 3.2% | (language given) |

For comparison, Lingala with the same method (`language-expansion.md` §3.2): Whisper large-v3
74.7% WER, MMS 11.2%.

**What the numbers say.**
- **MMS is strong on read speech in both languages** (12.7% and 13.1% WER, about 3% CER), as it
  was for Lingala. Haitian Creole's MMS score is not just Bible familiarity: 10.2% on the 8
  Bible verses, 13.9% on the 32 other sentences [M]. MMS is CC-BY-NC, so this is the
  pre-commercial route and the proof that a fine-tuned commercial model can get there.
- **Whisper large-v3 does not caption Haitian Creole** (48.4% WER), though it identifies the
  language correctly (9 of 10). Part of the gap is spelling, not hearing: it drops the
  official accents and writes French-style forms (*sinagogue*, *juif*). Folding diacritics
  brings it to 40.7% WER and 9.7% CER [M]. That low CER makes Whisper large-v3 a good base for
  fine-tuning on CMU's 18 hours [I].
- **Whisper large-v3 on Swahili: 33.4% WER, 7.0% CER,** language identified 10 of 10 [M].
  That is better than the paper's 39.3% for large-v2, and the errors are mostly word
  boundaries and near-misses in a correctly heard sentence. It is not caption quality on its
  own, and Swahili does not need it to be: YouTube automatic captions, Scribe ("High") and
  Chirp come first. Whisper large-v3 or w2v-BERT fine-tuned on Common Voice's 417 hours is
  the commercial own-model route (§4.1).
- **Read speech flatters every system** (`language-expansion.md` §3.4). The CMU recordings are
  clean 1998 read sentences; YouTube speech is faster, noisier and code-switched. Real-clip
  test sets (§4.3) decide the routing, not these numbers.

**Not measured (no keys in this session):** Scribe v3, Google Chirp 3, Gemini 3.5 Transcribe and
Azure for Swahili; AWS Transcribe and Azure LLM Speech for Haitian Creole. LX-2 runs them on
these same 40-utterance samples, which are deterministic and reproducible from the scripts.

### 2.4 LLM tiers

| Tier | Rule | Languages |
|---|---|---|
| **1. Standard** | A fast model may write and gloss; generated text passes the automated audits only. The best 2023 LLM was within 5% of the best MT system on FLORES (§1.2 of `language-expansion.md` scores 3) | es, en, fr, pt, de, it, nl, pl, tr, id, vi |
| **2. Frontier writer** | All target-language text is written by a frontier model with native-written few-shot examples; cross-checked by a second model family before it is cached and shared | sw (and tl later) |
| **3. Frontier plus review queue** | As tier 2, and every shared item (news rewrite, pack, scene) is held in a review queue and labelled until it passes the checks in §4.3; Kiri and scenes carry a "beta language" label | ht, ln |

Per-learner rewrites (pass 3: "one A1 is not every A1") are made at delivery, so a review queue
cannot see each one. For tiers 2–3 the per-learner rewrite is constrained: it may only
recombine sentences and words from the reviewed shared original and the learner's known
lemmas, and it is checked automatically (§4.3) before display [I].

### 2.5 Code-switching where no provider tags each word

Pass 3 requires code-switch detection without per-word language tags. Three routes, in order:

1. **One recogniser with a multilingual mode** (no per-word tag): ElevenLabs Scribe v3 Live
   with `multilang_mode=true` follows switches mid-sentence for languages in its list [V]. It
   covers Swahili with every native language. ElevenLabs does not document a per-word
   language field [I], so the segmenter infers spans from the script and lexicon (below).
2. **Two recognisers on the same audio:** the target recogniser (Deepgram `sw`, AWS `ht-HT`,
   or Okiri's own model) and DG multi constrained to the native language. Each word span is
   assigned to the recogniser with the higher confidence, smoothed by the
   `CodeSwitchSegmenter` rules (`speaking-engine-design.md` §1.5). Cost roughly doubles live
   ASR, about $0.03 more per 5-minute session [I].
3. **LLM span detection** on the target recogniser's output alone: a fast model labels spans
   as target, native or unsure, using the server lexicon (a span of words absent from the
   target lexicon and present in the native one is native). This is the fallback when no
   second recogniser covers the native language, and it is always used for the after-session
   analysis.

**A creole-specific risk** [I]: for French natives learning Haitian Creole, much of the
vocabulary is shared (French is the lexifier), so a French span and a Haitian Creole span can
sound alike. The lexicon check needs French-only function words and morphology (articles
before nouns, conjugated verb endings) as its signals, not vocabulary alone. SE-0's bake-off
must include French → Haitian Creole switching.

---

## 3. Curriculum per language

### 3.1 The method: a shared can-do layer, a concept map per language

**The shared layer.** One catalogue of CEFR can-do statements, paraphrased from the Companion
Volume as `curriculum-map.md` §7 already does for French, but **written without any language's
forms** and given stable ids (for example `cando.a1.interaction.immediate-needs`). Every language
uses the same catalogue, so "A1" means the same thing in Spanish, Swahili and Haitian Creole.
Settings can be adapted per language (a market and a taxi in Kinshasa, a tap-tap in
Port-au-Prince), but the can-do itself does not change.

**The per-language map.** For each language, a linguistically informed author (Claude with the
language's reference descriptions, not a translation of the French list) works backwards from
each can-do:
1. **What forms does this language need to do this?** Introducing yourself needs `ser` in
   Spanish, a zero copula and *se* in Haitian Creole, the *ni* copula and noun-class concord in
   Swahili.
2. **What order do they come in?** From the language's own reference description where one
   exists (Instituto Cervantes' *Plan curricular*, *Profile deutsch*, the English Grammar
   Profile, the *Profilo della lingua italiana* [I]), from university syllabi and grammars where
   it does not (Swahili, Haitian Creole, Lingala), and from the frequency of each form in the
   clip pool's transcripts.
3. **What is hard for a learner from each native language?** This becomes contrast notes on a
   concept, keyed by native language (articles for zh and hi natives learning English; false
   friends for fr natives learning Haitian Creole), not new concepts.
4. **Validate automatically, then with learners** (owner rule: no paid review): every can-do
   has at least one concept; prerequisites are acyclic and sit at or below the concept's level;
   every concept has proving content on both paths (`curriculum-map.md` §8); a second model
   family reviews each concept description; beta learners' error rates per concept flag
   misplaced or missing concepts.

**Ids,** following `lingala-pilot.md` §2.1:
- shared ids where the communicative target is identical (`introducing-yourself`,
  `numbers-time`, `everyday-transactions`, `greetings-politeness`), so analytics compare like
  with like;
- language-specific ids for grammar and pronunciation (`ser-vs-estar`, `noun-class-m-wa`,
  `tma-markers`);
- stores stay keyed by language (`LanguageKeyed`), so a shared id never mixes two languages'
  evidence.

### 3.2 Reused across languages

- the can-do catalogue and the CEFR level definitions;
- card formats: micro lessons, word, phrase and scenario packs, recall quick checks, Say it,
  Talk and Text scenes, the journal, the pronunciation card, level checks;
- the engine: `MasteryRule`, level-up (concepts plus proven high-frequency words), the feed
  recommender, `SceneJudge`'s pattern-then-LLM structure, the speaking engine;
- the proving-content checklist (`curriculum-map.md` §8), the authoring pipeline and its audits;
- the schema (`Concept`: id, name, category, level, prerequisites, description; the five
  categories; the situational extension);
- the vocabulary-target method: receptive lemma targets per level, frequency-first, ranks kept
  server-side.

### 3.3 Per language

- the concept list, its levels and prerequisites;
- all content, and the native-written few-shot examples behind generated text;
- **grading rules** (`AnswerGrader` plug-in): accent and tone-mark policy, elision and
  contractions, agreement rules, accepted variety spellings;
- tokeniser, lemmatiser and the morpheme rules `SceneJudge` matches on;
- the frequency list and its sources;
- varieties and register policy;
- the pronunciation inventory (sounds, tones, rhythm) and its reference audio;
- band edges and vocabulary targets if the frequency data justify different numbers;
- contrast notes per native language.

### 3.4 First A1 concepts that differ, per launch language

Grammar labels only. "Differ" means: not in the French A1 map, or in it with a different
meaning. Each list is a draft for the LX-4 authoring step, ordered roughly by teaching order [I].

**Spanish:** `ser-vs-estar`; `hay-existential`; `gustar-type-verbs` (indirect-object
experiencer); `subject-pronoun-dropping`; `present-ar-er-ir`; `stem-changing-verbs`;
`irregular-first-person-forms`; `tener-expressions`; `ir-a-future`; `personal-a`;
`estar-gerund-progressive`; `contractions-al-del`; `tu-usted-ustedes` (with the vosotros
variety note); `inverted-question-exclamation-marks`; pronunciation: `tapped-and-trilled-r`,
`b-v-merger`, `stress-and-written-accent`, `yeismo-variety`.

**English (target):** `articles-a-an-the` (heavy contrast notes for zh and hi natives);
`be-forms`; `do-support-questions-negation`; `third-person-s`;
`present-simple-vs-continuous`; `plural-s-and-irregular-plurals`; `subject-object-pronouns`;
`there-is-there-are`; `possessive-s`; `can-ability`; `in-on-at-time`;
`countable-uncountable-some-any`; `adjective-before-noun`; `going-to-future`; pronunciation:
`th-sounds`, `vowel-length-and-quality`, `word-stress`, `ending-s-ed-pronunciation`,
`spelling-sound-mismatch`.

**Portuguese (Brazil):** `ser-vs-estar`; `ter-existential` (Brazilian "there is");
`voce-vs-tu-variety`; `contractions-de-em-with-articles`; `gostar-de`;
`present-regular-and-irregular`; `ir-infinitive-future`; `estar-gerund-progressive`;
`proclitic-pronoun-placement`; pronunciation: `nasal-vowels-and-diphthongs`,
`open-closed-e-o`, `unstressed-vowel-reduction`, `t-d-palatalisation`.

**German:** `noun-gender-der-die-das`; `nominative-accusative-case`;
`verb-second-word-order`; `separable-verbs`; `modal-verb-final-infinitive`; `du-vs-sie`;
`plural-patterns`; `kein-vs-nicht`; `possessive-determiners-by-case`;
`present-stem-vowel-change`; `noun-capitalisation`; `compound-nouns`;
`perfekt-haben-sein` (late A1); pronunciation: `umlauts`, `final-devoicing`,
`ich-and-ach-sounds`, `vowel-length`.

**Italian:** `article-forms-il-lo-l-i-gli`; `articulated-prepositions`;
`subject-pronoun-dropping`; `present-are-ere-ire-and-isc`; `essere-vs-stare` (partial
overlap); `c-e-ci-sono`; `piacere-construction`; `tu-vs-lei`; `noun-plural-patterns`;
`passato-prossimo-essere-avere` (late A1); pronunciation: `double-consonants`,
`c-g-before-e-i`, `stress-placement`.

**Swahili:** `noun-class-m-wa`; `noun-class-pairs-ki-vi-m-mi-ji-ma-n`;
`subject-prefixes-and-concord`; `tense-markers-na-li-ta-me`; `negative-conjugation`;
`infinitive-ku`; `copula-ni-si`; `kuwa-na-to-have`; `adjective-concord`;
`possessive-concord`; `demonstrative-concord`; `locative-ni-and-pa-ku-mu`;
`questions-and-question-words`; `swahili-time` (hours counted from dawn); register:
`respect-greetings-shikamoo` and `kenyan-tanzanian-variety-awareness`; pronunciation:
`penultimate-stress`, `prenasalised-consonants`, `loan-consonants-dh-th-gh`.

**Haitian Creole:** `tma-markers` (anterior, progressive, near future, future, and their
order); `bare-verb-reading` (stative present, eventive past); `zero-copula-and-se`;
`postposed-determiner-and-allomorphs`; `plural-yo`; `pronoun-short-forms`;
`possession-by-postposed-pronoun`; `negation-pa`; `questions-eske-and-question-words`;
`gen-have-and-there-is`; `demonstrative-sa`; `no-gender-no-conjugation`; register:
`french-lexifier-contrast` (shared words, shifted meanings, false friends for French natives),
`kreyol-vs-french-diglossia`; orthography: `official-1979-spelling` (accented è and ò, nasal
digraphs); pronunciation: `nasal-vowels`, `rounded-front-vowels-absent`.

**Lingala:** as drafted in `lingala-pilot.md` §2.4 (42 A1 concepts).

**Wave C, first differing concepts, for planning:**
- Dutch: `de-vs-het`, `verb-second`, `separable-verbs`, `diminutive-je`, `er-uses`, `u-vs-jij`,
  `g-and-ch-sounds`;
- Turkish: `vowel-harmony`, `suffix-order`, `sov-word-order`, `case-suffixes`, `var-yok`,
  `present-continuous-iyor`, `possessive-suffixes`, `question-particle-mi`;
- Polish: `case-system-intro` (nominative, accusative, instrumental first),
  `aspect-pairs`, `past-tense-gender`, `no-articles`, `pan-pani-formal`,
  `sibilant-series`;
- Indonesian: `time-words-not-tense` (*sudah*, *sedang*, *akan*), `ada-existential`,
  `relative-yang`, `ber-and-me-prefixes`, `reduplication-plural`, `pronouns-and-politeness`,
  `classifiers`;
- Vietnamese: `six-tones`, `tone-and-vowel-diacritics`, `classifiers`, `kinship-pronouns`,
  `aspect-particles`, `copula-la`, `question-particles`, `northern-southern-variety`.

---

## 4. Native text and models for the smaller languages

Mirroring `lingala-pilot.md` §3 and the pass-3 decision (MMS as the pre-commercial base;
Okiri's own collected data as the asset).

### 4.1 Swahili

**Swahili does not need its own models to launch.** Vendors cover every capability (§2.3). It
needs own models for three things only: Okiri's pronunciation card (MMS alignment, as pass 3
decided), a cheaper caption route at scale, and a commercially licensed fallback.

| Corpus | Size | Licence | Use |
|---|---|---|---|
| **Common Voice** `sw` | 417 validated hours, 1,548 speakers [V] | CC0 [V] | Main ASR fine-tuning set (read speech) |
| **FLEURS** `sw_ke` | 13.5 h train, 0.8 h dev, 1.9 h test [M] | CC-BY 4.0 [V] | Fine-tuning and the read-speech benchmark (the §2.3 sample) |
| **WAXAL** `swa_tts` | 1.38 GB of audio files [V]; hours not read | CC-BY-SA 4.0 (Makerere or Loud and Clear; the card's provider table) [V] | Own TTS voice; pronunciation references |
| **FineWeb-2** `swh_Latn` | 569.5M words, 1.21M documents [V] | ODC-By 1.0 [V, card] | Frequency list (after filtering religious domains), LM for text checks |
| **CC-100** `sw` | 332 MB compressed [V] | Common Crawl terms [I] | Cross-check |
| **OPUS** en–sw | 32.8M pairs (NLLB-mined 23.5M, CCMatrix 5.8M, CCAligned 2.0M); OpenSubtitles 94,636 [V] | Mixed; NLLB ODC-BY [I] | Glossary seeding, MT evaluation |
| **Wikipedia** | 140,611 articles [V] | CC BY-SA | Small weight; discover cards |

**Fine-tuning path** [I]: Whisper large-v3 (Apache-2.0) or w2v-BERT 2.0 (MIT) with a CTC head, on
Common Voice + FLEURS (about 430 hours, all commercially usable) plus Okiri's corrected
captions. Expected read-speech WER under 15% from the data volume alone [I]. Compute about
$100–300 [I]. Pre-commercially, MMS `swh` serves forced alignment for the pronunciation card.

**Frequency list:** Swahili is agglutinative, so word forms scatter (one verb root appears in
dozens of subject-tense-object combinations). Lemmatise with a rule-based stripper of subject
prefix, tense marker, object infix and extensions, written in LX-8 and checked against a
FineWeb-2 sample; keep ranks server-side.

### 4.2 Haitian Creole

**Haitian Creole is the Lingala case with better data and a simpler morphology.** No caption,
voice or code-switching vendor covers it (§2.3), so it runs on the Lingala pipeline: MMS while
pre-commercial, own models as the lasting route, the clip pool's corrected captions as the
asset.

| Corpus | Size | Licence | Use |
|---|---|---|---|
| **CMU Haitian Creole speech** (DIPLOMAT, 1997–1998) | 150 native speakers (105 recorded in Haiti, 45 in Pittsburgh, Paris and New York); 4,628 multi-speaker utterances in `data/` plus `data2/` [V]; about 18 hours in all, including a 148-minute single-speaker TTS set [V for the TTS minutes, I for the total] | Permissive: free use and redistribution including sale, keeping the copyright notice, marking modifications, and no endorsement claims [V, COPYING] | **Main ASR fine-tuning set** and the read-speech benchmark (the §2.3 sample); its single-speaker set seeds an own TTS voice |
| **CMU Haitian Creole text** | Medical phrases (NESPOLE!), DIPLOMAT parallel text; the recording sentences were selected from a 1.2-million-word pool [V] | Same licence [V] | Glossary, ASR-correction lexicon |
| **FineWeb-2** `hat_Latn` | 226,754 documents, 297 MB of Parquet [V] | ODC-By 1.0 [V] | Frequency list and text LM after filtering religious domains |
| **CC-100** `ht` | 9.1 MB compressed [V] | Common Crawl terms [I] | Cross-check |
| **OPUS** en–ht | 15.8M pairs (NLLB-mined 15.1M, CCAligned 0.56M); fr–ht 4.4M; no OpenSubtitles [V] | Mixed | Glossary seeding, MT evaluation |
| **Wikipedia** | 72,149 articles [V] | CC BY-SA | Low weight: many articles are short stubs [I] |
| **Common Voice** | 0 hours [V] | CC0 | None now |
| Community uploads on Hugging Face (re-packs of CMU; small "natural speech" sets) | Small [V, listing] | Declared MIT, provenance unclear [V] | Do not use; take CMU from the source |
| Bible (MMS data) | — | — | Excluded from ranking and register, as for Lingala |

**Fine-tuning path** [I]: Whisper large-v3 already has a Haitian Creole token and 74 hours of
Haitian Creole speech-translation training. Fine-tune it (or w2v-BERT 2.0) on CMU's 18 hours plus
10 hours of Okiri's own corrected clip captions. Haitian Creole has a near-phonemic official
spelling and no inflection, which makes it easier than Lingala at the same data size [I]. CMU
is 1998 read speech; real-clip WER will be higher until in-domain hours are added, exactly as
for Lingala.

**TTS:** pre-commercially MMS-TTS `hat`; commercially, an own VITS voice trained on CMU's
148-minute single-speaker set (permissive licence), with a newer recording later if the 1998
voice sounds dated.

**Frequency list:** Haitian Creole has almost no inflection: no gender, no conjugation, and
tense, mood and aspect are separate words. Word forms are nearly lemmas. The only folds needed
are pronoun short forms (*m*/*mwen*, *l*/*li*, *n*/*nou*, *y*/*yo*) and determiner allomorphs.
Sources: the clip pool's corrected captions (spoken), FineWeb-2 and NLLB-mined text (written),
CMU text; Bible excluded.

### 4.3 Evaluation without paid panels

Pass 3 rules out paid human review. What replaces the native panel of `lingala-pilot.md`, in
order of strength:

**Speech recognition.**
1. **Public read-speech tests:** FLEURS (sw), Common Voice test (sw), CMU held-out speakers (ht).
   Fixed samples, re-run on every model change.
2. **Human-captioned real clips as references.** Videos whose creators uploaded their own
   captions in the language (the CC badge, verified as human by timing and casing) give
   natural-speech references at no cost: Swahili broadcasters, the 7 of 181 Haitian Creole
   videos found with a CC badge, and more from the query bank [M counts, I method]. Exclude
   their channels from training.
3. **Cross-system agreement:** where two independent recognisers agree, the span is very likely
   right; disagreement rate per clip is the caption confidence and the trigger for a "captions
   may be wrong" label [I].
4. **Learner reports:** a "this caption is wrong" tap on any word, with heritage learners
   weighted higher; corrected spans become training data.

**Generated text (Kiri, news rewrites, packs, scenes).**
1. **FLORES and Belebele scores** for the chosen model, rerun on every model change
   (`language-expansion.md` §1.3).
2. **Round trip:** translate the generated text back to the learner's own language with a
   second model family and compare meaning with the intended content.
3. **Lexicon attestation:** every word must occur in the frequency corpus at least a set number
   of times; unattested words are flagged as likely invented (the failure seen in the Lingala
   correction test).
4. **Language-model naturalness:** perplexity under a small n-gram or transformer model trained
   on FineWeb-2 and the corrected captions; outliers go to the review queue.
5. **Volunteer heritage reviewers:** unpaid, credited in the app, reviewing the queue. This is
   community contribution, not a paid panel; the owner should confirm it fits the rule.
6. **Learner signals:** "this sounds wrong" reports and abnormal skip rates on a generated card.

**TTS.** Automatic: synthesise, recognise with the best ASR, and compare with the input text
(intelligibility WER); compare pitch range and speaking rate with native clips. Then learner
reports.

---

## 5. Build order

**Goal:** a second language live quickly that proves the per-language architecture, then the
rest of the waves as configuration plus content.

| # | Package | Size [I] | Depends on | Delivers |
|---|---|---|---|---|
| **LX-0** | **Capability router.** Provider chains per capability in `TargetLanguageConfig` and `CONFIG.languages`; licence stage per provider (pre-commercial or commercial); `LanguageCapability` split as `language-expansion.md` §4.4 proposes (caption ASR, learner ASR, native or generated captions, LLM tier); readiness stored in the `languages` table | M, 4 days | FE-21 (landed) | One place that decides who serves what |
| **LX-1** | **Provider adapters** behind Edge Functions: Scribe v3 (replacing deprecated `scribe_v1`), Eleven v4 TTS, Azure STT and TTS, Google Chirp 3, Gemini 3.5 Transcribe, AWS Transcribe; DG multi is SE-3's. The **speech worker** (Python) for MMS, Whisper and own models, shared with the Lingala pilot | L, 8 days (worker shared) | LX-0 | Every vendor in §2.2 callable by language |
| **LX-2** | **Readiness harness.** Commit `language-expansion.md` §7's and this document's scripts; fixed samples per language (FLEURS, Common Voice, CMU, FLORES, Belebele); a provider bake-off command; the twice-yearly re-score writing to `languages` | M, 4 days | LX-1 | Routing backed by numbers, not lists |
| **LX-3** | **Remove French assumptions** listed in `language-expansion.md` §4.4: prompt templates with `{language}`; grader, tokeniser and tagger plug-ins; TTS fallback to silence; transcript waterfall by `config.code`; search text configuration per language | L, 8 days | LX-0 | French becomes one configuration among many |
| **LX-4** | **Curriculum framework.** The can-do catalogue (§3.1) as data; per-language concept bundles loaded by code; contrast notes keyed by native language; automated map validation (§3.1 step 4); per-language frequency pipeline (OpenSubtitles + pool, server-side) | M, 5 days, plus the can-do catalogue | LX-3 | The pattern every language follows |
| **LX-5** | **Spanish bundle.** A1–A2 concept map; content through the authoring pipeline; `es` grader plug-in (accents, ñ, inverted marks); frequency list; query bank and channel seeds; few-shot examples; Talk and Text scenarios | L, 3 weeks of content, mostly parallel | LX-4 | Spanish A1–A2 |
| **LX-6** | **Spanish go-live gate:** FE-1 gates in `es`; readiness check; SE-0 bake-off pairs es↔en and es↔fr; the language flag on | S, 2 days | LX-5, SE-3 | **Second language live** |
| **LX-7** | **English as a target:** needs native-language WP1, WP9 and WP13 (`native-language-plan.md`); English bundle (A1–A2) with contrast notes for es, pt, hi, zh and fr natives | L, 3 weeks | LX-6, native WPs | Wave A English |
| **LX-8** | **Swahili:** bundle; agglutinative grader and morpheme-level `SceneJudge` (shared with `lingala-pilot.md` §5.2); two-recogniser or Scribe-multilang code-switching (§2.5); the Swahili lemmatiser; MMS alignment for the pronunciation card | L, 4 weeks; curriculum starts in week 3 | LX-4, LX-1 | Wave A Swahili; proves non-Romance and non-Deepgram routes |
| **LX-9** | **Self-captioning pipeline** (shared with the Lingala pilot): batch ASR, LLM correction with confidence, cross-system agreement, the `okiriGenerated` caption origin, learner caption reports | L, 2 weeks | LX-1 | Captions for languages YouTube does not caption |
| **LX-10** | **Haitian Creole:** CMU-based fine-tune, MMS pre-commercial, AWS fallback; own TTS voice; bundle; French-lexifier contrast notes; review queue | L, 4 weeks | LX-9, LX-8 (grader patterns) | Wave B Haitian Creole beta |
| **LX-11** | **Waves B and C bundles:** Portuguese, German, Italian; then Dutch, Turkish, Polish, Indonesian; Vietnamese with the syllable segmenter, tone-aware grader and Telex input | 2–3 weeks each, overlapping | LX-6 | Waves B and C |

**Critical path to the second language:** LX-0 → LX-1 → LX-3 → LX-4 → LX-5 → LX-6, about 8–10
weeks [I], with LX-5's content authoring overlapping LX-3 and LX-4. LX-2 runs beside it and must
be done before LX-6's gate.

**Why this order proves the architecture.** Spanish exercises every per-language seam (router,
prompts, grader plug-in, concept bundle, frequency pipeline, query bank) with no new vendor
risk, so any failure is an architecture bug, not a data gap. Swahili then exercises the seams
Spanish cannot: a non-Deepgram code-switching route, an agglutinative grader and lemmatiser,
and morpheme-level scene matching. Haitian Creole then exercises the own-model route that
Lingala opens.

---

## 6. Owner decisions

1. **Second language.** Recommended: **Spanish**, then Swahili about four weeks later. The
   alternative is Swahili second, which puts the mission first and proves more of the
   architecture at once, at the cost of about 4–6 weeks before a second language is live [I]
   and of debugging architecture and Swahili-specific problems at the same time.
2. **English as a Wave A target.** It depends on the native-language interface (es, pt-BR, hi,
   zh-Hans, fr), which pass 3 already makes a launch requirement. Recommended: yes.
3. **Varieties.**
   - Spanish: Latin American as taught, Spain recognised (grader accepts both; vosotros taught
     for recognition).
   - Portuguese: Brazilian.
   - Swahili: standard Swahili (*Kiswahili sanifu*, Tanzanian-based) taught, Kenyan usage
     recognised; Sheng as recognition only at B1+.
   - Haitian Creole: Port-au-Prince usage in the official 1979 (IPN) spelling, the spelling the
     CMU corpus uses [V].
4. **Haitian Creole on the Lingala route.** MMS pre-commercially; the CMU corpus and Okiri's own
   corrected captions as the asset; a commercial swap to an own fine-tune, with AWS Transcribe
   as the paid fallback. Extend pass 3's MMS licence note to Haitian Creole and Swahili.
5. **Lingala's voice.** MMS-TTS has no Lingala voice [V]. Choose: ElevenLabs v4 (test with
   heritage volunteers first) or an own voice (BibleTTS pre-training plus a recorded speaker,
   `lingala-pilot.md` §3.3.2).
6. **Update `speaking-engine-design.md` §1.3:** Deepgram's multilingual set is now 55 languages
   [V]; SE-0's bake-off should test zh and hi native spans, and the Swahili and Haitian Creole
   routes of §2.5.
7. **Volunteer reviewers.** Are unpaid, credited heritage-speaker reviewers within the "no paid
   review" rule? Recommended: yes, as the strongest free check for tier 3 languages.
8. **Tagalog deferred; Vietnamese last in Wave C.**

---

## 7. Sources

Checked 7 December 2026. **[V]** = read at the source.

**Inherited from `language-expansion.md` §6** (not re-read unless stated): Duolingo course
counts and Language Report 2025; Whisper paper Table 13 and Figure 11 (re-read here for the
Swahili and Haitian Creole training hours); Robinson et al. 2023 FLORES table (re-read here for
`hat_Latn` and `swh_Latn`); Wikipedia counts; the 53-language scores.

**Datasets**
- FLEURS file listing (102 languages): https://huggingface.co/api/datasets/google/fleurs/tree/main/data [V]
- FLORES-200: https://dl.fbaipublicfiles.com/nllb/flores200_dataset.tar.gz [V]
- CMU Haitian Creole data, licence and corpus description: http://www.speech.cs.cmu.edu/haitian/ and `speech/speech-corpus-descr.html`, `speech/data/cmu_haitian_speech/COPYING` [V]
- Common Voice statistics: https://commonvoice.mozilla.org/api/v1/stats/languages [V]
- WAXAL configs and provider licences: https://huggingface.co/datasets/google/WaxalNLP [V]
- FineWeb-2 sizes: https://datasets-server.huggingface.co/size?dataset=HuggingFaceFW/fineweb-2 and the card's table [V]
- CC-100 sizes: https://data.statmt.org/cc-100/ [V]
- OPUS API: https://opus.nlpl.eu/opusapi/ [V]
- Belebele files: https://huggingface.co/datasets/facebook/belebele [V]
- Hugging Face dataset search for Haitian Creole speech [V, listing]

**Models**
- MMS-1b-all (adapters `hat`, `swh`; CC-BY-NC): https://huggingface.co/facebook/mms-1b-all [V]
- MMS-TTS language list: https://dl.fbaipublicfiles.com/mms/tts/all-tts-languages.html; `hat.tar.gz` and `swh.tar.gz` downloadable, `lin.tar.gz` refused; `facebook/mms-tts-hat` and `-swh` public, `-lin` refused [V]
- Whisper large-v3 tokenizer (`<|ht|>`, `<|sw|>`) [V, local file]

**Vendors**
- ElevenLabs speech to text (languages, accuracy buckets, mixed-language audio) and models (TTS lists): https://elevenlabs.io/docs/capabilities/speech-to-text, https://elevenlabs.io/docs/models [V]; realtime language options (`multilang_mode`): https://elevenlabs.io/docs/eleven-api/guides/how-to/speech-to-text/realtime/language-options [V]; pricing: https://elevenlabs.io/pricing/api [V]
- Deepgram models and languages (Nova-3 multilingual, 55 languages): https://developers.deepgram.com/docs/models-languages-overview and https://developers.deepgram.com/docs/multilingual-code-switching [V]
- Google Speech-to-Text languages: https://docs.cloud.google.com/speech-to-text/docs/languages [V]
- Gemini 3.5 Transcribe languages: https://aistudio.google.com/docs/transcribe.md.txt [V]
- Google Chirp 3 HD voices: https://docs.cloud.google.com/text-to-speech/docs/chirp3-hd [V]
- Google Cloud Translation languages: https://docs.cloud.google.com/translate/docs/languages [V]
- Azure Speech language support (STT, fast and LLM Speech, TTS): https://learn.microsoft.com/azure/ai-services/speech-service/language-support [V]
- AWS Transcribe languages: https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html [V]
- YouTube automatic captions: https://support.google.com/youtube/answer/6373554 [V]

**Curriculum references named but not read** [I]: Instituto Cervantes *Plan curricular*; *Profile
deutsch*; English Profile; *Profilo della lingua italiana*; SUBTLEX lists for es, de, nl, pl,
it, pt and US English (licences to check before any use).

---

## 8. Method

All downloads went into a new scratch folder
(`/tmp/claude-0/-home-user-okiri-IOS/8aae1715-e437-564e-8035-eab9af92861a/scratchpad/launch/`),
kept apart from the scripts, treated as untrusted data and read with `python -I`. Nothing in the
repository changed except this file.

- **Swahili sample:** FLEURS `sw_ke` test; sentence ids present in the Lingala, French and
  English FLEURS tests, ordered by SHA-1 of the id (the Lingala study's rule), first 40 present
  in Swahili, first recording by file name. 38 of the 40 ids match the Lingala study's sample.
- **Haitian Creole sample:** CMU `txt.done.data` (4,628 utterances); speakers whose code marks
  a Haitian region (N, W, E, S); ordered by SHA-1 of the utterance id; first utterance per
  speaker until 40. Audio fetched file by file from the CMU server.
- **ASR:** faster-whisper 1.2.1, Whisper large-v3 int8 on 4 CPU threads, beam 5, temperature 0,
  no VAD, language forced; language identification unforced on the first 10 clips. MMS-1b-all
  through `transformers` 5.27 with the `swh` and `hat` adapters, greedy CTC. Text lowercased,
  punctuation removed, apostrophes split; WER and CER with `jiwer`.
- **LLM check:** FLORES-200 devtest lines ordered by SHA-1 of `flores-<lang>-<line>`; lines 1–20
  translated English → X seeing only the English, lines 21–40 X → English seeing only X;
  scored with `sacrebleu` 2.6 (chrF++ = chrF with word order 2).
- **YouTube:** `ios/tools/language-readiness/yt_search.py` unchanged, 8 Swahili, 8 Haitian
  Creole and 2 control queries, with and without the Subtitles/CC filter.
- **Vendor lists:** each vendor's language page fetched and its tables parsed; rows for
  Swahili and Haitian Creole read directly.

Scripts (`select_sw.py`, `select_ht.py`, `run_whisper2.py`, `run_mms2.py`, `pick_flores.py`,
`yt_stats.py`, `gtable2.py`) and raw results are in the scratch folder's `scripts/` and
`results/`. They are not durable; LX-2 commits them to `ios/tools/language-readiness/`.
