# Okiri (18+): the v1 App Store submission sheet

**Internal draft revised 13 December 2026.** Verify these App Store Connect answers on the signed French release candidate. This sheet supersedes conflicting answers in `docs/app-store-submission-kit.md`.

**Launch facts this sheet assumes** (change the sheet if one changes):
- **Age: 18+** (owner rule). Under-18s use Okiri Kids.
- **All-open:** no StoreKit products, no paywall, no trial (`Tuning.paywallAllOpen = true`). Nothing below mentions a
  price, trial or subscription.
- **Languages in the listing:** only those whose readiness flag is on. Today that is **French**. Add a language to
  the subtitle, keywords and description only after the languages sessions pass it through the readiness gate.
- **iPhone only** is recommended (plan decision D6, unanswered). While `TARGETED_DEVICE_FAMILY = "1,2"`, iPad
  13-inch screenshots are required too.
- **YouTube playback.** The owner confirmed existing permission for the integrated player and timed captions. Use the same experience for public release, quota evidence and App Review. See §5.3 for scope and build checks.

## 1. App information

| Field | Value |
|---|---|
| Name (≤30) | `Okiri: Language Learning Feed` (29) |
| Subtitle (≤30) | `Learn French from real videos` (29). When a second language passes the gate: `Learn languages from real videos` is 32, too long; use `Real videos. Real language.` (27) |
| Primary category | Education |
| Secondary category | Reference |
| Content rights | Declare the third-party content. Before affirming rights, match the owner’s permission and per-source evidence to each enabled use, including caption handling, derived exercises, articles, images and screenshots. See §5.3. |
| Age rating | **18+** (questionnaire in §3) |
| Privacy Policy URL | `https://okiri.app/privacy` (verify a successful HTTPS response and the final content before submission) |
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
`france,vocabulary,speak,pronunciation,tutor,ai,news,listening,grammar,review,practice,words`

**Promotional text (≤170, editable without review):**
> Learn French with short videos and news. Save words from articles, review them and practise speaking with Kiri, your AI tutor. For adults 18 and over.

**Description (no prices, trials or subscriptions; verify each claim against the review build):**
> Okiri brings French videos, news and short lessons together in one feed.
>
> Scroll like you would anywhere else. When a word catches your eye in an article, look it up and keep it for review. Okiri learns what you know and what you like, and mixes in short lessons, word reviews and speaking practice as you go.
>
> • A feed made for learners: real videos, news and stories, picked for your level and your interests.
> • Look up words while reading and save them for review.
> • Kiri, your AI tutor: text or talk, practise real situations, and get gentle corrections.
> • Speaking practice: say it out loud and get feedback on your pronunciation.
> • Reviews that come back at the right time, so new words stick.
> • Follow the creators, channels and topics you like.
>
> Okiri starts with French, with more languages on the way.
>
> Delete your account and data any time from Profile.
>
> Okiri is for adults 18 and over.
>
> Videos play in YouTube’s embedded player. Look for Okiri’s tappable captions on videos that have them. Kiri and speaking use AI services with your permission. Web results have a separate permission in Search.
>
> Terms: https://okiri.app/terms · Privacy: https://okiri.app/privacy

Before pasting, verify timed caption taps, "say it out loud and get feedback" (Speak), "follow … topics"
(hashtag/topic follows are a separate package; drop "and topics" if it hasn't landed), and both permission flows. Remove any line whose feature is off in the review build.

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
| Advertising | Verify the installed app and embedded player against the current question. Include any relevant third-party advertising. |
| Made for Kids | No |
| **Override to a higher rating** | **18+** |

**In the app:** every way into an account says "Okiri is for adults 18 and over. By continuing you confirm you're 18
or older and agree to Okiri's Terms and Privacy Policy." (`LegalLinks.ageStatement` and `agreementMarkdown`, on the
language-pick first screen, the sign-in screen and the account ask). Terms and the privacy policy say 18+.

## 4. App Privacy (the label)

Check the [privacy labels](app-privacy-labels.md) against the review build and its active providers, including the embedded player, on submission day.

## 5. App Review Information

### 5.1 Sign-in information

"Sign-in required": **No.** Choose the home and learning languages to enter the feed as a guest. Reviewers who want the signed-in
features use their own Apple ID with Sign in with Apple. There is no email or password login, so there is no demo
username or password to enter.

### 5.2 Notes (paste; under 4,000 characters)

