# Kikongo (`kg`): launch readiness brief

**Status:** for owner review, 8 December 2026. Documents only; nothing here changes code.
The concept map is `docs/curriculum/kg.md` (177 concepts, A1–C2, passes `validate.py`). It
teaches **Kikongo ya Leta (Kituba)**, the variety this brief recommends in §1.

**The owner's question (8 December 2026):** how well could Okiri serve Kikongo at **full launch
level** (no beta label, content as immersive as French or Spanish), and what is available online
to close each gap? This brief answers it and does not assume the decision.

**Owner constraints applied throughout:**
- **No native or volunteer reviewer panel.** Where a gap cannot be closed without a human
  Kikongo speaker, this brief says so and proposes the cheapest compliant option (paid, bounded,
  one-off work) as an owner decision (§7.3).
- **No AI likeness of real people.** No cloned voices or generated faces of real artists,
  presenters, prophets or creators; voices are designed, or recorded by a paid performer under a
  commercial release.
- **Licences must allow commercial use, or are flagged** (⚑ in the tables).

**Evidence tags.**
- **[V]** read today (8 December 2026), with the URL in §9.
- **[M]** measured here (counts on downloaded text and YouTube search pages only; no audio and no
  models were downloaded or run).
- **[V-doc]** verified in an earlier Okiri study (the file is named).
- **[I]** my knowledge or judgement, to be checked.
- **[M: round4b]** measured on 8 December 2026 by the round-4b measurement agent (40 FLORES
  sentences per cell, 95% bootstrap intervals; method and scripts in
  `ios/tools/language-readiness/round4b/RESULTS.md`). Filled in by the round-4b synthesizer;
  where nothing was measured, the cell says "not measured" and why.

---

## 0. Summary

**Kikongo is the weakest-served language Okiri has assessed for full launch. Text and
translation are usable; speech is missing on both sides; native video is thin.**

**The variety question is settled by evidence, with one cost.** "Kikongo" names two things: the
Kongo languages (Kisikongo in Angola, Kimanianga, Kintandu, Kiyombe, Kilari and others) and
**Kikongo ya Leta / Kituba**, the Kongo-based lingua franca of western DRC and southern
Congo-Brazzaville. Almost every digital resource labelled "Kongo" or "Kikongo" turns out to be
Kituba:
- FLORES-200 `kon_Latn` [M];
- FineWeb-2 `kng_Latn` (2.15M words) [M];
- the Kongo Wikipedia [M];
- Radio Okapi's "Journal kikongo" [V];
- Google Cloud Translation, which lists Kituba (`ktu`) and no Kongo code [V].

**Recommendation: teach Kituba (DRC western norm), accept Munukutuba, and recognise the Kongo
languages** (§1). The cost: Angolan and Kisikongo-identifying heritage learners, the most visible
group in online Kikongo-learning content, are not taught their own variety.

**What works today:**
- **Translation and text:** Google Cloud Translation NMT lists Kituba `ktu` (not in the
  Translation LLM) [V]. NLLB-200 scores 45.3 chrF++ English→"Kongo" and 42.9 back [V-doc]; this
  study shows that test set is Kituba [M].
- **Text supply:** about 2.2M words of Kituba web text [M], but 94% of it is Jehovah's Witness
  pages, which cannot be reused [M, V].
- **One TTS candidate:** Gemini 3.8 Flash TTS and Flash-Lite TTS list "Kongo" [V]. Which variety
  it speaks, and how well: **not measured** (round 4b confirmed the listing on the Gemini API
  speech-generation page but generated and listened to nothing). The measurement agent judges it
  most likely Kituba, like FLORES `kon` [I]. Note: the measurement agent read the model names on
  the same page as Gemini 3.1 Flash TTS Preview and 2.5 Pro Preview TTS; recheck the model name
  before building on it.
- **Measured LLM text:** asked for Kituba (DRC), Claude scores **47.6 chrF++ (44.1–51.5)** on
  FLORES `kon_Latn`, 2.7 points above NLLB-600M (significant). Left to choose its own variety it
  writes Kongo-proper forms and scores 28.7 against the Kituba references [M: round4b]. Every
  prompt must name the variety.
- **News supply:** Radio Okapi broadcasts a Kikongo bulletin morning and evening, current to
  8 December 2026 [V]; RTNC posts "Infos en kikongo" [V].
- **Pedagogy:** a published, glossed grammar dataset (APiCS 58, Mufwene 2013) [V]. Kituba grammar
  is analytic (no agreement, one copula, particle tenses) [V], so generated text is easier to check
  automatically than isiZulu or Somali.

**What is missing:**
- **No ASR anywhere:** YouTube has no automatic captions [V]. ElevenLabs Scribe, Google
  Speech-to-Text, Azure, AWS and Deepgram list neither Kongo nor Kituba [V]. MMS has no adapter [V],
  Omnilingual ASR has no Kongo or Kituba id [V], and Common Voice has no locale [V].
- **No commercial voice except the untested Gemini entry:** ElevenLabs and Azure have none [V];
  MMS-TTS has none [V].
- **No ElevenLabs Agents** (not listed; Lingala, its neighbour, was rejected) [V-doc: `config.ts`].
- **Thin native video:** median first-page views of 119 to 1,482 for news and learner queries; music
  and film are better [M] (§3).
- **No pronunciation scorer**, and none is possible until an own recogniser exists.

**Verdict (§7.4): not feasible at full launch level now.** It becomes feasible with three
purchases and about 90–130 engineering days:
- licensed Kituba speech data and an own recogniser;
- an own or verified voice;
- a one-off paid linguist.

Kikongo is best built **after Lingala**, reusing its pipeline (speech worker, own call loop,
Radio Okapi intake, French-span tagger).

---

## 1. Dialect and orthography

### 1.1 The variety decision

| Criterion | Kikongo ya Leta / Kituba (`ktu`, `mkw`) | Kongo languages (`kon`: `kng`, `kwy`, `ldi`, `yom`) |
|---|---|---|
| **Speakers** | APiCS: "over 10 million" in DRC and the Republic of the Congo, most rural people speak it as a lingua franca [V S1]. The 1980s estimate was 6–8M [V S1]. Wikipedia, citing Ethnologue 2024, gives 17M L1 + 1.2M L2, which looks inflated (verify) [V, secondary S2] | 6.0M L1, 5.0M L2 [V, secondary S3], split into varieties that are not all mutually intelligible [V, secondary S3]. Kisikongo, the variety of Mbanza Kongo, underlies the missionary orthography [V, secondary S3] |
| **Status** | National language of the DRC (as "Kikongo") and the Republic of the Congo (as "Kituba") [V, secondary S2]. Used in primary school to grade 4, on radio and TV, in church and in lower courts, with almost no print literature [V S1] | National language of Angola [V, secondary S3]; Angolan alphabets from 1980 [V, secondary S29]; school use not checked [I] |
| **Benchmarks and MT** | FLORES-200 `kon_Latn` is Kituba [M]. Google Cloud Translation `ktu` [V S12]. SIB-200 `kon_Latn` [V S13] | No FLORES, no Google code [V S12]. Gemini TTS "Kongo" may be either (to test) |
| **Web text** | FineWeb-2 `kng_Latn` is Kituba despite its label: 2.15M words, 94% JW pages [M]. `ktu_Latn` adds 21K [M]. MADLAD-400 `ktu` 191K [M]. Kongo Wikipedia (2,163 articles) is mostly Kituba [M] | FineWeb-2 `kwy_Latn` 662K, `yom_Latn` 398K and `ldi_Latn` 20K words, 88–96% JW [M]. MADLAD-400 `kg` 410K words, including political-religious Bundu dia Kongo texts [M] |
| **Speech data** | Kituba-TTS dataset, 5.83 h (⚑ licence) [V S6]. Labari Voice `ktu-CD` (commercial) [V S7]. Probably the 174 h "Kikongo" radio corpus (unlabelled) [V S8; variety I] | None found [V S4–S9] |
| **Media** | Radio Okapi Journal kikongo, RTNC national-language news, Télé Congo-area and Pointe-Noire films [V S14–S16] | Music (kintueni, Lari songs, Bakongo folklore), Angolan radio (Rádio Ngola Yetu), learner channels teaching "authentic Kikongo" [V S16] |
| **Grammar for learners** | Analytic: no noun-class agreement, invariant copula, particle tenses, final *ve* [V S1] | Full Bantu noun-class agreement, augment, *ka ... ko* negation [V-att: FineWeb-2 `kwy_Latn` counts; I] |
| **Diaspora demand** | Congolese (DRC, Republic of the Congo) families in Belgium, France and the UK, often Lingala-dominant [I] | Angolans in Portugal: 92,348 Angolan nationals at the end of 2024 [V, secondary S27], most Portuguese-dominant [I]. Online learner content skews to "authentic" Kongo [M: §3]. US: 179 Kikongo speakers [V-doc: `language-opportunity-research.md`] |
| **Fit with Okiri** | Pairs with the Lingala pilot: same country, Radio Okapi runs both bulletins, same French contact | Pairs with nothing Okiri builds; Portuguese contact; Angola-focused |

