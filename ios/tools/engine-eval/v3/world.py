"""The synthetic world of the Engine v3 study: catalogue and simulated viewers.

A Python port of the FE-1 test world (ios/OkiriTests/FeedSim/SyntheticCatalogue.swift and
SyntheticViewer.swift): 12 domains x 6 level-2 nodes, 400 creators, 5,000 items (55% Shorts,
35% clips, 10% news) over the bands A1..C1, each with a duration, a hidden quality and a Zipf
lexical profile; ten learner archetypes with a true taste, dislikes, a hidden interest and a
true vocabulary. The constants are the Swift file's, by name.

Two things are added for the study, both OFF by default so the default world is FE-1's:

  * `style_dims` > 0 gives every item a latent content vector (a node centroid, a creator
    style and item noise). The engine may see a noisy copy of it (an "embedding"); the viewer's
    true taste may include a cross-cutting style preference (`style_taste`) that the topic tree
    cannot express. With `style_taste` = 0 the viewer's truth is exactly FE-1's.
  * `tag_noise` re-labels a share of items with a sibling node on the wire (the engine reads a
    wrong topic tag; the truth is unchanged), to model LLM tagging error.

Nothing here is engine code. Engines read only `WireItem`s and the events the runner sends.
"""
from __future__ import annotations

import math
import random
from dataclasses import dataclass, field

import numpy as np

# --- topic tree ---------------------------------------------------------------------------
DOMAINS = ["sports", "music", "comedy", "film", "gaming", "travel",
           "lifestyle", "science", "technology", "politics", "economy", "society"]
NODES_PER_DOMAIN = 6
DOMAIN_COUNT = len(DOMAINS)
NODE_COUNT = DOMAIN_COUNT * NODES_PER_DOMAIN
NEWS_DOMAINS = [0, 7, 8, 9, 10, 11]


def domain_of(node: int) -> int:
    return node // NODES_PER_DOMAIN


def node_of(domain: int, slot: int) -> int:
    return domain * NODES_PER_DOMAIN + slot


# --- catalogue constants (SyntheticCatalogue.swift) -----------------------------------------
BANDS = ["A1", "A2", "B1", "B2", "C1"]
LEVEL_ORDER = {"A1": 0, "A2": 1, "B1": 2, "B2": 3, "C1": 4, "C2": 5}
KIND_SHARES = [("short", 0.55), ("clip", 0.35), ("news", 0.10)]
NATIVE_BAND_SHARES = [0.08, 0.15, 0.27, 0.30, 0.20]
FRIENDLY_BAND_SHARES = [0.45, 0.35, 0.15, 0.05, 0.0]
NEWS_BAND_SHARES = [0.0, 0.05, 0.40, 0.42, 0.13]
FRIENDLY_CREATOR_SHARE = 0.12
OUTLET_COUNT = 30
PUBLISH_DAY_RANGE = (-60.0, 70.0)
ZIPF_EXPONENT = {"A1": 1.45, "A2": 1.25, "B1": 1.12, "B2": 1.03, "C1": 0.97}
ZIPF_REACH = {"A1": 1 / 6, "A2": 1 / 3, "B1": 2 / 3, "B2": 1.0, "C1": 1.0}
RARE_TOKEN_SHARE_MAX = 0.04
TOKEN_RANGE = {"short": (40, 100), "clip": (120, 260), "news": (80, 160)}
FRENCH_BAND_EDGES = [500, 1_000, 2_000, 3_000, 5_000, 8_000, 12_000]  # TargetLanguageConfig.french


def band_of_rank(rank: int, edges=FRENCH_BAND_EDGES) -> int:
    for i, e in enumerate(edges):
        if rank <= e:
            return i + 1
    return len(edges) + 1


@dataclass
class Creator:
    index: int
    is_outlet: bool
    home_domain: int
    home_nodes: list
    popularity: float
    learner_friendly: bool
    style: np.ndarray | None = None


@dataclass
class Item:
    index: int
    kind: str
    node: int
    creator: int
    band: str
    duration: int
    quality: float
    publish_day: float
    ranks: np.ndarray
    counts: np.ndarray
    lemma_bands: np.ndarray
    learner_friendly: bool
    latent: np.ndarray | None = None      # ground-truth content vector (unit length)
    wire_node: int = -1                   # the topic tag the engine reads (may be wrong)
    embedding: np.ndarray | None = None   # the noisy content vector the engine may read

    @property
    def domain(self) -> int:
        return domain_of(self.node)

    @property
    def tokens(self) -> int:
        return int(self.counts.sum())

    @property
    def window_seconds(self) -> float:
        """Seconds of the window the feed plays (clips play a 30 to 60 s window)."""
        if self.kind == "clip":
            return 30.0 + (self.index % 31)
        return float(self.duration)


