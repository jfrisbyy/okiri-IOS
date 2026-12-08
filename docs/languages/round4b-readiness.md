# Round 4b readiness: isiZulu, Kikongo and Fula

**For the owner, 8 December 2026.** It answers how well Okiri could serve these three languages at
**full launch level** (no beta label, content as immersive as French), and what can be found
online to close each gap. Documents only; nothing was committed and no code changed.

**Where the detail is:**
- briefs: [`zu.md`](zu.md), [`kg.md`](kg.md), [`ff.md`](ff.md);
- concept maps: [`../curriculum/zu.md`](../curriculum/zu.md) (197 concepts),
  [`../curriculum/kg.md`](../curriculum/kg.md) (177), [`../curriculum/ff.md`](../curriculum/ff.md) (207).
  All three pass `validate.py`;
- measurements (method, intervals, scripts): `ios/tools/language-readiness/round4b/RESULTS.md`.

**Tags:**
- [M] measured today on this machine;
- [V] read today on a vendor or dataset page;
- [V-doc] from another Okiri doc;
- [I] judgement or unverified.

Every measured cell has 40 sentences or 40 utterances, so differences under about 3 chrF++ points
or 5 WER points are noise.

**Owner constraints applied:**
- no native or volunteer reviewer panel;
- no AI likeness of real people;
- only commercially usable licences, or the item is flagged ⚑.

---

## The short answer

- **isiZulu: launch with listed work.** It is the best-served of the three. Measured text
  quality, an Apache-2.0 recogniser and two commercial voice vendors are all there today. It
  needs about 55–80 engineering days. A paid linguist one-off is strongly recommended: without
  it, the quality of generated isiZulu is unknown.
- **Kikongo: hold.** Text works if Okiri teaches **Kituba (Kikongo ya Leta)** and names that
  variety in every prompt. There is no speech recognition anywhere and no test set to measure
  one, and the only voice is an untested Gemini listing. It needs a speech-data purchase, a
  proven voice and a linguist, then about 90–130 days. Build it after Lingala.
- **Fula: hold.** It has the weakest measured text and speech of any language Okiri has
  measured. Every public benchmark is Nigerian Fulfulde, while the vendor voice and the brief's
  recommended variety are Pulaar. With a paid linguist (12–15 days) and an own caption model,
  Pulaar is feasible in about 95–140 days.

## Comparison

| Language | Speakers and demand | Script | ASR (measured) | TTS | LLM / MT (measured chrF++, English→) | Content | Verdict |
|---|---|---|---|---|---|---|---|
| **isiZulu** (`zu`) | About 12M first-language speakers and many more second-language speakers in South Africa; Duolingo course with about 720,600 learners [V-doc] | Latin, no diacritics; words written joined up; clicks c/q/x | **Omnilingual 1B 28.4% WER / 5.5% CER** (MMS 33.3 / 6.7) on FLEURS read speech. Click letters kept only 50–92% of the time [M]. Real clips, YouTube captions and vendors were **not** measured. Vendors listing Zulu: Deepgram, Azure, AWS, Google, Scribe [V] | ElevenLabs v4 / v4 Turbo; Azure (2 voices). Not v3 or Flash; no Google or Gemini; no open commercial voice data [V] | **52.5 and 55.5** on two samples (NLLB-600M 49.2 / 52.6) [M] | **Good:** YouTube auto-captions exist; SABC news, Isolezwe, maskandi and amapiano, comedy channels with over 1M subscribers [V] | **Launch with listed work** |
| **Kikongo** (`kg`, taught as Kituba `ktu`) | Kituba: over 10M speakers (APiCS). Kongo languages: 6.0M first-language. Diaspora mostly in Belgium, France and Portugal, size unclear; 179 speakers in the US [V, V-doc] | Latin, plain | **Not measured:** no test set that allows evaluation exists, and no model or vendor checked (MMS, Omnilingual, Scribe, Azure, Google, AWS, Deepgram) supports Kongo or Kituba [V/M] | Only Gemini API TTS lists "Kongo" (variety and quality untested). None on ElevenLabs, Azure, Google Cloud or MMS [V] | **47.6** when asked for Kituba (NLLB 44.9); **28.7** when the model chose Kongo-proper forms itself [M] | **Thin video** (median first-page views of 119 to a few thousand); Radio Okapi and RTNC Kituba news is audio and needs permission; music is the strongest category [M/V] | **Hold** |
| **Fula** (`ff`, Pulaar recommended) | About 37M speakers in total; Pular 9.8M, Pulaar 6.3M. No Duolingo course; 19,450 US home speakers [V-doc, V] | Latin with ɓ ɗ ƴ ŋ ñ (ADLaM also used for Pular) | Nigerian Fulfulde only. **MMS 46.4% WER**, Omnilingual 53.3% on FLEURS; 56–59% on WAXAL spontaneous speech [M]. MMS almost never writes ɓ/ɗ; Omnilingual keeps them 62–78% of the time on WAXAL. **Pulaar not measured** (no test set) | ElevenLabs v4 "Fula (Pulaar)" with no library voices, so voices must be designed. Gemini API "Nigerian Fulfulde". MMS-TTS `ful` is non-commercial ⚑ [V] | **23.1** when asked for Nigerian Fulfulde, **19.1** unprompted (NLLB 19.0 / 15.6) [M]. No Pulaar benchmark | **Good drama and film** (Marodi TV Pulaar 543K subscribers, Guinean films); news and podcasts thin; no YouTube auto-captions [V/M] | **Hold** |

