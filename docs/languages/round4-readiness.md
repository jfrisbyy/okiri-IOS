# Round 4 readiness: Amharic, Yoruba, Tigrinya, Hausa and Oromo

**For the owner, 8 December 2026.** Documents only; nothing was committed and no code changed.

**The question.** How well could Okiri serve these five languages at **full launch level** (no
beta label, as immersive as French or Spanish), and what is available online to close each gap?
Your constraints were applied throughout: no native or volunteer reviewer panel, no AI likeness of
real people, and commercial licences only (or flagged).

**Where the detail is.**
- One brief per language: [`am.md`](am.md), [`yo.md`](yo.md), [`ti.md`](ti.md), [`ha.md`](ha.md),
  [`om.md`](om.md).
- One A1–C2 concept map per language in `../curriculum/`. All five pass `validate.py`.
- The measurements: `ios/tools/language-readiness/round4/RESULTS.md`.

**How the numbers were made.**
- **Speech recognition (ASR):** two open models (Meta's Omnilingual, which may be used
  commercially, and MMS, which may not) on 36–40 recordings per language. Hausa, Yoruba,
  Amharic and Oromo used FLEURS read speech. Tigrinya, which has no FLEURS set, used WAXAL
  spontaneous speech and 17 Common Voice clips.
- **Writing:** Okiri's writer model translated 40 FLORES-200 sentences from
  English. They were scored with chrF++ against the reference and against the open NLLB-600M
  translator.
- **Voices (TTS):** checked for availability on vendor pages. No audio was generated.
- **Validation:** the validator re-computed every ASR error rate from the raw outputs and got
  the same figures.

Tags: [M] measured, [V] read today at a cited source, [V-doc] from another Okiri doc, [I] inferred.

---

## At a glance

WER is the word error rate, the share of words the recogniser gets wrong; lower is better.
chrF++ is a 0–100 overlap score against a human translation; higher is better. chrF++ cannot be
compared across languages.

| Language | Speakers and demand | Script | ASR, measured (best open model) | TTS (commercial) | Writing, measured chrF++ (NLLB-600M) | Content | Verdict |
|---|---|---|---|---|---|---|---|
| **Hausa** (`ha`) | About 58M first-language and 36M second-language speakers [V, secondary]. Demand is mostly second-language and professional learners in Nigeria and the Sahel | Latin (Boko) with hooked letters ɓ ɗ ƙ ƴ; tone and vowel length not written | **24.2% WER** (Omnilingual; MMS 24.7%) [M] | ElevenLabs v4 and v3, Gemini Flash TTS, Spitch [I] | **50.9** (48.0), the best of the five [M] | Large: Saira Movies 2.25M subscribers, Bakori TV 1.45M, AREWA24, BBC Hausa. Learner and comedy content is thin | **Launch with listed work** |
| **Amharic** (`am`) | About 35M first-language and 25M second-language speakers [V, secondary]. Large US diaspora; no Duolingo course | Ethiopic (fidel), about 288 letters; doubled consonants not written | **28.4% WER** (MMS); Omnilingual **22.9%** after re-joining word pieces [M] | Azure (2 voices), ElevenLabs v4, Gemini Flash TTS | **38.9** (37.8), a tie [M] | Large: EBS 3.76M subscribers, EBC 2.22M, Nahom Records 3.16M. 0 of 140 sampled clips had captions | **Launch with listed work** |
| **Yoruba** (`yo`) | About 48M first-language speakers [V, secondary]; 166,000 US home speakers; no Duolingo course | Latin with tone marks and under-dots | **48.6% WER** (Omnilingual; MMS 53.8%). Tone marks survive [M] | **ElevenLabs v3 only**, Spitch [I]. No Azure, Google or Gemini voice | **35.5** (24.2). 89% of words carry exactly the reference's tone marks [M] | Large: film channels 1.3–2.7M subscribers, Taaooma, Mr Macaroni. No YouTube auto-captions | **Launch with listed work**, gated on tone and voice checks |
| **Oromo** (`om`) | About 45.5M first-language speakers [V, secondary]; about 20,000 US home speakers; no Duolingo course | Latin (Qubee) | **64.7% WER** (MMS; Omnilingual 69.4%) [M] | **None from big vendors** [M]. Addis AI only (terms unread) | **40.5** (29.1) [M] | Large, music especially (2–13M views): OBN 1.11M subscribers, OMN 1M. 1 of 90 sampled clips had captions | **Hold** |
| **Tigrinya** (`ti`) | About 10M speakers [V, secondary]; refugee and heritage diaspora in Europe | Ethiopic (fidel); Eritrean and Tigray spelling habits differ | **52.0% WER** on spontaneous speech, 60.7% on read clips. **2 of 17 clips came out in Arabic script** [M] | **Gemini Flash TTS only** [M]. Addis AI voices announced | **24.5** (20.9), the weakest [M] | Large: Eri-TV 729K subscribers, Tigrai TV 585K, music with 2–42M views. 0 of about 250 sampled clips had captions | **Hold** |

