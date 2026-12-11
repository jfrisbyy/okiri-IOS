# Okiri (18+): the v1 App Store submission sheet

Written 9 Dec 2026 by the store session of the 24-hour push (`docs/plan-24h.md` Revision 1, row 9). This is what
goes into App Store Connect for the first public Okiri build. It overrides `docs/app-store-submission-kit.md` where
they differ (the kit keeps the research and reasoning). Okiri Kids gets its own sheet from the Kids session.

**Launch facts this sheet assumes** (change the sheet if one changes):
- **Age: 18+** (owner rule). Under-18s use Okiri Kids.
- **All-open:** no StoreKit products, no paywall, no trial (`Tuning.paywallAllOpen = true`). Nothing below mentions a
  price, trial or subscription.
- **Languages in the listing:** only those whose readiness flag is on. Today that is **French**. Add a language to
  the subtitle, keywords and description only after the languages sessions pass it through the readiness gate.
- **iPhone only** is recommended (plan decision D6, unanswered). While `TARGETED_DEVICE_FAMILY = "1,2"`, iPad
  13-inch screenshots are required too.
- **Store mode** stays off live (owner decision, 9 Dec). See the risk note in §5.3.

## 1. App information

| Field | Value |
|---|---|
| Name (≤30) | `Okiri: Language Learning Feed` (29) |
| Subtitle (≤30) | `Learn French from real videos` (29). When a second language passes the gate: `Learn languages from real videos` is 32, too long; use `Real videos. Real language.` (27) |
| Primary category | Education |
| Secondary category | Reference |
| Content rights | "Yes, it contains, shows or accesses third-party content, and I have the rights to use it": YouTube via the official embedded player under the YouTube API Services Terms; news headlines link to the publisher; books and rhymes are public domain or openly licensed with rights rows |
| Age rating | **18+** (questionnaire in §3) |
| Privacy Policy URL | `https://okiri.app/privacy` (must return 200 before submission; today 404 until `web/company.json` is filled) |
| Support URL | `https://okiri.app/support` |
| Marketing URL | `https://okiri.app` |
| Copyright | `2026 {{LEGAL_NAME}}` |
| Bundle ID | Owner: the final ID, before the first upload (today Rork's `app.rork.apgxcsnbqfp5hbx27xamf`; it cannot change later) |
| SKU | `okiri-ios-1` |
| Price | Free. No in-app purchases in v1 |

Only the **English (U.S.)** localisation ships in v1 (add English (U.K.) as a copy). The other localisations in the
kit §2.2 need an AI language check per the no-invented-text rule and name languages that are not ready yet.

## 2. Version text (English, U.S.)

**Keywords (≤100, no word already in the name or subtitle, no "free", no competitor names):**
`france,vocabulary,speak,pronunciation,tutor,ai,news,songs,listening,grammar,review,practice,words` (98)

**Promotional text (≤170, editable without review):**
> Learn French from real videos, news and songs. Tap any word to learn it, then practise speaking with Kiri, your AI tutor. No ads, no tracking. (142)

**Description (no prices, trials or subscriptions; verify each claim against the review build):**
> Okiri is a feed of real videos, news and songs in the language you're learning, at your level.
>
> Scroll like you would anywhere else. When a word catches your eye, tap it to see what it means and keep it for review. Okiri learns what you know and what you like, and mixes in short lessons, word reviews and speaking practice as you go.
>
> • A feed made for learners: real videos, news and stories, picked for your level and your interests.
> • Tap any word: meaning, pronunciation and examples, without leaving what you're watching or reading.
> • Kiri, your AI tutor: text or talk, practise real situations, and get gentle corrections.
> • Speaking practice: say it out loud and get feedback on your pronunciation.
> • Reviews that come back at the right time, so new words stick.
> • Follow the creators, channels and topics you like.
>
> Okiri starts with French, with more languages on the way.
>
> No ads. No tracking. Delete your account and data any time from Profile.
>
> Okiri is for adults 18 and over.
>
> Videos play in YouTube's embedded player under the YouTube Terms of Service. Okiri's AI features use third-party AI services; the app asks before sending anything to them.
>
> Terms: https://okiri.app/terms · Privacy: https://okiri.app/privacy

Before pasting, check against the review build: "say it out loud and get feedback" (Speak), "follow … topics"
(hashtag/topic follows are a separate package; drop "and topics" if it hasn't landed), and "the app asks before
sending anything" (the AI consent sheet). Remove any line whose feature is off in the review build.

**What's New:** `First release.`

## 3. Age rating questionnaire (Apple's 2025 system: 4+, 9+, 13+, 16+, 18+)

Answer the content questions truthfully (kit §3.2: infrequent profanity, alcohol/drug references, medical, mature
themes, realistic violence, weapons; no sexual content, gambling, dating or romantic companion), then:

| Question | Answer |
|---|---|
| Parental controls | No |
| Age assurance | No in v1 (the in-app 18+ statement is a statement, not assurance). Yes once a Declared Age Range check ships |
| Unrestricted web access | No (kit §3.3; the condition there still holds) |
| User-generated content | No |
| Messaging and chat (user to user) | No |
| AI chatbot / generated content (if asked) | Yes: Kiri, with "Report this reply" |
| Advertising | No |
| Made for Kids | No |
| **Override to a higher rating** | **18+** |

**In the app:** every way into an account says "Okiri is for adults 18 and over. By continuing you confirm you're 18
or older and agree to Okiri's Terms and Privacy Policy." (`LegalLinks.ageStatement` and `agreementMarkdown`, on the
language-pick first screen, the sign-in screen and the account ask). Terms and the privacy policy say 18+.

## 4. App Privacy (the label)

Use `docs/launch-kit/app-privacy-labels.md` as revised 9 Dec. Tracking: none. Re-check it against the review build
the day of submission.

## 5. App Review Information

### 5.1 Sign-in information

"Sign-in required": **No.** The app opens straight into the feed with no account. Reviewers who want the signed-in
features use their own Apple ID with Sign in with Apple. There is no email or password login, so there is no demo
username or password to enter. (If the owner chooses a hidden review login instead, plan decision D7, this changes.)

### 5.2 Notes (paste; under 4,000 characters)

> **What Okiri is:** a feed of real videos, news and stories in the language you're learning (French in this version), with tap-to-learn, speaking practice and an AI tutor. Okiri is for adults 18 and over; the first screen says so.
>
> **No account needed to start.** On first launch choose "English", then "French". The app opens on the For you feed as a guest.
>
> **Sign in (needed for the AI features):** tap the account button at the top left → "Settings" → "Create an account or sign in", then "Continue with Apple" with any Apple ID (or Google). There is no email or password login, so there is no demo account. The app also offers an account after about a minute of scrolling ("Create an account to save your progress"; "Not now" dismisses it). Everything is free in this version: there are no in-app purchases. As a guest, Talk, speaking feedback, new guides and word lookups show "Sign in to …" with a "Sign in" button; on video screens this is one line of text with no button, and nothing is ever shown over a video; sign in under Settings.
>
> **Where to find things:**
> - Feed: swipe up. Tap a word in the subtitles of a video, or in an article, to see its meaning, hear it and save it.
> - Learn: the account button at the top left → "Learn" → "Practice": Speak, Talk, Read, Review, Listen, Watch. "Talk" and "Speak" are also rows of that menu.
> - Talk (AI conversation): account button → Talk → choose a scenario. Before anything is sent to an AI service, the app asks once: "Kiri and speaking use AI services" → "Allow and continue" or "Not now".
> - Speaking feedback: account button → Speak, or the "Say it" button on a video line. The microphone is used only while you hold or tap to speak.
> - Report an AI reply: long-press a tutor message → "Report this reply".
> - Privacy and legal (AI permission switch, Privacy Policy, Terms, YouTube Terms, Google Privacy Policy, support): account button → Settings → "Privacy and legal".
> - Account deletion: account button → Settings → Account → "Delete account" (signed in) or "Delete my data" (guest). It deletes the account and its data on our server.
>
> **YouTube:** videos play in YouTube's embedded IFrame player under the YouTube API Services Terms; nothing is downloaded. Links to YouTube and publishers open outside the app.
>
> **AI:** the tutor and speaking feedback use third-party AI services (OpenRouter for text, ElevenLabs for voice), only after the permission above, and only for signed-in users. Rules: no sexual or romantic content, self-harm messages get support resources, harmful requests are refused.
>
> **Privacy:** no ads, no tracking, no third-party analytics. Contact details are in the contact fields.

### 5.3 Before pressing Submit

- **Phase B, guest surfaces (done on `claude/p24-store`, 9 Dec):** a guest who opens Talk, Speak, a guide, a word
  lookup or caption translation now gets a sign-in call to action (`FeatureGate.guestAccess`, `GuestSignInCard`)
  instead of "… isn't available in this build". Scene and Say-it cards are composed for guests again (owner,
  11 December: a guest sees every card kind); a Talk call's "Pick up", a Text scene's reply, a speaking prompt's
  "Start speaking" and the Say-it mic show the same sign-in call to action when a guest taps them, and nothing
  that needs an account is started (`GuestCardGate`). Re-read §5.2 against the
  submitted build, and check on a device that the "Sign in" button opens the account sheet from Talk and Speak,
  and from those four cards in For you.

- The AI features the notes mention must work: the OpenRouter balance funded and the keys rotated (plan §3
  blocker 1), ElevenLabs reachable, and no kill switch or budget cap that would turn them off during review.
- **Store mode risk.** Live `remote_config.store_mode` is false by owner decision, and review builds run in the
  sandbox, where the app follows the server flag (`RemoteConfig.swift`, `RemoteConfigLaunch.swift`). App Review will
  therefore see the full tap-to-learn YouTube experience with Okiri captions, not YouTube's own. The owner turns
  store mode on from Okiri HQ if they want the reviewed behaviour to match the YouTube quota application.
- Contact details: the owner's name, phone and email go in the contact fields, never in the repo.

## 6. Screenshots

- **Required:** 6.9-inch iPhone (1320 × 2868 or 1290 × 2796), 3 to 10 per localisation. 13-inch iPad only if iPad
  stays enabled.
- **Pipeline:** `.github/workflows/ios-screenshots.yml` runs `OkiriUITests/AppStoreScreenshotTests` on a 6.9-inch
  simulator in light and dark and uploads the PNGs as a workflow artifact. How to run it and fetch the files:
  `ios/tools/screenshots/README.md`.
- **Content shown** must be real and current: bundled fixtures or the live French feed, nothing invented. No
  "beta" or testing copy may appear (removed from Profile on 9 Dec).
- Captions and device frames are a later step (owner approves the look).

## 7. Release build checks

- `python3 ios/tools/ipa_secret_scan.py <Okiri.ipa>` passes: no paid-provider keys in the binary. Rork compiles every
  `EXPO_PUBLIC_*` value into `Config.allValues`, so the owner unsets every key in the Rork env except the Supabase URL
  and anon key before the release build.
- `python3 ios/tools/privacy_manifest_lint.py` passes (it also runs with the Linux harness).
- Version `1.0.0`, build number higher than any TestFlight build.
- Export compliance: `ITSAppUsesNonExemptEncryption = NO` is set (standard HTTPS only).
