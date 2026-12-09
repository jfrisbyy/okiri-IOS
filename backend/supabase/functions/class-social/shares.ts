import { audit, bad, type Body, conflict, deny, id, item, keys, recipient, type Scope, staff, string, writeAllowed } from "./scope.ts";

export async function socialRecipients(s: Scope) {
  if ((!staff(s) || !s.messagingEnabled) && s.sharesMode === "off") deny();
  const recipients = await s
    .tx`select m.actor_id as id,coalesce(i.display_name,'Student '||left(md5(m.class_id::text||m.actor_id::text),6)) as label
    from school.class_memberships m join lateral school.roster_grants(m.actor_id,false,clock_timestamp()) g on g.grant_id=m.id and g.access='current'
    left join school.discussion_identities i on i.class_id=m.class_id and i.actor_id=m.actor_id
    left join school.social_share_preferences pref on pref.grant_id=m.id
    where m.class_id=${s.classId} and g.role='student' and m.actor_id<>${s.accountId}
      and (g.age_band='18_plus' or (g.age_band='13_17' and ${s.teenAllowed}))
      and (${staff(s) && s.messagingEnabled} or coalesce(pref.receiving,true))
      and not exists(select 1 from school.discussion_blocks d where d.class_id=m.class_id and
        ((d.blocked_id=m.actor_id and d.blocker_id=${s.accountId}) or (d.blocker_id=m.actor_id and d.blocked_id=${s.accountId})))
    order by label,id limit 500`;
  return { recipients };
}
export async function shares(s: Scope, b: Body) {
  if (b.action === "sendableItems") {
    keys(b);
    if ((!s.attachments || !s.messagingEnabled) && s.sharesMode === "off") deny();
    const items = await s.tx`select item_id as "itemId",revision,title from school.discussion_library_items
      where class_id=${s.classId} and org_id=${s.orgId} and language=${s.language}
        and 'send'=any(allowed_uses) and withdrawn_at is null order by title,item_id limit 100`;
    return { items };
  }
  if (b.action === "receiveShares") {
    keys(b, "enabled");
    if (s.role !== "student" || typeof b.enabled !== "boolean") bad();
    await s
      .tx`insert into school.social_share_preferences(grant_id,receiving) values(${s.grantId},${b.enabled})
      on conflict(grant_id) do update set receiving=excluded.receiving`;
    return { receiving: b.enabled };
  }
  if (b.action === "sendItem") {
    keys(b, "id", "studentId", "itemId", "revision");
    const sendId = id(b.id),
      studentId = id(b.studentId),
      itemId = string(b.itemId, 128),
      revision = string(b.revision, 128);
    if (
      !s.sharesAllowed || s.sharesMode === "off" || s.accountId === studentId ||
      (s.role === "student" && !s.studentPosting)
    ) deny();
    await writeAllowed(s);
    const target = await recipient(s, studentId);
    const [restricted] = await s
      .tx`select 1 from school.social_share_preferences where grant_id=${target.grant_id} and not receiving
      union all select 1 from school.discussion_blocks where class_id=${s.classId} and
        ((blocker_id=${studentId} and blocked_id=${s.accountId}) or (blocker_id=${s.accountId} and blocked_id=${studentId})) limit 1`;
    if (restricted || !await item(s, itemId, revision)) deny();
    const [prior] = await s
      .tx`select * from school.social_sends where class_id=${s.classId} and id=${sendId}`;
    if (prior) {
      if (
        prior.sender_grant !== s.grantId ||
        prior.recipient_grant !== target.grant_id || prior.item_id !== itemId ||
        prior.revision !== revision
      ) conflict();
    } else {
      await s
        .tx`insert into school.social_sends(class_id,id,sender_grant,recipient_grant,item_id,revision)
        values(${s.classId},${sendId},${s.grantId},${target.grant_id},${itemId},${revision})`;
      await audit(s, "send_item", sendId);
    }
    return { id: sendId };
  }
  keys(b);
  const [pref] = await s
    .tx`select receiving from school.social_share_preferences where grant_id=${s.grantId}`;
  const receiving = pref?.receiving ?? true;
  if (!s.sharesAllowed || s.sharesMode === "off") {
    return { shares: [], receiving };
  }
  const shared = await s
    .tx`select x.id,i.title,x.item_id as "itemId",x.revision,
    a.actor_id as "senderId",r.actor_id as "recipientId",x.created_at as "createdAt",
    coalesce(si.display_name,case when a.role='student' then 'Student ' else 'Teacher ' end ||
      left(md5(x.class_id::text||a.actor_id::text),6)) as "senderLabel",
    coalesce(ri.display_name,'Student ' || left(md5(x.class_id::text||r.actor_id::text),6)) as "recipientLabel"
    from school.social_sends x join school.class_memberships a on a.id=x.sender_grant and a.class_id=x.class_id
    join lateral school.roster_grants(a.actor_id,a.role in ('teacher','co_teacher'),clock_timestamp()) sg on sg.grant_id=a.id and sg.access='current'
    join school.class_memberships r on r.id=x.recipient_grant and r.class_id=x.class_id
    join lateral school.roster_grants(r.actor_id,false,clock_timestamp()) rg on rg.grant_id=r.id and rg.access='current'
    join school.discussion_library_items i on i.class_id=x.class_id and i.org_id=${s.orgId} and i.language=${s.language}
      and i.item_id=x.item_id and i.revision=x.revision and 'send'=any(i.allowed_uses) and i.withdrawn_at is null
    left join school.discussion_identities si on si.class_id=x.class_id and si.actor_id=a.actor_id
    left join school.discussion_identities ri on ri.class_id=x.class_id and ri.actor_id=r.actor_id
    left join school.social_share_preferences p on p.grant_id=r.id
    where x.class_id=${s.classId} and (sg.role <> 'student' or sg.age_band='18_plus' or ${s.teenAllowed})
    and (rg.age_band='18_plus' or ${s.teenAllowed}) and (${staff(s)} or (coalesce(p.receiving,true)
       and (x.recipient_grant=${s.grantId} or x.sender_grant=${s.grantId} or ${s.sharesMode === "class"})))
    and not exists(select 1 from school.discussion_blocks d where d.class_id=x.class_id and
      ((d.blocker_id=${s.accountId} and d.blocked_id in (a.actor_id,r.actor_id)) or (d.blocker_id=r.actor_id and d.blocked_id=a.actor_id)))
    order by x.created_at desc,x.id limit 100`;
  if (staff(s)) await audit(s, "read_sends");
  return { shares: shared, receiving };
}
