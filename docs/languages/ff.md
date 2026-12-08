# Fula (`ff`): launch readiness brief

**Status:** for owner review, 8 December 2026. Documents only; nothing here changes code.
The concept map is `docs/curriculum/ff.md` (207 concepts, A1–C2, passes `validate.py`).

**The owner's question (8 December 2026):** how well could Okiri serve Fula (Fulani; Pulaar, Pular,
Fulfulde) at **full launch level** (no beta label, content as immersive as French or Spanish),
and what is available online to close each gap? This brief answers it. It does not assume the
decision.

**Owner constraints applied throughout:**
- **No native or volunteer reviewer panel.** Where a gap cannot be closed without a human Fula
  speaker, this brief says so plainly and proposes the cheapest compliant option (a paid
  professional linguist for a bounded one-off job) as an owner decision (§7.3).
- **No AI likeness of real people.** No cloned voices or generated faces of real artists,
  presenters or creators. Voices are designed, or recorded from a paid performer under a
  commercial release.
- **Licences must allow commercial use, or are flagged** (⚑ in the tables).

**Evidence tags.**
- **[V]** read today (8 December 2026), with the URL in §9.
- **[M]** measured here: counts on downloaded transcript text and listings only. No audio was
  downloaded, no model was run, no credits were spent.
- **[V-doc]** verified in an earlier Okiri study (the file is named).
- **[I]** my knowledge or judgement, to be checked.
- **[M: round4b]** measured on 8 December 2026 by the round-4b measurement agent (40 FLORES
  sentences or 40 utterances per cell, 95% bootstrap intervals; method and scripts in
  `ios/tools/language-readiness/round4b/RESULTS.md`). Filled in by the round-4b synthesizer;
  where nothing was measured, the cell says "not measured" and why. **Every round-4b Fula number
  is on Nigerian/Eastern Fulfulde text or speech; nothing was measured on Pulaar or Pular.**

---

## 0. Summary

**Fula is the hardest of the three languages in this round.** It has a real commercial voice, two
commercial batch recognisers and more open speech data than expected. Its text side is the
weakest Okiri has looked at, and "Fula" is a family of varieties whose public test sets are not
the variety the vendors serve.

**The first decision is the variety.** Okiri cannot teach "Fula" in general. This brief
recommends **Pulaar** (Fuuta Tooro: Senegal, Mauritania, the Gambia; ISO `fuc`) as the reference
variety, with **Pular** (Guinea, `fuf`) accepted in every answer and labelled in content. The
Central and Eastern **Fulfulde** varieties (Mali, Burkina Faso, Niger, Nigeria, Cameroon) are
recognised in listening, never graded (§1).

**What works today:**
- **TTS:** ElevenLabs Eleven v4 and v4 Turbo list "Fula (Pulaar) (ff)" [V S3]. The voice library
  has **no** voice tagged Fula or Pulaar [V S11], so every voice must be designed. Gemini 3.8 Flash
  and Flash-Lite TTS list "Nigerian Fulfulde" only, the wrong variety for a Pulaar course [V S12].
  MMS-TTS `ful` exists but is CC BY-NC [V S13].
- **Commercial batch ASR exists for Senegal:**
  - Google Speech-to-Text `chirp_2` `ff-SN` "Fulah (Senegal)", in asia-southeast1 and europe-west4
    [V S5];
  - Azure LLM Speech `ff-SN` (not real-time, not fast transcription) [V S6];
  - ElevenLabs Scribe lists "Fulah (ful)" with no accuracy tier [V S2].
  - Not offered: YouTube automatic captions [V S1], Deepgram [V S4], AWS Transcribe [V S7].
- **Open ASR is better than the old number suggests:**
  - Meta's Omnilingual ASR (Apache-2.0) reports CER 7.4 for `ful_Latn` on 150.5 training hours,
    but only 32.2 for Pulaar (`fuc_Latn`, 29 h) [V S8];
  - a community Pulaar fine-tune of Omnilingual 1B (Apache-2.0) reports **CER 6.3, WER 28.1** on
    speaker-disjoint read and broadcast Fuuta Tooro Pulaar, but WER 76.8 on spontaneous radio
    speech [V S14].
  - **What round 4b measured** (zero-shot, Eastern Fulfulde only, since no Pulaar test set
    exists): Omnilingual 1B 53.3% WER on FLEURS and 58.6% on WAXAL spontaneous speech, against
    MMS 46.4% and 56.2%. Omnilingual keeps ɓ/ɗ (62–78% on WAXAL), while MMS almost never writes
    them [M: round4b]. The fine-tune's figures above are self-reported and were not re-measured.
- **Open data:**
  - Kallaama (32 h of spontaneous Pulaar, CC BY 4.0) [V S15];
  - WAXAL Fula ASR (Eastern Fulfulde, 19,132 labelled training clips, CC BY-SA) and WAXAL Fula
    TTS (Senegalese Pulaar, 8 speakers) [V S9, M];
  - the Omnilingual corpus, with 4–15 h each of eight Fula varieties (CC BY 4.0) [V S10, M].
- **Translation:** Google Translate supports "Fulfulde" (`ff`) through the NMT model only, not
  the Translation LLM; the variety is not stated [V S16].
- **Content:** a real Pulaar drama and film scene. Marodi TV Pulaar has 543K subscribers, Fulbe
  Production 189K, and Guinean films in Pular reach 100K–240K views per video [V S20, M]. RFI runs
  a daily Fulfulde service from Dakar [V S20].
- **Demand:** about 37M L1 speakers in total [V-doc: `african-languages.md`]; Pular 9.8M and
  Pulaar 6.3M (Ethnologue figures via Wikipedia) [V S21]. There is no Duolingo course [V-doc], and
  19,450 US home speakers [V-doc: `language-opportunity-research.md`].

**The weak legs:**
1. **Generated text.** The web has almost no Fula text: FineWeb-2 holds 0.02–2.2 MB per Fula
   variety, and MADLAD-400's clean `ff` shard is 80 KB [M]. Measured translation into Fula is
   poor: NLLB chrF++ 23.9 [V-doc]. Round 4b measured Claude at **23.1 chrF++ (20.3–26.1)**
   into Nigerian Fulfulde when the variety was named and **19.1** (17.6–20.7) when it was not
   (it then mixed Pulaar and Adamawa forms); NLLB-600M scored 19.0 / 15.6; folding the hooked
   letters adds only about 2 points [M: round4b]. No Pulaar benchmark exists.
   Frontier-model Pulaar must be treated as unreliable until shown otherwise.
2. **Captions.** No YouTube captions and no vendor accuracy figure for real Pulaar speech. The
   best open model collapses on spontaneous speech (WER 76.8) [V S14].
3. **Variety mismatch.** The public test sets are Eastern Fulfulde: FLEURS `ff_sn` despite its
   Senegal code [M], and FLORES `fuv_Latn` [V-doc: round4b]. Okiri's earlier "Fula: MMS 46.4% WER"
   was measured on Eastern Fulfulde, not on Pulaar [M].
4. **No pronunciation-assessment vendor** [V S6], and no native voices in any library [V S11].
5. **No morphological analyser** for any Fula variety was found [V S22], and Fula marks class,
   voice, tense and mutation on the word.

**Verdict (detail in §7.4):** *full launch is not feasible now; it is feasible for Pulaar with
about 95–140 working days of work and two owner decisions.* The decisions are a paid Pulaar
linguist for about 12–15 days (§7.3, decision 1), because generated Pulaar cannot be trusted
without a human calibration, and an own caption model on Omnilingual. Without the linguist, Okiri
could ship a smaller, mostly human-sourced Pulaar course, but not "content as immersive as
French".

---

## 1. Dialect and orthography

### 1.1 The variety decision

**Fula is one language by its speakers' account and several by Ethnologue's.** Wikipedia
summarises Wilson (1989): "travelers over wide distances never find communication impossible".
Ethnologue counts nine languages, because nine Bible translations are needed [V S21]. Nigerian
Fulfulde has 80–90% intelligibility with Adamawa Fulfulde [V S21]. East–west intelligibility is
lower [I].

**What exists per variety** (speaker figures are Ethnologue's, read through Wikipedia [V S21];
counts in the other columns were read or measured today):

| Variety (ISO) | Where | L1 | Vendor support | Open speech data | Test sets | Feed supply |
|---|---|---|---|---|---|---|
| **Pulaar** (`fuc`) | Senegal, Mauritania, the Gambia | 6.3M | ElevenLabs v4 voice; Google `ff-SN` and Azure `ff-SN` (variety not stated) | Kallaama 32 h [V]; WAXAL TTS (Senegalese text [M]); Omnilingual `fuc` 14.8 h [M]; Pulaar fine-tune CER 6.3 [V] | Model authors' own 42-min test [V]; Kallaama test | **Large**: Marodi TV Pulaar, Fulbe Production, Oolel, rap Pulaar, Baaba Maal |
| **Pular** (`fuf`) | Guinea, Sierra Leone, Guinea-Bissau | 9.8M | None named | Omnilingual `fuf` 13.8 h [M]; Common Voice `fuf` 0 h [V]; community sets, licences unclear | None | **Large**: Guinean films (Africa Mandingue 626K), kids (Foutah Kids), ADLaM channels |
| Maasina (`ffm`) | Mali | [I] | None | Omnilingual 10.5 h [M] | None | Small [I] |
| Liptako and Gorgal (`fuh`), Niger (`fuq`) | Burkina Faso, Niger | [I] | None | Omnilingual 10.3 h and 4.1 h [M] | None | Small [I] |
| Borgu (`fue`) | Benin, Togo | [I] | None | Common Voice 11 h [V]; Omnilingual 9.7 h [M] | None | Small [I] |
| **Nigerian Fulfulde** (`fuv`) | Northern Nigeria | 17M | Gemini TTS "Nigerian Fulfulde" | Omnilingual 7.0 h [M] | **FLORES `fuv_Latn`** [V-doc] | Medium [I]; many Nigerian Fulɓe speak Hausa [I] |
| Adamawa Fulfulde (`fub`) | Cameroon, Chad, Nigeria | [I] | None | Common Voice 14 h [V]; **WAXAL ASR** (Eastern [M]) | **FLEURS `ff_sn`** (Eastern [M]) | Medium: Cameroonian films (T6movies, Radio-Télé channels) |

