"""A Python port of the feed engine's decision path, in three states, for the Engine v3 study.

  A  main today            taste v2 as shipped (centring frozen at write time, watched fraction over
                           the whole window, idle loops read as rewatches, two-tap domain mute,
                           exploration slots that take the best card by value while taste is cold).
  B  main + F2's phase B   raw deltas centred when read, attention over min(window, 30 s), no idle
                           rewatch, mute needs three sub-topics, exploration to the least-seen domain,
                           an early leave is a bandit failure.
  C  B + launch upgrades   each one a switch in `Upgrades`, so every claim can be ablated.

It mirrors, by name, `FeedScorer.value` (the value model and its Tuning constants),
`FeedTaste.learn` / `TasteSnapshot.score` (node evidence, parent write, back-off read, session
and creator and format layers, the domain bandit), `Comprehensibility` (coverage, the window,
Learning(u,i)), `FeedComposer.nextChoice` (the composition rules and their relaxation order) and
`FeedSession`. It leaves out what the question does not need: learning inserts (quick checks,
packs, scenes), follows, music appetite, the profile layer (no interest picker at launch), the
first-open starter stage, news rewriting and decay over days (a run is a week; the half-life is 30
days). It is a LAB for comparing mechanisms, not the shipped engine: where the Swift harness
measures the same golden on the real engine, the design document prints both.
"""
from __future__ import annotations

import math
import random
from dataclasses import dataclass, field

import numpy as np

from world import (Catalogue, Item, NODE_COUNT, NODES_PER_DOMAIN, DOMAIN_COUNT, LEVEL_ORDER,
                   FRENCH_BAND_EDGES, CoverageWindow, WINDOW_DUAL, WINDOW_A2, WINDOW_B1, domain_of, fit_of)

# --- Tuning (ios/Okiri/Services/Tuning.swift, values on both A and B unless noted) ---------
W_COMPLETE, W_LIKE, W_SAVE, W_SHARE, W_SKIP, W_NI = 1.0, 0.5, 1.5, 2.0, 0.8, 6.0
W_LEARNING, W_FRESH, W_EXPLORE, W_LOAD = 1.0, 0.3, 0.6, 1.0
BETA_AFF, BETA_CREATOR, BETA_FORMAT, BETA_FIT, BETA_NEAR = 2.0, 0.8, 0.5, 1.5, 2.0
KIND_INDEX = {"short": 0, "clip": 1, "news": 2}
PRIOR_COMPLETE = [0.45, 0.35, 0.30]
PRIOR_LIKE = [0.08, 0.06, 0.03]
PRIOR_SAVE = [0.02, 0.03, 0.03]
PRIOR_SHARE = [0.01, 0.01, 0.01]
PRIOR_SKIP = [0.35, 0.40, 0.35]
PRIOR_NI = [0.01, 0.01, 0.01]
PRIOR_SHRINK = 20.0
PROB_FLOOR = 0.001
LOAD_BUDGET, LOAD_GAIN, LOAD_MAX, LOAD_FREE_TYPES, LOAD_SLOPE = 0.12, 3.0, 0.4, 20.0, 0.2
FLOW_TARGET, FLOW_WINDOW, FLOW_MIN = 0.85, 8, 4
FLOW_HARD_TAPS, FLOW_SUCCESS_FRACTION = 3, 0.3
LEARN_FIT_BASE, LEARN_NEW_W, LEARN_CORE_W, NEW_WORDS_CAP, CORE_WORDS_CAP = 0.6, 0.4, 0.3, 5, 3
NO_LEX_DISCOUNT, LEVEL_FIT_FALLOFF, STRETCH_MIN_FIT = 0.8, 0.5, 0.3
VIDEO_FRESH_DAYS, NEWS_HALF_LIFE_H = 14.0, 24.0
# taste
WATCHED_W, NEUTRAL0, SKIP_DELTA, LIKE_DELTA, SAVE_DELTA, SHARE_DELTA, REWATCH_DELTA, NI_DELTA = \
    0.3, 0.4, -0.1, 0.3, 0.25, 0.5, 0.3, -0.5
PARENT_SHARE, NODE_SCALE, NODE_SHRINK = 0.5, 3.0, 2.0
SESSION_W, SESSION_HALF_LIFE = 0.6, 10.0
CREATOR_WATCHED, CREATOR_SKIP, FORMAT_DELTA = 0.15, -0.05, 0.05
SKIP_BELOW_WINDOW = 0.3
TOL_STEP, TOL_RANGE, TOL_TAP_STEP, TOL_FREE_TAPS = 0.01, 0.05, 0.005, 2
DWELL_RATE, DWELL_RANGE = 0.1, (0.2, 0.9)
COMPLETE_FRACTION = 0.8
BANDIT_STRENGTH, BANDIT_PRIOR, BANDIT_LOW_EVIDENCE, BANDIT_NI_FAILS = 5.0, 0.35, 20.0, 3.0
FAST_SKIP_SECONDS = 2.0
NEWS_READ_MIN, NEWS_READ_FULL = 8.0, 40.0
MUTE_THRESHOLD = -0.9
# B only (FeedTaste.swift "Engine accuracy tuning")
KIND_MEAN_SHRINK, TOPIC_NEUTRAL, SKIP_TOPIC_SCALE, LEFT_EARLY, MUTE_NODES = 3.0, 0.3, 2.5, 0.15, 3
ATTENTION_FULL_SECONDS = 30.0
EXPLORE_LIKED_ABOVE, EXPLORE_DISLIKED_BELOW = 0.15, -0.05
# composer
CREATOR_SPACING, MAX_KIND_RUN, TOPIC_RUN_MAX = 4, 3, 2
DOMAIN_WINDOW, DOMAIN_SHARE_MAX, DOMAIN_CAP_MIN_POSITIVE = 12, 0.4, 3
NODE_WINDOW, NODE_WINDOW_MAX = 20, 4
NEWS_SHARE_MAX, MIX_EASY, MIX_STRETCH = 0.25, 0.2, 0.1
EXPLORE_SHARE, EXPLORE_PER_PAGE, EXPLORE_NO_EARLY, BORED_RUN = 0.15, 2, 2, 3
SCRIPT_CARDS, SCRIPT_OPENERS = 12, (1, 2, 6)     # firstSessionScriptedCards; music, comedy, lifestyle
LOCKED_AHEAD = 2                                 # feedLockedAhead
STRUGGLE_COUNT, STRUGGLE_WINDOW, STRUGGLE_EASY = 2, 5, 4
ZONE_COMFORT, ZONE_STRETCH = 0.95, 0.85
# vocabulary prior
VOCAB_TARGET = {"A1": 1000, "A2": 2000, "B1": 3000, "B2": 5000, "C1": 8000, "C2": 12000}
PRIOR_TARGET_SHARE, PRIOR_DAY_ONE_SHARE, PRIOR_SLOPE = 0.5, 0.1, 2.5
ASSUMED_KNOWN_P, LEMMA_PRIOR_STRENGTH = 0.8, 2.0
# pool double (SimCandidateSource.v2Quotas)
POOL_LIMIT = 150
POOL_QUOTAS = [("adjacent", 0.10), ("trending", 0.10), ("fresh", 0.10), ("explore", 0.10), ("news", 0.15)]
POOL_BAND_BELOW, POOL_BAND_ABOVE, POOL_FRESH_DAYS = 2, 1, 3.0


