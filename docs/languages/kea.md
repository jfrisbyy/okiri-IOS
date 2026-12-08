# Cape Verdean Creole (kea, Kabuverdianu, Kriolu): launch readiness brief

**Status:** proposal for owner review, 8 December 2026. Documents only; nothing here changes code
or config. It turns the owner's decision of 8 December 2026 (Cape Verdean Creole launches at **full
launch level**, no beta label, content as immersive as French or Spanish; live speaking and
pronunciation feedback may be routed differently or be less exact) into a build plan. The concept
map is `docs/curriculum/kea.md` (179 concepts, A1–C2, passes `validate.py`).

**It builds on, and does not redo:** `language-opportunity-research.md` §3, §4 (demand, the first
speech row, the funaná median), `african-languages.md` (MMS FLEURS WER 16.6%, no TTS found),
`launch-languages.md` §2 (routing model, LLM tiers, code-switching), `lingala-frequency.md` (how a
spoken frequency list is built), the sibling creole briefs `docs/languages/jam.md` and
`docs/languages/pcm.md` (spelling normalisation, accent-voice workaround, own chunked call loop),
and `backend/supabase/functions/_shared/config.ts` `speak.routing` (read only).

**Name.** Speakers say **Kriolu** (also *Kriol*, *Kabuverdianu*, *língua cabo-verdiana*); English
searches use **Cape Verdean Creole** [V W S10; V YouTube channel names S18]. Store and app copy:
"Cape Verdean Creole (Kriolu)" *(judgement)*.

**Evidence tags.** **[V]** read or fetched today, 8 December 2026, at the URL in §9; **[M]** measured
today by me (method stated); **[V-doc]** verified in an earlier Okiri study (file named), not re-read;
**[I]** inferred or from my own knowledge, not checked; *(judgement)* a design choice of mine.

---

## 0. Summary

- **Demand:** 871,000 native speakers (2017) [V S10]; 27,450 US home speakers [V-doc
  `language-opportunity-research.md` §4]; APiCS counts about 250,000 emigrant speakers of the Santiago variety alone, mainly around
  Boston and Lisbon [V S13]; no app course found [V-doc]. **Music is the pull:**
  today's first-page median for "funaná" was **1.63M views** (max 15.65M), "morna cabo verde" 949K,
  "kizomba cabo verde 2025" 430K, "batuku cabo verde" 164K, "comédia kriolu cabo verde" 175K
  [M S18].
- **What is new today:**
  - **Omnilingual ASR covers `kea_Latn`** with **111.3 training hours** and a published **CER of 3.6**
    (Apache-2.0) [V S1]. The public Omnilingual corpus does not include it [V S2].
  - **MMS** has a `kea` ASR adapter (CC-BY-NC) whose vocabulary uses accented ALUPEC letters [V S3];
    Okiri's earlier FLEURS run gave **16.6% WER, 4.5% CER** [V-doc `african-languages.md`]. **No
    MMS-TTS `kea`** [V S4].
  - **An open Whisper fine-tune exists:** BuzzASR `kabuverdianu` (Whisper-large-v3, MIT), CER 5.03 /
    WER 17.72 on FLEURS, against 33.02 CER zero-shot [V S5].
  - **FLEURS `kea_cv`** (2,715 / 366 / 864 utterances; 1,931 unique sentences, 41,970 words) [V S6;
    M]. **No Common Voice `kea`** [V S7]. **No Kriolu Wikipedia** [V S7b].
  - **ElevenLabs:** Scribe lists Kabuverdianu with no accuracy bucket [V S8]; no TTS model lists it
    [V S9]; the voice library has Portuguese voices with African (Angolan, Mozambican) accents but none
    found for Cape Verde or Kriolu [V S9b]. `kea` is not an Agents language [V S23].
  - **Translation:** not in Google Cloud Translation [V S12], not in Google Translate's 2024
    expansion [V S12b]; **NLLB-200 covers `kea_Latn`** [V S12c], and **FLORES+ and Belebele include
    `kea_Latn`** [V S12d], so Okiri can benchmark LLM quality properly, unlike Naija or Patwa.
  - **Grammar sources are strong:** APiCS has three Kriolu datasets (Santiago, Brava, São Vicente);
    Santiago (Lang 2013) and São Vicente (Swolkien 2013) were read today [V S13].
  - **Text:** FineWeb-2 `kea_Latn` has 2,880 documents, 2.09M words, but 503 documents are jw.org and
    about a fifth are mostly Portuguese; filtered, 1,853 documents and 802,740 words [M S14].
- **Routing in one line:** captions by Omnilingual `kea` on Okiri's speech worker (BuzzASR Whisper and
  MMS as cross-checks), normalised to ALUPEC and LLM-corrected; Kiri calls on Okiri's own chunked loop,
  shared with ht, ln, jam and pcm; **TTS needs an own voice** (no vendor speaks Kriolu); pronunciation
  feedback by forced alignment, simpler than Naija's because Kriolu has **no tone** [V S13] (§4).
- **What full launch needs that does not exist yet** (§7): an own Kriolu voice (critical path); a
  real-speech ASR test set; the spelling normalisation table; a spoken frequency list; native
  reviewers from Santiago and São Vicente; Kriolu news (outlets publish mostly in Portuguese); more
  A1 and kids' content.

---

## 1. Dialect and orthography

