# Content source: public-domain and openly licensed video and audio archives

Status: research only, 8 December 2026. Nothing is built, nothing was bulk-downloaded. Two tiny
samples (64 KB of one VOA Learning English MP3 and 64 KB of one VOA Amharic MP4) were fetched to
confirm access, then deleted.

Evidence tags as elsewhere in `docs/`:

- **[V]**: verified today at the source linked, or measured today from that source's own
  sitemaps, feeds or search API.
- **[I]**: inferred, unverified, an estimate, or my reading of the terms.

This is not legal advice. Every "allowed" below is a reading of published terms, and a lawyer
should check it before anything ships to paying users.

## The short answer

| Question | Answer |
|---|---|
| Is there an archive Okiri could download, cut, caption and re-host? | **Yes: the Voice of America (VOA) language-service archives.** "All text, audio and video material produced exclusively by the Voice of America is in the public domain." [V] The sites are still online today, and the MP4 and MP3 files download directly. [V] |
| What is VOA's state now? | **Mostly a frozen archive.** The African services (Amharic, Tigrinya, Afaan Oromoo, Hausa, Swahili, Somali, Kreyòl, Afrique, Português and others) stopped publishing on **14–31 March 2025**. Their newest videos are from March 2025. [V, measured from their sitemaps and RSS] Russian, Chinese and Korean publish again in December 2026. [V] Court orders of March 2026 to restore VOA were stayed on appeal on 31 March 2026. [I: from a secondary source read today; no primary court document read] |
| How much is there? | **A lot for the languages that need it most.** Videos per service, mostly 2016–2025: Amharic 12,235, Tigrinya 5,476, Afaan Oromoo 5,553, Hausa 7,302, Swahili 9,182, Somali 4,321, Kreyòl 16,640, Português 16,247, Afrique and Spanish 20,000+ each. Learning English has 8,364 videos, already levelled. [V] |
| What in VOA is *not* free? | Wire material (AP, Reuters, AFP), licensed photos and music, and anything not "produced exclusively" by VOA. VOA's own terms say so. [V] There are also the VOA trademarks, and the people on screen. |
| Other archives? | **Wikimedia Commons:** clean licences, little volume. **Internet Archive:** big, but its licences are uploader claims, often wrong; usable only for vetted collections. **Europeana:** about 13,000 "open" videos, mostly Dutch, Spanish and Romanian, mostly old. [V] **UN, WHO, DW, RFI, INA:** not open for this; licence or permission needed. [V/I] |
| CC-licensed YouTube videos? | **The licence allows it; YouTube's terms forbid the download.** YouTube's terms bar anyone to "download … any Content except … as expressly authorized by the Service" [V], and the API policies bar storing copies [V]. The legal route is to get the original file from the creator. |
| What does self-hosting unlock? | Vertical clips, exact level-matched cuts, our own stored transcripts, offline playback, audio-only listening, burned captions for marketing, and no 30-day YouTube refresh. YouTube embeds allow none of these. |
| Cost? | **The cost is egress.** At 10,000 daily users watching 8 minutes of our clips a day: about **$640–1,920 a month on Supabase Storage**, about **$2,400 on Cloudflare Stream**, or about **$35 on Cloudflare R2**. Storage of a 24,000-clip library is about $30 a month. [I: arithmetic on prices verified today] |
| Recommendation | **Start with VOA for the African candidates and Haitian Creole** (Amharic, Hausa, Swahili, Somali first; then Tigrinya and Afaan Oromoo; Kreyòl), **plus VOA Learning English for English**. Run a 500-clip pilot per language behind a strict rights gate. Host on R2, not Supabase Storage. Leave the big languages on YouTube. |

---

## 1. Sources, licences and access

### 1.1 Voice of America (VOA)

**Status, 2025–2026**

- **14–15 March 2025:** an executive order cut USAGM to its legal minimum. Most staff were put
  on leave, and VOA's websites stopped updating. [V: en.wikipedia.org/wiki/Voice_of_America]
- **22 April 2025:** a D.C. district court ordered VOA restored. **3 May:** the D.C. Circuit
  stayed most of that order. **Late August:** VOA was down to about 108 staff, broadcasting in
  Persian, Mandarin, Dari and Pashto. [V: Wikipedia]
- **7 March 2026:** Judge Lamberth ruled Kari Lake's appointment unlawful, which voided her
  actions. **17 March 2026:** he ordered about 1,000 staff back by 23 March and broadcasting
  restored. [V: Wikipedia; I: the NPR and Jurist reports were seen only as search results]
- **31 March 2026:** an appeals court stayed the return-to-work order. The phased return
  "stalled". [I: davidcowhig.substack.com, read today, citing the Washington Post]
- In early 2026 Congress proposed about $643 million for USAGM. [I: thedesk.net, search
  snippet]

**What I measured today (8 December 2026)** [V]

- **Every service domain loads (HTTP 200):** voanews.com, amharic.voanews.com,
  tigrigna.voanews.com, voaafaanoromoo.com, voahausa.com, voaswahili.com, voasomali.com,
  voanouvel.com (Kreyòl), voaafrique.com, voaportugues.com, vozdeamerica.com, voaindonesia.com,
  voatiengviet.com, voaturkce.com, golosameriki.com, voachinese.com, voakorea.com,
  learningenglish.voanews.com, plus Bambara, Kinyarwanda/Kirundi, Shona and Zimbabwe.
- **Most services are frozen.** Across each African service's 16–110 RSS feeds, the newest item
  is from March 2025. Their video sitemaps end on 10–31 March 2025. Learning English ends on
  29 April 2025.
- **Look-alike dates.** Some homepages (Amharic, Somali, Bambara, Kinyarwanda) show
  "08/12/2026" dates. These are live-stream programme slots that say "No live streaming
  currently available". The latest real episode on those pages is from 31 March 2025.
- **Services publishing again:** Russian, Chinese and Korean have videos dated 8 December 2026.
  The English voanews.com feed carries Afghanistan stories dated 23 November to 7 December 2026.
- **Watch out for lapsed domains.** `voalakay.com` now hosts an unrelated Blogger site. VOA
  Kreyòl is at `voanouvel.com`. Always confirm a domain is VOA's own: Pangea CMS markup, media on
  `gdb.voanews.com` and `voa-video.voanews.eu`.
