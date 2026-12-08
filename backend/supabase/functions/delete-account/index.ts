// delete-account — a signed-in learner deletes their account (scope "account") or their kept recordings
// (scope "recordings"); the scheduler's daily retry finishes unfinished deletions. See
// _shared/account_deletion.ts (App Store 5.1.1(v), docs/app-store-submission-kit.md §5.4).
// Secrets: APPLE_TEAM_ID, APPLE_KEY_ID, APPLE_PRIVATE_KEY, APPLE_CLIENT_ID (token revocation; inert until set),
// ACCOUNT_DELETION_PEPPER (optional), CLIP_POOL_CRON_SECRET (the retry), OKIRI_SPEECH_URL / OKIRI_SPEECH_TOKEN
// and OKIRI_SPEECH_DELETE_ENABLED (the speech worker step, off until AS-1c).
import { handleDeleteAccount } from "../_shared/account_deletion.ts";
import { deletionPorts } from "../_shared/app_store_runtime.ts";

Deno.serve((req) => handleDeleteAccount(req, deletionPorts()));
