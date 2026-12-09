# Disposable family integration check

Run `backend/tools/family-local-check/run.sh` from the Session 08 worktree.
The host needs Docker, Git, curl, and npm. The runner starts two independent PostgreSQL 17
containers and Supabase GoTrue v2.177.0 on ephemeral loopback ports and uses Deno 2.9.6.
It reads the pinned Session 09 consumer from the local Git object store. Pass a consumer
revision as the first argument to exercise a different revision.

The check logs in through GoTrue and uses authenticated, distinct database roles for Main
and Kids. It uses an expiring synthetic proof and one synthetic device credential.
The fixtures, schema, and local endpoints exist only for the duration of the run.

The test exercises the family and consent HTTP handlers and Session 09's `parent_summary`
handler. It checks pre-consent denial, Kids confirmation before profile creation, a fault
after the second Kids profile commits but before its Main pointer activates, rerunning the
request after restarting the HTTP listener, and two independent summaries from one device.
It also checks selected teacher-role and wrong-workspace denials. Pairing is denied
while the Main seat is pending and while removal is pending after an injected Kids
purge interruption. The other child's summary remains available while removal retries.
