# Pronunciation and cadence for every language, on MMS: research, prototype, measurements

**Status:** research and prototype for owner review, 7 December 2026.

**What it answers.** `redesign-pass3-notes.md`, "Pronunciation and cadence are taught in every
language" (8 December 2026) asks for a distinct pronunciation card. The card:
- teaches sounds, tones, rhythm and intonation;
- gives feedback;
- does not count toward level until its scoring is calibrated (D8);
- works for languages that commercial pronunciation APIs do not cover.

This document builds on:
- `pronunciation-scoring-design.md`, the earlier design: Azure first, then on-device CTC-GOP
  for French;
- `speaking-engine-design.md`.

It keeps their rules:
- Say it stays unscored practice.
- No percentages until a contrast is calibrated.
- Poor audio produces a notice, not a score.

**Code.** All code is in `pronunciation-lab/` (Python package `okiri_pron`, with pytest tests),
on branch `claude/pronunciation-lab`. Raw results are in
`pronunciation-lab/experiments/results/`.

**Labels.**
- **[M]** measured here, with the numbers in §5.
- **[V]** verified against a primary source (§11).
- **[I]** inferred: my judgement.

---

## 0. Summary

**The system can be built on MMS for languages no commercial API covers, and it measurably
works for sounds and for flat melody. It does not yet work for subtle pitch or rhythm errors
against a single reference.**

Measured on FLEURS native speech with simulated errors, on CPU (§5) [M]:

| Error (simulated) | Yoruba | Swahili | Lingala | French | Measure |
|---|---|---|---|---|---|
| Wrong letter (consonant or vowel) | **0.95** | **0.99** | **0.97** | **1.00** | AUC, word GOP-SF |
| Wrong vowel | **0.99** | **0.98** | **0.94** | **1.00** | AUC, word GOP-SF |
| Wrong tone mark (Yoruba H/M/L) | **0.84** (0.98 on clean-transcript words) | — | — | — | AUC, word GOP-SF |
| Wrong word | **1.00** | **1.00** | **1.00** | **1.00** | AUC, word GOP-SF |
| Monotone (pitch flattened) | **0.99** | **0.97** | 0.70 | **0.92** | AUC, syllable pitch correlation with a native reference |
| Monotone, no reference at all | **0.96** | — | — | — | AUC, Yoruba tone-target check |
| Pitch range halved | **0.87** | **0.91** | 0.56 | **0.87** | AUC, pitch-range match with a native reference |
| Uneven syllable timing | 0.60 | 0.67 | 0.65 | 0.81 | AUC, rhythm correlation with a native reference |
| Native words flagged at GOP-SF < −3 | 23% | 7% | 5% | 4% | False alarms (mostly transcript errors in Yoruba) |

AUC: 1.0 = perfect separation, 0.5 = chance. Each cell has 19–60 bad items against as many
good ones; confidence intervals are in §5.2.

What this says:

