# From a contextual save to a later feed review

The replay follows a saved French expression through the personal Library, a finalized Speak journal, local progress storage, the ordinary feed composer and the FSRS review scheduler. All accounts, spoken words, cues, grants and provider responses used in this replay are fixtures.

## Reproduce

Run from the repository root with Docker and the Swift 6.2 Linux image.

```bash
HARNESS_IMAGE=docker.io/library/swift:6.2-noble ios/tools/linuxbuild/run.sh --jobs 4 --scratch-path /tmp/okiri-swift-build --filter 'LearningLoop|Feed(Proving|Composer|Scorer|Playback)Tests|LanguagePlumbingTests|DurableSpeakEvidenceTests|SpeakEvidenceTests|LearningSlotPlannerTests|LibraryTests|FSRSTests|MultiLanguageTests'
python3 ios/tools/import_lint.py
python3 ios/tools/foundation_lint.py
python3 ios/tools/privacy_manifest_lint.py
```

The implementation and tests are at `76e9218b0ce7e925324b6d44c0aad4cd474a6b6e`, on `codex/okiri-20261209/learning-loop`. Swift 6.2.4 on x86_64 Linux Docker passed 175 tests in 18 suites, including all seven learning-loop cases. The import, Foundation and privacy-manifest checks reported zero violations. The Linux compiler reports the existing actor-initializer warning in `LanguagePlumbingTests.swift`.

In the verified run the synthetic A event was `6CE60BEC-C074-4FE3-82BC-8F2D1F313844` for account `loop-a`. B’s was `FDF74609-68D0-4F94-B718-754963C84A46` for `loop-b`. Each exact recall prompt pointed back to its own event. New runs generate new archive IDs. The assertions compare the delivered events, scopes, expressions, schedules and scroll decisions.

## Published inputs

| Role | Branch under `codex/okiri-20261208/` | Verified commit |
| --- | --- | --- |
| Ordinary feed, interests, scope and playback | s02 | `afa50e60b05dcd5faec4ba48a87944b529af0527` |
| Per-learner and language booking, guarded proof and restart | s01 | `500458ed33a74362ac493e7cdcace086b7cb72df` |
| Journal display acknowledgement, close, archive and replay | s04 | `8c241541fe4bfc5d05d1558b40baee11d7e88b55` |
| Reviewed sense and contextual Library capture | s07 | `dd7c0c3d14d964b1d8ca7baa065537e68332122f` |
| Synthetic French registration, cue, sense and practice prompt | s06 | `0d19055578be35a8f4bad5be8c12d103cec221ca` |

The source fixture is `backend/tools/target-pack/fixtures/fr-v1/manifest.json` at the S06 pin. It identifies `fr/standard-european`, manifest version 1, item `greet-item` revision 1, `tone-source`, `greet-cue`, `greet-sense` and concept `greetings`. Its prompt supplies *Bonjour* and its probe supplies *Hello*. The asset is a synthetic tone. In the replay the current source authorizes selection of that prompt. The ordinary feed draws from the same six-topic catalogue for every learner.

## Observed event-to-card timeline

Times below use the injected UTC clock. Scroll positions are one-based and include Today. Each account starts with the same eligible shorts, news, authored practice and distractors. All four save the same expression. The ordinary content spans six topics and multiple creators. A and B receive the journal event and answer the first meaning check. The recognition-only control makes the same save and correct meaning choice. The save-only control skips that check.

| UTC checkpoint | Observed decision |
| --- | --- |
| January 15, 2027, 08:00 | Authorized cue selection creates a personal Library card due immediately. The save grants no proof. |
| January 15, 08:01 | A and B acknowledge a displayed Speak hint, then echo the expression. Journal close seals the event with its learner, personal scope, target, variety, pack, cue revision and original day. Reopening the archive and progress store delivers the assisted match. Each concept gains a feed gap weight of 1/3 and zero productive proof. Both controls have a weight of zero. |
| January 15, first eligible scroll | All four receive the saved-word meaning check at position 5. A save already qualified this card. A, B and the recognition-only control answer it. A preload and the control’s skip book zero recall. |
| January 16 | The first difference between otherwise matched A and the recognition-only control is at position **5**. A and B receive typed recall on their exact saved *Bonjour* sense. The recognition-only control receives the authored *Bonsoir* question. The save-only control gets a speaking prompt. |
| January 16, 08:00:16 | A skips. B types *Bonjour* unaided, recording one review, recall and productive proof on the original target. A repeat answer is rejected. B’s next FSRS deadline is January 22 at 03:12:16. |
| January 17 | The first changed learning opportunity between A and B is at position **5**. A receives saved *Bonjour* again. B receives a greetings Talk scene. |
| January 22, 03:12:16 | B’s saved card enters the scheduler’s due list at the boundary. The first page at that instant still offers the greetings Talk scene. The composer retains its own pacing. |

The same-skill regression grades another expression under the same concept. It compares ordinary pages before and after delivery of the archived hint and checks the exact saved card one second before its January 17 22:28 FSRS deadline. The delivered need survives the unrelated success. The saved expression first appears on scroll **46** when the learner continues through the eligible supply.

## Persistence and authority

- Hiding the practice kinds, flushing, and reopening preserves the due card and its receipt. Restoring the filter makes it eligible. Withdrawing cue access rejects both a previously loaded answer and a fresh exact candidate. Restoring access surfaces the same card and receipt again.
- The archive replay rechecks the workspace after its asynchronous read. A personal delivery held in Class later books once in Personal. A Spanish event with the same session and concept IDs books separately. After restarting, the original French event waits through a changed or withdrawn edition and books once on its original local day even after changing time zones.
- An ambiguous saved sense gets no exact link. A pending analysis grants no early credit. The receipts use IDs, ranges, assistance flags and timing. The replay output omits audio and transcript text. Exact-source reauthorization also runs when a staged recall is answered.
- `LanguagePlumbingTests` and the feed suites exercise target-isolated taste, declared interests, feed playback and real composition alongside the journey.

## Host boundary

On the S04 host, `ios/Okiri/Views/SpeakView.swift` already calls `SpeakJournal.begin`, `configure`, `markHintDisplayed` and `finish`. Pass the live personal/class context closure and the current store at close. When the personal workspace becomes eligible again, call `AppStore.replayJournalEvidence(_:in:currentContext:)` for the retained archive key. The archive carries the original edition, authorization and booking day across that wait. At the S07 capture entry, resolve the current cue and reviewed sense into `CaptureBuilder.contextualDraft`, including its concept ID. Bind the current pack and the authorized source reader to `AppStore.speakPackInventory` and `maySaveContextualSelection`. On feed entry `FeedModel.load` reads that store and assembles candidates without a host-injected card.

For an on-device acceptance check the host owner needs a combined iOS build with those mounts, a device or simulator and a cue approved for the target and audience. Capture the cue, acknowledge a visible hint, background and reopen, then scroll and type the later answer. The replay measures software decisions. An assessment with learners is needed to measure retention.