**How to read the ASR column** (bands from `language-expansion.md`):
- WER at or below 20% is good. Hausa and Amharic are close to that.
- 20–50% is usable only with a correction pass. Yoruba is there.
- Above 50% is not usable as it stands. Tigrinya and Oromo are there.

These are read or elicited recordings. Real feed clips (news, music, film) will be worse [I].
Commercial recognisers (Google Chirp, ElevenLabs Scribe, Azure, Deepgram, Addis AI) were **not
measured**, because no API key was available. They may do better.

**How to read the writing column:**
- Okiri's writer ties or beats the open translator in every language.
- Google Translate was not measured.
- The FLORES test set has been public since 2022, so the scores may be flattered.
- chrF++ says nothing about whether the text sounds natural. **No number here shows that the
  generated text is good enough to teach from.** Only a person who knows the language can.

---

## Hausa: launch with listed work

**Most valuable resources found:**
1. **Omnilingual ASR** `hau_Latn` (Apache-2.0, 836 training hours). It is already at 24% WER on
   read speech and is the base for Okiri's own recogniser and pronunciation scorer.
2. **African Voices Hausa** (509.5 h, 505 speakers, CC BY 4.0, gated). Its access terms forbid
   voice cloning and TTS use, so it needs a legal read before fine-tuning.
3. **A hook-restoration dataset** (CC BY 4.0) and an M2M100 model (MIT). They put the dropped
   hooked letters back at about 1.3% character error.
4. **Voices:** ElevenLabs v4 and v3 designed voices (no clones) and Gemini Flash TTS
   (commercial API).
5. **Common Voice Hausa** (CC0, 4.4 h validated) and **Wiktionary** (CC BY-SA, so share-alike
   is flagged). Wiktionary has 2,050 tone- and length-marked entries, but they cover only 236 of
   the 1,000 most frequent word forms.

**Remaining risks:**
- **Tone and vowel length.** They are not written, the full marked dictionaries are under
  copyright, and voices have to guess them. No automatic check can catch tone errors.
- **Hooked letters.** They are dropped in real text: 56.5% of hooked-word tokens in FLEURS also
  appear without the hook [M]. Both recognisers drop some.
- **Unmeasured accuracy:** captions on real Kannywood and radio clips, and the voices' tone.
- **Sensitive topics:** insecurity, the 2027 elections, partisan praise singing, Niger's junta and
  religion.

**Recommendation: launch with the listed work.** About 75–110 working days, covering the hook
normaliser and restorer, a caption bake-off and fine-tune, designed voices, the writing pipeline,
the pronunciation scorer and content.
- **A paid linguist (8–12 days) is recommended but not a blocker.** Without one, tone is taught
  by ear only, and nobody knows how well the voices get tone right.
- **Hausa is the best first language of the five.**

## Amharic: launch with listed work

