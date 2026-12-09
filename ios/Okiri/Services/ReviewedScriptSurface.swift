import Foundation

/// Canonical media item identity. A Watch asset ID alone is not a reviewed item.
nonisolated enum ReviewedScriptRoute: Codable, Hashable, Sendable {
    case reader(itemID: String)
    case watch(itemID: String, assetID: String)

    var itemID: String {
        switch self {
        case .reader(let itemID), .watch(let itemID, _): return itemID
        }
    }

    func exactlyMatches(_ other: Self) -> Bool {
        switch (self, other) {
        case (.reader(let a), .reader(let b)):
            return a.utf8.elementsEqual(b.utf8)
        case (.watch(let a, let assetA), .watch(let b, let assetB)):
            return a.utf8.elementsEqual(b.utf8) && assetA.utf8.elementsEqual(assetB.utf8)
        default:
            return false
        }
    }
}

/// The item's current rights response supplies display information and cue
/// authority independently from the versioned analysis.
nonisolated struct ReviewedScriptSurface: Sendable {
    struct Cue: Sendable {
        let original: SourceTextCue
        let authority: ReviewedSourceAuthority?
        var analysis: ReviewedSourceAnalysis?
        var timestamp: Double? = nil
    }

    let id = UUID()
    let route: ReviewedScriptRoute
    let access: LibraryAccess
    var cues: [Cue]
    var captionTrack: ReviewedWatchDisplayTrack? = nil
    var reviewedMeanings: [ReviewedCaptureGloss] = []
    var locator: ReviewedScriptMediaLocator? = nil

    func selectionSource(activeTarget: String, activePack: String) -> ContextualCaptureSource? {
        guard access.scope == .personal,
              access.targetLanguageCode.utf8.elementsEqual(activeTarget.utf8),
              cues.allSatisfy({
                  $0.original.reference.itemId.utf8.elementsEqual(route.itemID.utf8) &&
                      $0.original.reference.targetLanguage.utf8.elementsEqual(activeTarget.utf8)
              }) else { return nil }
        if case .watch = route {
            guard let track = captionTrack, track.scope == .personal,
                  track.itemID.utf8.elementsEqual(route.itemID.utf8),
                  track.targetLanguageCode.utf8.elementsEqual(activeTarget.utf8),
                  track.segments.count == cues.count,
                  zip(track.segments, cues).allSatisfy({ segment, cue in
                      segment.id.utf8.elementsEqual(cue.original.reference.cueId.utf8) &&
                          segment.text.utf8.elementsEqual(cue.original.text.utf8) &&
                          segment.start == cue.timestamp && segment.language == .target(code: activeTarget)
                  }) else { return nil }
        }
        let tokenized = cues.map { cue in
            let analysis = currentAnalysis(for: cue, activePack: activePack)
            let ranges = analysis?.words.compactMap { word -> Range<Int>? in
                guard word.surface.contains(where: \.isLetter) else { return nil }
                return word.span(for: cue.original.reference).characterRange(in: cue.original)
            } ?? []
            return ContextualCaptureSource.Cue(
                id: cue.original.reference.cueId, revision: cue.original.reference.textRevision,
                text: cue.original.text, timestamp: cue.timestamp, tokenRanges: ranges,
                reviewedReference: analysis?.reference
            )
        }
        return ContextualCaptureSource(scope: .personal, targetLanguageCode: activeTarget,
                                       itemID: route.itemID, attributionID: nil, cues: tokenized,
                                       allowsCrossCueSelection: false, allowsDisplayOnlyCues: true, reviewedRoute: route)
    }

    func reading(for selection: ContextualCaptureSelection, activePack: String) -> String? {
        selectedWord(selection, activePack: activePack)?.reading
    }

    func allowsSave(_ selection: ContextualCaptureSelection, activePack: String) -> Bool {
        // A current reviewed sense can identify an exact saved word even when
        // its meaning text is unavailable. A phrase needs its own approval.
        return selectedWord(selection, activePack: activePack)?.senseId?.isEmpty == false ||
            meaning(for: selection, activePack: activePack) != nil
    }

    func meaning(for selection: ContextualCaptureSelection, activePack: String) -> ReviewedCaptureGloss? {
        guard let source = selectionSource(activeTarget: access.targetLanguageCode, activePack: activePack),
              source.validates(selection) else { return nil }
        if let word = selectedWord(selection, activePack: activePack) {
            guard let senseId = word.senseId else { return nil }
            return reviewedMeanings.first {
                $0.sense.senseID.utf8.elementsEqual(senseId.utf8) && $0.attests(selection)
            }
        }
        // Phrase meanings require an independently reviewed gloss for the
        // whole original range. Neighboring word meanings cannot imply one.
        return reviewedMeanings.first { $0.attests(selection) }
    }

    private func selectedWord(
        _ selection: ContextualCaptureSelection, activePack: String
    ) -> ReviewedSourceAnalysis.Word? {
        guard selectionSource(activeTarget: access.targetLanguageCode, activePack: activePack)?.validates(selection) == true,
              selection.spans.count == 1, let span = selection.spans.first,
              let cue = cues.first(where: { $0.original.reference.cueId.utf8.elementsEqual(span.cueID.utf8) }),
              let authority = cue.authority, let analysis = currentAnalysis(for: cue, activePack: activePack),
              let bounds = SourceTextSpan(characterRange: span.range, in: cue.original),
              let word = analysis.word(atUTF16: bounds.start, in: cue.original, active: authority),
              word.start == bounds.start, word.end == bounds.end else { return nil }
        return word
    }

    private func currentAnalysis(for cue: Cue, activePack: String) -> ReviewedSourceAnalysis? {
        guard let authority = cue.authority, let analysis = cue.analysis,
              authority.reference.packVersion.utf8.elementsEqual(activePack.utf8),
              authority.reference.sourceLanguage.utf8.elementsEqual(authority.reference.targetLanguage.utf8),
              analysis.matches(cue.original, active: authority) else { return nil }
        return analysis
    }
}

