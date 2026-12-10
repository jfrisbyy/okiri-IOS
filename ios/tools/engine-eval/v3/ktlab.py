#!/usr/bin/env python3
"""Knowledge tracing at launch: which predictor of "will this answer be right?" is best
calibrated with no response logs at all, and how much do other learners' logs add later.

    python3 ios/tools/engine-eval/v3/ktlab.py

Why it matters: the lesson loop and the feed's learning slots both want an 80-85% success rate
(the flow controller's target). That needs a calibrated P(correct) for the next item. Today the
engine has three partial beliefs (a per-concept Beta, FSRS retrievability per item, theta) and no
single prediction that is scored against outcomes.

Simulated truth (deliberately not any predictor's own form): 300 learners over 15 days, 20 answers
a day, a 40-concept curriculum in three bands. Each learner has an ability; each concept a
difficulty (its band plus its own offset); each learner-concept pair a strength that grows with
practice (more on a success), fades with a power law of the days since last practice (slower
after more successes), and answers through a guess floor (4-option items) or none (typed) with
slips. A learner studies the current concepts and reviews older ones.

Predictors, all per learner, prequential (predict, then see the answer), no pooling:
  base        the learner's running success rate.
  beta-A      main today: per-concept Beta with decay 0.93 per answer, answers at face value.
  beta-B      F2: the same, guess-corrected (a right pick counts L / (L + (1 - L) g)).
  bkt         Bayesian knowledge tracing with fixed literature priors (no fitting is possible).
  elo         Rasch/Elo: learner theta (from placement) minus concept difficulty (from the band),
              a per-concept offset, K = a / (1 + b n) (Pelanek 2016), guess and slip by format.
  elo+memory  elo with a forgetting term from the time since the concept was last practised,
              its stability growing with successes (the FSRS idea at concept grain).
  hybrid      C: knowledge tracing per concept whose starting belief is the learner's ability
              against the concept's difficulty, with forgetting. (The first proposal was
              elo+memory; this lab showed it is the worst calibrated of the four, so it is kept
              in the table as a rejected option.)
Then "later, at scale": the hybrid with concept difficulties calibrated on N other learners'
logs (N = 0, 30, 100, 300, 1000), to show what a population adds and when.

Scores: log loss and Brier (lower is better), ECE over ten bins, AUC. A deep model (DKT, SAKT,
AKT) cannot be trained with zero logs; the literature's crossover is in docs/engine-v3-design.md.
"""
import math
import random

BAND_B = [-0.8, 0.0, 0.8]          # concept difficulty by band (Tuning.placementTheta scale)
N_CONCEPTS, DAYS, PER_DAY = 40, 15, 20
GUESS_MC, SLIP = 0.25, 0.05


def sig(x):
    return 1 / (1 + math.exp(-max(-30, min(30, x))))


