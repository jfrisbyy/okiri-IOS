# The music card: rights, routes and design

Prepared 7 December 2026. This is research and design only. No code was changed.

**This is not legal advice.** It is a reading of public terms and copyright basics, done so the
owner can ask a music lawyer the right questions. Before launch, a lawyer should review the
licence routes, the partner-artist template and the card's free/paid split, in the countries
where Okiri is sold.

Evidence tags: **[V]** verified from a primary source read on 7 December 2026 (quoted or
closely paraphrased, with the source named). **[I]** inferred, judged, from memory, or from a
secondary source. Treat [I] items as things to check.

## 1. Short answer

**Can we play N seconds of a song without infringing rights?** Not on our own. There is no
duration that is safe in law.
- Playing a song is legal when someone with the rights does the playing. Examples are YouTube's
  embedded player, Apple's MusicKit player for an Apple Music subscriber, or our own player for
  a track whose owner licensed it to us.
- **Showing the lyrics is a separate right, and it always needs its own licence.** That holds
  even when the audio is played legally, and even when the text came from auto-captions or our
  own speech recognition.

**What is legal and cheap at launch:**
1. **The audio:** play a 15–30 s window of an official or artist-uploaded music video in the
   YouTube embedded player, using its own `start` and `end` parameters.
2. **The full blur-and-wipe mechanic** only where we hold lyric rights:
   - partner artists who license their songs to Okiri directly;
   - Creative Commons songs whose licence allows commercial use.
3. **On every other YouTube music card,** no lyric text of ours: YouTube's own captions inside
   its player, with Follow artist and "Open in YouTube / Apple Music" beside it.

**What to add when paid for:** a commercial Musixmatch (or LyricFind) lyrics licence.
- It unlocks blur-and-wipe on mainstream songs played through YouTube.
- Musixmatch's standard terms bar commercial use, "karaoke, video games" and use with AI
  unless it approves in writing. So the contract must name the card's exercises and the AI
  glossing explicitly.

**What to hold:** Apple Music previews and MusicKit playback for the music card. Apple's terms
bar several things this card needs:
- syncing MusicKit content with "any other content";
- picking "a specific song at a particular moment" without rights-holder permission;
- using previews "for their entertainment value".

Ask Apple in writing first. Use Apple Music as an "Open in Apple Music" link and an affiliate
link for now.

**Spotify and Deezer are out.** Both terms bar this use. Spotify also removed preview URLs for
new apps on 27 November 2024.

**A problem we already have:** the French feed pulls YouTube's Music chart (category 10,
`TargetLanguageConfig.chartCategoryIds`). On a music video, Okiri's own subtitles and
tap-to-learn display the lyrics without a lyrics licence. See §8, decision 1.

## 2. Copyright basics

### 2.1 Every song carries two rights (or more)

| Right | What it covers | Who usually controls it | Tag |
|---|---|---|---|
| **Sound recording** (the "master") | The recorded performance: this exact audio | The label, or the artist if independent (often through a distributor that does not own it) | [V] Copyright Office Circular 56A: sound recordings are "Fixation of a series of sounds (e.g., a particular performance)", authored by "Performers, Producers, Sound Engineers" |
| **Musical work** (the "composition" or "publishing") | Melody, harmony **and the lyrics** | The songwriters and their publisher. In many countries a collecting society also controls public-performance and reproduction rights (SACEM in France; SONECA in the DRC, COSOTA in Tanzania, MCSK in Kenya, BHDA in Haiti: these four names are [I]) | [V] Circular 56A: a musical composition is "Music … and accompanying words (lyrics)", authored by "Composers, Lyricists, Songwriters"; the two are "two separate works for copyright purposes" |

Consequences for the card:
- Audio uses both rights at once. Lyric text uses only the composition right, but it is still
  licensed separately from the audio. [V for the split, I for the licensing practice]
- **A translation of lyrics is a derivative work of the composition** [I]. Okiri's
  line-by-line translations and LLM glosses of a lyric line need that permission too.
- **Lyric ownership stays with the writers** even when someone else transcribes the song.
  - In ML Genius v. Google (2nd Cir., March 2022, a non-precedential summary order), Genius
    could not claim infringement of the lyrics it had transcribed. The copyright belonged to
    the songwriters and publishers.
  - Its other claims were pre-empted by copyright law. [I: read through secondary reports of
    the order, not the order itself]

### 2.2 The "N seconds is fair use" myth

- **There is no safe number** [V]. The US Copyright Office says "there is no formula to ensure
  that a predetermined percentage or amount of a work—or specific number of words, lines,
  pages, copies—may be used without permission" (copyright.gov/fair-use, index updated November
  2026).
- **Short samples have been held to infringe** [I]. In Bridgeport Music v. Dimension Films
  (6th Cir. 2005), a two-second guitar chord sampled from a sound recording was held
  infringing: "Get a license or do not sample." The 9th Circuit disagreed on de minimis in VMG
  Salsoul v. Ciccone (2016). The law differs by court, which is the point: no duration is a
  rule.
- **Fair use is a US defence** decided case by case in court, after you are sued. It is not
  a permission. The four factors (17 U.S.C. § 107) [V], in plain terms, and how Okiri scores:

