# African languages and Creoles: what each culture offers, and what Okiri may use

Status: research only, 8 December 2026. Nothing is built, deployed or committed. Part of the
per-language survey ("every language used to the fullest", `redesign-pass3-notes.md`). Languages:
Swahili, Lingala, Haitian Creole, Jamaican Patwa, Nigerian Pidgin, Somali, Twi, Cape Verdean Creole,
Hausa, Amharic, isiZulu.

Evidence tags as elsewhere in `docs/`:

- **[V]**: read or measured today at the source named (URL given, or a measurement in §12);
- **[V-doc]**: taken from another Okiri document (named);
- **[I]**: inferred, unverified, from a search snippet or secondary source, or my reading of terms.

**Not legal advice.** Every "usable" is a reading of published terms for a lawyer to check.

**What this builds on (not repeated here):** `beyond-youtube.md` §4.2 (open storybooks), §4.3 (Global
Voices CC BY), §6 (coverage table); `open-archives.md` (VOA: public domain, frozen since March 2025,
video counts per service); `podcasts-radio.md` (BBC, RFI, DW and SBS feed terms; per-language feed
table); `tiktok-embed.md` (creator opt-in only); the readiness briefs `docs/languages/am.md`, `ha.md`,
`so.md`, `tw.md`, `zu.md`, `pcm.md`, `jam.md`, `kea.md` (§3 of each lists YouTube channels,
broadcasters and news outlets measured today, **not repeated here**); `read-and-library-spec.md`
§6 (licence tiers A/B/C/X and the strict public-domain rule: every creator died 1955 or earlier
**and** first published 1930 or earlier, in 2026); `okiri-kids-spec.md` (main Okiri rejects
`madeForKids` videos; Okiri Kids admits only them, from an owner-approved allowlist); the Haitian
Rhymes & tales backlog `marketing/ideas/data/rhymes/ht.json` (Bigelow 1877 proverbs).

**Use column:** *embed* = official YouTube upload through the existing player (seed channel; every
video still passes the per-video checks); *self-host* = `ok:` item on R2; *rewrite* = levelled
versions allowed (Tier A/B); *excerpt* = verbatim only; *partnership* = outreach list.
**Kids** rows are seeds for Okiri Kids only (made-for-kids videos are rejected by main Okiri
[V-doc `okiri-kids-spec.md`]). Subscriber counts come from YouTube's channel-filtered search today
[V] (§12), rounded by YouTube; "official" means the channel presents itself as the rights holder's.

---

## 0. The short answer

