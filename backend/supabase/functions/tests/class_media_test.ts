import { ClassMediaService, classMediaSha256 } from "../_shared/class_media.ts";
import type {
  ClassMediaDeps,
  ClassMediaInput,
  ClassMediaRepository,
  ClassMediaReservation,
  ClassMediaStorage,
} from "../_shared/class_media.ts";
import { classMediaDeliveryResponse } from "../_shared/class_media_delivery.ts";
import { classMediaStorage } from "../_shared/class_media_storage.ts";

const A = { classId: "class-a", threadId: "thread-a" };
const B = { classId: "class-b", threadId: "thread-b" };
const student = "11111111-1111-4111-8111-111111111111";
const teacher = "22222222-2222-4222-8222-222222222222";
const other = "33333333-3333-4333-8333-333333333333";
const bStudent = "44444444-4444-4444-8444-444444444444";
const fixture = (name: string) => Deno.readFileSync(new URL(`./fixtures/class_media/${name}`, import.meta.url));
const css = { photo: "image/png", video: "video/mp4" } as const;
const playbackHash = "09f0e1b9194b06c8ee4770b3870659030183960b3ae32472c5cff21426714379";

function equal(actual: unknown, expected: unknown): void {
  if (JSON.stringify(actual) !== JSON.stringify(expected)) {
    throw new Error(`Expected ${JSON.stringify(expected)}, received ${JSON.stringify(actual)}`);
  }
}

function assert(condition: unknown): asserts condition {
  if (!condition) throw new Error("Expected a truthy value");
}

function memoryRepo() {
  const rows = new Map<string, ClassMediaReservation>();
  let pending: Promise<unknown> = Promise.resolve();
  const repo: ClassMediaRepository = {
    insert: (row) => {
      if (rows.has(row.mediaId)) throw new Error("duplicate reservation");
      rows.set(row.mediaId, structuredClone(row));
      return Promise.resolve();
    },
    transact: (mediaId, action) => {
      const next = pending.then(async () => {
        let saved = rows.get(mediaId) ?? null;
        const result = await action({
          row: structuredClone(saved),
          save: (row) => {
            saved = structuredClone(row);
            return Promise.resolve();
          },
          remove: () => {
            saved = null;
            return Promise.resolve();
          },
        });
        if (saved) rows.set(mediaId, saved);
        else rows.delete(mediaId);
        return result;
      });
      pending = next.catch(() => {});
      return next;
    },
    cleanupCandidates: (now, limit) =>
      Promise.resolve(
        [...rows.values()]
          .filter((row) => row.state === "ready" ? !row.originalRemoved : row.expiresAt <= now)
          .slice(0, limit).map(({ mediaId }) => mediaId),
      ),
  };
  return { repo, rows };
}

function memoryStorage() {
  const objects = new Map<string, Uint8Array>();
  const storage: ClassMediaStorage = {
    get: (key, maxBytes) => {
      const value = objects.get(key);
      return Promise.resolve(value && value.length <= maxBytes ? value.slice() : null);
    },
    put: (key, bytes) => {
      objects.set(key, bytes.slice());
      return Promise.resolve();
    },
    remove: (keys) => {
      keys.forEach((key) => objects.delete(key));
      return Promise.resolve();
    },
  };
  return { objects, storage };
}

