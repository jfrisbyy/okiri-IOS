# Script teaching in Feed and Learn

The teaching branch starts at S05 `61cef413c5cb423ccaf7eb26cc9d5b26caecd858`. Its target comparisons and stroke matcher stay in use. S01 `500458ed33a74362ac493e7cdcace086b7cb72df` supplies the model for checking the active learner and exact target, variety and revision. S06 `0d19055578be35a8f4bad5be8c12d103cec221ca` supplies the model for keeping cue, timing and asset identities tied to their review and rights records. Its checked-in packs do not supply approved Korean or Russian teaching audio.

The shared Swift component accepts versioned teaching records. `okiri-script-fixture-v1` lives only in the test target (`ios/OkiriTests/ScriptTeachingFixture.swift`) and supplies an isolated Korean and Russian learner history, independent known-word records, examples, source spans, timings and checksum-bound synthetic guides. Its caption, reading and trace data are for replay. A deployment would require a currently approved pack for the active target and variety, durable per-item review references, reviewed local audio clips and an approved glyph inventory. `ScriptTeachingPresentation` is the host's connection for the live scope, captured clip and word evidence, saved practice, playback and the existing mastery recorder. Supply word IDs from the approved source and lexicon. Maintain the known-word set separately from encounters.

## Native candidate

Apply the support and mount patches against the native parent's `c659ec5a824692a2c707baefde1f8332d1f0323c`. The support patch carries the missing S05 grader and matcher changes and the additive certification prerequisite. Use the shared sources from this branch with the two patches. The candidate's filesystem-synchronized project picks up these files.

```sh
git fetch origin codex/okiri-20261209/script-teaching
script_teaching_ref=$(git rev-parse FETCH_HEAD)
git switch --detach c659ec5a824692a2c707baefde1f8332d1f0323c
git restore --source "$script_teaching_ref" --worktree -- \
  'ios/Okiri/Services/ScriptTeaching*.swift' \
  ios/Okiri/Views/ScriptTeachingUI.swift ios/Okiri/Views/ScriptTeachingTracePad.swift
git show "$script_teaching_ref:docs/evidence/script-teaching-native-support.patch" | git apply
git show "$script_teaching_ref:docs/evidence/script-teaching-native.patch" | git apply
```

Use a fresh native checkout for this replay. Production starts from the existing AppHome Feed and Learn routes. The script card uses the existing Mini lessons preference and the composer's insert cap. The native owner injects a reviewed presentation only once the active pack and learner context are known. Its eligibility must follow withdrawal, target, variety, account and activation changes. The A1 prerequisite stays pending without a current review. Viewing remains available.

Run `OkiriUITests/ScriptTeachingUITests/testScriptTeachingFeedAndLearn` and `OkiriUITests/ScriptTeachingUITests/testScriptTeachingWithholdingKeepsFeed` through the Debug `Okiri` scheme on an iOS runner. The tests launch the ordinary home and use synthetic media rows and deterministic sound completion. For audible fixture replay, launch with `-test-script-teaching ko -script-teaching-learner <UUID> -script-teaching-audible` and an installed `ko-KR` iOS voice. Choose `ru` and an installed `ru-RU` voice for Russian. `-script-teaching-audio-unavailable` exercises the playback failure state. Reuse the UUID to check relaunch persistence. Device voice output is synthetic and the approved audio file path is a separate check.

## Release evidence

The focused Linux run passed 86 tests across the script-teaching, tracing, language, mastery, vocabulary and feed-composer suites. The Linux harness exercises the application services and excludes SwiftUI rendering.

| Gate | Runner and observation |
| --- | --- |
| Feed and shared practice | Debian 13 x86-64, Swift 6.2.4. The `ScriptTeachingFeedTests` normal `FeedModel.load` entry inserted `ko.blocks.a.letter` after three eligible clips. Hiding Mini lessons or removing the offer kept clips available. An aided response withheld the next letter group. An independent result and intervening clips made the next group eligible. |
| Korean milestone | The synthetic `ko.gate` stayed pending at 8/10. Two on-time 9/10 results on different learner-calendar days cleared it. A duplicate attempt, an aided answer, a wrong target and a late submission supplied no qualifying day. Normal A1 and vocabulary requirements still applied. |
| Russian and persistence | Graded synthetic recognition and Cyrillic production reached the ordinary mastery rule for the 11 required A1 concepts. The recognition-only italic and handwritten concept was excluded from the script milestone. Relaunch retained the Korean ledger and the ordinary switch back to French retained French feed history. |
| Directed tracing | The engine withheld `ko.trace.a` when its local inventory was missing, rejected a tap and a backwards stroke, and accepted the directed paths for the checksum-bound synthetic glyph. |
| Native candidate source integration | Both patches applied to the pinned native tree. Swift parsing succeeded with and without DEBUG. The import and language lints passed. The native UI selectors above remain to be executed on iOS. |
| Editorial and media rights | Pending approved Korean and Russian track data and review inventory from the pack and editorial owners. Verify a real cue and asset against the approved edition, account, audience and active revision. |
| Native playback, finger input and rendering | Pending the native owner's simulator or device run. Confirm audio completes before the example glyph appears, a tap and reversed stroke fail, a directed stroke passes, and watched content stays available when assets are withheld. Keep the device run in a separate release row. |