**Variety taught: Santiago (Badiu)**, "equally well accepted in the capital and in the rural regions
of the interior" (APiCS's default lect) [V S13]. About half of Cape Verdeans speak it, 250,000 on the
island and about 250,000 emigrants (Boston, Lisbon, also Brazil, Angola, Senegal) [V S13]. FLEURS
was recorded in a Santiago-type ALUPEC variety (*ténpu, djogu, mudjer, fla ma*) [V S6].
- **São Vicente** (Mindelo): the second variety, strong in literature, morna and the diaspora [V S10,
  S13]. Recognised from B1 and accepted in production at every level: present *ta*, past *tá*/*táva*,
  progressive *ti ta*, polite *bosê*, plural you *bzot*, *uk* "what" [V S13, AP32 examples]. It drops
  unstressed vowels and lacks Santiago's prenasalised consonants [V S13 F119, F129].
- **Other islands** (Sotavento: Brava, Fogo, Maio; Barlavento: Santo Antão, São Nicolau, Sal, Boa
  Vista) [V S10]: accepted, recognised at C2.
- **Why not São Vicente first?** *(judgement)* Santiago has more speakers, the capital, funaná and
  batuku, FLEURS, Omnilingual's likely training data [I] and the larger diaspora share [V S13]. A
  São Vicente display mode is judgement call 2 in the map.

**Orthography: ALUPEC shown, Portuguese-style recognised, both accepted.**
- **ALUPEC** was approved for experimental official use by Decree-Law 67/98 (1998) and
  institutionalised by Decree-Law 8/2009, but it is not mandatory, and other systematic spellings
  are allowed [V S10, secondary]. Letters: *k, s, z, x, j, tx, dj, nh, lh*; no *h, c, ç, qu*.
- **Writers vary** [M S14, samples read today]: Santiago Magazine, A Nação and forcv.com columns write
  plain ALUPEC (*Poial é un spesia di parapetu ki ta konstruidu*); deltacultura.org and FLEURS add
  accents (*maioritáriamenti*, *speriênsias*; *ténpu*); chat-style sites mix Portuguese spellings (*kuzas, ki
  alguem ta fala*); Wikipedia's own article uses an etymological system (*tch* for *tx*) [V S10].
  In FineWeb-2 *di* (58,230) sits beside *de* (48,791), *un* beside *um*, *ten*
  beside *tem*, *ki* beside *ke* and *que* [M S14].
- **The language question is live.** Portuguese is the only official language; the Constitution asks
  the State to create conditions for officialising Kriolu [I, search summary S15]; President Neves
  hoped for officialisation in the 2025 independence jubilee [I, search summary S15]; Afrobarometer
  found support for equal official status fell from 64% (2022) to 56% (2024), and 69% back using
  Portuguese and Kriolu in primary school [V S15]. Okiri takes no side; it teaches ALUPEC because it is
  the legal alphabet and the one ASR data uses *(judgement)*.
- **ASR output** uses accented ALUPEC (MMS `kea` vocabulary: *é 2,817, á 1,379, í, ô, ó, ê, ú* [V S3]);
  a normaliser maps it to the display spelling.

---

## 2. Frequency list plan

**Principle:** real speech first, as for Lingala and Naija. Kriolu is less lucky than Naija: no open
transcribed spontaneous corpus was found. Build the list from what exists, then let the clip pool
take over.

| # | Source | What it gives | Size today | Licence | Use |
|---|---|---|---|---|---|
| 1 | **Okiri clip pool, corrected captions** | Comedy, vlogs, interviews, radio talk, lyrics | 0 (to build) | Okiri's own transcripts | **Primary ranking source once ~20 h exist** |
| 2 | **FineWeb-2 `kea_Latn`** https://huggingface.co/datasets/HuggingFaceFW/fineweb-2/tree/main/data/kea_Latn | Web text: news columns, blogs, cultural sites, chat-style posts | 2,880 docs, 2,088,276 words; after removing jw.org (503 docs, 227,529 words), PDF dumps and Portuguese-majority docs: **1,853 docs, 802,740 words**, top 100 = 43.1%, top 1,000 = 65.6% [M S14] | ODC-By 1.0 + Common Crawl terms [V-doc] | **v0 ranking source now**, with spelling folded first |
| 3 | **FLEURS `kea_cv`** https://huggingface.co/datasets/google/fleurs/tree/main/data/kea_cv | Read, translated Wikipedia sentences with audio | 1,931 sentences, 41,970 words; top 100 = 49.4%, top 1,000 = 73.4% [M S6] | CC BY 4.0 [V-doc] | Second column; ASR test; Portuguese-leaning (*foi* 166, *tinha* 76, *ser* 192 [M]) |
| 4 | **APiCS 30 and 32 examples** https://github.com/cldf-datasets/apics | Naturalistic spoken sentences (folk tales, dictionary citations) | 182 naturalistic spoken examples for Santiago [M S13] | CC BY 4.0 | Grammar-word sanity check; not ranking |
| 5 | **Radio** (Rádio Kriola, RCV Kriolu programmes, Brockton diaspora radio) | Talk and call-ins | 0 | Needs permission | Transcription pass like Lingala's (`lingala-frequency.md` §8) |
| 6 | **Lyrics** of feed songs | Music register | — | Copyright: count only | `song-lyric-lexicon` column |
| 7 | **Lang 2002 dictionary, Lang 2012 grammar** | Headwords, Santiago forms | — | Copyright (grammar on Erlangen OPUS, licence to check) [I] | Normaliser and lemma table, not ranking |
| 8 | **Sentence-pair sets** (e.g. `michsethowusu/english-kabuverdianu_sentence-pairs`, likely NLLB-mined) | Mined parallel text | exists [V S16] | Check card | Excluded from ranking (mined, noisy) |
| — | **jw.org and Bible text** | Religious translation | 503 FineWeb-2 docs [M] | Rights holder | Excluded, as for ht, ln, pcm |
| — | **Common Voice, Wikipedia** | — | **None for `kea`** [V S7, S7b] | — | — |

**What the heads already show** [M S6, S14]: *di, ta, na, ki, pa, e/i/y, ku, un, ka, é, bu, ma, es,
N, nu, sta, si, nha, kel, el, nos, ten, tudu, li, dja* — the A1 grammar concepts. Content words skew to
culture and news (*kultura, língua, Cabo Verde*), so conversation must correct it.

**Normalisation before counting** *(judgement)*: lowercase; strip stress accents into a separate field;
one key per variant (*di/de*, *un/um*, *ten/tem*, *ki/ke/que*, *y/i/e* "and", *kuza/kusa*, *tchéu/txeu*);
keep clitic-bearing forms split (*faze-m* → *faze* + *-m*); tag Portuguese-only tokens `pt` and English
tokens `en` but keep them, because they are real usage; tag São Vicente forms `sv` (*tá*, *táva*, *bzot*).

**What to build first** *(judgement)*:
1. **Spelling normalisation table** (accented ALUPEC ↔ plain ALUPEC ↔ Portuguese-style ↔ chat), seeded
   from FineWeb-2 variant pairs, FLEURS and Lang's forms, then native review: 4–6 days. Shared code path
   with the Naija and Patwa tables.
2. **v0 list** from filtered FineWeb-2 + FLEURS, server-side: 1 day.
3. **Spoken corpus pass:** 20 h of comedy, vlogs, interviews and radio through the caption route,
   corrected; then re-rank with genre weights (Lingala §8.5): 1–2 weeks after the ASR route exists.

---

## 3. Content sources for the feed and marketing

Channels were found today through YouTube's channel and video search (handle and subscriber count, or
view counts, parsed from the result pages), and channel handles were checked for HTTP 200 [V S18,
measured]. **How much of each channel is in Kriolu rather than Portuguese must be sampled before
allowlisting** [I]: news, kizomba and many diaspora artists use Portuguese, English or French too.
Feed use is YouTube embedding under Okiri's rules; marketing use needs the rights tier of the
`social-checks` skill.

### 3.1 YouTube by category

| Category | Channels | Notes |
|---|---|---|
| **Music** (the strongest category) | Nelson Freitas https://www.youtube.com/@iamnelsonfreitas (529K) ; Loony Johnson https://www.youtube.com/@loonyJohnson (170K) ; Mayra Andrade https://www.youtube.com/@mayraandrademusic (153K) ; Cesária Évora https://www.youtube.com/@cesariaevoraofficiel (129K) ; Mika Mendes https://www.youtube.com/@mikamendes3773 (98.5K) ; Elida Almeida https://www.youtube.com/@elidaalmeida7287 (90.7K) ; Soraia Ramos https://www.youtube.com/@SoraiaRamosoficial (77.4K) ; Grace Évora https://www.youtube.com/@graceevora3464 (68.8K) ; Dino d'Santiago https://www.youtube.com/@DinoDSantiago (65.4K) ; Ferro Gaita https://www.youtube.com/@ferrogaita7260 (19.1K) ; Lura https://www.youtube.com/@luraofficial7207 (17.6K) ; JSM CVMusic https://www.youtube.com/@jrdomese (22.2K) ; Topic channels: Djodje (38.4K), Ferro Gaita, Tito Paris, Os Tubarões, Bulimundo, Bana | Top videos today: Lisandro Cuxi "Karma (Kriolu Version)" 49.0M; Némanus "Beijo de Funaná" 15.7M; Kalú Mendes "Cacharamba" 8.9M; Tony Fika "Sankusinha" 6.1M; Dino d'Santiago "Kriolu" 5.8M; Ferro Gaita "Mudjer trabadjadera" 4.9M; Flor de Esperança (batuku) 4.5M [M S18]. `social-song` is the lead marketing format |
| **Comedy** | TIKAI CV Official (top film 893K views) ; CVTEP_THECOMEDY (354K) ; Carlos Andrade ("10 Maneiras de Irritar as Mães Cabo-verdianas", 503K) [M S18, handles to confirm] ; Kriolu Comédia https://www.youtube.com/@KrioluComédia (1.22K) ; Tv Kriolu https://www.youtube.com/@TVKriolu (1.05K) ; CV NOIA HUMOR https://www.youtube.com/@cvnoiahumor1289 (392) | Real sketch comedy exists, smaller than Naija's or Patwa's; `social-understand` material. Some titles are in Portuguese [M]; sample the speech |
| **Vlogs, street, interviews** | DTudo1Pouco ("Entrevistas mais engraçadas feitas em Cabo Verde", 320K) [M S18] ; Discover Sal https://www.youtube.com/@discoversal943 (1.77K) ; kanal 238 https://www.youtube.com/@kanal238-ben (2.7K) | **Thin** in search [V S18]: a gap to fill with creator outreach in Praia, Boston and Lisbon |
| **News and talk** | RTC (TCV and RCV) https://www.youtube.com/@rtc.caboverde (117K) ; Kriolnews Cabo Verde https://www.youtube.com/@KriolnewsCaboVerde (12.2K) ; FORCV https://www.youtube.com/@forcv (12.8K) ; A Nação https://www.youtube.com/@jornalanacaocaboverde (2.26K) ; Record Cabo Verde https://www.youtube.com/@RECORDCABOVERDE (3.35M; identity and language to confirm) ; Assembleia Nacional (2.55K) | RTC bulletins seen today are titled in Portuguese and English [M S18]; Kriolu appears in interviews, talk and vox pops [I]. Use clip-level selection |
| **Kids** | Kriol Kids – Tia Kety https://www.youtube.com/@KriolKids (166) ; *Tiagu Y Vovo* (English–Kriolu picture book, 2023) [V S19] | **Gap:** almost no Kriolu children's content on YouTube [V S18]. Commission or partner |
| **Learning** | Learn Kabuverdianu https://www.youtube.com/@LearnKabuverdianu (2.83K) ; Rota Kriolu https://www.youtube.com/@RotaKriolu (2.25K) ; Kriolish https://www.youtube.com/@kriolish (330) ; Learn Kriolu with Carla https://www.youtube.com/@LearnKrioluwithCarla (323) ; Ben Prende Kriolu https://www.youtube.com/@BenPrendeKriolu (229) ; Conversational Kriolu with Pina & Bean https://www.youtube.com/@pinaandbeanlearnkriolu9791 (48) | Small channels: **the learning niche is open** [V S18]. A1–A2 feed and partner candidates (§6). "My attempt to learn some Cape Verdean Creole" (Language Boost) has 106K views and a Wikitongues speaker video 36K [M S18]: outsiders' interest exists |

### 3.2 Radio and TV

| Outlet | URL | Language | Tag |
|---|---|---|---|
| RTC: TCV (television) and RCV (radio), public broadcaster | https://www.rtc.cv ; YouTube above | Portuguese bulletins; Kriolu in talk and interviews | [V reachable S20; language I] |
| Rádio Kriola, Rádio Crioula FM | — | Listed as Kriolu-leaning stations [I, search summary S21] | site of Crioula FM refused the probe (406) [V S20] |
| Brockton FM (Cape Verdean, Massachusetts) | — | Diaspora radio [I, Massachusetts media list via search S21] | [I] |
| Afropop Worldwide, "Kriolu in New England" | https://afropop.org/audio-programs/kriolu-in-new-england | English documentary on Kriolu in the diaspora | [V search result S21] |

A radio transcription pass needs permission for the audio; ask RTC and Rádio Kriola first (§6).

### 3.3 News outlets

**News in Kriolu is the weakest category.** Cape Verdean outlets publish mainly in Portuguese:
Expresso das Ilhas https://expressodasilhas.cv, Inforpress https://inforpress.cv (Portuguese and
English), A Nação https://anacao.cv, Balai https://balai.cv, RTC https://www.rtc.cv [V reachable S20;
language I]. **Kriolu-language text exists in opinion columns and culture pages:** A Nação (a Kriolu
column on language policy), Santiago Magazine https://santiagomagazine.cv (Kriolu columns), forcv.com
(Kriolu reportage), deltacultura.org (Kriolu cultural pages) [M S14, samples read today]. Consequence for
`social-news` *(judgement)*: most News cards are **retold in Kriolu from Portuguese-language Cape Verdean
outlets**, with the outlet credited and its publish date shown, a mode that `social-news` supports for
English sources and needs extending to Portuguese sources; Kriolu-original columns feed the B2+ News feed.

### 3.4 Music scene

Funaná (accordion and ferrinho; Bulimundo, Ferro Gaita, Tony Fika, Némanus), batuku (women's
percussion and song; Flor de Esperança, Tradison di Terra), morna (Cesária Évora, Bana, Ildo Lobo,
Tito Paris), koladera, and diaspora kizomba, zouk and Afro-pop (Nelson Freitas, Loony Johnson, Mika
Mendes, Grace Évora, Lisandro Cuxi), plus the new Lisbon-based scene around Dino d'Santiago and Mayra
Andrade [I for the scene description; channels and views V/M S18]. **Funaná and batuku are Santiago
genres** [I], the taught variety; morna classics are often São Vicente or Brava Kriolu [I], useful for
recognition. Song cards pick lines by an automatic Kriolu-share check, because kizomba and diaspora
pop mix Portuguese, French and English [I].

### 3.5 Podcasts

Kriolu podcasts are **thin** [V S18 search]: Conversational Kriolu with Pina & Bean (learning), "Di
Manuela" https://www.youtube.com/@KRIOLUTRAPAJADU (24), and talk segments on RTC [I]. A podcast gap
Okiri could help fill with partners (§6).

### 3.6 Marketing fit

`social-song` first (funaná and batuku lines, morna classics with care for rights), then
`social-understand` with comedy clips, `social-story` (Cesária Évora, Amílcar Cabral with neutral
framing, the national football team, emigration stories), and `social-phrase` ("Portuguese says X,
Kriolu says Y" for Portuguese and Brazilian audiences). The Portuguese-speaking audience is a large
second market for marketing: Kriolu is heard all over Lisbon [I].

---

## 4. Speech routing

Current config: `speak.routing.recognisers` has no `kea` entry and `agentLanguages` does not list it
[V S23, read only]. The proposals below are for the lead; this brief edits no config.

| Capability | Proposed route | Status | Tag |
|---|---|---|---|
| **Caption ASR** (clip pool) | 1. Creator-uploaded captions when present (Supadata, manual only; YouTube automatic captions do not offer Kriolu [I]). 2. **Omnilingual `kea_Latn`** on the speech worker (7B LLM-ASR for quality, CTC for long clips) [V S1]. 3. Cross-check with **BuzzASR Whisper `kabuverdianu`** (MIT) [V S5] and, pre-commercially, MMS `kea` [V S3]. 4. **Portuguese spans:** Scribe `por` (Excellent [V S8]) or Deepgram `pt` on the same audio, merged by LLM span detection (`launch-languages.md` §2.5 route 2); hard because the two share vocabulary, so the detector uses Kriolu function words (*ta, ka, ki, ma, sa, -ba*) as signals. 5. Normaliser to display ALUPEC. 6. LLM correction and per-clip confidence flags. **Scribe `kea`** to test as a vendor fallback: listed, accuracy unpublished [V S8] | Omnilingual CER 3.6 on Meta's test set [V S1]; real-clip accuracy **unmeasured** | [V coverage; I quality] |
| **Live / learner ASR** (Talk, Kiri calls, scenes) | `recognisers.kea = "chunked"`, as ht, ln, jam and pcm: Omnilingual CTC (300M or 1B for latency) on 10–20 s chunks, plus a Portuguese and an English recogniser in parallel for spans, plus LLM span detection. Measure on 50 learner attempts (`language-expansion.md` §1.1) | Not built | [I] |
| **ElevenLabs Agents** (Kiri live calls) | `kea` is not an accepted Agents language [V S23]. **Option A (preferred)** *(judgement)*: Okiri's own chunked loop + LLM + TTS, shared with ht, ln, jam and pcm. **Not recommended:** a Portuguese agent with a Kriolu prompt; its recogniser would "correct" Kriolu into Portuguese, the exact error the course fights [I]. Test it once on the 50 attempts for the record | Untested | [V not listed; I behaviour] |
| **TTS** | **No vendor speaks Kriolu** [V S9; V-doc `african-languages.md`]. 1. **Own voice (critical path):** record 2–4 h from one or two consenting, paid Santiago voice actors (one female, one male) and train a VITS or fine-tuned open multilingual model; or an **ElevenLabs Professional Voice Clone** of the same actors on the multilingual model, with text passed through a Kriolu → Portuguese-reading respelling dictionary, to be native-rated. 2. **Stopgap test:** ElevenLabs `pt` voices with African accents (e.g. Mateus Teca, Elvio, Claudia; none Cape Verdean) [V S9b] with the respelling dictionary; expect a Portuguese accent and wrong vowels [I]; for pronunciation references only if natives rate ≥ 4/5. 3. **No MMS-TTS `kea`** to fall back on [V S4]. 4. **Native recordings** for the first 500 words and all A1 example lines, from the same actors, so learners hear real voices first | No voice today | [V absence; I plan] |
| **Omnilingual / MMS ids** | Omnilingual `kea_Latn` (111.3 h, CER 3.6) [V S1]; MMS-1b-all adapter `kea` (`adapter.kea.safetensors`, `vocabs/kea.txt`) [V S3]; no MMS-TTS [V S4]; FLEURS `kea_cv` [V S6]; NLLB/FLORES `kea_Latn` [V S12c, S12d]; ISO 639-3 `kea`, Glottolog `kabu1256` [V S13] | — | [V] |
| **Pronunciation feedback** | Forced alignment with Omnilingual CTC (or MMS `kea` pre-commercially) on the accented ALUPEC form. Score what alignment sees: vowel identity (open and closed *e*/*o*, reduced *a*), nasal vowels, *tx/dj* against *x/j*, syllabic *N*, stress placement. **No tone to score** [V S13 F120]. São Vicente vowel deletion and Portuguese-like realisations are **shown, never errors**. Score against a set of accepted realisations (Santiago, São Vicente) (`docs/curriculum/kea.md`, pronunciation notes). Closer to French-card quality than Naija's; still less exact than French until native-rated data exist | Not built | *(judgement)* |
| **Other vendors** | Azure and Google: no Kriolu speech found [V-doc `african-languages.md`]; Portuguese (`pt-PT`, `pt-BR`) everywhere, useful only for Portuguese spans [I]; Whisper zero-shot 33.02 CER on FLEURS [V S5] | — | mixed |

