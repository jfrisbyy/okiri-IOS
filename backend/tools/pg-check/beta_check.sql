do $$
declare r record;
begin
  if (select count(*) from launch where app_version = 'phase1') <> 3 then raise exception 'incomplete day zero or duplicate cohorts'; end if;
  select * into strict r from launch where app_version = 'phase1' and installs = 2;
  if (r.day0_played, r.day0_lookup, r.day0_answer, r.day0_unavailable, r.median_seconds_to_frame,
      r.returned_d1, r.returned_d7, r.recall_d1, r.d1_pct, r.d7_pct)
      is distinct from (1::bigint,1::bigint,1::bigint,1::bigint,60::numeric,1::bigint,1::bigint,1::bigint,50::numeric,50::numeric)
    then raise exception 'unexpected mature counts %', r; end if;
  select * into strict r from launch where app_version = 'phase1' and cohort_day = (now() at time zone 'UTC')::date - 1;
  if r.d1_pct is not null or r.d7_pct is not null or r.returned_d1 is not null or r.recall_d1 is not null
    then raise exception 'partial D1 reported %', r; end if;
  select * into strict r from launch where app_version = 'phase1' and cohort_day = (now() at time zone 'UTC')::date - 5;
  if r.d1_pct <> 100 or r.recall_d1 <> 0 or r.d7_pct is not null or r.returned_d7 is not null
    then raise exception 'early, prompted or unrelated recall %', r; end if;
end $$;
rollback;
