# Kid-safe voice stack: text-to-speech and speech recognition for under-18s

**Status:** research for owner review, 8 December 2026. Documents only; nothing is built.
**Answers:** the owner's 8 December night decision (`redesign-pass3-notes.md`, "kid-safe voices"):
Okiri Kids (4–12, Apple Kids Category, COPPA) and school teen mode (13–17) use a voice and a
recogniser whose terms allow minors, ideally on the device, because ElevenLabs' terms prohibit
apps "directed at individuals under 18" without its written approval and the owner will not rely
on that (`okiri-kids-spec.md` §3.3).

**Evidence tags:** [V] read on a primary page this session (URL in §9); [V-doc] verified in an
earlier Okiri doc (named); [I] inferred or estimated. Not legal advice.

## 0. Summary

**Recommended stack.**

| | Kids 4–12 (COPPA, Apple Kids Category) | School teen mode 13–17 |
|---|---|---|
| **TTS** | Pre-made only. The fox's core lines, rhymes and stories: **recorded native voice actors** in every language. Long tail (words, prompts): **Azure neural** in 36 languages; **our own Matcha/VITS voices** (BibleTTS/WAXAL base, fine-tuned on our actors) for ha, ln, tw, pcm; recordings only for ht, kea, jam, ceb at launch | Same pre-made set; on-demand read-aloud via Azure (only our text is sent) or Apple on-device voices |
| **STT** | **On the phone:** Apple SpeechTranscriber (19 languages) / DictationTranscriber (10 more), on-device only, closed-set match to the expected answer. **Else our own Omnilingual verifier** (Apache-2.0) under the COPPA audio exception, deleted on reply. **No vendor recogniser** | Apple on device first; then **Azure real-time** ("no data trace") or our worker; Soniox (no training) for Taglish; never Deepgram without opt-out |
| **Never** | ElevenLabs, Google generative voices, MMS (NC), XTTS/F5/Fish (NC), espeak-ng inside the app | ElevenLabs audio in teen-mode sessions; Google generative voices |

**Key findings.**
- **Azure is the only major cloud whose speech terms neither ban nor gate child-directed use**,
  with documented no-retention recognition [V]. **Google Cloud's Service Specific Terms §20(d)
  ban "Generative AI Services" (incl. generative features of any service) in services likely used
  by under-18s** [V], which likely catches its newest voices.
- **No open TTS covers the under-served languages commercially**; MMS-TTS is CC-BY-NC [V]. Open
  commercial data (BibleTTS, WAXAL) makes our own voices feasible for ha, ln, tw, pcm, yo [V].
- **Apple voices cannot be bundled or required** (user downloads in Settings) [V], so Apple TTS is
  a fallback, not the fox. Apple **recognition** is the best fit for Kids: on device, free, private.
- **Child speech is the main quality risk**; closed-set verification and leniency matter more
  than model choice.
- **Fox consistency** comes from a character bible, one director, a language-free sound kit and
  (optionally) voice conversion, not from a vendor feature (§6).

---

**Scope:** the 44 launch languages in `content-sources/by-language/README.md` (fr es pt-BR it ca
gl ro de nl en sv nb da fi af hu pl cs sk hr ru el tr ja ko zh hi ar id ms vi tl ceb sw ln ht jam
pcm so tw kea ha am zu). It builds on `okiri-kids-spec.md` (§2.1 COPPA audio exception, §3 no AI
chat, §3.3 vendor terms, §5.2 the fox, §5.8 child speech), `schools-and-age-bands-spec.md`
(teen mode), `live-talk-pipeline-spec.md` (adult stack, per-language STT), `costs-and-pricing.md`
§2 (TTS licences and costs) and `omnilingual-vs-mms.md` (own recogniser).

**What under-18 speech actually needs** (from those specs; this narrows the problem a lot):

| Use | Kids 4–12 | Teen mode 13–17 (school) |
|---|---|---|
| Fixed lines: the fox, rhymes, stories, word audio, guided-talk prompts | Pre-made, cached, played from the app | Pre-made, cached |
| Dynamic text read aloud (e.g. a rewritten news item) | None in v1 (all content pre-voiced) | Read-aloud on tap; scripted scenarios with fixed lines |
| Speech recognition | Short expected words and phrases, checked against a small set, lenient | Pronunciation drills, scripted scenario answers |
| Live open conversation | **Never** (`okiri-kids-spec.md` §3.1) | **Not now** (`schools-and-age-bands-spec.md`: no open AI chat with students) |

So the hard problem is not live TTS: it is (a) a good, consistent pre-made voice in 44 languages
from a source whose terms allow a kids product, and (b) a recogniser for short child utterances
that keeps audio on the phone or deletes it at once.

---

## 1. On-device first: Apple's own speech

### 1.1 Text-to-speech: AVSpeechSynthesizer

- **What it is.** The system voices behind VoiceOver and Spoken Content. Each voice has a
  `quality` of default, enhanced or premium [V developer.apple.com AVSpeechSynthesisVoice]. Synthesis
  is local; no text or audio leaves the phone [I: Apple documents no network path for synthesis].
- **Languages.** Apple points to the VoiceOver language list [V AVSpeechSynthesisVoice]. Of our 44,
  the iOS feature-availability page lists VoiceOver/Live Speech voices for **fr, es, pt (BR, PT), it,
  ca, gl, ro, de, nl, en, sv, nb, da, fi, hu, pl, cs, sk, hr, ru, el, tr, ja, ko, zh, hi, id, ms, vi**
  [V apple.com/ios/feature-availability]; **ar** has a system voice [I: Arabic was not in the
  rendered list, but iOS ships Arabic voices]. **None** for af, tl, ceb, sw, ln, ht, jam, pcm, so,
  tw, kea, ha, am, zu (14 languages, all from the under-served set).
