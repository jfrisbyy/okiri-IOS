import { normaliseQuery } from "./search_normalize.ts";

export type CatalogueScope = { kind: "personal" } | { kind: "class"; id: string };
export type CatalogueQueryKind = "hashtag" | "text" | "lookup";
export type SourceIdentity = { kind: "video" | "news" | "story" | "official"; id: string };
export type CatalogueItemTarget =
  | { kind: "video" | "publisherItem" | "story"; id: string }
  | { kind: "source"; source: SourceIdentity };
export type CatalogueTarget = { kind: "topic"; id: number } | CatalogueItemTarget;

export type CatalogueSelector =
  | { query: { kind: CatalogueQueryKind; value: string } }
  | { target: CatalogueTarget; purpose: "preview" | "open" };
export type CatalogueRequest = { v: 1; language: string; scope: CatalogueScope } & CatalogueSelector;
export type CatalogueStatus = "matched" | "empty" | "unsupported" | "unavailable" | "forbidden";
export type CatalogueHit = {
  kind: "tag" | CatalogueItemTarget["kind"];
  title: string;
  target: CatalogueTarget;
  follow?: { kind: "topic"; ref: string; label: string };
};
export type CatalogueResponse = {
  v: 1;
  language: string;
  scope: CatalogueScope;
  queryKind?: CatalogueQueryKind;
  status: CatalogueStatus;
  hits: CatalogueHit[];
};

// The authority derives the effective context from the incoming credential or session.
// The body scope only asserts which context the caller expects.
export type VerifiedAccess = { scope: CatalogueScope; language: string; principalId: string | null };
export type VerifiedClassAccess = VerifiedAccess & { scope: Extract<CatalogueScope, { kind: "class" }>; principalId: string };
export type ReviewedTag = {
  tag: string;
  aliases: readonly string[];
  topicId: number;
  title: string;
  // Only supplied for a reviewed taste node approved for personal Follow.
  personalFollow: boolean;
};
export type CatalogueRecord = {
  language: string;
  visibility: CatalogueScope;
  rights: "allowed" | "denied";
  availability: "available" | "withdrawn";
  target: CatalogueItemTarget;
  title: string;
  topicIds: readonly number[];
};
export type CatalogueSnapshot = { tags: readonly ReviewedTag[]; records: readonly CatalogueRecord[] };
export type CatalogueDependencies = {
  authorize?: (request: Request, language: string, signal: AbortSignal) => Promise<VerifiedAccess | null>;
  personal?: (access: VerifiedAccess, selector: CatalogueSelector, signal: AbortSignal) => Promise<CatalogueSnapshot | null>;
  classroom?: (access: VerifiedClassAccess, signal: AbortSignal) => Promise<CatalogueSnapshot | null>;
  timeoutMs: number;
};

const TAG_PATTERN = /^#\p{L}[\p{L}\p{M}\p{N}_]*$/u;
const MAX_CHARS = 100;
const CLASS_ID = /^[a-zA-Z0-9_-]{1,128}$/;
const SOURCE_KINDS = new Set(["video", "news", "story", "official"]);
const QUERY_KINDS = new Set(["hashtag", "text", "lookup"]);
const isObject = (value: unknown): value is Record<string, unknown> => typeof value === "object" && value !== null && !Array.isArray(value);
const exactKeys = (value: Record<string, unknown>, ...keys: string[]) =>
  Object.keys(value).length === keys.length && keys.every((key) => Object.hasOwn(value, key));

/** NFC and Unicode lowercase preserve accents, compatibility forms and distinct scripts. */
export function normalizeCatalogueHashtag(raw: string): string | null {
  const tag = raw.replace(/^\p{White_Space}+|\p{White_Space}+$/gu, "").normalize("NFC");
  if (tag.length > MAX_CHARS * 2 || [...tag].length > MAX_CHARS || !TAG_PATTERN.test(tag)) return null;
  return tag.toLowerCase().replaceAll("ς", "σ").normalize("NFC");
}

function topicId(value: unknown): value is number {
  return typeof value === "number" && Number.isInteger(value) && value >= 1 && value <= 999_999_999;
}