class Catalogue:
    def __init__(self, seed: int = 20261209, item_count: int = 5000, creator_count: int = 400,
                 style_dims: int = 0, embed_noise: float = 0.35, tag_noise: float = 0.0,
                 embed_dims: int = 32):
        rng = random.Random(seed)
        nrng = np.random.default_rng(seed)
        self.vocab = FRENCH_BAND_EDGES[-1]
        self.style_dims = style_dims
        self.embed_dims = embed_dims
        # Creators.
        self.creators: list[Creator] = []
        for i in range(creator_count):
            is_outlet = i < OUTLET_COUNT
            domain = rng.choice(NEWS_DOMAINS) if is_outlet else rng.randrange(DOMAIN_COUNT)
            first = node_of(domain, rng.randrange(NODES_PER_DOMAIN))
            nodes = [first]
            if rng.random() < 0.4:
                second = node_of(domain, rng.randrange(NODES_PER_DOMAIN))
                if second != first:
                    nodes.append(second)
            popularity = rng.gauss(0, 1) * 0.8 + (1.5 if rng.random() < 0.05 else 0)
            friendly = (not is_outlet) and rng.random() < FRIENDLY_CREATOR_SHARE
            self.creators.append(Creator(i, is_outlet, domain, nodes, popularity, friendly))
        outlets = [c for c in self.creators if c.is_outlet]
        channels = [c for c in self.creators if not c.is_outlet]
        # Zipf tables.
        self._tables = {}
        for band in BANDS:
            reach = max(10, int(self.vocab * ZIPF_REACH[band]))
            w = 1.0 / np.power(np.arange(1, reach + 1, dtype=float), ZIPF_EXPONENT[band])
            self._tables[band] = np.cumsum(w) / w.sum()
        # Latent content space (study extension).
        if style_dims > 0:
            d = embed_dims
            dom_c = nrng.normal(size=(DOMAIN_COUNT, d))
            self.node_centroid = np.stack([
                _unit(dom_c[domain_of(n)] + 0.9 * nrng.normal(size=d)) for n in range(NODE_COUNT)])
            self.style_axes = np.stack([_unit(nrng.normal(size=d)) for _ in range(style_dims)])
            for c in self.creators:
                c.style = nrng.normal(size=style_dims) * 0.8
        # Items.
        self.items: list[Item] = []
        for index in range(item_count):
            kind = _pick([s for _, s in KIND_SHARES], rng)
            kind = KIND_SHARES[kind][0]
            creator = rng.choice(outlets) if kind == "news" else rng.choice(channels)
            if rng.random() < 0.8:
                node = rng.choice(creator.home_nodes)
            else:
                node = node_of(creator.home_domain, rng.randrange(NODES_PER_DOMAIN))
            shares = NEWS_BAND_SHARES if kind == "news" else (
                FRIENDLY_BAND_SHARES if creator.learner_friendly else NATIVE_BAND_SHARES)
            band = BANDS[_pick(shares, rng)]
            if kind == "short":
                duration = 15 + rng.randrange(46)
            elif kind == "clip":
                duration = 240 + rng.randrange(1260)
            else:
                duration = 40 + rng.randrange(80)
            quality = rng.gauss(0, 1) + 0.3 * creator.popularity
            publish = rng.uniform(*PUBLISH_DAY_RANGE)
            lo, hi = TOKEN_RANGE[kind]
            tokens = lo + rng.randrange(hi - lo + 1)
            rare = rng.random() * RARE_TOKEN_SHARE_MAX
            ranks, counts = self._profile(band, tokens, rare, nrng)
            lemma_bands = np.array([band_of_rank(int(r)) for r in ranks])
            item = Item(index, kind, node, creator.index, band, duration, quality, publish, ranks, counts,
                        lemma_bands, creator.learner_friendly, wire_node=node)
            if style_dims > 0:
                item_style = creator.style + 0.5 * nrng.normal(size=style_dims)
                item.style = item_style
                latent = self.node_centroid[node] + 0.55 * (item_style @ self.style_axes) \
                    + 0.25 * nrng.normal(size=embed_dims)
                item.latent = _unit(latent)
                item.embedding = _unit(item.latent + embed_noise * nrng.normal(size=embed_dims)
                                       / math.sqrt(embed_dims) * math.sqrt(embed_dims) * 0.18)
            if tag_noise > 0 and rng.random() < tag_noise:
                sib = node_of(item.domain, rng.randrange(NODES_PER_DOMAIN))
                item.wire_node = sib
            self.items.append(item)
        self.node_share = np.bincount([i.node for i in self.items], minlength=NODE_COUNT) / len(self.items)

    def _profile(self, band, tokens, rare_share, nrng):
        table = self._tables[band]
        u = nrng.random(tokens)
        ranks = np.searchsorted(table, u) + 1
        rare_mask = nrng.random(tokens) < rare_share
        if rare_mask.any():
            floor = max(1, self.vocab // 2)
            ranks[rare_mask] = floor + nrng.integers(0, max(1, self.vocab - floor), rare_mask.sum())
        uniq, counts = np.unique(ranks, return_counts=True)
        return uniq.astype(np.int32), counts.astype(np.int32)


def _unit(v):
    n = float(np.linalg.norm(v))
    return v / n if n > 0 else v


def _pick(weights, rng) -> int:
    total = sum(weights)
    roll = rng.random() * total
    for i, w in enumerate(weights):
        roll -= w
        if roll < 0:
            return i
    return max(i for i, w in enumerate(weights) if w > 0)


# --- ground-truth comprehension (SimComprehension) ------------------------------------------
@dataclass(frozen=True)
class CoverageWindow:
    plateau_low: float
    plateau_high: float
    zero_at: float
    value_at_full: float


WINDOW_DUAL = CoverageWindow(0.80, 0.95, 0.65, 0.7)
WINDOW_A2 = CoverageWindow(0.88, 0.97, 0.75, 0.6)
WINDOW_B1 = CoverageWindow(0.92, 0.98, 0.82, 0.5)


def window_for(level: str | None) -> CoverageWindow:
    if level is None or level == "A1":
        return WINDOW_DUAL
    if level == "A2":
        return WINDOW_A2
    return WINDOW_B1


def fit_of(c: float, w: CoverageWindow) -> float:
    if c <= w.zero_at:
        return 0.0
    if c < w.plateau_low:
        return (c - w.zero_at) / max(1e-9, w.plateau_low - w.zero_at)
    if c <= w.plateau_high:
        return 1.0
    over = (c - w.plateau_high) / max(1e-9, 1 - w.plateau_high)
    return 1 - over * (1 - w.value_at_full)


# --- archetypes (SimArchetype.spec) ---------------------------------------------------------
@dataclass
class Spec:
    number: int
    label: str
    level: str | None
    r50: float
    interests: list
    hidden: tuple
    disliked: list
    baseline: float = 0.0
    formats: dict = field(default_factory=dict)
    patience: float = 0.6
    skip_bias: float = 0.0
    forget_rate: float = 0.01
    lessons_per_day: int = 0


ARCHETYPES = {
    "beginnerSport": Spec(1, "true beginner, sport", None, 60, [(0, 0, 0.9), (0, 1, 0.7), (0, 2, 0.6)],
                          (5, 1, 0.8), [9, 10], patience=0.7),
    "a2MusicFood": Spec(2, "A2, music + food", "A2", 700, [(1, 0, 0.9), (6, 2, 0.8), (1, 3, 0.6)],
                        (2, 4, 0.8), [9], patience=0.6),
    "b1NewsJunkie": Spec(3, "B1, news junkie", "B1", 2500, [(9, 0, 0.8), (10, 1, 0.7), (11, 2, 0.7)],
                         (7, 3, 0.8), [4], formats={"news": 0.6}, patience=0.6),
    "b2Eclectic": Spec(4, "B2, eclectic + hidden interest", "B2", 5000,
                       [(3, 1, 0.5), (5, 2, 0.5), (8, 0, 0.5), (4, 3, 0.45)], (1, 5, 0.9), [], patience=0.5),
    "pickySingle": Spec(5, "picky, single interest", "A2", 900, [(2, 0, 1.0)], (4, 2, 0.6), [],
                        baseline=-0.4, patience=0.5),
    "impatientSkipper": Spec(6, "impatient skipper", "B1", 2500, [(4, 0, 0.7), (3, 2, 0.6)], (0, 4, 0.7), [],
                             patience=0.15, skip_bias=-1.0),
    "forgetfulFeedOnly": Spec(7, "forgetful, feed only", "A2", 800, [(5, 0, 0.8), (6, 1, 0.6)], (7, 1, 0.7), [],
                              patience=0.6, forget_rate=0.05),
    "lessonsAndFeed": Spec(8, "lessons + feed", "A1", 250, [(1, 2, 0.8), (3, 0, 0.6)], (8, 4, 0.7), [],
                           patience=0.8, lessons_per_day=1),
    "heavyFollower": Spec(9, "heavy follower", "A2", 900, [(4, 1, 0.9), (2, 3, 0.7)], (5, 5, 0.7), [],
                          patience=0.5),
    "neverAnswersAsks": Spec(10, "never answers asks", "B1", 2500, [(7, 0, 0.8), (8, 2, 0.7)], (10, 4, 0.7), [],
                             patience=0.5),
}
EVAL_ARCHETYPES = ["beginnerSport", "a2MusicFood", "b1NewsJunkie", "b2Eclectic", "pickySingle", "impatientSkipper"]

# --- behaviour constants (SimBehaviour) -----------------------------------------------------
COMPLETION_BASE = -0.4
TASTE_WEIGHT = 2.2
FIT_WEIGHT = 1.5
QUALITY_WEIGHT = 0.5
CLIP_PENALTY = 0.4
CREATOR_TASTE_WEIGHT = 0.5
INCOMPREHENSIBLE_FAST_SKIP = 0.75
TOO_HARD_FIT = 0.3
LIKE_RATE, SAVE_RATE, SHARE_RATE = 0.25, 0.08, 0.04
NOT_INTERESTED_TASTE, NOT_INTERESTED_RATE = -0.5, 0.15
TAPS_PER_UNKNOWN_TYPE, MAX_TAPS = 0.12, 3
LEARN_FROM_TAP = 0.25
KNOWN_SLOPE = 2.5
REFERENCE_VOCABULARY = 12_000.0


@dataclass
class Reaction:
    coverage: float
    fit: float
    completed: bool = False
    fast_skip: bool = False
    fraction: float = 0.0
    dwell: float = 0.0
    liked: bool = False
    saved: bool = False
    shared: bool = False
    not_interested: bool = False
    word_taps: int = 0
    tapped_ranks: tuple = ()
    learned_ranks: tuple = ()
    rewatched: bool = False

    @property
    def too_hard(self) -> bool:
        return self.fit < TOO_HARD_FIT


class Viewer:
    """SyntheticViewer: the hidden truth and the behaviour model."""

    def __init__(self, archetype: str, catalogue: Catalogue, seed: int, style_taste: float = 0.0,
                 mood_strength: float = 0.0):
        self.archetype = archetype
        self.spec = ARCHETYPES[archetype]
        self.cat = catalogue
        self.rng = random.Random(seed * 31 + self.spec.number)
        s = self.spec
        taste = [s.baseline + 0.15 * self.rng.gauss(0, 1) for _ in range(NODE_COUNT)]
        for n in range(NODE_COUNT):
            if domain_of(n) in s.disliked:
                taste[n] = -0.6
        for (d, _, w) in s.interests:
            for slot in range(NODES_PER_DOMAIN):
                sib = node_of(d, slot)
                if taste[sib] < w * 0.3:
                    taste[sib] = w * 0.3
        for (d, slot, w) in s.interests + [s.hidden]:
            taste[node_of(d, slot)] = w
        self.node_taste = taste
        strong = {node_of(d, sl) for (d, sl, _) in s.interests}
        self.creator_taste = []
        for c in catalogue.creators:
            base = 0.3 * self.rng.gauss(0, 1)
            self.creator_taste.append(base + (0.4 if any(n in strong for n in c.home_nodes) else 0))
        scale = catalogue.vocab / REFERENCE_VOCABULARY
        r50 = s.r50 * scale
        ranks = np.arange(0, catalogue.vocab + 2, dtype=float)
        ranks[0] = 1.0
        p = 1 / (1 + np.exp(-KNOWN_SLOPE * (math.log(r50) - np.log(ranks))))
        nrng = np.random.default_rng(seed * 977 + s.number)
        self.known = nrng.random(len(ranks)) < p
        self.known[0] = False
        self.learned_words = 0
        self.initial_known = int(self.known.sum())
        # Study extensions (zero by default: FE-1's truth).
        self.style_taste = style_taste
        self.style_pref = None
        if style_taste > 0 and catalogue.style_dims > 0:
            self.style_pref = nrng.normal(size=catalogue.style_dims)
            self.style_pref /= max(1e-9, np.linalg.norm(self.style_pref))
        # Session mood: a per-session boost to one domain (what the learner feels like today).
        self.mood_strength = mood_strength
        self.mood_domain = None

    # --- truth
    def top_nodes(self, k=3):
        return sorted(range(NODE_COUNT), key=lambda n: (-self.node_taste[n], n))[:k]

    @property
    def hidden_node(self):
        return node_of(self.spec.hidden[0], self.spec.hidden[1])

    def start_session(self, mood_domain=None):
        self.mood_domain = mood_domain

    def taste(self, item: Item) -> float:
        t = self.node_taste[item.node] + CREATOR_TASTE_WEIGHT * self.creator_taste[item.creator] \
            + self.spec.formats.get(item.kind, 0.0)
        if self.style_pref is not None:
            t += self.style_taste * float(np.tanh(item.style @ self.style_pref))
        if self.mood_domain is not None and self.mood_strength > 0:
            t += self.mood_strength if item.domain == self.mood_domain else -0.15 * self.mood_strength
        return t

    def coverage(self, item: Item) -> float:
        total = item.tokens
        if total <= 0:
            return 1.0
        return float(item.counts[self.known[item.ranks]].sum()) / total

    @property
    def window(self):
        return window_for(self.spec.level)

    def fit(self, item: Item) -> float:
        return fit_of(self.coverage(item), self.window)

    def p_complete(self, item: Item) -> float:
        f = self.fit(item)
        z = COMPLETION_BASE + TASTE_WEIGHT * self.taste(item) + FIT_WEIGHT * (2 * f - 1) \
            + QUALITY_WEIGHT * item.quality - (CLIP_PENALTY if item.kind == "clip" else 0) + self.spec.skip_bias
        return 1 / (1 + math.exp(-z))

    # --- behaviour
    def react(self, item: Item) -> Reaction:
        rng = self.rng
        c = self.coverage(item)
        f = fit_of(c, self.window)
        r = Reaction(c, f)
        t = self.taste(item)
        length = max(1.0, item.window_seconds)
        if f <= 0 and rng.random() < INCOMPREHENSIBLE_FAST_SKIP:
            r.fast_skip = True
            r.dwell = rng.uniform(0.4, 1.8)
            return r
        z = COMPLETION_BASE + TASTE_WEIGHT * t + FIT_WEIGHT * (2 * f - 1) + QUALITY_WEIGHT * item.quality \
            - (CLIP_PENALTY if item.kind == "clip" else 0) + self.spec.skip_bias
        if rng.random() < 1 / (1 + math.exp(-z)):
            r.completed = True
            r.fraction = 1.0
            r.dwell = length
            r.liked = rng.random() < LIKE_RATE * min(1, max(0.2, 0.5 + t))
            r.saved = rng.random() < SAVE_RATE
            r.shared = rng.random() < SHARE_RATE
            # Study extension: a short the learner loves is sometimes watched twice on purpose.
            if item.kind == "short" and t > 0.6 and rng.random() < 0.2:
                r.rewatched = True
                r.dwell = length * 2
        else:
            p_fast = min(0.9, max(0.1, 0.5 - 0.3 * t + (0.2 if f < 0.5 else 0) - 0.15 * self.spec.skip_bias))
            if rng.random() < p_fast:
                r.fast_skip = True
                r.dwell = rng.uniform(0.4, 1.8)
            else:
                r.fraction = rng.uniform(0.15, 0.75)
                r.dwell = max(2.5, r.fraction * length)
        if not r.fast_skip and t <= NOT_INTERESTED_TASTE and rng.random() < NOT_INTERESTED_RATE:
            r.not_interested = True
        if not r.fast_skip and f >= TOO_HARD_FIT:
            unknown = [(int(rk), int(ct)) for rk, ct in zip(item.ranks, item.counts) if not self.known[rk]]
            lam = min(float(MAX_TAPS), TAPS_PER_UNKNOWN_TYPE * len(unknown) * max(0.3, r.fraction))
            r.word_taps = self._poisson(lam)
            tapped = sorted(unknown, key=lambda x: -x[1])[: r.word_taps]
            learned = []
            for rk, _ in tapped:
                if rng.random() < LEARN_FROM_TAP:
                    self.known[rk] = True
                    self.learned_words += 1
                    learned.append(rk)
            r.tapped_ranks = tuple(rk for rk, _ in tapped)
            r.learned_ranks = tuple(learned)
        return r

    def learn_word(self, rank: int) -> bool:
        if 0 <= rank < len(self.known) and not self.known[rank]:
            self.known[rank] = True
            self.learned_words += 1
            return True
        return False

    def _poisson(self, lam: float) -> int:
        if lam <= 0:
            return 0
        limit = math.exp(-lam)
        k, p = 0, self.rng.random()
        while p > limit and k < MAX_TAPS:
            k += 1
            p *= self.rng.random()
        return k