- **Quality.** Default voices are compact and robotic; enhanced and premium are clearly better but
  still a step below cloud neural voices for expressive storytelling [I]. Premium exists only in a
  minority of languages, mostly the big European and East Asian ones [I: no per-language list is
  published; it must be surveyed on a device].
- **Download behaviour: the deal-breaker for fixed content.** Enhanced and premium voices are
  100+ MB each and the **user** downloads them in Settings; there is **no API** to list voices that
  could be downloaded or to trigger a download, and an app **cannot bundle or require** them [V
  developer.apple.com/forums/thread/758460, /748464]. A child's device will usually have only the
  default voice. The app sees what is installed via `speechVoices()` and must fall back.
- **No custom voice.** We cannot give the fox an Apple voice of its own; every app sounds the same,
  and voices differ by language. Personal Voice covers only en-US, zh-CN and es-MX and is the
  device owner's own voice [V feature-availability], so it is irrelevant here.
- **Verdict.** Apple TTS is **not** the Kids product voice. Use it only as an offline last resort
  for a word with no cached audio, and in teen mode for on-demand read-aloud of dynamic text when
  no licensed cached audio exists (it costs nothing and is private).

### 1.2 Speech recognition: SpeechAnalyzer, SpeechTranscriber, DictationTranscriber

- **SpeechTranscriber** (iOS 26+) is the new on-device model for "normal conversation and general
  purposes"; apps check `supportedLocales` and `isAvailable` because not every device supports it,
  and models download on demand through `AssetInventory` (system-managed, not in our app bundle)
  [V developer.apple.com SpeechTranscriber]. A beta-era printout of `supportedLocales` lists 42
  locales covering, of our languages, **ar, da, de, en, es, fi, fr, it, ja, ko, ms, nb, nl, pt-BR,
  ru, sv, tr, vi, zh** (19) [V antongubarenko.substack.com, snapshot; must be re-read on iOS 26.x].
  Developers report the list changing between builds and empty on the Simulator [V forums 802969].
- **DictationTranscriber** (iOS 26+) uses the same models as system dictation or on-device
  `SFSpeechRecognizer`, works on older devices, takes `contextualStrings` and a custom language
  model, and "does not support languages … only supported via network access" [V
  developer.apple.com DictationTranscriber]. That makes it **on-device by construction**. Dictation
  locales add **ca, hr, cs, el, hi, hu, id, pl, ro, sk** to the list above [V feature-availability;
  which of these run on-device must be checked per device, I].
- **Legacy `SFSpeechRecognizer`** sends audio to Apple unless `requiresOnDeviceRecognition = true`,
  and on-device requests "won't be as accurate" [V developer.apple.com requiresOnDeviceRecognition].
  For Kids the flag is mandatory; a server request is a disclosure of a child's voice to Apple.
- **Accuracy and latency.** Third-party tests put SpeechAnalyzer about 2–3× faster than Whisper
  Large-v3/Small with competitive English accuracy [V blog.addpipe.com, secondary]; no published
  WER per language and none on child speech [I]. One forum report shows 14+ s latency despite
  a careful setup [V forums 795924]: measure on target devices (Kids runs on old iPads).
- **Why it fits Kids exactly.** Kids checks a short expected answer against 2–4 options. The
  contextual-strings bias (DictationTranscriber) or a custom language model narrowed to the
  expected set turns open recognition into a small closed-set match, which is far more tolerant of
  child voices [I]. Nothing leaves the phone, so no COPPA collection happens at all
  (`okiri-kids-spec.md` §2.1 "Best").
- **Gaps.** No Apple recogniser for gl, af, tl, ceb, sw, ln, ht, jam, pcm, so, tw, kea, ha, am, zu
  (15). Those need our own model (§4).

---

## 2. Open-source TTS: licences for code AND weights

**Key point for Kids.** Every Kids line is our own scripted text, voiced once on our server and
shipped as audio. No child data ever reaches a TTS engine, so for TTS the only questions are the
**licence** (can we sell a product whose audio came from it) and **quality**. On-device synthesis
adds nothing to privacy for pre-made lines; it matters only for dynamic teen read-aloud and
offline fallbacks.

**A trap that applies to most of these models: eSpeak-NG is GPL-3.0.** Kokoro (misaki falls back
to espeak-ng outside its dictionaries), Piper, MeloTTS-style and many VITS recipes phonemise with
espeak-ng [V huggingface.co/hexgrad/Kokoro-82M/discussions/50; V github.com/espeak-ng]. Running
it **on our server** to render audio is fine (we do not distribute it) [I]. **Bundling it in the iOS
app** would put GPL code in a closed App Store binary, which the eSpeak-NG iOS app's own
maintainers say forced them to open-source [V search summary of apps.apple.com/app/id6444089174].
So any on-device open TTS must use a non-GPL front end (dictionary + our own G2P, or
character-input models) [I].