async function harness(persisted: ClassMediaStorage = memoryStorage().storage) {
  const { repo: repository, rows } = memoryRepo();
  const [photo, video, playable] = await Promise.all([fixture("photo.png"), fixture("video.mp4"), fixture("playback.mp4")]);
  const state = {
    aMembers: new Set([student, teacher]),
    bMembers: new Set([bStudent]),
    aOrg: "org-a",
    aLanguage: "fr",
    photos: true,
    videos: true,
    approved: true,
    mode: "direct" as "off" | "approval" | "direct",
    processOutcome: "clear" as "clear" | "hold" | "fail",
    checkOutcome: "clear" as "clear" | "hold" | "fail",
    processes: 0,
    checks: 0,
    reads: 0,
    now: 0,
    onRead: (_key: string) => {},
    onProcess: () => {},
  };
  const isMember = (accountId: string, classId: string, threadId: string) => {
    if (classId === A.classId && threadId === A.threadId) return state.aMembers.has(accountId);
    return classId === B.classId && threadId === B.threadId && state.bMembers.has(accountId);
  };
  const deps: ClassMediaDeps = {
    repository,
    now: () => state.now,
    storage: {
      ...persisted,
      async get(key: string, maxBytes: number) {
        state.reads++;
        const bytes = await persisted.get(key, maxBytes);
        state.onRead(key);
        return bytes;
      },
    },
    authorization: {
      origin: ({ classId, threadId, accountId, kind }) =>
        Promise.resolve({
          mayContribute: isMember(accountId, classId, threadId),
          mode: state.mode,
          typeEnabled: kind === "photo" ? state.photos : state.videos,
          approved: state.approved,
          orgId: classId === A.classId ? state.aOrg : "org-b",
          language: classId === A.classId ? state.aLanguage : "en",
          grantId: `${accountId}/${classId}`,
        }),
      mayView: (viewerId, { classId, threadId }) => Promise.resolve(isMember(viewerId, classId, threadId)),
    },
    school: {
      process({ kind, mediaId }) {
        state.processes++;
        state.onProcess();
        const outcome = state.processOutcome;
        if (outcome !== "clear") return Promise.resolve({ outcome });
        return Promise.resolve({ outcome, scanId: mediaId, derivative: kind === "photo" ? photo : playable, preview: photo });
      },
      check({ mediaId, scanId }) {
        state.checks++;
        return Promise.resolve(mediaId === scanId ? state.checkOutcome : "hold");
      },
    },
  };
  const service = new ClassMediaService(deps);
  const input = (kind: "photo" | "video"): ClassMediaInput => ({
    kind,
    contentType: css[kind],
    byteLength: (kind === "photo" ? photo : video).length,
    description: "Synthetic blue square",
    captions: kind === "video" ? [{ startMs: 0, endMs: 1_000, text: "[Silent]" }] : [],
  });
  const reserve = async (kind: "photo" | "video") => {
    const result = await service.reserve(student, A, input(kind));
    assert(result.status === "reserved");
    return result.mediaId;
  };
  const upload = async (kind: "photo" | "video", id: string) => {
    const result = await service.upload(student, A, id, kind === "photo" ? photo : video);
    assert(result.status === "uploaded");
    return result.sha256;
  };
  return { state, service, deps, rows, reserve, upload, input, photo, video, playable };
}

async function acceptance(storage?: ClassMediaStorage) {
  const { service, state, rows, reserve, upload, input, playable } = await harness(storage);
  const photoId = await reserve("photo");
  const videoId = await reserve("video");
  equal(await upload("photo", photoId), "e051c3f2d2dec3793bb847a31a34e1674b237992deb571a74ccd12941b785e70");
  equal(await upload("video", videoId), "468b6fd1d8f2d266b49e741b1922372b6676a4b671049762a4b14e7661304fb3");
  equal(await upload("video", videoId), rows.get(videoId)?.sourceSha256);
  state.photos = false;
  equal((await service.finalize(student, A, photoId)).status, "denied");
  equal((await service.finalize(other, A, videoId)).status, "denied");
  equal((await service.finalize(teacher, A, videoId)).status, "denied");
  equal((await service.finalize(student, B, videoId)).status, "denied");
  equal((await service.finalize(student, { ...A, threadId: B.threadId }, videoId)).status, "denied");
  equal([state.processes, state.checks, state.reads], [0, 0, 0]);

  const [ready, retry] = await Promise.all([service.finalize(student, A, videoId), service.finalize(student, A, videoId)]);
  assert(ready.status === "ready");
  equal(ready, retry);
  equal([...rows.values()].filter((row) => row.state === "ready").length, 1);
  equal(state.processes, 1);
  state.mode = "approval";
  state.approved = false;
  equal(await service.finalize(student, A, videoId), ready);
  equal(state.processes, 1);

  const req = (range?: string) => new Request("http://localhost/class-media", { headers: range ? { range } : {} });
  const deliver = (viewer: string | null, scope: typeof A, id = videoId, variant = "playback" as const) =>
    classMediaDeliveryResponse(req(), service, viewer, scope, id, variant);
  for (const [viewer, scope, id] of [[student, A, photoId], [bStudent, A, videoId], [bStudent, B, videoId], [other, A, videoId]] as const) {
    const result = await classMediaDeliveryResponse(req(), service, viewer, scope, id, "preview");
    equal(result.status, 404);
    equal(result.headers.get("location"), null);
    equal((await result.arrayBuffer()).byteLength, 0);
  }
  equal((await deliver(null, A)).status, 401);
  for (const account of [student, teacher]) {
    const delivery = await deliver(account, A);
    equal(delivery.status, 200);
    equal(delivery.headers.get("cache-control"), "private, no-store");
    equal(delivery.headers.get("location"), null);
    equal(await classMediaSha256(new Uint8Array(await delivery.arrayBuffer())), playbackHash);
  }
  const part = await classMediaDeliveryResponse(req("bytes=0-11"), service, teacher, A, videoId, "playback");
  equal(part.status, 206);
  equal(part.headers.get("content-range"), `bytes 0-11/${playable.length}`);
  equal([...new Uint8Array(await part.arrayBuffer())], [...playable.slice(0, 12)]);
  const captions = await classMediaDeliveryResponse(req(), service, teacher, A, videoId, "captions");
  equal(captions.headers.get("content-type"), "text/vtt");
  equal(await captions.text(), "WEBVTT\n\n00:00:00.000 --> 00:00:01.000\n[Silent]\n");

  const exported = await service.attachment(teacher, A, videoId);
  equal(exported, ready);
  assert(!JSON.stringify(exported).includes("class-media/"));
  equal((await service.attachment(bStudent, A, videoId)).status, "denied");

  const revokedId = await reserve("video");
  await upload("video", revokedId);
  equal((await service.reserve(bStudent, B, input("video"))).status, "reserved");
  state.aMembers.delete(student);
  equal((await service.finalize(student, A, revokedId)).status, "denied");
  equal((await service.finalize(student, A, videoId)).status, "denied");
  equal((await service.attachment(teacher, A, videoId)).status, "denied");
  for (const viewer of [student, teacher]) {
    const denied = await deliver(viewer, A);
    equal(denied.status, 404);
    equal(denied.headers.get("location"), null);
    equal((await denied.arrayBuffer()).byteLength, 0);
  }
  state.now = 3_600_001;
  equal(await service.cleanupAbandoned(1), 1);
  equal(await service.cleanupAbandoned(1), 1);
  equal(await service.cleanupAbandoned(1), 1);
  equal(rows.size, 1);
  return videoId;
}