| Factor | Plain meaning | Okiri's music card |
|---|---|---|
| 1. Purpose and character | Is the use commercial? Does it add a new purpose, or just substitute for the original? | Commercial (paid app). The purpose (listen to and understand the song) is close to the song's own purpose. Courts lean on this since *Warhol v. Goldsmith* (2023) [I]. Weighs **against**. "Educational" helps less than people think: the Copyright Office notes that not all nonprofit educational uses are fair [V], and Okiri is not nonprofit |
| 2. Nature of the work | Creative works get the most protection | Songs are highly creative. Weighs **against** |
| 3. Amount used | How much, and is it the "heart"? | 15 s is small, but the card deliberately picks the chorus, which is the heart of a song. Lyrics of a chorus are often a large share of the lyric. Weighs **against or neutral** |
| 4. Market effect | Does it harm a market the owner could license? | There is an active market for licensed clips (store previews) and licensed lyrics (Musixmatch, LyricFind). Unlicensed use takes that fee. Weighs **against** |

- **Outside the US there is no general fair use** [I]. The EU, UK and France have narrow
  exceptions: short quotation for criticism or review, and teaching illustration under the
  responsibility of an educational establishment. A commercial app's feed card does not fit
  them.
- **Conclusion** [I]: fair use is not a plan for this card. Treat every second of audio and
  every line of lyric as needing a licensed route.

### 2.3 Lyrics need their own licence

- Displaying lyrics is reproducing and publicly displaying the literary part of the musical
  work. That needs the publisher's licence, usually through an aggregator: Musixmatch,
  LyricFind, or in France the publishers' body (CSDEM was named on a LyricFind partner page in
  search results; [I]).
- **The audio licence does not cover lyrics.** YouTube's licence to stream a video does not let
  Okiri print its lyrics. [I]
- **Auto-captions and ASR transcripts of a song count as lyrics** [I, high confidence]:
  - A transcript of the sung words is a copy of the lyrics, whoever or whatever made it.
    Imperfect recognition is still a substantially similar copy.
  - Copyright protects the text, not the method used to get it. Genius's transcriptions did
    not make Genius an owner (see §2.1).
  - YouTube's own captions **inside YouTube's player** are YouTube's display under YouTube's
    licences.
  - The same captions fetched through Supadata and shown in Okiri's UI, or stored as text on
    our server, are Okiri's copy.
  - The owner's check with a YouTube representative (pass-3 notes, 7 December 2026, night)
    covers YouTube's API terms. It does not cover the songwriters' copyright in the words.

## 3. Audio routes

### 3.1 (a) YouTube embeds with `start` and `end`: allowed, with conditions

What the terms say [V, all read 7 December 2026]:
- **The player itself provides the windowing.**
  - `start`: "causes the player to begin playing the video at the given number of seconds from
    the start of the video".
  - `end`: "the time, measured in seconds from the start of the video, when the player should
    stop playing the video" (YouTube Embedded Players and Player Parameters).
  - Nothing in the Developer Policies forbids playing part of a video. The policies have no
    music-specific rules.
- **The audio must not be separated from the video.**
  - III.I.7: must not "separate, isolate, or modify the audio or video components of any
    YouTube audiovisual content".
  - III.I.9: no "background player".
  - The Policies guide also bars "Using YouTube's API to separate or isolate video or audio
    components".

  So the video must be visible while it plays. It cannot become an audio-only card or play
  under a hidden or tiny player.
- **No overlays on the player.**
  - Required Minimum Functionality: "You must not display overlays, frames, or other visual
    elements in front of any part of a YouTube embedded player". The page lists no exception.
  - The Developer Policies guide allows "Overlays for the purposes of obtaining user consent or
    playback controls (e.g. mute, full screen, play, pause, etc.)" only "so long as they do not
    conflict with the YouTube player UI elements".
  - The minimum viewport is 200 × 200 px; 480 × 270 is recommended for 16:9.
- **No charging or gating** (III.F.3.a/b), and no "incentives, rewards, or other compensation
  to users for engaging with YouTube Applications" (III.F.3.c).
- **No caching or storing the audiovisual content** (III.E.1.a). We cannot download the audio
  to find the chorus.
- **Captions:**
  - `cc_load_policy=1` shows captions by default, and `cc_lang_pref` picks their language
    (Player Parameters).
  - The guide says a service "can't diminish or remove features that are part of a user's
    standard experience on YouTube, such as captions".

What this means for the card [I]:
- **Allowed:** a full-width 16:9 player at the top of the card, playing a chosen 15–30 s window
  of an official or artist-uploaded video. Okiri's lyric panel, exercises and buttons sit
  **below** the player, never on it.
- **The blur must never cover the video.** The blur is on our lyric panel, not on the player.
  - The pass-3 decision overlays Okiri subtitles on the player. That already stretches the
    Required Minimum Functionality rule.
  - The music card should not repeat it, because the lyric panel is lyrics (§2.3) and the
    overlay is the riskiest placement.
- **Playback stays free and ungated.** Pressing play is the only action needed. "Keep
  watching" (the full video, with no `end`) is always free. The window is a starting point,
  never a cap.
- **No XP or streak for watching the song.** Rewards may follow the learner's own answers
  (the listening check), not playback (III.F.3.c).
- **Lyrics from Okiri need a lyrics licence** (§2.3). Without one, the YouTube card shows only
  YouTube's captions, inside the player.
