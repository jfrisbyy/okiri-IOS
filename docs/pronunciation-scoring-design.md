# Pronunciation scoring: design

> **History note (owner, 8 December 2026, night).** The Azure beta proposed here for French is
> **dropped**. Pronunciation feedback in every language, French included, uses the free MMS-based
> scoring of `docs/pronunciation-cadence-mms.md` at the Practice level, and it never counts toward
> level-up. Nothing in config offers Azure (`CONFIG.pronunciation`, `Tuning.pronunciationDefaultScorer`,
> `Services/PronunciationPolicy.swift`). The analysis below is kept as the record of how the decision
> was reached; its Azure sections, file plan and costs are no longer the plan.

**Status:** proposal for owner review, 7 December 2026. Superseded for the scorer choice (see the note
above); the D8 reasoning, what is scored and the mastery rules still stand. It answers decision D8 in
`curriculum-map.md` §4: "Transcript match is accepted for practice now. Build phoneme-level
scoring. Pronunciation stays out of the level-up requirement until phoneme scoring exists."
Roadmap package P20 ("Acoustic scoring") is the engine slot this fills.

**How to read it.** §1 says what the app does today. §2 sets out the options, with facts
marked **[V]** (verified against a primary source on 7 December 2026, linked in §9) or
**[I]** (inferred: my judgement or an estimate, to be checked by the spike in §6).
§3 is the recommendation. §4 covers what is scored and what the learner sees. §5 covers
mastery evidence. §6 is the implementation plan; §7 privacy; §8 cost; §10 the owner's
decisions.

**Nothing here changes code.** Another job is editing `ios/` now. File names in §6 are a
plan.

---

## 1. What the app does today

| Piece | File | What it does |
|---|---|---|
| Recording | `Services/VoiceRecorder.swift` | AAC `.m4a`, 44.1 kHz mono, capped (`Tuning.feedShadowingRecordingSeconds` = 15 s for Say-it) |
| Speech to text | `Services/SpeechToText.swift` | Posts the clip **from the device** to ElevenLabs `/v1/speech-to-text`, `model_id = scribe_v1`, with the client-shipped key `EXPO_PUBLIC_ELEVENLABS_API_KEY`. `enable_logging` is not set |
| Scoring | `Services/ShadowingScorer.swift` | Pure. Folds accents, case and punctuation, splits at apostrophes and hyphens, aligns attempt and line by longest common subsequence. `score = matched parts / max(line parts, attempt parts)` |
| Flow | `Services/FeedCardFlows.swift` (`FeedShadowing`) | Say-it sheet stages; bands from `Tuning.shadowingGoodScore` (0.8) and `shadowingFairScore` (0.5) |
| Speak feedback | `Services/SpeakFeedbackService.swift` | An LLM reads the **transcript** and returns a 0–100 "fluency" score and concept ids |
| Accent page | `Views/AccentView.swift`, `Models/ResourcesData.swift` | 40 words in 5 sound categories, each with an IPA string; listen-only. Categories already map to `nasal-vowels`, `guttural-r`, `vowel-contrasts`, `silent-final-consonants` |

The app does not use `SFSpeechRecognizer` or `SpeechAnalyzer` anywhere.

**Why transcript match cannot judge pronunciation.** A modern recogniser has a strong
language model. When a learner says *tu* as [tu], the most probable French sentence is
often still the one with *tu*, so the transcript matches and the learner hears "Spot on".
The reverse also happens: a well-pronounced rare word is transcribed as a common one and
the learner is told they missed it. The transcript measures whether a French listener's
best guess at the words matches the line. It does not measure articulation. **[I]**,
but it is the standard argument in the pronunciation-assessment literature and the
reason the Expo app paid for a separate scorer.

**What Expo had.** `expo/hooks/useAzurePronunciation.ts` and `expo/server/index.js`
(`/api/pronunciation-assessment`) called Azure Pronunciation Assessment with
`fr-FR`, phoneme granularity, `phonemeAlphabet = 'IPA'` and `nbestPhonemeCount = 5`.
Azure's documentation says phoneme names and spoken-phoneme candidates exist **only for
`en-US`** **[V]**. So on French, Expo requested two features the service does not provide.
It would have received per-phoneme scores with no phoneme labels. The port dropped all
of it (`roadmap.md`, "Two corrections").

---

## 2. Options

### 2.1 Apple frameworks (on device, no download, free)

| Fact | Status |
|---|---|
| `SFTranscriptionSegment` exposes `substring`, `confidence`, `alternativeSubstrings`, `timestamp`, `duration`. Its `voiceAnalytics` (jitter, shimmer, pitch, voicing) is deprecated on the segment; `SFSpeechRecognitionMetadata` carries speech metadata instead | [V] |
| `SpeechAnalyzer` and `SpeechTranscriber` are **iOS 26+**. Result attribute options: `audioTimeRange`, `transcriptionConfidence`. Reporting options: `alternativeTranscriptions`, `volatileResults`, `fastResults`. `DictationTranscriber` and `SpeechDetector` (voice activity) are the other modules | [V] |
| **Neither API returns phonemes, phone timings or phone scores.** The output is words, with confidence, alternatives and time ranges | [V] (the documented API surface has no phonetic output) |
| `SFCustomLanguageModelData.CustomPronunciation(grapheme:phonemes:)` (iOS 17+) adds vocabulary terms with **X-SAMPA** pronunciations; `supportedPhonemes(locale:)` lists the accepted symbols per locale | [V] |
| `fr-FR` is supported for on-device recognition by both APIs | [I] (runtime check: `supportsOnDeviceRecognition`, `SpeechTranscriber.supportedLocales`) |
| Okiri's deployment target is iOS 18, so `SpeechAnalyzer` could only be an iOS 26 path | [V] (repo) |

