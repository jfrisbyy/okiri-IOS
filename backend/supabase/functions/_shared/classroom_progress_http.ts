import { ClassroomRequestError, createClassroomHandler } from "./classroom_http.ts";
import {
  type ClassProgressAuditDatabase,
  type ClassProgressAuthorityDatabase,
  type ClassProgressDatabase,
  readClassDashboard,
  rosterClassProgressDependencies,
} from "./classroom_progress.ts";

interface VerifiedProgressSession {
  actorId: string;
  serviceDb: ClassProgressDatabase & ClassProgressAuthorityDatabase;
  actorDb: ClassProgressAuditDatabase;
}

const uuid = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

// Use the already verified bearer token for the preliminary service-role
// lookup. The disclosure gate independently verifies assurance in SQL.
function hasStaffAssurance(authorization: string, actorId: string): boolean {
  const payload = authorization.split(".")[1];
  if (!payload) return false;
  try {
    const claims = JSON.parse(atob(payload.replaceAll("-", "+").replaceAll("_", "/")));
    return claims?.sub === actorId && claims.aal === "aal2";
  } catch {
    return false;
  }
}

export function createClassroomProgressHandler(
  connect: (request: Request, authorization: string) => Promise<VerifiedProgressSession | null>,
  now: () => Date = () => new Date(),
): (request: Request) => Promise<Response> {
  return createClassroomHandler(async (request) => {
    const header = request.headers.get("authorization");
    if (!header || !/^Bearer\s+\S+$/i.test(header)) return null;
    const session = await connect(request, header);
    if (!session) return null;
    const { actorId } = session;
    const deps = rosterClassProgressDependencies(session.serviceDb, session.actorDb, {
      staffMfa: hasStaffAssurance(header, actorId),
      exportReauthenticated: false,
    }, now);
    return {
      readDashboard: async ({ classId, studentId, from, until }) => {
        if (
          typeof classId !== "string" || typeof from !== "string" || typeof until !== "string" ||
          (studentId !== undefined && (typeof studentId !== "string" || !uuid.test(studentId)))
        ) throw new ClassroomRequestError("invalid_input");
        const result = await readClassDashboard(actorId, {
          classId: classId.toLowerCase(),
          studentId: studentId?.toLowerCase(),
          from,
          until,
        }, deps);
        if (!result.ok) throw new ClassroomRequestError(result.reason === "forbidden" ? "forbidden" : "invalid_input");
        return result.value;
      },
    };
  });
}
