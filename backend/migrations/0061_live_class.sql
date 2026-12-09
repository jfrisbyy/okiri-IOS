-- Live class room state. Clients can call only the scoped projection/RPC.
begin;

create table if not exists school.live_class_kids_policy (
  class_id uuid primary key references public.classrooms(id) on delete cascade,
  enabled boolean not null default false,
  minimum_age smallint not null check (minimum_age between 4 and 17)
);

-- Written only by the approved source intake. A teacher draft cannot create
-- or extend clearance for an edition, a caption, or another class.
create table if not exists school.live_class_cards (
  class_id uuid not null references public.classrooms(id) on delete cascade,
  source_id text not null check (length(source_id) between 1 and 180),
  source_revision text not null check (length(source_revision) between 1 and 180),
  target_language text not null,
  policy_revision bigint not null,
  audience text not null check (audience in ('adult','teen','kids')),
  prompt text not null check (length(btrim(prompt)) between 1 and 1000),
  caption text not null check (length(btrim(caption)) between 1 and 4000),
  valid_until timestamptz not null check (isfinite(valid_until)),
  revoked_at timestamptz,
  primary key (class_id, source_id, source_revision)
);

-- Checked, source-revision-bound questions are the only recognition source.
create table if not exists school.live_class_questions (
  class_id uuid not null references public.classrooms(id) on delete cascade,
  source_id text not null check (length(source_id) between 1 and 180),
  source_revision text not null check (length(source_revision) between 1 and 180),
  target_language text not null,
  policy_revision bigint not null,
  audience text not null check (audience in ('adult','teen','kids')),
  kind text not null check (kind in ('quiz','exit')),
  prompt text not null,
  options jsonb not null,
  correct_option_id text not null,
  qualifies_for_recognition boolean not null default false,
  valid_until timestamptz not null check (isfinite(valid_until)),
  revoked_at timestamptz,
  primary key (class_id, source_id, source_revision)
);

create table if not exists school.live_class_sessions (
  id uuid primary key default gen_random_uuid(),
  class_id uuid not null references public.classrooms(id) on delete cascade,
  target_language text not null,
  policy_revision bigint not null,
  host_grant_id uuid not null references school.class_memberships(id) on delete cascade,
  start_command_id uuid not null,
  start_hash bytea not null,
  audience text not null check (audience in ('adult','teen','kids')),
  minimum_age smallint not null,
  scoring text not null check (scoring in ('accuracy','speed')),
  board text not null check (board in ('off','teams','individual')),
  board_alias_salt uuid not null default gen_random_uuid(),
  board_hash bytea,
  steps jsonb not null check (jsonb_typeof(steps) = 'array'),
  step_index integer not null default 0 check (step_index >= 0),
  step_unavailable boolean not null default false,
  phase text not null default 'lobby' check (phase in ('lobby','open','closed','revealed','ended')),
  sequence bigint not null default 1 check (sequence > 0),
  opened_at timestamptz,
  closes_at timestamptz,
  started_at timestamptz not null,
  expires_at timestamptz not null,
  ended_at timestamptz,
  unique (class_id, start_command_id)
);
create unique index if not exists live_class_one_active_room
on school.live_class_sessions(class_id) where phase <> 'ended';

create table if not exists school.live_class_commands (
  session_id uuid not null references school.live_class_sessions(id) on delete cascade,
  command_id uuid not null,
  grant_id uuid not null references school.class_memberships(id) on delete cascade,
  action text not null,
  expected_sequence bigint not null,
  primary key (session_id, command_id)
);

create table if not exists school.live_class_pairs (
  session_id uuid primary key references school.live_class_sessions(id) on delete cascade,
  grant_id uuid not null references school.class_memberships(id) on delete cascade,
  token_hash bytea not null,
  valid_until timestamptz not null
);

-- Once a round is scored, retain only the dedupe receipt until the room ends.
create table if not exists school.live_class_answers (
  session_id uuid not null references school.live_class_sessions(id) on delete cascade,
  step_id text not null,
  student_id uuid not null references auth.users(id) on delete cascade,
  grant_id uuid not null references school.class_memberships(id) on delete cascade,
  first_issued_at timestamptz,
  accepted boolean not null default false,
  option_id text,
  speed_points integer,
  participation_seconds integer,
  primary key (session_id, step_id, student_id)
);
create table if not exists school.live_class_results (
  session_id uuid not null references school.live_class_sessions(id) on delete cascade,
  step_id text not null,
  counts jsonb not null,
  primary key (session_id, step_id)
);
create table if not exists school.live_class_scores (
  session_id uuid not null references school.live_class_sessions(id) on delete cascade,
  student_id uuid not null references auth.users(id) on delete cascade,
  grant_id uuid not null references school.class_memberships(id) on delete cascade,
  points integer not null check (points >= 0),
  scored_round_count integer not null default 0 check (scored_round_count >= 0),
  recognition_count integer not null check (recognition_count >= 0),
  participation_seconds integer not null check (participation_seconds >= 0),
  primary key (session_id, student_id)
);

alter table school.live_class_kids_policy enable row level security;
alter table school.live_class_cards enable row level security;
alter table school.live_class_questions enable row level security;
alter table school.live_class_sessions enable row level security;
alter table school.live_class_commands enable row level security;
alter table school.live_class_pairs enable row level security;
alter table school.live_class_answers enable row level security;
alter table school.live_class_results enable row level security;
alter table school.live_class_scores enable row level security;
revoke all on school.live_class_kids_policy, school.live_class_cards, school.live_class_questions, school.live_class_sessions,
  school.live_class_commands, school.live_class_pairs, school.live_class_answers, school.live_class_results,
  school.live_class_scores from public, anon, authenticated, service_role;
grant select, insert, update, delete on school.live_class_kids_policy to service_role;
grant select, insert, update on school.live_class_cards, school.live_class_questions to service_role;

create or replace function school.live_class_keep_source_revision() returns trigger
language plpgsql set search_path = '' as $$
begin
  if (to_jsonb(new) - 'revoked_at' - 'valid_until') is distinct from (to_jsonb(old) - 'revoked_at' - 'valid_until')
     or (old.revoked_at is not null and new.revoked_at is distinct from old.revoked_at) then
    raise exception using errcode = '23514', message = 'issue_new_source_revision';
  end if;
  return new;
