# Content by language: the plan

**Status:** plan for owner review, 8 December 2026. Documents and seed files only; nothing is
built. This synthesises the five per-language surveys in this folder (`romance.md`,
`germanic-nordic.md`, `slavic-greek-turkish.md`, `asian.md`, `african-creole.md`) with
`../beyond-youtube.md`, `../open-archives.md`, `../podcasts-radio.md`, `../tiktok-embed.md`,
`../../read-and-library-spec.md` §6, `../../okiri-kids-spec.md` §4 and the 8 December "Decided"
sections of `../../redesign-pass3-notes.md` (vet the content, not the sources; Rhymes & tales;
Read and library; Okiri Kids; each language's own culture first).

**Machine-readable seeds:** `backend/seed/content_seeds/` (`channels.json`, `news.json`,
`texts.json` and a README on how ingest code must treat them). Seeds are candidates: every
item is still checked.

**Evidence:** counts and licences are copied from the surveys with their tags. [V] means read
on 8 December 2026; [I] means inferred. Judgements added in this synthesis are marked
*(synthesis)*. This is not legal advice.

**Scope:** the 44 launch languages, using the codes in `docs/curriculum/` (French is `fr`).
The round-4 and round-4b candidates (`yo`, `ti`, `om`, `ff`, `kg`) were not surveyed. Of
these, only VOA (`ti`, `om`) and SBS appear in the source docs.

---

## 1. The 44 languages on one screen

Key:
- **Text**: the strongest open text source.
- **Audio**: open audio.
- **Video**: the best embed seeds.
- **News**: news seeds (CC BY marked).
- **Kids**: what can feed Okiri Kids.
- P&C: Pepper&Carrot coverage. ASb: African Storybook (CC BY books only). SW: StoryWeaver.
  GS: Global Storybooks.
- "—": nothing usable was found.

| Code | Text | Audio | Comics | Folk tales / rhymes | Video seeds | News seeds | Kids | Biggest gap | Workaround |
|---|---|---|---|---|---|---|---|---|---|
| fr | Gutenberg 4,252; WS 729k pp | LibriVox 324 (2,450 h) | P&C 100%; pre-1930 BD (Christophe) | Perrault, La Fontaine, comptines | INA, C'est pas sorcier | GV (CC BY); FR outlets | Titounis, T'choupi; Vikidia 46k | Modern BD, kids' news closed | PD BD canon, Grise Bouille, own Rhymes & tales |
| es | WS 90k; Gutenberg 914 | LibriVox 595 | P&C 100% | Bécquer, Calleja, *Los pollitos* | RTVE, telenovelas, Easy Spanish | SINC + GV (CC BY); EFE… | Pocoyó, CantaJuego, Clan | Comics | P&C, commissioned strips |
| pt-BR | WS 40k; Lobato ≤1930 | LibriVox 112 (mostly PT-PT) | P&C 100%; *Nhô Quim* | Cordel, Saci, cantigas | Porta dos Fundos, TV Cultura | g1, Folha; Pública (ND) | Turma da Mônica, Galinha Pintadinha | Brazilian audio | TTS read-along; EBC outreach |
| it | WS 227k; Gutenberg 1,113 | LibriVox 93 | P&C 97% | *Pinocchio* (PD plates), Capuana | Geopop, Rai, Casa Surace | ANSA, Il Post; GV | Antoniano, La Pimpa | Easy news; Rodari closed | Own levelled news; *Pinocchio* flagship |
| ca | Viquitexts 10.5k | LibriVox 12 | P&C 100% | Alcover rondalles, Tió | 3Cat (ca.md) | À Punt; GV | Les Tres Bessones | Easy Catalan text | Levelled rondalles; Sant Jordi |
| gl | WS 712 | — | — (sponsor a P&C translation) | *Cantares gallegos* | TVG (gl.md) | G24, Nós, Praza | Xabarín | Thinnest Romance | Rosalía cards; ILG oral archive |
| ro | WS 16k | LibriVox 3 | P&C 97% | Creangă, Ispirescu, *Miorița* | TVR, Pro TV (ro.md) | TVR, Digi24; GV | Zurli, HeyKids | Audio | TTS; eteatru.ro outreach |
| de | Gutenberg 2,483; DTA; WS | LibriVox 878 | *Max und Moritz* | Grimm, Kinderlieder | tagesschau, Easy German | tagesschau, DLF | Die Maus, KiKA | Easy news with audio | CC explainers; DLF/DW outreach |
| nl | DBNL-PD 7,447 | LibriVox 214 | P&C 100% | Sinterklaas songs | Easy Dutch, Jeugdjournaal | NOS, VRT | nijntje, Studio 100 | Pronunciation audio | DBNL youth rewrites + TTS |
| en | Standard Ebooks ~1,550 (CC0) | LibriVox 19,702; VOA LE | *Little Nemo*; P&C | Mother Goose, Aesop | VOA / BBC Learning English | GV; AP, Reuters | Sesame, Bluey; storybooks | Level (native is B2+) | VOA LE, levelled news |
| sv | WS 33k; Gutenberg 257 | LibriVox 14 | P&C 59% | Beskow (PD art), Lucia songs | SVT, 8 Sidor, Lätt Svenska | SVT, DN | SVT Barn | Audio; portals unlicensed | TTS; MTM/SR outreach |
| nb | WS 15k (Dano-Norwegian) | LibriVox 1 | P&C 90% | Asbjørnsen & Moe + Kittelsen | NRK, Ny i Norge | NRK, VG | NRK Super | Thinnest Germanic | Okiri Bokmål versions of PD originals |
| da | Kalliope 43k poems; ADL 156 | LibriVox 11 | P&C 97% | Andersen first editions | DR, Ultra Nyt | DR, Politiken | Ramasjang | Pronunciation audio (147) | TTS + native review |
| fi | Gutenberg 3,702 | LibriVox 17 | P&C 97% | Kalevala, Kanteletar | Yle, Finnished | Yle, HS | Moomin (EN audio) | Spoken Finnish, kids video | Yle outreach; creators |
| af | Gutenberg 17; Book Dash | — | — | Volksliedjies, Langenhoven | SABC Nuus, kykNET | Maroela, Netwerk24 | Juffrou Linky | Audio, easy news, comics | Book Dash + ASb; rewrites |
| hu | Gutenberg 655; WS 22k | LibriVox 2 | P&C 87% | Benedek Elek, Petőfi, Arany | Filmintézet, Easy Hungarian | Telex…hirado (balanced) | Kecskemetfilm | Easy news; MEK is NC | Levelled news |
| pl | Wolne Lektury 7,693 | WL 1,703 audiobooks (synced) | P&C 97% | Krasicki, Tuwim (PD 2024) | Easy Polish, TVN24 | PAP, TVN24 (GV dormant) | Reksio, TVP ABC | Brzechwa until 2037 | Tuwim, Gałczyński, Konopnicka |
| cs | WS 63k | — (LibriVox 1) | P&C 85% | Erben, the Čapeks | ČT, Easy Czech | ČT24, iROZHLAS | Déčko, Krtek | No open audio | Own recordings; ČRo outreach |
| sk | WS 501 | — | P&C 62% | Dobšinský | STVR, Markíza, JOJ | STVR, TASR | — (two on hold) | Thinnest of all European | Dobšinský retellings; Zlatý fond |
| hr | WS 9.7k | LibriVox 1 | P&C 100% | *Priče iz davnine* | HRT, Škola na Trećem | HRT; GV hr (live) | JUHUHU | Audio, sentences | Own recordings |
| ru | WS 637k | LibriVox 85; VOA (PD) | P&C 90% | Krylov, Afanasyev, *Azbuka* | Easy Russian, ПостНаука | BBC Russian, Meduza; GV (daily) | Soyuzmultfilm (embed only) | Kids' poets copyrighted | Pushkin, Krylov, потешки |
| el | WS 13k | LibriVox 36 | P&C 69% | Aesop, Delta, myths | ERT `@ert`, Easy Greek | ERTNews, Kathimerini | GS Greece | No CC news, no kids channel | Myth series; ERT outreach |
| tr | WS 20k | — | P&C 21% | Nasreddin Hoca, Keloğlan | Easy Turkish, dizi | TRT Haber…BBC Türkçe (balanced) | TRT Çocuk, Kral Şakir | No audiobooks, no CC news | Nasreddin series; VOA archive |
| ja | Aozora: 3,998 strict | LibriVox 38 | *Black Jack ni Yoroshiku*; voice comics | Kusuyama tales, 唱歌, Enchō | Anime windows, voice comics | Kyodo, Jiji (NHK link-only) | BabyBus, Super Simple | Manga/anime tap-to-learn; easy news | Embeds; NHK and publisher outreach |
| ko | 공유마당 ~160k (API) | VOA Korea | P&C 85% (webtoons closed) | Pansori tales, 아리랑 | KBS/MBC/tvN drama | Yonhap; korea.kr (KOGL 1) | Pinkfong, Pororo | Webtoons, easy news | Okiri-drawn strips |
| zh | WS 5.4M; Gutenberg 443 | LibriVox 28; VOA | P&C 100% | Chengyu, Tang poems | C-drama platform channels | Zaobao, wires (review) | BabyBus, Boonie Bears | Creators on Bilibili/Douyin | Platform channels; SBS |
| hi | SW 5,164 | LibriVox 2 | P&C 5% | Panchatantra, Kabir | Rajshri, Goldmines (films) | BBC/DW Hindi, Bhaskar | Chhota Bheem | Comics; post-1930 classics | Okiri-drawn Panchatantra |
| ar | Hindawi 1,745 (PD/CC BY) | LibriVox 5 | P&C 21% | Kalila wa Dimna, Juha, Shawqi | AJ Learning Arabic, Thmanyah | BBC/DW Arabic (balanced) | Iftah Ya Simsim | Written dialect | Dialect via video and Talk |
| id | SW 6,819 | VOA Indonesia (archive) | P&C 97% | Cerita rakyat, lagu daerah | Kok Bisa? | Antara, Kompas; GV | Nussa, Riko | Adult PD literature | Harder storybook versions |
| ms | SW 154; hikayat | — | P&C 5% | Pantun, Sang Kancil | EJEN ALI | Astro Awani, Bernama | Upin & Ipin | Open text, any feed | Daily pantun; DBP outreach |
| vi | SW 355; WS | VOA (archive) | P&C 97% | *Truyện Kiều*, ca dao, Tấm Cám | VTV24, Vietcetera | VnExpress, Tuổi Trẻ | POPS Kids | Modern prose fails 1930 | Verse series |
| tl | Gutenberg 60 | LibriVox 5 | P&C 79% | *Florante*, alamat, Lola Basyang | ABS-CBN, GMA | GMA, ABS-CBN News; GV | Adarna House | Old spelling | Modern-spelling versions |
| ceb | Gutenberg 3 | — | — | Si Pilemon, alamat | Bisaya comedy creators | Superbalita | Puddy Rock! | Almost no open text | Superbalita rewrites; creators |
| sw | ASb 456; SW 260 | GS 40/40 audio; VOA 9,182 | — | Steere 1870, methali | BBC/DW/VOA, Bongo Flava | BBC, DW, Taifa Leo; GV | Akili and Me (NC-ND) | Easy news | Levelled rewrites |
| ln | ASb 26 | — | — | No PD text: record tellers | Fally Ipupa, theatre, RTNC | Retell French Congolese news | Near zero | Written Lingala, kids | Commission GS 40 + audio |
| ht | GS Haiti 29 | VOA Kreyòl 16,640 (PD) | — | Bigelow, Sylvain 1901 | `@voakreyol`, kompa | Le Nouvelliste (FR) retold | Tiny | Storybook audio; Bouki text | Record audio; commission tellings |
| jam | GS Jamaica 29 | — | — | Jekyll 1907 Anansi, McKay | JAMMIWOOD, comedy | Gleaner (EN) retold | — | Audio, written Patwa | Record the 40 stories |
| pcm | ASb 17 + GS 7 | — | — | Dayrell/Barker retold | Nollywood, skits | BBC Pidgin | — | Text, kids | Translate 33 GS stories |
| so | ASb 71; GS 40 | GS 40/40 audio; VOA 4,321 | — | Schleicher 1900; tellers | VOA/BBC Somali | BBC, VOA | Somali Kids | Folk text | Record tellers |
| tw | ASb 109 | — | — | Rattray 1916 / 1930 | Kumawood, `@Scriptlessness` | Akan Kaseɛbɔ, Adom | — | Storybook audio | Record A1 audio |
| kea | ASb 5 + SW 4 | — | — | Parsons 1923 (Ti Lobo) | RTC, morna/funaná | RTC (PT) retold | — | Written Kriolu, kids | Commission GS 40; music |
| ha | ASb ~135; SW 40 | VOA Hausa 7,302 | — | Rattray 1913, Fletcher 1908 | BBC/VOA Hausa, Kannywood | BBC Hausa | ha.md list | Comedy, learner video | Tatsuniya series |
| am | ASb 283; SW 110 | GS 39 audio; VOA 12,235 | — | Teret recorded from tellers | BBC Amharic, drama | BBC, EBC, DW (balanced) | Ye Ethiopia Lijoch | No PD folk text | Record tellers |
| zu | ASb 292; Book Dash | GS 5 audio | — | Callaway 1868 | SABC Izindaba | Isolezwe, Ilanga | zu.md list | Storybook audio | Record A1 audio |

### 1.1 What the table says

1. **Every language has a written backbone, but of three different kinds.**
   - National PD corpora carry the big European and Asian languages: Wikisource, Gutenberg,
     Aozora, DBNL, Kalliope, Hindawi, 공유마당.
   - Open storybooks carry the African, Creole and Southeast Asian languages: African
     Storybook, StoryWeaver and Global Storybooks.
   - Traditional folk forms, which Okiri retells and records itself, fill the rest: fables,
     pantun, chengyu, anansesɛm, Nasreddin Hoca, rondalles.
2. **The Rhymes & tales supply is larger than expected.**
   - Pre-1930 public-domain folk collections exist for `sw`, `zu`, `ha`, `tw`, `jam`, `kea`,
     `so`, `ht` and `pcm` (the last as an English source, retold in Pidgin).
   - Only `ln` and `am` have no PD text and need recorded tellings.
3. **Open audio clusters in a few places:**
   - LibriVox in Western Europe;
   - Wolne Lektury in Polish;
   - Global Storybooks in `sw`, `so` and `am`;
   - the frozen VOA archives in `sw`, `ht`, `so`, `ha`, `am`, `id`, `vi` and `en`.

   Everywhere else, audio is Okiri's TTS or Okiri's own recordings.
4. **Video is embed-only everywhere.** The main feed draws on any channel, checked video by
   video. Kids video is a separate allowlist and arrives in Kids v2 at the earliest.
5. **The thinnest languages** are `gl`, `sk`, `ceb`, `ln`, `kea`, `jam`, `pcm` and `af`. They
   need commissioned or recorded content, not more searching.

---

## 2. Shared ingestion pipelines, ranked by learners served per engineering day

Ranking: languages covered, weighted by the size of each language's learner base, divided by
engineering days *(synthesis; learner weights are judgement, not measured)*. Effort figures
come from the Read spec (RD-x sizes), `beyond-youtube.md` and the surveys. Each figure is a
rough [I].

| Rank | Pipeline | Languages | Effort | Depends on | Main risks |
|---|---|---|---|---|---|
| 1 | **Official-channel seed import** (`channels.json`). See 2.1. | all 44; 410 seeds, 123 Kids candidates | 1–2 d | The "vet the content" build (after wave 5); existing per-video checks. Kids rows: K0 owner approval, K7 Show time | Unverified handles (164 rows); MFK routing; Kids rows leaking into main |
| 2 | **News seed list for the auto-vetted agent** (`news.json`). See 2.2. | all 44; 342 outlets | 1 d load + 3–5 d licence tier | The wave 5 news package; the vet-the-content decision | Wrong domains (most are not survey-verified); balance; NHK |
| 3 | **One PD text ingest with licence-tier enforcement.** See 2.3. | about 35 with a real shelf | RD-1 (M) + RD-2 (L) ≈ 10–15 d, plus 0.5–1.5 d per adapter | RD-0; RD-3 for levels; wave 6 for non-Latin rewrite (Aozora behind a flag) | Rate limits (429s); modern editions; translators; storefront blocks; period prejudice |
| 4 | **One storybook ingest.** See 2.4. | about 30, incl. all 11 African and Creole languages | RD-13 (M), 6–9 d | RD-1; RD-9 page view; K1 (shared). Exports from Saide and Pratham ask first | NC per item; no ASb export; images under separate licences; tone too young for adults |
| 5 | **LibriVox and Wolne Lektury audio alignment.** See 2.5. | about 16 with 10+ books: en de es fr nl pt-BR it ru ja el pl zh fi sv ca da | RD-8 (L), 8–12 d | RD-7 reader; speech worker `/v1/align`; R2 | Non-native readers; skipped or added text; mostly PT-PT LibriVox for pt-BR |
| 6 | **Rhymes & tales source backlog.** See 2.6. | all 44 | about 1 d of tooling, then content hours | K1 (first 30 rhymes per language); `social-rhyme` | OCR of old orthography; violent or offensive originals; tune copyright |
| 7 | **Comic card.** See 2.7. | P&C covers about 30; PD strips in fr, de, en, pt-BR, ja | RD-9 (L) | RD-1; media worker; Pepper&Carrot reply | "AI derivation prohibited"; period caricatures |

Already planned elsewhere, not repeated: the VOA archive pilot and the media worker
(`../open-archives.md` §5), podcast licences with SBS first (`../podcasts-radio.md` §6), the
creators programme (`../tiktok-embed.md` §5) and the German CC explainers
(`../beyond-youtube.md` §1.5).

### 2.1 Official-channel seed import (rank 1)

Load the seed rows as discovery candidates, resolve the `null` handles through the Data API
and poll the channels. Every video still passes the per-video checks.
- Made-for-kids channels go to the Kids candidate list only.
- `excluded` rows never load (`backend/seed/content_seeds/README.md`).

### 2.2 News seed list for the auto-vetted agent (rank 2)

Pre-warm the agent's search terms and domain-verdict cache with these hints; the agent still
vets every domain. Also add the news licence tier proposed in `../beyond-youtube.md` §4.3
(`cc_by`, `cc_by_sa`, `facts_only`, `link_only`, `licence_needed`), so that originals can be
shown for Global Voices, SINC, korea.kr and VOA.

### 2.3 One PD text ingest with licence-tier enforcement (rank 3)

One adapter per source, one rights gate:
- Wikisource (30 languages), Gutenberg (26) and Standard Ebooks;
- DBNL-PD, DTA plain text, Kalliope and the KB ADL dataset;
- Aozora's strict-rule CSV and the Hindawi corpus;
- Wolne Lektury text and the 공유마당 API.

Every item gets a rights record and a tier. X sources are refused by code.

### 2.4 One storybook ingest (rank 4)

- **African Storybook:** a per-book licence read (1,587 CC BY of 1,773 in the African
  languages).
- **StoryWeaver:** through downloads or a partner export; its search endpoint is for counts
  only.
- **Global Storybooks:** a per-story licence (29 of 40 CC BY), audio where present.
- **Book Dash** (CC BY 4.0) and **Let's Read** (per-book licence).

### 2.5 LibriVox and Wolne Lektury audio alignment (rank 5)

Match LibriVox projects to their Gutenberg or Wikisource text, copy the audio to R2 and align
it. For Polish, try Wolne Lektury's `audio.epub` (EPUB 3 media overlays) first. Check the
sync granularity on 5 books before building any forced alignment for it.

### 2.6 Rhymes & tales source backlog (rank 6)

Copy each cited PD book's table of contents into `marketing/ideas/data/rhymes/<code>.json`
with page numbers, as `ht.json` already does. Where no PD text exists (`ln`, `am`, the `so`
and `ht` tales), record paid tellings under a release. Okiri performs every piece itself.

### 2.7 Comic card (rank 7)

Pepper&Carrot shown verbatim, after the courtesy email, plus PD strips: Christophe, *Max und
Moritz*, *Little Nemo*, *Nhô Quim*, NDL manga, *Black Jack ni Yoroshiku*.

### 2.8 Why this order

- **Seeds and news first.** They are one or two days each, touch every language and reuse
  checks that are being built anyway.
- **Text ingest before storybooks.** It serves the largest learner bases (en, es, de, fr, ja,
  pt-BR, it, ru) and unblocks the whole Read section. Storybooks then serve far more
  languages per day of work, and they are the first content Okiri Kids needs (K1). If Kids
  timing becomes the constraint, **swap 3 and 4**.
- **Audio alignment after the reader (RD-7).** It improves an existing experience in about
  16 languages rather than opening a new one.

---

## 3. Legal rules learned: a checklist for the ingest code

Each line is a check the code makes or a flag it stores. None of them is a judgement left to
memory.

**Public-domain rule (Read spec §6.3)**
- [ ] **L1. Strict global rule.** Tier A by PD only if every creator of the edition (author,
  translator, illustrator, editor) died in 1955 or earlier **and** first publication was in
  1930 or earlier. A yearly 1 January job moves both cutoffs.
- [ ] **L2. Storefront blocks where national law is longer than the global rule.**
  - Spain: authors who died before 7 December 1987 keep life + 80, so in 2026 an author is PD
    in Spain only if they died in 1945 or earlier. Castelao (Spain 2031), Junceda (2029) and
    Amades (2040) are blocked. This applies to `es`, `ca` and `gl` authors.
  - France: war extensions of up to +30 years (*Le Petit Prince*).
  - Mexico: life + 100.
  - Russia: +4 years for authors who served in the Second World War, and 70 years from
    publication for posthumous works (*Master and Margarita*).
- [ ] **L3. Shorter national terms do not unlock a work globally.** The pending decision is
  owner decision 5, with the lawyer. Japan's life + 70 is not retroactive (died in 1967 or
  earlier: PD in Japan). Korea: died in 1962 or earlier. China, Taiwan, Egypt, Malaysia,
  Vietnam, the Philippines and Tanzania: life + 50. India: life + 60. Singapore: life + 70.
  These keep post-1930 classics (Miyazawa Kenji, Yun Dong-ju, *Godaan*, Shaaban Robert) out
  of the global catalogue.
