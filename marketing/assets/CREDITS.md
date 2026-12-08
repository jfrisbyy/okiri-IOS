# Assets bundled with the template

## Handwriting font: Caveat
- Used for every chalk doodle text (handwritten scribbles, swaps, the countdown).
- Loaded from the npm package `@fontsource/caveat` 5.1.0 (weight 700), not copied into git.
- Copyright 2014 The Caveat Project Authors (https://github.com/googlefonts/caveat).
- Licence: SIL Open Font License 1.1. The full text ships in `node_modules/@fontsource/caveat/LICENSE`.
- The OFL allows use in videos with no attribution on screen.

## Sound effects: `sfx/`
The first three were generated for Okiri with the ElevenLabs sound-effects model (`eleven_text_to_sound_v2`) on 2026-12-08, in the flow "okiri social SFX v2". Each was trimmed to one hit with ffmpeg and saved as mono 96 kb/s MP3. Sounds generated on a paid ElevenLabs plan may be used commercially, with no attribution.

| File | Use | Prompt |
|---|---|---|
| `pop.mp3` (0.32 s) | finger tap on a caption; a swap's real form landing | "A single soft, clean UI pop, like a finger tapping a glass phone screen; short bubbly click, no reverb tail, under half a second." |
| `whoosh.mp3` (1.25 s, peaks at 0.45 s) | transitions between footage segments (whip, zoom, flash) | "A quick airy whoosh swipe transition for a video cut, smooth and subtle, under half a second, no music." |
| `tick.mp3` (0.27 s) | each number of the countdown | "A single crisp clock tick, dry wooden tick for a countdown, very short, no echo." |

**Our own cues** (owner, 8 Dec 2026: music and audio cues on reveals help), synthesised with ffmpeg by
`engine/sfx_synth.py` (no samples, no third-party audio: the expressions in that file are the whole recipe, so
nothing to license or credit):

| File | Use |
|---|---|
| `sting.mp3` (0.94 s) | a soft two-note chime when a card opens or on a reveal (`"cue": "sting"` on a series or rhyme line) |
| `riser.mp3` (1.23 s, peaks at 1.14 s) | a short swell that lands on a reveal, the recap, or the start of a rhyme's performance (`"cue": "riser"`) |

Levels are set in `engine/build_spec.py` (`SFX`): pop 0.3, whoosh 0.16 (0.1 on a flash), tick 0.5, sting 0.6, riser 0.5
(both cue files are mastered quieter than the pop). The voice stays at 1.0. Cues are rate-limited (`plan_cues`: at most
one per 8 s, never within 1.5 s of a whoosh; `"sfx": {"cues": false}` turns them off).
Since 9 December 2026 (owner feedback) whooshes mark big moments only: a reveal, a section change, at most one per 15 s
(`engine/build_spec.py`, "Sound"). Ordinary cuts are silent.

## Music beds: `assets/music/beds.json`
Background beds for news, story and phrase shorts and the long-form series; never on viral, song or understand
(the clip has its own audio). **Only CC0 (public-domain dedication) tracks.** The audio is not in git:
`python3 -I engine/music.py fetch` downloads each bed into `$DOWNLOADS/music/<id>.mp3` and checks its sha256.
The bed is levelled to the narration and ducked to about 24 dB under the voice while anyone talks (17 dB under in
pauses), with fades at both ends (`engine/music.py`). Each track was checked for vocals with a speech recogniser
(none found) before it was listed.

| Bed id | Track | Artist | Source | Licence | Used for |
|---|---|---|---|---|---|
| `news-minimal` | One Cool Minute (album *Minimal Ambient Bounce*) | Loyalty Freak Music | https://archive.org/details/LoyaltyFreakMusic-minimalAmbientBounce | CC0 1.0 | news |
| `story-warm` | The space is big (album *Little Cat in the Big Wide Space*) | Komiku | https://archive.org/details/komiku-little-cat-in-the-big-wide-space-03-the-space-is-deep | CC0 1.0 | story |
| `phrase-chill` | Cliff Road Chill | Komiku | https://archive.org/details/komiku-cliff-road-chill | CC0 1.0 | phrase |
| `series-playful` | Happy Sadie (album *CHILL FOR REAL !*) | Loyalty Freak Music | https://archive.org/details/loyalty-freak-music-chill-for-real | CC0 1.0 | series explainer |
| `series-mysterious` | The space is mysterious (album *Little Cat in the Big Wide Space*) | Komiku | https://archive.org/details/komiku-little-cat-in-the-big-wide-space-03-the-space-is-deep | CC0 1.0 | series story |

CC0 needs no attribution; the end card credits the artist anyway ("Music: Komiku, CC0"). Caveat for promotion: a
CC0 track can still be claimed by a third party's Content ID registration on YouTube or Meta. Publish requests with
a bed carry `music: "licensed"`, which the promotion rules treat as not promotable until the owner decides
(`analytics/promotion.mjs`). If a claim appears, swap the bed (`"music": {"bed": …}` in the script) and re-render.
