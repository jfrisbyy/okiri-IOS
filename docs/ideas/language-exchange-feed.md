# Idea: the language-exchange feed ("tweet exchange")

Owner idea, 10 Dec 2026. Status: **post-launch, once there are enough users on both sides of a language pair.** Not in the launch scope.

## The idea
Learners opt in to share their own short posts. Each side then sees the other's real posts in their feed, at their level, with tap-to-translate:
- English speakers learning French see real French posts from French speakers learning English;
- those French speakers see the English speakers' posts.

It is real, casual, native text from real people, and both sides benefit (the tandem principle).

## Why it is strong
- **Authentic input:** everyday written language (slang, abbreviations, current topics), exactly what textbooks miss.
- **It is two-sided by design:** the pair (English speakers learning French, French speakers learning English) is lopsided in our favour, because far more people learn English than French. That makes the French side easier to fill.
- **It becomes Okiri's social layer:** replies, corrections from native speakers, follows, and a reason to come back daily.

## How to build it (revised after owner discussion, 10 Dec)
**Owner decision: no native "Okiri posts".** Okiri is not a social network and does not compete with Facebook; people already post elsewhere. The feed pulls from social media they already use.

**Rejected: fake accounts posing as real users to seed activity.** It is deceptive: the FTC's 2024 rule covers fake social-media indicators, Apple rejects misleading content, and it is a trust risk for a learning app. The allowed alternative is **clearly labelled Okiri-written posts** (e.g. a "Café Okiri" account marked as written by Okiri, passing the two language reviews), used only where a language is thin.

