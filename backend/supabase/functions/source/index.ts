// source — a source's page (wave 5, pass 3 notes "Source pages"): a YouTube channel, a news outlet or an
// official Okiri account, with its checked pool content level-ordered ("Easy for you", Latest, Popular),
// full videos with our moments as chapters, and a channel's other uploads fetched on demand (cached 24 h,
// inside the day's `source_page` YouTube reserve and per-install/IP caps). Works signed out (public key).
// POST {action:"play"} adds a page video to the shared pool on its first play (the paid work then runs
// once, for everyone). See _shared/source_page*.ts and migration 0031.
import { handleSourcePage } from "../_shared/source_page_handler.ts";
import { sourcePageDeps } from "../_shared/source_page_store.ts";

Deno.serve((req) => handleSourcePage(req, sourcePageDeps()));
