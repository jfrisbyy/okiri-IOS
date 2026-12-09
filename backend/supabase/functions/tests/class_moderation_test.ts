import assert from "node:assert/strict";
import {
  type ClassModerationAudit,
  classModerationDecision,
  type ClassModerationInput,
  type ClassModerationRow,
  type ClassModerationTx,
  createClassModeration,
  type FirstPartyClassScanner,
  scanClassModeration,
} from "../_shared/class_moderation.ts";

// These verdicts are injected school scanner fixtures. No model or storage service is exercised.
const syntheticScanner: FirstPartyClassScanner = {
  checkText: (_classId, text) => Promise.resolve(text === "fixture: uncertain" ? "uncertain" : "clear"),
  checkPhoto: () => Promise.resolve("blocked"),
  checkVideo: () => Promise.resolve("clear"),
  checkSpeech: () => Promise.resolve("clear"),
};

function fixture(scanner: FirstPartyClassScanner | undefined = syntheticScanner) {
  const policy = { termEndsAt: "2026-06-30T00:00:00.000Z" };
  let now = new Date("2026-06-01T00:00:00.000Z");
  const rows = new Map<string, ClassModerationRow>();
  const availableMedia = new Set<string>();
  const objects = new Set<string>();
  const failedItems = new Set<string>();
  const audits: ClassModerationAudit[] = [];
  const blocks = new Map<string, { blockerId: string; blockedId: string }[]>([["A", []], ["B", []]]);
  const grants = new Map<string, ClassModerationTx["grant"]>();
  const deniedApproval = new Set<string>();
  let previous = Promise.resolve();

  function grant(accountId: string, classId: string, role: ClassModerationTx["grant"]["role"]) {
    const memberId = accountId === "r1-alt" ? "r1" : accountId;
    const canExport = role === "teacher";
    const canRetain = accountId === "worker";
    grants.set(`${accountId}:${classId}`, { accountId, classId, memberId, role, canRead: !canRetain, canExport, canRetain });
  }
  for (const accountId of ["author", "r1", "r1-alt", "r2"]) grant(accountId, "A", "student");
  grant("a-teacher", "A", "teacher");
  grant("b-reviewer", "B", "teacher");
  grant("worker", "A", "other");

  const moderation = createClassModeration({
    scanner,
    now: () => now,
    async withClass(accountId, classId, run) {
      // Serialize in-flight transactions to exercise report races on the fixture port.
      const settled = previous;
      let release!: () => void;
      previous = new Promise((resolve) => {
        release = resolve;
      });
      await settled;
      try {
        const current = grants.get(`${accountId}:${classId}`);
        if (!current) return null;
        return await run({
          grant: current,
          policy,
          list: () => Promise.resolve([...rows.values()]),
          get: (id) => Promise.resolve(rows.get(id) ?? null),
          put: (row) => {
            assert.equal(row.classId, classId);
            assert.equal(row.authorId, rows.get(row.id)?.authorId);
            rows.set(row.id, row);
            return Promise.resolve();
          },
          canApprove: (row) => Promise.resolve(!deniedApproval.has(row.id)),
          mediaAvailable: (row) => Promise.resolve(row.media !== null && availableMedia.has(row.media.id)),
          isStudent: (id) =>
            Promise.resolve([...grants.values()].some((v) => v.classId === classId && v.memberId === id && v.role === "student")),
          blocks: () => Promise.resolve(blocks.get(classId) ?? []),
          setBlock: (blockerId, blockedId, blocked) => {
            const current = (blocks.get(classId) ?? []).filter((block) => block.blockerId !== blockerId || block.blockedId !== blockedId);
            if (blocked) current.push({ blockerId, blockedId });
            blocks.set(classId, current);
            return Promise.resolve();
          },
          audit: (entry) => {
            assert.equal(entry.classId, classId);
            audits.push(entry);
            return Promise.resolve();
          },
          pruneAudit: (before, preserveItems) => {
            for (let index = audits.length - 1; index >= 0; index--) {
              if (audits[index].classId === classId && audits[index].at < before && !preserveItems.includes(audits[index].itemId)) {
                audits.splice(index, 1);
              }
            }
            return Promise.resolve();
          },
          deleteDerivatives: (id, media, derivatives) => {
            assert.equal(rows.get(id)?.classId, classId);
            for (const object of derivatives) {
              objects.delete(object);
              if (failedItems.has(id)) return Promise.reject(new Error("synthetic partial storage failure"));
            }
            if (media) availableMedia.delete(media.id);
            return Promise.resolve();
          },
        });
      } finally {
        release();
      }
    },
  });

  async function publish(
    id: string,
    input: Partial<ClassModerationInput> = {},
    mode: "direct" | "approval" = "direct",
    rowFields: Partial<ClassModerationRow> = {},
    publishScanner = scanner,
  ) {
    const stored = { id, classId: "A", authorId: "author", parentId: null, text: "Bonjour", media: null, ...input, ...rowFields };
    const decision = classModerationDecision(mode, await scanClassModeration(publishScanner, stored));
    const derivativeIds = stored.media ? ["original", "playback", "preview", "extracted"].map((kind) => `${stored.media?.id}/${kind}`) : [];
    const row = { ...stored, ...decision, reports: [], derivativeIds };
    for (const object of derivativeIds) objects.add(object);
    if (stored.media) availableMedia.add(stored.media.id);
    rows.set(id, row);
    return row;
  }

  return {
    moderation,
    rows,
    availableMedia,
    objects,
    audits,
    publish,
    failedItems,
    deniedApproval,
    revoke: (accountId: string, classId: string) => grants.delete(`${accountId}:${classId}`),
    advance: (iso: string) => now = new Date(iso),
  };
}

