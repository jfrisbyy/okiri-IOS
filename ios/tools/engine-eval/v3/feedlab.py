#!/usr/bin/env python3
"""Run the feed lab: simulated viewers scroll the engine port for a week, in states A, B and C.

    python3 ios/tools/engine-eval/v3/feedlab.py                       # the launch scorecard (A, B, C)
    python3 ios/tools/engine-eval/v3/feedlab.py --ablate              # each C upgrade alone and removed
    python3 ios/tools/engine-eval/v3/feedlab.py --world fe1           # FE-1's world exactly (no study extensions)
    python3 ios/tools/engine-eval/v3/feedlab.py --items 300           # a launch-sized catalogue
    python3 ios/tools/engine-eval/v3/feedlab.py --json out.json       # machine-readable results

Prints `EVAL|area|id|PASS/FAIL|value|golden|description` lines per state (the format of
ios/tools/engine-eval/scorecard.py) and a side-by-side table.

Goldens. The first nine are the audit's feed goldens (EvalFeedTasteTests.swift), computed the
same way. The rest are new and target what the launch upgrades change:

  V-cold-20          cold start: expected completion of the first 20 content cards of day 0, as a
                     share of the way from a random eligible card to the best 20 (the oracle).
  V-cold-skip        fast skips in those first 20 cards.
  V-react-8          after a like or a save: that domain's share of the next 8 content cards, over
                     its catalogue share (also measured on the real engine by EvalLaunchFeedTests).
  V-adapt-swipes     within a session: content cards after the first completed card of today's
                     mood domain until that domain holds 2 of the last 6 cards (median; capped 20).
  V-adapt-lift       share of the session's mood domain in cards 9+ over its catalogue share.
  V-explore-hit      exploration cards (days 1+) the viewer completed or truly likes (taste >= 0.3).
  V-explore-lift     that hit rate over the same rate for a random eligible card.
  V-div-domains      distinct domains per 12 consecutive content cards (mean), days 1+.
  V-div-creator      largest share of one creator in a viewer's week.
  V-div-spacing      same creator inside 4 cards (count; the composer's hard rule).
  V-gain-15          true words learned per 15 minutes of feed time.
  V-i+1-minutes      share of watch time on cards truly in the comfort or stretch window.
  V-completion       cards watched to the end, days 1+.
  V-match            days 1+: expected completion of the cards shown, as a share of the way from a
                     random eligible card to the oracle's best 20. The least noisy single measure
                     of how well the feed fits the viewer.
  V-taste-mean       days 1+: the viewer's true taste for the cards shown.
  V-calibration      Brier score of the engine's P(complete) over each viewer's first 100 cards.
"""
from __future__ import annotations

import argparse
import json
import math
import random
import statistics
import sys
from dataclasses import replace

import numpy as np

from world import (Catalogue, Viewer, ARCHETYPES, EVAL_ARCHETYPES, DOMAIN_COUNT, NODE_COUNT, LEVEL_ORDER,
                   domain_of, fit_of)
from engine import (Engine, Server, Upgrades, Conditions, STATE_A, STATE_B, STATE_C, POOL_BAND_BELOW, POOL_BAND_ABOVE,
                    LOCKED_AHEAD)