**Recommendation: Pulaar as the reference variety** *(judgement)*, for five reasons:
1. **The only commercial voice is Pulaar.** ElevenLabs names it "Fula (Pulaar)" [V S3], and the
   only studio TTS corpus whose text was read today is Senegalese Pulaar (WAXAL `ful_tts`) [M].
2. **The best open recogniser and the only large spontaneous corpus are Pulaar** (the Pulaar
   Omnilingual fine-tune, Kallaama) [V S14, S15].
3. **The Senegal codes of Google and Azure** (`ff-SN`) point at Senegal [V S5, S6]. Which variety
   their models actually learned is unknown, because FLEURS `ff_sn` is Eastern [M]. The bake-off
   decides (§4).
4. **Pulaar has the strongest written standard and literacy movement on the web** [I; partly V]:
   Senegalese decrees up to 2005 [V S21], the Mauritanian association ARPRIM with an 8,422-term
   French–Pulaar terminology [V S17], pulaar.org [V S20] and RFI Fulfulde produced in Dakar [V S20].
5. **The largest Fula drama channels found today are Senegalese Pulaar** (Marodi TV Pulaar 543K,
   Fulbe Production 189K) [V S20].

**The strongest alternative is Pular.** It has more speakers (9.8M against 6.3M), the ADLaM script
movement, a large Guinean diaspora in the United States and Europe [I], and rich film and kids'
content. But no vendor names it, and its open speech data is thinner. **Okiri accepts every Pular
form from A1** and labels Pular content. A Pular-first course is the owner's alternative (§7.3,
decision 2).

**Not recommended: a pan-Fula course or Nigerian Fulfulde first.** Nigerian Fulfulde has the
largest L1 count and the public test sets, but no commercial voice except Gemini's. Its speakers'
heavy use of Hausa [I] and a smaller creator scene give it less feed value per learner.

**How the other varieties are recognised:**
- **Pular:** accepted in grading everywhere; content labelled "Pular (Guinea)" from A2; Pular verb
  forms named at B2.
- **Central and Eastern Fulfulde:** in the feed with a variety tag from B1 (listening only);
  named at C1 (`eastern-fulfulde-recognition`) and C2 (`central-fulfulde-recognition`); never
  graded.
- **Naming in the app** *(judgement; confirm with partners)*: "Fula (Pulaar)" in the English picker,
  "Peul (Pulaar)" in French, and "Pulaar" inside the app. The concept `variety-awareness-ff`
  explains at A1 that Pulaar, Pular and Fulfulde are one family.

### 1.2 Orthography

- **Standard Latin alphabet** from the 1966 Bamako meeting; Senegal fixed Pulaar spelling by decree
  (latest 2005), and Guinea reformed Pular spelling in 1989 [V S21].
- **Letters** [V S18]: ɓ, ɗ, ƴ, ŋ, the palatal nasal (ñ in Senegal, Gambia and Mauritania; ɲ in
  Guinea, Mali and Burkina Faso; ny in Niger, Cameroon, Chad and Nigeria), digraphs mb, nd, ng, nj;
  Nigeria writes ƴ as 'y. Long vowels and double consonants are written double. Capitals Ɓ Ɗ Ƴ Ŋ
  exist.
- **Real text drops the hooks.** FLEURS `ff_sn` has *himbe* 649 times against *himɓe* 576 [M].
  Keyboard-limited spellings write bh, dh and yh [V S18].
- **The glottal stop** is written with three different characters in the data read today: ASCII ' in
  the Omnilingual transcripts and ’ in WAXAL [M]; the standard is ʼ (U+02BC) [V S18].
- **Okiri's policy** *(judgement; full rules in `curriculum/ff.md`, grading notes)*:
  - Okiri writes standard Pulaar with every hook and ñ;
  - the grader folds ñ, ɲ and ny, and the three apostrophes;
  - b, d and y for the hooked letters are accepted in chat-style answers, and flagged in formal
    items from B1;
  - Pular spellings and words are accepted everywhere.
- **ADLaM.** A Fula script created in 1989 by the brothers Ibrahima and Abdoulaye Barry, in Unicode
  (U+1E900–U+1E95F) [V S21]. It is supported by Gboard [V S19] and promoted with Microsoft
  [V, press S19]. Not taught at launch; an ADLaM reading track for Pular learners is an owner
  decision (§7.3, decision 6). **Ajami** (Arabic script) is out of scope.
- **Engine notes:**
  - NFC normalisation, and case mapping for Ɓ Ɗ Ƴ Ŋ (the Latin Extended-B capitals);
  - the iOS system fonts render the hooked letters [I; verify on device];
  - **iOS has no Fula keyboard**, so learners type with third-party keyboards (Bindirgal) or none
    [V S19]. Typed answers must accept unhooked input, and Okiri should offer a letter bar
    (ɓ ɗ ƴ ŋ ñ) above the keyboard.
- **Code collision.** The iOS app stores preferences under keys prefixed `ff.` (for example
  `ff.feedTaste.v2`, `docs/feed-engine-build-plan.md`). These are a namespace, not the language
  code, but any code that parses language codes out of storage keys must not read `ff.` as Fula
  *(judgement; harmless, worth a test)*.

---

## 2. Frequency list plan

**Principle: real speech first, as `lingala-frequency.md` did for Lingala.** The list is
server-side, never shown to learners, and ranks Pulaar lemmas after the analyser and spelling
normalisation. French and Wolof spans are counted separately.

### 2.1 Sources, in build order

| # | Source | What it gives | Size | Licence | Use |
|---|---|---|---|---|---|
| 1 | **Okiri pool transcripts** from the allowlisted channels in §3 (own captions, §4) | Real speech: drama, talk, vlogs, radio | Target ≥ 1.5M running words [I] | Counting only, never redistributed [I] | **Primary ranking source** |
| 2 | **Omnilingual ASR corpus `fuc_Latn`** | Spontaneous answers to prompts | 2,470 clips, 14.8 h; 89,730 words [M] | CC BY 4.0 ✓ [V S10] | First spoken list. **Mixes in Eastern forms** (*ɗon* 126, *wala* 94) [M]: filter by speaker |
| 3 | **Kallaama Pulaar** (OpenSLR SLR151) | Spontaneous agricultural radio, focus groups, voice messages; plus a text corpus | 32 h, 11 h expert-checked; text corpus 742,024 words [V S15] | CC BY 4.0 ✓ | Second spoken source; the text corpus is the best open Pulaar text found |
| 4 | **WAXAL `ful_tts` text** | Read Senegalese Pulaar (news, Wikipedia-style, numbers) | 3,878 clips; 47% of 800 sampled rows have no text [M] | CC BY-SA 4.0 ⚑ (share-alike) | Written comparison; attested spellings |
| 5 | **ARPRIM** sentence pairs and terminology | Mauritanian institutional and literary text | 1,708 French–Pulaar pairs (CC BY 4.0 ✓); 8,422 terms (licence not stated ⚑) [V S17] | as listed | Formal register; the term list for B2+ |
| 6 | **Omnilingual `fuf_Latn`** | Spontaneous Pular | 2,983 clips, 13.8 h; 71,069 words [M] | CC BY 4.0 ✓ | The Pular variant table |
| 7 | **Pulaar Wikipedia** (`ff.wikipedia.org`) | Encyclopaedic text | 22,905 articles [V-doc: `african-languages.md`] | CC BY-SA ⚑ | Not for ranking (formal, possibly bot-made [I]) |
| 8 | **FineWeb-2, MADLAD-400, CC-100** | Web text | FineWeb-2 has no `fuc` folder; `fuf` 2.2 MB, `ffm` 1.4 MB, `fuv` 1.3 MB [M]; MADLAD `ff` clean 80 KB, noisy 8.9 MB [M]; CC-100 `ff` 3.2 MB compressed [M] | ODC-By ✓ (FineWeb-2, MADLAD); CC-100 terms [I] | Attestation only; far too small for ranking |
| 9 | **FLEURS `ff_sn`, WAXAL `ful_asr`** | Read and described speech | 17.5 h, 1,972 sentences [M]; 19,132 + 2,358 + 2,391 labelled clips [M] | CC BY 4.0 ✓; CC BY-SA ⚑ | **Eastern Fulfulde** [M]: only for the Eastern recognition lists |

### 2.2 What to build first

1. **Spelling normaliser** (hooks, ñ/ɲ/ny, apostrophes, doubled letters) with a variant table learnt
   from the sources above. About 2 days [I].