- **Which uploads:**
  - official artist channels, label channels and "Artist – Topic" art tracks (YouTube's
    auto-generated audio uploads);
  - never fan re-uploads or lyric videos made by third parties. Those are often infringing
    uploads themselves, so embedding them is a bad look even where the API allows it.

  The clip pool's channel review (`docs/backend-clip-pool.md`, "Channel curation") already
  supports approving a channel with `topics = '{music}'`.
- **Some label videos block embedding** [I]. The IFrame API returns error 101 or 150 when the
  owner disallows embedded playback. The card must skip those silently, and ingest should
  record the failure.
- **Cost:** free within API quota (§7).

### 3.2 (b) Apple Music and MusicKit: hold until Apple confirms in writing

Apple's terms [V, Apple Developer Program License Agreement §3.3.6(D) "MusicKit", and App
Review Guidelines 4.5.2 and 5.2.5, read 7 December 2026]:
- **What MusicKit is for.** Calls must not be made "for purposes unrelated to facilitating
  access to Your end users' Apple Music subscriptions".
- **No payment for access.** Apple's wording: "You agree not to require payment for or
  indirectly monetize access to the Apple Music service (e.g. in-app purchase, advertising,
  requesting user info) … in any way."
- **Full songs.** "If You choose to offer music playback through the MusicKit APIs … full songs
  must be enabled for playback, and users must initiate playback and be able to navigate
  playback using standard media controls".
- **No syncing with other content.** "MusicKit Content cannot be synchronized with any other
  content, unless otherwise permitted by Apple in the Documentation".
- **No downloading or modifying.** Apple's wording: "You may not … download, upload, or modify
  any MusicKit Content".
- **Guideline 4.5.2(ii).** "Using the MusicKit APIs is not a replacement for securing the
  licenses you might need for a deeper or more complex music integration. For example, if you
  want your app to play a specific song at a particular moment … you'll need to contact
  rights-holders directly".
- **Guideline 5.2.5 (previews).** "Music from iTunes and Apple Music previews may not be used
  for their entertainment value (such as as the background music to a photo collage or the
  soundtrack to a game) or in any other unauthorized manner. If you provide music previews from
  iTunes or Apple Music, you must display a link to the corresponding music in iTunes or Apple
  Music."
- **The Apple Music Feed API** (a separate preview feed, §3.3.6(F)) allows previews only to
  promote the music, next to an Apple Music badge, "provided courtesy of Apple Music". They must
  be "streamed only, and not … synchronized with video" and "not used for independent
  entertainment value apart from its promotional purpose".
- **Preview clips exist in the API** (`Song.previewAssets`), as does a `hasLyrics` flag.
  - There is **no documented lyrics endpoint**. A developer's feature request on the Apple
    forums (about two weeks old) says "MusicKit gives no access to lyric text" and has no Apple
    reply.
  - Apple Music's lyrics therefore cannot be used.
- **Forum threads asking exactly our question** (previews as quiz or ear-training material,
  inside paid or educational apps; thread 848839, created September 2026, and thread 857472)
  have **no Apple answer** [V].

Reading [I]:
- **Previews for non-subscribers in a learning card are uncertain.** A listening exercise could
  be read as "entertainment value" or "unauthorized". The card does promote the song, and must
  carry the Apple Music link.
- **The music card is a feed card the engine picks,** cued at the chorus. That is close to
  "play a specific song at a particular moment", which Apple says needs rights-holder
  permission.
- **Time-synced lyrics from Musixmatch shown against MusicKit playback** look like
  "synchronized with … other content". Blur-and-wipe over Apple Music audio is the riskiest
  combination.
- **Full songs for subscribers.** Starting playback at the chorus (`playbackTime`) while the
  whole song stays playable seems consistent with "full songs must be enabled". The lyric sync
  and "particular moment" questions remain.
- **Okiri is a paid app.** Apple Music playback must never sit behind Okiri's paywall, or it
  "indirectly monetize[s] access". The music card's playback would have to be free to every
  Okiri user who has Apple Music.
- **Availability:**
  - Apple Music is available in the DRC, Republic of the Congo, Kenya, Tanzania, Uganda, France,
    Spain and Mexico. It is not listed for Haiti [V, Apple support article 118205, published 30
    October 2026].
  - Okiri's diaspora learners are mostly in covered countries anyway (pass-3 priorities).
- **What is safe now:** an **"Open in Apple Music" link** with the badge from the Apple Music
  Identity Guidelines.
  - Apple's Performance Partners affiliate programme pays commission on new Apple Music
    memberships [V, MusicKit page].
  - This is a small revenue line, and it is Apple's own sanctioned way to monetise referral,
    not access [I].
- **Next step:** write to Apple (Developer Technical Support, or App Review's pre-submission
  contact) with the exact card. The questions:
  1. Previews as listening-exercise material for non-subscribers, in a paid app?
  2. Subscriber playback cued at the chorus?
  3. Licensed lyrics shown alongside?

  Build nothing on MusicKit until the answer is in writing.

### 3.3 (c) Spotify: out

[V, read 7 December 2026]:
- **Preview URLs removed.** On 27 November 2024 Spotify cut new apps off from "30-second
  preview URLs" in multi-get responses, along with recommendations, audio features and
  algorithmic and editorial playlists ("Changes to the Web API", developer blog).