**Most valuable resources found:**
1. **Omnilingual ASR** `amh_Ethi` (Apache-2.0). Its character accuracy is the best measured
   (space-free character error 5.5%). A 7-rule re-join of split prefixes and suffixes brings its
   WER from 49.0% to 22.9% [M].
2. **Open speech data that allows commercial use:** the Leyu dialect sets (CC BY 4.0; Addis
   Ababa 123.7 h, Gojjam 95.8 h and three more), the BDU set (CC BY 4.0) and ALFFA (MIT).
3. **Two gemination word lists** (CC BY 4.0) plus the **HornMorpho** analyser (GPL-3.0, server
   only). Together they supply the doubled consonants the script does not show.
4. **Voices:** Azure Mekdes and Ameha, ElevenLabs v4, Gemini Flash TTS (Cloud Gemini-TTS `am-ET`
   is in preview).
5. **Horn-ASR** (CC BY-SA, evaluation only): 1,000 real conversational utterances from 524
   speakers, the right test set for a caption bake-off.

**Remaining risks:**
- **The reading aid.** Doubled consonants and one vowel are not written, and the best word list
  matched one native listener on only 15 of 22 words.
- **The recogniser.** Omnilingual sometimes outputs the wrong script (seen in Tigrinya), so
  Amharic needs an Ethiopic-only output mask. The mask is untested.
- **Pronunciation.** No vendor scores Amharic pronunciation.
- **Writing.** The writer only ties open MT; whether it sounds natural is unmeasured.
- **Politics.** Tigray, Fano, Oromia, Eritrea and the Nile dam all need never-auto-publish rules.

**Recommendation: launch with the listed work.** About 90–125 working days.
- **A paid linguist (8–12 days) is required.** It is the only way to check the reading aid every
  beginner depends on.
- **Build Amharic before Tigrinya.** The fidel engine is shared.

## Yoruba: launch with listed work, gated

**Most valuable resources found:**
1. **Omnilingual ASR** `yor_Latn` (Apache-2.0, 828 training hours). It keeps tone marks: 77.7% of
   aligned words match the reference's full marks [M].
2. **Common Voice Yoruba** (CC0, fully tone-marked sentences): the seed for a tone-marked
   lexicon that checks every generated word. **OpenSLR 86, WAXAL `yor_tts` and BibleTTS** add
   more (CC BY-SA, share-alike flagged).
3. **A diacritic restorer** as an independent check: Yo-ByT5 (Apache-2.0 code, to retrain on
   clean data), or Spitch's commercial diacritics API (terms unread).
4. **ElevenLabs Eleven v3** with a designed voice, the only big-vendor Yoruba voice.
5. **African Voices Yoruba** (about 309 h). Its custom terms allow commercial products with
   attribution; a legal read is needed.

**Remaining risks:**
- **Tone marks in generated text.**
  - The writer marks tone well: 88.8% of aligned words are exact on well-marked references [M].
  - That still leaves about 1 word in 9 that differs. Part of it is reference noise, but it is
    far above the proposed 2% gate.
  - Two real words that differ only in tone cannot be told apart automatically. Only a gold set
    marked by an expert gives the true rate.
- **Voices.** Only ElevenLabs v3 and Spitch offer one, and neither has been tested on tone. This
  contradicts `african-languages.md`, which says Gemini covers Yoruba; today's Gemini page does
  not list it.
- **Recognition.** WER is 49% on read speech (about a third of it tone marks). YouTube has no
  Yoruba auto-captions, so every clip needs Okiri's own transcript.
- **Sensitive topics:** elections, separatism, farmer–herder violence and religion.

**Recommendation: launch with the listed work, behind two gates:**
1. the tone pipeline passes the tone-error gate on a gold set;
2. one voice passes a tone test.

About 95–135 working days. **A paid linguist (10–14 days) is required**, to mark the gold set
and rate the voice. If the gate fails, add paid post-editing or narrow the content mix.

## Oromo: hold

