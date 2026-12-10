-- Synthetic PostgreSQL concurrency fixtures shared by independent connections.
insert into auth.users(id) values ('f1000000-0000-4000-8000-000000000001'),('f1000000-0000-4000-8000-000000000002');
insert into school.orgs(id,kind) values ('f1000000-0000-4000-8000-000000000010','school');
insert into public.classrooms(id,organization_id,name,target_language,target_level,grade,
  term_starts_at,term_ends_at,lifecycle_state,lifecycle_effective_at)
select id::uuid,'f1000000-0000-4000-8000-000000000010','Synthetic concurrent replay','fr','A1','higher_ed',
  clock_timestamp()-interval '1 hour',clock_timestamp()+interval '1 day','active',clock_timestamp()-interval '1 hour'
from unnest(array['f1000000-0000-4000-8000-0000000000a1','f1000000-0000-4000-8000-0000000000b1']) id;
insert into school.class_memberships(class_id,actor_id,role,age_band,valid_from)
select id, 'f1000000-0000-4000-8000-000000000001','teacher',null,clock_timestamp()-interval '1 hour'
from public.classrooms where organization_id = 'f1000000-0000-4000-8000-000000000010';
insert into school.class_memberships(class_id,actor_id,role,age_band,valid_from)
values ('f1000000-0000-4000-8000-0000000000b1','f1000000-0000-4000-8000-000000000002','student','18_plus',clock_timestamp()-interval '1 hour');
insert into school.live_class_cards(class_id,source_id,source_revision,target_language,policy_revision,audience,prompt,caption,valid_until)
values ('f1000000-0000-4000-8000-0000000000a1','concurrent-card','r1','fr',1,'adult','Synthetic card','Synthetic caption',clock_timestamp()+interval '1 hour');

do $$
declare
  a uuid := 'f1000000-0000-4000-8000-0000000000a1';
  b uuid := 'f1000000-0000-4000-8000-0000000000b1';
  room_a uuid;
  room_b uuid;
  poll_step jsonb := '{"id":"vote","kind":"poll","prompt":"Test vote","options":[{"id":"yes","text":"Yes"},{"id":"no","text":"No"}],"seconds":300}';
  ctx jsonb;
begin
  perform set_config('request.jwt.claim.sub','f1000000-0000-4000-8000-000000000001',true);
  perform set_config('request.jwt.claims','{"role":"authenticated","aal":"aal2"}',true);
  room_a := (public.live_class_request('start',jsonb_build_object('classID',a,'commandID',gen_random_uuid(),'steps',
    jsonb_build_array('{"id":"card","kind":"card","sourceID":"concurrent-card","sourceRevision":"r1"}'::jsonb,poll_step)))->>'sessionID')::uuid;
  room_b := (public.live_class_request('start',jsonb_build_object('classID',b,'commandID',gen_random_uuid(),'steps',
    jsonb_build_array(poll_step)))->>'sessionID')::uuid;
  ctx := jsonb_build_object('classID',a,'sessionID',room_a);
  perform public.live_class_request('command',ctx || jsonb_build_object('action','open','expectedSequence',1,'commandID',gen_random_uuid()));
  perform public.live_class_request('command',ctx || jsonb_build_object('action','close','expectedSequence',2,'commandID',gen_random_uuid()));
  ctx := jsonb_build_object('classID',b,'sessionID',room_b);
  perform public.live_class_request('command',ctx || jsonb_build_object('action','open','expectedSequence',1,'commandID',gen_random_uuid()));
end
$$;
