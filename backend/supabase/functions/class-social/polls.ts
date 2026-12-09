import { bad, type Body, conflict, deny, id, keys, scan, type Scope, staff, string, teacher, writeAllowed } from "./scope.ts";

type Option = { id: string; label: string };
export function pollOptions(value: unknown): Option[] {
  if (!Array.isArray(value) || value.length < 2 || value.length > 4) bad();
  const options = value.map((o) => {
    if (
      !o || typeof o !== "object" ||
      Object.keys(o).some((k) => k !== "id" && k !== "label")
    ) bad();
    return { id: id(o.id), label: string(o.label, 160) };
  });
  if (
    new Set(options.map((o) => o.id)).size !== options.length ||
    new Set(options.map((o) => o.label.trim())).size !== options.length
  ) bad();
  return options;
}
export async function polls(s: Scope, b: Body) {
  if (!s.pollsAllowed || s.role === "school_admin") deny();
  const { tx, classId, grantId, accountId } = s;
  if (b.action === "createPoll") {
    keys(b, "id", "question", "options", "closesAt");
    const pollId = id(b.id),
      question = string(b.question, 500),
      options = pollOptions(b.options);
    const date = Date.parse(string(b.closesAt, 40));
    if (!Number.isFinite(date)) bad();
    if (!teacher(s)) deny();
    await writeAllowed(s);
    const closesAt = new Date(date);
    const [old] = await tx`select id,author_grant,question,options,closes_at,state from school.social_polls
      where class_id=${classId} and id=${pollId}`;
    if (old) {
      if (
        old.author_grant !== grantId || old.question !== question ||
        old.closes_at.getTime() !== date ||
        old.options.length !== options.length || options.some((o, i) => o.id !== old.options[i].id || o.label !== old.options[i].label)
      ) {
        conflict();
      }
      if (old.state !== "held") return { id: pollId, state: old.state };
    }
    const [allowed] = await tx`select 1 from public.classrooms where id=${classId} and
      clock_timestamp()<${closesAt} and ${closesAt}<=term_ends_at`;
    if (!allowed) bad();
    const state = await scan(
      s,
      [question, ...options.map((o) => o.label)].join("\n"),
      false,
    );
    await tx`insert into school.social_polls(class_id,id,author_grant,question,options,closes_at,state)
      values(${classId},${pollId},${grantId},${question},${
      tx.json(options)
    },${closesAt},${state}) on conflict(class_id,id) do update set state=excluded.state
      where school.social_polls.state='held' and school.social_polls.author_grant=excluded.author_grant`;
    return { id: pollId, state };
  }
  if (b.action === "vote") {
    keys(b, "pollId", "optionId");
    if (s.role !== "student") deny();
    const pollId = id(b.pollId), optionId = id(b.optionId);
    await writeAllowed(s);
    const [poll] = await tx`select p.options,clock_timestamp()>=p.closes_at as closed
      from school.social_polls p join school.class_memberships m on m.id=p.author_grant
      join lateral school.roster_grants(m.actor_id,true,clock_timestamp()) g on g.grant_id=m.id and g.access='current'
      where p.class_id=${classId} and p.id=${pollId} and p.state='published'
      and not exists(select 1 from school.discussion_blocks d where d.class_id=p.class_id
        and d.blocker_id=${accountId} and d.blocked_id=m.actor_id)`;
    if (!poll || !poll.options.some((o: Option) => o.id === optionId)) deny();
    const [ballot] = await tx`select grant_id,option_id from school.social_ballots where class_id=${classId}
      and poll_id=${pollId} and learner_id=${accountId}`;
    if (ballot) {
      if (ballot.grant_id !== grantId || ballot.option_id !== optionId) {
        conflict();
      }
    } else {
      if (poll.closed) conflict();
      await tx`insert into school.social_ballots(class_id,poll_id,learner_id,grant_id,option_id)
        values(${classId},${pollId},${accountId},${grantId},${optionId})`;
    }
    return { pollId, optionId };
  }
  keys(b);
  const rows = await tx`select p.id,p.question,p.options,p.closes_at,p.state,p.closes_at<=clock_timestamp() as closed,
    (select option_id from school.social_ballots b where b.class_id=p.class_id and b.poll_id=p.id and b.grant_id=${grantId}) as choice,
    case when p.closes_at<=clock_timestamp() then
      (select jsonb_object_agg(a.option_id,a.total) from
       (select b.option_id,count(*) as total from school.social_ballots b where b.class_id=p.class_id and b.poll_id=p.id group by b.option_id) a)
    end as counts from school.social_polls p join school.class_memberships m on m.id=p.author_grant
    join lateral school.roster_grants(m.actor_id,true,clock_timestamp()) g on g.grant_id=m.id and g.access='current'
    where p.class_id=${classId} and (p.state='published' or (${staff(s)} and p.author_grant=${grantId}))
    and not exists(select 1 from school.discussion_blocks d where d.class_id=p.class_id and d.blocker_id=${accountId} and d.blocked_id=m.actor_id)
    order by p.created_at desc,p.id desc limit 100`;
  return {
    polls: rows.map((p) => ({
      id: p.id,
      question: p.question,
      state: p.state,
      closesAt: p.closes_at,
      closed: p.closed,
      myOptionId: p.choice,
      options: p.options.map((o: Option) => ({
        ...o,
        ...(p.closed ? { votes: Number(p.counts?.[o.id] ?? 0) } : {}),
      })),
    })),
  };
}
