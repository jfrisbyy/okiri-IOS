**16 of 17 goldens met.**

| Area | ID | Result | Value | Golden | What |
|---|---|---|---|---|---|
| launch | F3-taste-lift | PASS | 1.9698 | report (>= 2) | three seeds: mean lift of true top-3 nodes, days 3+, over catalogue share |
| launch | F3-taste-rising | PASS | 0.6667 | report (>= 1) | three seeds: share of viewer-runs whose top-3 share rose from day 0 to days 3+ |
| launch | F3-dislike-ratio | PASS | 0.2789 | report (<= 0.34) | three seeds: disliked-domain share days 2+ over its catalogue share |
| launch | F3-hidden-interest | PASS | 0.1111 | report (>= 0.5) | three seeds: share of viewer-runs whose hidden interest is shown above its catalogue share |
| launch | F3-incomprehensible | PASS | 0.0152 | report (<= 0.05) | three seeds: worst share of content truly incomprehensible |
| launch | V-cold-20 | PASS | 0.4445 | >= 0.25 | first 20 cards: expected completion, share of the way from random to the oracle |
| launch | V-cold-skip | PASS | 0.1611 | <= 0.35 | first 20 cards: fast skips |
| launch | V-react-8 | PASS | 2.9268 | >= 2 | after a like or save: that domain in the next 8 cards, over its catalogue share |
| launch | V-explore-hit | PASS | 0.7531 | >= 0.5 | exploration cards (days 1+) completed or truly liked |
| launch | V-explore-lift | **FAIL** | 1.1970 | >= 1.5 | exploration cards truly liked, over a random eligible card |
| launch | V-div-domains | PASS | 5.4991 | >= 4 | distinct domains per 12 consecutive content cards, days 1+ |
| launch | V-div-creator | PASS | 0.0462 | <= 0.1 | largest share of one creator in a viewer's week |
| launch | V-div-spacing | PASS | 0.0000 | <= 0 | same creator inside 4 content cards |
| launch | V-gain-15 | PASS | 5.6585 | report | true words learned per 15 minutes of feed time |
| launch | V-i+1-minutes | PASS | 0.8359 | >= 0.75 | share of watch time on cards truly in the comfort or stretch window |
| launch | V-completion | PASS | 0.6994 | report | content cards watched to the end, days 1+ |
| launch | V-explore-cards | PASS | 19.2222 | report | exploration cards per viewer-week (days 1+) |

<details><summary>Distributions and traces</summary>