- **Media files download directly.** Older Amharic items carry MP4 URLs in the page HTML in
  several sizes (`…_240p.mp4`, `…_hq.mp4`, `…_1080p.mp4`). They live on
  `voa-video-ns.akamaized.net`, which redirects to `voa-video.voanews.eu`. A 64 KB range request
  returned a valid MP4. Learning English pages link MP3s at `voa-audio.voanews.eu`, standard and
  `_hq`, with `?download=1`. A 64 KB sample was a valid 128 kbps MP3. Both samples were deleted.

**Licence and terms**

From voanews.com/p/5338.html, "Terms of Use & Privacy Notice" [V]:

- "All text, audio and video material produced exclusively by the Voice of America is in the
  public domain."
- **Credit:** "Credit for any use of VOA material should be given to voanews.com, Voice of
  America, or VOA."
- **Material licensed only for VOA:** VOA pages can include copyrighted items "licensed for use
  in VOA programming only". These need the owner's permission.
- **Wire services:** VOA licenses AFP, AP and Reuters material, and that material may not be
  republished or redistributed without the agency's written permission.
- **Trademarks:** "Voice of America" and "voanews.com" are trademarks. They cannot be used
  commercially without permission. Only a thumbnail of the logo may be used, to link to the site.

From insidevoa.com/p/5719.html, "Usage Requests" [V]:

- **Third-party rights:** VOA materials "may contain copyright protected material". Some
  programmes are restricted by third-party licences, and VOA removes content when those licences
  require it.
- **Pre-2013 material:** content broadcast before 2 July 2013 "cannot be distributed in the US"
  by VOA. Requests for it go to the National Archives. That is the Smith-Mundt rule, which binds
  USAGM. My reading is that it does not bind a third party who republishes public-domain material
  it obtained lawfully, but the lawyer should confirm this. [I]

Commons' `PD-USGov-VOA` template [V]:

- **Public domain in the United States:** it marks files that "solely consist of material
  created and provided by Voice of America".
- **Wire content:** it warns that AP and AFP material "is not in the public domain".
- **Watermarked wire photos:** these sometimes carry VOA watermarks before the attribution is
  corrected.

**What the licence allows** [I]

| Use | VOA-produced material |
|---|---|
| Download, store, re-host | Yes |
| Cut, reframe, re-encode, caption, translate | Yes |
| Commercial use (paid app) | Yes |
| Marketing videos | Yes for the footage. **No** VOA logo or name as an endorsement. Identifiable people need care (§4). |
| Attribution | Not required by copyright, but VOA asks for "VOA" credit. We should always credit it. |
| Outside the US | US government works are public domain under US law (17 U.S.C. §105). Their status abroad is not settled, but the risk is low in practice. [I] |

**Access, API and rate limits**

- **No public API.** Each service has:
  - RSS feeds (`/rssfeeds` lists them; `/api/<id>` serves them);
  - a sitemap index (`/sitemap.xml`) with article, news and **video sitemaps** (`video:` tags,
    publication dates);
  - the MP4 and MP3 links in each article page.
- **No published rate limits.** `robots.txt` blocks only some programme, schedule and embed
  paths, not `/a/…` article pages. [V]
- Crawl politely (1 request a second, a descriptive user agent) and mirror only what we use. [I]

### 1.2 Internet Archive (archive.org)

**Licence**

There is no single licence. The Archive says it "does not make guarantees as to the copyright
status of items" and "cannot guarantee information posted on item details or collection pages".
Users must use the collections "at their own risk" and keep their use "non-infringing". Uploaders
may attach a Creative Commons licence, shown as a CC logo on the item page.
[V: help.archive.org/help/rights/]

The Terms of Use page renders only with JavaScript and could not be read today. Older terms
(2001) required noncommercial use. A blog post says they changed; the current wording was not
read. [I]

**What the licence allows**

Only what each item's licence allows, and that licence is the uploader's claim.

- **Usable licences:** Public Domain Mark, CC0, CC BY and CC BY-SA.
- **Not usable:** CC BY-NC and BY-ND, because Okiri is a paid app.

**Access**

- **APIs:** Advanced Search (`advancedsearch.php`, JSON), the Item Metadata API, the S3-like
  API and the `ia` Python CLI. [V: archive.org/developers]
