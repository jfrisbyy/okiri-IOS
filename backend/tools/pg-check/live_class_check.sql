-- Synthetic fixture, no school records. The private dispatcher is used only
-- by this database-owner test to control receipt time at millisecond edges.
create function pg_temp.live_assert(condition boolean, label text)
returns void language plpgsql as $$
begin
  if condition is distinct from true then raise exception 'live class assertion failed: %', label; end if;
end
$$;

create function pg_temp.live_actor(actor uuid, assurance text default 'aal1', kids boolean default false)
returns void language plpgsql as $$
begin
  perform set_config('request.jwt.claim.sub',coalesce(actor::text,''),false);
  perform set_config('request.jwt.claims',jsonb_build_object('role','authenticated','aal',assurance,
    'app_metadata',case when kids then '{"okiri_surface":"kids"}'::jsonb else '{}'::jsonb end)::text,false);
end
$$;

do $$
declare
  school_id uuid := gen_random_uuid();
  room_a uuid := gen_random_uuid();
  room_b uuid := gen_random_uuid();
  teen_room uuid := gen_random_uuid();
  kids_room uuid := gen_random_uuid();
  teacher uuid := gen_random_uuid();
  coteacher uuid := gen_random_uuid();
  alice uuid := gen_random_uuid();
  bob uuid := gen_random_uuid();
  late uuid := gen_random_uuid();
  other uuid := gen_random_uuid();
  young uuid := gen_random_uuid();
  teen uuid := gen_random_uuid();
  host_grant uuid := gen_random_uuid();
  alice_grant uuid := gen_random_uuid();
  kids_grant uuid := gen_random_uuid();
  room uuid;
  kid_session uuid;
  t timestamptz := clock_timestamp() + interval '2 seconds';
  start_key uuid := gen_random_uuid();
  cmd uuid;
  project text;
  project2 text;
  data jsonb;
  start_body jsonb;
  scoped jsonb;
  state jsonb;
  action jsonb;
  transition text;
  sequence bigint;
  seq_before bigint;
  audience_options jsonb := '[{"id":"a","text":"Un"},{"id":"b","text":"Deux"}]';
  draft_question jsonb;
