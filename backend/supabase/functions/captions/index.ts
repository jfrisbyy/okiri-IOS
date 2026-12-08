// captions — timed native captions of POOL videos for every learner, signed in or not
// (public project key; see _shared/captions.ts and docs/captions-for-everyone.md).
// Cached rows (video_captions, migration 0025) are served directly; a pool video with none is
// fetched once from Supadata inside CONFIG.captions' global daily cap and per-IP limits.
// Secrets: SUPADATA_API_KEY (optional: without it only stored captions are served).
import { handleCaptions } from "../_shared/captions.ts";
import { captionsDeps } from "../_shared/captions_store.ts";

Deno.serve((req) => handleCaptions(req, captionsDeps()));