Deno.test("class moderation branches on first-party fixture outcomes and fails closed on missing checks", async () => {
  const f = fixture();
  assert.equal((await f.publish("clear")).state, "live");
  assert.equal((await f.publish("approval", {}, "approval")).reason, "approval_required");
  assert.equal((await f.publish("uncertain", { text: "fixture: uncertain" })).reason, "check_uncertain");
  assert.equal((await f.publish("rejected", { media: { kind: "photo", id: "photo" } })).reason, "check_rejected");
  assert.deepEqual(await scanClassModeration(syntheticScanner, { classId: "A", text: "Hola", description: "fixture: uncertain" }), {
    outcome: "uncertain",
    missingChecks: [],
  });
  const absent = await scanClassModeration(undefined, {
    classId: "A",
    text: "Hola",
    description: "A second field",
    media: { kind: "video", id: "video" },
  });
  assert.deepEqual(absent, { outcome: "uncertain", missingChecks: ["text", "video", "speech"] });
  assert.deepEqual(
    await scanClassModeration({ checkVideo: () => Promise.reject(Error("offline")) }, {
      classId: "A",
      media: { kind: "video", id: "video" },
    }),
    { outcome: "uncertain", missingChecks: ["video", "speech"] },
  );
  const incomplete = { checkText: syntheticScanner.checkText, checkVideo: syntheticScanner.checkVideo };
  const unavailable = await f.publish("unavailable", { media: { kind: "video", id: "video" } }, "direct", {}, incomplete);
  assert.deepEqual([unavailable.state, unavailable.reason, unavailable.missingChecks], ["held", "check_unavailable", ["speech"]]);
  assert.deepEqual((await f.moderation.list("r1", "A", "feed"))?.map((row) => row.id), ["clear"]);
  assert.equal(await f.moderation.queue("b-reviewer", "A"), null);
  assert.deepEqual(await f.moderation.queue("b-reviewer", "B"), { items: [], blocks: [] });
  assert.deepEqual((await f.moderation.queue("a-teacher", "A"))?.items.map((row) => row.id), ["approval", "uncertain", "unavailable"]);
  assert.equal(await f.moderation.review("b-reviewer", "B", "uncertain", "approve", "consistent_with_class_rules"), null);
  assert.equal(await f.moderation.review("a-teacher", "A", "rejected", "approve", "consistent_with_class_rules"), null);
  assert.equal(await f.moderation.review("a-teacher", "A", "uncertain", "approve", "consistent_with_class_rules"), null);
  assert.equal(await f.moderation.preview("r1", "A", "uncertain"), null);
  assert.equal(await f.moderation.review("a-teacher", "A", "approval", "approve", "consistent_with_class_rules"), true);
  assert.equal(f.rows.get("uncertain")?.authorId, "author");
  assert.equal(f.audits[0].reason, "consistent_with_class_rules");
  f.revoke("a-teacher", "A");
  assert.equal(await f.moderation.review("a-teacher", "A", "approval", "approve", "consistent_with_class_rules"), null);
});

