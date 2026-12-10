**16 of 17 goldens met.**

| Area | ID | Result | Value | Golden | What |
|---|---|---|---|---|---|
| launch | V-cold-20 | PASS | 0.4584 | >= 0.25 | first 20 cards: expected completion, share of the way from random to the oracle |
| launch | V-cold-skip | PASS | 0.1944 | <= 0.35 | first 20 cards: fast skips |
| launch | V-react-8 | PASS | 2.5772 | >= 2 | after a like or save: that domain in the next 8 cards, over its catalogue share |
| launch | V-explore-hit | PASS | 0.7771 | >= 0.5 | exploration cards (days 1+) completed or truly liked |
| launch | V-explore-lift | **FAIL** | 1.3990 | >= 1.5 | exploration cards truly liked, over a random eligible card |
| launch | V-div-domains | PASS | 5.6539 | >= 4 | distinct domains per 12 consecutive content cards, days 1+ |
| launch | V-div-creator | PASS | 0.0993 | <= 0.1 | largest share of one creator in a viewer's week |
| launch | V-div-spacing | PASS | 0.0000 | <= 0 | same creator inside 4 content cards |
| launch | V-gain-15 | PASS | 5.8565 | report | true words learned per 15 minutes of feed time |
| launch | V-i+1-minutes | PASS | 0.8398 | >= 0.75 | share of watch time on cards truly in the comfort or stretch window |
| launch | V-completion | PASS | 0.7172 | report | content cards watched to the end, days 1+ |
| launch | V-explore-cards | PASS | 18.8889 | report | exploration cards per viewer-week (days 1+) |
| launch | F3-taste-lift | PASS | 2.1195 | report (>= 2) | three seeds: mean lift of true top-3 nodes, days 3+, over catalogue share |
| launch | F3-taste-rising | PASS | 0.6111 | report (>= 1) | three seeds: share of viewer-runs whose top-3 share rose from day 0 to days 3+ |
| launch | F3-dislike-ratio | PASS | 0.2387 | report (<= 0.34) | three seeds: disliked-domain share days 2+ over its catalogue share |
| launch | F3-hidden-interest | PASS | 0.2222 | report (>= 0.5) | three seeds: share of viewer-runs whose hidden interest is shown above its catalogue share |
| launch | F3-incomprehensible | PASS | 0.0076 | report (<= 0.05) | three seeds: worst share of content truly incomprehensible |

<details><summary>Distributions and traces</summary>

