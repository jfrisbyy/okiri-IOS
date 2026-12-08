# Okiri Kids: product and compliance spec

**Status:** draft for the owner, 8 December 2026. Nothing here is built or decided yet.
**Idea (owner):** a separate kids version with the same engine. Kid-friendly media, stories, news,
rhymes and fables, mini games, and shows kids already know (cartoons). Kept apart so the main app
isn't mixed up with it.

**Tags.** [V] = read at the source this session (8 December 2026). [I] = inferred (search summary,
secondary source or our reasoning); check before relying on it. Not legal advice (see §7.3).

**Context read:** beta plan, pass-3 "Decided" notes (through Rhymes & tales), App Store kit, YouTube
quota application, privacy policy, and the two content-source docs (all in `docs/`).

---

## 0. The short version

- **Build Okiri Kids as a separate app**, in Apple's Kids Category, on its own backend project and
  its own Google Cloud (YouTube) project. Do not add a kids mode to Okiri.
- **Collect almost nothing from the child.** No child account, no email, no free text, no voice
  upload, no third-party AI and no third-party analytics. A parent account owns child profiles.
- **No open-ended AI chat for children.** All content is made ahead of time on the server, checked,
  and cached. Children only pick from it.
- **Content in v1:** our own Rhymes & tales, open storybooks (CC BY only), picture–word packs, mini
  games and our own kid news. **Cartoons from YouTube are v2**, after Apple and YouTube questions
  are answered, and only as unmodified embeds of official uploads.
- **The fox returns, for Okiri Kids only** (§5.2): a scripted companion with a storyline, never a
  chatbot. Its name is an owner decision ("Kiri" clashes with the adult AI tutor).
- **Kid-specific design (§5):** a bounded "Today's adventure" that ends with the fox going to
  sleep, audio-first for pre-readers, mini games from the engine's items, rewards without guilt,
  bedtime and learn-together modes, sibling profiles, time limits, offline packs. No chat, no UGC,
  no links, no ads, no search.
- **Timing:** content work can start now (it also feeds the main app). App work waits until the
  main beta is live, because it needs the shared engine pulled into a package.

---

## 1. Separate app or a mode inside Okiri

### 1.1 Recommendation: a separate app

A kids mode would pull the whole of Okiri under children's rules. A separate app keeps them apart.

### 1.2 Apple's rules for kids apps

**Guideline 1.3 (Kids Category)** [V, App Review Guidelines]:
- No "links out of the app, purchasing opportunities, or other distractions to kids unless reserved
  for a designated area behind a parental gate."
- Kids Category apps "may not send personally identifiable information or device information to
  third parties."
- They "should not include third-party analytics or third-party advertising." Narrow exceptions
  exist, but we don't need them.
- **Lock-in:** once customers expect an app to follow the Kids rules, "it will need to continue to
  meet these guidelines in subsequent updates, even if you decide to deselect the category."

**Guideline 5.1.4 (Kids)** [V]:
- Comply with COPPA, GDPR and similar laws. Ask for birthdate and parental contact only for that.
- A parental gate "is generally not the same as" parental consent under privacy law. We may need
  both.
- **Guideline 2.3.8:** words like "For Kids" and "For Children" in metadata are reserved for the
  Kids Category. An app outside it cannot imply that children are its main audience. **So the name
  "Okiri Kids" needs the Kids Category.**

**Kids Category mechanics** [V, developer.apple.com/app-store/kids-apps]:
- The app picks one age band: **5 and under, 6–8, or 9–11.**
- Parental gates are "adult-level tasks". They guard purchases and "link outs to content outside of
  your app". For pre-readers, Apple suggests a voice prompt telling the child to fetch a parent.
- No personal or device information to third parties, "even in sections intended for adults",
  without the parent's explicit consent.

**5.1.2(i) third-party AI** [V]: personal data shared with third-party AI needs clear disclosure and
explicit permission. In a kids app the parent would have to give it.

### 1.3 What a kids mode would force on the main app

| Rule | Effect on Okiri if the kids mode lived inside it |
|---|---|
| Apple 1.3 lock-in | Okiri's paywall, links out and third-party AI would all need parental gates, for every user, for good |
| Apple 2.3.8 | Okiri could not say "for kids" anywhere unless the whole app joins the Kids Category |
| COPPA | Okiri stops being "general audience". It becomes child-directed or "mixed audience", so it must screen ages and run the full COPPA flow for under-13s [I, 16 CFR 312.2 as amended 2025] |
| YouTube III.J | A client that "targets or directs itself to children" (the policy says "or any part thereof") must tell Google, may not take write actions, and may not use personalised ads [V]. Okiri's API project would become a child-directed client |
| YouTube store mode | Okiri's Supadata captions and overlays are already the main audit risk (`docs/youtube-quota-application.md` §1). Adding children makes that worse |
| Google's AI API terms | The API may not be used in a service "directed towards or likely to be accessed by individuals under the age of 18" [V]. A kids mode makes that true of Okiri |
| ElevenLabs | Apps "directed at individuals under 18 are prohibited unless we have assessed and approved them" [V] |
| UK Children's Code | Profiling off by default, high-privacy defaults, no nudges, for any part likely to be used by children [V, ICO] |

A separate app keeps Okiri at **13+, general audience, no Kids Category**, as
`docs/app-store-submission-kit.md` §3.4 already recommends.

### 1.4 How the two apps relate

- **Under-13 users in Okiri** (Declared Age Range signal, package AS-5) see "Okiri's learning
  features are for ages 13 and up. Try Okiri Kids", linking to the App Store.
- **Parents in Okiri** find Okiri Kids in Settings. Okiri Kids links to Okiri only from the parent
  area, behind the gate.
- **Separate backends.** Kids data lives in its own backend project (see §6.4). Shared content
  (rhymes, storybooks, word packs, audio) is exported from Okiri's content library into the kids
  backend as read-only data. No learner data crosses between the two.

### 1.5 Paying: subscriptions and Family Sharing

