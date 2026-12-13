# Okiri Privacy Policy

**Effective date:** {{EFFECTIVE_DATE}}\
**Last updated:** {{LAST_UPDATED}}

This policy explains what the Okiri app and the okiri.app website collect, why, who we share it with, and the
choices you have. We wrote it in plain English. If anything is unclear, email us at
[{{PRIVACY_EMAIL}}](mailto:{{PRIVACY_EMAIL}}).

## 1. Who we are {#who-we-are}

Okiri is a language-learning app. It is made by **{{LEGAL_NAME}}**, {{ENTITY_DESCRIPTION}} ("Okiri", "we", "us").

- Postal address: {{MAILING_ADDRESS}}
- Privacy questions and requests: [{{PRIVACY_EMAIL}}](mailto:{{PRIVACY_EMAIL}})
- Help with the app: [{{SUPPORT_EMAIL}}](mailto:{{SUPPORT_EMAIL}})

We decide how and why your personal data is used. Under European and UK law, that makes us the "controller".

## 2. The short version {#summary}

- **No ads and no tracking.** We don't sell your data. We don't share it for advertising. We don't track you
  across other companies' apps or websites.
- **Okiri is for adults 18 and over.**
- **You can use Okiri without an account.** Then we know a random install ID, not who you are.
- **AI features ask first.** Before Kiri (our AI tutor), scenes, the translator or speaking practice send your words
  or voice to a provider, you sign in and choose whether to allow online AI for practice. Section 3.5 names the providers.
- **Web search uses an AI search service.** If you enable web results, your search words go to Perplexity,
  through OpenRouter, without your name, email or account ID (section 3.7).
- **Saving a speaking journal recording is optional.** Each recording starts with saving off. Your journal text
  and any audio you choose to keep are stored on your device.
- **Okiri is currently free.** There are no purchases in the app today.
- **Videos come from YouTube.** Okiri uses YouTube API Services, and videos play in YouTube's own player.
- **You can delete your account in the app** (Profile → Account → Delete account), or by email.

## 3. What we collect, and why {#what-we-collect}

### 3.1 If you use Okiri without an account {#guests}

- **A random install ID.** The app makes it the first time it runs. It is not your device's advertising ID, and it
  is not linked to your name.
- **Usage events** (see 3.4), tagged with that install ID.
- Your settings, progress and saved items stay **on your phone** unless you sign in.

### 3.2 Your account {#account}

You can sign in with **Apple** or **Google**. We then receive:

- your **name**, if Apple or Google shares it;
- your **email address**. With Sign in with Apple you can hide it, and we then get a private relay address;
- your **profile picture link**, if your Google account has one;
- an **account ID** that our sign-in service creates.

**Why:** to create and secure your account, back up your progress, restore it on your devices, and contact you about
your account.

### 3.3 Your learning progress {#progress}

When you are signed in, the app backs up your progress to our servers. The backup includes:

- your level, the words and grammar you have practised, your mistakes and reviews;
- the words you have met and how well you seem to know them;
- your settings, goals and practice preferences;
- saved clips, scenes and items;
- the channels, news outlets and topics you follow;
- the short notes Kiri may keep about your goals and interests ("Kiri's memory"), which you can see and delete;
- whether you allowed the AI services, and which version of our Terms you accepted.

**Why:** to teach you at the right level, personalise your feed, and keep your progress safe across devices.

### 3.4 How you use the app (usage events) {#usage}

**What:** events such as "card shown", "video watched for 12 seconds", "word tapped" (we record how common the word
is, **not the word itself**), "answer correct", "followed a channel", and your answers to short in-app questions
(for example "How much French do you know?", recorded as a fixed choice, never free text). Each event carries the
app version, the platform, the language you are learning, and a session code. A "card shown" event also says why
Okiri chose that card: the app's own estimates at that moment (for example, how likely it thought you were to finish
the video, and how hard it judged the video for your level), and the other cards it could have shown instead. Our
servers also keep the list of cards each feed page offered.