- [ ] **L4. US 1930 cut-off by first publication.** Blocked works include late Lobato, most
  Colette, post-1930 Lupin, e.o.plauen, Rattray 1930 (it passes, just) and *Toyekola lingala*
  (1937: fails).
- [ ] **L5. Illustrations are separate works.** Lada until 2028, Pierneef, Iorda (d. 1972)
  and Lobato's illustrators: text only.

**Editions and translations**
- [ ] **L6. The modernised-edition trap.**
  - Never ingest modern-spelling editions of PD works: Andersen's 1990 critical edition,
    Bokmål modernisations of Asbjørnsen & Moe, FOKAL's 1999 *Cric? Crac!*, modern Greek
    renderings of Aesop.
  - Start from the PD first edition. Okiri writes its own modern-spelling level versions
    (Tier A allows it).
- [ ] **L7. Translations carry their own rights.** Rizal is PD only in the old Tagalog
  translations; Kartini's Indonesian translations are modern; Topelius in Finnish depends on
  the translator.

**Licences**
- [ ] **L8. NC and ND are refused per item, not per site.**
  - African Storybook: 110 BY-NC books plus 76 with no licence string (73 of them isiZulu).
  - Global Storybooks: 11 of the 40 stories.
  - Also refused: StoryWeaver read-alongs (NC-ND), Ubongo, MIT-Haiti, Liber Liber audio, the
    Hindawi Hugging Face set, Badan Bahasa books, TED, Khan Academy.
  - The Conversation and Agência Pública are ND: never level them.
