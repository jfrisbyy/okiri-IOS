# Live class verification

## Database assembly

The Live Class candidate uses school-services
`10a952afa645febe1a0c3537541061044e61a82d` and the native-ui reference
`76ed969b3183785b142bf8e4a137609aa10d99d3`.

| Filename | Source | Operation |
| --- | --- | --- |
| `0058_classroom_join_enrollment.sql` | school-services | Bind a verified redemption to its original enrollment grant |
| `0058_native_classroom_directory.sql` | native-ui | List only the signed-in learner's eligible active class grants |
| `0061_live_class.sql` | Live Class | Live session, display pairing and round state |

The two pinned 0058 files are unchanged. The disposable stack applies them
by complete filename, after their school prerequisites and before 0061.
A hosted migration stream with a single numeric key needs its existing
migration ledger reconciled before release. This branch exercises an isolated
database and makes no hosted ledger changes. Even migration slots remain
available for classroom social.

```sh
bash backend/tools/pg-check/run_combined_school_versions_check.sh
```

PostgreSQL 17 verified both operations on a fresh database. It then replayed
the two files with populated classrooms, one archived class, a revoked grant
and its replacement. The classroom and grant digests stayed identical. The
directory returned the replacement grant's class and the enrollment replay
passed again.

## Local replay

Run from the repository root with PostgreSQL 17 Docker images and Deno 2.9.6.
The signed-in journey creates its own GoTrue and PostgREST services, synthetic
staff and learners, and fresh local credentials. It removes the services at exit.

```sh
bash backend/tools/pg-check/run_live_class_check.sh
DENO_DIR=/tmp/okiri-live-deno bash backend/tools/live-class-check/run_signed_in.sh
```

To add the browser journey, install Playwright Core and Chromium separately,
and point the runner at the module and browser binaries if they are outside
their default locations. For example:

```sh
DENO_DIR=/tmp/okiri-live-deno \
LIVE_CLASS_BROWSER_RUNNER="$PWD/backend/tools/live-class-browser-check/run.sh" \
LIVE_PLAYWRIGHT_MODULE=/absolute/path/to/playwright-core/index.mjs \
LIVE_CHROMIUM=/usr/bin/chromium \
bash backend/tools/live-class-check/run_signed_in.sh
```

The browser replay signs in with a generated staff account, selects an
enrolled class and opens the separate projector window. The projector has
a bounded display credential, its opener is absent, and its URL fragment
is removed before fetching content. The two learner clients use separate
GoTrue sessions and the same class's live API. The browser fixture contains
an approved synthetic shared card and quizzes authored through the teacher
interface. Only fixture values travel through this replay.

Set `LIVE_BROWSER_CAPTURE_DIR` to capture corresponding staff and projector
frames. The runner masks the display code and only captures the synthetic
lesson. The two learner clients in this test exercise the normal API through
separate sessions. The frames show the two browser views.

For an authorized staff environment, refer to
[`web/teacher/README.md`](../web/teacher/README.md) for the separate teacher
server and projector pairing. The public site build does not serve this
route. In an iOS build with `OKIRI_SCHOOL_WORKSPACES`, sign in normally.
A teacher opens **Teach live** from the account menu, verifies the staff
session as needed, selects a class, starts or resumes, and pairs a second
display. A learner selects the verified class and opens **Join live class**.
Use an isolated or separately authorized school backend connected through
the usual app configuration. The Kids view adapter additionally requires
`OKIRI_KIDS_WORKSPACES` and a Kids-authorized enrollment. This branch has
no released Kids client shell.

## Timing and retention

The database accepts an answer through `closesAt + 1.5 seconds` inclusive.
An accepted answer gets exactly one receipt across devices. For speed scoring,
the first authorized projection starts the server's observation window for that
learner and grant. The server floors elapsed time to milliseconds and accepts
a client's elapsed claim within 750 ms below the observed time. The bonus uses
the observed duration in two-second buckets, starting at 30 and decreasing by
three per bucket. Correct answers earn 100 accuracy points. Missing observations
or claims outside the envelope use accuracy alone. Client clock claims cannot
improve the bonus for the same server receipt. Equal scores share a competition
rank. Participation time counts once for an accepted answer, bounded by the
observed interval and configured round duration. A reconnect reuses the first
projection. An invitation or idle room creates no participation credit.