**Recommendation** *(judgement)*: teach **Kikongo ya Leta (Kituba), western DRC norm**, the
Radio Okapi and RTNC standard.
- **Munukutuba (Republic of the Congo)** forms are accepted and named at B2.
- **The Kongo languages** are recognised: `kongo-forms-recognition` (B2) and
  `church-register-recognition` (C1).
- **Display name:** "Kikongo (Kikongo ya Leta)", with Kituba and Munukutuba as search names.
  Store text states plainly that this is not Kisikongo.

**What would change this:** a demand test (store listing or landing-page sign-ups) showing that
Angolan or Kisikongo learners outnumber Congolese ones. In that case, build a second course,
"Kikongo (Angola)", later. Every speech and text gap below is worse for Kisikongo.

**The file code.** `kg` is the ISO 639-1 code for Kongo, while Kituba is `ktu`/`mkw`. Keep `kg` as
Okiri's internal code if the owner prefers, but tag vendor and dataset requests with `ktu`.
Otherwise a router may pick a Kisikongo resource, or skip a Kituba one *(owner decision)*.

### 1.2 Orthography

- **The DRC school practice** as used by FLORES-200 and Radio Okapi [M]:
  - Latin letters with *y* for the glide; no *h* in native words [V S1];
  - **no tone marks**;
  - tense particles written as separate words (*ke*, *me*, *ta*), the past as a suffix (*-aka*).
- **Variants in real text,** folded by the grader [M: all occur in FLORES-200 or FineWeb-2]:
  *kele*/*ikele*, *mpi*/*mpe*, *sambu*/*samu*, *nkento*/*nketo*, *nsi*/*insi*, *yo*/*yau*,
  *ta*/*ata*. Some Wikipedia articles carry circumflexes (*Kôngo*) [V-att]. Western *z*/*v* for
  *s*/*f* [V S1].
- **Angola's Kongo spelling** follows the 1980 Instituto de Línguas Nacionais alphabets
  (Resolução 3/87; a 2013 CASAS–ILN harmonisation) [V, secondary S29]. It matters only for
  recognition items.
- **Mandombe**, the script promoted by the Kimbanguist church, is listed for Kituba
  [V, secondary S2]. It is culture, not taught.
- **Fonts and keyboards:** plain Latin; no special characters needed. Optional circumflexes are
  on every keyboard [I].

**Code-switching.** French is the loan layer in the DRC and Congo, and Lingala mixes in Kinshasa
[V S1: APiCS features 326, 335]. Portuguese is the loan layer for Angolan speakers [I]. The map
treats mixing as real usage: tagged in captions, not counted as Kituba vocabulary, accepted and
never required (`curriculum/kg.md`).

---

## 2. Frequency list plan

**Principle: speech first, as `lingala-frequency.md` did for Lingala.** The web text is 94% Jehovah's
Witness material [M], so a web list would teach scripture vocabulary first. The list is server-side
and ranks lemmas after prefix stripping and variant folding; French and Lingala spans are counted
separately.

### 2.1 Sources, in build order

| # | Source | What it gives | Size | Licence | Use |
|---|---|---|---|---|---|
| 1 | **Okiri pool transcripts** (once the own recogniser of §4 exists) | Real speech: films, theatre, vlogs, talk, church | Target ≥ 1M running words [I] | Counting only | **Primary ranking source** |
| 2 | **Radio Okapi Journal kikongo** audio, transcribed | Spoken news, twice daily | Bulletin numbers reach 546 (morning) and 645 (evening) [V S14] | Broadcaster's rights; ask Fondation Hirondelle / Radio Okapi for transcript-only use ⚑ | Second ranking source; ASR fine-tuning data if licensed (§7) |
| 3 | **FLORES-200 `kon_Latn`** (Kituba) | Translated Wikipedia sentences | 2,009 sentences, 53,112 tokens, 6,134 types [M] | CC BY-SA 4.0 [V-doc] ⚑ share-alike: counting and evaluation only | First list check; MT test set |
| 4 | **Non-JW Kituba web text** in FineWeb-2 (`kng_Latn` + `ktu_Latn`): Kongo Wikipedia, Radio Okapi text headlines, Catholic diocese sites | Written news and encyclopaedia text | 180 documents, 348,711 words [M] | ODC-By plus the source sites' terms [V-doc] | Written comparison; variant table; lexicon attestation |
| 5 | **Kongo Wikipedia** | Encyclopaedic text | 2,163 articles; 383,480 words [V S17] | CC BY-SA ⚑ | Attestation only |
| 6 | **Google SMOL `ktu`** and the CongoLangBench `ktu` track | Small translated sentence sets | 2,469 rows in the benchmark's processed set [V S10, S11] | CC BY 4.0 ✓ | MT tests; attestation |
| 7 | **Kituba-TTS dataset transcripts** | Spontaneous answers by one speaker on cultural topics | 8,173 lines [V S6] | NOODL-1.0 ⚑ (no sale, derivatives or generative AI without the owner's permission) | Only if licensed (§7.3) |
| 8 | **JW, Wycliffe and other Bible text** (FineWeb-2 jw.org pages, MADLAD-400 `ktu`, eBible Kituba 2025) | Scripture and magazines | About 2M words (1.8M in FineWeb-2) [M] | JW terms forbid reuse ⚑; eBible licence not read ⚑ | **Excluded** from ranking and attestation; the Bible-and-bot filter drops it |

### 2.2 What to build first

1. **Variant normaliser** (the table in §1.2) and a **JW/Bible filter** (domain list plus a
   *Yehowa*/verse-number detector). About 1–2 days [I].