**Identifiers:** the install ID, plus your account ID when you are signed in.

**What we never put in usage events:** what you type into search, or the list of words you know.

**Why:** to rank and improve your feed (for example, not showing you the same video twice), to measure whether
people actually learn, and to find and fix problems. We do this ourselves, on our own servers. We don't use an
outside analytics company.

**Improving recommendations:** we also use what was shown and what happened next (watched, skipped, saved) to
improve how Okiri chooses cards for everyone. For this we build a separate record a few days later, with your
account ID, install ID and session code removed, and keep it for up to 24 months (section 8). It never contains
what you type, the words you know, or your voice. Okiri Kids keeps no such records.

### 3.5 Kiri, scenes, translations and your answers {#ai-features}

**You choose whether to use online AI for practice.** When you sign in, the app asks for permission before
sending your words or voice for online practice. Your choice covers the following services.

- **OpenRouter sends text to OpenAI** for Kiri and scene replies, safety checks, corrections, explanations and
  translation. This can include earlier messages, selected words and sentences, typed answers, language, level,
  skills, saved words and facts you chose to share with Kiri.
- **OpenRouter sends text to Google Gemini** for speaking hints and recaps. This can include a transcript or
  written journal text, nearby words, languages, level and the skills you're practising.
- **ElevenLabs** receives recordings to transcribe and text to read aloud (section 3.6).

We don't add your name, email address, account ID or install ID to these requests. What you say or write may
identify you. Avoid including private details. The practice services return replies to the app. We store your
permission and usage counts separately. Saved learning progress and reports have their own rules (sections 3.3 and 8).

Choose **Not now** to keep browsing and practising saved material without these services. You can turn permission
off in **Profile → Privacy and legal**. This stops new requests on that device. If you're offline, the server needs
to receive the withdrawal before it applies across devices. Reconnect while signed in and check that it went
through before signing out. If you signed out first or used a different phone, sign back in and select
**Withdraw AI permission across devices** in Privacy and legal. We can't recall data already sent. Web results require
a separate choice in Search (section 3.7). Neither choice lets Okiri keep recordings to train speech models.

**Reporting a reply.** If you report a reply from Kiri or a scene, we store the reason, a one-way code (a "hash")
of the reply, the app version and the language. We store the reply's text only if you tick "Include the
message".

### 3.6 Your voice {#voice}

When you tap the microphone, the app records what you say and uses temporary audio files for recognition.
In the speaking journal, your transcript and recap can be saved on your phone. Before each recording you
can turn on **Save this recording on this device** to keep the audio with the journal entry. This choice
starts off for every recording. You can delete an entry and its recording in the app.

For French practice, **ElevenLabs** receives a short recording and, when available, a language code to
turn speech into words. It can also receive text and a voice setting to make spoken examples. The app may
use the transcript for a reply, hint or recap as described in section 3.5. Your microphone permission, online
AI permission and decision to save a recording are separate choices.

Okiri's own speech service can transcribe audio in chunks for certain other languages. It keeps session
codes, timings and a fingerprint of each chunk so an interrupted upload can resume. It clears the transcript
when it delivers the result. Undelivered transcripts become due for deletion after 24 hours. The cleanup
job normally runs every ten minutes.

**Speech training is off.** Saving journal audio on your device does not send it to us for training.

### 3.7 Search {#search}

**Video search:** when you search for videos, your search words go to our server. If we don't already have good
results, our server asks YouTube for them (see section 5).

**Web search:** when you search the web in Okiri, your search words, the language you are learning and your level
go to our server. Our server sends them to **Perplexity**, an AI search service, through **OpenRouter**, to find web
pages and write a short answer. We send your search words, but **not your name, email, account ID or install ID**.
Perplexity and OpenRouter handle the request under their own terms (section 6). Web results start off.
Choosing **Allow until Search closes** includes the current search and the searches you submit while this
permission is active. You can turn off web results at any time. This stops future requests. It cannot recall
a request that was already sent. If you open a result, your phone loads that page directly from the website.