begin
  insert into auth.users(id) values (teacher),(coteacher),(alice),(bob),(late),(other),(young),(teen);
  insert into school.orgs(id,kind) values (school_id,'school');
  insert into public.classrooms (id,organization_id,name,target_language,target_level,grade,
    term_starts_at,term_ends_at,lifecycle_state,lifecycle_effective_at)
  values
    (room_a,school_id,'Synthetic Live A','fr','A1','higher_ed',t-interval '1 day',t+interval '2 days','active',t-interval '1 hour'),
    (room_b,school_id,'Synthetic Live B','fr','A1','adult_programme',t-interval '1 day',t+interval '2 days','active',t-interval '1 hour'),
    (teen_room,school_id,'Synthetic Teen College','fr','A1','higher_ed',t-interval '1 day',t+interval '2 days','active',t-interval '1 hour'),
    (kids_room,school_id,'Synthetic Kids','fr','A1','K',t-interval '1 day',t+interval '2 days','active',t-interval '1 hour');
  insert into school.class_memberships (id,class_id,actor_id,role,age_band,valid_from)
  values
    (host_grant,room_a,teacher,'teacher',null,t-interval '10 minutes'),
    (gen_random_uuid(),room_a,coteacher,'co_teacher',null,t-interval '10 minutes'),
    (gen_random_uuid(),room_a,coteacher,'student','18_plus',t-interval '10 minutes'),
    (alice_grant,room_a,alice,'student','18_plus',t-interval '10 minutes'),
    (gen_random_uuid(),room_a,bob,'student','18_plus',t-interval '10 minutes'),
    (gen_random_uuid(),room_a,late,'student','18_plus',t-interval '10 minutes'),
    (gen_random_uuid(),room_b,other,'student','18_plus',t-interval '10 minutes'),
    (gen_random_uuid(),teen_room,teacher,'teacher',null,t-interval '10 minutes'),
    (gen_random_uuid(),teen_room,teen,'student','13_17',t-interval '10 minutes'),
    (kids_grant,kids_room,teacher,'teacher',null,t-interval '10 minutes'),
    (gen_random_uuid(),kids_room,young,'student','under_13',t-interval '10 minutes');
  insert into school.live_class_cards(class_id,source_id,source_revision,target_language,policy_revision,audience,prompt,caption,valid_until)
  values (room_a,'synthetic-card','edition-1','fr',1,'adult','Bonjour','Bonjour, la classe.',t+interval '4 hours');
  insert into school.live_class_questions(class_id,source_id,source_revision,target_language,policy_revision,audience,
    kind,prompt,options,correct_option_id,qualifies_for_recognition,valid_until)
  values (room_a,'synthetic-question','q1','fr',1,'adult','quiz','Quel nombre ?',audience_options,'a',true,t+interval '8 hours');
  draft_question := jsonb_build_object('id','draft','kind','quiz','prompt','Synthetic draft',
    'options',audience_options,'correctOptionID','b','approved',true,'seconds',5);
  start_body := jsonb_build_object('classID',room_a,'commandID',start_key,'board','individual','scoring','speed','steps',jsonb_build_array(
    jsonb_build_object('id','card','kind','card','sourceID','synthetic-card','sourceRevision','edition-1','caption','unapproved override'),
    jsonb_build_object('id','poll','kind','poll','prompt','Synthetic poll','options',audience_options,'seconds',5),
    jsonb_build_object('id','checked','kind','quiz','sourceID','synthetic-question','sourceRevision','q1','seconds',5),
    draft_question,
    jsonb_build_object('id','exit-a','kind','exit','prompt','Exit 1','options',audience_options,'correctOptionID','b','approved',true),
    jsonb_build_object('id','exit-b','kind','exit','prompt','Exit 2','options',audience_options,'correctOptionID','b','approved',true),
    jsonb_build_object('id','exit-c','kind','exit','prompt','Exit 3','options',audience_options,'correctOptionID','b','approved',true)
  ));

  perform pg_temp.live_assert(not has_function_privilege('authenticated','school.live_class_dispatch(text,jsonb,timestamptz)','execute'),
    'no controlled clock from public role');
  perform pg_temp.live_assert(not has_table_privilege('authenticated','school.live_class_answers','select'),'no raw ballot access');
  perform pg_temp.live_actor(teacher);
  begin
    perform public.live_class_request('start',start_body);
    raise exception 'staff password-only start passed';
  exception when sqlstate 'OK403' then null;
  end;
  perform pg_temp.live_actor(teacher,'aal2');
  state := school.live_class_dispatch('start',start_body,t);
  room := (state->>'sessionID')::uuid;
  perform pg_temp.live_assert(state->>'phase' = 'lobby' and not (state ? 'step') and state->>'role' = 'host','host enters lobby without future questions');
  perform pg_temp.live_assert(school.live_class_dispatch('start',start_body,t)->>'sessionID' = room::text,'start retry restores same room');
  begin
    perform school.live_class_dispatch('start',start_body || jsonb_build_object('board','teams'),t);
    raise exception 'changed start command payload passed';
  exception when sqlstate 'OK409' then null;
  end;
  begin
    perform school.live_class_dispatch('start',start_body || jsonb_build_object('commandID',gen_random_uuid()),t);
    raise exception 'second room passed';
  exception when sqlstate 'OK409' then null;
  end;

  scoped := jsonb_build_object('classID',room_a,'sessionID',room);
  data := school.live_class_dispatch('pair',scoped,t);
  project := data->>'displayToken';
  project2 := school.live_class_dispatch('pair',scoped,t)->>'displayToken';
  perform pg_temp.live_assert(project <> project2,'pair rotates token');
  cmd := gen_random_uuid();
  action := scoped || jsonb_build_object('action','open','expectedSequence',1,'commandID',cmd);
  state := school.live_class_dispatch('command',action,t);
  perform pg_temp.live_assert(state->'step'->>'caption' = 'Bonjour, la classe.' and not (state->'step'->>'showCountdown')::boolean,
    'exact trusted source selected without untrusted text override');
  perform pg_temp.live_assert(school.live_class_dispatch('command',action,t)->>'sequence' = '2','open is idempotent');
  begin
    perform school.live_class_dispatch('command',action || jsonb_build_object('action','close'),t);
    raise exception 'reused changed command passed';
  exception when sqlstate 'OK409' then null;
  end;
  perform pg_temp.live_actor(null);
  begin
    perform public.live_class_request('display',jsonb_build_object('sessionID',room,'displayToken',project));
    raise exception 'rotated display token passed';
  exception when sqlstate 'OK403' then null;
  end;
  state := public.live_class_request('display',jsonb_build_object('sessionID',room,'displayToken',project2));
  perform pg_temp.live_assert(state->>'role' = 'display' and state->'step'->>'caption' = 'Bonjour, la classe.'
    and not (state ? 'self') and not (state ? 'result'), 'anonymous display token is read-only and safely projected');
  begin
    perform public.live_class_request('command',scoped || jsonb_build_object('displayToken',project2));
    raise exception 'display token issued command';
  exception when sqlstate 'OK401' then null;
  end;

  perform pg_temp.live_actor(other);
  perform pg_temp.live_assert(school.live_class_dispatch('classes','{}',t)#>>'{classes,0,id}' = room_b::text,'B-only learner sees only B');
  begin
    perform school.live_class_dispatch('snapshot',scoped,t);
    raise exception 'B-only learner opened A';
  exception when sqlstate 'OK403' then null;
  end;
  perform pg_temp.live_actor(alice);
  state := school.live_class_dispatch('snapshot',scoped,t);
  perform pg_temp.live_assert(state->>'phase' = 'open' and not (state ? 'result') and state->'step'->>'id' = 'card',
    'late student opens the current safe step');
  begin
    update school.live_class_cards set caption = 'edited text' where class_id = room_a;
    raise exception 'mutated approved edition in place';
  exception when check_violation then null;
  end;
  update school.live_class_cards set revoked_at = t + interval '1 second' where class_id = room_a;
  state := school.live_class_dispatch('snapshot',scoped,t+interval '1 second');
  perform pg_temp.live_assert(state->>'sequence' = '3' and state->'step'->>'unavailable' = 'true'
    and not (state->'step' ? 'caption'),'revoked caption removed and sequence advanced');
  perform pg_temp.live_assert(school.live_class_dispatch('snapshot',scoped,t+interval '1 second')->>'sequence' = '3',
    'withdrawal not repeatedly sequenced');
  perform pg_temp.live_actor(coteacher,'aal2');
  perform pg_temp.live_assert(school.live_class_dispatch('snapshot',scoped,t+interval '2 seconds')->>'role' = 'student',
    'dual grant uses restricted learner projection by default');
  perform pg_temp.live_assert(school.live_class_dispatch('snapshot',scoped || '{"role":"host"}',t+interval '2 seconds')->>'role' = 'host',
    'explicit role may narrow to separately authorized current staff grant');
  state := school.live_class_dispatch('command',scoped || jsonb_build_object('action','close','expectedSequence',3,'commandID',gen_random_uuid()),t+interval '2 seconds');
  perform pg_temp.live_assert(state->>'sequence' = '4','current co-teacher may close');
  state := school.live_class_dispatch('command',scoped || jsonb_build_object('action','advance','expectedSequence',4,'commandID',gen_random_uuid()),t+interval '2 seconds');
  state := school.live_class_dispatch('command',scoped || jsonb_build_object('action','open','expectedSequence',5,'commandID',gen_random_uuid()),t+interval '3 seconds');
  perform pg_temp.live_assert(state->'step'->>'id' = 'poll' and (state->'step'->>'showCountdown')::boolean,'timed poll starts');
  state := school.live_class_dispatch('command',scoped || jsonb_build_object('action','close','expectedSequence',6,'commandID',gen_random_uuid()),t+interval '4 seconds');
  perform pg_temp.live_assert(not (state ? 'result'),'close conceals key and counts until reveal');

  perform pg_temp.live_actor(alice);
  data := scoped || jsonb_build_object('stepID','poll','optionID','a');
  state := school.live_class_dispatch('submit',data,t+interval '5.500 seconds');
  perform pg_temp.live_assert(state#>>'{submission,status}' = 'accepted','exact grace boundary accepted');
  state := school.live_class_dispatch('submit',data || '{"optionID":"b"}',t+interval '5.501 seconds');
  perform pg_temp.live_assert(state#>>'{submission,status}' = 'duplicate','device retry cannot replace first accepted answer');
  perform pg_temp.live_actor(bob);
  state := school.live_class_dispatch('submit',data || '{"optionID":"b"}',t+interval '5.499 seconds');
  perform pg_temp.live_assert(state#>>'{submission,status}' = 'accepted','second eligible choice within boundary');
  perform pg_temp.live_actor(late);
  state := school.live_class_dispatch('submit',data,t+interval '5.501 seconds');
  perform pg_temp.live_assert(state#>>'{submission,status}' = 'missed','one millisecond beyond grace rejected');
  perform pg_temp.live_actor(teacher,'aal2');
  action := scoped || jsonb_build_object('action','reveal','expectedSequence',7,'commandID',gen_random_uuid());
  begin
    perform school.live_class_dispatch('command',action,t+interval '5.500 seconds');
    raise exception 'reveal raced inclusive grace end';
  exception when sqlstate 'OK409' then null;
  end;
  state := school.live_class_dispatch('command',action,t+interval '5.501 seconds');
  perform pg_temp.live_assert(state#>>'{result,counts,a}' = '1' and state#>>'{result,counts,b}' = '1'
    and not (state->'result' ? 'correctOptionID') and not (state ? 'board'),
    'poll aggregates distinct ungraded ballots without disclosing a board');
  perform pg_temp.live_assert(not exists(select from school.live_class_answers a where a.session_id = room and a.option_id is not null),
    'raw ballot cleared upon finalization');
  perform pg_temp.live_assert(not exists(select from school.live_class_scores s where s.session_id = room
    and (s.points > 0 or s.recognition_count > 0 or s.scored_round_count > 0)),
    'poll cannot award points, recognition, or a leaderboard entry');

  state := school.live_class_dispatch('command',scoped || jsonb_build_object('action','advance','expectedSequence',8,'commandID',gen_random_uuid()),t+interval '6 seconds');
  state := school.live_class_dispatch('command',scoped || jsonb_build_object('action','open','expectedSequence',9,'commandID',gen_random_uuid()),t+interval '6 seconds');
  perform pg_temp.live_assert(state->'step'->>'id' = 'checked' and not (state->'step' ? 'correctOptionID')
    and not (state ? 'board') and not (state ? 'result'),'pre-reveal host projection excludes key and board');
  perform pg_temp.live_actor(alice);
  perform school.live_class_dispatch('snapshot',scoped,t+interval '6 seconds');
  data := scoped || jsonb_build_object('stepID','checked','optionID','a','elapsedMs',1500,'nickname','private name');
  state := school.live_class_dispatch('submit',data,t+interval '8 seconds');
  perform pg_temp.live_assert(state#>>'{submission,status}' = 'accepted' and state#>>'{self,answered}' = 'true',
    'stable option ID grades independent of display order');
  perform pg_temp.live_actor(bob);
  perform school.live_class_dispatch('snapshot',scoped,t+interval '6 seconds');
  perform school.live_class_dispatch('snapshot',scoped,t+interval '7.9 seconds');
  state := school.live_class_dispatch('submit',data || '{"elapsedMs":1990}',t+interval '8 seconds');
  perform pg_temp.live_assert(state#>>'{submission,status}' = 'accepted','different admissible elapsed times accepted');
  perform pg_temp.live_actor(late);
  perform school.live_class_dispatch('submit',data || '{"elapsedMs":5}',t+interval '8 seconds');
  perform pg_temp.live_actor(teacher,'aal2');
  state := school.live_class_dispatch('command',scoped || jsonb_build_object('action','close','expectedSequence',10,'commandID',gen_random_uuid()),t+interval '9 seconds');
  state := school.live_class_dispatch('command',scoped || jsonb_build_object('action','reveal','expectedSequence',11,'commandID',gen_random_uuid()),t+interval '11 seconds');
  perform pg_temp.live_assert(state#>>'{result,correctOptionID}' = 'a' and state#>>'{result,counts,a}' = '3',
    'reveal exposes key and aggregate only');
  perform pg_temp.live_assert(state#>>'{board,leaders,0,points}' = '127' and state#>>'{board,leaders,1,rank}' = '1'
    and state#>>'{board,leaders,2,points}' = '100' and state::text not like '%private name%',
    'valid elapsed times share score, implausible elapsed degrades to accuracy, pseudonyms only');
  perform pg_temp.live_assert((select sum(s.recognition_count) from school.live_class_scores s where s.session_id = room) = 3,
    'checked item earns one recognition per qualified accepted participant');
  perform pg_temp.live_assert((select s.participation_seconds from school.live_class_scores s where s.session_id = room and s.student_id = bob) = 2
    and (select s.participation_seconds from school.live_class_scores s where s.session_id = room and s.student_id = late) = 0,
    'participation time uses first real issuance, survives reconnect unchanged, and is absent without issuance');
  perform pg_temp.live_assert(not exists(select from school.live_class_answers a where a.session_id = room and a.first_issued_at is not null),
    'first-issue timestamps are cleared along with each raw ballot');
  seq_before := (state->>'sequence')::bigint;
  update school.class_memberships set revoked_at = t+interval '11 seconds' where id = alice_grant;
  state := school.live_class_dispatch('snapshot',scoped,t+interval '11 seconds');
  perform pg_temp.live_assert((state->>'sequence')::bigint = seq_before + 1
    and jsonb_array_length(state#>'{board,leaders}') = 2,'current member revoke refreshes board before delivery');
  perform pg_temp.live_actor(alice);
  begin
    perform school.live_class_dispatch('snapshot',scoped,t+interval '11 seconds');
    raise exception 'revoked learner read past grant';
  exception when sqlstate 'OK403' then null;
  end;
  insert into school.class_memberships (class_id,actor_id,role,age_band,valid_from)
    values (room_a,alice,'student','18_plus',t+interval '11 seconds');

  perform pg_temp.live_actor(teacher,'aal2');
  sequence := seq_before + 1;
  for transition in select x from unnest(array['advance','open','close','reveal','advance','open','close','reveal','advance','open','close','reveal','advance','open','close','reveal']) x
  loop
    t := t + interval '2 seconds';
    state := school.live_class_dispatch('command',scoped || jsonb_build_object('action',transition,
      'expectedSequence',sequence,'commandID',gen_random_uuid()),t+interval '12 seconds');
    sequence := (state->>'sequence')::bigint;
    if transition = 'open' then
      perform pg_temp.live_actor(bob);
      perform school.live_class_dispatch('submit',scoped || jsonb_build_object('stepID',state#>>'{step,id}','optionID','b'),
        t+interval '13 seconds');
      if state#>>'{step,id}' = 'draft' then
        perform pg_temp.live_actor(alice);
        perform school.live_class_dispatch('submit',scoped || '{"stepID":"draft","optionID":"a"}',t+interval '13 seconds');
      end if;
      perform pg_temp.live_actor(teacher,'aal2');
    end if;
  end loop;
  perform pg_temp.live_assert(state#>>'{step,kind}' = 'exit' and state->>'phase' = 'revealed','all three exit ticket steps run');
  perform pg_temp.live_assert((select s.recognition_count from school.live_class_scores s where s.session_id = room and s.student_id = bob) = 1,
    'teacher-approved draft and exit game points do not produce checked-item recognition');
  perform pg_temp.live_assert((select s.points = 0 and s.recognition_count = 0 from school.live_class_scores s
    where s.session_id = room and s.student_id = alice),'new grant cannot revive points from the revoked grant');
  cmd := gen_random_uuid();
  action := scoped || jsonb_build_object('action','end','expectedSequence',sequence,'commandID',cmd);
  state := school.live_class_dispatch('command',action,t+interval '15 seconds');
  perform pg_temp.live_assert(state->>'phase' = 'ended' and not (state ? 'step'),'ending restores a clean learner route');
  perform pg_temp.live_assert(school.live_class_dispatch('command',action,t+interval '15 seconds')->>'sequence' = state->>'sequence',
    'end retry preserves final sequence');
  perform pg_temp.live_assert(not exists(select from school.live_class_answers a where a.session_id = room),'end disposes even dedupe receipts');
  perform pg_temp.live_assert((select steps from school.live_class_sessions where id = room) = '[]'::jsonb,'end clears future authored content');
  perform pg_temp.live_actor(null);
  begin
    perform public.live_class_request('display',jsonb_build_object('sessionID',room,'displayToken',project2));
    raise exception 'ended display still granted';
  exception when sqlstate 'OK403' then null;
  end;

  perform pg_temp.live_actor(teacher,'aal2');
  insert into school.live_class_cards(class_id,source_id,source_revision,target_language,policy_revision,audience,prompt,caption,valid_until)
    values (teen_room,'adult-only-card','r1','fr',1,'adult','Internal adult source','Adult-only synthetic caption',t+interval '8 hours');
  start_body := jsonb_build_object('classID',teen_room,'commandID',gen_random_uuid(),'steps',jsonb_build_array(
    jsonb_build_object('id','card','kind','card','sourceID','adult-only-card','sourceRevision','r1')));
  begin
    perform school.live_class_dispatch('start',start_body,t+interval '20 seconds');
    raise exception 'adult-only source admitted to teen college audience';
  exception when sqlstate 'OK403' then null;
  end;
  state := school.live_class_dispatch('start',start_body || jsonb_build_object('steps',jsonb_build_array(draft_question)),t+interval '20 seconds');
  scoped := jsonb_build_object('classID',teen_room,'sessionID',state->>'sessionID');
  state := school.live_class_dispatch('command',scoped || jsonb_build_object('action','open','expectedSequence',1,'commandID',gen_random_uuid()),t+interval '20 seconds');
  perform pg_temp.live_actor(teen);
  state := school.live_class_dispatch('snapshot',scoped,t+interval '21 seconds');
  perform pg_temp.live_assert(state->>'role' = 'student' and (state#>>'{step,showCountdown}')::boolean and not (state ? 'board'),
    'teen college learner uses guarded timed path with board off by default');
  update public.classrooms set lifecycle_state = 'archiving' where id = teen_room;
  begin
    perform school.live_class_dispatch('snapshot',scoped,t+interval '22 seconds');
    raise exception 'archiving classroom still exposed its open prompt';
  exception when sqlstate 'OK403' then null;
  end;
  perform pg_temp.live_actor(teacher,'aal2');
  start_body := jsonb_build_object('classID',kids_room,'commandID',gen_random_uuid(),'board','individual','steps',jsonb_build_array(draft_question));
  begin
    perform school.live_class_dispatch('start',start_body,t+interval '20 seconds');
    raise exception 'Kids class without capability passed';
  exception when sqlstate 'OK403' then null;
  end;
  insert into school.live_class_kids_policy(class_id,enabled,minimum_age) values (kids_room,true,4);
  begin
    perform school.live_class_dispatch('start',start_body,t+interval '20 seconds');
    raise exception 'Kids unchecked draft passed';
  exception when sqlstate 'OK403' then null;
  end;
  insert into school.live_class_questions(class_id,source_id,source_revision,target_language,policy_revision,audience,kind,prompt,options,correct_option_id,valid_until)
    values (kids_room,'synthetic-kids','k1','fr',1,'kids','quiz','Synthetic Kids check',audience_options,'a',t+interval '8 hours');
  start_body := start_body || jsonb_build_object('steps',jsonb_build_array(
    jsonb_build_object('id','kids-step','kind','quiz','sourceID','synthetic-kids','sourceRevision','k1','seconds',5)));
  state := school.live_class_dispatch('start',start_body,t+interval '20 seconds');
  kid_session := (state->>'sessionID')::uuid;
  scoped := jsonb_build_object('classID',kids_room,'sessionID',kid_session);
  state := school.live_class_dispatch('command',scoped || jsonb_build_object('action','open','expectedSequence',1,'commandID',gen_random_uuid()),t+interval '20 seconds');
  perform pg_temp.live_assert(state#>>'{step,showCountdown}' = 'false' and not (state->'step' ? 'closesAt'),'young Kids path has no countdown');
  perform pg_temp.live_actor(young);
  begin
    perform school.live_class_dispatch('snapshot',scoped,t+interval '21 seconds');
    raise exception 'adult client opened Kids class';
  exception when sqlstate 'OK403' then null;
  end;
  perform pg_temp.live_actor(young,'aal1',true);
  state := school.live_class_dispatch('snapshot',scoped,t+interval '21 seconds');
  perform pg_temp.live_assert(state->>'role' = 'student' and (select board from school.live_class_sessions where id = kid_session) = 'teams',
     'trusted Kids client admitted and individual board downgraded');
  perform school.live_class_dispatch('submit',scoped || '{"stepID":"kids-step","optionID":"a"}',t+interval '22 seconds');
  perform pg_temp.live_actor(teacher,'aal2');
  perform school.live_class_dispatch('command',scoped || jsonb_build_object('action','close',
    'expectedSequence',2,'commandID',gen_random_uuid()),t+interval '23 seconds');
  state := school.live_class_dispatch('command',scoped || jsonb_build_object('action','reveal',
    'expectedSequence',3,'commandID',gen_random_uuid()),t+interval '25 seconds');
  perform pg_temp.live_assert(state#>'{board,leaders}' = '[]'::jsonb and state#>'{result,counts}' = '{}'::jsonb,
    'singleton Kids activity exposes neither an identifiable team score nor a vote count');
  project := school.live_class_dispatch('pair',scoped,t+interval '26 seconds')->>'displayToken';
  update school.class_memberships set revoked_at = t+interval '27 seconds' where id = kids_grant;
  perform pg_temp.live_actor(null);
  begin
    perform school.live_class_dispatch('display',jsonb_build_object('sessionID',kid_session,'displayToken',project),t+interval '27 seconds');
    raise exception 'revoked staff pairing exposed a projection';
  exception when sqlstate 'OK403' then null;
  end;
  perform school.live_class_prune(t+interval '27 seconds');
  perform pg_temp.live_assert((select phase from school.live_class_sessions where id = kid_session) = 'ended','expired authority retires session');
  perform school.live_class_prune(t+interval '31 days');
  perform pg_temp.live_assert(not exists(select from school.live_class_scores) and not exists(select from school.live_class_results),
    'term retention purges live scores and aggregate records');
  raise notice 'Live classroom checks passed (authority, state, privacy, grace, timing, Kids, and retention)';
end
$$;
