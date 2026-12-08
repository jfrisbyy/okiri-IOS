# 05 · What are they singing? Stromae, « Alors on danse »

**Output:** `05-song.mp4`, about 34 s.
**Source:** https://www.dailymotion.com/video/x2ou74z, a fan upload titled "clip officiel" that shows the single's cover art over the audio. Only the first 75 s were downloaded. The official YouTube video was refused by YouTube's bot check.
**Lyrics on screen:** exactly two lines, as the limit requires:
- « Qui dit études dit travail, »
- « Qui dit taf te dit les thunes »

The card repeats the first of these two lines. No other lyric line appears anywhere.
**Teaching moment:** the pattern *Qui dit X dit Y* ("X means / comes with Y"), plus the slang *taf* (work) and *thunes* (money).

## Accuracy pass
| Item | Check | Verdict |
|---|---|---|
| Lyric timing | The recogniser ran on a band-passed copy of the audio. Line 1 sits at 30.9–32.5 s of the upload, line 2 at 32.6–34.8 s. | ✅ |
| Lyric wording | Line 1 matches the recogniser word for word. For line 2 the recogniser heard « qui dit taf, je te dis les thunes ». We show the widely published wording « Qui dit taf te dit les thunes ». The *te* is a sung filler, and we deliberately do not teach it. | ⚠️ The owner should eyeball line 2 against an official lyric source before posting. |
| Song facts | Stromae, single released 26 September 2009 (Belgium), album *Cheese* (2010). Source: en.wikipedia. | ✅ |
| "« Qui dit… dit… » is a real French pattern" | A common construction meaning "X implies Y" (*qui dit X dit Y*), listed in dictionaries. | ✅ |
| "Word for word: who says studies, says work. In other words: studies mean work." | | ✅ |
| « Qui dit vacances dit soleil. » = Holidays mean sunshine. | Our own natural example | ✅ |
| *taf* = work (slang), *thunes* = money (slang) | Standard slang. Frenchlearner's lyric notes say the same. | ✅ |

**Pronunciation check:**
- Read back correctly: « Qui dit… dit », « Qui dit vacances dit soleil », « alors, on danse », *taf*.
- *Thunes* came back as « thune », which is the same sound.
- The recogniser skipped « Stromae, Alors on danse » and « Qui dit études dit travail ». Their timings were interpolated between the neighbouring words. They sit inside the narration slice, so nothing is cut.

## Template v2 presentation (2026-12-08)
The script, the voice take and the teaching moment are unchanged. The on-screen text that v2 adds (chalk doodles, kinetic words, the split cards) introduces no new French: every item comes from a line already reviewed above.

| On screen | Comes from |
|---|---|
| Card « **Qui dit** études **dit** travail » | lyric line 1 (unchanged) |
| Chalk « Qui dit X, dit Y » | the pattern named in narration line 4 (« Qui dit… dit… »), with X and Y as placeholders |
| Kinetic « who says studies, says work » / « = studies mean work » | narration lines 5–6 (English) |
| Card « **Qui dit** vacances **dit** soleil. » | the v1 card note, already reviewed |
| Chalk « le taf » → work, « les thunes » → money (no strike-through: the slang is not wrong) | the v1 chip and narration line 8 |
| Chalk « alors, on danse » | narration line 9 and the song title |

## Variant copy (variants.json, 2026-12-09)
The copy sidecar adds trial-Reel hooks, an end-card question and the post caption. All English on screen; every French span is copied from a line reviewed above (checked by `variants/cli.py copy-check`). No spoken lines, so no new voice take. Each variant built from it is checked by both language reviewers again.

| Where | Line | Verdict |
|---|---|---|
| hooks.question | What does « Qui dit études dit travail » **mean**? | ✅ « Qui dit études dit travail » is the lyric line shown (voice 2). Answered in voice 5. |
| hooks.bold_claim | Stromae hid a whole French **pattern** in one line | ✅ Voice 3 calls it "a real French pattern". No new French. |
| ending_question | « Qui dit vacances dit… » Finish it your way | ✅ « Qui dit vacances dit… » is voice 6 cut before its last word; the viewer completes it. No new French from us. |
| caption | Stromae, « Alors on danse » : « Qui dit… dit… » / « Qui dit études dit travail. » A real French pattern: studies mean work. Two lines quoted for teaching. / #learnfrench #frenchlanguage #frenchlesson #frenchmusic | ✅ The lyric line and its gloss are voice 2 and 5; still at most two lyric lines (only one quoted). |
