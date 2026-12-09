import {
  audit,
  bad,
  type Body,
  conflict,
  deny,
  id,
  item,
  keys,
  recipient,
  scan,
  type Scope,
  staff,
  string,
  teacher,
  writeAllowed,
} from "./scope.ts";

async function thread(s: Scope, threadId: string) {
  const [t] = await s
    .tx`select t.* from school.social_current_threads t where t.class_id=${s.classId} and t.id=${threadId}
    and (${staff(s)} or (t.student_grant=${s.grantId} and exists(
      select 1 from school.social_messages first_msg where first_msg.class_id=t.class_id and first_msg.thread_id=t.id
      and first_msg.id=t.id and first_msg.from_staff and first_msg.state='published' and first_msg.deliver_at<=clock_timestamp())))`;
  if (!t) deny();
  return t;
}
async function visibleMessages(s: Scope, threadId: string) {
  const rows = await s.tx`select m.id,m.text,m.from_staff as "fromStaff",
    case when m.state='published' and m.deliver_at>clock_timestamp() then 'queued' else m.state end as state,
    m.created_at as "createdAt",m.item_id,m.revision
    from school.social_messages m join school.class_memberships a on a.id=m.author_grant and a.class_id=m.class_id
    join lateral school.roster_grants(a.actor_id,m.from_staff,clock_timestamp()) g on g.grant_id=a.id and g.access='current'
    where m.class_id=${s.classId} and m.thread_id=${threadId}
      and (${staff(s)} or (${
    s.role === "student"
  } and m.author_grant=${s.grantId}) or (m.state='published' and m.deliver_at<=clock_timestamp()))
    order by m.created_at desc,m.id desc limit 100`;
  return await Promise.all(
    rows.reverse().map(async ({ item_id, revision, ...row }) => {
      const attachment = s.attachments && item_id ? await item(s, item_id, revision) : null;
      return { ...row, attachment };
    }),
  );
}
async function writeMessage(s: Scope, b: Body, starting: boolean) {
  keys(
    b,
    "id",
    starting ? "studentId" : "threadId",
    "text",
    "itemId",
    "revision",
  );
  if ((starting && !teacher(s)) || (!teacher(s) && s.role !== "student")) {
    deny();
  }
  await writeAllowed(s);
  const messageId = id(b.id), threadId = starting ? messageId : id(b.threadId);
  const t = starting ? null : await thread(s, threadId);
  const studentId = starting ? id(b.studentId) : t!.student_id;
  const target = await recipient(s, studentId);
  if (!target.time_zone || (t && t.student_grant !== target.grant_id)) deny();
  const text = string(b.text, 2000);
  const itemId = b.itemId === undefined ? null : string(b.itemId, 128);
  const revision = b.revision === undefined ? null : string(b.revision, 128);
  if ((itemId === null) !== (revision === null)) bad();
  if (itemId && (!s.attachments || !await item(s, itemId, revision!))) deny();
  const [prior] = await s
    .tx`select m.*,t.student_grant from school.social_messages m join school.social_threads t
    on t.class_id=m.class_id and t.id=m.thread_id where m.class_id=${s.classId} and m.id=${messageId}`;
  if (prior) {
    if (
      prior.author_grant !== s.grantId || prior.thread_id !== threadId ||
      prior.student_grant !== target.grant_id ||
      prior.text !== text || prior.item_id !== itemId ||
      prior.revision !== revision
    ) conflict();
    if (prior.state !== "held") {
      return {
        id: messageId,
        threadId,
        state: prior.state === "published" && prior.deliver_at.getTime() > Date.now() ? "queued" : prior.state,
      };
    }
  }
  if (starting && !prior) {
    await s
      .tx`insert into school.social_threads(class_id,id,student_id,student_grant,teacher_grant)
      values(${s.classId},${threadId},${studentId},${target.grant_id},${s.grantId})`;
  }
  const state = await scan(s, text, true);
  const [message] = await s
    .tx`with local_time as (select clock_timestamp() at time zone ${target.time_zone} as wall)
    insert into school.social_messages(class_id,id,thread_id,author_grant,text,from_staff,state,deliver_at,item_id,revision)
    select ${s.classId},${messageId},${threadId},${s.grantId},${text},${teacher(s)},${state},
      case when not ${teacher(s)} then clock_timestamp()
        when wall::time < time '07:00' then (wall::date+time '07:00') at time zone ${target.time_zone}
        when wall::time >= time '21:00' then (wall::date+1+time '07:00') at time zone ${target.time_zone}
        else clock_timestamp() end,${itemId},${revision} from local_time
    on conflict(class_id,id) do update set state=excluded.state,deliver_at=excluded.deliver_at
      where school.social_messages.state='held' and school.social_messages.author_grant=excluded.author_grant
    returning state,deliver_at>clock_timestamp() as queued`;
  if (!message) conflict();
  await audit(s, prior ? "rescan_message" : starting ? "start_thread" : "write_message", messageId);
  return {
    id: messageId,
    threadId,
    state: state === "published" && message.queued ? "queued" : state,
  };
}
export async function messages(s: Scope, b: Body) {
  if (!s.messagingEnabled || !s.messagingAllowed) deny();
  if (b.action === "startThread" || b.action === "reply") {
    return await writeMessage(s, b, b.action === "startThread");
  }
  if (b.action === "listThreads") {
    keys(b);
    const threads = await s
      .tx`select t.id,t.student_id as "studentId",coalesce(i.display_name,'Student '||
        left(md5(t.class_id::text||t.student_id::text),6)) as "studentLabel"
      from school.social_current_threads t left join school.discussion_identities i on i.class_id=t.class_id and i.actor_id=t.student_id
      where t.class_id=${s.classId} and (${staff(s)} or (t.student_grant=${s.grantId}
        and exists(select 1 from school.social_messages m where m.class_id=t.class_id and m.thread_id=t.id and m.id=t.id
        and m.from_staff and m.state='published' and m.deliver_at<=clock_timestamp())))
      order by (select max(created_at) from school.social_messages m where m.class_id=t.class_id and m.thread_id=t.id) desc,t.id limit 100`;
    if (staff(s)) await audit(s, "list_threads");
    return { threads };
  }
  if (b.action === "listMessages" || b.action === "parentCopies") {
    keys(b, "threadId");
    const threadId = id(b.threadId);
    await thread(s, threadId);
    if (staff(s) || s.role === "parent") {
      await audit(
        s,
        s.role === "parent" ? "read_parent_copy" : "read_messages",
        threadId,
      );
    }
    return { messages: await visibleMessages(s, threadId) };
  }
  if (b.action === "reportMessage") {
    keys(b, "messageId");
    const messageId = id(b.messageId);
    const [m] = await s
      .tx`select thread_id,author_grant from school.social_messages where class_id=${s.classId} and id=${messageId}
      and (${staff(s)} or (state='published' and deliver_at<=clock_timestamp()))`;
    if (!m || m.author_grant === s.grantId) deny();
    await thread(s, m.thread_id);
    await s
      .tx`insert into school.social_message_reports(class_id,message_id,reporter_grant)
      values(${s.classId},${messageId},${s.grantId}) on conflict do nothing`;
    return { reported: true };
  }
  if (!staff(s)) deny();
  if (b.action === "messageIncidents") {
    keys(b);
    const incidents = await s
      .tx`select m.id,m.thread_id as "threadId",m.state,count(r.message_id)::int as reports
      from school.social_messages m left join school.social_message_reports r on r.class_id=m.class_id and r.message_id=m.id
      where m.class_id=${s.classId} group by m.class_id,m.id having count(r.message_id)>0 or m.state in ('held','declined')
      order by m.created_at desc limit 100`;
    await audit(s, "review_incidents");
    return { incidents };
  }
  keys(b, "messageId");
  const messageId = id(b.messageId);
  const rows = await s
    .tx`update school.social_messages set state='declined' where class_id=${s.classId} and id=${messageId} returning id`;
  if (!rows.length) deny();
  await audit(s, "remove_message", messageId);
  return { removed: true };
}
