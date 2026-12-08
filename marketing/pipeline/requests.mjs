// Publish requests (contracts/publish-request.schema.json) from check reports. Callers: the review
// page (marketing/review: owner approvals -> requests) and the dry-run day.
//
// Approval: pass `approval: {by: "owner", at}` (the review page) or leave `simulate` on (the dry
// run's simulated owner). Order mode: "dry-run" unless the caller passes orderMode "live", which
// needs a live, publishable report; a dry-run request is refused by the live publisher, and so is
// the mock judge mode. In dry-run, mock language reviews stand in for the two live reviews, so a
// report that passed every gate is treated as publishable (report.simulated_publishable).
//
// Captions: only text that already passed the language gate with the item. Pass `caption` (the
// check item's caption: title, text, hashtags, alt) or a `title` that was on screen; nothing new is
// written here.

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

function base(rep, { day, now, simulate, idea, approval = null, orderMode = "dry-run", musicBed = null }) {
  if (orderMode === "live" && (rep.mode !== "live" || rep.publishable !== true)) {
    throw new Error(`${rep.id}: a live request needs a live, publishable check report`);
  }
  if (orderMode === "live" && !approval) throw new Error(`${rep.id}: a live request needs the owner's approval`);
  const music = musicBed ? "licensed" : (MUSIC_FOR_TIER[rep.rights_tier] ?? null);
  return {
    item_id: rep.id,
    item: rep.item ?? null,
    lang: rep.lang,
    type: rep.type,
    idea_id: idea?.idea_id ?? null,
    order_day: day,
    order_mode: orderMode === "live" ? "live" : "dry-run",
    report: reportBlock(rep, simulate && orderMode !== "live"),
    approved_by: approval?.by ?? (simulate ? "owner" : null),
    approved_at: approval?.at ?? (simulate ? new Date(now).toISOString() : null),
    music,
    day,
    rank: idea?.rank ?? 99,
    expires_at: idea?.card?.expires_at ?? null,
  };
}

/** The post caption: the check item's reviewed caption, or a reviewed on-screen title. */
export function captionOf({ caption = null, title = null, alt = null }) {
  if (caption && (caption.title || caption.text)) {
    const c = { title: caption.title ?? caption.text, text: caption.text ?? caption.title };
    if (caption.hashtags?.length) c.hashtags = [...caption.hashtags];
    if (caption.alt ?? alt) c.alt = caption.alt ?? alt;
    return c;
  }
  if (!title) throw new Error("no reviewed caption");
  return alt ? { title, text: title, alt } : { title, text: title };
}

/** One request per channel for a produced main video. */
export function videoRequests(rep, { video, title, caption, duration, channels, day, now, simulate = true, idea = null, approval, orderMode, musicBed }) {
  return channels.map((platform) => ({
    id: `${rep.id}~${platform}~${day}`,
    ...base(rep, { day, now, simulate, idea, approval, orderMode, musicBed }),
    platform,
    format: "video",
    media: { video },
    caption: captionOf({ caption, title }),
    duration_s: duration ?? null,
  }));
}

/** Trial Reels for the variants of one idea (instagram_trial only). */
export function variantRequests(rep, { video, title, caption, duration, day, now, simulate = true, idea, variant, approval, orderMode, musicBed }) {
  return [{
    id: `${rep.id}~instagram_trial~${day}`,
    ...base(rep, { day, now, simulate, idea, approval, orderMode, musicBed }),
    platform: "instagram_trial",
    format: "video",
    variant_id: variant.id,
    dims: variant.dims ?? null,
    media: { video },
    caption: captionOf({ caption, title }),
    caption_credits: variant.caption_credits ?? [],
    duration_s: duration ?? null,
  }];
}

/** A rendered carousel deck to one platform (TikTok 1080x1920, Instagram 1080x1350). */
export function carouselRequest(rep, { platform, photos, title, caption, alt, day, now, simulate = true, idea = null, approval, orderMode }) {
  return {
    id: `${rep.id}~${platform}~${day}`,
    ...base(rep, { day, now, simulate, idea, approval, orderMode }),
    platform,
    format: "carousel",
    type: "carousel",
    media: { photos },
    caption: captionOf({ caption, title, alt: alt ?? title }),
  };
}

/** A pin (site pins package: item.pin {image, title, description, link, alt}). */
export function pinRequest(rep, { pin, day, now, simulate = true, approval, orderMode }) {
  return {
    id: `${rep.id}~pinterest~${day}`,
    ...base(rep, { day, now, simulate, idea: null, approval, orderMode }),
    platform: "pinterest",
    format: "pin",
    type: "pin",
    media: { photos: [pin.image] },
    caption: { title: pin.title, text: pin.description ?? pin.title, alt: pin.alt, link: pin.link },
  };
}