- [ ] **L9. National portals that forbid commercial reuse are X, even for PD texts.**
  - MEK, Bokselskap, Biblioteca Virtual Miguel de Cervantes, Liber Liber's edition layer
    (CC BY-NC-SA), Gallica digitisations, Projekt Gutenberg-DE and Zeno.org, DTA scans, NHK.
  - Litteraturbanken and Projekt Runeberg state no licence. Domínio Público, BVG, BNR, Zlatý
    fond, Polona and the Prague library were unread or blocked.
  - Take the same work from Wikisource, Gutenberg, DBNL-PD or DTA plain text.
- [ ] **L10. Gutenberg.** Strip the header and footer; never use the "Project Gutenberg" name
  in the product (trademark).
- [ ] **L11. Pepper&Carrot** is Tier C: `may_rewrite = false`, `may_ai = false`, verbatim
  only, dictionary glosses only.
- [ ] **L12. Government works are not automatically free.**
  - KOGL Type 1 covers korea.kr text only, not photos or video.
  - Philippine IP Code §176 needs "prior approval" for profit (DepEd, PIA).
  - US-government courses (FSI, Peace Corps) are PD in the US only [I].
  - South Africa's Vuk'uzenzele is under state copyright [I].
- [ ] **L13. A scan's own licence tag counts.** The NLS scan of Steere 1870 is CC BY-NC-SA:
  use the Google scan or retype. Archive.org "Public Domain Mark" tags are uploader claims
  (Parsons 1933–43 fails L4 anyway).