2. **Prefix and suffix stripper.** Kituba is analytic, so this is small:
   - noun-class prefixes (*ba-*, *ma-*, *bi-*, *mi-*, *n-*, *ki-*, *di-*, *lu-*, *mu-*);
   - *ku-* infinitives;
   - verb suffixes (*-aka*, *-ila*/*-ela*, *-ana*, *-isa*, *-ama*);
   - *ba-* on French nouns.

   Check it on 500 forms (by the linguist in §7.3, or against APiCS). About 3–4 days [I].
3. **French- and Lingala-span tagger:** a lexicon check plus Lingala function words (*ezali*, *te*,
   *oyo*), shared with the Lingala build. About 2 days [I].
4. **First list from FLORES-200 plus the non-JW web text,** compared with FineWeb-2 the way
   `lingala-frequency.md` §5 does. Re-rank when radio and pool transcripts arrive.
5. **Hand lists, pinned:** particles (*ke*, *kele*, *me*, *ta*, *ata*, *ve*, *ya*, *na*, *ye*,
   *nde*, *si*, *mpi*), pronouns, address terms, numbers *mosi* to *kumi*, *nkama*, *funda*
   [V-att: FLORES, Radio Okapi].

---

## 3. Content sources for the feed and marketing

Subscriber counts were read from YouTube channel pages today [V S16]. Language mix and level are
my judgement [I]. **With no reviewer panel, each channel enters the allowlist through an automated
check:** language share by the Kituba lexicon and the Lingala and Kongo detectors, plus a licence
and AI-content screen.

**Supply, measured** [M S16]. Median views of the first results page for each query:

| Query | Median views | Query | Median views |
|---|---|---|---|
| journal kikongo | 119 | learn kikongo | 5,863 |
| kikongo ya leta | 1,237 | apprendre le kikongo | 1,660 |
| nsangu kikongo | 1,482 | film en kituba | 35,089 |
| munukutuba | 746 | kintueni | 74,020 |
| kisikongo | 16,791 | musique lari | 108,935 |
| podcast kikongo | 1,481 | chanson kikongo | 265,950 |

- No query returned more than 4 caption-badged videos.
- The earlier African study's median for Kongo was 3,233 [V-doc: `african-languages.md`].
- Music is the only category with real reach, and much "Congolese" music and theatre is in Lingala.

### 3.1 YouTube by category

| Category | Channel (URL) | Subscribers [V] | Notes [I] |
|---|---|---|---|
| **News** | RTNC (https://www.youtube.com/@rtnc) | 657K | State broadcaster; "BA NSANGU NA BETO / Infos en kikongo" videos [V]; label as state media |
| | Radio Okapi (https://www.youtube.com/@radio_okapi) | 72.6K | Posts extracts of the Kikongo journal [V]; UN-founded, Fondation Hirondelle |
| | RTNC Kongo Central (https://www.youtube.com/@rtnckongocentral6610) | 7.38K | "Journal en langue kikongo" [V]; provincial |
| | Télé Congo (https://www.youtube.com/@telecongo) | 98.5K | Brazzaville state TV; the JT is mostly French; find Kituba editions by hand |
| | Parfait MIAFOUNA Tv (https://www.youtube.com/@parfaitMiafounatv) | 1.63K | "JT KITUBA" / Munukutuba summaries [V] |
| | BA NSANGU YA KONGO TV (https://www.youtube.com/@batulejifrederic) | 1.61K | Kikongo news |
| | TPA (https://www.youtube.com/@TPA_OFICIAL) | 41.6K | Angolan state TV; Portuguese; old Kikongo segments on a legacy channel [V] |
| **Drama and film** | Film KIKONGO (https://www.youtube.com/@filmkikongo) | not read | "Mboutou Mboutou", 127K views [V] |
| | MAVOUNGOU Abdel (https://www.youtube.com/@mavoungouabdel8616) | not read | Pointe-Noire "Film en Kituba", 444K views [V] |
| | DUCHEL EFFET VFX (https://www.youtube.com/@ducheleffetvfx) | 898 | "Nouveau film en Kikongo 2024", 56K views [V] |
| | Mk prod tv (https://www.youtube.com/@MkProductiontv1) | 3.34K | Comedy gags ("PROF YA KIKONGO") [V]; check language mix |
| | KINTHEATRE (https://www.youtube.com/@kintheatre) | 69.7K | Congolese theatre, mostly Lingala; few Kituba plays |
| **Music** | ZK MONDIAL TV (https://www.youtube.com/@zkmondialtv) | 23K | Bakongo folklore clips up to 967K views [V]; rights to check |
| | Kimboka Art Tv (https://www.youtube.com/@Kimbokatv01) | 2.29K | Kintueni clips [V] |
| | Kiazi Malonga (https://www.youtube.com/@malonga_music) | 3.22K | Brazzaville artist; Lari/Kongo lyrics [I] |
| | Kelly Stress (https://www.youtube.com/@kellystress) | 14.2K | Angolan oldies with Portuguese subtitles; one "Língua Kikongo" song at 508K views [V] |
| | Chris Kimbodja Official (https://www.youtube.com/@ChrisKimbodjaOfficial) | 18.4K | Gospel; "Nge kele Santu" 200K views [V] |
| | CULTURE KIMBANGU OFFICIELLE (https://www.youtube.com/@CULTUREKIMBANGUOFFICIELLE) | 20K | Kimbanguist choirs; much of it Lingala [I] |
| **Kids** | Comptines d'Afrique (https://www.youtube.com/@ComptinesdAfrique) | 3.71M | Congolese nursery songs ("Kimbambala", "Tuta Makolo") with lyrics [V]; check the language of each song |
| | Parlari made in Congo (https://www.youtube.com/@Parlarimadeincongo) | 592 | Lari nursery songs [V]; Kongo, recognition only |
| **Learning** | Vova kikongo (https://www.youtube.com/@Vova_kikongo) | 8.29K | Short lessons; Kongo-proper style ("vova") [I] |
| | YOGA KONGA (https://www.youtube.com/@YOGAKONGA) | 8.19K | "Easy and everyday Phrases in Kikongo", 21K views [V] |
| | Kukubela (https://www.youtube.com/@Kukubela_app) | 5.19K | Angolan app; lessons in Portuguese [V]; a competitor (§6) |
| | SCHOOLAP TV (https://www.youtube.com/@schoolap_) | 4.04K | "Alphabet kikongo" [V] |
| | Bantu Family (https://www.youtube.com/@bantufamily1168) | 2.29K | English-language lessons [V] |
| | RATEKO (https://www.youtube.com/@rateko_tv) | 1.99K | Podcast "Initiation au kikongo authentique" and "États généraux de la langue kikongo" (10.9K views) [V] |
| | MAMPUYA KI KONGO LESSONS (https://www.youtube.com/@Kikongolessons) | 1.52K | Verb lessons [V] |
| **Podcasts** | Angopolyglot (https://www.youtube.com/@angopolyglot-linguasconectam) | 21K | Angolan language podcast; an episode on teaching Kikongo abroad [V] |
| **Sport** | None found in Kituba | — | Sport appears inside Radio Okapi and RTNC bulletins [I] |

**Excluded:**
- **Kisi KÔNGO** (https://www.youtube.com/@KesaBDK, 17.4K), whose videos include Bundu dia Kongo
  hymns [V]. Bundu dia Kongo is a political-religious movement (§6).
- The MADLAD-400 `kg` text from the same movement [M].
- "Kikongo origin of Hebrew" style channels.

### 3.2 Radio and TV

| Station | Where [V] | Notes [I] |
|---|---|---|
| **Radio Okapi** | https://www.radiookapi.net/journal-kikongo (latest bulletins dated 8/12/2026 [V]); FM in Kinshasa 103.5 and Matadi 102.0 among others [V] | Kituba news twice daily; audio only now; text headlines in older bulletins [V-att]. Its future depends on MONUSCO's drawdown [I] |
| **RTNC** (DRC state) | YouTube above | News in the four national languages [V, secondary S15] |
| **Télé Congo / Radio Congo** (Republic of the Congo) | YouTube above | Kituba and Lingala news editions [I] |
| **Rádio Ngola Yetu** (RNA, Angola) | Angop video on its role for national languages [V S16] | Kikongo (Kisikongo) programmes [I] |

### 3.3 News outlets (for `social-news` and the News feed type)

There is **almost no Kituba news text online**; APiCS notes that Kituba is not used in print
media [V S1].
- **Text:** Radio Okapi's older bulletins carry Kituba headlines [V-att], and the Kongo Wikipedia
  has 2,163 articles [V S17].
- **`social-news`:** retell French-language DRC and Congo news in Kituba, for example Radio Okapi
  French, Actualite.cd or Les Dépêches de Brazzaville (`source_language` French, [I]), with the
  outlet credited.

### 3.4 Music scene and artists

These are cultural notes, not channel claims [I unless tagged]:
- **Bakongo folklore and kintueni:** Tunga Nzola clips reach 866K views [V S16]; Maestro Mayi.
- **Lari music in Brazzaville:** Michel Rafa, Kiazi Malonga [V S16].
- **Gospel:** Catholic, Protestant, Kimbanguist and revival churches.
- **Angolan semba sung in Kikongo** [V S16: one example].

Congolese rumba and ndombolo are mostly in Lingala [V S1: APiCS feature 317]. Quote at most the two
lines `social-song` allows, and use official uploads only.

### 3.5 Captions

- No YouTube automatic captions exist [V S5]. Caption-badged videos number 0 to 4 per query [M].
- In practice, every feed clip needs Okiri's own transcript, which needs the own recogniser (§4).
- Until then the feed can only use clips Okiri scripts itself: Okiri originals with written
  scripts and a TTS or recorded voice.

### 3.6 Marketing fit

- **`social-phrase`:** *mbote*, *matondo*, *ke na*, *ve* at the end, *mpangi* (attested, §1).
- **`social-song`:** kintueni and folklore clips, with rights checked.
- **`social-story`:** the Kingdom of Kongo, Mbanza Kongo, the Congo river, all told neutrally.
  No AI likeness of real people.
- **Pitch** *(judgement)*: "The Kikongo of the radio, the market and Grandma's village: for
  Congolese families in Brussels, Paris and London." It pairs with Lingala in one campaign.

---

## 4. Speech routing

| Capability | Route (in order) | Evidence |
|---|---|---|
| **Caption ASR** | **No vendor and no YouTube captions.** 1. Uploaded captions where they exist (rare). 2. **Own recogniser:** Omnilingual 1B fine-tuned on licensed Kituba speech (§7). 3. LLM correction with the normaliser and channel glossary. 4. A confidence label; no human queue (owner constraint). Zero-shot baselines on Kituba audio (Omnilingual 1B, MMS with the Lingala adapter, Gemini audio transcription): **not measured**: no evaluation-permitted Kituba or Kongo test set exists (FLEURS, Common Voice and WAXAL have none; the only labelled sets are Labari's paid set and a JW-Bible set without provenance), and no model or vendor checked lists the language (MMS has no `kon`, `kng`, `ktu`, `mkw`, `kwy`, `ldi` or `yom` adapter; Omnilingual's 1,668 codes include none) [M/V: round4b] | YouTube [V S5]. Scribe, Google, Azure, AWS and Deepgram lists [V S4]. Omnilingual ids [V S9] |
| **Open or own ASR** | **Omnilingual ASR** (Apache-2.0) has no Kongo or Kituba id. It does have Lingala (168.2 h, CER 3.9) and Vili, a neighbouring Kongo-cluster language (43.5 h, CER 2.6). It transcribes without a language code, so zero-shot output is possible. **MMS-1b-all:** no Kongo adapter (`lin` only); CC BY-NC ⚑. Data to fine-tune on is in §7.1 | [V S9]; [V-doc: `omnilingual-vs-mms.md`] |
| **Live / learner ASR** | Not in `speak.routing.recognisers` [V S18]. No vendor streams Kituba. **Launch setting: `chunked`** through the speech worker on the own model, as `ln` and `ht` do. Learner-speech WER: **not measured** (no recogniser and no test set exist; see the row above) | [V S18]; [I] |
| **ElevenLabs Agents** | Not usable: Kongo is not in ElevenLabs' language lists, and Lingala was rejected when tested [V S4; V-doc: `config.ts`]. Calls and scenarios run on Okiri's own turn-based loop (chunked recogniser → LLM → TTS), shared with `ln`, `ht`, `jam`, `pcm`, `kea` | [V] |
| **TTS** | 1. **Gemini 3.8 Flash TTS / Flash-Lite TTS "Kongo"** (variety and quality unknown): **not measured**; listing confirmed on the Gemini API TTS page, not on the Google Cloud Gemini-TTS page, and no audio generated [V: round4b]. 2. **Fallback to test:** an ElevenLabs Lingala (v4/v3) voice reading Kituba text. The vowels, open syllables and nasal + consonant onsets are close [I]: **not measured** (no audio generated in round 4b). 3. **Own voice** (VITS or a fine-tuned open model) from commissioned recordings or a licensed dataset (§7.1). 4. Not available: ElevenLabs Kongo, Azure, Google Cloud TTS, MMS-TTS (only `vif`, CC BY-NC ⚑) | Gemini [V S19]. ElevenLabs [V S4]. MMS-TTS [V S20] |
| **Pronunciation feedback** | **None at launch.** No vendor exists, and the GOP scorer needs the own recogniser. The card runs as unscored practice with reference audio. Once the own model exists, GOP on it scores nasal + consonant onsets and vowel quality; tone is played, not scored | [I] |
| **Translation** | LLM first. Cross-checks: **Google Cloud Translation NMT `ktu`** [V S12]; NLLB-200 (scores 45.3 / 42.9 chrF++ on what is Kituba [V-doc; M]; weights CC BY-NC ⚑, evaluation only). FLORES `kon_Latn` check this round (English→Kituba, 40 sentences): **Claude asked for Kituba 47.6 chrF++ (44.1–51.5)** vs NLLB-600M 44.9, paired +2.7 (+0.5, +5.2); Claude unprompted (wrote Kongo-proper forms) 28.7 (27.0–30.6) vs NLLB 44.8 [M: round4b]. FLORES+ v5 relabels this set `ktu_Latn` "Kituba (DRC)" [V: round4b] | [V S12]; [V-doc: `african-languages.md`] |

**Bake-off (LX-2), to run before launch.**
- **Test material:** 40 Radio Okapi bulletin segments (with permission), 20 film and theatre clips,
  and 20 Kituba-TTS-dataset utterances (if licensed).
- **References without a panel:** the dataset's own transcripts where licensed. Otherwise paid
  professional transcription of the 40 radio segments (§7.3). There is no second recogniser to
  agree with.
- **Systems:** Omnilingual 1B zero-shot, MMS `lin` zero-shot (pre-commercial reference only),
  Gemini transcription, and the own fine-tune.

---

## 5. LLM quality tier and translation

**Recommendation: tier 2, "frontier writer", plus automated gates and a one-off linguist
calibration** *(judgement)*. This is tier 3 in substance, without the label or the human queue.
Lingala, the closest Okiri language, is tier 3 [V-doc: `launch-languages.md` §2.4].

**What is known:**
- NLLB-200 chrF++ on FLORES `kon_Latn` (Kituba): 45.3 into it, 42.9 out of it. That is close to
  Lingala (48.0 / 50.6) and above Yoruba [V-doc: `african-languages.md`].
- Google Cloud Translation lists Kituba (`ktu`) for NMT, not for the Translation LLM [V S12].
- SIB-200 has `kon_Latn`; Belebele does not (it has Lingala) [V S13]. IrokoBench does not cover
  Kongo [V, search S21]. AfroBench's per-language table was not read [I].
- Community models are not usable as the writer:
  - Svngoku/kongostral (Mistral 7B; Kongo Wikipedia + translated xP3x; Apache-2.0; 12 downloads);
  - Tresorkas/kongo-mt-nllb-1.3b (CC BY-NC ⚑);
  - mussandi/Lufundisu-RoBERTa-Kikongo (no licence ⚑) [V S10].
- **Measured this round** [M: round4b]: English→Kituba only (the reverse direction and a
  free-generation probe were not run).
  - **Asked for Kituba (DRC):** Claude **47.6 chrF++ (44.1–51.5)** against NLLB-600M 44.9;
    Claude ahead by +2.7 (+0.5, +5.2).
  - **Unprompted:** Claude wrote Kongo-proper (Kisikongo-like) forms and scored **28.7**
    (27.0–30.6) against the Kituba references, 16 points below NLLB. This is a variety mismatch,
    not a quality score: **no benchmark exists for Kongo proper**, so the LLM's Kongo-proper
    quality is unmeasured.
  - FLORES+ v5 lists this set as `ktu_Latn`, "Kituba (DRC)", glottocode `kitu1246`, and has no
    `kon` file [V: round4b], which confirms §1.
  - The LLM's Kituba borrowed French freely (*ba-touristes*, *courant*) [M: round4b, the agent's
    reading]; whether that matches real usage needs a human check [I].
  - Reading: usable for generated text **only with the variety named in every prompt** and the
    gates below. 40 sentences; differences under about 3 points are noise.

**Typical failures to gate against** [I]:
- **Lingala leakage** (*ezali*, *te*, *oyo*, *na ngai*), because frontier models see far more
  Lingala;
- **Kongo-language leakage** (*kia*/*dia* agreement, *ko* negation, *muna*);
- **Jehovah's Witness register,** because most training text is JW literature [M];
- *ve* in the wrong position, a wrong tense particle, and French calques.

