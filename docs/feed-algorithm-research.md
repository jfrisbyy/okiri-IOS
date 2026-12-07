# How TikTok, Instagram, YouTube and X recommend content, and what Okiri should copy

Research for the For you feed (December 2026). Every claim links to a primary source where one
exists. Where a claim comes from press coverage, a leak or my own inference, it is labelled.
The companion design is [`feed-recommender-design.md`](feed-recommender-design.md).

**Confidence labels used below**

| Label | Meaning |
|---|---|
| **Primary** | The company's own blog, paper, newsroom post, help page or open-sourced code |
| **Reported** | Credible press coverage, a leak the company confirmed, or a third-party study. Not verified against a primary source |
| **Inferred** | My reading of the evidence. Nobody publishes it outright |

---

## One-page summary

**Nobody publishes their exact model, and "reverse engineering exactly" is not possible.** What
*is* public is consistent across all four companies: the architecture, the signals they care
about, the kind of score they compute, and the rules they apply on top. X is the exception: it
open-sourced the code and, for one snapshot in April 2023, the actual scoring weights. That gives
a concrete picture of what a value model looks like in production.

**1. The architecture is the same everywhere.** All four platforms use a funnel:

1. **Candidate retrieval.** Several independent sources each nominate items. Examples: embedding
   nearest neighbours, items similar to what you engaged with, co-engagement graphs, trending,
   fresh items and exploration. This narrows billions of items to a few thousand.
2. **Light ranking.** A cheap model, often distilled from the heavy one, cuts the list to about
   100–500.
3. **Heavy ranking.** A multi-task model predicts the probability of each action: watch
   through, like, save, share, comment, skip, "not interested", report. It then combines them
   into one number with hand-tuned weights, the **value model**.
4. **Re-ranking.** Rules for diversity, integrity, freshness and mixing: no two in a row from
   the same creator, remove anything already seen, blend in other card types.

