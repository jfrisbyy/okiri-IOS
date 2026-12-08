# Assets bundled with the template

## Handwriting font: Caveat
- Used for every chalk doodle text (handwritten scribbles, swaps, the countdown).
- Loaded from the npm package `@fontsource/caveat` 5.1.0 (weight 700), not copied into git.
- Copyright 2014 The Caveat Project Authors (https://github.com/googlefonts/caveat).
- Licence: SIL Open Font License 1.1. The full text ships in `node_modules/@fontsource/caveat/LICENSE`.
- The OFL allows use in videos with no attribution on screen.

## Sound effects: `sfx/`
All three were generated for Okiri with the ElevenLabs sound-effects model (`eleven_text_to_sound_v2`) on 2026-12-08, in the flow "okiri social SFX v2". Each was trimmed to one hit with ffmpeg and saved as mono 96 kb/s MP3. Sounds generated on a paid ElevenLabs plan may be used commercially, with no attribution.

| File | Use | Prompt |
|---|---|---|
| `pop.mp3` (0.32 s) | finger tap on a caption; a swap's real form landing | "A single soft, clean UI pop, like a finger tapping a glass phone screen; short bubbly click, no reverb tail, under half a second." |
| `whoosh.mp3` (1.25 s, peaks at 0.45 s) | transitions between footage segments (whip, zoom, flash) | "A quick airy whoosh swipe transition for a video cut, smooth and subtle, under half a second, no music." |
| `tick.mp3` (0.27 s) | each number of the countdown | "A single crisp clock tick, dry wooden tick for a countdown, very short, no echo." |

Levels are set in `engine/build_spec.py` (`SFX`): pop 0.5, whoosh 0.2 (0.12 on a flash), tick 0.55. The voice stays at 1.0. There is no music bed.