function stableId(value: unknown): value is string {
  return typeof value === "string" && value.length > 0 && value.length <= 160 && /^[A-Za-z0-9._-]+$/.test(value);
}

function parseTarget(value: unknown): CatalogueTarget | null {
  if (!isObject(value)) return null;
  if (value.kind === "source" && exactKeys(value, "kind", "source") && isObject(value.source)) {
    const source = value.source;
    return exactKeys(source, "kind", "id") && typeof source.kind === "string" &&
        SOURCE_KINDS.has(source.kind) && stableId(source.id)
      ? { kind: "source", source: { kind: source.kind as SourceIdentity["kind"], id: source.id } }
      : null;
  }
  if (!exactKeys(value, "kind", "id")) return null;
  if (value.kind === "topic") return topicId(value.id) ? { kind: "topic", id: value.id } : null;
  if (value.kind === "video" || value.kind === "publisherItem" || value.kind === "story") {
    return stableId(value.id) ? { kind: value.kind, id: value.id } : null;
  }
  return null;
}

function parseScope(value: unknown): CatalogueScope | null {
  if (!isObject(value)) return null;
  if (value.kind === "personal" && exactKeys(value, "kind")) return { kind: "personal" };
  if (value.kind === "class" && exactKeys(value, "kind", "id") && typeof value.id === "string" && CLASS_ID.test(value.id)) {
    return { kind: "class", id: value.id };
  }
  return null;
}

export function parseCatalogueRequest(body: unknown, languages: ReadonlySet<string>): CatalogueRequest | null {
  if (!isObject(body) || body.v !== 1 || typeof body.language !== "string" || !languages.has(body.language)) return null;
  const scope = parseScope(body.scope);
  if (!scope) return null;
  const base = { v: 1 as const, scope, language: body.language };
  if (exactKeys(body, "v", "scope", "language", "query")) {
    const query = body.query;
    if (
      !isObject(query) || !exactKeys(query, "kind", "value") || typeof query.kind !== "string" ||
      !QUERY_KINDS.has(query.kind) || typeof query.value !== "string" || query.value.length > 1_000
    ) return null;
    const kind = query.kind as CatalogueQueryKind;
    if (kind === "hashtag") {
      const tag = normalizeCatalogueHashtag(query.value);
      return tag === null ? null : { ...base, query: { kind, value: tag } };
    }
    const text = normaliseQuery(query.value, 1, MAX_CHARS);
    return text.ok ? { ...base, query: { kind, value: text.value.query } } : null;
  }
  if (
    exactKeys(body, "v", "scope", "language", "target", "purpose") &&
    (body.purpose === "preview" || body.purpose === "open")
  ) {
    const target = parseTarget(body.target);
    if (target) return { ...base, target, purpose: body.purpose };
  }
  return null;
}

function sameScope(a: CatalogueScope, b: CatalogueScope): boolean {
  return a.kind === "class" ? b.kind === "class" && a.id === b.id : b.kind === "personal";
}

function classAccess(access: VerifiedAccess): access is VerifiedClassAccess {
  return access.scope.kind === "class" && Boolean(access.principalId);
}

function targetKey(target: CatalogueTarget): string {
  return target.kind === "source" ? `source:${target.source.kind}:${target.source.id}` : `${target.kind}:${target.id}`;
}

function tagHit(tag: ReviewedTag, personal: boolean): CatalogueHit {
  const hit: CatalogueHit = { kind: "tag", title: tag.title, target: { kind: "topic", id: tag.topicId } };
  if (personal && tag.personalFollow === true) hit.follow = { kind: "topic", ref: String(tag.topicId), label: tag.title };
  return hit;
}

function eligibleRecords(snapshot: CatalogueSnapshot, access: VerifiedAccess): CatalogueRecord[] {
  const records = new Map<string, CatalogueRecord>();
  for (const item of snapshot.records) {
    const target = parseTarget(item.target);
    if (
      item.language !== access.language || !sameScope(item.visibility, access.scope) ||
      item.rights !== "allowed" || item.availability !== "available" || !item.title.trim() || !target || target.kind === "topic"
    ) continue;
    const key = targetKey(item.target);
    if (!records.has(key)) records.set(key, item);
  }
  return [...records.values()];
}

