# Social-media data APIs for an internal prototype (research, 10 Dec 2026)

Owner question: if we ignore App Store and legal readiness for a prototype, how much do the third-party social APIs (Agent API Gate, twitterapi.io and similar) change Okiri?

## What each service returns (from the vendors' own docs; "?" = not confirmed)
| Service | Platforms | Direct video file (MP4) | Transcripts | Trending / search | Price |
|---|---|---|---|---|---|
| Agent API Gate (agentapigate.ai) | 24 groups, 633 endpoints: X, TikTok, YouTube, Instagram, Threads, Facebook, Reddit, Bluesky… | TikTok ?; Instagram reels "video URLs"; Facebook "stream resolutions"; YouTube no | YouTube only (text plus timed segments) | TikTok trending by country; YouTube trending by country; X trends; keyword search on most; no language filter | $1 per 1k (TikTok, YouTube), $2 per 1k (X, Instagram), $3 per 1k (search, stories) |
| twitterapi.io | X only | ? | — | X search, trends | $0.15 per 1k posts |
| LurkAPI | 16 incl. TikTok, Instagram, X, Threads, Bluesky | **TikTok yes** (`playUrl` about 2 days; `cdnUrl` a few hours), photo-post images | TikTok: WEBVTT timed; TikTok's own captions, creator captions or AI fallback ≤2 min | TikTok keyword and hashtag search | about $0.59–0.93 per 1k |
| Scrape Creators | 38+ | **TikTok yes** (`play_addr`, no-watermark address when available); optional permanent copy +10 credits | TikTok, Instagram, YouTube, X…; timed; native or AI | TikTok trending feed, search; Instagram trending reels | $0.99–1.88 per 1k |
| SocialKit | YouTube, TikTok, Instagram, Facebook, X, LinkedIn | **TikTok yes** (pre-signed 1 h, 240p–1080p) | TikTok, Instagram (timestamped) | search, hashtags | $1.40–2.42 per 1k |
| Supadata (what we use) | YouTube, TikTok, Instagram, Facebook, X, files | no | yes, timed; native 1 credit, AI 2 credits per minute | — | about $0.0009–0.0016 per transcript on Mega–Supa |
| Official X API | X | ? (check the `variants` field) | — | search, trends | $5 per 1k posts |
| Official TikTok / Instagram | Embed players only for third-party public content; TikTok Research API is academic only | Instagram `media_url` is omitted for copyrighted audio and download-off reels | — | Instagram: 30 hashtags per 7 days | — |

## Answers
- **Transcripts cheaper than Supadata?** No. Agent API Gate's YouTube transcript is $0.001 per call, about the same as Supadata, and covers YouTube only. Supadata already covers TikTok, Instagram and X too. Keep Supadata.
- **The real change: direct video files (TikTok first).** Today YouTube plays inside YouTube's player, with nothing drawn over it in store mode. With an MP4, Okiri owns playback:
  - our own tap-to-gloss captions over the video;
  - slow down, loop a line, cut clips;
  - word timing and the full learning layer, on real native short-form video.
- **Supply:** TikTok has native-speaker short video in essentially every one of our 44 languages, which helps thin languages most.
  - TikTok trending by country works as a language proxy (FR, BR, JP, KE…).
  - Keyword search with target-language words.
  - Comments give real native text, the "exchange" idea.
- **Practical catches, even for a prototype:**
  - Video links expire (1 hour to 2 days): fetch a fresh link when the card is shown. Permanent copies mean re-hosting, a bigger step.
  - Some links are US-only. Watermarks are sometimes present.
  - Vendors break when platforms change; twitterapi.io had a breaking change in Nov 2026.
  - Heavy screening is needed: minors, adult content, spam.
- **Cost for a prototype:** for example, 20 languages × 50 videos a day = 1,000 video lookups + 1,000 transcripts, about $2 a day.

## Where it can live
Only as an internal prototype ("Okiri Lab"): a debug/internal-TestFlight flag, never in the App Store build, never in Kids. If learners love it, that becomes the case for licensing or a creator opt-in programme.
