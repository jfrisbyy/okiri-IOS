-- Stub for local pg-checks only (run_full_chain_check.sh); never applied to a project.
create schema if not exists cron;
create table if not exists cron.job (jobid bigint generated always as identity primary key, jobname text, schedule text, command text);
create table if not exists cron.job_run_details (runid bigint generated always as identity, jobid bigint, status text, start_time timestamptz);
create or replace function cron.schedule(p_name text, p_schedule text, p_command text) returns bigint language plpgsql as $$
declare v bigint; begin
  update cron.job set schedule = p_schedule, command = p_command where jobname = p_name returning jobid into v;
  if v is null then insert into cron.job (jobname, schedule, command) values (p_name, p_schedule, p_command) returning jobid into v; end if;
  return v; end $$;
create or replace function cron.unschedule(p_name text) returns boolean language plpgsql as $$
begin delete from cron.job where jobname = p_name; if not found then raise exception 'could not find valid entry for job ''%''', p_name; end if; return true; end $$;
create or replace function cron.unschedule(p_id bigint) returns boolean language sql as $$ delete from cron.job where jobid = p_id returning true $$;