- **The purchase sits in the parent area, behind a parental gate** [V, 1.3].
- **Turn on Family Sharing for the kids subscription.** One parent pays; every child's device in the
  family gets it. Up to five family members can share it [I, Apple docs differ: five or six].
- **Family Sharing is a one-way switch** in App Store Connect. Once on, it can't be turned off for
  that product [I, Apple help pages via search]. Fine for a kids plan: families are the point.
- **A bundle with Okiri** ("Okiri Family": the parent learns too) is possible. StoreKit can't share
  one subscription across two apps by itself. The bundle would be an entitlement on the parent's
  Okiri account, checked by both apps' servers [I]. Check guideline 3.1 with Apple before
  promising it. **Decide later.**
- Ask to Buy routes a child's purchase request to a parent [V, kids-apps page]; the gate still applies.

---

## 2. Privacy law

### 2.1 COPPA (United States, under 13)

**The basics** [I, 16 CFR 312]:
- A child-directed service must get **verifiable parental consent (VPC)** before it collects a
  child's personal information. There are a few exceptions.
- Personal information includes name, contact details, photos, video and **audio containing a
  child's voice**, and persistent identifiers used to recognise a user over time.
- The **internal operations exception** lets an app use a persistent identifier without consent,
  only to run the service (keeping it working, personalising content within it, security). Never
  for behavioural ads. The 2025 amendments add a duty to say so in the notice [V, Latham & Watkins
  summary].

**The 2025 amendments** (final rule published 22 April 2025, effective 23 June 2025, **compliance
by 22 April 2026**) [V, Federal Register 2025-05904 and law-firm summaries]:
- **Separate consent to disclose a child's data to third parties.** Disclosure "to train or
  otherwise develop artificial intelligence technologies" is "not integral" to the service and
  always needs that separate consent [V, rule text].
- **A written data retention policy.** Keep children's data only as long as reasonably necessary,
  never indefinitely, and publish the policy [V, summary].
- **A written information security programme** suited to children's data [V, summary].
- **Biometric identifiers** (including voiceprints) are now personal information [V, summary].
- **New consent methods:** knowledge-based questions, ID plus face match with human review, and
  "text plus" (a text message to the parent plus a confirming step, only where nothing is disclosed
  to third parties) [V/I, summaries].
- **A defined "mixed audience" service** (child-directed, but not mainly to children). It may
  screen ages first [V, summary]. Okiri Kids is not mixed audience; it is plainly for children.

**The audio-file exception is now in the rule (new §312.5(c)(9))** [V, rule text]:
> "Where an operator collects an audio file containing a child's voice, and no other personal
> information, for use in responding to a child's specific request and where the operator does not
> use such information for any other purpose, does not disclose it, and deletes it immediately after
> responding to the child's request."

The notice must describe how the files are used and that they are deleted immediately
(§312.4(d)(4)) [V]. It grew out of the FTC's 2017 voice-recording policy [V, cited in the rule].

**For speaking practice:** our own server turning a spoken word into text and deleting the audio
at once **fits**. Keeping recordings, training on them, or (perhaps) sending them to a vendor
**does not** (§7.3 question 2). **Best:** recognise **on the device**, so nothing is collected, and
keep "hear yourself" recordings on the device only (§5.8).

### 2.2 GDPR (EU) and the UK

- **Consent age.** Where consent is the legal basis, a child below the national digital-consent age
  (13 to 16 in the EU; 13 in the UK) needs a parent's consent [I, GDPR Art. 8; UK DPA 2018 s9].
  Okiri Kids should not rely on consent from the child for anything.
