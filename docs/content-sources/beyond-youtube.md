# Content sources beyond YouTube: video platforms, TV and film, audio, and other formats

Status: research only, 8 December 2026. Nothing is built, deployed or committed. Evidence tags as
elsewhere in `docs/`:

- **[V]**: read today at the source named, or measured today from that source's own API or
  catalogue (quotes are verbatim; URLs in §9);
- **[V-doc]**: taken from another Okiri document (named);
- **[I]**: inferred, unverified, from a search snippet or secondary source, an estimate, or my
  reading of the terms.

**This is not legal advice.** Every "allowed" below is a reading of published terms, and a lawyer
should check it before anything reaches paying users.

**What this builds on, so it is not repeated here:**

- `podcasts-radio.md`: broadcaster podcasts (BBC, Radio France, RFI, RTVE, NPR, SBS, DW) need
  licences; the licence-request order is SBS, then RFI/FMM, then DW, then BBC.
- `open-archives.md`: VOA is the open archive (public domain); self-hosting design (`ok:` items,
  R2 not Supabase egress, the media worker); Commons, Internet Archive and Europeana verdicts.
- `tiktok-embed.md`: TikTok works only through a creator opt-in, after App Store launch.
- `../music-card.md` (7 Dec): MusicKit, Spotify, Deezer and lyrics (Musixmatch, LyricFind) in
  depth. §3.2–3.3 here only update it.

---

## The short answer

| Question | Answer |
|---|---|
| Is there a YouTube-like embeddable platform a **paid** app may use without asking? | **No.** YouTube is unusual: its API terms allow commercial apps. **Dailymotion** has a good iOS Player SDK (seek, time events, playback speed 0.25–2×, subtitle-track switching) and strong French publisher channels, but its terms say embedding "for any commercial use" needs "Dailymotion's prior written approval" [V]. **Vimeo**'s developer terms say "You may not charge End Users a fee for your Application unless we expressly authorize you" [V]. |
| Public broadcasters' players (ARTE, France TV, ZDF, ARD, RTVE, RAI, TV5MONDE)? | **All non-commercial.** ARTE: no "avantage financier direct ou indirect (publicité, parrainage, abonnement…)" from embeds [V]. France TV: export of the player only for "utilisation non commerciale et personnelle effectuée par des particuliers" [V]. ZDF: no "finanziellen Vorteil (Werbung, Sponsoring, Abonnement usw.)" [V]. tagesschau API: "privaten, nicht-kommerziellen Gebrauch" only, 60 calls an hour [V]. TV5MONDE blocked our requests (403); its terms were not read [V/I]. Every one of them is a **partnership email**, not a build. |
| The exception among broadcasters? | **Their Creative Commons explainers.** tagesschau publishes ~126 "Kurzerklärt" videos under **CC BY-SA 4.0** [V]; ZDF Terra X clips are CC BY / BY-SA [I]; SRF has CC BY-SA 4.0 explainers [I]. German only, but clean and self-hostable through the `open-archives.md` pipeline. |
| TV shows and films? | **Only by licence.** Lingopie licenses catalogues from RTVE, ZDF Enterprises and Fuse Media [I], and that is the model. No streaming service has an API or partner programme open to Okiri: Netflix shut its public API in November 2014 [I], Apple's Video Partner Program is for providers distributing **their own** subscription [V], and Netflix's terms forbid robots, data mining and inserting code [V]. |
| A "companion mode" (learner watches Netflix; Okiri preps vocabulary)? | **Possible, without the dialogue.** OpenSubtitles' API is free or paid by volume [V] but grants no rights in the subtitles, which are copies or translations of copyrighted dialogue [I]. Extracting Netflix subtitles breaches its terms [V]. A lawful version uses licensed metadata and Okiri's own spoken-frequency vocabulary, not the script (§2.4). |
| Audio? | **LibriVox is the clean win.** Public domain, "anyone can use all our recordings however they wish (even to sell them)" [V]. Measured today: 22,552 books; French **324 books, ~2,450 hours**, German 878, Spanish 595, Dutch 214, Portuguese 112, Italian 93, Russian 85 [V]. Paired with Gutenberg (French 4,252 texts [V]) or Wikisource, it makes aligned read-along. **Spotify is out** (no commercial streaming apps, no sync with visuals, no ML) [V]. **Radio streams: still out** (`podcasts-radio.md`). |
| Other formats? | **Several clean, cheap ones:** Pepper&Carrot comics (CC BY 4.0, ~70 languages, but marked "AI derivation prohibited") [V]; African Storybook (262 languages, 5,513 storybooks, CC BY or BY-NC per story) [V]; StoryWeaver (books CC BY 4.0; read-along videos CC BY-NC-ND) [I]; Global Voices news (CC BY, ~54 language sites) [V]; Agencia SINC science news (Spanish, CC BY 4.0) [V]; Vikidia (French kids' encyclopedia, 46,193 articles, CC BY-SA) [V]; Lingua Libre pronunciations (French 439,877 recordings; CC BY-SA, CC0 or CC BY per file) [V]. |
| Ranked recommendation | **Build first (post-beta, clean licences):** (1) LibriVox + Gutenberg/Wikisource read-along, French first; (2) open storybooks for the African and small languages; (3) CC news text into the existing news pipeline (Global Voices, SINC); (4) Lingua Libre audio on word cards; (5) German CC explainers as `ok:` video; (6) Pepper&Carrot as a comic card. **Email:** Dailymotion, TV5MONDE, ARTE, France Médias Monde, EBC (Agência Brasil), the catalogue distributors (ZDF Studios, RTVE, Fuse), TMDB, plus courtesy emails to the open projects (§7.2). **Avoid:** Netflix/Prime/Disney+/Apple TV integration, OpenSubtitles text, broadcaster player embeds without a contract, Vimeo, Spotify, radio, NC/ND sources (TED, Khan Academy, StoryWeaver read-along videos). |

---

## 1. Embeddable video platforms other than YouTube

### 1.1 Dailymotion

**Products** [V: developers.dailymotion.com and its `llms.txt` index]

- **Player SDKs** for Web, Android and **iOS** (Swift Package `github.com/dailymotion/player-sdk-ios`;
  Swift 5+, iOS 15+, Xcode 14+). The app must first create a **Player configuration** in a
  Dailymotion account, which issues a Player ID "required for Player initialization in-app,
  accurate monetization, targeting and attribution".
- **iOS player methods** include `loadContent(videoId:playlistId:startTime:)`, `seek(to:)`,
  `setPlaybackSpeed(speed:)` with values "[0.25, 0.5, 0.75, 1, 1.25, 1.5, 1.75, 2]",
  `setSubtitles(code:)` ("To activate a subtitles track to a specified language if available"),
  `setVolume`.
- **Events and state**: `video(_:didChangeTime:)`, `video(_:didReceiveSubtitlesList:)`,
  `video(_:didChangeSubtitles:)`; state fields `videoTime`, `videoSubtitlesList` ("The language
  codes of the subtitle tracks which are available"), `videoSubtitles`, `playerPlaybackSpeed`.
  Whether the subtitle event carries the **cue text** or only the language is not documented [I].
- **Ads**: the SDK ships Google IMA and OMSDK, and "Publishers in GDPR countries are required to
  implement a TCF2 registered CMP … to ensure monetization" [V]. An ad-free player for a paid app
  is a contract question [I].
- **Platform API v2**: OAuth2 tokens and scopes; time-limited stream URLs "must not be cached" and
  are IP-locked by default; time-limited download URLs exist for the owner's own videos (scope
  `video.read`) [V].
- **Upload rate limits** (the only limits published): 15 videos / 10 h a day for standard
  creators [V]. Read limits for the public API are not published [I].

**Terms** [V: legal.dailymotion.com/en/terms-of-use, DPA dated 11 December 2025]

- §6.6, the embeddable player: "You warrant that Your use of the embeddable Dailymotion Video
  Player shall not be made for … (ii) resale of any kind of all or part of the Dailymotion
  Service … for any commercial use unless You obtain Dailymotion's prior written approval."
- §6.6: "You also shall not modify, build upon or block any portion or functionality of the
  Dailymotion Video Player … including but not limited to links back to the Dailymotion website."
- §2.6: "Access by means of automated processes is expressly prohibited without a prior written
  approval of Dailymotion." §6.1(ix) and §4.3 bar scraping, downloading and copying content.

**Reading** [I]: a paid learning app embedding other publishers' Dailymotion videos needs written
approval from Dailymotion, and the discovery and caption jobs (automated API reads) need it too.
Our overlays (captions, tap-to-learn) sit on top of the player, which is not "modifying" it, but
the contract should say so.

**French channels, measured today through the public API** (`api.dailymotion.com/user/{id}`) [V]:

| Channel | Videos | Verified / partner | Latest public upload |
|---|---|---|---|
| BFM (BFMTV) | 340,535 | yes / yes | 8 Dec 2026 |
| CNEWS | 181,024 | yes / yes | 8 Dec 2026 |
| L'Équipe | 74,597 | yes / yes | 8 Dec 2026 |
| FRANCE 24 | 50,652 | yes / yes | 1 Apr 2026 |
| franceinfo | 28,737 (52 public) | yes / yes | 6 Jan 2026 |
| LeHuffPost | 28,552 | yes / yes | 8 Dec 2026 |
| 20Minutes | 28,104 | yes / yes | 18 May 2026 |
| Le Figaro | 17,295 | yes / yes | 6 Jun 2026 |
| TV5MONDE | 11,511 (0 public) | yes / yes | none public |
| Konbini | 7,357 | yes / yes | 21 Apr 2026 |

So the live French supply on Dailymotion is mostly **rolling news and sport** (BFM, CNEWS,
L'Équipe, HuffPost); the culture and learner-friendly channels (Konbini, France 24, Le Figaro,
20 Minutes) have slowed or moved, and TV5MONDE's videos are not public there [V]. CNEWS is a
politically marked channel [I]; treat it with the news guardrails.

**Captions** [V]: the public endpoint `/video/{id}/subtitles` returns uploader subtitle tracks as
SRT URLs on `static2.dmcdn.net`. In samples of the 10 latest videos: **CNEWS 6/10**, BFM 1/10,
L'Équipe 0/10, HuffPost 0/10. Fetching those files by script is "automated access" (§2.6), so it
needs the same written approval [I]. Without captions we would run ASR, which again needs the file
or stream, which the terms bar. **Captions are therefore a partnership item.**

**Languages** [I]: Dailymotion's publisher base is strongest in French, then other European
markets; it is not a source for the African or small languages.

**Fit for Okiri.** A `dailymotion` player beside the YouTube one (the `FeedVideoPlayer` protocol
proposed in `tiktok-embed.md` §5.3 fits it, with `supportsRate = true`). Card types: Shorts/clip.
Transcript: partner SRT, or ASR on partner-supplied files. Level rewrites: only under contract.
Cost: free player; any fee is contractual [I]. Effort: 5–7 days iOS + 3–4 days backend once
approved [I]. **Verdict: email first (§7.2); build only with written approval.**

### 1.2 Vimeo

- Vimeo's general terms (8 July 2024) let users "Embed our embeddable video player on third-party
  websites", but §5.4 bars automated access except through the API, and bars downloading or
  framing "unless expressly authorized" [V].
- The **Developer Addendum** (updated 9 March 2026) §3.5: "**You may not charge End Users a fee
  for your Application unless we expressly authorize you to do so in writing.**" §3.4: no
  advertising in the Vimeo player without approval. §4.1: Vimeo Content only "to power features of
  your Application" [V].
- Content: Vimeo is a showcase for film-makers and businesses, not a source of everyday speech in
  our languages [I]. CC-licensed Vimeo videos are covered in `open-archives.md` §1.6 (get the file
  from the creator).

**Verdict: avoid** as a platform. Short films found on Vimeo are a creator-licensing route, not an
embed route.

### 1.3 ARTE

- **Languages** [V]: arte.tv serves **seven** editions (`/fr/ /de/ /en/ /es/ /it/ /pl/ /ro/`), and
  the corporate site says "ARTE en 7 langues", Romanian included. The four non-founding editions
  carry mostly **subtitled** French and German programmes, not original audio in those languages
  [I]. For learners of Spanish, Italian, Polish, Romanian or English, ARTE is subtitle reading over
  French or German speech; for French and German learners it is native audio.
- **Embed terms** (CGU, version of 1 February 2025, §5.1) [V]: embeds only with ARTE's own embed
  code ("Toute intégration … par un autre procédé (framing, etc.) est expressément interdite");
  "le logo ARTE reste visible"; videos may be geo-blocked. §5.1.1: allowed only if the use is not
  "la reprise intégrale ou systématique" of ARTE's services or programmes and "L'Utilisateur ne
  fait aucun usage commercial du Player et des Vidéos intégrées et/ou ne retire aucun avantage
  financier direct ou indirect (publicité, parrainage, abonnement, etc.)". It adds: "Avant toute
  utilisation qui serait susceptible de ne pas satisfaire aux conditions … l'Utilisateur est invité
  à se mettre en relation avec ARTE afin d'obtenir, le cas échéant, une autorisation."
- **API** [I]: `developers.arte.tv` is behind a GitHub sign-in, and the `api.arte.tv` player and
  "OPA" endpoints used by community scripts are undocumented partner APIs. Do not use them without
  a key from ARTE.

**Verdict: partnership email.** ARTE invites the request in its own terms, and ARTE already works
with education (its "ARTE Éducation" offer [I]).

### 1.4 TV5MONDE

- **Access today**: tv5monde.com, apprendre.tv5monde.com, enseigner.tv5monde.com and
  tv5mondeplus.com all returned **HTTP 403** to our requests, also with a browser user agent [V].
  Its terms could not be read; treat everything as all rights reserved.
- **Learning portal** [I, App Store and press]: "Apprendre le français avec TV5MONDE" (web and the
  free "TV5MONDE: learn French" app) builds exercises on TV5MONDE programmes, with 4,000+
  exercises, TCF practice with France Éducation international, and teachers from the Alliance
  Française network. It is free to learners and publicly funded, which makes TV5MONDE the most
  natural French learning partner.
- **TV5MONDEplus** [I]: free, ad-funded, about 7,000 hours of francophone films, series and
  documentaries, subtitled in up to six languages (French, English, Spanish, German, Arabic,
  Romanian per one source), with programmes from France Télévisions, ARTE, RTS, RTBF,
  Radio-Canada and others. Its partners' rights are licensed **to TV5MONDE**, so TV5MONDE can
  only offer Okiri what its contracts allow, mostly its own productions [I].
- **Partnerships for apps** [I]: none published. TV5MONDE's mission (French worldwide,
  francophonie) fits an app partnership; ask about (a) embedding or licensing its learner
  formats ("7 jours sur la planète", short news) with transcripts, (b) the Dailymotion and YouTube
  channels, (c) co-branding of TV5MONDE's own exercises.

