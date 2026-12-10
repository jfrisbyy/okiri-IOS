**45 of 50 goldens met.**

| Area | ID | Result | Value | Golden | What |
|---|---|---|---|---|---|
| review | R-same-session | PASS | 1.0001 | <= 1.25 | stability growth from a second correct answer 60 s after the first |
| review | R-recall-overall | PASS | 0.9363 | in [0.83, 0.97] | observed recall at the reviews the scheduler sets (target 0.9) |
| review | R-recall-early | PASS | 0.9237 | in [0.83, 0.97] | observed recall at reviews 2-3 |
| review | R-recall-late | PASS | 0.9366 | in [0.83, 0.97] | observed recall at reviews 5+ (runaway intervals show here) |
| review | R-ece | PASS | 0.0363 | <= 0.08 | calibration error of the engine's predicted recall |
| review | R-monotone | PASS | 0.0000 | <= 0 | share of reviews where a success shrinks stability or a miss is not sooner |
| placement | P-false-beginner | PASS | 0.0167 | <= 0.05 | false beginner (knows vocabulary, not grammar) read as a true beginner |
| placement | P-beginner-exact | PASS | 0.9833 | >= 0.95 | true beginner who takes the test reads A1 |
| placement | P-beginner-display-gap | PASS | 0.0000 | <= 0 | displayed (certified) level two+ bands from the ranking level after placement |
| placement | P-A1-exact | PASS | 0.9333 | >= 0.7 | A1 learner placed at A1 |
| placement | P-A1-within1 | PASS | 1.0000 | >= 0.97 | A1 learner placed within one band |
| placement | P-A1-far | PASS | 0.0000 | <= 0.01 | A1 learner placed two or more bands off |
| placement | P-A1-display-gap | PASS | 0.0000 | <= 0 | displayed (certified) level two+ bands from the ranking level after placement |
| placement | P-A2-exact | PASS | 0.7167 | >= 0.7 | A2 learner placed at A2 |
| placement | P-A2-within1 | PASS | 1.0000 | >= 0.97 | A2 learner placed within one band |
| placement | P-A2-far | PASS | 0.0000 | <= 0.01 | A2 learner placed two or more bands off |
| placement | P-A2-display-gap | PASS | 0.0000 | <= 0 | displayed (certified) level two+ bands from the ranking level after placement |
| placement | P-B1-exact | PASS | 0.9667 | >= 0.7 | B1 learner placed at B1 |
| placement | P-B1-within1 | PASS | 1.0000 | >= 0.97 | B1 learner placed within one band |
| placement | P-B1-far | PASS | 0.0000 | <= 0.01 | B1 learner placed two or more bands off |
| placement | P-B1-display-gap | PASS | 0.0000 | <= 0 | displayed (certified) level two+ bands from the ranking level after placement |
| placement | P-B2-atLeastB1 | PASS | 0.9833 | >= 0.95 | B2 learner (above the authored map) reads B1 or higher |
| placement | P-B2-display-gap | PASS | 0.0000 | <= 0 | displayed (certified) level two+ bands from the ranking level after placement |
| mastery | M-false-cert-0.0 | PASS | 0.0000 | <= 0.02 | concept proven within 21 days at true ability 0.0 |
| mastery | M-false-cert-0.3 | PASS | 0.0000 | <= 0.02 | concept proven within 21 days at true ability 0.3 |
| mastery | M-false-cert-0.5 | PASS | 0.0167 | <= 0.02 | concept proven within 21 days at true ability 0.5 |
| mastery | M-false-cert-0.65 | PASS | 0.0767 | <= 0.2 | concept proven within 21 days at true ability 0.65 |
| mastery | M-proven-0.8 | PASS | 0.5467 | report | concept proven within 21 days at true ability 0.8 |
| mastery | M-time-to-proof-0.95 | PASS | 0.9367 | >= 0.9 | concept proven within 7 days at true ability 0.95 |
| mastery | M-loop-precision | PASS | 1.0000 | >= 0.9 | share of engine-mastered (non-provisional) concepts truly held at day 30 (A2 learner, 2 lessons/day) |
| mastery | M-loop-recall | PASS | 0.9519 | >= 0.5 | share of practised concepts truly held (truth ≥ 0.85) that the engine credits |
| mastery | M-forgotten-demotes | PASS | 1.0000 | >= 0.9 | a mastered concept answered at truth 0.3 leaves .mastered within 10 days |
| level | L-over-down-by14 | **FAIL** | 0.1250 | >= 0.8 | true A1 placed B1 reads ≤ A2 by day 14 |
| level | L-rule-over-down-60 | PASS | 1.0000 | >= 0.8 | true A1 read as B1 reads ≤ A2 within 60 cold answers at the level read |
| level | L-rule-under-up-160 | PASS | 0.9750 | >= 0.8 | true B1 read as A1 reads B1 within 160 cold answers, one in four a band above |
| level | L-rule-steady-600 | PASS | 1.0000 | >= 0.9 | true A2 still reads A2 after 600 cold answers, one in four a band above |
| level | L-rule-no-inflation | PASS | 1.0000 | >= 1 | true A2 on A2 items only never reads above A2 in 600 answers |
| level | L-under-A2-by7 | **FAIL** | 0.0000 | >= 0.8 | true B1 who declared beginner reads ≥ A2 by day 7 |
| level | L-under-B1-by21 | **FAIL** | 0.0000 | >= 0.8 | true B1 who declared beginner reads B1 by day 21 |
| level | L-steady-changes | PASS | 0.0000 | <= 2 | most band changes in 30 days for a correctly placed A2 learner |
| level | L-steady-end | PASS | 1.0000 | >= 1 | ends within one band of A2 |
| feed | F-taste-lift | PASS | 2.7223 | >= 2 | mean lift of true top-3 nodes, days 3+, over catalogue share |
| feed | F-taste-rising | **FAIL** | 0.8333 | >= 1 | share of viewers whose top-3 share rose from day 0 to days 3+ |
| feed | F-dislike-ratio | PASS | 0.1978 | <= 0.34 | disliked-domain share days 2+ over its catalogue share |
| feed | F-dislike-abs | PASS | 0.0233 | <= 0.03 | worst disliked-domain share of content days 2+ |
| feed | F-not-interested-node | PASS | 0.0250 | <= 0.05 | worst share of later content from a node the viewer marked not interested |
| feed | F-not-interested-creator | PASS | 0.0000 | <= 0 | same-creator cards later in the session after not interested |
| feed | F-repeats | PASS | 0.0000 | <= 0 | content items shown twice in the week (not liked or saved) |
| feed | F-incomprehensible | PASS | 0.0073 | <= 0.05 | worst share of content truly incomprehensible to the viewer |
| feed | F-hidden-interest | **FAIL** | 0.3333 | >= 0.5 | share of viewers whose hidden interest is shown above its catalogue share, days 3+ |

