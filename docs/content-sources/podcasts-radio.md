# Content source: podcasts and radio (public RSS feeds and streams)

Status: research only, 8 December 2026. Nothing is built, deployed or committed. Evidence tags as
elsewhere in `docs/`: **[V]** read today at the source named (quotes are verbatim, URLs in §7),
**[V-doc]** taken from another Okiri document (named), **[I]** inferred, unverified or my reading of
the terms. **This is not legal advice.** Every "allowed" below is a reading of published terms, and
a lawyer should check it before anything reaches paying users.

Every feed URL in §2 was fetched today by a script that read only the XML (titles, dates,
durations, enclosure count). **No audio was downloaded.**

## The short answer

| Question | Answer |
|---|---|
| Can a paid app stream episodes from a public RSS feed in its own player, "like podcast apps do"? | **Not on the big public broadcasters' terms.** The BBC, Radio France, France Médias Monde (RFI), RTVE, NPR and SBS all limit their feeds to personal, non-commercial use, or require a licence for business use. The BBC puts it in every feed: business use means "you warrant that you have obtained the necessary licence from the BBC". Radio France forbids "un mécanisme de référencement systématique" of its programmes in another app. Podcast apps get away with it partly through directory agreements and partly through tolerance. Radio France withdrew that tolerance from one app (Majelan) in 2019. [V] |
| Transcribe, show the transcript, cut 30–90 s clips, rewrite or level the text, cache the audio? | **All need a licence** from these publishers. The BBC lists "anything plucked from our services … to do computer analysis" as needing permission. Radio France and France Médias Monde forbid machine-learning and AI use; FMM also declares a text-and-data-mining opt-out (`tdm-reservation: 1`). NPR forbids "modify, copy, translate, create a derivative work". [V] |
| What can Okiri use without asking? | **Public-domain and openly licensed audio.** Voice of America audio "produced exclusively by the Voice of America is in the public domain" [V]. But VOA's feeds stopped on 31 March 2025 (§2), so this is an **archive**, not a live source. It still holds about 250 episodes per feed in English (Learning English), Swahili, Hausa, Amharic, Afaan Oromoo, Somali, Haitian Creole, Indonesian and Vietnamese. Creative Commons podcasts are the other route, found through the Podcast Index `podcast:license` tag. |
| Coverage if licences come through? | **Strong for the hardest languages.** SBS Australia alone publishes verified daily feeds in Amharic, Tigrinya, Afaan Oromoo, Somali, Swahili and Filipino, plus 18 more launch languages (24 of the 49 in all). RFI adds Hausa, Kiswahili, Fulfulde and Mandenkan. DW adds Amharic and Portuguese for Africa. The BBC's African services (Swahili, Hausa, Somali, Amharic, Tigrinya, Afaan Oromoo) put their radio **on bbc.com only, with no RSS**. **No usable feed was found** for Lingala, Cebuano, Jamaican Patwa, Nigerian Pidgin, Twi, Cape Verdean Creole, Yoruba, Zulu (in Zulu) or Kikongo. |
| Does it fit the pipeline? | **Yes, cleanly.** It is a new `audio` content kind, an RSS ingest job, a transcription step (ElevenLabs Scribe by URL, or the Omnilingual speech worker), and multi-window clip finding built on the existing ClipFinder port. Difficulty and lexicon reuse the existing code, and level versions reuse `level_versions`. About **20–27 engineer-days**, backend and iOS (§3.8). |
| Cost? | **Small.** Scribe v2/v3 costs **$0.20 per audio hour** [V]. A sensible ingest of 45 minutes a day in each of the 49 languages is about 37 audio hours a day: **about $6.30 a day (~$190 a month) on Scribe**, plus ~5 h a day on the self-hosted Omnilingual worker for the languages Scribe does not list (§4). |
| Recommendation | **(1) Now, no licence needed:** run a public-domain VOA archive pilot (English Learning English, then Swahili, Hausa, Amharic, Afaan Oromoo and Somali) to build and test the pipeline end to end. **(2) In parallel, ask for licences**, in this order: **SBS** (one licence, 24 of our 49 languages, including Amharic, Tigrinya and Afaan Oromoo), **RFI / France Médias Monde** (Journal en français facile, plus Hausa, Kiswahili and Fulfulde), **DW** (Amharic, Portuguese for Africa, Learn German). Approach the **BBC** last: its licence is the most formal, and its African radio has no feed anyway. **(3) Until a licence exists**, at most a "Listen on the publisher's site" link card, never in-app playback (§5). |

---

## 1. Legal: what an app may do with a public feed

### 1.1 What "public RSS" does and does not grant

An RSS feed is a publisher's offer to **podcast clients**: the listener's app fetches the XML and
plays the enclosure file. Nothing in RSS itself carries a licence. What the listener's app may do
comes from:

- (a) the publisher's terms of use;
- (b) any agreement the app has with the publisher or a directory, such as Apple's Podcasts Connect
  terms with creators [I];
- (c) copyright exceptions (quotation, text and data mining, fair use).

Podcast apps mostly stream the file unchanged, with the publisher's own ads and analytics. Okiri
would **transcribe, cut, rewrite and wrap the audio in a paid learning product**. That is a
different use, and every publisher read below reserves it.

The one test case is Majelan, an aggregator that "récupère les flux RSS des éditeurs pour les
proposer gratuitement sur son application". Radio France said in June 2019: « Cela contrevient aux
conditions d'utilisation. Nous leur avons demandé le retrait immédiat de nos podcasts » [V, Clubic].
So a publisher can and does object, even to plain streaming.

### 1.2 Publisher terms, quoted