- **UK Age Appropriate Design Code ("Children's Code")**, 15 standards [V, ICO]. The ones that bite:
  - **Best interests** first; **high privacy by default**; **data minimisation**; children's data
    "should not usually be shared"; **geolocation off** (Okiri's context signals are not in Kids).
  - **Profiling off by default** unless it is "completely intrinsic to the service" [V]. Level-based
    adaptivity is intrinsic to a learning app. Taste profiling (the For you recommender) is not.
    So kids get level adaptivity on, taste personalisation limited to interests a parent picks.
  - **Nudge techniques:** don't nudge children to give more data or weaken privacy [V]. The ICO
    encourages nudges *toward* breaks [V].
  - **Detrimental use:** don't use data in ways shown to harm children, such as tricks to extend
    engagement [I, ICO standard 5].
  - **Parental controls**, with a signal to the child when a parent is watching [I]; **a DPIA**
    before launch [V, standard 2].
- **EU DSA guidance on minors (14 July 2025)** applies to online platforms [I, via search]. With
  no shared user content, Okiri Kids is probably not one [I]. Follow its spirit anyway.

### 2.3 What this means for the design

| Area | Rule for Okiri Kids |
|---|---|
| **Accounts** | The **parent account owns everything**. It is an adult account (Sign in with Apple or email) created in the parent area. Child profiles are a first name or nickname, an avatar picked from our set, an age band and the languages. No child email, password, photo or birthdate |
| **Without a parent account** | The app works fully on one device. Progress stays on the device. Syncing across devices needs the parent account |
| **Identifiers** | One random install ID and one random profile ID, used only for internal operations (sync, caching, abuse limits). Disclosed in the notice. No advertising ID, no tracking, no fingerprinting |
| **VPC** | Aim for a v1 that **needs no VPC**: no personal information collected from the child beyond internal-operations IDs and audio under the exception. If a later feature needs VPC (server-side recordings, any child text to an AI), add it then with a method from the rule. The parental gate is not consent [V, 5.1.4] |
| **Voice** | On device first; else our own worker under §312.5(c)(9), deleted after scoring (§5.8) |
| **Analytics** | First-party only, on our backend. Counts and learning outcomes, no third-party SDK, no session replay. Crash data only from Apple's own tools. Events tied to the profile ID are kept 90 days, then aggregated (proposed; set in the retention policy) |
| **AI** | No child data to any AI provider in v1. All generated content is made on the server from adult-authored inputs, then checked and cached (§3) |
| **Training** | Never train on children's data. No opt-in, not even with consent. It is simpler and safer |
| **Retention and deletion** | A written retention policy, published. Parent can delete a child profile or the whole family account in the parent area. Deletion reaches the backend within 30 days (proposed) |
| **Privacy policy** | A separate children's privacy policy, with the COPPA direct notice to parents and the audio-file notice |
| **Location, contacts, camera** | Not requested. Microphone only, asked for behind the parental gate, with a voice prompt explaining why |

---

## 3. AI with children

### 3.1 Recommendation: no open-ended chat

- **No AI chat, no free-text box, no live voice call** for children in v1 or v2. Providers' terms
  (below) mostly forbid or restrict it; a child's free text is personal information going to a
  third party; moderation can fail; and Apple's 1.3 limits third parties.
- **What we offer instead: "guided talk".** The fox asks a question; the child answers
  by **tapping** one of 2–4 picture answers, or by **saying a short expected phrase**.
  - Every line is pre-written and pre-voiced on the server.
  - The branching script is fixed. No model runs while the child plays.
  - Spoken answers are checked against the small expected set on the device (or by our own worker
    under the audio exception). No AI vendor is involved.
- **The fox (§5.2) is the character in these scripts.** It has no memory of its own and sends no
  notifications to the child.
- **Later, maybe (decide later):** a parent-consented open chat for 10–12 year olds, only
  with a provider that allows it in writing, zero data retention, a strict child-safety prompt,
  input and output filters, and parent-visible logs. Not before a lawyer and the provider sign off.

### 3.2 Generated content (made by adults' tools, not by children)

Made on the server, ahead of time, from our own inputs: rhyme and tale scripts, storybook
versions, kid news, word packs, game items, and the fox's guided-talk lines.

Every item passes:
1. the existing language judge (correct, natural target language);
2. a **kids suitability judge** (new): topic allowlist, no fear, violence, romance, brands, ads or
   calls to action; reading level for the band;
3. for launch, an **adult human check of every kids item** in at least a sample per pack. This
   departs from the main app's "no human reviewers" rule. Children's content is where it is worth
   paying for (decision D6).

Each item keeps its judge verdicts and reviewer's mark. Children never see an unchecked item.
Parents can report any item from the parent area.

### 3.3 Provider terms (checked 8 December 2026)

| Provider | What the terms say | Effect on Okiri Kids |
|---|---|---|
| **OpenRouter** | "You must be at least 18 years of age to use the Service" (that is us, the account holder). You must ensure your customers comply with each model's terms. Nothing about children (terms of 31 August 2026) [V] | OK as our server-side route, but every model's own terms pass through |
| **OpenAI** (via OpenRouter) | Under-18 API guidance: "You should not use OpenAI services to process any personal data of children under 13" without first using zero data retention. Content filters, monitoring and age assurance expected [V] | Fine for server-side content generation with no child data. Never route child text without ZDR and consent |
| **Anthropic** (via OpenRouter) | Organisations serving minors must add safeguards: age verification, content moderation, monitoring and reporting, COPPA compliance stated publicly, and disclosure that users talk to an AI [V] | Fine for server-side generation. Child-facing chat only with all safeguards |
| **Perplexity** (news and discover research) | Consumer terms: under-13s may not use the services. The API terms are silent on age (23 January 2026) [V]. A secondary source lists a clause against delivering under-13 personal data [I] | Server-side news research only. No child data ever goes to it |
| **Google AI API** (the live-token function in Okiri) | "You must be 18 years of age or older to use the APIs." You will not use them in a service "directed towards or likely to be accessed by individuals under the age of 18" (effective 23 March 2026) [V] | **Not usable in Okiri Kids in any form.** Google models via OpenRouter likely carry the same terms [I]. See risk R9 for the main app |
| **ElevenLabs** | Accounts 18+. "Apps, products, or experiences directed at individuals under 18 are prohibited unless we have assessed and approved them", in writing. Approved apps must get and record any required parental consent. No voice recordings of under-18s to create or train a voice; no content using a minor's likeness (use policy of 9 October 2026) [V] | **Needs written approval** even for pre-made audio in a kids app [I: the clause reads as covering any kids experience]. Ask now (decision D3). Without it, voice kids content with our own recorded speakers or another vendor that allows it. Never design child-sounding voices without checking the likeness clause [I] |
| **Supadata** | Not used in Okiri Kids at all | — |

---

## 4. Content

### 4.1 YouTube in a kids app

**What the policy requires of a child-directed client** [V, Developer Policies III.J and III.E.4.j]:
- Stay compliant with COPPA and GDPR "at all times"; **tell Google** the client is child-directed
  (tools at support.google.com/policies/answer/9664901).
- **No personalised ads** or remarketing. **No write actions** (uploads, comments, playlists), and
  don't encourage children to take any.
- Look up each embedded video's Made for Kids status; for MFK videos, "turn off tracking".

**What still applies, as for Okiri** [V, III.I, III.E.6, III.E.1]:
- No overlays or changes to the player; don't hide or disable its links; no scraping; no access to
  content outside the API; no storing copies.
- **So the Supadata caption approach is ruled out.** In Okiri it is an owner's risk while
  unreleased (store-mode stance, `redesign-pass3-notes.md`). In Okiri Kids it is never built.
  Kids YouTube cards behave like store mode from day one: unobstructed player, YouTube's own
  captions, our learning panel outside the player.

**Two problems specific to kids apps** [I, our reading; Apple has not been asked]:
1. **Links out.** The YouTube player shows its logo and title, which link to YouTube. Apple's 1.3
   wants link-outs behind a parental gate. YouTube forbids hiding or disabling those links. The two
   rules may not be reconcilable inside a Kids Category app.
2. **Ads.** YouTube can show non-personalised ads on MFK videos in an embed [I]. Apple's 1.3 says
   kids apps should not include third-party ads unless human-reviewed for age.

**Recommendation:**
- **v1 has no YouTube.** Ship with content we own or openly licensed content.
- **v2 "Show time" (cartoons) only if both checks pass:** ask Apple App Review (through the contact
  form, before building) whether official YouTube embeds of MFK videos are acceptable in a Kids
  Category app; and confirm the ad behaviour on a test build. If either answer is no, the fallback is
  a direct licence for clips (§4.2) or no cartoons.
- **A separate Google Cloud project** for Okiri Kids' YouTube use, notified to Google as
  child-directed. Okiri's main project stays non-child-directed.
- **The MFK filter is inverted.** Okiri rejects `madeForKids = true` in `admit()`. Okiri Kids admits
  **only** `madeForKids = true` videos, **only** from an owner-approved channel allowlist. This is
  the opposite of the main app's "vet the content, not a list of sources" decision, on purpose:
  random uploaders are not acceptable for children.
- The child never searches YouTube. There is no search box at all.

### 4.2 Shows kids already know (official channels)

- Example official French channels: **Peppa Pig Français – Chaîne Officielle**
  (@peppapigfrancaisofficielle, about 4.3M subscribers) [I, channel trackers]; **MIRACULOUS – Les
  aventures de Ladybug et Chat Noir** (@miraculous_french) [I, trackers; official status not
  confirmed]. A French Bluey channel was not found this session [I]. Each channel must be confirmed
  as the rights holder's own before it is allowlisted.
- **Use only by embedding the official uploads.** Never download, clip, re-caption, dub, trace,
  generate or redraw the characters. No character images in our UI, icons, games or marketing. No
  character names in App Store metadata (trademark).
- **The learning layer sits beside the video, made from our own material:** a word pack written by
  us for the episode's theme ("At the beach": sand, sea, bucket), not from the transcript.
- **A licence is the stronger path:** rights holders (e.g. Hasbro/eOne, BBC Studios, ZAG [I]) may
  license clips for education, allowing tap-to-learn captions. Email them after v1 (decide later).

### 4.3 Rhymes & tales: the heart of v1

The owner already decided this format for Okiri (paper cut-out video, 45–90 s, the piece performed
with captions, meaning and origin). It is decided but not built yet. For kids:
- **Kid cut:** the same asset without the "what it really means" adult commentary. The rhyme is sung
  or recited, with karaoke-style captions timed from **our own recording**, so every word is
  tappable (we own the audio and text timing).
- **Public domain only, from a cited source** (Frère Jacques, Au clair de la lune, La Fontaine's
  fables). Old melodies and texts are free; **modern arrangements, recordings and translations are
  not** [I]. We record our own.
- **Folk tales** retold in short episodes (2–4 minutes), from public-domain collections, with the
  owner's check for violent or offensive originals (already a rule).
- **The fox hosts** each piece (a short scripted intro), and sing-along karaoke is a game (§5.5).
- **Heritage languages are the opportunity:** Lingala, Swahili, Haitian Creole, Yoruba nursery songs
  and tales for diaspora children. Few apps serve them. Each piece needs a native check (decision D6).

### 4.4 Open storybooks

| Source | Licence | Use in Okiri Kids |
|---|---|---|
| **African Storybook** | Open licence with attribution to writers, illustrators, translators and ASb; adapting and translating allowed. **Some stories add a non-commercial restriction** ("you will not make a profit out of the sale") [V, terms page] | **CC BY stories only.** 262 languages [V, repo doc]. Our narration, read-along highlighting, tap a word |
| **StoryWeaver** (Pratham Books) | Books CC BY 4.0; **read-alongs and videos CC BY-NC-ND** [I, repo doc] | Books only. Not their audio or videos |
| **Global Storybooks** | Mostly ASb stories under their licences, text and audio, seven languages [V site / I per story, repo doc] | Per-story licence check; audio only where CC BY |
| **Bloom Library** | Per book, many CC BY [I] | Later |

- An attribution panel on every story (writer, illustrator, translator, licence, source, changes).
  A courtesy email to Saide (africanstorybook@saide.org.za [V, repo doc]) before launch.

### 4.5 Kid news

- **1jour1actu** (French news for 8–14) is published by Milan Presse, part of Bayard [I]; its site
  could not be fetched this session. Treat it as all rights reserved: **using it needs a licence or
  partnership**, and rewriting its articles would be a derivative work. Its video series "1 jour,
  1 question" is co-produced with France Télévisions (Lumni, France 4) [I]. Email them only if we
  want their brand (decide later).
- **Recommended: our own simplified kid news ("Petites nouvelles")**, from the existing news
  pipeline with kids rules:
  - a **topic allowlist**: animals, space, science, sport results, nature, inventions, festivals,
    records;
  - never crime, war, disasters with deaths, politics, illness or anything frightening;
  - two or more vetted sources per story, the existing fact-check judge, then the kids judge, then
    the human check;
  - written fresh as Okiri's own short text (as in Okiri), with "Okiri news · sources: …" shown in
    the parent view;
  - our own illustration or a licensed stock image, never a news photo of a real child;
  - 3–5 stories a week per language, cached and shared by everyone in the band. No per-child
    rewrites.
- For ages 4–6, news is off. For 7–9, one picture story a week. For 10–12, a short weekly edition.

### 4.6 Mini games

See §5.5. Every game is built from the engine's learning items.

### 4.7 Kid vocabulary

The main app's frequency lists come from adult speech. Kids need a **kid core list per language**:
family, body, colours, numbers, animals, food, home, school, play, feelings, weather, clothes. About
300–500 items for 4–9, built from children's books (the storybooks above) and checked against the
adult list. The engine's core-words track uses it.

---

## 5. Kid-specific features and differences

### 5.1 Okiri vs Okiri Kids at a glance

| | Okiri (13+) | Okiri Kids |
|---|---|---|
| Session | Infinite feed | **Today's adventure**, then the fox goes to sleep |
| Mascot | None | **The fox** (§5.2), scripted only |
| AI | Kiri chat, scenes, live calls | **No chat.** Pre-made, checked lines only |
| Input | Free text, voice journal | Taps, drags, short expected words |
| Speech | Vendor or own recogniser; recaps | On device first; lenient; **nothing stored** |
| Media | Any vetted YouTube channel, news, web | Our own rhymes and tales, CC BY storybooks, kid news; official MFK embeds only in v2 |
| Search, web reader, links | Yes | **None.** Links only in the parent area |
| Personalisation | Taste, context, location, motion | Level adaptivity plus parent-picked interests. No location, no motion |
| Rewards | Streak, level ring | Sticker book, fox outfits, the fox's den. **No streak loss** |
| Accounts | Learner's own | Parent account; sibling profiles; works signed out on one device |
| Offline | Deferred | Weekly downloads |
| Ads, UGC, social | None, none, follows | None, none, none |

### 5.2 The fox (Okiri Kids only)

Okiri itself stays mascot-free. The fox returns here as the child's companion.

**Source art.** The old 12-pose sprite sheet in git history
(`88afbb0^:ios/Okiri/Assets.xcassets/KiriPoses.imageset/poses.png`): waving, sad, idea (light bulb),
sleeping, hugging a blue bird, thinking, trophy, grumpy, winking, thumbs-up, crying with a tissue
box, cheering. A chibi fox: orange coat, cream chest, brown paws, green eyes, pink cheeks.

**Plan:**
1. **A canonical character sheet** drawn from those poses: turnaround (front, three-quarter, side,
   back), proportions, colour values, and an expression sheet. Every later asset is checked
   against it, so the fox stays on-model.
2. **Video animation through Higgsfield** for marketing and content videos (rhyme intros, story
   bumpers, the per-language social accounts). Check Higgsfield's terms for content aimed at
   children before relying on it [I].
3. **A lightweight rig for the app** (Rive or Lottie [I: both have iOS runtimes under open
   licences]): idle, blink, talk (mouth shapes timed to the audio), wave, cheer, think, yawn and
   sleep, plus outfit layers. Rive suits interactive states (reacting to taps); Lottie suits fixed
   clips. Pick one in K3 after a spike.
4. **Ownership.** If the original sheet was machine-generated, its copyright may be thin [I].
   Redraw the canonical sheet by hand or with heavy human edits, and register the name and logo as
   trademarks once the name is chosen.

**Storyline.** The fox travels to each language's world and learns alongside the child: arriving
in a Kinshasa market for Lingala, a Paris park for French, a Zanzibar beach for Swahili. Each world
has its places, foods, songs and friends (the blue bird can be the first friend). New worlds
unlock as the child learns, never by paying per world. Cultural details are checked like other
content (§3.2) and drawn respectfully, never as caricature or jokes.

**Rules for the fox:**
- **Not a chatbot.** Every line is pre-written, pre-voiced, checked by the judges and the human
  check, and played from a fixed script. No model runs while a child plays. No memory of the child
  beyond the app's own progress data.
- **Never used for guilt.** The sad, grumpy and crying poses appear only inside stories (the fox
  lost its kite). The fox is never sad because the child didn't play, missed a day or wants to stop.
- **Never sells.** No subscription talk, no "ask a parent to buy", never in the paywall.
- **Name: an owner decision (D8).** "Kiri" is the old name and has history, but the adult app's AI
  tutor is also called Kiri. Two products with a Kiri that behave differently (one an AI chat, one
  scripted) could confuse parents, App Review and privacy notices. Options: keep "Kiri" for the
  fox and rename the adult tutor; give the fox a new name; or keep both and explain the difference
  in the parent area. Recommended: a new name for the fox, chosen to work across the launch
  languages.

### 5.3 Age bands

| Band | Who | How it works |
|---|---|---|
| **4–6** (pre-readers) | Can't read yet, in any language | **Audio-first and picture-based.** Every instruction is spoken by the fox. No text needed. Big targets. Rhymes, picture stories read aloud, listen-and-tap, Simon says. About 10 minutes |
| **7–9** (early readers) | Reading their own language | Words under pictures. Read-along storybooks with highlighting. Guided talk with picture answers. About 15 minutes |
| **10–12** (readers) | Comfortable readers | Short texts, kid news, build-a-sentence, typed one-word answers checked on the device. About 20 minutes |

- Apple's listing takes **one** band: **6–8** fits the centre. The app adapts to 4–12 inside
  [V bands; I choice]. The parent picks the interface language (Okiri's six). Bands set the format;
  the mastery engine sets the content.

### 5.4 Bounded sessions: Today's adventure

Okiri is feed-first. Okiri Kids **must not be an infinite feed**.
- **Today's adventure** is a short, finished path of 6–10 items (a rhyme, a story, two or three
  games, a guided talk, a song), composed by the feed composer with a kids recipe.
- **At the end the fox yawns and goes to sleep** in its den: "All done for today! See you
  tomorrow." A calm closing scene, no countdown to the next session.
- More play only if the parent allows "extra play". No autoplay beyond the path, no "one more".

### 5.5 Mini games from the engine's items

Every game uses the same items: a word or phrase, its picture, its audio, its band and its
category. The engine picks the items, so games prove words like packs do (two days, recognition
plus recall).

| Game | How it plays | Bands |
|---|---|---|
| **Listen and tap** | Hear a word, tap the right picture of 2–4 | 4–6, 7–9 |
| **Memory match** | Flip cards: picture to sound, picture to word, sound to word | All |
| **Sing-along karaoke** | A Rhymes & tales song with bouncing-word captions; later a word drops out and the child sings or taps it | All |
| **Teach the fox a word** | The fox "forgets" a word and the child teaches it (taps or says it). Teaching another is a strong way to learn (the protégé effect) [I] | All |
| **Build-a-sentence blocks** | Snap word blocks into a sentence, then hear it said | 7–9, 10–12 |
| **Simon says** | Action words with movement ("touche ton nez") | 4–6, 7–9 |
| **Home hunt** | "Find something red!" The child finds it at home and taps "Found it!" **No camera**: nothing is photographed or checked | 4–6, 7–9 |
| **Colouring pages** | Colour a picture; each colour or part is named aloud as it's used ("le ciel bleu") | 4–6, 7–9 |
| **Story order** | Put 3–4 storybook pictures in order, then hear the sentence | 7–9, 10–12 |
| **Say it to open** | Say the word to open a door or feed a pet (lenient, §5.8) | 7–9, 10–12 |

- Home hunt, colouring and Simon says are practice, not proof. No punishing timers, lives or coins.
- Pictures come from **our own illustration library** (paper cut-out style, the fox's worlds), made
  once per word and reviewed. No photos of real children. Colouring pages stay on the device.

### 5.6 Rewards without guilt

- **Sticker book:** a sticker for finishing an adventure, a song learned or a story read.
- **Dress up the fox:** outfits from each language's world, earned by learning, never bought. Each
  is drawn respectfully from real everyday or festive clothing (a wax-print shirt, a kanga), and
  passes the cultural check. No religious garments as dress-up.
- **Decorate the fox's den:** objects from the worlds visited (a drum, a lantern, a seashell), each
  named in the target language when tapped.
- **No streak loss.** No streak counter, no "you'll lose your streak". A "days we played this week"
  row that only fills up and quietly starts fresh each week.
- No loot boxes, random rewards, countdown offers or purchase prompts. Rewards are for trying and
  finishing, not for time spent. Break nudges are welcome: "Time for a stretch!"
- No notifications to the child. Parent reminders are off by default.

### 5.7 Bedtime stories and learning together

- **Bedtime story mode:** a dimmed, slow screen; one story or a lullaby read aloud in the target
  language (own-language line on tap for 7+); no games, no rewards, no sounds after it ends. The
  fox curls up to sleep. A sleep timer, and the parent can start it from the parent area.
- **Learn-together mode:** for a parent and child side by side. The parent sees a small hint line
  (what the word means, how to say it) while the child plays; some games turn into two-player
  turns ("your turn, grown-up!"). Heritage families get prompts for the parent to use the word at
  home. Nothing is recorded about the parent.

### 5.8 Speech practice tuned for children

- **Lenient by design.** Children's voices are higher and less steady, and recognisers are trained
  mostly on adults [I]. Accept near misses, never show a score, always end on a positive ("Great
  try! Listen again…").
- **On the device first** (the OS recogniser where it supports the language). Elsewhere, our own
  worker under the COPPA audio-file exception: deleted right after the reply (§2.1).
- **Nothing stored on any server.** No audio, no transcript, no voice features kept. "Hear
  yourself" recordings stay on the device for the parent only, and can be turned off.
- Voice games switch on per language only after a measured test on children's speech. Until then
  they fall back to tap answers.

### 5.9 Parent area: dashboard, limits, siblings, offline

Behind a parental gate (an adult task, with a spoken prompt asking a pre-reader to fetch a grown-up):
- **Sibling profiles:** up to five children per family (proposed), each with a nickname, an avatar,
  a band and languages. Profiles are separate (progress never mixes).
- **Dashboard:** words and phrases proven, songs learned, stories finished, minutes per day. Only
  what the child did or proved (the main app's "no understood N%" rule).
- **Time limits:** a daily limit (proposed defaults 15 / 20 / 25 minutes by band), quiet hours,
  extra play on or off. At the limit the fox goes to sleep gently.
- **Content controls:** news, guided talk, microphone, bedtime mode, and shows in v2.
- **Offline downloads:** each profile keeps **this week's packs** (rhymes, stories, game items,
  scripts; about 50–150 MB per language per week, to measure). Everything except v2 YouTube works
  offline; progress syncs later if a parent account exists.
- **Subscription, privacy policy, delete data, contact.** All link-outs live here. An optional
  weekly email goes to the parent (adult opt-in), never to the child.

### 5.10 Hard boundaries

- **No chat** with anyone or anything. **No user-generated content** shown to anyone.
- **No links out** except in the parent area. **No ads.** No third-party analytics or SDKs.
- **No open search**, no web reader, no YouTube search.
- No location, motion or context signals. No social features: no friends, leaderboards or sharing.

---

## 6. Reusable from Okiri, what's new, and a build plan

### 6.1 Reusable (as built or decided)

| Okiri part | Reuse in Okiri Kids |
|---|---|
| **Mastery engine** (`MasteryRule`, `LevelProgress`, concept and word evidence) | As is, with kid recipes: proof from games and guided talk. Two days, recognition plus recall |
| **Feed composer and slot planner** (`FeedComposer`, `LearningSlotPlanner`, `DailyPlanEngine`) | Composes "Today's adventure" with a fixed length and a kids mix. No taste ranker by default |
| **Packs** (`MicroPackService`, `PackReview`) | Word, phrase and scenario packs become picture packs and game feeds |
| **Lesson library and judges** (generate once, check, share) | Same pipeline, plus the kids suitability judge and human check |
| **TTS routing and audio cache** (generate once, share forever) | Same, subject to the ElevenLabs approval (D3). Pre-made only; nothing on demand from children |
| **Captions and timing** | Karaoke captions for our own recordings |
| **Rhymes & tales** (decided, not built) | Build once for both apps; kids get the kid cut |
| **Language readiness flags** (`LanguageReadiness`, FE-21) | Same per-language switches for kids features |
| **Native-language UI** (six languages) | Same strings system for the parent area and spoken prompts |
| **Per-language state containers** | One per child profile per language |
| **Grader rules** (`AnswerGrader`, lenient with a note) | For typed and spoken one-word answers |
| **Speech worker** (self-hosted recogniser) | Fallback recogniser under the audio exception, delete on reply |
| **News pipeline and judges** | Kid news with an allowlist and stricter judges |
| **YouTube rules** (`_shared/youtube.ts` `admit()`, refresh, 30-day deletion) | Inverted MFK filter plus channel allowlist, in a separate project (v2) |
| **Account deletion, legal links** | Patterns reused for the parent account |
| **Old fox sprite sheet** (git history, 88afbb0^) | Source for the fox's canonical character sheet |
| **Social pipeline and Higgsfield** (`marketing/`) | Fox videos and Rhymes & tales videos for both the app and social accounts |

### 6.2 New for Okiri Kids

- A shared Swift package with the engine, so both apps build from one source.
- Kids app shell: big-target UI kit, audio-first prompts, the parental gate, profile picker.
- The fox: canonical character sheet, in-app rig (Rive or Lottie), scripted lines, worlds,
  outfits and den items.
- Parent account, sibling profiles, parent dashboard, time limits, bedtime and learn-together modes.
- Kids backend project: schema, functions, retention jobs, deletion.
- Mini-game framework and the ten games (§5.5).
- Illustration library (paper cut-out) and the kid core vocabulary lists.
- Storybook ingest with a per-story licence filter and attribution.
- Kids suitability judge and a human review queue.
- On-device speech checking per language, with the worker fallback.
- Offline weekly packs.
- Children's privacy policy, COPPA direct notice, retention policy, security programme, DPIA.
- App Store Kids Category submission.
- v2: the YouTube "Show time" card and its separate Google project.

### 6.3 Build plan in waves

Sized like the main app's waves (one workflow each, verified by the lead before the next).

| Wave | Contents | Can start |
|---|---|---|
| **K0: decisions and legal** | Owner answers §7.2. Lawyer questions sent. ElevenLabs approval request. Apple App Review question about YouTube in Kids apps. Kid core lists for the first languages | **Now** |
| **K1: content, shared with Okiri** | Rhymes & tales pipeline (both cuts); storybook ingest with licence filter; the fox's character sheet and first worlds; illustration library for the kid core lists; kids suitability judge; first 30 rhymes and 50 stories per launch language | **Now**, on the server and in `marketing/`, since Okiri uses the same assets |
| **K2: engine package** | Pull the engine (mastery, composer, packs, grader, readiness, audio cache) into a Swift package that both apps use; no behaviour change in Okiri, proven by Okiri's harness | **After the main beta is live** (it touches the main app's files) |
| **K3: kids app shell** | New target; UI kit; parental gate; profile picker; fox rig spike (Rive vs Lottie) and rig; Today's adventure with the fox's sleep ending; story and rhyme players; first five games; sticker book; local-only progress | After K2 |
| **K4: parent and backend** | Kids backend project; parent account; sibling profiles; sync; dashboard; time limits; bedtime and learn-together modes; deletion; retention jobs; first-party events | After K3 |
| **K5: voice and offline** | Child-tuned on-device speech checks; worker fallback with delete-on-reply; "hear yourself" on device; weekly offline packs; remaining five games; fox outfits and den; guided talk | After K4 |
| **K6: compliance and TestFlight** | Children's privacy policy; notices; DPIA; security programme; privacy label; review notes; a third-party SDK lint (fail the build on any analytics or ad SDK); audit round | After K5 |
| **K7 (v2)** | Show time (if Apple and the ad check allow it); kid news for 7–12; more languages; licence talks | After launch |

### 6.4 Infrastructure choices

- **A separate backend project** for kids data (not the main Supabase project): a smaller blast
  radius, its own retention and deletion, its own DPIA. Content is copied in read-only.
- **A separate Google Cloud project** for v2 YouTube, notified as child-directed.
- **Separate API keys** for every vendor, with kids-only budgets and caps.
- **No third-party SDKs in the app** beyond Apple's frameworks and our backend client.

### 6.5 What waits until the main beta is live

- **Waits:** the engine package (K2) and everything after it; any App Store submission; the kids
  backend and YouTube projects; owner time on kids reviews.
- **Can run now** without touching the main app: K0, K1 (including the fox's character sheet), the
  vendor and Apple questions, and the kid core lists.

---

## 7. Risks, open questions and decisions

### 7.1 Risks

| # | Risk | Mitigation |
|---|---|---|
| R1 | Apple rejects YouTube embeds in a Kids Category app (links out, ads) | v1 ships without YouTube; ask Apple first; licence fallback |
| R2 | ElevenLabs refuses approval | Record native speakers ourselves; or another voice vendor whose terms allow kids apps; check before K1 voicing starts |
| R3 | A generated item reaches a child with something unsuitable | Allowlists, two judges, human check at launch, "tell a grown-up" reports, fast removal |
| R4 | Kids speech recognition is poor (children's voices, small languages) | Lenient checks, unscored practice where unsure, no penalties; voice features per language only when measured |
| R5 | Scope creep: Okiri Kids slows the main beta | Waves K2+ start only after the beta is live |
| R6 | Character trademarks (Peppa, Bluey, Miraculous) | Embeds only, no character art or names in our UI or metadata |
| R7 | Storybook licence mix-ups (NC stories in a paid app) | Per-story licence field, ingest rejects anything but CC BY, attribution panel |
| R8 | Data law changes (state laws, app store age laws) | Collect almost nothing; the less held, the less to change |
| R9 | **Main-app finding:** Google's AI API terms forbid use in a service "likely to be accessed by individuals under the age of 18" [V]. Okiri is rated 13+ and expects teens, and it has a live-token function for Google's API | Checked 8 Dec: `gemini-live-token` is a live 410 stub and no text path routes to a Google model (OpenAI and Perplexity via OpenRouter), so nothing is exposed today. Before any Gemini Live voice mode is switched on, route teen sessions elsewhere or confirm with Google |
| R10 | Cost: illustrations and native checks per language | Start with 3–5 languages; one picture library shared across all languages |
| R11 | The fox's name and art: "Kiri" is also the adult AI tutor (confusion in notices and review); a machine-made original may have thin copyright | Owner picks the name (D8); redraw the canonical sheet; trademark the name and logo |
| R12 | Fox worlds and outfits misrepresent a culture | Cultural check per world and outfit, everyday and festive clothing only, no religious dress-up |

### 7.2 Open questions for the owner

1. Which launch languages for kids? Suggested: **French and Spanish** (school languages for
   English-speaking families) plus **Lingala and Swahili** (heritage, Okiri's mission). Then
   Haitian Creole and Yoruba.
2. Which interface languages for parents? Suggested: English and French first.
3. Price and plan: a kids subscription with Family Sharing on? A bundle with Okiri later?
4. Is a paid native check per kids language acceptable (it breaks the "no human reviewers" rule
   for this product only)?
5. Who records the rhymes and stories: paid native voice actors (cleanest) or ElevenLabs if
   approved?
6. Do you want cartoons enough to pursue licences, or is v1's own content the product?
7. Should Okiri Kids have its own brand name in case Apple rejects the Kids Category?
   ("Okiri Kids" depends on it, guideline 2.3.8.)
8. The fox's name: "Kiri" (and rename the adult tutor), a new name, or both kept with an
   explanation? And which first worlds for its storyline?

### 7.3 Questions for the lawyer

1. Is a v1 with only internal-operations IDs and on-device voice truly "no VPC needed" under the
   amended COPPA rule?
2. Does sending audio to our own rented speech worker (a processor) count as "disclose" under
   §312.5(c)(9)? Would a vendor recogniser?
3. Is the parent account plus App Store purchase enough for profile sync, or do we need a VPC method?
4. GDPR and UK: the legal basis for the child's progress, and the DPIA.
5. Any COPPA exposure for us from YouTube's player on MFK embeds?

### 7.4 Decide now vs later

**Decide now (they gate K0 and K1):**
- **D1.** Separate app in the Kids Category, not a mode in Okiri. (Recommended: yes.)
- **D2.** v1 without YouTube; cartoons are v2 after Apple's answer. (Recommended: yes.)
- **D3.** Ask ElevenLabs for written kids approval now; meanwhile plan native recordings.
- **D4.** No open-ended AI chat for children; guided talk only; no child data to any AI vendor.
- **D5.** Launch languages for kids (§7.2 question 1).
- **D6.** A paid native and adult check of kids content at launch.
- **D7.** Start K1 (Rhymes & tales, storybooks, illustrations, the fox's sheet) now, shared with Okiri.
- **D8.** The fox's name (§5.2). Recommended: a new name, so "Kiri" stays the adult tutor.

**Decide later:**
- Pricing, Family Sharing and any Okiri bundle (before K4).
- Kid news scope and any 1jour1actu partnership (before K7).
- Licences for known shows (after v1).
- Any consented chat for 10–12 (after a lawyer and a provider say yes).
- Android (after iOS proves it).

---

## Sources

- **Apple:** [V] developer.apple.com/app-store/review/guidelines (1.3, 2.3.8, 5.1.2(i), 5.1.4);
  [V] developer.apple.com/app-store/kids-apps; [I, via search] developer.apple.com/help/app-store-connect/manage-subscriptions/manage-purchase-options-for-auto-renewable-subscriptions
  and developer.apple.com/documentation/storekit/supporting-family-sharing-in-your-app (Family
  Sharing); [I] developer.apple.com/forums/thread/813791 (Kids Category rejections).
- **Children's privacy:** [V] https://www.govinfo.gov/content/pkg/FR-2025-04-22/html/2025-05904.htm
  (amended COPPA rule, §312.5(c)(9), AI-training disclosures); [V] federalregister.gov 2025-05904
  (dates); [V] https://www.lw.com/en/insights/2025/05/ftc-publishes-updates-to-coppa-rule;
  [I] ftc.gov 2017 voice-recordings press release (via search);
  [V] https://ico.org.uk/for-organisations/uk-gdpr-guidance-and-resources/childrens-information/childrens-code-guidance-and-resources/age-appropriate-design-a-code-of-practice-for-online-services/
  (standards, profiling, nudges); [I] https://digital-strategy.ec.europa.eu/en/library/commission-publishes-guidelines-protection-minors
  (via search); [I] GDPR Art. 8, UK DPA 2018 s9.
- **YouTube:** [V] https://developers.google.com/youtube/terms/developer-policies (III.J, III.E.4.j,
  III.I, III.E.6, III.E.1); [I] support.google.com/youtube/answer/9632097 and /9713557 (MFK
  features and ads, via search); [I] vidiq.com and socialblade.com pages for
  @peppapigfrancaisofficielle and @miraculous_french.
- **AI and voice:** [V] https://openrouter.ai/terms (31 Aug 2026);
  [V] https://developers.openai.com/api/docs/guides/safety-checks/under-18-api-guidance;
  [V] https://support.claude.com/en/articles/9307344-responsible-use-of-anthropic-s-models-guidelines-for-organizations-serving-minors;
  [V] https://aistudio.google.com/docs/terms (23 Mar 2026);
  [V] https://www.perplexity.ai/hub/legal/perplexity-api-terms-of-service (23 Jan 2026), consumer
  terms via search, [I] conductatlas.com record; [V] https://elevenlabs.io/terms-of-use and
  https://elevenlabs.io/use-policy (9 Oct 2026).
- **Content:** [V] https://www.africanstorybook.org/terms.php; [V/I] `docs/content-sources/beyond-youtube.md`
  §4.2; [I] 1jour1actu via fr.vikidia.org/wiki/1jour1actu and francetvpro.fr (1jour1actu.com not
  fetchable). Fox art: `88afbb0^:ios/Okiri/Assets.xcassets/KiriPoses.imageset/poses.png`.
- **Okiri docs:** `app-store-submission-kit.md` §3.4, §7 (Y9); `youtube-quota-application.md` §1,
  §6; `redesign-pass3-notes.md` (store mode, vet the content, Rhymes & tales); `legal/privacy-policy.md`
  §3.6, §6, §13.
