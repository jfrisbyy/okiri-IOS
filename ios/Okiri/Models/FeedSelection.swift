import Foundation

nonisolated enum FeedStream: String, CaseIterable, Codable, Hashable, Identifiable, Sendable {
    case forYou, following

    var id: String { rawValue }

    var title: String {
        switch self {
        case .forYou: return "For you"
        case .following: return "Following"
        }
    }
}

/// Format choices use the same typed discriminators as the catalogue and cards.
nonisolated enum FeedFormat: String, CaseIterable, Codable, Hashable, Identifiable, Sendable {
    case videos, news, discovery, stories, microLessons, music, speaking

    var id: String { rawValue }

    var title: String {
        switch self {
        case .videos: return "Videos"
        case .news: return "News"
        case .discovery: return "Discovery"
        case .stories: return "Stories"
        case .microLessons: return "Micro lessons"
        case .music: return "Music"
        case .speaking: return "Speaking"
        }
    }

    var symbol: String {
        switch self {
        case .videos: return "play.rectangle"
        case .news: return "newspaper"
        case .discovery: return "safari"
        case .stories: return "book"
        case .microLessons: return "sparkles"
        case .music: return "music.note"
        case .speaking: return "mic"
        }
    }

    var sourceKinds: Set<FeedKind> {
        switch self {
        case .videos, .music: return [.short, .clip]
        case .news, .discovery, .stories: return [.news]
        case .microLessons, .speaking: return []
        }
    }

    static func of(_ item: FeedItem) -> FeedFormat? {
        switch item.kind {
        case .short, .clip:
            return item.isMusic ? .music : .videos
        case .news:
            switch item.cardArticleKind {
            case .discover: return .discovery
            case .story: return .stories
            case .news, nil: return .news
            }
        case .quickCheck, .microLesson, .textScene:
            return .microLessons
        case .speakPrompt, .talkScene:
            return .speaking
        case .today, .progress:
            return nil
        }
    }

    static func available(for stream: FeedStream) -> [FeedFormat] {
        allCases.filter { stream == .forYou || !$0.sourceKinds.isEmpty }
    }
}

nonisolated struct FeedSelection: Codable, Hashable, Sendable {
    var stream: FeedStream = .forYou
    /// An empty set includes every format supported by the selected stream.
    var formats: Set<FeedFormat> = []

    var isDefault: Bool { stream == .forYou && formats.isEmpty }
    var includesLocalPractice: Bool {
        stream == .forYou && (formats.isEmpty || formats.contains(.microLessons) || formats.contains(.speaking))
    }

    func sourceKinds(allowed kinds: [FeedKind]) -> [FeedKind] {
        guard !formats.isEmpty else { return kinds }
        let selected = formats.reduce(into: Set<FeedKind>()) { $0.formUnion($1.sourceKinds) }
        return kinds.filter(selected.contains)
    }

    func allows(_ item: FeedItem, follows: FollowList, tree: FeedTopicTree) -> Bool {
        if stream == .following, (!item.kind.isContent || !follows.follows(item, tree: tree)) { return false }
        return formats.isEmpty || FeedFormat.of(item).map(formats.contains) == true
    }

    mutating func selectStream(_ next: FeedStream) {
        stream = next
        formats.formIntersection(FeedFormat.available(for: next))
    }

    mutating func toggle(_ format: FeedFormat) {
        guard FeedFormat.available(for: stream).contains(format) else { return }
        if formats.remove(format) == nil { formats.insert(format) }
    }
}

nonisolated struct FeedSelectionPosition: Codable, Equatable, Sendable {
    let itemID: String
    let userPaused: Bool
    var playback: FeedResumePlayback? = nil
}

nonisolated struct FeedResumePlayback: Codable, Equatable, Sendable {
    let assetID: String
    let window: ClipWindow
    let seconds: Double

    func matches(_ item: FeedItem) -> Bool {
        item.video?.videoId == assetID && item.playWindow == window
            && seconds.isFinite && seconds >= window.start && seconds < window.end
    }
}

