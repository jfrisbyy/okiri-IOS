// Publish requests (contracts/publish-request.schema.json) from check reports, for the dry-run day.
//
// The review page is not built yet, so the dry-run day stands in for it: every item whose gates
// all passed is "approved" by a simulated owner. Two things are marked so nothing here can ever go
// live: order_mode "dry-run" and the report's own judge mode ("mock"); the publisher refuses both in
// live mode. In dry-run, mock language reviews stand in for the two live reviews, so a report that
// passed every gate is treated as publishable (report.simulated_publishable records that).
//
// Captions: only text that already passed the language gate with the item. The title on screen
// (script.title, checked by the language gate) is reused; no hashtags or new target-language copy are
// written here. Real captions come from the review page, written from a prompt and reviewed twice.

const MUSIC_FOR_TIER = { original: "none", licensed: "none", clip_commentary: "none", copyrighted_music: null };

function reportBlock(rep, simulate) {
  const publishable = rep.publishable === true || (simulate && rep.status === "pass");
  return {
    status: rep.status,
    publishable,
    owner_review_required: !!rep.owner_review_required,
    promotable: !!rep.promotable,
    rights_tier: rep.rights_tier ?? null,
    mode: rep.mode === "live" ? "live" : rep.mode === "mock" ? "mock" : "custom",
    ...(publishable && rep.publishable !== true ? { simulated_publishable: true } : {}),
  };
}

function base(rep, { day, now, simulate, idea }) {
  return {
    item_id: rep.id,
    item: rep.item ?? null,
    lang: rep.lang,
    type: rep.type,
    idea_id: idea?.idea_id ?? null,
    order_day: day,
    order_mode: "dry-run",
    report: reportBlock(rep, simulate),
    approved_by: simulate ? "owner" : null,
    approved_at: simulate ? new Date(now).toISOString() : null,
    music: MUSIC_FOR_TIER[rep.rights_tier] ?? null,
    day,
    rank: idea?.rank ?? 99,
    expires_at: idea?.card?.expires_at ?? null,
  };
}

/** One request per channel for a produced main video. */
export function videoRequests(rep, { video, title, duration, channels, day, now, simulate = true, idea = null }) {
  return channels.map((platform) => ({
    id: `${rep.id}~${platform}~${day}`,
    ...base(rep, { day, now, simulate, idea }),
    platform,
    format: "video",
    media: { video },
    caption: { title, text: title },
    duration_s: duration ?? null,
  }));
}

/** Trial Reels for the variants of one idea (instagram_trial only). */
export function variantRequests(rep, { video, title, duration, day, now, simulate = true, idea, variant }) {
  return [{
    id: `${rep.id}~instagram_trial~${day}`,
    ...base(rep, { day, now, simulate, idea }),
    platform: "instagram_trial",
    format: "video",
    variant_id: variant.id,
    dims: variant.dims ?? null,
    media: { video },
    caption: { title, text: title },
    caption_credits: variant.caption_credits ?? [],
    duration_s: duration ?? null,
  }];
}

/** A rendered carousel deck to one platform (TikTok 1080x1920, Instagram 1080x1350). */
export function carouselRequest(rep, { platform, photos, title, alt, day, now, simulate = true, idea = null }) {
  return {
    id: `${rep.id}~${platform}~${day}`,
    ...base(rep, { day, now, simulate, idea }),
    platform,
    format: "carousel",
    type: "carousel",
    media: { photos },
    caption: { title, text: title, alt },
  };
}

/** A pin (site pins package: item.pin {image, title, description, link, alt}). */
export function pinRequest(rep, { pin, day, now, simulate = true }) {
  return {
    id: `${rep.id}~pinterest~${day}`,
    ...base(rep, { day, now, simulate, idea: null }),
    platform: "pinterest",
    format: "pin",
    type: "pin",
    media: { photos: [pin.image] },
    caption: { title: pin.title, text: pin.description ?? pin.title, alt: pin.alt, link: pin.link },
  };
}