| Question | Answer |
|---|---|
| Biggest open text source for this group? | **African Storybook (ASb).** Measured today across 1,773 books in these languages: **Swahili 632, isiZulu 405, Amharic 297, Hausa 107+19 (Niger), Somali 92, Asante Twi 79, Fante 43, Akuapem Twi 31, Lingala 27, Nigerian Pidgin 18, Kabuverdianu 5**. 1,587 of the 1,773 carry **CC BY 4.0** (Tier A), 110 are CC BY-NC (refuse), 76 show no licence string (73 of them isiZulu; check by hand) [V, §12.1]. No Haitian or Jamaican books. |
| Best ready-made, levelled, *audio* set? | **Global Storybooks**: the same 40 ASb stories, levels 1–5, two-language toggle, files on GitHub. **Swahili 40/40 with audio, Somali 40/40, Amharic 40/39, isiZulu 28/5, Haitian 40/0, Jamaican 40/0, Nigerian Pidgin 7/0, Hausa 6/0, Asante Twi 4/0, Akuapem Twi 2/0** (text/audio) [V, §12.2]. 29 of the 40 are CC BY (20 BY 3.0, 9 BY 4.0); **11 are BY-NC and must be filtered out** [V]. |
| StoryWeaver (Pratham, CC BY 4.0)? | API works without a key: **Kiswahili 260, Amharic 110, isiZulu 76, Hausa 40, Asante Twi 19, Fante 18, Akuapem Twi 11, Lingala 4, Haitian Creole 4, Kabuverdianu 4**; Somali, Pidgin and Jamaican returned 0 under every name tried [V, §12.3]. |
| Public-domain folk tales? | **Yes, more than expected**, all pre-1930 collections with creators who died ≤1955: Swahili (Steere 1870, Taylor 1891, Velten 1907), isiZulu (Callaway 1868, bilingual), Hausa (Rattray 1913, Robinson 1896), Twi (Rattray's *Ashanti Proverbs* 1916, *Akan-Ashanti Folk-tales* 1930), Jamaican (Jekyll 1907, McKay 1912), Haitian (Bigelow 1877 proverbs, Sylvain's *Cric? Crac!* La Fontaine fables 1901, Durand's *Choucoune* 1883), Cape Verdean (Parsons 1923), Somali (Schleicher 1900) [V items on archive.org, §12.4; PD reading I]. **Traps:** Beckwith's *Jamaica Anansi Stories* (1924) fails the strict rule (author died 1959); Parsons' *Folk-Lore of the Antilles* (1933–43, the main printed Bouki-and-Malice source) fails the 1930 cutoff. |
| News in the language? | Strong: Swahili, Hausa, Somali, Amharic (BBC, DW, VOA archive, local press); medium: isiZulu, Twi (video), Pidgin (BBC Pidgin web only); **weak**: Lingala (radio/TV video only), Haitian (VOA archive; press is French), Jamaican and Cape Verdean (retell English/Portuguese outlets) [V-doc briefs; V §12.5]. |
| Video? | Every language has real YouTube supply; Swahili, Pidgin, Hausa (Kannywood), Somali, Amharic, Twi (Kumawood) and Lingala (rumba) are deep. **Kids** content is mostly made-for-kids (Okiri Kids only) and some is NC-ND (Ubongo). |
| Biggest single action | Ingest the **CC BY slice of ASb + Global Storybooks + StoryWeaver** for all 11 languages (one pipeline), then **commission native audio and translations of the 40-story Global Storybooks set** where it has no audio (Haitian, Jamaican, Pidgin, Twi, Hausa, Lingala) and give them back under CC BY: Okiri gets the audio, the project gets new languages. |

---

## 1. Swahili (Kiswahili)

### 1.1 Culture-first picks

- **Bongo Flava and Kenyan pop** are the pull: Diamond Platnumz, Harmonize, Zuchu, Alikiba, Sauti
  Sol (official channels, §1.2). Lyrics through the music card rules (`redesign-pass3-notes.md`).
- **Ubongo / Akili and Me**: the best-known Swahili kids' cartoons; Kids only, partnership (NC-ND).
- **Abunuwasi (Abu Nuwas) trickster tales, Sungura (the hare) and the hyena**: the Swahili folk
  core, in **Steere's *Swahili Tales* (1870)**, bilingual Swahili–English, PD [V archive.org §12.4].
- **Methali (proverbs)**: Taylor's *African Aphorisms; or, Saws from Swahili-land* (1891) [V item];
  Velten's *Prosa und Poesie der Suaheli* (1907, Swahili texts) [V item].
- **Shaaban Robert** (d. 1962) is PD in Tanzania (life+50) but **not** in the US/EU: Tier X [I].
- **Kenyan stand-up** (Churchill Show) and **Bongo movies**; **"Jambo Bwana"** (1982) and
  **"Malaika"** are copyrighted songs, not folk: never Rhymes & tales [I].

### 1.2 Sources

| Type | Source | Licence / terms | Commercial? | Volume | Use | Aud. | Effort | Prio |
|---|---|---|---|---|---|---|---|---|
| Storybooks | African Storybook, Kiswahili | per book; 456 of 480 approved books CC BY 4.0, 24 BY-NC [V §12.1] | BY yes | 632 listed (480 approved, 152 unapproved, all BY) [V] | rewrite, story card | kids/A1–A2 | S (shared pipeline) | **P1** |
| Storybooks + audio | Global Storybooks "Hadithi za Kiswahili" https://global-asp.github.io/storybooks-swahili/ | 29/40 CC BY [V] | BY yes | 40 stories, **40 with audio**, levels 1–5 [V] | self-host text+audio, read-along | A1–A2, kids | S | **P1** |
| Storybooks | StoryWeaver Kiswahili (`api/v1/books-search`) | CC BY 4.0 (StoryWeaver's statement) [I] | yes | 260 [V] | rewrite | kids/A1–B1 | S | **P1** |
| Folk tales | Steere 1870 (archive.org `swahilitalesast00steegoog`); Taylor 1891 (`AfricanAphorisms`); Velten 1907 (`prosaundpoesiede00velt`) | PD (authors d. 1882, 1927 [I], 1935 [I]). The NLS scan `swahilitalesasto00stee` is tagged CC BY-NC-SA: use the Google scan or retype [V] | yes | 3 books | Rhymes & tales; levelled retellings | all | M (OCR + native check) | **P1** |
| News (text) | BBC News Swahili https://www.bbc.com/swahili [V 200]; DW Kiswahili https://www.dw.com/sw/ [V 301]; Taifa Leo https://taifaleo.nation.co.ke/ [V]; Habari Leo https://habarileo.co.tz/ [V]; Mwananchi https://www.mwananchi.co.tz/ [V 302]; UN News Kiswahili https://news.un.org/sw/ [V]; RFI Kiswahili https://www.rfi.fr/sw/ [V 403 to script] | outlet terms; UN News allows reuse only "in their entirety, without any edits" [I, secondary] | seeds for the vetted news agent | daily | news agent seeds | B1+ | S | **P1** |
| News (open) | Global Voices Kiswahili https://sw.globalvoices.org/ | CC BY [V-doc beyond-youtube §4.3; site V 200] | yes | small, irregular [I] | rewrite | B1+ | S | P2 |
| Video news | BBC News Swahili `@BBCNewsSwahili` 1.02M; DW Kiswahili `@Kiswahili` 341K; VOA Swahili `@VOASwahili` 639K; Citizen TV Kenya `@kenyacitizentv` 6.76M (Eng+Sw); ITV Tanzania `@ITVTanzaniaTz` 1.39M; TBConline `@tbc_online` 536K; Azam TV `@azamtvtz` 3.36M [V] | YouTube embed | embed yes | large | embed | B1–C1 | S | **P1** |
| VOA archive | VOA Swahili | PD [V-doc open-archives] | yes | 9,182 videos, 2015–2025, frozen [V-doc] | self-host clips, transcripts | B1+ | M | **P1** |
| Music | Diamond Platnumz `@dplatnumz` 12.1M; Harmonize `@Harmonize255` 6.14M; Wasafi Media `@Wasafi_Media` 5.97M; Zuchu `@officialzuchu` 5.15M; Alikiba `@alikibaOfficial` 2.68M; Sauti Sol `@sautisol` 1.27M; Bien `@BienOfficial` 836K [V] | embed | yes | large | embed (music type) | A2–C1 | S | **P1** |
| Comedy / drama | Churchill Television `@ChurchillTelevision` 2.62M; Eric Omondi `@EricOmondi` 599K; Shiphira `@shiphiracomedy` 145K; Boom Films `@BoomFilmsOfficial` 2.92M; White Films `@tinwhite_27` 370K; hemedy chande TV 253K; Maisha Magic East `@MaishaMagicLoko` 637K; Azam Drama TV `@azamdramatv` 110K [V] | embed; Bongo-movie uploaders' rights to confirm [I] | yes | large | embed | B1–C1 | S | **P1** |
| Kids | Akili and Me – Kiswahili `@AkiliKiswahili` 741K; Ubongo Kids Kiswahili `@ubongokids` 503K; Edewcate Swahili 189K; Swahili Animation 268K [V] | Ubongo downloads CC BY-NC-ND [I, secondary]; made for kids | embed in Kids only; partnership | large | Kids allowlist / outreach | kids | S | outreach |
| Kids (caution) | "Swahili Fairy Tales" `@SwahiliFairyTales` 1.02M [V] | multi-language mass producer pattern [I] | — | — | check quality/AI before allowlisting | kids | — | P2 |
| Learning / diaspora | SwahiliPod101 147K; Kiswahili With Abdulkarim 47.9K; Learn Swahili with Patricia 32.7K; Jifunze Kiswahili na Bi Mercy 5.27K [V] | embed | yes | medium | A1–A2 feed; creator partners | A1–A2 | S | P1 / outreach |
| Podcasts / radio | RFI Kiswahili, SBS Swahili feeds; BBC radio on bbc.com only [V-doc podcasts-radio] | licence | no (without) | daily | outreach | B1+ | — | outreach |
| Encyclopedia | Swahili Wikipedia: 141,013 articles [V meta list] | CC BY-SA (Tier B) | yes, share-alike | large | B2 reading, glossary | B2+ | S | P2 |
| Courses | FSI Swahili; Peace Corps Kiswahili manual (Live Lingua) | US government work, PD in the US [V listing; abroad I] | yes (US) [I] | 2–3 courses | drill audio, lesson ideas | A1 | M | P2 |

### 1.2a Rhymes & tales starter (titles only; text from the cited PD book, never from memory)

- Abunuwasi tales and hare/hyena tales from Steere 1870; first job: copy the book's table of
  contents into `rhymes/sw.json` with page numbers [I: tale list not yet extracted].
- Methali from Taylor 1891 (e.g. the "haba na haba hujaza kibaba" type of saying) [I].
- Children's songs and clapping games: record our own performances of traditional ones; skip
  "Jambo Bwana", "Malaika", "Hakuna Matata" (copyrighted) [I].

### 1.3 Gaps and workaround

Little: Swahili is the best-supplied language in this group. The gaps are **easy news** (none
found; the levelled rewrite fills A2–B1) and **licensed podcasts** (SBS/RFI licence). Kids video
is NC-ND or made-for-kids: Okiri Kids uses CC BY storybooks with Global Storybooks audio first.

### 1.4 Top 5 actions

1. Ingest Global Storybooks Swahili (40 stories with audio, CC BY filter) as the first story cards.
2. Add ASb (456 approved CC BY) + StoryWeaver (260) Kiswahili to the same pipeline.
3. Seed the channels above; tag music for the music type.
4. Rhymes & tales backlog from Steere 1870 and Taylor 1891 (Abunuwasi, Sungura, methali).
5. Outreach: Ubongo (Akili and Me for Okiri Kids), SBS/RFI audio licence.

---

## 2. Lingala

### 2.1 Culture-first picks

- **Congolese rumba and ndombolo** (inscribed by UNESCO in 2021 [I]) are the reason most learners
  come: Fally Ipupa, Innoss'B, Ferre Gola, Koffi Olomide, Werrason, Papa Wemba, Franco (catalogue
  via Topic channels). Lyrics carry the everyday Kinshasa Lingala learners want.
- **Kinshasa popular theatre** ("théâtre populaire" troupes, long comic dramas in Lingala) and
  political talk shows such as *Bosolo na Politik*: the closest thing to Lingala TV drama.
- **Lingala-dubbed Nollywood** is a huge format, but uploads are mostly by dubbers whose rights are
  unclear: excluded unless the rights holder uploads [I].
- **Folk tales**: tortoise and small-antelope trickster tales, riddles and proverbs [I]; **no
  public-domain printed collection was found**: 1904 de Boeck grammar and the 1937 reader *Toyekola
  lingala* on archive.org [V items] use old orthography and are grammar/reader material.
- **Sape culture** and Kinshasa street speech (Indoubil slang) for viral cards [I].

### 2.2 Sources

| Type | Source | Licence / terms | Commercial? | Volume | Use | Aud. | Effort | Prio |
|---|---|---|---|---|---|---|---|---|
| Storybooks | ASb Lingala | 20 CC BY 4.0, 1 BY-NC among 21 approved; 6 unapproved BY [V] | BY yes | **27** [V] | rewrite, story card | A1–A2 | S | **P1** |
| Storybooks | StoryWeaver Lingala | CC BY 4.0 [I] | yes | 4 [V] | rewrite | A1 | S | P1 |
| Storybooks | Global Storybooks | — | — | **no Lingala site or language option** on any site checked [V] | commission translations of the 40-story set (§13) | kids | M | **P1** |
| Music | Fally Ipupa `@fallyipupa` 6.54M; Innoss'B `@Officialinnossb` 2.02M; Ferre Gola TV Officiel 1.3M; KOFFI OLOMIDIEUX GOAT `@KOFFI.OLOMIDE` 816K; Werrason 543K; Papa Wemba Officiel 277K; Madilu System – Topic 108K [V] | embed | yes | large | embed (music) | A2–C1 | S | **P1** |
| Theatre / drama | BELLEVUE TV `@bellevuetv2706` 543K; KINTHEATRE `@kintheatre` 69.7K; DE CHEZ NOUS TV 21.2K [V] | embed; troupe ownership to confirm [I] | yes | medium | embed | B1–C1 | S | P1 |
| Talk / news video | RTNC `@rtnc` 657K; TOP CONGO FM 657K (mostly French [I]); BOSOLO na Politik `@BOSOLONAPOLITIKOFFICIELLE` 767K (partisan: label); Radio Okapi `@radio_okapi` 72.6K; JT en lingala facile 2.43K [V] | embed | yes | medium | embed (clip-level language check) | B2–C1 | S | P1 |
| Radio text | Radio Okapi "Journal lingala" https://www.radiookapi.net/ [V 200] | **no reuse licence** [V-doc lingala-frequency §8] | no | daily MP3 | outreach only | — | — | outreach |
| Radio corpus | Congolese Speech Radio Corpus (274 h Lingala) | CC BY 4.0 [V-doc lingala-frequency] | yes | 274 h | ASR/frequency only, not feed | — | done | — |
| Learning / diaspora | Apprendre le Lingala `@apprendrelelingala7562` 30.5K; Apprendre Lingala pour Débutants 10.1K; Let's Learn Lingala Fast 7.35K; Jifunze Lingala na Pauline 2.15K; Maman Flora Lingala 5.41K [V] | embed | yes | small | A1–A2 feed; partners | A1–A2 | S | P1 / outreach |
| Kids | lingala kids songs 134 subs; Comptines d'Afrique 3.71M (French) [V] | — | — | **near zero** | own Rhymes & tales | kids | M | P1 (own) |
| Encyclopedia | Lingala Wikipedia: 5,363 articles [V meta] | CC BY-SA | yes | small | B2 reading | B2 | S | P2 |
| Course | FSI Lingala Basic Course (1963) (Live Lingua) [V listing] | US gov, PD in US [I abroad] | yes [I] | 1 course with audio | drill audio, old-fashioned | A1 | M | P2 |
| News (text) | none in Lingala found; mbokamosika.com is now mostly French [V word check] | — | — | — | retell French-language Congolese news in Lingala (human-reviewed) | B1 | M | P2 |

### 2.2a Rhymes & tales starter

- No PD text: **record** proverbs, riddles and tortoise tales from 2–3 Kinshasa/Brazzaville
  speakers, each telling with a signed release and the teller credited [I].
- Rumba is music-type content, not Rhymes & tales (copyrighted songs).
- The 1937 reader *Toyekola lingala* [V item] may hold short school texts; check its author's death
  year before use [I].

### 2.3 Gaps and workaround

**Written Lingala and kids content barely exist**, and generated Lingala needs a human (LLM text is
weak [V-doc `african-languages.md`]). Workarounds: (a) translate the CC BY Global Storybooks 40 and
the best ASb English stories into Lingala with a paid native translator, record them, publish back
under CC BY; (b) Rhymes & tales from oral sources recorded with native speakers (proverbs, riddles,
tortoise tales), with the speaker as the cited source and a release; (c) music and theatre carry
the feed.

### 2.4 Top 5 actions

1. Ingest ASb Lingala (26 CC BY) + StoryWeaver (4) now.
2. Commission Lingala text + audio for the Global Storybooks 40 (CC BY ones) and contribute back (§13).
3. Seed rumba artists and theatre channels; label partisan talk.
4. Record a Lingala proverbs/riddles set with 2–3 native speakers for Rhymes & tales.
5. Outreach: Fondation Hirondelle / Radio Okapi (Journal lingala licence), Congolese artists' labels.

---

## 3. Haitian Creole (Kreyòl ayisyen)

### 3.1 Culture-first picks

- **Kont (storytelling) with "Krik? Krak!"**, and the **Bouki and Ti Malis** cycle: the obvious
  hero format. Printed PD sources are thin (see trap in §0); Okiri's backlog already notes
  "needs_source" for Bouki ak Malis [V-doc `rhymes/ht.json`].
- **Proverbs (pwovèb)**: Bigelow 1877 is already in the backlog [V-doc].
- ***Cric? Crac!* by Georges Sylvain (1901)**: La Fontaine's fables retold in Kreyòl verse; author
  died 1925, so PD; the 1999 FOKAL modern-spelling edition is **not** [V edition facts via search;
  PD reading I]. A digitised copy was not found on archive.org; Creighton University lists one [I].
- **Oswald Durand, *Choucoune* (1883)**, the founding Kreyòl poem and song (later "Ti Zwazo"/"Yellow
  Bird"; the 1957 English lyric is copyrighted) [I].
- **Kompa, rasin and Haitian rap**: Roody Roodboy, T-Vice, Kai, BIC Tizon Dife, Boukman Eksperyans.
- Children's rhymes and wonn games ("Lapli ap tonbe", lullaby "Dodo titit") are traditional: record
  our own versions [I].

### 3.2 Sources

| Type | Source | Licence / terms | Commercial? | Volume | Use | Aud. | Effort | Prio |
|---|---|---|---|---|---|---|---|---|
| Storybooks | Storybooks Haiti https://global-asp.github.io/storybooks-haiti/ (also Storybooks Florida) | 29/40 CC BY [V]; contact globalafricanstorybook [at] gmail [dot] com [V] | BY yes | **40 stories, text only, 0 audio** ("audio … not available") [V] | rewrite; **our own audio** | A1–A2, kids | S + recording | **P1** |
| Storybooks | StoryWeaver Haitian Creole | CC BY 4.0 [I] | yes | 4 [V] | rewrite | A1 | S | P1 |
| Storybooks | ASb | — | — | **0** Haitian books [V] | — | — | — | — |
| Proverbs | Bigelow, *The Wit and Wisdom of the Haytians* (1877) | PD [V-doc] | yes | ~100+ proverbs | Rhymes & tales (already backlogged) | all | S | **P1** |
| Fables / poems | Sylvain, *Cric? Crac!* (1901); Durand, *Choucoune* (1883) | PD (authors d. 1925, 1906) [I] | yes | ~50 fables [I] | Rhymes & tales, levelled retellings in modern spelling (ours) | all | M (find scan) | **P1** |
| Folk tales | Parsons, *Folk-Lore of the Antilles* vols 1–3 (1933, 1936, 1943), archive.org `parsons-antilles-1` etc., tagged Public Domain Mark [V] | **fails the strict 1930 rule**; renewal status unchecked [I] | lawyer | 3 vols | hold; use oral recordings instead | — | — | P2 (lawyer) |
| VOA archive | VOA Kreyòl https://www.voanouvel.com/ [V 200, Kreyòl text]; YouTube `@voakreyol` 127K [V] | PD [V-doc] | yes | **16,640 videos** 2015–2025, frozen [V-doc] | self-host clips + transcripts; news text | B1+ | M | **P1** |
| Lookalike | "Voa Lakay" `@VoaLakay` 544K [V] | **not shown to be VOA**; voalakay.com is a lapsed domain [V-doc open-archives] | — | — | exclude until proven | — | — | — |
| News / TV | Radio Télévision Caraïbes `@rtvchaiti94.5-22` 570K; TELE GINEN 323K; Metropole Tele 209K; News Haiti TV 147K; Le Nouvelliste `@lenouvelliste` 102K (French) [V] | embed | yes | large | embed (language check per clip: much is French) | B1–C1 | S | P1 |
| News (text) | Le Nouvelliste https://lenouvelliste.com/ (French [V word check]); Ayibopost https://ayibopost.com/ (JS page; Kreyòl share unmeasured); Haïti Liberté (403 to script) | outlet terms | seeds | — | news agent seeds; **retell in Kreyòl** | B1 | S | P1 |
| Music | Roody Roodboy `@RoodyRoodboy` 1.15M; Wyclef Jean 879K; BICtizondife 128K; KAI 109K; T-Vice `@vice2k` 108K; Sweet Micky 79.2K (ex-president: political, label); Boukman Eksperyans 25.3K; Lakou Mizik 4.54K [V] | embed | yes | large | embed (music) | A2–C1 | S | **P1** |
| Comedy / film | Regis Skits `@regisskits8531` 540K; Amizman 173K; Timal Procēs 53.5K; Haitian Telenovelas LLC 18.8K [V] | embed; rights to confirm | yes | medium | embed | B1–C1 | S | P1 |
| Learning / diaspora | Learn Haitian Creole Aprann Kreyòl Ayisyen 11.5K; Authentic Haitian Creole 5.95K; Creole For Littles 5.88K (kids) [V] | embed | yes | small | A1–A2; partners | A1–A2 | S | P1 / outreach |
| Kids | Timoun Célie 5.36K; Planèt Timoun 414 [V] | made for kids | Kids only | tiny | Kids allowlist | kids | S | P2 |
| Education video | MIT-Haiti Initiative (Kreyòl STEM) | **CC BY-NC-SA** on video credits [I, secondary] | no | dozens [I] | outreach | B2 | — | outreach |
| Encyclopedia | Haitian Creole Wikipedia: 72,150 articles [V meta] (many bot stubs [I]) | CC BY-SA | yes | — | glossary only | — | — | P2 |
| Radio / podcast | VOA Kreyòl feeds (PD, archive); RFI Journal d'Haïti (French) [V-doc] | — | VOA yes | — | VOA only | — | — | P1 (VOA) |

### 3.2a Rhymes & tales starter

- Proverbs from Bigelow 1877 (already in `rhymes/ht.json` [V-doc]); add well-known ones only when a
  PD printed source is found (e.g. "Dèyè mòn gen mòn", "Piti piti zwazo fè nich li") [I].
- Sylvain's *Cric? Crac!* fables (1901): one fable per video, original spelling shown as printed,
  our modern spelling beside it [I].
- *Choucoune* (Durand, 1883): recite the poem; do not use the 1957 English "Yellow Bird" lyric [I].
- Bouki ak Ti Malis: recorded tellings (§3.4), until Parsons clears the lawyer.

### 3.3 Gaps and workaround

No ASb books, storybook audio missing, Kreyòl news text thin, Bouki and Malice lacks a clean PD
text. Workarounds: record the 40 Storybooks Haiti texts (native voice, CC BY back to the project);
VOA Kreyòl archive as the "news" and long-listening backbone; **record Bouki ak Ti Malis tellings
by Haitian storytellers under a release** (oral tradition is not anyone's copyright, but a given
telling is) [I]; Sylvain's fables in our own modern spelling.

### 3.4 Top 5 actions

1. Ingest Storybooks Haiti (29 CC BY) and record native audio for them.
2. VOA Kreyòl pilot (16,640 PD videos) behind the rights gate.
3. Rhymes & tales: Bigelow proverbs (in progress), Sylvain fables, *Choucoune*; locate a 1901 scan.
4. Commission 10 Bouki ak Ti Malis tellings from a storyteller (diaspora Miami/NY/Montréal).
5. Seed kompa/rasin and Haitian TV; outreach to MIT-Haiti and Global Storybooks.

---

## 4. Jamaican Patwa (Jamaican Creole)

### 4.1 Culture-first picks

- **Anansi stories** ("Annancy") are Jamaica's folk core; **Jekyll's *Jamaican Song and Story*
  (1907)** prints Annancy stories, digging sings and ring tunes in dialect; Project Gutenberg #35410
  [V]; Jekyll d. 1929, so Tier A.
- **Claude McKay's dialect poems** (*Constab Ballads* 1912, archive.org NOT_IN_COPYRIGHT [V];
  *Songs of Jamaica* 1912 [I]); McKay d. 1948: Tier A.
- **Ring games and mento/folk songs** ("Brown Girl in the Ring", "Linstead Market", "Day-O"): the
  traditional words are PD, but famous recordings and arrangements are not; use Jekyll's printed
  versions and our own performance [I].
- **Louise Bennett (Miss Lou)** is the national voice of Patwa: copyrighted (d. 2006): link and
  partner, never reuse [I]. Beckwith's *Jamaica Anansi Stories* (1924) is PD in the US but fails
  the strict rule (d. 1959) until 2030 [V item; rule V-doc].
- Reggae and dancehall (channels in `jam.md` §3.1 [V-doc]); proverbs ("Wha sweet nanny goat a go
  run him belly") are traditional [I].

### 4.2 Sources

| Type | Source | Licence / terms | Commercial? | Volume | Use | Aud. | Effort | Prio |
|---|---|---|---|---|---|---|---|---|
| Storybooks | Storybooks Jamaica https://global-asp.github.io/storybooks-jamaica/ | 29/40 CC BY [V] | BY yes | **40 stories in Jamaican Creole, 0 audio** [V] | rewrite + our audio | A1–A2, kids | S + recording | **P1** |
| Storybooks | ASb / StoryWeaver | — | — | 0 / 0 [V] | — | — | — | — |
| Folk tales | Jekyll 1907 (Gutenberg #35410; archive.org `jamaicansongand00jekygoog`) [V] | PD | yes | 50+ stories and songs [I] | Rhymes & tales; Anansi retellings | all | S | **P1** |
| Poems | McKay, *Constab Ballads* 1912 (`constabballads00mckarich`) [V]; *Songs of Jamaica* 1912 [I] | PD | yes | ~80 poems | Rhymes & tales (B2 recitation) | adult | S | P2 |
| Folk tales (held) | Beckwith, *Jamaica Anansi Stories* 1924 (`jamaicaanansisto00beck`, UConn "not claimed or not renewed") [V] | US PD; strict rule fails until 2030 | US only | 150+ tales [I] | hold (owner decision 5) | — | — | P2 |
| Encyclopedia | Jamaican Wikipedia: 1,721 articles [V meta] | CC BY-SA | yes | small | glossary, spelling reference (Cassidy–JLU) | — | S | P2 |
| News | Gleaner `@JamaicaGleaner` 272K [V] and others in `jam.md` §3.3 [V-doc] | English press | seeds | — | retell in Patwa (`source_language: en`) | B1 | S | P1 |
| Video | Comedy, vlogs, music, kids: `jam.md` §3.1 [V-doc]; films: JAMMIWOOD 113K, RICHARD BROWN FILMS 307K [V] | embed | yes | large | embed | A2–C1 | S | **P1** |
| Podcasts | *Talk to mi nice*, The Yaadman Podcast [V-doc jam.md §3.5] | creator terms | partnership | small | outreach | B2+ | — | outreach |

### 4.2a Rhymes & tales starter

- Anansi and Tiger stories, digging sings and ring tunes as printed by Jekyll 1907 [V book; titles
  to extract].
- Ring games ("Brown Girl in the Ring", "Linstead Market", "Mango Walk", "Hill an' Gully Rider"):
  use only a version printed by Jekyll or another PD source; our own tune performance [I].
- McKay dialect poems (1912) for B2 recitation [V/I].

### 4.3 Gaps and workaround

No storybook audio, little written Patwa, no Patwa news. Workarounds: record Storybooks Jamaica
(40) with a native voice; Anansi from Jekyll; English Jamaican news retold in Patwa; partner with
UWI's Jamaican Language Unit for spelling review [I].

### 4.4 Top 5 actions

1. Ingest Storybooks Jamaica (29 CC BY) + record audio.
2. Rhymes & tales: 10 Anansi stories and 5 ring tunes from Jekyll 1907.
3. Seed comedy and dancehall/reggae channels (jam.md list).
4. Patwa news retellings from Gleaner/Observer (credit, date).
5. Outreach: Jamaican Language Unit (UWI), Patwa teachers (Chat Patwah, Shan's Patwa Academy).

---

## 5. Nigerian Pidgin (Naijá)

### 5.1 Culture-first picks

- **Skit comedy** (Mark Angel, Sabinus, Brain Jotter, Taaooma) and **Nollywood** characters: the
  strongest viral material [V-doc `pcm.md` §3.1].
- **BBC News Pidgin**: real daily news in Naijá (web, no YouTube channel found today [V search]).
- **Fela Kuti** (Afrobeat's Pidgin classics) and today's Afrobeats/street-pop hooks.
- **Tortoise tales** (Mbe/Ijapa) and moonlight stories are told in Pidgin, but printed PD versions
  are in English: **Dayrell, *Folk Stories from Southern Nigeria* (1910)** [V archive.org
  `cu31924029908062`; Dayrell d. 1917] and Barker, *West African Folk-tales* (1917) [V
  `westafricanfolkt00barkrich`, NOT_IN_COPYRIGHT]: **retell them in Pidgin (our text, PD source)**.
- Wazobia FM call-ins and street vox pops.

### 5.2 Sources

| Type | Source | Licence / terms | Commercial? | Volume | Use | Aud. | Effort | Prio |
|---|---|---|---|---|---|---|---|---|
| Storybooks | Storybooks Nigeria, Nigerian Pidgin https://global-asp.github.io/storybooks-nigeria/ | CC BY (all 7 BY) [V] | yes | **7 of 40, 0 audio** [V] | rewrite + our audio | A1, kids | S | P1 |
| Storybooks | ASb "Pidgin English (Nigeria)" | 12 BY + 1 NC approved, 5 BY unapproved [V] | BY yes | 18 [V] | rewrite | A1–A2 | S | **P1** |
| News | BBC News Pidgin https://www.bbc.com/pidgin [V 200] | BBC terms: feeds, metadata and "computer analysis" need a licence [V-doc podcasts-radio] | outlet terms | daily | news agent seed (facts, own retelling); outreach for text licence | B1 | S | **P1** |
| Folk tales | Dayrell 1910; Barker 1917 [V items] | PD | yes | ~60 tales | Pidgin retellings (Rhymes & tales) | all | M | P1 |
| Video | comedy, film, music, learning, radio: `pcm.md` §3.1–3.5 [V-doc]; Nollywood: Nollywoodpicturestv 3.02M, Maurice Sam TV 2.93M, FAAN TV 1.44M [V] | embed | yes | very large | embed (measure Pidgin share per clip) | A2–C1 | S | **P1** |
| Radio | Wazobia FM `@WazobiaFM` 72K [V] | embed; audio needs permission | — | daily | embed; outreach | B1–C1 | — | outreach |
| Encyclopedia | Naijá Wikipedia: 1,743 articles [V meta] | CC BY-SA | yes | small | glossary | — | S | P2 |
| Kids | `pcm.md` §3.1: Pidgin kids' content barely exists [V-doc] | — | — | — | own Rhymes & tales | kids | M | P2 |

### 5.2a Rhymes & tales starter

- Tortoise tales retold in Pidgin from Dayrell 1910 and Barker 1917 (the source line cites the
  English PD book; the Pidgin text is ours, native-reviewed) [I].
- Moonlight-story call-and-response openings and Pidgin proverbs: record from speakers [I].

### 5.3 Gaps and workaround

Text is thin (BBC Pidgin aside) and kids content is missing. Workarounds: ASb + Storybooks Nigeria
(up to 24 CC BY), recorded; Pidgin retellings of PD Nigerian tales; translate more of the 40-story
set into Pidgin (33 missing) with audio.

### 5.4 Top 5 actions

1. Ingest ASb Pidgin (17 CC BY) + Storybooks Nigeria (7) and record audio.
2. Seed skit comedy and Nollywood channels with a per-clip Pidgin-share check.
3. BBC News Pidgin as the main news seed; ask the BBC about a text licence (§13).
4. 10 tortoise-tale retellings in Pidgin from Dayrell/Barker.
5. Translate the missing 33 Global Storybooks stories into Pidgin (§13).

---

## 6. Somali

### 6.1 Culture-first picks

- **Poetry is the national art** (gabay, geeraar, buraambur); modern poets (Hadraawi, d. 2022) are
  copyrighted; recitation channels in `so.md` §3.1 [V-doc]. Early texts: **Schleicher's
  *Somali-Texte* (1900)** [V archive.org `somalitexte00schlgoog`, NOT_IN_COPYRIGHT].
- **Proverbs (maahmaah)** and **Dhegdheer** (the cannibal-woman tale), **Wiil Waal**, **Cigaal
  Shiidaad** trickster tales: traditional, retell from oral tellers [I].
- **Somali music** (Waaberi era, Nimco Happy) and huge news TV on YouTube [V-doc].
- Strong diaspora pull (Minneapolis, London): heritage kids.

### 6.2 Sources

| Type | Source | Licence / terms | Commercial? | Volume | Use | Aud. | Effort | Prio |
|---|---|---|---|---|---|---|---|---|
| Storybooks + audio | Global Storybooks Somali (Storybooks African Languages https://storybooksafricanlanguages.net/stories/so/, also the Kenya, Minnesota, Québec and Danmark sites) | 29/40 CC BY [V] | BY yes | **40 stories, 40 with audio** [V] | self-host text+audio | A1–A2, kids | S | **P1** |
| Storybooks | ASb Somali | 59 BY + 11 NC approved; 12 BY + 10 NC unapproved [V] | BY yes | 92 [V] | rewrite | A1–B1 | S | **P1** |
| Storybooks | StoryWeaver | — | — | 0 under names tried [V] | — | — | — | — |
| Texts | Schleicher 1900 [V] | PD | yes | 1 book | Rhymes & tales source (old spelling, native check) | adult | M | P2 |
| VOA archive | VOA Somali | PD [V-doc] | yes | 4,321 videos (much radio) [V-doc] | self-host | B1+ | M | **P1** |
| News / video / music / kids / learning | `so.md` §3 (BBC Somali, VOA Somali `@VOASomali` 639K, Astaan, Universal, Somali Kids, Afsomali101…) [V-doc] | embed; outlet terms | yes | large | embed; news seeds | A1–C1 | S | **P1** |
| Radio | Radio Ergo (humanitarian Somali radio) | no reuse statement found (site behind a bot check) [V] | ask | daily | outreach | B1 | — | outreach |
| Podcasts | SBS Somali (licence), VOA Somali feeds (PD archive) [V-doc] | — | VOA yes | — | VOA | B1 | S | P1 |
| Encyclopedia | Somali Wikipedia: 14,198 [V meta] | CC BY-SA | yes | — | B2 reading | B2 | S | P2 |

### 6.2a Rhymes & tales starter

- Dhegdheer, Wiil Waal, Cigaal Shiidaad: recorded tellings by Somali storytellers [I].
- Maahmaah (proverbs): from Schleicher 1900 where present, else recorded speakers [I].
- Classic poetry stays on official recitation channels (copyrighted modern poets).

### 6.3 Gaps and workaround

Few gaps for adults; thin for folk text and comedy. Workarounds: Global Storybooks Somali with
audio is ready-made; record Dhegdheer/Wiil Waal tellings and proverb sets with Somali storytellers.

### 6.4 Top 5 actions

1. Ingest Global Storybooks Somali (40 with audio, CC BY filter) and ASb (71 CC BY).
2. VOA Somali archive pilot.
3. Seed BBC/VOA Somali and the news/TV channels with balance labels (`so.md` §6).
4. Rhymes & tales: proverb set + 3 classic tales recorded from tellers.
5. Outreach: Radio Ergo (reuse), SBS (licence), Somali learning creators.

---

## 7. Twi (Akan: Asante, Akuapem; Fante for recognition)

### 7.1 Culture-first picks

- **Anansesɛm** (Kwaku Ananse stories): the world's Anansi tradition starts here. **Rattray,
  *Akan-Ashanti Folk-tales* (1930)**, Twi text with English, archive.org `akanashantifolkt0000ratt`
  [V]; Rattray d. 1938, published 1930: passes the strict rule at its edge [I].
- **Proverbs (mmɛbusɛm)**: Rattray's ***Ashanti Proverbs* (1916)**, translating Christaller's 1879
  collection [V archive.org, 4 scans]: a ready-made proverb deck.
- **Kumawood** films (Akrobeto, Lil Win), Akabenezer skits, highlife, hiplife and Twi gospel
  [V-doc `tw.md` §3.1]; **adinkra** symbols and day names (Kwame, Akosua…).
- Children's songs ("Sansa Kroma", traditional) [I].

### 7.2 Sources

| Type | Source | Licence / terms | Commercial? | Volume | Use | Aud. | Effort | Prio |
|---|---|---|---|---|---|---|---|---|
| Storybooks | ASb Asante Twi / Akuapem Twi / Fante | Asante 75 BY approved (+3 BY unapproved); Akuapem 30 BY (+1); Fante 36 BY + 4 NC [V] | BY yes | **79 / 31 / 43** [V] | rewrite | A1–A2 | S | **P1** |
| Storybooks | StoryWeaver Asante 19, Akuapem 11, Fante 18 [V] | CC BY 4.0 [I] | yes | 48 | rewrite | A1 | S | P1 |
| Storybooks | Storybooks Ghana https://global-asp.github.io/storybooks-ghana/ (codes `tw-asan`, `tw-akua`) | CC BY [V] | yes | Asante 4, Akuapem 2 of 40; **0 audio** [V] | rewrite; translate rest | kids | S | P1 |
| Folk tales | Rattray 1930 [V]; *Ashanti Proverbs* 1916 [V] | PD [I] | yes | ~70 tales [I]; ~830 proverbs [I] | Rhymes & tales; proverb cards | all | M (old spelling) | **P1** |
| Video | Kumawood, comedy, news TV (Adom, UTV), music, kids, learning: `tw.md` §3.1 [V-doc]; AKROBETO OFFICIAL TV 169K; AKAN CLAN TWI MOVIES 155K (aggregator? check) [V] | embed | yes | large | embed | A1–C1 | S | **P1** |
| Storytelling | Kwabena Antwi-Boasiako `@Scriptlessness` 24.6K (anansesɛm in Twi) [V-doc] | embed; partner | yes | medium | embed; creator partner | B1–B2 | S | P1 |
| News | Akan Kaseɛbɔ https://akannews.com/ (406 to script today [V]; Twi text [V-doc]); Adom TV; GhanaWeb TV *Asemsebe* [V-doc] | outlet terms | seeds | small | news seeds; retell English Ghanaian news | B1–B2 | S | P1 |
| Courses | FSI Twi; Peace Corps Twi (Live Lingua) [V listing] | US gov PD [I abroad] | yes | 2 | drill audio | A1 | M | P2 |
| Encyclopedia | Twi Wikipedia: 4,749 [V meta] | CC BY-SA | yes | small | glossary | — | S | P2 |

### 7.2a Rhymes & tales starter

- How Ananse got the Sky God's stories, and other Rattray 1930 tales [I: confirm in the scan].
- Proverbs from *Ashanti Proverbs* 1916 (e.g. the "no one shows a child the Supreme Being" type)
  [I].
- "Sansa Kroma" and other traditional children's songs, our own performance [I].

### 7.3 Gaps and workaround

Twi text and podcasts are thin; storybook audio missing. Workarounds: 109 Asante/Akuapem CC BY
ASb books (largest Twi text source) with recorded audio; Rattray's proverbs and tales in modern
orthography (ours); talk shows and radio-on-YouTube as the podcast slot.

### 7.4 Top 5 actions

1. Ingest ASb Asante + Akuapem (109 CC BY) and StoryWeaver (30); record audio for the A1 ones.
2. Proverb deck from *Ashanti Proverbs* (1916) with native review.
3. 10 Anansesɛm from Rattray 1930 as Rhymes & tales.
4. Seed Kumawood/comedy/news per `tw.md`.
5. Outreach: anansesɛm storytellers, Akan Kaseɛbɔ, Adom/UTV clip licence.

---

## 8. Cape Verdean Creole (Kabuverdianu, Kriolu)

### 8.1 Culture-first picks

- **Morna** (Cesária Évora; UNESCO 2019 [I]), **funaná** and **batuku**: music is the whole
  doorway [V-doc `kea.md` §3.4].
- **Eugénio Tavares** (d. 1930) wrote the classic Kriolu mornas ("Hora di bai"); he is PD by death
  date, but many texts were first printed in the 1932 collection *Mornas: cantigas crioulas*: check
  each poem's first publication against the 1930 cutoff [I].
- **Ti Lobo and Txibinhu** trickster tales [I]; **Parsons, *Folk-Lore from the Cape Verde
  Islands* (1923)**, recorded from Cape Verdean immigrants in New England, archive.org
  `folklorefromcape01pars` [V]; Parsons d. 1941: Tier A. Whether it prints Kriolu originals is [I].
- Diaspora (Boston, Lisbon, Rotterdam) and Portuguese speakers: a big second audience.

### 8.2 Sources

| Type | Source | Licence / terms | Commercial? | Volume | Use | Aud. | Effort | Prio |
|---|---|---|---|---|---|---|---|---|
| Storybooks | ASb Kabuverdianu (incl. Book Dash titles) | CC BY 4.0, all unapproved [V] | yes | **5** [V] | rewrite | A1 | S | P1 |
| Storybooks | StoryWeaver Kabuverdianu | CC BY 4.0 [I] | yes | 4 [V] | rewrite | A1 | S | P1 |
| Folk tales | Parsons 1923 [V] | PD | yes | 2 vols [I] | Rhymes & tales (Ti Lobo) | all | M | **P1** |
| Poems / songs | Tavares mornas | PD only if first published ≤1930 [I] | per poem | ~dozens | Rhymes & tales (our performance) | adult | M | P2 |
| Course | Peace Corps Kriolu (Live Lingua) [V listing] | US gov PD [I] | yes | 1 | lesson ideas, drills | A1 | S | P2 |
| Music / video / news | `kea.md` §3 (Nelson Freitas, Cesária Évora, Mayra Andrade, RTC `@rtc.caboverde` 117K [V]…) [V-doc] | embed; Portuguese-language press | yes | music deep, other thin | embed; retell Portuguese news in Kriolu | A2–C1 | S | **P1** |
| Wikipedia | none (kea not in the Wikipedia list) [V] | — | — | — | — | — | — | — |

### 8.2a Rhymes & tales starter

- Ti Lobo and Txibinhu tales from Parsons 1923 [I: confirm Kriolu texts in the scan].
- Tavares mornas only where first publication ≤1930 is proven; otherwise music-type embeds [I].
- Batuku and funaná are music-type content (official uploads) [I].

### 8.3 Gaps and workaround

Almost no written Kriolu, no kids content, no Kriolu news. Workarounds: music as the core feed;
Parsons' tales retold; translate the Global Storybooks 40 into Santiago Kriolu with audio (§13);
Portuguese-language Cape Verdean news retold in Kriolu.

### 8.4 Top 5 actions

1. Seed funaná/morna/batuku official channels (music type).
2. Ingest ASb (5) + StoryWeaver (4) Kabuverdianu.
3. Ti Lobo tales from Parsons 1923 for Rhymes & tales.
4. Commission the 40-story set in Kriolu with audio.
5. Outreach: RTC (clip licence), Kriolu learning creators (`kea.md` §3.1).

---

## 9. Hausa

### 9.1 Culture-first picks

- **Kannywood** (Kano film; *Labarina* on Saira Movies, 2.25M) and AREWA24 [V-doc `ha.md` §3.1].
- **Tatsuniya** folk tales ("Ga ta nan, ga ta nanku"), riddles (kacici-kacici), proverbs
  (karin magana): PD collections are rich: **Rattray, *Hausa Folk-lore, Customs, Proverbs* (1913)**
  [V `hausafolklorecus01rattuoft`, NOT_IN_COPYRIGHT], **Robinson, *Specimens of Hausa Literature*
  (1896)** and **Fletcher, *Hausa Stories and Riddles* (1908)** [V items]; Edgar's *Litafi na
  Tatsuniyoyi na Hausa* (1911–13) [I: only 1960s translations found on archive.org].
- **Abubakar Imam's *Magana Jari Ce*** (1937) is the Hausa children's classic: copyrighted [I].
- Hausa music (Kannywood soundtracks), BBC Hausa radio culture.

### 9.2 Sources

| Type | Source | Licence / terms | Commercial? | Volume | Use | Aud. | Effort | Prio |
|---|---|---|---|---|---|---|---|---|
| Storybooks | ASb Hausa (Nigeria) + Hausa (Niger) | Nigeria 59 BY + 3 NC approved, 43 BY + 2 NC unapproved (+15 more under variant spellings, all BY); Niger 18 BY + 1 NC [V] | BY yes | **~140** [V] | rewrite | A1–A2 | S | **P1** |
| Storybooks | StoryWeaver Hausa | CC BY 4.0 [I] | yes | 40 [V] | rewrite | A1 | S | P1 |
| Storybooks | Storybooks Nigeria / Ghana, Hausa | CC BY [V] | yes | 6 of 40, 0 audio [V] | rewrite | kids | S | P2 |
| Folk tales | Rattray 1913 (2 vols, Ajami + romanised); Robinson 1896; Fletcher 1908 [V] | PD | yes | hundreds of tales, proverbs, riddles [I] | Rhymes & tales; riddle game | all | M | **P1** |
| VOA archive | VOA Hausa `@VOAHausa` 115K [V] | PD [V-doc] | yes | 7,302 videos [V-doc] | self-host | B1+ | M | **P1** |
| News / video / music | BBC News Hausa `@BBCHausaOfficial` 752K [V]; Kannywood, music, kids: `ha.md` §3 [V-doc]; Official Kannywood 270K [V] | embed; outlet terms | yes | large | embed; news seeds | A1–C1 | S | **P1** |
| Wikipedia | Hausa Wikipedia: 122,536 [V meta] | CC BY-SA | yes | large | B2 reading | B2 | S | P2 |
| Courses | FSI Hausa, Peace Corps Hausa [V listing] | US gov PD [I] | yes | 2 | drills | A1 | M | P2 |

### 9.2a Rhymes & tales starter

- Gizo (the spider) tales and other tatsuniya from Rattray 1913 and Fletcher 1908 [I: titles to
  extract].
- Kacici-kacici (riddles) as a guess-the-answer card; karin magana from Rattray [I].
- The tatsuniya opening and closing formulas as a pronunciation hook [I].

### 9.3 Gaps and workaround

Comedy and learner content are thin; Kannywood uploads include re-uploads. Workarounds: tatsuniya
from PD collections (best Rhymes & tales supply in this group after Swahili); official Kannywood
channels only.

### 9.4 Top 5 actions

1. Ingest ASb Hausa (~135 CC BY) + StoryWeaver (40).
2. Tatsuniya and riddle series from Rattray/Robinson/Fletcher (native check of old spelling).
3. VOA Hausa archive pilot.
4. Seed BBC Hausa, Kannywood, AREWA24 per `ha.md`.
5. Outreach: Kannywood producers (Saira Movies) for clip licences in marketing.

---

## 10. Amharic

### 10.1 Culture-first picks

- **Teret (tales) and mesale (proverbs)**, **qene** "wax and gold" double meanings, the **Fidel**
  script itself as a learning hook.
- **Ethiopian music** (Teddy Afro, tizita, Ethio-jazz), **short-film/drama channels** (fermata tube
  366K, KURA TUBE 170K, ACHIR FILM 130K, DIR 145K [V]).
- Modern classics (*Fiqir Iske Meqabir*, 1968) are copyrighted [I]. Pre-1930 Amharic texts found
  on archive.org are grammars and readers (Armbruster's *Initia Amharica* 1908–20) [V items].
- Ye Ethiopia Lijoch TV for kids [V-doc `am.md`].

### 10.2 Sources

| Type | Source | Licence / terms | Commercial? | Volume | Use | Aud. | Effort | Prio |
|---|---|---|---|---|---|---|---|---|
| Storybooks + audio | Global Storybooks Amharic (Storybooks African Languages, also Swahili/Kenya/Jamaica/Minnesota sites) | 29/40 CC BY [V] | BY yes | **40 stories, 39 with audio** [V] | self-host text+audio | A1–A2, kids | S | **P1** |
| Storybooks | ASb Amharic | 179 BY + 11 NC approved; 104 BY + 2 NC unapproved [V] | BY yes | **297** [V] | rewrite | A1–B1 | S | **P1** |
| Storybooks | StoryWeaver Amharic | CC BY 4.0 [I] | yes | 110 [V] | rewrite | A1–A2 | S | P1 |
| News (open) | Global Voices Amharic https://am.globalvoices.org/ [V 200] | CC BY [V-doc] | yes | small | rewrite | B1+ | S | P2 |
| VOA archive | VOA Amharic | PD [V-doc] | yes | **12,235 videos** [V-doc] | self-host | B1+ | M | **P1** |
| News / video / music | BBC News Amharic `@BBCNewsAmharic` 150K [V]; EBC, Fana, DW Amharic, music, kids: `am.md` §3 [V-doc]; drama channels above [V] | embed; outlet terms | yes | large | embed; news seeds with balance | A1–C1 | S | **P1** |
| Podcasts | DW Amharic, SBS Amharic feeds (licence); VOA (PD) [V-doc] | — | VOA yes | — | VOA | B1 | — | P1 (VOA) |
| Wikipedia | Amharic Wikipedia: 15,753 [V meta] | CC BY-SA | yes | — | B2 reading | B2 | S | P2 |
| Courses | FSI Amharic, Peace Corps Amharic [V listing] | US gov PD [I] | yes | 2 | drills, Fidel audio | A1 | M | P2 |

### 10.2a Rhymes & tales starter

- Teret recorded from tellers, with the traditional opening formula as the hook [I].
- Proverbs (ምሳሌ) recorded from speakers; Fidel-spelling cards from them [I].
- Qene "wax and gold" lines are C1 marketing content, not A1 [I].

### 10.3 Gaps and workaround

No PD folk-tale collection found in Amharic script; politics needs balance. Workarounds: ASb's 283
CC BY books are the largest Amharic children's corpus available; record teret and proverb sets
with Ethiopian storytellers; ASb/Global Storybooks audio for A1 listening.

### 10.4 Top 5 actions

1. Ingest Global Storybooks Amharic (39 audio) + ASb (283 CC BY) + StoryWeaver (110).
2. VOA Amharic archive pilot (largest African VOA set after Kreyòl).
3. Fidel pronunciation cards from storybook audio and FSI/Peace Corps.
4. Rhymes & tales: proverbs and teret recorded with tellers.
5. Seed news with state/independent/diaspora balance labels (`am.md` §6).

---

## 11. isiZulu

### 11.1 Culture-first picks

- **Izinganekwane** (folk tales: Chakijana the trickster, the girl and the cannibal), **izaga**
  (proverbs), **izibongo** (praise poetry): **Callaway, *Nursery Tales, Traditions, and Histories of
  the Zulus* (1868)**, isiZulu with English, archive.org (4 scans) [V]; Callaway d. 1890.
- **Music**: maskandi, isicathamiya (Ladysmith Black Mambazo), amapiano/gqom hooks ("Jerusalema"),
  gospel [V-doc `zu.md` §3.4]. Solomon Linda's "Mbube" is copyrighted (famous case) [I].
- **TV drama** (Uzalo, Shaka iLembe) via broadcasters' own channels only; MDM sketch comedy.
- **Book Dash** (South Africa): open picture books in all official languages, CC BY 4.0 [I,
  secondary: bookdash.org library page via search].

### 11.2 Sources

| Type | Source | Licence / terms | Commercial? | Volume | Use | Aud. | Effort | Prio |
|---|---|---|---|---|---|---|---|---|
| Storybooks | ASb isiZulu | 163 BY + 31 NC + **73 with no licence string** approved; 129 BY + 9 NC unapproved [V] | BY yes | **405** [V] | rewrite (BY only; hand-check the 73) | A1–B1 | S | **P1** |
| Storybooks | StoryWeaver isiZulu | CC BY 4.0 [I] | yes | 76 [V] | rewrite | A1–A2 | S | P1 |
| Storybooks | Storybooks African Languages, Zulu https://storybooksafricanlanguages.net/stories/zu/ | CC BY filter [V] | yes | 28 of 40 text, **5 audio** [V] | self-host | kids | S | P1 |
| Storybooks | Book Dash https://bookdash.org/books/ | CC BY 4.0 [I secondary] | yes | "817 books across eleven SA languages" (all languages) [I] | rewrite | kids | S | **P1** |
| Folk tales | Callaway 1868 [V] | PD | yes | ~50 tales [I] | Rhymes & tales | all | M (old orthography) | **P1** |
| News | Isolezwe, Ilanga, Vuk'uzenzele (`zu.md` §3.3; Vuk'uzenzele https://www.vukuzenzele.gov.za/ [V 200]); no BBC isiZulu [V-doc] | outlet terms; SA state copyright for Vuk'uzenzele [I] | seeds | daily | news seeds | B1–B2 | S | P1 |
| Video | SABC Izindaba `@SABCIzindaba` 180K [V]; Ukhozi FM TV, Mzansi Magic, maskandi, comedy, kids: `zu.md` §3.1 [V-doc] | embed | yes | large | embed | A1–C1 | S | **P1** |
| Wikipedia | isiZulu Wikipedia: 13,127 [V meta] | CC BY-SA | yes | — | B2 | B2 | S | P2 |
| Course | Peace Corps Zulu [V listing] | US gov PD [I] | yes | 1 | drills, click sounds | A1 | S | P2 |

### 11.2a Rhymes & tales starter

- Chakijana and other izinganekwane from Callaway 1868 (isiZulu printed beside English) [V book;
  I titles].
- "Thula baba" lullaby and "Shosholoza" (traditional), our own performance; never "Mbube" [I].
- Izaga (proverbs) from Callaway or recorded speakers [I].

### 11.3 Gaps and workaround

Podcasts and isiZulu-only vlogs are thin; storybook audio scarce. Workarounds: ASb + Book Dash as
the text core; Ukhozi FM studio video as the podcast slot; record audio for the A1 books.

### 11.4 Top 5 actions

1. Ingest ASb isiZulu (292 CC BY; resolve the 73 unlabelled) + StoryWeaver (76) + Book Dash.
2. Izinganekwane and izaga from Callaway 1868 for Rhymes & tales.
3. Seed SABC Izindaba, Ukhozi FM TV, maskandi, MDM per `zu.md`.
4. Click-consonant pronunciation cards from storybook audio.
5. Outreach: Book Dash, Nal'ibali (licence [I]), SABC/Ukhozi FM clip licence.

---

## 12. Method and measurements (8 December 2026)

### 12.1 African Storybook counts and licences

- The book list was read from `https://www.africanstorybook.org/booklistjs.php` (13,354 entries;
  12,856 parsed). Each entry's `other` field ends with the level and the language name ("approved
  first words Kiswahili"); `approved` is ASb's own flag. Home page today: **262 languages, 5,513
  storybooks, 9,135 translations** [V].
- For every book in the 11 languages (1,773 ids), the reader endpoint
  `POST https://www.africanstorybook.org/read/readbook.php` (id, d=0, a=0) was read and its
  "Creative Commons: …" line taken: **1,587 CC BY 4.0, 108 CC BY-NC 3.0, 2 CC BY-NC 4.0, 76 none
  found** [V]. No reader page carried audio.
- Terms (https://www.africanstorybook.org/terms.php) [V]: stories are "openly licensed … read,
  download, print, copy, adapt and translate … without asking for permission"; NC stories add "you
  will not make a profit out of the sale of the stories" (refuse those).
- **No official API or bulk export**: the list endpoint is the site's own; ask Saide for an export
  before building on it (§13).

### 12.2 Global Storybooks

The portal https://globalstorybooks.net/ lists 50+ sites on `global-asp.github.io` [V]. For each
language the 40 story ids were read from the site's home page and each
`/stories/<code>/<id>/` page fetched: "text" = page exists, "audio" = page has an `.mp3` `<audio>`
[V]. Codes: `sw`, `so`, `am`, `zu` (storybooksafricanlanguages.net), `ht`, `jam`, `pcm`, `ha`,
`tw-asan`, `tw-akua`. Licence per story is printed on the page ("This work is licensed under a
Creative Commons Attribution 3.0 International License") [V]. Audio files live on
`globalstorybooks.net/media/audio/...`; their licence is not stated separately [I: follows the
story]. Images: `raw.githubusercontent.com/global-asp/gsn-imagebank/` [V].

### 12.3 StoryWeaver

`GET https://storyweaver.org.in/api/v1/books-search?languages[]=<name>&per_page=1` returns
`metadata.hits` without a key [V]. Names that returned hits: Kiswahili, Amharic, isiZulu, Hausa,
Asante Twi, Akuapem Twi, Fante, Lingala, Haitian Creole, Kabuverdianu. Zero for Somali (Somali,
Af-Soomaali, Soomaali), Nigerian Pidgin (4 spellings), Jamaican (4 spellings). The "Readalong"
filter (`story_type=audio`) returned 0 for Kiswahili [V]. Licence: StoryWeaver states CC BY 4.0
for stories and images [I, search snippet of storyweaver.org.in/open_content]; read-alongs NC-ND
[V-doc beyond-youtube, I].

### 12.4 Public-domain folk sources (archive.org identifiers, read via advancedsearch/metadata)

`swahilitalesast00steegoog` (Steere 1870), `AfricanAphorisms` (Taylor), `prosaundpoesiede00velt`
(Velten 1907), `nurserytalestrad00call_0` (Callaway 1868), `hausafolklorecus01rattuoft` /
`…02rattuoft` (Rattray 1913, NOT_IN_COPYRIGHT), `specimensofhausa00robirich` (1896),
`cu31924026919492` (Fletcher 1908), `ashantiproverbst00rattuoft` (1916),
`akanashantifolkt0000ratt` (1930), `jamaicansongand00jekygoog` (1907; Gutenberg #35410),
`constabballads00mckarich` (1912, NOT_IN_COPYRIGHT), `jamaicaanansisto00beck` (1924; UConn "not
claimed or not renewed"), `folklorefromcape01pars` (1923), `parsons-antilles-1/2/3` (1933–43,
Public Domain Mark by uploader), `somalitexte00schlgoog` (1900, NOT_IN_COPYRIGHT),
`cu31924029908062` (Dayrell 1910), `westafricanfolkt00barkrich` (Barker 1917, NOT_IN_COPYRIGHT),
`ToyekolaLingala` (1937), `grammaireetvoca00boecgoog` (1904) [V]. Death years are [I] unless
stated; every item still needs the per-book rights record (`read-and-library-spec.md` §6).

### 12.5 Other measurements

- Wikipedia article counts from https://meta.wikimedia.org/wiki/List_of_Wikipedias [V]: sw 141,013;
  ha 122,536; ht 72,150; am 15,753; so 14,198; zu 13,127; ln 5,363; tw 4,749; pcm 1,743; jam 1,721;
  kea and ak not found in the parts read.
- YouTube: channel-filtered search pages (`sp=EgIQAg%3D%3D`), titles, handles and subscriber text
  parsed from `ytInitialData` [V]. Searches that returned nothing parseable: "lingala comedie",
  "haitian comedy kreyol", "istwa kreyol", "bbc news somali", "isolezwe", "miss lou louise bennett",
  "kriolu musica" (not proof of absence).
- Outlet reachability by HTTP status and a rough language word-count (§1.2, §3.2) [V].
- FSI (Amharic, Hausa, Lingala, Swahili, Twi) and Peace Corps (Amharic, Hausa, Kiswahili, Kriolu,
  Twi, Zulu) listings: https://www.livelingua.com/project/fsi and
  https://www.livelingua.com/project/peace-corps ("These courses are public domain") [V]; US
  government works may still be protected abroad [I].
- Not measured: Bloom Library counts (site needs JavaScript; its datasets on Hugging Face are gated)
  [V failure]; BBC terms page (not fetchable from here; `podcasts-radio.md` quotes them [V-doc]).

---

## 13. Cross-language summary for this group

### 13.1 Strongest reusable sources (one build covers many languages)

| Source | Languages here | Licence | Access | Why it matters |
|---|---|---|---|---|
| **African Storybook** | 10 of 11 (not Haitian, Jamaican) | per book; 90% CC BY 4.0 in these languages [V] | site list + reader endpoints; no official export | The only sizeable written source for Lingala, Twi, Hausa, Somali, Pidgin; 1,587 CC BY books |
| **Global Storybooks** (global-asp on GitHub) | sw, so, am, zu, ht, jam, pcm, ha, tw | CC BY for 29 of the 40 stories [V] | static pages, GitHub raw images | **Levelled 1–5, parallel texts, ready audio for Swahili, Somali, Amharic**; Haitian and Jamaican text exists |
| **StoryWeaver** | sw, am, zu, ha, tw, ln, ht, kea | CC BY 4.0 [I] | open JSON API [V] | 540+ books; API makes it the cheapest ingest |
| **Book Dash** | zu (and other SA languages) | CC BY 4.0 [I] | downloads + source files [I] | isiZulu picture books |
| **VOA archive** | sw, ht, so, ha, am | PD [V-doc] | direct MP4/MP3 | 49,680 videos across the five; the self-host pilot |
| **Internet Archive PD folklore** | sw, zu, ha, tw, jam, kea, so, ht | PD (strict rule per book) | scans + OCR | Rhymes & tales supply for 8 languages (§12.4) |
| **FSI / Peace Corps** | sw, ln, ha, am, tw, zu, kea | US gov PD [I abroad] | PDFs + audio | Drill audio and lesson ideas where nothing else exists (Lingala, Kriolu) |
| **Wikipedia** | 10 of 11 | CC BY-SA (Tier B) | dumps | B2 reading in sw, ha, ht; glossary elsewhere |
| **Global Voices** | sw, am | CC BY [V-doc] | site | open news text |

**The NC trap is per item, not per site**: 11 of the 40 Global Storybooks stories and 110 ASb books
here are BY-NC; Ubongo and MIT-Haiti are NC [I]. The ingest gate must read the licence per item.

**The kids trap**: Swahili, Somali, Amharic, Twi and Hausa kids' YouTube is made-for-kids (Okiri
Kids only); Lingala, Haitian, Pidgin and Kriolu kids' video barely exists. Okiri Kids v1 should
lean on CC BY storybooks with audio plus our own Rhymes & tales.

### 13.2 Outreach list

| Partner | What to ask | Contact route | Prio |
|---|---|---|---|
| **Saide / African Storybook** | Bulk export with per-book licence and level; permission to contribute Okiri-funded translations and recordings back under CC BY | africanstorybook@saide.org.za [V-doc beyond-youtube §7.2] | High |
| **Global Storybooks** | Audio licence confirmation; contribute recorded audio (Haitian, Jamaican, Pidgin, Twi, Hausa) and new Lingala/Kriolu translations of the 40 | globalafricanstorybook [at] gmail [dot] com [V, site] | High |
| **Pratham Books / StoryWeaver** | API use terms, attribution format, read-along audio licence (NC-ND) | contact page [I] | Medium |
| **Book Dash** | isiZulu list and source files; attribution | bookdash.org [I] | Medium |
| **Ubongo** (Akili and Me, Ubongo Kids) | Okiri Kids licence for Swahili episodes (resources are NC-ND [I]) | ubongo.org partnership page [I] | Medium (Kids) |
| **BBC World Service** (Swahili, Hausa, Somali, Amharic, Pidgin) | Text and audio licence for levelled news; radio programmes have no RSS | BBC licensing (`podcasts-radio.md` §6) [V-doc] | Low (formal) |
| **RFI / DW / SBS** | Kiswahili, Hausa, Amharic, Somali audio licences | as `podcasts-radio.md` §6 [V-doc] | Medium |
| **Fondation Hirondelle / Radio Okapi** | Licence for "Journal lingala" bulletins (only Lingala news audio) | radiookapi.net [I] | High (Lingala) |
| **MIT-Haiti Initiative** | Commercial licence for Kreyòl STEM videos (NC-SA today [I]) | haiti.mit.edu [I] | Low |
| **Radio Ergo** (IMS) | Reuse of Somali humanitarian radio | radioergo.org [I] | Medium |
| **Wazobia FM, Ukhozi FM/SABC, RTC Cabo Verde, Adom/UTV** | Clip licences for radio-on-YouTube and audio transcription | station sites [I] | Medium |
| **Film houses** (Saira Movies, FAAN TV, Boom Films, Kumawood producers) | Marketing-clip rights; confirm official channels | YouTube "About" contact [I] | Low |
| **Learning creators** (Kiswahili With Abdulkarim, Apprendre le Lingala, Learn Haitian Creole Aprann Kreyòl, Chat Patwah, Afsomali101, LEARNAKAN, Zulu Lessons with Thando, Learn Kabuverdianu) | Okiri creators programme (transcripts, opt-in TikToks) | channel contact [I] | Medium |
| **Storytellers** (Haitian kont, Lingala, Somali, Amharic teret) | Paid recorded tellings with a release, credited | community orgs and diaspora churches [I] | High (Rhymes & tales) |
| **Jamaican Language Unit (UWI)** | Spelling review, Miss Lou estate introduction | UWI Mona [I] | Low |

### 13.3 One build order for the group

1. **Storybook ingest** (ASb + Global Storybooks + StoryWeaver, CC BY gate, per-item rights record)
   for all 11 languages: one pipeline, the largest single content gain. Measure, then filter.
2. **Audio commissioning** for the Global Storybooks 40 where audio is missing, contributed back.
3. **VOA pilot** for Kreyòl, Amharic, Swahili, Hausa, Somali.
4. **Rhymes & tales backlogs** from §12.4 (one JSON per language like `rhymes/ht.json`), plus
   recorded oral tellings where no PD text exists (Lingala, Haitian Bouki, Somali, Amharic).
5. **Seed channels** from this file and the readiness briefs; music tagged as music.
