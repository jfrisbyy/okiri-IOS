import { deepStrictEqual as assertEquals } from "node:assert/strict";
import { evaluateKidsEligibility, evaluateKidsPublication } from "../_shared/kids_eligibility.ts";
import type {
  KidsCatalogueRow,
  KidsEligibilityPolicy,
  KidsEligibilityReason,
  KidsEligibilityRequest,
} from "../_shared/kids_eligibility.ts";

const NOW = Date.UTC(2026, 11, 8);
const OPERATIONS = ["feed", "assignment", "discovery", "open", "cached_replay"] as const;
const ALLOW = { allowed: true };
const deny = (reason: KidsEligibilityReason) => ({ allowed: false, reason });

const story: KidsCatalogueRow = {
  id: "synthetic-star-story",
  revision: "story-child-cut-v1",
  language: "fr",
  kind: "story",
  level: "A1",
  maturity: "10+",
  flags: {},
  appeal: { tweens: 1 },
  source: { kind: "first_party", channelId: "synthetic-stories" },
  rights: { status: "granted", expiresAt: NOW + 60_000, revision: "story-child-cut-v1" },
  review: {
    status: "approved",
    version: "story-review-v1",
    revision: "story-child-cut-v1",
    language: "passed",
    suitability: "passed",
    human: "passed",
  },
  withdrawn: false,
};

const rhyme: KidsCatalogueRow = {
  ...story,
  id: "synthetic-moon-rhyme",
  revision: "rhyme-v1",
  kind: "rhyme",
  maturity: "all",
  appeal: { little_kids: 1 },
  rights: { ...story.rights, revision: "rhyme-v1" },
  review: { ...story.review, revision: "rhyme-v1", version: "rhyme-review-v1" },
};

const news: KidsCatalogueRow = {
  ...story,
  id: "synthetic-meteor-news",
  revision: "news-v1",
  kind: "news",
  maturity: "all",
  rights: { ...story.rights, revision: "news-v1" },
  review: { ...story.review, revision: "news-v1", version: "news-review-v1" },
};

const home: KidsEligibilityRequest = {
  now: NOW,
  operation: "open",
  scope: { actorId: "synthetic-parent", profileId: "older-sibling", workspaceId: "family-home", language: "fr", channel: "kids_home" },
  ageBand: "10-12",
  policy: { channel: "kids_home", newsEnabled: true, guidedTalkEnabled: true },
};

const youngerSibling: KidsEligibilityRequest = {
  ...home,
  scope: { ...home.scope, profileId: "younger-sibling" },
  ageBand: "4-6",
};

const classPolicy = {
  channel: "kids_class",
  gradeCeiling: "10+",
  mediaEnabled: true,
  newsEnabled: true,
  discoveryEnabled: true,
  classRestrictions: {},
  districtRestrictions: {},
} as const satisfies KidsEligibilityPolicy;

function classroom(workspaceId: string, policy: KidsEligibilityPolicy = classPolicy): KidsEligibilityRequest {
  return { ...home, scope: { ...home.scope, workspaceId, channel: "kids_class" }, policy };
}

Deno.test("a reviewed 10+ A1 story is eligible for only the older sibling, and the younger sibling can play the rhyme", () => {
  for (const operation of OPERATIONS) {
    assertEquals(evaluateKidsEligibility(story, { ...youngerSibling, operation }), deny("maturity_ceiling"), operation);
    assertEquals(evaluateKidsEligibility(story, { ...home, operation }), ALLOW, operation);
    assertEquals(evaluateKidsEligibility(rhyme, { ...youngerSibling, operation }), ALLOW, operation);
  }
  assertEquals(evaluateKidsPublication(story, NOW), ALLOW);
  assertEquals(evaluateKidsPublication({ ...story, rights: { ...story.rights, status: "unclear" } }, NOW), deny("rights_unclear"));
});

Deno.test("all four age bands have independent maturity caps at the same CEFR level", () => {
  const cases = [
    ["4-6", "all", "7+"],
    ["7-9", "7+", "10+"],
    ["10-12", "10+", "13+"],
    ["13-17", "13+", "16+"],
  ] as const;
  for (const [ageBand, permitted, blocked] of cases) {
    const request = { ...home, ageBand };
    assertEquals(evaluateKidsEligibility({ ...story, maturity: permitted }, request), ALLOW, ageBand);
    assertEquals(evaluateKidsEligibility({ ...story, maturity: blocked }, request), deny("maturity_ceiling"), ageBand);
  }
});

Deno.test("a teen's A1 feed favors teen material by appeal while maturity also governs direct opens", () => {
  const teenStory: KidsCatalogueRow = {
    ...story,
    id: "synthetic-teen-astronomy-story",
    revision: "teen-story-v1",
    maturity: "13+",
    appeal: { teens: 0.7, adults: 0.3 },
    rights: { ...story.rights, revision: "teen-story-v1" },
    review: { ...story.review, version: "teen-story-review-v1", revision: "teen-story-v1" },
  };
  assertEquals(rhyme.level, teenStory.level);
  const teenFeed = { ...home, ageBand: "13-17", operation: "feed" } as const;
  assertEquals(evaluateKidsEligibility(rhyme, teenFeed), deny("appeal_below_floor"));
  assertEquals(evaluateKidsEligibility(teenStory, teenFeed), ALLOW);
  assertEquals(evaluateKidsEligibility(rhyme, { ...teenFeed, operation: "open" }), ALLOW);
  assertEquals(evaluateKidsEligibility(teenStory, home), deny("maturity_ceiling"));
});

