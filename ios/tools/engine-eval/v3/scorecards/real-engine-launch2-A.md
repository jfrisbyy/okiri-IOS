**32 of 32 goldens met.**

| Area | ID | Result | Value | Golden | What |
|---|---|---|---|---|---|
| launch | V-cold-20-nopop | PASS | 0.2868 | report | first 20 cards: expected completion, share of the way from random to the oracle |
| launch | V-cold-skip-nopop | PASS | 0.2278 | report | first 20 cards: fast skips |
| launch | V-react-8-nopop | PASS | 2.6839 | report | after a like or save: that domain in the next 8 cards, over its catalogue share |
| launch | V-explore-hit-nopop | PASS | 0.6298 | report | exploration cards (days 1+) completed or truly liked |
| launch | V-explore-lift-nopop | PASS | 1.4096 | report | exploration cards truly liked, over a random eligible card |
| launch | V-div-domains-nopop | PASS | 5.8988 | report | distinct domains per 12 consecutive content cards, days 1+ |
| launch | V-div-creator-nopop | PASS | 0.0709 | report | largest share of one creator in a viewer's week |
| launch | V-div-spacing-nopop | PASS | 0.0000 | report | same creator inside 4 content cards |
| launch | V-gain-15-nopop | PASS | 5.5497 | report | true words learned per 15 minutes of feed time |
| launch | V-i+1-minutes-nopop | PASS | 0.8207 | report | share of watch time on cards truly in the comfort or stretch window |
| launch | V-completion-nopop | PASS | 0.6362 | report | content cards watched to the end, days 1+ |
| launch | F3-taste-lift-nopop | PASS | 2.2775 | report | three seeds: mean lift of true top-3 nodes, days 3+, over catalogue share |
| launch | F3-taste-rising-nopop | PASS | 0.6667 | report | three seeds: share of viewer-runs whose top-3 share rose from day 0 to days 3+ |
| launch | F3-dislike-ratio-nopop | PASS | 0.4250 | report | three seeds: disliked-domain share days 2+ over its catalogue share |
| launch | F3-hidden-interest-nopop | PASS | 0.3333 | report | three seeds: share of viewer-runs whose hidden interest is shown above its catalogue share |
| launch | F3-incomprehensible-nopop | PASS | 0.0152 | report | three seeds: worst share of content truly incomprehensible |
| launch | V-cold-20-prior | PASS | 0.3169 | report | first 20 cards: expected completion, share of the way from random to the oracle |
| launch | V-cold-skip-prior | PASS | 0.1944 | report | first 20 cards: fast skips |
| launch | V-react-8-prior | PASS | 3.0311 | report | after a like or save: that domain in the next 8 cards, over its catalogue share |
| launch | V-explore-hit-prior | PASS | 0.6730 | report | exploration cards (days 1+) completed or truly liked |
| launch | V-explore-lift-prior | PASS | 1.5005 | report | exploration cards truly liked, over a random eligible card |
| launch | V-div-domains-prior | PASS | 5.9335 | report | distinct domains per 12 consecutive content cards, days 1+ |
| launch | V-div-creator-prior | PASS | 0.0986 | report | largest share of one creator in a viewer's week |
| launch | V-div-spacing-prior | PASS | 0.0000 | report | same creator inside 4 content cards |
| launch | V-gain-15-prior | PASS | 5.3914 | report | true words learned per 15 minutes of feed time |
| launch | V-i+1-minutes-prior | PASS | 0.8331 | report | share of watch time on cards truly in the comfort or stretch window |
| launch | V-completion-prior | PASS | 0.6710 | report | content cards watched to the end, days 1+ |
| launch | F3-taste-lift-prior | PASS | 2.5925 | report | three seeds: mean lift of true top-3 nodes, days 3+, over catalogue share |
| launch | F3-taste-rising-prior | PASS | 0.7222 | report | three seeds: share of viewer-runs whose top-3 share rose from day 0 to days 3+ |
| launch | F3-dislike-ratio-prior | PASS | 0.4948 | report | three seeds: disliked-domain share days 2+ over its catalogue share |
| launch | F3-hidden-interest-prior | PASS | 0.5000 | report | three seeds: share of viewer-runs whose hidden interest is shown above its catalogue share |
| launch | F3-incomprehensible-prior | PASS | 0.0147 | report | three seeds: worst share of content truly incomprehensible |