def sigmoid(x):
    return 1 / (1 + math.exp(-max(-30.0, min(30.0, x))))


def logit(p):
    q = min(1 - PROB_FLOOR, max(PROB_FLOOR, p))
    return math.log(q / (1 - q))


@dataclass
class Upgrades:
    """The launch upgrades of state C. All off = state B (or A with `taste='A'`)."""
    taste: str = "B"                 # 'A' or 'B': which taste rules run
    content_priors: bool = False     # C1: content-derived completion priors per item (a noisy quality proxy)
    prior_evidence: float = 12.0     #     pseudo-impressions the proxy is worth (shrunk by PRIOR_SHRINK like a server prior)
    smart_explore: bool = False      # C2: exploration slots sample domains by posterior (Thompson), not least-seen
    fast_cold: bool = False          # C2: evidence-aware learning rate while a node is new (K = a / (1 + b n))
    embed_taste: bool = False        # C3: a dense taste vector over content embeddings, long-term and session
    embed_weight: float = 0.6
    calibrate: bool = False          # C4: per-learner online calibration of the completion prediction
    time_aware: bool = False         # C5: value per expected minute, learning term from expected new words
    learn_rate: bool = False         # C5b: a term for the words a card is expected to teach per minute on it
    learn_rate_weight: float = 0.5
    behaviour_level: bool = False    # C8: per-item difficulty offsets learned from behaviour (items without a profile)
    loop_guard: bool = False         # a deliberate replay counts; an idle loop never does (already B's rule for idle)
    adaptive_script: bool = False    # C2: the first session's scripted cards 4-12 follow the reactions so far
    session_intent: bool = False     # C: the session layer on the long-term layer's scale, and a refetch when intent moves
    session_gain: float = 3.0
    embed_retrieval: bool = False    # C3b: a "similar" source: nearest neighbours of the items the learner liked
    oracle_hints: bool = False       # DIAGNOSTIC ONLY: the request hints carry the true taste as well
    oracle_taste: bool = False       # DIAGNOSTIC ONLY (headroom): the engine is handed the viewer's true topic taste
    sampled_choice: bool = False     # logging rule 3: an ordinary slot is a draw from the top five, p ~ exp(V / T)
    choice_temperature: float = 0.08


STATE_A = Upgrades(taste="A")
STATE_B = Upgrades(taste="B")
# State C: only the upgrades that moved a golden the same way alone on B and when removed from C
# (see `feedlab.py --ablate`). Tested and left out because they did not: `embed_taste` (a taste
# vector on the phone), `session_intent`, `adaptive_script`, `time_aware`, `learn_rate`, `fast_cold`,
# and `behaviour_level` (store mode only). They stay as switches.
STATE_C = Upgrades(taste="B", content_priors=True, calibrate=True, smart_explore=True,
                   embed_retrieval=True, sampled_choice=True)


@dataclass
class Conditions:
    """What the server and the catalogue give the engine (the same for A, B and C in one run)."""
    server_knows_quality: bool = False   # False = launch (no users, so no population statistics)
    lex_on_video: bool = True            # False = store mode: third-party video carries no lexical profile
    band_tag_noise: float = 0.0          # chance a video's level tag is one band off
    proxy_corr: float = 0.45             # correlation of the content-derived quality proxy with true quality
    cards_per_session: int = 24          # content cards (a 30-card session at a 20% learning share)
    refetch_every: int = 12


