# Catalan (`ca`): launch readiness brief

> **Update, 9 December 2026 (session 7):** this language passed the curriculum gate of `docs/languages/STANDARD.md`. The current map, notes, phonology, frequency plan and review log are `docs/curriculum/ca.md`, `notes/ca.md`, `phonology/ca.md`, `frequency/ca.md` and `reviews/ca.md`; where this brief disagrees with them (concept counts, the frequency source, comma or variety rules), those files win. Status per check: `docs/languages/acceptance-report.md`.

**Status:** for owner review, 8 December 2026. Documents only; nothing here changes code.
The concept map is `docs/curriculum/ca.md` (216 concepts, A1–C2, passes `validate.py`).

**Owner decision, 8 December 2026:** Catalan launches at **full launch level**:
- no beta label;
- content as immersive as French or Spanish.

Where live speaking or pronunciation feedback has to route differently or is less exact, that
is accepted. This brief takes that decision as given and lists what full launch still needs.

**Evidence tags.**
- **[V]** read today (8 December 2026), with the URL in §9.
- **[V-doc]** verified in an earlier Okiri study (the file is named).
- **[I]** my knowledge or judgement, to be checked.

---

## 0. Summary

**Catalan is the best-served new launch language on speech and data.** Its risks are
editorial: register, Spanish contact, variety and politics.

**Every speech capability has a commercial vendor, including pronunciation scoring:**
- **Captions:** ElevenLabs Scribe "Excellent" (≤ 5% WER) [V], Google Chirp 2 and 3 `ca-ES`
  [V], Azure `ca-ES` [V].
- **Live ASR:** Deepgram Nova-3 lists Catalan in its **multilingual** set and as a monolingual
  model [V]. Deepgram's own note says Valencian should use the monolingual model, because the
  multilingual one can misclassify it as another Iberian language [V].
- **TTS:** ElevenLabs v4 and v3 [V], with 20 native Catalan library voices, all labelled
  Central (`ca-standard`) and none Valencian [V]; Azure Joana, Enric and Alba [V].
- **Agents:** ElevenLabs Agents accept `ca` [V-doc: `config.ts` `agentLanguages`].
- **Pronunciation assessment:** **Azure lists `ca-ES`** among its 33 locales [V]. No other new
  launch language has this.
- **Translation:** Google Translate [V].

**Open data and models are unusually rich:**
- **Common Voice:** 3,053 validated hours from 37,131 speakers [V].
- **Omnilingual ASR:** CER 1.4 on 2,012.8 training hours for `cat_Latn` [V].
- **Projecte AINA (BSC):** Apache-2.0 Whisper fine-tunes for Central, Valencian and Balearic
  speech, a Catalan-Spanish code-switching recogniser (CC BY 4.0), and a multi-accent TTS
  (GPL-3.0) [V].
- **FineWeb-2:** 8.35B words [V].

**The real work:**
1. **Spanish contact.** Real Barcelona speech uses *vale*, *bueno*, *tenir que*; Catalan video
   has Spanish turns. The map teaches this as register: standard Catalan from Okiri, the
   natives' Spanish words accepted (`curriculum/ca.md` "Dialect, orthography and the
   Spanish-contact decision").
2. **Valencian as a first-class variety:** forms accepted, À Punt in the feed, and a Valencian
   voice that ElevenLabs does not offer yet.
3. **A thin creator scene.** Volume comes from public broadcasters (3Cat, À Punt, IB3),
   radio, music and kids' channels more than from vloggers (§3).
4. **Language politics** in news and marketing (§6).

**What full launch still needs, in order** (§8):
1. Native reviewers (Central and Valencian).
2. The routing entry in `config.ts` and a short bake-off.
3. Channel and news allowlists.
4. A spoken frequency list with a Spanish-token tagger.
5. The Spanish-interference audit for generated text.
6. A Valencian voice.

---

## 1. Dialect and orthography

- **Variety taught:** Central Catalan (Barcelona), the variety of most 3Cat, Catalunya Ràdio
  and RAC1 output [I].
- **Valencian:** accepted in production everywhere and taught for recognition from A2.
  - The AVL treats Valencian and Catalan as two names for one language
    [V, secondary: Wikipedia].
  - A learner can choose "Valencian" as a preference: À Punt-weighted feed and AVL forms
    from Kiri (`curriculum/ca.md` judgement call 3).
- **Recognition only:**
  - Balearic: B2.
  - North-Western, Tarragona and Ebro accents: B1 listening, named at C2.
  - Northern Catalan (Roussillon) and Alguerese (Alghero): C2.
- **Orthography:** the IEC *Ortografia catalana* of 24 October 2016, with the reduced
  diacritic accents (*adéu* to *adeu*) [V, secondary: Wikipedia]. The grader:
  - accepts the old diacritics and the AVL standard spellings;
  - counts a missing apostrophe, l·l or pronoun hyphen from B1;
  - accepts chat spellings in chat-style items.
- **Naming.**
  - Picker: "Catalan", with "Valencian" offered as a named variety.
  - Valencia: the Valencian Statute of Autonomy (1982) names the language Valencian
    [V, secondary: Wikipedia]. Marketing aimed at Valencia says "Valencian".
  - Ask partners on both sides (§6).
- **Spanish contact.** Spanish spans in captions are kept and tagged; they are not counted as
  Catalan vocabulary. *Vale*, *bueno*, *tenir que* and the like are accepted in chat, flagged
  in formal items, and never required.

---

## 2. Frequency list plan

**Principle: real speech first, as `lingala-frequency.md` did for Lingala.** The list is
server-side, never shown to learners, and ranks Catalan lemmas. Spanish tokens are counted
separately: they feed the acceptance list for `spanish-in-everyday-catalan`, not the Catalan
ranks.

### 2.1 Sources, in build order