<details><summary>Distributions and traces</summary>

- `launch/V-beginnerSport-3-nopop`: content 135; cold 0.28 skip 0.30; react ×4.8 (18); explore 20 hit 0.45 liked 0.05 base 0.16; domains/12 5.1; top creator 0.059; spacing 0; words/15min 10.06; i+1 minutes 0.98; completion 0.62
- `launch/V-beginnerSport-11-nopop`: content 130; cold 0.21 skip 0.15; react ×2.4 (12); explore 20 hit 0.80 liked 0.25 base 0.11; domains/12 6.0; top creator 0.054; spacing 0; words/15min 13.97; i+1 minutes 1.00; completion 0.69
- `launch/V-beginnerSport-29-nopop`: content 133; cold 0.19 skip 0.20; react ×2.4 (15); explore 19 hit 0.63 liked 0.16 base 0.14; domains/12 5.8; top creator 0.060; spacing 0; words/15min 14.70; i+1 minutes 0.99; completion 0.66
- `launch/V-a2MusicFood-3-nopop`: content 135; cold 0.41 skip 0.05; react ×2.5 (18); explore 20 hit 0.75 liked 0.05 base 0.12; domains/12 6.3; top creator 0.044; spacing 0; words/15min 7.18; i+1 minutes 0.84; completion 0.75
- `launch/V-a2MusicFood-11-nopop`: content 133; cold 0.45 skip 0.15; react ×2.7 (12); explore 19 hit 0.84 liked 0.42 base 0.16; domains/12 5.4; top creator 0.045; spacing 0; words/15min 6.23; i+1 minutes 0.91; completion 0.85
- `launch/V-a2MusicFood-29-nopop`: content 130; cold 0.44 skip 0.20; react ×1.9 (17); explore 19 hit 0.79 liked 0.16 base 0.18; domains/12 6.0; top creator 0.031; spacing 0; words/15min 6.12; i+1 minutes 0.91; completion 0.71
- `launch/V-b1NewsJunkie-3-nopop`: content 136; cold 0.25 skip 0.25; react ×2.2 (16); explore 20 hit 0.55 liked 0.15 base 0.26; domains/12 6.1; top creator 0.037; spacing 0; words/15min 3.68; i+1 minutes 0.75; completion 0.73
- `launch/V-b1NewsJunkie-11-nopop`: content 132; cold 0.30 skip 0.15; react ×1.6 (12); explore 20 hit 0.75 liked 0.35 base 0.28; domains/12 6.5; top creator 0.038; spacing 0; words/15min 3.51; i+1 minutes 0.89; completion 0.71
- `launch/V-b1NewsJunkie-29-nopop`: content 134; cold 0.35 skip 0.10; react ×2.4 (15); explore 20 hit 0.75 liked 0.25 base 0.31; domains/12 5.7; top creator 0.037; spacing 0; words/15min 3.85; i+1 minutes 0.95; completion 0.74
- `launch/V-b2Eclectic-3-nopop`: content 136; cold 0.19 skip 0.30; react ×2.1 (15); explore 20 hit 0.80 liked 0.15 base 0.16; domains/12 6.4; top creator 0.037; spacing 0; words/15min 1.26; i+1 minutes 0.63; completion 0.71
- `launch/V-b2Eclectic-11-nopop`: content 138; cold 0.27 skip 0.20; react ×2.2 (18); explore 18 hit 0.50 liked 0.06 base 0.16; domains/12 6.4; top creator 0.022; spacing 0; words/15min 2.83; i+1 minutes 0.72; completion 0.63
- `launch/V-b2Eclectic-29-nopop`: content 136; cold 0.15 skip 0.00; react ×4.3 (21); explore 19 hit 0.84 liked 0.21 base 0.15; domains/12 5.3; top creator 0.066; spacing 0; words/15min 3.05; i+1 minutes 0.78; completion 0.76
- `launch/V-pickySingle-3-nopop`: content 138; cold 0.29 skip 0.30; react ×2.9 (6); explore 18 hit 0.56 liked 0.06 base 0.03; domains/12 5.9; top creator 0.036; spacing 0; words/15min 3.78; i+1 minutes 0.75; completion 0.53
- `launch/V-pickySingle-11-nopop`: content 132; cold 0.36 skip 0.30; react ×4.0 (3); explore 16 hit 0.50 liked 0.12 base 0.03; domains/12 5.9; top creator 0.045; spacing 0; words/15min 9.27; i+1 minutes 0.70; completion 0.52
- `launch/V-pickySingle-29-nopop`: content 135; cold 0.25 skip 0.25; react ×3.4 (12); explore 20 hit 0.30 liked 0.00 base 0.02; domains/12 6.4; top creator 0.037; spacing 0; words/15min 3.75; i+1 minutes 0.85; completion 0.55
- `launch/V-impatientSkipper-3-nopop`: content 141; cold 0.29 skip 0.40; react ×1.5 (7); explore 19 hit 0.53 liked 0.26 base 0.10; domains/12 5.7; top creator 0.071; spacing 0; words/15min 0.88; i+1 minutes 0.77; completion 0.42
- `launch/V-impatientSkipper-11-nopop`: content 139; cold 0.27 skip 0.40; react ×2.7 (7); explore 20 hit 0.50 liked 0.25 base 0.16; domains/12 5.0; top creator 0.036; spacing 0; words/15min 3.49; i+1 minutes 0.58; completion 0.41
- `launch/V-impatientSkipper-29-nopop`: content 144; cold 0.22 skip 0.40; react ×2.5 (10); explore 18 hit 0.50 liked 0.39 base 0.15; domains/12 6.4; top creator 0.035; spacing 0; words/15min 2.27; i+1 minutes 0.76; completion 0.47
- `launch/V-beginnerSport-3-prior`: content 129; cold 0.25 skip 0.25; react ×3.1 (10); explore 19 hit 0.74 liked 0.37 base 0.16; domains/12 4.7; top creator 0.078; spacing 0; words/15min 9.46; i+1 minutes 0.98; completion 0.76
- `launch/V-beginnerSport-11-prior`: content 133; cold 0.32 skip 0.30; react ×2.8 (9); explore 20 hit 0.60 liked 0.15 base 0.11; domains/12 6.5; top creator 0.045; spacing 0; words/15min 13.31; i+1 minutes 0.96; completion 0.65
- `launch/V-beginnerSport-29-prior`: content 127; cold 0.24 skip 0.20; react ×3.5 (17); explore 20 hit 0.80 liked 0.20 base 0.14; domains/12 5.3; top creator 0.047; spacing 0; words/15min 13.86; i+1 minutes 0.99; completion 0.76
- `launch/V-a2MusicFood-3-prior`: content 132; cold 0.46 skip 0.05; react ×2.9 (13); explore 19 hit 0.79 liked 0.32 base 0.12; domains/12 6.4; top creator 0.045; spacing 0; words/15min 6.54; i+1 minutes 0.91; completion 0.77
- `launch/V-a2MusicFood-11-prior`: content 133; cold 0.47 skip 0.15; react ×2.7 (12); explore 20 hit 0.75 liked 0.20 base 0.16; domains/12 6.9; top creator 0.053; spacing 0; words/15min 5.95; i+1 minutes 0.81; completion 0.73
- `launch/V-a2MusicFood-29-prior`: content 131; cold 0.38 skip 0.15; react ×2.1 (11); explore 19 hit 0.79 liked 0.21 base 0.18; domains/12 5.6; top creator 0.061; spacing 0; words/15min 4.72; i+1 minutes 0.88; completion 0.72
- `launch/V-b1NewsJunkie-3-prior`: content 136; cold 0.27 skip 0.15; react ×3.0 (13); explore 17 hit 0.71 liked 0.35 base 0.26; domains/12 5.6; top creator 0.059; spacing 0; words/15min 5.34; i+1 minutes 0.75; completion 0.73
- `launch/V-b1NewsJunkie-11-prior`: content 136; cold 0.43 skip 0.05; react ×2.0 (14); explore 20 hit 0.65 liked 0.25 base 0.28; domains/12 6.8; top creator 0.044; spacing 0; words/15min 3.06; i+1 minutes 0.95; completion 0.71
- `launch/V-b1NewsJunkie-29-prior`: content 139; cold 0.39 skip 0.15; react ×2.6 (13); explore 20 hit 0.75 liked 0.25 base 0.31; domains/12 5.5; top creator 0.029; spacing 0; words/15min 4.91; i+1 minutes 0.95; completion 0.76
- `launch/V-b2Eclectic-3-prior`: content 132; cold 0.25 skip 0.15; react ×2.2 (15); explore 20 hit 0.80 liked 0.20 base 0.16; domains/12 6.6; top creator 0.030; spacing 0; words/15min 2.59; i+1 minutes 0.73; completion 0.73
- `launch/V-b2Eclectic-11-prior`: content 140; cold 0.29 skip 0.10; react ×4.6 (12); explore 20 hit 0.75 liked 0.20 base 0.16; domains/12 5.9; top creator 0.043; spacing 0; words/15min 2.07; i+1 minutes 0.74; completion 0.72
- `launch/V-b2Eclectic-29-prior`: content 139; cold 0.23 skip 0.00; react ×2.9 (16); explore 20 hit 0.95 liked 0.10 base 0.15; domains/12 5.7; top creator 0.065; spacing 0; words/15min 2.50; i+1 minutes 0.65; completion 0.71
- `launch/V-pickySingle-3-prior`: content 136; cold 0.30 skip 0.35; react ×3.2 (7); explore 20 hit 0.35 liked 0.05 base 0.03; domains/12 5.9; top creator 0.037; spacing 0; words/15min 4.78; i+1 minutes 0.81; completion 0.49
- `launch/V-pickySingle-11-prior`: content 137; cold 0.37 skip 0.15; react ×1.9 (7); explore 17 hit 0.65 liked 0.06 base 0.03; domains/12 6.2; top creator 0.044; spacing 0; words/15min 6.98; i+1 minutes 0.84; completion 0.57
- `launch/V-pickySingle-29-prior`: content 133; cold 0.17 skip 0.35; react ×6.3 (8); explore 19 hit 0.47 liked 0.11 base 0.02; domains/12 5.9; top creator 0.045; spacing 0; words/15min 3.80; i+1 minutes 0.77; completion 0.52
- `launch/V-impatientSkipper-3-prior`: content 142; cold 0.35 skip 0.30; react ×3.2 (12); explore 18 hit 0.44 liked 0.00 base 0.10; domains/12 6.0; top creator 0.077; spacing 0; words/15min 1.82; i+1 minutes 0.72; completion 0.61
- `launch/V-impatientSkipper-11-prior`: content 142; cold 0.35 skip 0.20; react ×2.1 (14); explore 20 hit 0.60 liked 0.25 base 0.16; domains/12 5.6; top creator 0.042; spacing 0; words/15min 3.64; i+1 minutes 0.81; completion 0.56
- `launch/V-impatientSkipper-29-prior`: content 142; cold 0.20 skip 0.45; react ×3.5 (11); explore 19 hit 0.53 liked 0.21 base 0.15; domains/12 5.7; top creator 0.099; spacing 0; words/15min 1.72; i+1 minutes 0.76; completion 0.57

</details>
