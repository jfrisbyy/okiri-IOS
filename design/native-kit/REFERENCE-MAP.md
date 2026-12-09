# Okiri native session kit

The build prompt is START-HERE.md. It contains the assignment, decisions, branch, work order, separate agent responsibilities and acceptance journeys. All paths below are relative to this directory after you extract the ZIP. Open the three HTML files locally in a browser. Each has its media embedded. The Git bundle is source input for the implementation branch, separate from the visual prototypes.

## When the studies differ

| Use | Reference | What to carry into SwiftUI |
|---|---|---|
| Home, top controls, chooser, profile and class appearance | references/navigation/prototype.html, menus.jpg, profiles.jpg, classroom.jpg | Use the avatar and centered dropdown. Open over the current post. Class + active filter stay visible. Back restores the underlying route. Follow/metrics shown here are examples; live permissions and real observations control the app. |
| Feel of swiping and wide-video footprint | references/motion/swipe.mp4, swipe.html, portrait.jpg, wide.jpg | Eight-second example includes a cancelled drag, pottery → coast → citrus → illustrated book. Shared controls stay fixed, the caption moves with its post, and the incoming edge stays visible. The next post's small peek is illustrative; enlarged text takes priority. |
| Captions and player detail | references/interaction/player.jpg and feature-studies.html | Full 16:9 frame and contextual captions below it while upright. Native authorized captions can move onto the film in landscape. Transcript/chapters can expand. Keep the ordinary social feed compact. |
| Talk and private Speak | references/interaction/speaking.jpg and feature-studies.html | The practice call is interactive and turn-based. The journal is open-ended and can offer a hint while the speaker continues. Browser audio is simulated. |
| Reading, discovery and youth styling | references/interaction/reading.jpg, main-and-kids.jpg, kids.jpg | Examples of a citrus cover, coastal studio visit, illustrated chapter and two-voice excerpt. Carry softer illustrations, age-appropriate invitations and large actions into approved Kids surfaces. |
| Additional card families | references/formats/news-discovery.jpg, lessons-scenarios.jpg, audio-scenario.jpg | Earlier visual studies for news, discovery, feedback/reveal, scenario, podcast and music. Use individual card techniques inside the final shell. |
| Broader interaction sampler | references/interaction/feature-studies.html | The earlier V4 sampler has 22 Personal and 6 Kids demonstration cards. Available languages, public profiles and school access in the shipping product are determined by their respective services. |

## Public source inputs

inputs/public-refs.json is the complete GitHub ref observation used for this package. The incremental bundle contains 13 refs from the public repo. The names inside are refs/heads/inputs/main, s00 through s10 and s12 under that same prefix. S11 remains listed in the manifest, outside the default imports for this UI scope. Its classroom discussion and export work can be inspected through the helper if a specific existing contract is needed.

| Input | Check before building |
|---|---|
| main, s00 | Start from verified main, preserving subsequent product changes. S00 has guest discovery routing and targeted earlier CI definitions. An earlier private integration receipt describes a combination; it cannot serve as today's QA result. |
| s01, s02 | Target-specific learner activation, proof and qualified pack grading; adaptive feed, playback qualification, scoped Follow and current ranking checks. |
| s03, s04 | Existing French Talk transport and live-call states; scoped Speak recognition, private journal close/replay/evidence. |
| s05, s06 | Range/grapheme-safe selection and approved reading aids; language-pack revisions, capabilities and rights on reopen. |
| s07 | Contextual capture, exact Library opens and in-flight phrase/revision checks. |
| s08, s09, s10 | Current school and family grants, consent/eligibility; workspace navigation and class lifecycle, assignments, joins and signed-in reporting contracts. |
| s12 | Current typed search and source/profile paging, eligible media opens, accepted-query keyboard fix, Back and scroll restoration. |

If using the helper, run python3 inputs/fetch-inputs.py --repo /path/to/okiri-IOS. To request a subset, append --select main s00 s02 s07 s12. Helper pins live under refs/okiri-ui-inputs/<full-sha>/pinned/<branch>; bundle imports from START-HERE.md use refs/okiri-ui-inputs/bundle/<short-name>. Both resolve the manifest object IDs. Verify SHAs before using them.

## Verification pointers from the packaged source

Inspect test declarations and target membership after integration. Re-run selectors on the combined branch; the entries below describe available starting points.

- s12 includes testSmartSearchOpensCreatorProfilePlaysItemAndReturns and testSearchSourceArticleAndBack in OkiriUITests/OkiriUITests, plus SmartSearchModelTests, SmartSearchRankingTests and SourcePageTests. The backend includes backend/tools/pg-check/run_source_pages_check.sh.
- s07 includes OkiriUITests/ReaderSelectionUITests/testTapAndForwardAndReversePhraseDragOpenTheirGlosses, ContextualLibraryFlowTests, LibraryMediaReturnTests and ReadCaptureTests.
- s01 includes LearnerJourneyTests, ScopedLearnerHistoryReadsTests and QualifiedPlacementFlowTests, including replacement/withdrawal for the same target and collisions across targets. s02 includes FollowsTests and its feed simulation/regression tools.
- s08 includes WorkspaceContextTests, covering account, class, target, grant and restored routes. Its PostgreSQL school bridge helper is backend/tools/pg-check/run_school_classroom_bridge_check.sh.
- s10 includes WorkspaceNavigationTests, including delayed first-class open and revoked-route relaunch. Its signed-in classroom journey supports CLASSROOM_SIGNED_IN_CASE=joins in backend/tools/classroom-check/run_signed_in_journey.sh, and backend/tools/pg-check/run_classroom_join_check.sh covers the join contract.
- main includes ios/tools/linuxbuild/run.sh and ios/tools/foundation_lint.py, import_lint.py, language_lint.py and privacy_manifest_lint.py. The default iOS workflow is .github/workflows/ios-simulator.yml. Record precisely what it checks out and actually runs on the selected ref.

For archive integrity, CHECKSUMS.sha256 lists SHA-256 digests of every other member of this kit. You can run sha256sum -c CHECKSUMS.sha256 from the extracted directory. The packaging session checked portability and Git inputs. Native integration and product acceptance belong to the implementation session.