class Engine:
    def __init__(self, cat: Catalogue, level: str | None, up: Upgrades, cond: Conditions, seed: int):
        self.cat, self.up, self.cond = cat, up, cond
        self.rng = random.Random(seed)
        self.level = level                       # None = declared beginner (day one)
        self.level_order = LEVEL_ORDER[level] if level else 0
        self.window = WINDOW_DUAL if level in (None, "A1") else (WINDOW_A2 if level == "A2" else WINDOW_B1)
        self.tolerance = 0.0
        # taste
        self.node = {}        # key -> [sum, weight, {kind: w}]   (keys: ('n', node) or ('d', domain))
        self.kind_tot = {}    # kind -> [sum, weight]
        self.dwell_base = {}
        self.creator = {}
        self.fmt = {}
        self.bandit = {}      # domain -> [successes, failures]
        self.session = {}
        self.session_cards = 0
        self.recent = []      # (fast_skip, too_hard)
        self.easy_left = 0
        self.ni_marks = []    # (node, creator, domain)
        self.ni_nodes, self.ni_creators = set(), set()
        self.muted = set()
        self.domain_ni_count = {}
        self.seen = set()
        # vocabulary belief
        mid = (VOCAB_TARGET[level] * PRIOR_TARGET_SHARE) if level else VOCAB_TARGET["A1"] * PRIOR_DAY_ONE_SHARE
        self.band_p = self._band_text_probabilities(mid)
        self.tracked = {}     # rank -> P(known)
        self.tracked_version = 0
        self._cov_cache = {}
        # flow
        self.outcomes = []
        # composer cadence
        self.marks = []       # dict(node, domain, cls, explore, news, creator, kind)
        self.content_cards = 0
        self.news_cards = 0
        self.explore_cards = 0
        # upgrades' state
        d = cat.embed_dims if cat.style_dims > 0 else 0
        self.vec_long = np.zeros(d)
        self.vec_long_n = 0.0
        self.vec_session = np.zeros(d)
        self.oracle_viewer = None
        self.liked_items = []
        self.cal = np.zeros(4)            # calibration weights: bias, per-kind offsets (short, clip, news)
        self.cal_n = 0
        self.item_offset = {}             # C8: creator -> difficulty offset learned from behaviour
        self.proxy = {}
        if cat.items:
            prng = random.Random(seed * 7 + 3)
            rho = cond.proxy_corr
            for it in cat.items:
                self.proxy[it.index] = rho * it.quality + math.sqrt(max(0.0, 1 - rho * rho)) * prng.gauss(0, 1) * 1.0
        self.band_tag = {}
        tprng = random.Random(seed * 13 + 5)
        for it in cat.items:
            b = LEVEL_ORDER[it.band]
            if cond.band_tag_noise > 0 and it.kind != "news" and tprng.random() < cond.band_tag_noise:
                b = max(0, min(4, b + tprng.choice([-1, 1])))
            self.band_tag[it.index] = b

    # ---------------------------------------------------------------- vocabulary / comprehension
    def _band_text_probabilities(self, midpoint):
        edges = FRENCH_BAND_EDGES
        out, low = [], 1
        for i in range(len(edges) + 1):
            high = edges[i] if i < len(edges) else edges[-1] + (edges[-1] - edges[-2])
            r = np.arange(low, high + 1, dtype=float)
            p = 1 / (1 + np.exp(-PRIOR_SLOPE * (math.log(max(1.0, midpoint)) - np.log(r))))
            w = 1 / r
            out.append(float((p * w).sum() / w.sum()))
            low = high + 1
        return np.array(out)

    def has_lex(self, it: Item) -> bool:
        return self.cond.lex_on_video or it.kind == "news"

    def comprehension(self, it: Item):
        """(coverage or None, fit, class, new_words, unknown_types)."""
        key = it.index
        hit = self._cov_cache.get(key)
        if hit and hit[0] == self.tracked_version and hit[1] == self.tolerance:
            return hit[2]
        if not self.has_lex(it):
            gap = abs(self.band_tag[it.index] - self.level_order)
            if self.up.behaviour_level:
                gap = abs(self.band_tag[it.index] + self.item_offset.get(it.creator, 0.0) - self.level_order)
            fit = NO_LEX_DISCOUNT * max(0.0, 1 - gap * LEVEL_FIT_FALLOFF)
            out = (None, fit, None, 0.0, None)
        else:
            p = self.band_p[np.minimum(it.lemma_bands, len(self.band_p)) - 1].copy()
            if self.tracked:
                for i, rk in enumerate(it.ranks):
                    t = self.tracked.get(int(rk))
                    if t is not None:
                        p[i] = t
            cov = float((it.counts * p).sum() / max(1, it.tokens))
            w = self._shifted_window()
            fit = fit_of(cov, w)
            if cov > w.plateau_high:
                cls = "easy"
            elif cov >= w.plateau_low:
                cls = "comfort"
            else:
                cls = "stretch" if fit >= STRETCH_MIN_FIT else "ineligible"
            assumed = 0
            for bp in self.band_p:
                if bp >= ASSUMED_KNOWN_P:
                    assumed += 1
                else:
                    break
            frontier = min(len(self.band_p), assumed + 1)
            mask = it.lemma_bands <= frontier
            new_words = min(1.0, float((1 - p[mask]).sum()) / NEW_WORDS_CAP)
            unknown_types = float((1 - p).sum())
            out = (cov, fit, cls, new_words, unknown_types)
        self._cov_cache[key] = (self.tracked_version, self.tolerance, out)
        return out

    def _shifted_window(self):
        t = self.tolerance
        w = self.window
        return CoverageWindow(w.plateau_low - t, w.plateau_high, w.zero_at - t, w.value_at_full)

    # ---------------------------------------------------------------- taste read
    def _mean_delta(self, kind):
        tot = self.kind_tot.get(kind)
        if not tot or tot[1] <= 1e-9:
            return 0.0
        if self.up.taste == "A":
            return tot[0] / tot[1]
        return tot[0] / (tot[1] + KIND_MEAN_SHRINK)

    def _node_value(self, key):
        e = self.node.get(key)
        if not e:
            return 0.0
        s, w = e[0], e[1]
        if self.up.taste != "A":
            s -= sum(seen * self._mean_delta(k) for k, seen in e[2].items())
        return max(-1.0, min(1.0, NODE_SCALE * s / (w + NODE_SHRINK)))

    def long_term(self, node):
        return self._node_value(("n", node)) + PARENT_SHARE * self._node_value(("d", domain_of(node)))

    def session_value(self, node):
        return self.session.get(("n", node), 0.0) + PARENT_SHARE * self.session.get(("d", domain_of(node)), 0.0)

    def evidence(self, node):
        e = self.node.get(("n", node))
        p = self.node.get(("d", domain_of(node)))
        return (e[1] if e else 0.0) + PARENT_SHARE * (p[1] if p else 0.0)

    def taste_combined(self, it: Item):
        if self.up.oracle_taste and self.oracle_viewer is not None:
            return max(-1.0, min(1.0, self.oracle_viewer.node_taste[it.node]))
        n = it.wire_node
        a = max(-1.0, min(1.0, self.long_term(n)))
        s = max(-1.0, min(1.0, self.session_value(n)))
        combined = max(-1.0, min(1.0, a + SESSION_W * s))
        if self.up.embed_taste and it.embedding is not None:
            e = 0.0
            if self.vec_long_n > 0:
                e += float(it.embedding @ self.vec_long) / (self.vec_long_n + 2.0) * 3.0
            e += SESSION_W * float(it.embedding @ self.vec_session)
            # The tree and the vector see the same events: the vector fills in where the tree has
            # little evidence for this node (a new node, a wrong tag), and yields as evidence grows.
            thin = 1.0 / (1.0 + self.evidence(n) / 3.0)
            combined = max(-1.0, min(1.0, combined + self.up.embed_weight * thin * max(-1.0, min(1.0, e))))
        return combined

    def near_blocked(self, it: Item):
        return it.wire_node in self.ni_nodes or it.creator in self.ni_creators

    def posterior(self, domain):
        s, f = self.bandit.get(domain, (0.0, 0.0))
        p = BANDIT_PRIOR
        return 1 + BANDIT_STRENGTH * p + s, 1 + BANDIT_STRENGTH * (1 - p) + f

    def low_evidence(self, domain):
        a, b = self.posterior(domain)
        return a + b < BANDIT_LOW_EVIDENCE

    def explore_novelty(self, domain):
        """B: a domain is an exploration target only while little seen and neither liked nor turned down."""
        read = self._node_value(("d", domain)) * (1 + 0.0)
        if not self.low_evidence(domain) or read > EXPLORE_LIKED_ABOVE or read < EXPLORE_DISLIKED_BELOW:
            return None
        e = self.node.get(("d", domain))
        return e[1] if e else 0.0

    # ---------------------------------------------------------------- value model
    def priors(self, it: Item):
        i = KIND_INDEX[it.kind]
        pc = PRIOR_COMPLETE[i]
        if self.up.content_priors:
            # C1: the item's content-derived completion prior, as a server prior with thin evidence.
            n = self.up.prior_evidence
            w = n / (n + PRIOR_SHRINK)
            server = sigmoid(logit(pc) + 0.5 * self.proxy[it.index])
            pc = w * server + (1 - w) * pc
        return pc, PRIOR_LIKE[i], PRIOR_SAVE[i], PRIOR_SHARE[i], PRIOR_SKIP[i], PRIOR_NI[i]

    def load_budget(self):
        recent = self.outcomes[-FLOW_WINDOW:]
        if len(recent) < FLOW_MIN:
            return LOAD_BUDGET
        rate = sum(recent) / len(recent)
        return min(LOAD_MAX, max(0.0, LOAD_BUDGET + LOAD_GAIN * (rate - FLOW_TARGET)))

    def predict_complete(self, it: Item, t=None, fit=None):
        if t is None:
            t = self.taste_combined(it)
        if fit is None:
            fit = self.comprehension(it)[1]
        pc = self.priors(it)[0]
        z = logit(pc) + BETA_AFF * t + BETA_CREATOR * self.creator.get(it.creator, 0.0) \
            + BETA_FORMAT * self.fmt.get(it.kind, 0.0) + BETA_FIT * (2 * min(1.0, max(0.0, fit)) - 1)
        if self.up.calibrate:
            z += self.cal[0] + self.cal[1 + KIND_INDEX[it.kind]]
        return sigmoid(z)

    def value(self, it: Item, day: float, explore_slot=False):
        cov, fit, cls, new_words, unknown_types = self.comprehension(it)
        t = self.taste_combined(it)
        cr = self.creator.get(it.creator, 0.0)
        pc0, pl, ps, psh, pk, pn = self.priors(it)
        fit_term = 2 * min(1.0, max(0.0, fit)) - 1
        near = 1.0 if self.near_blocked(it) else 0.0
        cal = (self.cal[0] + self.cal[1 + KIND_INDEX[it.kind]]) if self.up.calibrate else 0.0
        p_c = sigmoid(logit(pc0) + BETA_AFF * t + BETA_CREATOR * cr + BETA_FORMAT * self.fmt.get(it.kind, 0.0)
                      + BETA_FIT * fit_term + cal)
        p_l = sigmoid(logit(pl) + BETA_AFF * t + BETA_CREATOR * cr)
        p_s = sigmoid(logit(ps) + BETA_AFF * t + BETA_CREATOR * cr)
        p_sh = sigmoid(logit(psh) + BETA_AFF * t + BETA_CREATOR * cr)
        p_k = sigmoid(logit(pk) - BETA_AFF * t - BETA_FIT * fit_term - cal)
        p_n = sigmoid(logit(pn) - BETA_AFF * t + BETA_NEAR * near)
        engaged = W_COMPLETE * p_c + W_LIKE * p_l + W_SAVE * p_s + W_SHARE * p_sh - W_SKIP * p_k - W_NI * p_n
        learning = W_LEARNING * fit * (LEARN_FIT_BASE + LEARN_NEW_W * new_words) if fit > 0 else 0.0
        if it.kind == "news":
            fresh = math.exp(-max(0.0, (day - it.publish_day) * 24) * math.log(2) / NEWS_HALF_LIFE_H)
        else:
            fresh = max(0.0, 1 - max(0.0, day - it.publish_day) / VIDEO_FRESH_DAYS)
        p_hard = 0.5 if unknown_types is None else sigmoid(LOAD_SLOPE * (unknown_types - LOAD_FREE_TYPES))
        load = -W_LOAD * abs(p_hard - self.load_budget())
        total = engaged + learning + W_FRESH * fresh + (W_EXPLORE if explore_slot else 0.0) + load
        if self.up.time_aware:
            # C5: the same value, per expected minute on the card, so a long card must earn its time.
            # Expected seconds: the window if completed, a short look otherwise.
            secs = it.window_seconds
            expected = p_c * secs + (1 - p_c) * (0.25 * secs * (1 - p_k) + 1.5 * p_k)
            total = total * (1.0 + 0.5 * (30.0 / max(8.0, expected) - 1.0) * 0.5)
        if self.up.learn_rate and unknown_types is not None and fit >= STRETCH_MIN_FIT:
            # C5b: the engine already predicts word taps from unknown word types (its tap calibration:
            # min(3, 0.125 x types x watched)). A tapped word is the feed's own teaching moment, so the
            # card's value gains the taps it is expected to draw per half minute of expected watch time.
            secs = it.window_seconds
            watched = p_c + (1 - p_c) * 0.3 * (1 - p_k)
            taps = min(3.0, 0.125 * min(unknown_types, LOAD_FREE_TYPES) * max(0.3, watched)) * (1 - p_k)
            expected = max(8.0, p_c * secs + (1 - p_c) * (0.3 * secs * (1 - p_k) + 1.5 * p_k))
            total += self.up.learn_rate_weight * taps * 30.0 / expected
        return total, dict(p_complete=p_c, fit=fit, cls=cls, taste=t, cov=cov)

    # ---------------------------------------------------------------- composer
    def _is_explore_slot(self, bored):
        if self.content_cards < EXPLORE_NO_EARLY:
            return False
        if self.marks and self.marks[-1]["explore"]:
            return False
        if sum(1 for m in self.marks[-DOMAIN_WINDOW:] if m["explore"]) >= EXPLORE_PER_PAGE:
            return False
        if bored:
            return True
        return self.explore_cards < EXPLORE_SHARE * (self.content_cards + 1) - 1e-9

    def _explorable(self, it: Item, origin):
        d = domain_of(it.wire_node)
        if self.up.taste == "A":
            return origin in ("explore", "adjacent") or self.low_evidence(d)
        return origin in ("explore", "adjacent") or self.explore_novelty(d) is not None

    def choose(self, pool, day):
        """Pick the next content card from `pool` (list of (Item, origin)). Returns (item, info)."""
        bored = len(self.recent) >= BORED_RUN and all(r[0] for r in self.recent[-BORED_RUN:])
        struggling = self.easy_left > 0
        explore_slot = self._is_explore_slot(bored)
        scored = []
        for it, origin in pool:
            if it.index in self.seen or domain_of(it.wire_node) in self.muted:
                continue
            if it.creator in self.ni_creators_session:
                continue
            v, info = self.value(it, day)
            info["origin"] = origin
            scored.append((v + self.rng.random() * 1e-6, it, info))
        if not scored:
            return None, None
        scored.sort(key=lambda x: -x[0])
        recent_creators = {m["creator"] for m in self.marks[-(CREATOR_SPACING - 1):]} if CREATOR_SPACING > 1 else set()
        script_domain = self._script_domain()
        if script_domain is not None:
            for v, it, info in scored:
                if domain_of(it.wire_node) == script_domain and it.kind != "news" and it.creator not in recent_creators:
                    info["explore"] = False
                    return it, info
        kinds = [m["kind"] for m in self.marks]
        run_kind = kinds[-1] if len(kinds) >= MAX_KIND_RUN and len(set(kinds[-MAX_KIND_RUN:])) == 1 else None
        win = self.marks[-(DOMAIN_WINDOW - 1):]
        easy = sum(1 for m in win if m["cls"] == "easy")
        stretch = sum(1 for m in win if m["cls"] in ("stretch", "ineligible"))
        dom_count = {}
        for m in win:
            dom_count[m["domain"]] = dom_count.get(m["domain"], 0) + 1
        node_count = {}
        for m in self.marks[-(NODE_WINDOW - 1):]:
            node_count[m["node"]] = node_count.get(m["node"], 0) + 1
        tail = self.marks[-TOPIC_RUN_MAX:]
        run_node = tail[0]["node"] if len(tail) == TOPIC_RUN_MAX and len({m["node"] for m in tail}) == 1 else None
        positive_domains = sum(1 for d in range(DOMAIN_COUNT) if self._node_value(("d", d)) > 0)
        others_can_fill = sum(1 for _, it, _ in scored if it.kind != "news") >= 1

        def rules(it, info, level):
            cls = info["cls"]
            if level < 1 and cls is not None and cls != "comfort":
                if struggling and cls == "stretch":
                    return False
                same = easy if cls == "easy" else stretch
                cap = MIX_EASY if cls == "easy" else MIX_STRETCH
                if same + 1 > max(1, cap * DOMAIN_WINDOW):
                    return False
            if level < 2:
                d = domain_of(it.wire_node)
                if positive_domains >= DOMAIN_CAP_MIN_POSITIVE and dom_count.get(d, 0) + 1 > DOMAIN_SHARE_MAX * DOMAIN_WINDOW + 1e-9:
                    return False
                if it.kind == "news" and others_can_fill:
                    allowed = max(1, int(NEWS_SHARE_MAX * (self.content_cards + 1) + 1e-9))
                    if self.news_cards >= allowed:
                        return False
            if level < 3:
                if run_node == it.wire_node or node_count.get(it.wire_node, 0) >= NODE_WINDOW_MAX:
                    return False
            if level < 4 and run_kind is not None and it.kind == run_kind:
                return False
            return True

        def find(explore_pass, level):
            best = None
            top = []
            for v, it, info in scored:
                if it.creator in recent_creators:
                    continue
                if explore_pass and not self._explorable(it, info["origin"]):
                    continue
                if not rules(it, info, level):
                    continue
                if not explore_pass:
                    if not self.up.sampled_choice:
                        return it, info
                    top.append((v, it, info))
                    if len(top) >= 5:
                        break
                    continue
                d = domain_of(it.wire_node)
                if self.up.taste == "A":
                    return it, info                      # A: the best card by value under "Something new"
                if self.up.smart_explore:
                    key = -self._explore_draw(d)         # C2: the domain whose posterior draw is highest
                else:
                    e = self.node.get(("d", d))
                    key = e[1] if e else 0.0             # B: the least-seen domain
                if best is None or key < best[0]:
                    best = (key, it, info)
            if top:
                # A known selection probability for every ordinary slot (docs/engine-v3-design.md 6.1).
                t = self.up.choice_temperature
                m = max(v for v, _, _ in top)
                ws = [math.exp((v - m) / t) for v, _, _ in top]
                z = sum(ws)
                roll = self.rng.random() * z
                for w, (v, it, info) in zip(ws, top):
                    roll -= w
                    if roll <= 0:
                        info["propensity"] = w / z
                        return it, info
                info = top[0][2]
                info["propensity"] = ws[0] / z
                return top[0][1], info
            return (best[1], best[2]) if best else None

        self._draws = {}
        passes = [True, False] if explore_slot else [False]
        for explore_pass in passes:
            for level in range(5):
                got = find(explore_pass, level)
                if got:
                    it, info = got
                    info["explore"] = explore_pass
                    return it, info
                if explore_pass and level >= 1:
                    break
        v, it, info = scored[0]
        info["explore"] = False
        return it, info

    # First session (FirstSession.swift): the first `SCRIPT_CARDS` content cards are scripted: three
    # broad openers (music, comedy, lifestyle), one per domain, then round-robin over the other
    # domains, never the same domain twice in a row. C2 keeps the openers and lets cards 4+ follow
    # the reactions so far: a domain drawn from its posterior, no domain more than twice.
    def _script_domain(self):
        if not self.first_session or self.content_cards >= SCRIPT_CARDS:
            return None
        i = self.content_cards
        if i < len(SCRIPT_OPENERS):
            return SCRIPT_OPENERS[i]
        last = self.marks[-1]["domain"] if self.marks else None
        if not self.up.adaptive_script:
            rest = [d for d in range(DOMAIN_COUNT) if d not in SCRIPT_OPENERS]
            return rest[(i - len(SCRIPT_OPENERS)) % len(rest)]
        counts = {}
        for d in self.script_domains:
            counts[d] = counts.get(d, 0) + 1
        best, best_draw = None, -1.0
        for d in range(DOMAIN_COUNT):
            if d == last or counts.get(d, 0) >= 2 or d in self.muted:
                continue
            a, b = self.posterior(d)
            # Unseen domains are tried before a seen one is repeated, unless the seen one did well.
            draw = self.rng.betavariate(a, b) + (0.15 if counts.get(d, 0) == 0 else 0.0)
            if draw > best_draw:
                best, best_draw = d, draw
        return best

    def _explore_draw(self, domain):
        if domain not in self._draws:
            a, b = self.posterior(domain)
            self._draws[domain] = self.rng.betavariate(a, b)
        return self._draws[domain]

    def book(self, it: Item, info):
        self.marks.append(dict(node=it.wire_node, domain=domain_of(it.wire_node), cls=info["cls"],
                               explore=info["explore"], news=it.kind == "news", creator=it.creator, kind=it.kind))
        if len(self.marks) > 24:
            self.marks.pop(0)
        self.content_cards += 1
        self.script_domains.append(domain_of(it.wire_node))
        if it.kind == "news":
            self.news_cards += 1
        if info["explore"]:
            self.explore_cards += 1
        self.seen.add(it.index)

    # ---------------------------------------------------------------- learning from a reaction
    def start_session(self, first=False):
        self.first_session = first
        self.script_domains = []
        self.session_lead = None
        self.intent_moved = False
        self.session = {}
        self.session_cards = 0
        self.recent = []
        self.easy_left = 0
        self.marks = []
        self.content_cards = self.news_cards = self.explore_cards = 0
        self.ni_creators_session = set()
        self.outcomes = []
        if len(self.vec_session):
            self.vec_session = np.zeros_like(self.vec_session)

    def _write_node(self, node, delta, impressions, kind, session_delta):
        for key, share in ((("n", node), 1.0), (("d", domain_of(node)), PARENT_SHARE)):
            e = self.node.setdefault(key, [0.0, 0.0, {}])
            d = delta * share
            if self.up.fast_cold and impressions > 0:
                # C2: a new node learns faster (an Elo-style gain that shrinks with evidence).
                d *= 1.0 + 1.0 / (1.0 + 0.5 * e[1])
            e[0] += d
            e[1] += impressions * share
            if kind is not None and impressions > 0:
                e[2][kind] = e[2].get(kind, 0.0) + impressions * share
            if session_delta:
                # C: the long-term read multiplies a node's mean delta by `NODE_SCALE` (3); the session
                # layer adds raw deltas, so the same event counts about a quarter as much there. With
                # `session_intent` the session layer is written on the long-term layer's scale.
                gain = self.up.session_gain if self.up.session_intent else 1.0
                self.session[key] = max(-1.0, min(1.0, self.session.get(key, 0.0) + session_delta * share * gain))

    def learn(self, it: Item, r, info):
        """What `FeedModel.cardDidDisappear` and the action buttons do to taste, flow and vocabulary."""
        up = self.up
        kind, node, d = it.kind, it.wire_node, domain_of(it.wire_node)
        cls = info["cls"]
        below = cls in ("stretch", "ineligible")
        # --- the exit signal
        signals = []   # (name, fraction)
        if r.dwell < FAST_SKIP_SECONDS:
            signals.append(("skip", 0.0))
        elif kind == "news":
            if r.dwell >= NEWS_READ_MIN:
                signals.append(("watch", min(1.0, r.dwell / NEWS_READ_FULL)))
        else:
            window = it.window_seconds
            if up.taste == "A":
                frac = min(1.0, r.dwell / window)                    # over the whole window
                loops = int(r.dwell // window) - 1 if r.dwell >= window * 1.9 else 0
                signals.append(("watch", frac))
                if loops > 0:
                    signals.append(("rewatch", float(min(2, loops))))  # idle loops read as rewatches
            else:
                frac = min(1.0, r.dwell / min(window, ATTENTION_FULL_SECONDS))
                signals.append(("watch", frac))
                if up.loop_guard and r.rewatched:
                    signals.append(("rewatch", 1.0))
        if r.liked or r.saved or r.shared:
            self.liked_items.append(it.index)
        if r.liked:
            signals.append(("like", 0))
        if r.saved:
            signals.append(("save", 0))
        if r.shared:
            signals.append(("share", 0))
        if r.not_interested:
            signals.append(("ni", 0))
        neutral = min(DWELL_RANGE[1], max(DWELL_RANGE[0], self.dwell_base.get(kind, NEUTRAL0)))
        watched_fraction = 0.0
        for name, val in signals:
            topic = creator = fmt = alpha = beta = 0.0
            impression = 0.0
            tol = 0.0
            if name == "watch":
                f = val
                watched_fraction = f
                scaled = (f - neutral) / max(1e-9, (1 - neutral) if f >= neutral else neutral)
                creator, fmt = CREATOR_WATCHED * scaled, FORMAT_DELTA * scaled
                alpha = 1.0 if f >= COMPLETE_FRACTION else 0.0
                impression = 1.0
                if up.taste == "A":
                    topic = WATCHED_W * (f - neutral)
                else:
                    topic = WATCHED_W * (f - TOPIC_NEUTRAL)
                    beta = 1.0 if f < LEFT_EARLY else 0.0
                base = self.dwell_base.get(kind, NEUTRAL0)
                self.dwell_base[kind] = base + DWELL_RATE * (f - base)
            elif name == "skip":
                k = SKIP_BELOW_WINDOW if below else 1.0
                topic, creator, fmt, beta = SKIP_DELTA * k, CREATOR_SKIP * k, -FORMAT_DELTA * k, k
                impression = 1.0
                tol = -TOL_STEP if below else 0.0
                if up.taste != "A":
                    topic *= SKIP_TOPIC_SCALE
                base = self.dwell_base.get(kind, NEUTRAL0)
                self.dwell_base[kind] = base + DWELL_RATE * (0.0 - base)
            elif name == "like":
                topic, creator, alpha = LIKE_DELTA, CREATOR_WATCHED, 1.0
            elif name == "save":
                topic, creator, alpha = SAVE_DELTA, CREATOR_WATCHED, 2.0
            elif name == "share":
                topic, creator, alpha = SHARE_DELTA, CREATOR_WATCHED, 2.0
            elif name == "rewatch":
                topic, creator, fmt, alpha = REWATCH_DELTA * val, CREATOR_WATCHED * val, FORMAT_DELTA, 1.0
            elif name == "ni":
                topic, creator, beta = NI_DELTA, -2.0, BANDIT_NI_FAILS
            session_delta = topic
            if up.taste == "A":
                # A: written net of the kind's mean at this moment (frozen), the mean includes every delta.
                net = topic - impression * self._mean_delta(kind)
                self._write_node(node, net, impression, None, session_delta)
                tot = self.kind_tot.setdefault(kind, [0.0, 0.0])
                tot[0] += topic
                tot[1] += impression
            else:
                dwelt = name == "watch"
                self._write_node(node, topic, impression, kind if dwelt else None, session_delta)
                if dwelt:
                    tot = self.kind_tot.setdefault(kind, [0.0, 0.0])
                    tot[0] += topic
                    tot[1] += impression
            if creator:
                self.creator[it.creator] = max(-1.0, min(1.0, self.creator.get(it.creator, 0.0) + creator))
            if fmt:
                self.fmt[kind] = max(-1.0, min(1.0, self.fmt.get(kind, 0.0) + fmt))
            if alpha or beta:
                s = self.bandit.setdefault(d, [0.0, 0.0])
                s[0] += alpha
                s[1] += beta
            if tol:
                self.tolerance = max(-TOL_RANGE, min(TOL_RANGE, self.tolerance + tol))
            if up.embed_taste and it.embedding is not None and topic:
                self.vec_long = self.vec_long + topic * it.embedding
                self.vec_long_n += impression
                self.vec_session = np.clip(self.vec_session + topic * it.embedding, -1, 1)
            if name == "ni":
                self.ni_nodes.add(node)
                self.ni_creators.add(it.creator)
                self.ni_creators_session.add(it.creator)
                self.ni_marks.append((node, it.creator, d))
                if up.taste == "A":
                    # A: the level-1 topic affinity falls 0.5 a tap; at -0.9 the domain is muted for good.
                    c = self.domain_ni_count.get(d, 0) + 1
                    self.domain_ni_count[d] = c
                    if c >= 2:
                        self.muted.add(d)
                else:
                    nodes = {n for (n, _, dd) in self.ni_marks if dd == d}
                    if len(nodes) >= MUTE_NODES:
                        self.muted.add(d)
        # --- word taps: vocabulary evidence and tolerance
        for rk in r.tapped_ranks:
            band = 1
            for i, e in enumerate(FRENCH_BAND_EDGES):
                if rk <= e:
                    band = i + 1
                    break
            else:
                band = len(FRENCH_BAND_EDGES) + 1
            p = self.band_p[band - 1]
            self.tracked[rk] = (p * LEMMA_PRIOR_STRENGTH) / (LEMMA_PRIOR_STRENGTH + 1.0)
        if r.tapped_ranks:
            self.tracked_version += 1
        if cls in ("comfort", "easy") and r.word_taps > TOL_FREE_TAPS:
            self.tolerance = max(-TOL_RANGE, min(TOL_RANGE, self.tolerance - TOL_TAP_STEP * (r.word_taps - TOL_FREE_TAPS)))
        # --- session and flow
        too_hard = (r.fast_skip and below) or r.word_taps >= FLOW_HARD_TAPS
        self.session_cards += 1
        k = 0.5 ** (1 / SESSION_HALF_LIFE)
        self.session = {key: v * k for key, v in self.session.items() if abs(v * k) >= 0.001}
        if len(self.vec_session):
            self.vec_session = self.vec_session * k
        if self.easy_left > 0:
            self.easy_left -= 1
        self.recent.append((r.fast_skip, too_hard))
        self.recent = self.recent[-20:]
        if too_hard and sum(1 for x in self.recent[-STRUGGLE_WINDOW:] if x[1]) >= STRUGGLE_COUNT:
            self.easy_left = STRUGGLE_EASY
        success = (not r.fast_skip) and (watched_fraction >= FLOW_SUCCESS_FRACTION or kind == "news") \
            and r.word_taps < FLOW_HARD_TAPS
        self.outcomes.append(1 if success else 0)
        # C: when the session's leading domain changes, the pool is asked again with the new hints.
        if up.session_intent:
            doms = {k[1]: v for k, v in self.session.items() if k[0] == "d" and v > 0.25}
            lead = max(doms, key=doms.get) if doms else None
            if lead is not None and lead != self.session_lead:
                self.session_lead = lead
                self.intent_moved = True
        # --- C4: per-learner online calibration of P(complete)
        if up.calibrate:
            y = 1.0 if (watched_fraction >= COMPLETE_FRACTION and not r.fast_skip) else 0.0
            p = info["p_complete"]
            self.cal_n += 1
            lr = 0.6 / (1 + 0.08 * self.cal_n) + 0.02
            g = (y - p)
            self.cal[0] += lr * g * 0.6
            self.cal[1 + KIND_INDEX[kind]] += lr * g * 0.4
            self.cal = np.clip(self.cal, -2.5, 2.5)
        # --- C8: behaviour-derived difficulty for items without a lexical profile
        if up.behaviour_level and not self.has_lex(it):
            off = self.item_offset.get(it.creator, 0.0)
            if too_hard or (r.fast_skip and info["taste"] > 0.1):
                off += 0.35
            elif watched_fraction >= COMPLETE_FRACTION and r.word_taps == 0:
                off -= 0.08
            self.item_offset[it.creator] = max(-1.5, min(2.0, off))
            self._cov_cache = {}

    # ---------------------------------------------------------------- request hints
    def hints(self):
        merged = {}
        for (kind, n), _ in list(self.node.items()):
            if kind == "n":
                merged[n] = self._node_value(("n", n))
        for (kind, n), v in self.session.items():
            if kind == "n":
                merged[n] = merged.get(n, 0.0) + SESSION_W * v
        if self.up.oracle_taste and self.oracle_viewer is not None and self.up.oracle_hints:
            merged = {n: t for n, t in enumerate(self.oracle_viewer.node_taste) if abs(t) > 0.2}
        top = sorted(((abs(v), n, v) for n, v in merged.items() if v != 0), reverse=True)[:20]
        samples = {}
        for d in range(DOMAIN_COUNT):
            if d in self.muted:
                continue
            a, b = self.posterior(d)
            samples[d] = self.rng.betavariate(a, b)
        dom_aff = {d: self._node_value(("d", d)) for d in range(DOMAIN_COUNT)}
        return dict(topics=[(n, v) for _, n, v in top], samples=samples, domain_affinity=dom_aff,
                    blocked_domains=set(self.muted), blocked_creators=set(self.ni_creators),
                    liked=list(self.liked_items[-8:]) if self.up.embed_retrieval else [])


# -------------------------------------------------------------------- the candidate service double
class Server:
    """SimCandidateSource.v2Batch: ~150 candidates on source quotas inside the band window."""

    def __init__(self, cat: Catalogue, cond: Conditions, proxy=None, use_proxy=False):
        self.cat, self.cond = cat, cond
        self.videos = [it for it in cat.items if it.kind != "news"]
        self.news = [it for it in cat.items if it.kind == "news"]
        self.proxy, self.use_proxy = proxy, use_proxy

    def q(self, it: Item, day: int):
        """What the server knows of an item's quality: the truth with population statistics, a
        content-derived proxy when the engine has one (C1), nothing at launch."""
        if self.cond.server_knows_quality:
            return it.quality
        if self.use_proxy and self.proxy is not None:
            return self.proxy[it.index]
        return _hash_uniform(it.index, 7) - 0.5          # no information: an arbitrary fixed order

    def fetch(self, level_order: int, day: float, seen: set, hints: dict, band_tag: dict):
        low, high = max(0, level_order - POOL_BAND_BELOW), level_order + POOL_BAND_ABOVE
        taken = set()
        out = []

        def eligible(it: Item):
            return (it.publish_day <= day and it.index not in seen and it.index not in taken
                    and domain_of(it.wire_node) not in hints["blocked_domains"]
                    and it.creator not in hints["blocked_creators"]
                    and (it.kind == "news" or low <= band_tag[it.index] <= high))

        def fresh(it):
            return max(0.0, 1 - (day - it.publish_day) / 14)

        def add(items, source):
            for it in items:
                taken.add(it.index)
                out.append((it, source))

        topics = hints["topics"]
        top_nodes = [n for n, v in topics if v > 0]
        dom_aff = hints["domain_affinity"]
        positive = sorted(((v, d) for d, v in dom_aff.items() if v > 0), reverse=True)
        positive_domains = {d for _, d in positive}
        iday = int(day)
        carry = 0
        vids = [it for it in self.videos if eligible(it)]
        for source, share in POOL_QUOTAS:
            want = int(POOL_LIMIT * share)
            cand = [it for it in vids if it.index not in taken]
            if source == "adjacent":
                if top_nodes:
                    engaged = {n for n, _ in topics}
                    near = set()
                    for n in top_nodes[:6]:
                        dd = domain_of(n)
                        for s in range(NODES_PER_DOMAIN):
                            sib = dd * NODES_PER_DOMAIN + s
                            if sib not in engaged:
                                near.add(sib)
                    picked = sorted((it for it in cand if it.wire_node in near), key=lambda it: -self.q(it, iday))
                else:
                    near = set()
                    for _, dd in positive[:2]:
                        near.add((dd + 1) % DOMAIN_COUNT)
                        near.add((dd - 1) % DOMAIN_COUNT)
                    near -= positive_domains
                    picked = sorted((it for it in cand if domain_of(it.wire_node) in near), key=lambda it: -self.q(it, iday))
            elif source == "trending":
                picked = sorted(cand, key=lambda it: -(self.q(it, iday) + fresh(it)))
            elif source == "fresh":
                picked = sorted((it for it in cand if day - it.publish_day <= POOL_FRESH_DAYS), key=lambda it: -self.q(it, iday))
            elif source == "explore":
                top_domains = {domain_of(n) for n in top_nodes[:6]}
                doms = [d for d, _ in sorted(hints["samples"].items(), key=lambda kv: -kv[1]) if d not in top_domains][:4]
                if not doms:
                    doms = [d for d in range(DOMAIN_COUNT) if abs(dom_aff.get(d, 0)) < 0.05]
                by = {d: [] for d in doms}
                for it in cand:
                    dd = domain_of(it.wire_node)
                    if dd in by and self.q(it, iday) > 0:
                        by[dd].append(it)
                for dd in by:
                    by[dd].sort(key=lambda it: -_hash_uniform(it.index, iday))
                picked = []
                i = 0
                while len(picked) < want and any(i < len(v) for v in by.values()):
                    for dd in doms:
                        if i < len(by[dd]):
                            picked.append(by[dd][i])
                    i += 1
            else:  # news
                picked = sorted((it for it in self.news if eligible(it)),
                                key=lambda it: (domain_of(it.wire_node) not in positive_domains, -it.publish_day, it.index))
            chosen = picked[:want]
            carry += want - len(chosen)
            add(chosen, source)
        # C3b: "similar": the nearest neighbours, by content embedding, of the items the learner liked.
        # It takes its slots from the interest quota (a tenth of the page).
        similar_take = 0
        liked = [i for i in hints.get("liked", []) if self.cat.items[i].embedding is not None]
        if liked:
            cand = [it for it in vids if it.index not in taken and it.embedding is not None]
            if cand:
                centre = np.mean([self.cat.items[i].embedding for i in liked], axis=0)
                sims = np.array([float(it.embedding @ centre) for it in cand])
                order = np.argsort(-sims)[: int(POOL_LIMIT * 0.10)]
                chosen = [cand[int(i)] for i in order]
                add(chosen, "similar")
                similar_take = len(chosen)
        interest_want = POOL_LIMIT - sum(int(POOL_LIMIT * s) for _, s in POOL_QUOTAS) + carry - similar_take
        cand = [it for it in vids if it.index not in taken]
        chosen = []
        if top_nodes:
            total = sum(v for n, v in topics if v > 0)
            by_node = {}
            for it in cand:
                by_node.setdefault(it.wire_node, []).append(it)
            for n, v in topics:
                if v <= 0 or n not in by_node:
                    continue
                k = max(1, int(round(interest_want * v / total)))
                items = sorted(by_node[n], key=lambda it: -(self.q(it, iday) * 0.5 + fresh(it) * 0.5))[:k]
                chosen += items
            chosen = chosen[:interest_want]
        if len(chosen) < interest_want:
            have = {it.index for it in chosen}
            rest = sorted((it for it in cand if it.index not in have), key=lambda it: -(self.q(it, iday) + fresh(it)))
            chosen += rest[: interest_want - len(chosen)]
        add(chosen, "interest")
        return out


def _hash_uniform(a: int, b: int) -> float:
    x = (a * 2654435761 + b * 40503 + 12345) & 0xFFFFFFFF
    x ^= x >> 15
    x = (x * 2246822519) & 0xFFFFFFFF
    x ^= x >> 13
    return x / 0xFFFFFFFF