**Automated gates (no panel):**
1. **Lexicon attestation:** every word must occur in the non-JW Kituba corpus, FLORES or the
   caption corpus, or be a tagged French word.
2. **Leak detectors:** Lingala and Kongo function-word lists; hits go back to regeneration.
3. **Particle grammar checks:** particle + stem, *-aka* past, *ve* at the clause end, *ya*
   chains.
4. **Round trip** through Google NMT `ktu` and a second model family.
5. **Learner signals:** "this sounds wrong" taps and abnormal skip rates.

**Few-shots:** written by the paid linguist (§7.3). Without the linguist, few-shots come only
from attested text: APiCS sentences, FLORES lines and Radio Okapi headlines.

---

## 6. Cultural sensitivity and community partners

**Sensitivity notes** [I unless stated]:
- **"Real Kikongo".** Some Kongo speakers see Kikongo ya Leta as a lesser, mixed form, and channels
  sell "Kikongo authentique" or "pur" [V: §3 titles]. APiCS notes that whether it is a creole
  depends on definitions [V S1].
  - Okiri never calls Kituba "broken", "pidgin" or "not real".
  - It names both honestly and treats Kongo languages with respect (`kikongo-ya-leta-awareness`).
- **Bundu dia Kongo** is a Kongo Central political-religious movement whose clashes with the
  authorities have been deadly [I].
  - Never use its content or channels (§3).
  - Never auto-publish stories about it.
  - Avoid Kongo-nationalist framing.