**Verdict: top French partnership email** (§7.2).

### 1.5 Other public broadcasters

| Broadcaster | Player embed for a paid app | API | Open exceptions | Tag |
|---|---|---|---|---|
| **France Télévisions / france.tv** | CGU §7: "Toute utilisation est réservée à un usage strictement personnel et privé à l'exclusion de tout usage commercial"; the player may be exported "uniquement dans le cadre d'une utilisation non commerciale et personnelle effectuée par des particuliers"; no blocking of ads or links. §13: an explicit **text-and-data-mining opt-out** (`/tdm-policy.json`) and a ban on scraping and AI training without written permission | No public API | None found | [V] |
| **ZDF** | Embed code allowed only for "privaten, nichtkommerziellen Zwecken"; "keinen direkten oder indirekten finanziellen Vorteil (Werbung, Sponsoring, Abonnement usw.)"; no framing, no player changes | No public API | **Terra X clips under CC BY 4.0 and CC BY-SA 4.0**, also on Wikimedia Commons ("a good 100" by October 2020; more now) | [V] terms; [I] Terra X |
| **ARD / tagesschau** | ARD Mediathek terms not found today [I]. The tagesschau JSON API (documented at bundesAPI): "Die Nutzung der Inhalte für den privaten, nicht-kommerziellen Gebrauch ist gestattet, die Veröffentlichung hingegen nicht"; "mehr als 60 Abrufe pro Stunde" not allowed | tagesschau API (non-commercial) | **~126 tagesschau videos under CC BY-SA 4.0** ("Kurzerklärt", "Gedankenspiel" explainers): use "unter Nennung der Quelle (= tagesschau)", changes must be documented, no distortion, no implied endorsement, share-alike. The page also points to Planet Wissen (ARD), ZDF and SRF | [V] |
| **SRF** (Swiss German) | — | — | CC BY-SA 4.0 explainers at srf.ch/creativecommons; conditions say content and form "nicht verändert werden" (no distortion); described as a pilot in 2024, status now unconfirmed | [I] |
| **RTVE** | Video embed terms not found. The RSS terms (`podcasts-radio.md`) bar economic exploitation | No public API | None found. **But RTVE licenses series to Lingopie** (press release) | [I] |
| **RAI / RaiPlay** | Terms page not found (404s); the Swiss RSI's terms are "esclusivamente per scopi privati di natura non commerciale" | No public API | None found | [I] |