**The decisive test (build steps 3–4):** 40–60 real clips (comedy, vox pop, interview, radio talk,
vlog, lyrics excluded; about 30 minutes; at least a third São Vicente and diaspora speech) transcribed
by Cape Verdean transcribers in ALUPEC, plus the FLEURS test split (864 utterances) as the read
control [V S6]. Score Omnilingual 300M/1B/7B, BuzzASR Whisper, MMS `kea`, Scribe `kea` and Scribe
`por`, after normalising both sides. Expectation [I]: Omnilingual best on Santiago speech, worse on
São Vicente and fast comedy; Portuguese recognisers useful only for acrolectal spans; an own fine-tune
on FLEURS (CC BY) plus ~20 h of corrected clip captions closing the rest. **Licences:** Omnilingual
Apache-2.0 and BuzzASR MIT are commercially usable [V S1, S5]; MMS is CC-BY-NC [V S3].

---

## 5. LLM quality tier and translation

**Quick assessment (reasoning, not measured)** [I]:
- **In favour:** Portuguese-lexified, so a frontier model's Portuguese carries the vocabulary;
  ALUPEC text exists on the web (about 0.8M usable words in FineWeb-2 [M S14]); APiCS and Lang's
  grammar are in the training data of most models [I].
- **Against:**
  - **"Portuguese in disguise" drift:** Portuguese syntax with Kriolu words swapped in (conjugated
    verbs, *o/a* articles, *não*, *que*), the most likely failure;
  - **variety mixing:** Santiago and São Vicente markers in one text (*sa ta* with *tá*, *bu* with
    *bosê*), and Guinea-Bissau Kriol forms;
  - **spelling inconsistency** across ALUPEC, accented ALUPEC and Portuguese-style;
  - **thin training text:** far less than Haitian Creole; heavy Bible and jw.org share [M S14];
  - **cultural flattening:** "sodade" and morna clichés, beach-tourism framing.
