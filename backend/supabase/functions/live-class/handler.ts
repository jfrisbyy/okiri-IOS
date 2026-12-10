type JsonObject = Record<string, unknown>;

const operations = ["classes", "start", "snapshot", "command", "submit", "pair", "display"] as const;
type Operation = typeof operations[number];
type Failure = { status: number; error: string };

export type LiveClassRpc = (
  operation: Operation,
  body: JsonObject,
  signal: AbortSignal,
) => Promise<{ data: unknown; error: { code: string } | null }>;
export type LiveClassConnection = (request: Request, displayOnly: boolean) => Promise<LiveClassRpc | null>;

const uuid = /^[0-9a-f]{8}(?:-[0-9a-f]{4}){3}-[0-9a-f]{12}$/i;
const displayCredential = /^[A-Za-z0-9_-]{32,128}$/;
const maxBodyBytes = 64 * 1024;
const encoder = new TextEncoder();
const responseHeaders = {
  "access-control-allow-origin": "*",
  "access-control-allow-headers": "authorization, apikey, content-type, x-client-info, x-okiri-display-token",
  "access-control-allow-methods": "POST, OPTIONS",
  "cache-control": "private, no-store",
  "referrer-policy": "no-referrer",
  "x-content-type-options": "nosniff",
};
const failures: Record<string, Failure> = {
  OK400: { status: 400, error: "invalid_request" },
  OK401: { status: 401, error: "authentication_required" },
  OK403: { status: 403, error: "scope_denied" },
  OK404: { status: 404, error: "session_unavailable" },
  OK409: { status: 409, error: "sequence_conflict" },
  PGRST301: { status: 401, error: "authentication_required" },
  PGRST303: { status: 401, error: "authentication_required" },
};
const unavailable = { status: 503, error: "live_class_unavailable" };
const invalid = { status: 400, error: "invalid_request" };
type Outcome = { value: JsonObject } | { failure: Failure };

function json(value: unknown, status = 200): Response {
  return new Response(JSON.stringify(value), {
    status,
    headers: { ...responseHeaders, "content-type": "application/json; charset=utf-8" },
  });
}

function fail({ error, status }: Failure): Response {
  return json({ error }, status);
}

function isObject(value: unknown): value is JsonObject {
  return value !== null && typeof value === "object" && !Array.isArray(value);
}

async function parse(request: Request): Promise<Outcome> {
  const tooLarge = { failure: { ...invalid, status: 413 } };
  if (Number(request.headers.get("content-length")) > maxBodyBytes) return tooLarge;
  if (!request.body) return { failure: invalid };
  const reader = request.body.getReader();
  const decoder = new TextDecoder("utf-8", { fatal: true });
  try {
    let size = 0;
    let text = "";
    for (;;) {
      const { done, value } = await reader.read();
      if (done) break;
      size += value.byteLength;
      if (size > maxBodyBytes) {
        await reader.cancel();
        return tooLarge;
      }
      text += decoder.decode(value, { stream: true });
    }
    const value: unknown = JSON.parse(text + decoder.decode());
    return isObject(value) ? { value } : { failure: invalid };
  } catch {
    return { failure: invalid };
  } finally {
    reader.releaseLock();
  }
}

function hasID(value: unknown): value is string {
  return typeof value === "string" && uuid.test(value);
}

function onlyKeys(value: unknown, keys: string[]): value is JsonObject {
  return isObject(value) && Object.keys(value).every((key) => keys.includes(key));
}

function nonnegativeInteger(value: unknown): boolean {
  return typeof value === "number" && Number.isSafeInteger(value) && value >= 0;
}