**Most valuable resources found:**
1. **Addis AI** (Ethiopian vendor, public prices), the only route on every leg:
   - recognition at $0.022 per 1,000 output characters;
   - voices at $0.032 per minute;
   - an open streaming recogniser under OpenMDW-1.1 (commercial use allowed), reported at 21.1%
     WER. The vendor ran that test itself, and the terms and voice consent have not been read.
2. **Common Voice Oromo** (CC0, 26 h validated) and **Dataset.ET's number-reading set** (CC BY 4.0,
   15,001 clips), for a fine-tune that allows commercial use.
3. **Horn-ASR Oromo** (CC BY-SA, evaluation only): 1,000 spontaneous utterances from 572 speakers
   with dialect labels, the right bake-off set.
4. **Google Chirp 2 `om-ET`** and **Azure LLM Speech `om-ET`**: commercial recognition,
   unmeasured.
5. **WAXAL `orm_asr`** (38,185 clips). It is listed as CC BY-SA, but the same provider's release
   says CC BY 4.0; ask Digital Umuganda in writing which applies.

**Remaining risks:**
- **Open recognition is not usable out of the box:** 65–69% WER even on read speech [M].
- **One regional voice vendor**, whose terms have not been read.
- **Pronunciation.** No vendor scores Oromo pronunciation.
- **Writing.** The score (40.5, above both NLLB baselines) is encouraging, but nobody has checked
  that the text is natural.
- **Sensitive topics:** the OLA conflict, Hachalu Hundessa and the Finfinnee / Addis Ababa naming.

**Recommendation: hold, with two clear unblock conditions:**
1. **a voice.** Addis AI after a terms and consent review, or an own voice (see the likeness
   decision below);
2. **a recognition route** at about 30% WER or better on Horn-ASR. Candidates: Addis AI,
   Chirp 2 or a fine-tune.

Once both pass, Oromo is about 75–110 working days, cheaper than Amharic because it needs no
script track. It also needs a paid linguist (8–12 days).

## Tigrinya: hold

**Most valuable resources found:**
1. **Gemini 3.8 Flash TTS**, the only confirmed commercial Tigrinya voice.
2. **Addis AI:** Tigrinya recognition and voices, plus an open streaming model under
   OpenMDW 1.1. Prices for Tigrinya are not public.
