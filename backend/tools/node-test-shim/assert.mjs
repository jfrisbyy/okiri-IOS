import nodeAssert from "node:assert";
export class AssertionError extends Error {}
export function assert(cond, msg) { if (!cond) throw new AssertionError(msg ?? "assertion failed"); }
export function assertEquals(a, b, msg) { try { nodeAssert.deepStrictEqual(a, b); } catch (e) { throw new AssertionError((msg ? msg + ": " : "") + e.message); } }
export function assertAlmostEquals(a, b, tol = 1e-7, msg) { if (Math.abs(a - b) > tol) throw new AssertionError(msg ?? `${a} !~ ${b}`); }