/// Optional locator from a first-party item projection. It carries no caption
/// text, rights claims, or analysis; all must be established at the surface.
nonisolated struct ReviewedScriptMediaLocator: Codable, Hashable, Sendable {
    struct CueLocator: Codable, Hashable, Sendable {
        let reference: ReviewedSourceAnalysis.Reference
        let analyzerId: String
    }

    var assetId: String?
    let cues: [CueLocator]

    private enum CodingKeys: String, CodingKey { case assetId, cues }

    init(assetId: String? = nil, cues: [CueLocator]) {
        self.assetId = assetId
        self.cues = cues
    }

    // The optional locator must never make the main item undecodable.
    init(from decoder: Decoder) throws {
        let values = try? decoder.container(keyedBy: CodingKeys.self)
        assetId = (try? values?.decodeIfPresent(String.self, forKey: .assetId)) ?? nil
        cues = (try? values?.decode([CueLocator].self, forKey: .cues)) ?? []
    }

    func readerSurface(itemID: String, original: String, access: LibraryAccess) -> ReviewedScriptSurface? {
        guard assetId == nil, cues.count == 1, let cue = cues.first,
              admits(cue, itemID: itemID, target: access.targetLanguageCode) else { return nil }
        return .init(route: .reader(itemID: itemID), access: access,
                     cues: [.init(original: .init(reference: cue.reference.cueReference, text: original),
                                  authority: .init(reference: cue.reference, analyzerId: cue.analyzerId),
                                  analysis: nil)], locator: self)
    }

    func watchSurface(itemID: String, asset: String, segments: [TranscriptSegment], origin: TranscriptOrigin,
                      access: LibraryAccess) -> ReviewedScriptSurface? {
        guard let assetId, assetId.utf8.elementsEqual(asset.utf8), origin.isNativeFrench,
              let edition = cues.first?.reference.sourceEdition, !edition.isEmpty,
              cues.allSatisfy({ admits($0, itemID: itemID, target: access.targetLanguageCode) &&
                  $0.reference.sourceEdition.utf8.elementsEqual(edition.utf8) }) else { return nil }
        let track = ReviewedWatchDisplayTrack(scope: access.scope, itemID: itemID, itemRevision: edition,
                                              targetLanguageCode: access.targetLanguageCode, segments: segments)
        guard case .segments = TranscriptCapture.approvedDisplayTranscript(
            track, itemID: itemID, targetLanguageCode: access.targetLanguageCode
        ) else { return nil }
        let matched = segments.map { segment -> ReviewedScriptSurface.Cue in
            let candidates = cues.filter { $0.reference.cueId.utf8.elementsEqual(segment.id.utf8) }
            let locator = candidates.count == 1 ? candidates.first : nil
            let reference = locator?.reference.cueReference ?? .init(
                targetLanguage: access.targetLanguageCode, itemId: itemID, cueId: segment.id,
                textRevision: edition, sourceLanguage: segment.language.code
            )
            return .init(original: .init(reference: reference, text: segment.text),
                         authority: locator.map { .init(reference: $0.reference, analyzerId: $0.analyzerId) },
                         analysis: nil, timestamp: segment.start)
        }
        guard matched.contains(where: { $0.authority != nil }) else { return nil }
        return .init(route: .watch(itemID: itemID, assetID: asset), access: access, cues: matched,
                     captionTrack: track, locator: self)
    }

    private func admits(_ cue: CueLocator, itemID: String, target: String) -> Bool {
        cue.reference.matches(cue.reference) && !cue.analyzerId.isEmpty &&
            cue.reference.itemId.utf8.elementsEqual(itemID.utf8) &&
            cue.reference.targetLanguage.utf8.elementsEqual(target.utf8) &&
            cue.reference.sourceLanguage.utf8.elementsEqual(target.utf8)
    }
}
