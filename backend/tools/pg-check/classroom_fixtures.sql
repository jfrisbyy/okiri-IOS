-- Synthetic French classrooms for isolated lifecycle/grants/discussions checks.
-- For the combined check, seed the organization in 0048 before loading these
-- rows, and add actor grants after 0050. Use 2026-12-08T12:00:00Z as the test time.
insert into public.classrooms (
  id, organization_id, name, target_language, target_level, grade,
  term_starts_at, term_ends_at, lifecycle_state, lifecycle_effective_at,
  news_enabled, maturity_ceiling
) values
  ('10000000-0000-4000-8000-0000000000a1', '10000000-0000-4000-8000-000000000010',
   'Synthetic French A', 'fr', 'A2', 'higher_ed', '2026-09-01T00:00:00Z', '2027-01-31T00:00:00Z',
   'active', '2026-09-01T00:00:00Z', false, 16),
  ('10000000-0000-4000-8000-0000000000b1', '10000000-0000-4000-8000-000000000010',
   'Synthetic French B', 'fr', 'B1', 'higher_ed', '2026-09-01T00:00:00Z', '2027-01-31T00:00:00Z',
   'active', '2026-09-01T00:00:00Z', true, 16);
