import Foundation
import Observation

nonisolated enum MediaReturnScope: Codable, Hashable, Sendable {
    case personal
    case classroom(id: String)

    fileprivate var isValid: Bool {
        switch self {
        case .personal: true
        case .classroom(let id): !id.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        }
    }
}

/// The active learner, target and workspace from the host's authenticated session.
/// Class access and content policy are checked separately on each use.
nonisolated struct MediaReturnContext: Codable, Hashable, Sendable {
    let learnerID: String
    let targetLanguageCode: String
    let scope: MediaReturnScope
}

nonisolated struct MediaReturnTarget: Codable, Hashable, Sendable {
    /// Canonical source item identity, even when a player asset is reused in other clips.
    let itemID: String
    let assetID: String
    /// Nil identifies the whole asset. A clipped target needs its prepared window.
    let clipWindow: ClipWindow?

    init(itemID: String, assetID: String, clipWindow: ClipWindow? = nil) {
        self.itemID = itemID
        self.assetID = assetID
        self.clipWindow = clipWindow
    }

    /// The base feed carries the item ID and player asset separately. For an upstream
    /// alias, resolve its canonical item ID before constructing the return target.
    init?(item: FeedItem) {
        guard item.kind.isVideo, let video = item.video,
              item.kind != .clip || video.clipWindow != nil else { return nil }
        self.init(itemID: item.id, assetID: video.videoId, clipWindow: video.clipWindow)
    }

    var isValid: Bool {
        guard [itemID, assetID].allSatisfy({ !$0.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }) else {
            return false
        }
        guard let clipWindow else { return true }
        return clipWindow.start.isFinite && clipWindow.end.isFinite
            && clipWindow.start >= 0 && clipWindow.end > clipWindow.start
    }
}

/// A position in the reviewed source revision. The selection owner validates its
/// source span before supplying this locator. Return persistence only needs the locator.
nonisolated struct MediaReturnCue: Codable, Hashable, Sendable {
    let cueID: String
    let sourceRevision: String
    let timestamp: Double?

    func isValid(in target: MediaReturnTarget) -> Bool {
        guard [cueID, sourceRevision].allSatisfy({ !$0.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }) else {
            return false
        }
        guard let timestamp else { return true }
        guard timestamp.isFinite, timestamp >= 0 else { return false }
        return target.clipWindow.map { timestamp >= $0.start && timestamp < $0.end } ?? true
    }
}

nonisolated struct MediaReturnRequest: Codable, Hashable, Identifiable, Sendable {
    let id: UUID
    let context: MediaReturnContext
    let originScope: MediaReturnScope
    let target: MediaReturnTarget
    let cue: MediaReturnCue?
    let createdAt: Date
}

nonisolated enum MediaReturnStatus: String, Codable, Hashable, Sendable {
    case pending, acknowledged, cancelled
}

/// The host pairs its qualified visibility impression with playback evidence
/// for the same presentation. A first frame from a preload is insufficient.
nonisolated struct MediaReturnShowing: Hashable, Sendable {
    enum Playback: Hashable, Sendable {
        case notStarted, preloaded, failed, confirmedOnScreen
    }

    let context: MediaReturnContext
    let target: MediaReturnTarget
    let presentedAt: Date
    let qualifiedImpression: Bool
    let playback: Playback
}

/// The learner's local return requests are independent of clip bookmarks, review
/// sets and cloud snapshots. Each operation reads the latest state on the main
/// actor so multiple hosts cannot consume or overwrite each other's requests.
@MainActor
@Observable
final class MediaReturnStore {
    private struct Record: Codable {
        var request: MediaReturnRequest
        var retryIDs: Set<UUID> = []
        var status: MediaReturnStatus = .pending
        var libraryLabel: String?
    }

