# Family backend handoff

`handleFamily` is a V1 request handler with injectable Main, Kids, and adult authentication ports.
A family seat policy supplies trusted adult and child capacity. Current membership, the child
pointer, and the Kids consent determine parent access.

Before provisioning, create a random lowercase UUIDv4 child reference and obtain the Kids consent
for that reference, family, and signed-in parent. Example request body:

```json
{
  "v": 1,
  "action": "provision_child",
  "role": "parent",
  "familyId": "b3a67542-617a-4e69-a958-fae0164b3636",
  "childRef": "1f9ba4e2-c664-4dc2-9aef-38f4e54e1af0",
  "profile": {"nickname": "Maple", "avatar": "fox", "band": "7-9", "languages": ["fr"]}
}
```

The response includes `familyId`, `childRef`, and `role: "parent"`. Retain the exact request for
retries. On a retryable 503, use the same reference and payload. Main counts pending reservations
toward capacity, and a retry can finish its existing reservation at the limit. Kids creates at most
one profile per scoped reference. Main publishes the active pointer only after Kids confirms the
profile. HTTP 403 denies the requested parent scope, 409 `seat_limit` indicates exhausted capacity,
and 409 `child_ref_retired` requires a new reference and consent for a new child relationship.

S9 can pass the authenticated actor, family ID, and selected child reference to
`authorizeFamilyChild` for a current decision. Kids operations recheck consent while reading or
writing. The summary request takes the same family ID and child reference with
`action: "child_summary"`. It returns only the requested child's `summary`, in the one parent-summary
contract (`KidsParentProgressSummary`, `_shared/kids_parent_controls.ts`): minutes today, days active
this week, words proven, songs learned, stories finished and minutes by day. Use the selected reference on each request when switching siblings.

For Kids family consent withdrawal, send `action: "remove_child"` with `v: 1`, `role: "parent"`,
and the exact `familyId` and `childRef`. The linked parent can withdraw. Main atomically denies
the scope and records its pending purge. The handler returns `{v: 1, familyId, childRef, status:
"finishing"}` with HTTP 202 while cleanup is pending, or `status: "deleted"` with HTTP 200 once
both stores confirm completion. Retry with the same reference. The trusted scheduler enumerates
Main families with pending removals and calls `resumeKidsRevocations` with each family ID. Main
keeps the seat reserved until the Kids purge commits and the Main seat is reconciled.

| Store | Learner-bearing state and disposition |
| --- | --- |
| Main family | The family member and parent IDs, scoped child reference, reservation and pending pointer are Main state. Keep a pending reference until cleanup commits. A retired reference prevents delayed provisioning from reactivating it. Removing an adult family member retires their family pointers and leaves Kids profiles in Kids. |
| Kids | The linked parent/learner consent receipts, device codes and bindings, profile, progress and aggregates are Kids state. The purge port authenticates the worker, revokes access and credentials for the exact child generation, erases family data, and persists replay protection. This operation is repeatable through interruption. |
| School | Roster grants are scoped to one class and role. Membership revocation ends that grant. School-held records and access audits follow the school retention policy and DPA. The school scope registry is in `user_data_registry_test.ts`. |
| Personal | Personal progress follows the learner's account deletion path. An adult account deletion ends login grants and removes Personal progress. |

Validate live Main scope and current Kids consent on every online Kids operation. An online denial
invalidates the device's matching context, cached lease and protected route as soon as observed.
A disconnected device can only use a previously approved, unexpired lease, until its expiry or
until it observes denial, whichever comes first. Restoration and queued writes require a fresh
server decision for their original workspace and target. The lease cap and device cleanup delivery
remain dependent on the production client and Kids configuration. On rollback, preserve denied
pointers and retired references and resume committed cleanup when service returns.

The pinned revision has no deployed family endpoint or Kids profile project connection. The
handler is verified with separate synthetic stores. Production wiring needs authenticated Main and
Kids adapters, atomic writes in each store, a Kids consent grant for the scoped reference, and a
durable way to find pending Main removals. Confirm Kids consent receipt and retired-reference
retention with the approved policy and school audit expiry with the applicable DPA.
