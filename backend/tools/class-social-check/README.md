# School classroom social journey

From the repository root, run the signed-in school services journey.

```sh
CLASSROOM_SIGNED_IN_CASE=school-services bash backend/tools/classroom-check/run_signed_in_journey.sh
```

The discussion journey also exercises the deployed social handler factory with real disposable PostgreSQL and GoTrue sessions, including staff TOTP. The fixture provisions only synthetic users, a school-owned capability row and a learner's verified IANA time zone. The default Edge entry has no scanner or safeguarding implementation. A held submission can be retried with its original ID and unchanged content after the school's checks become available.

The host sends `POST /functions/v1/class-social` with its session bearer token and `{v:1, classId, grantId, action, ...}`. The current roster grant identifies the actor, role, language and class. School provisioning sets feature limits in `school.social_policy`, separate from the teacher's `configure` action. Unprovisioned features stay unavailable. The current Kids roster provider excludes under-13 learners. Teen access requires the school's separate teen grant.

- **Polls.** A teacher creates two to four labeled options with stable UUIDs and a closing time inside the term. Learners can cast one immutable ballot per poll instance. Repeating the same choice is idempotent. All viewers see aggregate counts only after the close. Polls live separately from live sessions.
- **Messages.** Each thread begins with a staff message addressed to one current student enrollment. Replies use that same thread. Text and safeguarding checks run in both directions. A teacher's message submitted outside 07:00–21:00 in the recipient's time zone stays queued until 07:00. A missing time zone prevents submission. School-authorized, revision-bound items are the supported attachment. Staff access is logged. The school-admin record grant requires MFA. A verified parent can request copies of released messages under the school's active copy policy and unexpired teen enrollment link.
- **Sends.** `sendableItems` lists library entries currently approved for class sends. The recipient, sender and teachers can see a send in staff mode. Class mode adds classmates. Recipients can turn off receiving sends. Shelf and attachment reads recheck the current school, class, language, revision and use.
- **Retention.** The existing class moderation cleanup calls `school.purge_class_social`. School record holds override end-of-term deletion. The default data window is term end plus 30 days. Audit entries have a one-year window. Account deletion removes ballots and personal delivery preferences while preserving school records through their retention period.
