import type { ClassMediaScope, ClassMediaService, ClassMediaVariant } from "./class_media.ts";

function rangeOf(header: string, length: number): [number, number] | null {
  const match = /^bytes=(\d*)-(\d*)$/.exec(header);
  if (!match || (!match[1] && !match[2])) return null;
  const first = match[1] ? Number(match[1]) : Math.max(0, length - Number(match[2]));
  const last = match[1] && match[2] ? Math.min(length - 1, Number(match[2])) : length - 1;
  return Number.isSafeInteger(first) && Number.isSafeInteger(last) && first <= last ? [first, last] : null;
}

/** Resolve viewerId from the authenticated request before calling. Each range gets a fresh scope check. */
export async function classMediaDeliveryResponse(
  request: Request,
  service: ClassMediaService,
  viewerId: string | null,
  scope: ClassMediaScope,
  mediaId: string,
  variant: ClassMediaVariant,
): Promise<Response> {
  const headers = new Headers({ "cache-control": "private, no-store", vary: "Authorization", "x-content-type-options": "nosniff" });
  if (!viewerId) return new Response(null, { status: 401, headers });
  const result = await service.deliver(viewerId, scope, mediaId, variant);
  if (result.status !== "delivered") return new Response(null, { status: 404, headers });
  const { bytes, contentType } = result;
  headers.set("content-type", contentType);
  headers.set("accept-ranges", "bytes");
  const requestedRange = request.headers.get("range");
  if (!requestedRange) {
    headers.set("content-length", String(bytes.length));
    return new Response(Uint8Array.from(bytes), { headers });
  }
  const range = rangeOf(requestedRange, bytes.length);
  if (!range) {
    headers.set("content-range", `bytes */${bytes.length}`);
    return new Response(null, { status: 416, headers });
  }
  const [start, end] = range;
  headers.set("content-range", `bytes ${start}-${end}/${bytes.length}`);
  headers.set("content-length", String(end - start + 1));
  return new Response(Uint8Array.from(bytes.subarray(start, end + 1)), { status: 206, headers });
}