**Reading** [I]: every European public broadcaster read today limits embeds to private,
non-commercial use and names subscriptions explicitly (ARTE, ZDF). So **no broadcaster player goes
into a paid Okiri feed without a contract.** The CC explainers are the only self-serve route, and
they are German.

**Fit of the CC explainers.** They are `ok:` self-hosted items through the media worker in
`open-archives.md` §3.2 (download the MP4 from the broadcaster's CC page or Commons, ASR or
existing subtitles, cut 30–90 s windows, 9:16 pillarbox). Licence handling: credit line
"Video: tagesschau, CC BY-SA 4.0, edited by Okiri" with a change note, as tagesschau requires;
our levelled text derived from the transcript is BY-SA too, which is fine for in-app text [I].
Level: B1–B2 explainers. Cost: storage and egress only. Effort: ~2 days on top of the archive
pipeline [I].

---

## 2. TV shows and movies

### 2.1 Trailers and official studio clips

- **The legal playback route is the one Okiri already has**: official trailers and clips sit on
  studio and distributor YouTube channels, and YouTube embeds them under YouTube's API terms.
  Nothing new to license for playback [I].
- **Indexes of trailers**:
  - **KinoCheck API** (`api.kinocheck.de`) [V]: returns trailer, teaser, clip and featurette
    records with `youtube_video_id`, `language` and categories; languages **de and en only**.
    Terms and prices were not on the page [I]. Useful for German.
  - **TMDB API**: has trailer keys per film, but "The license … does not permit any commercial use
    of TMDB … or TMDB Content"; commercial use needs a written agreement that "may be subject to …
    payment of fees", and examples of commercial use include charging users for an app that
    integrates TMDB and training AI on TMDB content [V]. A third-party listing says about $149 a
    month for companies under $1 million revenue [I].
- **Learning value** [I]: trailers are short, dense, music-heavy and often dubbed. Okiri's
  captions on a YouTube trailer show the dialogue as text, the same question `music-card.md` §8
  raises for lyrics: a short quotation, probably defensible, but the lawyer should confirm.
- **Fit**: a `clip` card through the existing YouTube player, French and German first, discovered
  from official channels (allowlisted channel ids, as for the clip pool). Effort ~1–2 days on the
  existing ingest [I]. **Do not** download trailers to self-host: they are not ours.

### 2.2 Licensing films and series for education

- **Who does it**: **Lingopie** licenses "both licensed content and Lingopie Exclusives"; licensed
  content "comes from streaming services and broadcasters worldwide" [I, Lingopie blog via
  search]. Named deals [I, press]: **RTVE** (Spanish series and films), **ZDF Enterprises** (now
  ZDF Studios; "award-winning titles" for the US, Canada and the UK, 2021), **Fuse Media** ("over
  100 hours", 2021). Lingopie's own index today says 14–15 languages and "5,000+" titles [V,
  lingopie.com/llms-full.txt].
- **Why distributors say yes** [I, Cynopsis quoting Lingopie]: it monetises back catalogue in
  territories where they have no buyer. That is the pitch: **non-exclusive, learning-only rights
  for catalogue titles they have not sold in our markets.**
- **Rough costs** [I, estimates to check with quotes]: catalogue licences to small SVOD services
  are usually **flat fees per title per territory per year** (low thousands of euros for a film,
  hundreds for an episode), or a **revenue share with a minimum guarantee**. A 100-hour starter
  package in one language plausibly costs **€20,000–60,000 a year** for worldwide streaming in a
  paid app. Subtitles (same-language SDH files) often come with the delivery, which solves
  transcripts. Ask for: streaming in-app (HLS, DRM if they require it), same-language subtitles,
  the right to show transcript text and translations, clipping into 30–90 s moments, and AI
  processing (ASR, level text).
- **Candidates by language** [I]: French: TV5MONDE (own productions), France TV Distribution, ARTE
  Distribution; Spanish: RTVE Comercial; German: ZDF Studios, Global Screen; Portuguese (BR):
  Globo, EBC/TV Brasil; Italian: Rai Com; multi-language: Fuse Media, Filmin-type indie
  distributors. African languages: national broadcasters (EBC Ethiopia, KBC Kenya, SABC) and
  Nollywood/Kannywood distributors for Hausa and Pidgin [I].
- **Fit**: a `longVideo` item (self-hosted HLS on R2, `open-archives.md` §3.3) with moments cut
  as feed clips, the source page "Keep watching" flow from `redesign-pass3-notes.md`, transcripts
  from the delivered subtitles, levels and moments from the existing pipeline. DRM (FairPlay) adds
  real work if required: +5–10 days [I]. **Business decision first**: this is the one source that
  costs money before any user value is proven.

### 2.3 Streaming services: Netflix, Prime Video, Disney+, Apple TV

| Service | API or partner programme open to Okiri? | Evidence |
|---|---|---|
| **Netflix** | **No.** Netflix stopped issuing public API keys in 2013 and shut the API on 14 November 2014, keeping only a few partners (NextGuide, Yidio, Fanhattan, Can I Stream It) | [I, TechCrunch 2014 via search] |
| | Its terms: "personal, non-commercial use only"; no "robot, spider, scraper or other automated means"; no data mining; you may not "insert any code or product or manipulate the content of the Netflix service in any way" (§1.8) | [V, help.netflix.com/legal/termsofuse] |
| **Apple TV** | **No.** The Apple Video Partner Program is for "premium subscription video providers" whose app's primary function is "delivering that provider's own subscription"; it does not give any app access to another provider's catalogue | [V, developer.apple.com/programs/video-partner] |
| **Prime Video, Disney+** | **No** public API or partner programme for third-party apps was found | [I] |

Browser-extension products that overlay dual subtitles on Netflix (the "Language Reactor" model)
run in the user's browser and read the page; on iOS there is no equivalent, and Netflix's "insert
any code … or manipulate" clause is exactly what they do [I]. **Do not build it.**

### 2.4 A legal "companion mode"

**Idea**: the learner watches on their own service; Okiri helps before and after.

**Getting subtitles or scripts**

| Route | Lawful for Okiri? | Notes |
|---|---|---|
| **OpenSubtitles API** | **No, for showing text.** The API is free with limits (5 downloads a day without an account, 20 with a free account) and "professional packages … for media platforms and commercial apps" [V, OpenSubtitles help centre]. Nothing in what we read grants rights in the subtitle files, which are user uploads of copyrighted dialogue or unofficial translations [I]. The API's own docs and terms (opensubtitles.com) returned 403 today | Paying OpenSubtitles buys access, not a licence from the studio [I] |
| **Netflix / platform subtitles** | **No.** Terms §1.8 (scraping, data mining, manipulating the service) [V] | |
| **Broadcaster-published transcripts and subtitle files** | **Only by licence.** France TV and FMM have TDM opt-outs and personal-use terms [V]; ZDF and tagesschau are non-commercial [V] | Exception: CC explainers (§1.5) |
| **Distributor-delivered subtitles** | **Yes, with a licence** (§2.2) | Normal in delivery packages [I] |
| **The learner types or pastes a line they heard** | **Probably yes** for a short personal quotation, processed for that learner only and not published [I] | Lawyer to confirm |
| **Word lists computed from subtitles (no text shown)** | **Grey.** The EU text-and-data-mining exception (DSM Directive art. 4) needs **lawful access** and no opt-out; fan subtitles are not lawful copies, and Netflix's terms bar data mining [I] | Ask the lawyer; default no |

**A version that works without any script** [I]:

1. **Pick the show.** A small catalogue of popular target-language series and films, with titles,
   seasons, episodes and synopses from **TMDB under a commercial licence** (or written by Okiri).
   TMDB's terms restrict some LLM uses of its content, so keep TMDB data out of prompts unless the
   contract allows it [V for the restriction].
2. **Before watching ("Episode prep")**: 10–15 words and phrases for the genre and setting
   (police procedural, school, family, sport), from Okiri's own spoken-frequency lists
   (`vocabulary-frequency-plan.md`) and Kiri-written example lines; plus "how people actually
   talk" notes for the show's variety (Québécois, Argentine, Egyptian). No dialogue is reproduced.
