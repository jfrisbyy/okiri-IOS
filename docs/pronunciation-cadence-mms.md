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

RESULTS_SUMMARY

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

TTS_MEASURES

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

AUC_TABLES

### 5.3 Reading the results

READING

### 5.4 French: characters against phones

FRENCH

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

DECISIONS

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