// SQL selects fields for the current actor and phase. Stop delivery as well if the
// RPC ever returns a broadened shape or a projection for another session.
function safeProjection(operation: Operation, body: JsonObject, data: unknown): data is JsonObject {
  if (operation === "classes") {
    return onlyKeys(data, ["classes"]) && Array.isArray(data.classes) &&
      data.classes.every((entry: unknown) =>
        onlyKeys(entry, ["id", "name", "targetLanguage", "role", "sessionID"]) && hasID(entry.id) &&
        typeof entry.name === "string" && typeof entry.targetLanguage === "string" &&
        (entry.role === "host" || entry.role === "student") && (entry.sessionID == null || hasID(entry.sessionID))
      );
  }
  if (operation === "pair") {
    return onlyKeys(data, ["displayToken", "expiresAt"]) && typeof data.displayToken === "string" &&
      displayCredential.test(data.displayToken) && typeof data.expiresAt === "string";
  }
  if (
    !onlyKeys(data, [
      "classID",
      "sessionID",
      "sequence",
      "phase",
      "role",
      "targetLanguage",
      "serverTime",
      "step",
      "result",
      "board",
      "self",
      "submission",
    ]) ||
    !hasID(data.classID) || !nonnegativeInteger(data.sequence) || typeof data.targetLanguage !== "string" ||
    typeof data.serverTime !== "string" || (data.sessionID != null && !hasID(data.sessionID)) ||
    !["idle", "lobby", "open", "closed", "revealed", "ended"].includes(String(data.phase)) ||
    (body.sessionID !== undefined && body.sessionID !== data.sessionID) ||
    (operation !== "display" && data.classID !== body.classID) ||
    (operation === "display" ? data.role !== "display" : data.role !== "host" && data.role !== "student")
  ) return false;

  if (
    data.step !== undefined &&
    (!onlyKeys(data.step, [
      "id",
      "kind",
      "prompt",
      "options",
      "openedAt",
      "closesAt",
      "caption",
      "sourceID",
      "sourceRevision",
      "unavailable",
      "showCountdown",
    ]) ||
      (data.step.options !== undefined &&
        (!Array.isArray(data.step.options) ||
          !data.step.options.every((option: unknown) =>
            onlyKeys(option, ["id", "text"]) && typeof option.id === "string" && typeof option.text === "string"
          ))) ||
      ["id", "kind", "prompt", "openedAt", "closesAt", "caption", "sourceID", "sourceRevision"].some((key) => {
        const value = (data.step as JsonObject)[key];
        return value != null && typeof value !== "string";
      }) || (data.step.unavailable !== undefined && data.step.unavailable !== true) ||
      (data.step.showCountdown !== undefined && typeof data.step.showCountdown !== "boolean"))
  ) return false;

  if (
    data.result !== undefined && (data.phase !== "revealed" || !onlyKeys(data.result, ["counts", "correctOptionID"]) ||
      !isObject(data.result.counts) || !Object.values(data.result.counts).every(nonnegativeInteger) ||
      (data.result.correctOptionID !== undefined && typeof data.result.correctOptionID !== "string"))
  ) return false;
  if (
    data.board !== undefined && (data.phase !== "revealed" || !onlyKeys(data.board, ["mode", "leaders"]) ||
      (data.board.mode !== "teams" && data.board.mode !== "individual") || !Array.isArray(data.board.leaders) ||
      (data.board.mode === "individual" && data.board.leaders.length > 5) || !data.board.leaders.every((entry: unknown) =>
        onlyKeys(entry, ["name", "points", "rank"]) && typeof entry.name === "string" &&
        nonnegativeInteger(entry.points) && nonnegativeInteger(entry.rank)
      ))
  ) return false;
  if (
    data.self !== undefined && (data.role !== "student" || !onlyKeys(data.self, ["answered", "points", "rank"]) ||
      typeof data.self.answered !== "boolean" || !nonnegativeInteger(data.self.points) ||
      (data.self.rank !== undefined && !nonnegativeInteger(data.self.rank)))
  ) return false;
  return data.submission === undefined || operation === "submit" && data.role === "student" &&
      onlyKeys(data.submission, ["status"]) && ["accepted", "duplicate", "missed"].includes(String(data.submission.status));
}

function wait(ms: number, signal: AbortSignal): Promise<void> {
  return new Promise((resolve) => {
    if (signal.aborted) return resolve();
    const done = () => {
      clearTimeout(timeout);
      signal.removeEventListener("abort", done);
      resolve();
    };
    const timeout = setTimeout(done, ms);
    signal.addEventListener("abort", done, { once: true });
  });
}