We cache web queries and results for 72 hours to reuse answers. Avoid entering personal details in a query.
We keep separate request counts for installs, signed-in learners and IP addresses to apply service limits.

### 3.8 Your feed and news {#feed}

**What:** to build your feed, the app sends our server your learning language, native language, level,
interests, follows, a few words you are currently learning, and the videos you have recently seen. For news, it also sends the country you chose, or the country or region set on
your phone (in your phone's language and region settings, not your location).

**How it's kept:** your "already seen" list is kept with your account or install ID. Countries, outlets and
topics are also counted per day **without any link to you**, so we know which news sources to add.

### 3.9 Purchases {#purchases}

Okiri is currently free, and the app sells nothing. We don't collect payment or purchase data.

If we introduce paid plans, they will be sold through **Apple In-App Purchase**, and Apple will handle the payment.
We would then receive your subscription status and transaction records from Apple, never your card details. We
will update this policy before that happens.

### 3.10 Notifications {#notifications}

Okiri's reminders are **local notifications**: your phone schedules and shows them. We don't use push
notification servers, and no notification token is sent to us. The app records when a reminder was delivered or
tapped, on your phone, so it doesn't nag you.

### 3.11 Support messages {#support}

The **Help and feedback** sheet lets you prepare a report on your device. It includes the topic, the app
version and the text you enter. You choose whether to share it and with whom. If you email us, we keep
your message, your email address and anything you include to answer you and fix problems.

### 3.12 Our website and emails {#website}

- The okiri.app website has **no ads, no tracking cookies and no outside analytics.** Our hosting provider
  (Cloudflare) processes your IP address and browser details to deliver and protect the site.
- Some pages may count clicks on "Get the app" links, or log questions typed into a page's "How do you say…?" box,
  without your name or email. We use these to improve the site.
- **Email newsletter (if you sign up):** we keep your email address and the language list you joined. Our newsletter
  provider, **{{NEWSLETTER_PROVIDER}}**, stores and processes the email addresses of people who sign up, to send the
  emails for us. You confirm your sign-up by email, and every email has a one-tap unsubscribe link. If you
  unsubscribe, we stop sending you the newsletter.

### 3.13 Technical data {#technical}

Like any online service, our servers and providers see your device's **IP address** and basic request details when
the app connects. We use them to deliver the service, prevent abuse and apply limits. For example, the anonymous
"Delete my data" request counts attempts per IP address using a one-way code of the address, not the address
itself.

### 3.14 What we don't collect {#not-collected}

- your precise location (GPS);
- your contacts, photos or files;
- health or financial information;
- your device's advertising identifier.

We don't use any outside advertising, analytics or crash-reporting tools in the app. If you choose to share
analytics with app developers in your iPhone's settings, **Apple** may share crash reports with us under Apple's
own privacy policy.

## 4. AI-generated content {#ai-content}

Many parts of Okiri are written or spoken by AI: Kiri's replies, scene characters, corrections, translations,
explanations, lessons, simplified news articles and some voices.

- AI can be wrong, including about grammar, pronunciation, facts and culture.
- Simplified news articles are learning texts, not the original article. Each one links to its source.
- Kiri is an AI, not a person.

## 5. YouTube {#youtube}

**Okiri uses YouTube API Services.** Okiri shows videos from YouTube and uses YouTube's API to find and describe
them.

- By watching YouTube videos in Okiri, you agree to the **YouTube Terms of Service**:
  [https://www.youtube.com/t/terms](https://www.youtube.com/t/terms).
- Google's use of data is covered by the **Google Privacy Policy**:
  [https://policies.google.com/privacy](https://policies.google.com/privacy).

**What YouTube API data we access, store and share:**

- **What we access:** public information about videos and channels: video and channel IDs, titles, descriptions,
  thumbnails, length, language, captions availability, view and subscriber counts, and whether a video is
  public, embeddable, age-restricted or made for kids. Our server reads this with Okiri's own API key.
- **We don't access your YouTube or Google account.** Okiri does not ask you to sign in to YouTube and does not use
  YouTube's sign-in (OAuth). So we never see your YouTube history, subscriptions, playlists or likes.
- **How long we store it.** We aim to refresh video information every 27 days. The updated catalogue stops
  offering videos when their information reaches 30 days without refresh or we learn the video is unavailable
  or restricted. Removing an item from view and deleting stored copies are separate steps. Older records,
  including information about channels we no longer use, may stay in storage longer.
- **Data linked to you:** if you follow a YouTube channel in Okiri, we store the channel's ID and name with your
  account until you unfollow it or delete your account. Your "already seen" list (section 3.8) includes YouTube
  video IDs.
- **What we send to YouTube:** when our server searches YouTube for you, it sends your search words, but not your
  name, email, account ID or install ID.
- **What we share:** we don't sell or share YouTube API data with anyone, except our hosting providers that run
  our servers for us (section 6).

**Captions.** To show subtitles and pick a good part of a video, our server may get the text of a video's existing
captions from a transcript service (Supadata). It receives a video ID and language, without your account
information. Our updated services stop serving cached caption tracks once they reach 30 days. Our goal is to
remove old copies in the next daily cleanup. Some older or translated copies may remain longer. If an eligible
video needs a backup caption service, the app may contact **Rork** directly. It sends the video ID and language.
Rork sees your device's IP address, without your name, email, account ID or install ID. We may keep a difficulty
estimate and clip start time with the video's information after removing the captions.

**When you watch a video:**

- Videos play in **YouTube's embedded player**. YouTube (Google) receives your device's IP address, browser
  details and what you watch, directly, under Google's Privacy Policy.
- In the feed, a video may start playing as soon as its card is on screen. When a player loads or starts, YouTube
  receives playback information, even before you tap anything.
- YouTube's player may store **cookies or similar data on your device**, inside the app's web view. Okiri doesn't
  read them.

**Revoking access.** Okiri never asks for access to your Google or YouTube account. If you ever granted any app
access to your Google account, you can review and remove it at Google's security settings page:
[https://security.google.com/settings/security/permissions](https://security.google.com/settings/security/permissions).
To stop Okiri using YouTube data about you, delete your Okiri account (section 9). This deletes what Okiri holds;
it **doesn't affect anything on YouTube**.

## 6. Who we share data with {#sharing}

We share personal data only with service providers who process it for us under contracts, and where the law
requires it.

| Provider | What they get | Why |
|---|---|---|
| **Supabase** (database, sign-in, server functions) | Everything we store, as described above | Runs Okiri's servers |
| **OpenRouter** and **OpenAI** | Messages, replies, selected text, answers and learning context from section 3.5 | Tutoring, scenes, safety checks, corrections and translation |
| **OpenRouter** and **Google** (Gemini on Vertex AI) | Transcript or written practice text, languages, level and learning context | Speaking hints and journal recaps |
| **ElevenLabs** | Voice recordings and a language code, or text and voice settings | Speech recognition and spoken examples |
| **Our cloud server provider** for Okiri's speech service | Audio chunks for certain languages outside the French course | Transcription |
| **OpenRouter** and **Perplexity** | Your web search words, the language you are learning and your level. Not your name, email, account ID or install ID | Web search results and short AI answers |
| **Google / YouTube** | When you watch: your IP address, device and playback details, directly from YouTube's player. From our server: search words, without any identifier | Showing and finding videos |
| **Supadata** | Video IDs and language, without your account information | Getting caption text for videos |
| **Rork** | Video IDs and a language code, plus your IP address, when the app uses the backup caption service | Backup caption text for videos |
| **Apple** | Sign in with Apple | Sign-in |
| **Google** | Google sign-in, if you choose it | Sign-in |
| **Cloudflare** | IP address and browser details when you visit okiri.app | Hosting the website |
| **Our email provider** | Your email address and messages, if you email us | Support emails |
| **{{NEWSLETTER_PROVIDER}}** | Your email address and the language list you joined, if you sign up for the newsletter | Sending the newsletter |

We also use services that help us make learning content (for example stock photos, news sources and web
research). We send them topics and search terms that we choose, never data about you. (Web search that you type
yourself is different; see section 3.7.)

**AI providers and your data.** For the practice requests in section 3.5, we tell OpenRouter to use
only the named model provider and to require an endpoint that doesn't retain prompts or use them to train
models. If none is available, the request fails. These settings don't control ElevenLabs. Providers may keep
technical records, for example for security and abuse monitoring, under their own terms. We don't allow them
to use your data for advertising.

**We also disclose data:**

- if the law requires it, or to respond to valid legal requests;
- to protect someone's safety, or to prevent fraud or abuse;
- to a buyer or successor if Okiri is sold or merged. They must keep honouring this policy.

**We never sell personal data,** and we never share it for cross-context behavioural advertising.

## 7. What is stored on your device {#device-storage}

The app stores on your phone: your progress, settings and saved items, the install ID, a cache
of feed items, word meanings and downloaded voice audio, your privacy choices, journal entries, any recordings
you chose to keep and a short queue of usage events waiting to be sent. Deleting the app removes them. Signing out or deleting your account clears most of them in the app.

The app itself uses no advertising or tracking cookies. YouTube's player may store its own cookies inside the app
(section 5).

## 8. How long we keep data {#retention}

| Data | How long |
|---|---|
| Account and learning progress | Until you delete your account |
| Usage events | About 6 months. After that we keep only totals (for example, how often a video was watched) that don't identify you |
| The list of cards each feed page offered | About 6 months |
| De-identified records used to improve recommendations (what was shown, why, and what happened; no account ID, install ID or session code) | Up to 24 months. Records made while you were signed in are deleted when you delete your account |
| Your "already seen" list | Until you delete your account. Items you didn't finish drop off after about 30 days |
| Follows, Kiri's memory and reports you sent | Until you remove them or delete your account |
| Online practice permission | We keep the notice version, grant and any withdrawal dates until you delete your account |
| Voice recordings | The app keeps journal audio on your device only if you choose to save it. Speech providers process audio under their own terms |
| Speaking-session technical records (no audio, no words) | Until we clear them out, and at the latest when you delete your account |
| Transcripts on our own speech service | Cleared on delivery. Undelivered results are scheduled for cleanup after 24 hours |
| Shared web search cache | 72 hours |
| Usage counters for daily limits | Short-lived; cleared regularly, and at the latest when you delete your account |
| Anonymous news counts | 30 days |
| YouTube video information and cached caption text | We stop offering stale items after 30 days. Stored copies may remain longer (section 5) |
| Support emails | Up to 2 years after our last message |
| Deletion record | We keep a one-way code (not your account ID) showing that a deletion happened, so we can prove it |

## 9. Deleting your account and data {#delete}

**In the app:**

- **Signed in:** Profile → Account → **Delete account**. We delete your account and the data linked to it from our
  servers right away. A few last steps can take up to 7 days, and the app tells you if they do. If you used Sign in
  with Apple, we also ask Apple to disconnect Okiri from your Apple ID.
- **Without an account:** Profile → Account → **Delete my data**. This deletes the usage data your device sent us
  and resets the app.

**By email:** if you can't use the app, email [{{PRIVACY_EMAIL}}](mailto:{{PRIVACY_EMAIL}}) from the email
address on your account (with Sign in with Apple, that may be a private relay address) and ask us to delete your
account. We may ask you to confirm it's you. We aim to finish within 7 days, and always within 30 days. See also
[{{SITE_URL}}/delete-account]({{SITE_URL}}/delete-account).

The de-identified records we use to improve recommendations (section 3.4) are built a few days after the event. If
you delete your account or your data before then, no such record is made. Records already made while you were
signed in are deleted with your account. Records made while you used Okiri without an account are not linked to
your device, so we cannot find them to delete them one by one; they expire after 24 months at the latest.

Deleting your Okiri data doesn't affect anything on YouTube or in your Apple or Google account.

## 10. Your rights and choices {#rights}

**Everyone can:**

- see and change most of your data in the app;
- turn online AI for practice off (Profile → Privacy and legal);
- turn reminders off (Profile → Settings → Notifications, or your iPhone's Settings);
- delete your account or your device's data (section 9);
- email [{{PRIVACY_EMAIL}}](mailto:{{PRIVACY_EMAIL}}) to ask for a copy of your data, or to correct or delete it.

We answer within one month (45 days for US state privacy requests). We won't treat you differently for using your
rights.

**If you live in the European Economic Area, the UK or Switzerland,** you also have the right to:

- access your data and get a copy in a portable format;
- correct it, or have it deleted;
- restrict or object to how we use it, including use based on our legitimate interests;
- withdraw consent at any time (this doesn't affect what we did before);
- complain to your local data protection authority. In the UK, that is the Information Commissioner's Office
  (ico.org.uk).

**If you live in California or another US state with a privacy law,** you have the right to:

- know what personal information we collect, use and disclose, and get a copy;
- correct it, or have it deleted;
- opt out of the "sale" or "sharing" of personal information, and of targeted advertising. **We don't sell or share
  personal information, and we don't do targeted advertising**, so there is nothing to opt out of;
- limit the use of sensitive personal information. We don't use it to infer things about you;
- not be treated differently for using these rights;
- use an authorised agent, and appeal if we refuse your request (reply to our answer to appeal).

In the last 12 months, the categories of personal information we collected are the ones in section 3:
identifiers (name, email, account ID, install ID, IP address), internet activity (how you use the app and what
you search for), audio (voice recordings, including optional journal audio), and inferences about your
language level. We disclosed them only to the service providers in section 6, for the purposes in section 3.

## 11. Legal bases (EEA and UK) {#legal-bases}

| Purpose | Legal basis |
|---|---|
| Your account, backup and the features you use | **Contract:** providing the service you asked for |
| Sending your words and voice to AI providers | **Contract**, plus the **permission** the app asks for before the first use |
| Usage events, feed ranking, measuring learning, security and preventing abuse | **Legitimate interests** in running, improving and protecting Okiri. You can object |
| Newsletter emails | **Consent**. Unsubscribe with one tap |

## 12. International transfers {#transfers}

Our database and server functions are hosted in the United States (Northern Virginia). We and our providers may
process your data outside your country, including in the United States. Where the law
requires it, we rely on safeguards such as the European Commission's Standard Contractual Clauses and the UK
addendum, or on the provider's certification under the EU-US Data Privacy Framework.

## 13. Children {#children}

Okiri is for adults **18 and older**. It is not directed to anyone under 18, and we don't knowingly collect
personal data from anyone under 18.

If we learn that someone under 18 is using Okiri, we will delete their account and the data linked to it. If you
believe someone under 18 has given us personal data, email [{{PRIVACY_EMAIL}}](mailto:{{PRIVACY_EMAIL}}) and we
will delete it.

Okiri Kids, our separate app for children, has its own [Okiri Kids Privacy Policy](https://okiri.app/kids/privacy).

## 14. Security {#security}

We protect your data in transit (HTTPS) and at rest (our providers' encryption). Each learner can reach only their
own data. Our service keys stay on our servers, not in the app. No system is perfect. If a breach affects you, we
will tell you as the law requires.

## 15. Changes to this policy {#changes}

If we change this policy in a way that matters, we will tell you in the app before the change takes effect. The
"Last updated" date at the top shows the latest version.

## 16. Contact {#contact}

{{LEGAL_NAME}}, {{MAILING_ADDRESS}}

Email: [{{PRIVACY_EMAIL}}](mailto:{{PRIVACY_EMAIL}})