- **Cabinda and FLEC separatism** appear in the Kongo Wikipedia [V-att]. Avoid, and never use maps
  or flags.
- **Conflict news.** Radio Okapi bulletins often lead with violence in Ituri and the Kivus
  [V-att]. Never auto-publish political or security stories (`social-checks` never-auto list), and
  never frame the Congo only through war.
- **Religion.** Christianity is central. Kimbanguism (Simon Kimbangu, Nkamba), Catholic,
  Protestant and revival churches are all present [V-att: Kongo Wikipedia].
  - Teach blessings and church words respectfully.
  - Never mock prophets or churches.
  - Use no JW material: the licence forbids it, and it skews the register.
- **Real people.** No generated likeness or cloned voice of Simon Kimbangu, Kimpa Vita, artists or
  presenters. `social-story` uses real archive photos with credits.
- **Angolan learners.** Say plainly that this is Kikongo ya Leta, and offer recognition of
  Kisikongo forms (§1). Never imply that one country owns "Kikongo".
- **Two francs and two Congos.** Name places as they are (Kinshasa, Brazzaville, Pointe-Noire,
  Matadi), and never write "Congo" alone in content where it is ambiguous.

**Community partners worth approaching** [V where a URL is given, else I]:
- **Linguists:**
  - Salikoko Mufwene (University of Chicago; APiCS Kikongo-Kituba author) [V S1];
  - the University of Kinshasa linguistics department, Université Kongo (Mbanza-Ngungu),
    Université Marien Ngouabi (Brazzaville), Universidade Kimpa Vita (Uíge) and Angola's Instituto
    de Línguas Nacionais (ILN) [V, secondary S29 for ILN].
- **Data and speech builders:**
  - the Bantu Language Initiative (Republic of the Congo; Microsoft Lingua Africa grantee for open
    data, ASR and TTS in Lingala, Kituba and Kikongo) [V S22];
  - Labari Voice (commercial Kituba data) [V S7];
  - the Institute of African Digital Humanities (steward of the Kituba-TTS dataset) [V S6];
  - the Congolese Speech Radio Corpus authors (Kimanuka et al.) [V S8];
  - the Hugging Face developer Svngoku (Kongo datasets and models) [V S10].
- **Broadcasters:** Radio Okapi and Fondation Hirondelle, and RTNC, for transcript-only use of
  bulletins.
- **Apps:** Kukubela, an Angolan app for national languages including Kikongo [V, secondary S23].
  It claims 35,000 registered users, mostly in Angola and the diaspora. A possible partner for
  Angolan Kikongo; a competitor otherwise.
- **Diaspora:** Congolese associations in Brussels (Matonge), Paris and London, and Angolan
  associations in Lisbon, as testers rather than reviewers.

---

## 7. Risks, and what full launch needs

| Risk | Impact | Mitigation |
|---|---|---|
| **No ASR of any kind** [V] | No captions, no taps on native clips, no live speaking, no pronunciation scoring | Own Omnilingual fine-tune on licensed data (§7.1, §7.3); until then, a feed of Okiri originals with scripts |
| **Voice unknown** (Gemini "Kongo" untested) [V] | No audio for lessons, Kiri or calls | Test Gemini and a Lingala ElevenLabs voice; commission an own voice (§7.3) |
| **Thin native video** [M] | The feed cannot be "as immersive as French" from YouTube alone | Radio Okapi and RTNC (with permission), films, folklore and gospel; Okiri originals; reuse Lingala-channel clips that switch into Kituba |
| **Web text is 94% JW** [M] | Vocabulary skew; licence ban | JW filter; speech-first list |
| **Generated Kituba unchecked by any native speaker** (owner constraint) | Lingala or Kongo leakage, JW register | Gates (§5) and the linguist calibration (§7.3) |
| **Variety confusion** (labels say "Kongo", content is Kituba) | Wrong data in routing; misled Angolan learners | `ktu` metadata; honest naming (§1) |
| **Licences** ⚑ | JW, NOODL, NLLB, MMS and the share-alike sets bar or limit commercial use | Use only ✓ items; record each licence in the model registry |
| **Radio Okapi's future** (MONUSCO drawdown) [I] | The main spoken-news source may shrink | RTNC and Télé Congo as alternates; archive permission early |
| **Political and religious sensitivity** [I] | Brand risk | Never-auto list; BDK exclusion; neutral naming |

**Full launch needs, none of which exist yet:**
1. Licensed Kituba speech data, an own recogniser and a `kg` entry in
   `speak.routing.recognisers`.
2. A voice: Gemini if it passes, otherwise a commissioned own voice.
3. The normaliser, JW filter, prefix stripper, span tagger and the speech frequency list.
4. Permissions from Radio Okapi and RTNC, and an allowlist that has passed the automated check.
5. Text gates, few-shots and the linguist calibration.
6. The own call loop (shared with Lingala).
7. Content authoring for 177 concepts with attested forms.
8. The owner decisions in §7.3.

### 7.1 Gap-closing resources

Everything found today that could help. Commercial use: **✓** allowed; **⚑** blocked, unclear or
conditional.

**Speech data**

