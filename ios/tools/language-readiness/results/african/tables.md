## ASR (FLEURS test, 40 utts, CPU, WER/CER %)

| Language | MMS-1b-all WER | CER | Whisper-lv3 WER | CER | audio s |
|---|---|---|---|---|---|
| Swahili | 13.9 | 3.7 | 32.8 | 7.3 | 572 |
| Yoruba | 53.8 | 17.8 | 98.9 | 49.1 | 705 |
| Hausa | 24.7 | 7.9 | 81.3 | 29.6 | 845 |
| Igbo | 39.0 | 11.6 | – | – | 692 |
| Zulu | 33.3 | 6.7 | – | – | 672 |
| Xhosa | 38.5 | 7.2 | – | – | 551 |
| Somali | 42.4 | 12.3 | 88.3 | 29.9 | 596 |
| Wolof | 40.1 | 12.3 | – | – | 736 |
| Lingala | 11.6 | 3.4 | 72.2 | 15.5 | 753 |
| Luganda | 38.4 | 7.0 | – | – | 685 |
| Nyanja | 31.9 | 6.3 | – | – | 707 |
| Shona | 22.5 | 4.2 | 121.0 | 26.8 | 577 |
| Northern Sotho | 28.4 | 7.8 | – | – | 822 |
| Oromo | 64.7 | 17.6 | – | – | 435 |
| Fula | 46.4 | 13.6 | – | – | 592 |
| Kamba | 40.5 | 9.6 | – | – | 681 |
| Luo | 26.6 | 5.4 | – | – | 552 |
| Umbundu | 43.1 | 13.0 | – | – | 1034 |
| Afrikaans | 22.9 | 7.0 | 33.5 | 11.3 | 525 |
| Kabuverdianu | 16.6 | 4.5 | – | – | 555 |

## TTS

| Language | MMS-TTS (NC) | ElevenLabs v3 | v4 | Azure | Google Cloud | Gemini TTS | open data / other |
|---|---|---|---|---|---|---|---|
| Swahili | yes | yes | yes | 4 voices | no | yes | WAXAL TTS swa (CC-BY-SA-4.0, Makerere / Loud and Clear) |
| Yoruba | yes | yes | no | no | no | no | WAXAL TTS yor (CC-BY-SA-4.0, Media Trust); BibleTTS yor (CC-BY-SA-4.0, single speaker) |
| Hausa | yes | yes | yes | no | no | yes | WAXAL TTS hau (CC-BY-SA-4.0); BibleTTS hau (CC-BY-SA-4.0); Intron Sahara Hausa TTS (commercial, per press, unverified) |
| Igbo | no | no | no | no | no | yes | WAXAL TTS ibo (CC-BY-SA-4.0); Gemini 3.8 Flash only (not Flash-Lite) |
| Zulu | no | no | yes | 2 voices | no | no | Lelapa Vulavula TTS not confirmed (docs list STT/translation only) |
| Xhosa | no | no | no | no | no | no | none found |
| Somali | yes | yes | yes | 2 voices | no | yes | Gemini Flash only (not Flash-Lite) |
| Wolof | no | no | yes | no | no | no | WAXAL card lists wol TTS (AIMS Senegal, CC-BY-SA-4.0) but wol config commented out in README |
| Lingala | no | yes | yes | no | no | yes | BibleTTS lin (CC-BY-SA-4.0, single speaker) |
| Luganda | yes | no | yes | no | no | yes | WAXAL TTS lug (CC-BY-SA-4.0, Makerere/Loud and Clear); BibleTTS lug in paper only (not on OpenSLR) |
| Nyanja/Chichewa | yes | yes | no | no | no | yes | BibleTTS Chichewa in paper only (not on OpenSLR) |
| Shona | yes | no | yes | no | no | no | WAXAL ASR only |
| Northern Sotho | no | no | no | no | no | yes | Gemini lists Northern Sotho (Flash and Flash-Lite) |
| Oromo | yes | no | no | no | no | no | WAXAL ASR only |
| Fula | yes | no | yes | no | no | yes | WAXAL TTS ful (CC-BY-SA-4.0, Media Trust); Gemini lists Nigerian Fulfulde; ElevenLabs v4 lists Fula (Pulaar) |
| Kamba | no | no | yes | no | no | yes |  |
| Luo | no | no | no | no | no | no | WAXAL TTS luo (CC-BY-SA-4.0, Loud and Clear); BibleTTS luo in paper only; Intron Dholuo (LinkedIn claim) |
| Umbundu | no | no | no | no | no | no | none found |
| Afrikaans | no | yes | yes | 2 voices | yes | yes | Google Cloud TTS af-ZA-Standard-A (Standard voice) |
| Kabuverdianu | no | no | no | no | no | no | none found |
| Twi/Akan | yes | no | no | no | no | yes | MMS aka exists (twi does not); WAXAL twi/fat TTS (CC-BY 4.0, Univ. Ghana); BibleTTS Akuapem+Asante Twi (CC-BY-SA-4.0) |
| Kinyarwanda | yes | no | no | no | no | yes |  |
| Kikuyu | yes | no | no | no | no | yes | WAXAL TTS kik (CC-BY-SA-4.0, Loud and Clear); BibleTTS Kikuyu in paper only |
| Ewe | yes | no | no | no | no | no | WAXAL TTS ewe (CC-BY-4.0, Univ. Ghana); BibleTTS ewe (CC-BY-SA-4.0) |
| Bambara | yes | no | no | no | no | no | WAXAL card lists Bambara TTS (AIMS Senegal) but bam_tts config commented out in README |
| Kongo | no | no | no | no | no | yes | Gemini lists Kongo |
| Tshiluba | no | no | no | no | no | no | none found |
| Malagasy | yes | no | no | no | no | no |  |
| Tswana | no | no | no | no | no | no | Azure tn-* strings seen only in non-TTS tables |
| Sesotho | no | no | no | no | no | yes | Gemini lists Southern Sotho, Flash only |