Sources:
[Instagram Explore 2019](https://ai.meta.com/blog/powered-by-ai-instagrams-explore-recommender-system/),
[Instagram Explore 2023](https://engineering.fb.com/2023/08/09/ml-applications/scaling-instagram-explore-recommendations-system/),
[YouTube 2016](https://research.google/pubs/deep-neural-networks-for-youtube-recommendations/),
[YouTube 2019](https://daiwk.github.io/assets/youtube-multitask.pdf),
[X home-mixer](https://github.com/twitter/the-algorithm/blob/main/home-mixer/README.md).

**2. Watch behaviour beats explicit buttons.**
- TikTok says finishing a longer video is "a strong indicator of interest" and that device and
  locale get "lower weight"
  ([TikTok 2020](https://newsroom.tiktok.com/en-us/how-tiktok-recommends-videos-for-you)).
- YouTube moved from clicks to watch time in 2012, then to *valued* watch time calibrated by
  surveys ([YouTube 2021](https://blog.youtube/inside-youtube/on-youtubes-recommendation-system/)).
- Reels' top predictions are reshare, watch all the way through, like, and visit the audio page
  ([Instagram 2023](https://about.instagram.com/blog/announcements/instagram-ranking-explained)).
- Sends and shares are the highest-intent positive signal that Instagram has talked about
  recently (Reported).
- Negative signals carry very large weights. In X's published weights a predicted report is
  −369 against +0.5 for a like
  ([X heavy ranker](https://github.com/twitter/the-algorithm-ml/blob/main/projects/home/recap/README.md)).

**3. Interest generalises ("basketball → sports → football") through three mechanisms, used
together.**

| Mechanism | How it works | Who uses it | Needs users? |
|---|---|---|---|
| **Embeddings** of items and users | Similar content sits close together in vector space. A user vector built from basketball clips is near other sports clips. | Instagram ig2vec and Two Tower; YouTube candidate generation; X TwHIN | Content embeddings: no. Learned embeddings: yes |
| **Co-engagement** | People who engaged with X also engaged with Y. This captures cross-domain links that no taxonomy knows, such as basketball → sneaker culture. | Instagram ig2vec (session co-occurrence); YouTube "watched together"; X SimClusters and UTEG | Yes |
| **Topic and community structure** | Items carry topics in a hierarchy or community. Affinity for a child topic raises the parent and its siblings. | X SimClusters (~145k communities) and topic embeddings; YouTube topic-matching source; TikTok's ~12 top-level "Manage topics" | No |

**4. Cold start uses explicit hints, then popular content, then fast learning.**
- TikTok offers an optional interest picker. Without one, it shows "a generalized feed of
  popular videos" and personalises from the first likes, comments and replays
  ([TikTok 2020](https://newsroom.tiktok.com/en-us/how-tiktok-recommends-videos-for-you)).
- ByteDance's Monolith paper argues that real-time training, with parameters synced every
  minute, beats batch training because interests drift minute to minute
  ([Monolith 2022](https://arxiv.org/abs/2209.07663)).
- A WSJ bot study reported that TikTok locked onto a new account's interests in under two hours
  of viewing, driven mostly by watch time and lingering (Reported,
  [summary](https://www.infodocket.com/2021/07/22/wall-st-journal-video-investigation-how-tiktoks-algorithm-figures-out-your-deepest-desires/)).

**5. Filter bubbles and repetition are handled by explicit rules, not by the model alone.** Every
platform has explicit diversity rules on top of the model:
- TikTok: "won't recommend two videos in a row made by the same creator or with the same sound",
  never shows something already seen, and breaks up clusters of themes such as sadness or
  extreme dieting
  ([TikTok 2021](https://newsroom.tiktok.com/an-update-on-our-work-to-safeguard-and-diversify-recommendations?lang=en),
  [TikTok 2023](https://newsroom.tiktok.com/introducing-a-way-to-refresh-your-for-you-feed-on-tiktok?lang=en)).
- Instagram: an author-repeat penalty.
- X: author diversity, an in-network vs out-of-network balance, and feedback fatigue.
- YouTube: impression-frequency features that create "churn", plus a DPP diversifier.
- Every platform also deliberately injects content from outside known interests (exploration).

**6. A small team can build this.**
- The building blocks are commodity: pgvector HNSW for nearest neighbours, a multilingual
  sentence-embedding model, nightly co-engagement counts, Thompson-sampling bandits for
  exploration, and logistic regression or gradient-boosted trees for multi-task prediction.
- The big platforms' scale-specific machinery (Monolith's parameter servers, MMoE, DPPs) is not
  needed below about a million users. Their *ideas* are needed.

**What Okiri should copy, in order:**

1. A multi-source candidate step with per-source quotas, and the source logged with each
   impression.
2. A value model: a weighted sum of predicted actions. Okiri adds a **learning value** term
   (comprehensible at the learner's level, plus useful new words). This is Okiri's real edge.
   None of these platforms optimises for learning.
3. A topic hierarchy plus content embeddings, so "basketball" generalises from day one without
   any user data. Co-engagement takes over once there are users.
4. Hard re-ranking rules: creator spacing, topic run limits, no repeats, a learning-card
   cadence and an exploration share.
5. Instrument everything from day one: impressions with position, source and score, dwell,
   completion and negative feedback. Every platform's progress came from logged data and A/B
   tests, not from a clever first model.

---

## 1. TikTok

### 1.1 What TikTok says officially (Primary)

**"How TikTok recommends videos #ForYou", 18 June 2020**
([newsroom](https://newsroom.tiktok.com/en-us/how-tiktok-recommends-videos-for-you)):

| Signal group | Examples given | Weight |
|---|---|---|
| User interactions | likes, shares, accounts followed, comments posted, content created | high |
| Video information | captions, sounds, hashtags | medium |
| Device and account settings | language preference, country, device type | "lower weight in the recommendation system", because users don't actively express them as preferences |

- **Weighting by strength of evidence:** "a strong indicator of interest, such as whether a user
  finishes watching a longer video from beginning to end, would receive greater weight than a
  weak indicator, such as whether the video's viewer and creator are both in the same country."
- **Not direct factors:** follower count and whether an account had earlier hits are "neither
  … direct factors".
- **Cold start:** new users can pick interest categories (e.g. pets, travel). Without them they
  get "a generalized feed of popular videos". The first likes, comments and replays start
  personalisation.
- **Diversity:** the feed "generally won't show two videos in a row made with the same sound or
  by the same creator". It also avoids duplicates and content already seen.
- **Exploration:** it deliberately shows videos outside expressed interests, to "find balance"
  between relevance and discovery. The post names the filter-bubble risk of "an increasingly
  homogenous stream of videos".
- **Negative feedback:** long-press → "Not Interested", hide a creator or sound, report. "All
  these actions contribute to future recommendations."

**Diversification update, 16 December 2021**
([newsroom](https://newsroom.tiktok.com/an-update-on-our-work-to-safeguard-and-diversify-recommendations?lang=en)):
- TikTok is testing ways to avoid "a series of similar content", for example extreme dieting,
  sadness or breakups. Such content is "fine as a single video but problematic if viewed in
  clusters".
- It restates the same-creator and same-sound rule.
- It announced keyword and hashtag filters as a stronger "Not interested".

**Refresh, 16 March 2023**
([newsroom](https://newsroom.tiktok.com/introducing-a-way-to-refresh-your-for-you-feed-on-tiktok?lang=en)):
- A reset that shows the feed "as if they just signed up for TikTok".
- It restates: "we try to avoid showing people something they've seen before". Videos on
  repeated sensitive themes are swapped for other topics "when several appear in the eligible
  set". That is a re-ranking rule over the candidate set.

**Manage topics, 2024–2025**
([TikTok newsroom, June 2025](https://newsroom.tiktok.com/tiktoks-new-features-to-help-you-control-your-scroll),
[help page](https://support.tiktok.com/en/account-and-privacy/account-privacy-settings/manage-topics)):
- Sliders for "over 10 popular topics", such as Creative Arts, Travel, Nature and Sports, that
  "dial up, or down" how often each appears. They never remove a topic entirely.
- This confirms TikTok keeps a small set of top-level topics over its content (Inferred: with
  finer topics beneath them).

### 1.2 ByteDance's Monolith paper (Primary)

*Monolith: Real Time Recommendation System With Collisionless Embedding Table*, Liu et al.,
ORSUM@RecSys 2022 ([arXiv 2209.07663](https://arxiv.org/abs/2209.07663)). The paper says it is
deployed in BytePlus Recommend, ByteDance's commercial recommendation product. It does not say
it is TikTok's For You model, though it is widely assumed to share lineage (Inferred).

Key ideas:
- **Interests drift by the minute.** "The same user interested in one topic could shift their
  zeal every next minute": the training data is non-stationary ("concept drift"). Models must
  update "as close to real-time as possible".
- **Collisionless embedding table.** One embedding per user or item ID, kept in a Cuckoo
  hashmap. There is no hashing trick that would merge rare IDs. Collisions measurably hurt AUC.
- **Memory hygiene.**
  - Admit an ID only after it has occurred a tunable number of times ("IDs that appear only a
    handful of times have limited contribution").
  - Expire IDs that stay inactive for a tunable period.
- **Online training.**
  - User actions and features flow through Kafka into an online "joiner", then into training
    workers.
  - Sparse embeddings that changed are pushed to serving **every minute**. Dense weights are
    pushed less often.
  - Negative sampling is corrected at serving with log-odds correction.
- **Evidence.**
  - On Criteo, average online AUC improved as sync got faster: 79.66 at 5 h, 79.78 at 1 h,
    79.80 at 30 min. Batch models stayed around 79.42–79.44.
  - A live A/B on an ads model reports 14–18% daily "AUC improvement" for online over batch
    training (Table 3). The paper does not define this metric precisely.

**Lesson for Okiri:** fast feedback matters more than model sophistication. Okiri can get much
of the benefit with no ML infrastructure: update a **session interest vector on the device after
every swipe** and re-order the queued cards.

### 1.3 What is reported but not confirmed by a primary source

- **The "Algo 101" formula (Reported).**
  - The New York Times (December 2021) described an internal document. It gave a simplified
    score of *Plike×Vlike + Pcomment×Vcomment + Eplaytime×Vplaytime + Pplay×Vplay*: predicted
    probabilities and expected playtime, times value weights.
  - TikTok confirmed the document was authentic and said the real equation "is much more
    complicated, but the logic behind [it] is the same"
    ([coverage](https://gizmodo.com/leaked-tiktok-doc-reveals-its-obvious-secret-to-an-addi-1848166901)).
  - This is the same value-model shape Meta and X publish.
- **Watch time and lingering dominate (Reported).** The WSJ ran 100 bot accounts in 2021 that
  lingered on or rewatched videos matching their programmed interests. It concluded that watch
  time was the most important signal and that feeds narrowed within hours
  ([summary](https://www.infodocket.com/2021/07/22/wall-st-journal-video-investigation-how-tiktoks-algorithm-figures-out-your-deepest-desires/)).
  TikTok said bots are not representative.
- **New videos are tested on a small audience first, then widened if they perform (Unverified).**
  This is widely repeated by creators and marketers. I found no TikTok primary source for it.
  It is a sensible pattern for item cold start, and Okiri's design uses a version of it.
- **Watch-time debiasing.** Short-video platforms must correct for duration: longer videos
  accumulate more watch time. Kuaishou, a TikTok competitor, published D2Q, which predicts
  watch time *within duration quantiles*
  ([arXiv 2206.06003](https://arxiv.org/abs/2206.06003); the Kuaishou deployment is stated in
  the abstract). ByteDance-authored work on the same problem exists
  ([arXiv 2508.11086](https://arxiv.org/abs/2508.11086)). **Lesson:** Okiri should use
  *completion fraction* or duration-normalised watch time, never raw seconds. Shorts (up to
  180 s) and clip windows (20–60 s) differ.

---

## 2. Instagram and Meta

### 2.1 Explore, 2019: ig2vec, three-pass ranking and the value model (Primary)

Source: "Powered by AI: Instagram's Explore recommender system", 25 November 2019
([Meta AI blog](https://ai.meta.com/blog/powered-by-ai-instagrams-explore-recommender-system/)).

- **ig2vec: interest generalisation from co-engagement.**
  - Instagram treats "account IDs that a user interacts with" in a session like words in a
    sentence, and trains word2vec-style embeddings on them.
  - Accounts engaged with in the same session end up close together, so they are "topically
    related".
  - Each embedding version is validated by predicting human-labelled topics from the embedding.
  - FAISS k-nearest-neighbour search then finds accounts similar to any account.
  - **This is exactly the "basketball → sports" mechanism, learned from behaviour.**
- **Candidate generation from seeds.**
  - Seeds are accounts the person liked or saved from. Embeddings expand them to similar
    accounts, and media from those accounts become candidates.
  - Each interaction type (like, save, share, follow) and media type is a separate subquery,
    blended by weight in a query language called IGQL.
- **Funnel.** Tens of thousands of eligible items → 500 sampled → 150, chosen by a distilled
  model → 50, by a light neural network → 25, by a deep network.
- **Multi-task, multi-label prediction.** The heavy model predicts positive actions (like,
  save) and negative ones ("See Fewer Posts Like This").
- **Value model.** Roughly *w_like·P(like) + w_save·P(save) − w_neg·P(negative)*. The weights
  are tuned by offline replay and Bayesian optimisation.
- **Diversity.** "We downrank posts from the same author or same seed account by adding a
  penalty factor". The penalty grows with each repeat.

### 2.2 Explore at scale, 2023: Two Tower retrieval, distillation and hourly retraining (Primary)

Source: "Scaling the Instagram Explore recommendations system", 9 August 2023
([Meta Engineering](https://engineering.fb.com/2023/08/09/ml-applications/scaling-instagram-explore-recommendations-system/)).

- **Four stages:** retrieval, first-stage ranking, second-stage ranking and final re-ranking.
  - "Starting with thousands of candidates and narrowing down the number of candidates to
    hundreds."
  - The heavy model scores "the 100 best candidates from the first stage".
- **Retrieval sources** are heuristic (e.g. trending) or ML, real-time or pre-generated, and
  mixed with tunable weights. Two are central:
  - **Two Tower.**
    - A user tower and an item tower are trained so that their dot product predicts
      engagement.
    - Item embeddings are rebuilt daily and served from an approximate nearest-neighbour index
      (FAISS or HNSW).
    - The user tower runs at request time.
    - Constraint: "the model can't consume user-item interaction features". That is what lets
      both sides be cached.
  - **User-interaction-history retrieval.**
    - Take embeddings of items the user liked, saved or shared, find similar items, and merge
      them.
    - A rule-based filter first removes poor-quality seeds.
- **First-stage ranker:** a Two Tower model trained to predict whether an item lands in the
  heavy model's top K (distillation).
- **Second stage: multi-task multi-label model.**
  - It predicts P(click), P(like), P(see less) and more.
  - Value model: *W_click·P(click) + W_like·P(like) − W_see_less·P(see less) + …*. "VM is our
    approximation of the value that each media brings to a user."
- **Final re-ranking.** Integrity filtering and downranking, then diversity rules such as "Do
  not show items from the same authors in a sequence."
- **Continual training.**
  - Rankers are fine-tuned **hourly**.
  - Hundreds of parameters, including value-model weights and per-source fetch counts, are tuned
    by online Bayesian optimisation (slow: about a month) or by offline-to-online mapping (fast,
    but it needs correlated metrics).

### 2.3 What Adam Mosseri says users should know (Primary)

Source: "Instagram Ranking Explained", 31 May 2023
([Instagram](https://about.instagram.com/blog/announcements/instagram-ranking-explained)).
No weights are published.

| Surface | Most important signals, in order | Most important predictions |
|---|---|---|
| Feed | your activity; the post's popularity and how fast people engage; the poster; your history with the poster | spend a few seconds, comment, like, share, tap the profile photo (about a dozen predictions in total) |
| Explore | **information about the post matters much more** (popularity); your Explore activity; history with the poster | like, save, share |
| Reels | your activity (likes, saves, reshares, comments, recent engagement); history with the poster; the reel itself (audio, visuals, popularity); the poster | reshare, **watch all the way through**, like, go to the audio page |

- Feed avoids "too many posts from the same person in a row".
- Reels with watermarks, borders or mostly text, or that were "already posted on Instagram",
  are made less visible. This is an originality rule.
- **Sends per reach (Reported).** Mosseri has said in his own videos that "sends per reach" (DM
  shares divided by viewers) is one of the most important signals. He has also named watch time,
  likes and sends as the top three, with sends weighing slightly more for people who don't
  follow the creator
  ([coverage](https://www.socialmediatoday.com/news/instagram-chief-post-share-rates-key-driver-reach/716540/)).
  I could not fetch the original posts to verify the wording.

### 2.4 Transparency, controls and survey alignment (Primary)

- **System cards, June 2023.**
  - Meta published 22 system cards, including Instagram Explore, Feed and Reels Chaining.
  - It describes ranking as predictions of "how valuable a piece of content might be to you",
    combining many predictions, "some based on user surveys".
  - Controls: "Not Interested" (on Instagram since 2021), a tested "Interested" option, and
    "Show more / Show less" on Facebook
    ([Meta newsroom](https://about.fb.com/news/2023/06/how-ai-ranks-content-on-facebook-and-instagram/),
    [Transparency Center](https://transparency.meta.com/features/explaining-ranking/)).
- **UTIS, January 2026: engagement is not true interest.**
  - Facebook Reels shows a one-question survey ("To what extent does this video match your
    interests?", 1–5) on a random sample of sessions.
  - A small model trained on the answers, the User True Interest Survey (UTIS) model, feeds the
    late-stage value formula and helps rebuild retrieval interest profiles.
  - Meta reports that its previous interest heuristics identified true interests with only
    **48.3% precision**. UTIS raised that to 63.2%.
  - Online: +5.4% high survey ratings, −6.84% low ratings and +5.2% engagement
    ([Meta Engineering](https://engineering.fb.com/2026/01/14/ml-applications/adapting-the-facebook-reels-recsys-ai-model-based-on-user-feedback/)).
  - **Lesson for Okiri:** a rare, optional "Is this your kind of thing?" chip is cheap and
    corrects for noisy engagement. It matters even more for learners, who may skip something
    they love because it was too hard.

---

## 3. YouTube

### 3.1 Covington, Adams and Sargin, "Deep Neural Networks for YouTube Recommendations", RecSys 2016 (Primary)

Sources: [Google Research](https://research.google/pubs/deep-neural-networks-for-youtube-recommendations/),
[PDF](https://static.googleusercontent.com/media/research.google.com/en//pubs/archive/45530.pdf).

The paper has two stages: candidate generation ("millions" → "hundreds"), then ranking.

**Candidate generation**
- **The task.** Recommendation is framed as "extreme multiclass classification": predict the
  *next* watch among millions of videos with a softmax.
- **User and video vectors.** The network's last hidden layer is the user vector. The softmax
  weights are the video vectors. Serving is an approximate nearest-neighbour lookup.
  - This is the ancestor of every "two tower" system.
- **Inputs.** Averaged embeddings of the last 50 watches and 50 search tokens, plus geography,
  demographics and an **"example age"** feature, so the model can prefer fresh videos.
- **Lessons the paper states explicitly:**
  - Train on **all** watches, including ones not from recommendations. "Otherwise, it would be
    very difficult for new content to surface and the recommender would be overly biased
    towards exploitation."
  - Generate **a fixed number of examples per user**, so heavy users don't dominate the loss.
  - Predict the **next** watch from history up to that point. Don't predict a random held-out
    watch, which "leaks future information". Co-watch is asymmetric: people discover a genre
    through broadly popular items "before focusing on smaller niches".
  - Withhold some information, such as the order of search queries. Otherwise the model just
    replays your last search: "reproducing the user's last search page as homepage
    recommendations performs very poorly".

**Ranking**
- **Objective.** Rank by **expected watch time per impression**: weighted logistic regression
  where positive examples are weighted by watch time. "Ranking by click-through rate often
  promotes deceptive videos that the user does not complete ('clickbait') whereas watch time
  better captures engagement."
- **The strongest features describe the user's past interaction with this item and similar
  items.** Examples: "how many videos has the user watched from this channel? When was the last
  time the user watched a video on this topic?" These "generalize well across disparate items".
- **Pass candidate sources to the ranker as features.** "Which sources nominated this video
  candidate? What scores did they assign?"
- **Churn.** Features counting past impressions of an item mean a video recommended but not
  watched is demoted next time, so "successive requests do not return identical lists".

### 3.2 Zhao et al., "Recommending What Video to Watch Next: A Multitask Ranking System", RecSys 2019 (Primary)

Source: [PDF](https://daiwk.github.io/assets/youtube-multitask.pdf).

- **Candidate sources are explicitly multiple.** "One algorithm generates candidates by
  matching topics of query video. Another algorithm retrieves candidate videos based on how
  often the video has been watched together with the query video." There is also a sequence
  model over user history.
  - These are topic matching, co-watch and embedding: the three generalisation mechanisms in
    one system.
- **Objectives come in two groups.**
  - *Engagement*: clicks and time watched.
  - *Satisfaction*: likes, dismissals and ratings.
- **Architecture.**
  - Multi-gate Mixture-of-Experts (MMoE) shares capacity across conflicting objectives.
  - A combination function of "weighted multiplication" with "manually tuned" weights. Again, a
    value model.
- **Selection bias.** A shallow tower takes position and other bias features, so the model
  doesn't learn "it was clicked because it was ranked first". Okiri should log **position**
  with every impression for the same reason.

### 3.3 Later YouTube work (Primary)

- **Two Tower retrieval with sampling-bias correction**, Yi et al., RecSys 2019
  ([Google Research](https://research.google/pubs/sampling-bias-corrected-neural-modeling-for-large-corpus-item-recommendations/)):
  - an in-batch softmax two-tower model whose item tower uses content features;
  - a streaming estimate of item frequency corrects popularity bias;
  - deployed as YouTube's "Neural Deep Retrieval".
- **Diversity with determinantal point processes**, Wilhelm et al., CIKM 2018
  ([DOI](https://doi.org/10.1145/3269206.3272018)):
  - a learned diversity re-ranker on the homepage;
  - it improved short- and long-term engagement in live tests;
  - the paper's motivation is that heuristic diversity rules are crude.
  - For a small catalogue, MMR, a simpler predecessor, is enough (Inferred).
- **"On YouTube's recommendation system"**, Cristos Goodrow, 15 September 2021
  ([YouTube blog](https://blog.youtube/inside-youtube/on-youtubes-recommendation-system/)):
  - "Over 80 billion" signals, including clicks, watch time, survey responses, shares, likes and
    dislikes;
  - watch time was added in 2012 because clicks misled;
  - **valued watch time**: only time on videos rated 4–5 stars in surveys counts, and a model
    predicts survey answers for everyone;
  - borderline content is demoted, with a goal of under 0.5% of views from recommendations;
  - users can pause, edit or delete their watch and search history.

---

## 4. X (Twitter): the open-sourced algorithm

Sources: [twitter/the-algorithm](https://github.com/twitter/the-algorithm),
[twitter/the-algorithm-ml](https://github.com/twitter/the-algorithm-ml), and the 31 March 2023
engineering post
([blog](https://blog.x.com/engineering/en_us/topics/open-source/2023/twitter-recommendation-algorithm);
it was behind a bot wall when fetched, so the details below come from the repository READMEs).

### 4.1 The pipeline (Primary, from READMEs)

From [`home-mixer/README.md`](https://github.com/twitter/the-algorithm/blob/main/home-mixer/README.md):

1. **Candidate generation.** Fetch from several candidate sources:
   - the Earlybird search index: in-network posts, "~50% of posts come from this candidate
     source";
   - UTEG: an in-memory user–tweet interaction graph, traversed to find what similar users
     engaged with;
   - tweet-mixer / CR-Mixer: out-of-network candidates from embedding services;
   - the Follow Recommendation Service.
2. **Feature hydration.** "Fetch the ~6000 features needed for ranking."
3. **Scoring and ranking** with the light ranker, then the **heavy ranker**.
4. **Filters and heuristics.**
   - Author diversity.
   - Balance between in-network and out-of-network content.
   - **Feedback fatigue**, which lowers scores where the user gave negative feedback.
   - Removal of duplicates and previously seen posts.
   - Visibility filtering: blocks, mutes, NSFW settings, legal rules.
5. **Mixing.** Interleave non-tweet content: ads, who-to-follow modules and prompts.

**Lesson for Okiri:** this maps one-to-one onto For you. The "mixing" step is where learning
cards go.

### 4.2 Interest representations (Primary)

From [`simclusters_v2/README.md`](https://github.com/twitter/the-algorithm/blob/main/src/scala/com/twitter/simclusters_v2/README.md)
and the main README:
- **SimClusters, which turns the follow graph into topics.**
  - Producer–producer similarity is the cosine of their follower sets.
  - Community detection on that graph gives "around 145k communities" over the top 20M
    producers ("KnownFor").
  - Each consumer gets an **InterestedIn** vector over communities: "to capture consumer's
    long-term interest".
  - **Tweet embeddings start empty and grow**: "the InterestedIn vector of each user who Fav-ed
    the tweet is added to the tweet vector", updated in real time.
  - **Topic embeddings** are the sum of their followers' interest vectors.
  - So an item's topic is learned from *who engages with it*. This is co-engagement
    generalisation in its purest form.
- **TwHIN:** "dense knowledge graph embeddings for Users and Posts".
- **RealGraph:** predicts the likelihood that one user interacts with another.
- **Tweepcred:** a PageRank-style reputation score.

### 4.3 The heavy ranker and its published weights (Primary)

From [`projects/home/recap/README.md`](https://github.com/twitter/the-algorithm-ml/blob/main/projects/home/recap/README.md):
- A parallel MaskNet that outputs a probability per engagement type.
- The final score is a weighted sum. The weights as of 5 April 2023:

| Predicted action | Weight | Read as |
|---|---|---|
| like (fav) | 0.5 | baseline |
| retweet | 1.0 | 2 likes |
| reply | 13.5 | 27 likes |
| good profile click | 12.0 | |
| good click (open and stay) | 11.0 / 10.0 (v2) | |
| video watched 50% | 0.005 | nearly nothing (X is not video-first) |
| reply that the author engages with | 75.0 | 150 likes |
| negative feedback (show less, mute, block) | **−74.0** | one predicted "show less" cancels about 150 likes |
| report | **−369.0** | |

**Lessons for Okiri:**
- Weights are on very different scales because base rates differ. A like is common, a report
  is rare. The weights express how much the business values each outcome *after* accounting
  for rarity.
- Negative feedback must be weighted heavily, or the feed keeps serving "almost liked it"
  content that users quietly hate.
- X weights conversation. TikTok and Reels weight completion and shares. Okiri should weight
  **completion, saves (bookmarks), shares and learning actions**.

---

## 5. Open-source building blocks a small team can use

| Need | Building block | Notes for Okiri (Supabase) |
|---|---|---|
| Vector store and nearest neighbours | **pgvector** ([GitHub](https://github.com/pgvector/pgvector)) | HNSW gives a better speed/recall trade-off than IVFFlat and can be created on an empty table. Indexes support `vector` up to 2,000 dims and `halfvec` up to 4,000. Default `hnsw.ef_search` is 40; **filtered queries can return too few rows**, so enable `hnsw.iterative_scan` (`strict_order` or `relaxed_order`). Built into Supabase. |
| Text embeddings for French content | **multilingual-e5-small** ([model card](https://huggingface.co/intfloat/multilingual-e5-small)) | 384 dims, 12 layers, 512-token input, MIT licence, French supported. Inputs need the `query: ` / `passage: ` prefixes. A hosted multilingual embedding API is the no-ops alternative. |
| Embeddings inside Supabase Edge Functions | Built-in `gte-small` ([docs](https://supabase.com/docs/guides/functions/ai-models)) | **Not suitable**: the docs say it "exclusively caters to English texts". Okiri's titles and transcripts are French. |
| Exact ANN at scale | FAISS (used by Instagram, per the posts above) | Not needed below a few million items. pgvector is enough. |
| Two Tower training | TensorFlow Recommenders, PyTorch | Only for v3, once there is engagement data. |
| Item–item co-engagement | Plain SQL counts (and/or implicit ALS) | "Users who completed A also completed B", computed nightly. This is the ig2vec / "watched together" idea at small scale. |
| Exploration | Contextual bandits: LinUCB, Li et al., WWW 2010 ([arXiv 1003.0146](https://arxiv.org/abs/1003.0146)); Thompson sampling | LinUCB gave a 12.5% click lift over a context-free bandit on Yahoo's front page (33M events). The same paper shows how to **evaluate offline by replaying logged random traffic**, so log exploration propensities. Per-topic Beta–Bernoulli Thompson sampling is about 20 lines of code. |
| Multi-task ranking | Logistic regression or LightGBM per action, then a value model | MMoE is unnecessary at Okiri's scale. Separate per-task models are fine (Inferred). |
| Diversity | MMR (maximal marginal relevance), or a DPP later | A greedy MMR over embeddings, with creator and topic caps. |

---

## 6. Synthesis

### 6.1 The common architecture

```
                 ┌──────────── candidate sources (each with a quota) ────────────┐
  user state ──▶ │ embedding ANN │ similar-to-recent │ co-engagement │ topics   │
  (long-term +   │ trending      │ fresh            │ exploration   │ social*  │
   session)      └───────────────────────────────┬───────────────────────────────┘
                                                 ▼   thousands
                         filters: seen, blocked, not-interested, safety
                                                 ▼
                         light ranker (cheap, often distilled)   → ~100–500
                                                 ▼
                         heavy multi-task model: P(complete), P(like), P(share),
                         P(save), P(skip), P(not interested), …
                                                 ▼
                         value model = Σ wᵢ·Pᵢ  (hand-tuned weights, negatives large)
                                                 ▼
                         re-rank: author/sound spacing, topic caps, freshness,
                         exploration slots, integrity, mixing of other card types
                                                 ▼
                         page → user → events logged (impression, position, source,
                         score, dwell, completion, actions) → training data
```

\*Social graph sources (friends, following) do not apply to Okiri, which has no follows by
owner decision.

### 6.2 Signals, ranked by how much the evidence says they matter

| Rank | Signal | Evidence |
|---|---|---|
| 1 | **Watch completion / watch time** (duration-normalised), including rewatch and loop | TikTok 2020 ("finishes watching a longer video"); YouTube 2016 (expected watch time); Reels (watch all the way through); WSJ bot study (Reported); D2Q duration debiasing |
| 2 | **Shares and sends** | Reels reshare is the first-listed prediction; Mosseri's "sends per reach" (Reported); Explore (share) |
| 3 | **Saves** | Explore value model (w_save); Mosseri (Explore: like, save, share) |
| 4 | **Likes** | Everywhere, but weak: X gives 0.5 |
| 5 | **Comments and replies** | X (13.5, or 75 if the author engages); TikTok. *Okiri has no comments.* |
| 6 | **Negative feedback**: not interested, see less, hide creator, report | Very large negative weights (X −74 and −369); Explore P(see less); TikTok |
| 7 | **Fast skip / no dwell** | Implicit negative. YouTube "recommended but not watched → demoted" |
| 8 | **Past interaction with this creator or topic** | YouTube's "most important signals"; Mosseri (history with the poster) |
| 9 | **Item popularity and velocity** | Explore: "information about the post" matters most; Feed: "how quickly people interact" |
| 10 | **Freshness** | YouTube "example age"; Instagram velocity |
| 11 | **Locale, language, device** | TikTok: explicitly "lower weight" |
| — | **Surveys** ("does this match your interests?") | YouTube valued watch time; Meta UTIS. Used to *calibrate* the others |

### 6.3 How interest generalises: "likes basketball → sports → other sports"

All three platforms with published detail use **several generalisation paths at once**, as
separate candidate sources, and let the ranker arbitrate:

1. **Content similarity (embeddings).** A basketball highlight's embedding sits near other
   basketball clips, then other sports. Retrieval by nearest neighbour to the user's recent
   positives naturally returns "more basketball, some football". Works on day one with no other
   users. (YouTube topic matching, Instagram user-history retrieval.)
2. **Behavioural similarity (co-engagement).** People who complete basketball clips also
   complete sneaker reviews and hip-hop. This finds **cross-domain** neighbours that content
   similarity misses. It needs users. (ig2vec, YouTube co-watch, X UTEG and SimClusters.)
3. **Explicit structure (topic hierarchy or communities).** A child topic's affinity raises the
   parent, and siblings inherit a share. Explainable ("because you watch sports"). Works on day
   one. Gives the UI a "Manage topics"-style control. (TikTok's top-level topics, X topic
   embeddings, YouTube topic matching.)
4. **Exploration** then *tests* the generalisation. Showing football to a basketball fan is an
   experiment. The response updates the hierarchy weights for that user.

**Inferred design rule:** generalise **up** the hierarchy quickly (sports), but go **sideways**
(football, tennis) through exploration slots and measured responses. Otherwise one basketball
like floods the feed with every sport.

### 6.4 How cold start works

| Problem | Platform practice | Source |
|---|---|---|
| New user, no signals | Optional interest picker; otherwise popular content; personalise from the first likes, comments and replays | TikTok 2020 |
| Learning fast | Real-time or minute-level model updates; session features | Monolith; YouTube "up-to-the-second impression and watch history … vital" |
| Weak or implicit signals | Weight strong signals (completion on a longer video) above weak ones (country) | TikTok 2020 |
| New items, no stats | Train on all watches, not just recommended ones; "example age"; content-feature item towers; (Unverified: TikTok's small-audience first test) | YouTube 2016, Yi et al. 2019 |
| Bad first impressions | Refresh / reset; "Not interested"; topic sliders | TikTok 2023, 2025 |

### 6.5 How they avoid filter bubbles and repetition

| Rule | Who | Source |
|---|---|---|
| Never two in a row from the same creator (or sound) | TikTok, Instagram, X | TikTok 2020/2021/2023; Explore 2023; X home-mixer |
| Escalating penalty for repeated author or seed | Instagram | Explore 2019 |
| Never show already-seen items; impression-count features demote "shown but ignored" | TikTok, X, YouTube | TikTok 2023; X home-mixer; YouTube 2016 |
| Break up clusters of a sensitive theme in the eligible set | TikTok | TikTok 2021, 2023 |
| Deliberate exploration outside known interests | TikTok, every bandit system | TikTok 2020 |
| Balance between content sources (in-network vs out-of-network) | X | home-mixer |
| Learned diversity re-ranker (DPP) | YouTube | Wilhelm et al. 2018 |
| User controls: refresh, topic sliders, keyword filters, not interested | TikTok, Meta | TikTok 2023/2025; Meta 2023 |
| Survey-calibrated "true interest" rather than raw engagement | Meta, YouTube | UTIS 2026; YouTube 2021 |

### 6.6 What none of them optimise for, and where Okiri must differ

All four optimise **engagement and satisfaction**. Okiri must also optimise **learning**, and the
two can conflict: the most engaging clip may be incomprehensible, or English-heavy.
Second-language research gives a concrete target:
- readers need about 95–98% of running words known for adequate comprehension
  ([Hu & Nation 2000; contested replication 2023](https://eprints.lancs.ac.uk/id/eprint/210922));
- listeners need about 95%
  ([van Zeeland & Schmitt 2013](https://www.cambridge.org/core/journals/language-teaching/article/how-much-vocabulary-is-needed-to-use-english-replication-of-van-zeeland-schmitt-2012-nation-2006-and-cobb-2007/1D217A56A2E0056E67802A6A8360FDDE)).

That gives Okiri a measurable **comprehensibility** feature per clip per learner: known-word
coverage of the transcript against the learner's known words. No social platform has this.
The design document makes it a first-class term in the value model.

---

## 7. Gaps and caveats

- **TikTok's actual ranking model is not public.** The official posts list signals but not
  weights. Monolith is ByteDance infrastructure, deployed in BytePlus; that TikTok uses it is
  Inferred. The "Algo 101" formula was confirmed authentic by TikTok but is described as
  simplified.
- **The small-audience first test for new TikTok videos is folklore.** No primary source was
  found.
- **X's weights are a 2023 snapshot.** The code has not been meaningfully updated since, and X
  has said its ranking changed (Reported).
- **Mosseri's "sends per reach" remarks** were made in Instagram videos that could not be
  fetched; secondary coverage is consistent.
- **Two primary pages could not be read directly**: X's engineering blog (bot wall) and Meta's
  Reels-specific system card (404 at the URL tried). Their content was cross-checked against
  the repository READMEs and the Meta newsroom post.

## References

TikTok and ByteDance
- TikTok, "How TikTok recommends videos #ForYou", 18 June 2020. https://newsroom.tiktok.com/en-us/how-tiktok-recommends-videos-for-you
- TikTok, "An update on our work to safeguard and diversify recommendations", 16 December 2021. https://newsroom.tiktok.com/an-update-on-our-work-to-safeguard-and-diversify-recommendations?lang=en
- TikTok, "Introducing a way to refresh your For You feed", 16 March 2023. https://newsroom.tiktok.com/introducing-a-way-to-refresh-your-for-you-feed-on-tiktok?lang=en
- TikTok, "New features to help you control your scroll", 3 June 2025. https://newsroom.tiktok.com/tiktoks-new-features-to-help-you-control-your-scroll
- TikTok Help, "Manage topics". https://support.tiktok.com/en/account-and-privacy/account-privacy-settings/manage-topics
- Liu et al., "Monolith: Real Time Recommendation System With Collisionless Embedding Table", ORSUM@RecSys 2022. https://arxiv.org/abs/2209.07663
- Gao et al., "Deep Retrieval: Learning a Retrievable Structure for Large-Scale Recommendations", 2020 (ByteDance authorship widely reported; not shown on the arXiv page). https://arxiv.org/abs/2007.07203
- Reported: NYT "Algo 101" coverage. https://gizmodo.com/leaked-tiktok-doc-reveals-its-obvious-secret-to-an-addi-1848166901
- Reported: WSJ bot investigation, July 2021 (summary). https://www.infodocket.com/2021/07/22/wall-st-journal-video-investigation-how-tiktoks-algorithm-figures-out-your-deepest-desires/
- Zhan et al. (Kuaishou), "Deconfounding Duration Bias in Watch-time Prediction for Video Recommendation", 2022. https://arxiv.org/abs/2206.06003

Meta and Instagram
- "Powered by AI: Instagram's Explore recommender system", 25 November 2019. https://ai.meta.com/blog/powered-by-ai-instagrams-explore-recommender-system/
- "Scaling the Instagram Explore recommendations system", 9 August 2023. https://engineering.fb.com/2023/08/09/ml-applications/scaling-instagram-explore-recommendations-system/
- Mosseri, "Instagram Ranking Explained", 31 May 2023. https://about.instagram.com/blog/announcements/instagram-ranking-explained
- Clegg, "How AI Influences What You See on Facebook and Instagram", 29 June 2023. https://about.fb.com/news/2023/06/how-ai-ranks-content-on-facebook-and-instagram/
- Meta Transparency Center, "Our approach to explaining ranking". https://transparency.meta.com/features/explaining-ranking/
- "Adapting the Facebook Reels RecSys AI Model Based on User Feedback", 14 January 2026. https://engineering.fb.com/2026/01/14/ml-applications/adapting-the-facebook-reels-recsys-ai-model-based-on-user-feedback/
- Reported: Mosseri on sends per reach. https://www.socialmediatoday.com/news/instagram-chief-post-share-rates-key-driver-reach/716540/

YouTube and Google
- Covington, Adams, Sargin, "Deep Neural Networks for YouTube Recommendations", RecSys 2016. https://research.google/pubs/deep-neural-networks-for-youtube-recommendations/
- Zhao et al., "Recommending What Video to Watch Next: A Multitask Ranking System", RecSys 2019. https://daiwk.github.io/assets/youtube-multitask.pdf
- Yi et al., "Sampling-Bias-Corrected Neural Modeling for Large Corpus Item Recommendations", RecSys 2019. https://research.google/pubs/sampling-bias-corrected-neural-modeling-for-large-corpus-item-recommendations/
- Wilhelm et al., "Practical Diversified Recommendations on YouTube with Determinantal Point Processes", CIKM 2018. https://doi.org/10.1145/3269206.3272018
- Goodrow, "On YouTube's recommendation system", 15 September 2021. https://blog.youtube/inside-youtube/on-youtubes-recommendation-system/
- YouTube Data API, Videos resource (`topicDetails.topicCategories`). https://developers.google.com/youtube/v3/docs/videos
- YouTube API Services Developer Policies (30-day storage, derived data). https://developers.google.com/youtube/terms/developer-policies

X / Twitter
- twitter/the-algorithm. https://github.com/twitter/the-algorithm
- home-mixer README. https://github.com/twitter/the-algorithm/blob/main/home-mixer/README.md
- SimClusters README. https://github.com/twitter/the-algorithm/blob/main/src/scala/com/twitter/simclusters_v2/README.md
- twitter/the-algorithm-ml, heavy ranker README. https://github.com/twitter/the-algorithm-ml/blob/main/projects/home/recap/README.md
- "Twitter's Recommendation Algorithm", 31 March 2023. https://blog.x.com/engineering/en_us/topics/open-source/2023/twitter-recommendation-algorithm

Building blocks and language-learning research
- pgvector. https://github.com/pgvector/pgvector
- intfloat/multilingual-e5-small. https://huggingface.co/intfloat/multilingual-e5-small
- Supabase Edge Functions AI models (gte-small, English only). https://supabase.com/docs/guides/functions/ai-models
- Li, Chu, Langford, Schapire, "A Contextual-Bandit Approach to Personalized News Article Recommendation", WWW 2010. https://arxiv.org/abs/1003.0146
- Hu & Nation (2000) replication, "Unknown Vocabulary Density and Reading Comprehension". https://eprints.lancs.ac.uk/id/eprint/210922
- van Zeeland & Schmitt, lexical coverage in listening, and its replication. https://www.cambridge.org/core/journals/language-teaching/article/how-much-vocabulary-is-needed-to-use-english-replication-of-van-zeeland-schmitt-2012-nation-2006-and-cobb-2007/1D217A56A2E0056E67802A6A8360FDDE