**Verdict.** Apple gives a free, private, on-device **transcript**. It is a good privacy
fallback for transcript match (it could replace ElevenLabs for Say-it), but it cannot
score phonemes. One trick is worth a later experiment: register competitor
pronunciations as custom terms, for example decoy entries for [tu] against [ty], and see
which one the recogniser picks. That is still word-level and biased by the language
model, so it is **not** a candidate for mastery evidence. **[I]**

### 2.2 On-device phoneme recognition (open models)

| Model | Size | French | Licence | Notes |
|---|---|---|---|---|
| **facebook/wav2vec2-xlsr-53-espeak-cv-ft** | 1.26 GB fp32 checkpoint [V]; about 315 M parameters; about 630 MB fp16 and about 160–320 MB with 4- or 8-bit weight compression [I] | French is one of the CommonVoice **training** languages in the paper (Xu, Baevski and Auli 2021, Table 1) [V]. CTC vocabulary of 392 eSpeak phones, including ɑ̃ ɔ̃ ɛ̃ œ̃ y u ø œ ə ʁ [V] | **Apache-2.0** [V] | CTC frame posteriors, which is exactly what goodness-of-pronunciation scoring needs. 16 kHz input [V] |
| facebook/wav2vec2-lv-60-espeak-cv-ft | Same class | Same CV fine-tuning; English-only pretraining (LV-60) | Apache-2.0 [V] | Weaker choice for French [I] |
| **ZIPA-Cr-small** (Zhu et al., ACL 2025) | **64 M parameters** [V]; about 130 MB fp16, about 65 MB int8 [I]. ONNX fp32, fp16 and int8 exports are published "for browsers and phones" [V] | Trained on IPA-Pack++, which is multilingual; French phone error rate not checked [I] | Code MIT [V]. Weights **CC BY 4.0** [V], so attribution is required. **Avoid the `-ns` variants: CC BY-NC-SA** [V] | CR-CTC models give CTC posteriors. Token set is "ipa_simplified" (127 units). Whether it keeps the nasal tilde must be checked [I] |
| Allosaurus | Small | Universal phone set | **GPL-3.0** [V] | GPL-3 is widely held to conflict with App Store terms, so it cannot ship in the app [I]. Server-side it is no better than Azure |
| Whisper + forced alignment (WhisperX-style) | Whisper large-v3-turbo MIT [V]; WhisperKit (Core ML) MIT [V] | Excellent French ASR | MIT; the French wav2vec2 alignment model `jonatasgrosman/wav2vec2-large-xlsr-53-french` is Apache-2.0 [V] | Gives words and timings, not phone quality. Whisper's language model "corrects" learner errors even more strongly than Scribe does. It is a better transcript, not a pronunciation scorer [I] |
| Montreal Forced Aligner | — | Has French models | Code **MIT** [V] | Kaldi GMM-HMM aligner for desktop and server batch work. Not an iOS runtime. Useful offline to check authored IPA against native recordings [I] |
| eSpeak NG / `phonemizer` (grapheme-to-phoneme) | — | Good French G2P | **GPL-3.0** (both) [V] | Must not ship in the app. Can run **offline at authoring time**; the generated IPA is data, not the program [I] |

**Runtime.** Use Core ML (convert with coremltools), or ONNX Runtime with its Core ML
execution provider, which requires iOS 13+ [V]. Deliver the model as an on-demand
resource or a Background Assets download, so the app binary does not grow. [I]

**Latency.** A 64 M-parameter encoder over 2–5 s of audio should take well under a second
on an A15-class Neural Engine; a 315 M model about 1 s [I]. WhisperKit shows that models
of this class run in real time on iPhone [I]. The spike measures it.

**How the scoring works.** Do not ask the model "what phones did you hear?" (free phone
recognition makes too many errors to grade a learner). Instead:

1. **Force-align** the expected phone sequence of the line to the CTC posteriors
   (Viterbi over the CTC lattice).
2. For each target phone, compute a **goodness-of-pronunciation (GOP)** score: the log
   posterior of the expected phone against a **restricted set of competitors** that are
   the errors an English speaker actually makes. For example, against /y/ the competitors
   are /u/ and /i/; against /ɔ̃/ they are /ɔ/, /ɔn/ and /ɑ̃/. Restricted substitution
   sets beat open ones for CTC GOP (Parikh et al. 2025) [V, abstract]. Segmentation-free
   CTC GOP is state of the art for phone-level assessment (Cao et al. 2025, accepted to
   IEEE TASLP) [V, abstract].
3. For **presence or absence** errors (liaison, silent final consonants, elision),
   compare **two hypotheses**: align both the canonical sequence and the error sequence
   (*les amis* [lezami] against [leami]; *petit* [pəti] against [pətit]), and take the
   log-likelihood ratio.