## Text (FLORES-200 devtest chrF++, NLLB-200 54.5B) and corpora

| Language | E→X | X→E | Wikipedia articles | FineWeb2 words (M) |
|---|---|---|---|---|
| Swahili | 58.6 | 66.1 | 140662 | 569.5 |
| Yoruba | 25.5 | 46.3 | 41393 | 58.9 |
| Hausa | 53.5 | 57.3 | 122452 | 273.4 |
| Igbo | 41.4 | 54.4 | 49363 | 75.6 |
| Zulu | 53.3 | 61.5 | 13118 | 71.7 |
| Xhosa | 48.6 | 59.9 | 2603 | 115.9 |
| Somali | 43.0 | 52.8 | 14198 | 368.8 |
| Wolof | 29.7 | 41.2 | 1766 | 3.8 |
| Lingala | 48.0 | 50.6 | 5364 | 11.2 |
| Luganda | 39.8 | 46.7 | 6220 | 12.3 |
| Nyanja | 44.0 | 51.3 | 1168 | 62.6 |
| Shona | 43.4 | 50.5 | 11996 | 52.0 |
| Northern Sotho | 50.8 | 62.0 | 9140 | 6.4 |
| Oromo | 37.5 | 50.2 | 1973 | 19.2 |
| Fula | 23.9 | 33.5 | 22905 | 0.5 |
| Kamba | 25.9 | 34.0 | – | 0.7 |
| Luo | 38.5 | 43.7 | – | 2.0 |
| Umbundu | 26.6 | 31.5 | – | 1.1 |
| Afrikaans | 64.3 | 76.0 | 148413 | 1598.4 |
| Kabuverdianu | 42.8 | 68.4 | – | 2.4 |
| Twi/Akan | 37.9 | 47.6 | 4749 | 5.9 |
| Kinyarwanda | 49.7 | 56.0 | 11418 | 127.6 |
| Kikuyu | 37.1 | 47.8 | 3077 | 0.7 |
| Ewe | 39.0 | 40.1 | – | 8.2 |
| Bambara | 30.5 | 40.7 | – | 0.9 |
| Kongo | 45.3 | 42.9 | 2162 | 2.6 |
| Tshiluba (Luba-Lulua) | 35.2 | 41.3 | – | 2.7 |
| Malagasy | 50.0 | 57.5 | 104579 | 164.1 |
| Tswana | 48.5 | 51.8 | 6136 | 6.2 |
| Sesotho | 46.1 | 61.6 | 2312 | 79.3 |

## YouTube sampling (5 native queries per language)

