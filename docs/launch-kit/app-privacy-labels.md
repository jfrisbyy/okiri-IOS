# App Privacy answers for review · French adult beta

Where: App Store Connect → Apps → Okiri → **App Privacy** (left sidebar, under "Trust & Safety" or "General" depending
on the page version) → **Get Started** / **Edit**.

Reviewed the AI data paths locally on 13 December 2026. Before submitting, reconcile the signed app,
`ios/Okiri/PrivacyInfo.xcprivacy`, the [processor inventory](ai-processors.md), provider records and
[privacy policy](../legal/privacy-policy.md). The inventory lists checks that still need hosted evidence.

Okiri is for adults **18 and over** (Okiri Kids is a separate app and needs its own answers). The launch build is
free: no StoreKit products, no subscriptions.

## Step 1: "Do you or your third-party partners collect data from this app?"

**Yes, we collect data from this app.**

## Step 2: tick these data types (and only these)

| Category → Data type | Tick? | Why (where in the app) |
|---|---|---|
| Contact Info → **Name** | ✅ | Sign in with Apple / Google may share it |
| Contact Info → **Email Address** | ✅ | Sign-in (may be an Apple relay address) |
| Contact Info → Phone Number, Physical Address, Other Contact Info | ❌ | |
| Health & Fitness | ❌ | |
| Financial Info (Payment Info, Credit Info, Other) | ❌ | Apple handles payment; we never see card details |
| Location → Precise Location, Coarse Location | ❌ | No location APIs. The news "country" is the phone's region *setting* or a choice the learner makes, counted without any identifier |
| Sensitive Info | ❌ | |
| Contacts | ❌ | |
| User Content → Emails or Text Messages | ❌ | |
| User Content → Photos or Videos | ❌ | |
| User Content → **Audio Data** | ✅ | French recordings sent to ElevenLabs for transcription after online practice permission. Saving a journal recording on the device is a separate choice |
| User Content → Gameplay Content | ❌ | |
| User Content → Customer Support | ❌ | Support is by email, outside the app |
| User Content → **Other User Content** | ✅ | OpenAI receives tutoring and translation text via OpenRouter. Google Gemini receives practice text or transcripts via OpenRouter for hints and recaps. ElevenLabs receives text for speech. Also covers Kiri’s memory and optional report text |
| Browsing History | ❌ | |
| **Search History** | ✅ | Video searches go to our server (and, without identifiers, to YouTube). Web searches go to our server, then to **Perplexity through OpenRouter**, without a user ID or install ID. Web results require a separate choice each time Search opens. See privacy policy §3.7 |
| Identifiers → **User ID** | ✅ | Account ID |
| Identifiers → **Device ID** | ✅ | The app's random install ID (not the advertising ID) |
| Purchases → **Purchase History** | ✅ (conservative) | No purchases in the launch build. Declared because the privacy manifest declares it and the app still has the (switched-off) entitlement code. You may untick it, but then remove it from the manifest in the same release |
| Usage Data → **Product Interaction** | ✅ | Usage events (cards shown, watch time, taps, answers, follows) |
| Usage Data → Advertising Data | ❌ | No ads |
| Usage Data → Other Usage Data | ❌ | Covered by Product Interaction |
| Diagnostics → Crash Data, Performance Data, Other Diagnostic Data | ❌ | No crash or performance SDK in the app. Apple's own opt-in crash reports are collected by Apple, not by Okiri |
| Surroundings, Body | ❌ | |
| **Other Data** → Other Data Types | ✅ | Learning progress, level, vocabulary model, settings and preferences (the cloud backup) |

## Step 3: for each ticked type, answer the three questions

"Used for tracking" is **No** for every type. Okiri has no ads, no ad SDKs, no data brokers, and no App Tracking
Transparency prompt.

| Data type | Purposes (tick these) | Linked to the user's identity? | Used for tracking? |
|---|---|---|---|
| Name | App Functionality | **Yes** | **No** |
| Email Address | App Functionality | **Yes** | **No** |
| Audio Data | App Functionality, Other Purposes ¹ | **Yes** | **No** |
| Other User Content | App Functionality, Product Personalization | **Yes** | **No** |
| Search History | App Functionality | **No** ² | **No** |
| User ID | App Functionality, Analytics | **Yes** | **No** |
| Device ID | App Functionality, Analytics | **Yes** | **No** |
| Purchase History | App Functionality | **Yes** | **No** |
| Product Interaction | App Functionality, Analytics, Product Personalization | **Yes** | **No** |
| Other Data Types | App Functionality, Product Personalization | **Yes** | **No** |

¹ The app asks separately before keeping each journal recording on the device. Audio training is disabled at
grant and upload, including for an old consent record. The current manifest still declares “Other Purposes”
for audio in anticipation of a training feature. Resolve this with the privacy reviewer against the actual release
configuration and keep the App Store label, privacy manifest and server policy in sync.

² Search text is stored only in a shared cache with no user ID (web search results for 72 hours). The per-install,
per-user and per-IP counters hold no text. Web search text is also sent to Perplexity through OpenRouter, with no
user ID or install ID.

"Linked" is answered **Yes** conservatively for Audio and Other User Content: Okiri sends them to providers without
a name or user ID, but the requests come from a signed-in session, and the speech service keeps session records
keyed to the account.

## Step 4: publish

After release review and approval, check the summary before selecting **Publish**.

- **Data Used to Track You:** none.
- **Data Linked to You:** Contact Info, User Content, Identifiers, Purchases, Usage Data, Other Data.
- **Data Not Linked to You:** Search History.

## Also on the App Privacy page

- **Privacy Policy URL:** `https://okiri.app/privacy`
- **User Privacy Choices URL** (optional): `https://okiri.app/delete-account`

## When to update this

- Crash reporting or MetricKit upload ships → add Diagnostics (recommend not linked).
- Before offering audio training, review section 3.6, the training consent and withdrawal paths, and worker deletion.
  The on-device journal audio choice alone grants no training permission.
- Before changing AI recipients or routes, revisit the named-processor notice and require a new grant for any expanded use.
- Paid plans ship → Purchase History stays ticked; update the privacy policy §3.9 and the terms §5 first.
- Lifecycle or marketing email from the app ships → add "Developer's Advertising or Marketing" to Email Address.
- Any third-party SDK is added → re-audit; most analytics or attribution SDKs change these answers.
