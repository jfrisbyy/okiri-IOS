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