> **Okiri** helps adults aged 18 and over learn French with videos, news, stories, speaking practice and an AI tutor.
>
> **Guest access.** On first launch choose English, then French. You can skip the level check and enter the For you feed. There are no purchases. Dismiss a later account prompt with “Not now” to keep browsing.
>
> **Sign in** for online AI practice. Tap the account button at the top left, then Settings → Account → Create an account or sign in → Continue with Apple. Use your Apple ID. There is no demo username or password.
>
> - Swipe up in the feed. Try a word in an available timed caption or an article. Follow any sign-in prompt to use account features.
> - Open the account menu and choose Learn for practice, or go straight to Talk or Speak.
> - In Talk, choose a scenario. At “Allow online AI for practice?” choose “Allow AI processing” and retry the action. Choose “Not now” to keep browsing without online practice. You can withdraw permission in Settings → Privacy and legal.
> - In Speak, tap to start the microphone. Saving a journal recording on your device is optional and starts off each time.
> - Web results start off in Search. Choose “Allow until Search closes” to enable them. You can switch them off again inside Search.
> - To prepare a report, open Settings → Help and feedback and review the draft before sharing. To report a tutor message, long-press it and choose “Report this reply”.
> - Settings → Privacy and legal includes the privacy policy, terms, YouTube Terms and Google Privacy Policy.
> - In Settings → Account choose “Delete account” when signed in or “Delete my data” as a guest.
>
> **YouTube playback** uses YouTube’s embedded IFrame player. In the feed, Okiri handles gestures and displays its own controls and timed captions over video. The app requests the player with native controls and default captions off. Okiri may retrieve existing caption text through Supadata and cache timed lines for shared use. Some videos have no captions. In video details, “Open original” opens the source when a link is available.
>
> **Online practice.** With permission, OpenRouter sends messages, answers, selections and learning context to OpenAI for replies, safety checks and translation. For speaking hints and recaps it sends transcripts or journal text, language and level to Google Gemini. ElevenLabs transcribes French recordings and reads text aloud. This permission does not enable speech training or web search.
>
> **Optional web results** send the submitted query, language and level to Perplexity through OpenRouter. Okiri caches queries and results for 72 hours.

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
- **Keep the integrated YouTube experience.** Use `store_mode=false`, `captions_overlay=true` and `player_identity=honest` for review and release. Check the resolved settings on clean install, upgrade and stale configuration. Test gesture handling, available and missing captions, source links, branding, guest and signed-in access, watch controls and each fallback provider. Keep reverse videos out of release pending G09. Release builds suppress reverse videos even if a cached reply enables them. Use a Debug build for that rehearsal.
- **Document the permission.** The owner confirmed prior permission. This review did not receive the grant or its detailed scope. Compare the [quota evidence checklist](../youtube-quota-application.md) with the actual permissions for overlays, caption access, retention, reuse, derivatives, attribution, territories and screenshots. Resolve any discrepancy before attesting. Keep the build, demo, listing, disclosures and quota answers consistent. Include any active backup provider or additional processing in the notes.
- Contact details: the owner's name, phone and email go in the contact fields, never in the repo.

## 6. Screenshots

- **Required:** 6.9-inch iPhone (1320 × 2868 or 1290 × 2796), 3 to 10 per localisation. 13-inch iPad only if iPad
  stays enabled.
- **Pipeline:** `.github/workflows/ios-screenshots.yml` runs `OkiriUITests/AppStoreScreenshotTests` on a 6.9-inch
  simulator in light and dark and uploads the PNGs as a workflow artifact. How to run it and fetch the files:
  `ios/tools/screenshots/README.md`.
- **Content shown** must be real and current: bundled fixtures or the live French feed, nothing invented. No
  "beta" or testing copy may appear (removed from Profile on 9 Dec).
- Capture the integrated player with real controls and caption overlays on material cleared for screenshots. Keep the image faithful to the review build. Get approval for editorial labels and device frames.

## 7. Release build checks

- `python3 ios/tools/ipa_secret_scan.py <Okiri.ipa>` passes: no paid-provider keys in the binary. Rork compiles every
  `EXPO_PUBLIC_*` value into `Config.allValues`, so the owner unsets every key in the Rork env except the Supabase URL
  and anon key before the release build.
- `python3 ios/tools/privacy_manifest_lint.py` passes (it also runs with the Linux harness).
- Version `1.0.0`, build number higher than any TestFlight build.
- Export compliance: `ITSAppUsesNonExemptEncryption = NO` is set (standard HTTPS only).