- **No numeric rate limit is published.** Bots must:
  - send a descriptive User-Agent ("All automated requests … must include a descriptive
    User-Agent header");
  - honour `429` responses and `Retry-After`;
  - add delays to bulk jobs and cache responses.

  The example job uses 4 parallel downloads with a 1 s delay. [V: archive.org/developers/bots.html]

**What I measured** [V, via Advanced Search]

- **Licensed items:** items that declare a PD, CC0, CC BY or CC BY-SA licence are a small share of
  each language's audio and video. The coverage table in §2 has the numbers.
- **African languages:** a sample of the "usable" Amharic, Yoruba, Hausa, Swahili, Somali and
  Zulu items is mostly:
  - religious sermons (in Hausa, 54 of 60 are `opensource_audio` tafsir lectures);
  - community TV;
  - mislabelled uploads. For example, a commercial Amanda Black song is tagged as freely licensed
    in Zulu.

  **The licence field cannot be trusted without checking each item.**
- **No VOA language-service mirror.** The `usagm` collection (4,617 videos) is mostly **Radio
  Free Asia** (3,750) and RFE/RL. Those broadcasters are private grantees whose work is **not**
  public domain. There are 137 "VOA Amharic" community audio uploads from about 2011–2012, of
  unclear provenance. [V]
- **Collections worth vetting one by one** [I]:
  - the Prelinger Archives (public-domain US industrial and educational films);
  - US-government film collections from the National Archives;
  - `opensource_movies` uploads with a CC BY licence, after checking that the uploader is the
    creator.

### 1.3 Wikimedia Commons

**Licence**

Commons accepts only free licences: "Commercial use of the work *must* be allowed" and
"Publication of derivative work *must* be allowed". So the accepted licences are CC0, CC BY,
CC BY-SA, the Public Domain Mark and similar; NC and ND are not allowed.
[V: commons.wikimedia.org/wiki/Commons:Licensing]

- **Rights other than copyright:** the use "may however be restricted by issues not related to
  copyright". That covers personality rights and trademarks. [V]
- **Attribution:** CC BY needs author, licence and link. **BY-SA:** our derived clip must also be
  BY-SA. That is fine for a clip file, but our burned-caption marketing cut would then be BY-SA
  too. [I]

**Access**

- **APIs:** the MediaWiki Action API (search, `categoryinfo`, `imageinfo` with licence metadata
  from `extmetadata`). Files are served from `upload.wikimedia.org`, often as WebM originals with
  transcodes.
- **Rate limits:**
  - unidentified clients: 10 requests a minute;
  - bots with a compliant User-Agent (contact details included): 200 a minute;
  - established accounts: 2,000 a minute.

  [V: mediawiki.org/wiki/Wikimedia_APIs/Rate_limits] Our survey from a shared egress IP was cut
  off with `429` after about ten calls. [V]

**Coverage**

`Category:Videos by language` has 206 language subcategories. [V] Files sitting directly in the
top language category:

| Language | Files |
|---|---|
| Spanish | 2,739 |
| German | 653 |
| French | 637 |
| Korean | 601 |
| Russian | 506 |
| Portuguese | 304 |
| Chinese | 115 |
| Japanese | 111 |
| Arabic | 76 |
| Hindi | 27 |
| Swahili, Amharic, Hausa, Oromo | 1 each |

Subcategories add more. Many Commons videos are themselves VOA imports, or Wikitongues
recordings: people speaking their language, many under CC BY-SA 4.0 and some under CC BY-NC.
[I: search results only]

### 1.4 Europeana

**Licence**

Every item carries a rights statement (`edm:rights`). The API's `reusability` filter groups them:

- **open:** PD, CC0, CC BY, CC BY-SA;
- **restricted:** NC and ND;
- **permission:** rights reserved.

The API needs a free key. The `api2demo` key worked for the survey. [V: api.europeana.eu, by use]
The pro.europeana.eu API page returned 403, so I did not read its documented limits. [I]

**What I measured** [V]

| | Open video | Open sound |
|---|---|---|
| Total items | 12,972 | 44,365 |
| By language facet | nl 6,438, mul 2,070, es 1,525, ro 1,489, en 558, de 266, pt 198, sv 128, hu 92, fi 59, ca 44, it 20, cs 11, el 4, pl 1 | ro 15,202, en 10,637, fr 5,432, lv 2,071, cs 1,156, … |
| Dated items | 3,829, of which 2,117 before 1970 | — |

- **Restricted (NC/ND) video:** 42,419 items. Okiri cannot use these in a paid app.
- **What the language facet means:** it is the item's metadata language, usually the provider's
  country. It may not be the spoken language. [I]
- **What the open video is:** mostly archive newsreels and cultural-heritage film, for example
  the Dutch "Open Images" newsreels. [I]

### 1.5 National archives and US-government media

| Source | Licence | Notes |
|---|---|---|
| **Library of Congress** | "Free to Use and Reuse" sets are "rights-free". Other items carry rights statements per item. [V: loc.gov/free-to-use] | Moving image: the National Film Registry public-domain films set. These are old and in English. **API limits** [V]: JSON API 20 requests/min, streaming 60/min, `/storage-services/` media 150/min. Going over blocks the client for 1 hour. |
| **NASA** | Generally not copyrighted in the US. Commercial use must not imply NASA endorsement. Identifiable people may need consent. Third-party material needs permission. [I: nasa.gov brand guidelines, seen only as search results] | Good for science b-roll and some Spanish (NASA en español). Little in other languages. |
| **US National Archives (NARA)** | US-government works are public domain, but deposits include copyrighted material. [I] | VOA material from before July 2013 sits here, as do old USIA foreign-language films. Old, and hard to reach. |
| **INA (France)** | **Not open.** Its archives are licensed per use through its own "Mediaclip" licence. Etalab 2.0 covers only some public-information pages. [I: search results] | Not a source without a commercial deal. |

### 1.6 Creative Commons video platforms

**YouTube, Creative Commons filter**

- **The licence:** a video's licence is CC BY. YouTube says other creators "can reuse your work
  subject to the terms of the CC BY license". Credit is required. YouTube "can't grant you
  rights to use someone else's content". [V: support.google.com/youtube/answer/2797468]
- **The Terms of Service** (effective 15 December 2023) [V]:
  - Users may not "access, reproduce, download, distribute … alter, modify … any Content except
    (a) as expressly authorized by the Service; or (b) with prior written permission from
    YouTube and, if applicable, the respective rights holders".
  - The licence to other users covers access "through the Service" only.
- **The API Developer Policies** [V] forbid, without YouTube's prior written approval:
  - to "download, import, backup, cache, or store copies of YouTube audiovisual content";
  - to "make content available for offline playback";
  - to "separate, isolate, or modify the audio or video components".

  There is no Creative Commons exception.

**Reading** [I]: the CC BY licence gives us the *copyright* permission, but downloading from
YouTube breaches our contract with YouTube. The clean route is:

1. find a CC BY video;
2. ask the creator for the original file, or find it on Commons or the Internet Archive;
3. keep the creator's written confirmation of the licence.

Many CC-tagged YouTube videos are re-uploads by people who do not own them. I could not count
CC videos per language: that needs the YouTube Data API key, which this session does not hold.

**Vimeo, Creative Commons**

- **Licences:** creators can attach any of the six CC licences. Vimeo groups them at
  `vimeo.com/creativecommons`.
- **No guarantee:** Vimeo "cannot guarantee that every user who uploads a video and applies a
  Creative Commons license to it has all of the rights necessary to do so".
  [I: help.vimeo.com, seen as search results]
- **Downloads:** only where the owner enables them. Same reading as YouTube: get the file from
  the creator. [I]

**PeerTube**

- **Licences:** each video has a licence field with 7 built-in CC options. A plugin adds the
  Public Domain Mark. [I: beeldengeluid.github.io]
- **Downloads:** usually enabled, but they vary by instance and by video.
- **Content:** tiny for our languages. Not worth a pipeline. [I]

### 1.7 Broadcasters and international organisations

| Source | Terms | Usable? |
|---|---|---|
| **UN Web TV / UN Audiovisual Library** | "Copyright © United Nations. All rights reserved." Footage is not public domain, and "any use of the footage must be authorized". News use is allowed with credit. [V: webtv.un.org/en/copyright_use] Commercial licences are paid per second (US$10–15 a second, 30-second minimum), and files "cannot be altered, sold or redistributed". [I: media.un.org guidelines, seen as search results] | **No**, except by paid licence |
| **WHO** | Publications are CC BY-NC-SA 3.0 IGO, and "Permission is required for commercial uses". Videos are not addressed. [V: who.int copyright page] | **No** (non-commercial only) |
| **European Commission audiovisual service** | Free of charge "to media professionals" for EU reporting and for educational purposes. Some files under CC BY; the licence files were not read. [V, partly] | Case by case. Mostly speeches and press conferences, and the interpretation channels are not engaging content. |
| **DW, RFI (France Médias Monde)** | No open licence found. Both distribute through partner agreements. Their legal pages could not be fetched (blocked). [I] | **No**, without a partnership. RFI has Hausa, Swahili, Fulfulde and Mandenkan services, so a **partnership** could be worth asking about. [I] |
| **RFA, RFE/RL, Alhurra/MBN** | Private USAGM grantees, not federal employees. Their work is copyrighted. [I] | **No**. Do not confuse them with VOA. |

### 1.8 Small open sources for low-resource languages

| Source | Licence | Content |
|---|---|---|
| **African Storybook / Global Storybooks audio** | Each story is CC BY or CC BY-NC. The audio follows the story's licence. [I: github.com/global-asp, seen as search results] | Children's picture-book read-alouds. Zulu has audio for 33 stories in the Saide set [I]. Good for A1 audio cards, not for the feed. |
| **Wikitongues** | Mostly CC BY-SA 4.0 on Commons; some CC BY-NC. [I] | Real people speaking. Short, unscripted, varied. |
| **Mozilla Common Voice** | CC0 [I] | Read sentences. Useful for pronunciation drills, not for content. |

---

## 2. Coverage per language

**How to read the table.**

- **VOA** = the language service's video count from its own video sitemap. Big services cap the
  sitemap at 20,000, so "20,000+" means at least that many. "Pages" counts all article, audio
  and video pages. [V]
- **IA** = Internet Archive audio and video items that declare a PD, CC0, CC BY or CC BY-SA
  licence. Where a language has more than 10,000 licensed items, the figure is scaled from the
  first 10,000, so it is an order of magnitude only. These are **uploader claims, not checked**.
  [V for the counts, I for the scaling]
- **Europeana** = "open" video items by language facet. [V]
- **Modern?** rates how current the material feels: ●●● mostly 2016–2025, ●● mixed, ● old or
  amateur.

| Language | VOA (videos; status) | IA declared-open (video) | Europeana open video | Other | Kind of material | Modern? |
|---|---|---|---|---|---|---|
| **French** | Afrique: 20,000+ videos, 201,731 pages, 2016 → Mar 2025; frozen | ~12,900 (~5,000) | 0 (open sound 5,432) | Commons 637 | African-French news, interviews, magazines | ●●● (African French, not France) |
| **Spanish** | Voz de América: 20,000+ videos, 254,474 pages; frozen Mar 2025 | ~107,000 (~25,000) | 1,525 | Commons 2,739 | Latin American news and features | ●●● |
| **English** | Learning English: 8,364 videos, 67,407 pages, ends Apr 2025, **already levelled** (Beginning, Intermediate and Advanced; Level 1 and 2; "Let's Learn English"). voanews.com publishing again (Dec 2026) | ~383,000 (~266,000) | 558 | NASA, LOC, NARA | Levelled news, "Let's Learn English" course, science; old films | ●●● |
| **Portuguese (BR)** | Português: 16,247 videos; frozen. **African Portuguese** (Angola, Mozambique) | ~10,000 (~5,700) | 198 | Commons 304 | News for Lusophone Africa | ●●● but wrong variety for BR |
| **German** | none | ~10,000 (~6,400) | 266 | Commons 653 | Mixed, amateur | ● |
| **Italian** | none | ~7,600 (~1,900) | 20 | — | Mixed | ● |
| **Dutch** | none | 2,045 (930) | **6,438** | — | Old newsreels | ● |
| **Turkish** | Türkçe: ~20,000 videos, 131,080 pages; frozen Mar 2025 | 2,515 (1,347) | — | — | News, interviews | ●●● |
| **Polish** | none (service closed long ago [I]) | 3,943 (2,352) | 1 | — | Mixed | ● |
| **Indonesian** | VOA Indonesia: 20,000+ videos, 292,269 pages; frozen Mar 2025 | 4,340 (785) | — | — | News, features, Learning English bilingual | ●●● |
| **Vietnamese** | Tiếng Việt: 20,000+ videos, 193,736 pages; frozen Mar 2025 | 3,788 (1,465) | — | — | News, politics (sensitive in Vietnam [I]) | ●●● |
| **Czech** | none | 462 (219) | 11 | — | Mixed | ● |
| **Swedish** | none | 1,916 (697) | 128 | — | Mixed | ● |
| **Norwegian** | none | 277 (94) | — | — | Mixed | ● |
| **Danish** | none | 423 (108) | — | — | Mixed | ● |
| **Finnish** | none | 555 (412) | 59 | — | Mixed | ● |
| **Romanian** | none | 1,365 (1,056) | **1,489** | — | Archive film | ● |
| **Hungarian** | none | ~900 (~770) | 92 | — | Mixed | ● |
| **Malay** | none | 179 (92) | — | — | Mixed | ● |
| **Croatian** | none | 73 (6) | — | — | — | ● |
| **Slovak** | none | 150 (40) | — | — | — | ● |
| **Afrikaans** | none | 149 (54) | — | Storybook audio [I] | Kids' read-alouds | ● |
| **Galician** | none | 1,387 (51) | — | — | Mostly audio | ●● |
| **Catalan** | none | 1,080 (377) | 44 | — | Mixed | ●● |
| **Swahili** | VOA Swahili: 9,182 videos, 40,160 pages, 2015–2025 (peak 2018–2021); frozen | 53 (11) | — | Storybook audio [I] | East African news, health, youth | ●●● |
| **Lingala** | none | 3 (1) | — | — | — | — |
| **Haitian Creole** | **VOA Kreyòl: 16,640 videos**, 39,486 pages, 2015–2025; frozen | 23 (8) | — | — | Haitian news, interviews | ●●● |
| **Tagalog** | none | 72 (49) | — | — | — | ● |
| **Cebuano** | none | 87 (7) | — | — | Mostly audio | ● |
| **Jamaican Patwa** | none | 2 | — | — | — | — |
| **Nigerian Pidgin** | none | 0 | — | — | — | — |
| **Somali** | VOA Somali: 4,321 videos, 82,938 pages (much radio), 2018–2025; frozen | 46 (10) | — | — | News, radio programmes | ●●● |
| **Twi** | none | 5 | — | — | — | — |
| **Cape Verdean** | none (VOA Português covers Cape Verde in Portuguese) | 0 | — | — | — | — |
| **Japanese** | none | ~7,800 (~5,100) | — | Commons 111 | Mixed | ●● |
| **Korean** | VOA Korea: 18,247 videos, 232,836 pages; **publishing Dec 2026** | ~5,200 (~5,100) | — | Commons 601 | North Korea and US news | ●●● (narrow topics) |
| **Chinese** | VOA Chinese: 20,000+ videos, 411,291 pages; **publishing Dec 2026** | ~2,200 (~1,900) | — | Commons 115 | News, politics (sensitive in China [I]) | ●●● |
| **Hindi** | none (service closed 2008 [I]) | ~2,900 (~1,700) | — | Commons 27 | Mixed | ●● |
| **Russian** | Golos Ameriki: 20,000+ videos, 152,343 pages; **publishing Dec 2026** | ~17,800 (~15,300) | — | Commons 506 | News, politics | ●●● |
| **Arabic** | none (VOA Arabic closed 2002; Alhurra is not public domain [I]) | ~17,000 (~9,100), many sermons | — | Commons 76 | Mixed, religious | ●● |
| **Greek** | none | 692 (394) | 4 (restricted 9,664) | — | Mixed | ● |
| **Amharic** | **VOA Amharic: 12,235 videos**, 44,125 pages, peak 2022–2024; frozen Mar 2025 | 75 (36), mostly unrelated | — | Commons 1 | Ethiopian news, health, culture, diaspora interviews | ●●● |
| **Yoruba** | none | 71 (13), mostly sermons | — | Storybook text [I] | — | ● |
| **Tigrinya** | **VOA Tigrigna: 5,476 videos**, 28,988 pages, peak 2022–2024; frozen | 10 (1) | — | — | Eritrea and Tigray news (very sensitive) | ●●● |
| **Hausa** | **VOA Hausa: 7,302 videos**, 101,726 pages (much radio), 2014–2025; frozen | 60 (4), sermons | — | Commons 1 | West African news, youth, women's programmes | ●●● |
| **Oromo** | **VOA Afaan Oromoo: 5,553 videos**, 25,980 pages, peak 2021–2024; frozen | 3 | — | Commons 1 | Oromia news, culture | ●●● |
| **Zulu** | none | 21 (6), mislabelled | — | Storybook audio, 33 stories [I] | Kids' read-alouds | ● |
| **Kikongo** | none | 1 | — | — | — | — |
| **Fula** | A 30-minute weekly radio show "Daande Fulbe" inside VOA Afrique, Aug 2024 → Mar 2025 [I] | 4 | — | — | Youth radio | ●● (tiny) |

**What the table says**

1. **VOA is the only big, modern, legally clean source** in this research. It covers exactly the
   languages YouTube serves worst:
   - the candidates Amharic, Tigrinya, Oromo and Hausa;
   - the launch languages Swahili, Somali and Haitian Creole.

   It covers some big launch languages too (French, Spanish, Portuguese, Indonesian, Vietnamese,
   Turkish, Russian, Chinese and Korean), but YouTube already serves those well.
2. **Nothing open and modern exists for:**
   - Lingala, Twi, Nigerian Pidgin, Jamaican Patwa, Cape Verdean, Kikongo, Tagalog and Cebuano;
   - most European languages;
   - Yoruba and Zulu.

   For those, the routes are creator partnerships (`docs/content-sources/tiktok-embed.md` §5), our
   own originals, or YouTube embeds.
3. **The VOA archive is a fixed library, not a stream.** The African services stopped in March
   2025. The material feels modern now (most of it is from 2020–2024), but it ages from here, and
   time-bound news dates fastest. Prefer evergreen pieces: profiles, culture, health explainers,
   sport features, music and diaspora stories.

---

## 3. Fit with Okiri

### 3.1 What self-hosting allows that YouTube embeds do not

| Capability | YouTube embed today | Self-hosted open clip |
|---|---|---|
| Vertical 9:16 clip | No: 16:9 in the player | Yes: we reframe it |
| Exact level-matched cut (start and end on a sentence boundary, 30–90 s) | Seek with `clipStart`/`clipEnd`. YouTube's UI, ads and "more videos" stay | A real file of exactly that span |
| Several cuts of one source at different levels | Same video id, different windows | Separate clips, each with its own difficulty score |
| Our own transcript stored server-side | Open question 4 in `docs/backend-clip-pool.md`: needs a terms review | **Yes**: we made it, and the source is public domain |
| Burned-in captions | No | Yes, for marketing cuts |
| Soft captions | The app overlays text on the embed | Same, plus a WebVTT track for accessibility |
| Offline caching | Forbidden ("make content available for offline playback") [V] | Yes: AVAssetDownloadTask on HLS |
| Audio-only listening (commute mode, podcast cards) | Forbidden ("separate, isolate … the audio") [V] | Yes |
| Slow-down, sentence loop, A-B repeat | Rate and seek only, through the iframe API | Native AVPlayer, frame-exact |
| Use in marketing (TikTok, Reels, Shorts) | No | Yes, with the §4 checks (no VOA endorsement, care with identifiable people) |
| 30-day metadata refresh and deletion | Required | Not required. We keep a rights record instead. |
| YouTube quota | Spent | None |
| Cost | $0 media cost | Storage plus egress (§3.3) |

### 3.2 The pipeline: what changes in the backend

Today the clip pool (`docs/backend-clip-pool.md`) works like this: `ingest` finds YouTube ids,
`enrich` fetches native captions from Supadata and computes the window and difficulty, `feed`
serves `yt:` items, and `refresh` enforces the 30-day rule. **Edge Functions cannot run ffmpeg or
an ASR model**, so open archives need a media worker next to the existing speech worker
(`docs/speech-worker.md`).

**New pieces**

| Step | Where | What it does |
|---|---|---|
| 1. Discover | New Edge Function `archive_ingest` (cron) | Reads VOA video sitemaps and RSS per service, Commons API categories and Europeana `reusability=open`, all with a polite UA and about 1 request a second. Writes candidates to a new table `archive_assets`: source URL, service, language, title, published date, media URL, duration and page credit line. |
| 2. Rights gate (automatic) | Same function | **VOA:** drop pages whose credit or caption text names AP, Reuters, AFP, Getty, EPA, or "courtesy of"; drop items from before July 2013 until the lawyer rules (§1.1); keep only VOA-domain media. **Commons:** accept only CC0, PD, CC BY and CC BY-SA, plus a flag when a personality-rights template is present. **IA:** never automatic; human queue only. Records a **rights evidence row**: page snapshot hash, licence text, credit line, checked-at time. |
| 3. Fetch | **New media worker** (container: ffmpeg plus a Python job runner; can share the speech worker's host) | Downloads the master once into a private bucket (`archive-masters`), runs `ffprobe`, rejects audio-only or too-short items. |
| 4. Transcribe | Speech worker `POST /v1/captions/jobs` | **Omnilingual CTC 1B** for Amharic, Tigrinya, Oromo, Hausa, Somali, Swahili and Kreyòl, if supported (`docs/omnilingual-vs-mms.md`); a vendor ASR for the big languages. The VOA article text goes in as context for the optional LLM correction pass. Word timestamps come from `/v1/align`. |
| 5. Human caption check | Existing tier-3 review queue | **Required for African languages.** Measured word error rates are Hausa ~24%, Zulu ~28%, Somali ~36% and Yoruba ~49% [V-doc: omnilingual-vs-mms.md]. Learners tap these words, so they must be right. |
| 6. Segment | Media worker, reusing the ClipFinder port (`_shared/clip_finder.ts` logic) | Picks 30–90 s windows on sentence boundaries, then cuts frame-exact with a re-encode. Several windows per source are allowed. |
| 7. Reframe and encode | Media worker | Makes the 9:16 version. The **default is a blurred-background pillarbox** (safe, never crops a speaker). A **subject-tracking crop** (face detection, AutoFlip-style) is optional, for interviews. Output is an HLS ladder (360p, 540p, 720p vertical), a 64 kbps AAC audio-only rendition, a poster and a WebVTT file. A separate burned-caption MP4 is made only for marketing. |
| 8. Visual and audio checks | Media worker | OCR on sampled frames for wire bugs ("AP", "REUTERS", "AFP", "GETTY"). Music detection on the audio track (a small audio classifier) flags possible licensed music beds. Face count is recorded for the marketing flag. |
| 9. Score difficulty | Existing `difficulty.ts` and lexicon | Runs on our transcript. **Amharic and Tigrinya (Ge'ez script) need a frequency list**: the "9+ letters" rarity proxy does not work for a syllabary. |
| 10. Review and publish | Owner or reviewer page, then the pool | Sensitive-topic filter (reuse `news_guard` and the never-auto list from the social-checks skill), a date label, and a human spot check. Writes a pool row. |

**Changes to existing pieces**

- **Pool table.** Either extend `videos` or, more cleanly, add `okiri_clips` with:
  - `platform = 'okiri'` and `source_kind = 'archive'`;
  - `licence`, `credit_line`, `rights_evidence_id`;
  - `hls_url`, `audio_url`, `poster_url`, `captions_url`;
  - `transcript_id`;
  - `recorded_at`, which the app shows as "From VOA Amharic, 2023".
- **`VideoSource`** (`_shared/types.ts`) gains `archive`. The **id prefix** is `ok:` beside
  `yt:`.
- **Feed contract.** `source.platform: "okiri"` already exists in `feed_v2_contract.ts`, but
  `FeedV2Video` assumes a YouTube `videoId`. Add an optional `media { hlsUrl, audioUrl,
  posterUrl, captionsUrl, credit, licence, recordedAt }`. Older clients skip items they cannot
  play.
- **`refresh`** must skip `ok:` rows (the YouTube 30-day rule does not apply). Add a monthly
  **source re-check** instead: if VOA has taken a page down, for example because a third-party
  licence required it, withdraw our clips from it.
- **`feed` selection and RLS:** unchanged in principle. Clients read ready rows. Storage paths
  are public-read CDN URLs, so no signed URLs are needed for public-domain media.
- **iOS:** an AVPlayer-based card for `ok:` items, beside the YouTube embed card. HLS download
  for offline. The credit line is shown on the card ("Video: VOA Amharic · public domain").
- **Takedown:** a `withdrawn` status. Anyone can report a clip; on a valid report it comes down
  within 48 hours.

### 3.3 Storage, egress and processing costs

**Assumptions** [I]

| Item | Assumption |
|---|---|
| Pilot library | 6 languages × 500 clips = **3,000 clips** |
| Year-1 library | 12 languages × 2,000 clips = **24,000 clips** |
| One clip | 60 s on average. The HLS ladder (0.6 + 1.2 + 2.0 Mbps) is about 28.5 MB, plus 0.5 MB of audio and a poster: **≈ 29 MB a clip** |
| Masters | One source gives about 5 clips: 4,800 sources × ~150 MB ≈ 720 GB. They could be dropped after cutting, to save about half. |
| Viewing | **8 minutes of self-hosted clips per daily user per day**, at about 1.2 Mbps delivered (9 MB a minute): **≈ 2.2 GB per daily user per month** |

Prices, verified today:

| Item | Price |
|---|---|
| Supabase Pro egress | 250 GB uncached plus 250 GB cached included; then **$0.09/GB uncached, $0.03/GB cached** [V] |
| Supabase storage | $0.0213/GB-month [I: from `docs/costs-and-pricing.md`, checked 7 Dec] |
| Cloudflare R2 | **$0.0185/GB-month** ($0.015 until 15 Mar 2027 for existing subscriptions); **egress free**; Class B reads $0.36 per million after 10 million free [V] |
| Cloudflare Stream | **$5 per 1,000 minutes stored**, **$1 per 1,000 minutes delivered**, encoding free [V] |

**Storage** (24,000-clip library, about 0.7 TB of renditions plus about 0.7 TB of masters)

| Host | Monthly |
|---|---|
| Supabase Storage | ≈ $28 |
| Cloudflare R2 | ≈ $26 |
| Cloudflare Stream (24,000 minutes; we keep masters elsewhere) | ≈ $120 |

**Delivery** (monthly)

| Daily users | GB delivered | Supabase, all cache hits | Supabase, all misses | R2 (6 s HLS segments: ~11 reads a minute) | Cloudflare Stream |
|---|---|---|---|---|---|
| 1,000 | 2,160 | ≈ $57 | ≈ $172 | ≈ $0 (inside the free reads) | ≈ $240 |
| 10,000 | 21,600 | ≈ $640 | ≈ $1,920 | ≈ $6 | ≈ $2,400 |
| 100,000 | 216,000 | ≈ $6,470 | ≈ $19,400 | ≈ $91 | ≈ $24,000 |

For scale, `docs/costs-and-pricing.md` §3.4 budgets $1,500 a month for *all* of Supabase at
100,000 users. **Video must not go out through Supabase egress.**

- **Use R2 for media.** Put it on a custom domain behind Cloudflare's CDN, with public reads.
- **Keep Supabase for metadata and transcripts.**
- **Cloudflare Stream** is the simple option (no transcoding of our own), but it costs about 25
  times more than R2 at scale.

**One-off processing for 24,000 clips** [I]

| Item | Estimate |
|---|---|
| Transcoding | ffmpeg, 3 renditions plus audio, about 20–40 s of CPU per 1-minute clip on 4 vCPUs: 130–270 machine-hours. **≈ $50–150** of rented CPU. |
| ASR, African languages (Omnilingual 1B on CPU) | Real-time factor about 0.28 [V-doc: omnilingual-vs-mms.md]. 400 hours of source audio is about 115 CPU-hours: **≈ $20–50** |
| ASR, big languages, vendor at about $0.0058 a minute (per the costs doc) | 24,000 minutes ≈ **$140** |
| **Human caption checks (the real cost)** | Say 6 minutes of a native reviewer per clip-minute. The 3,000-clip pilot is about 300 hours. At $10–20 an hour, that is **≈ $3,000–6,000**. The LLM correction pass with the VOA article as context should cut this. Measure it in the pilot. |
| Rights and sensitivity review | A 2–5 minute look per source, about 50–100 hours for the pilot. |

---

## 4. Risks and a checking process

### 4.1 Risks

| Risk | Where it bites | Mitigation |
|---|---|---|
| **Third-party footage inside VOA** | VOA TV packages often use AP, Reuters or AFP video, agency photos and licensed music beds. VOA's terms exclude these from the public domain [V]. Wire photos can carry VOA watermarks before the credit is fixed [V]. | Prefer VOA-shot interviews, studio segments and reporter pieces. Credit-line and caption parsing. Frame OCR for wire bugs. Music detection. Human check of every clip used in marketing. |
| **"Produced exclusively by VOA"** | Material from stringers, contractors or partner stations may not be a US-government work. | Lawyer's view on VOA contractor material. Until then, prefer items with VOA staff bylines, and keep the page snapshot as evidence. [I] |
| **Material from before July 2013** | VOA says it "cannot be distributed in the US". | Skip it until the lawyer rules. It is a small share anyway: most VOA video is from 2016–2025. [V] |
| **VOA trademarks and implied endorsement** | Using "Voice of America" or the logo commercially is not allowed without permission [V]. NASA has the same rule [I]. | Credit is fine ("Video: VOA"). Never "in partnership with VOA". No VOA logo in ads. Crop or blur on-screen VOA bugs in marketing cuts. |
| **Personality, likeness and privacy rights** | Public domain removes copyright, not the rights of people on screen. US right-of-publicity laws bite on **advertising** use. EU and UK data-protection law covers identifiable people, and people can ask to be forgotten. [I] | **In-app:** educational or editorial use with credit and the original context, plus the takedown route. **Marketing:** no identifiable private people; public figures only in news context, never as an implied endorser. Two-person check. |
| **Safety of people on screen** | Amharic, Tigrinya and Oromo coverage of the Tigray war, Eritrea and Oromia names people who may be at risk if re-surfaced. Somali and Hausa coverage of armed groups. | Never-auto list: conflict victims, detainees, activists, minors, graphic scenes. A human reviewer who knows the region. |
| **Outdated or wrong content** | News frozen in March 2025. COVID guidance from 2020–21. Results and officials who have since changed. | Show the recorded date on every card. Prefer evergreen pieces. Exclude health or legal advice older than about 2 years. |
| **Political and brand perception** | VOA is a US-government broadcaster. In Ethiopia, Eritrea, Vietnam, China and Russia it is seen as political [I]. | Mix it with other sources. Choose culture, sport and everyday-life pieces over politics. Never let VOA be the only voice for a language at launch. |
| **Archive disappears** | VOA's future is in litigation. Media moved to `voanews.eu`. A shutdown could take the files offline. | Once a clip is approved, keep its master in our bucket (public domain, so we may). Do not rely on VOA URLs at playback. |
| **Lapsed or look-alike domains** | `voalakay.com` is now unrelated. | Allowlist only verified VOA domains. Check the Pangea markers. |
| **Wrong licences on Internet Archive, YouTube or Vimeo** | A commercial song tagged as freely licensed. Sermons uploaded by third parties. [V] | IA: human-only, item by item, and only where the uploader is clearly the creator. YouTube and Vimeo: only through the creator, with written confirmation. |
| **ShareAlike** | A CC BY-SA source makes our clip BY-SA. | Fine for an in-app clip with a licence line. Avoid BY-SA sources in marketing compositions. |
| **Wrong captions** | ASR error rates of 24–49% in some African languages [V-doc]. | Human check before a clip is ready. Caption-confidence metrics in the review queue. |

### 4.2 The checking process (per clip)

1. **Source allowlist.** The item comes from a verified VOA service domain, Commons, or a vetted
   collection. Anything else goes to the human queue.
2. **Automatic rights screen.**
   - The page credit and captions have no wire or agency names.
   - The licence is in {PD, CC0, CC BY, CC BY-SA}.
   - For VOA, the date is on or after 2 July 2013.
   - Store the evidence: URL, snapshot hash, licence text, credit line, time checked.
3. **Media screen.** Frame OCR for wire bugs and logos. Music detection. Face count.
4. **Content screen.** Run the sensitive-topic filter (`news_guard` and the never-auto list).
   Check the region and date. Recorded more than 2 years ago and time-bound? Down-rank or drop.
5. **Caption check.** A native reviewer, as for the tier-3 languages.
6. **Human sign-off.** One reviewer for in-app use. **Two for marketing use**, with "no
   identifiable private people, no VOA branding, no implied endorsement" ticked.
7. **Publish** with a visible credit and recorded date.
8. **After publishing:**
   - re-check the source monthly;
   - act on any report within 48 hours;
   - audit a 2% sample every quarter;
   - log every withdrawal and its reason.

---

## 5. Recommendation

**Do it, but narrowly.** Open archives matter for the languages where YouTube is thin, and they
add formats YouTube forbids.

1. **First: VOA for four languages, as a 500-clip pilot each.**
   - **Amharic, Hausa, Swahili and Somali.**
   - They have the most modern video (Amharic 12,235, Swahili 9,182, Hausa 7,302, Somali 4,321)
     and almost nothing open elsewhere.
   - Hausa and Amharic are on the candidate list. This archive is what would make them viable
     at launch quality.
   - Measure: caption-correction hours per clip, the share of clips that pass the rights screen,
     and learner engagement against YouTube clips at the same level.
2. **Next: Tigrinya, Afaan Oromoo and Haitian Creole (VOA Kreyòl, 16,640 videos).** Tigrinya and
   Oromo need the strictest sensitivity review: about half their video is 2022–2024 conflict-era
   coverage.
3. **English: VOA Learning English.** It is already levelled (Level 1/2, "Let's Learn English"),
   public domain, has MP3 and MP4 downloads, and 8,364 videos. It is a quick win for English
   learners and for marketing cuts.
4. **Not yet: VOA for the big languages.** French (Afrique), Spanish, Portuguese, Indonesian,
   Vietnamese, Turkish, Russian, Chinese and Korean are well served by YouTube. Self-host them
   only for offline, audio-only or marketing needs. Note that VOA Português is African
   Portuguese, not Brazilian.
5. **Secondary sources:**
   - **Wikimedia Commons** (clean licences): Wikitongues-style "people speaking X" videos for
     low-resource languages, and b-roll for marketing.
   - **African Storybook audio** (only the CC BY stories): A1 audio cards in Zulu, Swahili and
     Afrikaans.
6. **Do not build pipelines for:**
   - Internet Archive general uploads;
   - YouTube or Vimeo Creative Commons downloads (go through creators instead);
   - Europeana (old newsreels, mostly Dutch, Spanish and Romanian);
   - UN, WHO, DW, RFI or INA (not open). For Fula and Hausa, a **partnership** with RFI is worth
     one email.
7. **Infrastructure:**
   - media on **Cloudflare R2 behind the CDN**, not Supabase Storage;
   - a media worker beside the speech worker;
   - an `ok:` item type in the feed contract.
8. **Before any clip ships to paying users:**
   - the owner's lawyer reviews §1.1 (VOA contractor material, the pre-2013 rule, status outside
     the US) and §4.1 (personality rights in marketing);
   - the rights-evidence table and takedown route exist.

---

## Sources

Read today, 8 December 2026:

**VOA**

- [V] https://www.voanews.com/p/5338.html (Terms of Use)
- [V] http://www.insidevoa.com/p/5719.html (Usage Requests)
- [V] https://en.wikipedia.org/wiki/Voice_of_America (2025–2026 timeline)
- [V] https://davidcowhig.substack.com/p/2026-comeback-of-voice-of-america
- [V] **Sitemaps, `/rssfeeds` and homepages** (`/sitemap.xml` and RSS) of amharic.voanews.com,
  tigrigna.voanews.com, voaafaanoromoo.com, voahausa.com, voaswahili.com, voasomali.com,
  voanouvel.com, voaafrique.com, voaportugues.com, vozdeamerica.com, voaindonesia.com,
  voatiengviet.com, voaturkce.com, golosameriki.com, voachinese.com, voakorea.com,
  learningenglish.voanews.com, voabambara.com, radiyoyacuvoa.com, voashona.com, voazimbabwe.com
  and voanews.com.
- [V] **Media range requests:** voa-audio.voanews.eu and voa-video.voanews.eu.
- [V] https://commons.wikimedia.org/wiki/Template:PD-USGov-VOA

**Internet Archive**

- [V] https://help.archive.org/help/rights/
- [V] https://archive.org/developers/index-apis.html
- [V] https://archive.org/developers/bots.html
- [V] https://archive.org/advancedsearch.php (counts)

**Wikimedia**

- [V] https://commons.wikimedia.org/wiki/Commons:Licensing
- [V] https://commons.wikimedia.org/wiki/Category:Videos_by_language
- [V] https://www.mediawiki.org/wiki/Wikimedia_APIs/Rate_limits

**Europeana and the Library of Congress**

- [V] https://api.europeana.eu/record/v2/search.json (facets, with the demo key)
- [V] https://www.loc.gov/free-to-use/
- [V] https://www.loc.gov/apis/json-and-yaml/working-within-limits/

**YouTube**

- [V] https://www.youtube.com/static?template=terms
- [V] https://developers.google.com/youtube/terms/developer-policies
- [V] https://support.google.com/youtube/answer/2797468

**UN, WHO and the EU**

- [V] https://webtv.un.org/en/copyright_use
- [V] https://www.who.int/about/policies/publishing/copyright
- [V, partly] https://audiovisual.ec.europa.eu/en/copyright

**Hosting prices**

- [V] https://developers.cloudflare.com/r2/pricing/
- [V] https://developers.cloudflare.com/stream/pricing/
- [V] https://supabase.com/docs/guides/platform/manage-your-usage/egress

Seen only as search results or secondary reports, so not verified:

- [I] NPR and Jurist on the 17 March 2026 ruling.
- [I] thedesk.net on the 2026 USAGM funding.
- [I] media.un.org/avlibrary guidelines (fees).
- [I] nasa.gov brand guidelines.
- [I] help.vimeo.com on Creative Commons.
- [I] PeerTube licence posts (beeldengeluid.github.io).
- [I] Wikitongues licences.
- [I] github.com/global-asp (African Storybook audio).
- [I] usagm.gov on VOA Fulani (Aug 2024).
- [I] INA Mediaclip.

Could not fetch:

- archive.org/about/terms (needs JavaScript);
- pro.europeana.eu (403);
- dw.com and rfi.fr legal pages (blocked).

Repository documents used:

- `docs/backend-clip-pool.md`
- `docs/costs-and-pricing.md`
- `docs/speech-worker.md`
- `docs/omnilingual-vs-mms.md`
- `docs/redesign-pass3-notes.md` (the launch list)
- `backend/supabase/functions/_shared/feed_v2_contract.ts`
- `backend/supabase/functions/_shared/types.ts`
- `backend/migrations/0023_official_items.sql`