- [ ] **L14. Permission-based items** (*Black Jack ni Yoroshiku*): store the permission text
  and its URL in the rights record, and re-check it before release.

**Video and news**
- [ ] **L15. Broadcaster players, APIs and RSS feeds are non-commercial.** ARTE, France TV,
  ZDF, the tagesschau API, RTVE, RAI, BBC, Radio France, FMM, NPR and SBS: licence first. The
  CC BY-SA explainers (tagesschau, Terra X) are the one self-hostable exception.
- [ ] **L16. YouTube is embed only.** No downloads of CC YouTube videos (get the file from the
  creator). In Okiri Kids: an unmodified player, no Supadata captions, MFK-only from the
  allowlist.
- [ ] **L17. Russian state entities.** Embed official uploads from state-owned studios
  (Soyuzmultfilm) only. No partnerships, payments or licence requests. No Russian state media
  as news. War topics are never auto-posted.
- [ ] **L18. VOA.** Only material "produced exclusively" by VOA is PD. Exclude wire copy (AP,
  Reuters, AFP), licensed photos and music. Keep the `@voakreyol` / voanouvel.com versus Voa
  Lakay distinction.

**Editorial gates**
- [ ] **L19. Period prejudice and slurs.** A human check before any PD book or comic enters
  the catalogue: Lobato, *Bilbolbul* (never), *Murzynek Bambo* and *Boesman-Stories* (owner
  list), *Struwwelpeter* (not in Kids), Erben's grim ballads.