| Model | Code / weights licence | Languages (of our 44) | Quality vs ElevenLabs | On iPhone? | Verdict |
|---|---|---|---|---|---|
| **Kokoro-82M** | Apache-2.0 weights, trained on "permissive/non-copyrighted audio" [V hf hexgrad/Kokoro-82M] | en, es, fr, it, pt-BR, hi, ja, zh (8; 54 voices) [V] | Very good for its size in en; thinner in es/fr/it/pt [I] | Yes: Core ML ports 83 MB (INT8) to 724 MB, ~1 GB peak RAM for the big one; MLX port killed in background [V hf mlboydaisuke, kamilobad]; espeak fallback must be removed | **Use** for server rendering in its 8 languages; on-device only for teen read-aloud after a G2P swap |
| **Piper** (VITS) | Code GPL-3.0 [V-doc costs]; voices "personal use and research only" per the project, licence per voice MODEL_CARD [V github OHF-Voice/piper1-gpl VOICES.md] | ~60 languages incl. af, ca, cs, da, de, el, en, es, fi, fr, hi, hu, id, it, ja, ko, nl, nb, pl, pt, ro, ru, sk, sv, sw, tr, vi, zh [V] | Clear, flat; fine for words, weak for stories [I] | Yes via sherpa-onnx (Apache-2.0) [I], 20–60 MB a voice [I] | **Do not use stock voices** (many fine-tune a research-only base [I]); **use the recipe** to train our own voices on data we own |
| **MeloTTS** | MIT [V github myshell-ai/MeloTTS] | en, es, fr, zh, ja, ko [V] | Decent, flat [V-doc costs] | CPU real-time claimed [V] | Possible filler; Kokoro is better in the overlap [I] |
| **StyleTTS2** | Code MIT; pretrained LibriTTS model requires telling listeners speech is synthetic and speaker permission [V github yl4579/StyleTTS2]; inference uses a GPL phonemiser [V] | English pretrained; others need own PL-BERT (14-language PL-BERT exists) [V] | Near-human in English when trained well [I] | Possible, unproven [I] | Research option for training our own fox voice; not off the shelf |
| **Chatterbox** (Resemble, 0.5B) | MIT [V hf ResembleAI/chatterbox]; every output carries the PerTh watermark [V]; repo marked retired [V-doc costs] | 23: ar, da, de, el, en, es, fi, fr, hi, it, ja, ko, ms, nb, nl, pl, pt, ru, sv, sw, tr, zh (+he) [V] | Expressive, cloning; good [I] | No (GPU, 0.5B) | **Use** server-side for consistent fox voice cloning across its 23 languages, with a fork we own |
| **Orpheus 3B** | Apache-2.0, but base is Llama-3.2-3B (Llama community licence applies to the base) [V hf canopylabs/orpheus-3b-0.1-ft] | English (multilingual research previews) [V] | Very natural in English [I] | No | English-only; Llama licence adds attribution and an acceptable-use policy. Not needed |
| **Sesame CSM-1B** | Apache-2.0; English only, "likely won't do well" elsewhere [V hf sesame/csm-1b] | en | Conversational, good [I] | No | Not useful for 44 languages |
| **Matcha-TTS** | MIT code [V github shivammehta25/Matcha-TTS]; checkpoints on LJ Speech (public domain) [I] | Train-your-own | Good with good data [I] | Yes: small, fast, ONNX, runs in sherpa-onnx [I] | **Candidate architecture** for our own per-language voices |
| **VITS / MMS-style character VITS** | VITS code MIT [I]; **MMS-TTS weights CC-BY-NC-4.0** [V hf facebook/mms-tts] | MMS: 1,107 languages [V] | Intelligible, flat [V-doc costs] | Yes (small) | **Reject MMS weights** (NC). Train the same architecture on licensed data (§4.3) |
| **Parler-TTS mini multilingual v1.1** | Apache-2.0; 0.9B; trained on CML-TTS + MLS + LibriTTS-R [V hf parler-tts] | en, fr, es, pt, pl, de, it, nl [V] | Good, describable voices; slow [I] | No | Optional for European languages; Kokoro/Chatterbox cover them better [I] |
| **Kyutai TTS 1.6B** | Weights CC-BY-4.0 [V hf kyutai/tts-1.6b-en_fr] | en, fr | Very good, streaming [I] | No | Fine licence, too few languages |
| **Supertonic 2** (66M) | Code MIT, weights **OpenRAIL-M** (use-based restrictions) [V hf Supertone/supertonic-2] | en, ko, es, pt, fr [V] | Good for size [I] | Yes: ONNX, RTF ~0.013 on M4 Pro CPU [V] | Usable (OpenRAIL-M permits commercial use with behavioural limits [I]); few languages |
| **XTTS-v2** (Coqui) | Coqui Public Model Licence [V hf coqui/XTTS-v2]: non-commercial in effect, company wound down [V-doc costs] | 17 | Good | No | **Reject:** non-commercial |
| **F5-TTS** | Code MIT, **weights CC-BY-NC** (Emilia data) [V-doc costs] | zh, en | Good | No | **Reject:** NC weights |
| **Fish Speech / S2** | Community licence; S2-Pro weights under a research licence [V-doc costs] | ~100 | Strong | No | **Reject** unless a written commercial licence |
| **Meta MMS-TTS** | CC-BY-NC-4.0 [V] | 1,107 incl. ln, sw, yo, ha | Flat | Yes | **Reject** for a product (dev baseline only, as decided) |

**What the open table says.**
1. **No open model covers the under-served set with a commercial licence.** Kokoro, Melo,
   Supertonic, Parler and Kyutai cover only big languages. Chatterbox reaches sw. Everything that
   reaches ln, ht, tw, ha, yo, pcm, kea, jam, so, am, zu, ceb, tl off the shelf is NC (MMS) [V].
2. **Training our own small voices is realistic and cheap.** Open, commercial-friendly speech data
   exists: **BibleTTS** (CC-BY-SA-4.0, studio 48 kHz single-speaker, up to ~80 h each) for Asante
   and Akuapem Twi, Ewe, Hausa, **Lingala** and Yoruba [V openslr.org/129]; **WAXAL** TTS subsets
   for **ha, yo, sw, twi, pcm** (CC-BY-4.0 or CC-BY-SA-4.0 per provider) [V hf google/WaxalNLP].
   A Matcha/VITS model trained on them is ours to ship. (Bible register and a single adult
   narrator: good for a base, then fine-tune on our own child-friendly native recordings.)
3. **For the fox, recording a native voice actor beats every model** in the small languages, and
   those recordings double as fine-tuning data for our own voice in that language (§5, §6).

---

## 3. Commercial cloud TTS and STT: what their terms say about minors