| Publisher | What the terms say (verbatim, shortened) | Tag |
|---|---|---|
| **BBC** (every World Service and language feed; terms of use §8 and §15) | **In every feed's XML:** "By accessing this feed you are warranting that you are using these feeds in accordance with the BBC's Terms of Use … If you are using these feeds for business or commercial purposes you warrant that you have obtained the necessary licence from the BBC and that BBC services and content are made available strictly in line with the BBC's Distribution Policy." **§8a:** to use "Whole shows · Clips · … Metadata · Anything plucked from our services to develop or train artificial intelligence or to do computer analysis … you'll need to get permission." **§8b:** podcasts may be downloaded "for personal use". **§15:** "You're not allowed to pluck metadata from our content or RSS feeds. … For business use of our RSS feeds you'll need to get our permission, and there may be a fee to pay." **§7d:** do not make "money from our content or services". | [V] |
| **Radio France** (France Inter, France Culture, franceinfo, Mouv', …) | "toute reproduction …, représentation, adaptation, traduction, transformation et/ou transfert vers un site Internet de tiers … est interdite sans l'autorisation écrite préalable de Radio France". The contents may not be used "par des logiciels et/ou système d'intelligence artificielle pour générer du contenu". "L'Utilisateur n'est pas autorisé à mettre en place un mécanisme de référencement systématique de tout ou partie des Contenus (émissions radiophoniques …) permettant de proposer sur un service, une application … autres que ceux de Radio France, le référencement desdits Contenus à destination du public, à fin commerciale notamment, sans l'autorisation écrite préalable". The player is for "usage strictement personnel et privé", and Radio France "n'autorise [pas] le téléchargement et la sauvegarde desdits fichiers". | [V] |
| **France Médias Monde** (rfi.fr, francaisfacile.rfi.fr, France 24, Monte Carlo Doualiya) | "toute reproduction … ou représentation partielle ou intégrale, adaptation, traduction, transformation … est interdite. Il est également strictement interdit de collecter, stocker, utiliser, extraire, reproduire … tout ou partie des Contenus sans autorisation … notamment aux fins d'entraînement … de tout … système … d'intelligence artificielle. Cette clause vaut … opposition … [à] l'exception Fouille de textes et de données … exprimée par … `"tdm-reservation": 1` dans le fichier `/.well-known/tdmrep.json`". Use is granted "pour un usage uniquement personnel et privé". An embedded audio player "est interdit sauf autorisation préalable et écrite". | [V] |
| **Deutsche Welle** | The dw.com legal notice is an imprint only (address, VAT number, director general). **No public reuse terms for audio or feeds were found** on dw.com or learngerman.dw.com. DW distributes its African-language radio free of charge through 300+ partner stations [I: secondary sources only]. Treat it as all rights reserved: ask. | [V imprint; I rest] |
| **RTVE / RNE** ("Condiciones legales del servicio RSS") | A licence is granted for the RSS "de forma gratuita", but "los contenidos no pueden ser redistribuidos, retransmitidos". "El usuario no puede cobrar ni directamente a sus propios usuarios ni indirectamente mediante la inserción de publicidad … por acceder al contenido de rtve.es ni explotarlo económicamente en modo alguno." "El usuario debe utilizar la sindicación en el modo en que se ofrece: título y sumario, y un vínculo." "No puede en ningún caso cambiar, editar, añadir o desvirtuar la información original." The credit line is "Información de rtve.es" plus a link. | [V] |
| **NPR** (and member-station shows on NPR feeds) | "Podcasts are available only for personal, noncommercial use. … you also may link to podcasts from your site, application, platform or service" subject to these conditions: "personal noncommercial use or for noncommercial online use by a 501(c)(3) Nonprofit Corporation"; "provide attribution … 'NPR' … and provide a link back"; "you may not insert any … pre-roll advertising"; "you shall not modify, copy, translate, create a derivative work of, sell, distribute, or sublicense any content." The feeds carry "© NPR - For Personal Use Only". | [V] |
| **SBS Australia** (all language feeds) | "Material may not be reproduced, distributed, downloaded (except for temporary caching purposes for audio or video Material which is streamed), uploaded, modified, copied, adapted or communicated to the public … You may retrieve Material for personal, non-commercial purposes only." Also: "attempt to commercialise or exploit the Material in any way" is prohibited. SBS runs a licensing desk: "You may license articles … Please contact our team". | [V] |
| **Voice of America** | "All text, audio and video material produced exclusively by the Voice of America is in the public domain. Credit for any use of VOA material should be given to voanews.com, Voice of America, or VOA." **But:** material from AFP, AP and Reuters "may not be … rewritten for broadcast or publication or redistributed", and "content … licensed for use in VOA programming only … is not in the public domain". | [V] |
| **Independent podcasts** (Easy Languages, InnerFrench, Radio Ambulante, Raport o stanie świata, …) | All rights reserved unless the feed says otherwise. Example: "© 2026 Easy Languages", "© innerFrench 2023. All rights reserved." [V, feed XML]. Learner podcasts sell transcripts to members, so a free Okiri transcript competes with their business [I]. Ask the creator: many small podcasters would trade rights for promotion [I]. | [V/I] |
| **Creative Commons podcasts** | Use is governed by the licence in the feed (`<podcast:license>` or `<copyright>`). **CC BY** and **CC BY-SA**: allowed with attribution (and share-alike for derived text). **NC**: not in a paid app. **ND**: no clips or rewrites; a verbatim transcript is arguably allowed [I]. None of the broadcaster feeds checked today carries a CC licence [V]. | [I] |
| **Sveriges Radio** (open API) | The API documentation says only that material "får inte användas på ett sådant sätt att det skulle kunna skada Sveriges Radios oberoende eller trovärdighet". The full terms page (`sverigesradio.se/artikel/api-villkor`) refused our fetch with a 403. The feeds say "Copyright Sveriges Radio 2026. All rights reserved." | [V partial] |

### 1.3 Activity by activity

The rows are what Okiri would do. The columns are the legal routes.

| Activity | Public broadcasters (BBC, Radio France, RFI, RTVE, NPR, SBS, DW) | VOA (own material) | CC BY / BY-SA podcasts | Independent, all rights reserved |
|---|---|---|---|---|
| **Show the episode title, description and art, with a link out** | **Needs a licence (BBC):** "pluck metadata" is forbidden and business use needs a metadata licence. **Conditions (RTVE):** title, summary and link only, credited "Información de rtve.es", and no economic exploitation; a subscription app is arguably exploitation [I]. **Forbidden without authorisation (Radio France):** systematic referencing in a third-party app. **Conditions (NPR):** linking is fine, but only for personal or 501(c)(3) use. [V] | Allowed (credit VOA) | Allowed (attribution) | Usually tolerated: directories do this [I] |
| **Stream the enclosure in Okiri's player** | **Needs a licence.** Every publisher limits use to personal, non-commercial use, or demands a licence for business use. SBS allows only "temporary caching" for streaming, by a personal user. | Allowed | Allowed (BY/BY-SA; not NC in a paid app) | Grey: implied licence by publishing a feed, revocable (Majelan) [I]. Ask |
| **Machine-transcribe** (Scribe or Omnilingual) | **Needs a licence.** BBC: "computer analysis" needs permission. FMM: TDM opt-out plus an AI ban. Radio France: AI ban. | Allowed | Allowed | Needs permission [I] |
| **Show the transcript to learners** | **Needs a licence**: it reproduces the spoken text | Allowed (exclude AP, Reuters and AFP segments) | Allowed (BY-SA: share-alike on the transcript) | Needs permission |
| **Cut a 30–90 s clip into the feed** | **Needs a licence.** BBC lists "Clips". A quotation exception is unlikely to cover a feed product built from excerpts [I]. | Allowed | Allowed (not ND) | Needs permission |
| **Rewrite or level the text** (adaptation or translation) | **Needs a licence.** Explicitly barred by NPR, Radio France and FMM. Okiri's news posture (facts in its own words, overlap-checked, credited and linked; see `backend-news-discover.md`) protects the output, **but getting the facts requires transcribing**, which is itself restricted here [I]. | Allowed | Allowed (BY-SA: share-alike) | Needs permission |
| **Cache or re-host the audio** (Okiri storage or CDN) | **Forbidden without a licence.** Radio France: no download or saving. SBS: temporary streaming cache only. | Allowed | Allowed | Needs permission |
| **Live streams** (BBC World Service, RFI, DW live) | Same terms. Live radio also cannot be transcribed ahead of time or levelled, so it is a poor learning item. **Do not use** [I]. | n/a (VOA radio mostly off air) | n/a | n/a |

**Bottom line:** for the broadcasters, the realistic categories are **"needs a licence"** for
anything beyond a link, and **"forbidden"** for AI processing at Radio France and FMM unless they
write a licence that says otherwise. Only **VOA's own material** and **CC BY / BY-SA podcasts**
fall under "allowed with conditions" (attribution, and share-alike where it applies).

### 1.4 Directory APIs (for discovery, not for rights)

| API | Cost and access | Terms that matter | Tag |
|---|---|---|---|
| **Apple Podcasts / iTunes Search API** (`itunes.apple.com/search?media=podcast`) | Free, no key. Returns `feedUrl`, track count and the latest release date. | "limited to approximately 20 calls per minute (subject to change)". Promotional content may be used "only to promote store content and not for entertainment purposes". Large sites "should set up caching logic". In practice it throttled hard today: most calls failed after the first dozen. | [V] |
| **Podcast Index API** (`api.podcastindex.org`) | **Free key** ("Register for a free API key"). The docs are MIT-licensed. Signed requests need `User-Agent`, `X-Auth-Date`, `X-Auth-Key` and `Authorization`. | ToS v1.1: "by using our APIs, you do not acquire ownership of any rights in … the content that is accessed through our APIs". Rate limits are set at Podcast Index's discretion. Exposes `transcripts`, `podcast:license`, language and value tags, so it is **the best way to find CC-licensed feeds and official transcripts**. | [V] |
| **fyyd** (`api.fyyd.de/0.2/search/podcast?term=`) | Free, no key; used for discovery today | Its catalogue leans German. Terms not read. | [V use; I terms] |

None of these grants any right to the audio. They only find feeds.

---

## 2. Coverage by language

**Columns:**

- **Freq**: the median gap between the last 20 episodes.
- **Length**: the median `itunes:duration`.
- **Transcript**: an official transcript, either a `podcast:transcript` tag in the feed (machine-readable) or a text the publisher posts on the web.

All feeds were fetched today [V] unless marked. "Archive" means the feed resolves but its last
episode is old.

**Rights column:**

- **L**: needs a licence (§1);
- **PD**: public domain (VOA);
- **?**: ask the creator.

### 2.1 Original waves

| Language | Feed (publisher) | Feed URL | Freq | Length | Type | Transcript | Rights |
|---|---|---|---|---|---|---|---|
| French | Journal en français facile (RFI) | `https://www.rfi.fr/fr/podcasts/journal-fran%C3%A7ais-facile/podcast` | daily | 10 min | news, **learner level** | Text on francaisfacile.rfi.fr (linked from the podcast page [V]; that it is the full script is [I]) | L |
| French | Les pieds sur terre (France Culture, Radio France) | `https://radiofrance-podcast.net/podcast09/35099478-7c72-4f9e-a6de-1b928400e9e5/podcast_14303c46-3c2f-486f-a063-fadf9719bff3.xml` | daily | 29 min | testimony, documentary | no | L (AI use barred) |
| French | SBS French | `https://sbs-ondemand.streamguys1.com/sbs-french/` | several a day | 11 min | news, interviews | no | L |
| French | Easy French (Easy Languages) | `https://www.easyfrench.fm/rss` | weekly | 28 min | learner conversation | members only [I] | ? |
| French | InnerFrench | `https://podcast.innerfrench.com/feed.xml` | ~2 weeks (last 14 Sep 2026) | 34 min | learner B1–B2 | paid [I] | ? |
| Spanish | Radio Ambulante | `https://www.omnycontent.com/d/playlist/e73c998e-6e60-432f-8610-ae210140c5b1/b3c9b6e7-72ba-45c4-aff9-b1e7012d213b/092b66a8-4329-4183-bb12-b1e7012d216f/podcast.rss` | weekly | 39 min | narrative journalism (Latin America) | **yes** (`podcast:transcript`) | ? (© iHeartMedia in feed) |
| Spanish | Las mañanas de RNE (RTVE) | `https://api2.rtve.es/api/programas/119312/audios.rss` | daily | long (not measured) | news magazine | no | L. The feed returned **403 to a plain scripted client** and 200 to a browser-like one: bot filtering [V] |
| Spanish | El Invitado de RFI | `https://www.rfi.fr/es/programas/el-invitado-de-rfi/podcast` | daily | 20 min | interview | no | L |
| Spanish | SBS Spanish | `https://sbs-ondemand.streamguys1.com/sbs-spanish/` | several a day | 12 min | news, interviews | no | L |
| Spanish | Easy Spanish | `https://www.easyspanish.fm/rss` | weekly | 23 min | learner | members [I] | ? |
| English | 6 Minute English (BBC Learning English) | `https://podcasts.files.bbci.co.uk/p02pc9tn.rss` | weekly | 6 min | **learner** | Transcripts on the BBC Learning English site [I] | L |
| English | Learning English Conversations (BBC) | `https://podcasts.files.bbci.co.uk/p02pc9zn.rss` | weekly | 3 min | learner | site [I] | L |
| English | Global News Podcast (BBC World Service) | `https://podcasts.files.bbci.co.uk/p02nq0gn.rss` | twice a day | 28 min | news | no | L |
| English | Up First (NPR) | `https://feeds.npr.org/510318/podcast.xml` | daily | 13 min | news | no (site transcripts [I]) | L ("For Personal Use Only") |
| English | **VOA Learning English** (archive) | `https://learningenglish.voanews.com/podcast/?zoneId=1689` (daily, 30 min) · `…zoneId=3521` As It Is (5 min) · `…zoneId=4456` Everyday Grammar | was daily; **last episode 31 Mar 2025** | 5–30 min | **learner (slow, controlled vocabulary)** | Full text on each episode page [I] | **PD** |
| Portuguese (BR) | BBC Lê (BBC News Brasil) | `https://podcasts.files.bbci.co.uk/p09qw1cn.rss` | every 2 days | 11 min | articles read aloud | The article is the script [I] | L |
| Portuguese (BR) | O Assunto (g1, Globo) | `https://www.omnycontent.com/d/playlist/651a251e-06e1-47e0-9336-ac5a00f41628/04561b43-753d-4784-8e19-ac8b00e86411/3036d550-85b2-4301-b1e4-ac8b00e8641f/podcast.rss` | daily | 27 min | news explainer | **yes** (`podcast:transcript`) | ? |
| Portuguese (BR) | O Mundo Agora (RFI Brasil) | `https://www.rfi.fr/br/podcasts/o-mundo-agora/podcast` | weekly | 5 min | commentary | no | L |
| Portuguese (BR) | SBS Portuguese | `https://sbs-ondemand.streamguys1.com/sbs-portuguese/` | ~daily | 10 min | news | no | L |
| German | Langsam gesprochene Nachrichten (DW) | `https://rss.dw.com/xml/DKpodcast_lgn_de` | daily | 9 min | news, **learner (slow)** | Manuscript on DW Learn German [I] | L (DW terms not found) |
| German | Top-Thema mit Vokabeln (DW) | `https://rss.dw.com/xml/DKpodcast_topthemamitvokabeln_de` | ~2 a week | 3 min | **learner B1**, glossary | Manuscript [I] | L |
| German | tagesschau in 100 Sekunden (ARD) | `https://www.tagesschau.de/export/podcast/hi/tagesschau-in-100-sekunden/` | hourly (feed holds 1 item) | 2 min | news | no | L [I] |
| German | Easy German | `https://proxyfeed.svmaudio.com/feeds/easygerman/feed.xml` | every 4 days | 32 min | learner conversation | **yes** (VTT) | ? |
| German | SBS German | `https://sbs-ondemand.streamguys1.com/sbs-german/` | several a day | 7 min | news | no | L |
| Italian | Easy Italian | `https://www.easyitalian.fm/rss` | weekly | 28 min | learner | members [I] | ? |
| Italian | SBS Italian | `https://sbs-ondemand.streamguys1.com/sbs-italian/` | several a day | 12 min | news | no | L |
| Dutch | NOS Met het Oog op Morgen (NPO Radio 1) | `https://podcast.npo.nl/feed/met-het-oog-op-morgen.xml` | daily | 52 min | news | no | L [I] |
| Dutch | Echt Gebeurd | (Omny) `https://www.omnycontent.com/d/playlist/61ee9ca4-a1b2-4660-9651-b2b70035edf5/0c13f220-bf12-49ed-9d47-b2f100f7c60c/c39fca6c-3f36-4b12-a7e8-b2f100f7c61a/podcast.rss` | weekly | 12 min | true stories | no | ? |
| Dutch | SBS Dutch / Easy Dutch | `https://sbs-ondemand.streamguys1.com/sbs-dutch/` · `https://www.easydutch.fm/rss` | daily / every 2 weeks | 9 / 23 min | news / learner | no | L / ? |
| Turkish | SBS Turkish | `https://sbs-ondemand.streamguys1.com/sbs-turkish/` | several a day | 12 min | news | no | L |
| Turkish | Easy Turkish | `https://www.easyturkish.fm/rss` | weekly | 23 min | learner | members [I] | ? |
| Polish | Raport o stanie świata (Dariusz Rosiak) | `https://anchor.fm/s/13a6bdec/podcast/rss` | every 2 days | 73 min | international affairs | **yes** (SRT) | ? |
| Polish | SBS Polish | `https://sbs-ondemand.streamguys1.com/sbs-polish/` | daily | 8 min | news | no | L |
| Indonesian | SBS Indonesian | `https://sbs-ondemand.streamguys1.com/sbs-indonesian/` | daily | 10 min | news | no | L |
| Indonesian | Flora Carita (BBC Indonesia) | `https://podcasts.files.bbci.co.uk/p0dbsl80.rss` | weekly | 29 min | stories | no | L |
| Indonesian | VOA Indonesia (archive) | `https://www.voaindonesia.com/podcast/?zoneId=5982` (VOA This Morning) | was daily; last 14 Mar 2025 | 17 min | news | site text [I] | **PD** |
| Vietnamese | SBS Vietnamese | `https://sbs-ondemand.streamguys1.com/sbs-Vietnamese/` | several a day | 8 min | news | no | L |
| Vietnamese | VOA Tiếng Việt (archive) | `https://www.voatiengviet.com/podcast/?zoneId=7339` (Điểm tin Việt Nam) | was daily; last 15 Mar 2025 | 14 min | news | site text [I] | **PD** |

### 2.2 Added later

| Language | Feed (publisher) | Feed URL | Freq | Length | Type | Transcript | Rights |
|---|---|---|---|---|---|---|---|
| Czech | **No feed verified.** Český rozhlas shows such as Vinohradská 12 exist [I]; directory searches found none today. Radio Prague International's feeds are in German, English and other languages, not Czech [V]. | — | — | — | — | — | — |
| Swedish | P3 Dokumentär (Sveriges Radio) | `https://api.sr.se/api/rss/pod/3966` | weekly | 72 min | documentary | no | L |
| Swedish | Klartext (SR, **easy Swedish news**) | Programme 493 in SR's API. Its **podcast files stopped in 2021**; broadcasts are on the SR site and app only [V API] | — | 5 min | learner news | text on site [I] | L |
| Norwegian | Dagsnytt 18 (NRK) | `https://podkast.nrk.no/program/dagsnytt_atten.rss` | the feed holds 4 items, last 11 Aug 2026 | 59 min | news debate | no | L. NRK keeps most of its audio in its own app [I] |
| Norwegian | Norsklærer Karense | `https://karense.podomatic.com/rss2.xml` | irregular (last 10 May 2026) | 46 min | **learner** | no | ? |
| Danish | **No feed verified** (DR keeps its podcasts in DR LYD [I]) | — | — | — | — | — | — |
| Finnish | Maailmanpolitiikan arkipäivää (Yle) | `https://feeds.yle.fi/areena/v1/series/1-1509042.rss` | weekly | 24 min | world affairs | no | L |
| Finnish | Yle Selkouutiset (**easy Finnish news**) | not found by directory search [I] | daily [I] | ~5 min [I] | learner news | text on yle.fi [I] | L |
| Romanian | **No audio feed verified.** RFI România's site RSS carries image enclosures, not audio [V]; SBS Romanian stopped in April 2023 [V] | — | — | — | — | — | — |
| Hungarian | Telex Podcast | `https://anchor.fm/s/dcfcc3bc/podcast/rss` | every 2–3 days (last 5 Sep 2026) | 65 min | news talk | no | ? |
| Malay | **No feed verified** (BFM 89.9 podcasts are mostly English [I]) | — | — | — | — | — | — |
| Croatian | SBS Croatian | `https://sbs-ondemand.streamguys1.com/sbs-croatian/` | daily | 10 min | news | no | L |
| Slovak | SBS Slovak (archive, last May 2023) | `https://sbs-ondemand.streamguys1.com/sbs-slovak/` | — | 9 min | news | no | L |
| Afrikaans | **No feed verified** (RSG, SABC [I]) | — | — | — | — | — | — |
| Galician | Efervesciencia | `https://feeds.ivoox.com/feed_fg_f1264656_filtro_1.xml` | every 3–4 days | 32 min | science talk | no | ? |
| Catalan | Mans (Catalunya Ràdio, 3Cat) | `https://dinamics.3cat.cat/public/podcast/catradio/xml/8/4/podprograma548.xml` | weekly | 47 min | culture | no | L [I] |
| Catalan | Easy Catalan | `https://www.easycatalan.fm/rss` | weekly | 26 min | learner | members [I] | ? |

### 2.3 Underserved

| Language | Feed (publisher) | Feed URL | Freq | Length | Type | Transcript | Rights |
|---|---|---|---|---|---|---|---|
| Swahili | Jukwaa la Michezo · Niko Base · Ukweli au Uongo · Mazingira Leo (RFI Kiswahili) | `https://www.rfi.fr/sw/makala/jukwaa-la-michezo/podcast` (also `…/niko-base/podcast`, `…/ukweli-au-uongo/podcast`, `…/mazingira-leo-dunia-yako-kesho/podcast`) | weekly each | 10–24 min | sport, youth, fact-check, environment | no | L |
| Swahili | SBS Swahili | `https://sbs-ondemand.streamguys1.com/sbs-swahili/` | daily | 11 min | news | no | L |
| Swahili | VOA Swahili (archive) | `https://www.voaswahili.com/podcast/?zoneId=3036` (Alfajiri) · `…zoneId=2948` (Jioni) · `…zoneId=4821` (Kwa Undani) | was daily; last 31 Mar 2025 | 30 min | news | no | **PD** |
| Swahili | BBC Swahili radio (Amka na BBC, Dira ya Dunia) | **no RSS**: on bbc.com/swahili only, e.g. `/swahili/bbc_swahili_radio/w1730vrk33bj4pv` | daily | 30 min | news | no | L |
| Swahili | DW Kiswahili radio | **no RSS found**: on dw.com/sw only | daily | 30 min | news | no | L |
| Lingala | **None.** Radio Okapi posts MP3 bulletins with "no reuse licence" [V-doc `lingala-frequency.md`]. No RFI, DW, BBC, SBS or VOA feed exists | — | — | — | — | — | — |
| Haitian Creole | VOA Kreyòl (archive) | `https://www.voanouvel.com/podcast/?zoneId=430` · `…zoneId=432` · `…zoneId=582` | was daily; last 31 Mar 2025 | 30 min | news | no | **PD** |
| Haitian Creole | (French) Journal d'Haïti et des Amériques, RFI | `https://www.rfi.fr/fr/podcasts/journal-ha%C3%AFti-am%C3%A9riques/podcast` | daily | 30 min | news **in French** | no | L |
| Tagalog | SBS Filipino | `https://sbs-ondemand.streamguys1.com/sbs-filipino/` | daily | 9 min | news, community (Taglish) | no | L |
| Cebuano | **None found** | — | — | — | — | — | — |
| Jamaican Patwa | **None found** in Patwa. `language-opportunity-research.md` also found podcasts "thin" [V-doc] | — | — | — | — | — | — |
| Nigerian Pidgin | **None found.** BBC News Pidgin is digital-only: no radio and no podcast feed | — | — | — | — | — | — |
| Somali | SBS Somali | `https://sbs-ondemand.streamguys1.com/sbs-somali/` | daily | 9 min | news | no | L |
| Somali | VOA Somali (archive) | `https://www.voasomali.com/podcast/?zoneId=3062` (Subaxnimo) · `…zoneId=3057` (Fiidnimo) | was daily; last 31 Mar 2025 | 30–60 min | news | no | **PD** |
| Somali | BBC Somali radio (Dunida iyo Maanta) | **no RSS**: bbc.com/somali only | daily | 60 min | news | no | L |
| Twi | **None found** | — | — | — | — | — | — |
| Cape Verdean Creole | **None found** in Kriolu. DW's Praça Pública (Portuguese) covers Cabo Verde [I]: `https://rss.dw.com/xml/podcast_jornal-pt` (daily, 20 min) | — | — | — | — | — | — |

### 2.4 Non-Latin scripts

| Language | Feed (publisher) | Feed URL | Freq | Length | Type | Transcript | Rights |
|---|---|---|---|---|---|---|---|
| Japanese | NHKラジオニュース (NHK) | `https://www.nhk.or.jp/s-media/news/podcast/list/v1/all.xml` | many a day | 5 min | news | no | L [I] |
| Japanese | SBS Japanese | `https://sbs-ondemand.streamguys1.com/sbs-japanese/` | daily | 10 min | news | no | L |
| Korean | SBS Korean | `https://sbs-ondemand.streamguys1.com/sbs-korean/` | daily | 8 min | news | no | L |
| Korean | KBS World Radio | `world.kbs.co.kr/rss/…` returned 403 [V] | — | — | — | — | L |
| Chinese (Mandarin) | SBS Mandarin | `https://sbs-ondemand.streamguys1.com/sbs-mandarin/` | many a day | 8 min | news | **yes on some episodes** (JSON, VTT, TXT) [V] | L |
| Hindi | Dinbhar (BBC Hindi) | `https://podcasts.files.bbci.co.uk/p09ds7zx.rss` | daily | 30 min | news | no | L |
| Hindi | SBS Hindi | `https://sbs-ondemand.streamguys1.com/sbs-hindi/` | daily | 8 min | news | no | L |
| Russian | Что это было? (BBC Russian) | `https://podcasts.files.bbci.co.uk/p076qqzl.rss` | daily | 28 min | news explainer | no | L |
| Russian | SBS Russian | `https://sbs-ondemand.streamguys1.com/sbs-russian/` | daily | 8 min | news | no | L |
| Russian | Learn Russian with Max · Easy Russian | `https://anchor.fm/s/6f65684/podcast/rss` · `https://www.easyrussian.fm/rss` | weekly | 38 / 26 min | **learner** | no | ? |
| Arabic | يستحق الانتباه (BBC Arabic) | `https://podcasts.files.bbci.co.uk/p0h6d6nm.rss` | daily | 24 min | news | no | L |
| Arabic | SBS Arabic | `https://sbs-ondemand.streamguys1.com/sbs-arabic24/` | many a day | 11 min | news | **yes on some episodes** [V] | L |
| Greek | SBS Greek | `https://sbs-ondemand.streamguys1.com/sbs-greek/` | many a day | 6 min | news | no | L |
| Greek | Easy Greek | `https://www.easygreek.fm/rss` | weekly | 32 min | learner | members [I] | ? |

### 2.5 Candidate languages

| Language | Feed (publisher) | Feed URL | Freq | Length | Type | Transcript | Rights |
|---|---|---|---|---|---|---|---|
| Amharic | የዓለም ዜና, world news (DW Amharic) | `https://rss.dw.com/xml/podcast_amh_nachrichten` | daily | 11 min | news | no | L |
| Amharic | ዜና መጽሔት, news magazine (DW Amharic) | `https://rss.dw.com/xml/podcast_amh_zeitfunk` | daily | 22 min | magazine | no | L |
| Amharic | SBS Amharic | `https://sbs-ondemand.streamguys1.com/sbs-amharic/` | ~daily | 10 min | news, community | no | L |
| Amharic | BBC Amharic news (radio) | **no RSS**: `bbc.com/amharic/bbc_amharic_radio/programmes/w13xttnt` | daily | 20 min | news | no | L |
| Amharic | VOA Amharic (archive) | `https://amharic.voanews.com/podcast/?zoneId=3303` | was daily; last 31 Mar 2025 | 60 min | news | no | **PD** |
| Yoruba | **None found.** BBC News Yorùbá is digital-only | — | — | — | — | — | — |
| Tigrinya | SBS Tigrinya | `https://sbs-ondemand.streamguys1.com/sbs-tigrinya/` | ~daily | 10 min | news, community | no | L |
| Tigrinya | BBC Tigrinya news (radio) | **no RSS**: `bbc.com/tigrinya/bbc_tigrinya_radio/programmes/w13xttny` | daily | 15 min | news | no | L |
| Tigrinya | VOA Tigrinya | the site did not answer today [V] | — | — | — | — | PD if the archive exists |
| Hausa | Tattaunawa · Lafiya Jari ce (RFI Hausa) | `https://www.rfi.fr/ha/shirye-shirye/tattaunawa/podcast` · `https://www.rfi.fr/ha/shirye-shirye/lafiya/podcast` | ~2 a week · weekly | 10 min | listeners' views · health | no | L |
| Hausa | VOA Hausa (archive) | `https://www.voahausa.com/podcast/?zoneId=3142` (Shirin Safe) and `3143`, `3144`, `3145` | was 4 a day; last 31 Mar 2025 | 30 min | news | no | **PD** |
| Hausa | BBC Hausa radio (Shirin Safe, Rana, Hantsi) | **no RSS** (bbc.com/hausa only). The only BBC Hausa feed, `p08mlgcb` (Korona), ended in 2021 | 4 a day | 30 min | news | no | L |
| Hausa | DW Hausa radio | **no RSS found** (dw.com/ha only) | daily | 30 min | news | no | L |
| Afaan Oromoo | SBS Afaan Oromoo | `https://sbs-ondemand.streamguys1.com/sbs-oromo/` | ~daily (first episodes 2025–26) | 12 min | news, community | no | L |
| Afaan Oromoo | BBC Afaan Oromoo news (radio) | **no RSS**: `bbc.com/afaanoromoo/bbc_afaanoromoo_radio/programmes/w13xttnw` | daily | 20 min | news | no | L |
| Afaan Oromoo | VOA Afaan Oromoo (archive) | `https://www.voaafaanoromoo.com/podcast/?zoneId=3295` | was daily; last 31 Mar 2025 | 30 min | news | no | **PD** |
| Zulu | Be Zulu! Podcast | `https://feeds.feedburner.com/bezulu` | ~monthly | 67 min | about Zulu culture, **mostly in English** (`lang=en-us`) | no | ? |
| Zulu | **No Zulu-language broadcaster feed found** (Ukhozi FM, SABC [I]) | — | — | — | — | — | — |
| Kikongo | **None found** (Radio Okapi has Kikongo bulletins on its site, with no licence [I]) | — | — | — | — | — | — |
| Fula (Fulfulde) | Koɗo men hannde (RFI Fulfulde) | `https://www.rfi.fr/ff/taskaramji/ko%C9%97o-men-hannde/podcast` | daily | 5 min | guest interview | no | L |
| (Bambara, for reference) | Mɔgɔ weelelenw · Kalanso sira kan (RFI Mandenkan) | `https://www.rfi.fr/ma/j%C9%9Bmukanw/m%C9%94g%C9%94-weelelenw/podcast` · `…/kalanso-sira-kan/podcast` | daily · weekly | 6 · 10 min | interviews · education | no | L |

### 2.6 What the coverage says

- **SBS is the single most valuable catalogue.** It has verified, current feeds in 24 of the 49
  languages. Those include Amharic, Tigrinya, Afaan Oromoo, Somali, Swahili, Filipino and
  Croatian, where nothing else is fresh. Episodes are short (6–12 min): already near feed size.
  Some feeds carry official transcripts (Mandarin, Cantonese, Arabic).
- **RFI is unique for West African and Sahel languages**: Hausa, Kiswahili, Fulfulde and
  Mandenkan, as daily or weekly shows of 5–24 min. It also has the best learner-level French
  feed (Journal en français facile).
- **The BBC's African radio cannot be ingested as RSS at all.** Swahili, Hausa, Somali, Amharic,
  Tigrinya and Afaan Oromoo run 15–60 min daily bulletins, but they are on bbc.com pages only.
  BBC Pidgin, Yorùbá and Igbo are digital-only. BBC feeds exist for Hindi, Russian, Arabic,
  Portuguese (BR), Indonesian and Learning English [V].
- **VOA's archive is the only rights-clear source** for Swahili, Hausa, Amharic, Afaan Oromoo,
  Somali, Haitian Creole, Indonesian, Vietnamese and English learner content. It is frozen at
  March–April 2025, so use it for features and learner shows, not "news".
- **Learner-level audio with official texts** exists for French (RFI Français facile), German
  (DW Langsam gesprochene Nachrichten, Top-Thema), English (BBC Learning English, VOA Learning
  English), Swedish (Klartext, web only) and Finnish (Selkouutiset, web only).
- **Gaps that podcasts will not fill:** Lingala, Cebuano, Jamaican Patwa, Nigerian Pidgin, Twi,
  Cape Verdean Creole, Yoruba, Zulu, Kikongo, plus Czech, Danish, Romanian, Malay and Afrikaans
  (no feed verified today). These stay on YouTube, Okiri originals and creator deals.

---

## 3. Fit: how it plugs into Okiri's pipeline

Read for this section:

- `docs/backend-clip-pool.md`;
- `docs/backend-news-discover.md`;
- `docs/omnilingual-vs-mms.md`;
- `docs/speech-worker.md`;
- the functions: `ingest`, `enrich`, `_shared/clip_finder.ts`, `_shared/difficulty.ts`, `_shared/feed_v2_contract.ts`, `_shared/proxy.ts` (stt-proxy).

The design mirrors the clip pool: scheduled server-side jobs build a shared pool, and the app
only reads it.

```
pg_cron ─► audio_ingest (hourly) ─► RSS/Atom feeds of approved, rights-cleared shows (conditional GET)
                │  new episodes → audio_episodes (candidate)
                ▼
pg_cron ─► audio_enrich (every 10 min)
                │  1. official transcript (podcast:transcript VTT/JSON/SRT) if present
                │  2. else ElevenLabs Scribe with source_url = enclosure (no download through Supabase)
                │  3. else speech worker (Omnilingual 1B) /v1/captions/jobs with the URL
                │  4. LLM punctuation pass (Omnilingual output has none)
                │  5. multi-window ClipFinder → 30–90 s clips at sentence boundaries
                │  6. difficulty + lexicon profile per clip
                ▼
           audio_clips (ready) ─► feed v2 (new kind "audio") ─► app (AVPlayer on the enclosure, clipStart…clipEnd)
                └─► originals(kind "audio") ─► level_versions (shared levelled text), only where the licence allows
```

### 3.1 A rights gate before anything else

- Add a `rights` record per feed: `tier` (`licensed`, `public_domain`, `cc_by`, `cc_by_sa`,
  `link_only` or `blocked`) plus boolean flags `may_stream`, `may_transcribe`,
  `may_show_transcript`, `may_clip`, `may_rewrite`, `may_cache`, an `attribution` template, a
  `link_required` flag and a `licence_ref` (contract or URL).
- **Every job checks the flag for its step.** The owner sets them; discovery never does. This
  follows the clip pool's channel review (`status = 'pending'` until approved).
- Effort: part of the schema work below.

### 3.2 Schema: migration `0025_audio_pool.sql`, for review only

| Table | Holds |
|---|---|
| `audio_feeds` | Feed URL, publisher, show title, language, the rights record (§3.1), `etag`, `last_modified`, `poll_interval_hours`, `last_polled_at`, `status`: pending, approved or blocked |
| `audio_episodes` | `guid`, feed, title, episode page URL, `enclosure_url`, `enclosure_bytes`, `duration_seconds`, `published_at`, `transcript_source` (official, scribe or omnilingual), `transcript_status`, transcript segments (jsonb, **stored only if `may_show_transcript`**; otherwise only derived numbers, as the clip pool does for YouTube), `expires_at` |
| `audio_clips` | Episode, `clip_start`, `clip_end`, clip text (if allowed), `estimated_band`, `difficulty` jsonb, `lex` profile, `topics`, `pool_status` |

- RLS as in 0003: clients read `ready` clips only, and only the service role writes.
- Effort: **1–1.5 days**, including RLS tests on local Postgres.

### 3.3 Ingest: a new `audio_ingest` function, not an extension of `ingest`

- **Why separate:** `ingest` is built around YouTube quota units (`QuotaBudget`, Pacific day,
  `videos.list` admission rules). RSS has no quota. It needs conditional GET (`If-None-Match`,
  `If-Modified-Since`), polite intervals and XML parsing.
- **What it reuses:** `runtime.ts` (`runScheduled`, `startRun`, `finishRun`, the cron secret),
  the `ingest_runs` table and pg_cron via `clip_pool_invoke`.
- **A new `_shared/rss.ts`:** pure parsing of RSS 2.0, the iTunes namespace and the Podcasting 2.0
  `transcript` and `license` tags. `feed-engine-build-plan.md` §FE planned an `rss.ts` for news,
  which FE-7 removed, so its fixtures list (bad dates, HTML in summaries) can be revived.
- **Admission:**
  - the language matches the feed;
  - the duration is 1 min–3 h;
  - the episode is not older than the feed's freshness window (news 7 days, features 90 days, VOA
    archive unlimited);
  - the enclosure type is audio (RFI's site RSS carries image enclosures, which shows why);
  - a sensitive-topic screen (reuse `guardrails.ts`).
- Effort: **2–3 days** with tests.

### 3.4 Transcription: a new `audio_enrich` function

The steps, in order:

1. **Official transcript first.** Fetch `podcast:transcript`, preferring VTT or JSON (timed) over
   SRT, then TXT. Parse it into `TranscriptSegment[]`, the type ClipFinder already uses. Found
   today on SBS (some languages), Easy German, Radio Ambulante, O Assunto and Raport. [V]
2. **ElevenLabs Scribe** for the languages it lists: send `source_url` = the enclosure URL, so no
   audio passes through the Edge Function.
   - The API accepts "The URL of an audio or video file to transcribe". The limits are 5 GB and
     15 h. Webhooks are supported, which suits a 10-minute job.
   - Scribe v3 costs $0.20 an hour [V]. Use word timestamps, `language_code` and keyterms from
     the lexicon.
   - The existing `stt-proxy` already holds `ELEVENLABS_API_KEY` server-side (`_shared/proxy.ts`).
     Add a separate daily cap counter `stt_feed_seconds`, like `stt_bytes`.
3. **The Omnilingual speech worker** for the languages Scribe does not list today [V list]:
   Tigrinya, Afaan Oromoo, Kikongo, Haitian Creole, Twi, Nigerian Pidgin and Jamaican Patwa.
   Use `POST /v1/captions/jobs` with the URL, already built in `speech-worker/okiri_speech/api.py`.
   - Batch runs on CPU (RTF about 0.28; one 4-vCPU machine does about 170 audio hours a day)
     [V-doc `omnilingual-vs-mms.md` §8].
   - Its output is lower-case and unpunctuated, so it **needs the LLM correction pass** before
     sentence-boundary clipping.
4. **Language-quality routing:**
   - **Excellent / High** (most European languages, Swahili, Filipino, Hindi, Mandarin): Scribe
     alone.
   - **Good** (Hausa, Arabic, Korean, Afrikaans): Scribe plus spot checks.
   - **Moderate, 25–50% WER** (Amharic, Somali, Yoruba, Zulu, Igbo): run Scribe and Omnilingual
     and keep the better by confidence. Show the transcript as "auto transcript" and never
     tap-to-learn on low-confidence words. This follows the speech worker's rule that "corrected
     words are never mistaken for heard words". [V Scribe buckets; I routing]
- Effort: **3–4 days**, including the webhook path, the cap counter and the worker call.

### 3.5 Segmenting episodes into feed clips

- `clip_finder.ts` already chooses **one** 30–90 s window per video. The conditions are: it
  starts at a sentence start and ends on `. ! ? …`; it skips the intro and outro; it keeps speech
  density in band; it falls back to caption-line boundaries.
- Add `allWindows(segments, duration, cfg, maxClips)`. It picks windows greedily by score with no
  overlap and a minimum gap, so a 15-minute SBS bulletin yields 4–8 clips and a 30-minute show
  10–15.
- **Jingle and music detection:** windows where Scribe or Omnilingual return no words for more
  than 3 s are excluded by the density rule already [I].
- **Story boundaries in news bulletins:** add a cheap LLM pass that labels topic shifts, so a
  clip never spans two stories [I].
- The ClipFinder tests mirror the Swift `FeedEngineTests`. The new function gets its own tests and
  does not change `choose`.
- Effort: **2 days**.

### 3.6 Difficulty, lexicon and levelling

- **Difficulty:** `estimateDifficulty` (speech rate, mean sentence length, rarity) works unchanged
  on clip segments. Radio speech is fast and dense, so expect most news clips to land at B1–C1.
  The learner shows (RFI Français facile, DW LGN, VOA Learning English) are the A2–B1 supply. The
  cut points are still uncalibrated, so keep `levelIsEstimate: true`.
- **Lexicon:** reuse `lexicon.ts` to compute the `lex` profile, as video and news do, so coverage
  works on the device.
- **Level rewrites:**
  - Create an `originals` row of `kind = 'audio'` whose body is the clip transcript, and let
    `level_versions` write the shared versions. The faithfulness judge, the overlap checks and
    the "names the outlet" check all apply unchanged.
  - **Only when `may_rewrite` is true** (VOA, CC BY/BY-SA, or a licence that says so).
  - Note that `rewrite_checks.ts` enforces a trigram share of at most 0.10 against the source. A
    *levelled* version of a transcript is by design close in meaning, but that check still holds
    the wording apart.
  - The levelled text is **read, not heard**. Offer "hear it at your level" through the existing
    TTS path. The original audio stays the native-speed item.
- Effort: **1–2 days** (a new `kind`, a prompt variant for spoken source text, tests).

### 3.7 Feed contract and app

- **Contract:**
  - add `"audio"` to `CONTENT_KINDS` in `feed_v2_contract.ts`. Old clients skip unknown kinds,
    as the contract already says, so this is not a breaking change.
  - add a `FeedV2Audio` block: `{episodeId, enclosureUrl, durationSeconds, clipStart, clipEnd,
    showTitle, publisher, episodeUrl, artworkUrl, transcriptSource, attribution, licence}`.
  - add `"podcast"` to `source.platform`.
  - extend `validateItem` and the fixtures.
- **Selection:** `feed_v2_select.ts` treats audio clips like `clip` candidates (interest,
  trending, fresh), with a kind share the owner sets.
- **iOS:**
  - an audio card: artwork, show and publisher, the attribution chip and a "Full episode" link;
  - AVPlayer streams the enclosure from `clipStart` to `clipEnd`. MP3 seeking is byte-range
    based and is approximate on VBR files, so seek a second early and trim by timestamp [I];
  - the transcript view reuses the subtitle and tap-to-learn components already used for video
    captions;
  - comprehension checks are generated from the clip text, as for clips.
- **Attribution display**, per tier:
  - **VOA**: "Audio: Voice of America (VOA), public domain", linked to the episode page;
  - **CC BY**: "<Title> by <Creator>, CC BY 4.0", linked;
  - **RTVE**: "Información de rtve.es" plus a link, the only form its terms allow;
  - **licensed**: whatever the contract says.
  
  Store the template on `audio_feeds` and render it from structured fields, never from LLM text,
  as news does.
- Effort: backend contract and selection **2 days**; iOS card, player, transcript and
  attribution **5–8 days**.

### 3.8 Effort summary

| Work | Days |
|---|---|
| Schema, RLS and rights record | 1–1.5 |
| `audio_ingest` + `rss.ts` + fixtures | 2–3 |
| `audio_enrich`: official transcripts, Scribe by URL, worker route, caps | 3–4 |
| Multi-window segmentation, story boundaries | 2 |
| Difficulty and lexicon hookup | 0.5 |
| Level versions for `kind = 'audio'` | 1–2 |
| Feed contract, selection, fixtures | 2 |
| iOS audio card, player, transcript, attribution | 5–8 |
| Tests, local smoke harness (as for the clip pool) | 2–3 |
| **Total** | **~20–27 engineer-days** |

Not included:

- deploying the speech worker (planned separately in `speech-worker.md`);
- licence negotiations;
- owner time to approve feeds (about 10 minutes a week, as for channels).

---

## 4. Cost: transcription minutes per day

**Prices** [V, elevenlabs.io/pricing/api, today]:

- ElevenLabs **Scribe v3** and **Scribe v2**: **$0.20 per audio hour** ($0.0033 a minute);
- Scribe v3 Live: $0.22 per hour;
- Omnilingual on a self-hosted CPU worker: about $0 per extra hour while within one machine's
  capacity (~170 h a day) [V-doc].

**What "sensible" means:**

- An episode of 10–30 min yields about one usable 30–90 s clip per 3 minutes of speech after
  intros, ads and music [I].
- 10–15 new audio clips a day per language therefore needs about **45 minutes of audio per
  language per day**.

| Scenario | Audio per day | Scribe share | Scribe cost per day | Per month | Omnilingual share |
|---|---|---|---|---|---|
| **A. VOA archive pilot** (English, Swahili, Hausa, Amharic, Afaan Oromoo, Somali; 45 min each) | 4.5 h | 3.75 h (English, Swahili, Hausa, Amharic, Somali) | **$0.75** | ~$23 | ~0.75 h (Afaan Oromoo) |
| **A′. One-off VOA backfill** (9 languages × ~100 best episodes × 25 min) | ~375 h once | ~290 h | **~$58 once** | — | ~85 h, about half a day of one worker |
| **B. All 49 languages, 45 min each** | 36.75 h | ~31.5 h (42 languages Scribe lists) | **$6.30** | ~$190 | ~5.25 h (7 languages) |
| **B′. Same, at 1 h per language** | 49 h | 42 h | **$8.40** | ~$250 | 7 h |
| **C. Heavy: 3 h per language** | 147 h | 126 h | **$25.20** | ~$760 | 21 h (a second worker) |

**Savings and other costs:**

- **Official transcripts** (SBS Mandarin, Arabic and Cantonese; Easy German; Radio Ambulante;
  O Assunto; Raport) skip Scribe entirely.
- In practice only **licensed or public-domain feeds** are transcribed, so real volume until
  licences arrive is scenario A.
- **LLM cost:**
  - the punctuation pass on Omnilingual output and story-boundary labels: well under $1 a day
    at scenario B [I];
  - level versions: ≈ $0.00085 each with the judge [V-doc `backend-news-discover.md`]. Three
    levels × ~735 clips a day (scenario B) ≈ $1.90 a day. That is ~2,200 versions, above
    `levelVersions.dailyCap` (2,000), which is also shared
    with news.
- **Storage:** transcript text only, which is negligible. **No audio is stored**: the app streams
  the publisher's enclosure.

Compared with Supadata for YouTube (100 credits a day by default, $17 a month at Pro
[V-doc `backend-clip-pool.md`]), scenario B is roughly 10× that line. It is still small next to
the TTS and LLM lines in `costs-and-pricing.md`.

---

## 5. Risks

| Risk | Severity | Mitigation |
|---|---|---|
| **Copyright and terms breach** from streaming or transcribing broadcaster feeds without a licence (every public broadcaster read) | **High** | Rights gate per feed (§3.1). Default `blocked`. Only VOA and CC BY/BY-SA until contracts exist |
| **Takedown or blocking.** Radio France vs Majelan shows publishers act. Enclosure hosts can block by referrer or user agent; RTVE already filters scripted clients | High for unlicensed, low for licensed | Licence, or do not ingest. Never spoof user agents. Respect `robots.txt`, `tdmrep.json` and conditional GET |
| **VOA is frozen and legally fragile.** No new episodes since 31 Mar 2025. USAGM litigation continues (a district court found the wind-down unlawful in March 2026; 420 staff were still on leave in July 2026 [I, secondary press]). Feeds could vanish | Medium | Backfill once, store transcripts (public domain) and only the clip offsets; keep the enclosure URL, re-check monthly. **Exclude AP, Reuters and AFP segments** (often read in news bulletins) by screening the transcript for wire attributions [I] |
| **Third-party content inside licensed shows** (music beds, wire copy, interviewees). The BBC notes "We don't always own the copyright" | Medium | The licence should warrant clearance. Skip windows with music (density rule) |
| **ASR quality** on Moderate languages (Amharic, Somali, Yoruba, Zulu: 25–50% WER) and on radio audio (phone-ins, music) | Medium | Dual-run and confidence gating; label "auto transcript"; no tap-to-learn below a confidence threshold; human spot checks |
| **Freshness and sensitivity.** News clips age quickly. Conflict reporting (Ethiopia, Sudan, Sahel) is sensitive | Medium | `expires_at` per tier; reuse `guardrails.ts` and the never-auto lists |
| **Feed rot** (VOA, SBS Finnish, Romanian and Slovak, SR Klartext and NRK all stopped or retreated) | Medium | `ingest_runs` metrics per feed; alert when a feed has not updated in its expected interval × 3 |
| **Apple Search API throttling** | Low | Use Podcast Index (free key) for discovery; cache results |
| **Competing with learner podcasters** (Easy Languages, InnerFrench) by giving their paid transcripts away free | Reputation | Partner, or exclude them |

---

## 6. Recommendation

**Do not ingest any broadcaster feed into the app without a written licence.** The terms quoted in
§1.2 are explicit, and the products that gain most (transcripts, clips, levelled text) are exactly
the uses they reserve.

**Start in this order:**

1. **Now: VOA public-domain archive pilot (scenario A).**
   - **Why:** it builds and proves the whole pipeline (§3) on rights-clear audio, at about $23 a
     month plus a ~$58 backfill.
   - **Languages:** English (Learning English: levelled, with text) first, then Swahili, Hausa,
     Amharic, Afaan Oromoo and Somali, where Okiri has little other native audio. Then Haitian
     Creole, Indonesian and Vietnamese.
   - **Content:** features and magazine shows rather than dated news. Every item carries "Audio:
     Voice of America (VOA), public domain" and a date.
2. **In parallel, ask for licences. Draft one standard request:**
   - **What:** stream from the publisher's enclosure (no re-hosting); machine-transcribe; show
     the transcript; 30–90 s excerpts in a learning feed with a link to the full episode and the
     publisher's credit; levelled study text derived from the transcript; no ads adjacent.
   - **Offer:** attribution, links back, listening data and, where needed, a fee.
   - **Who to approach, in this order:**
     - **SBS Australia** (licensing desk on its site [V]). One agreement covers 24 of the
       49 languages, including Amharic, Tigrinya, Afaan Oromoo, Somali, Swahili and Filipino.
       Episodes are already feed-sized, some have official transcripts, and SBS's mission is
       in-language community service [I].
     - **France Médias Monde / RFI**:
       - **French:** Journal en français facile; RFI already runs a learner brand (Français
         facile, RFI Savoirs) [I], so a partnership is plausible.
       - **African languages:** Hausa, Kiswahili and Fulfulde, where Okiri has almost nothing
         else.
     - **DW**:
       - **German:** Learn German (LGN, Top-Thema), learner-level audio with manuscripts.
       - **Other:** Amharic news (daily), and Portuguese for Africa. DW already gives radio to
         300+ partner stations [I].
     - **BBC**: last. It offers a business RSS licence and a metadata licence, possibly for a
       fee [V], but its African radio has no feeds. The learning value is mainly BBC Learning
       English, Hindi, Russian, Arabic and Portuguese (BR), which are already covered elsewhere.
     - **Independent shows with transcripts** (Radio Ambulante, O Assunto, Raport o stanie
       świata, Easy Languages): one email each. Small creators may trade rights for promotion
       [I].
3. **Discovery of open content.** Get a free Podcast Index key and query `podcast:license` for
   CC BY and BY-SA feeds per language, plus `podcast:transcript`. Add any that pass review as
   `cc_by` feeds.
4. **Until a licence is signed:** at most a non-playing "Listen on <publisher>" link card,
   showing the publisher's own title with a link, and **never for BBC** (its metadata needs a
   licence) or **Radio France** (systematic referencing is barred). Better still, skip it: a card
   that sends learners out of the app teaches nothing.