- [ ] **L20. Songs: an old tune is not a free song.**
  - Copyrighted: "Jambo Bwana", "Malaika", "Hakuna Matata", "Mbube", the 1957 "Yellow Bird",
    *Matud Nila*, Zecchino d'Oro songs, Ibu Sud and Pak Kasur, modern 동요.
  - Use only the PD printed text and Okiri's own performance.
- [ ] **L21. Wikimedia APIs.** A bot User-Agent, backoff and caching. The surveys hit HTTP 429
  after about 20 quick calls.

---

## 4. Outreach: one consolidated list

Deduplicated across the five surveys, `beyond-youtube.md` §7.2, `podcasts-radio.md` §6 and the
Kids spec. Priority:
- **High:** it unlocks a language's biggest gap or many languages at once.
- **Medium:** a clear gain for one language.
- **Low:** courtesy, or later.

Contacts tagged [V] were read on 8 December; the rest are routes to find.

| # | Partner | Languages | What to ask | Contact route | Priority |
|---|---|---|---|---|---|
| 1 | **SBS Audio** (Australia) | 24 languages incl. am, so, sw, tl, hr, pl, ru, el, tr, zh, ar, ja, ko, hi, id, vi | One audio licence: in-app streaming, transcripts, clips, levelled text; Mandarin and Arabic transcripts | SBS licensing desk [V-doc] | High |
| 2 | **Saide / African Storybook** | 10 African languages + af | Bulk export with per-book licence and level; contribute Okiri-funded translations and recordings back under CC BY | africanstorybook@saide.org.za [V] | High |
| 3 | **Global Storybooks** | ht, jam, pcm, tw, ha, ln, kea | Confirm the audio licence; contribute native audio and new ln/kea translations of the 40 stories | globalafricanstorybook [at] gmail [dot] com [V] | High |
| 4 | **Pratham Books / StoryWeaver** | hi, id + 25 more | Bulk export, API terms, attribution; read-along audio (NC-ND today) | storyweaver.org.in contact [I] | High |
| 5 | **Easy Languages** (Easy German, Dutch, Hungarian, Polish, Czech, Russian, Greek, Turkish, Spanish) | de nl hu pl cs ru el tr es | Creator programme: captions or transcripts via the official API, podcast VTT, clip rights; Easy Turkish *Slow News* | easygerman.org / each channel's About page [I] | High |
| 6 | **The Asia Foundation (Let's Read)** | id, vi, tl, ceb, ms | Bulk export and the per-book CC BY / BY-NC list | asiafoundation.org [I] | High |
| 7 | **Hindawi Foundation / Safahat** | ar | Bulk export, per-book licence confirmation | hindawi.org [I] | High |
| 8 | **France Médias Monde** (RFI, France 24) | fr, ha, sw (+ Fulfulde) | Journal en français facile (text, audio, video); RFI Hausa and Kiswahili audio | francemm.com [I] | High |
| 9 | **TV5MONDE** | fr | Learning partnership: learner formats with transcripts, co-branded exercises | tv5monde.com (403 to us) [I] | High |
| 10 | **NHK** | ja | NEWS WEB EASY with furigana and audio, radio news, permission for AI processing | contact named on NHK's copyright page [V] | High |
| 11 | **Shueisha, Kodansha, Shogakukan** | ja | Captions and tap-to-learn on voice comics; manga panels; anime window calendars | licensing desks [I] | High |
| 12 | **Yle** | fi (+ sv) | Selkouutiset text and audio; Pikku Kakkonen for Kids | yle.fi corporate [I] | High |
| 13 | **MTM (8 Sidor) and Sveriges Radio (Klartext)** | sv | Easy-Swedish text and audio in a paid app | 8sidor@8sidor.se [V]; sverigesradio.se [I] | High |
| 14 | **Deutschlandfunk (nachrichtenleicht) and DW** | de, am, pt | Easy news with audio and manuscripts; DW Learn German, Amharic, Portuguese for Africa | dw.com, deutschlandfunk.de [I] | High |
| 15 | **Radio România – Teatrul Național Radiofonic** | ro | Selected radio plays with scripts, clips, levelled study text | eteatru.ro / SRR [I] | High |
| 16 | **Plena inclusión España** (Planeta Fácil) | es | Easy-read news text, audio and TV clips | plenainclusion.org [I] | High |
| 17 | **Fondation Hirondelle / Radio Okapi** | ln | Licence for the "Journal lingala" bulletins (the only Lingala news audio) | radiookapi.net [I] | High |
| 18 | **Storytellers, paid and recorded with a release** | ht (Bouki ak Ti Malis), ln, so, am, pcm | 10+ credited tellings per language: proverbs, riddles, tales | diaspora community organisations [I] | High |
| 19 | **Dailymotion** | fr | Written approval for the player SDK in a paid app; API reads; subtitle access | Dailymotion partner team [I] | Medium |
| 20 | **Pepper&Carrot (David Revoy)** | ~30 | Are glosses, comprehension questions and TTS fine under "AI derivation prohibited"? Offer to sponsor a Galician translation | info@davidrevoy.com [V] | Medium (before building) |
| 21 | **Fundacja Wolne Lektury** | pl | Courtesy, bulk API use, attribution format, sync-file details, donation | fundacja@wolnelektury.pl [V] | Medium |
| 22 | **EBC / Agência Brasil; Jornal Joca** | pt-BR | Commercial news reuse (likely a cheap yes); kids' news | licenciamento@ebc.com.br [V]; jornaljoca.com.br [V] | Medium |
| 23 | **ARTE** | fr, de | Authorisation under CGU §5.1.1; partner API key; education offer | arte.tv corporate [I] | Medium |
| 24 | **Nordic, Dutch and German public broadcasters**: DR (Ultra Nyt, DR LYD), NRK, SVT/UR, NOS (Makkelijke Taal), WDR (Die Maus) | da, nb, sv, nl, de | Easy-news text and Kids licensing beyond embeds; one Nordvision approach for the Nordics | corporate partnerships [I] | Medium |
| 25 | **Stiftelsen Klar Tale** | nb | Weekly easy news and the *Lydavis* audio | klartale.no [V] | Medium |
| 26 | **NSL / Nasjonalbiblioteket** (Bokselskap) | nb | Written agreement for 400+ edited PD e-books | kontakt@bokselskap.no [V] | Medium |
| 27 | **Litteraturbanken, Projekt Runeberg** | sv, da, nb | Written reuse terms (PD texts, database right) | site contacts [I] | Medium |
| 28 | **OSZK / MEK** | hu | Commercial terms for PD texts | info@mek.oszk.hu [I] | Medium |
| 29 | **Česká televize; Městská knihovna v Praze** | cs | Déčko readings, *Zprávičky*, Večerníček for Kids; reuse of PD e-book editions | ceskatelevize.cz; mlp.cz [I] | Medium |
| 30 | **Petit Press (SME, Zlatý fond); Slovak National Library (Slovakiana); STVR** | sk | Clean digitised classics; radio fairy-tale archive | sme.sk, snk.sk, stvr.sk [I] | Medium (thinnest language) |
| 31 | **HRT; Zagreb Film** | hr | JUHUHU and Škola na Trećem licence; confirm the official *Profesor Baltazar* channel | hrt.hr; zagrebfilm.hr [I] | Medium |
| 32 | **ERT; Centre for the Greek Language** | el | ERTFLIX kids and archive licence; learner texts | ert.gr; greek-language.gr [I] | Medium |
| 33 | **TRT (TRT Çocuk); Yunus Emre Enstitüsü** | tr | Kids catalogue; learner materials | trt.net.tr; yee.org.tr [I] | Medium |
| 34 | **Studio Filmów Rysunkowych; Se-ma-for** | pl | Kids catalogue (Reksio, Miś Uszatek) | via official channels [I] | Medium (Kids) |
| 35 | **Instituto da Lingua Galega (USC)** | gl | Arquivo do Galego Oral recordings and transcripts | ilg.usc.gal [I] | Medium |
| 36 | **Littérature audio; Liber Liber** | fr; it | Commercial use of native-read audiobooks (*Libro parlato* is NC) | their sites [I] | Medium |
| 37 | **Milan Presse (1jour1actu), Play Bac, Bayard Jeunesse** | fr | Kids' news and story licences | partnership pages [I] | Medium (Kids) |
| 38 | **Toei Animation, TMS, Tezuka Productions, Bandai Namco Filmworks; J-Comi; Japan Foundation** | ja | Window notice and a clip licence; out-of-print manga; いろどり and エリン in a paid app | licensing desks; mangaz.com; jpf.go.jp [I] | Medium |
| 39 | **Naver WEBTOON, Kakao Entertainment, LINE Webtoon Indonesia** | ko, id | Learning licence for selected episodes | partnership pages [I] | Medium |
| 40 | **EBS; King Sejong Institute Foundation** | ko | Kids and learner video with captions | ebs.co.kr; ksif.or.kr [I] | Medium |
| 41 | **Prasar Bharati Archives; Amar Chitra Katha** | hi | Classic serials and comics for learning | prasarbharati.gov.in; ACK [I] | Medium |
| 42 | **Badan Bahasa** | id | Commercial permission for its CC BY-NC storybooks | badanbahasa.kemdikbud.go.id [I] | Medium |
| 43 | **Dewan Bahasa dan Pustaka; Les' Copaque** | ms | Texts and dictionary; *Upin & Ipin* for Kids | dbp.gov.my; lescopaque.com [I] | Medium |
| 44 | **Adarna House; Liwayway (Bisaya Magasin); DepEd (Region VII)** | tl, ceb | Children's books; Cebuano magazine stories; mother-tongue readers (IP Code §176 approval) | adarna.com.ph; liwayway.com.ph; deped.gov.ph [I] | Medium |
| 45 | **Ubongo** (Akili and Me) | sw | Okiri Kids licence (resources are NC-ND today) | ubongo.org [I] | Medium (Kids) |
| 46 | **Nal'ibali** | af, zu | Licence for stories and audio (terms unclear, possibly ND) | info@nalibali.org [I] | Medium |
| 47 | **Radio Ergo (IMS)** | so | Reuse of Somali humanitarian radio | radioergo.org [I] | Medium |
| 48 | **Radio-on-YouTube clip licences**: Wazobia FM, Ukhozi FM / SABC, RTC Cabo Verde, Adom / UTV, RSG | pcm, zu, kea, tw, af | Clip and transcription rights | station sites [I] | Medium |
| 49 | **Learning creators** (Kiswahili With Abdulkarim, Apprendre le Lingala, Aprann Kreyòl, Chat Patwah, Afsomali101, LEARNAKAN, Zulu Lessons with Thando, Learn Kabuverdianu, Cebuano101, Bisaya Classroom, Finnished, Lätt Svenska, Speaking Brazilian…) | many | Okiri creators programme: transcripts, original files, opt-in TikToks | channel contacts [I] | Medium |
| 50 | **Catalogue distributors** (ZDF Studios, RTVE Comercial, Fuse Media, France TV Distribution, Rai Com, Globo) | de es en fr it pt-BR | Non-exclusive, learning-only series rights with subtitles | sales contacts [I] | Medium, after a business case |
| 51 | **Book Dash** | af, zu, en | Courtesy; per-language lists and source files | team@bookdash.org [V] | Low |
| 52 | **Global Voices** | ~27 | Republisher courtesy note; feed status per language | globalvoices.org [V] | Low |
| 53 | **Biblioteca Virtual Miguel de Cervantes; BNR; Biblioteca Virtual Galega; Fundação Casa de Rui Barbosa; Associació Lectura Fàcil; rondalla archives** | es, ca, fr, gl, pt-BR | Reuse of their PD editions, cordel scans, easy-read Catalan books | cervantesvirtual.com; contact@ebooks-bnr.com; bvg.udc.es; casaruibarbosa.gov.br [I] | Low |
| 54 | **Kecskemétfilm; KB Denmark** | hu; da | *Magyar népmesék* beyond embedding; which ADL editions are free | kecskemetfilm.hu; kb.dk [I] | Low |
| 55 | **Sesame Workshop** (Iftah Ya Simsim); **Shanghai Animation Film Studio** | ar; zh | Kids learning use; classic ink-wash shorts | sesameworkshop.org [I] | Low (Kids) |
| 56 | **Jamaican Language Unit (UWI)** | jam | Spelling review; introduction to the Miss Lou estate | UWI Mona [I] | Low |
| 57 | **SunStar (Superbalita)**; **MIT-Haiti**; film houses (Saira Movies, FAAN TV, Boom Films, Kumawood) | ceb; ht; ha, pcm, sw, tw | Courtesy or text licence; NC-SA Kreyòl STEM videos; marketing clips and confirmation of official channels | site contacts [I] | Low |
| 58 | **BBC World Service** | sw, ha, so, am, pcm, hi, ru, ar | Text and audio licence; African radio has no RSS | BBC licensing [V-doc] | Low (formal; last) |
| 59 | **TMDB; KinoCheck; NFB / ONF** | all; de; fr, en | Companion-mode metadata; trailer index; short films | per `beyond-youtube.md` §7.2 | Low |
| 60 | **Publishers of copyrighted classics and kids brands** (Rodari's publishers, Galaxia for Neira Vilas in May 2027, Quino's estate; Hasbro/eOne, BBC Studios, ZAG) | it, gl, es; Kids | Excerpt and level licences; education clip licences | sales contacts [I] | Later |

**The first five emails** *(synthesis)*: they have the most learners and the most new content
per email.
1. **SBS:** 24 languages in one licence.
2. **Saide + Global Storybooks** (one thread): the export, plus contributing audio and
   translations back.
3. **Easy Languages:** 9 languages of real-speech video with transcripts.
4. **Pratham / StoryWeaver + The Asia Foundation:** bulk storybook exports for the Asian
   languages.
5. **France Médias Monde:** French learner news plus Hausa and Swahili audio.

---

## 5. Corrections found by the surveys (fix at the source)

1. **`el.md` §3.1: `@ertkids` is not ERT.** It is a 4-year-old's personal channel (8
   subscribers). ERT is `@ert` (verified, 763K). No official Greek kids' channel was found.