end
$$;
drop trigger if exists live_class_keep_source_revision on school.live_class_cards;
create trigger live_class_keep_source_revision before update on school.live_class_cards
  for each row execute function school.live_class_keep_source_revision();
drop trigger if exists live_class_keep_source_revision on school.live_class_questions;
create trigger live_class_keep_source_revision before update on school.live_class_questions
  for each row execute function school.live_class_keep_source_revision();

create or replace function school.live_class_audience(p_class public.classrooms, p_now timestamptz)
returns text language sql stable set search_path = '' as $$
  select case
    when p_class.grade not in ('higher_ed','adult_programme') then
      case when exists (select from school.live_class_kids_policy k where k.class_id = p_class.id and k.enabled)
           then 'kids' end
    when exists (
      select from school.class_memberships m
      where m.class_id = p_class.id and m.role = 'student' and m.age_band is distinct from '18_plus'
        and m.revoked_at is null and m.valid_from <= p_now and (m.valid_until is null or m.valid_until > p_now)
    ) then 'teen'
    else 'adult'
  end
$$;

create or replace function school.live_class_grant(
  p_class public.classrooms, p_actor uuid, p_claims jsonb, p_audience text, p_now timestamptz,
  p_staff boolean default false
) returns school.class_memberships language plpgsql set search_path = '' as $$
declare
  v_grant school.class_memberships;