---

## isiZulu

**Most valuable resources found:**
1. **Omnilingual ASR 1B** (Apache-2.0 ✓). It is the best open recogniser measured here
   (28.4% WER, significantly better than MMS). Base for captions and for an own pronunciation
   scorer.
2. **South African Next Voices.** About 500 h of isiZulu, the largest set for fine-tuning a
   recogniser. CC BY 4.0 ✓ for recognition only; speech synthesis is prohibited ⚑; gated.
   Another fine-tuning source is **NCHLT isiZulu** (about 56 h; CC BY 3.0 per a secondary
   listing; confirm on SADiLaR ⚑).
3. **isiZulu second-language learner corpus** (Indiana University, 2024; CC BY-SA 4.0 ⚑, for
   evaluation only). It holds 9,639 learner recordings with teacher-marked pronunciation errors:
   the test set for the learner recogniser and the pronunciation scorer.
4. **Commercial routes:**
   - YouTube auto-captions;
   - Deepgram Nova-3 `zu` (a live, learner-speech route);
   - Azure STT and two Azure voices;
   - ElevenLabs v4 voices;
   - Lelapa Vulavula, a South African vendor, as a second opinion for recognition and
     translation.

   All are paid APIs ✓. None offers pronunciation assessment.
5. **ZulMorph**, a word analyser that can split the joined-up spelling for taps and frequency
   counts. Apache-2.0 on PyPI, but one record lists a non-commercial Xerox dependency ⚑, so
   check it.

**Remaining risks:**
- **Generated isiZulu has no human check.** 52–56 chrF++ is good, but chrF++ does not see
  concord drift or unnatural register.
- **Caption accuracy on real clips is unmeasured.** That needs a human reference.
- **Clicks are recognised worse than other letters**, so per-click scoring is not yet supported.
- **Voices are thin.** Only ElevenLabs v4 and two Azure voices, and no low-latency ElevenLabs
  model.
- **No frequency list.** There are no subtitles to build one from, so it has to come from
  captions and radio.
- **Sensitive topics:** the royal succession, KwaZulu-Natal politics and xenophobia.

**Recommendation: launch with the listed work** (about 55–80 days; brief §8). Approve the
linguist one-off first.

## Kikongo

**Most valuable resources found:**
1. **Labari Voice Kituba speech dataset (DR Congo).** Commercial licence including AI use;
   price on request ✓ (contract). It is the only route to a labelled test set and fine-tuning
   data.
2. **Kituba-TTS dataset** (Mozilla Data Collective): 5.83 h from one speaker, Congo-Brazzaville
   variety. Licence NOODL-1.0 ⚑: commercial and AI use need the owner's permission. It could
   give a voice and some recogniser data if licensed.
3. **Omnilingual ASR 1B** (Apache-2.0 ✓). It has no Kituba code, but Lingala and Vili are in its
   training data, which makes it the base for an own fine-tune.
4. **Gemini API TTS "Kongo"** (paid API ✓). It is the only voice candidate. It is probably
   Kituba [I], but no one has listened to it yet.