function stream(
  initial: JsonObject,
  read: (signal: AbortSignal) => Promise<Outcome>,
  request: Request,
  interval: number,
): Response {
  const stop = new AbortController();
  const signal = AbortSignal.any([request.signal, stop.signal, AbortSignal.timeout(90_000)]);
  let next: JsonObject | undefined = initial;
  let knownSequence = -1;
  let knownSharedProjection = "";
  let heartbeatAt = Date.now() + 12_000;
  const stream = new ReadableStream<Uint8Array>({
    async pull(controller) {
      while (!signal.aborted) {
        if (next === undefined) await wait(interval, signal);
        if (signal.aborted) break;
        const result: Outcome = next === undefined ? await read(signal) : { value: next };
        next = undefined;
        if (signal.aborted) break;
        if ("failure" in result) {
          controller.enqueue(encoder.encode(`event: error\ndata: ${JSON.stringify({ error: result.failure.error })}\n\n`));
          controller.close();
          return;
        }
        const sequence = Number(result.value.sequence);
        const { phase, role, step, result: revealed, board } = result.value;
        const sharedProjection = JSON.stringify([phase, role, step, revealed, board]);
        // Scoreboards can shrink when another member's grant is revoked. If the
        // projection changes without a session command, discard the old view and
        // require a fresh snapshot rather than emitting duplicate sequence IDs.
        if (sequence === knownSequence && sharedProjection !== knownSharedProjection) {
          controller.enqueue(encoder.encode('event: error\ndata: {"error":"refresh_required"}\n\n'));
          controller.close();
          return;
        }
        if (sequence > knownSequence) {
          knownSequence = sequence;
          knownSharedProjection = sharedProjection;
          controller.enqueue(encoder.encode(`id: ${sequence}\nevent: snapshot\ndata: ${JSON.stringify(result.value)}\n\n`));
          if (result.value.phase === "ended") controller.close();
          return;
        }
        if (Date.now() >= heartbeatAt) {
          heartbeatAt = Date.now() + 12_000;
          controller.enqueue(encoder.encode(": keepalive\n\n"));
          return;
        }
      }
      if (!stop.signal.aborted) controller.close();
    },
    cancel: () => stop.abort(),
  }, { highWaterMark: 0 });
  return new Response(stream, {
    headers: {
      ...responseHeaders,
      "content-type": "text/event-stream; charset=utf-8",
      "x-accel-buffering": "no",
    },
  });
}

export function createLiveClassHandler(connect: LiveClassConnection, { interval = 1000 } = {}) {
  return async (request: Request): Promise<Response> => {
    if (request.method === "OPTIONS") return new Response(null, { status: 204, headers: responseHeaders });
    if (request.method !== "POST") return fail({ status: 405, error: "method_not_allowed" });
    if (new URL(request.url).search) return fail(invalid);

    const parsed = await parse(request);
    if ("failure" in parsed) return fail(parsed.failure);
    const { operation, ...body } = parsed.value;
    if (!operations.includes(operation as Operation)) return fail(invalid);
    const op = operation as Operation;
    const display = op === "display";
    const streaming = request.headers.get("accept")?.split(",").some((part) => part.trim() === "text/event-stream") === true;
    if ("displayToken" in body) return fail(invalid);
    if (op !== "classes" && !display && !hasID(body.classID)) return fail(invalid);
    if ((streaming || !["classes", "snapshot", "start"].includes(op)) && !hasID(body.sessionID)) return fail(invalid);
    if (body.sessionID !== undefined && !hasID(body.sessionID)) return fail(invalid);
    if (streaming && op !== "snapshot" && !display) return fail(invalid);
    if (hasID(body.classID)) body.classID = body.classID.toLowerCase();
    if (hasID(body.sessionID)) body.sessionID = body.sessionID.toLowerCase();
    if (display) {
      const token = request.headers.get("x-okiri-display-token") ?? "";
      if (Object.keys(body).length !== 1 || !displayCredential.test(token)) return fail(failures.OK401);
      body.displayToken = token;
    }

    try {
      const rpc = await connect(request, display);
      if (!rpc) return fail(failures.OK401);
      const read = async (signal: AbortSignal): Promise<Outcome> => {
        try {
          const { data, error } = await rpc(op, body, signal);
          if (error) return { failure: Object.hasOwn(failures, error.code) ? failures[error.code] : unavailable };
          return safeProjection(op, body, data) ? { value: data } : { failure: unavailable };
        } catch {
          return { failure: unavailable };
        }
      };
      const result = await read(request.signal);
      if ("failure" in result) return fail(result.failure);
      return streaming ? stream(result.value, read, request, interval) : json(result.value);
    } catch {
      return fail(unavailable);
    }
  };
}
