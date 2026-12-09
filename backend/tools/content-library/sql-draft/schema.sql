-- DRAFT — not a migration; numbering is assigned by the Okiri lead.
-- Offline design for review only. No runner in this package opens a database.
-- Intended for PostgreSQL 15+. All IDs are provided by the trusted importer.
CREATE TABLE lib_sources (
    id text PRIMARY KEY, name text NOT NULL, kind text NOT NULL,
    default_tier text NOT NULL CHECK (default_tier IN ('A','B','C')),
    terms_url text, terms_hash text, host text NOT NULL, enabled boolean NOT NULL DEFAULT false,
    rechecked_at timestamptz
);
CREATE TABLE lib_works (
    id uuid PRIMARY KEY, work_key text NOT NULL UNIQUE, original_language text, title text NOT NULL,
    creators jsonb NOT NULL, first_published integer, external_ids jsonb NOT NULL DEFAULT '{}'
);
CREATE INDEX lib_works_external ON lib_works USING gin (external_ids);
CREATE TABLE lib_editions (
    id uuid PRIMARY KEY, source_id text NOT NULL REFERENCES lib_sources,
    source_item_id text NOT NULL, work_id uuid NOT NULL REFERENCES lib_works,
    language text NOT NULL, title text NOT NULL, creators jsonb NOT NULL,
    first_published integer, formats text[] NOT NULL, status text NOT NULL DEFAULT 'catalogued'
        CHECK (status IN ('catalogued','cleared','refused','fetched','active','withdrawn')),
    refusal_code text, rights_id uuid, current_version integer, kids_guess text,
    audience text NOT NULL DEFAULT 'unreviewed', manifest_row jsonb NOT NULL,
    UNIQUE(source_id,source_item_id)
);
CREATE INDEX lib_editions_language_status ON lib_editions(language,status);
CREATE INDEX lib_editions_work ON lib_editions(work_id);
CREATE TABLE lib_rights (
    id uuid PRIMARY KEY, edition_id uuid NOT NULL REFERENCES lib_editions,
    version integer NOT NULL CHECK (version > 0), licence text, tier text, rule text,
    flags jsonb NOT NULL, storefront_blocks text[] NOT NULL, evidence jsonb NOT NULL,
    state text NOT NULL CHECK (state IN ('PUBLIC_DOMAIN','OPEN_LICENSED','BLOCKED','UNKNOWN')),
    checked_by text NOT NULL, checked_at timestamptz NOT NULL, rule_version text NOT NULL,
    UNIQUE(edition_id,version), UNIQUE(edition_id,id)
);
ALTER TABLE lib_editions ADD FOREIGN KEY(id,rights_id) REFERENCES lib_rights(edition_id,id)
    DEFERRABLE INITIALLY DEFERRED;
CREATE TABLE lib_edition_versions (
    edition_id uuid REFERENCES lib_editions, version integer CHECK(version > 0), blob_key text,
    blob_sha256 text NOT NULL CHECK (blob_sha256 ~ '^[a-f0-9]{64}$'),
    PRIMARY KEY(edition_id,version), UNIQUE(edition_id,blob_sha256)
);
CREATE INDEX lib_versions_blob ON lib_edition_versions(blob_sha256);
ALTER TABLE lib_editions ADD FOREIGN KEY(id,current_version)
    REFERENCES lib_edition_versions(edition_id,version) DEFERRABLE INITIALLY DEFERRED;
CREATE TABLE lib_media (
    key text PRIMARY KEY, bucket text NOT NULL, bytes bigint NOT NULL CHECK (bytes >= 0),
    mime text NOT NULL, width integer, height integer, duration_ms bigint, phash text,
    ref_count bigint NOT NULL DEFAULT 0 CHECK(ref_count >= 0)
);
CREATE INDEX lib_media_phash ON lib_media(phash);
CREATE TABLE lib_atoms (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY, stable_key uuid NOT NULL UNIQUE,
    edition_id uuid NOT NULL, edition_version integer NOT NULL, kind text NOT NULL
        CHECK(kind IN ('chapter','page','paragraph','line','quote','image','audio_span','panel')),
    seq integer NOT NULL, parent_atom_id bigint, locator jsonb NOT NULL, language text NOT NULL,
    text_content text CHECK (octet_length(text_content) <= 8192), media_key text REFERENCES lib_media,
    tier text, flags jsonb NOT NULL, attribution jsonb NOT NULL, content_hash text NOT NULL,
    lex jsonb, lexicon_version text, topics jsonb, safety jsonb, audience text NOT NULL,
    status text NOT NULL, UNIQUE(edition_id,edition_version,id),
    FOREIGN KEY(edition_id,edition_version) REFERENCES lib_edition_versions,
    FOREIGN KEY(edition_id,edition_version,parent_atom_id)
        REFERENCES lib_atoms(edition_id,edition_version,id)
);
CREATE INDEX lib_atoms_sequence ON lib_atoms(edition_id,edition_version,kind,seq);
CREATE INDEX lib_atoms_hash ON lib_atoms(content_hash);
CREATE INDEX lib_atoms_active ON lib_atoms(language,kind) WHERE status='active';
CREATE TABLE lib_derivatives (
    id uuid PRIMARY KEY, kind text NOT NULL, language text NOT NULL, level text,
    atom_from bigint REFERENCES lib_atoms, atom_to bigint REFERENCES lib_atoms,
    recipe jsonb NOT NULL, generator jsonb NOT NULL, generator_hash text NOT NULL,
    payload jsonb CHECK(pg_column_size(payload) <= 65536), media_key text REFERENCES lib_media,
    checks jsonb, judged jsonb, cost_micro_usd bigint CHECK(cost_micro_usd >= 0),
    status text NOT NULL CHECK(status IN ('queued','ready','failed','superseded','withdrawn'))
);
CREATE UNIQUE INDEX lib_derivatives_recipe ON lib_derivatives(kind,atom_from,atom_to,level,generator_hash)
    NULLS NOT DISTINCT WHERE atom_from IS NOT NULL AND atom_to IS NOT NULL;