1. **Bluesky public discovery: day one, no account linking.**
   - Bluesky's open protocol exposes all public posts, each tagged with its language. A small server job (a cron function using the search API, or a Jetstream worker) pulls public posts per language and topic.
   - Each post is screened (Bluesky's moderation labels plus ours) and levelled with our lexicons.
   - It is shown as a new **post card**:
     - the author's handle and avatar;
     - tap-to-translate;
     - a link to the original;
     - a "Follow on Bluesky" button.
   - Deletions on Bluesky remove the post from Okiri.
   - This solves cold start with real native speakers.
2. **Bluesky account linking: the two-way exchange.** Learners link their account (AT Protocol OAuth) and opt in.
   - Their own posts feed the opposite side: English speakers' posts go to French speakers learning English, and the other way round.
   - The native-language accounts they follow can surface in their Okiri feed.
3. **Mastodon:** open in the same way (ActivityPub). Strong French communities. The second source.
4. **Threads:** a user can authorise sharing their own posts, but there is no public firehose. Linked exchange only; re-check the API's current scope first.
5. **Not workable or not worth it now:**
   - Facebook and Instagram: no access to others' public posts.
   - X: paid tiers and strict terms.
   - Reddit: paid and restrictive.

**Before building:**
- Read Bluesky's current developer guidelines on displaying public posts: attribution, deletion and label handling, rate limits.
- Expect thin coverage for some languages; the readiness gate turns a language's post cards on only when supply is enough.

## Requirements (whatever the source)
- **Opt-in, per account, revocable.** Turning it off or deleting a post removes it everywhere at once.
- **18+ only.** Never in Okiri Kids. Classroom spaces only with separate school rules.
- **App Store UGC rules:** filtering of objectionable content, report, block, and a published contact. The submission kit currently says "UGC: No" and would need updating.
- **Moderation before display:** automatic screening, plus a held queue for flagged posts.
- **Privacy:** share the display name and the post, never other account data. Covered in the privacy policy before launch.
- **Cold start:**
  - seed each pair with Okiri team and creator posts;
  - turn a pair on only when both sides have enough active posters;
  - show "coming soon" with a waitlist count until then.

## Rough size (AI-agent hours, for the roadmap; revised)
- Bluesky public discovery, including the post card, screening, levelling and deletion sync: ~40–60 h.
- Bluesky account linking and exchange matching: ~30–45 h.
- Mastodon source: ~20–30 h.
- Threads linked exchange: ~15–25 h.
- Labelled "Café Okiri" posts, using the existing content pipeline: ~10–15 h per batch of languages.

## Reality check on Bluesky (10 Dec 2026)
- **Size:** about 46 M registered accounts, but about 10.7 M monthly and about 3 M daily active (mid-2026). Monthly use is down about 52% from the late-2024 peak. Small next to X and Threads. Sources: TechCrunch, 11 Aug 2026; Daring Fireball, 21 Aug 2026.
- **Languages:** mostly English, plus a large Japanese community. German and French are much smaller; Portuguese and Spanish are minor. No dated authoritative breakdown exists. Most of our 44 languages will have almost no posts.
- **Permissions:** public posts are openly readable with no key or fee, but public is not a grant of rights.
  - Apps must follow Bluesky's developer guidelines and ToS; access can be suspended for violations.
  - Plan for: attribution and a link back, deletion sync, honouring moderation labels, and no AI training on posts.
  - The full guidelines have not been read yet; that is required before building.
- **Revised conclusion:**
  - Bluesky is a useful secondary card source for a few languages (fr, de, ja and some others), not a foundation for the 44-language exchange.
  - Investigate instead: **comments on the YouTube clips we already show.** They are real casual native text in every language, tied to the clip; but they are constrained by the YouTube API quota and terms (already our tightest limit) and need a terms check.

## X / Twitter via twitterapi.io? (10 Dec 2026)
- twitterapi.io is an unofficial third-party service, not affiliated with X. Its own terms put responsibility for complying with X's terms on the customer. X's terms prohibit scraping without consent.
- **App Store risk:** App Review Guideline 5.2.2 requires that an app displaying content from a third-party service is specifically permitted to do so under that service's terms. An unofficial scraper does not give that permission, so this risks rejection or removal of the main app.
- **Use instead:** the official X API, which has been pay-per-use since early 2026: prepaid credits, no subscription and no minimum. It was $200/month as the entry plan before.
  - Rates are per post read; confirm them in the Developer Console before estimating cost.
  - Fetch and cache server-side: a few hundred to a few thousand posts per day across languages.
  - Show posts per X's display rules, with an official embed or author and link back.
- **Same requirements as Bluesky:** 18+ only, never Kids, screening, moderation and a report button.
- **Timing:** owner decision (10 Dec): **launch with it**, via the official X API, behind a remote switch. Brief: docs/briefs/x-posts.md.

## Official X API vs twitterapi.io: comparison (10 Dec 2026)

| | Official X API (pay-per-use) | twitterapi.io |
|---|---|---|
| Posts and search | Recent (7 days) and full archive; `lang:` operator; `min_likes:`, `has:media` | Advanced search, bulk search; language filter not confirmed |
| Profiles | Yes | Yes, plus "about" data (country, username history) |
| Replies / comments | Yes, via `conversation_id:` search (billed per post) | Yes, replies endpoint sortable by likes |
| Quotes, reposters, timelines, lists, communities | Yes | Yes |
| Trends by location (WOEID) | Yes, $0.010 per request | Yes, about $0.00015 per request |
| Playable video URLs | Not confirmed from the docs read (preview image, duration and views are); check the `variants` media field | Not confirmed |
| Price per 1,000 posts | **$5.00** ($0.005 per post) | **$0.15** |
| Price per 1,000 profiles | $10.00 | $0.18 |
| Limits | 3 M post reads per month; search 450 requests per 15 min × 100 results | 20 requests per second after the first top-up; no monthly cap found |
| Deduplication | The same post on the same UTC day is billed once | — |
| Source of data | X itself; permission under X's Developer Agreement | Undisclosed; not affiliated with X; the customer is responsible for X's terms |
| App Store 5.2.2 (permitted to display) | Yes, within X's terms | No permission from X |

- **Example volumes:**
  - 100 posts per language per day × 44 languages is about 132 k posts per month: about **$660** official vs about **$20** twitterapi.io.
  - 500 per language per day is about 660 k per month: about **$3,300** vs about **$99**.
  - Deletion rechecks and replies add reads on top.
- **Not yet read:** X's Developer Agreement and display requirements; the fetch was refused, so someone must read them in a browser.