- `launch/V-beginnerSport-3`: content 130; cold 0.24 skip 0.30; react ×3.0 (6); explore 19 hit 0.79 liked 0.16 base 0.16; domains/12 5.1; top creator 0.046; spacing 0; words/15min 14.74; i+1 minutes 0.94; completion 0.70
- `launch/V-beginnerSport-11`: content 133; cold 0.29 skip 0.25; react ×4.0 (7); explore 20 hit 0.85 liked 0.15 base 0.11; domains/12 4.9; top creator 0.045; spacing 0; words/15min 10.92; i+1 minutes 0.98; completion 0.75
- `launch/V-beginnerSport-29`: content 130; cold 0.25 skip 0.05; react ×3.9 (18); explore 20 hit 0.50 liked 0.15 base 0.14; domains/12 4.6; top creator 0.046; spacing 0; words/15min 13.07; i+1 minutes 0.94; completion 0.69
- `launch/V-a2MusicFood-3`: content 130; cold 0.57 skip 0.05; react ×4.0 (18); explore 18 hit 0.94 liked 0.22 base 0.12; domains/12 5.0; top creator 0.046; spacing 0; words/15min 6.23; i+1 minutes 0.92; completion 0.77
- `launch/V-a2MusicFood-11`: content 132; cold 0.53 skip 0.20; react ×3.3 (12); explore 19 hit 1.00 liked 0.26 base 0.16; domains/12 5.8; top creator 0.045; spacing 0; words/15min 6.96; i+1 minutes 0.84; completion 0.79
- `launch/V-a2MusicFood-29`: content 134; cold 0.56 skip 0.05; react ×2.4 (13); explore 20 hit 0.85 liked 0.15 base 0.18; domains/12 5.6; top creator 0.037; spacing 0; words/15min 5.07; i+1 minutes 0.91; completion 0.77
- `launch/V-b1NewsJunkie-3`: content 138; cold 0.64 skip 0.00; react ×2.5 (19); explore 18 hit 0.72 liked 0.17 base 0.26; domains/12 5.4; top creator 0.036; spacing 0; words/15min 3.52; i+1 minutes 0.65; completion 0.80
- `launch/V-b1NewsJunkie-11`: content 133; cold 0.49 skip 0.10; react ×3.1 (20); explore 20 hit 0.80 liked 0.15 base 0.28; domains/12 5.4; top creator 0.045; spacing 0; words/15min 5.72; i+1 minutes 0.92; completion 0.85
- `launch/V-b1NewsJunkie-29`: content 136; cold 0.73 skip 0.20; react ×3.0 (14); explore 20 hit 0.95 liked 0.25 base 0.31; domains/12 6.4; top creator 0.037; spacing 0; words/15min 5.42; i+1 minutes 0.96; completion 0.81
- `launch/V-b2Eclectic-3`: content 135; cold 0.34 skip 0.10; react ×4.3 (10); explore 20 hit 0.85 liked 0.25 base 0.16; domains/12 5.6; top creator 0.037; spacing 0; words/15min 2.31; i+1 minutes 0.73; completion 0.78
- `launch/V-b2Eclectic-11`: content 141; cold 0.42 skip 0.10; react ×1.4 (14); explore 20 hit 0.65 liked 0.15 base 0.16; domains/12 6.5; top creator 0.043; spacing 0; words/15min 3.87; i+1 minutes 0.83; completion 0.72
- `launch/V-b2Eclectic-29`: content 137; cold 0.38 skip 0.15; react ×2.5 (14); explore 20 hit 0.85 liked 0.05 base 0.15; domains/12 5.7; top creator 0.036; spacing 0; words/15min 1.51; i+1 minutes 0.65; completion 0.77
- `launch/V-pickySingle-3`: content 135; cold 0.43 skip 0.20; react ×2.3 (5); explore 19 hit 0.68 liked 0.00 base 0.03; domains/12 5.5; top creator 0.037; spacing 0; words/15min 6.13; i+1 minutes 0.75; completion 0.58
- `launch/V-pickySingle-11`: content 140; cold 0.52 skip 0.15; react ×2.2 (8); explore 17 hit 0.59 liked 0.18 base 0.03; domains/12 5.5; top creator 0.036; spacing 0; words/15min 5.84; i+1 minutes 0.84; completion 0.64
- `launch/V-pickySingle-29`: content 136; cold 0.19 skip 0.35; react ×1.5 (7); explore 19 hit 0.58 liked 0.00 base 0.02; domains/12 5.7; top creator 0.029; spacing 0; words/15min 3.51; i+1 minutes 0.76; completion 0.57
- `launch/V-impatientSkipper-3`: content 143; cold 0.50 skip 0.25; react ×3.1 (10); explore 19 hit 0.53 liked 0.16 base 0.10; domains/12 5.4; top creator 0.035; spacing 0; words/15min 2.07; i+1 minutes 0.77; completion 0.50
- `launch/V-impatientSkipper-11`: content 141; cold 0.52 skip 0.10; react ×3.0 (16); explore 20 hit 0.70 liked 0.15 base 0.16; domains/12 5.8; top creator 0.035; spacing 0; words/15min 2.41; i+1 minutes 0.87; completion 0.59
- `launch/F3-noise`: top-3 lift over 18 viewer-runs: mean 1.97, sd 2.14, standard error of a six-viewer mean 0.87
- `launch/V-impatientSkipper-29`: content 143; cold 0.40 skip 0.30; react ×3.4 (9); explore 18 hit 0.72 liked 0.17 base 0.15; domains/12 5.2; top creator 0.042; spacing 0; words/15min 2.55; i+1 minutes 0.78; completion 0.51

</details>