def run_viewer(cat, archetype, up: Upgrades, cond: Conditions, seed: int, days: int, world: dict):
    viewer = Viewer(archetype, cat, seed, style_taste=world["style_taste"], mood_strength=world["mood"])
    spec = viewer.spec
    eng = Engine(cat, spec.level, up, cond, seed * 101 + spec.number)
    eng.oracle_viewer = viewer if up.oracle_taste else None
    server = Server(cat, cond, proxy=eng.proxy, use_proxy=up.content_priors)
    mood_rng = random.Random(seed * 17 + spec.number)
    level_order = LEVEL_ORDER[spec.level] if spec.level else 0
    # Ground truth sets for the cold-start oracle.
    low, high = max(0, level_order - POOL_BAND_BELOW), level_order + POOL_BAND_ABOVE
    cards = []
    for day in range(days):
        mood = None
        if world["mood"] > 0:
            options = [d for d in range(DOMAIN_COUNT) if d not in spec.disliked]
            mood = mood_rng.choice(options)
        viewer.start_session(mood)
        eng.start_session(first=(day == 0))
        t = day + 0.75
        pool = server.fetch(level_order, t, eng.seen, eng.hints(), eng.band_tag)
        if day == 0:
            eligible = [it for it in cat.items if it.publish_day <= t and (it.kind == "news" or low <= LEVEL_ORDER[it.band] <= high)]
            ps = sorted((viewer.p_complete(it) for it in eligible), reverse=True)
            oracle = statistics.mean(ps[:20])
            rand = statistics.mean(ps)
            rand_like = statistics.mean(1.0 if viewer.taste(it) >= 0.3 else 0.0 for it in eligible)
        queue = []
        for pos in range(cond.cards_per_session):
            if (pos > 0 and pos % cond.refetch_every == 0) or eng.intent_moved:
                eng.intent_moved = False
                pool = server.fetch(level_order, t, eng.seen, eng.hints(), eng.band_tag)
            # The card on screen and the `LOCKED_AHEAD` after it were chosen before this outcome.
            while len(queue) < 1 + LOCKED_AHEAD:
                pick = eng.choose(pool, t)
                if pick[0] is None:
                    break
                eng.book(*pick)
                queue.append(pick)
            if not queue:
                break
            it, info = queue.pop(0)
            truth_p = viewer.p_complete(it)
            truth_taste = viewer.taste(it)
            cov = viewer.coverage(it)
            truth_fit = fit_of(cov, viewer.window)
            before = viewer.learned_words
            r = viewer.react(it)
            # Idle loops: a Short left playing while the learner looks away (taste-blind).
            if it.kind == "short" and r.completed and not r.rewatched and viewer.rng.random() < world["idle_loop"]:
                r.dwell = it.window_seconds * 2.2
            eng.learn(it, r, info)
            cards.append(dict(day=day, pos=pos, index=it.index, node=it.node, domain=it.domain, creator=it.creator,
                              kind=it.kind, p=truth_p, taste=truth_taste, fit=truth_fit, cov=cov,
                              completed=r.completed, fast_skip=r.fast_skip, liked=r.liked, saved=r.saved,
                              ni=r.not_interested, dwell=r.dwell, learned=viewer.learned_words - before,
                              explore=info["explore"], p_hat=info["p_complete"], mood=mood, origin=info["origin"]))
            t += r.dwell / 86400.0
    return dict(viewer=viewer, cards=cards, oracle=oracle, rand=rand, rand_like=rand_like, low=low, high=high)


def share(xs, pred):
    xs = list(xs)
    return sum(1 for x in xs if pred(x)) / len(xs) if xs else float("nan")


def mean(xs):
    xs = [x for x in xs if x is not None and not (isinstance(x, float) and math.isnan(x))]
    return sum(xs) / len(xs) if xs else float("nan")


