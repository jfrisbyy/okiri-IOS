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

## How to build it (recommendation)
1. **Native Okiri posts first.** Users write short posts in their own language inside Okiri.
   - No third-party API, no fees, no terms risk.
   - Full moderation control; we own the data.
   - Posts get a CEFR level from our lexicon coverage, so each learner sees posts at their level.
2. **Bluesky import as an optional add-on.** The AT Protocol is open and free: with the user's consent, we can pull their own public posts and show them.
3. **Threads:** Meta's API lets a user authorise reading their own posts. Check the current terms.
4. **X (Twitter) last, and only if the economics work.**
   - Reading a user's posts needs a paid X API tier. Prices have changed many times and have been high; check the current pricing before deciding.
   - The developer terms add obligations: delete content in Okiri when it is deleted on X, follow the display requirements, and no use of X content to train AI models.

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

## Rough size (AI-agent hours, for the roadmap)
- Native posts with moderation, levelling and exchange matching: ~60–90 h.
- Bluesky import: ~15–25 h.
- Threads: ~15–25 h.
- X: ~25–40 h, plus the API cost.