Poll reveals contain aggregate counts for groups of at least two. Grades,
recognition and ranking eligibility come from graded rounds. Only checked,
source-revision-bound eligible responses qualify for class recognition.
Top individual boards use session-scoped pseudonyms. Teams with fewer than
two graded participants are suppressed. Raw option selections and observed
timing are erased at reveal. A duplicate-only receipt remains until the room
ends or is retired. The migration installs a five-minute cleanup job where
`pg_cron` is available. An active room has an eight-hour maximum, further
limited by the class term and host grant. Ended room data including permitted
aggregates and own scores is pruned after 30 days. On plain PostgreSQL, the
fixture invokes `school.live_class_prune` with a controlled clock as the
migration owner.

## Local evidence

| Tested commit | Runner | Observed result |
| --- | --- | --- |
| `d8c6dedf40cadcc45ee7aabb12c3ddb440313613` | PostgreSQL 17 combined school replay | Both pinned 0058 operations passed on fresh and populated databases. |
| `188fdfd77f29df53fc68606563e707e33c3825be` | PostgreSQL 17 with controlled clock and independent connections | Concurrent host transitions, duplicate votes, restart and replay on populated state passed. The inclusive grace boundary, stable option-ID grading, timing eligibility and ties, school policies and retention passed. |
| `188fdfd77f29df53fc68606563e707e33c3825be` | Deno 2.9.6, GoTrue 2.177.0, PostgREST 12.2.3, PostgreSQL 17 | Real TOTP, distinct enrolled classes, command race and restart, scoped stream withdrawal and revocation, durable snapshots, 40 concurrent authenticated learner streams and votes, adult/teen/Kids board limits, anonymous poll, exit ticket and projector expiry passed. |
| `188fdfd77f29df53fc68606563e707e33c3825be` | Chromium 156 and two authenticated learner HTTP clients on the same stack | Keyboard start, approved captioned card, poll, two quizzes, three exit questions, reveal and dismissal passed. A second projector had streams interrupted before close and after reveal, then displayed the revealed count from two-second polling. The primary projector used the real stream. Synthetic dual-view capture contains the masked staff view and restricted projector. |
| `188fdfd77f29df53fc68606563e707e33c3825be` | Node test shim and `node --test web/teacher/test.mjs` plus `node web/test.mjs` | 763 backend tests, three teacher web tests and seven public-site regressions passed. The teacher tests exercised stale delivery and fallback separately from the signed-in journey. |
| `df08fd7beb9610c846ed9ed52ad4665157b93387` | Swift 6.2 Linux with `OKIRI_SCHOOL_WORKSPACES` | 12 tests passed across LiveClass and WorkspaceContext, including gap and stale-sequence handling, scope changes and two-failure polling. The tested portable code is unchanged in the candidate. |
| `d8c6dedf40cadcc45ee7aabb12c3ddb440313613` | Swift 6.2 Linux parser and iOS import, Foundation and privacy lints | Changed native files parsed with school and Kids flags. The three lints passed. SwiftUI execution needs Xcode. |

The final candidate changes only SwiftUI files after `188fdfd`. The verified
database, HTTP, browser and portable Swift paths are unchanged in that candidate.

## Verification still requiring another runner

| Path | Required acceptance |
| --- | --- |
| Native simulator | Build with the school capability on a macOS Xcode runner. Authenticate a teacher and two learners, exercise the normal account-menu host and roster banner through join and answer, switch classes during join, and verify background/reconnect, Leave and automatic dismissal on revocation. |
| Multiple devices and VoiceOver | Use a physical staff phone, a projector display and a separate student phone. Verify phone pairing, teacher and student reconnect, VoiceOver order and reduced-motion behavior on the normal routes. |
| Three-screen recording | Record the real laptop host, dedicated projector and enrolled iOS learner in the same room. The Chromium replay exercises actual browser routes and learner HTTP responses. |
| Kids native route | Mount the capability-gated adapter in an approved Kids shell and check trusted class entry, young learner timing and media presentation on a device. |
| Approved school source | Connect the school's source intake to `school.live_class_cards` and `school.live_class_questions`, load a currently approved edition, verify captions, then revoke it and verify removal from every client. The local fixture uses synthetic approved text and captions. |
| Approved picture/audio questions | Provide an authorized media adapter and checked question fixture with equivalent text/caption support. Exercise playback and withdrawal on projector and phone, including the Kids route. The current question projection renders text options and the shared card renders text and captions. |
| Hosted private transport | Check authorization, connection retention, stream resource usage, scheduled cleanup and the 40-client target on a separately authorized environment. |