Deno.test("teacher approval rechecks policy and cannot clear an unresolved scanner capability", async () => {
  const f = fixture({ checkText: syntheticScanner.checkText, checkVideo: syntheticScanner.checkVideo });
  await f.publish("unavailable", { media: { kind: "video", id: "video" } });
  await f.publish("approval", {}, "approval");
  f.deniedApproval.add("approval");
  assert.equal(await f.moderation.review("a-teacher", "A", "approval", "approve", "consistent_with_class_rules"), null);
  assert.equal(await f.moderation.review("a-teacher", "A", "unavailable", "approve", "consistent_with_class_rules"), null);
  assert.deepEqual(f.rows.get("unavailable")?.missingChecks, ["speech"]);
  assert.equal(await f.moderation.preview("a-teacher", "A", "unavailable"), null);
});

Deno.test("two distinct current Class A reporters hide the prompt and its replies on every read surface", async () => {
  const f = fixture();
  await f.publish("prompt", { media: { kind: "video", id: "prompt-video" } }, "direct", { authorId: "a-teacher" });
  await f.publish("reply", {}, "direct", { parentId: "prompt" });
  await f.publish("b-only", { classId: "B" });
  const { moderation } = f;
  assert.deepEqual((await moderation.list("r1", "A", "feed", "prompt"))?.map((row) => row.id), ["prompt", "reply"]);
  assert.deepEqual(
    await Promise.all([moderation.report("r1", "A", "prompt", "unsafe"), moderation.report("r1-alt", "A", "prompt", "unsafe")]),
    [true, true],
  );
  assert.equal(f.rows.get("prompt")?.reports.length, 1);
  assert.equal((await moderation.preview("r2", "A", "prompt"))?.media?.id, "prompt-video");
  assert.equal(await moderation.report("r2", "A", "prompt", "unsafe"), true);
  assert.deepEqual(await moderation.list("r1", "A", "feed"), []);
  assert.deepEqual(await moderation.list("r1", "A", "feed", "prompt"), []);
  assert.deepEqual(await moderation.list("a-teacher", "A", "export"), []);
  assert.equal(await moderation.preview("r1", "A", "prompt"), null);
  assert.equal(await moderation.preview("r1", "A", "reply"), null);
  assert.equal(await moderation.preview("b-reviewer", "B", "prompt"), null);
  assert.equal((await moderation.queue("a-teacher", "A"))?.items[0].reason, "reported");
  assert.equal(await moderation.review("a-teacher", "A", "prompt", "approve", "consistent_with_class_rules"), true);
  assert.equal((await moderation.preview("r1", "A", "prompt"))?.authorId, "a-teacher");
  assert.ok(f.rows.get("prompt")?.reports.every((report) => report.reviewedAt !== null));
});