function retrieve(snapshot: CatalogueSnapshot, access: VerifiedAccess, selector: CatalogueSelector): CatalogueHit[] {
  let records = eligibleRecords(snapshot, access);
  const tags = snapshot.tags.filter((tag) => topicId(tag.topicId) && normalizeCatalogueHashtag(tag.tag) && tag.title.trim());
  let tag: ReviewedTag | undefined;
  if ("target" in selector) {
    const target = selector.target;
    if (target.kind === "topic") {
      tag = tags.find((entry) => entry.topicId === target.id);
      records = tag ? records.filter((item) => item.topicIds.includes(target.id)) : [];
    } else {
      records = records.filter((item) => targetKey(item.target) === targetKey(target));
    }
  } else if (selector.query.kind === "hashtag") {
    const value = selector.query.value;
    const matches = tags.filter((entry) => [entry.tag, ...entry.aliases].some((alias) => normalizeCatalogueHashtag(alias) === value));
    // Ambiguous aliases are withheld until the reviewed metadata names one topic.
    tag = matches.every((entry) => entry.topicId === matches[0]?.topicId) ? matches[0] : undefined;
    const matchedId = tag?.topicId;
    records = matchedId === undefined ? [] : records.filter((item) => item.topicIds.includes(matchedId));
  } else {
    const value = selector.query.value;
    records = records.filter((item) => {
      const title = normaliseQuery(item.title, 1, 1_000);
      return title.ok && title.value.query.includes(value);
    });
  }
  const hits: CatalogueHit[] = records.map((item) => ({ kind: item.target.kind, title: item.title, target: item.target }));
  if (tag && hits.length > 0) hits.unshift(tagHit(tag, access.scope.kind === "personal"));
  return hits;
}

export async function searchCatalogue(
  request: Request,
  parsed: CatalogueRequest,
  deps: CatalogueDependencies,
): Promise<CatalogueResponse> {
  const { language, scope } = parsed;
  const response = (status: CatalogueStatus, hits: CatalogueHit[] = []): CatalogueResponse => ({
    v: 1,
    language,
    scope,
    ...("query" in parsed ? { queryKind: parsed.query.kind } : {}),
    status,
    hits,
  });
  if (!deps.authorize) return response(scope.kind === "class" ? "forbidden" : "unsupported");
  const authorize = deps.authorize;
  const controller = new AbortController();
  const signal = controller.signal;
  let timer: ReturnType<typeof setTimeout> | undefined;
  const expired = new Promise<CatalogueResponse>((resolve) => {
    timer = setTimeout(() => {
      controller.abort();
      resolve(response("unavailable"));
    }, deps.timeoutMs);
  });
  const search = async (): Promise<CatalogueResponse> => {
    const access = await authorize(request, language, signal);
    signal.throwIfAborted();
    if (!access || access.language !== language || !sameScope(access.scope, scope)) return response("forbidden");
    if ("query" in parsed && parsed.query.kind === "lookup") return response("unsupported");
    let snapshot: CatalogueSnapshot | null | undefined;
    if (scope.kind === "class") {
      if (!classAccess(access)) return response("forbidden");
      snapshot = await deps.classroom?.(access, signal);
    } else {
      snapshot = await deps.personal?.(access, parsed, signal);
    }
    signal.throwIfAborted();
    if (scope.kind === "class") {
      const current = await authorize(request, language, signal);
      signal.throwIfAborted();
      if (
        !current || current.language !== language || !sameScope(current.scope, scope) ||
        current.principalId !== access.principalId
      ) return response("forbidden");
    }
    if (!snapshot) return response("unsupported");
    const hits = retrieve(snapshot, access, parsed);
    return response(hits.length > 0 ? "matched" : "empty", hits);
  };
  try {
    return await Promise.race([search(), expired]);
  } catch {
    return response("unavailable");
  } finally {
    clearTimeout(timer);
  }
}