| # | Source | What it gives | Size | Licence | Use |
|---|---|---|---|---|---|
| 1 | **Okiri pool captions** from the §3 allowlist (3Cat, Catalunya Ràdio, RAC1, À Punt, IB3, creators, kids' channels), YouTube captions through Supadata where they exist, otherwise Scribe transcripts | Real spontaneous and broadcast Catalan, with natural Spanish turns | Grows with the pool; target ≥ 2M running words before ranking [I] | Transcripts for counting only, never redistributed [I] | **Primary ranking source**, tagged by variety (Central, Valencian, Balearic) |
| 2 | **Parlament Parla v3** (`projecte-aina/parlament_parla_v3`) | Transcribed speech from the Parliament of Catalonia | Size not read today [I] | **CC BY 4.0** [V] | Second spoken source; formal register, so weight it below the pool |
| 3 | **Common Voice `ca`** (sentence text) | Read sentences, many from Wikipedia-style text | **3,053 validated hours; 37,131 speakers**; 1,167,246 sentences in the pool [V] | CC0 [V-doc: `docs/languages/tl.md` S14] | Coverage check and the largest ASR test set; read, not conversation |
| 4 | **FLEURS `ca_es`** (`google/fleurs`) | Read translated Wikipedia-style sentences | 3,644 utterance rows; 1,841 unique sentence ids; about 11.9 h [V, measured today from the train, dev and test TSVs] | CC BY 4.0 [V-doc: `lingala-frequency.md` §1.1] | Comparison set and ASR test set |
| 5 | **SUBTLEX-CAT** (Boada et al., *Behavior Research Methods*, 2019) | Subtitle word frequencies and contextual diversity | Not read [I] | Licence not verified [I] | The published check on the top 5,000; much subtitle Catalan is dubbed or translated [I] |
| 6 | **COC**, the UB *Corpus Oral de Conversa Col·loquial* (Oller et al. 2000) | Transcribed colloquial conversation | Not read [I] | Access and licence to ask the UB [I] | The best match for conversation, if the UB agrees; check the filler and Spanish-word ranks against it |
| 7 | **OpenSubtitles `ca`** (OPUS) | Subtitle dialogue | Not measured [I] | OPUS terms; subtitle rights unclear [I] | Check only |
| 8 | **FineWeb-2 `cat_Latn`** (`HuggingFaceFW/fineweb-2`) | Web text | **8,348,091,726 words in 17,136,414 documents** [V] | ODC-By 1.0 plus Common Crawl terms [V] | Written comparison, spelling variants, lemmatiser lexicon. Never the ranking source |
| 9 | **CaText** (`projecte-aina/catalan_textual_corpus`) | Curated written Catalan | 1M–10M rows (Hugging Face size tag) [V] | **CC BY-SA 4.0** [V] | Written comparison; share-alike stays server-side, as `vocabulary-frequency-plan.md` §1.2 explains |
| 10 | **Common Voice accent benchmark** (`projecte-aina/commonvoice_benchmark_catalan_accents`) | Common Voice clips grouped by accent | 1M–10M rows (size tag) [V] | CC BY 4.0 [V] | Not for ranking: the per-variety ASR test in §4 |

**Lemmatiser:** spaCy `ca_core_news_*` (BSC-trained) is **GPL-3.0** [V]. It is fine for
server-side counting and must not ship in the app. Stanza's Catalan model (Apache-2.0 [I])
and FreeLing [I] are alternatives.

### 2.2 What to build first

1. **Tokeniser and lemmatiser.**
   - Split apostrophes (*l'*, *d'*, *n'*, *m'*) and hyphenated enclitics (*dona-m'ho*).
   - Normalise l·l variants (l.l, l•l) and pre-2016 diacritics.
   - Lemmatise with spaCy, server-side.
   - Map Valencian and Balearic forms to the same lemma, keeping a variety tag.
   - **Effort:** about 3 days [I].
2. **Spanish-token tagger.** A dual lexicon (Catalan frequency head against Spanish
   SUBTLEX-ESP-style forms), with the LLM span detector for ambiguous shared words (*no*,
   *que*, *a*, *pa*).
   - Known Spanish discourse words (*vale*, *bueno*, *pues*, *o sea*, *tío*) form a hand list
     that is always tagged.
   - **Effort:** about 2 days [I].
3. **First list from FLEURS, Common Voice sentence text and the first 300–500 pool videos.**
   Compare it with FineWeb-2 and SUBTLEX-CAT, the same way `lingala-frequency.md` §5 does.
4. **Add Parlament Parla** and, if the UB agrees, COC; then re-rank with genre weights.
5. **Hand lists**, pinned so a noisy corpus cannot drop them:
   - the weak pronouns and their combinations;
   - the personal article;
   - numbers with *dos* and *dues*;
   - the quarts time words;
   - the Valencian and Balearic everyday equivalents of the top 500.

---

## 3. Content sources for the feed and marketing

YouTube subscriber counts were read today from YouTube's channel-filtered search pages [V].
Video view counts quoted are from YouTube's search pages today [V]. The channel's language
mix and level band are my judgement [I]. **Every channel needs a native reviewer's sign-off
before it enters the allowlist.**

**The shape of the scene** [I, from today's searches]:
- **Big:** public broadcasters, music, kids' songs and comedy clips.
- **Thin:** Catalan-language vlogging. "vlog en català" returns channels with tens to a few
  thousand views per video [V]. Many popular Catalan creators publish mainly in Spanish.

### 3.1 YouTube by category

| Category | Channel (URL) | Subscribers [V] | Notes [I] |
|---|---|---|---|
| **Broadcaster (all genres)** | 3Cat (https://www.youtube.com/@som3cat) | 496K | Main public broadcaster channel: programme clips across genres |
| | 3CatEntrevistes (https://www.youtube.com/@3CatEntrevistes) | 162K | Long interviews; B1–B2 |
| | 3CatCultura (https://www.youtube.com/@3CatCultura) | 14K | Culture features |
| **Comedy** | 3CatHumor (https://www.youtube.com/@3CatHumor) | 500K | *Polònia* political sketches (40K–116K views per clip today [V]); C1, politically loaded, so pick clips carefully |
| | APM? (https://www.youtube.com/@apm3cat) | 83.3K | TV clip-comedy show; weekly episodes at about 37K–46K views [V]; C1 |
| | La Sotana (https://www.youtube.com/@LaSotana) | 70.1K | Football and comedy podcast; fast colloquial Central; C1 |
| **News** | 3CatInfo (https://www.youtube.com/@3CatInfo) | 2.95K | *TN* and weather clips; the main news text is on 3cat.cat (§3.3) |
| | À Punt Mèdia (https://www.youtube.com/@%C3%80PuntM%C3%A8dia) | 62.3K | Valencian public broadcaster: news and programmes in Valencian |
| | IB3 Notícies (https://www.youtube.com/@NoticiesIB3) | 14.2K | Balearic public news; B2 Balearic recognition |
| | betevé (https://www.youtube.com/@betevecat) | 48.6K | Barcelona city broadcaster; *Va passar aquí* history shorts suit `social-story` |
| | Diari ARA (https://www.youtube.com/@diariara) | 60K | Newspaper video |
| | El Nacional.cat (https://www.youtube.com/@ElNacionalcat_cat) | 56K | Newspaper video; pro-independence leaning [I], so tag its stance |
| | VilaWeb (https://www.youtube.com/@vilaweb) | 23.3K | Newspaper video; tag its stance |
| | 3CatEsports (https://www.youtube.com/@3CatEsports) | 7.41K | Sport |
| **Radio on YouTube** | Catalunya Ràdio (https://www.youtube.com/@catalunyaradio) | 55.2K | Talk, football (*El tercer temps*), interviews; B1–B2 |
| | RAC1 (https://www.youtube.com/@RAC1oficial) | 23.6K | *La competència* and talk; B2–C1 |
| | Flaix FM (https://www.youtube.com/@FlaixFMOficial) | 28.1K | Youth music radio |
| **Vlogs and creators** | Paula Patata (https://www.youtube.com/@PaulaPatata) | Count not read | "Vlog en català", about 63K views [V] |
| | Xapa La Ràdio (https://www.youtube.com/@xapalaradio) | 5.09K | Weekly youth talk show; C1 |
| | En Minoria (https://www.youtube.com/@EnMinoria) | 5.66K | Jair Domínguez's vlog series |
| | EVA (https://www.youtube.com/@SomEVA) | Count not read | Youth entertainment and debate |
| **Music** | see §3.4 | | |
| **Kids** | Dàmaris Gelabert (https://www.youtube.com/@D%C3%A0marisGelabert) | 2M | Songs for young children; "Les vocals" 47.7M and "Bon dia!" 42.7M views [V]; A1 |
| | El Pot Petit (https://www.youtube.com/@PotPetit) | 170K | Children's songs; "El lleó vergonyós" 27.2M views [V]; A1 |
| | SX3 (https://www.youtube.com/@SomSX3_) | 116K | 3Cat's children's brand (Super3): songs and cartoons; A1–A2 |
| | Els Barrufets • Català (https://www.youtube.com/@ElsBarrufets) | 17.1K | The Smurfs dubbed in Catalan; A2 |
| **Learning** | Easy Catalan (https://www.youtube.com/@EasyCatalan) | 43.4K | Street interviews with subtitles; "Catalan Language Course for Beginners" 188K views [V]; possible partner |
| | OK Català (https://www.youtube.com/@okcatala) | 35.3K | A teacher's learner channel; possible partner |
| | Català al Natural (https://www.youtube.com/@catalaalnatural1192) | 13.6K | Learner vlogs with subtitles |
| | Learn Catalan from Barcelona (https://www.youtube.com/@learncatalanfrombarcelona7756) | 12.8K | Learner-directed basics |
| | Parlem català (https://www.youtube.com/@parlem_catala) | 7.37K | Learner content |
| | Easy Catalan Podcast (https://www.youtube.com/@EasyCatalanPodcast) | 3.56K | Audio podcast for learners |

**Also seen in today's searches** [V]:
- "Periodista brasileño entrevista a Piqué en Catalán": 1.49M views.
- Langfocus, "EL CATALÀ! The Catalan Language is Fascinating": 1.10M views.
- A Mundo Deportivo piece on FC Barcelona's "Parla català" campaign.

These show the international curiosity hooks: football, and Catalan as a language people did
not know existed.

**Not checked:**
- **TV series and films:** 3Cat series (3CatFicció has only 4.22K subscribers [V]). The full
  programmes live on 3cat.cat, not YouTube [I]. Embed official uploads only.
- **TikTok and Instagram creators:** not searched today.

### 3.2 Radio and TV

| Broadcaster | Where [V] | Notes [I] |
|---|---|---|
| **3Cat** (CCMA: TV3, Catalunya Ràdio, 3CatInfo, SX3) | https://www.ccma.cat/ (corporate), https://www.3cat.cat/3catinfo/ | Public broadcaster of Catalonia; the backbone of the feed |
| **Catalunya Ràdio** | https://www.catradio.cat/ | National public radio; talk, culture, football |
| **RAC1** | https://www.rac1.cat/ | Leading private talk radio; news and comedy |
| **À Punt** | https://www.apuntmedia.es/noticies (Valencian) | Valencian public radio and TV; the Valencian feed source |
| **IB3** | https://ib3.org/ | Balearic public radio and TV |
| **betevé** | https://beteve.cat/ | Barcelona city TV and radio |
| **Flaix FM, Ràdio Flaixbac** | flaixfm.cat returned 403 to the script; YouTube @FlaixFMOficial (28.1K), @RadioFlaixbac (10.3K) | Youth music radio |
| **Andorra** | Ràdio i Televisió d'Andorra [I] | Catalan is Andorra's official language [I] |

### 3.3 News outlets (for `social-news` and the News feed type)

| Outlet | URL | Language today [V] | Notes [I] |
|---|---|---|---|
| **3CatInfo** | https://www.3cat.cat/3catinfo/ | Catalan (`lang=ca`) | Public; explainer pieces ("7 claus per entendre…") suit B1–B2 rewrites |
| **Ara** | https://www.ara.cat/ | Catalan | Daily; also *Ara Balears* and *Ara Andorra* |
| **VilaWeb** | https://www.vilaweb.cat/ | Catalan | Digital daily; pro-independence stance [I], so tag it |
| **El Nacional.cat** | https://www.elnacional.cat/ca/ | Catalan | Digital daily; tag its stance |
| **Nació Digital** | https://www.naciodigital.cat/ | Catalan | Digital daily |
| **La Vanguardia en català** | https://www.lavanguardia.com/encatala | Catalan | Large Barcelona daily, also in Spanish |
| **El Periódico (Catalan edition)** | https://www.elperiodico.com/ca/ | Catalan headlines (the page declares `lang=ES`) | Large Barcelona daily, also in Spanish |
| **El Punt Avui** | https://www.elpuntavui.cat/ | Catalan | Daily; strong local coverage |
| **El Món** | https://elmon.cat/ | Catalan | Digital daily |
| **À Punt Notícies** | https://www.apuntmedia.es/noticies | Valencian | Public; Valencian news text |
| **dBalears** | https://www.dbalears.cat/ | Catalan | Balearic daily |
| **Diari d'Andorra**, **Andorra Ara** | https://www.diariandorra.ad/, https://www.ara.ad/ | Catalan | Andorra |
| **Catalan News** (ACN) | https://www.catalannews.com/ | **English** | For `social-news` with `source_language: en`: stories English speakers can read first |
| Diari La Veu, El Temps | diarilaveu.com, eltemps.cat | La Veu's TLS certificate had expired today; El Temps returned 503 | Valencian and weekly outlets; check by hand |

**Balance.** The press divides along the independence question [I]. The allowlist pairs:
- public outlets (3CatInfo, À Punt, IB3);
- large non-aligned dailies (La Vanguardia, El Periódico);
- outlets with a stance (VilaWeb, El Nacional), labelled.

Today's front pages are dominated by the Spanish post-election transition: Feijóo's
investiture, a first PP-Vox agreement, Marlaska leaving for the Supreme Court. They also
carry the debate about Puigdemont's return [V: headlines read today on 3CatInfo, Ara,
El Nacional, Nació Digital and RAC1]. These stay off auto-publish (§6).

### 3.4 Music scene and artists

**Scene and artists** (subscribers [V]; views from today's searches [V]):
- **Pop and festival bands:**
  - The Tyets: 59.4K; "Coti x Coti" 10.2M views.
  - Oques Grasses: 95.3K; "La gent que estimo" 9.37M.
  - Txarango: 155K; "Tanca els ulls" 4.33M.
  - Els Catarres.
  - Buhos: 59.5K; "Serà perquè t'estimo" 1.35M.
  - Miki Núñez: 138K; "Escriurem" 5.61M.
  - Joan Dausà: 39.6K.
  - Manel: 39.4K; "Benvolgut" 4.92M.
- **Valencian:** ZOO: 95.9K; "Estiu" 8.39M. Also La Fúmiga and Smoking Souls [I].
- **Urban and new pop:**
  - Lildami: 36.3K; "Supermercat" 3.45M.
  - Julieta: 10.4K.
  - Mushkaa: 24.9K; "Sembla mentida" 1.17M.
  - Bad Gyal [I].
- **Crossover:** Rosalía: 12.3M. Her "Milionària" is in Catalan [I]; the combined video with
  "Dio$ No$ Libre del Dinero" had 44.7M views [V]. It is the best single marketing hook,
  though her catalogue is mostly Spanish.
- **Classics everyone knows** [I]: Lluís Llach, Joan Manuel Serrat (Catalan songs), Maria del
  Mar Bonet, Raimon, Sopa de Cabra, Els Pets, Lax'n'Busto. Also the *Sant Jordi* and
  *castellers* songs, and the *Cant de la Senyera* and *Els Segadors* (political, so handle
  with care).

**For the feed:**
- **Best sources:** official videoclips and live recordings.
- **Lyrics rights:** quote at most the two lines `social-song` allows.
- **Content filter:** rap lyrics need it.

### 3.5 Podcasts

| Podcast | Where | Notes |
|---|---|---|
| **La Sotana** | https://www.youtube.com/@LaSotana (70.1K [V]) | Football and humour; the best-known Catalan podcast [I]; C1 |
| **La competència** (RAC1) | https://www.youtube.com/@RAC1oficial [V] | Radio satire; C1 |
| **Xapa La Ràdio** | https://www.youtube.com/@xapalaradio (5.09K [V]) | Youth talk; "SOS CATALÀ" episode seen today [V] |
| **Aigua Clara Podcast** | https://www.youtube.com/@AiguaClaraPodcast (5.1K [V]) | Long conversations; B2 |
| **Easy Catalan Podcast** | https://www.youtube.com/@EasyCatalanPodcast (3.56K [V]) | Learner-directed; A2–B1 |
| **Com a casa** | https://www.youtube.com/@comacasapodcast [V] | "Why learn Catalan?" episodes; possible partner |
| Spotify Catalan charts | — | Not checked today [I] |

### 3.6 Marketing fit

- **`social-news`:** 3CatInfo, À Punt; Catalan News for `source_language: en`.
- **`social-story`** (the research doc's best skill for Catalan): football (Barça history,
  Catalan-speaking players), Gaudí and Barcelona history (betevé *Va passar aquí*),
  Sant Jordi, castells.
- **`social-song`:** The Tyets, Oques Grasses, ZOO, Rosalía's "Milionària".
- **`social-viral`:** *Polònia* and *APM?* clips (non-political ones), football interviews,
  "Piqué speaks Catalan" style moments.
- **`social-phrase`:**
  - *vaig* is a past, not a future;
  - *en* and *hi*;
  - the quarts clock;
  - *bon profit*;
  - "don't switch to Spanish".

The research doc measured "learn catalan" first-page videos at a median of 127,097 views
[V-doc: `language-opportunity-research.md` S28]. Its pitch: "Catalan from Barça, Rosalía and
3Cat" for English and French speakers [V-doc].

---

## 4. Speech routing

| Capability | Route (in order) | Evidence |
|---|---|---|
| **Caption ASR** | 1. **YT** manual captions where uploaded; whether YouTube auto-captions Catalan is unverified. 2. **ElevenLabs Scribe v3** (Catalan `cat`, "Excellent", ≤ 5% WER). 3. **Google Chirp 3** (`ca-ES`, eu and us) or **Chirp 2** (asia-southeast1, europe-west4, us-central1). 4. **Azure** batch or fast transcription (`ca-ES`). 5. **Own, open:** Projecte AINA `whisper-large-v3-ca-3catparla` (Apache-2.0), with BSC's Valencian (`whisper-3cat-cv21-valencian`) and Balearic (`whisper-3cat-balearic`) fine-tunes (both Apache-2.0) for variety-tagged channels, and AINA's Catalan-Spanish code-switching conformer (`stt_ca-es_conformer_transducer_large`, CC BY 4.0) for bilingual clips. 6. LLM correction pass for Spanish spans and standard spelling | Scribe bucket [V S1]. Google [V S4]. Azure [V S5]. AINA and BSC models and licences [V S8]. YT auto-captions for Catalan [I, check] |
| **Open ASR ids** (bake-off, alignment, own model) | **Omnilingual ASR** `cat_Latn`: 2,012.8 training hours, published CER 1.4 (7B LLM-ASR), Apache-2.0; **no separate Valencian id**. **MMS-1b-all** adapter `cat` (CC BY-NC, pre-commercial only) | Omnilingual [V S6]. MMS [V S7] |
| **Live / learner ASR** | **Not yet in `config.ts` `speak.routing.recognisers`** (no `ca` entry) [V S10]. Candidates, to be measured on 50 learner attempts per variety: (a) **Deepgram Nova-3 `multi`**, whose list now includes `ca`, so `ca` could be **`liveTagged`** for Central learners with es, en, fr, pt, hi, zh natives. The `config.ts` comment still describes `multi` as a 10-language set; Deepgram's page today lists about 60 languages, so check whether `ca` words get per-word tags. (b) **Deepgram Nova-3 monolingual `ca`** as **`liveTarget`** for learners who chose Valencian, as Deepgram itself recommends. (c) **Scribe v3 Live** multilingual mode (mid-sentence switches). (d) **Azure real-time `ca-ES`** for learner lines. Plus LLM span detection after the session, as every tier | Deepgram lists and Valencian note [V S3]. Scribe Live multilingual [V S1]. Azure [V S5] |
| **ElevenLabs Agents** (calls and scenarios) | `ca` accepted. The Agents TTS model must be one that lists Catalan: the v4 family or v3, **not Flash v2.5 or Multilingual v2**, which do not list it | Agents [V-doc: `config.ts` `agentLanguages`, test agents 8 December 2026]. Model lists [V S2]. Which model Agents uses for `ca` [I, check] |
| **TTS** | 1. **ElevenLabs v4** (Catalan `ca`; also v3). 20 native Catalan library voices, all Central: male narrators "Marc", "Jordi", "Àlex", "Roger", "Joan Ferrer"; female conversational "Neus", "Montserrat", "Mariona", "Ona", "Eli". 2. **Azure:** `ca-ES-JoanaNeural`, `ca-ES-AlbaNeural`, `ca-ES-EnricNeural` (Azure also lists ca-ES for HD, cross-lingual and multilingual voice features). 3. **Valencian voice:** none in the ElevenLabs library ("valencià" search returned no Catalan voice). Routes: AINA **Matxa multi-accent TTS** (GPL-3.0; the model is meant to cover Central, Valencian, Balearic and North-Western accents [I]) self-hosted, or an ElevenLabs professional voice clone of a consenting Valencian speaker. 4. **MMS-TTS `cat`** (CC BY-NC) for pre-commercial reference audio only | ElevenLabs models [V S2]. Voice library through the ElevenLabs connector, read-only, no credits [V S9]. Azure [V S5]. Matxa licence [V S8]; accent coverage [I]. MMS-TTS [V S7] |
| **Pronunciation feedback** | **Azure pronunciation assessment `ca-ES`** (accuracy, fluency, completeness, prosody at phone level), the first vendor-scored new launch language. Tolerant at launch and outside level-up (D8). **Valencian and Balearic learners:** Azure's model is very likely Central-trained [I]. Test it on Valencian native speakers first. If it penalises them, score them with Okiri's own forced-alignment, goodness-of-pronunciation route (Omnilingual `cat_Latn` plus a Valencian lexicon), the route the Tagalog brief plans | Azure list [V S5]. Approach [I] |
| **Translation** | LLM first; **Google Translate** NMT (`ca`) as cross-check (the same page also marks Catalan supported in a second table, probably the LLM list [I]); open alternatives: Softcatalà's translator and Apertium [I], BSC SalamandraTA models [V that they exist] | [V S11]; [I] |

**Bake-off (LX-2), short, before launch.**
- **Test material:** 40 real clips from §3, in three groups (Central broadcast, Valencian
  À Punt, bilingual Catalan-Spanish talk). Add the 40 FLEURS `ca_es` test sentences chosen by
  the existing hash rule, and accent-stratified Common Voice clips from the AINA benchmark.
- **Systems:** Scribe v3, Chirp 3, Azure, Deepgram Nova-3 (`ca` and `multi`), Omnilingual,
  the AINA Whisper and the BSC Valencian fine-tune.
- **Scoring:**
  - WER per variety;
  - Spanish-span accuracy on the bilingual clips;
  - learner-line accuracy for the live candidates.

  Read speech flatters every system [V-doc: `launch-languages.md` §2.3].

---

## 5. LLM quality tier and translation

**Recommendation: tier 1, "standard",** with a Catalan-specific automated audit
*(judgement)*.

**Quick assessment, reasoning only, not measured** [I]:
- Catalan is high-resource in web text: FineWeb-2 has 8.35B words for `cat_Latn` [V], against
  1.64B for Filipino and 569.5M for Swahili [V-doc: `docs/languages/tl.md`,
  `launch-languages.md`].
- Frontier models write fluent, grammatical Catalan and gloss it well.
- **Typical failures:**
  - **Spanish interference:** calqued syntax and Spanish words in text meant to be standard
    (*tenir que*, *anar a* for the future, *lo* neuter, *bueno*);
  - missing or wrong *en* and *hi*, and wrong pronoun combinations;
  - pre-2016 diacritics;
  - Valencian and Central forms mixed in one text;
  - over-formal written style in dialogue meant to sound spoken.

**What tier 1 needs here:**
- **An automated Spanish-interference audit** on every shared item: a lexicon of
  barbarisms, *tenir que*, the neuter *lo* and the *anar a* future, plus a grammar check such
  as LanguageTool's Catalan rules (maintained with Softcatalà [I]). It flags, it does not
  rewrite.
- **A variety check:** an item tagged Central or Valencian uses one variety's forms
  throughout.
- **Few-shots:** native-written few-shots per content type, including spoken style. A cheap
  add even at tier 1.
- **Escalation:** if the FLORES check or the audit failure rate is poor, move Catalan to
  tier 2 (frontier writer plus cross-check). That changes nothing the learner sees and is not
  a beta label.
- **Optional cross-check models:** BSC's Salamandra models (Apache-2.0 for
  `salamandra-7b-instruct` [V]), trained with a large Catalan share [I].

**To measure in LX-2:**
- FLORES-200 both ways (`cat_Latn`), like the Swahili and Haitian Creole checks in
  `launch-languages.md` §2.3;
- the audit's flag rate on 100 generated items;
- a 50-item native rating of generated dialogue for naturalness (1–5), target ≥ 4.

**Translation:** Google Translate lists Catalan (`ca`) [V S11]. Use it as a cross-check, not
the writer.

---

## 6. Cultural sensitivity and community partners

**Sensitivity notes** [I unless stated]:
- **Language politics.**
  - Never call Catalan a dialect of Spanish.
  - Never take sides on Catalan independence, the 2017 referendum, the amnesty or
    Puigdemont's return. Today's news is full of these [V: headlines, §3.3].
  - The news pipeline uses a balanced allowlist and never auto-publishes politics; this goes
    on the `social-checks` never-auto list.
  - Polònia and APM? clips are political satire; choose non-partisan ones for marketing.
- **Valencian identity.**
  - Many Valencians call their language Valencian, and a minority reject "Catalan" for it.
    This is the naming dispute known as *blaverisme* or secessionism; see Wikipedia's
    "Valencian language controversy" [V, secondary].
  - Okiri follows the AVL (one language, two names) without lecturing. In Valencia, say
    "Valencian".
  - Avoid the term *Països Catalans* in marketing; it is politically loaded.
  - Treat Balearic ("mallorquí", "menorquí", "eivissenc") with the same care.
- **Spanish speakers.** Never frame Spanish or Spanish speakers as the problem. Many learners
  in Catalonia are Spanish-speaking Catalans or immigrants. Keep "keep it in Catalan"
  positive: an invitation, not a complaint.
- **Learners being switched to Spanish.** This is the most common learner frustration [I].
  Kiri should normalise it and give phrases (`keeping-it-in-catalan`), never blame locals.
- **Tourism.** Barcelona and Mallorca have active protests against mass tourism [I]. Do not
  market Catalan as a tourist accessory; market it as the way into the community.
- **Disasters.** The October 2024 Valencia DANA floods remain painful. À Punt's "un mes de la
  DANA" special was seen today [V]. Never use them in marketing.
- **Football.** Barça is a strong hook, but Espanyol and other clubs have Catalan-speaking
  fans too. Keep rivalry jokes friendly.
- **Food and traditions.** Be accurate about Valencian paella and Catalan dishes. Explain the
  *caga tió* and the *caganer* with humour but without mockery.

**Community partners worth approaching** [I]:
- **Language institutions:**
  - the **Institut d'Estudis Catalans** (standard) and the **Acadèmia Valenciana de la
    Llengua** (Valencian standard): reviewers, endorsement, naming;
  - the **Institut Ramon Llull**, which runs Catalan teaching abroad through university
    lectors: reviewers and an audience of learners outside Spain;
  - the **Consorci per a la Normalització Lingüística (CPNL)** and its **Voluntariat per la
    llengua** language-pair programme, a natural home for "practise with a native" and for
    learner testers;
  - the Generalitat's language-policy directorate, which has funded Catalan apps and
    creators [I].
- **Open technology:**
  - **Projecte AINA / Barcelona Supercomputing Center:** models and data used in §2 and §4;
    ask about Valencian voice data and 3CatParla access;
  - **Softcatalà:** volunteer group behind the Catalan spellchecker rules, a translator and
    Whisper fine-tunes (`softcatala/whisper-medium-ca`, Apache-2.0 [V]);
  - **Common Voice's Catalan community**: 3,053 validated hours, more than French (1,115 h)
    or Spanish (458 h) [V].
- **Creators:** Easy Catalan and OK Català as learner-content partners; one or two music
  acts or podcasts for marketing.
- **Universities:** UB (the COC corpus), UAB, Universitat de València and UIB, for reviewers
  in each variety.
- **Advocacy groups** (Plataforma per la Llengua, Òmnium Cultural): approach with care if at
  all. They are politically identified, and Okiri should stay neutral *(judgement)*.

---

## 7. Risks, and what full launch needs that does not exist yet

| Risk | Impact | Mitigation |
|---|---|---|
| **Spanish interference in generated Catalan** [I] | Content sounds translated; Catalan reviewers and teachers reject the app | Interference audit (§5); native few-shots; tier 2 if the audit fails |
| **Grading natives' Spanish words** | Natural answers marked wrong, or Spanish accepted where Catalan was asked | Acceptance list from the frequency data; the grading rules in `curriculum/ca.md` |
| **No Valencian voice** [V] | Valencian learners hear only Central Kiri | Matxa multi-accent (self-hosted) or a consenting professional voice clone; mark it in the picker until ready |
| **ASR misreads Valencian** [V: Deepgram's own note] | Valencian learners misheard | Variety-aware routing (monolingual `ca` for Valencian); bake-off per variety |
| **Azure pronunciation scores penalise non-Central accents** [I] | Valencian and Balearic learners discouraged | Test first; own GOP route for them |
| **Thin creator scene** [V: today's searches] | The A1–B1 feed leans on kids' songs and broadcasters | Prioritise SX3, Easy Catalan, betevé shorts, music; partner creators; count feed volume per level before launch |
| **Politics in news and comedy** | Trust and brand risk on both sides | Balanced allowlist; stance labels; never auto-publish politics |
| **YouTube auto-captions for Catalan unverified** [I] | Caption cost if absent | Scribe at $0.20 per hour [V-doc: `launch-languages.md` §2.2] is cheap; own AINA Whisper as the fallback |
| **Spanish-native learners mis-placed** | Bored at A1 | Placement by produced Catalan |
| **GPL and share-alike resources** (spaCy `ca`, Matxa, CaText) | Licence contamination if shipped | Server-side only; the app ships nothing derived from them unless relicensed |
| **Example forms unverified** (all [I] in the map) | Errors in core content | Native verification before content authoring (checklist step 1) |

**Full launch needs, and none of these exist yet:**
1. Native reviewers: two or more Central and one Valencian.
2. A `ca` entry in `speak.routing.recognisers`, chosen by the bake-off, with a Valencian
   override. `config.ts` has `ca` only in `agentLanguages` [V].
3. A reviewed channel and news allowlist with variety and stance tags (§3).
4. The spoken frequency list, the tokeniser and the Spanish-token tagger (§2).
5. The interference audit and native few-shots (§5).
6. A Valencian voice and the Valencian preference path.
7. Azure pronunciation scoring wired in, with the variety test.
8. Content authoring for 216 concepts with verified forms.
9. Store listing, marketing copy, and per-language social accounts in Catalan and English.

---

## 8. Build checklist (in order, with effort)

Effort is in engineer or reviewer days, a rough planning figure [I].

| # | Step | Effort | Depends on |
|---|---|---|---|
| 1 | **Recruit native reviewers** (two Central, one Valencian; CPNL, the Institut Ramon Llull or university contacts). Verify the map's example forms and judgement calls 1–6 | 3–5 days of reviewer time, plus recruiting | — |
| 2 | **Add `ca` to the language config** (device `TargetLanguageConfig`, server `CONFIG.languages`): Latin script, apostrophe and hyphen tokenising, Spanish-span handling on, variety tag (Central or Valencian) | 1–2 days | — |
| 3 | **Channel and news allowlist** from §3, reviewed; tag level band, variety and stance | 2–3 days | 1 |
| 4 | **Caption pipeline:** YT through Supadata, Scribe fallback, Spanish-span tagging, spelling normaliser (pre-2016 diacritics, l·l) | 2–3 days | 2 |
| 5 | **LX-2 bake-off** per variety (captions and live ASR) → set `speak.routing.recognisers.ca` with the Valencian override | 2–3 days | 4 |
| 6 | **Frequency list:** tokeniser, spaCy lemmatiser server-side, Spanish-token tagger, first list (FLEURS, Common Voice text, 300–500 pool videos), then Parlament Parla | 5–7 days | 3, 4 |
| 7 | **LLM setup:** interference audit, variety check, native few-shots, FLORES and naturalness ratings | 3–4 days | 1 |
| 8 | **Grader:** acceptance list for natives' Spanish words, Valencian and Balearic forms, spelling tolerance, pronoun matchers | 3–5 days | 6 |
| 9 | **Concept bundle and content:** load the 216-row bundle and author proving content A1–B1 first (139 concepts), then B2–C2 | 15–25 days of authoring plus review | 1, 7, 8 |
| 10 | **Kiri and Agents:** Catalan persona, ElevenLabs Central voice, Agents model check, scenario characters; Valencian persona variant | 2–3 days | 5, 7 |
| 11 | **Valencian voice:** Matxa self-host test or a consenting professional clone; native rating ≥ 4/5 | 3–5 days | 1 |
| 12 | **Pronunciation card:** Azure `ca-ES` assessment, tested on Central, Valencian and Balearic natives; own GOP fallback if needed | 3–6 days | 5 |
| 13 | **Spanish-native placement check** (productive Catalan, not comprehension) | 2–3 days | 8, 9 |
| 14 | **Marketing:** per-language accounts, first `social-news`, `social-story` (football, Barcelona history) and `social-song` items through `social-checks`, store listing | 3–5 days | 3, 10 |
| 15 | **Launch audit:** native review of a sample from every content type; check the sensitivity rules | 2 days | all |

**Rough total:** about 50–80 working days of engineering, authoring and review, run in
parallel tracks. Authoring is most of it; the speech and data work is lighter than for any
other new launch language [I].

---

## 9. Sources (read 8 December 2026)

| Key | Source |
|---|---|
| S1 | ElevenLabs speech-to-text, languages and accuracy buckets (Catalan `cat` in "Excellent (≤ 5% WER)"; Scribe v3 and Scribe v3 Live with multilingual mode): https://elevenlabs.io/docs/capabilities/speech-to-text |
| S2 | ElevenLabs models and languages (Catalan `ca` in the v4 family and Eleven v3 lists; not in Multilingual v2's 29 or Flash v2.5's 32 languages): https://elevenlabs.io/docs/models |
| S3 | Deepgram models and languages (Catalan `ca` in Nova-3 multilingual and monolingual; the Valencian footnote; Nova-2 `ca`): https://developers.deepgram.com/docs/models-languages-overview |
| S4 | Google Cloud Speech-to-Text supported languages (`ca-ES` on chirp, chirp_2, chirp_3): https://docs.cloud.google.com/speech-to-text/docs/speech-to-text-supported-languages |
| S5 | Azure Speech language support (`ca-ES` speech to text; TTS Joana, Alba, Enric; `ca-ES` in pronunciation assessment's 33 locales; custom speech): https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support |
| S6 | Omnilingual ASR: per-language CER table (`cat_Latn`, 2,012.8 h, CER 1.4) https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/per_language_results_table_7B_llm_asr.csv; language ids (`cat_Latn`; no `val_` id) https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/src/omnilingual_asr/models/wav2vec2_llama/lang_ids.py |
| S7 | MMS-1b-all model files (adapter `cat`; CC BY-NC 4.0): https://huggingface.co/api/models/facebook/mms-1b-all; MMS-TTS Catalan (`facebook/mms-tts-cat`, CC BY-NC 4.0): https://huggingface.co/api/models/facebook/mms-tts-cat |
| S8 | Hugging Face model and dataset cards and licences: `projecte-aina/whisper-large-v3-ca-3catparla` (Apache-2.0), `BSC-LT/whisper-large-v3-ca-punctuated-3370h` (Apache-2.0), `BSC-LT/whisper-3cat-cv21-valencian` (Apache-2.0), `BSC-LT/whisper-3cat-balearic` (Apache-2.0), `projecte-aina/stt_ca-es_conformer_transducer_large` (CC BY 4.0), `projecte-aina/matxa-tts-cat-multiaccent` (GPL-3.0), `BSC-LT/matxa-tts-v2-ca-multiaccent-graphemes` (licence "other"), `BSC-LT/salamandra-7b-instruct` (Apache-2.0), `softcatala/whisper-medium-ca` (Apache-2.0), `spacy/ca_core_news_md` (GPL-3.0); datasets `projecte-aina/parlament_parla_v3` (CC BY 4.0), `projecte-aina/catalan_textual_corpus` (CC BY-SA 4.0), `projecte-aina/commonvoice_benchmark_catalan_accents` (CC BY 4.0), `projecte-aina/corts_valencianes_asr_a` (CC BY-NC 4.0). Listings: https://huggingface.co/api/models?author=projecte-aina, https://huggingface.co/api/models?author=BSC-LT, https://huggingface.co/api/datasets?author=projecte-aina |
| S9 | ElevenLabs voice library, searched through the ElevenLabs connector (`languages: ca`: 20 voices, all `ca-standard`; search "valencià": no Catalan voice; read-only, no credits) |
| S10 | Okiri `backend/supabase/functions/_shared/config.ts`, `speak.routing` (read only): `ca` in `agentLanguages`, absent from `recognisers` |
| S11 | Google Cloud Translation languages (Catalan `ca`; ca–en pair listed): https://docs.cloud.google.com/translate/docs/languages |
| S12 | FLEURS `ca_es` transcripts: https://huggingface.co/datasets/google/fleurs/tree/main/data/ca_es |
| S13 | FineWeb-2 card (`cat_Latn` row; ODC-By 1.0): https://huggingface.co/datasets/HuggingFaceFW/fineweb-2 |
| S14 | Common Voice language stats (`ca`: 3,053 validated hours, 37,131 speakers): https://commonvoice.mozilla.org/api/v1/stats/languages |
| S15 | YouTube channel-filtered search pages and query search pages for every channel and view count in §3 (https://www.youtube.com/results?search_query=...) |
| S16 | News and radio sites read by script for language and headlines: 3CatInfo, Ara, VilaWeb, El Nacional, Nació Digital, El Periódico (ca), La Vanguardia en català, À Punt, dBalears, IB3, El Món, betevé, Catalan News, El Punt Avui, Catalunya Ràdio, RAC1, CCMA, Diari d'Andorra, Andorra Ara; failures as noted |
| S17 | Wikipedia: Catalan language (speakers), Catalan orthography (2016 IEC reform), Valencian language (AVL; Statute; naming controversy), Catalan phonology: https://en.wikipedia.org/wiki/Catalan_language, https://en.wikipedia.org/wiki/Catalan_orthography, https://en.wikipedia.org/wiki/Valencian_language, https://en.wikipedia.org/wiki/Catalan_phonology |
| S18 | Crossref records: SUBTLEX-CAT (DOI 10.3758/s13428-019-01233-1); COC (DOI 10.46586/zfk.2000.58-91) |
| — | Repository: `docs/language-opportunity-research.md` (Catalan rows; S1, S28), `docs/launch-languages.md` (§2.2–2.5), `docs/lingala-frequency.md`, `docs/vocabulary-frequency-plan.md`, `docs/languages/tl.md` (format), `docs/curriculum/ca.md` |

**Method.**
- **Downloads:** vendor pages, the Omnilingual CSV and id list, FLEURS TSVs, the FineWeb-2
  card, Hugging Face API records, YouTube and news pages. They went into a session scratch
  folder, were treated as untrusted data, and were parsed only, with `python3 -I`.
- **Hugging Face** rate-limited the first licence lookups; they were retried and all
  licences above were read.
- **Not done:** no ASR or TTS was run, and no credits were spent.
- **Files changed:** nothing in the repository except this file and `docs/curriculum/ca.md`.