2. **Pulaar analyser** (rule-based, like Lingala's stemmer): class suffixes and articles, initial
   mutation (map plural and nasalised forms back to the singular or root), verb voice and tense
   endings, -noo, the relative and focus forms, and the common extensions. No analyser for any Fula
   variety was found [V S22]; a morphosyntactic tagging corpus for Adamawa Fulfulde is described in
   one 2025 paper [V S22].
   - **Check it on:** 500 forms verified by the paid linguist (§7.3).
   - **Effort:** about 8–12 days [I]; mutation makes it harder than Somali's.
3. **French and Wolof span tagger:** a lexicon check plus the LLM span detector. 2–3 days [I].
4. **First list** from Omnilingual `fuc` (filtered), Kallaama and the first 300–500 pool videos;
   compare with the W and Kallaama text.
5. **Hand lists, pinned:** class articles and pronouns, the progressive set, *ko*, *e*, *ina*,
   numbers, greetings and religious formulas.

**Counts already made [M]** (top words of the spontaneous Of sample): *e*, *mi*, *ko*, *ngal*,
*ɗum*, *ɓe*, *so*, *no*, *ngam*, *to*, *a*, *haa*, *kadi*, *o*, *waɗi*, *nder*, *am*, *woni*,
*sabu*, *ina*, *waawi*, *miɗo*. The concept map uses them for its A1 order.

---

## 3. Content sources for the feed and marketing

Subscriber and video counts were read from YouTube's channel pages and search results today by
script [V S20]. Language mix, variety and level are my judgement [I]. **Every channel needs a
language check before it enters the allowlist** (automated: Okiri's own ASR plus the variety
classifier; then the §7.3 linguist sample), and labelling by variety.

### 3.1 YouTube by category

| Category | Channel (URL) | Subscribers [V] | Notes [I] |
|---|---|---|---|
| **Drama and series** | Marodi TV Pulaar (https://www.youtube.com/@MarodiTVPulaar) | 543K (646 videos) | Senegalese series in Pulaar; B1–C1; the strongest feed source |
| | Fulbe Production (https://www.youtube.com/@FulbeProduction) | 189K (1,136 videos) | Senegalese films and series; B1–C1 |
| | Africa Mandingue (https://www.youtube.com/@Guineepictures) | 626K | Guinean films, several in Pular ("version poular", 59K–196K views per video [V]); check rights and language per video |
| | Posson Doomi (https://www.youtube.com/@PossonDoomi) | 40.9K (50 videos) | Pular-language films, 162K–243K views per film [V]; B1–C1 |
| | T6movies (search result only) | not read | Cameroonian Fulfulde series (Eastern); C1 recognition |
| **Comedy and theatre** | N.PENDAO TV, Tengaadetv, CAPITAINE tv (search results) | not read | Pulaar theatre sketches 106K–124K views [V]; check channel ownership |
| **Stories and culture** | Oolel (https://www.youtube.com/@Oolel) | 89.1K | Pulaar storytelling (*daari*), culture and language; A2–B2; possible creator partner |
| | Pulaar tv Sénégal (https://www.youtube.com/@ElimaneKa) | 20.8K (627 videos) | Pulaar culture |
| | Weltaare TV (https://www.youtube.com/@weltaaretv3235) | 30.8K (873 videos) | Senegalese Pulaar programmes |
| **News and radio** | RFI Fulfulde (https://www.youtube.com/@RFI_Ff) | 23.2K (2,505 videos) | Daily news bulletins (*kabaaruuji*) and talk; B2; the main news source; variety mix to check |
| | Radio Jowol Saare (https://www.youtube.com/@radiojowolsaare30) | 1.03K | Daily Pulaar news (*Kabaruuji he Ɗemnga Pulaar*), 300–550 views [V]; B2 |
| **Sport** | Fûtnews Pulaar (https://www.youtube.com/@FûtnewsPulaar) | 95.7K (292 videos) | Football talk in Pulaar; B1–C1; strong for `social-news` sport items |
| **Music** | Baaba Maal (https://www.youtube.com/@BaabaMaalOfficial) | 121K | Official channel of the Pulaar singer; lyrics B2–C2 |
| | A2 Di Fulani (https://www.youtube.com/@a2difulani) | 167K | Gambian and Guinean dancehall artist; check how much is in Fula |
| | RAP PULAAR INNOVATION (https://www.youtube.com/@rappulaarinnovation) | 27.5K (581 videos) | Rap Pulaar label; C1 |
| **Religion** | TAFSIR PULAAR, SUNNA TV PULAAR (search results) | 17.5K, 17K | Qur'an commentary and sermons in Pulaar; recognition register only (§6) |
| **Kids** | Diountou Pular Faybhe TV (https://www.youtube.com/@DiountouPularFaybheTV) | 10.1K | Fuuta Jallon cartoons for learning Pular (one video 294K views [V]); A1 |
| | Foutah Kids TV (https://www.youtube.com/@FoutahKids) | 2.82K | Pular kids' songs, one at 788K views [V]; A1 |
| **Learning** | LEARN PULAAR (FULANI) (https://www.youtube.com/@LEARNPULAAR) | 19.2K on the channel page (225 videos) | Fuuta Jallon Pular taught in English by a Guinean teacher; possible creator partner |
| | Learn Fulani (https://www.youtube.com/@LearnFulani) | 16.4K | Fulfulde for English speakers; check variety |
| | fufulde class (https://www.youtube.com/@fufuldeclass) | 7.23K | Fula culture and language |

**Excluded or to check:**
- **KUMPITAL** (310K, only 7 videos) and **Radio Télé Fulbe** (290K, only 2 videos) [V]: high
  subscriber counts with almost no videos suggest a repurposed channel; exclude until checked.
- **"fulani music" search results** are dominated by Mandinka and Guinean pop (median 2.8M views
  [M]), not Fula. Never use that median as Fula supply.

**Supply in numbers** (YouTube search pages today, median views of the first page [M]): "film
pulaar" 110,660; "pular guinee film" 142,576; "pulaar comedie" 82,716; "fulfulde film" 71,934;
"fulfulde news" 593; "kabaaru pulaar" 326; "jande pulaar" (learning) 282; "pulaar podcast" 492.
Drama and comedy are strong; news, podcasts and learner content are thin. The earlier study's
first-page median for Fula (3,009) used different queries [V-doc: `african-languages.md`].

### 3.2 Radio and TV

| Station | Where | Notes |
|---|---|---|
| **RFI Fulfulde** | YouTube @RFI_Ff [V]; rfi.fr/ff blocked automated reading today (403) [V] | Two hours a day from Dakar, launched 2020–21, relayed by partner FM stations in Senegal, Cameroon, Chad and elsewhere [V S20, channel description]; the AFRI'KIBAARU programme supplies 250 partner radios [V S20] |
| **Studio Kalangou** (Niger) and **Studio Tamani** (Mali) | https://www.studiokalangou.org/, https://www.studiotamani.org/ (respond [V]) | Fondation Hirondelle news in five languages including Fulfulde [V S20]; Central Fulfulde |
| **Radio Ndarason Internationale** | https://www.ndarason.com/ (responds; French headlines [V]) | Lake Chad region; Fulfulde programmes [I] |
| **RTS** (Senegal), **TVM and Radio Mauritanie**, **RTG** (Guinea) | Not checked | State broadcasters with Pulaar or Pular slots [I]; label as state media |
| **VOA** | VOA launched Fulani programming in its French-to-Africa service [V S20, press]; current status not checked | Check before use |

### 3.3 News outlets (for `social-news` and the News feed type)

| Outlet | URL | Language today | Notes |
|---|---|---|---|
| **RFI Fulfulde** | YouTube @RFI_Ff | **Fula** [V] | Best regular news in Fula; audio and video |
| **pulaar.org** | https://www.pulaar.org/ | **Pulaar** (headlines today: *Ñalɗi Pinal Ɗalhaya e jeejogol* and others) [V] | Culture, science and education site of the Mauritanian literacy movement [I]; best B1–B2 reading |
| **Radio Jowol Saare** | YouTube | **Pulaar** [V] | Daily bulletins |
| French-language outlets (Senegal, Guinea, Mauritania) | — | French | For `source_language: fr` stories told in Pulaar |

**No dedicated Pulaar news website with daily text was found** [V, by search]. The News feed type
will lean on RFI audio and Okiri's own Pulaar retelling of French news, which raises the stakes of
§5.

### 3.4 Music scene and artists

- **Pulaar (Senegal, Mauritania):** Baaba Maal (official channel 121K [V]), Coumba Gawlo Seck
  (whose biography appears in the WAXAL text [M]), Mansour Seck, the *yela* and *pekaan* traditions
  [I], and a rap Pulaar scene (RAP PULAAR INNOVATION 27.5K [V]).
- **Pular (Guinea):** Binta Laly Sow ("Topic" channel 16K [V]), Doura Barry [I], and kids' songs.
- **Eastern:** Cameroonian and Nigerian Fulɓe music (Fulbe Studio, Bouba Fulani, 812K views on one
  video [V]).
- **Rights:** official uploads only; quote at most the two lines `social-song` allows.

### 3.5 Captions

- **YouTube has no automatic captions for Fula** [V S1]. Of 18 "film pulaar" results, 1 carried a
  CC badge; "pular kids" 2 of 19 [M].
- **Every feed clip needs Okiri's own transcript**, as for Somali, Lingala and Haitian Creole (§4).

### 3.6 Marketing fit

- **`social-news`:** RFI Fulfulde stories; Fûtnews Pulaar for football.
- **`social-story`:** Fulɓe history and figures (for example the Fuuta Tooro and Fuuta Jallon
  states, or Baaba Maal's career) [I], with real archive images and credits.
- **`social-song`:** Baaba Maal, rap Pulaar, Pular kids' songs, rights checked.
- **`social-phrase`:** greetings (*Jam tan*), *miɗo yiɗi*, *ko ɓuri heewde* [V-att: W], the joking
  cousins.
- **Pitch** *(judgement)*: "Speak Pulaar with your grandparents in Fuuta" for the French, Spanish,
  Italian and US diaspora; "the language of Baaba Maal" for music fans.

---

## 4. Speech routing

| Capability | Route (in order) | Evidence |
|---|---|---|
| **Caption ASR** | **No YouTube automatic captions.** 1. Creator captions where present (rare, [M]). 2. **The bake-off winner** among: **Google `chirp_2` `ff-SN`**; **Azure LLM Speech `ff-SN`** (batch); **ElevenLabs Scribe `ful`**; **Omnilingual 1B** zero-shot; **the Pulaar Omnilingual fine-tune** (`guizme/pulaar-asr-omniasr-ctc-1b`, Apache-2.0); later, **Okiri's own fine-tune** (§7). 3. LLM correction with the normaliser and the channel glossary, constrained to attested words. 4. Two-recogniser agreement as the confidence score; low-agreement spans labelled. Results: **not measured on Pulaar or on real clips** (no Pulaar test set or human reference exists; the vendors, Scribe and the Pulaar fine-tune were not run in round 4b). Only zero-shot open models on Eastern Fulfulde were measured (next row) [M: round4b] | YouTube [V S1]; Google [V S5]; Azure [V S6]; Scribe [V S2]; Omnilingual [V S8]; fine-tune [V S14] |
| **Open or own ASR** | **Omnilingual 1B** (Apache-2.0): published CER 7.4 (`ful`), 32.2 (`fuc`, 29 h), 23.2 (`fuv`), 5.2 (`fub`) [V S8]. The **Pulaar fine-tune**: CER 6.3, WER 28.1 on read and broadcast Pulaar; CER 31.7, WER 76.8 on Kallaama spontaneous speech [V S14]. `abdouaziz/pulaar-V2` (Apache-2.0) is much better on Kallaama (CER 17.9, WER 36.0) and weak on read speech [V S14]. **MMS-1b-all** `ful` (CC BY-NC): 46.4% WER on FLEURS `ff_sn`, which is Eastern Fulfulde [V-doc, M]. **Okiri's own numbers** (40 utterances each, Eastern Fulfulde only) [M: round4b]: FLEURS `ff_sn` (the FLORES Nigerian text read aloud): **MMS 46.4% WER (40.7–52.4) / 13.6% CER; Omnilingual 1B 53.3% (46.3–60.9) / 15.1%**, Omni worse by +6.9 WER (+2.8, +10.7). WAXAL `ful_asr` spontaneous speech: MMS 56.2 / 16.5; Omnilingual 58.6 / 15.0 (+2.4, not significant). With the hooks folded: MMS 40.2 / 41.6 vs Omnilingual 46.6 / 53.4. **Hooked letters kept:** MMS ɓ 1–6%, ɗ 3–11% (its output is not valid standard spelling); Omnilingual ɓ 25–62%, ɗ 29–78%. Neither is fit for pronunciation scoring; Omnilingual (Apache-2.0, keeps the hooks) is the commercial base for a fine-tune | as cited |
| **Live / learner ASR** | **Not in `config.ts` `speak.routing.recognisers`** [V S23]. No vendor streams Fula (Google `chirp_2` and Azure LLM Speech are batch here; no Deepgram, no AWS) [V]. **Recommended launch setting: `chunked`** through Okiri's speech worker on the Pulaar fine-tune or Okiri's own model, with LLM span detection after the session. Measure on 50 learner attempts (heritage and non-heritage) before launch: **not measured** (no learner recordings exist; round 4b measured read and spontaneous native Eastern speech only, at 46–59% WER) | [V S4–S7, S23]; recommendation [I] |
| **ElevenLabs Agents** | `ff` is **not** in `agentLanguages` [V S23]; not tested here (no account change). Okiri's own turn-based loop (chunked recogniser → LLM → ElevenLabs v4 TTS), shared with `ln`, `ht`, `jam`, `pcm`, `kea`, is the route. Test an Agent with `ff` once, as an owner-approved change | [V S23]; README shared work |
| **TTS** | 1. **ElevenLabs Eleven v4 / v4 Turbo** "Fula (Pulaar)": **no library voices** tagged `ff`, so 3–4 **designed** voices (not likenesses), checked for accent by the §7.3 linguist. 2. **Own voice** fine-tuned on WAXAL `ful_tts` (Senegalese Pulaar, CC BY-SA ⚑) only if the owner accepts share-alike. 3. **Not** Gemini TTS (Nigerian Fulfulde) for Pulaar content; usable for Eastern recognition clips only. 4. MMS-TTS `ful` (CC BY-NC ⚑) for pre-commercial reference only. Quality: **not measured** (availability only: ElevenLabs v4 / v4 Turbo `ff` "Fula (Pulaar)" yes, v3 / Multilingual v2 / Flash no; Gemini API TTS "Nigerian Fulfulde"; nothing on Azure or Google Cloud TTS; no audio generated or listened to) [V: round4b]. **Conflict to resolve:** round 4b's reading of the WAXAL card gives the TTS providers as Media Trust (Nigeria) for `ful` and AIMS Senegal ("Pular") for `fuf`, while this brief's sample of `ful_tts` text reads as Senegalese Pulaar [M]; check the provenance before training a voice on either | ElevenLabs [V S3, S11]; WAXAL [V S9, M]; Gemini [V S12]; MMS-TTS [V S13] |
| **Pronunciation feedback** | **No vendor scorer** (Azure pronunciation assessment excludes `ff`) [V S6]. Okiri's own forced-alignment GOP score on Omnilingual or the Pulaar fine-tune, against a lexicon that marks the hooks, prenasalised stops, length and double consonants. The fine-tune's own error report shows ŋ (20.8%), long vowels (15.1%) and double consonants (16.1%) are its hardest letters [V S14], so length feedback must be tolerant. Tolerant at launch, outside level-up (D8) | [V S6, S14]; approach [I] |
| **Translation** | LLM first, constrained (§5). **Google Translate "Fulfulde" (`ff`)** NMT as a cross-check; variety not stated, possibly Nigerian [I]. NLLB-200 (`fuv_Latn`, Nigerian) chrF++ 23.9 into Fula, 33.5 from Fula [V-doc]. Round 4b, English→Nigerian Fulfulde, 40 sentences: **Claude 23.1 (20.3–26.1) when asked for Nigerian Fulfulde, 19.1 (17.6–20.7) unprompted**; NLLB-600M 19.0 / 15.6; Claude ahead by +4.1 and +3.5, both significant; hooks folded: Claude 25.5 / 21.3 [M: round4b]. Pulaar and Pular: no test set | [V S16]; [V-doc] |

**Bake-off (LX-2), to add before launch.**
- **Test material:** 40 real clips from §3 (Marodi TV, Fulbe Production, Oolel, Fûtnews, RFI,
  radio), all Pulaar; 20 Pular clips; 40 Kallaama test utterances; and, kept separate, 40 FLEURS
  `ff_sn` utterances (Eastern).
- **Systems:** Google `chirp_2`, Azure LLM Speech, Scribe, Omnilingual 1B, the Pulaar fine-tune,
  `abdouaziz/pulaar-V2`, MMS (reference).
- **Scoring:** raw WER and CER; **hook-folded WER** (ɓ→b, ɗ→d, ƴ→y, ñ/ɲ/ny folded, apostrophes
  removed), because references themselves drop hooks [M]; French-span accuracy.
- **References need a human.** No real-clip Pulaar transcript exists to score against. The §7.3
  linguist transcribes the 40 clips (decision 1); without that, only cross-system agreement is
  available.

---

## 5. LLM quality tier and translation

**Recommendation: the tier-3 process (frontier writer plus a review step on every shared item),
without the "beta" label, and with generation constrained to attested material** *(judgement)*.
This is stricter than Somali's tier 2.

**Why, from evidence:**
- **Web text is tiny:** 0.02–2.2 MB per Fula variety in FineWeb-2 and 80 KB of clean MADLAD
  text [M]; by comparison Somali has 368.8M words [V-doc]. Models have seen little Pulaar.
- **Measured MT into Fula is poor:** NLLB 23.9 chrF++ [V-doc]. Round 4b found Claude at
  19–23 chrF++ into Nigerian Fulfulde, writing "mixed Pulaar/Adamawa forms" when the variety was
  not named, with folding the hooks adding only about 2 points. Final figures [M: round4b]:
  **23.1 chrF++ (20.3–26.1)** when asked for Nigerian Fulfulde, **19.1 (17.6–20.7)** unprompted;
  NLLB-600M 19.0 / 15.6. The FLORES references themselves use the hooks sparsely (101 hooked
  letters in 40 references against about 320 in system outputs) and carry Hausa loans, so the
  metric is noisy, but even allowing for that Fula is the weakest text language Okiri has
  measured, below Yoruba in round 4.
- **No Pulaar test set exists.** FLORES has only `fuv_Latn` [V-doc]. Belebele has `fuv_Latn`
  [V S24], AfroBench includes Nigerian Fulfulde [V S24], and IrokoBench has no Fula [V S24].
  Every public LLM number for "Fula" is about Nigerian Fulfulde.

**Typical failures to expect** [I]:
- **variety mixing** (Pulaar *ina* with Eastern *ɗon* and *ha*), as round 4b observed;
- wrong class articles and agreement;
- missing or wrong mutation;
- the wrong voice (active for middle);
- dropped hooks;
- French calques.

**What this means here:**
1. **Native-written few-shots per content type** (vlog dialogue, news retelling, Kiri chat), from
   the linguist (§7.3) or, without the linguist, only sentences attested in Kallaama, ARPRIM and
   W text.
2. **A Pulaar consistency gate** on every generated item, before it is cached or shown:
   - **lexicon attestation:** every word must occur in the Pulaar corpus or the ARPRIM list;
   - **variety check:** Eastern and Pular markers flagged in Pulaar items (*ɗon*, *ha nder*, *be*);
   - **class agreement:** the article and pronoun must match the noun's class, checked by the
     analyser;
   - **round trip:** back-translation by a second model family, compared with the intent;
   - **perplexity:** an n-gram model on Kallaama and the pool transcripts.
3. **Per-learner rewrites are restricted** to recombining reviewed sentences and the learner's
   known lemmas (`launch-languages.md` §2.4), never free generation.
4. **News:** Okiri retells French news in Pulaar only from a reviewed template set at A2–B1, and
   uses RFI Fulfulde audio with Okiri captions above B1 *(judgement)*.

**Without a human, generated-text quality cannot be measured.** The automated gates catch invalid
text, not unnatural text. The §7.3 linguist rates 100 generated items to calibrate them.

**To measure in LX-2:** a Pulaar check of 50 sentences both ways against linguist references, and a
50-item linguist naturalness rating (1–5). Target ≥ 4 before the review step can be sampled
instead of total.

---

## 6. Cultural sensitivity and community partners

**Sensitivity notes** [I unless stated]:
- **Herder–farmer conflict and the stigma on Fulani.** Violence between herders and farmers in
  Nigeria, Mali and Burkina Faso, and armed groups that recruit among Fulɓe, have made "Fulani" a
  target of collective blame. A Ghanaian chapter of Tabital Pulaaku has called for investigation of
  atrocities against Fulɓe [V S25].
  - Never auto-publish security or conflict stories (`social-checks` never-auto list).
  - Never frame Fulɓe as herders or as a threat; no violent footage.
- **Mauritania.** The 1989 events and expulsions, and slavery and its descendants, are live
  political issues for Haalpulaar'en [I]. Never auto-publish; attribute every claim.
- **Guinea.** Politics often splits along Fula and Malinké lines [I]. Never auto-publish political
  content; label state media.
- **Status groups and lineage.** Fuuta Tooro society has inherited occupational and status groups
  (nobles, griots, artisans, descendants of slaves) [I]. Okiri never asks about them, never jokes
  about them, and teaches them for recognition only (`status-and-lineage-awareness`).
- **Family names and joking relationships.** Family names (Diallo, Bah, Sow, Barry, Ka ...) carry
  social meaning, and joking relationships (between some family names, between cousins, and
  between Fulɓe and Seereer) are a source of humour [I]. Content may show the joking as culture;
  Kiri never uses it to tease a learner.
- **Pulaaku.** The code of reserve, patience and good sense shapes politeness: no blunt refusals,
  no open displays of anger or hunger [I] (`pulaaku-and-indirectness`).
- **Religion.** Fulɓe are overwhelmingly Muslim, and Fuuta Tooro and Fuuta Jallon were centres of
  Islamic scholarship [I]. Religious formulas are taught respectfully; Qur'anic text is never a
  teaching example or a joke; scenarios avoid alcohol, pork and dating. Ramadan and the two Eids
  matter for marketing timing.
- **Variety pride.** Pular, Pulaar and Fulfulde speakers each call theirs the real Fula [I]. Okiri
  never says another variety is wrong, accepts Pular everywhere, and names its choice "Pulaar", not
  "proper Fula".
- **ADLaM.** It carries identity weight for many Pular speakers [I]; mention it with respect even
  though the course is in Latin script.
- **Heritage shame.** As in Somali, Kiri must never mock weak Fula; celebrate what the learner
  understands.
- **Gender.** Address forms do not vary much by gender [I], but scenarios follow local norms.

**Community partners worth approaching** [I unless stated]:
- **Language bodies and literacy movements:**
  - **ARPRIM** / Fedde Ɓamtaare Pulaar (Mauritania), publisher of the terminology and parallel
    corpus on Hugging Face and of pulaar.org [V S17, S20]: terminology, reading texts, licences;
  - the Senegalese Pulaar literacy association (*Kawtal Ɓamtaare Pulaar* or similar) [I, name to
    check];
  - the ADLaM organisation (*Winden Jangen ADLaM*) for Pular learners [I].
- **Pan-Fula:** **Tabital Pulaaku International**, founded in 2002 in Mali, with chapters in about
  27 countries [V S25]: partner for naming, the variety policy and diaspora reach.
- **Research and data:**
  - the **Kallaama** authors (Gauthier, Ndiaye, Guissé) [V S15];
  - **AIMS Senegal** (WAXAL Pular and Wolof TTS) [V S9];
  - **Cawoylel** (Fula speech datasets and models on Hugging Face) [V S14];
  - the author of the Pulaar Omnilingual fine-tune (`guizme`), whose training data is not released
    [V S14];
  - Université Cheikh Anta Diop (Dakar) and Université Gaston Berger (Saint-Louis) linguists;
    INALCO (Paris), which teaches Peul [I].
- **Creators:** Oolel, LEARN PULAAR (FULANI), Foutah Kids TV, Fûtnews Pulaar (§3.1).
- **Data:** Mozilla Common Voice. `ff` and `fuf` have 0 hours and are not open for recording
  [V S26]; sponsoring a Pulaar sentence set and opening `fuc` would give back CC0 data.

---

## 7. Risks, and what full launch needs

| Risk | Impact | Mitigation |
|---|---|---|
| **Generated Pulaar unreliable** (tiny web text; chrF++ about 20 [V-doc]) and **no native reviewer** (owner constraint) | Wrong classes, mixed varieties and French calques in shared content; heritage learners notice at once | Constrained generation, attested-only lexicon, five automated gates (§5); the §7.3 linguist calibration; learner reports |
| **No captions anywhere; vendor accuracy unknown on real Pulaar** [V] | Every feed clip needs Okiri's transcript; wrong taps | Bake-off, two-recogniser agreement, confidence labels; own fine-tune on Kallaama plus checked captions |
| **Variety mismatch in every public benchmark** (FLEURS and FLORES are Eastern [M, V-doc]) | Misleading "Fula" numbers; a writer that drifts to Eastern forms | Pulaar-only test sets; variety gate; label every clip by variety |
| **No native voices** (ElevenLabs v4 has the language, but no library voices) [V] | Unrated accent; every character the same | 3–4 designed voices, rated by the linguist; optional commissioned performer (§7.3) |
| **No pronunciation vendor** [V] | Less exact feedback | Own GOP; hooks and prenasalised stops first; tolerant on length |
| **No analyser; mutation and classes** | Noisy counts and taps; weak grading | Rule-based analyser checked on 500 linguist-verified forms |
| **Thin news and podcast supply** [M] | News feed type depends on Okiri's retelling | RFI audio with own captions; reviewed templates (§5) |
| **Licences** ⚑ | WAXAL (CC BY-SA), MMS (NC), community sets without licences, ARPRIM terms without a stated licence | Use only ✓ items in §7.1 for anything shipped; ask the rest |
| **Political and security sensitivity** [I] | Brand harm in a stigmatised community | Never-auto lists; neutral framing; attribution |
| **Variety pride** [I] | Pular and Fulfulde speakers feel excluded | Accept Pular everywhere; name the choice; Pular track as an option |

**Full launch needs, and none of these exist yet:**
1. The owner decisions in §7.3, above all the paid linguist.
2. The caption bake-off with human references, the caption pipeline and a `ff` entry in
   `speak.routing.recognisers`.
3. The normaliser, the analyser, the span tagger and the spoken frequency list.
4. The constrained writer and the five automated gates.
5. A variety-labelled channel and news allowlist.
6. Three to four designed voices and Kiri's voice.
7. The own pronunciation scorer.
8. The own turn-based call loop for Kiri (Agents do not take `ff`).
9. Content for 207 concepts with attested or linguist-verified forms.
10. Store listing and social accounts in Pulaar, French and English.

### 7.1 Gap-closing resources

Everything found today that could help. Commercial use: **✓** allowed; **⚑** blocked, share-alike
or unclear.

**Speech data**

| Resource | What it is | Licence | Size and quality evidence | Gap it closes |
|---|---|---|---|---|
| **Kallaama Pulaar** (OpenSLR SLR151) https://openslr.org/151/ | Spontaneous agricultural radio, focus groups, voice messages, interviews (Senegal); Lacuna Fund, 2023 | CC BY 4.0 ✓ [V S15] | 32 h Pulaar, 11 h expert-checked; text corpus 742,024 words; 3.1 GB [V S15] | Spontaneous-speech fine-tuning (the weak spot of the best model); test set; text for the frequency list |
| **Omnilingual ASR corpus** https://huggingface.co/datasets/facebook/omnilingual-asr-corpus | Spontaneous answers to prompts, eight Fula varieties | CC BY 4.0 ✓ [V S10] | `fuc` 14.8 h, `fuf` 13.8 h, `fui` 15.4 h, `ffm` 10.5 h, `fuh` 10.3 h, `fue` 9.7 h, `fuv` 7.0 h, `fuq` 4.1 h [M]; `fuc` mixes in Eastern forms [M] | Fine-tuning; Pular data; variety classifier |
| **WAXAL `ful_asr`** https://huggingface.co/datasets/google/WaxalNLP | Image-prompted natural speech, Digital Umuganda | CC BY-SA 4.0 ⚑ [V S9] | 19,132 train, 2,358 dev, 2,391 test labelled clips (163 test speakers), 76,946 unlabelled; 29 GB [M]. **Eastern Fulfulde** (Nigeria and Cameroon forms) [M]; inconsistent spelling [M] | Eastern recognition; self-supervised pre-training on the unlabelled part |
| **WAXAL `ful_tts`** (same card) | Studio readings, AIMS Senegal per a dataset that reuses it [V S14] | CC BY-SA 4.0 ⚑ [V S9] | 3,878 clips, 4.5 GB; **8 speakers, not single-speaker**; **47% of 800 sampled rows have no text** [M]; Senegalese Pulaar [M] | Own Pulaar voice (after cleaning); pronunciation references |
| **WAXAL `fuf_tts`** (files only) | Files in the repository; the README config is commented out [V S9] | CC BY-SA 4.0 ⚑ | 28 parquet files, about 5.4 GB [M]; variety not checked (the viewer does not serve it) | Possibly a second TTS voice; check first |
| **FLEURS `ff_sn`** | Read Wikipedia sentences | CC BY 4.0 ✓ [V-doc] | 17.5 h, 1,972 sentences [M]; **Eastern Fulfulde** [M] | Eastern test set only |
| **Common Voice** | Crowd read speech | CC0 ✓ | `fub` (Adamawa) 14 h, 21 speakers; `fue` (Borgu) 11 h, 10 speakers; `ff` and `fuf` 0 h, not open [V S26] | Eastern recognition data; sponsor `fuc` |
| **tekkilab/pulaar-annotation-200h** https://huggingface.co/datasets/tekkilab/pulaar-annotation-200h | A queue of Kallaama and WAXAL audio with draft transcripts for correction | CC BY-SA 4.0 ⚑; drafts are not references [V S14] | 127.6 h uploaded [V S14] | Evidence that others are building Pulaar references; a possible collaboration |
| **labari-voice/pulaar-speech-senegal** https://huggingface.co/datasets/labari-voice/pulaar-speech-senegal | Contract-recorded Pulaar speech with transcripts and translations | Commercial licence on request ✓ (paid) [V S14] | Size not stated | A paid, licensed alternative for ASR and TTS data |
| **Community sets** (`cawoylel/OpenFulaSpeechCorpora`, `Pullo-Africa-Protagonist/*`, `ngia/ASR_pulaar` (CC BY 4.0), `abdouaziz/*`) | Scraped and aligned Fula speech, several varieties | Mostly not stated ⚑; `ngia/ASR_pulaar` CC BY 4.0 ✓ [V S14] | OpenFula 23.3K rows, "raw" automatic alignment, noisy by the maintainers' own account [V S14]; ASR_pulaar 17,253 rows [V S14] | Extra fine-tuning data after a provenance check |
| AfriSpeech, NaijaVoices, BibleTTS, Lacuna Fund (other than Kallaama), Ethiopian and Eritrean sets | — | — | No Fula found [I; Lacuna by search V] | — |

**Models (open checkpoints)**

| Model | Licence | Evidence | Gap it closes |
|---|---|---|---|
| **guizme/pulaar-asr-omniasr-ctc-1b** | Apache-2.0 ✓ (training data not released) | Fuuta Tooro Pulaar: CER 6.3, WER 28.1 greedy (5.4 / 22.0 with the authors' unreleased LM); Kallaama CER 31.7, WER 76.8 [V S14] | **Best base for captions and GOP on Pulaar**; fine-tune further on Kallaama |
| Omnilingual ASR 1B (Meta) | Apache-2.0 ✓ | Published CER: `ful` 7.4, `fuc` 32.2, `fub` 5.2, `fue` 9.3, `fuq` 27.3, `fuv` 23.2 [V S8] | Base model; Eastern recognition |
| **abdouaziz/pulaar-V2** | Apache-2.0 ✓ | Best on Kallaama spontaneous speech (CER 17.9, WER 36.0), weak on read speech [V S14] | Second recogniser for agreement on radio-style speech |
| cawoylel/fula-whisper-medium | Apache-2.0 ✓ | WER 20.1 on its own multi-variety set; 36.0 WER on the Pulaar test above [V S14] | Third opinion |
| Baamtu/whisper-pular-ggml-q5 | MIT ✓ | Pular whisper-small for mobile, "WER ~19%" self-reported [V S14] | On-device Pular option, if verified |
| YUXCulturalAILab/wav2vec_pular_maternalhealth | Apache-2.0 ✓ | 754 recordings, WER 28.8 in its domain [V S14] | Narrow domain only |
| BuzzASR/fulah (Whisper large-v3) | MIT ✓ | FLEURS (Eastern) WER 48.0, CER 16.0 [V S14] | Weak |
| SalimDiallo/mms-1b-pular-asr; Modoousthra/pular-fuuta-jaloo NLLB models | CC BY-NC ⚑ [V S14] | — | Not usable |
| AIHubSN/Kiriku-Pulaar-TTS; guizme/pulaar-tts-chatterbox-hammadi | Gated; licence not shown ⚑ [V S14] | The second is named after a person: likely a single real speaker's voice | Ask; never ship a real person's voice without a release |
| MMS-1b-all `ful`, MMS-TTS `ful` | CC BY-NC ⚑ | 46.4% WER on Eastern FLEURS [V-doc] | Measurement only |
| morlayecis0003 and alioumhamid NLLB Pulaar fine-tunes | Not stated ⚑ (NLLB base is CC BY-NC ⚑) [V S14] | — | Not usable |

**Commercial and regional vendors**

| Vendor | Fula offer | Pricing (public) | Gap it closes |
|---|---|---|---|
| ElevenLabs | TTS Eleven v4 and v4 Turbo "Fula (Pulaar)"; Scribe "Fulah (ful)", no accuracy tier; Agents: `ff` not in Okiri's accepted list [V S2, S3, S23] | Existing Okiri plan; Scribe $0.20 per audio hour [V-doc: `launch-languages.md`] | Main TTS; a caption candidate |
| Google Cloud | Speech-to-Text `chirp_2` `ff-SN` (asia-southeast1, europe-west4); Translate NMT "Fulfulde" `ff`; Gemini TTS "Nigerian Fulfulde" [V S5, S12, S16] | About $0.016 per minute for STT [I, `language-expansion.md`] | Caption candidate; MT cross-check |
| Microsoft Azure | LLM Speech `ff-SN` batch only; no TTS; no pronunciation assessment [V S6] | Per audio hour [I] | Caption candidate |
| Intron (Sahara) | "Fulani" in one press list of supported languages, missing from another; "Nigerian Fulfulde" in a TechCabal report [V S27, press] | Not public | Possibly Eastern; ask for a Pulaar demo |
| Soynade Research | Says it has released Fula translation and speech-recognition models and runs a pay-as-you-go API; no licence, link or price given [V S27] | Not public | Ask |
| Andakia (AWA) | Wolof voice; Pulaar "planned" [V S27, press] | — | Watch |
| Spitch, Lelapa AI, Lesan AI, GhanaNLP (Khaya), AWS, Deepgram | No Fula found [V S4, S7, S27] | — | — |
| labari | Paid Pulaar speech dataset with a commercial licence [V S14] | On request | Licensed data |

**Text, lexicon and tools**

| Resource | Licence | Size and evidence | Gap it closes |
|---|---|---|---|
| Kallaama Pulaar text corpus | CC BY 4.0 ✓ | 742,024 words [V S15] | **Main open text** for attestation, the n-gram gate and the analyser lexicon |
| ARPRIM French–Pulaar sentences | CC BY 4.0 ✓ | 1,708 pairs, about 92,000 French words [V S17] | Formal register few-shots; MT test set |
| ARPRIM terminology (*Saggitorde*) | Licence not stated ⚑ | 8,422 terms in 16 domains, 1,982 with English [V S17] | B2+ terminology; ask for a licence |
| OPUS en–ff | Per corpus ⚑ | NLLB mined 1,484,217 pairs (noisy), CCAligned 73,022, Mozilla-I10n 29,843, wikimedia 23,533, XLEnt 7,135, translatewiki 1,030; no subtitles, no Tatoeba [M S28] | Glossary candidates; not for training a shipped model without a licence check |
| FineWeb-2, MADLAD-400, CC-100 | ODC-By ✓ (FineWeb-2, MADLAD) | Tiny (§2.1) [M] | Attestation only |
| Dictionaries | Webonary Pular (Fuuta Jallon, online) ⚑ terms unknown; Niang's Pulaar–English dictionary (about 30,000 entries, print) ⚑; Peace Corps Pulaar manual and Pular learner's guide (public US government works [I]) [V S22] | — | Form look-up (not copying); learner material |
| Morphological analysers, taggers | None found for any variety; one 2025 paper builds a tagging corpus for Adamawa Fulfulde [V S22] | — | **Gap: build Okiri's own** |
| Diacritizers, tone restorers | Not needed (no written tone) [I]; a **hook restorer** is needed (b→ɓ, d→ɗ) | — | Build with the normaliser |
| Romanisation and transliteration | ADLaM ↔ Latin is a one-to-one mapping in principle [I]; tools exist in the ADLaM community [I] | — | An ADLaM track if decision 6 is taken |
| Fonts | Latin Extended-B letters in system fonts [I]; Noto Sans Adlam for ADLaM [I] | OFL ✓ [I] | No gap for Latin |
| Keyboards | Gboard: "Fula, Latin" and "Fula, Adlam" [V S19]; iOS: no system Fula keyboard, third-party Bindirgal [V S19] | — | Okiri letter bar for ɓ ɗ ƴ ŋ ñ |

**LLM support signals**

| Signal | Finding |
|---|---|
| FLORES-200, NLLB | `fuv_Latn` (Nigerian): chrF++ 23.9 into Fula, 33.5 from Fula [V-doc] |
| Round 4b | Claude 23.1 (20.3–26.1) chrF++ into `fuv_Latn` when asked for Nigerian Fulfulde, 19.1 unprompted (mixed varieties); NLLB-600M 19.0 / 15.6 [M: round4b]. No Pulaar or Pular benchmark |
| AfroBench | Includes Nigerian Fulfulde; per-language table not read [V S24] |
| Belebele | `fuv_Latn` available (evaluation use) [V S24] |
| IrokoBench | No Fula [V S24] |
| Community fine-tunes | A Mistral fine-tune for Wolof and Pulaar statistics (`soukeye44`), NLLB fine-tunes for Pulaar and Pular, all small or NC [V S14] |

**Community and organisations:** see §6.

### 7.2 Gap table

| Gap | Best available fix | Cost / effort [I] | Residual risk |
|---|---|---|---|
| **Variety choice** | Pulaar reference, Pular accepted, others recognised (§1.1) | Owner decision | Low–medium: Pular-speaking learners may feel second |
| **Caption accuracy on real Pulaar** | Bake-off; the Pulaar Omnilingual fine-tune plus `pulaar-V2` and a vendor as agreement; confidence labels | 5–7 days plus vendor cost about $1 per audio hour | **High** until linguist references exist; then medium |
| **Own ASR (lasting asset)** | Fine-tune the Pulaar Omnilingual model on Kallaama (CC BY) plus Omnilingual `fuc`/`fuf` (CC BY) plus checked pool captions | 10–15 days plus GPU (one RTX 4090-class card trained the published model in 28 minutes [V S14]) | Medium: spontaneous speech is the hard part |
| **Live learner ASR** | `chunked` on the own model | 2–3 days after the model | Medium: no vendor streaming |
| **Kiri calls** | Own turn-based loop (shared with ln, ht and others) | Shared; 2–3 days for `ff` | Medium: latency |
| **TTS voices** | 3–4 designed ElevenLabs v4 voices; own voice on cleaned WAXAL `ful_tts` if CC BY-SA is accepted | 2–4 days; own voice 8–12 days | Medium: accent unrated without the linguist |
| **Pronunciation scoring** | Own GOP on the Pulaar model; hooks and prenasalised stops first | 6–10 days | Medium: length and ŋ are the model's weakest letters [V S14] |
| **Frequency list** | Analyser plus Kallaama, Omnilingual and pool transcripts | 10–14 days (analyser included) | Medium |
| **Generated-text quality** | Constrained writer, five gates, attested lexicon | 6–8 days | **High without a human**: the gates catch invalid text, not unnatural text |
| **Few-shots, map verification, real-clip references** | **Paid linguist one-off (§7.3)** | 12–15 linguist days | Low with it; high without |
| **News supply** | RFI audio with own captions; reviewed retelling templates | 3–4 days | Medium |
| **Allowlist** | Automated language and variety check, licence screen | 2–3 days | Low–medium |
| **Sensitivity** | Never-auto list, neutral framing | 1 day | Medium |

### 7.3 Owner decisions (where a human is genuinely needed)

1. **One paid professional Pulaar linguist, one-off, about 12–15 days** *(recommended; the
   cheapest compliant option; not a standing panel)*. A fixed scope:
   - verify the concept map's [I] forms and judgement calls 1–9 (3 days);
   - verify 500 analyser forms (1–2 days);
   - write about 40 few-shot examples across content types (2–3 days);
   - transcribe 40 real Pulaar clips as WER references for the bake-off (2–3 days);
   - rate 100 generated items and 20 TTS samples (1–2 days);
   - check the A1–A2 core content once before launch (2 days).

   Cost: about $2,500–5,000 at West African or French professional rates [I; get quotes, for
   example through university language departments in Dakar or Saint-Louis, or INALCO-trained
   translators in Paris]. This is more than Zulu's 6–8 days, because Fula's generated text and
   captions have no other check. **Without it, a full launch is not feasible to the standard the
   owner set**; Okiri could launch only a smaller, human-sourced course.
2. **The reference variety:** Pulaar (recommended) or Pular. Pular means ElevenLabs' Pulaar voice
   is used for a sister variety, open ASR data is thinner, and no Pular test set exists.
3. **Share-alike data:** whether to fine-tune an own voice on WAXAL `ful_tts` (CC BY-SA), and
   whether to use the WAXAL ASR data.
4. **Commissioned voice (optional):** one professional Pulaar voice actor under a commercial
   release, for Kiri's voice or an own VITS voice; about $500–1,500 [I]. A performer, not a
   reviewer, and not an AI likeness of a public figure.
5. **Licensing asks:** ARPRIM (terminology licence and partnership); the author of the Pulaar
   Omnilingual fine-tune (training data, LM, collaboration); Soynade and Intron (Pulaar demos and
   terms); labari (price for licensed Pulaar data); AIMS Senegal (`fuf_tts` provenance).
6. **ADLaM:** whether to add an ADLaM reading track for Pular learners later.
7. **An ElevenLabs Agents test** with `ff` (an account change, not made here).
8. **Common Voice:** optionally sponsor a Pulaar (`fuc`) sentence set.

### 7.4 Verdict

**Full launch is not feasible now. It is feasible for Pulaar with work (about 95–140 working days,
§8) and two owner decisions: the paid linguist (decision 1) and the own caption model.**
- **What the round-4b measurements say** [M: round4b]: on the only variety that can be measured
  (Nigerian Fulfulde), LLM text is 19–23 chrF++ and zero-shot open ASR is 46–59% WER. Neither is
  at full-launch level, and Pulaar itself is unmeasured on both. The numbers support this
  verdict; they do not support launching on automated checks alone.
- **Feasible now:** a Pulaar voice (ElevenLabs v4, designed voices), batch recognition candidates
  (Google, Azure, Scribe, open models), a real drama, film, sport and music feed, translation
  cross-checks.
- **Feasible with work:** captions on every clip through Okiri's own pipeline, the analyser and
  frequency list, the constrained writer and its gates, the pronunciation scorer, Kiri's call loop,
  and content for 207 concepts.
- **Not feasible without a human** (decision 1): trustworthy generated Pulaar, WER references for
  real speech, and a native check of the voices and the map. Fula's web text is the thinnest of
  any language Okiri has studied, so the automated gates have little to stand on.

Compared with the other two languages of this round, Fula needs more than isiZulu (captions, a
live vendor and an analyser exist there) and has a stronger speech base than Kikongo (a commercial
voice and open Pulaar models exist here) [I].

---

## 8. Build checklist (in order, with effort)

Effort is in engineer days unless stated, a rough planning figure [I].

| # | Step | Effort | Depends on |
|---|---|---|---|
| 1 | **Owner decisions** in §7.3; if approved, book the linguist | — | — |
| 2 | **Add `ff` to the language config** (device `TargetLanguageConfig`, server `CONFIG.languages`): Latin script with hooked letters, no written tone, normaliser and hook restorer on, French-span handling on, Pular variants accepted; a letter bar for ɓ ɗ ƴ ŋ ñ | 2–3 days | — |
| 3 | **Normaliser, hook restorer, span tagger** | 4–5 days | — |
| 4 | **Pulaar analyser** (classes, mutation, voices, extensions); check on 500 linguist-verified forms | 8–12 days | 3; linguist |
| 5 | **Channel and news allowlist** from §3 with the automated language and variety check and the licence screen | 2–3 days | 3 |
| 6 | **Caption bake-off (LX-2)** on 40 real clips (linguist references), 20 Pular clips, 40 Kallaama and 40 FLEURS utterances | 3–4 days | 5; linguist |
| 7 | **Own caption model:** fine-tune the Pulaar Omnilingual model on Kallaama, Omnilingual `fuc`/`fuf` and checked captions; re-run step 6 | 10–15 days plus GPU | 6 |
| 8 | **Caption pipeline:** winner plus second recogniser, LLM correction constrained to attested words, confidence labels | 5–7 days | 7 |
| 9 | **Frequency list:** filtered Omnilingual `fuc`, Kallaama and the first 300–500 pool transcripts | 4–6 days | 4, 8 |
| 10 | **Constrained writer and the five gates** (§5); linguist few-shots | 6–8 days | 4, 9; linguist |
| 11 | **Voices:** design 3–4 ElevenLabs v4 voices, linguist rating, choose Kiri's voice | 2–4 days | linguist |
| 12 | **Kiri call loop for `ff`** on the shared turn-based loop; `speak.routing.recognisers.ff = chunked` after a 50-attempt learner test | 3–5 days | 7, 11 |
| 13 | **Grader:** class-level matchers, mutation rule, hook and variant tolerance, Pular acceptance, French-span rules | 6–8 days | 4 |
| 14 | **Concept bundle and content:** load the 207-row bundle; author A1–B1 first (135 concepts), then B2–C2 | 20–30 days of authoring | 10, 13 |
| 15 | **Pronunciation card:** lexicon with hooks, prenasalised stops, length and double consonants; GOP on the own model; Fuuta Tooro reference audio | 6–10 days | 7, 11 |
| 16 | **Heritage placement check** | 2–3 days | 13, 14 |
| 17 | **Marketing:** per-language accounts (Pulaar with French and English), first `social-news`, `social-song` and `social-phrase` items through `social-checks`; store listing | 3–5 days | 5, 11 |
| 18 | **Launch audit:** gate report on a sample of every content type; sensitivity rules; linguist check of the A1–A2 core | 2–3 days | all |

**Rough total:** about 95–140 working days in parallel tracks, plus 12–15 linguist days [I]. Fula
costs more than Somali mainly because of captions (steps 6–8), the analyser (step 4) and the
constrained writer (step 10).

---

## 9. Sources (read 8 December 2026)

| Key | Source |
|---|---|
| S1 | YouTube Help, "Use automatic captioning" (language list without Fula, Wolof or Hausa): https://support.google.com/youtube/answer/6373554 |
| S2 | ElevenLabs speech-to-text (Scribe lists "Fulah (ful)"; no accuracy bucket given): https://elevenlabs.io/docs/capabilities/speech-to-text |
| S3 | ElevenLabs models ("Fula (Pulaar) (ff)" in Eleven v4 and v4 Turbo only): https://elevenlabs.io/docs/models |
| S4 | Deepgram models and languages (no Fula): https://developers.deepgram.com/docs/models-languages-overview |
| S5 | Google Cloud Speech-to-Text supported languages (`ff-SN` "Fulah (Senegal)", `chirp_2`, asia-southeast1 and europe-west4): https://docs.cloud.google.com/speech-to-text/docs/speech-to-text-supported-languages |
| S6 | Azure Speech language support (`ff-SN` in Azure LLM Speech transcription only; no Fula TTS row seen; pronunciation assessment without `ff`): https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support |
| S7 | AWS Transcribe supported languages (no Fula; Wolof batch only): https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html |
| S8 | Omnilingual ASR per-language CER table (`ful` 150.5 h, CER 7.4; `fuc` 29.0 h, 32.2; `fub` 5.2; `fue` 9.3; `fuq` 27.3; `fuv` 23.2): https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/per_language_results_table_7B_llm_asr.csv; language ids (`fub`, `fuc`, `fue`, `ful`, `fuq`, `fuv`; no `fuf`, no `ffm`): https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/src/omnilingual_asr/models/wav2vec2_llama/lang_ids.py |
| S9 | WAXAL dataset card and file tree (`ful_asr` by Digital Umuganda, `ful_tts` and the commented-out `fuf_tts`, providers and licences): https://huggingface.co/datasets/google/WaxalNLP; text sampled through https://datasets-server.huggingface.co/ [M] |
| S10 | Omnilingual ASR corpus (CC BY 4.0; Fula folders `ffm`, `fuc`, `fue`, `fuf`, `fuh`, `fui`, `fuq`, `fuv`; hours from the viewer statistics) https://huggingface.co/datasets/facebook/omnilingual-asr-corpus [M] |
| S11 | ElevenLabs voice library, searched through the ElevenLabs connector (`languages: ff`: none; text searches "Fula" and "Pulaar": no Fula voice); read-only, no credits |
| S12 | Gemini speech generation languages ("Nigerian Fulfulde", Gemini 3.8 Flash and Flash-Lite TTS): https://aistudio.google.com/docs/speech-generation |
| S13 | MMS-1b-all model files (adapter `ful` only) https://huggingface.co/api/models/facebook/mms-1b-all; MMS-TTS `facebook/mms-tts-ful` (exists; `fuc`, `fuf`, `fuv`, `ffm`, `fub`, `fue`, `fuh`, `fuq` return no public repository) |
| S14 | Hugging Face model and dataset cards read today: `guizme/pulaar-asr-omniasr-ctc-1b` (and its comparison table), `cawoylel/fula-whisper-medium`, `abdouaziz/pulaar-V2`, `Baamtu/whisper-pular-ggml-q5`, `YUXCulturalAILab/wav2vec_pular_maternalhealth`, `BuzzASR/fulah`, `Leonel-Maia/Wav2vec2-fula`, `ngia/whisper-small-pulaar`, `asr-africa/wav2vec2-xlsr-fula-google-fleurs-5-hours-plus-lm`, `SalimDiallo/mms-1b-pular-asr`, `Modoousthra/pular-fuuta-jaloo-*`, `AIHubSN/Kiriku-Pulaar-TTS`, `guizme/pulaar-tts-chatterbox-hammadi`, `tekkilab/pulaar-annotation-200h`, `labari-voice/pulaar-speech-senegal`, `cawoylel/OpenFulaSpeechCorpora`, `ngia/ASR_pulaar`, `soukeye44/*`, `morlayecis0003/*`; Hugging Face model and dataset search for fula, pulaar, fulfulde, pular, fulani, adlam |
| S15 | Kallaama: OpenSLR SLR151 https://openslr.org/151/; paper https://arxiv.org/abs/2404.01991 (RAIL 2024); Zenodo https://zenodo.org/records/10892569 |
| S16 | Google Cloud Translation languages ("Fulfulde" `ff`, NMT only, not the Translation LLM): https://docs.cloud.google.com/translate/docs/languages |
| S17 | ARPRIM on Hugging Face: https://huggingface.co/datasets/ARPRIM/Pulaar_Dictionary (8,422 terms, version 8 December 2026) and https://huggingface.co/datasets/ARPRIM/pulaar_fulfulde (1,708 pairs, CC BY 4.0) |
| S18 | R. Ishida, Fula (Latin) orthography notes: https://r12a.github.io/scripts/latn/ff |
| S19 | Gboard supported languages ("Fula, Latin", "Fula, Adlam") via https://support.google.com/gboard/answer/6380730 and Google's Gboard blog; App Store listings for Bindirgal (Pulaar keyboard) and Tappirgal Adlam; Microsoft and ADLaM press release (Globe and Mail) |
| S20 | YouTube channel pages and search pages read by script (subscriber and video counts, first-page views); RFI Fulfulde press coverage (AFD, Sahara Reporters, RFI advertising sheet 2026); Fondation Hirondelle (Studio Kalangou, Studio Tamani); USAGM press on VOA Fulani; pulaar.org, studiokalangou.org, studiotamani.org and ndarason.com read for title and headlines |
| S21 | Wikipedia: Fula language, Pulaar language, Pular language, Nigerian Fulfulde, Fula alphabets (https://en.wikipedia.org/wiki/Fula_language and linked pages): speaker figures from Ethnologue, varieties, intelligibility, orthography history, ADLaM [V, secondary] |
| S22 | Dictionaries and tools: Lexilogos Fula page https://www.lexilogos.com/english/fula_dictionary.htm; Webonary Pular https://www.webonary.work/pular/; Peace Corps Pulaar manual (ED 290 339); a 2025 Adamawa Fulani tagging-corpus paper (Science Publishing Group, AJAI); search for Fula analysers and treebanks (none found) |
| S23 | Okiri `backend/supabase/functions/_shared/config.ts`, `speak.routing` (`agentLanguages` without `ff`; no `ff` recogniser), read only |
| S24 | IrokoBench (https://arxiv.org/abs/2406.03368; no Fula); AfroBench (https://arxiv.org/abs/2311.07978; Nigerian Fulfulde in the language table); Belebele dataset card (`fuv_Latn`) |
| S25 | Tabital Pulaaku International: AllAfrica (October 2026 election), The Standard and The Point (Gambia), GNA (Ghana chapter) |
| S26 | Common Voice language statistics (`ff` 0 h; `fuf` "Pular Guinea" 0 h; `fue` 11 h, 10 speakers; `fub` 14 h, 21 speakers): https://commonvoice.mozilla.org/api/v1/stats/languages |
| S27 | Vendors: Intron Sahara (africa.com and IT News Africa lists with "Fulani"; TechCabal March 2026); Soynade Research (Karma project page); Andakia AWA (TRT Afrika); Spitch (TechCabal, LiveKit plugin); GhanaNLP Khaya (App Store, arXiv) |
| S28 | OPUS API, English–Fula (`en`–`ff`) corpora: https://opus.nlpl.eu/opusapi?source=en&target=ff&preprocessing=xml&version=latest |
| — | Repository: `docs/african-languages.md` (Fula rows), `docs/omnilingual-vs-mms.md`, `docs/language-expansion.md`, `docs/language-opportunity-research.md` (Fula row), `docs/launch-languages.md` (§2.2–2.5), `docs/languages/README.md`, `docs/languages/so.md` and `hi.md` (format), `docs/curriculum/ff.md`, `ios/tools/language-readiness/round4b/RESULTS.md` (final, 8 December 2026) |

**Method.** Downloads (transcript text through the Hugging Face viewer API, FLEURS TSVs, the
Omnilingual CSV and id list, Common Voice statistics, OPUS listings, YouTube search and channel
pages, vendor documentation) went into a session scratch folder, were treated as untrusted data and
were parsed only, with `python3 -I`. No audio was downloaded and no model was run. Nothing in the
repository changed except this file and `docs/curriculum/ff.md`.