def evaluate(cat, runs):
    """Goldens over a set of runs (one per archetype and seed)."""
    rows = []
    for run in runs:
        v, cards = run["viewer"], run["cards"]
        row = {}
        top = set(v.top_nodes(3))
        cat_top = share(cat.items, lambda i: i.node in top)
        day0 = [c for c in cards if c["day"] == 0]
        late = [c for c in cards if c["day"] >= 3]
        row["top0"] = share(day0, lambda c: c["node"] in top)
        row["top_late"] = share(late, lambda c: c["node"] in top)
        row["lift"] = row["top_late"] / max(1e-9, cat_top)
        dis = set(v.spec.disliked)
        if dis:
            row["dis_cat"] = share(cat.items, lambda i: i.domain in dis)
            row["dis_late"] = share([c for c in cards if c["day"] >= 2], lambda c: c["domain"] in dis)
        leaks = after = same_creator = 0
        for i, c in enumerate(cards):
            if c["ni"]:
                later = cards[i + 1:]
                after += len(later)
                leaks += sum(1 for x in later if x["node"] == c["node"])
                same_creator += sum(1 for x in later if x["day"] == c["day"] and x["creator"] == c["creator"])
        row["ni_leak"] = leaks / after if after else float("nan")
        row["ni_creator"] = same_creator
        shown, kept = {}, set()
        for c in cards:
            shown[c["index"]] = shown.get(c["index"], 0) + 1
            if c["liked"] or c["saved"]:
                kept.add(c["index"])
        row["repeats"] = sum(n - 1 for i, n in shown.items() if n > 1 and i not in kept)
        row["incomp"] = share(cards, lambda c: c["fit"] < 0.3)
        hidden = v.hidden_node
        row["hidden_lift"] = share(late, lambda c: c["node"] == hidden) / max(1e-9, share(cat.items, lambda i: i.node == hidden))
        # --- new goldens
        first20 = day0[:20]
        row["cold"] = (mean(c["p"] for c in first20) - run["rand"]) / max(1e-9, run["oracle"] - run["rand"])
        row["cold_skip"] = share(first20, lambda c: c["fast_skip"])
        swipes, lifts = [], []
        for day in sorted({c["day"] for c in cards}):
            sess = [c for c in cards if c["day"] == day]
            mood = sess[0]["mood"] if sess else None
            if mood is None:
                continue
            first = next((i for i, c in enumerate(sess) if c["domain"] == mood and c["completed"]), None)
            if first is None:
                swipes.append(20)
            else:
                got = 20
                for j in range(first + 1, len(sess)):
                    w = sess[max(first + 1, j - 5): j + 1]
                    if sum(1 for c in w if c["domain"] == mood) >= 2:
                        got = j - first
                        break
                swipes.append(min(20, got))
            cat_mood = share(cat.items, lambda i: i.domain == mood)
            lifts.append(share(sess[8:], lambda c: c["domain"] == mood) / max(1e-9, cat_mood))
        row["adapt_swipes"] = statistics.median(swipes) if swipes else float("nan")
        row["adapt_lift"] = mean(lifts)
        reacts = []
        for day in sorted({c["day"] for c in cards}):
            sess = [c for c in cards if c["day"] == day]
            for i, c in enumerate(sess):
                nxt8 = sess[i + 1:i + 9]
                if (c["liked"] or c["saved"]) and len(nxt8) == 8:
                    cs = share(cat.items, lambda it: it.domain == c["domain"])
                    reacts.append(share(nxt8, lambda x: x["domain"] == c["domain"]) / max(1e-9, cs))
        row["react8"] = mean(reacts)
        ex = [c for c in cards if c["explore"] and c["day"] >= 1]
        row["explore_n"] = len(ex)
        row["explore_hit"] = share(ex, lambda c: c["completed"] or c["taste"] >= 0.3)
        row["explore_like"] = share(ex, lambda c: c["taste"] >= 0.3)
        row["explore_base"] = run["rand_like"]
        later = [c for c in cards if c["day"] >= 1]
        wins = []
        for day in sorted({c["day"] for c in later}):
            sess = [c for c in later if c["day"] == day]
            for i in range(0, max(1, len(sess) - 11)):
                wins.append(len({c["domain"] for c in sess[i:i + 12]}))
        row["div_domains"] = mean(wins)
        creators = {}
        for c in cards:
            creators[c["creator"]] = creators.get(c["creator"], 0) + 1
        row["div_creator"] = max(creators.values()) / len(cards) if cards else float("nan")
        spacing = 0
        for day in sorted({c["day"] for c in cards}):
            sess = [c for c in cards if c["day"] == day]
            for i, c in enumerate(sess):
                if any(x["creator"] == c["creator"] for x in sess[max(0, i - 3):i]):
                    spacing += 1
        row["div_spacing"] = spacing
        minutes = sum(c["dwell"] for c in cards) / 60.0
        row["gain15"] = sum(c["learned"] for c in cards) / max(1e-9, minutes) * 15.0
        w = v.window
        good = sum(c["dwell"] for c in cards if c["fit"] >= 0.3 and c["cov"] <= w.plateau_high)
        row["i1_minutes"] = good / max(1e-9, sum(c["dwell"] for c in cards))
        row["completion"] = share(later, lambda c: c["completed"])
        row["match"] = (mean(c["p"] for c in later) - run["rand"]) / max(1e-9, run["oracle"] - run["rand"])
        row["taste_mean"] = mean(c["taste"] for c in later)
        first100 = cards[:100]
        row["brier"] = mean((c["p_hat"] - (1.0 if c["completed"] else 0.0)) ** 2 for c in first100)
        row["archetype"] = v.archetype
        rows.append(row)
    return rows