- `launch/V-beginnerSport-3`: content 134; cold 0.32 skip 0.30; react ×3.9 (14); explore 20 hit 0.70 liked 0.30 base 0.16; domains/12 4.7; top creator 0.060; spacing 0; words/15min 11.82; i+1 minutes 0.97; completion 0.71
- `launch/V-beginnerSport-11`: content 131; cold 0.26 skip 0.25; react ×1.8 (5); explore 19 hit 0.84 liked 0.00 base 0.11; domains/12 5.3; top creator 0.031; spacing 0; words/15min 12.49; i+1 minutes 0.98; completion 0.72
- `launch/V-beginnerSport-29`: content 130; cold 0.25 skip 0.15; react ×3.0 (13); explore 20 hit 0.65 liked 0.20 base 0.14; domains/12 6.1; top creator 0.062; spacing 0; words/15min 11.75; i+1 minutes 0.97; completion 0.67
- `launch/V-a2MusicFood-3`: content 130; cold 0.60 skip 0.10; react ×3.1 (18); explore 19 hit 0.74 liked 0.37 base 0.12; domains/12 5.5; top creator 0.031; spacing 0; words/15min 7.45; i+1 minutes 0.85; completion 0.74
- `launch/V-a2MusicFood-11`: content 132; cold 0.59 skip 0.05; react ×2.3 (13); explore 19 hit 0.89 liked 0.11 base 0.16; domains/12 5.1; top creator 0.045; spacing 0; words/15min 7.32; i+1 minutes 0.85; completion 0.74
- `launch/V-a2MusicFood-29`: content 134; cold 0.50 skip 0.20; react ×4.3 (9); explore 20 hit 0.75 liked 0.35 base 0.18; domains/12 5.9; top creator 0.022; spacing 0; words/15min 4.71; i+1 minutes 0.89; completion 0.75
- `launch/V-b1NewsJunkie-3`: content 137; cold 0.62 skip 0.05; react ×2.4 (22); explore 20 hit 0.95 liked 0.15 base 0.26; domains/12 5.1; top creator 0.044; spacing 0; words/15min 2.00; i+1 minutes 0.83; completion 0.88
- `launch/V-b1NewsJunkie-11`: content 133; cold 0.50 skip 0.25; react ×2.6 (15); explore 19 hit 0.84 liked 0.32 base 0.28; domains/12 5.1; top creator 0.053; spacing 0; words/15min 3.66; i+1 minutes 0.86; completion 0.84
- `launch/V-b1NewsJunkie-29`: content 137; cold 0.67 skip 0.05; react ×1.3 (18); explore 20 hit 0.95 liked 0.25 base 0.31; domains/12 5.8; top creator 0.044; spacing 0; words/15min 4.27; i+1 minutes 0.82; completion 0.87
- `launch/V-b2Eclectic-3`: content 131; cold 0.29 skip 0.20; react ×3.6 (14); explore 20 hit 0.95 liked 0.20 base 0.16; domains/12 5.8; top creator 0.038; spacing 0; words/15min 3.79; i+1 minutes 0.75; completion 0.76
- `launch/V-b2Eclectic-11`: content 137; cold 0.40 skip 0.20; react ×2.5 (19); explore 20 hit 0.65 liked 0.10 base 0.16; domains/12 5.9; top creator 0.044; spacing 0; words/15min 2.91; i+1 minutes 0.73; completion 0.75
- `launch/V-b2Eclectic-29`: content 137; cold 0.46 skip 0.10; react ×2.1 (17); explore 20 hit 0.80 liked 0.10 base 0.15; domains/12 5.7; top creator 0.036; spacing 0; words/15min 2.05; i+1 minutes 0.78; completion 0.72
- `launch/V-pickySingle-3`: content 135; cold 0.40 skip 0.25; react ×1.3 (6); explore 18 hit 0.50 liked 0.06 base 0.03; domains/12 6.5; top creator 0.037; spacing 0; words/15min 4.49; i+1 minutes 0.69; completion 0.54
- `launch/V-pickySingle-11`: content 138; cold 0.62 skip 0.15; react ×3.6 (13); explore 14 hit 0.64 liked 0.00 base 0.03; domains/12 5.2; top creator 0.043; spacing 0; words/15min 8.30; i+1 minutes 0.86; completion 0.66
- `launch/V-pickySingle-29`: content 135; cold 0.31 skip 0.30; react ×2.4 (7); explore 20 hit 0.95 liked 0.10 base 0.02; domains/12 6.5; top creator 0.037; spacing 0; words/15min 7.97; i+1 minutes 0.81; completion 0.64
- `launch/V-impatientSkipper-3`: content 144; cold 0.58 skip 0.20; react ×2.4 (9); explore 15 hit 0.87 liked 0.27 base 0.10; domains/12 5.8; top creator 0.035; spacing 0; words/15min 3.84; i+1 minutes 0.84; completion 0.64
- `launch/V-impatientSkipper-11`: content 141; cold 0.47 skip 0.30; react ×2.1 (19); explore 20 hit 0.90 liked 0.30 base 0.16; domains/12 5.3; top creator 0.099; spacing 0; words/15min 2.99; i+1 minutes 0.87; completion 0.69
- `launch/V-impatientSkipper-29`: content 143; cold 0.41 skip 0.40; react ×1.7 (14); explore 17 hit 0.41 liked 0.12 base 0.15; domains/12 6.5; top creator 0.042; spacing 0; words/15min 3.60; i+1 minutes 0.75; completion 0.58
- `launch/F3-noise`: top-3 lift over 18 viewer-runs: mean 2.12, sd 1.93, standard error of a six-viewer mean 0.79

</details>
