# Hausa (`ha`): launch readiness brief

**Status:** for owner review, 8 December 2026. Documents only; nothing here changes code.
The concept map is `docs/curriculum/ha.md` (197 concepts, A1–C2, passes `validate.py`).

**Why this brief exists.** Hausa is one of five languages "under measured review (not yet on
the list)" (`docs/redesign-pass3-notes.md`), with Amharic, Yoruba, Tigrinya and Oromo. The
owner asks how well Okiri could serve it **at full launch level** (no beta label, content as
immersive as French or Spanish), and what is available online to close each gap. Owner
constraints applied throughout:
- **no native or volunteer reviewer panel**: where a gap cannot be closed without a human
  expert, this brief says so and proposes the cheapest compliant option as an owner decision;
- **no AI likeness of real people** (voices, faces);
- **licences must allow commercial use**, or are flagged.

A separate agent measured ASR, writing (LLM/MT) and TTS availability for the five languages this
round (`ios/tools/language-readiness/round4/RESULTS.md`, 8 December 2026). Its numbers are filled in below
and tagged **[M round 4]**. Limits: read or elicited speech only (FLEURS, WAXAL, Common Voice;
no real feed clips), open models only (no vendor API was measured), writing scored with chrF++
on 40 FLORES-200 devtest sentences against open MT (Google Translate not measured), no TTS audio
generated, and no native speaker involved.

**Evidence tags.**
- **[V]** read today (8 December 2026), with the source in §9.
- **[V, secondary]** read today through a secondary summary or a search result, not the primary.
- **[M]** measured here (counts and re-scoring in a scratch folder; method in §9).
- **[V-doc]** verified in an earlier Okiri study (the file is named).
- **[I]** my knowledge or judgement, to be checked.

---

## 0. Summary

**Hausa is the readiest of the five languages under review. Every leg has at least one
commercially usable route. The two hard parts are writing, which drops the hooked letters and
never shows tone or vowel length, and proving that Okiri's voices and lessons get tone right.**

**What works today:**
- **Recognition.**
  - Open models: Omnilingual 24.2% WER and MMS 24.7% on FLEURS [V-doc:
    `omnilingual-vs-mms.md`]. Re-scored here with the hooked letters folded, Omnilingual drops to
    **22.2% WER**, with 7.3% space-free CER [M, §4].
  - Omnilingual trained on **836.4 hours** of `hau_Latn` (Apache-2.0) [V S8].
  - Commercial batch ASR from five vendors [V S2–S6]:
    - ElevenLabs Scribe, in its **"Good" (>10% to ≤20% WER)** bucket;
    - Google `chirp`, `chirp_2` and `chirp_3` (`ha-NG`);
    - Deepgram Nova-3 monolingual `ha`;
    - AWS Transcribe `ha-NG` (batch only);
    - Azure LLM Speech `ha-NG`.
- **Voice.** ElevenLabs Eleven v4, v4 Turbo and v3 list Hausa [V S1]. Gemini 3.8 Flash TTS and
  Flash-Lite list Hausa [V S7]. Spitch and Intron sell Hausa TTS [V, secondary S15, S16].
- **Agents and writing.**
  - ElevenLabs Agents accept `ha` [V-doc: `config.ts` `agentLanguages`].
  - NLLB-200 reaches chrF++ 53.5 English→Hausa, close to Zulu and Swahili [V-doc:
    `african-languages.md`].
  - GPT-4o scored 75.2 on AfriXNLI in Hausa (89.2 in English) [V S19].
  - Okiri's own measurement [M round 4]: Okiri's writer model scored chrF++
    **50.9** (95% CI 47.4–54.3) on 40 FLORES devtest sentences, against NLLB-600M 48.0 (paired
    +2.8, −0.5 to +6.0), the strongest of the five languages and about 0.95 of the published
    NLLB-54.5B score (different sentences).
- **Data that may be used commercially:**
  - **African Voices Hausa**: 509.5 h, 505 speakers, CC BY 4.0, gated; the access conditions
    forbid voice cloning and TTS use [V S10];
  - **BibleTTS Hausa**: 86.6 h, single speaker, CC BY-SA [V S11];
  - **WAXAL `hau_tts`**: CC BY-SA [V S12];
  - **Common Voice**: 15 h recorded, 4.4 h validated, CC0 [V S9];
  - FLEURS, CC BY.
- **Content.** Hausa media on YouTube is big [V S25]:
  - Kannywood: Saira Movies 2.25M subscribers, Bakori TV 1.45M;
  - TV: AREWA24 924K;
  - music: Hamisu Breaker 748K, Umar M Shareef 650K;
  - news: BBC News Hausa 752K, DW Hausa 156K, VOA Hausa 115K, RFI Hausa 96.2K.

**What is hard, in order:**
1. **Tone and vowel length are unwritten** [V, secondary S20]. Okiri can teach them by audio,
   but showing them needs a marked lexicon. The only commercially usable marked source found
   (Wiktionary, CC BY-SA) covers about 236 of the 1,000 most frequent FLEURS word forms [M]. The
   rest needs a professional (§7.3).
2. **No-one has checked whether any TTS voice gets Hausa tone and length right.** All of them
   read unmarked text and must guess. This cannot be signed off without a native ear (§7.3).
3. **Hooked letters are dropped in real text.** In FLEURS transcripts, 56.5% of the tokens of
   hooked words appear without the hook elsewhere; DW Hausa headlines read today use no hooks at
   all [M]. Captions, frequency counts, grading and generated text all need a normaliser and a
   restorer (§2.3). On restoring hooks, GPT-5.1 performed about as well as leaving the text
   unchanged [V S17].
4. **No YouTube automatic captions for Hausa** [V S24], so every uncaptioned clip needs Okiri's
   transcript.
5. **No live code-switching recogniser:** Hausa is not in Deepgram `multi` [V S4]. No
   pronunciation-assessment vendor exists.
6. **Learner demand is mostly second-language and professional, not diaspora**
   [V-doc: `language-opportunity-research.md`], so marketing must target Nigeria and the Sahel
   as much as the US and UK.
7. **Sensitivity:**
   - insecurity, banditry and the Plateau killings are in today's headlines [V S26];
   - the 2027 elections [V S26];
   - Niger's military government [V S26];
   - religion and Kannywood's censorship politics [I].

**Verdict in one line** (§7.4): **full launch is feasible with work, now.** It needs about
**75–110 working days**, plus **one paid professional linguist engagement** (owner decision) to
mark tone and length on the core lexicon, build gold test references and rate the voices.
Without that engagement Okiri can still launch Hausa. Tone and length would then be taught by
ear only, and the voices' tone accuracy would be unknown. That is a visible quality gap, not a
blocker.

---

## 1. Dialect and orthography