| Resource | What it is | Licence | Size and quality evidence | Gap it closes |
|---|---|---|---|---|
| Labari Voice `ktu-CD` https://labari.dev/dataset/ktu-cd (card: https://huggingface.co/datasets/labari-voice/kituba-speech-dr-congo) | Contracted native speakers in DRC; studio, phone and field audio; transcripts, normalised text, per-word language tags, translations | "Commercial, AI use included"; subscription, custom production or temporary exclusivity; price on request ✓ (contract) [V S7] | Hours not stated; 16 kHz; the datasheet includes inter-annotator α and WER [V S7] | **ASR fine-tuning and test set; possible TTS (studio subset)**; code-switch tags fit Okiri's span tagger |
| Kituba-TTS-Dataset (Mozilla Data Collective) https://mozilladatacollective.com/datasets/cmj0az3yz002enw07okqee8jr | One male native speaker, spontaneous answers on cultural topics, self-recorded and self-transcribed | **NOODL-1.0** ⚑: sale, derivatives and generative-AI use need the legal owner's permission [V S6] | 5.83 h, 8,302 clips (8,173 mapping lines), 553 MB; variety `mkw` (Congo-Brazzaville); spelling may not match common usage [V S6] | **TTS voice and ASR**, if the owner (Edouard Ngamountsika; contact Emmanuel Ngue Um) licenses it; then a Munukutuba voice |
| Congolese Speech Radio Corpus (Kimanuka et al. 2023) https://data.mendeley.com/datasets/28x8tc9n9k/1 | Unlabelled DRC broadcast audio in four languages | Mendeley lists CC BY 4.0, but the paper says "research, academic or educational purposes", with radio audio under agreement ⚑ [V S8] | 174.4 h "Kikongo" (variety not stated; probably Kituba [I]); 741 h in total [V S8] | Self-supervised continued pre-training; pseudo-labelling; only after the licence is clarified |
| Svngoku/kikongo-bible-asr https://huggingface.co/datasets/Svngoku/kikongo-bible-asr | Bible chapters, mp3 plus text | Labelled MIT, but the text is the JW New World Translation (*Yehowa*) ⚑ [V S10; M] | 4,868 text lines [V] | None (licence) |
| Radio Okapi bulletins | Daily Kituba news audio | Broadcaster's rights ⚑ | Hundreds of bulletins [V S14] | ASR data and test set **if licensed and transcribed** (§7.3) |
| Common Voice, WAXAL, BibleTTS, NaijaVoices, AfriSpeech, Lacuna Fund | — | — | **No Kongo or Kituba** (Common Voice has no locale; WAXAL has Lingala only; BibleTTS has Lingala but not Kongo; the others are Nigerian, West African or Horn of Africa) [V S9, S24; V-doc] | — |
| Microsoft Lingua Africa: Bantu Language Initiative https://www.microsoft.com/en-us/research/academic-program/lingua-africa-open-call-for-inclusive-ai-language-projects/ | Funded project: "open data, ASR and TTS for Lingala, Kituba and Kikongo" | Licence not stated ⚑ [V S22] | In progress [V S22] | The most likely future open Kituba speech data; worth an early contact |

**Models (open checkpoints)**

| Model | Licence | Evidence | Gap it closes |
|---|---|---|---|
| Omnilingual ASR 1B (`omniASR_CTC_1B_v2`) | Apache-2.0 ✓ | No Kongo or Kituba id; Lingala 168.2 h (CER 3.9) and Vili 43.5 h (CER 2.6) in training [V S9]. Zero-shot on Kituba: not measured (no test set) [round4b] | **Base for the own recogniser** and GOP |
| MMS-1b-all | CC BY-NC ⚑ | 1,198 adapters, none for Kongo or Kituba; `lin` exists [V S9] | Pre-commercial reference only |
| MMS-TTS | CC BY-NC ⚑ | No Kongo or Kituba model; `facebook/mms-tts-vif` (Vili) exists [V S20] | None |
| Svngoku/kongostral (Mistral 7B continued pre-training) | Apache-2.0 ✓ | 12 downloads; trained on the Kongo Wikipedia and machine-translated xP3x [V S10] | Not a writer; maybe a perplexity gate |
| Tresorkas/kongo-mt-nllb-1.3b | CC BY-NC ⚑ | NLLB fine-tune [V S10] | None |
| mussandi/Lufundisu-RoBERTa-Kikongo | No licence ⚑ | [V S10] | Ask the author |

**Commercial and regional vendors**

| Vendor | Kongo/Kituba offer | Pricing (public) | Gap it closes |
|---|---|---|---|
| Google Gemini 3.8 Flash TTS / Flash-Lite TTS | Lists "Kongo" [V S19] | Gemini API pricing [I] | Possible voice; listing confirmed, quality and variety **not measured** (no audio generated) [V: round4b] |
| Google Cloud Translation | NMT lists Kituba `ktu`; not the Translation LLM [V S12]; consumer Google Translate added "Kikongo" in 2024 [V, secondary S25] | Paid API | MT cross-check |
| ElevenLabs | No Kongo or Kituba in TTS, Scribe or Agents; Lingala in TTS v4/v3 and Scribe [V S4] | Existing plan | Lingala voice as a fallback test only |
| Google Speech-to-Text, Azure, AWS Transcribe, Deepgram | No Kongo or Kituba (Google and Azure have Lingala `ln-CD`) [V S4] | — | — |
| Labari Voice | Data, not an API (above) | On request | ASR and TTS data |
| Spitch, Intron, Lelapa AI, Ghana NLP (Khaya), Lesan AI | Spitch lists Yoruba, Hausa, Igbo, English and Amharic. Intron's 57-language list and Lelapa's list were not readable today. Khaya and Lesan focus on Ghana and Ethiopia [V, search S21] | — | None found |
| Kukubela (Angolan app) | Teaches Angolan Kikongo with lessons [V, secondary S23] | In-app purchases | Not a supplier; partner or competitor |

**Text, lexicon and tools**

| Resource | Licence | Size and evidence | Gap it closes |
|---|---|---|---|
| APiCS 58 Kikongo-Kituba (Mufwene 2013) https://apics-online.info/contributions/58 | CC BY 4.0 per the CLDF dataset [I: check] | about 250 feature values and 181 glossed examples, Bandundu variety [V S1] | **Verified grammar and example forms for the map**; few-shots |
| FLORES-200 `kon_Latn` (Kituba) | CC BY-SA 4.0 ⚑ (evaluation) | 2,009 sentences [M] | MT test set; attestation |
| FineWeb-2 `kng_Latn`, `ktu_Latn` (Kituba) | ODC-By ✓ plus source terms ⚑ | 2.17M words; 94% JW; 348,711 words non-JW [M] | Lexicon attestation and the variant table (non-JW part) |
| FineWeb-2 `kwy_Latn`, `yom_Latn`, `ldi_Latn` (Kongo languages) | As above | 1.08M words, 88–96% JW [M] | Kongo-recognition word lists |
| MADLAD-400 `ktu` (Kituba) and `kg` (Kongo) | ODC-By ✓ plus source terms ⚑ | 191K words (JW) and 410K words (including Bundu dia Kongo texts) [M] | Kongo detector lists only |
| Kongo Wikipedia | CC BY-SA ⚑ | 2,163 articles, 383,480 words, mostly Kituba [V S17; M] | Attestation; names |
| Google SMOL (`ktu`, `kg`) https://huggingface.co/datasets/google/smol | CC BY 4.0 ✓ | Small translated sets [V S11] | MT tests; few-shot seeds |
| CongoLangBench https://github.com/Ashuza11/CongoLangBench | `ktu` track CC BY 4.0 ✓; its broad "Kikongo" source has no stated licence ⚑ | 2,469 Kituba rows; 315,959 "Kikongo" pairs [V S11] | MT evaluation |
| English–Kongo NLLB-mined pairs (OPUS NLLB v1; HF mirror michsethowusu/english-kongo_sentence-pairs) | OPUS NLLB terms ⚑ (check) | 2,228,449 pairs, noisy [V S10] | Glossary candidates only |
| eBible: Kituba Bible (`mkw`, Wycliffe 2025); Yombe "Biblica Open" (2002) https://ebible.org | Not read ⚑ | Listed [V S26] | Not for ranking |
| Dictionaries: Butaye 1910 Kikongo-French (archive.org, Public Domain Mark ✓) [V S28]; Bentley 1887 *Dictionary and Grammar of the Kongo Language* (archive.org, public domain by age ✓) [V S28]; Laman 1936 (status unclear ⚑) [V S28]; Swartenbroeckx 1973 *kikongo et kituba* and Fehderau's Kituba dictionaries (in copyright ⚑) [I] | As listed | The public-domain ones are Kongo, not Kituba | Kongo-recognition glosses; etymology notes |
| Morphological analysers, diacritisers, tone restorers, romanisation | — | None exist for Kituba [I]. None needed: the grammar is analytic, there are no tone marks and the script is Latin | Prefix stripper (§2.2), built in-house |
| Fonts and keyboards | System | Plain Latin [I] | No gap |
| Angolan orthography (ILN 1980; Resolução 3/87; CASAS–ILN 2013) | Public | [V, secondary S29] | Kongo recognition items |

**LLM support signals**

| Signal | Finding |
|---|---|
| NLLB-200 chrF++ on FLORES `kon_Latn` (Kituba) | 45.3 into it, 42.9 out of it [V-doc] |
| Google NMT | `ktu` supported [V S12] |
| SIB-200 | `kon_Latn` available [V S13] |
| Belebele, IrokoBench | No Kongo or Kituba [V S13, S21] |
| AfroBench | Per-language table not read [I] |
| Measured this round | Claude en→Kituba chrF++ 47.6 (44.1–51.5) when asked for Kituba, 28.7 unprompted (Kongo-proper forms); NLLB-600M 44.9 / 44.8 [M: round4b] |

