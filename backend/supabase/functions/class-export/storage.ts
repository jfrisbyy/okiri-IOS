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
  const url = (job?: ClassExportJob, read = false) =>
    new URL((read ? "authenticated/" : "") + BUCKET + (job ? "/" + encodeURIComponent(job.id) : ""), root);

  async function remove(job: ClassExportJob) {
    const response = await fetch(url(), {
      method: "DELETE",
      headers: { ...headers, "content-type": "application/json" },
      body: JSON.stringify({ prefixes: [job.id] }),
      redirect: "error",
    });
    await response.body?.cancel();
    if (!response.ok) throw new Error("Export Storage delete failed");
  }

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
          redirect: "error",
        });
        await response.body?.cancel();
        if (!response.ok || now().getTime() >= expires) throw new Error("Export Storage write failed");
      } catch (error) {
        await remove(job);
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
    remove,
  };
}
