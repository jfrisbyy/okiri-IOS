-- Daily service totals for the last 30 completed UTC days. The shared TTS counter
-- already includes account use. Its scope cannot be narrowed to one cohort or language.
with calendar as (
  select (now() at time zone 'UTC')::date as today
), days as (
  select today - n as day from calendar cross join generate_series(1,30) n
), active as (
  select (client_ts at time zone 'UTC')::date as day, count(distinct install_id) as installs,
         count(distinct install_id) filter (where platform = 'ios'
           and properties ->> 'targetLanguage' = 'fr') as french_ios_installs
  from public.events cross join calendar
  where event_name = 'session_start' and client_ts >= ((today - 30)::timestamp at time zone 'UTC')
    and client_ts < (today::timestamp at time zone 'UTC')
  group by 1
), llm as (
  select day, sum(micro_usd) as estimated_llm_micro_usd
  from public.llm_ledger where day in (select day from days) group by day
)
select d.day, coalesce(a.installs,0) as observed_active_installs,
       coalesce(a.french_ios_installs,0) as observed_french_ios_installs,
       c.used as service_tts_chars,
       round(c.used::numeric / nullif(a.installs,0), 2) as tts_chars_per_active_install,
       l.estimated_llm_micro_usd
from days d left join active a using (day)
left join public.daily_counters c on c.day = d.day and c.kind = 'tts_chars'
left join llm l on l.day = d.day
order by d.day desc;