- **Measure, do not guess:** FLORES+ and Belebele include `kea_Latn` [V S12d], so Okiri can score the
  candidate LLMs on en↔kea translation and Kriolu reading comprehension in a day, before content
  generation starts (build step 5).
- **Tier:** **2 (frontier writer), run with tier-3 review discipline but no beta label** (the owner
  removed it): native-written few-shot examples per register; a **Kriolu style sheet** in every prompt
  (variety, ALUPEC key, markers that must appear, banned Portuguese forms); a **grammar-presence check**
  (Kriolu text over N words with no *ta/ka/ki/ma/nha/bu/kel* and with conjugated Portuguese verbs is
  flagged as Portuguese in disguise) *(judgement)*; a variety check (São Vicente markers in Santiago
  text); a second-model-family cross-check; every shared item reviewed by a native in the first months.
- **Translation:** Google Cloud Translation and Google Translate lack Kriolu [V S12, S12b]. NLLB-200
  covers `kea_Latn` [V S12c] but is CC-BY-NC [I]: a pre-commercial cross-check only. Glosses and round
  trips use the LLM (second family). machinetranslate.org lists ModernMT and Niutrans as covering the
  language [I, search snippet].

---

## 6. Cultural sensitivity and community partners

**Framing rules** [I unless stated]:
- **A language, not broken Portuguese.** Kriolu is the first language of virtually every Cape Verdean
  [V S10] and has its own grammar [V S13], literature (Eugénio Tavares, Sérgio Frusoni, Kaká Barboza,
  Manuel Veiga) [V S10 for the first two] and music. Copy never calls it a dialect, "bad Portuguese" or
  slang.