- **Extended access is out of reach.** Since 15 May 2025 it needs a "legally registered business
  or organisation", a launched service and "at least 250k MAUs". Development mode allows 5
  users.
- **The Developer Policy (effective 15 May 2025) forbids the card.** Its clauses:
  - "Do not synchronize any sound recordings with any visual media" (III.6);
  - "Do not create a game, including trivia quizzes" (III.2);
  - "Audio Preview Clips may only be used to promote the underlying content" (V.2.2);
  - "You must not offer Audio Preview Clips as a standalone service or product" (V.2.4);
  - "commercial uses are not permitted" for streaming apps without Spotify's agreement (IV.2).
- **Spotify Developer Terms v10** (effective 15 May 2025): "You will not sell any Spotify
  Content".

**Use Spotify only as a plain outbound link** ("Open in Spotify") [I]. That needs no API.

**Deezer is also out** [V]. Its terms (updated 27 October 2026) limit use to "private, personal
and non-commercial" purposes. Its wording: "shall not combine any Content with visual or
audiovisual images", and no apps that "constitute or support a separate business".

### 3.4 (d) Direct licensing with independent artists: the differentiator

Why it fits Okiri [I]:
- Congolese, Haitian and East African independent artists get little foreign-learner exposure.
- Okiri's audience is diaspora and heritage learners: exactly the fans who stream and buy.
- A partner licence is the only route that gives everything at once: audio, lyrics, translation
  and the AI glosses. It works for every language, however small the Musixmatch coverage.

How a simple licence works [I; the template needs a lawyer]:
- **Parties:** Okiri and whoever controls **both** rights, each signing for what they control:
  - the master (the artist if self-released, or the label);
  - the composition (every songwriter, or their publisher).

  Co-writers and beat producers must sign or be covered. **Samples in the track must be
  cleared;** if they are not, exclude the song.
- **Collecting-society check:**
  - Members of SACEM and similar societies usually assign their performance and reproduction
    rights exclusively. SACEM's statutes require members to grant those rights "for all current
    and future works on an exclusive basis". A 2012 pilot let members choose only *non-commercial*
    CC licences [I: from CC and SACEM pages in search results].
  - Such an artist cannot grant Okiri streaming rights alone. Okiri would need the society's
    licence (SACEM has digital licences), or the artist must be a non-member.
  - Start with non-member, self-published artists. Ask about society membership on the
    sign-up form.
- **Grant:** non-exclusive, worldwide, for 2 years renewing yearly.
- **Uses granted:**
  - stream the track (full and windowed) inside Okiri;
  - display, time-sync and translate the lyrics;
  - make learning exercises from them (blanks, word lists, quizzes);
  - process audio and lyrics with AI for transcription, alignment, translation, glossing and
    pronunciation references;
  - use short clips in Okiri marketing with credit.
- **Rights withheld:** no downloads to learners, no sublicensing, and no training of models
  that generate music or voices.

  Whether the lyrics and audio may train Okiri's own speech or recognition models should be a
  **separate opt-in box**. It is valuable for Lingala (pass-3 "models that keep improving"),
  and some artists will say no.
- **What the artist gets:**
  - prominent credit;
  - a Follow button and an artist page in Okiri;
  - links to their YouTube, Apple Music, Spotify and Boomplay or Audiomack pages;
  - a monthly report of plays, follows and link-outs;
  - money: a flat fee per song or a share of a monthly pool split by plays (see §7). Make it
    real, even if small.
  - Optionally, "artist spotlight" features and Kiri mentioning new releases.