**Two different questions.** (1) May the vendor be used in a product directed at children or
teens at all? (2) If a child's or teen's audio goes to it, is it kept or trained on? For Kids
TTS only (1) matters, since only our scripted text is sent. For any recogniser, (2) decides
whether the COPPA audio exception (§312.5(c)(9): use only to answer, no disclosure, delete at
once) can hold; `okiri-kids-spec.md` §7.3 Q2 already flags that a vendor recogniser may count as
"disclosure". **So no cloud STT for Kids, whatever the terms say;** cloud STT is a teen-mode
option only.

| Vendor | Minors / child-directed clause | Retention and training | COPPA posture | DPA | Fit |
|---|---|---|---|---|---|
| **ElevenLabs** (baseline) | Apps "directed at individuals under 18 are prohibited unless we have assessed and approved them" [V-doc okiri-kids-spec §3.3, elevenlabs.io/use-policy] | n/a | Approval only | Yes [I] | **Excluded** for under-18 (owner, 8 Dec) |
| **Microsoft Azure Speech** | **No age or child-directed restriction** in the Enterprise AI Code of Conduct; it bars exploiting "vulnerabilities of a person due to their age" and requires disclosing that voices are synthetic [V learn.microsoft.com/legal/ai-code-of-conduct]. No child clause found in the Product Terms [I: secondary search only] | Real-time STT, fast transcription and pronunciation assessment: **"Microsoft does not retain or store the data"**; TTS persists nothing [V learn.microsoft.com …/speech-to-text/data-privacy-security]. Speech **containers** run in our own environment, audio never sent to Microsoft [V same page] | Customer's job (notices, consents) [V code of conduct §8] | Microsoft Products and Services DPA [I] | **Best commercial fit.** TTS in af, am, so, sw, zu, tl (fil), ms, gl, ca, hr, el, hu, id, nb and the big languages; child-role voices exist in zh and pt-BR [V language-support]. **No TTS** for ha, yo, ln, ht, kea, ceb, tw, pcm [V/I] |
| **Google Cloud TTS / STT** | General Cloud ToS: no age clause [V cloud.google.com/terms]. **Service Specific Terms §20(d): a "Generative AI Service" may not be used in a service "directed towards or likely to be accessed by individuals under the age of 18"** [V cloud.google.com/terms/service-terms], and Generative AI Services "also includes any generative AI features or functionality of a Service" [V cloud.google.com/terms/services] | STT data logging is **opt-in**, and its addendum forbids logging data from child-directed services or under-13s even with consent [V docs.cloud.google.com/speech-to-text/docs/data-logging-terms] | Classic STT/TTS usable; generative voices (Gemini-TTS, probably Chirp 3 HD) caught by §20(d) [I] | Cloud Data Processing Addendum [I] | **Classic voices only** (Standard, WaveNet, Neural2) and only after written confirmation that they are not "generative AI features". Weak African coverage (af Standard only; am not listed) [V voices page] |
| **Amazon Polly / Transcribe** | No child clause for Polly or Transcribe; **Amazon Lex** has a COPPA clause (child-directed apps must get parental consent; Lex then keeps no utterances) [V aws.amazon.com/service-terms §50.4] | AWS **may use and store AI Content** (Polly, Transcribe) to improve services unless we set an **AI services opt-out policy** in AWS Organizations [V §50.3] | Customer's job [V §1.11] | AWS GDPR DPA [I] | Usable with the opt-out; Transcribe streams ht-HT [V-doc launch-languages]. Polly has few African voices [I] |
| **Deepgram** | Account holder must be 18+; nothing on end users' age [V deepgram.com/terms §1.1, §2.6] | **May train on content by default**; per-request opt-out (`mip_opt_out`) [V §3.2–3.3; V-doc live-talk §2.1] | Silent | Yes [I] | Teen STT only, always with opt-out |
| **Speechmatics** | No clause on children or age [V speechmatics.com/terms-and-conditions] | **No training unless we opt in**; files deleted 7 days after termination [V §10.4, §9.2] | Silent | Personal-data clauses in terms §7.2 [V] | Teen STT candidate |
| **Soniox** | API terms: none found; its consumer app "does not address anyone under the age of 13" [V search summary, soniox.com policies] | **Never trains on customer content**; stores nothing unless configured [V search summary] | Silent | [I] | Teen STT for code-switch languages |
| **Cartesia** | Acceptable-use policy bans harm to minors; no age-of-user clause found [V search summary, cartesia.ai/legal/acceptable-use] | ZDR for Enterprise only [V docs.cartesia.ai/enterprise/zero-data-retention] | Silent | [I] | Not needed |

**Reading of the table.**
- **Azure is the one big cloud whose terms neither forbid nor condition child-directed use, with a
  documented no-retention path for recognition and an on-premises container.** It is the
  commercial backbone for Kids TTS where its voices pass the listening test, and for teen STT.
- **Google is now worse than it looked in `costs-and-pricing.md`:** its newest natural voices are
  likely "generative" and therefore 18+. Use only classic voices and only with written comfort.
- **No vendor has a "COPPA-ready" programme** for voice; all put notices and consent on us. That
  is fine for TTS (no child data), and is why recognition for Kids stays on the phone or on our
  own worker.

---

## 4. Open speech recognition for under-served languages, and children's voices

### 4.1 Models with commercial licences