- **The language question is political.** Officialisation and ALUPEC are debated; support for official
  status fell between 2022 and 2024 [V S15]. Okiri neither campaigns nor mocks either side.
- **Islands are equal.** *Badiu* (Santiago) and *Sampadjudu* (other islands) are identities with a
  history of rivalry [I]; Okiri teaches Santiago for practical reasons and says so, accepts every
  island's forms, and never jokes at one island's expense. *Badiu* is said to derive from Portuguese
  *vadio* "vagrant" [I, verify]; use the word only as speakers use it, with pride.
- **History with care.** Slavery and the slave trade (Cidade Velha), the famines of the 1940s,
  emigration and *sodadi*, colonialism and the independence struggle (Amílcar Cabral, PAIGC) are
  central and painful [I]. Story cards are factual, two-sourced, never jokey.
- **Not Guinea-Bissau Kriol** and not Portuguese: related but distinct; never mislabel clips.
- **Diaspora identities.** Cape Verdean Americans have a complex history of racial classification in
  New England [I]; heritage learners range from fluent to "I only understand my grandmother". Kiri
  treats every form as family speech, never wrong for São Vicente, Fogo or Portuguese-leaning forms.
- **Music rights and respect.** Cesária Évora and the morna canon are national treasures (morna is on
  UNESCO's intangible heritage list [I]); use licensed clips and credit performers and composers.
- **Religion:** mostly Catholic [I]; religious content is respectful and optional.
- **Tourism framing:** avoid "paradise island" clichés; Cape Verde is a country with a capital,
  universities and a political life.

**Partners worth approaching** [I unless stated]:
1. **Universidade de Cabo Verde (Uni-CV)** and the **Instituto do Património Cultural** (IPC,
   https://www.ipc.cv, reachable [V S20]): ALUPEC experts, reviewers, a research partnership.
2. **Jürgen Lang** (Erlangen; dictionary and grammar), **Marlyse Baptista** (Brava, syntax), **Dominika
   Swolkien** (São Vicente) [V S13 as APiCS contributors]: map review, especially judgement calls 5, 6 and 11.
3. **Manuel Da Luz Gonçalves and Djofa Tavares** (Boston; a 40,000-word Kriolu–English dictionary,
   *Tiagu Y Vovo*) [V S19]: heritage-learner review and kids' content.
4. **Learn Kabuverdianu, Rota Kriolu, Learn Kriolu with Carla, Kriolish** [V S18]: native review,
   creator partnerships, A1 content.
5. **RTC (TCV/RCV), Rádio Kriola, A Nação, Santiago Magazine** [V S20 reachable]: radio audio for
   transcription; Kriolu columns for the News feed; a co-branded "News in Kriolu" series.
6. **Musicians and labels** (Dino d'Santiago, Mayra Andrade, Elida Almeida, Ferro Gaita, Flor de
   Esperança) [V S18]: licensed clips for `social-song`, lyrics checked by the artists.
7. **Comedy creators** (TIKAI CV, CVTEP) [M S18]: licensed clips.
8. **Diaspora institutions:** Boston Public Schools' Cape Verdean bilingual programmes, Bridgewater State
   and UMass Boston Cape Verdean studies, Rhode Island College's Cape Verdean collection, the Brown Arts
   Institute "Kriolu Voices" project [V search result S21] [others I]; Cape Verdean associations in
   Lisbon, Rotterdam and Paris [I].
9. **Voice actors** in Praia and Boston, paid, with written consent for TTS training (§4).
10. **Mozilla Common Voice:** propose a `kea` locale with the community; Okiri's sentence lists could
    seed it [I].

---

## 7. Risks, and what "full launch level" needs that does not exist yet

| # | Gap or risk | Why it matters | Mitigation | Tag |
|---|---|---|---|---|
| 1 | **No Kriolu voice anywhere** | Every audio feature needs one; no vendor, no MMS-TTS [V S4, S9] | Record and train an own voice now; native recordings for A1 lines | [V] |
| 2 | **No real-speech ASR numbers** | CER 3.6 is on Meta's test set; FLEURS is read speech | Test set and bake-off (§4) | [I] |
| 3 | **Spelling normalisation** | Grader, captions, frequency list and TTS all depend on it; writers vary widely [M S14] | Build first, Uni-CV/IPC review | [M] |
| 4 | **No spoken frequency list** | Only web and read text today [M] | Clip-pool corpus pass (§2) | [M] |
| 5 | **News in Kriolu is thin** | The News feed and `social-news` assume target-language outlets | Retell from Portuguese outlets; Kriolu columns at B2+; a partner series | [V/I] |
| 6 | **Kids, vlog and podcast content is thin** | The A1 feed needs slow, clear material [V S18] | Commission stories with partners; Okiri-made A1 clips | [V] |
| 7 | **Kiri live calls** | Agents reject `kea` [V S23] | Own chunked loop, shared with ht, ln, jam, pcm | [V] |
| 8 | **LLM "Portuguese in disguise"** | Destroys trust with natives and heritage learners | Style sheet, grammar-presence check, FLORES/Belebele benchmark, native review | [I] |
| 9 | **Portuguese spans hard to separate** | Shared vocabulary confuses span detection | Function-word signals; two recognisers; native-rated test set | [I] |
| 10 | **Variety politics** | Santiago choice may irritate northern and diaspora users | Accept every variety; São Vicente recognition from B1; consider a São Vicente display mode | *(judgement)* |
| 11 | **Music rights** | The best marketing material is the most protected | Licensed partnerships; rights tier | [I] |
| 12 | **Native reviewers** | Few people write ALUPEC fluently [I] | Paid reviewers from Uni-CV, diaspora teachers, creators | *(judgement)* |
| 13 | **Pronunciation feedback less exact** | No native-rated scoring data | Set-of-realisations scoring; accepted by the owner | *(judgement)* |
| 14 | **Data licences** | MMS and NLLB are NC; mined pair sets unclear | Commercial path on Omnilingual, BuzzASR (MIT), FLEURS (CC BY), own data | [V] |

---

## 8. Build checklist, in order

Effort is engineering days for one person unless stated; all [I] estimates. Steps marked **(shared)**
reuse the creole work of `docs/languages/jam.md` and `docs/languages/pcm.md` §8.

| # | Step | Depends on | Effort |
|---|---|---|---|
| 1 | Register `kea` in the language configs (device and server), `recognisers.kea = "chunked"`, display name "Cape Verdean Creole (Kriolu)" | — | 0.5 d (lead / backend owner) |
| 2 | **Voice actor recording brief and casting** (Santiago, one female and one male; consent for TTS training) — **start week 1, critical path** | §6 partners | 2 d + 2–3 weeks calendar |
| 3 | **Spelling normalisation table** (accented ALUPEC ↔ plain ↔ Portuguese-style ↔ chat) and the normaliser **(shared code)** | — | 4–6 d + native review |
| 4 | **v0 frequency list** from filtered FineWeb-2 + FLEURS, server-side | 3 | 1 d |
| 5 | **LLM benchmark** on FLORES+ `kea_Latn` and Belebele `kea_Latn`; pick writer and checker models; write the Kriolu style sheet | — | 2 d |
| 6 | **Real-speech test set:** 40–60 clips, about 30 min, a third São Vicente and diaspora, transcribed in ALUPEC; FLEURS test as the read control | 3 | 3 d + transcription |
| 7 | **ASR bake-off:** Omnilingual 300M/1B/7B, BuzzASR Whisper, MMS `kea`, Scribe `kea`, Scribe `por`, merged route **(shared harness)** | 6 | 2 d |
| 8 | **Speech worker:** Omnilingual `kea` in the chunked and caption pipelines, Portuguese-span merge, normaliser, confidence flags **(shared)** | 7 | 3–5 d |
| 9 | **TTS:** train the own voice (VITS or fine-tune) and an ElevenLabs PVC with the respelling dictionary; native ratings; pick one | 2, 3 | 1–2 weeks after recordings |
| 10 | **Feed sourcing:** channel allowlist (§3) with Kriolu-share sampling, query bank (funaná, batuku, morna, comédia, entrevista), Portuguese-source News route | 8 | 5 d |
| 11 | **Spoken corpus pass and re-ranked list:** 20 h, genre columns, `pt`/`en`/`sv` tags | 8, 10 | 1–2 weeks |
| 12 | **Concept content:** A1–A2 through the generation pipeline with the style sheet and grammar-presence check, native review of every item; then B1–B2 | 3, 4, 5 | 1–2 weeks per two levels |
| 13 | **Kiri and scenes:** Kriolu prompt and style sheet, polite-address rules, chunked call loop, heritage tone | 8, 9 | 5 d |
| 14 | **Own ASR fine-tune** on FLEURS + corrected captions, if step 7 shows Omnilingual below the floor | 7, 11 | 1–2 weeks |
| 15 | **Pronunciation card:** alignment on accented ALUPEC, set-of-realisations scoring, stress check | 8 | 1 week |
| 16 | **Heritage placement check** | 12 | 3–5 d |
| 17 | **A1 and kids' content commissioning** with partners (§3.1 gaps) | §6 | ongoing |
| 18 | **Community:** Uni-CV, IPC, APiCS authors, Boston dictionary authors, RTC, creators; reviewer pool | — (start week 1) | ongoing |
| 19 | **Marketing:** per-language account, own voice, first ideas (funaná and batuku `social-song`, comedy `social-understand`, "Portuguese vs Kriolu" `social-phrase`), licensed clips | 9, 18 | ongoing |

**Critical path** *(judgement)*: the **voice** (2 → 9, about 4 weeks with casting and recording) runs in
parallel with **3 → 6 → 7 → 8** (about 3 weeks with transcription). Text features (reading, Kiri chat)
can start after steps 3 and 5; listening features after step 8; voice features after step 9's ratings.

---

## 9. Sources

All read or fetched on 8 December 2026 unless tagged otherwise.

| Key | Source |
|---|---|
| S1 | Omnilingual ASR README (Apache-2.0) https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/README.md ; language ids (contains `kea_Latn`) https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/src/omnilingual_asr/models/wav2vec2_llama/lang_ids.py ; per-language results (`kea_Latn,111.3,3.6`) https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/per_language_results_table_7B_llm_asr.csv |
| S2 | Omnilingual ASR corpus card tags (no `kea`) https://huggingface.co/api/datasets/facebook/omnilingual-asr-corpus |
| S3 | MMS-1b-all file list (`adapter.kea.bin`, `adapter.kea.safetensors`, `vocabs/kea.txt`; cc-by-nc-4.0) https://huggingface.co/api/models/facebook/mms-1b-all ; vocabulary https://huggingface.co/facebook/mms-1b-all/resolve/main/vocabs/kea.txt |
| S4 | MMS-TTS Kabuverdianu: https://huggingface.co/api/models/facebook/mms-tts-kea returns no model (HTTP 401, as for any missing repository) |
| S5 | BuzzASR Kabuverdianu (Whisper-large-v3 fine-tune, MIT; FLEURS CER 5.03, WER 17.72; zero-shot CER 33.02) https://huggingface.co/BuzzASR/kabuverdianu ; paper arXiv:2609.09554 (not read) |
| S6 | FLEURS `kea_cv` folder and transcripts https://huggingface.co/datasets/google/fleurs/tree/main/data/kea_cv ; [M] train/dev/test `.tsv` counted (2,715 / 366 / 864 rows; 1,931 unique sentences; 41,970 words; 8,105 types) |
| S7 | Common Voice languages API (no `kea`) https://commonvoice.mozilla.org/api/v1/languages ; stats https://commonvoice.mozilla.org/api/v1/stats/languages |
| S7b | https://kea.wikipedia.org/ did not resolve (no Kriolu Wikipedia) |
| S8 | ElevenLabs speech-to-text languages (Kabuverdianu listed, in no accuracy bucket; Portuguese Excellent) https://elevenlabs.io/docs/capabilities/speech-to-text |
| S9 | ElevenLabs models and languages (no Kabuverdianu in v4, v3, Multilingual v2, Flash v2.5) https://elevenlabs.io/docs/models |
| S9b | ElevenLabs voice library through the ElevenLabs connector: searches "cape verde", "cabo verde", "kriolu" (no relevant voice); `languages: pt` + "african" / "angola" (pt-african voices: Mateus Teca, Thall Paulo, Elvio, Tchize-Angolan, O Angolano, Marcos, Claudia and others). Read only, no credits |
| S10 | Wikipedia, "Cape Verdean Creole" (871,000 speakers, 2017; ALUPEC Decree-Laws 67/98 and 8/2009; varieties; writers; Bible translation; no standard) https://en.wikipedia.org/wiki/Cape_Verdean_Creole [secondary] |
| S11 | `language-opportunity-research.md` §4 (US speakers 27,450; YouTube medians) [V-doc] |
| S12 | Google Cloud Translation supported languages (no Kabuverdianu; page parsed, Haitian present) https://docs.cloud.google.com/translate/docs/languages |
| S12b | Google Translate, 110 new languages (27 June 2024; Jamaican Patois listed, Cape Verdean Creole not) https://support.google.com/translate/answer/15139004?hl=en |
| S12c | NLLB-200 language codes (contains `kea_Latn`) https://huggingface.co/facebook/nllb-200-distilled-600M/resolve/main/special_tokens_map.json |
| S12d | FLORES+ dev split (`kea_Latn.jsonl`) https://huggingface.co/datasets/openlanguagedata/flores_plus ; Belebele (`kea_Latn.jsonl`) https://huggingface.co/datasets/facebook/belebele |
| S13 | APiCS Online via CLDF https://github.com/cldf-datasets/apics : language 30 (Lang 2013, Santiago), 32 (Swolkien 2013, São Vicente), 31 (Baptista 2013, Brava); languages, values, examples and sources files read today; https://apics-online.info/contributions/30 |
| S14 | FineWeb-2 `kea_Latn` train parquet (ODC-By 1.0) https://huggingface.co/datasets/HuggingFaceFW/fineweb-2/tree/main/data/kea_Latn [M: 2,880 docs, 2,088,276 words; domains; filtered 1,853 docs, 802,740 words; samples from santiagomagazine.cv, anacao.cv, forcv.com, deltacultura.org, dexamsabi.com, kriolita.com, kauverdianu.blogspot.com read] |
| S15 | Afrobarometer, 26 February 2025 (support for official status 64% in 2022, 56% in 2024; 69% for Portuguese and Kriolu in primary school) https://www.afrobarometer.org/articles/a-oficializacao-do-crioulo-continua-a-nao-ser-um-tema-consensual-entre-os-cabo-verdianos/ ; Público, 9 November 2024 (President's hope for officialisation in 2025) https://www.publico.pt/2024/11/09/culturaipsilon/noticia/presidente-caboverdiano-espera-oficializacao-crioulo-lingua-50-anos-independencia-2111218 [search summary only] |
| S16 | Hugging Face dataset search "kabuverdianu" (sentence-pair, sentiment and emotion sets by michsethowusu; `shunyalabs/kabuverdianu-speech-dataset`, a FLEURS repackage with the same split sizes) https://huggingface.co/api/datasets?search=kabuverdianu |
| S18 | YouTube channel and video search result pages (https://www.youtube.com/results?search_query=…), parsed for handles, subscriber counts and view counts; channel pages fetched by handle (HTTP 200) |
| S19 | Dorchester Reporter, "They want their dictionaries to spread the word about Cape Verdean Kriolu" (28 August 2025) https://www.dotnews.com/?p=71001 |
| S20 | Site reachability today (HTTP 200): rtc.cv, anacao.cv, santiagomagazine.cv, expressodasilhas.cv, inforpress.cv, balai.cv, forcv.com, deltacultura.org, dexamsabi.com, ipc.cv; crioulafm.cv and noticiasdonorte.publ.cv refused the probe (406) |
| S21 | Web search summaries (not primary): Cape Verdean radio stations (Rádio Kriola, Crioula FM); Brockton FM in the Massachusetts multicultural media list; Afropop "Kriolu in New England"; Brown Arts Institute "Kriolu Voices" |
| S23 | Okiri `backend/supabase/functions/_shared/config.ts`, `speak.routing` (read only: no `kea` recogniser; `kea` not in `agentLanguages`) |
| V-doc | `docs/language-opportunity-research.md` §3–§4; `docs/african-languages.md` (MMS WER 16.6%, CER 4.5; no TTS); `docs/launch-languages.md` §2; `docs/lingala-frequency.md`; `docs/languages/pcm.md`, `docs/languages/jam.md` |
