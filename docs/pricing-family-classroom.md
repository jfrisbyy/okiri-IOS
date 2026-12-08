# Okiri pricing, family, classroom and content-production costs

Status: study, 8 Dec 2026. Owner direction of 8 Dec 2026 (night), **extended by owner direction v2 (§0b), which wins where the two differ**. Sources marked [V] (verified this session from the vendor's own page, URL given), [S] (search summary) or [I] (inferred / modelled).

Read with: `docs/costs-and-pricing.md` (unit costs), `docs/monetization-spec.md` (tiers, StoreKit,
entitlements; this study changes its §3 prices and Family line), `docs/okiri-kids-spec.md`,
`docs/read-and-library-spec.md`, `docs/marketing-automation-plan.md`.

## 0b. Owner direction v2 (8 Dec 2026, night)

**What changed.** The owner set a new direction after reading v1 (§0–§7):
1. **Same voice for everyone.** ElevenLabs on every plan; no "premium voice for those who pay more".
   Plans differ by how much live **talk** they include, because talk drives the cost.
2. **Three plans:** about $14.99 (very limited talk), $19.99 (X minutes of talk), and $34.99
   "unlimited" (talk without a meter, plus perks that justify the price).
3. **Schools pay more than consumers;** price teacher, school and district plans for profit while
   staying competitive.
4. **Web dashboards** at okiri.app/teacher, okiri.app/parent and okiri.app/kids.
5. **Social features, starting in the classroom**, designed safely.

**Where v2 and v1 differ, v2 wins.** §0–§7 stay as the reference for unit costs, store rules,
family mechanics, classroom controls and content production. §6 has been updated for v2.

### 0b.1 Recommendation in one table

US storefront. Monthly profit = net − variable cost − fixed cost, per paying user. It is measured at
10k subscribers, with Apple at 15% and talk on Okiri's own pipeline with the ElevenLabs voice
(§0b.2). At 1k subscribers subtract $1.64; at 50k add $0.34 (§1.3).

| Plan | Monthly | Annual | Live talk included | Profit per user per month (mix; 15% / 30% / US web) | $15 floor? |
|---|---|---|---|---|---|
| Free | $0 | | none (text taste only) | −$0.11 a free user | n/a |
| **Okiri Essential** | **$14.99** | **$119.99** | **30 min a month** | **$7.98** / $5.73 / $9.32 · annual $3.74 | **No, never** (entry tier, §0b.3) |
| **Okiri Plus** | **$19.99** | **$159.99** | **120 min a month** | **$10.65** / $7.65 / $12.53 · annual $4.99 | **No** for the mix (best case $12–14) |
| **Okiri Unlimited** | **$34.99** | **$299.99** | **Unlimited, fair use 600 min a month** (§0b.4) | **$15.24** / $9.99 / $18.76 · annual $6.75 | **Yes** at 15% and on the web |
| Talk pack (Essential, Plus) | 60 min $7.99 | | consumable | +$5.16 a pack (own) / +$1.69 (Agents) | |
| **Okiri Family** (Plus level) | **$49.99**, 3 seats | **$399.99** | **240 min pooled** | **$25.72–28.99 a family** | yes, per family |
| **Okiri Family Unlimited** | **$69.99**, 3 seats | **$549.99** | unlimited per adult, fair use 600 each | **$21–41 a family** (typical to heavy) | yes, unless extreme |
| Okiri Kids alone | $19.99 | $119.99 | none (kids never talk to AI) | $14.89 | as v1 |
| **Teacher** | $69.99 a month in term | **$699 a year** | own Unlimited + 1 class of 35 at 10 min/student/month | **$27.80 a month a licence** (48% margin) | yes, per licence |
| **School** | | **$20 per student a year** (min 150) | 10 min/student/month pooled | 51% margin | ≥ 35% margin |
| **District** | | **quote, from $15** ($13 at 5,000+) | 10 min/student/month pooled | 37–41% margin (own pipeline only) | ≥ 35% margin |

**What the numbers say.**
- **The same ElevenLabs voice on every plan is affordable** because Okiri's own pipeline (speech to
  text + LLM + ElevenLabs text to speech) costs **$0.027 a minute vs $0.085 on ElevenLabs Agents:
  32%, roughly a third** (§0b.2). Unlimited **only works on the own pipeline**: on Agents it loses
  money on the mix.
- **Neither $14.99 nor $19.99 can reach $15 profit for the mix on any channel, even with zero talk
  minutes.** The best is $11.46 (Essential, light user, web) and $14.20 (Plus mix, web). Talk
  minutes are not the problem; the non-talk product ($1–5 a user) and fixed costs are. Plus clears
  $15 only for a light user buying on the web, up to 46 own-pipeline minutes. $15 on the middle plan
  needs **$24.99** (§0b.3).
- **Unlimited holds the floor** ($15.24 at 15%, $18.76 on the web) because most buyers talk 2–6 hours
  a month and the fair-use line (600 min) caps the extreme 15%.
- **Against v1** (one $29.99 tier, $16.16 a payer on Agents, $19.22 on own talk): a 30/45/25
  Essential/Plus/Unlimited mix earns **about $11.00 a payer** (revenue $22.24). v2 needs **about
  45–75% more payers** to make the same profit. The cheaper entry price should convert better, but
  that has to be measured (owner decision V2).

### 0b.2 Same ElevenLabs voice on every plan: the per-minute math

Prices verified today on elevenlabs.io/pricing/api [V]:
- **Text to speech:** $0.08 per 1,000 characters for the top-quality models, and $0.04 for the
  low-latency models.
- **Agents:** $0.08 a connected minute; $0.16 burst above the concurrency limit; additional minutes
  $0.08.
- **Speech to text:** realtime $0.22 an hour, batch $0.20 an hour.
- **ElevenLabs' own speech-to-speech realtime API:** also $0.08 a connected minute, plus LLM tokens.
  It saves nothing.
- **Deepgram streaming, multilingual:** $0.0058 a minute (`docs/costs-and-pricing.md` §1.4) [V].

**How much Kiri says in a minute** [I]:
- Continuous speech runs about 150 words a minute, at about 6 characters per word with spaces: about
  900 characters a minute.
- In a balanced conversation Kiri speaks about 40% of a connected minute: **360 characters**.
- In the beginner ramp, where Kiri explains in the learner's own language, Kiri speaks about 60%:
  **540 characters**.

**LLM:** about $0.005 a minute: a small fast model with prompt caching, about 8 turns a minute.
**Relay and infrastructure:** about $0.002 a minute (the WebSocket relay, voice-activity detection,
egress).

| Live talk route (one connected minute) | Speech to text | LLM | Voice (ElevenLabs) | Relay | **Total a minute** | vs Agents | 60 min | 600 min |
|---|---|---|---|---|---|---|---|---|
| **ElevenLabs Agents** (recognition, turn-taking, voice in one) | incl. | $0.005 | incl. in $0.08 | incl. | **$0.085** | 100% | $5.10 | $51.00 |
| **Own pipeline, ElevenLabs low-latency TTS** ($0.04/1k × 360) | $0.0058 | $0.005 | $0.0144 | $0.002 | **$0.027** | **32%** | $1.63 | $16.32 |
| Same, all-ElevenLabs (their realtime STT, $0.0037) | $0.0037 | $0.005 | $0.0144 | $0.002 | $0.025 | 30% | $1.51 | $15.06 |
| Own pipeline, ElevenLabs top-quality TTS ($0.08/1k × 360) | $0.0058 | $0.005 | $0.0288 | $0.002 | $0.042 | 49% | $2.50 | $24.96 |
| Beginner ramp, low-latency TTS (540 characters) | $0.0058 | $0.005 | $0.0216 | $0.002 | $0.034 | 40% | $2.06 | $20.64 |
| Beginner ramp, top-quality TTS (540 characters) | $0.0058 | $0.005 | $0.0432 | $0.002 | $0.056 | 66% | $3.36 | $33.60 |

**Reading it.**
- **The voice is the same ElevenLabs voice on every route and every plan.** It is the same voice
  IDs, including the Professional Voice Clones of native speakers. Only the plumbing around it
  changes.
- **The decided split already uses the low-latency models live and the top-quality models for cached
  content** (`docs/redesign-pass3-notes.md`, "voice models and live-call routing"). So **$0.027** is
  the planning number.
- Billing differs between the routes:
  - **Agents bills every connected minute, silence included.**
  - **The own pipeline pays for the voice only when Kiri speaks.** Voice-activity detection can also
    pause recognition in silence, which is not counted above, so $0.027 is conservative.
  - ElevenLabs annual billing lowers text to speech by 17% inside the included characters (§5.1).
- **What the own pipeline costs to build:**
  - endpointing, barge-in (the learner interrupts Kiri) and streaming text to speech;
  - the latency budget from `docs/speaking-engine-design.md`.
  - It is already needed for Lingala, Haitian Creole and Igbo, which Agents rejects, and for the
    speaking journal.
  - The beta test in D5 (two weeks, by ear and latency) still decides per language. Under v2 the
    default flips: **own pipeline everywhere it matches Agents**, Agents only where it is clearly
    better, and only inside the Essential and Plus allowances.

### 0b.3 Talk-minute distributions and profit per plan

**Who buys which plan** [I]. Shares self-select: heavier talkers buy Unlimited.
- **Minutes wanted** are what the learner would use with no limit. **Used** = the lower of wanted
  and included.
- **Non-talk cost** is §1.2's capped persona cost without talk. It is the same on every plan,
  because the voice and the other allowances are the same.
- **Unlimited perks** (§0b.5) add $0.20 / $0.80 / $2.00 / $3.00 by persona.
- **Fixed cost** is $1.58 a subscriber at 10k (§1.3).

| Persona | Talk minutes wanted a month (Essential / Plus / Unlimited) | Share of buyers (E / P / U) | Non-talk cost |
|---|---|---|---|
| Light | 15 / 15 / 20 | 45% / 30% / 15% | $1.04 |
| Typical | 45 / 60 / 120 | 40% / 45% / 35% | $3.19 |
| Heavy | 120 / 180 / 360 | 13% / 20% / 35% | $5.36 |
| Extreme | 400 / 600 / 900 (fair use holds it to about 700, §0b.4) | 2% / 5% / 15% | $5.36 |
| **Average minutes used** | **Essential 23 of 30 · Plus 62 of 120 · Unlimited 276** | | |

**Profit per paying user per month** (monthly plans; "own" = own pipeline at $0.027; "Agents" = $0.085):

| Plan (talk included) | Channel, route | Net | Light | Typical | Heavy | Extreme | **Mix** |
|---|---|---|---|---|---|---|---|
| **Essential $14.99** (30 min) | Apple 15%, own | $12.74 | $9.71 | $7.16 | $4.99 | $4.99 | **$7.98** |
| | Apple 15%, Agents | $12.74 | $8.85 | $5.42 | $3.25 | $3.25 | $6.64 |
| | Apple 30%, own | $10.49 | $7.46 | $4.91 | $2.74 | $2.74 | $5.73 |
| | US web, own | $14.08 | $11.05 | $8.49 | $6.32 | $6.32 | $9.32 |
| **Plus $19.99** (120 min) | Apple 15%, own | $16.99 | $13.96 | $10.59 | $6.79 | $6.79 | **$10.65** |
| | Apple 15%, own, top-quality voice | $16.99 | $13.75 | $9.73 | $5.06 | $5.06 | $9.77 |
| | Apple 15%, Agents | $16.99 | $13.10 | $7.12 | −$0.15 | −$0.15 | $7.10 |
| | Apple 30%, own | $13.99 | $10.96 | $7.59 | $3.79 | $3.79 | $7.65 |
| | US web, own | $18.87 | $15.84 | $12.47 | $8.67 | $8.67 | $12.53 |
| **Unlimited $34.99** (fair use 600) | Apple 15%, own | $29.74 | $26.38 | $20.91 | $11.01 | $0.76 | **$15.24** |
| | Apple 15%, own, top-quality voice | $29.74 | $26.09 | $19.18 | $5.83 | −$9.32 | $11.27 |
| | Apple 15%, Agents | $29.74 | $25.22 | $13.97 | −$9.80 | −$39.70 | −$0.71 |
| | Apple 30%, own | $24.49 | $21.13 | $15.66 | $5.76 | −$4.49 | $9.99 |
| | US web, own | $33.26 | $29.89 | $24.42 | $14.52 | $4.28 | **$18.76** |

**Annual plans** (Apple 15%, own pipeline, the same usage as monthly; this is pessimistic, because
annual users talk less after month three [I]):

| Annual | Net a month | Light | Typical | Heavy | Mix | Mix, US web |
|---|---|---|---|---|---|---|
| Essential $119.99 (33% off) | $8.50 | $5.47 | $2.91 | $0.74 | **$3.74** | $4.80 |
| Plus $159.99 (33% off) | $11.33 | $8.30 | $4.93 | $1.13 | **$4.99** | $6.42 |
| Unlimited $279.99 (33% off) | $19.83 | $16.47 | $11.00 | $1.10 | $5.33 | $7.85 |
| **Unlimited $299.99 (29% off)** | $21.25 | $17.89 | $12.42 | $2.52 | **$6.75** (≈ $9.00 if talk falls 30% after month three) | |

**Talk packs.** These are consumables, on Essential and Plus only. **60 min $7.99** nets $6.79. The
cost is $1.63 on the own pipeline (profit $5.16) or $5.10 on Agents ($1.69). Price a pack so that
**upgrading is the better deal**: Essential → Plus is +$5 for +90 min.

**The $15 floor, plainly.** Per-user budget = net − fixed − $15:

| Plan | Light user, Apple 15% | Light user, US web | Typical user, any channel | Mix, best channel | Verdict |
|---|---|---|---|---|---|
| Essential $14.99 | −$4.88 | −$3.54 | negative | $9.95 on the web with zero talk | **Cannot reach $15 at any minutes, on any channel.** The most it earns is $11.46 (light, web, no talk) |
| Plus $19.99 | −$0.63 | **+$1.25 → up to 46 own-pipeline min (15 on Agents)** | negative | $14.20 on the web with zero talk | **Cannot reach $15 for the mix.** Only a light web buyer clears it, up to 46 own minutes |
| Unlimited $34.99 | +$11.92 | +$15.44 | +$9.17 at 15% | $18.76 | **Holds $15** on the mix at 15% and on the web (own pipeline) |

**To hold $15 on the mix, the price would need to be:**
- **Essential:** $23.25 (Apple 15%) or $20.92 (web).
- **Plus:** $25.11 or $22.57.

So if the owner wants the middle plan at the floor, the middle plan is **$24.99 with 120 minutes**
(mix ≈ $15.0 at 15%, own pipeline).

**Recommended minutes, and why.**
- **Essential: 30 talk minutes a month.** That is about one 7-minute call a week, or 4–6 scenario
  missions. It gives a real taste of speaking; a light user rarely runs out, and a typical user wants
  45–60. Going from 15 to 60 minutes moves the mix profit by only $0.40 (own pipeline), because most
  buyers don't use them all. So 30 is chosen for the upgrade story, not for cost.
- **Plus: 120 minutes a month.** That is about 4 minutes a day, or two hours a month: enough for a
  typical learner (60 wanted). 120 instead of 60 costs the mix $0.41 a month on the own pipeline.
  - **On Agents, 120 minutes puts heavy Plus users below zero** (−$0.15). If a language must run on
    Agents, cap that language's Plus at **90 minutes** (heavy +$2.40).