1. **Segment GOP on MMS characters works for near-phonemic languages.** The windowed CTC
   forward GOP (GOP-SF) beats the frame-posterior ratio (LPR) on every language (e.g. Yoruba
   tone 0.84 vs 0.68; Lingala vowels 0.94 vs 0.74).
   - **MMS hears Yoruba tone.** Changing one written tone mark is caught with AUC 0.84 (0.98
     where the transcript itself is right).
   - Flattening the pitch of native Yoruba lowers GOP (AUC 0.78). The free decode of flattened
     audio **loses every tone mark and under-dot** ("ìwádìí pẹ̀lú ṣíṣe" → "niwadi pelu
     sise") [M].
   - Swahili, French and Lingala GOP ignore pitch flattening (AUC 0.52–0.59), as they should.
2. **Monotone and narrow-range speech are detected; fine melody and rhythm are not.**
   - Flattened pitch: 0.92–1.00 against a native reference (Lingala 0.70: its FLEURS audio
     gives fewer voiced syllables).
   - Halved range: 0.87–0.91 by range ratio. But correlation of the melody shape does not see
     it (≈0.5), because the shape is unchanged.
   - Random per-syllable timing changes are barely detected (0.60–0.81): one native speaker
     against another already differ that much (rate-normalised rhythm correlation between 2
     natives ≈0.6).
   - **So the pitch-line overlay is honest as a picture, and only "flatter than the native" is
     a defensible verdict today.**
3. **Native reference audio beats MMS-TTS as a prosody reference.**
   - Native-to-native syllable pitch correlation: 0.53–0.69 (sw, yo, fr).
   - Native-to-TTS: 0.27–0.54.
   - MMS-TTS single words are poorly intelligible: near-miss AUC 0.50–0.73, against 0.76–0.91
     for TTS sentences.
   - The community Lingala voice is unusable: MMS reads its output back with 69% character
     errors.
4. **Transcripts are part of the scorer.** FLEURS Yoruba diacritics are inconsistent: 23% of
   native Yoruba words score below −3 against their own transcript, against 4–7% elsewhere.
   Authored lesson lines with verified tone marks are a requirement, not a nicety.
5. **French needs the phone path for diagnosis.**
   - MMS characters catch every audible spelling change (1.00), but they score spelling, not
     sound: silent spelling changes are flagged too.
   - eSpeak phones with the Apache-2.0 phone model diagnose y/u (0.98–1.00) and /ʁ/ (0.93),
     but are weak on nasal vowels (0.54–0.64) and e/ɛ (0.65–0.88).
   - They have a 21% native false-alarm rate (G2P vs real pronunciation).

**Recommended system:**
- **MMS-1b-all character GOP-SF** for sound feedback in near-phonemic languages (Swahili,
  Yoruba, Lingala, Haitian Creole, then Igbo, Hausa, Indonesian …).
- The **phone path** for French and English diagnosis.
- **Pitch** via pYIN:
  - a reference-free **tone check** where the line carries tone marks;
  - **range and melody against a native clip** from a "native says it" library cut by MMS
    forced alignment;
  - MMS-TTS only as fallback.
- Every verdict passes through confidence levels (§3.5).
- Everything stays at **Practice** level, counting nothing toward level, until §6
  calibration on real learner audio.

---

## 1. Constraints carried in

- **MMS licence.** MMS-1b-all and MMS-TTS are CC-BY-NC 4.0 [V]. They are allowed now
  (pre-commercial, owner decision of 8 December 2026). The lasting assets must therefore be
  model-independent:
  - the scoring code (works on any CTC model's output);
  - the reference-audio library (native clips we own the rights to use);
  - the calibration data.

  Swapping MMS for a commercially usable CTC model (XLS-R fine-tuned on our data, or ZIPA)
  changes the backend only (§8).
- **D8.** A transcript cannot judge pronunciation. Pronunciation never counts toward level until
  a contrast meets a calibration bar on real learner audio (§6).
- **No GPL code in what ships.**
  - eSpeak NG, phonemizer, Praat/parselmouth and Allosaurus are GPL [V]. They may be used as
    separate programs at authoring or measurement time; their output is data.
  - The package imports only numpy at its core. Optional extras: torch (BSD), transformers
    (Apache-2.0), librosa (ISC), pyworld (MIT; WORLD itself is BSD-3) [V].
- **Server side first.** Scoring runs in the speech worker (Python), next to MMS
  recognition. The pure parts (`ctc.py`, `gop.py`, `prosody.py`) are plain arithmetic on
  matrices and port to Swift later if the model moves on-device.

---

## 2. Segment scoring: goodness of pronunciation from CTC posteriors

### 2.1 What the prototype does (`okiri_pron/ctc.py`, `gop.py`)

Inputs:
- the learner's audio;
- the expected line;
- the language.

MMS-1b-all with the language adapter produces a (T × V) matrix of log posteriors: one row per
20 ms frame, one column per character of that language's vocabulary [M].

1. **Normalise the expected text** and map it to model tokens. Tone marks are kept, using NFC
   precomposed letters where they exist ("à"); MMS emits those. A mark with no precomposed
   form stays a separate token: Yoruba "ọ́" is ọ + U+0301 [M].

   Test of the alternative: decomposing all marks (NFD) made the Yoruba alignment score of a
   native utterance collapse from −99 to −885. NFC is what MMS was trained on [M].
2. **Forced alignment** (CTC Viterbi). Each expected character gets a span of frames, and each
   word gets a time span.
3. **Three GOP measures per character:**
   - **AvgPost:** mean log posterior of the expected character over its frames.
   - **LPR:** the same, minus the best competing character per frame. This is Witt & Young's
     log posterior ratio, on frame posteriors.
   - **GOP-SF (primary):** a CTC-native, alignment-light score in the spirit of Cao et al.
     2025 (segmentation-free GOP) and Parikh et al. 2025 (restricted substitutions).

     How it is computed:
     - Take a local window: the character plus 2 neighbours on each side, cut at the aligned
       edges of the characters just outside.
     - In that window, compute the full CTC forward likelihood (all alignments, not one path)
       of:
       - the expected sequence;
       - the same sequence with this character **substituted** by each competitor;
       - the same sequence with this character **deleted**.
     - GOP-SF = log P(expected | {expected, competitors, deletion}). It is ≤ 0, and 0 means
       nothing else explains the audio better.
     - The best competitor, when it wins, is **what it sounded like** ("closer to *o* than
       *ọ*", or "dropped").

     Competitors form a restricted set:
     - the character's tone variants (á → a, à);
     - its confusion class from the language config (vowels with vowels; p/b; s/ṣ …);
     - for a bare tone mark, the other tone marks;
     - the top 3 characters by posterior in the window (data-driven).
4. **Word score** = GOP-SF of the word's weakest character, plus which character that is.
5. **Gates before any verdict** (`feedback.audio_gate`):
   - too little speech;
   - low SNR;
   - free-decode character error rate against the expected line above 0.6 (the learner
     probably said something else).

Why windowed forward sums and not frame averages: CTC posteriors are **peaky**. A character
fires on one or two frames, then blanks take over [M]. A frame-averaged score (AvgPost, LPR) is
therefore dominated by where exactly the spike landed. A forward sum over all alignments is not.
Cao et al. make the same argument and add a peakiness normalisation [V]. §5 shows GOP-SF
beating LPR on the same items [M].

Speed on this container's CPU (4 threads) [M]:
- MMS-1b-all forward: about 0.3 s per second of audio (21.6 s of audio in 6.2 s; 9 s in
  2.5 s).
- GOP-SF for a whole sentence: 0.1–0.25 s.
- pYIN F0: about 0.6 s for a 5 s clip.

A 3-second pronunciation-card line scores in about 1.5 s on CPU [M]. A GPU would make it
negligible [I].

### 2.2 Published CTC-GOP methods (survey)

| Work | What it contributes | Data | Relevance here |
|---|---|---|---|
| Witt & Young 2000, *Speech Communication* 30:95–108 [V] | Original GOP: log posterior of the canonical phone over its aligned segment, against the best phone | Non-native English (HMM era) | The LPR measure is its frame-posterior form |
| Hu, Qian, Soong & Wang 2015, *Speech Communication* 67:154–166 [V] | DNN-posterior GOP plus logistic-regression classifiers per phone | L2 English | Per-contrast calibrated thresholds (§6) are its descendant |
| Xu, Kang, Cao, Lin & Ma 2021, Interspeech, "Explore wav2vec 2.0 for Mispronunciation Detection" [V]; Peng et al. 2021, Interspeech [V] | Fine-tuned wav2vec2 CTC phone recognisers for mispronunciation detection and diagnosis | L2-ARCTIC | Shows self-supervised CTC models carry the phone evidence GOP needs |
| Yang et al. 2022, arXiv:2203.15937 [V]; Shahin, Epps & Ahmed 2023, arXiv:2311.07037 [V] | wav2vec2 mispronunciation detection with pseudo-labelling and phonological features | L2 English | Ways to adapt once real learner data exists |
| Cao, Fan, Svendsen & Salvi, Interspeech 2024 (doi:10.21437/Interspeech.2024-459) and 2025, "Segmentation-free Goodness of Pronunciation", arXiv:2507.16838 (TASLP) [V] | **GOP-SA** uses the CTC model's own alignment. **GOP-SF** sums over all segmentations of the canonical transcription, with a numerical-stability fix and normalisation for peakiness | CMU Kids, speechocean762; state-of-the-art phone-level results on speechocean762 [V] | The basis of our GOP-SF (windowed variant) |
| Parikh, Tejedor-García, Cucchiarini & Strik 2025, Interspeech, arXiv:2506.02080 [V] | Alignment-free GOP with **restricted phoneme substitutions** (from phoneme clusters and common learner errors) against unrestricted ones | MPC (child speech), speechocean762 | Our competitor sets: confusion classes plus tone variants plus top-k |
| speechocean762, Zhang et al. 2021, arXiv:2104.01378, **CC BY 4.0** [V] | 5,000 utterances from 250 Mandarin-L1 speakers of English, each scored by 5 experts | — | The only open rated set. English only, so it validates the English path, not African languages |

I found **no published automatic pronunciation or tone assessment for learners of Yoruba,
Lingala, Swahili, Igbo or Hausa** [V: absence in the search]. The nearest work is Osakuade &
King 2024 (arXiv:2410.19935): tone classification for Yoruba and Mandarin from self-supervised
speech units. It is not learner assessment [V].

### 2.3 Phone-level models and their licences

| Model | Output | Languages | Licence | Use here |
|---|---|---|---|---|
| **MMS-1b-all + adapters** (Pratap et al. 2023, arXiv:2305.13516) | **Characters** of each language's orthography, tone letters included where the training text had them | 1,162 | **CC-BY-NC 4.0** [V] | Primary now, for near-phonemic orthographies (§2.4) |
| torchaudio `MMS_FA` | Romanised characters (uroman), one universal model, for alignment | 1,130 | Code BSD-2; **weights CC-BY-NC** [V] | Alignment only; drops tone and diacritics, so no tone GOP |
| **facebook/wav2vec2-xlsr-53-espeak-cv-ft** (Xu, Baevski & Auli 2021, arXiv:2109.11680) | 392 eSpeak phones | Multilingual; French seen in fine-tuning | **Apache-2.0** [V] | The commercially safe phone model; measured for French in §5.4 |
| **ZIPA-CR-S / -L** (Zhu, Samir, Chodroff & Mortensen, ACL 2025, arXiv:2505.23170) | 127 simplified IPA units | IPA-Pack++ (multilingual) | Code MIT; **weights CC BY 4.0**; **avoid `-ns` variants: CC BY-NC-SA** [V] | Small (64 M) and on-device friendly. Next candidate (WP3) |
| Allosaurus | Universal phones | Many | Code **GPL-3.0** [V]; weights unclear | Not for shipping |

The GOP code is model-agnostic: any (T × V) log-posterior matrix and any token sequence works.
For the phone path, `okiri_pron/phones.py` maps G2P output onto the phone model's vocabulary
(greedy longest match, stress marks removed).

### 2.4 Why characters work for Swahili, Lingala, Yoruba, Haitian Creole, and not for French

In a **near-phonemic orthography**, one letter (or a fixed digraph) is one sound. MMS's output
characters are then effectively phones:
- "a" in a Swahili word is always [a];
- Yoruba "ẹ" is always [ɛ];
- Yoruba "à" is [a] on a low tone.

GOP on characters is GOP on sounds. This holds for:
- Swahili, Lingala, Yoruba, Igbo and Hausa (Latin orthographies designed in the 20th
  century);
- Haitian Creole (the 1979 phonemic orthography);
- Indonesian, and largely Vietnamese.

Tone is a bonus where the orthography marks it. The MMS Yoruba vocabulary contains the
tone-marked letters and the combining acute and grave [M]. MMS posteriors carry tone
information: flattening the pitch of native Yoruba audio, with the words unchanged, lowers
Yoruba GOP (§5).

Caveats:
- **Unmarked tone or vowel quality.** Everyday Lingala writing marks neither tone nor e/ɛ, o/ɔ.
  MMS's Lingala characters therefore cannot test them: the model never learned a separate "ɛ".
  For those contrasts, lesson lines carry tone-marked text, and the **pitch-based tone check**
  (§3.4) does the work, not GOP. Hausa (tone and vowel length unmarked) and Igbo (tone rarely
  marked) are the same.
- **Transcript quality is part of the score.** FLEURS Yoruba transcripts are inconsistently
  diacritised. In the very first sentence the transcript writes "rè" and "àtijó" where the
  speaker says "rẹ̀" and "àtijọ́"; MMS's free decode had them right [M]. A native utterance
  then "fails" against its own transcript. **Lesson lines must be authored with correct marks,
  and checked against native audio** (WP7). The same check finds authoring errors for free: if
  2 native recordings both fail the same letter, the text is wrong, not the speakers.

**French and English need a G2P step.** Spelling is far from sound:
- silent letters (*petits*);
- many spellings for one sound (*o, au, eau*);
- one spelling for several sounds (*-ent*);
- liaison.

MMS's French characters are spelling. A character-level "error" can be a silent change. The
French head-to-head in §5.4 measures this.

Options:
- **eSpeak NG** (GPL-3.0+) [V]. Best coverage. Run it offline as a separate program; store the
  IPA with each lesson line as data. Never link or ship it.
- **epitran** (MIT) [V]. Maps exist for `fra-Latn`, `swa-Latn`, `yor-Latn`, `hau-Latn` and
  `vie-Latn`; **none for Lingala** [V]. Usable at run time for free text; French epitran
  needs its flite-based back-off for English-like words [I].
- **Authored IPA** for every pronunciation-card line, generated by eSpeak and checked as in
  WP7. Recommended, as in `pronunciation-scoring-design.md` decision 6.

Then score phones with a phone CTC model: xlsr-53-espeak-cv-ft (Apache-2.0) now, ZIPA later.

---

## 3. Tone and cadence

### 3.1 Pitch extraction

- **pYIN** (Mauch & Dixon, ICASSP 2014) via librosa (ISC) [V]:
  - 10 ms hop, 60–400 Hz;
  - semitones re 100 Hz;
  - NaN when unvoiced.
- Every contour is **speaker-normalised** (median subtracted), so a child, a woman and a man
  are compared on shape, not height.
- Praat (via parselmouth) is the field standard but GPL-3.0 [V]. Not needed.
- The WORLD vocoder (pyworld, MIT/BSD) is used only to make simulated errors (§5).

### 3.2 Aligning learner and reference

Two methods, both in `prosody.py`:

1. **Text-anchored syllables (primary).** Both recordings are force-aligned to the same text,
   so syllable *k* of the learner is compared with syllable *k* of the reference.
   - Syllables come from the orthography (`text.syllabify`): onset-maximal open syllables,
     prenasalised onsets (mb, nd, ng'), syllabic nasals (Swahili *m*-toto, Yoruba *ń*).
   - Per syllable, take the median normalised pitch over its vowel region.
   - Compare with Pearson correlation (shape) and the SD ratio (range).
   - This cannot be fooled by warping: the time correspondence comes from the words, not from
     the pitch.
2. **DTW (fallback, no text needed).** DTW on the **phonetic posteriors** (what was said),
   then compare pitch along that path.
   - DTW directly on pitch would happily warp a flat or wrong contour onto the reference;
     posteriors keep it honest [I].
   - Used when a reference clip has no reliable transcript.
   - The implementation is vectorised over anti-diagonals: about 0.17 s for 700 × 650 frames
     [M].

### 3.3 Rhythm

- Syllable durations are measured **onset to onset** (the start of a syllable's first letter to
  the start of the next). CTC token widths are unreliable because posteriors are peaky [M].
- **nPVI** (Grabe & Low 2002) [V] summarises unevenness.
- Learner against reference:
  - the correlation of log durations after removing the overall speaking rate (a slow learner
    is not penalised for being slow, only for stretching the wrong syllables);
  - the nPVI difference.

### 3.4 Tone targets per language

**Reference-free tone check** (`prosody.tone_target_check`). For each pair of adjacent
syllables whose written tones differ in level, the learner's pitch should move in that
direction.
- Only local direction is tested, never absolute height. Downdrift and downstep lower later
  high tones, so "is this high tone higher than the high tone two words ago" is not a fair
  test [I].
- The output is the fraction of pairs that moved the right way, plus a soft score
  (logistic on the step in semitones).

| Language | Tones | Written? | What scores it |
|---|---|---|---|
| **Yoruba** | H, M, L (level), plus downstep and contours on long vowels | Yes: acute, unmarked, grave | **Tone check** on the written tones, **GOP** on tone-marked letters (MMS learned them), **contour vs native** |
| **Lingala** | H, L; HL and LH on long or derived vowels | **No** in everyday text | Tone-marked **lesson lines** (authored) drive the tone check. MMS characters can't test tone |
| **Igbo** | H, L, downstepped H | Rarely (dictionaries and primers only) | As Lingala: authored tone-marked lines plus tone check. Watch downstep: a !H after H is *lower*, so the check treats !H as a lower level (config) |
| **Hausa** | H, L, falling | **No** (scholarly texts only) | As Lingala. Vowel length is also unmarked and matters: rhythm or duration checks per syllable (WP5) |
| **Vietnamese** | 6 tones as **contours** (level, falling, rising, dipping, broken, heavy or glottalised) | Yes: diacritics | Level-pair direction is wrong for contour tones. Needs per-syllable **shape** templates (slope, curvature, creak) learned from native audio (WP5). MMS's Vietnamese vocabulary has the tone letters, so GOP covers tone identity already [I, not measured] |

PHOIBLE's inventories (CLDF release, CC BY 4.0 [V]) list the tones for Yoruba (˦ ˧ ˨), Igbo
(˦ ˨ ↓˦), Hausa and Vietnamese. For Lingala they list none, though Lingala is tonal; Okiri
adds H and L (`data/phoible_inventories.json`).

### 3.5 What feedback is honest at each confidence level

`feedback.py` picks wording by **confidence level**, never by score alone:

| Level | When | Sounds | Tone | Melody / rhythm |
|---|---|---|---|---|
| **No judgement** | Too short, too noisy, or the free decode says it was another line | Nothing about sounds. "Too noisy to judge — try again somewhere quieter." | — | Pitch line shown, no comment |
| **Practice** (default, all languages now) | Scorer not yet calibrated for this language/contrast | Describe, don't judge: "We heard *ọ*." or "Listen to *ọ* in the native line, then try it again." Never "sounded like" | "Your pitch line is shown against the native one — do the rises and falls match?" | Only the strong, simple case: "Your voice was flatter than the native speaker's" (range ratio < 0.5) |
| **Indicative** | Passed the simulated and native bar (§5) but not yet the learner bar (§6) | Soft verdict plus "may have": "It may have sounded closer to *o* than *ọ*." | "Your tones seemed to move the right way." / "Most of your tones moved the right way; the marked syllables are worth another try." | "Your melody followed the native speaker in places." |
| **Calibrated** | Passed §6 for this contrast | Firm: "It sounded closer to *o* than *ọ*." | Firm | Firm |

Always:
- One tip per attempt.
- No numbers before calibration.
- `counts_toward_level = false` in every payload until calibration.

---

## 4. Reference audio

### 4.1 Two sources

**MMS-TTS** (CC-BY-NC [V]).
- Per-language VITS voices: Swahili, Yoruba, French, Hausa and Vietnamese load in
  transformers [M].
- **Lingala and Igbo are not in the Hugging Face `facebook/` port** [M]. The original fairseq
  checkpoints exist upstream but were not reachable from this container [M].
- A community repository, `khof312/mms-tts-lin`, has a Lingala voice. Its vocabulary is
  identical to the Swahili voice's, it carries an `mms-tts-swh` tag, and it has no licence
  field. It is probably a Swahili voice fine-tuned on FLEURS Lingala, of unknown provenance [M].
  It was used here for measurement only.

**Native clips** cut from captioned native video with MMS forced alignment: a growing
**"native says it" library**.

### 4.2 Measured differences

Same 30 sentences per language (19 for Lingala). "Good" is a native speaker; the reference is
either a second native speaker or MMS-TTS of the same text [M]:

| | Yoruba | Swahili | Lingala | French |
|---|---|---|---|---|
| MMS free-decode character error rate, native speaker | 0.17 | 0.04 | 0.03 | 0.03 |
| Same, MMS-TTS of the sentence | 0.23 | 0.04 | **0.69** (community voice) | 0.05 |
| Syllable pitch correlation, native learner vs **native** reference | 0.69 | 0.62 | 0.28 | 0.53 |
| Same vs **TTS** reference | 0.49 | 0.48 | 0.06 | 0.30 |
| Native reference vs TTS reference | 0.54 | 0.41 | 0.04 | 0.27 |
| Monotone detection AUC, native reference (syllable correlation) | 0.99 | 0.97 | 0.70 | 0.92 |
| Same, TTS reference | 0.94 | 0.94 | 0.50 | 0.85 |
| Half-range detection AUC, native reference (range ratio) | 0.87 | 0.91 | 0.56 | 0.87 |
| Same, TTS reference | 0.74 | 0.99 | 0.31 | 0.85 |
| Yoruba tone-check agreement with written tones | native 0.76, TTS 0.73 | | | |
| Near-miss AUC, TTS **isolated words** (char / vowel) | 0.60 / 0.60 | 0.73 / 0.73 | 0.50 / 0.55 | 0.51 / 0.60 |
| Near-miss AUC, TTS **sentences** (char / vowel / tone) | 0.79 / 0.80 / 0.62 | 0.90 / 0.91 | 0.51 / 0.61 | 0.76 / 0.85 |

Reading:
- **For segments**, MMS-TTS is intelligible in Swahili and French (CER 0.04–0.05, as good as
  natives), less so in Yoruba (0.23).
- **Isolated TTS words are poor**: even the correct word often decodes as something else
  (Yoruba "oríṣi" → "e"). TTS references and foils should be **sentences or carrier
  phrases**, never bare words.
- **For prosody**, TTS melody tracks native melody only loosely (correlation 0.27–0.54). A
  native speaker matches another native speaker better than TTS does, and monotone is
  detected better against native references.
- TTS still flags monotone well (0.85–0.94) where the voice is good, so it is a workable
  fallback, not the reference of record.
- **Lingala** has no usable TTS reference yet. The Hugging Face community voice is
  unintelligible to MMS (CER 0.69). Native clips are the only option, which fits the decision
  to build on native audio.

### 4.3 The "native says it" library (recommended as the reference of record)

1. **Source:** native clips already in the pipeline (YouTube or partner video with captions,
   `docs/backend-clip-pool.md`), plus FLEURS and other CC BY speech for bootstrapping.
2. **Align:** MMS forced alignment of the caption text gives word and syllable times (this
   package's `forced_align` plus `syllable_timings`).
3. **Cut:** words and short phrases with 150 ms padding at pause boundaries. Keep a cut only
   if:
   - its own GOP-SF is high (every letter ≥ −0.7);
   - the free decode matches;
   - SNR is high.

   This is the same gate in reverse: the clip must pass our own scorer before it may judge a
   learner.
4. **Index:**
   - by word, by sound (from the inventory), and by tone pattern;
   - with 3+ speakers per item where possible: male, female, different regions.
5. **Use:**
   - as the pitch-line reference (prosody);
   - as "hear a native say it";
   - as the reference distribution for calibration (§6): GOP of native cuts sets each
     letter's "native range".
6. **Rights:** store the source, the timestamps and the licence per cut. Clips from video
   under fair-use teaching need an owner decision (decision 4).

**TTS remains useful**:
- as an always-available fallback for any line;
- for perception drills where a clean, repeatable token is better than a varied one;
- to produce near-miss foils at scale.

It is the second choice as a **prosody** reference (§4.2).

---

## 5. Measurements

### 5.1 Setup

- **Good speech:** FLEURS dev native utterances (Conneau et al. 2022, CC BY 4.0 [V]) in
  Swahili (sw_ke), Yoruba (yo_ng), Lingala (ln_cd) and French (fr_fr).
  - Sentences with digits are excluded (spoken numbers do not match the text).
  - Audio is limited to 14 s.
  - FLEURS has 1–3 speakers per sentence [V]. Speaker A plays the "learner"; speaker B is
    the native reference.
- **Simulated errors**, scored against the expected text:

| Error | How it is made | Scored by |
|---|---|---|
| `text:char` | Expected text has one letter swapped within its confusion class (p↔b, a↔e, s↔ṣ …), tone mark kept; the audio is native | Word GOP-SF (min). Same as a learner saying the original when asked for the changed word |
| `text:vowel` | As above, vowels only | Word GOP-SF |
| `text:tone` | Yoruba: one syllable's written tone changed (H/M/L) | Word GOP-SF |
| `text:word` | One word replaced by another corpus word of similar length | Word GOP-SF |
| `tts-sent:*` | MMS-TTS synthesises the sentence with one changed letter or tone; scored against the original text | Word GOP-SF of that word, against TTS of the correct sentence |
| `tts-word:*` | Same, for isolated words (MMS-TTS single words) | Word GOP-SF |
| `audio:flat` | WORLD resynthesis with F0 set to the speaker's median (monotone) | Prosody, and GOP |
| `audio:compress` | WORLD resynthesis with pitch range halved (in log space) | Prosody, and GOP |
| `audio:rhythm` | WORLD resynthesis with each syllable stretched by a random log-normal factor (σ = 0.45, mean-preserving) | Rhythm and prosody |

"Good" for the audio-side errors is the **same audio through WORLD unmodified**, so vocoder
artefacts are not counted as errors.

**AUC** is the probability that a random good item scores higher than a random bad item
(1 = perfect, 0.5 = chance), with a 95% bootstrap interval. Paired text-side AUCs compare the
same word in the original against the changed text.

### 5.2 Results

Main measures. Full table with all measures, including nPVI and the TTS-reference variants:
`pronunciation-lab/experiments/results/summary.md`.

**Segments (GOP-SF, word minimum; paired: the same word against the original and the changed
text):**

| Error | Yoruba | Swahili | Lingala | French |
|---|---|---|---|---|
| Wrong letter | 0.95 (0.91–0.98), n=60 | 0.99 (0.99–1.00), n=60 | 0.97 (0.94–1.00), n=38 | 1.00, n=60 |
| … clean-transcript words only | 1.00, n=31 | 1.00, n=51 | 1.00, n=32 | 1.00, n=54 |
| Wrong vowel | 0.99 (0.97–1.00), n=30 | 0.98 (0.93–1.00), n=30 | 0.94 (0.83–1.00), n=19 | 1.00, n=30 |
| Wrong tone | 0.84 (0.76–0.91), n=60 | — | — | — |
| … clean-transcript words only | 0.98 (0.92–1.00), n=35 | — | — | — |
| Wrong word | 1.00, n=30 | 1.00, n=30 | 1.00, n=19 | 1.00, n=30 |
| *LPR (frame ratio), wrong letter, for comparison* | 0.87 | 0.91 | 0.83 | 0.94 |
| *LPR, wrong tone* | 0.68 | — | — | — |
| TTS sentence near-miss, letter / vowel / tone | 0.79 / 0.80 / 0.62 | 0.90 / 0.91 | 0.51 / 0.61 | 0.76 / 0.85 |
| TTS isolated-word near-miss, letter / vowel / tone | 0.60 / 0.60 / 0.52 | 0.73 / 0.73 | 0.50 / 0.55 | 0.51 / 0.60 |

**Operating points** (fraction of simulated errors caught, and fraction of all native words
flagged):

| | Yoruba | Swahili | Lingala | French |
|---|---|---|---|---|
| GOP-SF < −0.7: letter errors caught / natives flagged | 1.00 / 0.40 | 1.00 / 0.09 | 0.89 / 0.10 | 1.00 / 0.07 |
| GOP-SF < −3: letter errors caught / natives flagged | 0.93 / 0.23 | 1.00 / 0.07 | 0.84 / 0.05 | 1.00 / 0.03 |
| GOP-SF < −3: tone errors caught (Yoruba) | 0.70 | | | |

**Prosody (good = WORLD resynthesis of the native audio; bad = same with the modification):**

| Error → measure | Yoruba | Swahili | Lingala | French |
|---|---|---|---|---|
| Monotone → pitch SD, no reference | 1.00 | 1.00 | 1.00 | 1.00 |
| Monotone → tone-target check, no reference | 0.96 (0.88–1.00) | — | — | — |
| Monotone → syllable pitch correlation, native reference | 0.99 | 0.97 | 0.70 | 0.92 |
| Monotone → DTW pitch correlation, native reference | 1.00 | 0.87 | 0.71 | 0.93 |
| Monotone → GOP (utterance) | 0.78 | 0.55 | 0.52 | 0.59 |
| Half range → pitch SD, no reference | 0.97 | 1.00 | 0.78 | 0.95 |
| Half range → range ratio, native reference | 0.87 | 0.91 | 0.56 | 0.87 |
| Half range → tone-target check | 0.73 | — | — | — |
| Half range → syllable pitch correlation | 0.46 | 0.52 | 0.49 | 0.46 |
| Uneven timing → rhythm correlation, native reference | 0.60 | 0.67 | 0.65 | 0.81 |
| Uneven timing → rhythm correlation, TTS reference | 0.65 | 0.63 | 0.53 | 0.83 |
| Uneven timing → nPVI match, native reference | 0.61 | 0.63 | 0.58 | 0.67 |

Lingala has 19 usable sentences (FLEURS ln_cd has fewer multi-speaker sentences without
digits under 14 s), and pitch was trackable in 15 of them.

"Pitch SD, no reference" is perfect for monotone because WORLD flattening is total. Real
learners are never exactly flat, so this AUC overstates what a fixed SD threshold would do on
learner audio [I].

### 5.3 Reading the results

1. **Characters are a good phone proxy where spelling is phonemic.** Every letter, vowel and
   word substitution is caught at AUC ≥ 0.94 in all 4 languages, and at 1.00 on words whose
   transcript is right.

   The scorer measures exactly what was intended: the same audio scores high against the text
   that was said and low against a one-letter change. It also names what it heard (in the
   Yoruba example payload, the expected *ó* of *tótọ́* was "closer to *ò*").
2. **GOP-SF > LPR.** The windowed forward-sum score beats the frame-average ratio everywhere,
   by 0.02–0.20 AUC. The biggest gain is on tone (0.84 vs 0.68) and on Lingala vowels. This
   matches the peaky-CTC argument (§2.1) and the published direction (Cao et al.).
3. **Yoruba tone lives in MMS's letters.** Three independent signs:
   - wrong written tone → low GOP (0.84; 0.98 on clean words);
   - flat audio → low GOP (0.78);
   - the free decode of flat audio drops all tone marks.

   **Tone-marked GOP is a second, independent tone measure next to the pitch check,
   available in any language whose MMS training text marked tone.** The Vietnamese
   vocabulary has the tone letters too; Lingala, Hausa and Igbo vocabularies are untested and
   probably lack them.
4. **The native false-alarm rate decides usability, not the AUC.**
   - At GOP-SF < −3, Swahili, Lingala and French flag 3–7% of native words. That is close to
     the 10% bar of `pronunciation-scoring-design.md` §5.3, even before any learner
     calibration.
   - Yoruba flags 23%, almost all from transcripts whose marks differ from the speech. With
     authored, verified lesson lines this should fall to the others' level [I]. **WP7 is the
     cheapest accuracy gain available.**
5. **Prosody verdicts that are honest today:**
   - "flatter than the native" (range ratio);
   - for tone-marked lines, "your tones moved the right way" in aggregate (tone check: 0.96
     for monotone, 0.73 for half range).

   What is **not** honest yet:
   - per-syllable tone verdicts (natives agree with their own written tones on only 76% of
     syllable steps, partly transcript noise, partly coarticulation and downstep);
   - melody-shape scores;
   - rhythm scores.

   Show those as pictures (the pitch line and rhythm blocks), not grades. Rhythm against one
   reference is near chance because natives already differ that much. Several native
   references per line and a learned native range are the fix (WP2, WP4).
6. **Lingala prosody is weak in this data.** Its FLEURS recordings gave fewer voiced
   syllables, and native–native melody correlation is only 0.28. It is unclear whether this is
   the recordings or real speaker variation [I]. It needs a cleaner native set (WP2) before
   any Lingala melody feedback beyond the picture.
7. **Cost.** Each sentence ran 10–13 MMS forward passes plus 6 pitch tracks: 26–38 s per
   sentence on 4 CPU threads, including all simulations. A real attempt (1 forward pass, 1
   pitch track, reference precomputed) is about 1–2 s on CPU [M].

### 5.4 French: characters against phones

The same 30 FLEURS French utterances, scored two ways on identical simulated errors
(`experiments/run_phone_fr.py`, `results/summary_phone_fr.md`):

| French error | n | Characters, MMS-1b-all (CC-BY-NC) | Phones, xlsr-53-espeak-cv-ft (Apache-2.0) + eSpeak G2P |
|---|---|---|---|
| Letter change that changes the sound | 54 | 1.00 | 0.90 (0.84–0.96) |
| Vowel-letter change that changes the sound | 57 | 1.00 | 0.93 (0.87–0.98) |
| Word change | 30 | 1.00 | 0.93 (0.85–0.99) |
| **Spelling change that is silent** (same eSpeak phones) | 9 | 1.00 (flags it) | 0.50 (ignores it, correctly) |
| Phone swap /y/→/u/ and /u/→/y/ (*tu*/*tout*) | 13 | n/a | 0.98–1.00 |
| /ʁ/→/ɹ/ (English r) | 27 | n/a | 0.93 |
| /e/↔/ɛ/ | 26 | n/a | 0.65–0.88 |
| Nasal vowel swaps (ɑ̃↔ɛ̃, ɔ̃→o) | 20 | n/a | 0.54–0.64 |
| Native words flagged at < −3 | | 3.6% | 20.6% |

Conclusions:
- **MMS characters are excellent at "did you say this line"** but measure spelling, not
  sound. They react to silent spelling changes and can't express sound-level errors that have
  no spelling (an oral *o* for nasal *on* shows only as an unlikely spelling).
- **The open phone model diagnoses the contrasts that matter most to English speakers** (y/u,
  r), but is weak on nasal vowels and noisy on natives (20.6% flagged). That comes partly from
  the G2P (eSpeak's canonical pronunciation vs real connected speech: schwa deletion,
  liaison) and partly from the model [I].
- **Recommendation for French:**
  - MMS characters for the word-level "did you say it" band;
  - the phone path for the named-sound tip, **only for contrasts that pass** (y/u and ʁ now;
    nasals and e/ɛ stay in Practice until ZIPA or a fine-tuned model clears them, WP3).

  This also answers the Azure question in the earlier design (decision 2 below).

### 5.5 Simulated errors are not learner errors

These numbers say the scorer **can see** a wrong letter, a flat melody or uneven timing when the
difference is clean. They do not show it will **agree with a teacher** on learner speech:

- **Learner errors are gradient and partial.** An English speaker's Yoruba "ọ" is between
  [o] and [ɔ], not a clean [o]. Text substitution simulates a full, native-quality wrong
  sound, so the AUCs here are an upper bound for full substitutions.
- **Accent everywhere.** A real learner's *every* sound is a little off, which pushes all GOP
  scores down. Thresholds set on natives flag too much. §6 handles this with learner-relative
  calibration.
- **Recording conditions.** FLEURS is read speech on decent microphones. Phone microphones in
  kitchens are worse: the gates matter.
- **Tone errors are not monotone.** Learners rarely go flat; they substitute English
  intonation (a rise at the end of a question, stress-accent on the penultimate syllable). The
  compress condition is closer, but still mild. A better simulation is to **transplant an
  English intonation contour** onto Yoruba audio (WP4).
- **Rhythm stretches are random.** Learners stretch stressed syllables in English-like
  patterns.

---

## 6. Calibrating on real learner audio without paid raters

The bar in `pronunciation-scoring-design.md` §5.3 (detection ≥ 0.90, false alarm ≤ 0.10, per
contrast) stays. What changes is where the labels come from, since there is no Azure for
Yoruba or Lingala and no budget for raters:

1. **Native distribution first (no labels).** Score every "native says it" cut. For each
   letter or contrast, the 5th percentile of native GOP-SF is the floor below which a learner
   is unlikely to be native-like. This sets per-contrast thresholds automatically, per
   language.
2. **Minimal-pair self-labelling (free labels).** The perception card asks the learner to say
   *ọkọ́* and then *ọkọ̀* (or *tu* and *tout*), with the target shown. Most attempts are what
   was asked:
   - 2 productions of the same learner that are **supposed to differ** give a within-speaker
     check. The scorer should rank each one higher for its own target than for the other.
   - Agreement over many learners estimates detection and false-alarm rates without anyone
     rating anything. It is noisy at the individual level and fine in aggregate [I].
3. **Perception–production consistency.** A learner who fails the hear-the-difference card
   for a contrast is more likely to fail to produce it. The correlation between the 2 is a
   validity check on the scorer [I].
4. **Native-speaker volunteers, not raters.**
   - Okiri's own Lingala, Yoruba and Swahili users (heritage speakers, community partners) can
     do a 2-minute "which one did they say?" task on anonymised learner clips, inside the app,
     opt-in.
   - Three agreeing votes make a label.
   - This produces a small, high-value set (a few hundred clips per contrast) [I].
5. **Self-consistency over time.** Repeated attempts on the same line should improve as
   learners practise. A scorer whose scores don't move with practice is measuring noise.
6. **Store numbers, not audio, by default.**
   - Per attempt: scores, gates and the card context.
   - Audio only with the opt-in in `speaking-engine-design.md` §4.2.

A contrast moves from **Practice → Indicative** when:
- it passes §5 here (simulated AUC ≥ 0.9 for its error type);
- native false alarms are ≤ 10% at the chosen threshold.

It moves **Indicative → Calibrated** when:
- the minimal-pair self-labels give ≥ 0.85 detection at ≤ 0.10 false alarm;
- volunteer labels, where available, confirm it.

Only then can it count toward level (D8).

---

## 7. Card designs

The pronunciation card is a **distinct card type** in the For-you feed, separate from Say it.
It comes in four forms, chosen by the engine from the learner's gaps.

### 7.1 Hear the difference (perception first)

- **Shows:** 2 words that differ in one sound or tone (from `data/sound_drills.json`), e.g.
  Yoruba *ọkọ* / *ọkọ́* / *ọkọ̀* (husband / hoe / vehicle), French *tu* / *tout*, Swahili
  *kuuza* / *kuza*.
- **Does:** plays one (a native cut, or TTS as fallback); the learner taps which they heard.
  5–8 trials, with randomised speakers where the library has them.
- **Then:** "Now you say it": both words, with the sound-level feedback of §3.5.
- **Feeds:**
  - a perception score per contrast (pure listening accuracy, honest and calibrated by
    construction);
  - the self-labelled production data of §6.2.
- **Why first:** learners who can't hear a contrast rarely produce it. Perception accuracy is
  also the one pronunciation measure that is calibrated from day 1.

### 7.2 Sound of the day

- **One sound per day per language,** from the language's inventory:
  - PHOIBLE as the source list;
  - an authored teaching list with spelling, tip and pairs (`data/sound_drills.json`, seed
    content, native review pending).
- **Flow:**
  1. a short explanation with a mouth tip ("Close your lips and the back of your tongue
     together: *gb*");
  2. 3 native examples;
  3. 3 words to say, each scored on **that sound only** (GOP-SF at the target letters).
- **Order:** the engine picks from sounds that are new, hard for the learner's own language
  (contrastive: *gb* and *ṣ* for English speakers; *ọ/o* for Spanish speakers; tones for
  everyone), and frequent in the learner's upcoming content.

### 7.3 Shadowing with a pitch line

![Pitch-line overlay, Yoruba](img/pronunciation-pitch-overlay-yo.png)

*Real data, through `PronunciationScorer`.*
- *Top:* a second FLEURS native speaker as the "learner" against the native reference. Tone
  letters above are green where the step matched the written tone.
- *Bottom:* the same audio flattened.

The messages are the ones the API returned at the Indicative level. A sentence with
transcript errors gives a much worse picture for a perfectly native speaker
(`img/pronunciation-pitch-overlay-yo-noisy-transcript.png`): authored text matters.

- The native line plays; the **native pitch line** draws as the audio plays (smoothed,
  speaker-normalised, syllable text under it).
- The learner speaks along or right after. **Their line draws over the native one** in a
  second colour, aligned by syllable (§3.2).
- **Feedback:**
  - the 1–2 words with the weakest sounds, coloured on the text;
  - one melody sentence from §3.5 ("Your voice was flatter than the native speaker's. Let it
    rise and fall more.");
  - for rhythm, the syllables drawn as blocks whose widths are durations, learner above and
    native below.
- **Payload:** `AttemptResult.pitch_line`, `ref_pitch_line`, `syllables[]` (start, end,
  pitch, ref_pitch), `melody`, `rhythm`.

### 7.4 Tone drill (tonal languages)

- **Shows** a tone-marked word or short phrase with **tone dots** above each syllable (high,
  mid, low), drawn as heights.
- **Steps:**
  1. listen;
  2. hum it (pitch only: the tone check runs on the hum, so no words to get wrong);
  3. say it.
- **Feedback per syllable:** the dot turns green when the step from the previous syllable went
  the right way, and stays outlined otherwise. Never red: direction errors in one attempt are
  noisy.
- **Lingala, Igbo, Hausa:** the lesson line carries authored tone marks (`tone_text` in the
  API), shown in the drill even though everyday spelling omits them.
- **Vietnamese** gets a contour version (§3.4): 6 tone shapes as small curves; WP5.

### 7.5 Feedback wording

Per §3.5: one tip per attempt, wording by confidence level, no numbers, and a notice instead
of a score when the audio is poor. "Play yours, then the native" is always available.

---

## 8. Integration with the speech worker

`speech-worker/` (branch `claude/speech-worker-mms`) loads MMS-1b-all once for recognition.
The pronunciation package reuses it:

```python
from okiri_pron.acoustic import MMSBackend
from okiri_pron.api import PronunciationScorer
scorer = PronunciationScorer(MMSBackend(model=worker.model, processor=worker.processor))
result = scorer.score(audio, line_text, lang, reference_audio=native_cut, tone_text=marked)
return result.to_dict()
```

- **Endpoint (suggested):** `POST /pronunciation/score`.
  - Takes: audio (16 kHz mono), `line_id` or text, `lang`, optional `tone_text`, and
    `reference_id`.
  - Returns: `AttemptResult` (words with band, weakest sound, heard-as and message; syllables
    with pitch and reference pitch; pitch lines; tone; melody; rhythm; `confidence`;
    `counts_toward_level=false`).
- **Adapter switching:** `MMSBackend.set_language` loads the adapter only on change. The
  worker should batch per language or keep the adapters cached [I].
- **Concurrency:** the forward pass is the cost (≈0.3 × real time on 4 CPU threads [M]).
  The reference analysis (pitch and syllables of the native cut) should be **precomputed**
  when the cut enters the library, not per attempt.
- **Swappable model:** anything with `log_probs`, `vocab`, `blank` and `greedy` works. This
  is how a commercially licensed model (XLS-R fine-tuned on Okiri data, or ZIPA with
  phones) replaces MMS later.

---

## 9. Work packages

| WP | What | Depends on | Size [I] |
|---|---|---|---|
| WP1 | **Worker endpoint**: wire `PronunciationScorer` into speech-worker; precompute reference analyses; return the payload | speech-worker merged | 2–3 days |
| WP2 | **"Native says it" library**: align captioned native clips, cut words and phrases, gate by own GOP, index by word, sound and tone; store rights per cut | WP1, clip pool | 1–2 weeks |
| WP3 | **Phone path for French and English**: authored IPA per line (eSpeak offline), phone model (xlsr-espeak now; evaluate ZIPA-CR-S, CC BY), the same GOP code; liaison and silent-letter two-hypothesis checks from the earlier design | — | 1 week |
| WP4 | **Better simulations**: English intonation transplanted onto target-language audio; L1-specific substitutions (English speakers' ọ→o, ṣ→s, gb→g/b); gradient errors (formant-shifted vowels) | — | 3–5 days |
| WP5 | **Tone beyond level tones**: Vietnamese contour templates from native audio; Hausa vowel-length checks; Igbo downstep | WP2 | 1–2 weeks |
| WP6 | **Cards in the app**: hear the difference, sound of the day, shadowing with pitch line, tone drill; perception scoring on device | WP1 | 2–3 weeks (iOS session) |
| WP7 | **Content check**: native review of `sound_drills.json`; tone-marked lesson lines for Lingala, Igbo and Hausa; auto-check every authored line against 2+ native recordings (§2.4) | Native reviewers | Ongoing |
| WP8 | **Calibration loop** (§6): log scores, minimal-pair self-labels, volunteer labelling task, per-contrast thresholds, promotion from Practice to Indicative to Calibrated | WP1, WP6 | 1 week to build, then data |
| WP9 | **Licence exit**: fine-tune a commercially usable CTC model (XLS-R 300M/1B, Apache-2.0) on Okiri's kept data per language, and re-run this evaluation as the acceptance test | Data volume | Per language |

---

## 10. Decisions for the owner

1. **Adopt the recommended system** (§0) for the pronunciation card in every in-scope
   language. **Decided (owner, 8 December 2026, night):** the MMS-based scoring at the Practice
   level is the default for every language and never counts toward level-up
   (`CONFIG.pronunciation`, `Services/PronunciationPolicy.swift`). The system is:
   - MMS character GOP-SF;
   - pitch tone check, range and melody against native clips;
   - all at the Practice confidence level;
   - `counts_toward_level=false`.

   Recommended.
2. **French: drop the Azure beta?** **Decided (owner, 8 December 2026, night): dropped.** The
   earlier design proposed Azure (about $1.11 per 1,000 attempts). These measurements show MMS
   characters plus the phone path cover French well enough for Practice-level feedback without
   spending money, while the y/u and r contrasts are already strong. Config has no Azure option
   (`CONFIG.pronunciation.scorers` is `["mms"]`).
3. **Reference of record = native clips**, cut from captioned native video by forced alignment,
   with MMS-TTS only as fallback. Recommended (§4.2 numbers).

   Decide the **rights basis** for cutting words from third-party video:
   - partner content;
   - CC-licensed corpora only;
   - or a fair-use teaching position.

   And whether cuts may be stored and replayed.
4. **Tone-marked lesson lines** for Lingala, Igbo and Hausa: drafted by Claude, checked by native
   speakers.
   - Who are the reviewers (community volunteers, paid micro-tasks later)?
   - Until reviewed, tonal feedback in these languages stays picture-only.
5. **Calibration without raters (§6):**
   - approve the in-app, opt-in **native-speaker volunteer** task;
   - approve **storing scores (not audio) for every pronunciation attempt** by default, with
     audio only under the existing opt-in.
6. **Verdicts allowed before calibration:** only "flatter than the native" and aggregate tone
   direction for tone-marked lines; everything else as pictures. Approve the wording table in
   §3.5.
7. **PHOIBLE**: use the CLDF release (CC BY 4.0, attribution in the app's credits) as the
   source for sound inventories. The authored teaching lists are Okiri's own. Recommended.
8. **Lingala TTS**: don't use the community voice. Fetch Meta's original MMS-TTS Lingala
   checkpoint (CC-BY-NC, from the fairseq release) when the network allows, and otherwise rely
   on native clips. Recommended.

---

## 11. Sources (checked 7 December 2026)

- **GOP:**
  - Witt & Young 2000, doi:10.1016/S0167-6393(99)00044-8.
  - Hu, Qian, Soong & Wang 2015, doi:10.1016/j.specom.2014.12.008.
  - Xu, Kang, Cao, Lin & Ma 2021, doi:10.21437/Interspeech.2021-777.
  - Peng, Fu, Lin, Ke & Zhang 2021, doi:10.21437/Interspeech.2021-1344.
  - Yang, Hirschi, Looney & Kang 2022, arXiv:2203.15937.
  - Shahin, Epps & Ahmed 2023, arXiv:2311.07037.
  - Cao et al. 2024, doi:10.21437/Interspeech.2024-459.
  - Cao, Fan, Svendsen & Salvi 2025, arXiv:2507.16838.
  - Parikh, Tejedor-García, Cucchiarini & Strik 2025, doi:10.21437/Interspeech.2025-829, arXiv:2506.02080.
  - speechocean762: Zhang et al. 2021, arXiv:2104.01378 (OpenSLR 101, CC BY 4.0).
- **Models:**
  - MMS: Pratap et al. 2023, arXiv:2305.13516; Hugging Face cards for `facebook/mms-1b-all`
    and `facebook/mms-tts-*` (CC-BY-NC-4.0).
  - torchaudio docs for `forced_align` and `MMS_FA` (weights CC-BY-NC).
  - `facebook/wav2vec2-xlsr-53-espeak-cv-ft` (Apache-2.0); Xu, Baevski & Auli 2021,
    arXiv:2109.11680.
  - ZIPA: Zhu, Samir, Chodroff & Mortensen, ACL 2025, doi:10.18653/v1/2025.acl-long.961,
    arXiv:2505.23170; code MIT, `zipa-cr-*` CC BY 4.0, `-ns` CC BY-NC-SA 4.0.
  - Allosaurus LICENSE (GPL-3.0).
- **Tools:**
  - eSpeak NG README (GPL-3.0-or-later); phonemizer LICENSE (GPL-3.0); epitran LICENSE (MIT)
    and its language maps.
  - librosa (ISC); pYIN: Mauch & Dixon, ICASSP 2014, doi:10.1109/ICASSP.2014.6853678.
  - Praat-parselmouth (GPL-3.0+).
  - pyworld (MIT) and WORLD (BSD-3): Morise, Yokomori & Ozawa 2016,
    doi:10.1587/transinf.2015EDP7457.
  - uroman LICENSE (MIT-style with an acknowledgement clause).
- **Inventories:** PHOIBLE 2.0, Moran & McCloy 2019, doi:10.5281/zenodo.2626687. phoible.org
  still states CC BY-SA 3.0; the `phoible/dev` README and the CLDF metadata state CC BY 4.0
  (data) and MIT (code). The extract here is from the CLDF release.
- **Prosody:**
  - Grabe & Low 2002, doi:10.1515/9783110197105.2.515.
  - Li, Chen, Siniscalchi & Lee 2019, doi:10.1109/TASLP.2019.2936755.
  - Wang, Shi & Wang 2024, arXiv:2406.04595.
  - Cheng 2012, doi:10.21437/Interspeech.2012-260.
  - Osakuade & King 2024, arXiv:2410.19935.
  - Bogach et al. 2021, doi:10.3390/electronics10030235.
  - Arias, Yoma & Vivanco 2010, doi:10.1016/j.specom.2009.11.001.
- **Data:** FLEURS, Conneau et al. 2022, arXiv:2205.12446 (CC BY 4.0; 3 speakers per sentence
  before filtering, 2.3 on average after).