Deno.test("class media scopes photo and playable video, exact retry, and reference-only export", async () => {
  await acceptance();
});

Deno.test("class media holds missing or uncertain processing and rejects failed checks before approval", async () => {
  const { service, state, rows, reserve, upload, input, video, deps } = await harness();
  const noAuthorization = new ClassMediaService({ repository: memoryRepo().repo, storage: memoryStorage().storage });
  equal((await noAuthorization.reserve(student, A, input("video"))).status, "denied");
  equal((await service.reserve(student, A, { ...input("video"), contentType: "video/quicktime" })).status, "unsupported");
  equal((await service.reserve(student, A, { ...input("video"), byteLength: 13_000_000 })).status, "invalid");
  equal((await service.reserve(student, A, { ...input("video"), captions: [] })).status, "invalid");
  const id = await reserve("video");
  equal((await service.upload(student, A, id, new Uint8Array(video.length))).status, "invalid");
  equal((await service.upload(student, A, id, video.slice(0, -1))).status, "invalid");
  const nonVideo = video.slice();
  const handler = new TextDecoder("ascii").decode(video).indexOf("hdlr") + 12;
  equal(new TextDecoder().decode(video.subarray(handler, handler + 4)), "vide");
  nonVideo.set(new TextEncoder().encode("soun"), handler);
  equal((await service.upload(student, A, id, nonVideo)).status, "invalid");
  await upload("video", id);
  const noSchool = new ClassMediaService({ ...deps, school: undefined });
  equal((await noSchool.finalize(student, A, id)).status, "held");
  state.mode = "approval";
  state.approved = false;
  state.processOutcome = "hold";
  equal((await service.finalize(student, A, id)).status, "held");
  state.processOutcome = "clear";
  state.checkOutcome = "hold";
  equal((await service.finalize(student, A, id)).status, "held");
  state.checkOutcome = "clear";
  equal((await service.finalize(student, A, id)).status, "held");
  state.checkOutcome = "fail";
  equal((await service.finalize(student, A, id)).status, "rejected");
  equal(rows.get(id)?.state, "rejected");
  equal((await service.deliver(teacher, A, id, "preview")).status, "denied");
});

Deno.test("class media can publish a cleared PNG and remove it after a failed live check", async () => {
  const { storage, objects } = memoryStorage();
  const { service, state, reserve, upload, rows, photo } = await harness(storage);
  const id = await reserve("photo");
  await upload("photo", id);
  const ready = await service.finalize(student, A, id);
  assert(ready.status === "ready");
  equal(ready.attachment.variants, ["display", "preview"]);
  const displayed = await service.deliver(teacher, A, id, "display");
  assert(displayed.status === "delivered");
  equal([...displayed.bytes], [...photo]);
  equal(objects.size, 2);
  state.checkOutcome = "fail";
  equal((await service.finalize(student, A, id)).status, "rejected");
  equal(rows.get(id)?.state, "rejected");
  equal(objects.size, 0);
});

Deno.test("class media binds organization and active class language resolved at reservation", async () => {
  const { service, state, rows, reserve, upload } = await harness();
  const id = await reserve("video");
  equal([rows.get(id)?.orgId, rows.get(id)?.language], ["org-a", "fr"]);
  await upload("video", id);
  state.aLanguage = "es";
  equal((await service.finalize(student, A, id)).status, "denied");
  equal([state.reads, state.processes, state.checks], [0, 0, 0]);
  state.aLanguage = "fr";
  equal((await service.finalize(student, A, id)).status, "ready");
  state.aOrg = "org-c";
  equal((await service.finalize(student, A, id)).status, "denied");
  equal((await service.deliver(student, A, id, "playback")).status, "denied");
  equal((await service.attachment(teacher, A, id)).status, "denied");
});