| Model | Licence | Our languages | Accuracy (adult read speech) | Where it runs |
|---|---|---|---|---|
| **Omnilingual CTC 1B v2** (Meta) | **Apache-2.0** code and weights [V-doc omnilingual-vs-mms §0, S1–S4] | All 44, one model, no language id | Measured: sw 12.7, ha 24.2, fr 10.1, kea 16.7, ceb 14.6, tl 11.4, ca 10.1, zu 28.4, so 36.3, yo 48.6, pcm ~39, tw 44.8, jam 26.6 (2 clips), ln 15.9 WER [V-doc] | Our speech worker (CPU batch, GPU live) [V-doc speech-worker] |
| **Omnilingual CTC 300M** | Apache-2.0 [V-doc] | All | 2–9 points worse than MMS on FLEURS [V-doc] | Small enough for the phone after int8 (~300 MB) [I] |
| **MMS-1b-all** | **CC-BY-NC-4.0** [V-doc S9] | All, incl. ln adapter (11.6 WER) | Best for ln | **Never in Kids or teen mode**: the product is paid. The decided Lingala exception is "pre-commercial only" (`redesign-pass3-notes.md`, ASR base model) |
| **Whisper** (OpenAI) | **MIT code and weights** [V github.com/openai/whisper] | Covers the big languages plus af, sw, ha, yo, so, am, ln, ht, tl [I: tokenizer list]; not zu, tw, ceb, pcm, jam, kea [I] | Strong in big languages; poor in most African ones [I: paper appendix] | On device via **WhisperKit** (MIT, Core ML; large-v3 626 MB recommended on iOS) [V github argmaxinc/WhisperKit] |
| **Parakeet TDT 0.6B v3** (NVIDIA) | **CC-BY-4.0** [V hf nvidia/parakeet-tdt-0.6b-v3] | 25 European: hr, cs, da, nl, en, fi, fr, de, el, hu, it, pl, pt, ro, sk, es, sv, ru (+ others) [V] | Avg 11.97 FLEURS WER [V] | Server; on-device ports exist [I] |

### 4.2 Children's voices: the real accuracy problem

- **Recognisers are trained on adults.** Zero-shot Whisper on the MyST child corpus (grades 3–5,
  English) is about 13–14% WER; fine-tuning on MyST brings it to about 8.6–9.1% [V
  arxiv.org/abs/2309.07927 Kid-Whisper]. Fine-tuning on one child corpus can **hurt** another
  (CMU Kids worse after MyST tuning) [V arxiv.org/pdf/2406.13431, table read imperfectly]. Ages
  4–6 are harder still (higher pitch, unstable articulation) [I].
- **Child training data is scarce and licence-bound.** MyST is CC-BY-NC-SA for free use; commercial
  use needs a licence from its developers [V aclanthology.org/2024.lrec-main.1052; LDC2021S05].
  No open child corpora exist for our African and Creole languages [I].
- **We may never train on our own children's audio.** COPPA's audio exception allows use only to
  answer the request, then deletion (`okiri-kids-spec.md` §2.1). Kids audio is never a dataset.

**Mitigations (in order of impact)** [I unless marked]:
1. **Verify, don't transcribe.** Kids always knows the 1–4 expected answers. Score the audio
   against them: Apple's `contextualStrings` / custom language model on device; on our models,
   forced alignment of each expected phrase on CTC posteriors (the GOP-SF scorer in
   `pronunciation-lab/` already runs on Omnilingual [V-doc omnilingual-vs-mms §0]) and pick the best
   above a lenient threshold. A closed set of 2–4 options is far easier than open WER suggests.
2. **Lenient by design** (`okiri-kids-spec.md` §5.8): accept near misses, never show a score,
   "Great try! Listen again…" on a miss, tap answers always available.
