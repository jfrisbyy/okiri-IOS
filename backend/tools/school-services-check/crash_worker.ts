// Subprocess used only by the disposable HTTP journey. Exit after a real,
// completed Storage write and before the worker can commit publication.
import assert from "node:assert/strict";
import { createClassExportEndpoint } from "../../supabase/functions/class-export/runtime.ts";
import { createExportStorage } from "../../supabase/functions/class-export/storage.ts";
import { baseUrl, serviceKey } from "./local.ts";

const storage = createExportStorage(baseUrl, serviceKey, () => new Date());
const handler = createClassExportEndpoint({
  artifacts: {
    ...storage,
    async put(job, chunks) {
      assert.equal(job.id, Deno.args[0]);
      try {
        await storage.put(job, chunks);
      } catch (error) {
        console.error("Crash checkpoint upload failed:", error instanceof Error ? error.message : "storage error");
        throw error;
      }
      Deno.exit(71);
    },
  },
  reportError: (error) => console.error(error),
});
Deno.serve({
  hostname: "127.0.0.1",
  port: 0,
  onListen: ({ port }) => console.log(port),
}, handler);