Steps 1–3 are pure arithmetic on a matrix of floats. They can be written in Swift and
tested on the Linux harness with synthetic posterior matrices, with no model involved.

### 2.3 Hosted pronunciation APIs

| Service | French | Phone-level output for French | Price | Privacy |
|---|---|---|---|---|
| **Microsoft Azure Pronunciation Assessment** | `fr-FR` and `fr-CA` are among 33 locales [V] | **Phoneme accuracy scores yes; phoneme names no; spoken-phoneme candidates (`NBestPhonemes`) no; syllables no; prosody no.** All four are `en-US` only. "For other locales, you can only get the phoneme score." [V] Word accuracy, `ErrorType` (`Mispronunciation`, `Omission`, `Insertion` with miscue on), accuracy, fluency, completeness and `PronScore` are available [V] | Billed **as standard speech to text** [V]: **$1.00 per audio hour**, pay as you go (S1, East US, Azure retail price API) [V]. Per-second billing [V]. Free tier: 5 audio hours a month [V]. The "enhanced add-on" meter ($0.30/h) is for prosody, which is en-US only [V] | Real-time pronunciation assessment: "Microsoft does not retain or store the data"; processed in server memory only [V] |
| **Speechace** | `fr-fr` and `fr-ca` (US West and EU West regions) [V] | Word and text pronunciation, fluency, phone-level `quality_score` and `sound_most_like` in its own French ARPABET (for example `IO` = y, `UW` = u, `OON` = ɔ̃, `RW` = ʁ) [V for the fields and the notation; I that `sound_most_like` is populated for French]. No intonation or stress for French [V] | Basic plan $40 a month for 5,000 requests; overage **$0.008 per 15 s of audio** [V], so about $8 per 1,000 | Default retention **90 days**; zero retention only by contract [V] |
| **SpeechSuper** | French: scripted single word, short text and long text [V] | Phoneme-level assessment is advertised for English; French phone output not confirmed [I] | Per request: word $0.004, sentence $0.006, paragraph $0.008; $20 monthly minimum [V] | No retention terms found on the public pages [I] |
| **ELSA API** | English only [V, their API page names only English] | — | Not published | — |
| ElevenLabs Scribe (today) | Yes | No. Word `logprob` only [V] | Not checked | `enable_logging` defaults to `true`; zero retention is "enterprise customers" only [V] |

**About the Azure gap.** For French, Azure says *how good* each phone was, but not
*which* phone it was, nor what it sounded like. Okiri can still label the phones if it
knows the expected sequence (from authored IPA) **and** Azure's phone count for the word
matches it. Whether the counts match, and how Azure splits nasal vowels and
semivowels, is the first thing the spike tests. [I]

---

## 3. Recommendation

**Two stages, one scoring core.**

### Beta: hosted scoring with Azure, practice only

```
VoiceRecorder (WAV, 16 kHz mono PCM)
  → Supabase Edge Function `pronounce`   (verifies the user session; holds the Azure key;
                                          rate-limits; keeps audio in memory only; never logs it)
      → Azure Speech REST short audio, language=fr-FR,
        Pronunciation-Assessment: {ReferenceText, HundredMark, Phoneme, Comprehensive, EnableMiscue}
  ← trimmed JSON: recognised text, SNR, word scores and error types, per-word phone scores
→ PronunciationResultParser (pure)
→ PronunciationScorer (pure): labels phone scores with the line's expected phones,
  judges each target sound, sets the band
→ Say-it / Accent UI (word colours + one sound tip)
→ events: `pronunciation_attempt` (scores only, never audio)
```

- **Why Azure.** It is the only checked service with French phone-level scores, real-time
  no-retention terms and published per-second pricing. It is also the cheapest, at about
  $1 per 1,000 attempts (§8), and Expo already proved the integration path.
- **One call instead of two.** Azure returns the recognised text with the scores, so
  Say-it can drop the ElevenLabs call. `ShadowingScorer` keeps running, on Azure's
  `Lexical` text. That is cheaper and more private, and it stops sending Say-it audio to a
  logging-on endpoint. [I: check that transcript quality on Say-it lines is comparable]
- **Fallback.** If `pronounce` fails or is switched off, Say-it falls back to today's
  transcript match, unchanged.
- **Books no mastery evidence** (D8). Scores are shown to the learner and logged for
  calibration only.