CREATE INDEX lib_derivatives_lookup ON lib_derivatives(kind,language,level,status);
CREATE TABLE lib_lineage (
    derivative_id uuid NOT NULL REFERENCES lib_derivatives, input_atom bigint REFERENCES lib_atoms,
    input_derivative uuid REFERENCES lib_derivatives,
    CHECK (num_nonnulls(input_atom,input_derivative)=1),
    CHECK (input_derivative IS DISTINCT FROM derivative_id)
);
CREATE UNIQUE INDEX lib_lineage_atom ON lib_lineage(input_atom,derivative_id) WHERE input_atom IS NOT NULL;
CREATE UNIQUE INDEX lib_lineage_derived ON lib_lineage(input_derivative,derivative_id) WHERE input_derivative IS NOT NULL;
CREATE TABLE lib_withdrawals (
    id uuid PRIMARY KEY, scope text NOT NULL CHECK (scope IN ('source','work','edition','atom')),
    scope_id text NOT NULL, reason text NOT NULL, opened timestamptz NOT NULL, closed timestamptz, evidence jsonb NOT NULL
);
CREATE TABLE lib_blocklist (
    content_hash text, withdrawal_id uuid REFERENCES lib_withdrawals, PRIMARY KEY(content_hash,withdrawal_id)
);
CREATE TABLE lib_jobs (
    job_key text PRIMARY KEY, stage text NOT NULL, source_id text REFERENCES lib_sources,
    cursor jsonb, leased_until timestamptz, heartbeat_at timestamptz, attempts integer NOT NULL DEFAULT 0,
    status text NOT NULL, counts jsonb, last_error text
);
CREATE INDEX lib_jobs_lease ON lib_jobs(stage,status,leased_until);
CREATE TABLE lib_dead_letter (
    job_key text REFERENCES lib_jobs, attempt integer, diagnostic jsonb NOT NULL, PRIMARY KEY(job_key,attempt)
);
CREATE TABLE lib_host_policy (
    host text PRIMARY KEY, requests_per_second numeric NOT NULL CHECK(requests_per_second > 0),
    burst integer NOT NULL CHECK(burst > 0), robots_notes text, user_agent text, blocked_until timestamptz
);
-- No client policies, grants, functions, users, production connection instructions or seed inserts.
ALTER TABLE lib_sources ENABLE ROW LEVEL SECURITY;
ALTER TABLE lib_works ENABLE ROW LEVEL SECURITY;
ALTER TABLE lib_editions ENABLE ROW LEVEL SECURITY;
ALTER TABLE lib_edition_versions ENABLE ROW LEVEL SECURITY;
ALTER TABLE lib_rights ENABLE ROW LEVEL SECURITY;
ALTER TABLE lib_media ENABLE ROW LEVEL SECURITY;
ALTER TABLE lib_atoms ENABLE ROW LEVEL SECURITY;
ALTER TABLE lib_derivatives ENABLE ROW LEVEL SECURITY;
ALTER TABLE lib_lineage ENABLE ROW LEVEL SECURITY;
ALTER TABLE lib_withdrawals ENABLE ROW LEVEL SECURITY;
ALTER TABLE lib_blocklist ENABLE ROW LEVEL SECURITY;
ALTER TABLE lib_jobs ENABLE ROW LEVEL SECURITY;
ALTER TABLE lib_dead_letter ENABLE ROW LEVEL SECURITY;
ALTER TABLE lib_host_policy ENABLE ROW LEVEL SECURITY;