### 7.2 Gap table

| Gap | Best available fix | Cost / effort [I] | Residual risk |
|---|---|---|---|
| **Labelled Kituba speech** | (a) License Labari `ktu-CD`; or (b) license the Kituba-TTS dataset from its owner; or (c) Radio Okapi permission plus paid transcription of 30–50 h | (a) quote needed; (b) negotiation; (c) about $2,000–5,000 at $60–100 per audio hour, plus 2–4 weeks | Medium: no labelled Kituba speech exists under an open commercial licence today |
| **Caption and learner ASR** | Fine-tune Omnilingual 1B on the data above (plus continued pre-training on the 174 h radio corpus if its licence allows) | 10–15 days plus GPU (about $200–500) | Medium–high: real-clip accuracy unknown until measured; fast street speech and songs will stay weak |
| **Voice** | Test Gemini "Kongo" and a Lingala ElevenLabs voice. If both fail, record a paid voice actor (4–6 h of studio script) and train an own voice | 1–2 days to test; $1,500–4,000 recording plus 5–8 days to train | Medium: an own voice is one speaker and one style |
| **Calls and scenarios** | Okiri's own call loop (built for Lingala) | 3–5 days on top of Lingala | Medium: latency of chunked ASR plus TTS |
| **Pronunciation scoring** | GOP on the own model; unscored practice until then | 5–8 days after the ASR exists | Medium–high: scoring is lower in quality than for vendor-backed languages |
| **Frequency list** | Speech-first list from radio and pool transcripts; FLORES and non-JW web text as checks | 5–8 days | Medium: the spoken corpus stays small for months |
| **Generated-text quality** | Tier 2 writer, gates (§5), linguist calibration | 5–7 days plus §7.3 | **High without §7.3**: Lingala and JW-register leakage pass validity checks |
| **Map verification and few-shots** | APiCS-attested forms; §7.3 linguist | 3 days, or §7.3 | Medium without §7.3 |
| **Native video supply** | Radio Okapi and RTNC permissions; films, folklore and gospel channels; Okiri originals | 3–5 days of outreach and allowlisting | **High**: no YouTube supply on the scale of French or Spanish |
| **Variety and naming** | Kituba with Kongo recognition; `ktu` metadata; demand test for Angolan Kikongo | 1–2 days | Medium: Angolan learners may feel excluded |

### 7.3 Owner decisions (where a human is genuinely needed)

1. **Speech data purchase** *(required for any ASR)*. Ask Labari for a quote first; alternatively,
   or as well, ask the Kituba-TTS dataset's owner for a commercial licence. If both fail, the
   fallback is Radio Okapi archive permission plus **paid professional transcription** of 30–50 h.
   - Paid transcription is production work by contracted transcribers, not a reviewer panel.
   - Without one of these, Okiri cannot caption, listen to learners or score pronunciation in
     Kituba.