5. **Grammar and text:**
   - APiCS Kikongo-Kituba, 181 glossed examples (CC BY 4.0 per its dataset [I], check);
   - Google Cloud Translation `ktu`, paid ✓, as a cross-check.

   Also **Radio Okapi and RTNC** bulletins as news audio (broadcaster rights ⚑; permission
   needed), and the Microsoft-funded **Bantu Language Initiative**, which is building open
   Kituba speech data (licence not yet stated ⚑).

**Remaining risks:**
- **No speech.** Without bought or commissioned speech data there are no captions, no live
  speaking and no pronunciation feedback.
- **Voice unknown.**
- **The variety decides the quality.** An unprompted model writes Kongo-proper forms (28.7
  chrF++), and Kongo-proper quality is completely unmeasured.
- **Web text is 94% Jehovah's Witness pages.** That text cannot be reused, and it skews
  vocabulary and register.
- **Borrowing and leakage.** The model borrows French freely, and Lingala may leak in. Neither
  is checked without a human.
- **Thin native video.**
- **Angolan learners may feel excluded.** Angolan and Kisikongo heritage learners are not taught
  their own variety, and the Angolan app Kukubela already serves them.
- **Radio Okapi may shrink.** It is the main spoken-news source and depends on the UN mission,
  which is winding down.

**Recommendation: hold.** Ask Labari for a quote now, and test the Gemini voice on 20
sentences. Revisit after Lingala ships, reusing its call loop and Radio Okapi intake.

## Fula

**Most valuable resources found:**
1. **Pulaar fine-tune of Omnilingual** (`guizme/pulaar-asr-omniasr-ctc-1b`, Apache-2.0 ✓).
   Its author reports CER 6.3 / WER 28.1 on read Pulaar, but WER 76.8 on spontaneous radio
   speech [V, not measured here]. It is the best starting point for Pulaar captions.
2. **Kallaama** (OpenSLR): 32 h of spontaneous Pulaar, CC BY 4.0 ✓. The main fine-tuning data
   for real speech.
3. **WAXAL** (Google): `ful_asr` has 19,132 labelled training clips, but they are Eastern
   Fulfulde. It also has TTS recordings in `ful` and `fuf`. Everything is CC BY-SA 4.0 ⚑, and
   the share-alike terms for a trained model need a licence check. The TTS provenance is also
   disputed: the card names a Nigerian provider for `ful`, while the brief's text sample reads
   as Senegalese Pulaar.
4. **ElevenLabs v4 "Fula (Pulaar)"** (paid ✓). It is the only commercial voice; there are no
   library voices, so 3–4 voices must be designed. Google `chirp_2` and Azure LLM Speech list
   `ff-SN` for batch recognition ✓, but which variety they learned is unknown.
5. **Omnilingual corpus** (CC BY 4.0 ✓): 4–15 h each for eight Fula varieties, including
   Pulaar and Pular.

**Remaining risks:**
- **Generated text is weak.** It scores 19–23 chrF++, mixes varieties when the variety is not
  named, and the web has almost no Fula text.
- **No captions anywhere for Pulaar**, and the best open model collapses on spontaneous speech.
- **Benchmark and vendor varieties do not match.** The benchmarks are Nigerian, the voice is
  Pulaar, and Google and Azure are "Senegal" of unknown variety.
- **Neither open recogniser can score pronunciation.** MMS drops the hooked letters, and
  Omnilingual makes more word errors.
- **No word analyser** exists for any Fula variety.
- **Sensitive topics:** herder–farmer conflict, Mauritania 1989, inherited status groups, and
  pride in each variety.

**Recommendation: hold.** Choose the variety first. If Pulaar, approve the linguist and the own
caption model, then build (about 95–140 days; brief §8). Without the linguist, a full launch is
not feasible to the owner's standard.

---

## Owner decisions

1. **Paid professional linguist, one-off per language** (a fixed scope, not a panel; costs
   [I], get quotes). This is the cheapest compliant way to get any human check of text quality,
   voices and caption accuracy:
   - isiZulu: 6–8 days, about $1,500–3,500. Recommended. Without it, isiZulu can launch, but
     with unmeasured text quality.
   - Kikongo: 8–10 days, about $1,500–3,000. Required before launch.
   - Fula: 12–15 days, about $2,500–5,000. Required before launch.