/// Personal preferences are scoped to the authenticated learner and target.
/// A classroom grant has a separate lifetime and never shares these keys.
nonisolated struct FeedSelectionScope: Hashable, Sendable {
    let accountID: String?
    let target: String

    private var ownerKey: String {
        accountID.map { "account.\(Data($0.utf8).base64EncodedString())" } ?? "guest"
    }
    private var prefix: String { "okiri.feedSelection.v1.\(ownerKey)." }
    private var key: String { "\(prefix)\(target)" }

    func loadSelection(defaults: UserDefaults = .standard) -> FeedSelection {
        var selected = read(defaults).selection
        selected.selectStream(selected.stream)
        return selected
    }

    func saveSelection(_ selection: FeedSelection, defaults: UserDefaults = .standard) {
        var value = read(defaults)
        value.selection = selection
        write(value, defaults: defaults)
    }

    func loadPosition(for selection: FeedSelection, defaults: UserDefaults = .standard) -> FeedSelectionPosition? {
        read(defaults).positions[Self.positionKey(for: selection)]
    }

    func savePosition(_ position: FeedSelectionPosition, for selection: FeedSelection, defaults: UserDefaults = .standard) {
        var value = read(defaults)
        value.positions[Self.positionKey(for: selection)] = position
        write(value, defaults: defaults)
    }

    func invalidateOwner(defaults: UserDefaults = .standard) {
        for stored in defaults.dictionaryRepresentation().keys where stored.hasPrefix(prefix) {
            defaults.removeObject(forKey: stored)
        }
    }

    private static func positionKey(for selection: FeedSelection) -> String {
        ([selection.stream.rawValue] + selection.formats.map(\.rawValue).sorted()).joined(separator: ".")
    }

    private struct Saved: Codable {
        var selection = FeedSelection()
        var positions: [String: FeedSelectionPosition] = [:]
        /// Native kit (session F3): "Show again later" requests by item id. Optional so records
        /// written before it existed still decode.
        var showAgain: [String: FeedShowAgainRequest]? = nil
    }

    private func read(_ defaults: UserDefaults) -> Saved {
        guard let data = defaults.data(forKey: key),
              let saved = try? JSONDecoder().decode(Saved.self, from: data) else { return Saved() }
        return saved
    }

    private func write(_ value: Saved, defaults: UserDefaults) {
        if let data = try? JSONEncoder().encode(value) { defaults.set(data, forKey: key) }
    }
}

// MARK: - Show again later (native kit, session F3)

/// One post the learner asked to see again later. It is a request, not a save and not a follow:
/// it names the exact material (item, asset and clip window) so only that showing can answer it.
nonisolated struct FeedShowAgainRequest: Codable, Equatable, Sendable {
    let itemID: String
    let assetID: String?
    let window: ClipWindow?
    let title: String
    let requestedAt: Date
    /// The post itself, as the feed cache keeps a card (engine phase B): the shared pool does
    /// not send a seen post again, so the request carries what the feed needs to show it.
    /// Nil on requests saved before this existed; those are answered only if the pool sends
    /// the post again.
    let card: CachedFeedCard?

    init(item: FeedItem, now: Date = Date()) {
        itemID = item.id
        assetID = item.video?.videoId
        window = item.playWindow
        title = item.title
        requestedAt = now
        card = CachedFeedCard(item: item)
    }

    /// Whether `now` is late enough to show the post again (`Tuning.feedShowAgainAfterHours`).
    func isDue(now: Date) -> Bool {
        now.timeIntervalSince(requestedAt) >= Tuning.feedShowAgainAfterHours * 3_600
    }
}

/// The requests live with the learner's other feed preferences: per account (or guest) and per
/// target, never shared with a classroom, and cleared with them (`invalidateOwner`).
extension FeedSelectionScope {
    /// Pending requests, oldest first.
    func showAgainRequests(defaults: UserDefaults = .standard) -> [FeedShowAgainRequest] {
        (read(defaults).showAgain ?? [:]).values.sorted { $0.requestedAt < $1.requestedAt }
    }

    func isShowAgainRequested(_ itemID: String, defaults: UserDefaults = .standard) -> Bool {
        read(defaults).showAgain?[itemID] != nil
    }

    /// Adds the request, or removes it when the post is already requested. Returns true when the
    /// post is requested afterwards. The newest `Tuning.feedShowAgainMaxPending` requests are kept.
    @discardableResult
    func toggleShowAgain(_ request: FeedShowAgainRequest, defaults: UserDefaults = .standard) -> Bool {
        var value = read(defaults)
        var pending = value.showAgain ?? [:]
        let requested: Bool
        if pending.removeValue(forKey: request.itemID) == nil {
            pending[request.itemID] = request
            let overflow = pending.count - max(1, Tuning.feedShowAgainMaxPending)
            if overflow > 0 {
                for stale in pending.values.sorted(by: { $0.requestedAt < $1.requestedAt }).prefix(overflow) {
                    pending.removeValue(forKey: stale.itemID)
                }
            }
            requested = true
        } else {
            requested = false
        }
        value.showAgain = pending.isEmpty ? nil : pending
        write(value, defaults: defaults)
        return requested
    }

    /// A qualified showing of the requested material answers the request once.
    @discardableResult
    func acknowledgeShowAgain(itemID: String, defaults: UserDefaults = .standard) -> Bool {
        var value = read(defaults)
        guard value.showAgain?.removeValue(forKey: itemID) != nil else { return false }
        if value.showAgain?.isEmpty == true { value.showAgain = nil }
        write(value, defaults: defaults)
        return true
    }
}