Deno.test("the same news is eligible in Home and class B, and class A denies it on every path", () => {
  const classA = classroom("class-a", {
    ...classPolicy,
    newsEnabled: false,
    classRestrictions: { allowedItems: [news.id] },
  });
  const classB = classroom("class-b", {
    ...classPolicy,
    classRestrictions: { allowlistOnly: true, allowedChannels: [news.source.channelId] },
  });
  for (const operation of OPERATIONS) {
    assertEquals(evaluateKidsEligibility(news, { ...home, operation }), ALLOW, operation);
    assertEquals(evaluateKidsEligibility(news, { ...classA, operation }), deny("news_disabled"), operation);
    assertEquals(evaluateKidsEligibility(news, { ...classB, operation }), ALLOW, operation);
    assertEquals(evaluateKidsEligibility(news, { ...classA, operation }), deny("news_disabled"), operation);
  }
  assertEquals(evaluateKidsEligibility(news, youngerSibling), deny("news_disabled"));
});

Deno.test("class media and discovery settings gate approved catalogue paths", () => {
  const video = { ...story, kind: "video" } as const;
  const noMedia = classroom("class-a", { ...classPolicy, mediaEnabled: false });
  for (const item of [video, news]) {
    for (const operation of OPERATIONS) {
      assertEquals(evaluateKidsEligibility(item, { ...noMedia, operation }), deny("media_disabled"), operation);
    }
  }
  const noDiscovery = classroom("class-b", { ...classPolicy, discoveryEnabled: false });
  assertEquals(evaluateKidsEligibility(story, { ...noDiscovery, operation: "discovery" }), deny("discovery_disabled"));
  assertEquals(evaluateKidsEligibility(story, noDiscovery), ALLOW);
});

Deno.test("grade, district and class ceilings and blocks win over teacher selection", () => {
  const teacherList = { allowedItems: [story.id], allowedChannels: [story.source.channelId] };
  const cases = [
    [{ ...classPolicy, gradeCeiling: "7+" }, "maturity_ceiling"],
    [{ ...classPolicy, districtRestrictions: { maturityCeiling: "7+" } }, "maturity_ceiling"],
    [{ ...classPolicy, classRestrictions: { ...teacherList, maturityCeiling: "7+" } }, "maturity_ceiling"],
    [{ ...classPolicy, districtRestrictions: { blockedItems: [story.id] } }, "item_blocked"],
    [{ ...classPolicy, districtRestrictions: { blockedChannels: [story.source.channelId] } }, "channel_blocked"],
    [{ ...classPolicy, classRestrictions: { ...teacherList, blockedKinds: ["story"] } }, "kind_blocked"],
    [{ ...classPolicy, classRestrictions: { ...teacherList, blockedFlags: ["religion"] } }, "flag_blocked"],
    [{ ...classPolicy, districtRestrictions: { allowlistOnly: true } }, "not_allowlisted"],
  ] as const satisfies readonly [KidsEligibilityPolicy, KidsEligibilityReason][];
  for (const [policy, reason] of cases) {
    const request = classroom("class-a", { ...policy, classRestrictions: { ...teacherList, ...policy.classRestrictions } });
    assertEquals(evaluateKidsEligibility({ ...story, flags: { religion: "mild" } }, request), deny(reason));
  }
  const strictClass = classroom("class-b", { ...classPolicy, classRestrictions: { ...teacherList, allowlistOnly: true } });
  assertEquals(evaluateKidsEligibility(story, strictClass), ALLOW);
  assertEquals(
    evaluateKidsEligibility(rhyme, { ...strictClass, scope: { ...strictClass.scope, language: "xx" } }),
    deny("language_mismatch"),
  );
});

Deno.test("a teacher's verified list can select a low-appeal result inside hard policy bounds", () => {
  const request = {
    ...classroom("class-b", { ...classPolicy, classRestrictions: { allowedItems: [rhyme.id] } }),
    operation: "feed",
  } as const;
  assertEquals(evaluateKidsEligibility(rhyme, request), ALLOW);
  assertEquals(
    evaluateKidsEligibility({ ...rhyme, source: { ...rhyme.source, kind: "classroom_upload" } }, request),
    deny("source_not_approved"),
  );
});

