#!/usr/bin/env python3
"""Time to the right level: F2's ability rule with and without a level check.

    python3 ios/tools/engine-eval/v3/levellab.py

The audit's lesson-loop goldens (`L-over-down-by14`, `L-under-B1-by21`) are deferred on F2's
branch for a stated reason: inside Foundation the lesson loop serves A1 items to everyone, so
there is no evidence about any other band, and the new rule (correctly) refuses to move on easy
material. The fix it names is a LEVEL CHECK: a few un-taught items at the band the engine reads
and one band above. That is an owner decision; this script measures what it would buy.

`updated()` below is a line-for-line port of `AbilityEstimate.updated` (claude/p24-engine,
Services/AbilityEstimate.swift) with its Tuning values. The learner is a known-level simulated
learner; the answer model is NOT the engine's expected-success curve (it is steeper at the band
edge and has its own slip rate), so the rule is tested against a truth it does not assume.

States:
  B          F2's rule with the lesson loop's evidence only (A1 items inside Foundation), no probes.
             The real engine's own numbers for this column are in the design document (0.125, 0, 0).
  C-check    B + a level check: `PROBES` cold items a day, at the band the engine reads when its
             last cold answers there are failing or missing, and one band above when it is acing.
  C-check+K  C-check + an uncertainty gain: a cold answer counts more while few have been seen
             (K = 1 + K0 / (1 + n / K_HALF), the Elo schedule of Pelanek 2016).
  C-belief   THE PROPOSAL. The level is a belief over levels fed only by cold answers (the
             placement test's own model, kept running): 5 cold items a day in week one, 2 after,
             1 every 4 days once settled; the read level changes only at 80% belief. The two
             theta-nudging variants above are kept to show why: they are fast but flap.

Goldens (per scenario, 200 seeds):
  L-over-down-by14   true A1 placed B1 reads <= A2 by day 14            >= 0.8  (the audit's)
  L-under-A2-by7     true B1 who declared beginner reads >= A2 by day 7  >= 0.8  (the audit's)
  L-under-B1-by21    ... reads B1 by day 21                              >= 0.8  (the audit's)
  V-level-days       median days until the read level equals the true level and stays (new)
  V-level-false      correctly placed A2: band changes in 30 days        <= 2    (the audit's L-steady)
  V-level-probes     cold probe items a learner answers in the first 14 days (cost; report)
"""
import math
import random
import statistics

LV = ["A1", "A2", "B1", "B2", "C1", "C2"]
CENTRE = {"A1": -0.8, "A2": 0.0, "B1": 0.8, "B2": 1.5, "C1": 2.2, "C2": 2.8}   # Tuning.placementTheta
FLOOR = {"A1": -1e9, "A2": -0.4, "B1": 0.4, "B2": 1.2, "C1": 2.0, "C2": 2.6}
HYST = 0.1                                                                     # Tuning.levelHysteresis
TARGET, GUESS, SPAN, DISC, STEP = 0.65, 0.25, 0.70, 2.2, 0.08                  # AbilityEstimate tuning
W_COLD, W_SPACED, W_TAUGHT, W_SAME = 2.0, 1.0, 0.5, 0.25
THETA_MIN, THETA_MAX = -3.0, 3.0

PROBES = 3          # cold items a day in a level check
K0, K_HALF = 2.0, 10.0


def logistic(x):
    return 1 / (1 + math.exp(-x))


def position(theta, band):
    t = min(0.99, max(0.01, (TARGET - GUESS) / SPAN))
    return DISC * (theta - CENTRE[band]) + math.log(t / (1 - t))


def expected(theta, band):
    return GUESS + SPAN * logistic(position(theta, band))


def information(theta, band):
    p = logistic(position(theta, band))
    return 4 * p * (1 - p)


def updated(theta, correct, band, weight, gain=1.0):
    move = STEP * weight * gain * information(theta, band) * ((1.0 if correct else 0.0) - expected(theta, band))
    nxt = theta + move
    if correct:
        nxt = max(theta, min(nxt, max(theta, CENTRE[band])))
    return min(THETA_MAX, max(THETA_MIN, nxt))


def level_of(theta):
    return [l for l in LV if theta >= FLOOR[l]][-1]