- **Variety taught:** Standard Hausa, Kano-based [V, secondary S20: "The Daura (*Dauranci*) and
  Kano (*Kananci*) dialects are the standard"]. It is the Hausa of BBC News Hausa, Freedom Radio
  Kano and most Kannywood films [I].
  - **Accepted and labelled:** western (Sokoto), Katsina, Zaria and Niger Hausa; Niger's French
    loans; second-language accents (`curriculum/ha.md`).
  - **Speakers:** about 58M first-language and 36M second-language [V, secondary S20].
- **Orthography:** Boko, the official Latin alphabet, introduced in the 1930s [V, secondary].
  - **Hooked letters:** ɓ, ɗ, ƙ and the glottalised y, written 'y in Nigeria and ƴ in Niger
    [V, secondary]. BBC News Hausa writes ƴ (*ƴansandan*) [V-att S26].
  - **Tone and vowel length are not written** [V, secondary]. Dictionaries and learner books mark
    low tone with a grave accent, falling with a circumflex and length with a macron. This is the
    convention of Wiktionary's Hausa entries (2,050 of 2,193 marked) [M] and of Newman's
    dictionary [V, secondary S21].
  - **Real spelling drops hooks and varies word division** [M]:
    - in FLEURS, 56.5% of hooked-word tokens also occur written plain;
    - *'yan* 72 against *ƴan* 5;
    - *koda yake* 7 against *ko da yake* 12;
    - DW Hausa: no hooks today; Aminiya: *zabe* 9 against *zaɓe* 5.
  - **Okiri:** its own text always uses hooks and 'y; the grader folds hooked and plain letters
    in chat-style answers, and folds every 'y variant (`curriculum/ha.md`, grading notes).
  - **Ajami** (Arabic script) is history and culture, recognised at C2, not taught.
- **Tone and length teaching** (decision in `curriculum/ha.md`):
  - audio first;
  - a marked "sound line" on word and tap cards, only from verified sources;
  - running text in standard spelling;
  - length scored softly on authored minimal pairs; tone never scored at launch.
- **Naming.** "Hausa" (*Harshen Hausa*). The language belongs to northern Nigeria, Niger and the
  Hausa-speaking communities of Ghana, Cameroon, Chad and Sudan, never to one state or one
  religion (§6).
- **Code-switching.** Urban Nigerian Hausa mixes English words; everyday speech carries Arabic
  religious formulas [I]. Both are taught as real usage:
  - English spans are tagged and not counted as Hausa vocabulary;
  - English words natives use are accepted, never required.

---

## 2. Frequency list plan

**Principle: real speech first**, as `lingala-frequency.md` did for Lingala. The list is
server-side, never shown to learners, and ranks Hausa lemmas after hook normalisation and
word-division folding. English spans are counted separately.

### 2.1 Sources, in build order

| # | Source | What it gives | Size | Licence | Use |
|---|---|---|---|---|---|
| 1 | **Okiri pool transcripts** from the §3 allowlist: uploaded captions where they exist, else the bake-off winner (§4) with hook restoration and LLM correction | Real speech: drama, radio, vlogs, news, music talk | Target ≥ 1.5–2M running words before ranking [I] | Transcripts for counting only, never redistributed [I] | **Primary ranking source** |
| 2 | **FLEURS `ha_ng`** | Read Wikipedia-style sentences | 1,973 unique sentences, 48,365 tokens, 7,293 types [M] | CC BY 4.0 [V-doc] | First list and ASR test set; hooks inconsistent [M] |
| 3 | **Common Voice `ha` sentences and clips** | Crowd-read sentences | 5,505 sentences; 15 h recorded, 4.4 h validated, 82 speakers [V S9] | **CC0** | Lexicon seed; test set; sponsor a drive (§6) |
| 4 | **Radio transcribed by the speech worker** (BBC Hausa *Shirin Safe*, *Rana*, *Yamma*; Freedom Radio; VOA, DW, RFI Hausa) | Spoken news and magazine radio | Target 20–50 h [I] | Counting only; audio rights stay with broadcasters [I] | Second ranking source |
| 5 | **FineWeb-2 `hau_Latn`** | Web text | 273.4M words [V-doc: `african-languages.md`] | ODC-By plus Common Crawl terms [V-doc] | Written comparison, spelling-variant table, lexicon. Not the ranking source |
| 6 | **Hausa Wikipedia** | Encyclopaedic text | 122,452 articles [V-doc] | CC BY-SA | Restorer training (clean side), not ranking |
| 7 | **Wiktionary Hausa (kaikki.org)** | Dictionary entries, tone and length marked | 2,193 entries, 2,010 words; 2,050 marked [M] | CC BY-SA [I] | **Sound-line seed**; glosses |
| 8 | **African Voices Hausa transcripts** | Spontaneous and read speech transcripts | 47,661 clips, 509.5 h [V S10] | CC BY 4.0, gated, no TTS or cloning use [V S10] | Spoken-text comparison, after a legal read of the access terms |

### 2.2 What to build first

1. **Hausa normaliser** (shared with grading and captions):
   - fold b', d', k' and plain b, d, k against ɓ, ɗ, ƙ for matching;
   - fold 'y, ’y, ʼy, ƴ;
   - fold word division (*za su*/*zasu*, *ko da yake*/*koda yake*, *shi ne*/*shine*);
   - NFC, and curly against straight apostrophes in *ma'aikata* and similar words.

   Effort about 2 days [I].
2. **Hook restorer** (§2.3) so that plain-spelled transcripts and web text count under the right
   lemma. Effort 3–5 days [I].
3. **Lemmatiser** (rule-based):
   - strips the linker and definite -n/-r, possessive suffixes and the grade endings;
   - maps verbal nouns and pre-object verb forms to the verb;
   - lists irregular plurals.

   No commercially usable open Hausa morphological analyser was found [V S18]; the HausaNLP
   survey names none. **Check it on:** 500 forms marked by the paid linguist (§7.3). Effort
   about 5–7 days [I].
4. **English-span tagger**, as for Somali. Effort about 2 days [I].
5. **First list:** FLEURS, Common Voice and the first 300–500 pool videos, compared with
   FineWeb-2 the way `lingala-frequency.md` §5 does. Then add radio and re-rank.
6. **Hand lists, pinned:** the pronoun-aspect forms (*ya, ta, sun, suka, yana, ke, zai, an,
   aka, ake*), particles (*ne, ce, da, kuma, ba*), greetings, titles, numbers, religious
   formulas.

### 2.3 Engine notes (Latin script with hooked letters, unmarked tone)

- **Code points.**
  - Lower case: ɓ U+0253, ɗ U+0257, ƙ U+0199, ƴ U+01B4; upper case: Ɓ U+0181, Ɗ U+018A,
    Ƙ U+0198, Ƴ U+01B3 [I].
  - The 'y apostrophe should be stored as U+02BC (a letter) or the plain U+0027, never split as
    punctuation [I]. Tokenisers that split on U+0027 break *'yan* into two tokens, so the
    tokeniser needs a Hausa rule.
- **Casing.** The capitals above must round-trip in all-caps UI and headlines (BBC writes
  *KAI TSAYE*) [V-att].
- **Fonts.** Test SF Pro and the app font for the eight hooked letters, and for stacked combining
  marks on the sound line (macron plus grave or circumflex: *ā̀*). Noto Sans is the fallback
  (OFL) [I].
- **Input.**
  - iOS lists a Hausa QuickType keyboard [V S22].
  - The answer field also accepts b', d', k' and plain letters (normaliser), and offers a
    one-tap ɓ ɗ ƙ 'y strip above the keyboard, as the Yoruba brief proposes for tone marks.
- **Search and taps.** Folded matching everywhere (dictionary search, tap-to-learn, the
  vocabulary store), so *kasa* finds *ƙasa* and lists both if both exist.
- **Generated and transcribed text.** Every Hausa string Okiri writes passes the hook restorer
  and a lexicon check before display (§5).
- **TTS input.** Send standard spelling with hooks. Test whether each voice reads plain spellings
  differently; never send sound-line marks to a vendor that does not document them [I].
- **Feed cards.** The sound line is a card-level aid, not part of captions. Captions show the
  transcript in standard spelling with hooks restored.

---

## 3. Content sources for the feed and marketing

YouTube subscriber counts were read from YouTube's channel search results today [V S25]; video
counts and captions were not checked per channel. Language mix and level are my judgement [I].
**Every channel needs sign-off before it enters the allowlist.** With no reviewer panel, that
means the paid linguist's one-off audit (§7.3), plus a balance check across regions, religions
and political lines (§6). Prefer official channels; many search results are fan re-uploads.

### 3.1 YouTube by category

| Category | Channel (URL) | Subscribers [V] | Notes [I] |
|---|---|---|---|
| **News** | BBC News Hausa (https://www.youtube.com/@BBCHausaOfficial) | 752K | Clear standard; best `social-news` source |
| | DW Hausa (https://www.youtube.com/@DWHausa) | 156K | Clear standard; plain spelling in its text |
| | VOA Hausa (https://www.youtube.com/@VOAHausa) | 115K | US public broadcaster |
| | RFI Hausa (https://www.youtube.com/@RFI_Ha) | 96.2K | Strong on Niger and the Sahel |
| | Aminiya Trust (https://www.youtube.com/@aminiyatrust703) | 116K | Daily Trust's Hausa arm |
| | Freedom Radio Nigeria (https://www.youtube.com/@FreedomRadioNigeria) | 98.3K | Kano radio; talk and phone-in |
| | Muryar Hausa24 TV (https://www.youtube.com/@MURYARHAUSA24TVONLINEMEDIA) | 81.5K | Online news; check sourcing |
| | Arewa Radio 93.1 (https://www.youtube.com/@arewaradio93.1) | 6.8K | Kano radio |
| **TV and drama** | AREWA24 (https://www.youtube.com/@AREWA24) | 924K | Northern Nigerian entertainment channel; series, talk, cooking |
| | Saira Movies (https://www.youtube.com/@SairaMovies) | 2.25M | Kannywood series (search for *Labarina* returns it); B1–C1 |
| | BAKORI TV (https://www.youtube.com/@official_BAKORI_TV) | 1.45M | Kannywood series; B1–C1 |
| | AL-RAHUZ Films (https://www.youtube.com/@ALRAHUZFILMSPRODUCTIONLIMITED) | 938K | Films and series |
| | Dorayi Films TV (https://www.youtube.com/@DorayiFilms) | 687K | Films |
| | ALOLO HAUSA TV (https://www.youtube.com/@alolohausatv) | 192K | Films |
| | A R A Movies (https://www.youtube.com/@A.R.A_Movies) | 178K | Films |
| | DEE DEE FILMS (https://www.youtube.com/@sadaurahama) | 174K | Rahama Sadau's production channel (verify ownership) |
| | Amal Motion Pictures (https://www.youtube.com/@AmalMotionPictures) | 140K | Films |
| **Comedy** | OFFICIAL DR. LIKEE TV (https://www.youtube.com/@officialdr.likeetv7053) | 312K | Appears in Hausa comedy results; check language and content |
| | Searches for "Hausa comedy" returned only tiny channels [V]; comedy lives inside Kannywood channels and on TikTok and Instagram [I] | — | A gap to close by hand |
| **Music** | Hamisu Breaker (https://www.youtube.com/@HamisuBreaker) | 748K | Love songs; clear lyrics; B1 |
| | Umar M Shareef (https://www.youtube.com/@umarmshareef214) | 650K | Singer and actor |
| | ALI JITA MULTI MEDIA (https://www.youtube.com/@alijitamultimedia) | 622K | Also @Alijita, 372K |
| | Nura M Inuwa Official (https://www.youtube.com/@Nuraminuwaofficial) | 573K | Film soundtracks |
| | Dauda Kahutu Rarara (https://www.youtube.com/@DaudaKahutuRarara) | 491K | Political praise songs; **sensitive**, see §6 |
| | Ado Gwanja (https://www.youtube.com/@adogwanjaa) | 423K | Wedding and party songs; some songs drew religious complaints [I] |
| | Danmusa New Prince (https://www.youtube.com/@danmusa_newprince) | 233K | Check content |
| | Moussa Yaro (https://www.youtube.com/@moussayaro) | 232K | Check whether Niger-based |
| **Kids** | Kids Tv Hausa – Waƙoƙi Ga Yara (https://www.youtube.com/@KidsTvHausa) | 14.8K | Children's songs; A1 |
| | Hausa Fairy Tales (https://www.youtube.com/@HausaFairyTales) | 15.9K | Animated stories; A1–A2; check if machine-voiced |
| | SoKidzTV (https://www.youtube.com/@SoKidzTV) | 102K | Appeared in Hausa kids and learning searches; check language |
| **Learning** | Learn Hausa with Zainab (https://www.youtube.com/@LearnHausawithZainabu) | 130 | Tiny; **learner-directed Hausa content is a gap** |
| **Podcasts and talk** | Tubless Media Concept (https://www.youtube.com/@Tubless_Media_Concept.) | 64.3K | Check language mix |
| | ADPlusHausa Podcast (https://www.youtube.com/@ADPlusHausaPOD) | 14.6K | Hausa podcast |
| | The Fitila Podcast (https://www.youtube.com/@thefitilapodcast) | 3.43K | Hausa podcast |
| **Vlogs** | Hausa Vlog ENT (https://www.youtube.com/@HausaVlogENT) | 16.1K | Vlogs are thin on YouTube; TikTok to check [I] |
| **Sport** | BBC Hausa sport segments (transfer news on the BBC Hausa site today [V-att]); KANO PILLARS TV (https://www.youtube.com/@KANOPILLARSTV), 3.75K | — | Football talk on radio and BBC Hausa is the main source [I] |
| **Religion** | Tafsir and sermon channels (for example Hausa Ramadan Tafsir, 25.3K) | — | **Excluded from the default feed**; C1 recognition only (§6) |

**Captions.** YouTube has no automatic captions for Hausa [V S24]. Uploaded captions were not
checked per channel. The earlier study found no CC-badged Hausa video on the first pages sampled
[V-doc: `african-languages.md`]. Plan on Okiri's own transcripts for nearly everything.

### 3.2 Radio and TV

| Station | Where | Notes [I] |
|---|---|---|
| **BBC News Hausa** | https://www.bbc.com/hausa (title "Labaran Duniya - BBC News Hausa"; programmes *Shirin Hantsi*, *Safe*, *Rana*, *Yamma*, 30 minutes each, listed today [V]) | The reference standard; daily radio |
| **VOA Hausa** | https://www.voahausa.com/ ("VOA Hausa – Muryar Amurka" [V]) | Radio and TV |
| **DW Hausa** | https://www.dw.com/ha/ (responds; daily *Shirin Safe* listed [V]) | Radio, video, web |
| **RFI Hausa** | https://www.rfi.fr/ha/ (returned 403 to a script today [V]) | Niger and Sahel coverage |
| **Freedom Radio** (Kano, Dutse, Kaduna) | https://freedomradionig.com/ ("Muryar Jama'a" [V]) | Talk, phone-in, news; real everyday Kano speech |
| **AREWA24** | YouTube (§3.1) | Satellite and web channel; series and lifestyle |
| **State and other stations** | Radio Kano, Rahama Radio, Express Radio, Arewa Radio 93.1 [I] | Check streams and terms |

### 3.3 News outlets (for `social-news` and the News feed type)

| Outlet | URL | Language today [V] | Notes [I] |
|---|---|---|---|
| **BBC News Hausa** | https://www.bbc.com/hausa | **Hausa**, hooks and ƴ throughout | Best clear-standard news text |
| **DW Hausa** | https://www.dw.com/ha/ | **Hausa**, no hooks in headlines today | Good B1–B2 reading |
| **VOA Hausa** | https://www.voahausa.com/ | **Hausa** | |
| **Aminiya** (Daily Trust) | https://aminiya.ng/ | **Hausa**, hooks mixed | Northern Nigerian daily; society and culture |
| **Legit Hausa** | https://hausa.legit.ng/ | **Hausa** | Popular news and Kannywood gossip; check quality |
| **Rariya** | https://rariya.com.ng/ | **Hausa** | Online newspaper |
| **Freedom Radio** | https://freedomradionig.com/ | **Hausa** | Kano news |
| **Premium Times Hausa** | https://www.premiumtimesng.com/hausa | Page title in English; Hausa section not confirmed | Check |
| Not reached | hausa.leadership.ng (Cloudflare 403), dailynigerian.com/hausa (403), rfi.fr/ha (403) [V] | — | Check by hand |

**Balance:** the allowlist must include Kano, Kaduna and Abuja outlets, Niger sources (RFI, DW),
and the international broadcasters. Political praise media must be labelled (§6).

### 3.4 Music scene

- **Scene** [I unless a count is given in §3.1]:
  - Kannywood soundtracks and love songs: Hamisu Breaker, Umar M Shareef, Nura M Inuwa, Ali
    Jita;
  - wedding and party music: Ado Gwanja;
  - political praise singing: Rarara;
  - Hausa hip hop: Arewa rap, ClassiQ's official channel is small [V S25];
  - griot and praise traditions (*maroƙa*, *kirari*), religious song;
  - Niger's Hausa pop.
- **For the feed:** official artist channels and "Topic" channels only (search results contain
  many re-uploads [V]). Quote at most the two lines `social-song` allows.
- **Religious views on music differ** [I]: offer a "no music" feed setting, as for Somali.

### 3.5 Podcasts

YouTube Hausa podcasts are small (§3.1). Radio programmes (BBC, DW, VOA, RFI, Freedom) are the
real long-form listening supply. Spotify and Apple charts were not checked [I].

### 3.6 Marketing fit

- **`social-news`:** BBC Hausa, DW Hausa and VOA Hausa stories (non-political, non-security first).
- **`social-story`:** Sahel history, the emirates, Kano's markets and dye pits, Hausa footballers
  [I].
- **`social-song`:** Hamisu Breaker, Ali Jita, Nura M Inuwa (never political praise songs).
- **`social-phrase`:** greetings (*sannu*, *ina kwana*), *nawa ne*, titles, the hooked letters as
  a pronunciation trap.
- **Pitch** [I]: "Hausa is spoken by about 94 million people [V, secondary]. Learn it from real
  Kannywood, BBC Hausa and Kano radio, not a phrasebook." Audiences: southern Nigerians, NGO and
  health workers, journalists and researchers in the Sahel, and diaspora families.

---

## 4. Speech routing

`config.ts` has **no recogniser entry for `ha`**. `ha` **is** in `agentLanguages` and in
`originalsLanguages.targets` [V S27].

**Re-scored existing outputs [M]** (40 FLEURS `ha_ng` test utterances, the hypotheses already in
`ios/tools/language-readiness/omnilingual/results/raw/`). The scorer is my own edit distance
after NFC, lower-casing, apostrophe unification and punctuation removal; CER is computed without
spaces, so word-division differences do not count. Raw WER sits slightly above the jiwer figures
in `omnilingual-vs-mms.md` because punctuation is handled differently.

| Model | Raw WER / CER | Hooks folded | Hooks and apostrophes folded |
|---|---|---|---|
| Omnilingual CTC 1B | 24.9 / 8.1 | **22.2 / 7.3** | 21.9 / 7.2 |
| MMS-1b-all (NC) | 25.4 / 8.3 | 23.3 / 7.6 | 23.1 / 7.5 |
| Omnilingual CTC 300M | 31.5 / 9.6 | 29.6 / 9.0 | 29.4 / 8.9 |

**Reading:**
- About 3 WER points are hook disagreements, partly in the references. The model writes *ƙasa*
  where a reference has *kasa*.
- Most of the rest are names, numbers and word division (*shine*, *zasu*).
- On clean read speech recognition is usable. Real clips are unmeasured.

| Capability | Route (in order) | Evidence |
|---|---|---|
| **Caption ASR** | 1. Uploaded captions (rare). 2. **Bake-off winner** among ElevenLabs **Scribe** ("Good"), Google **`chirp_3`**/`chirp_2` `ha-NG`, Deepgram Nova-3 `ha`, AWS Transcribe `ha-NG` (batch), Azure LLM Speech `ha-NG`, Intron Sahara, Spitch, **Omnilingual** `hau_Latn` and an **own fine-tune**. 3. **Hook restorer** and the normaliser. 4. LLM correction with the channel glossary and English-span tagging. Vendor numbers: not measured (no API key). Open models on 40 FLEURS utterances [M round 4]: Omnilingual 1B 24.2% WER / 7.8% CER, MMS 24.7 / 7.9, a tie; both drop hooked letters (45 in the references, 23 in Omnilingual's output, 28 in MMS's) | [V S2–S6, S15, S16]; [M] above |
| **Open or own ASR** | **Omnilingual** `hau_Latn`: 836.4 training hours, published CER 3.5 (7B LLM-ASR), Apache-2.0: the base for an own model. Our 1B CTC: 24.2% WER, 7.8% CER [V-doc]. Fine-tune data that may be used commercially: African Voices Hausa (509.5 h, CC BY 4.0, gated), Common Voice (CC0), FLEURS (CC BY), BibleTTS (CC BY-SA, if share-alike is approved). Real-clip WER: not measured; round 4 used read FLEURS speech only (above). Kannywood, radio and music talk will be worse [I] | [V S8, S9–S11] |
| **Live / learner ASR** | Proposed **`liveTarget` on Deepgram Nova-3 `ha`** if it passes 50 learner attempts; else Google Chirp streaming (check `ha-NG` streaming support) [I]; else **`chunked`** on Omnilingual or the fine-tune. Not `liveTagged`: `ha` is not in Deepgram `multi` [V S4]. AWS is batch only for Hausa [V S5]; Azure has no real-time `ha-NG` [V S6]. LLM span detection after the session, as in every tier | [V S4–S6] |
| **ElevenLabs Agents** (calls and scenarios) | `ha` accepted [V S27]. Hausa recognition inside Agents is unmeasured; test 30 calls and keep the speech-worker transcript as the record | [V S27] |
| **TTS** | Candidates: 1. **ElevenLabs Eleven v4 / v4 Turbo / v3** (Hausa listed; not Multilingual v2 or Flash v2.5, so check Agents latency on v4 Turbo) with **designed voices** (Voice Design), never a clone. The library has no voice tagged with Hausa as its language; a text search finds one professional voice clone described as "Hausa educational narration" and one Nigerian-accented English voice [V S1]. A clone of a real person conflicts with the no-likeness rule, so use designed voices. 2. **Gemini 3.8 Flash TTS / Flash-Lite** (Hausa listed) [V S7]. 3. **Spitch** and **Intron** Hausa TTS (terms and prices not public) [V, secondary]. 4. **Own voice** (§7.1), only if no vendor passes. **No Hausa voice** in Azure [V S6] or Google Cloud TTS [V-doc]. Availability confirmed today [M round 4]: ElevenLabs v3 and v4, Gemini 3.8 Flash and Flash-Lite, Spitch probable [I]; not Azure or Chirp 3 HD. No audio generated; tone and length accuracy unmeasured | [V S1, S6, S7, S15, S16] |
| **TTS tone and length test** | Synthesise 200 Common Voice sentences, then: (a) recognise them with Omnilingual and score intelligibility WER and hook accuracy [I]; (b) the paid linguist rates 50 per candidate voice for tone, length and naturalness (1–5) (§7.3). A voice ships only if (b) averages ≥ 4/5 *(judgement)*. Without the linguist, only (a) is possible, and it cannot detect wrong tone | Method [I] |
| **Pronunciation feedback** | **No vendor scorer.** Azure has no `ha-NG` speech service besides LLM Speech [V S6]. Okiri's GOP scorer on Omnilingual: the model writes ɓ ɗ ƙ as separate letters (seen in today's re-score [M]). At launch: hooked consonants, ts and vowel quality scored; **length** scored softly on authored minimal pairs (duration); **tone given as a hint, never a fail**; pitch contour played from reference audio. Validate on 200 learner attempts rated by the linguist | [V S6]; approach [I] |
| **Translation** | LLM first. **Google Translate** NMT (`ha`) and the Translation LLM (Hausa listed as **experimental**) as cross-checks [V S13]; Lelapa's translation model lists Hausa [V, secondary S16]. NLLB-200 chrF++ 53.5 English→Hausa, 57.3 Hausa→English [V-doc]. Round-4 numbers [M]: Okiri's writer chrF++ 50.9, NLLB-600M 48.0 on 40 devtest sentences | [V S13; V-doc] |

**Bake-off before launch.**
- **Test material:**
  - 40 FLEURS sentences by the existing hash rule, scored raw, hook-folded and
    restorer-corrected;
  - 40 real clips: Kannywood, BBC and Freedom radio, music talk, vlog, Niger speech;
  - 50 learner lines with English words.
- **Reference transcripts** by the paid linguist, with hooks, so the WER measures recognition
  and not reference noise (FLEURS is inconsistent [M]).
- **Commercial terms:** AfriVox-Transcribe (Intron's benchmark) has 3.43 h of Hausa tests, but
  two of its five sources are NC [V S14]. Use it for comparison only.

---

## 5. LLM quality tier and translation

**Measured quality [M round 4]:** on 40 FLORES-200 `hau_Latn` devtest sentences (sacrebleu 2.6
chrF++), Okiri's writer model scored **50.9** (95% CI 47.4–54.3) and
NLLB-200-distilled-600M 48.0 (44.2–52.3); paired difference +2.8 (−0.5, +6.0), so level to
slightly ahead. The published NLLB-54.5B full-devtest score is 53.5 [V-doc]; Okiri's writer
reaches about 0.95 of it on different sentences. The strongest of the five languages. Google
Translate was not measured; FLORES may be in the writer's training data; chrF++ does not see
hooks dropped consistently or tone (which is unwritten). Belebele was not run.

**Signals read today:**
- **IrokoBench** (GPT-4o, in-language prompts) [V S19]:

  | Task | Hausa | English |
  |---|---|---|
  | AfriXNLI | 75.2 | 89.2 |
  | AfriMMLU | 67.2 | 87.4 |
  | AfriMGSM | 64.8 | 84.0 |

  This is understanding, not generation. The best open models were far behind (AfriMMLU
  43.2 for Gemma 2 27B).
- **2023 baseline:** the best 2023 LLM reached 0.75 of the best MT system on FLORES
  [V-doc: `language-expansion.md` row 37]. NLLB-200 reaches 53.5 chrF++ English→Hausa
  [V-doc].
- **Hook restoration (ACL 2026, Wali and Nisioi)** [V S17]:
  - a 400,000-sentence noisy-clean dataset was released (CC BY 4.0), and fine-tuned M2M100,
    NLLB and AfriTeVa models were released (M2M100-418M under MIT);
  - the best models restore hooks and spacing to about 1.3% CER;
  - **GPT-5.1 performed about as well as doing nothing.** Frontier LLMs should not be trusted
    to write or fix hooked letters on their own.
- **Nigerian models:**
  - **N-ATLaS** (NCAIR and Awarri, Llama-3 8B, gated): about 200,000 Hausa instruction samples;
    free to use up to 1,000 end users, with a separate licence above that [V, secondary S23];
  - **oribai-14b-hausa-yoruba** (community GGUF builds on Hugging Face) [V S12].
  - Both are for checks and perplexity, not as the writer.

**Recommendation (after the round-4 measurement, which ties or beats open MT; Google Translate
was not measured, so "close to the best MT system" is unconfirmed):** **tier 2 ("frontier writer") with a hook and
lexicon pipeline**, and the tier-3 review queue replaced by automatic checks plus a sampled audit
(the owner has ruled out a panel):
1. **Write:** a frontier model writes with linguist-written few-shots in Kano-standard Hausa,
   with hooks.
2. **Normalise:** NFC; apostrophe and 'y unification.
3. **Restore hooks:** the M2M100 restorer (retrained on CC0 and CC BY clean text) runs on every
   sentence. Where it disagrees with the writer, the lexicon decides; an unresolved word goes to
   a second LLM family.
4. **Attest:** every token must be in the lexicon built from Common Voice, FLEURS, Wiktionary,
   the clean side of the restorer corpus and reviewed captions. Unattested tokens trigger a
   rewrite, then a drop.
5. **Grammar check:**
   - gender agreement across the pronoun, *ne*/*ce* and *na*/*ta*;
   - the relative set after question words and focus;
   - *ba ... ba* closure.
6. **Round trip:** back-translation by a second model, compared for meaning.
7. **Calibration:** the pipeline is scored on the linguist's 300-sentence gold set before launch
   (§7.3). **Launch gate** *(judgement)*: ≤ 3% of sentences with a grammar error and ≤ 1% of
   words with a wrong hook.

**Per-learner rewrites** recombine only checked sentences and known lemmas, as
`launch-languages.md` §2.4 requires for tiers 2–3.

**Known failure modes to audit** [I]:
- missing or invented hooks;
- gender agreement errors (especially *ta*/*ya* with feminine nouns ending in a consonant);
- general completive where the relative set is required;
- English calques and over-formal Arabic vocabulary;
- Nigerian Pidgin or English leaking in;
- Niger and Nigeria forms mixed in one text;
- religious framing (Muslim by default where the context is neutral).

**Kiri's Hausa persona** *(judgement)*:
- greets first and in full (the greeting exchange is not small talk in Hausa);
- addresses older learners with a title;
- asks how the learner wants to be addressed (man or woman, *kai* or *ke*);
- never asks religion or ethnicity;
- mixes English only as an urban Kano speaker would;
- never jokes about ethnic groups, religion or the emirates.

---

## 6. Cultural sensitivity and community partners

**Sensitivity notes** [I unless stated]:
- **Insecurity.** Banditry, kidnapping, the Boko Haram insurgency and farmer–herder violence are
  constant news. Today's BBC Hausa led with killings in Plateau State [V S26], and Aminiya
  reported an attack by gunmen (*'yan bindiga*) in Jigawa [V S26].
  - Never auto-publish security stories (`social-checks` never-auto list).
  - No violent footage.
  - Do not frame the north only through violence.
- **Politics.**
  - The 2027 elections are in the headlines (Tinubu, Atiku, Obi, the ADC) [V S26].
  - Political praise singing (Rarara) is partisan: never in marketing, labelled in the feed.
  - A council of Islamic leaders has banned politics in mosques (DW Hausa today) [V S26].
- **Niger.** VOA Hausa's site carries a "Juyin Mulkin Nijar" (Niger coup) section [V S26]. Niger
  content must not take sides on the military government or on Nigeria–Niger relations.
- **Religion.**
  - Most Hausa speakers are Muslim, and a Christian Hausa-speaking minority exists [I].
  - Religious formulas are taught respectfully as everyday language, never required.
  - Quranic quotation is never used as a teaching example or in jokes.
  - Scenarios avoid alcohol, pork and dating; dress in images is modest.
  - Sermons and tafsir are recognition-only C1 content, outside the default feed.
- **Music and film.**
  - Some families and clerics object to music [I]: offer the "no music" setting.
  - Kannywood is regulated by the Kano State censorship board, and actors and singers are
    regularly in religious and moral controversies [I; Aminiya headlines about Kannywood disputes
    today V].
  - Use official uploads only. Tag romance and drama themes; nothing suggestive in kids' content.
- **Ethnicity.** "Hausa-Fulani" is a political label in Nigeria. Many Fulani speak Hausa, and
  southern Kaduna, Plateau and the Middle Belt have long-running tensions [I]. Never use ethnicity
  as a plot device or a joke.
- **Gender and modesty (*kunya*).**
  - Kiri asks how to address the learner; never assumes.
  - Scenarios respect gender norms without endorsing or mocking them.
  - Avoid images of women that a conservative family would find immodest.
- **Names.** Many Hausa names are Arabic-origin; titles (*Alhaji*, *Hajiya*, *Malam*) matter.
  Forms must not assume a surname format.

**Community partners worth approaching** [I unless stated]:
- **Universities:**
  - **Bayero University Kano** (Centre for Research in Nigerian Languages, Translation and
    Folklore; Department of Linguistics);
  - **Ahmadu Bello University**, Zaria;
  - **Université Abdou Moumouni**, Niamey;
  - SOAS (London), UCLA and Indiana University (Hausa teaching and Paul Newman's work).

  These are the best sources for the paid linguist (§7.3).
- **Language technology:**
  - **HausaNLP** (catalogue https://catalog.hausanlp.org [V S18]), for datasets and evaluation;
  - **Data Science Nigeria** (African Voices) [V S10], for data licensing;
  - **CLEAR Global** (TWB Voice; it invites commercial-licence enquiries at tech@clearglobal.org
    [V S10]);
  - Masakhane; NCAIR (N-ATLaS) [V, secondary];
  - Intron and Spitch as vendors.
- **Media:**
  - AREWA24, Saira Movies and Bakori TV for clip licensing;
  - Freedom Radio for transcript-only use of radio;
  - BBC, VOA and DW Hausa follow their own reuse terms (linking and embedding only, unless
    licensed).
- **Data:** Mozilla Common Voice. Hausa is open for contribution, with 4.4 validated hours
  [V S9]. Sponsor a recording drive for CC0 data.
- **Diaspora and learners:** Nigerian student associations in the UK and US, and NGOs that
  train staff in Hausa (health, humanitarian), as launch partners and testers.

---

## 7. Risks, and what full launch needs that does not exist yet

| Risk | Impact | Mitigation |
|---|---|---|
| **Tone and length unwritten; marked lexicon thin** (Wiktionary covers ~236 of the top 1,000 FLEURS forms) [M] | Learners can't see tone or length; wrong sound lines would teach errors | Audio-first teaching; sound lines only from verified sources; linguist marks the top 3,000 lemmas (§7.3) |
| **TTS tone accuracy unknown** (every vendor reads unmarked text) [I] | Model audio teaches wrong tone or length | Tone test with linguist ratings; ship only voices ≥ 4/5 |
| **Hooks dropped in real text; LLMs bad at restoring them** [M; V S17] | Wrong spellings in captions, counts and generated text | Normaliser, M2M100 restorer, lexicon attestation, tolerant grading |
| **No YouTube auto-captions** [V S24] | Own transcription for every clip | Bake-off, fine-tune, restorer, LLM correction |
| **ASR on real speech unmeasured** | Wrong captions and taps | Real-clip bake-off with linguist references; Omnilingual fine-tune |
| **No live code-switching ASR; no pronunciation vendor** [V S4, S6] | Live bridges slower; less exact feedback | `liveTarget` or `chunked`; own GOP scorer; tone as hint |
| **Licence traps:** NaijaVoices NC-SA; TWB Voice NC (and the CLEAR Global models trained on it, despite their CC BY-SA labels); MMS NC; NC TTS models; N-ATLaS above 1,000 users; African Voices access terms [V] | A shipped model contaminated by NC data | Licence register per model; train only on CC0, CC BY, CC BY-SA (if approved) and African Voices (after a legal read) |
| **Likeness:** the only Hausa library voice found is a professional clone of a real person; single-speaker corpora reproduce their reader [V S1; I] | Breaks the no-likeness rule | Designed voices only; for an own voice, a multi-speaker model with a synthetic speaker (owner decision) |
| **Security, politics, religion, Niger** [V S26] | Trust and safety | Never-auto list, balanced sources, labelled praise media, "no music" option |
| **Demand profile** (second-language and professional, small diaspora) [V-doc] | Store and marketing mis-aimed | Market in Nigeria and the Sahel and to NGOs, not only diaspora |
| **Example forms unverified** | Errors in core content | Many forms [V-att]; linguist pass for the rest (§7.3) |

**Full launch needs, and none of these exist yet:**
1. The paid linguist engagement (§7.3).
2. The normaliser, hook restorer, lemmatiser and spoken frequency list.
3. The caption bake-off, the transcription pipeline and a `ha` entry in
   `speak.routing.recognisers`.
4. A curated, balanced channel and news allowlist (§3).
5. Designed voices that pass the tone test.
6. The own pronunciation scorer with a hook- and length-aware lexicon.
7. Linguist-written few-shots, the generation pipeline (§5) and Kiri's Hausa persona.
8. Content authoring for 197 concepts with verified forms.
9. Store listing, marketing copy and per-language social accounts.

### 7.1 Gap-closing resources

What is available online to close each gap, read today. "Commercial OK?" is the licence's
answer for shipping a product or a model trained on it. Share-alike and unclear provenance are
flagged.

**Speech data (ASR and TTS training and tests)**

| Item | URL | What it is | Licence (commercial OK?) | Size / quality | Gap it closes |
|---|---|---|---|---|---|
| African Voices Hausa (Data Science Nigeria) | https://huggingface.co/datasets/Africanvoice/hausa_african_voices ; https://www.africanvoices.io | Transcribed multi-speaker speech with domain codes | **CC BY 4.0 (yes)**, gated; access conditions forbid voice cloning, TTS adaptation and speaker ID [V S10] | **509.5 h, 47,661 clips, 505 speakers** [V] | **Largest commercially usable ASR set** (after a legal read of the access conditions) |
| Common Voice `ha` | https://commonvoice.mozilla.org | Crowd-read speech | **CC0 (yes)** [V S9] | 15 h recorded, 4.4 h validated, 82 speakers; 5,505 sentences [V] | ASR fine-tune; test set; lexicon; sponsor a drive |
| FLEURS `ha_ng` | https://huggingface.co/datasets/google/fleurs | Read Wikipedia-style sentences | CC BY 4.0 (yes) [V-doc] | 1,973 unique sentences [M]; hooks inconsistent | Benchmark after re-marking |
| BibleTTS Hausa | https://www.openslr.org/129/ | Single-speaker studio Bible readings, 48 kHz | CC BY-SA 4.0 (yes, **share-alike**) [V S11] | **86.6 aligned h, 40,603 verses**; 21 GB [V] | ASR; own voice (religious register; **likeness question**) |
| WAXAL `hau_tts` | https://huggingface.co/datasets/google/WaxalNLP | TTS recordings (Media Trust) | CC BY-SA 4.0 (yes, **share-alike**) [V S12] | 756 MB of parquet; has a speaker-id field [V, M]; **no Hausa ASR config** [V] | Own voice; ASR |
| TWB Voice 1.0 (CLEAR Global) | https://huggingface.co/datasets/CLEAR-Global/twb-voice-1.0 | Read speech, Hausa, Kanuri, Shuwa Arabic | **CC BY-NC 4.0 (no)**; commercial licence by enquiry [V S10] | Hausa 54.4 h approved (38.8 male, 15.6 female) [V] | ASR, if licensed |
| NaijaVoices | https://huggingface.co/datasets/naijavoices/naijavoices-dataset | Igbo, Hausa, Yoruba speech | **CC BY-NC-SA (no)**; commercial waiver through membership tiers [V S10] | About 500 h of Hausa (card); 1,500–1,800 h in all [V] | ASR, if a waiver is bought |
| CLEAR Global synthetic ASR sets (XTTS, YourTTS) | https://huggingface.co/datasets/CLEAR-Global/Hausa-Synthetic-ASR-Dataset-XTTS | Synthetic Hausa speech | CC BY 4.0 tag, gated [V S10] | Not read | Augmentation only; synthetic voices may carry their source speakers |
| AfriVox-Transcribe (Intron) | https://huggingface.co/datasets/intronhealth/afrivox-transcribe | ASR benchmark | Inherited per source; 2 of 5 Hausa sources NC [V S14] | Hausa 3.43 h [V] | Comparison only |
| Dialectra Hausa speech corpus | https://huggingface.co/datasets/Dialectra/dialectra-hausa-speech-corpus-v1 | Conversational, dialect metadata | Not read | Not read | Check: dialect test set |
| Mendeley "Hausa Speech Dataset" (2022) | https://data.mendeley.com/datasets/z3f8hsttxb/2 | Read speech; possibly the 47 h set of a 2022 paper [V, secondary; link I] | Not read | Not read | Check |

**Speech models**

| Item | URL | What it is | Licence | Quality evidence | Gap |
|---|---|---|---|---|---|
| Omnilingual ASR | https://github.com/facebookresearch/omnilingual-asr | Meta's open ASR | Apache-2.0 (yes) [V-doc] | `hau_Latn` 836.4 h, CER 3.5 (7B) [V S8]; 1B: 22.2% hook-folded WER [M] | Base for own model; alignment; GOP |
| BuzzASR/hausa | https://huggingface.co/BuzzASR/hausa | Whisper large-v3 fine-tune on FLEURS and Common Voice | **MIT; training data CC BY and CC0 (clean)** [V S12] | Self-reported WER 34.3 FLEURS, 5.9 Common Voice [V] | Candidate and benchmark |
| KhayaAI/w2v-bert-hau (DONDO) | https://huggingface.co/KhayaAI/w2v-bert-hau | w2v-BERT 2.0 CTC base | Apache-2.0; data "licence-clear" religious read speech, not named [V S12] | 11.6% WER in-domain [V] | Candidate; confirm the data |
| Africanvoice Whisper large-v3 Hausa | https://huggingface.co/Africanvoice/african_voices_hausa_large | Whisper fine-tune on African Voices | Apache-2.0 label; data under African Voices terms [V S12] | Not read | Candidate after a legal read |
| CLEAR Global w2v-BERT and Whisper-small Hausa | https://huggingface.co/CLEAR-Global/w2v-bert-2.0-clearglobal-hausa-asr-1.0.0 | Fine-tunes | CC BY-SA labels, **trained on NC TWB Voice** [V S12] | 4.0% WER on TWB read test [V] | Benchmark only |
| NCAIR1/Hausa-ASR | https://huggingface.co/NCAIR1/Hausa-ASR | Whisper-small (N-ATLaS family) | "other", gated [V S12] | Not read | Benchmark |
| VITS-OpenBible-Hausa | https://huggingface.co/multilingual-tts/VITS-OpenBible-Hausa | Multi-speaker VITS on Open Bible | CC BY-SA 4.0 [V S12] | Not rated | Own-voice reference; real readers' voices (**likeness**) |
| MMS-1b-all; MMS-TTS `hau` | https://huggingface.co/facebook/mms-tts-hau | Meta MMS | **CC BY-NC 4.0 (no)** [V S12] | MMS ASR 24.7% [V-doc] | Pre-commercial reference only |
| CLEAR Global TWB-Voice-Hausa-TTS; murya-piper-hausa-tts | Hugging Face | TTS models | **CC BY-NC (no)**; CC BY-NC-SA (no) [V S12] | — | Not usable |

**Commercial and regional vendors**

| Vendor | Hausa offer | Pricing (public?) | Evidence |
|---|---|---|---|
| ElevenLabs | Scribe ("Good", >10–≤20% WER); TTS Eleven v4, v4 Turbo, v3; Agents accept `ha`; no library voice tagged Hausa | Scribe $0.20/audio hour; v4/v3 $0.08 per 1,000 characters [V-doc: `language-expansion.md`] | [V S1, S2, S27] |
| Google Cloud | STT `ha-NG` on `chirp`, `chirp_2` (asia-southeast1, europe-west4, us-central1) and `chirp_3` (eu, us); Translate NMT `ha`; Translation LLM experimental; **no Cloud TTS voice** | About $0.016/min STT [V-doc, I] | [V S3, S13]; TTS [V-doc] |
| Gemini TTS | Hausa on 3.8 Flash TTS and Flash-Lite TTS | Not read | [V S7] |
| Deepgram | Nova-3 monolingual `ha`; not in `multi` | Not read | [V S4] |
| AWS Transcribe | `ha-NG`, **batch only** | Not read | [V S5] |
| Azure | `ha-NG` for **Azure LLM Speech** only; no real-time, fast or batch STT; **no TTS** | Not read | [V S6] |
| AssemblyAI, Gladia | Hausa speech-to-text product pages | Not read | [V, secondary S15] |
| Intron (Sahara v2/v2.5) | Hausa ASR, Hausa–English code-switching, streaming, and its first local-language TTS (Hausa) | Not public | [V, secondary S16] |
| Spitch (Nigeria) | Hausa STT and TTS, REST API and SDKs | Not public | [V, secondary S15] |
| Lelapa AI | Translation model lists Hausa; ASR support unclear | Not read | [V, secondary S16] |
| Khaya AI (GhanaNLP) | Open `w2v-bert-hau`; Khaya Studio API for ASR | Not read | [V S12, S16] |
| Lesan AI | Ethiopian languages only [I] | — | — |

**Text, tools, fonts, keyboards**

| Item | URL | What | Licence | Size / quality | Gap |
|---|---|---|---|---|---|
| Wiktionary Hausa (kaikki.org) | https://kaikki.org/dictionary/Hausa/ | Dictionary with tone and length marked | CC BY-SA [I] | 2,193 entries; 2,050 marked; covers ~236 of the top 1,000 FLEURS forms [M] | **Sound-line seed**, glosses |
| Newman (2007) Hausa-English Dictionary; R. M. Newman (1990) English-Hausa | https://archive.org/details/hausaenglishdict0000newm | Fully tone- and length-marked dictionaries | **Copyright (no)** [I] | Reference standard [V, secondary] | The linguist's reference |
| Bargery (1934) | — | Large dictionary | Copyright status unclear; no free digital copy found [V, secondary] | — | Reference only |
| Hausa writing-anomalies dataset and models (Wali and Nisioi, ACL 2026) | https://github.com/ahmadmwali/HausaSeq2Seq ; https://huggingface.co/ahmadmwali/m2m100_418M_Hausa | 400k noisy-clean sentence pairs; M2M100, NLLB, AfriTeVa correctors | Dataset **CC BY 4.0**; M2M100-418M **MIT** [V S17] | Best ~1.3% CER; GPT-5.1 ≈ no correction [V] | **Hook and spacing restorer** |
| FineWeb-2 `hau_Latn` | https://huggingface.co/datasets/HuggingFaceFW/fineweb-2 | Web text | ODC-By [V-doc] | 273.4M words [V-doc] | Lexicon, variants |
| MADLAD-400, CC-100 `ha` | Hugging Face | Web text | ODC-By / CC-100 terms [I] | Not tabulated [I] | Checks |
| HausaNLP catalogue | https://catalog.hausanlp.org | Datasets and tools | Per item | NaijaSenti, MasakhaNER, MasakhaNEWS, MAFAND-MT, HaVQA, HausaVG [V S18] | Evaluation; several are NC (NaijaSenti and HausaVG CC BY-NC-SA [V S12]) |
| UdS-LSV hausa_voa_ner | https://huggingface.co/datasets/UdS-LSV/hausa_voa_ner | NER on VOA Hausa text | CC BY 4.0 [V S12] | Small | Names in news |
| OPUS en–ha, MAFAND-MT, FLORES-200 | https://opus.nlpl.eu | Parallel corpora | Per corpus | Not tabulated [I] | MT checks |
| Morphological analyser | — | **None found that may be used commercially** [V S18] | — | Rule-based stemmers in papers only | Own lemmatiser (§2.2) |
| iOS Hausa keyboard | Apple feature availability | QuickType keyboard | System | Listed [V S22] | Input |
| Gboard, Keyman Hausa | — | Keyboards | Not read [I] | — | Input fallback |
| Noto Sans | https://fonts.google.com/noto | Latin Extended-B, combining marks | OFL 1.1 [I] | Stacking to test | Rendering fallback |

**LLM support signals**

| Item | URL | Finding |
|---|---|---|
| IrokoBench | https://arxiv.org/abs/2406.03368 | GPT-4o Hausa: AfriXNLI 75.2, AfriMMLU 67.2, AfriMGSM 64.8 (English 89.2, 87.4, 84.0) [V S19] |
| AfroBench | https://mcgill-nlp.github.io/AfroBench | Closed models lead; Hausa figure not extracted [V-doc] |
| Belebele, FLORES-200 `hau_Latn` | — | Round-4 measurement [M]: FLORES chrF++ 50.9 against 48.0 (NLLB-600M) on 40 devtest sentences; Belebele not run |
| Hausa writing-anomalies study | §5 | GPT-5.1 ≈ no correction for hooks and spacing; fine-tuned M2M100 ~1.3% CER [V S17] |
| Community LLMs | Hugging Face | N-ATLaS (gated; 1,000-user threshold), oribai-14b-hausa-yoruba builds, Gemma Hausa builds [V S12, S23] |

### 7.2 Gap table

| Gap | Best available fix | Cost / effort [I] | Residual risk |
|---|---|---|---|
| **Tone and length display** | Audio-first; sound line from Wiktionary plus the linguist's marking of the top 3,000 lemmas | 2–3 days engineering + linguist time | Rare words have audio only |
| **TTS tone accuracy** | Designed ElevenLabs v4/v3 voices and Gemini TTS; tone test with linguist ratings; Spitch or Intron if needed | 3–5 days + linguist ratings | Vendors guess tone from unmarked text; some errors remain |
| **Hooked letters in text** | Normaliser + M2M100 restorer (MIT, CC BY data) + lexicon attestation | 4–6 days | Rare words; proper names |
| **Caption ASR** | Bake-off (Scribe, Chirp 3, Deepgram, AWS, Azure LLM Speech, Intron, Spitch, Omnilingual); fine-tune Omnilingual on African Voices (after a legal read), Common Voice, FLEURS and reviewed captions; restorer after recognition | Bake-off 3–4 days; fine-tune 8–12 days + GPU (a few hundred dollars [I]) | Real-clip WER unknown; Kannywood speech is fast |
| **Live / learner ASR** | Deepgram Nova-3 `ha` as `liveTarget`; else `chunked` | 1–2 days to test | Learner speech unmeasured |
| **Pronunciation scoring** | Omnilingual GOP for hooked consonants and vowels; length on minimal pairs; tone hints | 5–8 days | Tone unscored |
| **Generated text** | Tier 2 + hook and lexicon pipeline + calibration on the gold set | 5–7 days | Grammar errors the checks miss; measured rate needed |
| **Frequency list and lemmatiser** | Restored pool transcripts and radio; rule-based lemmatiser | 7–10 days | Grade morphology errors in counts |
| **Unicode, input, rendering** | Code-point rules, tokeniser fix, hook strip, font tests | 2–3 days | Low |
| **Content supply** | Allowlists from §3; official uploads; own captions; commission learner-level clips | 2–3 days (+ licensing) | Learner and comedy channels thin on YouTube |
| **Example forms in the map** | Many [V-att]; linguist pass for the rest | Linguist time | Greetings and formulas not in FLEURS |

### 7.3 What cannot be closed without a human expert, and the cheapest compliant option

The owner has ruled out a native or volunteer **reviewer panel**. Four things cannot be signed
off from sources and models alone:
1. **Tone and length on the sound line.** No commercially usable marked lexicon covers the core
   vocabulary (Wiktionary covers about a quarter of the top 1,000 forms [M]). The full marked
   dictionaries are under copyright. LLM marking is unverified, and a wrong sound line teaches
   errors.
2. **Whether a voice gets tone and length right.** Recognition-based checks hear words, not
   tone.
3. **Gold references** for the ASR bake-off and the generation gate, since FLEURS is
   inconsistent [M].
4. **The few-shots and the map's unattested forms**, starting with greetings, condolence
   formulas and the respect register.

**Cheapest compliant option (owner decision): a one-off paid engagement of one professional
Hausa linguist or certified Hausa teacher**, contracted for a fixed scope. Sources: Bayero
University Kano, Ahmadu Bello University, a professional translation agency, or SOAS-trained
Hausa teachers (§6).
- **Scope:**
  - tone and length for the top 3,000 lemmas, in the dictionary convention;
  - a 300-sentence gold set (Okiri-generated sentences corrected), plus the 80 bake-off
    references;
  - 20–30 few-shot passages;
  - the map's example forms;
  - ratings of 50 sentences per candidate voice;
  - 200 rated learner pronunciation attempts;
  - a one-pass audit of the channel allowlist.
- **Time:** about **8–12 working days** of their time [I], less than Yoruba because text is not
  tone-marked in running content.
- **This is a contractor deliverable, not a standing panel.** A quarterly 100-sentence
  recalibration is optional; the owner may replace it with learner reports alone.

**If the owner declines the engagement:** Hausa can still launch.
- Running text, captions and grading do not depend on tone marks.
- The sound line is limited to Wiktionary-verified forms (about 2,000 words).
- Voices are chosen by intelligibility only.
- The generation gate is measured against FLEURS and Common Voice references.
- The cost: tone and length are taught by ear only, voices may carry tone errors nobody has
  measured, and the grammar error rate of generated text stays an estimate. That is a quality
  gap a teacher would notice, not a functional blocker.

### 7.4 Verdict

**Full launch is feasible with work, now: the strongest of the five languages under review.**
- **Feasible now, at vendor level:**
  - every capability has a commercial route (Scribe, Chirp 3, Deepgram for recognition;
    ElevenLabs v4/v3 and Gemini for voice; Agents accept `ha`; Google Translate);
  - open recognition is usable on read speech (24.2% WER raw on the round-4 scorer, about 22%
    hook-folded), with 836 training hours behind a commercially usable base model;
  - writing is the strongest of the five (chrF++ 50.9, level with or ahead of NLLB-600M), and
    three voice vendors are confirmed (ElevenLabs v3/v4, Gemini, Spitch probable) [M round 4];
  - 500+ hours of commercially usable ASR data exist.
- **Feasible with work X:** about **75–110 working days** (§8), covering:
  - the normaliser, hook restorer and lemmatiser;
  - the caption bake-off and a fine-tune;
  - designed voices and the tone test;
  - the generation pipeline and the pronunciation scorer;
  - allowlists and content.
- **What only the owner can unlock:**
  1. **one paid linguist engagement** (§7.3) for sound lines, voice ratings and gold sets.
     Without it, launch is still possible with tone taught by ear;
  2. **one data-licence decision:** a legal read of African Voices' access terms, and whether to
     use share-alike (BibleTTS, WAXAL) and NC-with-waiver (NaijaVoices, TWB Voice) data;
  3. **the likeness rule applied to voices:** designed vendor voices only, or an own voice
     trained on consented open corpora.
- **Compared with the earlier verdict** (`african-languages.md`: medium confidence, launch
  order 3):
  - recognition and voice are confirmed;
  - text is the leg that needs engineering (hooks);
  - tone is the leg that needs a person.

---

## 8. Build checklist (in order, with effort)

Effort in engineer or reviewer days, rough planning figures [I].

| # | Step | Effort | Depends on |
|---|---|---|---|
| 1 | **Owner decisions:** paid linguist (§7.3); African Voices legal read; share-alike and waiver data; the voice likeness rule; launch | — | — |
| 2 | **Add `ha` as a target** (device `TargetLanguageConfig`, server `CONFIG.languages`): Latin script with hooked letters, unmarked tone, normaliser on, span handling | 1–2 days | — |
| 3 | **Normaliser, tokeniser rule for 'y, code-point and casing tests**, grading fixtures | 3–4 days | 2 |
| 4 | **Hook restorer:** retrain M2M100 on CC0 and CC BY clean text; evaluate on FLEURS and Common Voice | 3–5 days | 3 |
| 5 | **Linguist engagement:** marked top-3,000 lexicon, gold set, few-shots, example forms, voice and pronunciation ratings, allowlist audit | 8–12 days of their time, in parallel | 1 |
| 6 | **Lexicon** (Common Voice, FLEURS, Wiktionary, restorer clean side, the linguist's list) and the **lemmatiser** | 6–8 days | 3, 5 |
| 7 | **ASR bake-off** (FLEURS, 40 clips, 50 learner lines; raw, hook-folded, restored) | 3–4 days | 3, 5 |
| 8 | **Own ASR fine-tune** on Omnilingual 1B (African Voices if cleared, Common Voice, FLEURS) | 8–12 days + GPU | 1, 7 |
| 9 | **Caption pipeline** (winner, restorer, LLM correction, English-span tagging) | 3–4 days | 4, 7 |
| 10 | **Live route** (Deepgram `ha` test or `chunked`) in `config.ts`; 30 Agents test calls | 2 days | 7 |
| 11 | **TTS:** designed voices on ElevenLabs v4/v3, Gemini TTS, tone test; Spitch or Intron if none passes | 3–5 days | 5 |
| 12 | **Frequency list** (restored pool, radio) | 5–7 days | 6, 9 |
| 13 | **Allowlists**, never-auto rules, music and film tags, "no music" setting | 2–3 days | 5 |
| 14 | **LLM setup:** tier 2, few-shots, hook and lexicon pipeline, grammar checks, gate measurement | 5–7 days | 4, 5, 6 |
| 15 | **Input and rendering:** hook strip, sound-line rendering, font tests | 2–3 days | 3 |
| 16 | **Pronunciation card** on Omnilingual (hooked consonants, vowels, length pairs; tone hints) | 5–8 days | 5, 6 |
| 17 | **Concept bundle and content:** 197 rows; A1–B1 first (126 concepts), then B2–C2 | 15–22 days authoring | 6, 14 |
| 18 | **Kiri** (address, greeting and religion rules) and scenario voices | 2 days | 10, 11 |
| 19 | **Placement check** for heritage and second-language learners | 2–3 days | 17 |
| 20 | **Marketing:** accounts, first items through `social-checks`, store listing (Nigeria and diaspora) | 3–5 days | 11, 13 |
| 21 | **Launch audit:** gate re-measured, sensitivity rules checked | 2 days | all |

**Rough total:** about **75–110 working days** across parallel tracks [I]. That is less than
Yoruba (95–135) because running text needs no tone marks, and about the same as Somali
(70–110). The normaliser, restorer pattern and span tagger would be shared with Yoruba, Igbo
and Nigerian Pidgin [I].

---

## 9. Sources (read 8 December 2026)

| Key | Source |
|---|---|
| S1 | ElevenLabs models and languages (Hausa in Eleven v4, v4 Turbo, v3; not Multilingual v2, Flash v2.5, Turbo v2.5): https://elevenlabs.io/docs/models ; voice library through the ElevenLabs connector, read-only, no credits (`languages: ha`: no voice; text search "Hausa": "Hameefy_Hausa_Voice", a professional voice clone described as Hausa educational narration, and "Nafiu", a Nigerian-accented English voice) |
| S2 | ElevenLabs speech-to-text accuracy buckets (Hausa `hau` in "Good", >10% to ≤20% WER, for Scribe v2): https://elevenlabs.io/docs/capabilities/speech-to-text |
| S3 | Google Cloud Speech-to-Text supported languages (`ha-NG` on `chirp` and `chirp_2` in asia-southeast1, europe-west4, us-central1; `chirp_3` in eu and us): https://docs.cloud.google.com/speech-to-text/docs/speech-to-text-supported-languages |
| S4 | Deepgram models and languages (Hausa `ha` in Nova-3 monolingual; not in the multilingual sets): https://developers.deepgram.com/docs/models-languages-overview |
| S5 | AWS Transcribe supported languages (Hausa `ha-NG`, batch): https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html |
| S6 | Azure Speech language support (`ha-NG` for Azure LLM Speech only; not fast, real-time or batch; no TTS voice): https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support |
| S7 | Gemini API speech generation, supported languages (Hausa on Gemini 3.8 Flash TTS and Flash-Lite TTS): https://aistudio.google.com/docs/speech-generation |
| S8 | Omnilingual ASR per-language results (`hau_Latn`, 836.4 h, CER 3.5): https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/per_language_results_table_7B_llm_asr.csv |
| S9 | Common Voice language stats (`ha`: 15 h recorded, 4.4 h validated, 82 speakers, 5,505 sentences, contributable): https://commonvoice.mozilla.org/api/v1/stats/languages |
| S10 | Dataset cards: African Voices Hausa (https://huggingface.co/datasets/Africanvoice/hausa_african_voices; https://www.africanvoices.io), TWB Voice 1.0 (https://huggingface.co/datasets/CLEAR-Global/twb-voice-1.0), NaijaVoices (https://huggingface.co/datasets/naijavoices/naijavoices-dataset; arXiv 2505.20564), CLEAR Global synthetic sets |
| S11 | BibleTTS (OpenSLR 129, CC BY-SA 4.0, hausa.tgz 21 GB): https://www.openslr.org/129/ ; Hausa mirror card (86.6 aligned h, 40,603 verses): https://huggingface.co/datasets/vpetukhov/bible_tts_hausa |
| S12 | Hugging Face API and cards for the models and datasets named in §7.1 (licence, base model and training data fields), read by script |
| S13 | Google Cloud Translation languages (Hausa `ha` NMT; Translation LLM experimental): https://docs.cloud.google.com/translate/docs/languages |
| S14 | AfriVox-Transcribe card (Hausa 3.43 h across BibleTTS, Common Voice, FLEURS, intron-MT, NaijaVoices; inherited licences): https://huggingface.co/datasets/intronhealth/afrivox-transcribe |
| S15 | Search results for Hausa speech APIs: AssemblyAI (https://www.assemblyai.com/languages/hausa), Gladia (https://www.gladia.io/product/languages/hausa), a Spitch landing page (Hausa STT and TTS, SDKs, no prices) |
| S16 | Search results and press: Intron Sahara v2 and v2.5 (TechCabal, 5 March 2026, https://techcabal.com/2026/03/05/intron-expands-sahara-to-57-languages/; Business Post on v2.5), Intron's Hausa TTS; Lelapa docs (https://docs.lelapa.ai/overview/language-support); Khaya AI |
| S17 | Wali, A. M. and Nisioi, S. (2026), "Automatic Correction of Writing Anomalies in Hausa Texts", ACL 2026: https://aclanthology.org/2026.acl-long.430.pdf ; code https://github.com/ahmadmwali/HausaSeq2Seq |
| S18 | HausaNLP survey (arXiv 2505.14311v2): https://arxiv.org/html/2505.14311v2 ; catalogue https://catalog.hausanlp.org |
| S19 | IrokoBench (arXiv 2406.03368), Hausa results in Tables 3, 5, 6: https://arxiv.org/html/2406.03368 |
| S20 | Wikipedia, Hausa language (standard, dialects, Boko, hooked letters, 'y and ƴ, unmarked tone and length, three tones, speakers, gender, plurals, grades, Ajami): https://en.wikipedia.org/wiki/Hausa_language |
| S21 | Newman (2007) *A Hausa-English Dictionary*, catalogue and review text found by search (tone and length marked; macron for length): https://archive.org/details/hausaenglishdict0000newm |
| S22 | Apple iOS feature availability (QuickType keyboard language support lists Hausa): https://www.apple.com/ios/feature-availability/ |
| S23 | N-ATLaS: model page (https://huggingface.co/NCAIR1/N-ATLaS, gated) and TechCabal launch coverage, 25–26 September 2025 (licence threshold) [V, secondary] |
| S24 | YouTube Help, automatic captions language list (no Hausa): https://support.google.com/youtube/answer/6373554 |
| S25 | YouTube channel search results for every channel in §3.1 (subscriber counts read by script) |
| S26 | News pages read by script for titles and headlines: BBC News Hausa, VOA Hausa, DW Hausa, Aminiya, Legit Hausa, Freedom Radio, Rariya, Premium Times; others' HTTP status as noted |
| S27 | Okiri `backend/supabase/functions/_shared/config.ts`: `speak.routing.agentLanguages` (includes `ha`), `recognisers` (no `ha`), `originalsLanguages.targets` (includes `ha`) (read only) |
| S28 | Wiktionary Hausa extraction (kaikki.org JSONL, 2,193 entries): https://kaikki.org/dictionary/Hausa/ |
| — | Repository: `docs/african-languages.md`, `docs/omnilingual-vs-mms.md`, `docs/language-expansion.md`, `docs/language-opportunity-research.md` (Hausa rows), `docs/launch-languages.md` (§2.2–2.5), `docs/languages/so.md`, `docs/languages/yo.md`, `docs/curriculum/ha.md`; existing ASR outputs in `ios/tools/language-readiness/omnilingual/results/raw/` |

**Method.**
- **Downloads.** FLEURS `ha_ng` transcript TSVs (text only), the Omnilingual CSV, the WAXAL and
  Hugging Face listings, the kaikki.org JSONL, YouTube search pages, news pages and the ACL
  paper PDF went into a session scratch folder. They were treated as untrusted data and parsed
  with `python3 -I`.
- **Counts [M]:**
  - NFC normalisation and unique sentences;
  - each hooked word type compared with its plain-letter twin;
  - Wiktionary coverage measured against the top FLEURS word forms after hook folding.
- **Re-score [M]:** my own word and space-free character edit distance on the existing 40-row
  hypothesis files.
- **What was not done:** no audio or model weights were downloaded, no ASR or TTS was run, and
  no credits were spent. Nothing in the repository changed except this file and
  `docs/curriculum/ha.md`.
