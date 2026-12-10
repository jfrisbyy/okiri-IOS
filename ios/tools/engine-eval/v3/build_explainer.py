#!/usr/bin/env python3
"""Fill docs/engine-v3-explainer.src.html with numbers from scorecards/ and write
docs/engine-v3-explainer.html (the page published for the owner).

    python3 ios/tools/engine-eval/v3/build_explainer.py
"""
import json
import os

from report import load_md, load_json, SC, HERE

ROOT = os.path.abspath(os.path.join(HERE, "..", "..", "..", ".."))


def lab(name):
    d = load_json(name)
    return {s: {g["id"]: g["value"] for g in gs} for s, gs in d.items()} if d else {}


def main():
    launch = lab("final-launch.json")
    A, B, C = launch["A"], launch["B"], launch["C"]
    realA, realB = load_md("real-engine-A.md"), load_md("real-engine-B.md")

    def count(rows, area=None):
        rs = [r for r in rows.values() if area is None or r["area"] == area]
        return [sum(1 for r in rs if r["result"] == "PASS"), len(rs)]

    L2B = load_md("real-engine-launch2-B.md")
    L2A = load_md("real-engine-launch2-A.md")
    fit_gain = round((C["V-match"] / B["V-match"] - 1) * 100)
    cold_gain = round((C["V-cold-20"] / B["V-cold-20"] - 1) * 100)
    states = [
        dict(id="A", name="main today", big=f"{count(realA)[0]} of {count(realA)[1]}",
             small="accuracy tests passed on the real engine"),
        dict(id="B", name="with the accuracy fixes", big=f"{count(realB)[0]} of {count(realB)[1]}",
             small="accuracy tests passed on the real engine (the fixes now being finished)"),
        dict(id="C", name="with the launch upgrades", big=f"+{fit_gain}% feed fit",
             small="over B in the lab. On the real engine, the one upgrade that can run there today raised cards finished from 65% to 68%. A wrong level corrects in about 5 days"),
    ]
    areas = [dict(name=n, what=w, a=count(realA, k), b=count(realB, k)) for k, n, w in [
        ("placement", "Placement", "where you start"), ("level", "Level", "does it stay right"),
        ("mastery", "Mastery", "what you know"), ("review", "Review", "when to revise"), ("feed", "Feed", "what you see")]]

    def trio(key, digits=2):
        return [dict(k="A", v=round(A[key], 4)), dict(k="B", v=round(B[key], 4)), dict(k="C", v=round(C[key], 4))]

    panels = [
        dict(title="The first 20 cards for a brand-new learner, in the lab", sub="0 = picked at random, 1 = the best 20 possible. Launch conditions: no viewers yet.",
             values=trio("V-cold-20"), max=0.6, target=0.25, targetLabel="bar 0.25", digits=2, better="higher",
             src="Lab, 48 simulated viewer-weeks per version"),
        dict(title="How well a week of feed fits the learner", sub="Same scale: 0 = random, 1 = the best possible.",
             values=trio("V-match"), max=0.6, target=0.35, targetLabel="bar 0.35", digits=2, better="higher",
             src="Lab, days 2 to 6"),
        dict(title="“Something new” cards the learner truly likes", sub="Times the chance rate. 1.0 means no better than a random pick.",
             values=trio("V-explore-lift"), max=2.0, target=1.5, targetLabel="bar 1.5", digits=2, better="higher",
             src="Lab. Real engine: A 1.20, B 1.40"),
        dict(title="How wrong “you will finish this” is", sub="Error of the engine's own prediction. Lower is better.",
             values=trio("V-calibration"), max=0.35, target=0.22, targetLabel="bar 0.22", digits=2, better="lower",
             src="Lab, each viewer's first 100 cards"),
        dict(title="Days until a wrongly placed learner is at the right level", sub="Placed two bands too high. On A one learner in eight came down by day 14; on B none moved in a month.",
             values=[dict(k="A", v=30, label="30+ days"), dict(k="B", v=30, label="30+ days"),
                     dict(k="C", v=5, label="5 days")], max=42, target=None, digits=0, better="lower",
             src="A and B: real engine traces. C: level lab, 200 learners"),
        dict(title="Error when predicting your next answer", sub="Log loss of “will this answer be right?”. Lower is better.",
             values=[dict(k="A", v=0.578), dict(k="B", v=0.571), dict(k="C", v=0.520)], max=0.7, target=None, digits=3, better="lower",
             src="Knowledge-tracing lab, 300 learners x 300 answers"),
    ]
    if L2B and "V-cold-20-nopop" in L2B and "V-cold-20-prior" in L2B:
        def real(key):
            vals = []
            if L2A and key + "-nopop" in L2A:
                vals.append(dict(k="A", v=float(L2A[key + "-nopop"]["value"])))
            vals.append(dict(k="B", v=float(L2B[key + "-nopop"]["value"])))
            vals.append(dict(k="C", v=float(L2B[key + "-prior"]["value"])))
            return vals
        note = "Here C is B plus one upgrade, the starting quality estimates: the only one that can run on the real engine today."
        panels.insert(1, dict(title="The same first-20-cards test on the real engine", sub=note + " The lab's gain does not appear.",
                              values=real("V-cold-20"), max=0.6, target=0.25, targetLabel="bar 0.25", digits=2, better="higher",
                              src="Real engine, launch conditions, 18 simulated viewer-weeks per version"))
        panels.insert(2, dict(title="Cards finished over the week, real engine", sub="Share of cards watched to the end, days 2 to 6. Same C as the panel before: starting estimates only.",
                              values=real("V-completion"), max=1.0, target=None, digits=2, better="higher",
                              src="Real engine, launch conditions. With viewers' statistics available: A 0.70, B 0.72"))

    def f(x, d=2):
        return f"{x:.{d}f}"
    same = [
        dict(name="Different subject areas in any 12 cards", a=f(A["V-div-domains"], 1), b=f(B["V-div-domains"], 1), c=f(C["V-div-domains"], 1), note="Variety holds. The bar is 4."),
        dict(name="Largest share of one creator in a week", a=f"{A['V-div-creator']*100:.0f}%", b=f"{B['V-div-creator']*100:.0f}%", c=f"{C['V-div-creator']*100:.0f}%", note="No creator takes over. The bar is 10%."),
        dict(name="Watch time on content at the right difficulty", a=f"{A['V-i+1-minutes']*100:.0f}%", b=f"{B['V-i+1-minutes']*100:.0f}%", c=f"{C['V-i+1-minutes']*100:.0f}%", note="Already good; unchanged."),
        dict(name="Words picked up per 15 minutes of feed", a=f(A["V-gain-15"], 1), b=f(B["V-gain-15"], 1), c=f(C["V-gain-15"], 1), note="Slightly lower for C in the lab, at the edge of chance; to be watched on the real engine. Two ideas aimed at raising it were tested and dropped."),
        dict(name="Cards until the feed follows today's mood", a=f(A["V-adapt-swipes"], 0), b=f(B["V-adapt-swipes"], 0), c=f(C["V-adapt-swipes"], 0), note="Not solved by any version (the bar is 8). An open problem."),
    ]
    supply = []
    for n, name in [(300, "final-small.json"), (600, "final-items-600.json"), (1000, "final-items-1000.json"),
                    (2000, "final-items-2000.json"), (5000, "final-launch.json")]:
        d = lab(name)
        if d:
            supply.append(dict(items=n, b=round(d["B"]["F-incomprehensible"], 3), c=round(d["C"]["F-incomprehensible"], 3)))
    backlog = [
        dict(name="Write down every decision", notice="Nothing at first. It is what every later, learned improvement is trained on, and it cannot be back-filled.", hours="12–16", need=""),
        dict(name="Starting quality estimate for every item", notice="More cards worth finishing from day two (65% to 68% on the real engine). To improve the very first session too, the opening script must use the estimates as well.", hours="8–10", need="your call on YouTube counts"),
        dict(name="Level check", notice="A few quick questions a day in week one. A wrong level corrects itself in about five days.", hours="10–12", need="your approval"),
        dict(name="Self-checking predictions", notice="The feed settles to your habits sooner, whether you finish everything or skip a lot.", hours="5–6", need=""),
        dict(name="Smarter “something new”", notice="The new things you are shown are more often things you like.", hours="2–3", need=""),
        dict(name="Steadier tests", notice="Nothing in the app. Engineers can tell a real change from luck. Delivered with this study.", hours="1–2", need=""),
        dict(name="Wire three buttons the engine already understands", notice="“Too hard”, subtitles on or off, and replaying a line start to shape the feed.", hours="3–4", need=""),
        dict(name="AI topic tagger", notice="Topics you like are found more reliably. Worth it only if today's tags turn out to be poor: measure 100 items first.", hours="6–8", need="funding"),
        dict(name="Answer predictor", notice="Practice lands at the right difficulty more often. Runs silently first, scoring itself.", hours="12–14", need=""),
        dict(name="“More like what you liked” source", notice="More of what you liked, including across topics.", hours="10–12", need=""),
        dict(name="Small-audience trials for new originals", notice="Nothing until there are learners; then each new original is tried on a few before many.", hours="5–6", need=""),
    ]
    data = dict(states=states, areas=areas, panels=panels, same=same, supply=supply, backlog=backlog, launchHours="41 to 53 hours",
                areasNote="C leaves placement, mastery and review as B has them. The level check is aimed at the three level tests B still fails; "
                          "in the level lab all three pass with it.")
    src = open(os.path.join(ROOT, "docs", "engine-v3-explainer.src.html"), encoding="utf-8").read()
    out = src.replace("/*DATA*/null/*END*/", json.dumps(data, ensure_ascii=False))
    with open(os.path.join(ROOT, "docs", "engine-v3-explainer.html"), "w", encoding="utf-8") as fh:
        fh.write(out)
    print("wrote docs/engine-v3-explainer.html", len(out), "bytes")


if __name__ == "__main__":
    main()