def latch(theta, prev):
    up = level_of(theta - HYST)
    if LV.index(up) > LV.index(prev):
        return up
    down = level_of(theta + HYST)
    if LV.index(down) < LV.index(prev):
        return down
    return prev


def truth_success(true_level, band, rng):
    """A four-option item of `band`, answered cold by a learner who truly holds `true_level`."""
    gap = LV.index(band) - LV.index(true_level)
    p = {-5: .93, -4: .93, -3: .93, -2: .92, -1: .90, 0: .80, 1: .42, 2: .30, 3: .26, 4: .25, 5: .25}[gap]
    return rng.random() < p


def run(true_level, placed, mode, days=30, seed=1):
    rng = random.Random(seed)
    theta = CENTRE[placed]
    read = placed
    cold_seen = 0
    recent = {}          # band -> last cold outcomes
    trace, probes = [], 0
    for day in range(days):
        # The lesson loop inside Foundation: A1 items, just taught or repeated in the sitting. On the
        # real engine (F2's branch, EvalLevelDriftTests) the level read did not change once in 30 days
        # for any of the 24 traced learners, so the lab's lesson answers leave theta alone. (A first
        # version of this lab applied them at the rule's stated weights and saw a slow downward
        # drift for a correctly placed A2 learner; the real loop does not show it.)
        if mode != "B":
            for _ in range(PROBES):
                here = recent.get(read, [])
                acing = len(here) >= 3 and sum(here[-4:]) / len(here[-4:]) >= 0.75
                up = LV[min(len(LV) - 1, LV.index(read) + 1)]
                band = up if acing and up != read else read
                ok = truth_success(true_level, band, rng)
                gain = (1 + K0 / (1 + cold_seen / K_HALF)) if mode == "C-check+K" else 1.0
                theta = updated(theta, ok, band, W_COLD, gain)
                cold_seen += 1
                probes += 1
                recent.setdefault(band, []).append(1 if ok else 0)
                new = latch(theta, read)
                if new != read:
                    recent = {}
                read = new
        trace.append(read)
    return trace, probes


BELIEF_LEVELS = ["A1", "A2", "B1", "B2"]
BELIEF_PRIOR_PLACED, BELIEF_SWITCH, BELIEF_SETTLED, BELIEF_FORGET = 0.45, 0.80, 0.95, 0.985
BELIEF_PROBES_WEEK1, BELIEF_PROBES_LATER = 5, 2   # cold items a day while unsettled
MAINTENANCE_EVERY = 4     # once settled: one probe every this many days


def run_belief(true_level, placed, days=30, seed=1):
    """C: the level is a belief over levels fed by cold answers only (the placement test's own
    model, kept running). The lesson loop's taught answers never move it. A probe goes to the
    band that best separates the two likeliest levels; the read level changes only when another
    level holds `BELIEF_SWITCH` of the belief; once `BELIEF_SETTLED`, probing drops to
    maintenance. The engine's likelihood is `expected()` (its own curve), not the learner's truth."""
    rng = random.Random(seed)
    post = {}
    for l in BELIEF_LEVELS:
        gap = abs(LV.index(l) - LV.index(placed))
        post[l] = BELIEF_PRIOR_PLACED if gap == 0 else (0.30 if gap == 1 else 0.10 if gap == 2 else 0.05)
    z = sum(post.values())
    post = {l: v / z for l, v in post.items()}
    read = placed
    trace, probes = [], 0
    for day in range(days):
        settled = max(post.values()) >= BELIEF_SETTLED
        n = (BELIEF_PROBES_WEEK1 if day < 7 else BELIEF_PROBES_LATER) if not settled else (1 if day % MAINTENANCE_EVERY == 0 else 0)
        for _ in range(n):
            top2 = sorted(post, key=lambda l: -post[l])[:2]
            band = max(top2, key=lambda l: LV.index(l))        # the band only the higher level holds
            ok = truth_success(true_level, band, rng)
            for l in BELIEF_LEVELS:
                p = expected(CENTRE[l], band)
                post[l] *= p if ok else (1 - p)
            z = sum(post.values())
            post = {l: v / z for l, v in post.items()}
            probes += 1
            best = max(post, key=lambda l: post[l])
            if best != read and post[best] >= BELIEF_SWITCH:
                read = best
        # Belief is forgotten a little each day, so a learner who really moves is found again.
        post = {l: v ** BELIEF_FORGET for l, v in post.items()}
        z = sum(post.values())
        post = {l: v / z for l, v in post.items()}
        trace.append(read)
    return trace, probes