3. **Tune thresholds per age band** on a test set recorded offline with **paid child voice talent
   under parents' written contracts**, kept outside the product, per language, before voice games
   switch on (the spec's "measured test on children's speech").
4. **Pitch and tempo augmentation / vocal-tract-length perturbation** when fine-tuning our own
   models on adult data, to move them toward child acoustics.
5. **License MyST commercially** only if English child accuracy needs it; it does not help other
   languages.

### 4.3 Our own TTS voices for languages no licensed vendor covers

Train small Matcha-TTS or VITS voices (MIT code) on **(a)** open data that allows commercial use:
BibleTTS for ln, ha, yo, tw (CC-BY-SA-4.0) [V openslr.org/129] and WAXAL TTS for ha, yo, sw,
twi, pcm (CC-BY-4.0 / CC-BY-SA-4.0) [V hf google/WaxalNLP]; then **(b)** fine-tune on 2–5 hours
of our own native voice-actor recordings with a buy-out licence covering synthesis. Characters
as input (no espeak) keep the on-device path GPL-free. ShareAlike data may impose SA on the
weights; we do not need to keep weights secret, but the lawyer should confirm [I].

---

## 5. Recommendation per language and per age band

### 5.1 The rules (both bands)

1. **No ElevenLabs audio anywhere a minor-directed experience plays it**, cached or live (owner,
   8 Dec). Kids and teen mode get their own audio set, keyed by `(source, voice, text)` like the
   main cache but in a separate bucket with its own licence tag per file.
2. **Kids TTS is pre-made only.** Lines are rendered on our server (or recorded), checked by ear by
   a native reviewer, shipped in weekly offline packs. No text from a child ever reaches a TTS.
3. **Kids STT is on the device or on our own worker, never a vendor.** On device: Apple
   (`DictationTranscriber`/`SpeechTranscriber`, on-device only) or our Omnilingual verifier. Server:
   our worker under §312.5(c)(9): audio in memory only, scored against the expected set, response
   returned, buffer zeroed; **no disk write, no log of audio or transcript, no training, no
   vendor**. The parent notice says exactly that (§312.4(d)(4)).
4. **Teen mode (13–17)** is outside COPPA but inside FERPA and state student-privacy laws via the
   school. Same TTS set as Kids where it exists; on-demand read-aloud via Azure (text only) or
   Apple; STT on device first, then Azure real-time (no data trace) or our worker. Never Deepgram
   without `mip_opt_out`, never Google generative voices, never AWS without the AI opt-out policy.
5. **Fallback when a voice is clearly below ElevenLabs:** record a native speaker for the fixed
   Kids content (rhymes, the fox's core lines, story narration). Recordings are the cleanest
   rights position and the best quality; generated audio fills the long tail (word audio,
   prompts, examples).

### 5.2 Per language

Key: **Kids STT**: `ST` SpeechTranscriber on device; `DT` DictationTranscriber on device (verify
on-device per locale); `OV` Omnilingual verifier on our worker (delete on reply), on-device 300M
after a measured pass. **Generated TTS** (long tail; the fox's core lines and rhymes are recorded
in every language): `Az` Azure neural; `Ko` Kokoro (self-hosted, optional A/B); `Own` our own
Matcha/VITS voice; `Rec` recordings only. **Teen STT**: on device first, then the listed server
route. **vs EL**: expected gap for generated audio against ElevenLabs v4 [I: to confirm by ear].

| Lang | Kids STT | Generated TTS (Kids + teen) | Teen STT | vs EL |
|---|---|---|---|---|
| en | ST | Az (Ko A/B) | ST → Azure | small |
| fr | ST | Az (Ko A/B) | ST → Azure | small |
| es | ST | Az (Ko A/B) | ST → Azure | small |
| pt-BR | ST | Az (Ko A/B) | ST → Azure | small |
| it | ST | Az (Ko A/B) | ST → Azure | small |
| de | ST | Az | ST → Azure | small |
| nl | ST | Az | ST → Azure | small |
| sv | ST | Az | ST → Azure | small |
| nb | ST | Az | ST → Azure | small |
| da | ST | Az | ST → Azure | small |
| fi | ST | Az | ST → Azure | small |
| ru | ST | Az | ST → Azure | small |
| tr | ST | Az | ST → Azure | small |
| ja | ST | Az (Ko A/B) | ST → Azure | small |
| ko | ST | Az | ST → Azure | small |
| zh | ST | Az (Ko A/B); child-role voices exist | ST → Azure | small |
| ar | ST | Az | ST → Azure | medium (MSA vs dialect) |
| ms | ST | Az | ST → Azure | medium |
| vi | ST | Az | ST → Azure | medium |
| hi | DT | Az (Ko A/B) | DT → Azure | small |
| ca | DT | Az | DT → Azure | medium (no Valencian) |
| hr | DT | Az | DT → Azure | medium |
| cs | DT | Az | DT → Azure | medium |
| el | DT | Az | DT → Azure | medium |
| hu | DT | Az | DT → Azure | medium |
| id | DT | Az | DT → Azure | medium |
| pl | DT | Az | DT → Azure | medium |
| ro | DT | Az | DT → Azure | medium |
| sk | DT | Az | DT → Azure | medium |
| gl | OV | Az (2 voices) | Azure → OV | medium |
| af | OV | Az (2 voices) | Azure → OV | medium |
| tl | OV | Az (fil) | Azure → Soniox (Taglish) | medium |
| sw | OV | Az | Azure → OV | medium |
| so | OV | Az | Azure → OV | medium–large |
| am | OV | Az (2 voices) | Azure → OV | medium–large |
| zu | OV | Az | Azure → OV | medium–large |
| ha | OV | Own (BibleTTS + WAXAL) → Rec | OV | **large** |
| ln | OV (Omni 15.9 WER; MMS not allowed) | Own (BibleTTS) → Rec | OV | **large** |
| tw | OV | Own (BibleTTS + WAXAL) → Rec | OV | **large** |
| pcm | OV | Own (WAXAL) → Rec | OV | **large** |
| ht | OV | Rec (no open data found) → Own later | OV → AWS Transcribe ht-HT (opt-out set) | **Rec only** at launch |
| kea | OV | Rec → Own later | OV | **Rec only** at launch |
| jam | OV | Rec → Own later | OV | **Rec only** at launch |
| ceb | OV | Rec → Own later | OV | **Rec only** at launch |

**Totals:** 19 languages on Apple SpeechTranscriber, 10 on DictationTranscriber (subject to an
on-device check), 15 on our verifier. Azure covers generated TTS for 36; our own voices or
recordings cover 8. Voice games in `OV` languages stay off until the child-speech test passes
(`okiri-kids-spec.md` §5.8); tap answers carry them meanwhile.

### 5.3 Cost, quality and privacy at a glance

| Item | Cost [I unless marked] | Quality vs EL | Privacy |
|---|---|---|---|
| Azure generated set (~400k chars per language) | ~$6 a language at $16/1M chars [V-doc costs §2.3]; 36 languages ≈ $220 once | A step below for expressive storytelling; fine for words and prompts | Only our text sent; TTS persists nothing [V] |
| Own voice per language (ha, ln, tw, pcm, then ht, kea, jam, ceb) | GPU training ~$50–300 a voice; rendering on CPU ≈ free [V-doc costs §2.2] | Clearly below EL until fine-tuned on our actor's recordings | All on our servers |
| Native voice actors (fox core ~300 lines, 30 rhymes, 50 stories) | ~$1,000–3,000 a language, buy-out incl. synthesis rights | Equal to or better than EL (real performance) | None (adult performers under contract) |
| Apple on-device STT | $0 | n/a | Nothing leaves the phone |
| Own verifier worker | Existing CPU/GPU worker; short clips, negligible | n/a | §312.5(c)(9), delete on reply |
| Azure real-time STT (teen only) | ~$1/hour [V-doc costs] | Good in its languages | "No data trace" [V] |

---

## 6. Voice consistency: the fox and recurring characters across 44 languages

**The problem.** ElevenLabs gave adults one voice per character across languages; that tool is
off the table for minors. Azure's cross-lingual custom voice is gated (Limited Access, Microsoft-
managed customers only, approval per use case) and its cross-lingual training option was listed
to retire on 25 August 2026 [V search summary of learn.microsoft.com custom-neural-voice and
limited-access pages]. So consistency must come from our own production, not a vendor feature.

**Recommended approach** [I unless marked]:
1. **One character bible for the fox's voice.** Age-neutral, bright, warm, a little mischievous;
   pitch range, tempo, laugh, how it says the child's praise words; reference clips from a **lead
   actor**. Every language's actor is cast against these clips and directed by the same person
   (remote sessions). The fox is performed by **adult** actors: a young-sounding character voice,
   never a real child's voice, which also keeps clear of ElevenLabs-style likeness rules and of
   any child-voice data.
2. **A language-free sound kit, recorded once by the lead actor:** giggle, "ooh!", gasp, hum,
   yawn, sleepy sigh, snore, cheer. These carry most of the character and play identically in
   all 44 languages. The blue bird and other animal friends speak only in such sounds.
3. **Optional timbre unification:** pass each language's recorded fox lines through a
   speech-to-speech voice converter toward the lead actor's timbre, keeping the native prosody.
   OpenVoice is MIT and does cross-lingual tone-colour cloning [V github myshell-ai/OpenVoice];
   a converter we train ourselves is the cleaner long-term path. Needs every actor's written
   consent to conversion and to synthesis from their voice. Ship it only where native listeners
   rate it as natural; otherwise keep the native actor's own voice (a consistent *character* matters
   more to a 5-year-old than an identical timbre).
