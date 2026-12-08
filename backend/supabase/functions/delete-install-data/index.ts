// delete-install-data — a guest's "Delete my data": the events and rewrite allowance of one install id, which
// is a random secret UUID (knowing it is the proof). Anonymous; rate-limited per IP and for the whole service.
// See _shared/account_deletion.ts (docs/app-store-submission-kit.md §5.5).
import { handleDeleteInstallData } from "../_shared/account_deletion.ts";
import { deletionPorts } from "../_shared/app_store_runtime.ts";

Deno.serve((req) => handleDeleteInstallData(req, deletionPorts()));
