# Disposable family integration check

Run `backend/tools/family-local-check/run.sh` from this checkout. The host needs
Docker, Git, curl, and npm. The runner starts two independent PostgreSQL 17
containers and Supabase GoTrue v2.177.0 on ephemeral loopback ports and uses Deno
2.9.6. The fixtures, schema, and local endpoints exist only for the run.

GoTrue authenticates the parent and separate database roles connect to Main and
Kids. The real family and consent HTTP handlers use expiring synthetic proof and
device credentials. A local test-only Kids HTTP boundary uses the checkout's
family authority and stores per-child controls and aggregate records in Kids.

The check rejects a request with no stored consent proof before any seat or
profile is written. It also checks provisioning retry at capacity after a
listener restart and verifies separate records and settings for two siblings
linked on one device. Pending, removing, and removed seats deny the appropriate
pairing and data operations. A second restart during an interrupted removal
preserves denial and lets retry delete the intended child's Kids data while the
sibling's settings and records remain accessible.