**Languages where this source will not help** (no feed found, §2): Lingala, Cebuano, Jamaican
Patwa, Nigerian Pidgin, Twi, Cape Verdean Creole, Yoruba, Zulu, Kikongo, Czech, Danish,
Romanian, Malay and Afrikaans. Keep YouTube, originals and creator partnerships as the plan
there.

---

## 7. Sources (read 8 December 2026)

**Terms and policies:**
- BBC terms of use, §7–8 and §15: https://www.bbc.co.uk/usingthebbc/terms-of-use/ [V]
- BBC feed licence comment: present in every BBC feed, for example https://podcasts.files.bbci.co.uk/p02pc9pj.rss [V]
- Radio France CGU: https://www.radiofrance.com/conditions-generales-dutilisation-des-sites-de-radio-france [V]
- Radio France vs Majelan (2019): https://www.clubic.com/musique-streaming/actualite-859141-podcasts-radio-france-pourraient-libre-acces.html [V]
- France Médias Monde CGU, which covers rfi.fr and francaisfacile.rfi.fr: https://www.francemm.com/fr/legal-notice [V]
- DW legal notice (imprint only): https://www.dw.com/en/legal-notice/a-63500643 [V]
- RTVE aviso legal and RSS conditions: https://www.rtve.es/comunes/aviso_legal.html [V]
- NPR terms of use: https://www.npr.org/about-npr/179876898/terms-of-use [V]
- SBS:
  - terms: https://www.sbs.com.au/aboutus/terms-and-conditions/ [V]
  - copyright: https://www.sbs.com.au/aboutus/copyright/ [V]
  - licensing: https://www.sbs.com.au/aboutus/work-with-sbs/license-and-access-sbs-content/ [V]
