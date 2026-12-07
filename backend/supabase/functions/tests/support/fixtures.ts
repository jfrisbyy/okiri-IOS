// support/fixtures.ts — reads the FE-0 contract fixtures (tests only).
//
// The backend copy (tests/fixtures/) is the source of truth; the iOS test
// target holds byte-identical copies (ios/FluentFrenchIOSTests/Fixtures/), and
// both carry MANIFEST.json with each file's SHA-256 (ios/tools/sync_feed_fixtures.py).
// Deno needs --allow-read (deno.json `test` task); the node shim provides the reads.

/** The backend fixture directory. */
export const FIXTURES_DIR = new URL("../fixtures/", import.meta.url);
/** The iOS test target's copies. */
export const IOS_FIXTURES_DIR = new URL("../../../../../ios/FluentFrenchIOSTests/Fixtures/", import.meta.url);

/** The fixture files the contract defines (MANIFEST.json lists the same set). */
export const FIXTURE_FILES = [
  "events_v2.json",
  "feed_v2_request.json",
  "feed_v2_request_xx.json",
  "feed_v2_response.json",
  "feed_v2_response_xx.json",
] as const;

export function fixtureBytes(name: string, dir: URL = FIXTURES_DIR): Uint8Array {
  return Deno.readFileSync(new URL(name, dir));
}

export function fixtureText(name: string, dir: URL = FIXTURES_DIR): string {
  return Deno.readTextFileSync(new URL(name, dir));
}

// deno-lint-ignore no-explicit-any
export function fixtureJson(name: string, dir: URL = FIXTURES_DIR): any {
  return JSON.parse(fixtureText(name, dir));
}

/** Lower-case hex SHA-256 of some bytes. */
export async function sha256Hex(bytes: Uint8Array): Promise<string> {
  const digest = await crypto.subtle.digest("SHA-256", bytes);
  return [...new Uint8Array(digest)].map((b) => b.toString(16).padStart(2, "0")).join("");
}
