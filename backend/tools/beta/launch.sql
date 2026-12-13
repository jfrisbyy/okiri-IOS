-- Read-only, French iOS. Each installation enters on its first observed French session in the
-- retained event window. Day 0 must be complete, and immature D1 and D7 cells remain NULL.
-- Run with a role permitted to read all adult events. Do not expose the underlying rows to a client.
with calendar as (
  select (now() at time zone 'UTC')::date as today
), first_session as (
  select distinct on (install_id) install_id, app_version, user_id is null as began_as_guest,
         client_ts as opened_at, (client_ts at time zone 'UTC')::date as cohort_day
  from public.events
  where platform = 'ios' and event_name = 'session_start' and properties ->> 'targetLanguage' = 'fr'
  order by install_id, client_ts, id
), visits as (
  select f.*, e.id, e.event_name, e.client_ts, (e.client_ts at time zone 'UTC')::date - f.cohort_day as day_n,
         nullif(e.properties ->> 'conceptId', '') as concept_id,
         e.properties ->> 'evidenceKind' in ('recall','production')
           and e.properties @> '{"firstTry":true,"correct":true}' as correct_first
  from first_session f
  join public.events e on e.install_id = f.install_id cross join calendar c
  where e.client_ts >= f.opened_at
    and e.platform = 'ios' and e.properties ->> 'targetLanguage' = 'fr'
    and e.event_name in ('session_start','feed_card_view','word_tap','lookup_shown','playback_first_frame',
                         'learning_card_answer','playback_unavailable','first_session_complete')
    and f.cohort_day between c.today - 30 and c.today - 1
    and (e.client_ts at time zone 'UTC')::date - f.cohort_day in (0,1,7)
), concepts as (
  select install_id, concept_id,
         max(client_ts) filter (where day_n = 0) as last_day0_answer,
         (array_agg(id order by client_ts, id) filter (where day_n = 1))[1] as first_day1_answer
  from visits where day_n in (0,1) and event_name = 'learning_card_answer' and concept_id is not null
  group by install_id, concept_id
), per_install as (
  select v.install_id, cohort_day, app_version, began_as_guest,
    min(extract(epoch from client_ts - opened_at))
      filter (where day_n = 0 and event_name = 'playback_first_frame') as seconds_to_frame,
    bool_or(day_n = 0 and event_name = 'lookup_shown') as lookup,
    bool_or(day_n = 0 and event_name = 'learning_card_answer') as answered,
    bool_or(day_n = 0 and event_name = 'playback_unavailable') as unavailable,
    bool_or(day_n = 0 and event_name = 'first_session_complete') as completed,
    bool_or(day_n = 1 and event_name <> 'playback_unavailable') as d1,
    bool_or(day_n = 7 and event_name <> 'playback_unavailable') as d7,
    -- A delayed independent answer on a concept attempted on the first day. This measures an
    -- observed answer, not mastery. The 12-hour floor prevents a midnight crossover counting.
    bool_or(day_n = 1 and v.id = previous.first_day1_answer and correct_first
            and client_ts >= previous.last_day0_answer + interval '12 hours') as recall
  from visits v left join concepts previous using (install_id, concept_id)
  group by v.install_id, cohort_day, app_version, began_as_guest
)
select cohort_day, app_version, began_as_guest, count(*) as installs,
       count(seconds_to_frame) as day0_played,
       round((percentile_cont(0.5) within group (order by seconds_to_frame))::numeric, 2) as median_seconds_to_frame,
       count(*) filter (where lookup) as day0_lookup,
       count(*) filter (where answered) as day0_answer,
       count(*) filter (where completed) as day0_completed,
       count(*) filter (where unavailable) as day0_unavailable,
       case when cohort_day + 1 < today then count(*) filter (where d1) end as returned_d1,
       case when cohort_day + 1 < today then count(*) filter (where recall) end as recall_d1,
       case when cohort_day + 1 < today then round(100 * avg(d1::int), 1) end as d1_pct,
       case when cohort_day + 7 < today then count(*) filter (where d7) end as returned_d7,
       case when cohort_day + 7 < today then round(100 * avg(d7::int), 1) end as d7_pct
from per_install cross join calendar
group by today, cohort_day, app_version, began_as_guest
order by cohort_day desc, app_version, began_as_guest;
