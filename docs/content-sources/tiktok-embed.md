# Content source: TikTok (and Instagram Reels) through official embedding

Status: research only, 8 December 2026. Nothing is built. Evidence tags as elsewhere in `docs/`:
**[V]** verified today at the source linked (quotes are verbatim), **[I]** inferred, unverified or
my reading of the terms. This is not legal advice. Every "allowed" below is a reading of the terms,
and a lawyer should check it before anything ships to paying users.

## The short answer

| Question | Answer |
|---|---|
| Can Okiri play a TikTok video inside the app, officially? | **Yes.** TikTok's **Embed Player** (`https://www.tiktok.com/player/v1/{id}`) is an iframe with documented options for autoplay, loop, hidden controls and forced mute. It also has a `postMessage` API that reports playback time and accepts play, pause, seek, mute and unmute. [V] |
| Can it drive synced transcripts? | **Yes, technically.** The `onCurrentTime` event and the `seekTo` command are enough. There is **no playback-rate command**, so Okiri's "slow down" control would not work on TikTok items. [V] |
| Can Okiri *find* videos by language and topic? | **Not through any API open to Okiri.** TikTok has no public search API for commercial apps. The Research API, which can search, is for non-commercial researchers only. The legal routes are: URLs a person pastes in, or creators who connect their own account (Login Kit plus the Display API, which lists only that creator's public videos). [V] |
| Can Okiri get the words spoken? | **Not from TikTok.** The Display API's video object has no captions, transcript or language field and no media URL. Only the Research API returns `voice_to_text`, and Okiri is not eligible. Downloading the audio to run our own ASR would breach TikTok's terms. The workable source is **the creator**: they give us the transcript or the original file. [V] |
| Is it clean for a paid app? | **Only with the creator's permission.** TikTok's user terms forbid using "another user's content … for commercial purposes unless permitted by … the user". The developer terms forbid commercial use "without TikTok's express written consent", and using TikTok to "compete with or replicate any TikTok Services". A swipe feed of other people's TikToks is close to that last line. [V for the quotes, I for the reading] |
| Beta? | **No.** TikTok approves Login Kit and Display API only for apps that are **already live in the App Store**, so there is nothing to approve during a TestFlight beta. A pasted-URL feed of creators who have not opted in is the legal risk above. [V] |
| Later? | **Yes, as a small "Okiri creators" programme**, after launch. Native creators opt in, connect TikTok, and pick videos. We embed those videos with the TikTok player and attribute them to the creator. They give us a transcript, or the original file so we can make one. About **3 to 4 weeks** of engineering, plus legal work and TikTok's review. See section 5. |
| Instagram Reels? | **Worse for playback, better for files.** The Instagram oEmbed endpoint needs no token since June 2026, but it renders an Instagram *post card* through `embed.js` with no player API: no time events, no seek and no loop. A creator who connects a professional account through the Instagram API with Instagram Login can let us read the video file's `media_url`, unless the audio is licensed music. [V] |

---

## 1. Official ways to show TikTok videos in a third-party iOS app

### 1.1 The products

| Product | What it is | Needs a TikTok app or review? | Use for Okiri |
|---|---|---|---|
| **Embed Player** (`www.tiktok.com/player/v1/{id}`) | An iframe player with parameters and a `postMessage` API | No credentials appear anywhere in the docs [V]. Per-domain usage limits apply [V] | **The player to use** |
| **oEmbed** (`www.tiktok.com/oembed?url=…`) and the "Embed Videos" blockquote | Turns a TikTok URL into embed HTML and metadata | No | Metadata only (the embed id, sizes and, I believe, title, author and thumbnail [I]). TikTok says this product "will be deprecated soon" [V] |
| **Login Kit** (iOS SDK `TikTokOpenAuthSDK`) | OAuth sign-in with TikTok; returns an auth code that our server exchanges | Yes: app registration, then app review | Creator opt-in |
| **Display API** (`/v2/user/info/`, `/v2/video/list/`, `/v2/video/query/`) | Profile and public-video metadata of the TikTok user who authorised us | Yes: the `user.info.basic` and `video.list` scopes, plus app review | Lists an opted-in creator's videos |
| **Content Posting API** | Posts *to* a user's TikTok | Yes: an audit | Not a content source. It concerns the marketing pipeline only. "All content posted by unaudited clients will be restricted to private viewing mode" [V] |
| **Research API** | Search and fields such as `voice_to_text` | Yes: approval as a researcher | **Not eligible**: applicants must be "independent of commercial interests and able to conduct research on a not-for-profit or non-commercial basis" [V] |
| **Commercial Content Library API** | Ads and commercial content, under EU DSA Article 39 | Yes | Irrelevant (it covers ads) [V] |

### 1.2 Embed Player details [V: developers.tiktok.com/doc/embed-player, "Last updated December 7, 2026"]

- "This embedded player consists of a TikTok post hosted inside of an inline frame (iframe) element."
- URL forms:
  - `https://www.tiktok.com/player/v1/{post_id}`;
  - a custom playlist, `?playlist={id2},{id3}`, of up to 20 unique posts;
  - a public native playlist, `?listType=playlist&list={playlist_id}`.

| Parameter | Default | What the doc says | Okiri setting |
|---|---|---|---|
| `controls` | 1 | Shows or hides the progress bar and all control buttons | `0`: we draw our own transport |
| `progress_bar`, `play_button`, `volume_control`, `fullscreen_button`, `timestamp` | 1 | Individual controls | `0` (implied by `controls=0`) |
| `autoplay` | 0 | "1: Automatically play the video when the player loads" | `0`; the feed plays the card when it comes on screen, as it does for YouTube today |
| `loop` | 0 | Repeats the current video | `1` for Shorts-style looping |
| `force_muted` | 0 | Sets volume to 0 **and blocks volume changes** | `0`; use the `mute` and `unMute` commands instead |
| `music_info` | 0 | Shows the music info | `0` |
| `description` | 0 | "1: Display the video description / 0: Do not display the video description" | `0`; we show the creator's name ourselves |
| `rel` | 1 | "1: Show recommended videos as related videos / 0: Show the current video author's videos as related video" | `0`: no TikTok recommendations inside Okiri |
| `closed_caption` | 1 | "1: Display the closed caption icon / 0: Hide the closed caption icon" | `0`, because our own captions are on top. TikTok's captions are display-only either way |
| `native_context_menu` | 1 | Shows the browser's context menu | `0` |

**postMessage API** (messages carry `'x-tiktok-player': true`, a `type` and a `value`):

- Host to player:
  - `play` and `pause`;
  - `seekTo`, taking "Number from 0 to video length, in seconds";
  - `mute` and `unMute`.
- Player to host:
  - `onPlayerReady`;
  - `onStateChange`: −1 init, 0 ended, 1 playing, 2 paused, 3 buffering;
  - `onCurrentTime`: "The current playback time measured in seconds", reported with `duration`;
  - `onMute` and `onVolumeChange`;
  - `onPlayerError`, with codes 1001 INVALID_VIDEO, 2001 SERVER_ERROR, 3001 PLAYBACK_ERROR and 3002 AUTOPLAY_ERROR ("Video/audio fails to autoplay due to browser security policies").
- **No `setPlaybackRate`** and no caption or text events. [V]

Usage limits: "TikTok may apply usage limits to embedded players on a per-domain basis." Also: "If an
embedding domain generates unusually high request volume, the player may become temporarily
unavailable." [V] Inside an app, the "domain" is whatever origin hosts the iframe. We would load our
wrapper page with an Okiri `baseURL`, so the limit is shared by every Okiri user [I]. The doc gives
no numbers.

### 1.3 What each requirement means for Okiri

| Requirement | Answer | Evidence |
|---|---|---|
| **Commercial app** | The Embed Player is part of the TikTok "Platform": the user terms list "software (e.g. the TikTok embeddable media player)". So the user terms apply, and they forbid using "another user's content … for commercial purposes unless permitted by … the user". The developer terms (III.3(c)) forbid using the developer services "without TikTok's express written consent, for any commercial or unauthorized purpose, including without limitation communicating or facilitating any commercial advertisement or solicitation or spamming". In practice TikTok approves commercial apps on the Display API all the time (link-in-bio tools, creator platforms), so (c) is generally read as aimed at ads and spam. But Okiri charges for access to a feed, so **get the creator's written permission for every video, and ask TikTok to confirm in writing before scale**. | Quotes [V], reading [I] |
| **"Replicate TikTok"** | III.3(p): do not "use the TikTok Developer Services or TikTok Information to compete with or replicate any TikTok Services". A full-screen vertical swipe feed made mostly of TikToks is the clearest risk in this whole document. **Mitigation:** TikTok items are a minority card type inside a learning feed. Each comes with transcript, tap-to-learn and checks (the "significant additional value" TikTok's guidelines ask for), and each comes from a creator who opted in. | Quote [V], reading [I] |
| **WKWebView** | Not mentioned anywhere. The player is a plain iframe, so a WKWebView page that hosts the iframe is the standard way to "embed" on iOS. TikTok's own Display API guide says to "open webviews and display videos" with `embed_link`. | [V] for the guide quote, [I] that the player behaves in WKWebView. **Spike it first** (§5.4) |
| **In a feed, autoplaying** | Autoplay is a documented parameter. Our player starts on a command when the card is visible, which is the same thing. WKWebView with `mediaTypesRequiringUserActionForPlayback = []` (already set for YouTube) should allow unmuted autoplay; error 3002 is the fallback. | [V] params, [I] WKWebView behaviour |
| **Looping** | `loop=1` [V]. A clip window (start, end) can be held with `seekTo` exactly as `FeedPlayerPolicy.seekTarget` does for YouTube. | [V] |
| **Muted or unmuted** | Both: `mute` and `unMute` commands, or `force_muted=1` for a locked mute. | [V] |
| **Controls and branding that must stay** | The player lets the host hide *all* controls, the description, the music info and the CC icon, so TikTok evidently does not require them. Rules that still apply: do not "remove, obscure, or alter any legal, copyright, trademark or other proprietary notices" or "falsify or delete any author attributions" (III.3(n)); do not "imply any inaccurate affiliation, sponsorship, or endorsement … by TikTok" (III.3(o)); "Never remove a creator's copyright mechanisms (such as watermarks) without consent" (developer guidelines). Whether the player always shows a TikTok logo or a "Watch on TikTok" link with `controls=0` is not documented; check it in the spike. **Okiri must show the creator's TikTok name and a link to the original, and must not cover any TikTok mark the player draws.** | Quotes [V], logo behaviour [I] |
| **Our own captions and UI on top** | Nothing in the player doc or the developer terms forbids native views over the web view. The limits are the ones in the row above: do not cover notices, attribution or watermarks. III.3(t), on not superimposing branding, is about "Developer Content submitted by End Users … displayed … on or through Display Sites", which means content posted *to* TikTok, not embeds. **Reading: captions and tap-to-learn overlays are allowed. Keep the creator credit visible and keep overlays clear of the player's own marks.** | [I] reading of [V] text |
| **Reading playback time** | Yes: `onCurrentTime` (with duration) and `onStateChange`. Use only the documented `postMessage` channel. Do **not** reach into TikTok's page with injected JavaScript the way `YouTubeEmbedView.swift` reads `movie_player`: the TikTok iframe is cross-origin, and III.3(a) and (m) forbid altering or circumventing the service. | [V] |

---

## 2. Discovery: finding TikToks per language and topic without scraping

Scraping is out. The US terms say: do not "scrape, crawl, export or otherwise extract any data or
content in any form, for any purpose, from the Platform using any automated system or software …
except as approved in writing". The EEA terms say: do not "extract any data or content from the
Platform using any automated system or software that is not provided by TikTok or approved in
writing by TikTok". [V]

| Route | How it works | Legal status | Language and topic signal | Verdict |
|---|---|---|---|---|
| **Curator-pasted URLs** | The owner or a language reviewer pastes a TikTok URL into an admin form. The backend calls oEmbed once for metadata and stores the id. | Manual curation is not automated extraction, and oEmbed is an official endpoint. But commercial use of another user's content needs **that user's permission** (user terms). Without it, Okiri is exposed. | Whatever the curator tags | Usable **only for creators who said yes in writing** (a DM or email is enough to record). Fine for a hand-picked pilot of 20 to 50 videos. |
| **Creator opt-in (Login Kit plus Display API)** | A creator signs in with TikTok, grants `user.info.basic` and `video.list` ("Read your public videos on TikTok") and picks videos. Our server lists them (`/v2/video/list/`: "Default is 10. Maximum is 20" per page, newest first) and embeds the ones they choose. | The cleanest route: the creator authorises, and TikTok's docs describe exactly this use: "design features to allow users to select their TikTok videos to present on their profile". | The creator declares the language. We grade level and topic from the transcript. | **The recommended route.** |
| **Partnerships** | A direct deal with TikTok, or paid creator briefs (for example through TikTok's creator marketplace). | Whatever the contract says. The developer terms' "express written consent" route would cover a commercial feed explicitly. | Contractual | Worth one email to TikTok's developer partnerships team after launch. Do not plan on it. [I] |
| **Research API** | Search by keyword, region and hashtag; returns `voice_to_text`. | Not eligible: "independent of commercial interests … non-commercial basis". | n/a | **No.** |
| **Display API for other users' videos** | n/a | The API only acts with a user's own token: "The token that bears the authorization of the TikTok user". | n/a | Not possible. |
| **Search API** | None. No search scope exists among the documented scopes. | n/a | n/a | Not possible. |

Token handling for opt-in creators: the access token lasts "2 hours" and the refresh token
"180 days" [V]. The server refreshes on demand, re-lists videos about every 12 hours (TikTok's own
guide suggests 12-hourly background refresh) [V], and asks the creator to reconnect before day 180.
`cover_image_url` expires after 6 hours ("per trust and safety policy"), so refresh it with
`/v2/video/query/` or keep only our own placeholder [V]. When a creator disconnects, revoke the
token and delete their TikTok data. The developer terms require deletion of "TikTok Information …
in all forms" on termination, and the guidelines say "the user's data belongs to them" [V].

---

## 3. Transcripts: getting text for tap-to-learn

| Source | Available to Okiri? | Notes |
|---|---|---|
| TikTok auto-captions through an API | **No.** The Display API video object lists `id`, `create_time`, `cover_image_url`, `share_url`, `video_description`, `duration`, `height`, `width`, `title`, `embed_html`, `embed_link`, counts and `is_aigc`. There is no caption, subtitle, language or media-URL field. [V] | Only the Research API has `voice_to_text`: "Voice to text and subtitles (for videos that have voice to text features on, show the texts already generated)". Okiri is not eligible. [V] |
| TikTok's captions in the player | Display only (the `closed_caption` icon). No text events reach the host. [V] | A learner could switch them on, but they cannot drive tap-to-learn. |
| Our ASR on the embedded audio | **No.** There is no media URL from any API, and fetching the stream ourselves is extraction the terms forbid. Capturing WebKit audio on the device (for example by screen-recording the web view) would be circumvention under III.3(m). | [V] terms, [I] reading |
| **Creator-provided transcript** | **Yes.** The creator owns the content and can give us text: an SRT or VTT they already made (CapCut and most editing apps export one), or plain text that we align. | Best quality. The speech worker's forced alignment (`POST /v1/align`, `docs/speech-worker.md`) turns plain text into word timings. |
| **Creator-provided original file** | **Yes, under a licence the creator signs.** The creator uploads the MP4 (or audio) to Okiri. We run our ASR (commercial STT, or the MMS speech worker for Lingala and other low-resource languages) and keep only the text and timings, plus the file only if the licence allows. | Same pipeline as YouTube captions. A human check by the creator or a reviewer before publishing. |
| The video description (`video_description`, at most 150 characters) | Yes, from the Display API | Not a transcript. Useful as a topic hint only. |

**Realistic answer:** text comes from the creator, as captions or as a file we transcribe, never
from TikTok. Without creator text, a TikTok item could only be a "watch" card with no tap-to-learn,
which is not worth a card in Okiri's feed.

---

## 4. Instagram Reels, briefly

| Question | Answer | Evidence |
|---|---|---|
| oEmbed access | **No token and no App Review needed since 15 June 2026:** "Starting today, the Meta oEmbed APIs can be called without an access token." Token access through App Review "may offer higher rate limits". The documented token limit is "1,000 requests every hour". Reels are supported (`https://www.instagram.com/reel/{shortcode}/`). | [V] Meta blog, 15 June 2026; Instagram oEmbed doc |
| Allowed use | The endpoint is "**only** meant to be used for embedding Instagram content in websites and apps". Metadata may not be used for anything other than a front-end view, "including analytics". It does not work for private, inactive or age-restricted accounts, or for accounts that have disabled Embeds. | [V] |
| Rights | Meta's position: "While our terms allow us to grant a sub-license, we do not grant one for our embeds API." The embedding site needs the rights itself, which again means creator permission. | [V] Engadget, 5 June 2020 (old, but never withdrawn as far as I found [I]) |
| Reels in WKWebView | `embed.js` renders an Instagram **post card** (header, media, caption and a "View on Instagram" area), not a bare full-screen player. It has no documented JavaScript player API: no time events, no seek, no loop, no mute control. Synced transcripts and clip windows are therefore impossible. The card also does not fill a vertical feed card well. | [V] that the html loads `embed.js` and that `instgrm.Embeds.process()` is the only documented call; [I] on the rendering |
| Creator route | The **Instagram API with Instagram Login** serves "Instagram professionals" (business and creator accounts) with `instagram_business_basic`. For a creator's own media, `media_url` (the actual video file) is returned unless "the video contains copyrighted or licensed audio … even when the app user owns the media", or the reel owner turned downloads off. Meta says to "fall back to `permalink` or `thumbnail_url`". Okiri could then play the file in **AVPlayer** with full control and run ASR on it, subject to Meta's Platform Terms on storage and caching (not checked here) and Meta App Review for the permission. | [V] for fields and conditions; [I] for Platform Terms and review |
| Verdict | Embedding Reels is not worth building: there is no player API. If Instagram is ever used, it is through **creator-connected professional accounts and `media_url`**, which actually beats TikTok for Okiri because we get the file. | [I] |

---

## 5. Fit and recommendation

### 5.1 Verdict

- **Beta: no.** There are three blockers:
  - TikTok's app review requires that mobile apps "must already be published in the Apple App Store or Google Play Store", and "Apps that are still in development or testing will not be approved" [V]. Sandbox testing with test accounts is possible before that [I].
  - Without opt-in, the only feed we could build is a pasted-URL feed of other people's videos in a paid app, which hits the user terms' commercial-use clause and the "replicate TikTok" clause.
  - Text would have to come from creators anyway, so the creator programme has to exist first.
- **Later (after App Store launch): yes, as an "Okiri creators" programme,** if the beta shows that learners want more native short-form video than YouTube Shorts supplies in their language. This is likeliest for the African and smaller launch languages, where YouTube is thin and TikTok is where native speakers post (`docs/language-opportunity-research.md`, `docs/african-languages.md`).
- **Not at all:** a scraped or curator-only TikTok feed, and Instagram embeds.

### 5.2 The cleanest compliant version: "Okiri creators"

1. **Recruit** native-speaker creators per language: invite-only, 5 to 20 per language to start.
2. **Agreement** (one page, on Okiri's site; a lawyer drafts it). The creator grants Okiri a licence to display the chosen videos inside Okiri, a paid product, and to make and show transcripts, translations and exercises from them. They confirm they own the audio, which rules out licensed TikTok music. They can withdraw at any time, and withdrawing deletes everything within 30 days. This is the user's permission the TikTok user terms ask for.
3. **Connect TikTok** with Login Kit (`user.info.basic`, `video.list`; `user.info.profile` if we want the profile link). This proves account ownership and lets us list their public videos.
4. **Pick videos and give text.** In a small creator web page, the creator picks videos from their list, sets the language, and either uploads captions (SRT or VTT), pastes text, or uploads the original file for ASR. A reviewer or the creator checks the transcript.
5. **Okiri grades and tags** the video (difficulty from the transcript, as for YouTube clips) and puts it in the pool as a TikTok item.
6. **Play** with the TikTok Embed Player and Okiri's captions and tap-to-learn overlay. Show the creator credit ("@handle · TikTok") and an "Open in TikTok" link.
7. **Upkeep:**
   - Re-check each video about every 12 hours with `/v2/video/query/`. A video that has gone private or been deleted, or an `onPlayerError` 1001, removes the item.
   - Disconnecting revokes the token and deletes the data.
   - Watch the per-domain player limit.

**Consider the simpler variant first:** a creator who uploads an original file under the licence
does not need TikTok at all. Okiri could host the file and play it in AVPlayer, which gives speed
control, offline use, exact captions and no per-domain limit, and leaves TikTok only as an optional
"verify my account" and "watch on TikTok" link. Embedding still makes sense for creators who want
their plays to happen on TikTok (I believe embed plays count toward their TikTok views [I]) or who
will not hand over files. A creators programme can offer both.

### 5.3 Exact changes

**Device (iOS)**

| Change | Where | Notes |
|---|---|---|
| A player protocol (`FeedVideoPlayer`: `isReady`, `isPlaying`, `currentTime`, `duration`, `play`, `pause`, `seek`, `hold(within:)`, `tearDown`, `webView`, `supportsRate`) | new `Services/FeedVideoPlayer.swift` | `FeedPlayerCache` (`Views/FeedView.swift` ~L104–116) and `WatchPlayerView` (L75) are typed to `YouTubePlayerController` today. Make `YouTubePlayerController` conform to the protocol unchanged. |
| `TikTokPlayerController` plus `TikTokEmbedView` | new `Views/TikTokEmbedView.swift` (~250 lines, modelled on `YouTubeEmbedView.swift`) | WKWebView with `loadHTMLString(wrapper, baseURL: https://<okiri domain>)`. The wrapper holds one `<iframe src="https://www.tiktok.com/player/v1/{id}?controls=0&autoplay=0&loop=1&rel=0&music_info=0&description=0&closed_caption=0&native_context_menu=0" allow="autoplay; fullscreen; encrypted-media">`. A listener for `message` events, checking `e.origin === "https://www.tiktok.com"` and `e.data["x-tiktok-player"]`, forwards `onPlayerReady`, `onStateChange`, `onCurrentTime` and `onPlayerError` to `webkit.messageHandlers.bridge`. Commands use `iframe.contentWindow.postMessage({type, value, "x-tiktok-player": true}, "https://www.tiktok.com")`. A `WKNavigationDelegate` keeps the iframe in place and sends any top-level tiktok.com navigation to `UIApplication.open`, so the TikTok app or Safari opens instead of a page inside Okiri. |
| Platform and kind | `Models/FeedItem.swift`: `FeedPlatform` gains `.tiktok` (label "TikTok"). The item kind: a new `FeedKind` raw value (for example `creatorShort`), so that **old builds skip it**. Old builds would otherwise feed a TikTok id to the YouTube player, because unknown *kinds* are skipped but unknown platforms are not (`FeedWireV2.swift` contract rules). | New builds also send the kind in `FeedV2Request.kinds`, so the server only sends TikTok items to clients that can play them. This is a wire change, so bump `FeedContract.version` and the fixtures (`ios/tools/sync_feed_fixtures.py`). |
| Wire | `Models/FeedWireV2.swift` | `FeedV2Item.id` = `"tt:<postId>"`. `FeedV2Video` gains an optional `player` (`"youtube"` or `"tiktok"`) and `creatorHandle`. `FeedV2Source.platform` = `"tiktok"`, `url` = the share URL. |
| Feed card | `Views/FeedCards.swift` | Reuse the Short card. Show a creator credit and an "Open in TikTok" button, hide the speed control when `!supportsRate`, and keep caption overlays clear of the player's own marks. `FeedPlayerPolicy.canCreatePlayer` picks the controller by `player`. |
| Watch screen | `Views/WatchPlayerView.swift` | Take the protocol. Hide the rate picker for TikTok. The transcript sync (`updateActiveIndex(for: controller.currentTime)`) works unchanged. |
| Transcript | `Services/TranscriptService.swift` | TikTok items carry their transcript from the pool. Never call Supadata for a TikTok id. |
| Tests | `OkiriTests` | Bridge-message parsing, kind skipping on the old wire, and the player-choice policy. |

**Backend (Supabase)**

| Change | Notes |
|---|---|
| Migration `00xx_creators.sql` | Tables:<br>• `creators`: id, Okiri user, platform, TikTok `open_id`, handle, languages, agreement version and timestamp, status.<br>• `creator_tokens`: encrypted refresh token in Vault, expiry; service role only.<br>• `creator_videos`: platform, external id, creator, language, transcript (segments), transcript source (`creator_srt`, `creator_text`, `asr_reviewed`), estimated band, topic, status, `last_checked_at`.<br>RLS as for `videos`: clients read `ready` rows only. |
| Edge Function `tiktok-auth` | Exchanges the Login Kit code and PKCE verifier for tokens (`client_secret` is server-side only), stores `open_id` and the token. On disconnect: revoke and delete. |
| Edge Function `creator-videos` | Lists the creator's videos (`/v2/video/list/`) for the picker, saves their picks, and accepts SRT, VTT, text or a file. Sends files to ASR or alignment (the speech worker or commercial STT), then grades difficulty with the existing `_shared` difficulty code. |
| Scheduled `creator-refresh` | Every 12 h: refresh tokens as needed, re-query picked videos, and drop gone or private ones. Warn the creator before the 180-day refresh-token expiry. |
| `feed` function | Mixes `creator_videos` in as the new kind, only for requests that list the kind. Cap TikTok items per page (for example at most 1 in 6) to stay a learning feed, not a TikTok replica. |
| Creator web page | A small static page (on the marketing site) with Login Kit Web or a deep link into the app, the agreement, the picker and the upload. It is also the "official website" TikTok's review requires, and the place for the TikTok-facing terms and privacy policy. |
| Privacy | Add TikTok (Login Kit) to the privacy policy and the iOS privacy manifest. |

### 5.4 Effort and order

| Step | Effort [I] |
|---|---|
| Spike (do first; 1 day): a throwaway WKWebView page playing one TikTok post. Checks: autoplay with sound after `play`, loop, `onCurrentTime` frequency and accuracy, `seekTo` accuracy, what `controls=0` still shows (logo? link?), tap behaviour (does it jump to the TikTok app?), memory with 3 live players, and behaviour in the EU and US storefronts. | 1 day |
| Device: player protocol refactor, TikTok controller and view, card, watch screen, tests | 5–7 days |
| Backend: migration, `tiktok-auth`, `creator-videos`, `creator-refresh`, feed mixing, tests | 6–8 days |
| Creator page, agreement flow, transcript review tooling | 4–5 days |
| Legal: creator licence, privacy policy updates, an optional email to TikTok asking for written OK of the use case | outside engineering; 1–2 weeks elapsed |
| TikTok app registration and review (needs the live App Store app, website, ToS and privacy policy, and a demo video of the full flow) | days to weeks elapsed [I] |
| **Total** | **about 3–4 weeks of engineering, after App Store launch** |

Before committing, test demand without any TikTok integration. Ask 5 native creators in one
language to send original files under the licence, host them as Okiri items, and measure
completion and tap-to-learn against YouTube Shorts. If they do well, build the TikTok connection
for creators who prefer it.

---

## Sources (all read 8 December 2026)

| Source | What it supported |
|---|---|
| [TikTok Embed Player](https://developers.tiktok.com/doc/embed-player) | URL forms, parameters, postMessage API, usage limits, last updated 7 Dec 2026 |
| [TikTok Embed Videos (oEmbed)](https://developers.tiktok.com/doc/embed-videos) | oEmbed endpoint; "Embed Videos will be deprecated soon"; recommends the Embed Player |
| [TikTok Developer Terms of Service](https://www.tiktok.com/legal/page/global/tik-tok-developer-terms-of-service/en) (last modified 26 Dec 2025) | II.1 licence; III.3(a), (c), (m), (n), (o), (p), (t); III.4 audits; VI deletion on termination |
| [TikTok Terms of Service (US)](https://www.tiktok.com/legal/page/us/terms-of-service/en) (last updated 15 July 2026) | The embeddable player is part of the Platform; the scraping ban; the commercial use of others' content needs their permission |
| [TikTok Terms of Service (EEA)](https://www.tiktok.com/legal/page/eea/terms-of-service/en) (last updated July 2026) | The extraction ban |
| [TikTok Display API overview](https://developers.tiktok.com/doc/display-api-overview) | Purpose, scopes, use cases |
| [TikTok Display API get started](https://developers.tiktok.com/doc/display-api-get-started) | `embed_link` in a webview; 12-hourly refresh; cover expiry |
| [TikTok Video object](https://developers.tiktok.com/doc/tiktok-api-v2-video-object) | Field list: no captions, language or media URL |
| [TikTok List Videos](https://developers.tiktok.com/doc/tiktok-api-v2-video-list) | Page size of at most 20, sort order, `video.list` scope |
| [TikTok scopes](https://developers.tiktok.com/doc/tiktok-api-scopes) | Scope definitions; no search scope |
| [TikTok Login Kit for iOS](https://developers.tiktok.com/doc/login-kit-ios-quickstart) | `TikTokOpenAuthSDK`, universal-link redirect, server-side code exchange |
| [TikTok token management](https://developers.tiktok.com/doc/oauth-user-access-token-management) | Access token 2 h, refresh token 180 days |
| [TikTok app review guidelines](https://developers.tiktok.com/doc/app-review-guidelines) | The app must be live in the App Store; no apps in development; demo video, website, ToS and privacy policy |
| [TikTok developer guidelines](https://developers.tiktok.com/doc/our-guidelines-developer-guidelines) | Watermarks, user data, no implied affiliation, "significant additional value" |
| [TikTok Content Posting API](https://developers.tiktok.com/doc/content-posting-api-get-started) | Unaudited clients post private only |
| [TikTok Research API](https://developers.tiktok.com/products/research-api/) | Non-commercial eligibility |
| [TikTok Research API: query videos](https://developers.tiktok.com/doc/research-api-specs-query-videos) | The `voice_to_text` field |
| [Instagram oEmbed](https://developers.facebook.com/docs/instagram-platform/oembed) | Reel support, limitations, `embed.js`, rate limit |
| [Meta oEmbed Read feature](https://developers.facebook.com/docs/features-reference/meta-oembed-read) | Front-end views; App Review (before June 2026) |
| [Meta blog: tokenless oEmbed, 15 June 2026](https://developers.facebook.com/blog/post/2026/06/15/tokenless-access-to-meta-oembed-apis/) | No token or App Review needed for public embeds |
| [Instagram API with Instagram Login](https://developers.facebook.com/docs/instagram-platform/instagram-api-with-instagram-login/) | Professional accounts only; `instagram_business_basic` |
| [Instagram Media reference](https://developers.facebook.com/docs/instagram-platform/reference/instagram-media) | `media_url`, omitted for licensed audio or when downloads are off |
| [Engadget, 5 June 2020](https://www.engadget.com/instagram-embed-feature-statement-202123688.html) | Meta: no sublicence for the embeds API |