def days_to_right(trace, true_level):
    for d in range(len(trace)):
        if all(x == true_level for x in trace[d:d + 5]) and trace[d] == true_level:
            return d + 1
    return len(trace) + 1


def main():
    N = 200
    modes = ["B", "C-check", "C-check+K", "C-belief"]
    rows = []
    for mode in modes:
        def go(true, placed, seed):
            if mode == "C-belief":
                return run_belief(true, placed, seed=seed)
            return run(true, placed, mode, seed=seed)
        over = [go("A1", "B1", s) for s in range(N)]
        under = [go("B1", "A1", 1000 + s) for s in range(N)]
        over2 = [go("A2", "B1", 2000 + s) for s in range(N)]
        under2 = [go("A2", "A1", 3000 + s) for s in range(N)]
        steady = [go("A2", "A2", 4000 + s) for s in range(N)]
        g = {}
        g["L-over-down-by14"] = sum(1 for t, _ in over if LV.index(t[13]) <= 1) / N
        g["L-under-A2-by7"] = sum(1 for t, _ in under if LV.index(t[6]) >= 1) / N
        g["L-under-B1-by21"] = sum(1 for t, _ in under if t[20] == "B1") / N
        g["V-level-days-over(A1 placed B1)"] = statistics.median(days_to_right(t, "A1") for t, _ in over)
        g["V-level-days-under(B1 as beginner)"] = statistics.median(days_to_right(t, "B1") for t, _ in under)
        g["V-level-days-over1(A2 placed B1)"] = statistics.median(days_to_right(t, "A2") for t, _ in over2)
        g["V-level-days-under1(A2 placed A1)"] = statistics.median(days_to_right(t, "A2") for t, _ in under2)
        changes = [sum(1 for i in range(1, len(t)) if t[i] != t[i - 1]) for t, _ in steady]
        g["V-level-false(steady A2: max band changes)"] = max(changes)
        g["V-level-steady-end(within one band)"] = sum(1 for t, _ in steady if abs(LV.index(t[-1]) - 1) <= 1) / N
        g["V-level-steady-exact(reads A2 at day 30)"] = sum(1 for t, _ in steady if t[-1] == "A2") / N
        g["V-level-steady-mean-changes"] = statistics.mean(changes)
        g["V-level-probes(30 days, steady learner, mean)"] = statistics.mean(p for _, p in steady)
        g["V-level-probes(30 days, over-placed learner, mean)"] = statistics.mean(p for _, p in over)
        rows.append((mode, g))
    bars = {"L-over-down-by14": (">=", 0.8), "L-under-A2-by7": (">=", 0.8), "L-under-B1-by21": (">=", 0.8),
            "V-level-false(steady A2: max band changes)": ("<=", 2), "V-level-steady-end(within one band)": (">=", 1.0)}
    for mode, g in rows:
        for k, v in g.items():
            bar = bars.get(k)
            ok = True if not bar else (v >= bar[1] if bar[0] == ">=" else v <= bar[1])
            golden = "report" if not bar else f"{bar[0]} {bar[1]:g}"
            print(f"EVAL|levellab-{mode}|{k}|{'PASS' if ok else 'FAIL'}|{float(v):.4f}|{golden}|level, {mode}")
    print("\n| Golden | Bar | " + " | ".join(m for m, _ in rows) + " |")
    print("|---|---|" + "---|" * len(rows))
    for k in rows[0][1]:
        bar = bars.get(k)
        cells = []
        for _, g in rows:
            v = g[k]
            ok = True if not bar else (v >= bar[1] if bar[0] == ">=" else v <= bar[1])
            cells.append(f"{v:.2f}" if ok else f"**{v:.2f}**")
        print(f"| {k} | {'report' if not bar else bar[0] + ' ' + format(bar[1], 'g')} | " + " | ".join(cells) + " |")


if __name__ == "__main__":
    main()