- VOA copyright statement: https://www.voanews.com/p/5338.html [V]
- Sveriges Radio:
  - API documentation: https://api.sr.se/api/documentation/v2/index.html [V]
  - Klartext podfiles: `https://api.sr.se/api/v2/podfiles?programid=493` [V]

**Directory APIs:**
- Apple Search API: https://performance-partners.apple.com/search-api [V]
- Podcast Index:
  - API docs and spec: https://podcastindex-org.github.io/docs-api/ (`pi_api.yaml`) [V]
  - ToS: https://github.com/Podcastindex-org/legal/blob/main/TermsOfService.md [V]
- fyyd API (used for discovery): https://api.fyyd.de/0.2/search/podcast [V]

**Transcription:**
- ElevenLabs API pricing: https://elevenlabs.io/pricing/api [V]
- Scribe languages and accuracy buckets: https://elevenlabs.io/docs/overview/capabilities/speech-to-text [V]
- Scribe `source_url`: https://elevenlabs.io/docs/api-reference/speech-to-text/convert [V]

**VOA status (secondary press, not primary):**
- Fortune, 5 Oct 2026: https://fortune.com/2026/10/05/trump-taxpayers-1-6-million-week-420-radio-staffers/ [I]

**Feeds and pages:** every feed URL in §2 was fetched today. BBC language radio pages were read at
bbc.com/{swahili,hausa,somali,amharic,tigrinya,afaanoromoo,afrique}. RFI programme pages were read
at rfi.fr/{sw,ha,ma,ff,pt,br,es}. VOA podcast directories were read at the `/podcasts` path of
each VOA language site. [V]

**Okiri documents relied on:**
- `docs/backend-clip-pool.md`
- `docs/backend-news-discover.md`
- `docs/omnilingual-vs-mms.md`
- `docs/speech-worker.md`
- `docs/lingala-frequency.md`
- `docs/language-opportunity-research.md`
- `docs/costs-and-pricing.md`
- `docs/redesign-pass3-notes.md` (launch list)

The launch list says "49 target languages" but names 41. This document covers those 41 plus the
8 candidates: 49.