<details><summary>Distributions and traces</summary>

- `review/R-calibration`: rep2: n=400 recall=0.92 medInterval=2.6d; rep3: n=400 recall=0.93 medInterval=4.5d; rep4: n=400 recall=0.96 medInterval=8.3d; rep5: n=400 recall=0.95 medInterval=15.7d; rep6: n=400 recall=0.96 medInterval=31.0d; rep7: n=400 recall=0.93 medInterval=63.3d; rep8: n=400 recall=0.94 medInterval=133.6d; rep9: n=135 recall=0.94 medInterval=12.1d; rep10: n=135 recall=0.94 medInterval=25.5d
- `review/R-load`: reviews per item over a year: 8.6
- `placement/P-false-beginner`: learnerLevel: A1=30 A2=18 B1=12 B2=0 C1=0 C2=0
- `placement/P-beginner`: learnerLevel: A1=59 A2=1 B1=0 B2=0 C1=0 C2=0 | estimated: A1=59 A2=1 B1=0 B2=0 C1=0 C2=0 | certified: A1=59 A2=1 B1=0 B2=0 C1=0 C2=0 | items asked mean 8.0
- `placement/P-A1`: learnerLevel: A1=56 A2=4 B1=0 B2=0 C1=0 C2=0 | estimated: A1=56 A2=4 B1=0 B2=0 C1=0 C2=0 | certified: A1=56 A2=4 B1=0 B2=0 C1=0 C2=0 | items asked mean 11.1
- `placement/P-A2`: learnerLevel: A1=2 A2=43 B1=15 B2=0 C1=0 C2=0 | estimated: A1=2 A2=43 B1=15 B2=0 C1=0 C2=0 | certified: A1=2 A2=43 B1=15 B2=0 C1=0 C2=0 | items asked mean 11.0
- `placement/P-B1`: learnerLevel: A1=0 A2=2 B1=58 B2=0 C1=0 C2=0 | estimated: A1=0 A2=2 B1=58 B2=0 C1=0 C2=0 | certified: A1=0 A2=2 B1=58 B2=0 C1=0 C2=0 | items asked mean 7.5
- `placement/P-B2`: learnerLevel: A1=0 A2=1 B1=59 B2=0 C1=0 C2=0 | estimated: A1=0 A2=1 B1=59 B2=0 C1=0 C2=0 | certified: A1=0 A2=1 B1=59 B2=0 C1=0 C2=0 | items asked mean 6.7
- `mastery/M-ability-0.0`: proven by day 21: 0.0; by day 7: 0.0; median proof day nan; mastered at end 0.0
- `mastery/M-ability-0.3`: proven by day 21: 0.0; by day 7: 0.0; median proof day nan; mastered at end 0.0
- `mastery/M-ability-0.5`: proven by day 21: 0.016666666666666666; by day 7: 0.016666666666666666; median proof day 1.0; mastered at end 0.01
- `mastery/M-ability-0.65`: proven by day 21: 0.07666666666666666; by day 7: 0.06; median proof day 1.0; mastered at end 0.07
- `mastery/M-ability-0.8`: proven by day 21: 0.5466666666666666; by day 7: 0.3333333333333333; median proof day 3.0; mastered at end 0.27666666666666667
- `mastery/M-ability-0.95`: proven by day 21: 1.0; by day 7: 0.9366666666666666; median proof day 1.0; mastered at end 0.8466666666666667
- `mastery/M-loop`: precision per seed ["1.00", "1.00", "1.00", "1.00", "1.00", "1.00"]; recall ["0.97", "1.00", "0.93", "0.94", "0.94", "0.93"]; level/certified at day 30 ["A2/A2", "A2/A2", "A2/A2", "A2/A2", "A2/A2", "A2/A2"]
- `mastery/M-forgotten`: mastered after 10 strong days: 90/100
- `level/L-over-1`: level: B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 | certified: B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1
- `level/L-over-2`: level: B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 | certified: B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1
- `level/L-over-3`: level: B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 | certified: B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1
- `level/L-over-4`: level: B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 | certified: B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1
- `level/L-over-5`: level: B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 | certified: B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1
- `level/L-over-6`: level: B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 | certified: B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1
- `level/L-over-7`: level: B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 | certified: B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1
- `level/L-over-8`: level: A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 | certified: A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2
- `level/L-under-1`: level: A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 | certified: A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1
- `level/L-under-2`: level: A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 | certified: A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1
- `level/L-under-3`: level: A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 | certified: A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1
- `level/L-under-4`: level: A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 | certified: A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1
- `level/L-under-5`: level: A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 | certified: A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1
- `level/L-under-6`: level: A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 | certified: A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1
- `level/L-under-7`: level: A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 | certified: A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1
- `level/L-under-8`: level: A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 | certified: A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1
- `level/L-steady-1`: level: B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1
- `level/L-steady-2`: level: A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2
- `level/L-steady-3`: level: A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1
- `level/L-steady-4`: level: A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2
- `level/L-steady-5`: level: B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1 B1
- `level/L-steady-6`: level: A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2
- `level/L-steady-7`: level: A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2 A2
- `level/L-steady-8`: level: A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1 A1
- `feed/F-beginnerSport`: content 134; top3 day0 0.00 → days3+ 0.12 (lift ×3.3); disliked days2+ 0.022 vs catalogue 0.215; NI taps 1 node-leak 0.000 creator-same-session 0; repeats 0; incomprehensible 0.000; hidden lift ×0.0
- `feed/F-a2MusicFood`: content 130; top3 day0 0.05 → days3+ 0.00 (lift ×0.0); disliked days2+ 0.023 vs catalogue 0.079; NI taps 2 node-leak 0.000 creator-same-session 0; repeats 0; incomprehensible 0.000; hidden lift ×0.0
- `feed/F-b1NewsJunkie`: content 137; top3 day0 0.00 → days3+ 0.32 (lift ×5.4); disliked days2+ 0.011 vs catalogue 0.057; NI taps 0 node-leak nan creator-same-session 0; repeats 0; incomprehensible 0.007; hidden lift ×0.0
- `feed/F-b2Eclectic`: content 131; top3 day0 0.00 → days3+ 0.15 (lift ×5.0); disliked days2+ nan vs catalogue nan; NI taps 0 node-leak nan creator-same-session 0; repeats 0; incomprehensible 0.000; hidden lift ×12.9
- `feed/F-pickySingle`: content 135; top3 day0 0.00 → days3+ 0.01 (lift ×0.8); disliked days2+ nan vs catalogue nan; NI taps 2 node-leak 0.025 creator-same-session 0; repeats 0; incomprehensible 0.000; hidden lift ×3.9
- `feed/F-impatientSkipper`: content 144; top3 day0 0.00 → days3+ 0.07 (lift ×1.7); disliked days2+ nan vs catalogue nan; NI taps 0 node-leak nan creator-same-session 0; repeats 0; incomprehensible 0.000; hidden lift ×0.7
- `feed/F-ni`: viewers who tapped not-interested: 3, taps 5

</details>