- **Role of Essential.** It is the **entry rung**, not a profit centre:
  - It turns free learners into payers at the "two weeks, then paid" moment (redesign notes, "free
    means not committed yet").
  - It sits at Duolingo Super's price band ($12.99) while including the same ElevenLabs voice and
    real speaking.
  - Its talk limit is what moves people up.
  - It earns **$7.98 a month** (≈ $40 over a 5-month life). Treat it like a trial that pays.
  - Track **Essential → Plus/Unlimited upgrade rate within 60 days** as its success metric (target
    ≥ 20% [I]).

### 0b.4 "Unlimited" with a fair-use line, enforced kindly

**The number: 600 talk minutes a month** (10 hours, about 20 minutes every day).
- At $0.027 a minute, 600 minutes cost $16.32: an extreme user stays at break-even or better on
  Apple 15% (+$0.76 at about 700 minutes used).
- An extreme user (with perks) goes below zero only past **728 minutes** on Apple 15%,
  **535** at 30%, or **857** on the web.
- An average Unlimited buyer uses about 276 minutes. We expect fewer than 5% to reach 600 [I]; the
  15% "extreme" share in the model is deliberately pessimistic.

**How it is enforced kindly (server-side, from the `api_usage` ledger):**
1. **No meter on screen.** Unlimited users never see a minute counter.
2. **At 480 minutes (80%)**, one friendly note after a call: "You've talked a lot this month: amazing.
   Unlimited includes up to 10 hours a month at full pace." No nag before that.
3. **Past 600 minutes, talk continues at up to 10 minutes a day** until the month resets. Text chat
   with Kiri, Text scenes and everything else stay unlimited.
   - Worst case: an account that hits 600 by day 10 adds 200 minutes, about $5.40.
4. **Abuse limits that never touch real learners:**
   - one live call at a time per account;
   - a call ends after 2 minutes of silence (Agents bills silence);
   - one call lasts 60 minutes at most;
   - device-sharing checks (more than 3 devices talking in a week → a polite sign-in check).
5. **Route:** Unlimited talk always runs on the own pipeline past the first 60 minutes of a month
   (same ElevenLabs voice). Where Agents is used for quality, it is only for those first 60.

**Wording and law.** The paywall says **"Unlimited talk · fair use 10 hours a month"** next to the
price, and the full policy is one tap away. Advertising rules on "unlimited" with fair use:
- **UK CAP/ASA:** acceptable when the limit is clearly stated and affects only exceptional users [I].
- **FTC:** material limits must be disclosed clearly and conspicuously [I].

This **overrides the monetization spec's rule that the word "unlimited" is never used**
(`docs/monetization-spec.md` §3.3). That rule stays for Essential and Plus.

**Trial.** The StoreKit trial of Unlimited is capped at **60 talk minutes**. It is the same voice,
so it is the same product, just metered for the week.

### 0b.5 What justifies $34.99: perks, costed

The price sits just above Duolingo Max (about $29.99) and inside Speak Premium Plus's $29.99–39.99
(§2). The claim that carries it is **"talk as much as you want, in a native-sounding voice"**: no
mainstream app says that today [I].

Costs are per Unlimited user per month, beyond what Plus already includes.

| Perk | What the learner gets | Cost (typical / heavy) | Verdict |
|---|---|---|---|
| **Unlimited talk** (fair use 600 min) | Kiri calls, Talk scenes, missions without a meter | $3.26 / $9.79 (120 / 360 min, own pipeline) | **Keep: the headline** |
| **All languages at once** | Essential and Plus learn one language at a time (switch anytime, progress kept); Unlimited learns any number at once | ~$0 for the shared library; +$0.10–0.30 of rewrites and glosses | **Keep.** Diaspora families mix languages; Babbel charges extra for "all languages" |
| **Unlimited book rewrites** (fair use 300 chapter-levels; others 60) | Any book at your level, any time | $0.015 a chapter-level: +$0.45 / +$2.25; shared level versions cut it about in half [I] | **Keep** |
| **Unlimited spoken journals** (fair use 2 a day; others 20 a month) | Speak your day, get the analysis | $0.034 each: +$0.34 / +$1.36 | **Keep** |
| **Double natural-voice read-aloud** (100k characters vs 50k) | More per-learner ElevenLabs audio; **the same voice** | up to +$2.00; typical +$0.20 | **Keep.** More of the same voice, not a better one |
| **Make your own scenario** | Describe a real situation (a job interview, meeting the in-laws, a clinic visit); Okiri builds the mission and character | $0.01 to build + talk minutes | **Keep.** Strong for diaspora and heritage learners |
| **Level certificate** | A quarterly 15-minute assessed speaking check → a shareable Okiri level certificate (stated as *not an accredited exam*) | $0.41 a check → $0.14 a month | **Keep** |
| **Early access** | New features and languages first | $0 | **Keep** |
| **Guest passes** | Two 14-day Plus passes a month to give away | ~$0.49 a trial start × ~30% uptake → $0.30 (acquisition, not product cost) | **Keep.** It is growth |
| **Priority support** | Replies within a day | ~$0.05 | Keep (trivial) |
| Offline packs | This week's lessons, stories and audio on the device | egress ~0.5 GB → $0.05; build size M | **Later.** Offline is deferred (priorities, 8 Dec night); don't advertise until built |
| Monthly progress report | Level, proven words, minutes by skill | ~$0.01 | **Not a perk: every paid plan.** Proving learning is a priority, and it sells renewals |
| Kiri memory | Kiri remembers your life, goals and past calls | $0.05–0.20 | **Not a perk: every plan.** Memory is what makes calls feel personal; holding it back makes Essential and Plus a worse Kiri, against "same for everyone" |
| 1:1 human tutor credit | One 25–30 min lesson a month | **$8–25 a lesson** at partner rates (italki, Preply, §2) plus scheduling and safeguarding | **Reject.** Profit falls from $15 to $0–7; minors and tutors raise safeguarding duties. At most a tutor-partner referral discount ($0 cost) |
| Premium voice | | | **Rejected by the owner** |

**Perk cost in the model:** $0.20 light, $0.80 typical, $2.00 heavy, $3.00 extreme, on top of talk.

**Paywall order:**
1. Unlimited talk (fair use shown).
2. All your languages.
3. Make your own scenario.
4. Unlimited books and journals.
5. Level certificate.
6. Early access and guest passes.

### 0b.6 Family and Okiri Kids under v2

**The same voice applies to families. Plans differ only by talk:**

| Plan | Price | Who | Talk | Profit per family a month (Apple 15%, own pipeline) |
|---|---|---|---|---|
| **Okiri Family** | **$49.99 a month, $399.99 a year** | Up to **3 adults** at Plus level **+ up to 5 children in Okiri Kids** | **240 min pooled** | **$28.99** (2 adults use 120 min, 1 child) · $25.72 at 240 used · $18.15 full house (3 adults, 5 kids, 240) · annual $14.83 typical, $3.99 full house |
| Extra adult seat | +$14.99 a month (+$119.99 a year) | to 6 adults | +60 pool min | +$6.34 a seat (Agents +$2.87) |
| **Okiri Family Unlimited** | **$69.99 a month, $549.99 a year** | Up to 3 adults at Unlimited + up to 5 children | **Unlimited, fair use 1,000 min per family** (not per adult) | **$41.12** typical (240 min) · $21.33 heavy (720) · about $2 at the fair-use line, 3 heavy adults · annual $20.59 typical |
| Extra adult seat (Unlimited) | +$24.99 a month | to 6 adults | +300 fair-use min | +$12.41 typical, +$2.51 heavy |
| **Okiri Kids alone** | $19.99 a month, $119.99 a year | up to 5 children | none | $14.89 monthly; $6.40 annual (as v1) |

**Changes from v1 §3:**
- **Kids are included, not seat-priced.** A kid profile costs $0.70 a month, so charging $9.99 for it
  (v1) was profitable but confusing. "Your whole family learns, kids included" sells the plan.
- **The talk pool replaces per-seat talk.**
- **The Family Unlimited fair-use line is per family (1,000 min).** Per adult, three heavy adults
  would erase the profit.
- Mechanics are unchanged: seat products `family.N`, Family Sharing off on Okiri, Family Sharing
  on for Okiri Kids alone, the parent owns and assigns seats (§3.3–3.6).

**Children never get live talk or open AI chat, on any plan** (kids spec §3.1). "ElevenLabs on
every plan" reaches Okiri Kids only as **pre-made, cached audio**. Even that needs **ElevenLabs'
written approval**, because their use policy prohibits experiences "directed at individuals under
18" unless they have "assessed and approved them" (kids spec §3.3, D3) [V]. Ask now. Without
approval, Kids audio comes from our own recorded native speakers.

### 0b.7 Schools: competitor prices, procurement, Okiri's education plans

**Competitor prices (checked 8 Dec 2026).** [V] = read on the vendor's own page today; [S] = search
summaries of the vendor's pages or third-party listings; school and district prices are almost
always quotes.

| Product | Teacher / classroom | School / district | Tag |
|---|---|---|---|
| **Duolingo for Schools** | Free | Free, but **sunsets 31 July 2027; new Duolingo for Schools accounts and classrooms can no longer be created** (Duolingo help centre, as reported) | [S] classcentral.com, talkio.ai, learningcall.com |
| Rosetta Stone for Schools (K-12) | | Quote only. Historical: $120 a subscription (Michigan consortium, 2019–20); volume savings "$17 to $67 per licence" (Region 7 ESC, undated) | [S] |
| Mango Languages (schools, libraries) | | Quote; per-student or building/district enterprise licence; on co-op contracts. Live tutoring add-on (dated page): $70–150 per 45-min session, $200–300 setup, $50 assessment | [S] mangolanguages.com |
| Babbel for Education | Teachers 60% off consumer | Quote through resellers (Studica), 12-month term | [S] |
| Lingoda | | Business quote only; **students under 18 can't join classes** (not a K-12 rival) | [S] lingoda.com FAQ |
| LanguageNut | | Quote; "unlimited logins for all students at your school" | [S] languagenut.com FAQ |
| Linguascope | | School-only licence; "the cost is just a few pence per student" (UK) | [V] linguascope.com/info/faq.htm |
| Kahoot! | Go free; Bronze $36, Silver $108, Gold $144 (holiday offer, list $180), One $228 (offer, list $300) a teacher a year | Team, School, District: quote | [V] kahoot.com/schools/plans |
| Quizlet Plus for teachers | $35.99 a year | Group purchases discounted | [S] |
| Nearpod | Silver free; Gold $159; Platinum $397 a year | "Pricing is customized per school or district" | [V] nearpod.com/pricing.md (updated 2 Jun 2026) |
| Edpuzzle | Pro Teacher $13.75 a month billed annually (≈ $165) | Pro School: quote | [S] |
| IXL | Classroom (1 teacher, 25 students) $299–349 a year (≈ $12–14 a student) | Quote | [S] |
| Gimkit | Pro $59.88 a year ($14.99 a month) | Department $650 (20 teachers); School $1,000 | [S] |
| Blooket | Plus $59.88 a year ($9.99 monthly) | Groups by quote (e.g. $550 for 10 teachers) | [S] |
| Wayground (formerly Quizizz) | Individual price not shown in the US | School/District quote; reimburses teachers' own purchases when the school buys; one listing says "$9,500 a year" (unverified) | [S] |
| Pear Deck | Individual Premium $125–149.99 a year | Quote | [S] |
| Newsela | | Quote by students served; one district ≈ $7.70 a student (single product); third-party range $18–30 | [S] |
| BrainPOP ELL | Classroom licence $210 a year (front-of-class only, no student logins) | Per school $685 (2023–24) to $1,275 (2024–25) | [S] brainpop.com/discover/plans |
| Boclips | Free tier, 100 video views a month | Quote / pay-as-you-go library | [S] |
| ClassDojo | Free for teachers; ClassDojo Plus for parents $59.99 a year | | [S] |
| Flip (Microsoft) | Retired by Microsoft in 2024 | | [I] not re-verified |
| LyricsTraining | No education price found | | [S] |
| Dinolingo (kids' languages) | | $499 a year (0–50 students), $799 (51–100), $1,874 (101–250), $3,499 (251–500), $5,999 (501–1,000) | [S] dinolingo.com |

**Reading the market:**
- **Teacher tools:** $36–400 per teacher per year, bought on a card.
- **Whole-school language and content platforms:** about **$5–30 per student per year**, sold by
  quote.
- **Live human speaking:** $70–150 a session.
- **Nobody in K-12 sells daily AI speaking practice with analysis at scale** [I]. Okiri prices between
  the content platforms and live tutoring.

**"Schools pay more than consumers": what holds.**
- **Per account, yes, by a lot.** A Teacher licence ($699) is 2.3× an Unlimited year. A 300-student
  school ($6,000) pays as much as 20 Unlimited subscribers.
- **Per student, no.** At a consumer price ($120–420 a student a year) no school buys: the market is
  $5–30. Okiri's $15–25 sits at the **top** of that band, justified by speaking.
- Where a learner-level price near consumer prices works: **universities, private language schools
  and heritage weekend schools teaching adults**. They use it like consumers, so price them as Plus
  at a 25% volume discount: **$179 per learner a year, minimum 10** (quote, later).

**Procurement norms** ([S] unless noted):
- **Who signs, by size:**
  - teachers buy small tools on a card or expense them;
  - schools buy by **quote → purchase order → invoice (net 30)**;
  - districts by quote, often above a board-approval threshold.
  - Small districts may need several quotes above about $5,000; large ones bid formally above about
    $50,000.
  - The federal micro-purchase threshold for federally funded buys is about $10,000–15,000 [I].
- **Co-op contracts** (state and regional purchasing cooperatives, e.g. LTC Illinois) let districts
  skip an RFP. Mango and Newsela use them; get on two or three after the first district.
- **Pilots:**
  - 30–90 days, often 6–8 weeks, free, with success criteria agreed up front;
  - state in writing that a pilot is not a commitment;
  - never accept or offer pilot exclusivity.
- **Paperwork before a PO:**
  - the SDPC National Data Privacy Agreement plus state exhibits;
  - W-9 and insurance certificate;
  - accessibility conformance report (VPAT, WCAG 2.1 AA);
  - a security summary (SOC 2 Type II is asked for by larger districts: plan for it at district
    scale);
  - a sole-source letter where Okiri is the only product for a language.
- **Calendar:** budgets are set in spring for a 1 July fiscal year; buying peaks April–September;
  three-year deals lock in a price.
- **Funding lines** that fit: Title IV-A (well-rounded education, technology), Title III (English
  learners, for Okiri's English track), Title I where it supports the plan [S via Mango].
- **Count students per language enrolment, not whole-school enrolment.** A school licence covers
  the students in language classes; this is fairer than Newsela-style per-building counts and is
  easier to sell.

**Okiri's education plans (v2).** These replace §4.1. All are sold on the web or by invoice
(guideline 3.1.3(c)), with no Apple commission. Card payments pay Stripe 4.1%; invoices about 1%.
Student variable cost is $0.35 a month in term over 10 months (§4.2). 70% of the talk pool is used
[I]. A teacher's own Unlimited costs about $87 a year.

| Plan | Price | Includes | Profit a year (own pipeline) | Margin (own / Agents) |
|---|---|---|---|---|
| **Teacher** | **$699 a year** (or $69.99 a month in term, web) | The teacher's own **Okiri Unlimited**; **1 class of up to 35 students**; **10 talk min per student a month pooled** (350); assignments, minutes plans, dashboard, class space (§0b.9) | **$334 = $27.80 a month** | 48% / 28% |
| Extra class | +$449 a year | 35 more students, +350 pool min | $211 | 47% / 16% |
| **School** | **$20 per language student a year, minimum 150 ($3,000)** | Unlimited teachers (each with Okiri Unlimited); 10 talk min a student a month pooled; admin view; CSV rostering; signed NDPA | 300 students: **$3,059** ($10.20 a student) | **51%** / 31% |
| **District** | **Quote; list $15 a student a year (2,000+), $13 at 5,000+** | School + Clever/ClassLink/Google rostering, SSO, data export, success manager | 2,000 students: **$12,292**; 5,000 at $13: ≈ $24,300 | **41% / 37%**; Agents 14% / loss |
| Speaking+ add-on | +$8 a student a year | +20 talk min a student a month (30 in all) | 300 students: $1,234 | 51% / loss on Agents |
| Okiri Kids classroom (under 13) | $10 a student a year | Kids content, homework, no talk, no AI chat | 300 students: $1,370 | 46% |
| **Pilot** | Free, 6 weeks, up to 3 classes / 100 students | 5 talk min a student a month | cost ≈ $210 a pilot | converts by PO |
| Higher ed / language schools (adults) | $179 a learner a year, minimum 10 (quote, later) | Plus level | | |

**Reading it.**
- **Education runs only on the own pipeline.**
  - On Agents, districts drop to 14% or lose money.
  - On the own pipeline every plan clears the education floors from §4.2: **≥ $15 a month a teacher
    licence** and **≥ 35% margin** on school and district deals.
- **School went from $12 to $20 and district from $8 to $15** because v2 includes real speaking (10
  min a student a month). That is something a $5–15 content platform does not do. The price is still
  inside the market band.
- **Discount levers, in order:**
  1. multi-year (3 years: −10%);
  2. volume (5,000+: $13);
  3. co-op pricing;
  4. never below **$12 a student** with talk included.
- **Teacher licence vs Duolingo's free tier:** free is ending on 31 July 2027. Before then, lead with
  what Duolingo for Schools never did: speaking practice with analysis, real video, minutes-on-task
  reporting.

**The pitch for schools (unique value):**
> **Every student gets a speaking partner.** In Okiri, each student talks with Kiri or plays real
> scenarios (order lunch in Paris, ask for directions in Port-au-Prince). The characters answer like
> real people, in a natural native voice. After every call the student gets a recap: grammar by
> concept, better phrases, new words, pronunciation.
>
> **The teacher sees what matters:** minutes by skill against the plan, mastery by concept, level
> over time, who is falling behind. No transcripts to wade through.
>
> **Real language, at each student's level:** native video with captions, news and stories rewritten
> for their level, whole books, rhymes and tales from the culture.
>
> **Languages nobody else teaches well:** Haitian Creole, Swahili, Somali, Lingala, Yoruba, Twi and
> more, for heritage-language programmes in Boston, Miami, New York, Minneapolis and Houston.
>
> **Safe by default:** no ads, no selling or training on student data, a signed NDPA, teacher-run
> class spaces.
>
> **And when Duolingo for Schools closes in July 2027, your classes have a home,** with a free
> 6-week pilot.

**AI vendors and minors in schools.** Classroom mode for 13–17-year-olds is a service *directed at*
minors, so the vendor terms from kids spec §3.3 bite here too [V there]:

| Vendor | Rule | What school plans must do |
|---|---|---|
| **ElevenLabs** (voice, Agents, speech to text) | Experiences "directed at individuals under 18 are prohibited unless we have assessed and approved them" | **Ask for written approval now**, together with the Kids request (kids spec D3). Until it is given, sell school plans with talk to **18+ only** (higher ed, adult programmes); K-12 classes get everything except voice features |
| Google AI API | 18+, and not in a service "likely to be accessed by" under-18s | Never used in classroom mode or for moderating student content |
| OpenAI (via OpenRouter) | Under-13 personal data only with zero data retention; safeguards expected for teens | Teens: OK with safeguards; under-13 content never sent |
| Anthropic (via OpenRouter) | Organisations serving minors must add age checks, moderation, monitoring, COPPA statement, AI disclosure | OK for teen classroom features with those safeguards in place |
| Perplexity | Consumer terms bar under-13s; API silent | Never receives student content |
| Deepgram (speech to text) | Not checked this session | Check its terms for minors before routing student audio [I] |

### 0b.8 Web dashboards: okiri.app/teacher, /parent, /kids

**One web app on okiri.app, three areas, on the same backend as the app.** Teachers plan and
grade on laptops, and parents of Okiri Kids children need a place outside a Kids Category app.
So the dashboards are web-first; the iOS app keeps slim versions.

| Area | Who | What it shows and does |
|---|---|---|
| **/teacher** | Teachers, co-teachers; **school admins and district admins** in their own views | Classes, codes, rosters (CSV, later Clever/ClassLink/Google). **Assign homework:** lessons, packs, missions, stories, book chapters, Rhymes & tales, minutes plans by skill (§4.3). **Analytics:** minutes by activity vs plan, done/late, mastery by concept, level over time, at-risk flags, class talk-pool use. **What students use:** activity mix, items opened, time on task. **What students say:** speaking recaps (error concepts, better phrases, "how do I say" moments). Full transcripts are shown **only for assigned missions**, and only if the school turns that on and students are told. **Class space moderation** (§0b.9). CSV export. Admins add licences, seats, teachers, usage and invoices |
| **/parent** | The Okiri Family owner and adult members | Members, seats, invites, transfer, billing (US web checkout per D4). **Teens (13–17):** minutes and progress, shown to the parent by default and visible to the teen as "your parent can see your minutes and progress". **Adults:** only what they choose to share (§3.4). No access to anyone's chats or recordings |
| **/kids** | Parents of Okiri Kids children | The Kids parent area on the web: profiles, link codes and QR, time limits, quiet hours, content switches, homework, **aggregates only** (daily rollups, proven items, songs, stories), consent records, delete a child or the family. It reads the **Kids backend through the `kids-parent` API** (§3.5). No child data is copied into the main backend, and the web page loads no third-party scripts |

**What's needed:**
- **Auth.** The same adult accounts as the app: Sign in with Apple, Google, Microsoft (most schools
  run on Google or Microsoft), email magic link.
  - **MFA is required for teacher and admin accounts**, because they see student records.
  - Re-authentication before exports.
  - District SSO through Clever/ClassLink later (CL-10).
  - Students never use the web dashboards.
- **Roles and data access.**
  - Tables `orgs` (school, district), `org_memberships(org, user, role: school_admin | district_admin | teacher)`
    and `class_memberships(class, user, role: teacher | co_teacher | student)`.
  - **Row-level security:** a teacher reads only students in classes they teach, only during the
    enrolment term, and only class-scoped data.
  - **School seats are managed school accounts** in their own schema (§4.4). A consumer learner who
    joins a class with a personal account shares **only class-tagged activity and minutes**, never
    their private Kiri chats.
  - Dashboards read **rollups** (`class_daily_rollups`, `student_concept_mastery`, minutes by
    activity from CL-3), not raw events.
  - Every view of a student's record writes to `data_access_log(actor, subject, scope, at)`.
  - Okiri support gets break-glass access only, logged and time-limited.
- **Privacy and law** ([I] unless noted):
  - **FERPA:** Okiri acts as a school official. Teachers see records under a legitimate educational
    interest; parents' inspection rights go through the school.
  - **COPPA:** under-13 students only through Okiri Kids classroom mode, on school authorisation for
    the educational purpose; Kids parents get aggregates only.
  - **State student-privacy laws:** no ads, no non-school profiling, deletion. New York Ed Law 2-d
    needs a Parents' Bill of Rights in the contract; several states (e.g. Illinois) need published
    vendor lists and short breach-notice windows.
  - **Age-appropriate design codes** (Maryland in force; Vermont from 1 January 2027; California
    partly enjoined after the March 2026 Ninth Circuit ruling; Nebraska, South Carolina) [S]: a
    visible signal to the young person when an adult can see their activity, high-privacy defaults,
    no engagement nudges.
  - **UK/EU schools:** a GDPR Article 28 processor agreement and a DPIA.
- **Accessibility:** WCAG 2.1 AA and a VPAT. Public schools now have to make the web content they
  use accessible under the ADA Title II rule [I].
- **Security:**
  - a strict content-security policy;
  - no third-party analytics on any dashboard;
  - encryption at rest and in transit;
  - a SOC 2 Type II plan at district scale.

**Effort** (one full-stack engineer, weeks [I]):

| Package | Size | Weeks | Notes |
|---|---|---|---|
| WD-1 Web app shell on okiri.app: auth, design tokens, i18n | M | 2 | Hosting about $20–50 a month [I] |
| WD-2 Orgs, roles, RLS policies, MFA for staff, access audit log | M | 2 | Before any student data shows |
| WD-3 Reporting rollups and API | M | 2 | Builds on CL-3 minutes accounting |
| WD-4 **/teacher**: classes, codes, CSV, assignments, analytics, recaps, export, moderation queue | L | 4–5 | Replaces the in-app CL-4 as the main teacher surface |
| WD-5 School and district admin views (licences, seats, usage, invoices) | M | 2–3 | With CL-6 |
| WD-6 **/parent** (Family) | M | 2 | With FM-1/FM-2 |
| WD-7 **/kids** (Kids parent area on the web) | M | 2 | After Kids waves K3–K4 |
| WD-8 Privacy and accessibility pack: NDPA and state exhibits, NY Parents' Bill of Rights, VPAT, DPIA, retention and deletion jobs | M | 2 + counsel | Before the first school (with CL-7) |
| **Total** | | **≈ 18–20** | **First paying teachers: WD-1–4 + WD-8 ≈ 12 weeks** |

**Kids impact:** /kids is the only place a Kids parent manages things on the web. It reads only the
Kids backend's aggregates through the `kids-parent` API, and it needs a parent login, never a child's.

### 0b.9 Social features, starting in the classroom

**Principles:**
1. **Social starts inside a teacher's class:** a closed group of known people with a responsible
   adult watching.
2. **Sharing things comes before free text.** Okiri's items (cards, clips, stories, recaps) are
   safer to share than open messages, and sharing them is itself practice.
3. **No strangers, no discovery, no random or anonymous chat.** Apple guideline 1.2 says apps used
   for "random or anonymous chat" "do not belong on the App Store" [V].
4. **No private channels between minors, or between an adult and a minor,** unless a teacher opens
   one for a task and can see it.
5. **Everything is moderated twice:** automatically, then by the teacher.

**Phase S1: the class space** (sold with Teacher, School and District plans):
- **Classmates.** Each classmate shows a name set by the teacher (first name + initial, or a
  nickname) and an avatar from our set. **No photos.** No public rankings; any challenge counts
  **team minutes**, not individual scores.
- **Class wall.**
  - The teacher posts.
  - Students share **structured items**: a word or phrase card, a vetted feed video, a story or book
    excerpt, a recap highlight ("I learned *tu veux dire*"), a finished-mission badge.
  - 13+, if the teacher allows: a short "say it" voice clip, deleted at term end.
- **Send to a classmate:** a card, a pack, or a challenge ("Can you say this?").
- **Reactions:** target-language phrase stickers ("Bravo !", "Trop fort !"), which are learning
  in themselves.
- **Class chat** (13+ only):
  - the teacher switches it on, with time windows (school hours by default);
  - a "target language only" mode, with an optional "help me say it" from Kiri;
  - slow mode;
  - no links, images or files at first.
  - The teacher sees everything, and a banner tells students "Your teacher can see this space".
- **Direct messages between students: off.** A teacher can open **pair or group chats for a task**
  (13+). They are visible to the teacher and close when the task ends.
- **Teacher and student messages** stay in the class space, visible to co-teachers and admins. No
  private one-to-one adult–minor channel.

**What's allowed, by age:**

| Feature | 13–17 (Okiri classroom) | Under 13 (Okiri Kids classroom) | Adults 18+ (consumer, later) |
|---|---|---|---|
| See classmates | Teacher-set name, set avatar | Nickname from a teacher-approved list, set avatar; no presence or "online now" | Friends only (S4) |
| Share items to the wall / a classmate | Yes | Yes, **teacher approves before others see it** | Yes |
| Free-text messages | Class chat if the teacher enables it; filtered | **None**. **Templated messages only** (a fixed target-language phrase list) and stickers | Yes, with filters |
| Voice clips | Teacher option, deleted at term end | **None** (on-device practice only) | Yes |
| Direct messages | Only teacher-opened task chats | **None** | Friends only |
| Photos, links, files | No | No | Later, filtered |
| AI on their messages | Own-hosted moderation; Kiri's "help me say it" through a provider that allows teens with safeguards | Own-hosted moderation on templated choices only; **no AI vendor ever sees a child's content** | Same as the app |

**Moderation:**
1. **Before posting** (on device and server):
   - word lists per language, built with native reviewers;
   - a personal-data detector (phone, email, address, social handles, "meet me", URLs);
   - link and image blocking, rate limits, repeat detection.
2. **A classifier** for bullying, sexual content, self-harm, hate and grooming signals, on an
   **own-hosted open-weight model**. That keeps students' messages away from third-party AI vendors
   and their minimum-age terms (§0b.7).
   - The cost is about $0.0001 a message on the speech worker's GPU [I].
   - An uncertain message is **held for the teacher**, not posted.
3. **The teacher's queue:** approve, remove, mute a student (a day or the term), close the chat,
   export an incident.
4. **Okiri trust and safety** handles escalations:
   - **self-harm:** help resources shown to the student, and the teacher or the school's safeguarding
     lead alerted per the DPA;
   - credible threats go to the school;
   - **child sexual abuse material:** report to NCMEC's CyberTipline and preserve, as US law requires
     of providers [I].
5. **Report and block on every item and message** (Apple 1.2 [V]):
   - two reports from different students hide an item until reviewed;
   - blocking a classmate hides their items and messages;
   - contact details and response times are published.

**Data retention:**
- Class messages and shared items are deleted **30 days after the class or term ends**; a school can
  shorten this.
- Voice clips are deleted at term end.
- Reports and moderation actions are kept 1 year, or as the DPA says.
- Nothing is used for training.
- On request, everything is exported to the school (it is part of the education record under FERPA).

**Rules this design follows** ([I] unless noted):
- **Apple:**
  - 1.2 (filter, report, block, contact; no random or anonymous chat) [V];
  - 5.1.4(b): apps that let minors chat must comply with children's privacy laws [V];
  - Okiri stays rated 13+, which covers social features (`docs/app-store-submission-kit.md` §3).
- **COPPA:** under-13 free text would be personal information, so it is not offered.
- **FERPA:** class content belongs to the school's record.
- **Age-appropriate design codes:**
  - US states (§0b.8) [S] and the UK Children's Code: high-privacy defaults, no engagement nudges, a
    visible signal when adults monitor.
- **UK and EU:**
  - **UK Online Safety Act:** class chat makes Okiri a user-to-user service there, so selling to UK
    schools needs the children's risk assessment and safety duties first.
  - **EU DSA Article 28** applies if Okiri becomes an online platform.
- **Conflict with the Kids spec.** Kids spec §5.10 says "no social features" for Okiri Kids. The
  templated, teacher-approved class space for under-13s is a **narrow exception for classroom mode
  only**. It is an owner decision (V12), and needs Apple (Kids Category, 1.3) and the lawyer to
  agree first. Without it, under-13 classes get no social layer.

**Extending it to consumers, later and in order:**
- **S2 Family space:** family members share items. Adults can send messages; kids use templated
  messages only.
- **S3 Friends by code (13+):** add someone only with an invite code or QR exchanged in person.
  - Share items, challenges, co-op goals.
  - **13–17 can only connect with other 13–17s and with family.**
  - Text chat for adult friends; filtered chat for teen friends.
- **S4 Adults-only study circles and language exchange (18+):** this needs age assurance (Apple's
  Declared Age Range API plus signals), verified accounts and staffed moderation. Never open to
  under-18s.
- **Never, for anyone:** random matching, public profiles of minors, location, follower counts for
  minors.

**Packages:**

| Package | Size | When |
|---|---|---|
| SC-1 Class space: roster cards, wall, structured items, reactions, send-to-classmate | M | With CL-4 / WD-4 |
| SC-2 Moderation pipeline: lists, personal-data detector, own-hosted classifier, hold queue | L | Before SC-1 ships |
| SC-3 Report, block, teacher tools, incident export, trust-and-safety console | M | With SC-1 |
| SC-4 Class chat and task chats (13+), time windows, target-language mode | M | After 20 classes use SC-1 |
| SC-5 Kids classroom social: templated phrases, stickers, teacher approval | M | After V12, Apple and lawyer |
| SC-6 Retention and deletion jobs, school export | S | With SC-1 |

### 0b.10 Vendor volume, and changes this implies elsewhere (next wave, not made here)

**ElevenLabs volume.** At 10k payers on a 30/45/25 plan mix, average live talk is about 104 minutes
a payer a month: **about 1.04M minutes**. That is ≈ 374M characters of low-latency speech a month,
≈ **$15,000 at list**. This is Enterprise-quote territory: negotiate a committed-volume rate (target
≥ 30% off [I]) before 5k payers. Keep live talk on its own API key and budget, apart from marketing
(D12).

**Changes elsewhere:**
- **`docs/monetization-spec.md` §3:**
  - three tiers and their products: `okiri.essential.{monthly,annual}`, `okiri.plus.{…}`,
    `okiri.unlimited.{…}`, `family.{…}`, `family.unlimited.{…}`;
  - group levels, from the top: Family Unlimited, Unlimited, Family, Plus, Essential;
  - delete the "premium voice minutes" row;
  - the "unlimited" wording exception for Unlimited only (§0b.4).
- **`CONFIG.allowances`** (MZ-6):
  - `talk_minutes_month` = 30 / 120 / null;
  - `talk_fair_use_minutes_month` = 600;
  - `talk_after_fair_use_minutes_day` = 10;
  - `talk_agents_first_minutes_month` = 60;
  - `family_unlimited_fair_use_minutes_month` = 1000;
  - Unlimited's higher book, journal and read-aloud caps (§0b.5);
  - `trial.unlimited.talk_minutes` = 60.
- **`talkRoute.<lang>`:** the default becomes `own` (V3).
- **`docs/costs-and-pricing.md`:** the per-minute route table (§0b.2).
- **`docs/okiri-kids-spec.md` §5.10:** the proposed classroom exception (V12), only if decided.
- **Packages added:** WD-1…WD-8 (§0b.8), SC-1…SC-6 (§0b.9). CL-4's teacher dashboard moves to WD-4.

## 0. Recommendation summary

*v1 reference: prices, plans, Family and Classroom here are superseded by §0b; unit costs and
mechanics still apply.*

**Prices (US storefront, group A).**

| Plan | Price | Profit per paying user per month (10k subs, Apple 15%, payer mix) |
|---|---|---|
| Free | $0: the feed, YouTube videos and captions, a small cached taste | −$0.11 a free user |
| **Okiri (one paid tier)** | **$29.99 a month · $239.99 a year** ($20/mo) | **$16.16 monthly** ($14.52 at 1k; $19.13 on US web; $11.66 at 30%) · **$7.67 annual** (≈ $92 in year one) |
| Talk pack (consumable) | 60 min $9.99 · 180 min $24.99 | +$3.39 / +$6.99 per 60-min pack (Agents / own talk) |
| **Okiri Family** | **3 seats $49.99/mo or $399.99/yr; +$9.99/mo (+$79.99/yr) a seat, up to 8**; adult or Okiri Kids seats; parent owns and assigns | **$22.05 per family** ($7.35 a seat); own talk $29.25 |
| Okiri Kids alone | $19.99/mo or $119.99/yr, up to 5 children (Family Sharing on) | $14.89 monthly; $6.40 annual |
| **Teacher licence** | **$599/yr**: 1 teacher + 35 students; +$399 a class | **$15.85 a licence** (own talk $25.45) |
| School / District | **$12** / **$8 (quote)** per student per year | 34% / 39% margin (district needs own-pipeline talk) |

**What the numbers say.**
- **The $15 floor holds at $29.99 monthly** (15% or US web; typical user $15.62, mix $16.16).
  **$24.99 holds it only with own-pipeline talk** or the web; **$19.99 never does.**
- **No discounted annual plan holds $15 a month**; $239.99 earns less per month but more per customer.
  Recommend judging the floor per cohort lifetime (owner D3).
- **Live talk is 50–75% of a payer's cost** now that ElevenLabs Agents runs calls ($0.085 a minute vs
  $0.025 on the own pipeline). Pooled allowances (60 talk min, 50k natural-voice characters, 60 book
  chapter-levels), a **$8.50 monthly cost ceiling** and Talk packs keep heavy users at or above the floor.
- **Plus/Max collapse into one tier.** The two-tier case was heavy-voice risk; allowances, the ceiling and
  consumable packs handle it more simply at a premium price.
- **Family:** our own seat plan (Family Sharing off), because Apple's sharing has no per-seat price and
  can't cover Okiri Kids. The floor holds **per family**, not per seat ($9.99 seats net $8.49).
- **Classroom:** sold on the web/invoice (guideline 3.1.3(c)); floors for schools are $15 a licence and
  ≥ 35% margin, not $15 a student.
- **Content:** the owner's planned volume costs **$650–1,530/month for 6 accounts and $4,800–11,200 for
  44**, 78% of credits being generated video. Lean production (asset library, budget image model, hero-only
  video, 4 shorts/day, long-form 2/week, half-price voice for low-stakes lines, library audio reuse,
  annual plans) cuts it **84–90%**: **launch budget ≈ $430 (cap $500), scale ≈ $2,500 (cap $2,500)**.

**Owner decisions:** §6.1 (v2, 13 items) and §6.2 (v1, with status). The three that move the most money: the price ($29.99 vs $24.99),
the talk route (Agents vs own pipeline), and the content volume (lean vs planned).

## 1. Unit economics per paying user per month

### 1.1 What the store keeps

| Channel | Rule | Net of $29.99 monthly | Tag |
|---|---|---|---|
| App Store, Small Business Program | 15% for developers with up to $1M proceeds in the prior calendar year, and new developers; "the standard commission rate will apply to future sales" once $1M is passed in the current year | $25.49 | [V] developer.apple.com/app-store/small-business-program |
| App Store, standard | 30% in a subscriber's first year, 15% after it | $20.99 (year 1) | [I]: the SBP page does not state the standard rate; confirm in App Store Connect |
| App Store, 10% | The SBP page says "for subscriptions after their first year, Apple will offer a further reduced commission of 10%" in a sentence that also names EU alternative terms; the scope is ambiguous | $26.99 | [V] text, [I] scope |
| US web purchase (link-out) | US storefront apps may include "buttons, external links, or other calls to action" to other purchase methods without an entitlement (guidelines 3.1.1(a), 3.1.3) | $28.46 with Stripe | [V] developer.apple.com/app-store/review/guidelines |
| Stripe on that web purchase | 2.9% + $0.30 a domestic card, Billing 0.7% of subscription volume, Tax Basic 0.5% (model: 4.1% + $0.30). Managed Payments (merchant of record) is 3.5% a transaction | | [V] stripe.com/pricing |

**Status of the US link-out (verified today).** Apple's FY2026 10-K: the 2025 injunction barred "any
commission or any fee on purchases that consumers make outside an app"; on 11 December 2025 the Ninth
Circuit upheld it in part and held "the Company can charge some commission on link-out purchases", and
remanded to the district court; on 30 June 2026 the Supreme Court granted Apple's petition on the
contempt standard [V] sec.gov Apple 10-K FY2026, Item 3. No remand order setting a fee was found [I].
**Read: link-out is allowed today, a fee (cost-based, per the Ninth Circuit) may come back, and the
Supreme Court could change the picture in 2027.** Build the web checkout behind a remote flag
(`paywall.webCheckout.us`), and price the web plan so it still pays if a fee of 10–15% returns.

**The $1M line matters early.** 10,000 subscribers at about $20 net a month is about $2.4M a year, so
the Small Business Program ends inside year one at that scale: first-year subscriptions then pay
30% [I]. At 10k and 50k, read the 30% column for new subscribers and 15% for renewals.

### 1.2 Per-user variable cost under the decided voice stack

`docs/costs-and-pricing.md` priced a routed stack with Azure-class voices. Since then the owner decided
**ElevenLabs is the voice** (shared lines in the standard model, cached; per-learner and live in the
half-price low-latency model) and **live calls run on ElevenLabs Agents** where the language is
accepted (`docs/redesign-pass3-notes.md`, 8 December). That raises the two voice lines:

| Unit | Price | Tag |
|---|---|---|
| ElevenLabs TTS, standard model | $0.08 per 1,000 characters | [V] elevenlabs.io/pricing/api |
| ElevenLabs TTS, low-latency half-price model | $0.04 per 1,000 characters | [V] same |
| ElevenLabs Agents, connected minute | $0.08 a minute ($0.16 burst above the concurrency limit); same on every plan; own LLM is billed by us | [V] same |
| **Live talk minute, Agents path** | $0.08 + about $0.005 of our LLM = **$0.085** | [I] from [V] |
| **Live talk minute, own pipeline** (Deepgram $0.0058 + LLM + 360 characters of half-price TTS $0.014) | **about $0.025** | [I] from [V] in costs doc §1.4 |
| Per-learner rewrite with checks | $0.0014 | [I] costs doc §3.1 |
| Book chapter-level (rewrite + judge) | about $0.015 | [I] read spec §3.6 |
| Spoken journal / web search (after cache) | $0.034 / $0.005 | [I] costs doc |
| Pronunciation | no vendor fee (own scorer); worker compute about $0.02 a user | [I] |

Monthly usage per persona is the costs doc's (§3.1), times 30. **Allowances** (§1.4) cap the
expensive lines. Light = 10 min/day, typical = 30, heavy = 90.

| Persona | Uncapped, Agents path | Uncapped, own pipeline | **Capped, Agents path** | Capped, own pipeline | of which live talk (capped, Agents) |
|---|---|---|---|---|---|
| Light | $2.32 | $1.42 | **$2.32** | $1.42 | $1.28 (15 min) |
| Typical | $13.39 | $6.19 | **$8.29** | $4.69 | $5.10 (60 min cap; wants 120) |
| Heavy | $40.44 | $18.84 | **$10.46** | $6.86 | $5.10 (60 min cap; wants 360) |
| Payer mix 20 / 50 / 30 | | | **$7.75** | $4.69 | |

**Live talk is now 50–75% of a paying user's cost.** Everything else (rewrites, scenes, Kiri text,
glosses, journals, search, books) is $2–5 a month even for a heavy user once capped.

### 1.3 Fixed costs per subscriber

| Monthly fixed [I] | 1k subscribers (~2k daily users) | 10k (~20k) | 50k (~100k) |
|---|---|---|---|
| Infrastructure, shared originals, transcripts, speech worker (costs doc §3.4, interpolated) | $520 | $2,220 | $6,800 |
| Content production budget (§5.5) | $500 | $1,000 | $2,500 |
| Tools (posting, newsletter, monitoring, Apple fee) | $300 | $600 | $1,500 |
| Native reviewers (books audit, language checks) | $1,000 | $3,000 | $6,000 |
| **Per subscriber** | **$2.32** | **$0.68** | **$0.34** |
| Plus acquisition burn: open week and trial ($0.49 a start, 8% conversion, spread over ~8 months) and free users at $0.11 | $0.90 | $0.90 | $0.90 |
| **Fixed per subscriber, total** | **$3.22** | **$1.58** | **$1.24** |

Salaries and paid ads are excluded: the floor is "contribution per user", before people and media spend.

### 1.4 Profit per paying user per month (net − variable − fixed), Agents path

Payer mix 20 / 50 / 30 light / typical / heavy, capped. Own-pipeline talk adds about **$3.06** to every
"Mix" cell. Annual proposals: $199.99 and $239.99 (both 33% off the monthly price).

| Price | Channel | Net | Light | Typical | Heavy | **Mix @1k** | **Mix @10k** | **Mix @50k** |
|---|---|---|---|---|---|---|---|---|
| $19.99 / mo | Apple 15% | $16.99 | $13.09 | $7.12 | $4.95 | $6.02 | $7.66 | $8.00 |
| | Apple 30% | $13.99 | $10.09 | $4.12 | $1.95 | $3.02 | $4.66 | $5.00 |
| | US web | $18.87 | $14.97 | $9.00 | $6.83 | $7.90 | $9.54 | $9.88 |
| $24.99 / mo | Apple 15% | $21.24 | $17.34 | $11.37 | $9.20 | $10.27 | $11.91 | $12.25 |
| | Apple 30% | $17.49 | $13.59 | $7.62 | $5.45 | $6.52 | $8.16 | $8.50 |
| | US web | $23.67 | $19.77 | $13.80 | $11.63 | $12.70 | $14.34 | $14.68 |
| **$29.99 / mo** | Apple 15% | $25.49 | $21.59 | **$15.62** | $13.45 | $14.52 | **$16.16** | **$16.50** |
| | Apple 30% | $20.99 | $17.09 | $11.12 | $8.95 | $10.02 | $11.66 | $12.00 |
| | US web | $28.46 | $24.56 | **$18.59** | **$16.42** | **$17.49** | **$19.13** | **$19.47** |
| $199.99 / yr | Apple 15% | $14.17 | $10.27 | $4.30 | $2.13 | $3.20 | $4.84 | $5.18 |
| | US web | $15.96 | $12.06 | $6.09 | $3.92 | $4.99 | $6.63 | $6.97 |
| **$239.99 / yr** | Apple 15% | $17.00 | $13.10 | $7.13 | $4.96 | $6.03 | $7.67 | $8.01 |
| | Apple 30% | $14.00 | $10.10 | $4.13 | $1.96 | $3.03 | $4.67 | $5.01 |
| | US web | $19.15 | $15.25 | $9.28 | $7.11 | $8.18 | $9.82 | $10.16 |

Light/typical/heavy columns are at 10k. **Where the $15 floor holds:**
- **$29.99 monthly at 15% or on the web** (mix $14.5–19.5; typical ≥ $15.6). With own-pipeline talk,
  also at 30% (mix $14.7–15.1).
- **$24.99 monthly only on the web with own-pipeline talk** (mix $15.8–17.8), or at 15% with own
  pipeline at 10k+ (mix $15.0–15.3). With Agents it misses by $3–5.
- **$19.99 never** holds it (best: $13 on the web with own pipeline). That is why "not under $19.99"
  is right, and why $19.99 cannot be the main price.
- **No annual price with a real discount holds $15 a month.** $299.99 a year (17% off) with own-pipeline
  talk is the lowest that does (mix ≈ $15.0 at 10k, 15%).

**Why still sell annual at $239.99.** The floor is a monthly measure; the business runs on lifetime
profit. A monthly subscriber stays about 4–5 months [I] (≈ $65–75 profit at $29.99, 15%); an annual
subscriber pays 12 months up front (≈ $90 profit at $239.99) and renews at 15% commission. Annual
subscribers also use less after month three [I], which this table ignores. Recommend measuring the
floor as **lifetime profit ≥ $15 × months paid** per cohort, not per month per plan.

### 1.5 Caps that guarantee the floor for heavy users

Per-user budget = net − fixed − $15. At $29.99 / 15% / 10k that is **$8.91** of variable cost a month;
on the web **$11.88**; at 30% **$4.41**. The allowances below keep a heavy user at $10.46 (Agents) or
$6.86 (own pipeline); one more control closes the gap.

| Fair-use allowance (per paying learner, per month, pooled not daily) | Included | Cost at the cap | After the cap |
|---|---|---|---|
| Live talk (Kiri calls, Talk scenes) | **60 min** (shown as "60 talk minutes") | $5.10 Agents / $1.50 own | Text chat; or a **Talk pack** (consumable IAP): 60 min $9.99 (net $8.49; cost $5.10 / $1.50) |
| Natural voice read-aloud (per-learner text) | **50,000 characters** (~55 min of audio) | $2.00 | Device voice; shared (cached) audio stays free |
| Book chapters rewritten on demand | **60 chapter-levels** | $0.90 | Nearest ready level, then the original |
| Per-learner rewrites (news, discover) | 300 | $0.42 | Shared level version |
| Spoken journals | 20 | $0.68 | Written journal |
| Web searches | 90 | $0.45 | Library and YouTube only |
| Text scenes, Kiri text, glosses, reviews, lessons, feed | no visible cap (abuse limits only) | < $1 | |
| **Hard ceiling**: estimated variable cost per user per month (from the `api_usage` ledger) | **$8.50** at $29.99; $6.00 at $24.99 | | Expensive lines fall back for the rest of the month; Talk packs still work |

Config keys (app/backend, next to `CONFIG.allowances` from MZ-6): `allowances.<plan>.talk_minutes_month`,
`.natural_voice_chars_month`, `.book_chapter_levels_month`, `.rewrites_month`, `.journals_month`,
`.searches_month`, `.cost_ceiling_usd_month`, and `talkRoute.<lang>` = `agents` | `own`.

**The single biggest lever is the talk route.** Moving live talk from Agents ($0.085) to the own
pipeline ($0.025) adds $3.06 a payer a month and turns $24.99 into a $15 price. The decided routing
already uses the own pipeline where Agents rejects the language; measure both by ear and latency for
two weeks in the beta, then route by language.

## 2. Competitor price check and positioning

US App Store unless noted. [V] = read today on the page given; "[V] MS" = read today on the App Store
listing by `docs/monetization-spec.md` §2 (same date); [S] = search summary; [I] = inferred.

| Product | Monthly | Annual | What you get | Tag |
|---|---|---|---|---|
| Duolingo Super | $12.99 (also $9.99) | $79.99 / $83.99 / $95.99; $119.99 (likely family) | Ad-free, unlimited hearts; no AI tutor | [V] apps.apple.com id570060128 (IAP list; periods not labelled) |
| Duolingo Max | about $29.99 | about $167.99; family about $239.99 | AI roleplay, video call, explanations | [S] (not in the listing's top IAPs) |
| Babbel | $17.99 (one language) | $107.99 all languages; $89.99 one language | Lessons, some speech | [V] MS |
| Busuu | $23.49 | $138.99–139.99 | Lessons, AI conversation in Premium Plus | [V] MS |
| Rosetta Stone | 3 months $44.99 (≈ $15/mo) | $109.99 unlimited languages; lifetime-style "5 levels" $199.99 | Immersion lessons, speech | [V] apps.apple.com id435588892 |
| Pimsleur | $19.99 one language; $20.99 All Access | $164.99 All Access | Audio course, some AI | [V] MS |
| Lingopie | $13.99 | $83.99 (also $71.99, $59.99) | TV shows with captions | [V] MS |
| Speak | Premium $17.99; Premium Plus $39.99 (also $29.99) | $83.99; Premium Plus $164.99 | AI speaking tutor | [V] MS |
| Praktika | $9.99 (also $6.99) | $49.99 / $99.99 / $139.99 | AI avatar tutor | [S] App Store via search |
| italki (human) | $4–60 an hour; a 30-min lesson typically $4–10 | | Human tutor | [V] italki.com/en/teachers/english |
| Preply (human) | from $3; average $17 a class; 50-min lessons $25–90 shown | | Human tutor | [V] preply.com/en/online/spanish-tutors |

**Where $24.99–29.99 sits.** Monthly, it is at the top of app pricing: level with Duolingo Max (~$29.99),
Speak Premium Plus ($29.99–39.99) and above Busuu ($23.49) and Pimsleur ($19.99–20.99). Annually,
$239.99 is **$70–130 above** Duolingo Max (~$168) and Speak Premium Plus ($165) and twice Babbel or
Rosetta Stone. Against humans, one 30-minute italki or Preply lesson a week costs $16–70 a month.

**What justifies it (say these on the paywall):**
1. **Far more real content** than any app: a feed of native video with captions, news and discover
   stories rewritten at your level, whole books at your level, Rhymes & tales, lessons, scenarios.
2. **A speaking partner every day** (60 talk minutes a month included) plus an analysed recap after
   every call: Speak Premium Plus and Duolingo Max sell this alone at the same price.
3. **Languages nobody else teaches well** (Lingala, Haitian Creole, Swahili, Twi, Somali…), for
   diaspora families who pay $30+ for a single tutor hour.
4. **Proof of progress** (level over time, proven words).

**Conversion risk.** Trial-to-paid falls as price rises; the costs doc assumed 8–12% at $11.99–24.99
[I]. If $29.99 converts at 6% and $19.99 at 9% [I], revenue per trial start is $1.80 vs $1.80: a tie
on revenue, but at $19.99 no user clears the $15 floor (§1.4). So test price, but hold the floor.
Monthly-only shoppers will compare with Duolingo Super at $12.99: Okiri should not chase them.

**Recommendation.**
- **Free tier + one paid tier ("Okiri", $29.99 a month, $239.99 a year)**, replacing Plus ($11.99) and
  Max ($24.99) in `docs/monetization-spec.md`. One tier is simpler to sell at a premium price, and the
  heavy-user risk that justified two tiers is now handled by pooled allowances, the cost ceiling and
  Talk packs (consumables: the heavy user pays for what they cost, and only they pay).
- **Talk packs:** 60 min $9.99; 180 min $24.99 (cost at Agents $15.30, own $4.50).
- **Trial:** keep the decided two-step (open week, then a 7-day StoreKit trial on annual). At $29.99 a
  short, full trial is what sells; do not lengthen it.
- **Annual discount:** 33% ($239.99, "$20 a month"). Show annual first; the monthly price anchors it.
- **Launch pricing:** "Founding member" annual at **$199.99 for the first year** for the first 60 days
  after launch (a StoreKit introductory pay-up-front offer, renews at $239.99). It meets "not under
  $19.99" only as $16.67 a month equivalent, so it is an owner decision (D2); the alternative is no
  launch discount and partner offer codes only.
- **US web checkout** at the same price with a small bonus (e.g. one Talk pack) rather than a lower
  price: Apple's rules allow telling users about a lower price, but a lower web price trains users to
  leave the in-app path and invites a future fee fight. Owner decision D4.
- **Regional prices** stay as `docs/monetization-spec.md` §12 with Lite allowances; the floor applies
  to storefront group A (US, Canada, UK, EU, Australia), where the diaspora buyers are.

## 3. Family plan

### 3.1 Design

- **Okiri Family: 3 seats for $49.99 a month or $399.99 a year; each extra seat +$9.99 a month or
  +$79.99 a year, up to 8 seats.** A seat is either an adult Okiri account or an Okiri Kids child
  profile. One parent account owns the plan, pays, and assigns seats.
- **Pooled allowances:** talk minutes are pooled for the family (120 a month for 3 seats, +30 per
  extra adult seat); other allowances are per adult seat. Kids seats have no AI chat and use cached
  audio, so they draw on nothing metered.
- **Okiri Kids alone** (no adult learner): **$19.99 a month or $119.99 a year** for up to 5 children,
  sold in Okiri Kids behind the parental gate with App Store Family Sharing on (a family plan by nature).

### 3.2 Pricing math against the floor

Per-seat costs: adult typical capped without talk $3.19 (talk pooled separately); kid seat **$0.40**
variable [I] (offline packs 0.5 GB a month of egress ≈ $0.05, events, sync, a share of the kids backend)
plus $0.30 fixed; adult fixed $1.58 (10k scale). Apple 15%.

| Family | Net / month | Cost (Agents talk) | Profit per family | Per seat | Cost (own talk) | Profit (own) |
|---|---|---|---|---|---|---|
| 3 seats: 2 adults + 1 kid, 120 talk min used | $42.49 | $20.44 | **$22.05** | $7.35 | $13.24 | $29.25 |
| 3 seats: 1 adult + 2 kids, 60 min used | $42.49 | $11.27 | **$31.22** | $10.41 | $7.67 | $34.82 |
| + 1 adult seat (+$9.99) | +$8.49 | +$4.77 seat, +$2.55 for 30 more pool min | +$1.17 | | +$5.52 | +$2.97 |
| + 1 kid seat (+$9.99) | +$8.49 | +$0.70 | **+$7.79** | | +$0.70 | +$7.79 |
| Annual 3 seats ($399.99) | $28.33 | $20.44 | $7.89 | $2.63 | $13.24 | $15.09 |
| Okiri Kids alone, 3 children, monthly ($19.99) | $16.99 | $2.10 | **$14.89** | | | |
| Okiri Kids alone, annual ($119.99) | $8.50 | $2.10 | $6.40 | | | |

**Reading it.**
- **"$15 per user" cannot hold per seat at "+$10 a seat"**: a $9.99 seat nets $8.49. The floor holds
  **per purchase**: every monthly family clears $15 (a 3-seat family $22–31; own talk $29–35).
- Extra **kid** seats are the profitable ones; extra **adult** seats barely pay unless talk moves to
  the own pipeline. If adult extras are popular, price an extra adult seat at $14.99 (owner D6).
- Annual family at $399.99 is thin with Agents talk ($7.89); with own-pipeline talk it clears $15. Either $449.99 or own-pipeline talk.

### 3.3 App Store Family Sharing vs our own seat plan

| | App Store Family Sharing | Okiri seat plan (recommended for Okiri Family) |
|---|---|---|
| How | One subscription shared with up to 5 family members besides the purchaser [V] developer.apple.com (Supporting Family Sharing); members get their own transaction with `inAppOwnershipType = FAMILY_SHARED` [V] | Parent buys the Family product; seats are assigned to Okiri accounts by invite link or code, and to child profiles in the parent area |
| Seat pricing | None: one price, all members | Seat-count products in the same subscription group: `family.3`, `family.4` … `family.8`, monthly and annual; adding a seat is an upgrade to the next product (StoreKit has no per-seat quantity) [I] |
| Who can be a member | Only people in the purchaser's Apple family | Anyone the parent invites (a grandparent in another country, a co-parent in another Apple family) |
| Cross-app | Per app; does not unlock Okiri Kids by itself | The entitlement lives on the parent's Okiri account; both apps' servers check it [I]; Okiri Kids also sells its own IAP (guideline 3.1.1; 3.1.3(b) multiplatform) |
| Reversibility | "After you enable Family Sharing for an IAP, you can't turn it off" [V] | Seats can be reassigned (limit: one reassignment per seat per 30 days) |
| Use for | **Okiri Kids standalone** subscription | **Okiri Family** |

This replaces the "Family = Plus for up to 6 via Family Sharing, $149.99" line in `docs/monetization-spec.md`
§3.1 (D3): keep Family Sharing **off** on Okiri's Family products.

### 3.4 Parent controls in the parent's Okiri

A **Family** screen in the parent's Okiri (Profile → Family):
- **Members:** adults and children, seat status, invite/resend, remove, transfer ownership.
- **Per child:** level and progress (words and phrases proven, songs learned, stories finished; only
  what was proven, per the kids spec's no-"understood N%" rule), **usage** (minutes per day, days
  active per week, sessions, time of day), streak-free calendar view.
- **Assign:** lessons, rhymes, stories, word packs as **homework** with a due date; see done / not done.
- **Settings:** daily time limit (15 / 20 / 25 min defaults by band), quiet hours and bedtime, extra
  play on/off, microphone on/off, news on/off, interface language, learning languages.
- **Adults in the family** see only what the adult chooses to share (progress yes/no); no parental
  control over adults.

### 3.5 Linking a child's Okiri Kids to the parent's Okiri account

1. Parent, in Okiri: Family → Add a child → nickname, avatar, age band, languages. The child profile is
   created **in the Kids backend** through a parent-scoped call (the kids spec keeps child data in its
   own project; nothing child-related is stored in the main backend except a pointer and the seat).
2. Okiri shows a **6-digit link code and a QR**, valid 15 minutes.
3. On the child's device, Okiri Kids → parental gate → "Link to a parent's Okiri" → enter or scan.
   The device is bound to that profile; progress syncs.
4. The parent's Okiri reads **aggregates only** (daily rollups, proven items, assignment status) from
   the Kids backend through a `parent` API authorised by the parent's account token. No raw events,
   audio or free text cross.

**COPPA.** Okiri Kids aims for a v1 that collects no personal information from the child beyond
internal-operations identifiers (kids spec §2.3). Showing a child's usage to the parent, syncing across
devices and storing homework results is still collection tied to a persistent identifier, so **get
verifiable parental consent at linking** [I]: the 2025 amended rule (compliance by 22 April 2026) adds
knowledge-based questions, ID plus face match, and "text plus" (only where nothing is disclosed to
third parties) to the listed methods [V via kids spec §2.1, Federal Register 2025-05904]. Recommended:
a text-plus or email-plus confirmation to the parent account at linking, recorded with a consent
version; plus the direct notice, retention policy and deletion from the parent area. Whether the
App Store purchase itself can count as a payment-based consent method is lawyer question 3 of the kids spec.

### 3.6 Data model and API (outline)

Main backend: `families(id, owner_user_id, product_id, seats, status)`, `family_seats(family_id,
seat_no, kind: adult|kid, user_id|kid_profile_ref, assigned_at)`, `family_invites(code, family_id,
expires_at)`. Kids backend: `kid_profiles(id, family_ref, nickname, avatar, band, langs)`,
`kid_link_codes`, `kid_devices`, `kid_controls(profile, daily_limit_min, quiet_hours, flags)`,
`kid_daily_rollups(profile, day, minutes, sessions, items_proven, songs, stories)`,
`assignments(id, owner_ref, target_ref, kind: lesson|pack|story|rhyme|minutes, item_id, minutes_by_activity, due_at)`,
`assignment_progress(assignment_id, target_ref, status, minutes_done)`.
Functions: `family` (create, invite, accept, assign/remove seat, transfer), `kids-parent` (create child,
link code, list children, summary, controls get/set, assignments CRUD), `kids-link` (device redeems
code), entitlement derivation adds `family_seat` to `recompute_user_entitlement`.

### 3.7 Packages

| Package | Size | Contents |
|---|---|---|
| FM-1 Seat model and entitlement | M | Migration (families, seats, invites), `family.N` products in the group, derivation of seat entitlements, server tests |
| FM-2 Invites and seat management UI | M | Family screen, invite link/code, accept flow, seat reassignment |
| FM-3 Pooled allowances | S | Pool counters and cost ceiling per family in the allowance layer (MZ-6) |
| FM-4 Kids backend parent API | M | `kids-parent`, `kids-link`, rollups job, aggregates only |
| FM-5 Linking and consent | M | Link code/QR, parental gate flow in Kids, VPC (text/email plus), consent records, notices |
| FM-6 Parent dashboard and controls | M | Progress, usage, time limits, content settings in the parent's Okiri |
| FM-7 Homework | M | Assignments (shared with Classroom §4), child "Homework" path step, completion sync |
| FM-8 Kids standalone IAP | S | Okiri Kids subscription with Family Sharing on, behind the gate |

FM-4 to FM-8 wait for the Kids waves K3–K4 (`docs/okiri-kids-spec.md` §6.3).

## 4. Classroom mode

### 4.1 Licences and prices

| Licence | Price | Includes |
|---|---|---|
| **Teacher** | **$599 a year** (or $59.99 a month on the web during term) | 1 teacher (with their own full Okiri), **1 class of up to 35 students**, a class talk pool of 100 min a month, assignments, dashboard |
| Extra class | +$399 a year | 35 more students, another 100-min pool |
| **School** | **$12 per student per year**, minimum 100 students ($1,200) | Unlimited teachers and classes, a pool of 2 talk min per student per month, admin view, CSV rostering, a signed DPA |
| **District** | quote; target **$8 per student per year**, minimum 2,000 | School plus Clever/ClassLink/Google rostering, SSO, data export, priority support |
| Under-13 students | same seat price | Through **Okiri Kids classroom mode** (no AI chat, no talk, on-device speech) |

**Sold on the web or by invoice, not in-app.** Guideline 3.1.3(c): an app "only sold directly by you
to organizations or groups for their employees or students (for example ... classroom management
tools)" may let those users access purchases; "consumer, single user, or family sales must use
in-app purchase" [V] developer.apple.com/app-store/review/guidelines. So the Teacher licence must be
sold as an organisational licence (invoice, purchase order, or card on the web), and students sign in
with a class code. No Apple commission; Stripe 4.1% + $0.30 or invoice.

### 4.2 Economics

Student seat variable cost **$0.35 a month in term** [I]: lessons, packs and level versions come from
the shared library (cached), text scenes ~30 turns a month, glosses cached, pronunciation on the
worker, events and egress; no per-learner rewrites, no natural-voice reads beyond cached audio,
journals off by default. Ten paid months a year are assumed. Fixed support per class $5 a month [I].

| Licence (per month) | Revenue | Cost, Agents talk | Profit | Cost, own talk | Profit |
|---|---|---|---|---|---|
| Teacher, 35 students, 100 pool min used | $47.85 | $32.00 | **$15.85** | $22.40 | **$25.45** |
| Extra class | $31.86 | $23.71 | $8.15 | $17.71 | $14.15 |
| School, 300 students ($50 support) | $287.68 | $188.50 | $99.18 (34%) | $152.50 | $135.18 (47%) |
| District, 2,000 students at $8 ($100 support) | $1,279 | $1,023 | $255 (20%) | $783 | $495 (39%) |

**The consumer floor does not translate to schools.** "$15 per user" would mean $180 per student per
year; school prices are $5–40 (below). Use **two floors for education**: at least **$15 a month per
teacher licence** (met) and **at least 35% contribution margin** on school and district deals
(schools 34%, met at the line; districts only with own-pipeline talk, 39%, or a 1-min pool). **Price districts with own-pipeline talk or not below $8.**

**Edtech comparison** ([S] unless noted): Duolingo for Schools is free for teachers [I]; Edpuzzle Pro
Teacher $11.50 a month, or $13.75 billed annually; Quizlet teacher plan from $35.99 a year; Dinolingo
(kids languages) $499 a year for up to 50 students, down to about $0.50–0.83 a student a month at
district size; Little Sponges $40 per student per year or $800 for a class of 25; Rosetta Stone K-12
and Mango Languages are quote-only. Okiri's Teacher licence ($17 a student a year) sits mid-market,
with more content and speaking than any of them, and the school price ($12) sits under Little Sponges.
The free alternative (Duolingo for Schools) is the real competitor: lead with real video, speaking
recaps and minutes-on-task reporting, which it does not offer [I].

### 4.3 What the teacher controls

- **Classes and rosters:** create a class (language, level band, term dates) → a **class code** and
  link; students join with the code (13+ in Okiri, under-13 in Okiri Kids via the school's
  authorisation). CSV upload for schools. Later: **Google Classroom** (roster and assignment sync),
  **Clever**, **ClassLink**. Clever's terms forbid partners to charge schools extra for rostering
  through Clever; partners pay Clever per an order form [S] clever.com/pricing.
- **Assignments:** a lesson, a pack, a scenario mission, a story or book chapter, a Rhymes & tales
  item, or **a minutes plan**: "this week: 30 min Listening (feed and stories), 20 min Speaking
  (talk or say-it), 15 min Reading, 10 min Review", with a due date. Minutes are counted from active
  time per activity type (the engine already classifies cards by activity), not app-open time.
- **Talk pool:** the teacher allots the class's talk minutes (e.g. 3 min per student per week, or a
  scenario mission only), so the class never exceeds its pool.
- **Dashboard:** per student and class: minutes by activity vs the plan, assignments done/late,
  proven words and phrases, mastery by concept, level over time (the placement and progress measures),
  speaking recap highlights (error concepts, not transcripts), **at-risk** flags (no activity in 5
  school days, below 50% of the minutes plan, falling mastery), CSV export.
- **Content settings:** news on/off, talk on/off, interface language, safe-search for the feed (the
  feed already vets every video; classes get a stricter level).

### 4.4 Student privacy for schools

| Rule | What it means for Okiri | Tag |
|---|---|---|
| **FERPA** | Okiri acts as a "school official" under the school's direct control: use records only for the school's purpose, no re-disclosure, delete on request or contract end | [I] |
| **COPPA, school authorisation** | Schools may consent in place of parents for under-13s when data is used only for the educational purpose. The 2025 amended rule **did not codify** this; FTC guidance still governs | [V] Federal Register 2025-05904 (via search summary); [I] detail |
| **State laws (SOPIPA, California, and similar)** | No targeted ads, no profiling except for school purposes, no sale, reasonable security, deletion on request. More than 40 states have student-privacy laws for edtech | [I] SOPIPA terms; [S] "40+ states" (FPF via EdSurge) |
| **Student Privacy Pledge** | **Retired by FPF on 25 April 2025**; do not cite it. Use a DPA instead | [S] fpf.org/student-privacy-pledge |
| **DPA** | Offer the Student Data Privacy Consortium's National DPA as the template, plus state exhibits | [I] |
| **Okiri defaults for class accounts** | No ads, no marketing email, taste personalisation off (level adaptivity only), no training on student data (even with the adult opt-in), speaking audio deleted after the recap, data in its own schema with a per-school deletion job | [I] |
| **Apple** | Kids Category rules apply in Okiri Kids classroom mode (no links out, gate on purchases) | [V] guideline 1.3 |

### 4.5 Packages

| Package | Size | Build now / defer |
|---|---|---|
| CL-1 Classes, codes and rosters (CSV) | M | Now (after FM-1) |
| CL-2 Assignments engine (shared with FM-7: lessons, items, minutes plans by activity type, due dates) | M | Now |
| CL-3 Minutes accounting per activity type from engine events | S | Now |
| CL-4 Teacher dashboard (progress, minutes, mastery, at-risk, export) | L | Now |
| CL-5 Class talk pool and class content settings | S | Now |
| CL-6 Licences: web checkout, invoices, seat counts, school admin | M | Now (Stripe) |
| CL-7 Privacy pack: DPA template, school privacy notice, deletion job, data map | M | Now (before the first school) |
| CL-8 Okiri Kids classroom mode | M | With Kids K4 |
| CL-9 Google Classroom sync | M | Defer: after 20 paying teachers |
| CL-10 Clever / ClassLink, SSO, district reporting | L | Defer: after the first district asks |

## 5. Content production costs at scale

### 5.1 Vendor prices (verified today)

**ElevenLabs** [V] elevenlabs.io/pricing/api and /pricing:

| Item | Price |
|---|---|
| TTS, standard models (the pipeline's voice today) | $0.08 per 1,000 characters |
| TTS, low-latency half-price models | $0.04 per 1,000 characters |
| Plans (monthly; characters included at the standard model, double at half-price) | Starter $6 (75k), Creator $22 (275k), Pro $99 (1.238M), Scale $299 (3.738M), Business $990 (12.375M) |
| Annual billing | "2 months free": Scale $2,990 a year ($249.17/mo), Business $9,900 ($825/mo) |
| The page says | "The per-1K rate doesn't change by tier"; dollar list prices are the same on every plan |
| Our account (MCP, today) | Starter, 18,435 of 75,001 characters used this period [V] account usage |

So **a higher tier never lowers the rate** (as `docs/costs-and-pricing.md` found); only **annual
billing** does: $0.0667 per 1,000 inside the included characters (−17%). Overage on paid plans is
billed at list [I].

**Higgsfield** [V] higgsfield.ai/pricing.md (plans) and live cost quotes from the Higgsfield
connector today (`estimate_*_cost`, no job submitted):

| Plan | Credits / month | Monthly | Annual (per month) | $ per credit (annual) |
|---|---|---|---|---|
| Starter | 270 | $19 | $19 | $0.070 |
| Plus | 1,200 | $59 | $30 | $0.025 ($0.049 monthly) |
| Ultra 3,000 | 3,000 | $129 | $45 | $0.015 |
| Ultra 6,000 | 6,000 | $250 | $80 | $0.013 |
| Ultra 9,000 | 9,000 | $375 | $115 | **$0.0128** |
| Team / Scale (per seat) | 1,000 / 2,500 | $60 / $119.99 | $45 / $80 | $0.045 / $0.032 |

Top-up pack prices are not on the page [I]. The account is on a legacy "creator" plan with 5,682.75
credits [V] balance.

| Generation (9:16) | Credits | $ at $0.0128 | $ at $0.049 |
|---|---|---|---|
| Image, default model (what `model: auto` runs) | 0.75 | $0.010 | $0.037 |
| Image, budget stylised model | **0.15** | $0.002 | $0.007 |
| Image, fast volume model | 0.5 | $0.006 | $0.025 |
| Image, lite / budget-realistic models | 1.0 | $0.013 | $0.049 |
| Image, illustrated-character model | 1.5 | $0.019 | $0.074 |
| Video, default model, 720p | **7 per second** (35 for 5 s; audio adds nothing) | $0.45 / 5 s | $1.72 / 5 s |
| Video, fast or premium cinematic model, 720p | 5 per second | $0.32 / 5 s | $1.23 / 5 s |
| Video, lite model, 720p | **1 per second** | $0.06 / 5 s | $0.25 / 5 s |
| Video, budget model, 480p, silent | **0.5 per second** | $0.03 / 5 s | $0.12 / 5 s |

### 5.2 What a piece costs today (from the skills)

- Short (30–45 s): ≈ 600–800 characters of narration (~700) = **$0.056** of voice; 0–11 images.
- Rhymes & tales pilot (≈ 80 s): ≈ 1,025 voice credits and ≈ 11 image credits (`docs/marketing-automation-plan.md` §15) = $0.08 + $0.14–0.54.
- Long-form episode (4–5 min): 3,000–3,500 characters ($0.26) and up to ~8 generated scenes (≤ 15 per pilot pair).
- Trial-Reel variants reuse one narration track (§11 of the marketing plan): near $0 of voice.
- Carousels, pins, Shorts and the in-app official item reuse the master render: $0 generation.

### 5.3 Monthly cost at the planned volume

Per language account per day, at the owner's volumes (`docs/marketing-automation-plan.md` §10, §12):
6 unique shorts (TikTok 6; Reels 3 and Shorts are subsets), ~30 trial variants (new hook lines only,
≈ 3,000 characters), 3 carousels, **2 long-form episodes a day** (the owner's "one explainer and one
story a day"), and site audio (2 discover articles, 2 scenarios, 6 ways-to-say pages ≈ 10,000
characters). Generated visuals: 3 images per short, a 5-s video clip in 1 of 6 shorts, 2 images per
carousel, 8 images and a 5-s hero clip per episode [I].

| Per language per day | Characters | Higgsfield credits |
|---|---|---|
| Shorts | 4,200 | 13.5 images + 35 video |
| Trial variants | 3,000 | 0 |
| Carousels | 0 | 4.5 |
| Long-form (2) | 6,500 | 12 images + 70 video |
| Site audio | 10,000 | 0 |
| **Total** | **23,700** | **135** (78% of it video) |

| Planned volume, per month | Characters | ElevenLabs | Credits | Higgsfield ($0.0128–0.049) | **Total** |
|---|---|---|---|---|---|
| 1 language | 711k | $57 | 4,050 | $52–198 | **$109–255** |
| **6 launch accounts** (fr, ht now; es, en, sw, ln per `docs/growth-plan.md`) | 4.27M | $341 | 24,300 | $311–1,191 | **$652–1,532** |
| **44 languages** | 31.3M | $2,503 | 178,200 | $2,281–8,732 | **$4,784–11,235** |

**In-app items** (product cost, not marketing): the shared lesson library voiced once in the
standard model, ~400k characters per language to start ($32; 44 languages $1,408 one-off) and
~300k a month of new library items ($24 per language; **$1,056/month at 44**); book chapter audio,
read-aloud model, capped by `books.tts_syntheses_per_day` (≈ 4,000 characters each): 200/day =
$960/month, **50/day = $240**. Rhymes & tales and official items reuse the social asset: $0.

### 5.4 Cost cuts, quantified

| Cut | How | Saving |
|---|---|---|
| **1. Per-language cut-out asset library** | Make each language's cast, backgrounds and props once (~150 images, ≈ 150 credits, $2–7 a language), keyed and tagged; Remotion recomposes them at ~$0 marginal; generate only a genuinely new scene | Images per short 3 → ~0.5 of a new image: **−80% of image credits** |
| **2. Budget image model for backgrounds** | Backgrounds and textures on the 0.15-credit model; characters only from the library; the 1.5-credit character model only for new cast members | **−80%** on whatever is still generated |
| **3. Video generation for hero moments only** | No generated video in routine shorts or carousels; ≤ 2 hero clips of 5 s per language per week, on the lite model (1 credit/s) unless the owner picks one for the default model | 105 credits/day → ~1.4: **−98% of video credits** (video is 78% of all credits) |
| **4. Fewer, better posts** | Trial-Reels data decides; start at 4 unique shorts a language a day, raise per account only where views per post hold | −33% of shorts |
| **5. Long-form 2 a week, not 2 a day** | Main accounts first, as the marketing plan already recommends | Long-form voice −86%; its video credits −86% |
| **6. Half-price voice where it is fine** | Trial hooks, site audio, newsletter audio, book read-aloud on the $0.04 model; performed pieces, characters and hero narration stay standard | **−50%** on those characters (~60% of all) |
| **7. Cache recurring lines** | Intros, sign-offs, "5 phrases" recaps, and every phrase the app library already voiced: site pages and carousels reuse library audio by hash | Site audio 10,000 → ~3,000 new characters a day: **−70%** |
| **8. Annual billing, not a higher tier** | ElevenLabs annual = 2 months free; Higgsfield Ultra annual is $0.0128 a credit vs $0.049 on Plus monthly | **−17%** voice; **−74%** per credit |
| **9. Cheaper narration for low-stakes formats** | Azure/Google neural (~$16 per 1M, [I]) or self-hosted for site and newsletter audio only, if the half-price model is still too much; ElevenLabs stays for characters and hero voices | A further −60% on those lines |
| **10. One master per idea** | One render → TikTok, Reels, Shorts, Pinterest frames, site embed, in-app official item (already the pipeline's design) | Avoids 3–5× regeneration |

**Lean volume after cuts 1–8**, per language per day: 2,800 standard characters (4 shorts) + 929 (long-form
2 a week) + 4,500 half-price (hooks, net-new site audio); ~8 credits (library images, carousels,
long-form scenes, 10 s of lite hero video a week).

| Lean volume, per month | ElevenLabs | Higgsfield | Total | vs planned |
|---|---|---|---|---|
| 1 language | $14 | $3–12 | **$17–26** | −84 to −90% |
| 6 launch accounts | $86 | $19–71 (1,453 credits) | **$105–157** | −84 to −90% |
| 44 languages | $631 | $136–522 (10,654 credits) | **$767–1,153** | −84 to −90% |
| Asset library, one-off | | 900 credits (6) / 6,600 (44) | $12–44 / $84–323 | |

### 5.5 Recommended budget and caps

| | **Launch (6 accounts)** | **Scale (44 languages)** |
|---|---|---|
| ElevenLabs | **Scale plan, annual** ($249/mo, 3.74M standard characters) covers lean social (≈ 1.1M standard-equivalent), the in-app library (≈ 1.8M) and books at 20 syntheses a day (≈ 1.2M); ~$30 overage | **Business, annual** ($825/mo, 12.4M) + overage, or an Enterprise quote: social ≈ 7.9M, library ≈ 13.2M, books at 100/day ≈ 6M standard-equivalent → **≈ $2,000/mo** at list |
| Higgsfield | **Ultra 3,000, annual** ($45/mo): lean social 1,453 credits + the library build | **Ultra 9,000, annual** ($115/mo) + top-ups: ≈ $200/mo |
| Reserve (hero videos the owner picks, re-takes) | $100 | $300 |
| **Monthly budget (cap)** | **≈ $430 (cap $500)** | **≈ $2,500 (cap $2,500)** |
| Owner's planned volume, for comparison | $650–1,530 + library | $4,800–11,200 + library |

Live talk and per-learner voice in the app also draw on the ElevenLabs account but are **user variable
cost** (§1), metered by allowances, and should sit on a **separate API key and budget** so marketing
can never starve the product, or the reverse.

**Caps to enforce in the pipeline** (a new `production` section in `marketing/config/pipeline.json`,
owned by the Studio package; names proposed, not yet added):

| Key | Launch value | Enforced where |
|---|---|---|
| `production.budget.monthly_usd_cap` | 500 | Studio refuses new paid generations past it; the review page shows spend |
| `production.budget.daily_usd_cap` | 20 | Same, per day |
| `production.elevenlabs.chars_per_language_day` | 8,000 | `voice-plan` before any generation |
| `production.elevenlabs.model_by_use` | `{performed: standard, character: standard, narration: standard, hook: half_price, site: half_price, newsletter: half_price, book: half_price}` | voice step |
| `production.elevenlabs.reuse_library_audio` | true | site and carousel audio look up the app library by hash first |
| `production.higgsfield.credits_per_language_day` | 10 | image and video steps |
| `production.higgsfield.image_model_by_use` | `{background: budget, prop: budget, character: library_only, new_character: illustrated}` | image step |
| `production.higgsfield.video.hero_only` | true | video step |
| `production.higgsfield.video.max_seconds_per_language_week` | 10 | video step |
| `production.higgsfield.video.model` | `lite` (default model only with owner approval on the review page) | video step |
| `production.assets.library_required` | true (a scene must try the library before generating) | Studio |
| `production.volume.unique_shorts_per_language_day` | 4 (raised per account from analytics) | ideas production order |
| `production.volume.longform_per_language_week` | 2 (main accounts only) | ideas production order |
| `production.kill_switch` | false | stops all paid generation |
| `books.tts_syntheses_per_day` (app, `CONFIG.books`) | 20 at launch | `<fn_book_levels>` |

Record every paid call (vendor, units, estimated $) in the existing cost log so the Monday report shows
spend per account and per format next to views and installs: **cost per install by format** decides
what to cut next.

## 6. Owner decisions

### 6.1 v2 decisions (owner direction of 8 Dec 2026, night; §0b)

| # | Decision | Recommendation | Alternative |
|---|---|---|---|
| V1 | **Plans and prices** | **Essential $14.99 / $119.99 (30 talk min a month); Plus $19.99 / $159.99 (120 min); Unlimited $34.99 / $299.99 (fair use 600 min)**; the same ElevenLabs voice and the same other allowances on every plan; Talk pack 60 min $7.99 on Essential and Plus | Middle plan at **$24.99** (120 min) so it holds the $15 floor |
| V2 | **Accept v2's lower profit per payer** | About $11.00 a payer on the plan mix vs $16–19 for v1's single $29.99 tier. Run the beta paywall test **v2 ladder vs v1 single tier** and pick by **profit per trial start** | Keep v1's single tier |
| V3 | **Talk route** | **Own pipeline with the ElevenLabs low-latency voice by default ($0.027 a minute)**. Agents only where the two-week beta test finds it clearly better, and only inside Essential and Plus allowances and Unlimited's first 60 minutes a month | Agents everywhere it is accepted: then Unlimited loses money (−$0.71 a user) and must go |
| V4 | **Unlimited fair use** | **600 min a month**, then 10 min a day to month end; a note at 480; one call at a time, a 2-minute silence hang-up, a 60-minute call cap; paywall says "Unlimited talk · fair use 10 hours a month"; the trial is capped at 60 min | 900 min (break-even only on US web) |
| V5 | **The $15 floor under v2** | Holds on **Unlimited** ($15.24 at 15%, $18.76 web). **Essential is the entry rung ($7.98)**, judged by its upgrade rate (target ≥ 20% in 60 days); **Plus earns $10.65**. Lifetime per cohort for annual (D3) | Plus at $24.99 (V1 alternative) |
| V6 | **Unlimited perks** | All languages at once, unlimited books and journals (fair use), double read-aloud, make-your-own scenario, level certificate, early access, 2 guest passes a month, priority support. **Every paid plan** gets the progress report and Kiri memory. **No** tutor credit, **no** premium voice; offline packs only once built | Add a tutor-partner referral discount (no cost) |
| V7 | **Family** | **Okiri Family $49.99 / $399.99**: 3 adults (Plus level) + up to 5 kids, 240 min pooled, extra adult +$14.99. **Family Unlimited $69.99 / $549.99**: fair use 1,000 min per family, extra adult +$24.99 | v1 seat plan (D7) |
| V8 | **Education prices** | **Teacher $699 a year** (own Unlimited + 35 students, 10 talk min each a month); extra class $449; **School $20 a language student a year** (min 150); **District from $15** ($13 at 5,000+, never under $12 with talk); Speaking+ +$8; Kids classroom $10; free 6-week pilot; web or invoice only; own pipeline only | v1 prices ($599 / $12 / $8) without included talk |
| V9 | **ElevenLabs approval for under-18 use** | Ask now for written approval covering K-12 classroom mode (13–17) and Okiri Kids' cached audio. Until it arrives, school plans with talk go to 18+ programmes only | Another voice vendor for minors (breaks "ElevenLabs everywhere") |
| V10 | **Web dashboards** | Build **/teacher first** (WD-1–4 + WD-8, ≈ 12 weeks), then /parent with Family, then /kids after Kids K3–K4; MFA for staff, RLS by class, access log, rollups only | In-app teacher dashboard only (CL-4) |
| V11 | **Social features** | Phase S1 class space: structured sharing, teacher-controlled; 13+ class chat off by default, with time windows; **no student DMs** except teacher-opened task chats; own-hosted moderation + teacher queue; 30-day post-term deletion. Consumer social later, in order S2 → S4; never random chat | No social features until consumer scale |
| V12 | **Under-13 class space** | A narrow exception to kids spec §5.10: templated target-language messages and stickers, teacher-approved sharing, no free text or voice; only after Apple and the lawyer agree | No social layer for under-13s |
| V13 | **ElevenLabs volume contract** | Negotiate committed-volume pricing for live text to speech before 5k payers (≈ 374M characters a month at 10k payers, ≈ $15k at list) | Pay list price |

### 6.2 v1 decisions (status under v2)

| # | Decision | Recommendation | Alternative | **Status under v2** |
|---|---|---|---|---|
| D1 | **Main price** | $29.99 a month, $239.99 a year, one paid tier | $24.99 / $199.99, only if talk moves to the own pipeline (D5) | **Superseded by V1/V2** |
| D2 | **Launch offer** | Founding-member annual $199.99 for the first year, 60 days only | No discount; partner offer codes only | **Re-decide against V1** (e.g. Unlimited annual at $249.99 for year one) |
| D3 | **How the $15 floor is measured** | Monthly per user on monthly plans; lifetime per cohort on annual (annual is ≈ $8 a month but longer-lived) | Strict monthly floor: annual $299.99 with own-pipeline talk | **Stands** (V5) |
| D4 | **US web checkout** | Same price, plus a bonus Talk pack; behind `paywall.webCheckout.us`; revisit after the Supreme Court decision | A lower web price (≈ 10% off) | **Stands** |
| D5 | **Talk route** | Measure Agents vs own pipeline in the beta for two weeks; route by language; own pipeline by default where quality is equal (+$3.06 a payer) | Agents everywhere it is accepted (as decided 8 December) | **Superseded by V3** (the test stays; the default flips to own) |
| D6 | **Allowances** | 60 talk min, 50k natural-voice characters, 60 book chapter-levels, 300 rewrites, 20 journals, 90 searches a month; cost ceiling $8.50; Talk packs $9.99 / $24.99 | Daily allowances as in the monetization spec | **Talk superseded by V1/V4.** The other allowances stand on every plan; Unlimited lifts books, journals and read-aloud (V6); packs become 60 min $7.99 |
| D7 | **Family** | Seat plan: 3 seats $49.99 / $399.99, +$9.99 / +$79.99 a seat to 8; Family Sharing off; replaces the $149.99 Plus family | Extra adult seats at $14.99; annual family $449.99 | **Superseded by V7** (mechanics of §3.3–3.6 stand) |
| D8 | **Okiri Kids alone** | $19.99 / $119.99, up to 5 children, Family Sharing on | Kids only inside Okiri Family | **Stands** |
| D9 | **Parent consent at linking** | Text-plus or email-plus VPC at linking; ask the lawyer whether the purchase counts | Defer cross-app progress until the lawyer answers | **Stands** |
| D10 | **Classroom** | Teacher $599/yr; School $12/student/yr (min 100); District from $8; build CL-1…CL-7 now, defer rostering integrations | Free teacher tier to compete with Duolingo for Schools, paid school plans only | **Superseded by V8/V10.** Duolingo for Schools sunsets 31 July 2027, so no free tier is needed |
| D11 | **Content volume and budget** | Lean volume; cap $500/month at launch, $2,500 at 44 languages; the caps in §5.5 | The planned volume ($650–1,530 at launch, up to $11,200 at 44) | **Stands** |
| D12 | **Vendor plans and keys** | ElevenLabs Scale annual now (Business at scale), Higgsfield Ultra annual; separate ElevenLabs keys and budgets for the app and for marketing | Monthly plans (17–74% dearer per unit) | **Stands**, plus V13 |

## 7. Changes this implies elsewhere (for the next wave, not made here)

- `docs/monetization-spec.md` §3: Plus/Max → one tier at $29.99 / $239.99; Family → seat plan with
  Family Sharing off; products `okiri.monthly`, `okiri.annual`, `family.3`…`family.8`, Talk packs as consumables.
- `docs/costs-and-pricing.md`: voice lines under the ElevenLabs decision (§1.2 here).
- `CONFIG.allowances` (MZ-6): monthly pooled counters and `cost_ceiling_usd_month`.
- `marketing/config/pipeline.json`: the `production` section (§5.5).

## Sources

Verified today (8 December 2026) on the vendor's own page [V]:
- ElevenLabs API prices, plans, Agents and STT: https://elevenlabs.io/pricing/api ; plans and annual
  billing: https://elevenlabs.io/pricing ; account plan and usage via the ElevenLabs connector.
- Higgsfield plans: https://higgsfield.ai/pricing.md ; per-generation credits from the Higgsfield
  connector's cost quotes (no job submitted) and its model list; account balance via the connector.
- Apple Small Business Program: https://developer.apple.com/app-store/small-business-program/
- App Review Guidelines 1.3, 3.1.1(a), 3.1.3, 3.1.3(c), 5.1.4: https://developer.apple.com/app-store/review/guidelines/
- Epic v. Apple status: Apple Form 10-K FY2026, Item 3: https://www.sec.gov/Archives/edgar/data/0000320193/000032019326000026/aapl-20260926.htm
- Stripe: https://stripe.com/pricing
- Duolingo IAP list: https://apps.apple.com/us/app/duolingo-language-lessons/id570060128 ;
  Rosetta Stone: https://apps.apple.com/us/app/rosetta-stone-learn-languages/id435588892
- italki: https://www.italki.com/en/teachers/english ; Preply: https://preply.com/en/online/spanish-tutors
- Babbel, Busuu, Pimsleur, Speak, Lingopie: App Store listings as read today in `docs/monetization-spec.md` §2.

v2 (§0b), verified today [V]: ElevenLabs API prices (text to speech by model tier, Agents, realtime
speech to text): https://elevenlabs.io/pricing/api ; Kahoot! teacher plans: https://kahoot.com/schools/plans/ ;
Nearpod plans: https://nearpod.com/pricing.md ; Linguascope FAQ: https://linguascope.com/info/faq.htm ;
App Review Guidelines 1.2, 1.2.1, 5.1.4(b): https://developer.apple.com/app-store/review/guidelines/

v2 search summaries [S]: Duolingo for Schools sunset 31 July 2027 (classcentral.com/report/duolingo-for-schools-shutting-down,
talkio.ai, learningcall.com, Duolingo help centre as quoted there); Rosetta Stone K-12 (rosettastone.com/k12,
actem.wildapricot.org, Region 7 ESC); Mango (mangolanguages.com/pricing/institutions, /k12/mango-live);
Babbel for Education (studica.com); Lingoda (lingoda.com FAQ, business.lingoda.com); LanguageNut
(languagenut.com FAQ); Quizlet (help.quizlet.com, brighterly.com); Edpuzzle (toolradar.com, capterra.com);
IXL (trustradius.com, coupons.com); Gimkit (nibble-app.com, coopboardgames.com); Blooket (rigorousthemes.com,
ahaslides.com); Wayground (wayground.com/home/plans, help.wayground.com, getapp.com); Pear Deck
(peardeck.com/pricing, capterra.com); Newsela (newsela.com/faq, albert.io, district board documents);
BrainPOP ELL (brainpop.com/discover/plans, consortium sheets); Boclips (boclips.com); ClassDojo Plus
(classdojo.com/plus); Dinolingo (dinolingo.com school tiers); procurement norms (iste.org, edweek.org,
digitalpromise.org, vendor guides); state age-appropriate design codes (hklaw.com, cooley.com, loeb.com,
mayerbrown.com, 2026).

Search summaries [S] (pages not read in full): Duolingo Max price (monetization spec §2); Praktika App
Store IAPs (apps.apple.com id1624701477); Supreme Court cert grant (ipwatchdog.com, 30 June 2026);
COPPA 2025 rule not codifying school authorisation (federalregister.gov 2025-05904, iapp.org); Student
Privacy Pledge retired 25 April 2025 (fpf.org/student-privacy-pledge, edsurge.com); Clever partner fees
(clever.com/pricing); Edpuzzle, Quizlet, Dinolingo, Little Sponges prices (capterra.com, toolradar.com,
brighterly.com, dinolingo.com, little-sponges.com).

Inferred [I]: every usage figure, persona mix, conversion and lifetime, kid and student seat costs,
fixed costs, production volumes per format, the standard 30%/15% Apple rates, StoreKit seat-count
products, FERPA/SOPIPA/DPA detail. Repo: the documents listed at the top, the social-engine,
social-series, social-rhyme and social-phrase skills, `marketing/config/pipeline.json`, `docs/launch-languages.md`,
`docs/growth-plan.md`.