Deno.test("Home control switches and blocks stay effective for cached replay and direct open", () => {
  const talk = { ...story, kind: "guided_talk" } as const;
  const restricted: KidsEligibilityRequest = {
    ...home,
    policy: {
      channel: "kids_home",
      newsEnabled: false,
      guidedTalkEnabled: false,
      restrictions: { blockedItems: [story.id], allowedItems: [story.id] },
    },
  };
  for (const operation of ["open", "cached_replay"] as const) {
    assertEquals(evaluateKidsEligibility(news, { ...restricted, operation }), deny("news_disabled"));
    assertEquals(evaluateKidsEligibility(talk, { ...restricted, operation }), deny("guided_talk_disabled"));
    assertEquals(evaluateKidsEligibility(story, { ...restricted, operation }), deny("item_blocked"));
    assertEquals(evaluateKidsEligibility(talk, { ...home, operation }), ALLOW);
  }
});

Deno.test("each derived revision requires its own current rights and recorded reviews", () => {
  const newCut = { ...story, revision: "story-child-cut-v2" };
  const rights = { ...story.rights, revision: newCut.revision };
  const review = { ...story.review, revision: newCut.revision, version: "story-review-v2" };
  assertEquals(evaluateKidsPublication(newCut, NOW), deny("rights_revision_mismatch"));
  assertEquals(evaluateKidsPublication({ ...newCut, rights }, NOW), deny("review_revision_mismatch"));
  assertEquals(evaluateKidsPublication({ ...newCut, rights, review: { ...review, status: "pending" } }, NOW), deny("review_pending"));
  assertEquals(evaluateKidsPublication({ ...newCut, rights, review: { ...review, status: "rejected" } }, NOW), deny("review_rejected"));
  assertEquals(
    evaluateKidsPublication({ ...newCut, rights, review: { ...review, language: "failed" } }, NOW),
    deny("language_review_required"),
  );
  assertEquals(
    evaluateKidsPublication({ ...newCut, rights, review: { ...review, suitability: "failed" } }, NOW),
    deny("suitability_review_required"),
  );
  assertEquals(evaluateKidsPublication({ ...newCut, rights, review: { ...review, human: "pending" } }, NOW), deny("human_review_required"));
  assertEquals(evaluateKidsPublication({ ...newCut, rights, review }, NOW), ALLOW);
});

Deno.test("unavailable policy, unsupported source, withdrawn content and rights expiry all fail closed", () => {
  const beforeExpiry = NOW + 59_999;
  const atExpiry = NOW + 60_000;
  assertEquals(evaluateKidsEligibility(story, { ...home, operation: "cached_replay", now: beforeExpiry }), ALLOW);
  assertEquals(evaluateKidsEligibility(story, { ...home, operation: "cached_replay", now: atExpiry }), deny("rights_expired"));
  assertEquals(evaluateKidsEligibility({ ...story, withdrawn: true }, home), deny("withdrawn"));
  assertEquals(evaluateKidsPublication({ ...story, rights: { ...story.rights, status: "denied" } }, NOW), deny("rights_denied"));
  assertEquals(evaluateKidsPublication({ ...story, source: { ...story.source, kind: "embed" } }, NOW), deny("source_not_approved"));
  assertEquals(evaluateKidsEligibility(story, { ...home, policy: classPolicy }), deny("policy_required"));
  assertEquals(evaluateKidsEligibility(story, { ...home, scope: { ...home.scope, workspaceId: "" } }), deny("scope_required"));
  assertEquals(evaluateKidsEligibility(story, { ...home, ageBand: "18+" }), deny("age_band_required"));
  assertEquals(evaluateKidsPublication(story, NaN), deny("invalid_time"));
});

Deno.test("flags cannot understate maturity and unknown flags cannot pass as unflagged", () => {
  const flagged = { ...story, flags: { profanity: "strong" } } as const;
  assertEquals(evaluateKidsPublication(flagged, NOW), deny("maturity_flag_conflict"));
  assertEquals(evaluateKidsPublication({ ...flagged, maturity: "16+" }, NOW), deny("maturity_ceiling"));
  const unknownFlag = { ...story, flags: { violence: "none", unsafe_typo: "strong" } } as const;
  assertEquals(evaluateKidsPublication(unknownFlag, NOW), deny("invalid_flags"));
});

Deno.test("the college class request keeps the trusted teen age tier despite an adult grade ceiling", () => {
  const college: KidsEligibilityRequest = {
    ...home,
    scope: { ...home.scope, channel: "college_class", workspaceId: "college" },
    ageBand: "13-17",
    policy: { ...classPolicy, channel: "college_class", gradeCeiling: "16+" },
  };
  const adultStory = { ...story, maturity: "16+" } as const;
  assertEquals(evaluateKidsEligibility(adultStory, college), deny("maturity_ceiling"));
  assertEquals(evaluateKidsEligibility({ ...story, maturity: "13+" }, college), ALLOW);
});

Deno.test("the policy recognizes a bounded synthetic second target only in its matching scoped language", () => {
  const synthetic = { ...story, language: "xx" };
  const request = { ...home, scope: { ...home.scope, language: "xx" } };
  assertEquals(evaluateKidsEligibility(synthetic, request), ALLOW);
  assertEquals(evaluateKidsEligibility(story, request), deny("language_mismatch"));
});