2. **Varieties:**
   - Kikongo: teach **Kituba (Kikongo ya Leta)**, accept Congo-Brazzaville forms, recognise the
     Kongo languages only. Name it "Kikongo (Kikongo ya Leta)" and tag resources `ktu`.
   - Fula: **Pulaar** (recommended by the brief: matches the only voice, the best open
     recogniser and the strongest drama channels, but has no benchmark at all), or Nigerian
     Fulfulde (matches every benchmark and Gemini's voice, but not ElevenLabs' voice or the
     West African diaspora [I]).
3. **Kikongo speech data** (required before any recognition work). Choose one or more:
   - a Labari quote;
   - a licence for the Kituba-TTS dataset;
   - Radio Okapi archive permission plus 30–50 h of paid transcription (about $2,000–5,000).

   Until then, Kikongo could only be "listen and read".
4. **Voices:**
   - isiZulu: Azure or ElevenLabs v4. Listen to both before choosing.
   - Kikongo: test Gemini "Kongo". If it fails, record a paid voice actor under a commercial
     release (about $1,500–4,000).
   - Optional for isiZulu and Pulaar: one commissioned performer each (about $500–1,500).

   No AI likeness of real people in any of these.
5. **Share-alike data:**
   - isiZulu: the learner corpus and Belebele, for evaluation only;
   - Fula: whether to train on WAXAL (`ful_asr`, `ful_tts`, `fuf_tts`) after a licence check.
6. **FE-21 recognition-only exemption** for these grammar concepts:
   - zu: `izibongo-and-poetic-language`, `archaic-and-literary-forms-zu`;
   - kg: `kongo-forms-recognition`, `church-register-recognition`;
   - ff: `pular-verb-forms-recognition`, `eastern-fulfulde-recognition`, `verse-and-epic-forms`,
     `central-fulfulde-recognition`.
7. **Licensing and partnership letters:**
   - SADiLaR (commercial licence for the Lwazi TTS data);
   - the authors of `uctnlp/omniASR-CTC-300m-v2-Zulu` and of the Stellenbosch code-switching
     corpus;
   - Radio Okapi / Fondation Hirondelle and RTNC;
   - the Congolese radio-corpus authors;
   - the Bantu Language Initiative;
   - ARPRIM;
   - the Pulaar fine-tune's author;
   - AIMS Senegal;
   - Labari.
8. **Sequencing:** isiZulu first; Kikongo after Lingala; Fula after the variety decision and
   the linguist booking.
9. **An ElevenLabs Agents test with `ff`.** This is an account change that no one has made yet.

## How strong the evidence is

- **Measured:**
  - LLM and NLLB translation into each language (FLORES, 40 sentences, two samples where it
    mattered);
  - open-model recognition for isiZulu (FLEURS) and Nigerian Fulfulde (FLEURS, WAXAL).
- **Not measured:**
  - any vendor's recognition;
  - YouTube caption accuracy;
  - learner speech;
  - any voice's quality (nothing was listened to);
  - ElevenLabs Agents;
  - translation out of the three languages;
  - Kongo proper, Pulaar and Pular on anything.
- **Discovered today:**
  - FLORES `kon_Latn` is Kituba: FLORES+ now labels it `ktu_Latn`.
  - FLEURS `ff_sn` is the Nigerian Fulfulde FLORES text read aloud, despite its Senegal code.
  - Earlier Okiri numbers labelled "Kongo" and "Fula (Senegal)" therefore describe Kituba and
    Nigerian Fulfulde. These docs still say otherwise: `docs/african-languages.md` (the Kongo
    and Fula rows), and the earlier "Fula: MMS 46.4% WER" figure.
- **Model names conflict.** The Gemini TTS model names on the AI Studio page were read
  differently by two agents today (3.8 Flash and Flash-Lite TTS, against 3.1 Flash TTS Preview
  and 2.5 Pro Preview TTS). Recheck the names before building on them.
- **Search summaries only:** several vendor claims rest on search summaries rather than vendor
  documentation:
  - Lelapa's isiZulu TTS;
  - Spitch's language list;
  - Intron's Zulu and Fulani recognition.
