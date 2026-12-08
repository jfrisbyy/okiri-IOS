### WER % (95% bootstrap interval)

| Language (test set) | n | MMS-1b-all | Omni CTC 300M v2 | Omni CTC 1B v2 | 1B − MMS (paired 95% CI) |
|---|---|---|---|---|---|
| Lingala (FLEURS) | 40 | 11.6 (9.1–14.3) | 20.6 (17.3–24.0) | 15.9 (12.8–19.3) | +4.3 (+1.8, +7.0) |
| Swahili (FLEURS) | 40 | 13.9 (10.0–18.4) | 19.2 (15.6–22.8) | 12.7 (9.1–16.8) | -1.2 (-3.0, +0.6) |
| Hausa (FLEURS) | 40 | 24.7 (20.4–29.8) | 30.8 (26.4–35.7) | 24.2 (19.0–30.9) | -0.5 (-2.9, +2.4) |
| Zulu (FLEURS) | 40 | 33.3 (28.3–38.2) | 38.0 (32.8–43.2) | 28.4 (24.1–32.7) | -4.8 (-8.9, -1.4) |
| Yoruba (FLEURS) | 40 | 53.8 (47.3–61.4) | 56.2 (50.7–62.4) | 48.6 (43.1–54.7) | -5.2 (-11.7, -0.2) |
| French (FLEURS) | 40 | 10.8 (8.2–13.5) | 19.1 (16.0–22.2) | 10.1 (7.5–12.8) | -0.7 (-2.9, +1.4) |
| Somali (FLEURS) | 40 | 42.4 (37.7–46.7) | 46.7 (42.1–50.7) | 36.3 (31.7–40.7) | -6.1 (-8.8, -3.4) |
| Kabuverdianu (FLEURS) | 40 | 16.6 (14.2–19.2) | 23.7 (20.6–26.7) | 16.7 (14.0–19.5) | +0.1 (-1.9, +2.0) |
| Cebuano (FLEURS) | 40 | 13.2 (10.0–16.5) | 19.9 (17.3–22.5) | 14.6 (12.1–17.3) | +1.4 (-0.7, +3.7) |
| Filipino (FLEURS) | 40 | 12.4 (9.6–15.3) | 18.8 (15.4–22.2) | 11.4 (8.6–14.4) | -1.0 (-2.4, +0.5) |
| Catalan (FLEURS) | 40 | 9.6 (7.6–11.7) | 18.7 (15.4–22.1) | 10.1 (8.3–11.9) | +0.5 (-1.0, +2.1) |
| Nigerian Pidgin (NP-ASR 1.0, read) | 40 | 52.3 (47.3–57.2) | 56.8 (50.4–62.9) | 39.3 (33.9–44.6) | -13.0 (-17.9, -8.1) |
| Nigerian Pidgin (WAXAL TTS, read) | 40 | 49.9 (43.1–57.3) | 49.9 (41.4–59.1) | 38.1 (30.2–47.7) | -11.8 (-15.8, -7.7) |
| Twi (WAXAL TTS, read) | 40 | 49.1 (44.4–54.3) | 52.7 (48.5–57.3) | 44.8 (39.8–49.7) | -4.3 (-9.0, -0.1) |
| Akan/Fante (WAXAL ASR, spontaneous) | 40 | 57.1 (53.4–61.0) | 56.2 (52.3–60.3) | 50.2 (45.9–54.7) | -6.8 (-10.6, -3.4) |
| Jamaican Patwa (2 broadcast clips) | 2 | 42.2 | 40.6 | 26.6 | -15.6 |

### CER % (95% bootstrap interval)

