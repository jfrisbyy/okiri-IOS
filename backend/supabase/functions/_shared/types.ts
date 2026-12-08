// types.ts — value types shared by the clip-pool functions.
//
// The feed contract mirrors ios/Okiri/Models/FeedItem.swift so the
// app can decode a pool candidate into a `FeedItem` without a translation
// layer: `kind`, `topic`, `source`, `video` (videoId, durationSeconds,
// clipStart/clipEnd, isShort, thumbnailUrl, isTargetLanguageAudio,
// requiresTargetTranscript). Pure: types only.

import type { CefrBand } from "./config.ts";

/** One caption line (TranscriptSegment in the app), seconds. */
export interface TranscriptSegment {
  text: string;
  start: number;
  duration: number;
}

/** The window of a long video a clip plays (ClipWindow in the app), seconds. */
export interface ClipWindow {
  start: number;
  end: number;
}

/** How a window was chosen (ClipFinder.Method). */
export type ClipMethod = "sentences" | "captionLines" | "fallback";

/** FeedKind raw values the pool produces (videos only). */
export type PoolKind = "short" | "clip";

/** FeedTopic raw values (the app's enum). */
export type FeedTopic =
  | "education" | "music" | "entertainment" | "comedy" | "film" | "gaming" | "sports" | "travel"
  | "lifestyle" | "news" | "politics" | "culture" | "science" | "technology" | "economy"
  | "society" | "environment" | "learning";

/** Whether a video's audio is in the feed language, by its metadata. */
export type AudioMatch = "target" | "other" | "unknown";

/** Where a video entered the pool. */
export type VideoSource = "chart" | "channel" | "search_bank" | "user_search";

/** A video's state in the pool. */
export type PoolStatus = "candidate" | "ready" | "rejected";

/** What the transcript step concluded. */
export type TranscriptStatus =
  | "pending"          // not tried yet
  | "native"           // French captions found and used
  | "none"             // the provider answered: no French captions
  | "skipped"          // not fetched by configuration (e.g. Shorts with enrichShorts off)
  | "retry"            // transient failure, retried later
  | "failed";          // gave up after maxAttempts

/** The subset of a YouTube `videos.list` item the backend reads. */
export interface YTVideoItem {
  id?: string;
  snippet?: {
    title?: string;
    description?: string;
    channelId?: string;
    channelTitle?: string;
    categoryId?: string;
    defaultAudioLanguage?: string;
    defaultLanguage?: string;
    publishedAt?: string;
    liveBroadcastContent?: string;
    thumbnails?: { medium?: { url?: string }; high?: { url?: string }; default?: { url?: string } };
  };
  contentDetails?: {
    duration?: string;
    contentRating?: { ytRating?: string };
    /** 0026: countries the video may (allowed) or may not (blocked) be viewed in; absent = everywhere. */
    regionRestriction?: { allowed?: string[]; blocked?: string[] };
  };
  statistics?: { viewCount?: string; likeCount?: string };
  status?: { embeddable?: boolean; privacyStatus?: string; madeForKids?: boolean; uploadStatus?: string };
  topicDetails?: { topicCategories?: string[] };
}

/** The subset of a YouTube `channels.list` item the backend reads. */
export interface YTChannelItem {
  id?: string;
  snippet?: { title?: string; description?: string; customUrl?: string; country?: string; defaultLanguage?: string };
  statistics?: { subscriberCount?: string; videoCount?: string; viewCount?: string; hiddenSubscriberCount?: boolean };
  contentDetails?: { relatedPlaylists?: { uploads?: string } };
}

/** A row of `public.videos` as the functions write it (columns the pipeline owns). */
export interface VideoRow {
  id: string;
  channel_id: string | null;
  channel_title: string | null;
  title: string;
  description: string | null;
  language: string;
  default_language: string | null;
  default_audio_language: string | null;
  audio_match: AudioMatch;
  duration_seconds: number;
  is_short: boolean;
  kind: PoolKind;
  category_id: string | null;
  topic: FeedTopic;
  topic_categories: string[];
  thumbnail_url: string | null;
  published_at: string | null;
  view_count: number | null;
  is_embeddable: boolean;
  privacy_status: string | null;
  is_age_restricted: boolean;
  made_for_kids: boolean | null;
  /** 0026: ISO 3166-1 alpha-2 countries the video plays in; null = no allow-list. */
  region_allowed: string[] | null;
  /** 0026: countries where YouTube blocks it; null = none. */
  region_blocked: string[] | null;
  source: VideoSource;
  source_ref: string | null;
  metadata_refreshed_at: string;
}

/** Why the admission rules turned a video away. */
export type RejectReason =
  | "invalid_id"
  | "not_embeddable"
  | "not_public"
  | "age_restricted"
  | "made_for_kids" // AS-7 Y9: YouTube Developer Policies III.E.4.j
  | "live_or_no_duration"
  | "between_bands"
  | "too_long"
  | "short_not_target_audio"
  | "uncertain_audio_not_admitted"
  | "no_target_transcript"
  | "channel_rejected"
  | "blocked_everywhere"
  | "gone";

/** Difficulty features and the estimate drawn from them. */
export interface DifficultyEstimate {
  version: number;
  words: number;
  speechRate: number | null;
  meanSentenceWords: number | null;
  rareShare: number | null;
  rarityProxy: "frequency_list" | "long_words" | "lexicon_bands" | null; // lexicon_bands: FE-5
  score: number | null;
  band: CefrBand | null;
}