Deno.test("blocking is member-scoped and authorized export omits revoked media references and bytes", async () => {
  const f = fixture();
  await f.publish("photo-post", { media: { kind: "video", id: "private-video" } });
  assert.equal(await f.moderation.block("r1", "A", "author", true), true);
  assert.equal(await f.moderation.preview("r1", "A", "photo-post"), null);
  assert.equal((await f.moderation.preview("r2", "A", "photo-post"))?.media?.id, "private-video");
  assert.deepEqual((await f.moderation.queue("a-teacher", "A"))?.blocks, [{ blockerId: "r1", blockedId: "author" }]);
  assert.equal(await f.moderation.list("r2", "A", "export"), null);
  assert.deepEqual((await f.moderation.list("a-teacher", "A", "export"))?.[0].media, { kind: "video", id: "private-video" });
  f.availableMedia.delete("private-video");
  assert.deepEqual(await f.moderation.list("a-teacher", "A", "export"), [{
    id: "photo-post",
    classId: "A",
    authorId: "author",
    parentId: null,
    text: "Bonjour",
    media: null,
  }]);
  assert.equal((await f.moderation.preview("r2", "A", "photo-post"))?.media, null);
});

Deno.test("term retention removes scoped derivatives, retries partial failures, and preserves school holds and report copies", async () => {
  const f = fixture();
  await f.publish("voice", { media: { kind: "voice", id: "voice" } });
  await f.publish("expired", { media: { kind: "video", id: "expired" } });
  await f.publish("removed", { media: { kind: "video", id: "removed" } });
  await f.publish("hold", { media: { kind: "video", id: "hold" } }, "direct", { hold: { until: null } });
  await f.publish("reported", { media: { kind: "video", id: "reported" } });
  await f.publish("b-only", { classId: "B", media: { kind: "video", id: "b-only" } });
  assert.equal(await f.moderation.review("a-teacher", "A", "removed", "remove", "privacy"), true);
  assert.equal(await f.moderation.report("r1", "A", "hold", "privacy"), true);
  assert.equal(await f.moderation.report("r1", "A", "reported", "privacy"), true);
  f.advance("2026-06-30T00:00:00.000Z");
  assert.equal(await f.moderation.deleteOwn("author", "A", "reported"), true);
  assert.equal(await f.moderation.preview("r1", "A", "reported"), null);
  assert.equal((await f.moderation.preview("r1", "A", "voice"))?.media, null);
  assert.equal(await f.moderation.retain("a-teacher", "A"), null);
  assert.deepEqual(await f.moderation.retain("worker", "A"), { purged: 2, pending: [] });
  assert.equal(f.rows.get("voice")?.text, "Bonjour");
  assert.equal(f.rows.get("removed")?.text, null);
  assert.ok(f.objects.has("reported/playback"));

  f.advance("2026-07-30T00:00:00.000Z");
  f.failedItems.add("expired");
  assert.deepEqual(await f.moderation.retain("worker", "A"), { purged: 1, pending: ["expired"] });
  assert.equal(await f.moderation.preview("r1", "A", "expired"), null);
  assert.ok(f.rows.get("expired")?.derivativeIds.length);
  f.failedItems.delete("expired");
  assert.deepEqual(await f.moderation.retain("worker", "A"), { purged: 1, pending: [] });
  assert.equal(f.rows.get("expired")?.state, "removed");
  assert.deepEqual(f.rows.get("expired")?.derivativeIds, []);
  assert.equal(f.rows.get("hold")?.text, "Bonjour");
  assert.ok(f.objects.has("hold/preview"));
  assert.ok(f.objects.has("b-only/playback"));
  assert.equal(f.objects.has("expired/playback"), false);
  assert.equal(f.objects.has("reported/playback"), false);

  f.advance("2027-07-01T00:00:00.000Z");
  assert.deepEqual(await f.moderation.retain("worker", "A"), { purged: 0, pending: [] });
  assert.deepEqual(f.audits.map((entry) => entry.itemId), ["hold"]);
  assert.equal(f.rows.get("reported")?.reports.length, 0);
  assert.equal(f.rows.get("hold")?.reports.length, 1);
});