3. **After watching**: a short self-report ("Which of these did you hear?"), a paste-a-line box for
   one line the learner noted (explained by Kiri for that learner only), and a review session.
4. **Deep links** to the episode in the service's app where the service publishes them (Netflix
   `/title/` links) [I]. No logos as endorsement.

- **Card type**: a `today`-style prep card and a post-watch review card, plus a "My shows" shelf.
- **Cost**: TMDB licence (unknown; ~$149 a month per a third party [I]); LLM prep about the same
  as a micro-lesson.
- **Effort**: 6–9 days [I].
- **Value**: moderate. It keeps learners who already watch series inside Okiri's review loop, but
  it cannot offer tap-to-learn on the episode itself. Build after the clean sources in §7.1.

### 2.5 Public-domain and Creative Commons films

- **Internet Archive `feature_films`** [V, advancedsearch today]: 30,758 items; language-tagged
  French 424, Spanish 1,466, German 1,458; 9,187 carry a `licenseurl` with Creative Commons.
  Licences are uploader claims (`open-archives.md` §1.2), and US public domain is not EU public
  domain: a French film is protected for 70 years after the death of its last author (director,
  screenwriter, composer) in the EU [I]. Most safely-PD films are silent or pre-1930 English.
- **Blender Studio open movies** (Sintel, Tears of Steel, Spring, etc.) are CC BY [I]; they have
  little or no dialogue, though community subtitle tracks exist. Not useful.
- **NFB / ONF (Canada)**: free streaming of Canadian French and English films, but access is "for
  the purposes of a private and non-commercial use" [I, search snippet of its terms]. Email.

