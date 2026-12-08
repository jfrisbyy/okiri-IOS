-- pg_cron stand-ins for run_account_deletion_check.sh: 0019 and 0020 (un)schedule jobs; here that is a no-op.
-- Test scaffolding only; never applied to a project. (0021's own schedule checks pg_extension and skips itself.)
create schema if not exists cron;
create table if not exists cron.job (jobid bigint generated always as identity, jobname text, schedule text, command text);
create or replace function cron.schedule(p_name text, p_schedule text, p_command text) returns bigint
  language sql as $$ insert into cron.job (jobname, schedule, command) values (p_name, p_schedule, p_command) returning jobid $$;
create or replace function cron.unschedule(p_name text) returns boolean
  language sql as $$ delete from cron.job where jobname = p_name returning true $$;