def make_world(seed):
    rng = random.Random(seed)
    concepts = []
    for c in range(N_CONCEPTS):
        band = min(2, c * 3 // N_CONCEPTS)
        concepts.append(dict(band=band, b=BAND_B[band] + rng.gauss(0, 0.45)))
    return concepts


def simulate_learner(concepts, seed):
    """Returns a list of (day, concept, mc, correct)."""
    rng = random.Random(seed)
    level = rng.choice([0, 0, 1, 1, 2])
    ability = BAND_B[level] + rng.gauss(0, 0.45)
    strength, last, wins = {}, {}, {}
    log = []
    frontier = rng.randint(0, 6) + level * 8
    for day in range(DAYS):
        for i in range(PER_DAY):
            if i % 7 == 0 and frontier < N_CONCEPTS - 1:
                frontier += 1
            if rng.random() < 0.7:
                c = max(0, frontier - rng.randint(0, 2))
            else:
                c = rng.randint(0, max(0, frontier))
            con = concepts[c]
            s = strength.get(c)
            if s is None:
                s = ability - con["b"] + rng.gauss(0, 0.6) - 0.6      # new material starts weaker
            # power-law forgetting since last practice, slower after more successes
            if c in last:
                gap = day - last[c]
                s_now = s - 0.55 * math.log1p(gap / (1.0 + 1.5 * wins.get(c, 0)))
            else:
                s_now = s
            mc = rng.random() < 0.6
            g = GUESS_MC if mc else 0.0
            p = g + (1 - g - SLIP) * sig(1.6 * s_now)
            ok = rng.random() < p
            log.append((day, c, mc, ok, level))
            s = s_now + (0.45 if ok else 0.25)                         # practice teaches, more on a success
            strength[c] = min(4.0, s)
            last[c] = day
            if ok:
                wins[c] = wins.get(c, 0) + 1
    return log


# ---------------------------------------------------------------- predictors
class Base:
    def __init__(self, level):
        self.s, self.n = 3.5, 5.0

    def predict(self, day, c, mc):
        return self.s / self.n

    def update(self, day, c, mc, ok):
        self.s += ok
        self.n += 1


class BetaA:
    DECAY = 0.93

    def __init__(self, level):
        self.ab = {}

    def predict(self, day, c, mc):
        a, b = self.ab.get(c, (1.0, 1.0))
        return a / (a + b)

    def update(self, day, c, mc, ok):
        a, b = self.ab.get(c, (1.0, 1.0))
        a, b = a * self.DECAY, b * self.DECAY
        self.ab[c] = (a + (1 if ok else 0), b + (0 if ok else 1))


class BetaB(BetaA):
    def predict(self, day, c, mc):
        a, b = self.ab.get(c, (1.0, 1.0))
        L = a / (a + b)
        g = GUESS_MC if mc else 0.0
        return g + (1 - g) * L

    def update(self, day, c, mc, ok):
        a, b = self.ab.get(c, (1.0, 1.0))
        L = a / (a + b)
        g = GUESS_MC if mc else 0.0
        a, b = a * self.DECAY, b * self.DECAY
        if ok:
            a += L / (L + (1 - L) * g) if g > 0 else 1.0
        else:
            b += 1 / (1 - g)
        self.ab[c] = (a, b)


class BKT:
    L0, T, S = 0.3, 0.15, 0.08

    def __init__(self, level):
        self.L = {}

    def predict(self, day, c, mc):
        L = self.L.get(c, self.L0)
        g = GUESS_MC if mc else 0.03
        return L * (1 - self.S) + (1 - L) * g

    def update(self, day, c, mc, ok):
        L = self.L.get(c, self.L0)
        g = GUESS_MC if mc else 0.03
        if ok:
            post = L * (1 - self.S) / (L * (1 - self.S) + (1 - L) * g)
        else:
            post = L * self.S / (L * self.S + (1 - L) * (1 - g))
        self.L[c] = post + (1 - post) * self.T


class Elo:
    A_THETA, B_THETA, A_U, B_U = 0.35, 0.05, 0.9, 0.25
    MEMORY = False

    def __init__(self, level, difficulty=None, concepts=None):
        self.theta = BAND_B[level]
        self.n = 0
        self.u, self.nu, self.last, self.stab = {}, {}, {}, {}
        self.diff = difficulty
        self.concepts = concepts

    def _b(self, c):
        if self.diff is not None:
            return self.diff[c]
        return BAND_B[self.concepts[c]["band"]]

    def _z(self, day, c):
        z = self.theta - self._b(c) + self.u.get(c, -0.4)
        if self.MEMORY and c in self.last:
            gap = day - self.last[c]
            z -= 0.5 * math.log1p(gap / self.stab.get(c, 1.0))
        return z

    def predict(self, day, c, mc):
        g = GUESS_MC if mc else 0.0
        return g + (1 - g - SLIP) * sig(1.4 * self._z(day, c))

    def update(self, day, c, mc, ok):
        p = self.predict(day, c, mc)
        g = GUESS_MC if mc else 0.0
        # a right pick on a 4-option item is weaker evidence than a right typed answer
        w = (1 - g) if ok else 1.0
        err = (1.0 if ok else 0.0) - p
        self.theta += self.A_THETA / (1 + self.B_THETA * self.n) * err * w
        nu = self.nu.get(c, 0)
        self.u[c] = self.u.get(c, -0.4) + self.A_U / (1 + self.B_U * nu) * err * w
        self.n += 1
        self.nu[c] = nu + 1
        if self.MEMORY:
            s = self.stab.get(c, 1.0)
            self.stab[c] = s * 1.9 if ok else max(0.5, s * 0.6)
            self.last[c] = day


class EloMemory(Elo):
    MEMORY = True


class Hybrid:
    """C: knowledge tracing per concept (known / not yet, with a learning step per practice) whose
    starting belief comes from the learner's ability against the concept's difficulty, and whose
    belief fades with the days since the concept was last practised (slower after successes).
    The extended-BKT family that Khajah et al. 2016 found indistinguishable from deep KT."""
    T, S = 0.15, 0.08
    FORGET = 0.35

    def __init__(self, level, difficulty=None, concepts=None):
        self.theta = BAND_B[level]
        self.n = 0
        self.L, self.last, self.stab = {}, {}, {}
        self.diff, self.concepts = difficulty, concepts

    def _b(self, c):
        return self.diff[c] if self.diff is not None else BAND_B[self.concepts[c]["band"]]

    def _L(self, day, c):
        if c not in self.L:
            return sig(1.4 * (self.theta - self._b(c)) - 0.9)        # the prior: ability against difficulty
        L = self.L[c]
        gap = day - self.last[c]
        if gap > 0:
            L = L * (1 + gap / self.stab.get(c, 1.0)) ** (-self.FORGET)
        return L

    def predict(self, day, c, mc):
        L = self._L(day, c)
        g = GUESS_MC if mc else 0.03
        return L * (1 - self.S) + (1 - L) * g

    def update(self, day, c, mc, ok):
        L = self._L(day, c)
        g = GUESS_MC if mc else 0.03
        p = L * (1 - self.S) + (1 - L) * g
        if ok:
            post = L * (1 - self.S) / (L * (1 - self.S) + (1 - L) * g)
        else:
            post = L * self.S / (L * self.S + (1 - L) * (1 - g))
        first = c not in self.L
        self.L[c] = post + (1 - post) * self.T
        s = self.stab.get(c, 1.0)
        self.stab[c] = s * 1.9 if ok else max(0.5, s * 0.6)
        self.last[c] = day
        if first:
            # only a first, cold answer on a concept says something about the learner's level
            self.theta += 0.5 / (1 + 0.1 * self.n) * ((1.0 if ok else 0.0) - p)
            self.n += 1


def score(pairs):
    n = len(pairs)
    ll = -sum(math.log(max(1e-6, p if y else 1 - p)) for p, y in pairs) / n
    brier = sum((p - y) ** 2 for p, y in pairs) / n
    bins = [[0, 0.0, 0.0] for _ in range(10)]
    for p, y in pairs:
        b = min(9, int(p * 10))
        bins[b][0] += 1
        bins[b][1] += p
        bins[b][2] += y
    ece = sum(abs(b[1] - b[2]) for b in bins if b[0]) / n
    pos = [p for p, y in pairs if y]
    neg = [p for p, y in pairs if not y]
    # AUC by rank sum
    allp = sorted([(p, 1) for p in pos] + [(p, 0) for p in neg])
    rank_sum, i = 0.0, 0
    while i < len(allp):
        j = i
        while j < len(allp) and allp[j][0] == allp[i][0]:
            j += 1
        avg = (i + j + 1) / 2.0
        rank_sum += avg * sum(1 for k in range(i, j) if allp[k][1] == 1)
        i = j
    auc = (rank_sum - len(pos) * (len(pos) + 1) / 2.0) / max(1, len(pos) * len(neg))
    return ll, brier, ece, auc


def calibrate_difficulty(concepts, logs):
    """Server-side, later: concept difficulties from other learners' logs (Elo on both sides)."""
    diff = [BAND_B[c["band"]] for c in concepts]
    seen = [0] * len(concepts)
    for log in logs:
        level = log[0][4]
        theta, n = BAND_B[level], 0
        for day, c, mc, ok, _ in log:
            g = GUESS_MC if mc else 0.0
            p = g + (1 - g - SLIP) * sig(1.4 * (theta - diff[c] - 0.2))
            err = (1.0 if ok else 0.0) - p
            theta += 0.35 / (1 + 0.05 * n) * err
            diff[c] -= 0.4 / (1 + 0.05 * seen[c]) * err
            n += 1
            seen[c] += 1
    return diff


def main():
    concepts = make_world(7)
    test = [simulate_learner(concepts, 10_000 + i) for i in range(300)]
    models = [("base", Base), ("beta-A (main today)", BetaA), ("beta-B (F2)", BetaB), ("bkt (fixed priors)", BKT),
              ("elo", lambda lv: Elo(lv, concepts=concepts)), ("elo+memory", lambda lv: EloMemory(lv, concepts=concepts)),
              ("hybrid (C: bkt + ability prior + forgetting)", lambda lv: Hybrid(lv, concepts=concepts))]
    print("| Predictor | log loss | Brier | ECE | AUC | log loss, first 60 answers |")
    print("|---|---|---|---|---|---|")
    results = {}
    for name, make in models:
        pairs, early = [], []
        for log in test:
            m = make(log[0][4])
            for i, (day, c, mc, ok, _) in enumerate(log):
                p = min(0.999, max(0.001, m.predict(day, c, mc)))
                pairs.append((p, 1 if ok else 0))
                if i < 60:
                    early.append((p, 1 if ok else 0))
                m.update(day, c, mc, ok)
        ll, br, ece, auc = score(pairs)
        results[name] = (ll, br, ece, auc)
        print(f"| {name} | {ll:.4f} | {br:.4f} | {ece:.4f} | {auc:.3f} | {score(early)[0]:.4f} |")
        tag = name.split(" ")[0]
        print(f"EVAL|ktlab|K-logloss-{tag}|PASS|{ll:.4f}|report|log loss of P(correct), 300 learners x 300 answers, {name}")
        print(f"EVAL|ktlab|K-ece-{tag}|{'PASS' if ece <= 0.05 else 'FAIL'}|{ece:.4f}|<= 0.05|calibration error of P(correct), {name}")
    print("\n| Other learners' logs used to calibrate concept difficulty | log loss | ECE | AUC |")
    print("|---|---|---|---|")
    for n in (0, 30, 100, 300, 1000):
        train = [simulate_learner(concepts, 50_000 + i) for i in range(n)]
        diff = calibrate_difficulty(concepts, train) if n else None
        pairs = []
        for log in test:
            m = Hybrid(log[0][4], difficulty=diff, concepts=concepts)
            for day, c, mc, ok, _ in log:
                pairs.append((min(0.999, max(0.001, m.predict(day, c, mc))), 1 if ok else 0))
                m.update(day, c, mc, ok)
        ll, br, ece, auc = score(pairs)
        print(f"| {n} | {ll:.4f} | {ece:.4f} | {auc:.3f} |")
        print(f"EVAL|ktlab|K-scale-{n}|PASS|{ll:.4f}|report|hybrid log loss with concept difficulty calibrated on {n} other learners")


if __name__ == "__main__":
    main()
