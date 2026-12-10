import { type ClassroomInput, ClassroomRequestError, createClassroomHandler } from "./classroom_http.ts";

export interface ClassroomJoinDatabase {
  rpc(name: string, args: Record<string, unknown>): PromiseLike<{
    data: unknown;
    error: unknown;
  }>;
}

const uuidPattern = /^[0-9a-f]{8}(?:-[0-9a-f]{4}){3}-[0-9a-f]{12}$/i;
const codePattern = /^[0-9a-f]{64}$/;
const timestampPattern = /^\d{4}-\d\d-\d\dT\d\d:\d\d:\d\d(?:\.\d+)?(?:Z|[+-]\d\d:\d\d)$/;

function text(input: ClassroomInput, key: string, pattern: RegExp): string {
  const value = input[key];
  if (typeof value !== "string" || !pattern.test(value)) throw new ClassroomRequestError("invalid_input");
  return value;
}

function fields(input: ClassroomInput, ...additional: string[]) {
  if (Object.keys(input).some((key) => key !== "classId" && !additional.includes(key))) {
    throw new ClassroomRequestError("invalid_input");
  }
}

async function joinRpc(
  db: ClassroomJoinDatabase,
  name: string,
  args: Record<string, unknown>,
  expected: readonly string[],
): Promise<unknown> {
  const { data, error } = await db.rpc(name, args);
  if (error || !data || typeof data !== "object" || !("outcome" in data) || typeof data.outcome !== "string") {
    throw new Error("join operation unavailable");
  }
  if (data.outcome === "forbidden" || data.outcome === "invalid_input") throw new ClassroomRequestError(data.outcome);
  const { outcome } = data;
  if (!expected.includes(outcome)) throw new Error("unexpected join outcome");
  if (outcome === "issued") {
    if (
      !("code" in data) || typeof data.code !== "string" || !codePattern.test(data.code) ||
      !("expiresAt" in data) || typeof data.expiresAt !== "string" || !Number.isFinite(Date.parse(data.expiresAt))
    ) throw new Error("invalid issuance result");
    return { outcome, code: data.code, expiresAt: data.expiresAt };
  }
  if (outcome === "enrolled" || outcome === "replayed") {
    if (
      !("classId" in data) || typeof data.classId !== "string" ||
      data.classId !== String(args.p_class_id).toLowerCase() ||
      !("grantId" in data) || typeof data.grantId !== "string" || !uuidPattern.test(data.grantId)
    ) throw new Error("invalid enrollment result");
    return { outcome, classId: data.classId, grantId: data.grantId };
  }
  return { outcome };
}

export function createClassroomJoinHandler(
  connect: (request: Request, authorization: string) => Promise<ClassroomJoinDatabase | null>,
): (request: Request) => Promise<Response> {
  return createClassroomHandler(async (request) => {
    const header = request.headers.get("authorization");
    if (!header || !/^Bearer\s+\S+$/i.test(header)) return null;
    const db = await connect(request, header);
    if (!db) return null;
    return {
      issueJoinCode: (input) => {
        fields(input, "staffGrantId", "intendedLearnerId", "expiresAt");
        const expiresAt = text(input, "expiresAt", timestampPattern);
        if (!Number.isFinite(Date.parse(expiresAt))) throw new ClassroomRequestError("invalid_input");
        return joinRpc(db, "issue_classroom_join_code", {
          p_class_id: input.classId,
          p_staff_grant_id: text(input, "staffGrantId", uuidPattern),
          p_intended_learner_id: text(input, "intendedLearnerId", uuidPattern),
          p_expires_at: expiresAt,
        }, ["issued"]);
      },
      redeemJoinCode: (input) => {
        fields(input, "code", "operationId");
        return joinRpc(db, "redeem_classroom_join_code", {
          p_class_id: input.classId,
          p_code: text(input, "code", codePattern),
          p_operation_id: text(input, "operationId", uuidPattern),
        }, ["enrolled", "replayed", "invalid_code", "authority_unavailable"]);
      },
      revokeJoinCode: (input) => {
        fields(input, "staffGrantId", "code");
        return joinRpc(db, "revoke_classroom_join_code", {
          p_class_id: input.classId,
          p_staff_grant_id: text(input, "staffGrantId", uuidPattern),
          p_code: text(input, "code", codePattern),
        }, ["revoked", "invalid_code"]);
      },
    };
  });
}