def goldens(rows):
    """(id, value, kind, bound, description). kind: '>=' or '<=' or 'report'."""
    g = []
    g.append(("F-taste-lift", mean(r["lift"] for r in rows), ">=", 2.0, "mean lift of true top-3 nodes, days 3+, over catalogue share"))
    g.append(("F-taste-rising", share(rows, lambda r: r["top_late"] > r["top0"]), ">=", 1.0, "share of viewers whose top-3 share rose from day 0 to days 3+"))
    dis = [r for r in rows if "dis_late" in r]
    g.append(("F-dislike-ratio", mean(r["dis_late"] / max(1e-9, r["dis_cat"]) for r in dis), "<=", 0.34, "disliked-domain share days 2+ over its catalogue share"))
    g.append(("F-dislike-abs", max((r["dis_late"] for r in dis), default=0.0), "<=", 0.03, "worst disliked-domain share of content days 2+"))
    ni = [r["ni_leak"] for r in rows if not math.isnan(r["ni_leak"])]
    g.append(("F-not-interested-node", max(ni, default=0.0), "<=", 0.05, "worst share of later content from a node marked not interested"))
    g.append(("F-not-interested-creator", float(sum(r["ni_creator"] for r in rows)), "<=", 0.0, "same-creator cards later in the session after not interested"))
    g.append(("F-repeats", float(sum(r["repeats"] for r in rows)), "<=", 0.0, "content items shown twice in the week (not liked or saved)"))
    g.append(("F-incomprehensible", max(r["incomp"] for r in rows), "<=", 0.05, "worst share of content truly incomprehensible to the viewer"))
    g.append(("F-hidden-interest", share(rows, lambda r: r["hidden_lift"] > 1), ">=", 0.5, "share of viewers whose hidden interest is shown above its catalogue share, days 3+"))
    g.append(("V-cold-20", mean(r["cold"] for r in rows), ">=", 0.25, "first 20 cards: expected completion, share of the way from random to the oracle"))
    g.append(("V-cold-skip", mean(r["cold_skip"] for r in rows), "<=", 0.35, "first 20 cards: fast skips"))
    g.append(("V-react-8", mean(r["react8"] for r in rows), ">=", 2.0, "after a like or save: that domain in the next 8 cards, over its catalogue share"))
    g.append(("V-adapt-swipes", mean(r["adapt_swipes"] for r in rows), "<=", 8.0, "cards from the first completed mood card until the mood holds 2 of the last 6 (median per viewer, mean)"))
    g.append(("V-adapt-lift", mean(r["adapt_lift"] for r in rows), ">=", 2.0, "mood-domain share in cards 9+ of the session over its catalogue share"))
    g.append(("V-explore-hit", mean(r["explore_hit"] for r in rows), ">=", 0.5, "exploration cards (days 1+) completed or truly liked"))
    g.append(("V-explore-lift", mean(r["explore_like"] / max(1e-9, r["explore_base"]) for r in rows if r["explore_n"] > 0), ">=", 1.5, "exploration cards truly liked, over a random eligible card"))
    g.append(("V-div-domains", mean(r["div_domains"] for r in rows), ">=", 4.0, "distinct domains per 12 consecutive content cards, days 1+"))
    g.append(("V-div-creator", max(r["div_creator"] for r in rows), "<=", 0.10, "largest share of one creator in a viewer's week"))
    g.append(("V-div-spacing", float(sum(r["div_spacing"] for r in rows)), "<=", 0.0, "same creator inside 4 cards"))
    g.append(("V-gain-15", mean(r["gain15"] for r in rows), "report", None, "true words learned per 15 minutes of feed time"))
    g.append(("V-i+1-minutes", mean(r["i1_minutes"] for r in rows), ">=", 0.75, "share of watch time on cards truly in the comfort or stretch window"))
    g.append(("V-completion", mean(r["completion"] for r in rows), "report", None, "cards watched to the end, days 1+"))
    g.append(("V-match", mean(r["match"] for r in rows), ">=", 0.35, "days 1+: expected completion of the cards shown, share of the way from random to the oracle"))
    g.append(("V-taste-mean", mean(r["taste_mean"] for r in rows), "report", None, "days 1+: the viewer's true taste for the cards shown (-1 to 1)"))
    g.append(("V-calibration", mean(r["brier"] for r in rows), "<=", 0.22, "Brier score of P(complete), first 100 cards"))
    return g


def passed(value, kind, bound):
    if kind == "report" or bound is None:
        return True
    return value >= bound - 1e-9 if kind == ">=" else value <= bound + 1e-9


WORLDS = {
    # FE-1's world exactly: taste lives on the topic tree, tags are right, no moods, no idle loops.
    "fe1": dict(style_dims=0, style_taste=0.0, tag_noise=0.0, mood=0.0, idle_loop=0.0),
    # The study's launch world: what the code and the docs say about launch content.
    #  * topic tags come from channel defaults and YouTube categories (no classifier is wired), so a
    #    share of items carry a sibling's tag;
    #  * part of what a learner likes cuts across topics (a style, a tone);
    #  * a learner arrives in a mood; Shorts loop when left playing.
    "launch": dict(style_dims=6, style_taste=0.35, tag_noise=0.25, mood=0.6, idle_loop=0.10),
}


