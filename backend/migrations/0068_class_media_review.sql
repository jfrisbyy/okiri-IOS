begin;
create unique index if not exists class_media_operation_id_idx on school.class_media_reservations
  (class_id, account_id, grant_id, (payload->>'operationId')) where payload->>'operationId' is not null;
create index if not exists class_media_approval_page_idx on school.class_media_reservations
  (class_id, id) where revoked_at is null and payload->>'state'='reserved' and payload->>'reviewScanId' is not null;
create index if not exists class_media_author_page_idx on school.class_media_reservations
  (class_id, account_id, grant_id, id) where revoked_at is null;
commit;
