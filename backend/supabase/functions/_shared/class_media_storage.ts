import type { ClassMediaStorage } from "./class_media.ts";

/** The storage root ends at /storage/v1 on Supabase. The bucket must be private with no client grants. */
export function classMediaStorage(storageRoot: string, bucket: string, serverKey: string, request = fetch): ClassMediaStorage {
  const root = new URL(storageRoot);
  const loopback = root.protocol === "http:" && ["localhost", "127.0.0.1", "[::1]"].includes(root.hostname);
  if ((!loopback && root.protocol !== "https:") || !serverKey || !bucket || root.username || root.password || root.search || root.hash) {
    throw new Error("Invalid private Storage configuration");
  }
  const objectUrl = (prefix: string, key?: string) => {
    const path = key ? `/${key.split("/").map(encodeURIComponent).join("/")}` : "";
    return `${root.href.replace(/\/$/, "")}/${prefix}/${encodeURIComponent(bucket)}${path}`;
  };
  const credentials = { authorization: `Bearer ${serverKey}`, apikey: serverKey };

  return {
    async get(key, maxBytes) {
      const result = await request(objectUrl("object/authenticated", key), { headers: credentials, redirect: "error" });
      if (result.status === 404) {
        await result.body?.cancel();
        return null;
      }
      if (!result.ok || !result.body) {
        // Older Storage APIs use an HTTP 400 envelope for missing object keys.
        if (result.status === 400) {
          const error = await result.json().catch(() => null);
          if (error?.error === "not_found" && error?.message === "Object not found") return null;
        } else await result.body?.cancel();
        throw new Error(`Private Storage read failed (${result.status})`);
      }
      const body = result.body.getReader();
      const bytes = new Uint8Array(maxBytes);
      let length = 0;
      try {
        while (true) {
          const { value, done } = await body.read();
          if (done) return bytes.subarray(0, length);
          if (length + value.length > maxBytes) {
            await body.cancel();
            return null;
          }
          bytes.set(value, length);
          length += value.length;
        }
      } finally {
        body.releaseLock();
      }
    },
    async put(key, bytes, contentType) {
      const result = await request(objectUrl("object", key), {
        method: "POST",
        headers: { ...credentials, "content-type": contentType, "cache-control": "no-store", "x-upsert": "true" },
        body: Uint8Array.from(bytes),
        redirect: "error",
      });
      await result.body?.cancel();
      if (!result.ok) throw new Error(`Private Storage write failed (${result.status})`);
    },
    async remove(keys) {
      const result = await request(objectUrl("object"), {
        method: "DELETE",
        headers: { ...credentials, "content-type": "application/json" },
        body: JSON.stringify({ prefixes: keys }),
        redirect: "error",
      });
      await result.body?.cancel();
      if (!result.ok) throw new Error(`Private Storage delete failed (${result.status})`);
    },
  };
}
