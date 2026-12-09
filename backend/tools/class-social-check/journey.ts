import type postgres from "npm:postgres@3.4.7";
import { deepStrictEqual, equal } from "node:assert/strict";
import { createSocialEndpoint } from "../../supabase/functions/class-social/runtime.ts";

type Actor = { id: string; token: string; baseToken: string };
type Input = {
  sql: postgres.Sql;
  classId: string;
  otherClassId: string;
  teacher: Actor;
  student: Actor;
  outsider: Actor;
};
export async function runSocialJourney(
  { sql, classId, otherClassId, teacher, student, outsider }: Input,
) {
  const [classroom] = await sql`select organization_id,target_language from public.classrooms where id=${classId}`;
  const [t] = await sql`select id from school.class_memberships where actor_id=${teacher.id} and class_id=${classId}`;
  const [a] = await sql`select id from school.class_memberships where actor_id=${student.id} and class_id=${classId}`;
  const [b] = await sql`select id from school.class_memberships where actor_id=${outsider.id} and class_id=${otherClassId}`;
  const teen = crypto.randomUUID(), itemId = "synthetic_social_library";
  const allowed = new Set([
    "Synthetic school question\nOui\nNon",
    "Synthetic teacher message",
    "Synthetic reply",
  ]);
  const endpoint = createSocialEndpoint({
    scanner: {
      checkText: (c, text) =>
        Promise.resolve(
          c === classId && allowed.has(text) ? "clear" : "uncertain",
        ),
    },
    safeguard: (c, text) => Promise.resolve(c === classId && allowed.has(text) ? "clear" : "blocked"),
  });
  const production = createSocialEndpoint();
  const request = async (
    actor: Actor,
    grantId: string,
    action: string,
    fields: Record<string, unknown> = {},
    defaultChecks = false,
    scope = classId,
  ) => {
    const response = await (defaultChecks ? production : endpoint)(
      new Request("http://127.0.0.1/functions/v1/class-social", {
        method: "POST",
        headers: {
          "content-type": "application/json",
          authorization: "Bearer " + actor.token,
        },
        body: JSON.stringify({
          v: 1,
          classId: scope,
          grantId,
          action,
          ...fields,
        }),
      }),
    );
    const value = await response.json();
    equal(response.headers.get("cache-control"), "no-store");
    return { status: response.status, value };
  };
  const expect = async (
    code: number,
    actor: Actor,
    grantId: string,
    action: string,
    fields: Record<string, unknown> = {},
  ) => {
    const result = await request(actor, grantId, action, fields);
    equal(result.status, code, action + " " + JSON.stringify(result));
    return result.value;
  };
  const id = () => crypto.randomUUID();
  const pollId = id(), option1 = id(), option2 = id();
  const options = [{ id: option1, label: "Oui" }, {
    id: option2,
    label: "Non",
  }];
  const threadId = id(),
    direct = {
      id: threadId,
      studentId: student.id,
      text: "Synthetic teacher message",
    };
  try {
    await sql`insert into school.social_policy(class_id,messaging_allowed,shares_allowed,polls_allowed,teen_social_allowed)
      values(${classId},true,true,true,false)`;
    await sql`insert into school.social_delivery_profiles(grant_id,time_zone)
      select ${a.id},name from pg_timezone_names where extract(hour from clock_timestamp() at time zone name)=12 limit 1`;
    await expect(
      404,
      { ...teacher, token: teacher.baseToken },
      t.id,
      "settings",
    );
    await expect(404, outsider, b.id, "listThreads");
    await expect(404, teacher, t.id, "startThread", direct);
    await expect(200, teacher, t.id, "configure", {
      messagingEnabled: true,
      sharesMode: "staff",
    });
    await expect(404, student, a.id, "startThread", {
      ...direct,
      id: id(),
      studentId: outsider.id,
    });
    const closesAt = new Date(Date.now() + 3600000).toISOString();
    const poll = {
      id: pollId,
      question: "Synthetic school question",
      options,
      closesAt,
    };
    await expect(400, teacher, t.id, "createPoll", {
      ...poll,
      options: options.slice(0, 1),
    });
    equal(
      (await expect(200, teacher, t.id, "createPoll", poll)).state,
      "published",
    );
    await expect(200, teacher, t.id, "createPoll", poll);
    const ballot = { pollId, optionId: option1 };
    await Promise.all([expect(200, student, a.id, "vote", ballot), expect(200, student, a.id, "vote", ballot)]);
    await expect(409, student, a.id, "vote", { pollId, optionId: option2 });
    const second = id();
    await expect(200, teacher, t.id, "createPoll", { ...poll, id: second });
    let polls = (await expect(200, student, a.id, "listPolls")).polls;
    equal(polls.find((p: { id: string }) => p.id === second).myOptionId, null);
    equal(
      polls.find((p: { id: string }) => p.id === pollId).options[0].votes,
      undefined,
    );
    await sql`update school.social_polls set closes_at=clock_timestamp()-interval '1 second' where class_id=${classId} and id=${pollId}`;
    polls = (await expect(200, student, a.id, "listPolls")).polls;
    deepStrictEqual(
      polls.find((p: { id: string }) => p.id === pollId).options.map((
        o: { votes: number },
      ) => o.votes),
      [1, 0],
    );
    const held = await request(teacher, t.id, "startThread", {
      ...direct,
      id: id(),
    }, true);
    equal(held.status, 200);
    equal(held.value.state, "held");
    equal((await expect(200, student, a.id, "listThreads")).threads.length, 0);
    equal(
      (await expect(200, teacher, t.id, "startThread", direct)).state,
      "published",
    );
    const reply = { id: id(), threadId, text: "Synthetic reply" };
    await expect(200, student, a.id, "reply", reply);
    await expect(200, student, a.id, "reply", reply);
    equal(
      (await expect(200, teacher, t.id, "listMessages", { threadId })).messages
        .length,
      2,
    );
    await expect(200, student, a.id, "reportMessage", { messageId: threadId });
    equal(
      (await expect(200, teacher, t.id, "messageIncidents")).incidents.some((
        r: { id: string },
      ) => r.id === threadId),
      true,
    );
    const [log] =
      await sql`select count(*)::int as n from school.social_audit where class_id=${classId} and action='read_messages' and actor_id=${teacher.id}`;
    equal(log.n, 1);
    await sql`update school.social_delivery_profiles set time_zone=(select name from pg_timezone_names
      where extract(hour from clock_timestamp() at time zone name)=23 limit 1) where grant_id=${a.id}`;
    const queuedId = id();
    equal(
      (await expect(200, teacher, t.id, "startThread", {
        ...direct,
        id: queuedId,
      })).state,
      "queued",
    );
    equal((await expect(200, student, a.id, "listThreads")).threads.length, 1);
    await expect(200, teacher, t.id, "configure", {
      messagingEnabled: false,
      sharesMode: "staff",
    });
    await expect(404, student, a.id, "listMessages", { threadId });
    await expect(404, student, a.id, "reply", { ...reply, id: id() });
    await expect(200, teacher, t.id, "configure", {
      messagingEnabled: true,
      sharesMode: "staff",
    });
    await sql`insert into school.class_memberships(id,class_id,actor_id,role,age_band) values(${teen},${classId},${outsider.id},'student','13_17')`;
    await expect(404, outsider, teen, "listPolls");
    await sql`update school.social_policy set teen_social_allowed=true where class_id=${classId}`;
    await expect(200, outsider, teen, "listPolls");
    await expect(404, outsider, teen, "listMessages", { threadId });
    await sql`insert into school.discussion_library_items(class_id,org_id,item_id,revision,title,language,allowed_uses)
      values(${classId},${classroom.organization_id},${itemId},'r1','Synthetic class item',${classroom.target_language},array['send'])`;
    const childThread = id();
    await sql`insert into school.social_delivery_profiles(grant_id,time_zone)
      select ${teen},name from pg_timezone_names where extract(hour from clock_timestamp() at time zone name)=12 limit 1`;
    await expect(200, teacher, t.id, "startThread", { ...direct, id: childThread, studentId: outsider.id });
    await expect(200, outsider, teen, "reply", { id: id(), threadId: childThread, text: "Synthetic reply" });
    await expect(404, student, teen, "parentCopies", { threadId: childThread });
    await sql`insert into school.social_parent_links(grant_id,parent_id,valid_until) values(${teen},${student.id},clock_timestamp()+interval '1 day')`;
    await expect(404, student, teen, "parentCopies", { threadId: childThread });
    await sql`update school.social_policy set parent_copies_allowed=true where class_id=${classId}`;
    equal((await expect(200, student, teen, "parentCopies", { threadId: childThread })).messages.length, 2);
    await sql`delete from school.social_parent_links where grant_id=${teen}`;
    await expect(404, student, teen, "parentCopies", { threadId: childThread });
    const [normalAttachment] = await sql`select item_attachments_allowed from school.social_policy where class_id=${classId}`;
    equal(normalAttachment.item_attachments_allowed, false);
    const attachment = { id: id(), threadId: childThread, text: "Synthetic reply", itemId, revision: "r1" };
    await expect(404, outsider, teen, "reply", attachment);
    await sql`update school.social_policy set item_attachments_allowed=true where class_id=${classId}`;
    await expect(200, outsider, teen, "reply", attachment);
    const attached = (await expect(200, teacher, t.id, "listMessages", { threadId: childThread })).messages;
    equal(attached.find((m: { id: string }) => m.id === attachment.id).attachment.title, "Synthetic class item");
    const send = { id: id(), studentId: outsider.id, itemId, revision: "r1" };
    await expect(200, student, a.id, "sendItem", send);
    await expect(200, student, a.id, "sendItem", send);
    equal((await expect(200, outsider, teen, "shelf")).shares.length, 1);
    await expect(200, outsider, teen, "receiveShares", { enabled: false });
    await expect(404, student, a.id, "sendItem", { ...send, id: id() });
    equal((await expect(200, outsider, teen, "shelf")).shares.length, 0);
    await expect(200, outsider, teen, "receiveShares", { enabled: true });
    await sql`update school.discussion_library_items set revision='r2' where class_id=${classId} and item_id=${itemId}`;
    equal((await expect(200, outsider, teen, "shelf")).shares.length, 0);
    await expect(404, student, a.id, "sendItem", { ...send, id: id() });
    const withdrawn = (await expect(200, teacher, t.id, "listMessages", { threadId: childThread })).messages;
    equal(withdrawn.find((m: { id: string }) => m.id === attachment.id).attachment, null);
    await sql`update school.class_memberships set age_band='under_13' where id=${teen}`;
    await expect(404, outsider, teen, "listPolls");
    await expect(404, outsider, teen, "listThreads");
    const replacement = id();
    const rollback = Error("discard synthetic retention/re-enrollment changes");
    try {
      await sql.begin(async (tx) => {
        await tx`update school.class_memberships set revoked_at=clock_timestamp() where id=${teen}`;
        await tx`insert into school.class_memberships(id,class_id,actor_id,role,age_band) values(${replacement},${classId},${outsider.id},'student','13_17')`;
        const old = await tx`select * from school.social_current_threads where class_id=${classId} and id=${childThread}`;
        equal(old.length, 0);
        await tx`update public.classrooms set term_starts_at=clock_timestamp()-interval '65 days',
          term_ends_at=clock_timestamp()-interval '45 days' where id=${classId}`;
        await tx`update school.social_policy set records_hold=true where class_id=${classId}`;
        const [held] = await tx`select school.purge_class_social(${classId}) as count`;
        equal(held.count, 0);
        await tx`update school.social_policy set records_hold=false where class_id=${classId}`;
        const [purged] = await tx`select school.purge_class_social(${classId}) as count`;
        equal(purged.count > 0, true);
        const [remaining] = await tx`select count(*)::int as n from school.social_messages where class_id=${classId}`;
        equal(remaining.n, 0);
        throw rollback;
      });
    } catch (error) {
      if (error !== rollback) throw error;
    }
    const adminGrant = id();
    try {
      await sql`insert into school.org_memberships(id,org_id,actor_id,role) values(${adminGrant},${classroom.organization_id},${teacher.id},'school_admin')`;
      await expect(404, { ...teacher, token: teacher.baseToken }, adminGrant, "listMessages", { threadId });
      equal((await expect(200, teacher, adminGrant, "listMessages", { threadId })).messages.length, 2);
      await expect(404, teacher, adminGrant, "startThread", { ...direct, id: id() });
    } finally {
      await sql`delete from school.org_memberships where id=${adminGrant}`;
    }
    await expect(200, teacher, t.id, "removeMessage", { messageId: threadId });
    equal((await expect(200, student, a.id, "listThreads")).threads.length, 0);
    console.log(
      "PASS class-social: staff MFA, poll instances and duplicate ballots, held scanner, messages, quiet hours, verified teen permissions, visible sends and opt-out, records audit",
    );
  } finally {
    for (
      const table of [
        "social_messages",
        "social_threads",
        "social_polls",
        "social_audit",
        "social_sends",
        "social_settings",
        "social_policy",
      ]
    ) {
      await sql`delete from school.${sql(table)} where class_id=${classId}`;
    }
    await sql`delete from school.social_parent_links where grant_id=${teen}`;
    await sql`delete from school.social_delivery_profiles where grant_id in (${a.id},${teen})`;
    await sql`delete from school.discussion_library_items where class_id=${classId} and item_id=${itemId}`;
    await sql`delete from school.social_share_preferences where grant_id=${teen}`;
    await sql`delete from school.class_memberships where id=${teen}`;
  }
}