| Language (test set) | MMS-1b-all | Omni CTC 300M v2 | Omni CTC 1B v2 | 1B − MMS (paired 95% CI) | Meta's published CER (7B LLM-ASR, Meta's test sets; not comparable) |
|---|---|---|---|---|---|
| Lingala (FLEURS) | 3.4 (2.7–4.2) | 6.3 (5.1–7.7) | 4.6 (3.6–5.7) | +1.1 (+0.3, +2.0) | lin_Latn 3.9 |
| Swahili (FLEURS) | 3.7 (2.5–5.2) | 4.9 (3.7–6.2) | 3.4 (2.1–4.9) | -0.3 (-0.8, +0.1) | swh_Latn 2.8 |
| Hausa (FLEURS) | 7.9 (5.1–11.7) | 9.5 (6.8–12.7) | 7.8 (4.6–12.1) | -0.1 (-0.9, +0.8) | hau_Latn 3.5 |
| Zulu (FLEURS) | 6.7 (5.4–7.9) | 7.0 (5.8–8.2) | 5.5 (4.4–6.6) | -1.2 (-2.0, -0.4) | zul_Latn 17.9 |
| Yoruba (FLEURS) | 17.8 (14.7–21.4) | 16.7 (14.6–19.2) | 15.1 (13.0–17.6) | -2.7 (-5.4, -0.6) | yor_Latn 9.0 |
| French (FLEURS) | 3.4 (2.4–4.6) | 5.8 (4.9–6.7) | 2.9 (2.0–3.8) | -0.6 (-1.4, +0.1) | fra_Latn 2.2 |
| Somali (FLEURS) | 12.3 (10.5–14.1) | 13.3 (11.2–15.4) | 10.2 (8.6–11.8) | -2.1 (-3.0, -1.3) | som_Latn 6.1 |
| Kabuverdianu (FLEURS) | 4.5 (3.6–5.4) | 6.3 (5.2–7.5) | 4.8 (3.8–5.9) | +0.3 (-0.3, +1.0) | kea_Latn 3.6 |
| Cebuano (FLEURS) | 4.2 (2.7–5.8) | 5.4 (4.3–6.6) | 4.2 (3.0–5.4) | +0.0 (-0.7, +0.6) | ceb_Latn 2.0 |
| Filipino (FLEURS) | 3.0 (2.2–3.9) | 4.4 (3.5–5.5) | 2.9 (2.1–3.7) | -0.2 (-0.8, +0.4) | fil_Latn 1.6 |
| Catalan (FLEURS) | 2.6 (2.0–3.4) | 5.1 (4.0–6.5) | 3.2 (2.3–4.3) | +0.6 (-0.1, +1.6) | cat_Latn 1.4 |
| Nigerian Pidgin (NP-ASR 1.0, read) | 19.8 (17.7–21.9) | 22.5 (19.8–25.5) | 14.9 (12.7–17.0) | -4.9 (-6.7, -3.1) | pcm_Latn 4.6 |
| Nigerian Pidgin (WAXAL TTS, read) | 25.6 (18.8–33.8) | 25.1 (17.9–34.2) | 20.0 (12.6–29.3) | -5.6 (-7.9, -2.8) | pcm_Latn 4.6 |
| Twi (WAXAL TTS, read) | 15.3 (13.1–17.6) | 15.2 (13.5–17.0) | 13.1 (11.2–15.1) | -2.2 (-3.6, -0.9) | twi_Latn 11.9 / aka_Latn 2.5 |
| Akan/Fante (WAXAL ASR, spontaneous) | 20.0 (17.5–23.3) | 18.8 (16.5–22.2) | 17.1 (14.4–20.8) | -2.8 (-3.9, -1.8) | aka_Latn 2.5 / fat_Latn 22.4 |
| Jamaican Patwa (2 broadcast clips) | 14.7 | 14.7 | 11.8 | -2.9 | jam_Latn 0.7 |

### Real-time factor during the runs (shared, overloaded 4-vCPU machine; see the controlled bench)

MMS rows for the eight fixed samples come from the earlier run on a quieter machine. The 1B model
ran in bf16, MMS and the 300M model in fp32. These columns are not comparable with each other.

| Language (test set) | audio s | MMS-1b-all | Omni CTC 300M v2 | Omni CTC 1B v2 |
|---|---|---|---|---|
| Lingala (FLEURS) | 753 | 0.34 | 0.26 | 0.76 |
| Swahili (FLEURS) | 572 | 0.37 | 0.36 | 0.80 |
| Hausa (FLEURS) | 845 | 0.37 | 0.46 | 0.37 |
| Zulu (FLEURS) | 672 | 0.39 | 0.50 | 0.52 |
| Yoruba (FLEURS) | 705 | 0.35 | 0.45 | 0.68 |
| French (FLEURS) | 385 | 0.35 | 0.39 | 0.50 |
| Somali (FLEURS) | 596 | 0.35 | 0.46 | 0.41 |
| Kabuverdianu (FLEURS) | 555 | 0.37 | 0.58 | 0.59 |
| Cebuano (FLEURS) | 599 | 1.05 | 0.59 | 0.70 |
| Filipino (FLEURS) | 759 | 1.11 | 0.41 | 0.38 |
| Catalan (FLEURS) | 511 | 1.03 | 0.42 | 0.37 |
| Nigerian Pidgin (NP-ASR 1.0, read) | 300 | 1.52 | 0.68 | 0.47 |
| Nigerian Pidgin (WAXAL TTS, read) | 433 | 1.54 | 0.70 | 0.32 |
| Twi (WAXAL TTS, read) | 541 | 1.87 | 0.54 | 0.67 |
| Akan/Fante (WAXAL ASR, spontaneous) | 817 | 1.15 | 0.69 | 0.70 |
| Jamaican Patwa (2 broadcast clips) | 21 | 0.52 | 0.70 | 1.17 |