2. **"Voa Lakay" (`@VoaLakay`, 544K) is not Voice of America;** voalakay.com is a lapsed
   domain. VOA Kreyòl is `@voakreyol` and voanouvel.com.
3. **`@EasyDanish` is an unrelated 7-video channel.** There is no Easy Danish, and the small
   "Easy Croatian" (960 subscribers) is unrelated too.
4. **Global Voices is not alive in every language `beyond-youtube.md` §6 marks "yes".**
   - Polish has been dormant since 24 May 2023, Turkish since 18 April 2021.
   - The Czech, Greek and Slovak feeds were empty.
   - It is live in ru (daily), hr and a few others.
5. **`beyond-youtube.md` §6 "ASb?" is now measured** (§1 above). Afrikaans is still unmeasured.
   Global Storybooks has 50+ sites, not 7, including Somali, Amharic, Haitian and Jamaican.
6. **Read spec §6.1 updates:**
   - Wolne Lektury is Free Art Licence / CC BY-SA: Tier B, not "open" A.
   - Let's Read is CC BY **or** BY-NC per book, not CC BY.
   - MEK is non-commercial (X), and Projekt Runeberg states no licence (X until written terms
     exist).
   - DTA plain text is free; its scans are not.
7. **NHK NEWS WEB is listed as a rewrite seed in `asian.md` §1.2 and `ja.md`.** Yet NHK asks
   to be contacted before any AI analysis of its text. `news.json` marks it `link_only`
   *(synthesis)*; take Japanese facts from Kyodo, Jiji and the papers.
