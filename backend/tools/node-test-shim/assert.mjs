import nodeAssert from "node:assert";
export class AssertionError extends Error {}
export function assert(cond, msg) { if (!cond) throw new AssertionError(msg ?? "assertion failed"); }
export function assertEquals(a, b, msg) { try { nodeAssert.deepStrictEqual(a, b); } catch (e) { throw new AssertionError((msg ? msg + ": " : "") + e.message); } }
export function assertAlmostEquals(a, b, tol = 1e-7, msg) { if (Math.abs(a - b) > tol) throw new AssertionError(msg ?? `${a} !~ ${b}`); }
export async function assertRejects(fn, ErrorClass, msgIncludes, msg) {
  let err;
  try { await fn(); } catch (e) { err = e; }
  if (err === undefined) throw new AssertionError(msg ?? "expected the promise to reject");
  if (typeof ErrorClass === "function" && !(err instanceof ErrorClass)) throw new AssertionError(msg ?? `expected ${ErrorClass.name}, got ${err?.name}: ${err?.message}`);
  if (typeof ErrorClass === "string") msgIncludes = ErrorClass;
  if (msgIncludes && !String(err?.message).includes(msgIncludes)) throw new AssertionError(msg ?? `expected message to include "${msgIncludes}", got "${err?.message}"`);
  return err;
}