3. **Speech data:** WAXAL `tir_asr` (about 9.9 GB, CC BY-SA); Afrivoice Ethiopia (about 180 h,
   gated, labelled CC BY 4.0, which conflicts with WAXAL's label); Common Voice `ti` (CC0).
4. **HornMorpho** (GPL-3.0, server only) for word analysis, and **Keyman's** Tigrinya keyboard
   (MIT). iOS has no Tigrinya keyboard.
5. **DataOcean's Eritrean speech corpus** (54.7 h, paid). The open data leans towards Tigray
   speech.

**Remaining risks:**
- **Writing is the weakest of the five** (chrF++ 24.5). Some sentences are probably wrong, not
  just worded differently, perhaps under Amharic influence [I].
- **No big-cloud speech.** Google, Azure, AWS, Deepgram and ElevenLabs have no Tigrinya.
  Omnilingual is at 52–61% WER and sometimes writes the wrong script.
- **Two varieties, two countries.** Eritrean and Tigray Tigrinya differ in spelling, words and
  calendars. Defaults can be read politically, and the Tigray war dominates web text and video.

**Recommendation: hold.** Unblock in this order:
1. a 2–4-hour paid linguist check of about 50 generated sentences;
2. Addis AI terms, and a bake-off showing a recogniser that works;
3. a voice test (Gemini or Addis).

Once unblocked, about 120–160 working days, less if Amharic is built first. It also needs a
paid linguist who covers both varieties (12–16 days, or two shorter engagements).

---

## Owner decisions

1. **Which languages go forward now.**
   - **Recommended:** Hausa first, then Amharic, then Yoruba.
   - **Hold** Oromo and Tigrinya until their unblock conditions pass.
2. **Paid professional linguists** (the cheapest option that respects "no reviewer panel"; one-off
   contractor work, not a standing panel). Two steps:
   - **Step A, a writing check:** 2–4 hours per language to rate about 50 generated sentences and
     5 dialogues, and write a short style sheet. Do it for Tigrinya and Oromo first, and ideally
     for all five. At roughly USD 40–80 an hour [I: unverified], that is about USD 80–320 per
     language.
   - **Step B, the full engagement**, only for languages that proceed: Amharic 8–12 days, Yoruba
     10–14, Hausa 8–12 (recommended), Oromo 8–12, Tigrinya 12–16 (both varieties).
   - **The one thing nobody but a person can close:** whether the generated text, the tone marks
     and the reading aid are correct.
3. **API keys for a vendor recognition bake-off.** Run Google Chirp 2 and 3, ElevenLabs Scribe,
   Azure LLM Speech, Deepgram and Addis AI on the same clip sets, at a few cents per language.
   They may beat the open models, especially for Yoruba, Oromo and Amharic.
4. **Voices, and how the likeness rule applies.**
   - Vendor voices: designed voices only, no clones. The only Hausa voice in the ElevenLabs
     library is a clone of a real person, so it is out.
   - **The briefs disagree on own voices.** Tigrinya says a synthetic voice trained on one paid,
     consenting speaker would be an AI likeness of a real person. Hausa and Oromo propose exactly
     that, with a designed persona. **Please rule on it.**
   - The alternative to an own voice is studio recordings used as recordings.
5. **Licences.**
   - **Share-alike data** (WAXAL, BibleTTS, Horn-ASR): may it train shipped models, or only CC0
     and CC BY data?
   - **Legal reads:** African Voices' Hausa and Yoruba terms.
   - **Written enquiry:** ask Digital Umuganda whether its Ethiopian speech is CC BY or CC BY-SA.
   - **Purchases:** NaijaVoices or TWB Voice commercial waivers, and DataOcean's Eritrean corpus.
   - **Never ship:** MMS, OmniVoice weights and NLLB (all non-commercial). Check the
     sema-tts-afro and Sunbird orpheus licence chains before any use.
6. **Vendor terms.** Contact Addis AI (Amharic, Tigrinya, Oromo) and Spitch (Yoruba, Hausa,
   possibly Amharic). Neither vendor's commercial terms have been read.
7. **Spelling and variety policies:**
   - Yoruba: the tone-error gate (proposed: at most 2% of words wrong), and tolerant grading of
     unmarked learner input;
   - Amharic: sound-alike letters accepted in grading, plus one display convention;
   - Hausa: 'y or ƴ on screen;
   - Tigrinya: the learner picks Eritrean or Tigray, and "not sure" defaults to Eritrean;
   - Oromo: "Oromo (Afaan Oromoo)" in the language picker, and how Finfinnee / Addis Ababa
     appears in content.
8. **Editorial and curriculum rules.**
   - Never-auto-publish lists for each language's conflicts and politics.
   - The FE-21 recognition-only exemption for the grammar concepts listed in
     `../curriculum/README.md`.

---

## How strong is the evidence

**Solid:**
- Open-model recognition on read speech: the same audio, reproducible, re-checked;
- which vendors list which language today;
- licences, read at their sources;
- the content supply.

**Weak:**
- **Small samples.** 36–40 recordings per language, 17 for Common Voice Tigrinya.
- **No real feed audio.** The test speech was probably in both models' training data, which
  flatters them.
- **No vendor recogniser measured,** and no voice listened to.
- **Writing scores** come from 40 public sentences and cannot judge naturalness.
- **Spitch's language coverage** is inferred from its software kit's voice names.
- **Gemini TTS model names** differ between this round and round 4b ("3.8 Flash" here, "3.1 Flash
  TTS Preview" there). Recheck them before relying on them.

**Not done at all:**
- **No native speaker** checked anything in this round, including the example words in the five
  maps (each map lists its doubtful forms).