- **Exit:** the artist can stop future use on 30 days' notice. Learners' saved words from the
  song stay (they are Okiri's data), but the song stops playing.
- **Warranties and indemnity:** the artist confirms they control the rights granted. Okiri
  takes the song down at once on any dispute.
- **Process:**
  1. a sign-up form: artist, songs, rights holders, society membership, ISRC, lyrics file;
  2. an e-signature on the template;
  3. upload of the audio (WAV or MP3) and lyrics;
  4. Okiri aligns the lyrics with the audio using its own MMS-based aligner (we may, because
     we hold the files) and a native check of the lyric text;
  5. live in the feed.
- **Hosting:** Supabase Storage or a CDN, streamed with signed URLs. The cost is tiny.

### 3.5 (e) Royalty-free and Creative Commons music

- **Licence check:**
  - Only **CC BY, CC BY-SA and CC0** allow commercial use.
  - **CC BY-ND** allows commercial use but no adaptation. Our lyric exercises and translations
    are probably adaptations [I], so avoid ND.
  - The **NC** licences are out for a paid app.

  [V, Free Music Archive FAQ: "NonCommercial: you may not use the material for commercial
  purposes".]
- **Where to look:**
  - Free Music Archive and Wikimedia Commons (filter by licence) [V for FMA licences, I for
    Commons];
  - the Internet Archive's netlabel collections, and ccMixter [I].
  - Jamendo's free tracks are largely NC. Its commercial catalogue is sold through Jamendo
    Licensing, and the terms for in-app use were not readable on 7 December 2026 [I].
  - Royalty-free stock libraries (Pixabay Music and similar) are mostly instrumental, so
    useless for lyrics [I].
- **Reality** [I]: vocal songs in Lingala, Haitian Creole or Swahili under a commercial-use
  CC licence are scarce. Expect a handful per language, not a catalogue. CC fills gaps and
  test content; partner artists are the real supply.
- **Each CC track still needs:**
  - the attribution the licence requires;
  - a check that the uploader actually had the rights.

## 4. Lyrics routes

### 4.1 Musixmatch: the main licensed route

[V, docs.musixmatch.com and about.musixmatch.com/apiterms, read 7 December 2026]:
- **Endpoints:**
  - `track.lyrics.get`, plus `track.snippet.get`;
  - `track.subtitle.get` (line-synced);
  - `track.richsync.get`: "an enhanced version of the standard sync, allowing position offsets
    by a single characther". This is word-level timing, ideal for the wipe;
  - `track.lyrics.translation.get` and `track.subtitle.translation.get` (licensed
    translations);
  - `matcher.*` (match by ISRC, or by title, artist and duration);
  - `chart.tracks.get` and `chart.artists.get` per country;
  - `languages.get`, which **lists Lingala, Haitian Creole and Swahili** among lyric languages.
- **Display obligations:**
  - Show `lyrics_copyright`.
  - Fire the `pixel_tracking_url` or `script_tracking_url` on every lyrics view. Native apps
    use the pixel.
  - Show the "Lyrics powered by Musixmatch" image linking to `backlink_url`.
  - Honour per-track and per-country restrictions. A restricted track returns an empty body
    and "Unfortunately we're not authorized to show these lyrics".
  - When matching syncs, choose the version whose duration matches the audio.
- **API Terms (last updated 24 June 2025): non-commercial by default.** The licence is "solely
  (unless otherwise agreed in writing …) for non-commercial purposes". You must NOT:
  - "use the Musixmatch Data for commercial purposes or seek to monetise the Musixmatch Data in
    any way without the express prior written approval of Musixmatch" (2.2.1);
  - "incorporate or fix Musixmatch Data into new audio or audiovisual works" (2.2.12);
  - "use Musixmatch Data in connection with any marketing, karaoke, video games …" (2.2.13);
  - use it "as part of or in conjunction with any artificial intelligence … or … to … prompt
    any AI system" without prior written approval (2.2.14).

  Commercial terms go through sales@musixmatch.com.
- **What this means for Okiri** [I]:
  - A paid app needs a **written commercial agreement**.
  - That agreement must **expressly permit:**
    1. the blur-and-wipe reveal and fill-in-the-blank listening check, which could otherwise be
       read as "karaoke" or "video games";
    2. LLM glossing, tap-to-learn and AI-made questions on lyric lines (the AI clause);
    3. our own translations, or else we use Musixmatch's translation endpoint and keep LLMs off
       the lyric text;
    4. showing only the 15–30 s window's lines;
    5. playback alongside YouTube embeds and partner audio.
  - **No lyrics may go into model training** unless that is negotiated too.
- **Pricing: not verified.** Musixmatch's pricing page (musixmatch.com/pro/api/pricing) could
  not be read from this environment.
  - A third-party comparison (Softwr) lists "API Basic $49/mo, Grow $199/mo, Scale $499/mo",
    with time-synced lyrics from Grow upward [I].
  - Directories say the free tier returns about 30% of a lyric [I].
  - Expect commercial or enterprise terms to be quoted, possibly per view.
  - **Ask for a quote with our numbers:** lyric views per month, and lines shown per view.
- **Coverage for our languages: unmeasured.**
  - The language list proves only that the language code exists. Musixmatch's site is closed to
    this environment's search, so we could not sample it.
  - Plan a measurement once we hold a key: for each of ln, ht, sw, fr and es, take 50 songs
    from that language's charts and our curated artists, and record has_lyrics,
    has_subtitles, has_richsync and restricted.

  Expect [I]:
  - French and Spanish: good, richsync on hits.
  - Swahili: moderate (bongo flava hits).
  - Lingala and Haitian Creole: thin and community-transcribed, with variable spelling
    (Lingala orthography varies widely in lyrics) and many songs missing.

  This is the gap partner artists fill.

### 4.2 LyricFind

[I, all from secondary sources; lyricfind.com could not be read from this environment]:
- An enterprise lyrics licensor. It tracks and pays publishers song by song and territory by
  territory, with a free evaluation licence and commercial terms by agreement
  (sales@lyricfind.com).
- No public self-serve pricing was found.
- Worth a second quote for leverage, and for publishers Musixmatch lacks.

### 4.3 Apple Music lyrics

Not available. There is no documented endpoint, and MusicKit exposes only `hasLyrics` [V].
The unofficial `syllable-lyrics` endpoint used by some open-source tools is undocumented and
outside the terms [I]. Do not use it.

### 4.4 Community and free lyric sources

LRCLIB, Genius scraping, fan sites and YouTube description text are unlicensed for our use
[I]. Do not use them, even as a fallback.

### 4.5 Our own ASR or YouTube captions as "lyrics"

As argued in §2.3, these are lyrics and need the licence. [I, high confidence]
- **Allowed without a licence:** YouTube's own captions displayed by YouTube's player.
- **Allowed for partner and CC songs:** our own aligner or ASR, because there we hold the
  rights.
- **Not allowed:** turning a music video's Supadata or auto-captions into Okiri's lyric panel,
  tap-to-learn, blanks or stored text.

## 5. The "remove the blur" mechanic: what is legal today

| Combination | Audio | Lyrics shown by Okiri | Status |
|---|---|---|---|
| YouTube embed window + YouTube's own captions in the player | Licensed by YouTube [V] | None. YouTube shows them | **Legal now.** But no blur or wipe is possible: captions are inside the player, and covering the player is barred |
| YouTube embed window + our transcript (Supadata or ASR) under the player | OK | Unlicensed lyrics | **Not legal.** This is the current gap in the music category (decision 1) |
| YouTube embed window + Musixmatch synced lyrics under the player | OK | Licensed **if** a written commercial agreement covers the exercises and AI | **Legal once contracted** |
| MusicKit preview (non-subscriber) + Musixmatch lyrics | Uncertain: 5.2.5 "entertainment value"; DPLA "purposes unrelated to … subscriptions" | Licensed but "synchronized with any other content" | **Hold** until Apple answers in writing |
| MusicKit full song (subscriber), cued at chorus + Musixmatch lyrics | "Full songs must be enabled", OK; "particular moment" needs rights-holders (4.5.2(ii)) | Sync clause again | **Hold** |
| Partner artist (licence covers master, composition, translation and AI) | Our own player | Theirs, licensed | **Legal now.** Full mechanic, any language |
| CC BY / BY-SA / CC0 vocal track | Our own player | Licensed by CC (attribute) | **Legal now.** Supply is small |

## 6. Card design

### 6.1 Layout

```
┌──────────────────────────────┐
│  YouTube player 16:9 (or     │  ← unobstructed; YouTube logo & controls visible
│  partner artwork + our       │     (partner/CC tracks: our own player, artwork, waveform)
│  player for partner tracks)  │
├──────────────────────────────┤
│  Artist · Song      [Follow] │
│  ░░░░░ blurred line 1 ░░░░░  │  ← our lyric panel (licensed lyrics only)
│  ░░░░░ blurred line 2 ░░░░░  │     wipe with a finger to reveal
│  ░░░░░ blurred line 3 ░░░░░  │
│  [↻ Again] [0.75×] [Check ✓] │
│  Open in: YouTube · Apple Music · Spotify          │
│  Lyrics powered by Musixmatch · © publisher line   │  (when Musixmatch)
└──────────────────────────────┘
```

On YouTube songs with no licensed lyrics, the lyric panel is replaced by a short Okiri line
(language, genre and artist country) plus Follow and Open in. YouTube's captions are switched
on in the player with `cc_load_policy=1&cc_lang_pref=<target>`.

### 6.2 Picking the right 15 seconds

- **Window length:** 15 s by default (Tuning), stretchable to 30 s so a chorus isn't cut
  mid-line. Snap the start and end to line boundaries from the synced lyrics.
- **Chorus first:**
  - With Musixmatch subtitles or richsync, find the most repeated line group. The chorus is
    usually the most repeated block.
  - Prefer its first full occurrence after the intro.
  - Partner tracks: the artist can mark the chorus at upload.
- **Clearest vocals as a tie-breaker:**
  - fewer words per second;
  - fewer overlapping voices (richsync's "multiple concurrent voices");
  - more known words for this learner;
  - no long instrumental stretch.
  - In ndombolo, avoid atalaku shout sections for beginners. In kompa and rumba, verses are
    often slower than the chorus, so the clearer window may be a verse.
- **Aligning lyric time to the YouTube video:**
  - The sync times belong to the audio track, while the music video may have an intro or
    skits. We cannot analyse YouTube audio, because downloading and storing it is barred
    (III.E.1.a).
  - Prefer the YouTube upload whose duration matches the track (within about 2 s): "Artist –
    Topic" art tracks and "Official Audio" uploads, where the offset is 0 [I].
  - For music videos, store a per-video offset found once by a curator (or by the learner
    "lyrics early/late" nudge, aggregated).
  - Without a known offset, show lines unsynced for the window.
- **Per learner:**
  - comfort learners get the chorus;
  - stretch learners get a verse with 1–3 path targets;
  - a re-served song (§6.6) uses a different window.

### 6.3 Blur and wipe

- **Blur:** a strong Gaussian blur over the lines. The line shapes stay visible, so the learner
  sees how much text there is.
- **Wipe:**
  - A finger drag erases the blur under the finger, as a soft brush on a mask, with light
    haptics.
  - A two-finger swipe down reveals everything.
  - Tapping a single blurred word reveals just that word, the "peek".
- **Listening first:**
  - While the window plays, the current line pulses (richsync word highlight stays hidden
    while blurred).
  - "Again" replays the window by seeking to the start. The speed control (0.75×) is the
    player's own rate, already allowed.
- **Honest signal:** a learner who wipes before listening, or peeks many words, is not
  penalised. Peeks are logged as "needed help on this word", which is weak evidence for the
  engine, never shown as a score.

### 6.4 Tap-to-learn and the listening check

- **Tap-to-learn on revealed lyrics:** the standard word card (meaning, pronunciation,
  example, Practice).
  - It is **a paid feature**, like everywhere else. The video and the reveal stay free, so
    YouTube playback is never gated (III.F.3).
  - Glosses come from Okiri's dictionary. LLM glossing of lyric lines needs Musixmatch's
    written AI permission (§4.1), or partner songs.
  - Slang and code-switching (French inside Lingala, English inside Swahili) are shown as
    real usage, per the "real usage defines the target" decision.
- **"Fill in the missing word" (the listening check):**
  - Before the reveal, one or two lines show unblurred with one word blanked.
  - The blanked word is a path target or a frequent word.
  - Answers are a tap choice of 3 at low levels, or typed at higher levels with lenient
    grading.
  - It replays the line on demand.
  - Correct answers are recognition (tap) or recall (typed) evidence for that word, per the
    mastery rule.
  - It counts toward the learning-card share and the 85% flow controller. It never follows a
    fast skip.
  - **The Musixmatch contract must name it** (the "karaoke and video games" clause).
- **"Check my understanding":** the existing on-demand comprehension check works on licensed
  or partner lyrics only. It is generated from the lyric text, which is AI use of lyrics.

### 6.5 Follow, open the full song, and links

- **Follow artist:** Okiri's own follow list, as for channels and outlets.
  - It gives the artist a guaranteed share of music cards and new-release cards.
  - Nothing is subscribed on YouTube or Apple Music.
  - Partner artists get an artist page.
- **Open the full song:**
  - **"Keep watching"** plays the whole video in the embed (free).
  - **"Open in YouTube"** goes to the YouTube app.
  - **"Listen on Apple Music"** uses the official badge and an affiliate token.
  - **"Open in Spotify"** is a plain link.
  - Match songs by ISRC (Musixmatch `track_isrc`, Apple's `isrc`) so links land on the exact
    recording.

### 6.6 Fit in the feed mix

- **Card type:** `music`, a media card. Its zone comes from the known-word coverage of **the
  window's lines**, not the whole song.
  - Songs are harder to hear than speech (melody, elision, fast delivery), so add a
    music-difficulty penalty in Tuning. Most songs land in **stretch** even with simple words.
  - Music cards without licensed lyrics count as **comfort or taste** picks (pure enjoyment,
    still exposure).
- **Frequency:** a default ceiling of about 1 in 12 cards and 3 per session (Tuning), raised
  for learners who finish and replay them. Follows get their guaranteed share.
- **Repetition is a feature:**
  - The same song returns days later with a different window, or with the chorus as a
    fill-in.
  - "Your song is back" works like spaced review on lyrics the learner tapped.
  - Research suggests singing and songs help verbatim memory of foreign phrases (Ludke,
    Ferreira and Overy, *Memory & Cognition*, 2014) [I: from memory, not re-read].
- **Context:** music cards suit "chill" contexts (late night, after a lesson). The Chill ↔ Push
  me setting tilts toward or away from them.
- **Safety:** use Musixmatch's `explicit` flag and Apple's content rating, and keep explicit
  songs out by default (age-appropriate guardrails).

### 6.7 Sourcing songs per language

| Source | What it gives | Notes |
|---|---|---|
| YouTube Data API `videos.list chart=mostPopular`, category 10, per `regionCode` | Popular music videos per country | Already used for FR. Add ES, MX, CO and AR for Spanish; KE and TZ for Swahili. **Check whether CD and HT are supported regions** (`i18nRegions.list`, 1 unit) [I: probably not] |
| Curated official channels (clip pool `channels`, `topics = '{music}'`) | Steady supply from artists and labels | The main YouTube route for Lingala and kompa. Owner or agent review, as now |
| Musixmatch `chart.tracks.get` per country, plus `track.search` with lyric-language and `f_has_rich_sync` filters | Songs **with licensed, synced lyrics** | Once contracted. It also measures coverage |
| Apple Music API charts per storefront (fr, es, mx, cd, ke, tz…) | Popularity, ISRC, preview availability, links | Metadata and links only until Apple answers. Haiti has no storefront [V]; use US or FR storefront charts plus curation for kompa |
| Partner-artist submissions | Full-rights songs with lyrics | Every language. The only deep route for ln and ht |
| CC catalogues (FMA, Commons) | Gap fill | Commercial-use licences only |
| Genre seed lists per language, by agent research with sources | Artist names to curate (rumba and ndombolo, kompa, bongo flava, French chanson and rap, Spanish pop and reggaeton…) | Names only. Real channel and track ids come from the APIs, never invented (the clip-pool rule) |

Boomplay and Audiomack charts are good *signals* for African popularity. They have no public
licensing API, and scraping them may break their terms [I]. Use them only as human reference.

## 7. Costs

| Item | Cost | Tag |
|---|---|---|
| YouTube embeds and Data API | Free within quota. Charts and channel uploads cost 1 unit per 50 videos | [V] (backend-clip-pool.md) |
| Musixmatch commercial lyrics | Unknown. Third-party listing says $49 / $199 / $499 a month (synced from $199). A commercial or AI-permitting agreement is likely a custom quote, possibly per view | [I] |
| LyricFind | Quote only | [I] |
| Apple MusicKit | No separate fee beyond the Apple Developer Program Okiri already pays; affiliate commission is income | [I] |
| Spotify and Deezer | n/a (out) | [V] |
| Partner-artist programme | Lawyer review of the template: one-off, perhaps $1,000–3,000. Artist payments: suggest a flat $50–150 per song on signing plus a small monthly play-share pool (for example $500 a month at launch, split by plays). Hosting is negligible | [I, assumptions for the owner to set] |
| Collecting-society licence (SACEM etc.) for member artists | Quote only. Only needed if we take society members | [I] |
| Engineering | Lyric panel, wipe, aligner for partner tracks, chorus finder, ISRC matching, partner upload form: about 1–2 waves | [I] |

## 8. Recommendation and owner decisions

### Phase 0: now, $0 (fix exposure)
1. **Music-category videos must not show Okiri's own subtitles or tap-to-learn on lyrics, and
   their transcript text must not be stored.**
   - Show YouTube's own captions in the player instead (`cc_load_policy=1`).
   - The difficulty numbers can still be derived and the text discarded. That matches the clip
     pool's original "derived numbers only" design.
   - This affects FR chart category 10 and any `topics = '{music}'` channel. **Owner decision.**

### Phase 1: launch (legal, cheap)
2. **The YouTube music card, "listen" version:**
   - a windowed official video;
   - YouTube captions;
   - Follow artist;
   - Keep watching / Open in YouTube / Apple Music (affiliate) / Spotify links.
   - No lyric panel.
3. **The partner-artist programme, with the full blur-and-wipe card,** starting with Lingala,
   Haitian Creole and Swahili. This is Okiri's differentiator: the only app where you learn
   Lingala through Congolese rumba and ndombolo with the artist's blessing, and where the
   artist gets paid and followed.
   - **Owner decision:** fee model (flat, pool or exposure-only), the AI-training opt-in, and
     whether to accept society members.
4. **Commercial-use CC tracks** where they exist.
5. **Send two letters now:**
   - to Musixmatch sales: a commercial quote with exercises and AI named;
   - to Apple: the three MusicKit questions in §3.2.

### Phase 2: when the Musixmatch contract is signed
6. **Full blur-and-wipe on mainstream YouTube songs:** French, Spanish and Swahili first,
   then any language where the coverage measurement shows enough richsync.
7. **Measure Musixmatch coverage per language** (§4.1) before promising the mechanic for
   Lingala or Haitian Creole.

### Phase 3: only with Apple's written OK
8. **MusicKit:** subscriber playback cued at the chorus, and previews for non-subscribers.

### Owner decisions, in one list
1. Phase 0 change on music videos (yes or no).
2. Is the lyric reveal free (recommended: yes, so the card is never "paid YouTube"), with
   tap-to-learn paid as elsewhere?
3. Partner programme: fee model and budget; training opt-in; society members.
4. Approve contacting Musixmatch, LyricFind and Apple.
5. Music card frequency defaults (about 1 in 12, 3 per session) and explicit-content default
   (off).
6. Lawyer review: the partner template, the Musixmatch contract, and the YouTube overlay
   question already open from pass 3.

## Sources (read 7 December 2026)

- US Copyright Office, Fair Use Index: https://www.copyright.gov/fair-use/ [V]
- US Copyright Office, Circular 56A, *Copyright Registration of Musical Compositions and Sound
  Recordings*: https://www.copyright.gov/circs/circ56a.pdf [V]
- 17 U.S.C. § 107: https://www.law.cornell.edu/uscode/text/17/107 [V]
- YouTube API Services Developer Policies: https://developers.google.com/youtube/terms/developer-policies [V]
- YouTube Developer Policies guide: https://developers.google.com/youtube/terms/developer-policies-guide [V]
- YouTube Required Minimum Functionality: https://developers.google.com/youtube/terms/required-minimum-functionality [V]
- YouTube Embedded Players and Player Parameters: https://developers.google.com/youtube/player_parameters [V]
- Apple Developer Program License Agreement §3.3.6(D) and (F):
  https://developer.apple.com/support/terms/apple-developer-program-license-agreement/ [V]
- App Review Guidelines 4.5.2, 5.2, 5.2.3 and 5.2.5: https://developer.apple.com/app-store/review/guidelines/ [V]
- MusicKit overview: https://developer.apple.com/musickit/ [V]
- MusicKit `Song.hasLyrics`, `Song.previewAssets` (developer.apple.com/documentation/musickit) [V]
- Apple forums threads 848839, 857472 and 859013 (unanswered questions) [V]
- Apple Media Services availability: https://support.apple.com/en-us/118205 [V]
- Spotify, "Changes to the Web API" (27 November 2024):
  https://developer.spotify.com/blog/2024-11-27-changes-to-the-web-api [V]
- Spotify Developer Policy: https://developer.spotify.com/policy; Developer Terms:
  https://developer.spotify.com/terms; Quota modes:
  https://developer.spotify.com/documentation/web-api/concepts/quota-modes [V]
- Deezer API Terms of Use: https://developers.deezer.com/termsofuse [V]
- Musixmatch docs (getting started, implementation guidelines, content restrictions, lyrics
  views tracking, checklist, track.richsync.get, languages.get): https://docs.musixmatch.com/ [V]
- Musixmatch API Terms of Service (last updated 24 June 2025): https://about.musixmatch.com/apiterms [V]
- Free Music Archive FAQ: https://freemusicarchive.org/faq [V]
- Secondary, not verified: Softwr Musixmatch pricing comparison; LyricFind coverage (Music
  Story partner page, trade press); ML Genius v. Google reports (Loeb & Loeb, Bloomberg Law,
  Justia); Bridgeport v. Dimension and VMG Salsoul v. Ciccone summaries; Creative Commons and
  SACEM pages on the 2012 NC pilot [I]