4. **Generated lines in the fox's voice:** fine-tune our own per-language voice (Matcha/VITS, §4.3)
   on that language's fox recordings, so new prompts and word praise sound like the fox. Until a
   language's fox model passes review, new fox lines are recorded in the next session batch.
   **Azure voices never speak as the fox**; they are the neutral narrator and word voice.
5. **Recurring characters** (each world's friends) follow the same pattern: a bible entry, native
   actors, and a short sound kit; the narrator stays one Azure voice per language for continuity.
6. **Lip sync in every language:** the Rive/Lottie rig's mouth shapes come from forced alignment
   of the audio with Omnilingual (character-level timestamps, any language) [V-doc
   omnilingual-vs-mms: boundaries within 20 ms of MMS], computed at pack-build time.
7. **Rights:** buy-out contracts covering recording, voice conversion, synthesis models trained on
   the voice, all territories, kids and adult products, social videos (`marketing/` reuses fox
   audio), with the right to withdraw consent for *new* synthesis.

---

## 7. Build packages (after launch; the owner starts each) and owner decisions

### 7.1 Packages

| # | Package | What | Depends on | Size [I] |
|---|---|---|---|---|
| KV-1 | **Apple on-device recogniser survey** | On iOS 26.x devices (incl. an older iPad): read `SpeechTranscriber`/`DictationTranscriber` `supportedLocales`, confirm on-device for the 29 `ST`/`DT` languages, time latency, test closed-set matching with `contextualStrings` | Kids K3 shell | S |
| KV-2 | **Kids verifier** | Expected-phrase scoring: Apple path + Omnilingual GOP path on the worker with in-memory, no-log, delete-on-reply handling; a "no audio persisted" test in CI | KV-1, speech worker | M |
| KV-3 | **Child-speech test sets** | Paid child voice talent with parents' contracts, 100 utterances × age band × language, starting with the first Kids languages; thresholds per band | Lawyer OK on recording minors for testing | M per language |
| KV-4 | **On-device Omnilingual 300M spike** | int8 Core ML/ONNX export, size, RAM, speed on target devices; closed-set accuracy vs the server 1B | KV-2 | M |
| KV-5 | **Kids audio pipeline** | Separate bucket and licence tag per file; Azure renderer; native-review queue; weekly pack builder with lip-sync timings | Azure account, DPA | M |
| KV-6 | **Fox voice production** | Character bible, lead actor, sound kit, casting and recording per language (first-wave languages first), contracts | Owner picks fox name (D8) | L, rolling |
| KV-7 | **Own voices for ha, ln, tw, pcm** | Matcha/VITS on BibleTTS + WAXAL, then fine-tune on our actors; character input, no espeak | KV-6 recordings | M each |
| KV-8 | **Own voices for ht, kea, jam, ceb** | Same, from our recordings only (~5 h each) | KV-6 | M each |
| KV-9 | **Teen mode speech routing** | Router: Apple → Azure real-time → worker; Azure read-aloud; Soniox for tl; audit that no ElevenLabs file is reachable from a teen-mode session | School schema | S–M |
| KV-10 | **Voice conversion spike** (optional) | Timbre unification on 3 languages; native listening panel | KV-6 | S |

### 7.2 Owner decisions

- **V1. Recorded fox in every language** (recommended) vs generated-only where Azure is good.
  Recording costs roughly $1–3k a language [I] but gives the Kids product its best voice.
- **V2. Azure as the commercial voice for minors** (recommended), with a DPA and a written
  question to Microsoft confirming nothing in the Product Terms restricts child-directed use.
- **V3. Google:** drop it for minors, or ask Google in writing whether classic Cloud TTS voices
  fall outside §20(d). Recommended: drop.
- **V4. Kids voice games in `OV` languages** only after KV-3 passes; tap answers meanwhile
  (recommended), or launch them unscored as "practice".
- **V5. ShareAlike training data** (BibleTTS, part of WAXAL) for our own voices: accept the SA
  question after the lawyer looks, or record our own base data instead (slower, ~$5–10k a
  language [I]).
- **V6. Main Okiri app (13+) and ElevenLabs:** its terms prohibit apps "directed at" under-18s;
  general-audience Okiri is not directed at them, but school teen mode is. Confirm with the
  lawyer that keeping ElevenLabs in consumer Okiri for 13–17 users is acceptable; this plan
  covers only teen mode and Kids.
- **V7. Lawyer questions** (add to `okiri-kids-spec.md` §7.3): does our own worker satisfy
  §312.5(c)(9) as designed; may we record paid child talent for test sets; does SA data bind model
  weights; voice-actor buy-out terms.

---

## 8. Risks

| # | Risk | Mitigation |
|---|---|---|
| KR1 | **Child speech recognition is poor**, worst for ages 4–6 and the 15 `OV` languages (Omni WER on adults is already 25–50% for yo, tw, so, pcm) | Closed-set verification, leniency, tap fallback, per-language gate (KV-3); never a score shown |
| KR2 | **Apple's locale lists change** between iOS builds; on-device support differs by device; old iPads may lack SpeechTranscriber | Runtime checks (`isAvailable`, `supportedLocales`), DictationTranscriber fallback, then our verifier |
| KR3 | **Quality gap in 8 languages** (ha, ln, tw, pcm, ht, kea, jam, ceb): generated audio clearly below ElevenLabs | Recorded fixed content at launch; own voices only where native reviewers pass them |
| KR4 | **Vendor terms change** (Google added an 18+ clause for generative features; Azure could too) | Licence tag per audio file; a quarterly terms check; recordings and own voices as the fallback for every language |
| KR5 | **GPL leaks into the app** (espeak-ng via Kokoro/Piper on device) | No espeak in the iOS binary; phonemise on the server or use character-input models; licence scan in CI |
| KR6 | **Own worker mishandles audio** (a log line or crash dump with a child's audio breaks the COPPA exception) | Memory-only processing, logging denylist, no request bodies in traces, CI test, annual review |
| KR7 | **Voice consistency** across 44 actors drifts from the character | Character bible, one director, shared sound kit, optional conversion (§6) |
| KR8 | **Voice-actor rights** too narrow (no synthesis, no social reuse) | Buy-out template reviewed by the lawyer before the first session (V7) |
| KR9 | **ShareAlike data** obliges us to share fine-tuned weights | Acceptable in principle; lawyer check; own base recordings as plan B (V5) |
| KR10 | **Teen mode reaches ElevenLabs audio by accident** (shared cache, deep links into main-app content) | Separate bucket and a router audit (KV-9) |

---

## 9. Sources (read 8 December 2026 unless marked [V-doc])

**Apple:** https://developer.apple.com/documentation/speech/speechtranscriber (supportedLocales,
isAvailable, AssetInventory); https://developer.apple.com/documentation/speech/dictationtranscriber
(same models as on-device dictation, no network-only locales, contextual strings);
https://developer.apple.com/documentation/speech/sfspeechrecognitionrequest/requiresondevicerecognition;
https://developer.apple.com/documentation/avfaudio/avspeechsynthesisvoice;
https://www.apple.com/ios/feature-availability/ (dictation, on-device dictation, VoiceOver, Personal
Voice languages); https://antongubarenko.substack.com/p/ios-26-speechanalyzer-guide (locale
printout, beta-era snapshot); https://blog.addpipe.com/apple-speechanalyzer-api (speed vs Whisper,
secondary); developer.apple.com/forums threads 758460, 748464 (voice downloads), 802969 (Simulator),
795924 (latency report).