**Verdict**: not worth a pipeline. Pick individual vetted titles only (for example a French
short in `open-archives.md`'s human queue) if a lesson needs one.

---

## 3. Audio

### 3.1 LibriVox audiobooks with Gutenberg and Wikisource texts (read-along)

**Licence** [V, librivox.org/pages/public-domain]: "all our recordings are public domain
(definitely in the USA, and maybe in your country as well)". "This means anyone can use all our
recordings however they wish (even to sell them)." Credit is not required but LibriVox "much
prefer[s]" a link. Outside the US, check the **text's** status: almost all LibriVox texts are
pre-1930 and long out of copyright in the EU too [I].

**Access** [V, librivox.org/api/info]: a free API (`/api/feed/audiobooks`) with `language`,
`url_text_source`, `totaltimesecs`, `url_zip_file` (hosted on archive.org) and per-section RSS;
**`limit` capped at 500 since ~26 September 2026**. No key.

**Texts**:

- **Project Gutenberg** [V, gutenberg.org/policy/license]: "Project Gutenberg" is a trademark
  that "may not be used if you charge for the eBooks"; if the name is used, a 20% royalty is due.
  You may distribute the books if you "remove the Project Gutenberg license and all references to
  Project Gutenberg from the text". So **strip the header and footer and do not use the name** in
  the product; a source note in an acknowledgements page is fine.
- **Wikisource**: transcriptions of public-domain texts; site content is CC BY-SA [I]. Prefer it
  where the LibriVox source link points there.
- **Gallica (BnF)** texts appear as the source for 64 French LibriVox books [V]. BnF asks for a
  paid licence for commercial reuse of its digitisations [I]; prefer the Gutenberg or Wikisource
  edition of the same work.
- **Ready-made alignment**: Multilingual LibriSpeech (OpenSLR 94) is "A large multilingual corpus
  derived from LibriVox audiobooks", **CC BY 4.0**, in English, German, Dutch, Spanish, French,
  Italian, Portuguese and Polish [V]; it contains segmented audio with transcripts [I]. Useful to
  test our alignment, not as feed content (it is shuffled segments).

**Coverage per launch language, measured today** [V: LibriVox API, all 22,552 projects; Gutenberg
`pg_catalog.csv.gz`, 78,518 texts; Wikisource `siteinfo` content-page counts where the Wikimedia
rate limit allowed]

| Language | LibriVox books | LibriVox hours | Text source of those books | Gutenberg texts | Wikisource pages |
|---|---|---|---|---|---|
| **French** | **324** | **2,447** | Gutenberg 69, Gallica 64, Wikisource 60, archive.org 54, other/none 77 | **4,252** | **729,254** |
| Spanish | 595 | 3,547 | Gutenberg 114, other 355 | 914 | 90,347 |
| English | 19,702 | 116,277 | Gutenberg 11,786 | 62,161 | 1,144,376 |
| Portuguese | 112 | 553 | Gutenberg 32 | 656 | not measured |
| German | 878 | 5,143 | Gutenberg 336 | 2,455 | not measured |
| Italian | 93 | 419 | Wikisource 25, Gutenberg 19 | 1,113 | not measured |
| Dutch | 214 | 2,323 | Gutenberg 59 | 1,123 | not measured |
| Polish | 34 | 181 | Wikisource 14 | 31 | not measured |
| Russian | 85 | 351 | archive.org 25 | 5 | 637,058 |
| Japanese | 38 | 98 | other 36 | 21 | not measured |
| Greek (modern; Ancient Greek separate: 50) | 36 | 99 | Gutenberg 20 | 221 | not measured |
| Chinese | 28 (+1 Cantonese) | 90 | other 13 | 443 | not measured |
| Finnish | 17 | 72 | Gutenberg 17 | 3,697 | not measured |
| Swedish | 14 | 55 | — | 257 | not measured |
| Catalan | 12 | 51 | — | 97 | not measured |
| Danish | 11 | 44 | — | 85 | not measured |
| Tagalog | 5 | 3 | Gutenberg 4 | 60 | — |
| Arabic | 5 | 32 | — | 1 | 94,967 |
| Korean | 3 | 4 | Wikisource 3 | 1 | not measured |
| Romanian | 3 | 28 | — | 5 | not measured |
| Hungarian | 2 | 19 | — | 655 | 21,823 |
| Hindi | 2 | 13 | — | 0 | 6,047 |
| Czech, Norwegian, Croatian, Indonesian | 1 each | 2–10 | — | 12 / 23 / 0 / 0 | cs 63,385; hr 9,654 |
| Vietnamese | 0 | 0 | — | 0 | 19,132 |
| Turkish, Malay, Slovak, Afrikaans, Galician | 0 | 0 | — | 0 / 0 / 0 / 17 / 3 | sk 501 |
| Swahili, Lingala, Haitian Creole, Cebuano, Jamaican Patwa, Nigerian Pidgin, Somali, Twi, Cape Verdean, Hausa, Amharic, Zulu | 0 | 0 | — | 0 (Cebuano 3) | — |

**What it says**:

- **French is well served**: 324 books (~2,450 hours) of public-domain recordings with matching
  texts for most, plus 4,252 Gutenberg texts and the largest Wikisource after English. German,
  Spanish and Dutch are as good or better.
- **The other launch languages are thin or empty.** This is a European-language source.
- **Quality** [I]: volunteer readers; clarity and accent vary widely; many readers are not native
  speakers (check the reader's profile; prefer solo native readers). Language is 19th-century
  literary prose, so it is **B2–C1** material. Levelled versions solve the difficulty: level the
  chapter text and read it with TTS at the learner's level, keeping the native recording as the
  "original" toggle, as the podcast design does (`podcasts-radio.md` §3.6).

**Fit for Okiri**

- **Card types**: a **"Story: read along" card** in the feed (a 1–3 minute passage, sentence
  highlighted as the reader speaks, tap any word) and a **Library book** that continues chapter by
  chapter. This matches the "Books: public-domain French books from Gutenberg and Wikisource"
  search item already planned (`redesign-pass3-notes.md`).
- **Pipeline**: LibriVox API (by language) → pick projects whose `url_text_source` is Gutenberg or
  Wikisource → fetch and clean the text (strip the PG header and footer) → **forced alignment with
  the speech worker's `POST /v1/align`** (`speech-worker.md`) → passages cut at sentence
  boundaries → difficulty and lexicon (`difficulty.ts`, `lexicon.ts`) → level versions
  (`level_versions`, unrestricted: public domain).
- **Hosting**: copy the chosen MP3 sections to R2 (public domain, so allowed), not hot-linking
  archive.org (`open-archives.md` §3.3).
- **Cost**: audio free; alignment on the CPU worker (~$0); storage pennies; LLM levelling at
  ≈ $0.00085 a version [V-doc `backend-news-discover.md`].
- **Effort**: ~8–12 days (ingest and text cleaning 3; alignment job and passage cutter 3; iOS
  read-along view reusing the transcript and tap-to-learn components 3–5; tests 1) [I].
- **Risk**: alignment fails where the reader skipped or added text (prefaces, "This is a LibriVox
  recording"): detect low-confidence spans and drop those passages.

### 3.2 Spotify (update to `music-card.md`)

- **Developer Policy** (version effective 7 January 2027) [V]: "commercial uses are not permitted
  for SDAs" (Streaming SDAs); no "sale … of a Streaming SDA" (IV.2.1); "Do not synchronize any
  sound recordings with any visual media" (III.6); no integration with other content "including
  but not limited to song lyrics" (III.5); no use of "the Spotify Platform or any Spotify Content
  to train a machine learning or AI model" (III.14); no "segue, mix, re-mix, or overlap" (III.7).
  **Podcasts**: "Streaming of podcasts can be made available to all users of the Spotify Service"
  (IV.1), but preview clips may not be used for "podcasts or similar products" (V.2.2).
- **Access** [I, Spotify blog via search and TechCrunch]: since 15 May 2025 extended Web API access
  goes only to organisations with "established, scalable, and impactful use cases" (reported as a
  registered business with 250,000 monthly active users); since February 2026 Development Mode
  requires Premium and caps users.
- **Playback** [I]: the iOS SDK (App Remote) controls the **Spotify app**, which must be installed;
  on-demand music needs Premium; nothing plays inside Okiri's own player.
- **Verdict**: **avoid.** A paid learning app that syncs transcripts or lyrics to Spotify audio
  hits three clauses at once. At most an "Open in Spotify" link.

### 3.3 Apple MusicKit and lyrics licensing (update to `music-card.md`)

- MusicKit "lets users play Apple Music … from your app", lets apps check for a subscription and
  offer a trial, and pays affiliate commission on new memberships (Performance Partners) [V,
  developer.apple.com/musickit]. Previews and the sync and "entertainment value" clauses are as
  in `music-card.md` §1 (hold until Apple answers in writing).
- **Lyrics prices**: still not public. musixmatch.com refused our fetch today; LyricFind
  publishes no price list (quote only, sales-gated) [V that nothing is published; I for the rest].
  The third-party figure in `music-card.md` ($49 / $199 / $499 a month, synced from $199) is
  unconfirmed. Nothing new; keep `music-card.md` §8 as the plan.

### 3.4 Podcast Index: Creative Commons podcasts by language

- The method stands as in `podcasts-radio.md` §1.4 and §6.3: a **free key**, then query feeds whose
  `podcast:license` or `<copyright>` names CC BY or CC BY-SA, grouped by `language` [V-doc].
- **Not measured today**: the API needs a key this session does not hold [I]. Expect a long tail of
  small shows (church, university, hobby) with few learner-friendly ones; the realistic yield is a
  handful of shows per big language and almost none for the small ones [I].
- **Fit**: the `audio` kind of `podcasts-radio.md` §3, tier `cc_by` / `cc_by_sa`. Effort: the
  discovery script ~1 day once the podcast pipeline exists [I].

### 3.5 Radio live streams

- **Radio Browser** (`api.radio-browser.info`) is a free, open-source station directory usable "in
  free and non-free software" [V], but it says nothing about rights to the streams themselves [V].
- Broadcaster terms read in `podcasts-radio.md` (BBC, Radio France, FMM, SBS) apply to live
  streams too. ARD stations publish their stream URLs and aggregators are geo-restricted abroad
  [I, teltarif]. No broadcaster read today grants commercial third-party playback.
- Live radio cannot be transcribed ahead or levelled, so it is a poor learning card anyway
  (`podcasts-radio.md` §1.3). **Avoid.**

---

## 4. Other formats

### 4.1 Comics: Pepper&Carrot

- **Licence** [V, peppercarrot.com/en/license]: "Pepper&Carrot webcomics, translations and artworks
  are licensed under a Creative Commons Attribution 4.0 International license unless otherwise
  noted"; the MiniFantasyTheater strips are CC BY-SA 4.0. The same page says **"AI derivation
  prohibited"**.
- **Languages** [V, the site's translation list]: about 70 languages with coverage percentages.
  Launch languages at or near 100%: French, Spanish (also Mexican 97%), English, Portuguese (BR),
  German, Dutch, Catalan, Croatian, Japanese, Chinese, Norwegian (Nynorsk 100%, Bokmål 90%);
  ~97%: Italian, Polish, Indonesian, Vietnamese, Danish, Finnish, Romanian; then Russian 90%,
  Hungarian 87%, Czech 85%, Korean 85%, Filipino 79%, Greek 69%, Slovak 62%, Swedish 59%,
  Turkish 21%, Arabic 21%, Malay 5%, Hindi 5% (Hinglish 44%). None of the African or creole
  launch languages.
- **Format** [I]: the source files are SVG with the text as editable layers per language, so the
  text can be extracted exactly and made tappable, panel by panel.
- **Reading of "AI derivation prohibited"** [I]: CC BY 4.0 does not let a licensor add
  restrictions, but this is the author's stated wish and his community's. **Respect it**: show the
  comic verbatim, glosses from Okiri's dictionary only, no AI level rewrites, no AI-generated
  derivative images. Email the author to ask whether dictionary glosses and comprehension
  questions are fine (§7.2).
- **Fit**: a **comic card** (swipe panels; tap words; audio by Okiri TTS per balloon). Level: A2–B1
  (short dialogue, fantasy vocabulary). ~40 episodes [I]. Cost: none. Effort: 4–6 days [I].

Other open comics are scarce: most webtoons (Naver Webtoon, Webtoon Canvas) are all rights reserved
[I]; xkcd is CC BY-NC (not in a paid app) [I].

### 4.2 Children's stories: StoryWeaver, African Storybook, Global Storybooks

| Source | Licence | Size and languages | Audio | Tag |
|---|---|---|---|---|
| **African Storybook (Saide)** | Stories "openly licensed": attribution to writers, illustrators, translators and ASb; **some stories carry a non-commercial restriction** ("you will not make a profit"), so filter per story to CC BY | **262 languages, 5,513 storybooks, 9,135 translations** (home page today) | Some, per story | [V] |
| **StoryWeaver (Pratham Books)** | Books CC BY 4.0; **read-alongs and videos CC BY-NC-ND 4.0** | "over 300 languages" banner; older figures 15,000+ stories in 200 languages | Read-alongs are NC-ND: not usable | [I] (site needs JavaScript; search results only) |
| **Global Storybooks** | Mostly African Storybook stories under its open licences | Learner sites in Arabic, Chinese, English, French, German, Spanish and Swahili, with **text and audio** and a two-language toggle | Yes | [V] site; [I] per-story licences |
| **Bloom Library (SIL)** | Per book, many CC BY [I] | "free books in hundreds of languages" | Some "talking books" | [V] tagline; [I] rest |

- **Why it matters**: these are the only sizeable written sources for several launch languages
  where everything else in this research came up empty. African Storybook's 262 languages very
  likely include Swahili, Zulu, Afrikaans, Somali, Hausa, Amharic, Lingala and Twi (Akan) [I: the
  per-language counts need the site's language filter, which renders only with JavaScript].
- **Level**: picture books are A1–A2: ideal for beginners, too young in tone for adult learners if
  overused [I]. Frame them as "Easy stories".
- **Fit**: a **story card** (page image plus text, tap to learn, "Read to me" with the existing TTS
  voice, or the story's own audio where its licence is CC BY). Level rewrites: not needed (already
  easy); "make it harder" versions are allowed under CC BY with a change note. Attribution panel
  rendered from structured fields (writer, illustrator, translator, licence, source). Cost: none.
  Effort: 6–9 days for ingest (ASb and StoryWeaver exports), licence filter, story card [I].

### 4.3 Creative Commons news

| Source | Licence | Languages | Fit | Tag |
|---|---|---|---|---|
| **Global Voices** | "all content created by Global Voices is published under a Creative Commons Attribution-Only license", "even commercially"; credit, link to the licence, note changes; GV invites regular republishers to contact it | ~54 language sites, including 27 launch languages: English, Spanish, French, Portuguese, German, Italian, Dutch, Polish, Catalan, Romanian, Croatian, Czech, Danish, Swedish, Hungarian, Turkish, Indonesian, Filipino, Swahili, Amharic, Japanese, Korean, Chinese, Hindi, Russian, Arabic, Greek (plus Yorùbá) | Discover articles; many are translations of English stories, and activity per language varies [I] | [V] licence and site list |
| **Agencia SINC** (Spain, science news) | **CC BY 4.0** "incluyendo una finalidad comercial": cite SINC (and the author), link to agenciasinc.es; not for publications "integradas mayoritariamente por contenidos de la agenciasinc.es"; third-party photos and video keep their own licences | Spanish | Science and health discover articles, B1–C1 | [V] |
| **tagesschau CC videos** | CC BY-SA 4.0 (§1.5) | German | Video explainers | [V] |
| **Agência Brasil (EBC)** | **Not CC today**: free reproduction "mediante indicação da fonte", but "Para reproduções com fins comerciais … favor entrar em contato com a área de Licenciamento em licenciamento@ebc.com.br"; an older CC BY 3.0 BR notice is quoted only by Commons | Portuguese (BR) | **Email**: a likely cheap yes | [V] current page; [I] history |
| **VOA** | Public domain (own material) | see `open-archives.md` | already planned | [V-doc] |
| **Wikinews** | CC BY 2.5/4.0 [I] | many, mostly dormant [I] | not worth it | [I] (rate-limited today) |
| **The Conversation** | CC BY-ND [I] | en, fr, es, id, pt | ND: no level rewrites. Low value | [I] |

**Fit**: the news pipeline already writes Okiri's own levelled versions of outside articles
(`backend-news-discover.md`). With CC BY sources it may also **show the original text** and
derive level versions openly, so add a licence tier to news sources (`cc_by`, `cc_by_sa`,
`facts_only`), mirroring the `rights` record of `podcasts-radio.md` §3.1. Attribution line from
structured fields: "Original: <title>, Global Voices, CC BY 4.0. Adapted by Okiri." Effort: 3–5 days
[I]. Cost: the existing levelling cost.

### 4.4 Pronunciation audio and example sentences

**Lingua Libre (Wikimedia Commons)**. Recordings per launch language, from the Commons categories
`Lingua_Libre_pronunciation-<ISO 639-3>` today [V]:

| Language | Recordings | Language | Recordings | Language | Recordings |
|---|---|---|---|---|---|
| French | **439,877** | Japanese | 6,371 | Cebuano | 626 |
| English | 111,735 | Norwegian (nor) | 5,901 | Galician | 562 |
| Polish | 98,587 | Chinese (cmn) | 4,096 | Haitian Creole | 558 |
| Russian | 34,481 | Tagalog | 3,642 | Hausa | 375 |
| German | 26,364 | Hindi | 3,431 | Hungarian | 260 |
| Romanian | 24,123 | Vietnamese | 3,160 | Finnish | 219 |
| Catalan | 22,918 | Afrikaans | 2,961 | Amharic | 218 |
| Spanish | 19,187 | Malay (msa) | 2,415 | Danish | 147 |
| Arabic (ara) | 13,805 | Somali | 2,106 | Lingala | 124 |
| Italian | 12,640 | Dutch | 1,841 | Swahili | 102 |
| Portuguese | 10,098 | Korean | 1,024 | Nigerian Pidgin | 81 |
| Swedish | 9,797 | Slovak | 746 | Cape Verdean | 28 |
| Turkish | 7,493 | | | Twi | 8 |
| Indonesian | 7,104 | | | Croatian | 1 |
| Czech | 6,621 | | | Greek (ell), Jamaican, Zulu | 0 / no category |

- **Licences**: per file. A sample of 20 French files: 18 CC BY-SA 4.0, 1 CC0, 1 CC BY 4.0; 20
  Swahili files: 17 CC0, 2 CC BY-SA 4.0, 1 CC BY 4.0 [V]. Store each file's licence and speaker
  credit; BY-SA on a single word recording does not spread to the app [I].
- **Fit**: native-speaker audio on **word cards and the dictionary sheet**, as an alternative to
  TTS, and as reference audio for the pronunciation scorer. Cost: none (copy to R2). Effort: 2–3
  days [I]. Rate limits apply (`open-archives.md` §1.3): ingest with a compliant bot user agent,
  slowly.

**Other sources commonly used by language apps**

| Source | Licence and price | Use | Tag |
|---|---|---|---|
| **Tatoeba** | Sentences **CC BY 2.0 FR** (part also CC0); audio licence "chosen by the contributor" per file | Example sentences with translations, for cards and the Learn path | [V] |
| **Forvo API** | Non-Profit $2/month (no commercial use); **Commercial Small Business $28.95/month, 10,000 requests a day**; Corporate by quote, 100,000 a day; attribution "Forvo" except Corporate; caching not stated | Pronunciations for words missing from Lingua Libre | [V] |
| **Mozilla Common Voice** | CC0 [V-doc `open-archives.md`] | Read sentences: drills and ASR testing, not content | [V-doc] |
| **Vikidia** (encyclopedia for 8–13 year olds) | CC BY-SA 3.0 | French **46,193** articles; Italian 9,840; Spanish 8,915; English 6,236; Portuguese 3,253; German 876; Catalan 519; Russian 283; Greek 66 [V] | Already-simple "Discover" reading at A2–B1; level versions under BY-SA |
| **TED talks** | CC BY-NC-ND [I] | — | **Avoid** in a paid app |
| **Khan Academy** | CC BY-NC-SA [I] | — | **Avoid** |
| **Easy-language news** (Nachrichtenleicht, Yle Selkouutiset, SR Klartext, 8 Sidor, NHK News Web Easy, RFI Français facile) | All rights reserved [I] | The best levelled native texts that exist | **Partnership emails** |

---

## 5. Fit with Okiri, source by source

Feed kinds today: `short`, `clip`, `news` on the wire (`feed_v2_contract.ts`), plus device cards
(`quickCheck`, `speakPrompt`, `microLesson`, `talkScene`, `textScene`, …). Platforms: `youtube`,
`news`, `okiri`. New kinds must follow the contract's rule that old clients skip unknown kinds.

| Source | Card type | Captions / transcript | Level rewriting | Cost | Effort [I] |
|---|---|---|---|---|---|
| LibriVox + Gutenberg/Wikisource | new `readAlong` (feed passage) + Library book | Exact: the source text, aligned by `/v1/align` | Yes (public domain) | ~$0 + LLM | 8–12 days |
| African Storybook / StoryWeaver / Global Storybooks | new `story` card (pages) | The story text; audio where CC BY, else TTS | Not needed; "harder" versions allowed (BY) | $0 | 6–9 days |
| Global Voices, SINC | `news` (existing) with a licence tier | Article text | Yes (BY), with change note | existing | 3–5 days |
| Lingua Libre, Tatoeba | word card / dictionary audio and examples | n/a | n/a | $0 | 2–3 days |
| tagesschau / Terra X / SRF CC explainers | `clip` as `ok:` self-hosted | ASR or their subtitles, human-checked | Yes, BY-SA | storage + egress | ~2 days on the archive pipeline |
| Pepper&Carrot | new `comic` card | Exact text from the SVG layers | **No** (author's wish) | $0 | 4–6 days |
| Vikidia | `news`-style discover article | Article text | Yes, BY-SA | existing | 2–3 days |
| Official trailers (YouTube) | `clip` (existing player) | YouTube captions / Okiri ASR as for clips | Lawyer check | $0 (KinoCheck/TMDB: quote) | 1–2 days |
| Companion mode | prep and review cards, "My shows" | none (no script) | n/a | TMDB licence | 6–9 days |
| Dailymotion (after approval) | `short` / `clip`, Dailymotion player | Partner SRT or ASR on partner files | Per contract | contract | 8–11 days |
| Licensed series and films | long video + moments | Delivered subtitles | Per contract | €20k–60k a year per language package [I] | 10–20 days (+DRM) |

All new kinds reuse: `difficulty.ts`, `lexicon.ts`, `level_versions`, the tap-to-learn transcript
view, the attribution renderer (structured fields, never LLM text), and a per-source rights record
with the flags of `podcasts-radio.md` §3.1 (`may_show_text`, `may_rewrite`, `may_cache`,
`may_ai`), so that Pepper&Carrot (`may_ai = false`) and NC/ND sources are refused by code, not by
memory.

---

## 6. Coverage by launch language (44)

What this document adds, per language; "—" means nothing usable was found. Counts are [V] from §3.1
and §4; "ASb?" means African Storybook probably has stories but per-language counts were not
measured [I].

| Language | LibriVox books | Pepper&Carrot | Global Voices site | Lingua Libre | Other |
|---|---|---|---|---|---|
| French | 324 | 100% | yes | 439,877 | Vikidia 46k; Dailymotion and TV5MONDE (partnership) |
| Spanish | 595 | 100% | yes | 19,187 | SINC (CC BY); Vikidia 8.9k |
| English | 19,702 | 100% | yes | 111,735 | — |
| Portuguese (BR) | 112 (mostly PT) | 100% | yes | 10,098 | Agência Brasil (email) |
| German | 878 | 100% | yes | 26,364 | tagesschau, Terra X CC video; KinoCheck trailers |
| Italian | 93 | 97% | yes | 12,640 | Vikidia 9.8k |
| Dutch | 214 | 100% | yes | 1,841 | — |
| Turkish | 0 | 21% | yes | 7,493 | — |
| Polish | 34 | 97% | yes | 98,587 | — |
| Indonesian | 1 | 97% | yes | 7,104 | — |
| Vietnamese | 0 | 97% | — | 3,160 | — |
| Czech | 1 | 85% | yes | 6,621 | — |
| Swedish | 14 | 59% | yes | 9,797 | — |
| Norwegian | 1 | 90–100% | — | 5,901 | — |
| Danish | 11 | 97% | yes | 147 | — |
| Finnish | 17 | 97% | — | 219 | Gutenberg 3,697 texts |
| Romanian | 3 | 97% | yes | 24,123 | ARTE RO edition (subtitles) |
| Hungarian | 2 | 87% | yes | 260 | — |
| Malay | 0 | 5% | — | 2,415 | — |
| Croatian | 1 | 100% | yes | 1 | — |
| Slovak | 0 | 62% | — | 746 | — |
| Afrikaans | 0 | — | — | 2,961 | ASb? |
| Galician | 0 | — | — | 562 | — |
| Catalan | 12 | 100% | yes | 22,918 | Vikidia 519 |
| Swahili | 0 | — | yes | 102 | ASb?, Global Storybooks (audio) |
| Lingala | 0 | — | — | 124 | ASb? |
| Haitian Creole | 0 | — | — | 558 | — |
| Tagalog | 5 | 79% (Filipino) | yes (Filipino) | 3,642 | — |
| Cebuano | 0 | — | — | 626 | — |
| Jamaican Patwa | 0 | — | — | 0 | Storybooks Jamaica (CC BY) [V-doc `languages/jam.md`] |
| Nigerian Pidgin | 0 | — | — | 81 | — |
| Somali | 0 | — | — | 2,106 | ASb? |
| Twi | 0 | — | — | 8 | ASb? |
| Cape Verdean Creole | 0 | — | — | 28 | — |
| Japanese | 38 | 100% | yes | 6,371 | — |
| Korean | 3 | 85% | yes | 1,024 | — |
| Chinese | 28 | 100% | yes | 4,096 | Global Storybooks (Chinese) |
| Hindi | 2 | 5% | yes | 3,431 | — |
| Russian | 85 | 90% | yes | 34,481 | — |
| Arabic | 5 | 21% | yes | 13,805 | Global Storybooks (Arabic) |
| Greek | 36 | 69% | yes | 0 under `ell` | — |
| Hausa | 0 | — | — | 375 | ASb? |
| Amharic | 0 | — | yes | 218 | ASb? |
| Zulu | 0 | — | — | no category | ASb?, Storybook audio [V-doc] |

**Gaps that stay gaps**: Haitian Creole, Cebuano, Nigerian Pidgin, Cape Verdean, Jamaican Patwa and
Galician get little beyond pronunciations. As in the earlier docs, those rely on YouTube, VOA
(Haitian Creole), Okiri originals and creator deals.

---

## 7. Ranked recommendation

### 7.1 Build first after the beta (quick wins, clean licences)

1. **LibriVox read-along, French first** (then German, Spanish, Dutch, Portuguese, Italian).
   Public domain audio and text, 324 French books, exact transcripts by alignment, levelled
   versions allowed, ~$0 running cost, 8–12 days. It gives Okiri a story format nobody can take
   down and doubles as the "Books" search result already planned.
2. **Open storybooks for beginners and the African languages** (African Storybook CC BY stories,
   StoryWeaver books, Global Storybooks audio). The only sizeable written source for Swahili, Zulu,
   Hausa, Amharic, Somali, Lingala and Twi; 6–9 days. Measure per-language counts first (one
   afternoon with the sites' exports).
3. **CC news into the existing news pipeline**: Global Voices (27 launch languages) and SINC
   (Spanish), with a licence tier so the original text can be shown and levelled. 3–5 days.
4. **Lingua Libre on word cards** (French alone has 439,877 recordings), with Tatoeba examples.
   2–3 days.
5. **German CC explainers** (tagesschau ~126, Terra X, SRF) as `ok:` clips, **once the
   `open-archives.md` media worker exists** (the VOA pilot builds it). ~2 days on top.
6. **Pepper&Carrot comic card**, after the courtesy email (§7.2). 4–6 days.
7. Later and optional: **Vikidia** discover articles (French), **trailers** from official YouTube
   channels (French and German), **companion mode** (needs the TMDB licence).

### 7.2 Partnership emails: outreach targets

Draft one standard request per type, as `podcasts-radio.md` §6 did: what Okiri is (a paid
language-learning app), the exact uses (in-app playback or display, transcripts, tap-to-learn,
30–90 s moments in a learning feed with a link to the full item and the source's credit, levelled
study text, AI processing for ASR and levels), what we offer (attribution, links back, learner
data in aggregate, a fee where needed). Contacts marked [V] were read today; others are routes to
find [I].

| # | Target | What to ask | Languages | Contact route | Priority |
|---|---|---|---|---|---|
| 1 | **TV5MONDE** (Apprendre / TV5MONDEplus / Dailymotion channel) | Learning partnership: embed or license learner formats with transcripts; co-branded exercises | French (+ subtitles in 5–6 languages) | Partnerships via tv5monde.com (site blocked our fetch) [I] | **High** |
| 2 | **Dailymotion** | Written approval for the Player SDK in a paid app (§6.6), ad-free or ad-light player, API reads for discovery, subtitle-track access (§2.6) | French first | Dailymotion Pro / partner team [I] | **High** |
| 3 | **France Médias Monde** (France 24, RFI) | Combine with the RFI podcast request (`podcasts-radio.md` §6): France 24 videos (Dailymotion/YouTube), "Journal en français facile" video and text | French, + RFI's African languages | francemm.com [I] | **High** |
| 4 | **ARTE** | Authorisation under CGU §5.1.1 for embeds in a paid app; partner API key; education offer | French, German (+ subtitles in 5 more) | via arte.tv corporate / ARTE Éducation [I] | Medium |
| 5 | **EBC / Agência Brasil** | Commercial reuse of text news (levelled versions, credit, link) | Portuguese (BR) | **licenciamento@ebc.com.br** [V] | Medium (likely cheap) |
| 6 | **Distributors for a starter series package**: ZDF Studios, RTVE Comercial, Fuse Media (all Lingopie precedents), France TV Distribution, Rai Com, Globo | Non-exclusive learning-only rights to catalogue titles, with same-language subtitles; price per title or revenue share | de, es, en, fr, it, pt-BR | Sales contacts [I] | Medium, **after** a business case |
| 7 | **TMDB** | Commercial licence for companion-mode metadata; clarify LLM use of synopses | all | sales address in the TMDB FAQ [V that it exists] | Low (only for companion mode) |
| 8 | **KinoCheck** | Terms and price for the trailer index | de | api.kinocheck.de [I] | Low |
| 9 | **Global Voices** | Courtesy note and regular-republication terms (GV asks regular republishers to contact it) | 27 launch languages | globalvoices.org contact [V that the invitation exists] | Low (licence already allows) |
| 10 | **Pepper&Carrot (David Revoy)** | Whether dictionary glosses, comprehension questions and TTS reading respect "AI derivation prohibited" | ~30 launch languages | **info@davidrevoy.com** (on the licence page) [V] | Low, but before building |
| 11 | **Saide / African Storybook** and **Pratham Books / StoryWeaver** | Courtesy, bulk export, per-language lists, and permission for StoryWeaver read-along audio (NC-ND) | African languages, Indian languages | **africanstorybook@saide.org.za** [V]; StoryWeaver contact [I] | Medium |
| 12 | **Easy-news publishers**: Deutschlandfunk Nachrichtenleicht, Yle Selkouutiset, SR Klartext, 8 Sidor, DW Learn German | Licence for levelled native news with audio | de, fi, sv | publishers' contact pages [I] | Medium |
| 13 | **NFB / ONF** | Commercial embedding or licensing of short films | French (Canada), English | help.nfb.ca [I] | Low |
| — | SBS, RFI, DW, BBC, independent podcasters | already listed in `podcasts-radio.md` §6 | | | as there |
| — | Musixmatch, LyricFind, Apple | already listed in `music-card.md` §8 | | | as there |

### 7.3 What to avoid

- **Netflix, Prime Video, Disney+, Apple TV integration** of any kind: no API, and Netflix's terms
  bar scraping, data mining and inserting code [V].
- **Showing OpenSubtitles (or any fan) subtitles**, and computing word lists from them, until the
  lawyer says otherwise.
- **Embedding broadcaster players** (France TV, ZDF, ARD, ARTE, RTVE, RAI, TV5MONDE) in the paid
  app without a contract: their terms exclude commercial and subscription use [V].
- **Undocumented partner APIs** (ARTE `api.arte.tv` player and OPA routes) and **bot-walled sites**
  (TV5MONDE 403): never work around them.
- **Vimeo** as a platform (no paid apps without written authorisation) [V].
- **Spotify** for anything but a link (no commercial streaming apps, no sync, no ML) [V].
- **Live radio streams** (`podcasts-radio.md`).
- **NC or ND licences** in the paid app: TED, Khan Academy, StoryWeaver read-along videos, ASb
  stories marked non-commercial, The Conversation for rewriting.
- **Gallica (BnF) digitisations** as text sources for a commercial product; use Gutenberg or
  Wikisource editions.
- **Unvetted Internet Archive films** (`open-archives.md`).
- **The "Project Gutenberg" name** in the product (trademark; strip headers) [V].

---

## 8. Questions for the lawyer

1. Do captions and tap-to-learn overlays on an embedded player (Dailymotion, YouTube trailers)
   "modify" the player under those terms, or display a quotation of the dialogue that needs a
   licence (as with lyrics in `music-card.md`)?
2. Companion mode: may Okiri process a line the learner pastes (personal quotation)? May it
   compute word lists from subtitles it does not display (EU TDM exception, lawful access,
   opt-outs)?
3. CC BY-SA sources (tagesschau, Terra X, SRF, Vikidia, Wikisource, Lingua Libre): confirm that
   share-alike reaches only our derived text or clip, not the app.
4. Pepper&Carrot's "AI derivation prohibited" next to CC BY 4.0: binding or a request?
5. LibriVox and Gutenberg outside the US: confirm the EU status of the specific works we pick, and
   that stripping the Gutenberg header is enough.
6. Licensed series: standard terms to insist on (AI processing, clipping, transcripts, DRM,
   territories, takedown).

---

## 9. Sources

**Read or measured today, 8 December 2026 [V]**

*Video platforms*
- https://developers.dailymotion.com/ and https://developers.dailymotion.com/llms.txt
- https://developers.dailymotion.com/docs/getting-started-with-the-ios-sdk.md
- https://developers.dailymotion.com/reference/ios-sdk-player-methods.md
- https://developers.dailymotion.com/reference/ios-sdk-player-events.md
- https://developers.dailymotion.com/reference/ios-sdk-player-states.md
- https://developers.dailymotion.com/reference/rate-limiting.md
- https://developers.dailymotion.com/reference/generate-time-limited-stream-url.md
- https://legal.dailymotion.com/en/terms-of-use
- `https://api.dailymotion.com/user/{id}`, `/user/{id}/videos`, `/video/{id}/subtitles` (channel
  counts, dates and subtitle samples in §1.1)
- https://vimeo.com/terms and https://vimeo.com/legal/service-terms/api
- https://www.arte.tv/sites/corporate/conditions-generales-dutilisation-cgu/ (CGU, 1 Feb 2025) and
  the seven `arte.tv/{lang}/` editions
- https://www.france.tv/confidentialite/cgu/ (§7 and §13, from the page source)
- https://www.zdf.de/nutzungsbedingungen
- https://www.tagesschau.de/creativecommons (redirects to the CC video index)
- https://github.com/bundesAPI/tagesschau-api (README terms)
- https://www.rtve.es/comunes/aviso_legal.html (RSS terms only)
- tv5monde.com, apprendre.tv5monde.com, enseigner.tv5monde.com, tv5mondeplus.com: **HTTP 403**

*TV and film*
- https://help.netflix.com/legal/termsofuse
- https://developer.apple.com/programs/video-partner/
- https://www.themoviedb.org/api-terms-of-use
- https://api.kinocheck.de
- https://opensubtitles.tawk.help/article/about-the-api
- https://lingopie.com/llms-full.txt
- https://archive.org/advancedsearch.php (`feature_films` counts)

*Audio*
- https://librivox.org/pages/public-domain/ and https://librivox.org/api/info
- `https://librivox.org/api/feed/audiobooks` (full catalogue, 22,552 projects)
- https://www.gutenberg.org/policy/license.html and
  https://www.gutenberg.org/cache/epub/feeds/pg_catalog.csv.gz
- `https://{lang}.wikisource.org/w/api.php?meta=siteinfo` (fr, es, en, ru, ar, vi, cs, hu, hr,
  sk, hi; others rate-limited)
- https://www.openslr.org/94/
- https://developer.spotify.com/policy
- https://developer.apple.com/musickit/
- https://api.radio-browser.info/

*Other formats*
- https://www.peppercarrot.com/en/license/index.html
- https://www.africanstorybook.org/ and https://www.africanstorybook.org/terms.php
- https://globalstorybooks.net/ and https://globalstorybooks.net/faq/
- https://globalvoices.org/about/global-voices-attribution-policy/
- https://www.agenciasinc.es/Sobre-SINC/Licencia-CC
- https://agenciabrasil.ebc.com.br/sobre and
  https://www.ebc.com.br/termos-de-uso-e-condicoes-gerais-do-portal-da-ebc
- `https://commons.wikimedia.org/w/api.php` (Lingua Libre category counts and licence samples)
- https://tatoeba.org/en/downloads
- https://api.forvo.com/plans-and-pricing/
- `https://{lang}.vikidia.org/w/api.php?meta=siteinfo` (counts and licence)
- https://bloomlibrary.org/about (tagline only; needs JavaScript)

**Seen only as search results or secondary reports [I]**
- Dailymotion partner history (ozap.com, universfreebox.com, 2010); dailymotionadvertising.com on
  Unify/TF1.
- ARTE developer portal and community API scripts (apis.io/providers/arte, GitHub gists).
- TV5MONDE: App Store listings, cbnews.fr, alloforfait.fr (TV5MONDEplus ~7,000 hours, subtitles),
  France Éducation international release (TCF, 4,000+ exercises).
- ZDF Terra X CC clips: netzpolitik.org (2019, 2020), presseportal.zdf.de flyer.
- SRF CC videos: srf.ch/wissen/creative-commons pages, horizont.net (pilot to July 2024).
- RaiPlay terms (not found); RSI terms snippet.
- Lingopie deals: prweb.com (RTVE), senalnews.com (ZDF, 2021), Yahoo/Variety (Fuse Media),
  cynopsis.com.
- Netflix API shutdown: techcrunch.com (2013, 2014).
- TMDB commercial price (~$149 a month): apispine.com, TMDB forum.
- Spotify access changes: developer.spotify.com blog (15 Apr 2025, 6 Feb 2026), techcrunch.com
  (6 Feb 2026).
- LyricFind pricing (none published): apis.io, findailist.com.
- StoryWeaver licences and counts: pratham.org, urlscan capture, StoryWeaver blog.
- Lingua Libre totals: meta.wikimedia.org/wiki/Lingua_Libre.
- NFB/ONF terms: help.nfb.ca snippets.
- Agência Brasil's former CC BY 3.0 BR notice: Commons template.
- ARD stream URLs and aggregators: teltarif.de.

**Could not fetch**: tv5monde.com and its sub-sites (403), opensubtitles.com terms and consumers
page (403), musixmatch.com (blocked), StoryWeaver and Bloom pages (JavaScript only), the Gutenberg
plain CSV (too large; the gzip worked), Wikimedia APIs beyond ~20 calls (429).

**Repository documents used**: `docs/content-sources/podcasts-radio.md`,
`docs/content-sources/open-archives.md`, `docs/content-sources/tiktok-embed.md`,
`docs/music-card.md`, `docs/redesign-pass3-notes.md` (the 44-language list),
`docs/backend-news-discover.md`, `docs/speech-worker.md`, `docs/languages/jam.md`,
`backend/supabase/functions/_shared/feed_v2_contract.ts`, `ios/Okiri/Models/FeedItem.swift`.