| Language | median est. results | median first-page views | CC-badged | channels |
|---|---|---|---|---|
| Swahili | 1263084 | 324002 | 0 | 44 |
| Yoruba | 136174 | 4151 | 0 | 51 |
| Hausa | 199181 | 5389 | 0 | 28 |
| Igbo | 2541 | 7425 | 1 | 53 |
| Zulu | 2640 | 72744 | 1 | 54 |
| Xhosa | 1951 | 58717 | 1 | 37 |
| Somali | 151879 | 156508 | 2 | 39 |
| Wolof | 252603 | 28845 | 1 | 38 |
| Lingala | 571135 | 19432 | 2 | 36 |
| Luganda | 327086 | 8129 | 1 | 50 |
| Nyanja | 26865 | 8869 | 2 | 42 |
| Shona | 1213 | 11431 | 1 | 50 |
| Northern Sotho | 27422 | 19638 | 2 | 48 |
| Oromo | 182941 | 26813 | 0 | 52 |
| Fula | 7676 | 3009 | 0 | 29 |
| Kamba | 821955 | 8486 | 2 | 57 |
| Luo | 22103 | 3190 | 1 | 52 |
| Umbundu | 1845 | 2106 | 0 | 32 |
| Afrikaans | 1263170 | 84218 | 4 | 40 |
| Kabuverdianu | 1753 | 4040 | 3 | 37 |
| Twi/Akan | 1429852 | 34263 | 3 | 54 |
| Kinyarwanda | 44865 | 11187 | 0 | 41 |
| Kikuyu | 1361428 | 37328 | 1 | 52 |
| Ewe | 721742 | 15159 | 0 | 34 |
| Bambara | 88620 | 28907 | 3 | 46 |
| Kongo | 2247 | 3233 | 2 | 49 |
| Tshiluba | 1799 | 3190 | 0 | 30 |
| Malagasy | 10330 | 11684 | 0 | 40 |
| Tswana | 15265 | 17711 | 2 | 34 |
| Sesotho | 2945 | 51934 | 0 | 37 |

## Speakers and apps