8. **_Toyekola lingala_ (1937)** fails the 1930 publication cutoff, whoever the author was
   (`african-creole.md` §2.2a asked for the author's death year) *(synthesis)*.
9. **Pepper&Carrot has no Galician translation;** the site only has a Galician interface.
10. **Kids spec §4.2:** Miraculous's official status is still unconfirmed, and Peppa Pig
    Français is [I]. Both are `verified: false` or noted in `channels.json`.
11. **Not found on YouTube:**
    - Pikku Kakkonen, Prasar Bharati Archives and Shanghai Animation Film Studio;
    - a Global Voices Finnish site;
    - any Swahili, Somali, Pidgin or Jamaican StoryWeaver books.
12. **Counts differ by method.** Gutenberg English is 63,390 by gutendex but 62,161 in the
    Type Text catalogue (Finnish: 3,702 against 3,697). Polish Wikisource's 1.35M counts scan
    pages. Quote the method along with any number.

---

## 6. Kids impact: what feeds Okiri Kids

Okiri Kids v1 is our own Rhymes & tales, CC BY storybooks, picture-word packs, games and our
own kid news. YouTube is v2 (`okiri-kids-spec.md` §0, §4.1).

| Kids content | Fed by | Wave | Note |
|---|---|---|---|
| **Rhymes & tales, kid cut** | The §2 rank-6 backlog: PD folk collections in every language; recorded tellings for `ln`, `am`, `so`, `ht` | K1 (first 30 per language) | The heritage-language opportunity: `ln`, `sw`, `ht`, `so`, `tw`, `jam`, `pcm`, `kea` diaspora children |
| **Storybooks with "Read to me"** | The §2 rank-4 ingest (ASb, StoryWeaver, Global Storybooks, Book Dash, Let's Read; CC BY only) | K1 (first 50 per language) | Ready audio in `sw`, `so`, `am`. Recording the Global Storybooks 40 for `ht`, `jam`, `pcm`, `tw`, `ha` feeds both apps |
| **PD picture books and comics** | `texts.json` A rows: Beskow, Kittelsen, Pedersen, *Pinocchio* plates, Christophe, *Max und Moritz* | after RD-9 | No *Struwwelpeter*, no period caricature; kids-vetted strips only |
| **Kids reading (A2–B1)** | Vikidia (fr 46k, it, es, en, pt, de, ca, ru, el) | after RD-2 | CC BY-SA (Tier B) |
| **"Show time" cartoons** | The 123 `audience: "kids"` rows in `channels.json`, as allowlist candidates only | K7 (v2), after the Apple and ad checks | MFK videos only; the owner confirms each rights holder; never redraw characters; Russian state studios embed-only |
| **Kid news** | Okiri's own simplified text from the main news pipeline; the `kind: "kids"` outlets are partnership targets only | K7 (ages 7–12) | Topic allowlist; no crime, war, politics |
| **Licences beyond embeds** | Outreach rows 24, 29, 31–34, 37, 43, 45, 55, 60 | after v1 | Tap-to-learn on cartoons needs a licence |

**Kids strength by language.**
- **Strong** (official kids channels, storybooks and rhymes): es, pt-BR, fr, en, de, nl, it,
  ru, tr, ja, zh, hi, ar, ms, sw.
- **Carried by storybooks and rhymes:** am, so, zu, ha, tw, id, vi, tl.
- **Thin:** ln, ht, pcm, jam, kea, sk, gl, ceb, el. Okiri's own Rhymes & tales and
  commissioned storybook audio are the only route.

**Reuse note:** every seed file carries the audience split, so the Kids backend can copy a
filtered, read-only view, as `read-and-library-spec.md` §10 proposes for books.

---

## 7. Questions this plan adds for the owner and the lawyer

1. **Rank swap:** storybooks before PD text, if Okiri Kids' K1 becomes the critical path?
2. **Owner decision 5 with L2 and L3:** per-storefront blocks or a stricter single cutoff? And
   is post-1930 work that is PD at home (Japan, Korea and others) unlocked per storefront?
3. **Is a faithful Wikisource transcription of a PD text Tier A or Tier B?** The default
   here is B.
4. **Budget for paid storytellers and native recordings** (§4 row 18; the Global Storybooks 40
   in 7 languages), contributed back under CC BY.
5. **Dreaming Spanish is a direct competitor:** seed it or not?
6. **Lawyer:**
   - *Black Jack ni Yoroshiku*'s 2012 statement as a licence;
   - KOGL 1 and AI levelling;
   - US-government courses abroad;
   - UN News "entirety only";
   - URAA restoration for post-1930 works that are PD at home.
