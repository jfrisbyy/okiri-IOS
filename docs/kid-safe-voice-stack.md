# Kid-safe voice stack: text-to-speech and speech recognition for under-18s

**Status:** research for owner review, 8 December 2026. Documents only; nothing is built.
**Answers:** the owner's 8 December night decision (`redesign-pass3-notes.md`, "kid-safe voices"):
Okiri Kids (4–12, Apple Kids Category, COPPA) and school teen mode (13–17) use a voice and a
recogniser whose terms allow minors, ideally on the device, because ElevenLabs' terms prohibit
apps "directed at individuals under 18" without its written approval and the owner will not rely
on that (`okiri-kids-spec.md` §3.3).

**Evidence tags:** [V] read on a primary page this session (URL in §9); [V-doc] verified in an
earlier Okiri doc (named); [I] inferred or estimated. Not legal advice.

_(Sections are being written; see below.)_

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
  WER per language and none on child speech [I]. One forum report shows 14 s latency on a
  misconfigured setup [V forums 795924]: measure on target devices (Kids runs on old iPads).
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