def run_state(name, up, cond, world_name, items, seeds, days, archetypes):
    world = WORLDS[world_name]
    all_rows = []
    for seed in seeds:
        cat = Catalogue(seed=20261209 + seed, item_count=items, style_dims=world["style_dims"], tag_noise=world["tag_noise"],
                        creator_count=400 if items >= 2000 else max(60, items // 6))
        runs = [run_viewer(cat, a, up, cond, seed, days, world) for a in archetypes]
        all_rows += evaluate(cat, runs)
    return all_rows


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--world", default="launch", choices=list(WORLDS))
    ap.add_argument("--items", type=int, default=5000)
    ap.add_argument("--seeds", type=int, default=5)
    ap.add_argument("--days", type=int, default=6)
    ap.add_argument("--ablate", action="store_true")
    ap.add_argument("--population", action="store_true", help="the server knows item quality (population statistics exist)")
    ap.add_argument("--store-mode", action="store_true", help="third-party video carries no lexical profile")
    ap.add_argument("--proxy-corr", type=float, default=0.45)
    ap.add_argument("--all-archetypes", action="store_true")
    ap.add_argument("--tag-noise", type=float, help="override the world's share of wrong topic tags")
    ap.add_argument("--style-taste", type=float, help="override how much of true taste cuts across topics")
    ap.add_argument("--only", help="comma-separated extra states: B+<upgrade> or C-<upgrade>, instead of --ablate's full set")
    ap.add_argument("--headroom", action="store_true", help="diagnostic: B with the true taste and/or the true quality handed to it")
    ap.add_argument("--json")
    args = ap.parse_args()
    cond = Conditions(server_knows_quality=args.population, lex_on_video=not args.store_mode,
                      band_tag_noise=0.25 if args.store_mode else 0.0, proxy_corr=args.proxy_corr)
    archetypes = list(ARCHETYPES) if args.all_archetypes else EVAL_ARCHETYPES
    if args.tag_noise is not None:
        WORLDS[args.world]["tag_noise"] = args.tag_noise
    if args.style_taste is not None:
        WORLDS[args.world]["style_taste"] = args.style_taste
    seeds = list(range(1, args.seeds + 1))
    states = [("A", STATE_A), ("B", STATE_B), ("C", STATE_C)]
    if args.ablate:
        base = STATE_B
        for f in ("content_priors", "calibrate", "smart_explore", "embed_retrieval", "sampled_choice"):
            states.append(("B+" + f, replace(base, **{f: True})))
            states.append(("C-" + f, replace(STATE_C, **{f: False})))
        for f in ("fast_cold", "embed_taste", "session_intent", "adaptive_script", "time_aware", "learn_rate"):
            states.append(("B+" + f, replace(base, **{f: True})))
    if args.headroom:
        states = [("B", STATE_B), ("B+true-taste", replace(STATE_B, oracle_taste=True)),
                  ("B+quality-proxy", replace(STATE_B, content_priors=True)),
                  ("B+true-taste+quality-proxy", replace(STATE_B, oracle_taste=True, content_priors=True)),
                  ("B+true-taste-in-retrieval-too", replace(STATE_B, oracle_taste=True, oracle_hints=True)),
                  ("all-three", replace(STATE_B, oracle_taste=True, oracle_hints=True, content_priors=True))]
    if args.only:
        for spec in args.only.split(","):
            base = STATE_B if spec.startswith("B") else STATE_C
            states.append((spec, replace(base, **{spec[2:]: spec[1] == "+"})))
    results = {}
    for name, up in states:
        rows = run_state(name, up, cond, args.world, args.items, seeds, args.days, archetypes)
        gs = goldens(rows)
        results[name] = gs
        met = sum(1 for (_, v, k, b, _) in gs if passed(v, k, b))
        print(f"# state {name}: {met} of {len(gs)} goldens met  (world={args.world}, items={args.items}, seeds={len(seeds)}, "
              f"population={args.population}, store_mode={args.store_mode})")
        for gid, v, k, b, desc in gs:
            golden = "report" if k == "report" else f"{k} {b:g}"
            print(f"EVAL|feedlab-{name}|{gid}|{'PASS' if passed(v, k, b) else 'FAIL'}|{v:.4f}|{golden}|{desc}")
        sys.stdout.flush()
    names = [n for n, _ in states]
    print("\n| Golden | Bar | " + " | ".join(names) + " |")
    print("|---|---|" + "---|" * len(names))
    for i, (gid, _, k, b, _) in enumerate(results[names[0]]):
        cells = []
        for n in names:
            v = results[n][i][1]
            ok = passed(v, k, b)
            cells.append(f"{v:.3f}" if ok else f"**{v:.3f}**")
        bar = "report" if k == "report" else f"{k} {b:g}"
        print(f"| {gid} | {bar} | " + " | ".join(cells) + " |")
    if args.json:
        with open(args.json, "w") as fh:
            json.dump({n: [dict(id=g[0], value=g[1], kind=g[2], bound=g[3], desc=g[4]) for g in gs] for n, gs in results.items()}, fh, indent=1)


if __name__ == "__main__":
    main()
