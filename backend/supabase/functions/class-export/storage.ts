import type { ClassExportJob, ClassExportPorts } from "../_shared/class_export.ts";

const BUCKET = "class-export-private";

export function createExportStorage(
  baseUrl: string,
  serverKey: string,
  now: () => Date,
): ClassExportPorts["artifacts"] {
  const root = new URL("/storage/v1/object/", baseUrl);
  const loopback = root.protocol === "http:" && ["localhost", "127.0.0.1", "[::1]"].includes(root.hostname);
  if ((!loopback && root.protocol !== "https:") || root.username || root.password || !serverKey) {
    throw new Error("Invalid export Storage configuration");
  }
  const headers = { authorization: "Bearer " + serverKey, apikey: serverKey };
  const key = (job: ClassExportJob) => job.artifactAttempt === undefined ? job.id : `${job.id}/attempt-${job.artifactAttempt}`;
  const url = (job?: ClassExportJob, read = false) =>
    new URL((read ? "authenticated/" : "") + BUCKET + (job ? "/" + key(job).split("/").map(encodeURIComponent).join("/") : ""), root);

  async function removeKeys(prefixes: string[]) {
    const response = await fetch(url(), {
      method: "DELETE",
      headers: { ...headers, "content-type": "application/json" },
      body: JSON.stringify({ prefixes }),
      redirect: "error",
    });
    await response.body?.cancel();
    if (!response.ok) throw new Error("Export Storage delete failed");
  }
  const discard = (job: ClassExportJob) => removeKeys([key(job)]);

  return {
    async put(job, chunks) {
      const expires = Date.parse(job.expiresAt);
      const liveChunks = async function* () {
        for await (const chunk of chunks) {
          if (now().getTime() >= expires) throw new Error("Export expired during upload");
          yield chunk;
        }
      };
      // The authenticated route serves the object only after the job becomes ready.
      try {
        const response = await fetch(url(job), {
          method: "POST",
          headers: {
            ...headers,
            "content-type": job.binding.format === "progress_csv" ? "text/csv" : "application/zip",
            "cache-control": "no-store",
          },
          body: ReadableStream.from(liveChunks()),
          signal: AbortSignal.timeout(Math.min(10 * 60_000, Math.max(1, expires - now().getTime()))),
          redirect: "error",
        });
        await response.body?.cancel();
        if (!response.ok || now().getTime() >= expires) throw new Error("Export Storage write failed");
      } catch (error) {
        await discard(job);
        throw error;
      }
    },
    async open(job) {
      const response = await fetch(url(job, true), { headers, redirect: "error" });
      if (response.ok && response.body) return response.body;
      await response.body?.cancel();
      if (response.status === 400 || response.status === 404) return null;
      throw new Error("Export Storage read failed");
    },
    discard,
    remove: (job) => removeKeys([job.id, ...Array.from({ length: job.attempts }, (_, index) => `${job.id}/attempt-${index + 1}`)]),
  };
}
