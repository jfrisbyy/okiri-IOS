// The authenticator binds these operations to a verified session. The bound
// service must resolve current class grants for each operation at execution time.
export const classroomActions = [
  "readClass",
  "createClass",
  "archiveClass",
  "issueJoinCode",
  "redeemJoinCode",
  "revokeJoinCode",
  "saveAssignment",
  "removeAssignment",
  "saveFocus",
  "compileSteering",
  "recordActivity",
  "readDashboard",
  "readProgressDataset",
] as const;

export type ClassroomAction = typeof classroomActions[number];
export type ClassroomInput = Readonly<Record<string, unknown>>;
export type ClassroomOperations = Readonly<Partial<Record<ClassroomAction, (input: ClassroomInput) => Promise<unknown>>>>;

type ErrorCode = "invalid_input" | "forbidden" | "unavailable" | "conflict";
const errorStatus: Record<ErrorCode, number> = { invalid_input: 400, forbidden: 403, unavailable: 404, conflict: 409 };

export class ClassroomRequestError extends Error {
  readonly code: ErrorCode;

  constructor(code: ErrorCode) {
    super(code);
    this.code = code;
  }
}

const maxBodyBytes = 16_384;
const uuid = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

function response(body: unknown, status: number): Response {
  return Response.json(body, { status, headers: { "Cache-Control": "private, no-store" } });
}

function isRecord(input: unknown): input is ClassroomInput {
  return input !== null && typeof input === "object" && !Array.isArray(input);
}

function isAction(action: unknown): action is ClassroomAction {
  return classroomActions.some((known) => action === known);
}

async function readBody(request: Request): Promise<unknown> {
  const reader = request.body?.getReader();
  if (!reader) throw new ClassroomRequestError("invalid_input");
  const bytes = new Uint8Array(maxBodyBytes);
  let size = 0;
  try {
    for (;;) {
      const { value, done } = await reader.read();
      if (done) break;
      if (size + value.length > bytes.length) {
        await reader.cancel().catch(() => {});
        return undefined;
      }
      bytes.set(value, size);
      size += value.length;
    }
    return JSON.parse(new TextDecoder("utf-8", { fatal: true }).decode(bytes.subarray(0, size)));
  } catch {
    throw new ClassroomRequestError("invalid_input");
  } finally {
    reader.releaseLock();
  }
}

export function createClassroomHandler(
  authenticate: (request: Request) => Promise<ClassroomOperations | null>,
): (request: Request) => Promise<Response> {
  return async (request) => {
    if (request.method !== "POST") {
      return Response.json({ error: "method_not_allowed" }, {
        status: 405,
        headers: { Allow: "POST", "Cache-Control": "private, no-store" },
      });
    }
    try {
      const operations = await authenticate(request);
      if (!operations) return response({ error: "unauthenticated" }, 401);

      if (Number(request.headers.get("content-length")) > maxBodyBytes) return response({ error: "body_too_large" }, 413);
      const body = await readBody(request);
      if (body === undefined) return response({ error: "body_too_large" }, 413);
      if (!isRecord(body) || !isRecord(body.input) || !isAction(body.action)) {
        throw new ClassroomRequestError("invalid_input");
      }
      const { action, input } = body;
      const scopeId = action === "createClass" ? input.organizationId : input.classId;
      if (typeof scopeId !== "string" || !uuid.test(scopeId) || "actorId" in input) {
        throw new ClassroomRequestError("invalid_input");
      }
      const operation = operations[action];
      if (!operation) throw new ClassroomRequestError("unavailable");
      return response({ result: await operation(input) }, 200);
    } catch (error) {
      if (error instanceof ClassroomRequestError) return response({ error: error.code }, errorStatus[error.code]);
      return response({ error: "service_unavailable" }, 503);
    }
  };
}
