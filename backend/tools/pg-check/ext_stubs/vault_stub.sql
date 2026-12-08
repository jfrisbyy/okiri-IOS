-- Stub for local pg-checks only (run_full_chain_check.sh); never applied to a project.
create schema if not exists vault;
create table if not exists vault.secrets (id uuid primary key default gen_random_uuid(), name text unique, secret text);
create or replace view vault.decrypted_secrets as select id, name, secret as decrypted_secret from vault.secrets;
create or replace function vault.create_secret(p_secret text, p_name text) returns uuid language sql as $$ insert into vault.secrets(name, secret) values (p_name, p_secret) returning id $$;
create schema if not exists extensions;
