// ai-report — "Report this reply" on a Kiri or scene reply (_shared/ai_reports.ts; docs/app-store-submission-kit.md
// §10.2). The reply's text is stored only when the learner chose to include it.
import { handleAiReport } from "../_shared/ai_reports.ts";
import { aiReportDeps } from "../_shared/app_store_runtime.ts";

Deno.serve((req) => handleAiReport(req, aiReportDeps()));