Deno.test("class media rechecks scope after the school callback and Storage read", async () => {
  const { service, state, rows, reserve, upload } = await harness();
  const id = await reserve("video");
  await upload("video", id);
  state.onProcess = () => {
    state.videos = false;
  };
  equal((await service.finalize(student, A, id)).status, "denied");
  equal(rows.get(id)?.state, "reserved");
  equal(state.checks, 0);
  state.videos = true;
  state.onProcess = () => {};
  equal((await service.finalize(student, A, id)).status, "ready");
  state.onRead = () => {
    state.aMembers.delete(teacher);
  };
  equal((await service.deliver(teacher, A, id, "preview")).status, "denied");
  state.onRead = () => {};
  state.checkOutcome = "hold";
  const reads = state.reads;
  equal((await service.finalize(student, A, id)).status, "held");
  equal((await service.deliver(student, A, id, "playback")).status, "denied");
  equal(state.reads, reads);
});

const storageEnv = await Deno.permissions?.query({ name: "env", variable: "CLASS_MEDIA_LOCAL_STORAGE" });
const root = storageEnv?.state === "granted" ? Deno.env.get("CLASS_MEDIA_LOCAL_STORAGE") : undefined;

async function localStorageToken(role: string, sub?: string): Promise<string> {
  const base64Url = (value: string) => btoa(value).replaceAll("+", "-").replaceAll("/", "_").replaceAll("=", "");
  const encoder = new TextEncoder();
  const key = await crypto.subtle.importKey(
    "raw",
    encoder.encode("okiri-local-synthetic-media-storage-secret"),
    { name: "HMAC", hash: "SHA-256" },
    false,
    ["sign"],
  );
  const claims = { role, sub, exp: Math.floor(Date.now() / 1_000) + 300 };
  const token = `${base64Url(JSON.stringify({ alg: "HS256", typ: "JWT" }))}.${base64Url(JSON.stringify(claims))}`;
  const signature = new Uint8Array(await crypto.subtle.sign("HMAC", key, encoder.encode(token)));
  return `${token}.${base64Url(String.fromCharCode(...signature))}`;
}

async function deleteLocalBucket(root: string, bucket: string, serverToken: string): Promise<void> {
  for (const [method, path] of [["POST", `/bucket/${bucket}/empty`], ["DELETE", `/bucket/${bucket}`]]) {
    const clean = await fetch(`${root}${path}`, { method, headers: { authorization: `Bearer ${serverToken}` } });
    if (!clean.ok) throw new Error(`Private fixture cleanup failed ${clean.status}: ${await clean.text()}`);
    await clean.body?.cancel();
  }
}

if (root) {
  Deno.test("class media uses real local Supabase Storage bytes and rejects direct client reads", async () => {
    assert(root && new URL(root).hostname === "127.0.0.1");
    const bucket = `class-media-${crypto.randomUUID()}`;
    const serverToken = await localStorageToken("service_role");
    const headers = { authorization: `Bearer ${serverToken}`, "content-type": "application/json" };
    const created = await fetch(`${root}/bucket`, {
      method: "POST",
      headers,
      body: JSON.stringify({ id: bucket, name: bucket, public: false }),
    });
    if (!created.ok) throw new Error(`Private fixture bucket creation failed ${created.status}: ${await created.text()}`);
    await created.body?.cancel();
    try {
      const mediaId = await acceptance(classMediaStorage(root, bucket, serverToken));
      const path = `class-media/${mediaId}/playback`;
      for (const account of [student, teacher, bStudent, other]) {
        const token = await localStorageToken("authenticated", account);
        for (const prefix of ["object/authenticated", "object/public"]) {
          const refused = await fetch(`${root}/${prefix}/${bucket}/${path}`, { headers: { authorization: `Bearer ${token}` } });
          assert(!refused.ok);
          assert(!(refused.headers.get("content-type") ?? "").startsWith("video/"));
          await refused.body?.cancel();
        }
        const signed = await fetch(`${root}/object/sign/${bucket}/${path}`, {
          method: "POST",
          headers: { authorization: `Bearer ${token}`, "content-type": "application/json" },
          body: JSON.stringify({ expiresIn: 60 }),
        });
        assert(!signed.ok);
        assert(!(await signed.text()).includes("signedURL"));
      }
      equal(await classMediaStorage(root, bucket, serverToken).get(`class-media/${mediaId}/source`, 2_000), null);
    } finally {
      await deleteLocalBucket(root, bucket, serverToken);
    }
  });
}
