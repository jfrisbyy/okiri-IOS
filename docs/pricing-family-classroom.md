# Okiri pricing, family, classroom and content-production costs

Status: study, 8 Dec 2026. Owner direction of 8 Dec 2026 (night). Sources marked [V] (verified this session from the vendor's own page, URL given) or [I] (inferred / modelled).

Read with: `docs/costs-and-pricing.md` (unit costs), `docs/monetization-spec.md` (tiers, StoreKit,
entitlements; this study changes its §3 prices and Family line), `docs/okiri-kids-spec.md`,
`docs/read-and-library-spec.md`, `docs/marketing-automation-plan.md`.

## 0. Recommendation summary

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

**Owner decisions:** §6 (12 items). The three that move the most money: the price ($29.99 vs $24.99),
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

| # | Decision | Recommendation | Alternative |
|---|---|---|---|
| D1 | **Main price** | $29.99 a month, $239.99 a year, one paid tier | $24.99 / $199.99, only if talk moves to the own pipeline (D5) |
| D2 | **Launch offer** | Founding-member annual $199.99 for the first year, 60 days only | No discount; partner offer codes only |
| D3 | **How the $15 floor is measured** | Monthly per user on monthly plans; lifetime per cohort on annual (annual is ≈ $8 a month but longer-lived) | Strict monthly floor: annual $299.99 with own-pipeline talk |
| D4 | **US web checkout** | Same price, plus a bonus Talk pack; behind `paywall.webCheckout.us`; revisit after the Supreme Court decision | A lower web price (≈ 10% off) |
| D5 | **Talk route** | Measure Agents vs own pipeline in the beta for two weeks; route by language; own pipeline by default where quality is equal (+$3.06 a payer) | Agents everywhere it is accepted (as decided 8 December) |
| D6 | **Allowances** | 60 talk min, 50k natural-voice characters, 60 book chapter-levels, 300 rewrites, 20 journals, 90 searches a month; cost ceiling $8.50; Talk packs $9.99 / $24.99 | Daily allowances as in the monetization spec |
| D7 | **Family** | Seat plan: 3 seats $49.99 / $399.99, +$9.99 / +$79.99 a seat to 8; Family Sharing off; replaces the $149.99 Plus family | Extra adult seats at $14.99; annual family $449.99 |
| D8 | **Okiri Kids alone** | $19.99 / $119.99, up to 5 children, Family Sharing on | Kids only inside Okiri Family |
| D9 | **Parent consent at linking** | Text-plus or email-plus VPC at linking; ask the lawyer whether the purchase counts | Defer cross-app progress until the lawyer answers |
| D10 | **Classroom** | Teacher $599/yr; School $12/student/yr (min 100); District from $8; build CL-1…CL-7 now, defer rostering integrations | Free teacher tier to compete with Duolingo for Schools, paid school plans only |
| D11 | **Content volume and budget** | Lean volume; cap $500/month at launch, $2,500 at 44 languages; the caps in §5.5 | The planned volume ($650–1,530 at launch, up to $11,200 at 44) |
| D12 | **Vendor plans and keys** | ElevenLabs Scale annual now (Business at scale), Higgsfield Ultra annual; separate ElevenLabs keys and budgets for the app and for marketing | Monthly plans (17–74% dearer per unit) |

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
