// news-proxy — RETIRED (owner, 8 December 2026: NewsAPI is retired; `NEWSAPI_KEY` is not set).
// Every request answers 410 Gone. News reaches the app only through the v2 feed pool
// (`feed`, search-sourced stories rewritten at the learner's level). No key, no upstream call.
import { retiredResponse } from "../_shared/retired_function.ts";

Deno.serve((req) => retiredResponse(req));