2. **One paid professional Kituba linguist, one-off, about 8–10 days** *(recommended; the cheapest
   compliant option)*:
   - verify the map's [I] forms and judgement calls 2–7 (2 days);
   - write about 30 few-shot examples across content types (2 days);
   - rate 100 generated items and 20 TTS samples to calibrate the gates (2 days);
   - transcribe or check 40 bake-off clips as the WER reference (2–3 days);
   - check the prefix stripper on 500 forms (1 day).

   Cost: about $1,500–3,000 [I; for example through the University of Kinshasa or CELTA, or a
   translators' marketplace].
3. **Voice:** if Gemini and the Lingala fallback both fail, one paid Kituba voice actor recorded
   under a commercial release, about $1,500–4,000 [I]. A performer, not an AI likeness of a public
   figure.
4. **Broadcaster permissions:** write to Radio Okapi / Fondation Hirondelle and to RTNC for
   transcript-only use and for training on archives.
5. **Variety and naming:** approve Kituba as taught, "Kikongo (Kikongo ya Leta)" as the name, and
   `ktu` metadata; decide whether to run a demand test for "Kikongo (Angola)".
6. **Licensing asks:** the Congolese Speech Radio Corpus authors (commercial use), the Bantu
   Language Initiative (planned licence), mussandi (RoBERTa licence).
7. **Sequencing:** build Kikongo after Lingala, reusing its speech worker, call loop and Radio
   Okapi intake.

### 7.4 Verdict

**Not feasible at full launch level now. Feasible with work if decisions 1–3 are approved.**
- **What the round-4b measurements support** [M: round4b]: Kituba text generation at 47.6 chrF++
  when the variety is named (slightly above NLLB-600M). Nothing else: ASR could not be measured
  (no test set, no model), and the Gemini voice was not listened to.
- **Feasible now:** the concept map, text and translation cross-checks (Google NMT `ktu`),
  grammar-checked generated text with gates (variety named in every prompt), Radio Okapi and RTNC as listening sources (audio, with
  permission), and a feed of Okiri originals.
- **Feasible with work (about 90–130 days, §8):** the normaliser, frequency list, own recogniser,
  own call loop, pronunciation scoring and content authoring.
- **Not feasible without these:**
  - licensed, labelled Kituba speech data (decision 1): no captions, no live speaking and no
    pronunciation feedback otherwise;
  - a verified voice (Gemini, or decision 3): no audio otherwise;
  - a human check of generated text (decision 2): otherwise text quality is unknown and leakage
    risk is high.

  Even with all three, native video supply stays thin, so "as immersive as French" depends on
  radio and Okiri originals more than on YouTube.

Among the African languages Okiri has assessed, Kikongo needs the most new infrastructure. It
needs more than Somali or Twi, because it has no ASR and no voice at all. Built after Lingala, its
marginal cost falls by roughly a third [I].

---

## 8. Build checklist (in order, with effort)

Effort is in engineer days, a rough planning figure [I].

| # | Step | Effort | Depends on |
|---|---|---|---|
| 1 | **Owner decisions** in §7.3; request the Labari quote, the dataset licence and broadcaster permissions; book the linguist | — | — |
| 2 | **Add `kg` to the language config** (device `TargetLanguageConfig`, server `CONFIG.languages`): Latin script, no written tone, `ktu` metadata, normaliser on, French- and Lingala-span handling on | 1–2 days | — |
| 3 | **Normaliser, JW filter, prefix stripper, span tagger** (§2.2) | 6–8 days | — |
| 4 | **Voice tests:** Gemini "Kongo" and a Lingala ElevenLabs voice on 20 Kituba sentences; automatic intelligibility check once an ASR exists; linguist rating | 1–2 days | 1 |
| 5 | **Own voice** (if step 4 fails): script, record, train, deploy | 5–8 days plus recording | 1, 4 |
| 6 | **Speech data intake:** licensed data plus transcribed radio; test split | 3–5 days | 1 |
| 7 | **Own recogniser:** Omnilingual 1B fine-tune; bake-off (§4); deploy in the speech worker; set `speak.routing.recognisers.kg = "chunked"` | 10–15 days | 6 |
| 8 | **Caption pipeline:** own model, LLM correction, confidence labels | 4–6 days | 7 |
| 9 | **Channel allowlist** with the automated language-share check; RTNC and Radio Okapi intake | 3–5 days | 3, 8 |
| 10 | **Frequency list:** FLORES and non-JW web first, then radio and pool transcripts | 5–8 days | 3, 8 |
| 11 | **Tier-2 writer and gates** (§5); linguist few-shots | 5–7 days | 3 |
| 12 | **Grader:** particle-level matchers, variant folding, span rules | 4–6 days | 3 |
| 13 | **Own call loop** (reuse Lingala's), Kiri persona with the sensitivity rules | 3–5 days | 5 or 4, 7 |
| 14 | **Concept bundle and content:** load the 177 rows; author A1–B1 first (115 concepts), then B2–C2 | 15–25 days | 10, 11, 12 |
| 15 | **Pronunciation card:** reference audio; GOP on the own model | 5–8 days | 7 |
| 16 | **Heritage placement check** | 2–3 days | 12, 14 |
| 17 | **Marketing:** per-language accounts (joint with Lingala), first `social-phrase` and `social-song` items through `social-checks`, store listing with the variety note | 3–5 days | 4, 9 |
| 18 | **Launch audit:** gate report on a sample of every content type; sensitivity rules; linguist sample check | 2–3 days | all |

**Rough total:** about 90–130 working days, run in parallel tracks, plus the purchase lead times
[I]. That is about 60–90 days if the Lingala speech worker, call loop and intake already exist.

---

## 9. Sources (read 8 December 2026)

| Key | Source |
|---|---|
| S1 | APiCS Online, structure dataset 58, Kikongo-Kituba (Mufwene 2013): language description, feature values and examples from the CLDF release https://github.com/cldf-datasets/apics (`cldf/languages.csv`, `values.csv`, `examples.csv`); https://apics-online.info/contributions/58 |
| S2 | Wikipedia, Kituba language https://en.wikipedia.org/wiki/Kituba_language (speakers per Ethnologue 2024; status; Mandombe) |
| S3 | Wikipedia, Kongo language https://en.wikipedia.org/wiki/Kongo_language (speakers; ISO codes; dialects; status; Bentley, Laman) |
| S4 | Vendor language lists, searched for Kongo, Kikongo, Kituba and Lingala: ElevenLabs speech-to-text https://elevenlabs.io/docs/capabilities/speech-to-text and models https://elevenlabs.io/docs/models; Google Speech-to-Text https://docs.cloud.google.com/speech-to-text/docs/speech-to-text-supported-languages; Azure https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support; AWS https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html; Deepgram https://developers.deepgram.com/docs/models-languages-overview |
| S5 | YouTube Help, automatic captions languages https://support.google.com/youtube/answer/6373554 (no Kongo, Kituba or Lingala) |
| S6 | Mozilla Data Collective, Kituba-TTS-Dataset https://mozilladatacollective.com/datasets/cmj0az3yz002enw07okqee8jr |
| S7 | Labari Voice, Kituba dataset https://labari.dev/dataset/ktu-cd and card https://huggingface.co/datasets/labari-voice/kituba-speech-dr-congo |
| S8 | Kimanuka, wa Maina & Büyük, "Speech recognition datasets for low-resource Congolese languages" (Data in Brief 2024) https://pmc.ncbi.nlm.nih.gov/articles/PMC10700368/; data https://data.mendeley.com/datasets/28x8tc9n9k/1 |
| S9 | Omnilingual ASR language ids https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/src/omnilingual_asr/models/wav2vec2_llama/lang_ids.py and CER table https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/per_language_results_table_7B_llm_asr.csv; MMS-1b-all file list https://huggingface.co/api/models/facebook/mms-1b-all; Common Voice stats https://commonvoice.mozilla.org/api/v1/stats/languages; WAXAL card https://huggingface.co/datasets/google/WaxalNLP |
| S10 | Hugging Face search ("kongo", "kikongo", "kituba") and cards: Svngoku/kikongo-bible-asr, Svngoku/kongostral, Tresorkas/kongo-mt-nllb-1.3b, mussandi/Lufundisu-RoBERTa-Kikongo, michsethowusu/english-kongo_sentence-pairs, michsethowusu/Code-170k-kituba |
| S11 | Google SMOL https://huggingface.co/datasets/google/smol (CC BY 4.0; `kg`, `ktu`); CongoLangBench https://github.com/Ashuza11/CongoLangBench |
| S12 | Google Cloud Translation languages https://docs.cloud.google.com/translate/docs/languages (Kituba `ktu`, NMT only; no Kongo) |
| S13 | Belebele file list https://huggingface.co/datasets/facebook/belebele (no `kon_Latn`); SIB-200 https://huggingface.co/datasets/Davlan/sib200 (`kon_Latn`) |
| S14 | Radio Okapi, Journal kikongo https://www.radiookapi.net/journal-kikongo (bulletins Journal Matin 546 and Journal Soir 645, dated 8/12/2026) |
| S15 | Web search on Radio Okapi and RTNC national-language programming (MONUSCO and Wikipedia pages) |
| S16 | YouTube search pages (22 queries) and channel pages, read by script: video counts, views, caption badges, subscriber counts |
| S17 | Kongo Wikipedia site statistics https://kg.wikipedia.org/w/api.php?action=query&meta=siteinfo&siprop=statistics (2,163 articles, 383,480 words) |
| S18 | Okiri `backend/supabase/functions/_shared/config.ts`, `speak.routing` (read only) |
| S19 | Gemini speech generation languages https://aistudio.google.com/docs/speech-generation ("Kongo" in Gemini 3.8 Flash TTS and Flash-Lite TTS) |
| S20 | MMS-TTS model checks via https://huggingface.co/api/models/facebook/mms-tts-{code} (no `kng`, `kon`, `ktu`, `mkw`, `kwy`, `ldi`, `yom`; `vif` exists) |
| S21 | Web searches on Spitch, Intron, Lelapa, Khaya, AfroBench and IrokoBench language coverage |
| S22 | Microsoft Research, Lingua Africa open call awardees https://www.microsoft.com/en-us/research/academic-program/lingua-africa-open-call-for-inclusive-ai-language-projects/ |
| S23 | Kukubela app press and store pages (e.g. https://www.wearetech.africa/en/fils-uk/solutions/angolan-startup-kukubela-expands-african-language-learning-in-edtech-market, https://apps.apple.com/app/id6475698369), read through search summaries |
| S24 | BibleTTS and the other speech sets, as listed in `docs/african-languages.md` (Kongo row) |
| S25 | Google blog, "110 new languages are coming to Google Translate" (June 2024) https://blog.google/products/translate/google-translate-new-languages-2024/, read through a search summary |
| S26 | eBible.org copyright list https://ebible.org/Scriptures/copyright.php (Kituba `mkw` 2025; Yombe 2002) |
| S27 | AIMA, Relatório de Migrações e Asilo 2024 https://aima.gov.pt/media/pages/documents/fec4d6a712-1760603125/relatorio-migracoes-e-asilo-2024.pdf (Angolans 92,348), read through a search summary |
| S28 | Archive.org: Butaye 1910 https://archive.org/details/dictionnaire-butaye; Bentley 1887 https://archive.org/details/dictionarygramma00bent; Laman 1936 record https://glottolog.org/resource/reference/id/157048 |
| S29 | Angolan national-language alphabets: Wikimedia Commons "Quadro Geral dos Alfabetos em Línguas Nacionais, Angola 1980"; Université Laval page on Resolução 3/87 https://axl.cefan.ulaval.ca/afrique/Angola-loi-1987-3.htm; read through search summaries |
| — | Text counts [M]: FLORES-200 https://dl.fbaipublicfiles.com/nllb/flores200_dataset.tar.gz (`kon_Latn`, `eng_Latn` only); FineWeb-2 `kng_Latn`, `ktu_Latn`, `kwy_Latn`, `yom_Latn`, `ldi_Latn` parquets https://huggingface.co/datasets/HuggingFaceFW/fineweb-2; MADLAD-400 `kg` and `ktu` clean shards https://huggingface.co/datasets/allenai/MADLAD-400 |
| — | Repository: `docs/african-languages.md`, `docs/language-opportunity-research.md` (Kikongo row), `docs/omnilingual-vs-mms.md`, `docs/launch-languages.md` (§2.2–2.5, §4.3), `docs/languages/so.md`, `docs/languages/zu.md`, `docs/curriculum/kg.md` |

**Method.** Downloads (the FLORES archive, five FineWeb-2 parquets totalling 6.9 MB, two
MADLAD-400 shards, APiCS CLDF tables, vendor pages, YouTube search and channel pages) went into a
session scratch folder. They were treated as untrusted data and parsed only, with `python3 -I`. No
audio or model weights were downloaded, and no ASR, TTS or LLM was run. Nothing in the repository
changed except this file and `docs/curriculum/kg.md`.
