import Foundation

nonisolated enum LibraryMediaReturnSource {
    case bookmark(id: String, access: LibraryAccess)
    case card(LibraryCardReference)
}

nonisolated struct LibraryPendingMediaReturn: Identifiable {
    let id: UUID
    let title: String
}

extension AppStore {
    /// A request is private to the active personal Library account or guest record.
    var libraryMediaReturnContext: MediaReturnContext? {
        let access = personalLibraryAccess
        if let owner = access.ownerID {
            return MediaReturnContext(learnerID: "account:\(owner)",
                                      targetLanguageCode: access.targetLanguageCode, scope: .personal)
        }
        return access.guestRecordID.map {
            MediaReturnContext(learnerID: "guest:\($0)", targetLanguageCode: access.targetLanguageCode, scope: .personal)
        }
    }

    func canRequestLibraryMediaReturn(_ source: LibraryMediaReturnSource) -> Bool {
        guard let context = libraryMediaReturnContext, let libraryMediaReturns,
              let candidate = libraryMediaReturnCandidate(source),
              let pending = try? libraryMediaReturns.pendingRequests(in: context) else { return false }
        return !pending.contains { $0.target.itemID == candidate.target.itemID }
    }

    @discardableResult
    func requestLibraryMediaReturn(_ source: LibraryMediaReturnSource, actionID: UUID = UUID(),
                                   now: Date = Date()) throws -> MediaReturnRequest? {
        guard let context = libraryMediaReturnContext, let libraryMediaReturns,
              let candidate = libraryMediaReturnCandidate(source) else { return nil }
        return try libraryMediaReturns.save(actionID: actionID, target: candidate.target, cue: candidate.cue,
                                            from: context, to: .personal, now: now, libraryLabel: candidate.label,
                                            authorize: authorizesLibraryMediaReturn)
    }

    /// The feed adapter reads only requests that still have positive source, age
    /// and playback rights for the current personal context.
    func eligibleLibraryMediaReturns() throws -> [MediaReturnRequest] {
        guard let context = libraryMediaReturnContext, let libraryMediaReturns else { return [] }
        return try libraryMediaReturns.eligibleRequests(in: context, authorize: authorizesLibraryMediaReturn)
    }

    /// The active feed reports a qualified presentation from its captured context.
    /// Only successful persistence lets the feed retire the staged request.
    func acknowledgeLibraryMediaReturn(requestID: UUID, shown: MediaReturnShowing) -> Bool {
        guard let current = libraryMediaReturnContext, let libraryMediaReturns else { return false }
        return (try? libraryMediaReturns.acknowledge(requestID: requestID, shown: shown, in: current,
                                                     authorize: authorizesLibraryMediaReturn)) ?? false
    }

    private func authorizesLibraryMediaReturn(_ request: MediaReturnRequest) -> Bool {
        request.context == libraryMediaReturnContext && request.originScope == .personal
            && approvedLibraryMediaTarget(itemID: request.target.itemID, cue: request.cue) == request.target
    }

    /// Even a withdrawn or unbookmarked item remains visible to its owner for Undo.
    func pendingLibraryMediaReturns(access: LibraryAccess) throws -> [LibraryPendingMediaReturn] {
        guard access == personalLibraryAccess, let context = libraryMediaReturnContext,
              let libraryMediaReturns else { return [] }
        return try libraryMediaReturns.pendingLibraryLabels(in: context).map { request in
            LibraryPendingMediaReturn(id: request.id, title: request.label ?? "Video return request")
        }
    }

    @discardableResult
    func undoLibraryMediaReturn(requestID: UUID, access: LibraryAccess) throws -> Bool {
        guard access == personalLibraryAccess, let context = libraryMediaReturnContext,
              let libraryMediaReturns else { return false }
        return try libraryMediaReturns.undo(requestID: requestID, in: context)
    }

    private func libraryMediaReturnCandidate(_ source: LibraryMediaReturnSource)
        -> (target: MediaReturnTarget, cue: MediaReturnCue?, label: String?)? {
        switch source {
        case .bookmark(let id, let access):
            guard access == personalLibraryAccess,
                  let bookmark = savedFeedItems.first(where: { $0.id == id }),
                  let target = MediaReturnTarget(bookmark: bookmark),
                  approvedLibraryMediaTarget(itemID: id, cue: nil) == target else { return nil }
            return (target, nil, bookmark.title.isEmpty ? nil : bookmark.title)
        case .card(let reference):
            guard let card = openLibraryCard(reference, access: personalLibraryAccess), let selection = card.contextualSelection,
                  selection.isValid, selection.scope == .personal,
                  selection.targetLanguageCode == activeLanguageCode, let span = selection.spans.first else { return nil }
            let cue = MediaReturnCue(cueID: span.cueID, sourceRevision: span.revision, timestamp: span.timestamp)
            guard let target = approvedLibraryMediaTarget(itemID: selection.itemID, cue: cue) else { return nil }
            return (target, cue, card.frenchWord)
        }
    }

    private func approvedLibraryMediaTarget(itemID: String, cue: MediaReturnCue?) -> MediaReturnTarget? {
        guard loadError == nil, let target = libraryMediaReturnPolicy?(itemID, cue, personalLibraryAccess),
              target.itemID == itemID, target.isValid, cue?.isValid(in: target) != false,
              !feedTaste.isUnplayable(videoId: target.assetID) else { return nil }
        return target
    }
}

private extension MediaReturnTarget {
    init?(bookmark: SavedFeedItem) {
        guard bookmark.kind.isVideo, let assetID = bookmark.videoId, PlaybackAvailability.isVideoId(assetID) else { return nil }
        switch bookmark.kind {
        case .short:
            self.init(itemID: bookmark.id, assetID: assetID)
        case .clip:
            guard let start = bookmark.clipStart, let end = bookmark.clipEnd,
                  start.isFinite, end.isFinite, start >= 0, end > start else { return nil }
            self.init(itemID: bookmark.id, assetID: assetID, clipWindow: ClipWindow(start: start, end: end))
        default:
            return nil
        }
    }
}