    private static let storageKey = "ff.mediaReturnRequests.v1"
    private let defaults: UserDefaults
    private var changeCount = 0

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
    }

    /// Keep one pending request per learner, language, workspace and canonical item.
    /// Preserve the action ID across retries. An explicit new action after undo or
    /// acknowledgment gets a new ID, even when it requests the same item again.
    /// A different clip or cue under the same key leaves the first request intact.
    /// `authorize` verifies current grants, age and content rights, and the cue revision
    /// when supplied. Class-to-personal saving requires an explicit `.personal` choice
    /// and permission for this exact item in both its origin and destination.
    func save(actionID: UUID, target: MediaReturnTarget, cue: MediaReturnCue? = nil,
              from current: MediaReturnContext, to destination: MediaReturnScope,
              now: Date = Date(), libraryLabel: String? = nil,
              authorize: (MediaReturnRequest) -> Bool) throws -> MediaReturnRequest? {
        guard [current.learnerID, current.targetLanguageCode].allSatisfy({
            !$0.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        }), current.scope.isValid, target.isValid, cue?.isValid(in: target) != false,
              destination == current.scope || destination == .personal else { return nil }

        let context = MediaReturnContext(learnerID: current.learnerID,
                                         targetLanguageCode: current.targetLanguageCode, scope: destination)
        let request = MediaReturnRequest(id: actionID, context: context, originScope: current.scope,
                                         target: target, cue: cue, createdAt: now)
        guard authorize(request) else { return nil }
        var records = try load()
        if let previous = records.first(where: {
            $0.request.context == context && ($0.request.id == actionID || $0.retryIDs.contains(actionID))
        }) {
            guard previous.status == .pending,
                  previous.request.originScope == current.scope, previous.request.target == target, previous.request.cue == cue,
                  authorize(previous.request) else { return nil }
            return previous.request
        }
        if let index = records.firstIndex(where: {
            $0.status == .pending && $0.request.context == context && $0.request.target.itemID == target.itemID
        }) {
            let pending = records[index].request
            guard pending.originScope == current.scope, pending.target == target, pending.cue == cue,
                  authorize(pending) else { return nil }
            records[index].retryIDs.insert(actionID)
            try persist(records)
            return pending
        }
        records.append(Record(request: request, libraryLabel: current.scope == .personal ? libraryLabel : nil))
        try persist(records)
        return request
    }

    /// Candidate selection is read-only. Offline, withdrawn or out-of-scope items
    /// remain pending while ineligible and can still be explicitly undone.
    func eligibleRequests(in current: MediaReturnContext,
                          authorize: (MediaReturnRequest) -> Bool) throws -> [MediaReturnRequest] {
        try pendingRequests(in: current).filter(authorize)
    }

    /// Private owner controls such as Undo can see still-pending requests after
    /// media eligibility is withdrawn. The feed consumes `eligibleRequests`.
    func pendingRequests(in current: MediaReturnContext) throws -> [MediaReturnRequest] {
        try pendingRecords(in: current).map(\.request)
    }

    /// Labels stay in local, private Library rows. The feed request carries only media identity and provenance.
    func pendingLibraryLabels(in current: MediaReturnContext) throws -> [(id: UUID, label: String?)] {
        try pendingRecords(in: current).map { ($0.request.id, $0.libraryLabel) }
    }

    func status(requestID: UUID, in current: MediaReturnContext) throws -> MediaReturnStatus? {
        try load().first { $0.request.id == requestID && $0.request.context == current }?.status
    }

    /// Keep the nominated request ID with the presentation, so a delayed callback
    /// cannot acknowledge a new request for the same item. Recheck policy at show time.
    @discardableResult
    func acknowledge(requestID: UUID, shown: MediaReturnShowing, in current: MediaReturnContext,
                     authorize: (MediaReturnRequest) -> Bool) throws -> Bool {
        guard shown.context == current, shown.qualifiedImpression,
              shown.playback == .confirmedOnScreen, shown.target.isValid else { return false }
        return try transition(requestID: requestID, in: current, to: .acknowledged) { request in
            shown.presentedAt > request.createdAt && request.target == shown.target && authorize(request)
        }
    }

    @discardableResult
    func undo(requestID: UUID, in current: MediaReturnContext) throws -> Bool {
        try transition(requestID: requestID, in: current, to: .cancelled) { _ in true }
    }

    /// Explicit Personal device resets remove all return states for that learner
    /// across languages, leaving other learners and classroom destinations intact.
    func removePersonalRequests(learnerID: String) throws {
        let records = try load()
        let retained = records.filter { $0.request.context.learnerID != learnerID || $0.request.context.scope != .personal }
        guard retained.count < records.count else { return }
        if retained.isEmpty {
            defaults.removeObject(forKey: Self.storageKey)
            changeCount &+= 1
        } else {
            try persist(retained)
        }
    }

    private func transition(requestID: UUID, in current: MediaReturnContext, to status: MediaReturnStatus,
                            when eligible: (MediaReturnRequest) -> Bool) throws -> Bool {
        var records = try load()
        guard let index = records.firstIndex(where: {
            $0.request.id == requestID && $0.request.context == current && $0.status == .pending
        }), eligible(records[index].request) else { return false }
        records[index].status = status
        records[index].libraryLabel = nil
        try persist(records)
        return true
    }

    private func load() throws -> [Record] {
        _ = changeCount // Invalidate observing Library and feed projections when state changes.
        guard let data = defaults.data(forKey: Self.storageKey) else { return [] }
        return try JSONDecoder().decode([Record].self, from: data)
    }

    private func pendingRecords(in current: MediaReturnContext) throws -> [Record] {
        try load().filter { $0.status == .pending && $0.request.context == current }
    }

    private func persist(_ records: [Record]) throws {
        defaults.set(try JSONEncoder().encode(records), forKey: Self.storageKey)
        changeCount &+= 1
    }
}
