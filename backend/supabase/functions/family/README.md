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
`action: "child_summary"`. It returns only the requested child's minutes, sessions, and proven
item count. Use the selected reference on each request when switching siblings.

Linked-parent removal journals the scoped reference and denies access in one Main write. A trusted
worker completes the seat removal after Kids confirms its purge and durable tombstone. Removing
an adult family member retires their family pointers and leaves Kids profiles in the Kids store.

The pinned revision has no deployed family endpoint or Kids profile project connection. The
handler is verified with separate synthetic stores. Production wiring needs authenticated Main and
Kids adapters, atomic writes in each store, and a Kids consent grant for the scoped reference.
