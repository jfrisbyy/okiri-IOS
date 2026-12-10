//
//  FeedModel+SourcePage.swift
//  Okiri
//
//  Wave 5, source pages: the `FeedModel` side (`SourcePage.swift` holds the page's rules).
//  What a page request names (the feed's language, the learner's level, native language and
//  region), opening a page as a light taste signal (lighter than a follow) with its
//  `source_page_open` event, and Follow from the page through FE-22's list. View-free.
//

import Foundation

extension FeedModel {
    /// The page request for `ref` in this feed's language, at the learner's level.
    func sourcePageQuery(for ref: SourceRef, more: Bool = false) -> SourcePageQuery {
        let store = profilingStore
        return SourcePageQuery(ref: ref, languageCode: language.code, level: store.learnerLevel,
                               nativeCode: store.currentLanguagePair.native.code,
                               countryCode: Locale.current.region?.identifier, more: more)
    }

    /// The learner's level, for the page's order and play decisions.
    var sourcePageLevel: CEFRLevel { profilingStore.learnerLevel }

    /// The install id the `source` function limits by (the telemetry install id; never a user id).
    var sourcePageInstallId: String { profilingStore.telemetry.installId }
    /// Whether a source page may list reverse videos (off under the kill switch, its HQ v1.1 rollout for this feed's
    /// language, and in store mode).
    var sourcePageAllowsReverse: Bool {
        remoteConfig().isOn(.reverseVideos, context: RemoteConfigState.context(language: language.code))
    }

    /// The native language's code, for a reverse video's badge.
    var sourcePageNativeCode: String { profilingStore.currentLanguagePair.native.code }

    /// The page opened: `source_page_open`, and — when it was opened from a card of this source —
    /// a light taste signal on that card (`FeedSignal.openedSource`).
    func openedSourcePage(_ ref: SourceRef, from item: FeedItem?, origin: SourcePageOrigin,
                          layout: SourcePageLayout?, resumed: Bool, now: Date = Date()) {
        guard isCurrentActivation else { return }
        let fromCard = item.flatMap { SourceRef.of($0)?.key == ref.key ? $0 : nil }
        profilingStore.telemetry.record(
            TelemetryEvents.sourcePageOpen(ref: ref, origin: origin, itemId: fromCard?.id, layout: layout, resumed: resumed),
            language: language.code, now: now)
        guard origin == .card, layout != nil, let fromCard, let current = self.item(id: fromCard.id),
              SourceRef.of(current)?.key == ref.key else { return }
        let signal = ScopedFeedTasteSignal(
            id: profilingStore.telemetry.makeId(), scope: followScope, contentTargetLanguageCode: language.code,
            isEligible: taste.allows(current), isQualified: hasQualifiedImpression(current),
            occurredAt: now, expiresAt: now.addingTimeInterval(Tuning.feedSourceOpenSignalLifetime), engagement: .sourceOpen(item: current)
        )
        _ = profilingStore.receiveFeedTasteSignal(signal, tree: tasteTree, now: now)
    }

    /// Whether the page's source is followed.
    func isFollowingSource(_ page: SourcePageModel) -> Bool {
        isCurrentActivation && profilingStore.follows.list(scope: followScope).isFollowing(page.followHandle)
    }

    /// Follow or unfollow from the page's button (FE-22; the account copy follows within seconds).
    @discardableResult
    func toggleFollowSource(_ page: SourcePageModel, opening item: FeedItem?, now: Date = Date()) -> FollowOutcome? {
        guard isCurrentActivation, profilingStore.canUsePersonalFollows(in: followScope) else { return nil }
        let card = item.flatMap { self.item(id: $0.id) }.flatMap {
            SourceRef.of($0)?.key == page.ref.key && hasQualifiedImpression($0) ? $0 : nil
        }
        if isFollowingSource(page) {
            unfollow(page.followHandle, on: card, surface: .sourcePage, scope: followScope, now: now)
            return nil
        }
        return follow(page.followHandle, on: card, surface: .sourcePage, scope: followScope, now: now)
    }
}

extension TelemetryEvents {
    /// `source_page_open` (wave 5): which source, from where, and how the page was laid out.
    static func sourcePageOpen(ref: SourceRef, origin: SourcePageOrigin, itemId: String?, layout: SourcePageLayout?,
                               resumed: Bool) -> TelemetryRecord {
        var p: TelemetryProperties = [
            "kind": .string(ref.kind.rawValue), "ref": .string(TelemetryCatalog.wireId(ref.id)), "from": .string(origin.rawValue),
            "resumed": .bool(resumed),
        ]
        if let itemId { p["itemId"] = .string(TelemetryCatalog.wireId(itemId)) }
        if let layout { p["layout"] = .string(layout.rawValue) }
        return TelemetryRecord(name: .sourcePageOpen, properties: p)
    }
}