- **Shows no percentage** (`workplan.md`: "Never print a number the engine cannot
  defend"). The learner sees bands and named sounds. Azure's 0–100 is a vendor number that
  Okiri has not calibrated.

### Later: on-device CTC-GOP scorer, then evidence

- Ship an on-device phone-posterior model downloaded on first use. Choose between ZIPA-Cr-small
  (64 M, CC BY 4.0) and wav2vec2-xlsr-53-espeak-cv-ft (Apache-2.0, French seen in
  training) on measured French accuracy, size and latency.
- Score with forced alignment, restricted-competitor GOP and two-hypothesis checks
  (§2.2). This gives what Azure cannot give for French: **what the sound was heard as**
  ("your *u* sounded like *ou*"), and presence checks for liaison and silent letters.
- **Calibrate against Azure without collecting audio.** During the overlap, run both
  scorers on the same attempt and log the pair of scores (numbers only). Add a
  **synthetic minimal-pair set** as well: TTS or native recordings of the competitor word
  (*tout* played against target *tu*, *beau* against *bon*, *pas tit* against *petit*)
  must be flagged, and the target word must pass.
- When a contrast meets the calibration bar (§5.3), the scorer becomes **mastery
  evidence** for that concept. Audio then never leaves the device, and Azure becomes an
  optional fallback for devices that cannot run the model.

**Why not on-device straight away.** No phone-annotated corpus of French learner speech
has been found [I], so calibration needs a reference. Azure is that reference, and the
beta produces the paired scores at no extra cost. On-device first would mean shipping an
uncalibrated scorer, or holding the beta back for weeks.

**Why not Speechace.** It is the only service that advertises a "sounds like" label in a
French phone set, which is attractive. Against it: about 8 times Azure's cost, 90-day
default retention, and French `sound_most_like` not confirmed. Keep it as the fallback if
the spike finds Azure's unnamed phone scores unusable.

---

## 4. What is scored, and what the learner sees

### 4.1 The French hard sounds

| Target | Concept(s) | Typical English-speaker error | Beta (Azure) | Later (on-device) |
|---|---|---|---|---|
| Nasal vowels /ɑ̃ ɔ̃ ɛ̃ (œ̃)/ | `nasal-vowels` | Oral vowel + [n]/[m] (*bon* as [bɔn]); ɑ̃ and ɔ̃ swapped | Phone score at the nasal position, plus word `Mispronunciation` | GOP against {oral V, V+n, other nasals} |
| /y/ against /u/ (also /ø/) | `vowel-contrasts` | *tu* as [tu]; *rue* as [ʁu] | Phone score at /y/ | GOP against {u, i} → "sounded like *ou*" |
| /e/ against /ɛ/ | `vowel-contrasts`, `accent-marks` | Diphthong [eɪ] | Word score only; **lenient** | GOP against {eɪ-like, i}; the e/ɛ merger is accepted |
| Uvular /ʁ/ | `guttural-r` | English [ɹ], trilled [r] | Phone score at /ʁ/ | GOP against {ɹ, r, w} (all in the eSpeak inventory) |
| Silent final consonants | `silent-final-consonants` | Spelling pronunciation (*petit* [pətit], *vous* [vus]) | Not reliably detectable: Azure scores expected phones, and an extra final consonant shows only as a lower word score [I] | Two-hypothesis: canonical against spelled consonant |
| Liaison (compulsory or forbidden) | `liaison`, `liaison-rules` | Missing [z] in *les amis*; forbidden liaison in *et‿un* or before h aspiré | Phone score on the liaison consonant **if** Azure's G2P includes it (spike) [I] | Two-hypothesis with and without the liaison consonant; a forbidden liaison is the same test reversed |
| Elision | `elision` | *je ai*, [ʒə e] | `Insertion` / word score | Two-hypothesis |
| Mute e | `e-muet` | — (dropping and keeping are both correct in most positions) | **Not penalised** | Both variants accepted |

**Not scorable by phone scoring:** `rhythm-and-stress`, `intonation` and
`expressive-intonation` (prosody: Azure prosody is en-US only [V]; on-device pitch
tracking is a separate project), `spoken-reductions` and `linking-and-enchainement`
(acceptable variants, mostly a listening skill), and `regional-accents` (a listening
concept; nothing to produce).

### 4.2 Feedback

- **Word colours**, as Say-it shows now: green, amber or red per word, from the word
  score (`Tuning.pronunciationWordGoodScore` / `…FairScore`). This replaces matched and
  missed whenever acoustic scores are present.
- **One sound tip per attempt**, never a list. Pick the worst-scoring *target* sound of
  the line (a concept-tagged sound, §4.1) and show its pre-written English tip, for
  example "The *u* in *tu*: round your lips as for *ou*, but say *ee*". The tips come from
  the authored teaching cards and the Accent page's `audioHint`, never from an LLM at run
  time. On-device adds "sounded like *ou*".
- **Headline band** from the line: Spot on / Close / Try again, as now (`ShadowingBand`),
  driven by the acoustic score when present.
- **Poor audio is a notice, not a score.** Below `Tuning.pronunciationMinSNR`, or below
  `pronunciationMinSpeechSeconds` of speech, show "Too noisy to judge — try again
  somewhere quieter". Never show a low grade the learner did not earn.
- **No numbers** until §5.3 is met. After that, a per-concept "sound" dial may join the
  mastery and freshness dials (owner decision "two dials per concept").
- **Play your attempt, then the model.** The audio is already on disk; this is a view
  change.

---

## 5. Mastery evidence for pronunciation concepts

### 5.1 The 15 pronunciation concepts (`ConceptTaxonomy.swift`)

| Band | Concept | Phone-scorable? |
|---|---|---|
| A1 | `guttural-r` | Yes |
| A1 | `nasal-vowels` | Yes |
| A1 | `silent-final-consonants` | Yes (on-device only) |
| A1 | `accent-marks` | Partly (é/è lenient, ç); mainly a reading rule |
| A1 | `elision` | Yes (on-device only) |
| A2 | `liaison` | Yes (on-device; Azure if the spike shows it) |
| A2 | `e-muet` | Variants accepted; cannot fail a learner |
| A2 | `vowel-contrasts` | Yes (/y/–/u/ is the core contrast) |
| A2 | `rhythm-and-stress` | No (prosody) |
| B1 | `liaison-rules` | Yes, for the production slice (compulsory and forbidden) |
| B1 | `intonation` | No (prosody) |
| B2 | `spoken-reductions` | No (variants; listening) |
| B2 | `linking-and-enchainement` | No for now |
| C1 | `regional-accents` | No (listening concept) |
| C1 | `expressive-intonation` | No (prosody) |

Proposed A1 additions `alphabet-and-spelling-aloud` and `sound-spelling-patterns`
(curriculum-map appendix B) would be partly scorable (letter names; reading letter
groups aloud).

**So phone scoring can prove 7 concepts** (`guttural-r`, `nasal-vowels`,
`silent-final-consonants`, `elision`, `liaison`, `vowel-contrasts`, `liaison-rules`).
`accent-marks` and `e-muet` get lenient scoring. The remaining 6 need other evidence:
perception probes (roadmap P6, minimal-pair listening), a pitch-tracking project, or a
decision that they stay knowledge-only (§10, decision 5).

### 5.2 How an attempt becomes evidence (once enabled)

- **Only authored, concept-tagged Say-it lines** (curriculum-map step 0(b)) and Accent
  words can count. A random subtitle line has no checked IPA and no target, so it stays
  practice.
- **One answer per target concept per attempt.** It is correct when every target sound of
  that concept in the line passes. A line with *tu* and *bon* books one answer on
  `vowel-contrasts` and one on `nasal-vowels`.
- **Echo against cold.** An attempt made right after the model audio played in the same
  card is an **echo**; one made from the text alone is **cold**. This mirrors recognition
  against recall: mastery needs cold successes on **two different days** and at least
  `pronunciationMasteryMinDistinctWords` different target words, so one memorised word
  is not mastery. Echo attempts are practice.
- **Weight** is a normal format weight (proposed 1.0, the same as `.speaking`). It must
  stay above `Tuning.masteryReachableWeightFloor` (0.30): trust is spent on
  *whether* an attempt counts, never on shrinking its weight (`workplan.md`, Evidence
  integrity). Add the new format to `EvidenceWeightFloorTests`.
- **Not a check-in format at first** (`Tuning.isCheckInFormat` → false, like
  `.speaking`). Microphone noise must not trip the retention governor. Revisit after a
  month of calibrated data.
- **Poor audio books nothing**, so a noisy room never counts as a miss.
- **A new `AnswerFormat.pronunciation`.** The exhaustive switches in `Tuning` force the
  check-in and weight choices to be made on purpose.

### 5.3 When it may count (the calibration bar)

A concept moves into `Tuning.pronunciationEvidenceConcepts` (empty at beta) only when,
for each of its target contrasts:

1. On the minimal-pair set (§3, "later"), the scorer catches at least
   `pronunciationCalibrationMinDetection` (proposed 0.90) of competitor productions, with
   at most `pronunciationCalibrationMaxFalseAlarm` (0.10) of native target productions
   flagged.
2. On beta pairs, it agrees with Azure's phone score (pass or fail at the same position)
   on at least `pronunciationCalibrationMinAgreement` (0.80) of attempts.
3. `ios/tools/` holds a reproducible report of both measures, so later audits can re-run
   it.

### 5.4 Level-up

Today `LevelProgress.certifiedLevel` needs a passed **full lesson** for every authored
concept in the band. That includes the five A1 and four A2 pronunciation concepts, whose
lessons test the *rule* in text. There is no spoken requirement. This design keeps that
until §5.3 is met for a concept. From then on, that concept also needs a **spoken proof**
before it counts as passed: the §5.2 cold-attempt rule. Concepts that are not
phone-scorable never get a spoken requirement. Whether the text lessons should count in
the meantime is decision 4 in §10.

---

## 6. Implementation plan

### Phase 0: spike (3–4 days, scratch code outside `ios/`)

1. Run Azure `fr-FR` on the 40 Accent words and 20 Say-it-style lines, recorded with
   deliberate errors, plus TTS minimal-pair negatives. Record: phone count per word
   against the authored IPA, how nasals, /ɥ/ and liaison consonants are split, latency,
   and SNR behaviour.
2. Same audio through ZIPA-Cr-small (ONNX) and wav2vec2-xlsr-53-espeak-cv-ft on a Mac:
   French phone error rate, whether nasal tildes are kept, GOP separation on the minimal
   pairs.
3. **Go/no-go:** if Azure's phone counts do not line up with the IPA on at least 90% of
   words, the beta shows word-level feedback only, or switches to Speechace (§3).

### Phase 1: beta (about 2 weeks)

**Add** (all pure files are harness-compiled; list them in `ios/tools/linuxbuild/engine-files.txt`):

| File | Kind | Purpose |
|---|---|---|
| `Models/PronunciationAssessment.swift` | Model | `PhoneScore`, `WordAssessment`, `TargetSound`, `TargetVerdict`, `PronunciationResult`, `AttemptMode` (echo or cold) |
| `Services/FrenchPhonology.swift` | Pure | French phone inventory; IPA tokenizer (combining tilde, `‿` liaison mark, syllable dots, length marks); target derivation (nasal → `nasal-vowels`, ʁ → `guttural-r`, y → `vowel-contrasts`, `‿` → `liaison`); competitor sets per target |
| `Services/PronunciationResultParser.swift` | Pure | Decodes the `pronounce` JSON; rejects anything malformed (as `SpeakFeedbackParser` does) |
| `Services/PronunciationScorer.swift` | Pure | Labels phone scores with expected phones when counts match (word-level otherwise), judges targets, chooses the band and the one tip, applies the noise gate |
| `Services/PronunciationService.swift` | Networking | Calls `functions/v1/pronounce` with the user's session token; maps failures to `TalkServiceFailure` |
| `Services/PronunciationEvidence.swift` | Pure | Decides which concepts an attempt touches and whether it books (flag-gated, echo or cold, distinct words, days). In Phase 1 it always says "log only" |
| `backend/supabase/functions/pronounce/index.ts` | Edge Function | Session check, size and duration limits, per-user daily cap, Azure REST call, response trimming. No audio in logs |
| `backend/supabase/functions/_shared/pronounce.ts` | Pure TS | Header building, response trimming, limit checks |
| `backend/supabase/functions/tests/pronounce_test.ts` | Deno test | Fixtures of Azure responses |

**Change:**

- `VoiceRecorder.swift`: a recording format option, WAV 16 kHz mono 16-bit LPCM, for
  Say-it and Accent. Azure REST accepts only WAV PCM or OGG Opus at 16 kHz [V]. 15 s is
  about 480 KB.
- `FeedCardFlows.swift`: `FeedShadowingStage.result` carries an optional
  `PronunciationResult`; transcript match remains the fallback.
- `FeedSheets.swift`, `AccentView.swift`: render word colours and the tip (views only).
  The Accent page's "Scored pronunciation practice lives in Speak" becomes a real scored
  mode.
- `Tuning.swift`: a new `// MARK: Pronunciation scoring` block (below).
- `AppStore`: log `pronunciation_attempt` events through the existing `events`
  function (scores, band, concept ids, echo or cold, SNR; **no audio, no transcript**).
  Add the name to the `events` catalogue.
- `backend/supabase/functions/_shared/config.ts`: `pronounce` limits (max bytes, max
  seconds = 15, daily attempts per user, Azure region and endpoint from environment).
- `Info.plist` microphone purpose string and the privacy policy (§7).

### Phase 2: on-device (about 3–5 weeks)

- `Services/CTCAligner.swift` (pure): Viterbi forced alignment over a `[[Float]]`
  log-posterior matrix with blank handling.
- `Services/GOPScorer.swift` (pure): restricted-competitor GOP and the two-hypothesis
  likelihood ratio.
- `Services/PhonePosteriorProvider.swift`: protocol, so tests use synthetic matrices.
- `Services/OnDevicePhoneModel.swift`: Core ML or ONNX Runtime implementation. Not
  harness-compiled (no Linux Core ML), so it stays thin.
- Model delivered as an on-demand resource; `PronunciationScorer` takes either source.
- `ios/tools/pronunciation_calibration.py`: runs the minimal-pair set and the Azure
  agreement report (§5.3).

### Phase 3: evidence (after §5.3 passes, per concept)

- `Models/FSRS.swift`: `AnswerFormat.pronunciation`; decide `isCheckInFormat` and
  `formatEvidenceWeight` on purpose.
- `AppStore.recordConceptAnswer` route for `PronunciationEvidence` decisions.
- `LevelProgress`: spoken-proof requirement for concepts in
  `pronunciationEvidenceConcepts`.
- Content: concept-tagged Say-it lines carry `ipa` and optional `targets`. Generate the
  IPA offline (eSpeak NG at authoring time, never shipped), then put it through the
  authoring pipeline. `validate_foundation_content.py` checks that every symbol is in the
  French inventory, that every `targets` entry points at a real phone, and that every
  compulsory liaison carries `‿`.

### Tuning constants (new MARK block; values are starting points)

```swift
// MARK: Pronunciation scoring (D8)
/// Sample rate of recordings sent for pronunciation scoring (Azure REST needs 16 kHz PCM).
static let pronunciationSampleRate: Double = 16_000
/// Longest pronunciation attempt in seconds (Azure scripted assessment allows 30).
static let pronunciationMaxSeconds: Int = 15
/// Least detected speech, in seconds, before an attempt is scored at all.
static let pronunciationMinSpeechSeconds: Double = 0.4
/// Signal-to-noise ratio (dB) below which an attempt is "too noisy to judge", not scored.
static let pronunciationMinSNR: Double = 15
/// Word score (0–100) from which a word shows green.
static let pronunciationWordGoodScore: Double = 80
/// Word score (0–100) from which a word shows amber; below it, red.
static let pronunciationWordFairScore: Double = 60
/// Phone score (0–100) below which a target sound is judged missed.
static let pronunciationTargetPassScore: Double = 70
/// GOP log-odds margin by which the expected phone must beat its best competitor (on-device).
static let pronunciationGOPPassMargin: Double = 0
/// Log-likelihood ratio by which the canonical hypothesis must beat the error hypothesis (on-device).
static let pronunciationHypothesisMargin: Double = 1
/// Seconds the pronunciation service may take before the attempt falls back to transcript match.
static let pronunciationTimeout: TimeInterval = 15
/// Concepts whose pronunciation attempts may book evidence (empty until calibrated, D8).
static let pronunciationEvidenceConcepts: Set<String> = []
/// Concept-evidence weight of one scored pronunciation answer (must clear masteryReachableWeightFloor).
static let pronunciationEvidenceWeight: Double = 1.0
/// Distinct target words a concept's cold successes must span before they can master it.
static let pronunciationMasteryMinDistinctWords: Int = 3
/// Detection rate on competitor productions a contrast needs before it counts as evidence.
static let pronunciationCalibrationMinDetection: Double = 0.9
/// Largest share of native target productions a calibrated contrast may flag.
static let pronunciationCalibrationMaxFalseAlarm: Double = 0.1
/// Pass/fail agreement with the hosted scorer a contrast needs before it counts as evidence.
static let pronunciationCalibrationMinAgreement: Double = 0.8
```

The server-side daily cap per user (proposed 200 attempts) lives in the backend
`config.ts`, not in `Tuning.swift`.

### Tests (Linux harness unless noted)

- `FrenchPhonologyTests`: tokenizing (ɑ̃ is one phone, not ɑ + combining tilde; `‿`;
  syllable dots); target derivation; competitor sets are closed and never contain the
  target.
- `PronunciationResultParserTests`: Azure fixtures (success, `NoMatch`,
  `InitialSilenceTimeout`, omission and insertion, empty phone names as returned for
  fr-FR, malformed JSON).
- `PronunciationScorerTests`: phone labelling when counts match and word-level fallback
  when they do not; the worst target picks the tip; noise gate → notice, not score;
  `e-muet` variants never fail; band thresholds read from `Tuning`.
- `PronunciationEvidenceTests`: nothing books while the concept set is empty; echo never
  masters; cold successes on one day never master; distinct-word rule; poor audio books
  nothing; one answer per concept per attempt.
- `EvidenceWeightFloorTests`: add `.pronunciation`.
- Phase 2: `CTCAlignerTests` (hand-built posterior matrices where the right path is
  known), `GOPScorerTests` (a matrix favouring /u/ over /y/ flags the /y/ target;
  two-hypothesis with and without /z/).
- Deno: `pronounce_test.ts` (header encoding, trimming, limits, no audio in errors).
- Device-only: recorder WAV format and on-device model latency (XCTest on device; the
  harness cannot run AVFoundation or Core ML).

---

## 7. Privacy

| Stage | Audio leaves the device? | Retained by the vendor? |
|---|---|---|
| **Today** (Say-it, Speak) | Yes, straight to ElevenLabs with a key shipped in the app | ElevenLabs logs by default (`enable_logging` true); zero retention is enterprise-only [V] |
| **Beta** | Yes: to Okiri's `pronounce` function, then to Azure | Azure real-time pronunciation assessment stores nothing [V]. The edge function must not log bodies. Okiri stores **scores only** |
| **Later** | **No**, on-device scoring. Only scores sync | — |

Required for the beta:

- **Consent.** A one-time sheet before the first scored attempt: "Your recording is sent
  to Microsoft to score your pronunciation, and isn't kept." Offer a **"keep audio on
  my phone"** choice that uses transcript match through Apple's on-device recogniser,
  so the learner keeps a working Say-it.
- **Region.** Create the Azure Speech resource in an EU region (for example West
  Europe), so that EU learners' audio is processed in the EU (processing stays in the
  resource's region [V for fast transcription; I for real-time]).
- **Privacy policy and App Store privacy label** must name the processor. Whether
  real-time, unretained processing counts as "collected" under Apple's definition is a
  question for whoever owns the label [I].
- **Voice as personal data.** Microsoft's guidance flags audio as possibly personal or
  biometric data under GDPR, with the customer responsible for notice and consent [V].
  Scoring does not identify speakers, but consent still applies.
- **No audio for calibration.** Calibration uses score pairs and the synthetic
  minimal-pair set. Collecting learner audio would need its own opt-in and retention
  policy; it is not proposed.
- **Separate finding, not fixed here:** the ElevenLabs key is shipped in the client
  (`Config.EXPO_PUBLIC_ELEVENLABS_API_KEY`), and the Azure key must not repeat that.
  Routing Say-it through `pronounce` removes one use of the client key.

---

## 8. Cost per 1,000 attempts

Assumptions [I]: a Say-it line takes about 4 s of audio including lead-in silence; a single
Accent word about 2 s; the hard cap is 15 s.

| Option | Per 1,000 attempts (4 s each) | Worst case (15 s each) | Fixed cost |
|---|---|---|---|
| **Azure PA, pay as you go** ($1.00/h, per-second billing [V]) | **≈ $1.11** | ≈ $4.17 | None. The free tier covers 5 h/month ≈ 4,500 attempts [V] |
| Speechace ($0.008 per 15 s overage; plan $40 for 5,000 [V]) | ≈ $8.00 | ≈ $8.00 | $40/month plan |
| SpeechSuper ($0.006 per sentence, $0.004 per word [V]) | $4–6 | $6–8 (paragraph rate above one sentence) | $20/month minimum |
| On-device (Phase 2) | **$0** marginal | $0 | Engineering, plus the model download (about 65–320 MB once per install, served by Apple as an on-demand resource) |
| Supabase edge invocations | Negligible [I] | — | Existing plan |

Replacing the ElevenLabs call on Say-it saves its cost too. Its price was not checked
here.

**Scale check [I].** 1,000 weekly-active learners × 20 attempts a day × 4 s ≈ 22 audio
hours a day, about **$670 a month** on Azure. The same load costs about $4,800 a month on
Speechace, and nothing marginal on device. That gap is the business case for Phase 2.

---

## 9. Sources (checked 7 December 2026)

- Azure: [How to use pronunciation assessment](https://learn.microsoft.com/en-us/azure/ai-services/speech-service/how-to-pronunciation-assessment)
  (feature-per-locale table; "For other locales, you can only get the phoneme score"; 30 s
  limit); [Language support, pronunciation assessment tab](https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support?tabs=pronunciation-assessment)
  (33 locales including fr-FR and fr-CA); [REST API for short audio](https://learn.microsoft.com/en-us/azure/ai-services/speech-service/rest-speech-to-text-short)
  (formats, `Pronunciation-Assessment` header, ≤ 30 s); [Pricing page](https://azure.microsoft.com/en-us/pricing/details/cognitive-services/speech-services/)
  (charged as standard speech to text; per-second billing; 5 free hours) and the Azure
  Retail Prices API (`S1 Speech To Text` $1.00/h; `S1 Speech to Text Enhanced Feature
  Audio` $0.30/h; East US); [Data, privacy and security for speech to text](https://learn.microsoft.com/en-us/azure/ai-foundry/responsible-ai/speech-service/speech-to-text/data-privacy-security).
- Apple developer documentation (JSON): `SFTranscriptionSegment`, `SFVoiceAnalytics`,
  `SpeechAnalyzer`, `SpeechTranscriber`, `SpeechTranscriber.ResultAttributeOption`,
  `SpeechTranscriber.ReportingOption`, `SFCustomLanguageModelData.CustomPronunciation`.
- Models: [facebook/wav2vec2-xlsr-53-espeak-cv-ft](https://huggingface.co/facebook/wav2vec2-xlsr-53-espeak-cv-ft)
  (card, licence, `vocab.json`, checkpoint size); Xu, Baevski and Auli, [arXiv:2109.11680](https://arxiv.org/abs/2109.11680)
  (Table 1: French in the CV training set); [ZIPA](https://github.com/lingjzhu/zipa)
  (README model table and weight licences; MIT code); Allosaurus, eSpeak NG and
  phonemizer LICENSE files (GPL-3.0); Montreal Forced Aligner (MIT, PyPI); WhisperKit
  (MIT); HF model metadata for whisper-large-v3-turbo and
  jonatasgrosman/wav2vec2-large-xlsr-53-french; [ONNX Runtime Core ML EP](https://onnxruntime.ai/docs/execution-providers/CoreML-ExecutionProvider.html).
- GOP: Cao et al., [Segmentation-free Goodness of Pronunciation, arXiv:2507.16838](https://arxiv.org/abs/2507.16838);
  Parikh et al., [Enhancing GOP in CTC-based mispronunciation detection with phonological knowledge, arXiv:2506.02080](https://arxiv.org/abs/2506.02080).
- Speechace: [API documentation](https://api-docs.speechace.com/) (feature matrix by
  dialect, French phonetic notation, data retention), [API plans](https://www.speechace.com/api-plans/).
- SpeechSuper: [home page](https://www.speechsuper.com/) (languages and French levels),
  [pricing](https://www.speechsuper.com/pricing.html).
- ELSA: [API page](https://vn.elsaspeak.com/elsa-api) (English only).
- ElevenLabs: [speech-to-text API reference](https://elevenlabs.io/docs/api-reference/speech-to-text/convert)
  (`enable_logging`, word `logprob`, current models).

---

## 10. Decisions for the owner

1. **Beta scorer: Azure Pronunciation Assessment (`fr-FR`) behind a Supabase edge
   function?** Recommended. About $1.11 per 1,000 attempts, no vendor retention, French
   phone *scores* but not phone *names*.
2. **Route Say-it through the same call and drop ElevenLabs there?** Recommended: one call
   instead of two, cheaper, and audio no longer goes to a logging-on endpoint.
3. **Consent model:** a one-time consent sheet with a "keep audio on my phone" choice
   (Apple's on-device transcript match). Recommended over relying on the microphone
   permission alone. Also: Azure resource in an EU region?
4. **Level-up until scoring is calibrated:** keep counting the pronunciation concepts'
   *text* lessons, which test the rule (status quo; recommended), or drop pronunciation
   concepts from the level-up count entirely (the strictest reading of D8)?
5. **Which pronunciation concepts can ever require a spoken proof:** the 7 phone-scorable
   ones (§5.1), with `accent-marks` and `e-muet` lenient. The 6 prosody and listening
   concepts need perception probes (P6) or stay knowledge-only. Approve the split?
6. **IPA for Say-it lines:** generated offline with eSpeak NG (GPL tool, never shipped;
   only its output is) and then put through the authoring pipeline, rather than derived
   from Lexique (CC BY-SA share-alike on a shipped list). Recommended.
7. **On-device model budget:** an on-demand download of about 65 MB (ZIPA small, int8)
   up to about 320 MB (wav2vec2 XLS-R, 8-bit). Acceptable, and at what point in the
   flow is the learner asked to download it?
8. **No percentages** for pronunciation until §5.3 is met: bands and named sounds only.
   Recommended under "never print a number the engine cannot defend".