| Language | L1 (M) | L2 (M) | Duolingo | other apps |
|---|---|---|---|---|
| Swahili | 5.3 | 92 | live (VERIFIED: Wikipedia Duolingo artic | uTalk, Pimsleur (VERIFIED site map), Mango 'Learn Swahili' (VERIFIED), Ling (VERIFIED) |
| Yoruba | 48 | 2.0 | none-found (not in Wikipedia Duolingo ar | uTalk, Ling |
| Hausa | 58 | 36 | none-found | uTalk |
| Igbo | 34 | None | none-found | uTalk, Mango 'Learn Igbo' (VERIFIED), Ling |
| Zulu | 12 | 16 | live (VERIFIED: Duolingo blog 26 Aug 202 | uTalk |
| Xhosa | 8 | 11 | unknown (announced 2021 per Quartz/Stuff | uTalk |
| Somali | 24 | None | none-found | uTalk, Ling, Mango (English for Somali speakers only, not Learn Somali) |
| Wolof | 8.2 | 9.5 | none-found | uTalk |
| Lingala | 21 | 20 | none-found | uTalk |
| Luganda | 5.6 | 5.4 | none-found | uTalk |
| Nyanja/Chichewa | 7 | None | none-found | uTalk (Chichewa/Nyanja) |
| Shona | 9.6 | 4.5 | none-found | uTalk |
| Northern Sotho (Sepedi) | 3.2 | 9.1 | none-found |  |
| Oromo | 45.5 | None | none-found | uTalk |
| Fula | 37 | 2.7 | none-found |  |
| Kamba | 4.6 | 0.6 | none-found |  |
| Luo (Dholuo) | 4.2 | None | none-found |  |
| Umbundu | 7 | None | none-found |  |
| Afrikaans | 7.2 | 10.3 | none-found (not in Wikipedia Duolingo ar | uTalk, Ling |
| Kabuverdianu | 0.871 | None | none-found | Pimsleur: not listed (VERIFIED site map; Haitian only) |
| Twi/Akan | 8.9 | 1.0 | none-found | Pimsleur 'Twi' (VERIFIED) |
| Kinyarwanda | 15 | None | none-found | uTalk |
| Kikuyu | 8.3 | None | none-found |  |
| Ewe | 5.0 | None | none-found |  |
| Bambara | 4.2 | 10 | none-found |  |
| Kongo (Kikongo) | 6.0 | 5.0 | none-found |  |
| Tshiluba | 15 | None | none-found |  |
| Malagasy | 25 | None | none-found | uTalk |
| Tswana (Setswana) | 4.1 | 2.7 | none-found | uTalk |
| Sesotho | 5.6 | 7.9 | none-found | uTalk |

## Rubric scores (0–100)

| Language | set | ASR v/o | LLM | TTS v/o | video | captions v/o | freq | CEFR | score vendor | score own-model |
|---|---|---|---|---|---|---|---|---|---|---|
| Swahili | measured | 3/2 | 3 | 3/3 | 3 | 2/3 | 2 | 2 | 88 | 88 |
| Afrikaans | measured | 2/1 | 3 | 3/3 | 3 | 2/2 | 2 | 2 | 83 | 78 |
| Zulu | measured | 1/1 | 3 | 3/3 | 2 | 2/2 | 1 | 2 | 68 | 68 |
| Hausa | measured | 2/1 | 3 | 2/2 | 2 | 2/1 | 2 | 2 | 73 | 63 |
| Somali | measured | 1/1 | 3 | 3/3 | 2 | 1/1 | 1 | 1 | 60 | 60 |
| Twi/Akan | docs-only | 0/1 | 3 | 1/2 | 3 | 0/1 | 0 | 1 | 47 | 60 |
| Luganda | measured | 1/1 | 3 | 2/2 | 2 | 1/1 | 1 | 1 | 57 | 57 |
| Igbo | measured | 1/1 | 3 | 0/2 | 1 | 1/1 | 1 | 2 | 47 | 53 |
| Xhosa | measured | 1/1 | 3 | 0/0 | 2 | 1/1 | 1 | 2 | 53 | 53 |
| Nyanja | measured | 1/1 | 3 | 2/2 | 1 | 1/1 | 1 | 2 | 53 | 53 |
| Shona | measured | 1/1 | 3 | 2/2 | 1 | 1/1 | 1 | 2 | 53 | 53 |
| Malagasy | docs-only | 0/1 | 3 | 1/1 | 1 | 0/1 | 2 | 2 | 43 | 53 |
| Yoruba | measured | 1/0 | 3 | 2/2 | 2 | 1/0 | 1 | 2 | 60 | 50 |
| Kamba | measured | 0/1 | 3 | 2/2 | 2 | 0/1 | 0 | 0 | 40 | 50 |
| Kinyarwanda | docs-only | 0/1 | 3 | 1/1 | 1 | 0/1 | 1 | 2 | 40 | 50 |
| Wolof | measured | 1/1 | 2 | 2/2 | 2 | 1/1 | 0 | 1 | 47 | 47 |
| Ewe | docs-only | 0/1 | 2 | 1/2 | 2 | 0/1 | 0 | 1 | 33 | 47 |
| Lingala | measured | 1/2 | 0 | 2/2 | 2 | 1/2 | 1 | 0 | 33 | 43 |
| Northern Sotho | measured | 1/1 | 3 | 0/0 | 1 | 1/1 | 0 | 2 | 43 | 43 |
| Luo | measured | 1/1 | 3 | 0/2 | 1 | 1/1 | 0 | 0 | 37 | 43 |
| Kabuverdianu | measured | 1/2 | 3 | 0/0 | 0 | 1/2 | 0 | 1 | 33 | 43 |
| Sesotho | docs-only | 0/0 | 3 | 0/0 | 2 | 0/0 | 1 | 2 | 43 | 43 |
| Oromo | measured | 0/0 | 3 | 1/1 | 2 | 0/0 | 0 | 1 | 40 | 40 |
| Fula | measured | 1/1 | 3 | 2/2 | 0 | 1/1 | 1 | 0 | 40 | 40 |
| Kikuyu | docs-only | 0/1 | 0 | 1/2 | 3 | 0/1 | 0 | 0 | 23 | 37 |
| Tswana | docs-only | 0/0 | 2 | 0/0 | 1 | 0/0 | 0 | 2 | 27 | 27 |
| Bambara | docs-only | 0/1 | 0 | 1/2 | 1 | 0/1 | 0 | 0 | 10 | 23 |
| Umbundu | measured | 1/1 | 1 | 0/0 | 0 | 1/1 | 0 | 0 | 17 | 17 |
| Tshiluba | docs-only | 0/0 | 2 | 0/0 | 0 | 0/0 | 0 | 0 | 13 | 13 |
| Kongo | docs-only | 0/0 | 1 | 0/0 | 0 | 0/0 | 0 | 0 | 7 | 7 |