begin
  select m.* into v_grant from school.class_memberships m
  where m.class_id = p_class.id and m.actor_id = p_actor and m.revoked_at is null
    and m.valid_from <= p_now and (m.valid_until is null or m.valid_until > p_now)
    and (
      (m.role in ('teacher','co_teacher') and p_claims->>'aal' = 'aal2')
      or (not p_staff and m.role = 'student' and (
         (p_audience <> 'kids' and m.age_band in ('13_17','18_plus'))
         or (p_audience = 'kids' and m.age_band in ('under_13','13_17')
             and p_claims #>> '{app_metadata,okiri_surface}' = 'kids')
      ))
    )
  order by case when m.role = 'student' then 0 else 1 end, m.id
  limit 1 for share of m;
  return v_grant;
end
$$;

create or replace function school.live_class_current_staff(p_class uuid, p_grant uuid, p_now timestamptz)
returns boolean language plpgsql set search_path = '' as $$
begin
  perform 1 from school.class_memberships m
    where m.class_id = p_class and m.id = p_grant and m.role in ('teacher','co_teacher')
      and m.revoked_at is null and m.valid_from <= p_now and (m.valid_until is null or m.valid_until > p_now)
    for share of m;
  return found;
end
$$;

create or replace function school.live_class_card(
  p_class public.classrooms, p_audience text, p_step jsonb, p_now timestamptz
) returns school.live_class_cards language plpgsql set search_path = '' as $$
declare
  v_card school.live_class_cards;
begin
  select a.* into v_card from school.live_class_cards a
  where a.class_id = p_class.id and a.target_language = p_class.target_language
    and a.policy_revision = p_class.policy_revision
    and a.source_id = p_step->>'sourceID' and a.source_revision = p_step->>'sourceRevision'
    and a.revoked_at is null and p_now < a.valid_until
    and case p_audience
      when 'adult' then true when 'teen' then a.audience in ('teen','kids') else a.audience = 'kids'
    end
  for share of a;
  return v_card;
end
$$;

create or replace function school.live_class_question(
  p_class public.classrooms, p_audience text, p_step jsonb, p_now timestamptz
) returns school.live_class_questions language plpgsql set search_path = '' as $$
declare
  v_question school.live_class_questions;
begin
  select q.* into v_question from school.live_class_questions q
  where q.class_id = p_class.id and q.target_language = p_class.target_language
    and q.policy_revision = p_class.policy_revision and q.kind = p_step->>'kind'
    and q.source_id = p_step->>'sourceID' and q.source_revision = p_step->>'sourceRevision'
    and q.revoked_at is null and p_now < q.valid_until
    and case p_audience
      when 'adult' then true when 'teen' then q.audience in ('teen','kids') else q.audience = 'kids'
    end
  for share of q;
  return v_question;
end
$$;

create or replace function school.live_class_steps(
  p_class public.classrooms, p_audience text, p_steps jsonb, p_now timestamptz
) returns jsonb language plpgsql set search_path = '' as $$
declare
  v_step jsonb;
  v_option jsonb;
  v_options jsonb;
  v_steps jsonb := '[]';
  v_kind text;
  v_id text;
  v_option_id text;
  v_key text;
  v_question school.live_class_questions;
  v_seconds integer;
  v_exit integer := 0;
begin
  if jsonb_typeof(p_steps) is distinct from 'array' or jsonb_array_length(p_steps) not between 1 and 24 then
    raise exception using errcode = 'OK400', message = 'invalid_steps';
  end if;
  for v_step in select value from jsonb_array_elements(p_steps) loop
    v_kind := v_step->>'kind';
    v_id := v_step->>'id';
    if jsonb_typeof(v_step) is distinct from 'object' or jsonb_typeof(v_step->'id') is distinct from 'string'
      or v_id is null or v_id !~ '^[a-zA-Z0-9_.:-]{1,120}$'
      or v_kind is null or v_kind not in ('card','poll','quiz','exit')
      or exists (select from jsonb_array_elements(v_steps) s where s->>'id' = v_id)
      or (v_exit > 0 and v_kind <> 'exit') then
      raise exception using errcode = 'OK400', message = 'invalid_step';
    end if;
    if v_kind = 'card' then
      if (school.live_class_card(p_class, p_audience, v_step, p_now)).class_id is null then
        raise exception using errcode = 'OK403', message = 'source_unavailable';
      end if;
      v_steps := v_steps || jsonb_build_array(jsonb_build_object('id', v_id, 'kind', v_kind,
        'sourceID', v_step->>'sourceID', 'sourceRevision', v_step->>'sourceRevision'));
      continue;
    end if;

    v_question := null;
    if v_step ? 'sourceID' or v_step ? 'sourceRevision' then
      v_question := school.live_class_question(p_class, p_audience, v_step, p_now);
      if v_question.class_id is null then
        raise exception using errcode = 'OK403', message = 'source_unavailable';
      end if;
      if exists (select from jsonb_array_elements(v_steps) s where s->>'kind' in ('quiz','exit')
        and s->>'sourceID' = v_question.source_id and s->>'sourceRevision' = v_question.source_revision) then
        raise exception using errcode = 'OK400', message = 'repeated_checked_question';
      end if;
      v_step := v_step || jsonb_build_object('prompt', v_question.prompt, 'options', v_question.options,
        'correctOptionID', v_question.correct_option_id, 'approved', true);
    elsif p_audience = 'kids' then
      -- A teacher draft is not evidence of suitability for a Kids class.
      raise exception using errcode = 'OK403', message = 'kids_content_unavailable';
    end if;
    if jsonb_typeof(v_step->'prompt') is distinct from 'string'
      or length(btrim(v_step->>'prompt')) not between 1 and 1000
      or jsonb_typeof(v_step->'options') is distinct from 'array'
      or jsonb_array_length(v_step->'options') not between 2 and 4 then
      raise exception using errcode = 'OK400', message = 'invalid_question';
    end if;
    v_options := '[]';
    for v_option in select value from jsonb_array_elements(v_step->'options') loop
      v_option_id := v_option->>'id';
      if jsonb_typeof(v_option->'id') is distinct from 'string'
        or v_option_id is null or v_option_id !~ '^[a-zA-Z0-9_.:-]{1,120}$'
        or jsonb_typeof(v_option->'text') is distinct from 'string'
        or length(btrim(v_option->>'text')) not between 1 and 500
        or exists (select from jsonb_array_elements(v_options) o where o->>'id' = v_option_id) then
        raise exception using errcode = 'OK400', message = 'invalid_option';
      end if;
      v_options := v_options || jsonb_build_array(jsonb_build_object('id', v_option_id, 'text', v_option->>'text'));
    end loop;
    v_key := v_step->>'correctOptionID';
    if v_kind = 'poll' and v_key is not null then
      raise exception using errcode = 'OK400', message = 'poll_cannot_be_graded';
    end if;
    if v_kind <> 'poll' and (
      v_step->'approved' is distinct from 'true'::jsonb
      or not exists (select from jsonb_array_elements(v_options) o where o->>'id' = v_key)
    ) then
      raise exception using errcode = 'OK403', message = 'checked_question_required';
    end if;
    v_seconds := coalesce((v_step->>'seconds')::integer, 30);
    if v_seconds not between 5 and 300 then raise exception using errcode = 'OK400', message = 'invalid_duration'; end if;
    v_exit := v_exit + case when v_kind = 'exit' then 1 else 0 end;
    v_steps := v_steps || jsonb_build_array(jsonb_strip_nulls(jsonb_build_object(
      'id', v_id, 'kind', v_kind, 'prompt', v_step->>'prompt', 'options', v_options,
      'correctOptionID', v_key, 'seconds', v_seconds, 'sourceID', v_question.source_id,
      'sourceRevision', v_question.source_revision, 'recognition', v_question.qualifies_for_recognition)));
  end loop;
  if v_exit not in (0, 3) then raise exception using errcode = 'OK400', message = 'exit_requires_three_questions'; end if;
  return v_steps;
end
$$;

create or replace function school.live_class_room_is_current(
  p_room school.live_class_sessions, p_class public.classrooms, p_audience text, p_now timestamptz
) returns boolean language plpgsql set search_path = '' as $$
begin
  return p_class.id is not null and p_room.id is not null
    and p_class.lifecycle_state = 'active' and p_class.lifecycle_effective_at <= p_now
    and p_class.term_starts_at <= p_now and p_now < p_class.term_ends_at
    and p_room.class_id = p_class.id
    and p_room.target_language = p_class.target_language and p_room.policy_revision = p_class.policy_revision
    and p_room.audience is not distinct from p_audience and p_audience is not null
    and (p_audience <> 'kids' or exists (select from school.live_class_kids_policy k
      where k.class_id = p_class.id and k.enabled and k.minimum_age = p_room.minimum_age))
    and (p_room.phase = 'ended' or p_now < p_room.expires_at)
    and school.live_class_current_staff(p_class.id, p_room.host_grant_id, p_now);
end
$$;

create or replace function school.live_class_end(p_session uuid, p_now timestamptz)
returns school.live_class_sessions language plpgsql set search_path = '' as $$
declare v_room school.live_class_sessions;
begin
  update school.live_class_sessions set phase = 'ended', ended_at = p_now, sequence = sequence + 1,
      steps = '[]', opened_at = null, closes_at = null
  where id = p_session and phase <> 'ended' returning * into v_room;
  delete from school.live_class_pairs where session_id = p_session;
  delete from school.live_class_answers where session_id = p_session;
  return v_room;
end
$$;

create or replace function school.live_class_refresh_step(
  p_room school.live_class_sessions, p_class public.classrooms, p_now timestamptz
) returns school.live_class_sessions language plpgsql set search_path = '' as $$
declare
  v_room school.live_class_sessions := p_room;
  v_step jsonb := p_room.steps->p_room.step_index;
  v_available boolean;
  v_question school.live_class_questions;
begin
  if p_room.phase not in ('open','closed','revealed') or p_room.step_unavailable
     or not (v_step ? 'sourceID') then return p_room; end if;
  if v_step->>'kind' = 'card' then
    v_available := (school.live_class_card(p_class, p_room.audience, v_step, p_now)).class_id is not null;
  else
    v_question := school.live_class_question(p_class, p_room.audience, v_step, p_now);
    -- Even the intake cannot swap content under an already issued revision.
    v_available := v_question.class_id is not null
      and (v_question.prompt, v_question.options, v_question.correct_option_id, v_question.qualifies_for_recognition)
      is not distinct from (v_step->>'prompt', v_step->'options', v_step->>'correctOptionID', (v_step->>'recognition')::boolean);
  end if;
  if not v_available then
    update school.live_class_sessions set step_unavailable = true, sequence = sequence + 1
    where id = p_room.id returning * into v_room;
    delete from school.live_class_answers
      where session_id = p_room.id and step_id = v_step->>'id';
  end if;
  return v_room;
end
$$;

create or replace function school.live_class_finalize(p_room school.live_class_sessions, p_now timestamptz)
returns void language plpgsql set search_path = '' as $$
declare
  v_step jsonb := p_room.steps->p_room.step_index;
  v_id text := v_step->>'id';
  v_key text := v_step->>'correctOptionID';
  v_counts jsonb;
begin
  if p_room.step_unavailable or v_step->>'kind' = 'card' then return; end if;
  with current_votes as (
    select a.option_id
    from school.live_class_answers a
    join school.class_memberships m on m.id = a.grant_id and m.class_id = p_room.class_id
    where a.session_id = p_room.id and a.step_id = v_id and a.option_id is not null
      and m.role = 'student' and m.revoked_at is null and m.valid_from <= p_now
      and (m.valid_until is null or m.valid_until > p_now)
  )
  select case when (select count(*) from current_votes) >= 2 then (
    select jsonb_object_agg(o.value->>'id', (select count(*) from current_votes v where v.option_id = o.value->>'id'))
    from jsonb_array_elements(v_step->'options') o
  ) else '{}'::jsonb end into v_counts;
  insert into school.live_class_results(session_id, step_id, counts) values (p_room.id, v_id, v_counts)
    on conflict do nothing;
  if not found then return; end if;

  insert into school.live_class_scores as existing
    (session_id, student_id, grant_id, points, scored_round_count, recognition_count, participation_seconds)
  select a.session_id, a.student_id, a.grant_id,
    case when a.option_id = v_key then 100 + a.speed_points else 0 end,
    case when v_key is not null then 1 else 0 end,
    case when a.option_id = v_key and v_step->'recognition' = 'true'::jsonb then 1 else 0 end,
    a.participation_seconds
  from school.live_class_answers a
  join school.class_memberships m on m.id = a.grant_id and m.class_id = p_room.class_id
  where a.session_id = p_room.id and a.step_id = v_id and a.option_id is not null
    and m.role = 'student' and m.revoked_at is null and m.valid_from <= p_now
    and (m.valid_until is null or m.valid_until > p_now)
  on conflict (session_id, student_id) do update set
    grant_id = excluded.grant_id,
    points = excluded.points + case when existing.grant_id = excluded.grant_id then existing.points else 0 end,
    scored_round_count = excluded.scored_round_count
      + case when existing.grant_id = excluded.grant_id then existing.scored_round_count else 0 end,
    recognition_count = excluded.recognition_count
      + case when existing.grant_id = excluded.grant_id then existing.recognition_count else 0 end,
    participation_seconds = excluded.participation_seconds
      + case when existing.grant_id = excluded.grant_id then existing.participation_seconds else 0 end;
  delete from school.live_class_answers where session_id = p_room.id and step_id = v_id and not accepted;
  update school.live_class_answers set first_issued_at = null, option_id = null, speed_points = null, participation_seconds = null
    where session_id = p_room.id and step_id = v_id;
end
$$;

create or replace function school.live_class_board(
  p_room school.live_class_sessions, p_student uuid, p_now timestamptz
) returns table (board jsonb, student_rank bigint) language sql stable set search_path = '' as $$
  with eligible as (
    select s.student_id, s.points,
      encode(sha256(convert_to(p_room.board_alias_salt::text || ':' || s.student_id::text, 'UTF8')), 'hex') as alias
    from school.live_class_scores s
    join school.class_memberships m on m.id = s.grant_id and m.class_id = p_room.class_id
    where s.session_id = p_room.id and s.scored_round_count > 0 and m.role = 'student' and m.revoked_at is null
      and m.valid_from <= p_now and (m.valid_until is null or m.valid_until > p_now)
  ), individual as (
    select student_id, 'Player ' || substr(alias, 1, 8) as name, points,
      rank() over (order by points desc) as rank
    from eligible where p_room.board = 'individual'
  ), teams as (
    select 'Team ' || case when substr(alias,1,1) < '8' then 'Blue' else 'Green' end as name, sum(points) as points
    from eligible where p_room.board = 'teams' group by 1 having count(*) >= 2
  ), rows as (
    select name, points::bigint, rank from individual
    union all
    select name, points, rank() over (order by points desc) from teams
  )
  select jsonb_build_object('mode', p_room.board, 'leaders', coalesce((
      select jsonb_agg(to_jsonb(r) order by points desc, name)
      from (select * from rows order by points desc, name limit 5) r
    ), '[]'::jsonb)),
    (select rank from individual where student_id = p_student)
$$;

create or replace function school.live_class_refresh_board(p_room school.live_class_sessions, p_now timestamptz)
returns school.live_class_sessions language plpgsql set search_path = '' as $$
declare
  v_mode text := p_room.board;
  v_hash bytea;
  v_room school.live_class_sessions := p_room;
begin
  if v_mode = 'off' or p_room.phase <> 'revealed'
    or p_room.steps->p_room.step_index->>'kind' not in ('quiz','exit') then return p_room; end if;
  if v_mode = 'individual' and exists (
    select from school.class_memberships m where m.class_id = p_room.class_id and m.role = 'student'
      and m.age_band is distinct from '18_plus' and m.age_band is distinct from '13_17'
      and m.revoked_at is null and m.valid_from <= p_now and (m.valid_until is null or m.valid_until > p_now)
  ) then v_mode := 'teams'; end if;
  select sha256(convert_to(coalesce(jsonb_agg(jsonb_build_array(a.student_id,a.points) order by a.student_id),'[]')::text,'UTF8'))
    into v_hash from school.live_class_scores a join school.class_memberships m on m.id = a.grant_id
    where a.session_id = p_room.id and a.scored_round_count > 0 and m.class_id = p_room.class_id
      and m.role = 'student' and m.revoked_at is null
      and m.valid_from <= p_now and (m.valid_until is null or m.valid_until > p_now);
  if p_room.board_hash is distinct from v_hash or p_room.board <> v_mode then
    update school.live_class_sessions set board = v_mode, board_hash = v_hash,
      sequence = sequence + case when p_room.board_hash is not null then 1 else 0 end
      where id = p_room.id returning * into v_room;
  end if;
  return v_room;
end
$$;

create or replace function school.live_class_projection(
  p_room school.live_class_sessions, p_class public.classrooms, p_role text,
  p_grant uuid, p_actor uuid, p_now timestamptz
) returns jsonb language plpgsql set search_path = '' as $$
declare
  v_step jsonb := p_room.steps->p_room.step_index;
  v_card school.live_class_cards;
  v_step_out jsonb;
  v_result jsonb;
  v_board jsonb;
  v_rank bigint;
  v_self jsonb;
  v_points integer;
begin
  if p_room.phase in ('open','closed','revealed') then
    if p_room.step_unavailable then
      v_step_out := jsonb_build_object('id', v_step->>'id','kind',v_step->>'kind',
        'prompt','Unavailable','options','[]'::jsonb,'unavailable',true,'showCountdown',false);
    else
      v_step_out := jsonb_build_object('id',v_step->>'id','kind',v_step->>'kind',
        'prompt',v_step->>'prompt','options',coalesce(v_step->'options','[]'::jsonb),
        'openedAt',p_room.opened_at,'closesAt',p_room.closes_at,
        'showCountdown',p_room.minimum_age > 6 and p_room.phase = 'open' and p_room.closes_at is not null);
      if v_step ? 'sourceID' then
        v_step_out := v_step_out || jsonb_build_object('sourceID',v_step->>'sourceID','sourceRevision',v_step->>'sourceRevision');
      end if;
      if v_step->>'kind' = 'card' then
        v_card := school.live_class_card(p_class, p_room.audience, v_step, p_now);
        v_step_out := v_step_out || jsonb_build_object('prompt',v_card.prompt,'caption',v_card.caption);
      end if;
      if p_room.phase = 'revealed' and v_step->>'kind' <> 'card' then
        select jsonb_strip_nulls(jsonb_build_object('counts',r.counts,'correctOptionID',v_step->>'correctOptionID'))
          into v_result from school.live_class_results r where r.session_id = p_room.id and r.step_id = v_step->>'id';
      end if;
    end if;
  end if;
  if p_room.phase = 'revealed' and not p_room.step_unavailable and p_room.board <> 'off'
     and v_step->>'kind' in ('quiz','exit') then
    select b.board,b.student_rank into v_board, v_rank
      from school.live_class_board(p_room, case when p_role = 'student' then p_actor end, p_now) b;
  end if;
  if p_role = 'student' then
    select s.points into v_points from school.live_class_scores s
      where s.session_id = p_room.id and s.student_id = p_actor and s.grant_id = p_grant;
    v_self := jsonb_strip_nulls(jsonb_build_object('answered',exists (
      select from school.live_class_answers a where a.session_id = p_room.id
        and a.step_id = v_step->>'id' and a.student_id = p_actor and a.grant_id = p_grant and a.accepted
    ),'points',coalesce(v_points,0),'rank',v_rank));
  end if;
  return jsonb_strip_nulls(jsonb_build_object('classID',p_class.id,'sessionID',p_room.id,
    'phase',p_room.phase,'sequence',p_room.sequence,'role',p_role,'targetLanguage',p_room.target_language,
    'serverTime',p_now,'step',v_step_out,'result',v_result,'board',v_board,'self',v_self));
end
$$;

-- The worker must also run this on a schedule. Every successful start prunes
-- only that classroom so an idle expired/revoked room cannot block a new one.
create or replace function school.live_class_prune(p_now timestamptz, p_class uuid default null)
returns void language plpgsql set search_path = '' as $$
declare
  v_id uuid;
begin
  if p_class is not null then
    for v_id in
      select s.id from school.live_class_sessions s
      join public.classrooms c on c.id = s.class_id
      where s.class_id = p_class and s.phase <> 'ended' and not school.live_class_room_is_current(
        s, c, school.live_class_audience(c,p_now), p_now)
      for update of s
    loop
      perform school.live_class_end(v_id,p_now);
    end loop;
  else
    for v_id in
      select s.id from school.live_class_sessions s
      join public.classrooms c on c.id = s.class_id
      where s.phase <> 'ended' and not school.live_class_room_is_current(s,c,school.live_class_audience(c,p_now),p_now)
      for update of s skip locked
    loop
      perform school.live_class_end(v_id,p_now);
    end loop;
  end if;
  delete from school.live_class_pairs p using school.live_class_sessions s
    where p.session_id = s.id and (p_class is null or s.class_id = p_class) and p.valid_until <= p_now;
  delete from school.live_class_sessions s where s.phase = 'ended'
    and (p_class is null or s.class_id = p_class) and s.ended_at <= p_now - interval '30 days';
end
$$;

create or replace function school.live_class_dispatch(p_operation text, p_body jsonb, p_now timestamptz)
returns jsonb language plpgsql set search_path = '' as $$
declare
  v_actor uuid := auth.uid();
  v_claims jsonb := auth.jwt();
  v_class public.classrooms;
  v_grant school.class_memberships;
  v_room school.live_class_sessions;
  v_pair school.live_class_pairs;
  v_command school.live_class_commands;
  v_class_id uuid;
  v_session_id uuid;
  v_command_id uuid;
  v_audience text;
  v_minimum_age smallint;
  v_role text;
  v_requested_role text := p_body->>'role';
  v_board text;
  v_scoring text;
  v_action text;
  v_expected bigint;
  v_initial_hash bytea;
  v_step jsonb;
  v_step_id text;
  v_option_id text;
  v_token text;
  v_submission text;
  v_issued timestamptz;
  v_elapsed numeric;
  v_observed_ms integer;
  v_speed integer := 0;
  v_seconds integer;
  v_rows integer;
  v_output jsonb := '[]';
begin
  if jsonb_typeof(p_body) is distinct from 'object' or octet_length(p_body::text) > 120000
    or p_operation is null or p_operation not in ('classes','start','snapshot','command','submit','pair','display')
    or (p_body ? 'operation' and p_body->>'operation' is distinct from p_operation) then
    raise exception using errcode = 'OK400', message = 'invalid_request';
  end if;

  if p_operation <> 'display' and (
    v_actor is null or v_claims->>'role' is distinct from 'authenticated' or v_claims->>'is_anonymous' = 'true'
  ) then
    raise exception using errcode = 'OK401', message = 'authentication_required';
  end if;
  if p_operation in ('classes','snapshot') and v_requested_role is not null
      and v_requested_role not in ('host','student') then
    raise exception using errcode = 'OK400', message = 'invalid_role';
  end if;

  if p_operation = 'classes' then
    for v_class in
      select c.* from public.classrooms c join school.orgs o on o.id = c.organization_id and o.kind = 'school'
      where c.lifecycle_state = 'active' and c.lifecycle_effective_at <= p_now and c.term_starts_at <= p_now
        and p_now < c.term_ends_at and exists (
          select from school.class_memberships m where m.class_id = c.id and m.actor_id = v_actor
            and m.revoked_at is null and m.valid_from <= p_now and (m.valid_until is null or m.valid_until > p_now)
        )
      order by c.name,c.id limit 200
    loop
      v_audience := school.live_class_audience(v_class,p_now);
      if v_audience is null then continue; end if;
      v_grant := school.live_class_grant(v_class,v_actor,v_claims,v_audience,p_now,coalesce(v_requested_role = 'host',false));
      if v_grant.id is null or (v_requested_role = 'student' and v_grant.role <> 'student') then continue; end if;
      select s.* into v_room from school.live_class_sessions s
        where s.class_id = v_class.id and s.phase <> 'ended';
      if not school.live_class_room_is_current(v_room,v_class,v_audience,p_now) then v_room := null; end if;
      v_output := v_output || jsonb_build_array(jsonb_strip_nulls(jsonb_build_object(
        'id',v_class.id,'name',v_class.name,'targetLanguage',v_class.target_language,
        'role',case when v_grant.role = 'student' then 'student' else 'host' end,'sessionID',v_room.id)));
    end loop;
    return jsonb_build_object('classes',v_output);
  end if;

  v_session_id := (p_body->>'sessionID')::uuid;
  if p_operation = 'display' then
    v_token := p_body->>'displayToken';
    if v_token is null or v_token !~ '^[0-9a-f]{64}$' or v_session_id is null then
      raise exception using errcode = 'OK403', message = 'display_denied';
    end if;
    select s.class_id into v_class_id from school.live_class_sessions s
      join school.live_class_pairs d on d.session_id = s.id
      where s.id = v_session_id and d.valid_until > p_now and d.token_hash = sha256(convert_to(v_token,'UTF8'));
    if not found then raise exception using errcode = 'OK403', message = 'display_denied'; end if;
  else
    v_class_id := (p_body->>'classID')::uuid;
    if v_class_id is null then raise exception using errcode = 'OK400', message = 'class_required'; end if;
  end if;

  -- Serialize new-room creation and class policy/lifecycle updates. The row
  -- lock order is classroom, then room, then this request's existing grant.
  if p_operation = 'start' then
    select c.* into v_class from public.classrooms c join school.orgs o on o.id = c.organization_id and o.kind = 'school'
      where c.id = v_class_id for update of c;
  else
    select c.* into v_class from public.classrooms c join school.orgs o on o.id = c.organization_id and o.kind = 'school'
      where c.id = v_class_id for share of c;
  end if;
  v_audience := school.live_class_audience(v_class,p_now);
  if v_class.id is null or v_class.lifecycle_state <> 'active' or v_class.lifecycle_effective_at > p_now
     or v_class.term_starts_at > p_now or p_now >= v_class.term_ends_at or v_audience is null then
    raise exception using errcode = 'OK403', message = 'scope_denied';
  end if;
  if v_audience = 'kids' then
    select k.minimum_age into v_minimum_age from school.live_class_kids_policy k
      where k.class_id = v_class.id and k.enabled for share of k;
    if not found then raise exception using errcode = 'OK403', message = 'scope_denied'; end if;
  else
    v_minimum_age := case when v_audience = 'teen' then 13 else 18 end;
  end if;

  if p_operation <> 'display' then
    v_grant := school.live_class_grant(v_class,v_actor,v_claims,v_audience,p_now,p_operation in ('start','command','pair')
      or coalesce(p_operation = 'snapshot' and v_requested_role = 'host',false));
    if v_grant.id is null or ((p_operation = 'submit' or (p_operation = 'snapshot' and v_requested_role = 'student'))
       and v_grant.role <> 'student') then
      raise exception using errcode = 'OK403', message = 'scope_denied';
    end if;
    v_role := case when v_grant.role = 'student' then 'student' else 'host' end;
  end if;

  if p_operation = 'start' then
    v_command_id := (p_body->>'commandID')::uuid;
    v_board := coalesce(p_body->>'board','off');
    v_scoring := coalesce(p_body->>'scoring','accuracy');
    if v_command_id is null or v_board not in ('off','teams','individual') or v_scoring not in ('accuracy','speed') then
      raise exception using errcode = 'OK400', message = 'invalid_room';
    end if;
    v_initial_hash := sha256(convert_to(jsonb_build_array(p_body->'steps',v_board,v_scoring)::text,'UTF8'));
    perform school.live_class_prune(p_now,v_class_id);
    select s.* into v_room from school.live_class_sessions s
      where s.class_id = v_class_id and s.start_command_id = v_command_id;
    if found then
      if v_room.host_grant_id <> v_grant.id or v_room.start_hash <> v_initial_hash then
        raise exception using errcode = 'OK409', message = 'command_conflict';
      end if;
      v_room := school.live_class_refresh_step(v_room,v_class,p_now);
      v_room := school.live_class_refresh_board(v_room,p_now);
      return school.live_class_projection(v_room,v_class,v_role,v_grant.id,v_actor,p_now);
    end if;
    if exists (select from school.live_class_sessions s where s.class_id = v_class_id and s.phase <> 'ended') then
      raise exception using errcode = 'OK409', message = 'room_already_active';
    end if;
    if v_minimum_age < 13 and v_board = 'individual' then v_board := 'teams'; end if;
    if v_audience = 'kids' then v_scoring := 'accuracy'; end if;
    insert into school.live_class_sessions (class_id,target_language,policy_revision,host_grant_id,
      start_command_id,start_hash,audience,minimum_age,scoring,board,steps,started_at,expires_at)
    values (v_class_id,v_class.target_language,v_class.policy_revision,v_grant.id,
      v_command_id,v_initial_hash,v_audience,v_minimum_age,v_scoring,v_board,
      school.live_class_steps(v_class,v_audience,p_body->'steps',p_now),
      p_now,least(p_now + interval '8 hours',v_class.term_ends_at,coalesce(v_grant.valid_until,'infinity')))
    returning * into v_room;
    return school.live_class_projection(v_room,v_class,v_role,v_grant.id,v_actor,p_now);
  end if;

  if v_session_id is null and p_operation <> 'snapshot' then
    raise exception using errcode = 'OK400', message = 'session_required';
  end if;
  select s.* into v_room from school.live_class_sessions s
    where s.class_id = v_class_id
      and ((v_session_id is null and s.phase <> 'ended') or s.id = v_session_id)
    for update of s;
  if p_operation = 'snapshot' and v_session_id is null
     and not school.live_class_room_is_current(v_room,v_class,v_audience,p_now) then
    return jsonb_build_object('classID',v_class_id,'sessionID',null,'phase','idle','sequence',0,
      'role',v_role,'targetLanguage',v_class.target_language,'serverTime',p_now);
  end if;
  if not school.live_class_room_is_current(v_room,v_class,v_audience,p_now) then
    raise exception using errcode = 'OK403', message = 'scope_denied';
  end if;
  if p_operation = 'display' then
    select d.* into v_pair from school.live_class_pairs d where d.session_id = v_session_id;
    if v_room.phase = 'ended' or v_pair.session_id is null or v_pair.valid_until <= p_now
       or v_pair.token_hash <> sha256(convert_to(v_token,'UTF8'))
       or not school.live_class_current_staff(v_class_id,v_pair.grant_id,p_now) then
      raise exception using errcode = 'OK403', message = 'display_denied';
    end if;
    v_role := 'display';
  end if;

  v_room := school.live_class_refresh_step(v_room,v_class,p_now);
  v_room := school.live_class_refresh_board(v_room,p_now);
  v_step := v_room.steps->v_room.step_index;
  v_step_id := v_step->>'id';
  if p_operation in ('snapshot','display') then
    if v_role = 'student' and v_room.phase = 'open' and not v_room.step_unavailable and v_step->>'kind' <> 'card'
       and (v_room.closes_at is null or p_now <= v_room.closes_at) then
      insert into school.live_class_answers as existing (session_id,step_id,student_id,grant_id,first_issued_at)
        values (v_room.id,v_step_id,v_actor,v_grant.id,greatest(p_now,v_room.opened_at))
        on conflict (session_id,step_id,student_id) do update set grant_id = excluded.grant_id,
          first_issued_at = excluded.first_issued_at
        where not existing.accepted and existing.grant_id <> excluded.grant_id;
    end if;
    return school.live_class_projection(v_room,v_class,v_role,v_grant.id,v_actor,p_now);
  end if;

  if p_operation = 'pair' then
    if v_room.phase = 'ended' then raise exception using errcode = 'OK409', message = 'session_ended'; end if;
    v_token := replace(gen_random_uuid()::text || gen_random_uuid()::text,'-','');
    insert into school.live_class_pairs(session_id,grant_id,token_hash,valid_until)
    values (v_room.id,v_grant.id,sha256(convert_to(v_token,'UTF8')),
      least(v_room.expires_at,coalesce(v_grant.valid_until,'infinity'),p_now + interval '30 minutes'))
    on conflict (session_id) do update set grant_id = excluded.grant_id,
      token_hash = excluded.token_hash,valid_until = excluded.valid_until
    returning * into v_pair;
    return jsonb_build_object('displayToken',v_token,'expiresAt',v_pair.valid_until);
  end if;

  if p_operation = 'command' then
    v_command_id := (p_body->>'commandID')::uuid;
    v_expected := (p_body->>'expectedSequence')::bigint;
    v_action := p_body->>'action';
    if v_command_id is null or v_expected is null or v_expected < 1
      or v_action is null or v_action not in ('open','close','reveal','advance','end','revokeDisplay') then
      raise exception using errcode = 'OK400', message = 'invalid_command';
    end if;
    select c.* into v_command from school.live_class_commands c
      where c.session_id = v_room.id and c.command_id = v_command_id;
    if found then
      if (v_command.grant_id,v_command.action,v_command.expected_sequence) is distinct from (v_grant.id,v_action,v_expected)
         then raise exception using errcode = 'OK409', message = 'command_conflict'; end if;
      return school.live_class_projection(v_room,v_class,v_role,v_grant.id,v_actor,p_now);
    end if;
    if v_room.sequence <> v_expected then raise exception using errcode = 'OK409', message = 'stale_sequence'; end if;
    if v_room.phase = 'ended' then raise exception using errcode = 'OK409', message = 'session_ended'; end if;
    if v_action = 'open' and v_room.phase = 'lobby' and v_step is not null then
      update school.live_class_sessions set phase = 'open', sequence = sequence + 1,
        opened_at = p_now, closes_at = case when v_room.minimum_age <= 6 or v_step->>'kind' = 'card' then null
          else p_now + make_interval(secs => (v_step->>'seconds')::integer) end
      where id = v_room.id returning * into v_room;
      v_room := school.live_class_refresh_step(v_room,v_class,p_now);
    elsif v_action = 'close' and v_room.phase = 'open' then
      update school.live_class_sessions set phase = 'closed', sequence = sequence + 1,
        closes_at = least(coalesce(closes_at,p_now),p_now) where id = v_room.id returning * into v_room;
    elsif v_action = 'reveal' and v_room.phase = 'closed' then
      if not v_room.step_unavailable and v_step->>'kind' <> 'card' and p_now <= v_room.closes_at + interval '1.5 seconds' then
        raise exception using errcode = 'OK409', message = 'grace_window_open';
      end if;
      perform school.live_class_finalize(v_room,p_now);
      update school.live_class_sessions set phase = 'revealed', sequence = sequence + 1
        where id = v_room.id returning * into v_room;
      v_room := school.live_class_refresh_board(v_room,p_now);
    elsif v_action = 'advance' and (v_room.phase = 'revealed' or (v_room.phase = 'closed'
        and (v_room.step_unavailable or v_step->>'kind' = 'card'))) then
      if v_room.step_index + 1 >= jsonb_array_length(v_room.steps) then
        raise exception using errcode = 'OK409', message = 'no_next_step';
      end if;
      update school.live_class_sessions set phase = 'lobby', sequence = sequence + 1,
        step_index = step_index + 1, opened_at = null, closes_at = null, step_unavailable = false, board_hash = null
      where id = v_room.id returning * into v_room;
    elsif v_action = 'end' then
      v_room := school.live_class_end(v_room.id,p_now);
    elsif v_action = 'revokeDisplay' then
      delete from school.live_class_pairs where session_id = v_room.id;
      update school.live_class_sessions set sequence = sequence + 1
        where id = v_room.id returning * into v_room;
    else
      raise exception using errcode = 'OK409', message = 'invalid_transition';
    end if;
    insert into school.live_class_commands(session_id,command_id,grant_id,action,expected_sequence)
      values (v_room.id,v_command_id,v_grant.id,v_action,v_expected);
    return school.live_class_projection(v_room,v_class,v_role,v_grant.id,v_actor,p_now);
  end if;

  -- A receipt is keyed by learner, not device or a caller's guessed identity.
  if p_body->>'stepID' is null or p_body->>'optionID' is null then
    raise exception using errcode = 'OK400', message = 'invalid_answer';
  end if;
  if exists (select from school.live_class_answers a
    where a.session_id = v_room.id and a.step_id = p_body->>'stepID' and a.student_id = v_actor and a.accepted) then
    v_submission := 'duplicate';
  elsif v_step_id is distinct from p_body->>'stepID' or v_room.phase not in ('open','closed')
     or v_room.step_unavailable or v_step->>'kind' = 'card'
     or (v_room.closes_at is not null and p_now > v_room.closes_at + interval '1.5 seconds') then
    v_submission := 'missed';
  else
    v_option_id := p_body->>'optionID';
    if not exists (select from jsonb_array_elements(v_step->'options') o where o->>'id' = v_option_id) then
      raise exception using errcode = 'OK400', message = 'invalid_option';
    end if;
    select a.first_issued_at into v_issued from school.live_class_answers a
      where a.session_id = v_room.id and a.step_id = v_step_id and a.student_id = v_actor and a.grant_id = v_grant.id;
    if v_issued is not null and p_now >= v_issued then
      v_observed_ms := least(28800000,floor(extract(epoch from p_now - v_issued) * 1000))::integer;
    end if;
    v_seconds := least(coalesce((v_step->>'seconds')::integer,300),coalesce(v_observed_ms,0) / 1000);
    if jsonb_typeof(p_body->'elapsedMs') = 'number' then v_elapsed := (p_body->>'elapsedMs')::numeric; end if;
    -- A client time qualifies only inside the server-observed envelope. Speed
    -- uses the full observed floor, in 2-second buckets, so an earlier claimed
    -- time cannot increase the same receipt's score. Wider uncertainty falls
    -- back to accuracy. Equal total scores share competition rank.
    if v_room.scoring = 'speed' and v_observed_ms is not null
       and v_elapsed between greatest(0,v_observed_ms - 750) and v_observed_ms then
      v_speed := greatest(0,30 - (v_observed_ms / 2000) * 3);
    end if;
    insert into school.live_class_answers as existing
      (session_id,step_id,student_id,grant_id,first_issued_at,accepted,option_id,speed_points,participation_seconds)
      values (v_room.id,v_step_id,v_actor,v_grant.id,v_issued,true,v_option_id,v_speed,v_seconds)
      on conflict (session_id,step_id,student_id) do update set grant_id = excluded.grant_id,
        first_issued_at = excluded.first_issued_at, accepted = true, option_id = excluded.option_id,
        speed_points = excluded.speed_points, participation_seconds = excluded.participation_seconds
      where not existing.accepted;
    get diagnostics v_rows = row_count;
    v_submission := case when v_rows = 1 then 'accepted' else 'duplicate' end;
  end if;
  return school.live_class_projection(v_room,v_class,v_role,v_grant.id,v_actor,p_now)
    || jsonb_build_object('submission',jsonb_build_object('status',v_submission));
exception
  when invalid_text_representation or numeric_value_out_of_range or invalid_parameter_value then
    raise exception using errcode = 'OK400', message = 'invalid_request';
end
$$;

create or replace function public.live_class_request(p_operation text, p_body jsonb)
returns jsonb language sql volatile security definer set search_path = '' as $$
  select school.live_class_dispatch(p_operation,p_body,clock_timestamp())
$$;

revoke all on function school.live_class_audience(public.classrooms,timestamptz),
  school.live_class_keep_source_revision(),
  school.live_class_grant(public.classrooms,uuid,jsonb,text,timestamptz,boolean),
  school.live_class_current_staff(uuid,uuid,timestamptz),
  school.live_class_card(public.classrooms,text,jsonb,timestamptz),
  school.live_class_question(public.classrooms,text,jsonb,timestamptz),
  school.live_class_steps(public.classrooms,text,jsonb,timestamptz),
  school.live_class_room_is_current(school.live_class_sessions,public.classrooms,text,timestamptz),
  school.live_class_end(uuid,timestamptz),
  school.live_class_refresh_step(school.live_class_sessions,public.classrooms,timestamptz),
  school.live_class_finalize(school.live_class_sessions,timestamptz),
  school.live_class_board(school.live_class_sessions,uuid,timestamptz),
  school.live_class_refresh_board(school.live_class_sessions,timestamptz),
  school.live_class_projection(school.live_class_sessions,public.classrooms,text,uuid,uuid,timestamptz),
  school.live_class_prune(timestamptz,uuid), school.live_class_dispatch(text,jsonb,timestamptz)
from public, anon, authenticated, service_role;
revoke all on function public.live_class_request(text,jsonb) from public, anon, authenticated, service_role;
grant execute on function public.live_class_request(text,jsonb) to anon, authenticated;

-- Run as the migration owner in Supabase. On plain PostgreSQL the fixture can
-- invoke the same maintenance function directly with its controlled clock.
do $$
begin
  if to_regprocedure('cron.schedule(text,text,text)') is not null then
    perform cron.schedule('okiri-prune-live-class','*/5 * * * *',
      'select school.live_class_prune(clock_timestamp())');
  end if;
end
$$;

commit;