**Open TTS:** https://huggingface.co/hexgrad/Kokoro-82M (+ discussions/50 on espeak-ng fallback);
https://huggingface.co/kamilobad/Kokoro-82M-CoreML-INT8 and https://huggingface.co/mlboydaisuke/Kokoro-82M-CoreML
(sizes, via search); https://github.com/OHF-Voice/piper1-gpl/blob/main/docs/VOICES.md;
https://github.com/myshell-ai/MeloTTS; https://github.com/yl4579/StyleTTS2;
https://huggingface.co/ResembleAI/chatterbox; https://huggingface.co/canopylabs/orpheus-3b-0.1-ft;
https://huggingface.co/sesame/csm-1b; https://github.com/shivammehta25/Matcha-TTS;
https://huggingface.co/parler-tts/parler-tts-mini-multilingual-v1.1;
https://huggingface.co/kyutai/tts-1.6b-en_fr; https://huggingface.co/Supertone/supertonic-2;
https://huggingface.co/coqui/XTTS-v2; https://huggingface.co/facebook/mms-tts;
https://github.com/myshell-ai/OpenVoice; F5-TTS and Fish Speech [V-doc costs-and-pricing §2.1].

**Data:** https://www.openslr.org/129 (BibleTTS, CC-BY-SA-4.0); https://huggingface.co/datasets/google/WaxalNLP
(TTS and ASR subsets, licences per provider).

**Cloud terms:** https://learn.microsoft.com/en-us/legal/ai-code-of-conduct;
https://learn.microsoft.com/en-us/legal/cognitive-services/speech-service/speech-to-text/data-privacy-security;
https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support?tabs=tts;
https://learn.microsoft.com/en-us/azure/ai-services/speech-service/custom-neural-voice and
…/text-to-speech/limited-access (via search); https://cloud.google.com/terms;
https://cloud.google.com/terms/service-terms (§20(d)); https://cloud.google.com/terms/services
(Generative AI Services definition); https://docs.cloud.google.com/speech-to-text/docs/data-logging-terms;
https://docs.cloud.google.com/text-to-speech/docs/voices; https://aws.amazon.com/service-terms/
(§1.11, §50.3, §50.4); https://deepgram.com/terms; https://www.speechmatics.com/terms-and-conditions;
soniox.com/policies (via search); https://cartesia.ai/legal/acceptable-use and
https://docs.cartesia.ai/enterprise/zero-data-retention (via search). ElevenLabs terms [V-doc
okiri-kids-spec §3.3].

**ASR and child speech:** https://github.com/openai/whisper; https://github.com/argmaxinc/WhisperKit;
https://huggingface.co/nvidia/parakeet-tdt-0.6b-v3; https://arxiv.org/abs/2309.07927 (Kid-Whisper);
https://arxiv.org/pdf/2406.13431; https://aclanthology.org/2024.lrec-main.1052 and
https://catalog.ldc.upenn.edu/LDC2021S05 (MyST licence); Omnilingual and MMS [V-doc
omnilingual-vs-mms §10].
