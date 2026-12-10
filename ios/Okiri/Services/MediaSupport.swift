//
//  MediaSupport.swift
//  Okiri
//
//  Pure helpers shared by the media surfaces (Listen, Watch): the learner-facing
//  failure vocabulary every media service resolves to (natural voice, video
//  feed, transcripts), the voice-source label the player shows, the per-turn
//  listening capture split (E8), the level-aware listening shelf, transcript
//  text cleanup, and a bounded-wait helper so no spinner runs unbounded (E26).
//  Foundation only — no views, no networking — so the Linux harness compiles
//  and tests it.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

// MARK: - Why a media service could not answer

/// The three reasons a media service (natural voice, video feed, transcript)
/// gives nothing back. Every network-backed call on the media surfaces resolves
/// to one of these; every surface renders its own copy for each. Nothing here
/// names a vendor or an internal tool.
nonisolated enum MediaServiceFailure: Error, Equatable, Sendable {
    /// The build has no key for the service: unavailable, not broken.
    case noKey
    /// No network path (or the request never reached the service).
    case offline
    /// The service answered with an error, timed out, or sent something unreadable.
    case serviceError

    /// Whether a retry can plausibly succeed (a missing key never resolves at runtime).
    var isRetryable: Bool { self != .noKey }

    /// The failure a thrown transport error stands for: connectivity errors are
    /// `.offline`, everything else (timeouts included) is the service's fault.
    static func classify(_ error: Error) -> MediaServiceFailure {
        if let urlError = error as? URLError {
            switch urlError.code {
            case .notConnectedToInternet, .networkConnectionLost, .cannotFindHost, .cannotConnectToHost,
                 .dnsLookupFailed, .internationalRoamingOff, .dataNotAllowed, .callIsActive:
                return .offline
            default:
                return .serviceError
            }
        }
        return .serviceError
    }

    /// The failure an HTTP status stands for (nil for a success status).
    static func classify(statusCode: Int) -> MediaServiceFailure? {
        (200..<300).contains(statusCode) ? nil : .serviceError
    }
}

// MARK: - Natural voice → built-in voice

/// Why the player is speaking with the device's built-in voice instead of a
/// natural one. Shown as a label so the fallback is never mistaken for the
/// natural voice (E26).
nonisolated enum SystemVoiceReason: Equatable, Sendable {
    case noKey
    case offline
    case serviceError
    /// The learner tapped "Skip the wait" while a clip was buffering.
    case skippedWait

    init(_ failure: MediaServiceFailure) {
        switch failure {
        case .noKey: self = .noKey
        case .offline: self = .offline
        case .serviceError: self = .serviceError
        }
    }

    /// The notice a guest sees for `.noKey`: natural voices need a session, the build is not missing them.
    static let signedOutNotice = "Sign in for natural voices — using the built-in voice."

    /// One-line notice under the player.
    var notice: String {
        switch self {
        case .noKey: return "Natural voices aren't included in this build — using the built-in voice."
        case .offline: return "You're offline — using the built-in voice."
        case .serviceError: return "The voice service didn't answer — using the built-in voice."
        case .skippedWait: return "Using the built-in voice for this dialogue."
        }
    }
}

/// Which voice the player is currently using.
nonisolated enum VoiceSource: Equatable, Sendable {
    case natural
    case system(SystemVoiceReason)

    var isNatural: Bool { self == .natural }

    /// Short label for a pill next to the transport.
    var label: String {
        switch self {
        case .natural: return "Natural voice"
        case .system: return "Built-in voice"
        }
    }

    var notice: String? {
        if case .system(let reason) = self { return reason.notice }
        return nil
    }
}

// MARK: - Video feed and transcript copy

/// Learner-facing copy for the Watch feed when live videos cannot load.
nonisolated enum VideoFeedCopy {
    static func title(_ failure: MediaServiceFailure) -> String {
        switch failure {
        case .noKey: return "Live videos aren't available in this build"
        case .offline: return "You're offline"
        case .serviceError: return "Couldn't load videos"
        }
    }

    static func message(_ failure: MediaServiceFailure) -> String {
        switch failure {
        case .noKey: return "The video service isn't included here, so trending and search are off."
        case .offline: return "Reconnect to load trending French videos."
        case .serviceError: return "The video service didn't answer. Try again in a moment."
        }
    }

    /// A guest (no session): trending and search go through a proxy that needs one. A quiet line, never a button
    /// on a video surface (store phase B).
    static let signedOutTitle = "Sign in to browse live videos"
    static let signedOutMessage = "Trending and search need a free Okiri account. Sign in under Settings in the account menu to turn them on."

    /// Copy for a search that cannot run at all.
    static func searchTitle(_ failure: MediaServiceFailure) -> String {
        switch failure {
        case .noKey: return "Search isn't available in this build"
        case .offline: return "You're offline"
        case .serviceError: return "Search didn't work"
        }
    }

    static func searchMessage(_ failure: MediaServiceFailure) -> String {
        switch failure {
        case .noKey: return "Searching needs the video service, which isn't included here."
        case .offline: return "Reconnect and try your search again."
        case .serviceError: return "The video service didn't answer. Try again in a moment."
        }
    }

    /// Section subtitle when a category shows suggested (curated) videos.
    static let curatedLabel = "Suggested lessons — live trending isn't available"
    /// Section subtitle when live trending is unavailable and there is nothing curated to show either.
    static let unavailableLabel = "Live trending isn't available"
    /// Section body when a category has nothing at all to show.
    static let emptyCategory = "Nothing to show here right now."
}

/// Learner-facing copy for the transcript panel.
nonisolated enum TranscriptCopy {
    static func title(_ failure: MediaServiceFailure) -> String {
        switch failure {
        case .noKey: return "Transcripts aren't available in this build"
        case .offline: return "You're offline"
        case .serviceError: return "Transcript didn't load"
        }
    }

    static func message(_ failure: MediaServiceFailure) -> String {
        switch failure {
        case .noKey: return "Interactive subtitles need the transcript service, which isn't included here. You can still watch the video."
        case .offline: return "Reconnect to load the transcript. The video still plays."
        case .serviceError: return "The transcript service didn't answer. Give it another try — the video still plays."
        }
    }

    static let noCaptionsTitle = "No transcript for this video"
    static let noCaptionsMessage = "This video has no captions we can use. Try another one — most French videos work."

    /// Footnote under the transcript header for anything but a fully French
    /// transcript, so English captions are never mistaken for French (EM-2).
    /// nil when every line is French.
    /// `signedOut`: a guest's translation request is never sent (no session), so the "no key" stop reads as a
    /// quiet sign-in line instead (store phase B; a video surface never gets a button or a sheet).
    static func coverageFootnote(_ coverage: TranscriptCoverage, signedOut: Bool = false) -> String? {
        switch coverage {
        case .french:
            return nil
        case .translating(let done, let total):
            return "Translating into French… \(done) of \(total) lines so far."
        case .english(let stop):
            return "English captions — " + stopReason(stop, signedOut: signedOut)
        case .partlyEnglish(let englishLines, let stop):
            let lines = englishLines == 1 ? "1 line is" : "\(englishLines) lines are"
            return "\(lines) still in English — " + stopReason(stop, signedOut: signedOut)
        }
    }

    /// The transcript notice a guest sees when no shared captions answered and the transcript service needs a session.
    static let signedOutTitle = "Sign in for interactive subtitles"
    static let signedOutMessage = "This video's subtitles need a free Okiri account. Sign in under Settings in the account menu to turn them on. You can still watch the video."

    private static func stopReason(_ stop: TranscriptTranslationStop, signedOut: Bool) -> String {
        switch stop {
        case .failed(.noKey) where signedOut: return "sign in under Settings to translate them into French."
        case .failed(.noKey): return "French translation isn't available in this build."
        case .failed(.offline): return "you're offline, so they couldn't be translated."
        case .failed(.serviceError): return "the translation service didn't answer."
        case .outOfTime: return "translation ran out of time."
        }
    }

    /// Persistent note saying where the French came from, shown for as long as
    /// the transcript is on screen. nil for the video's own French captions —
    /// only those are the words actually spoken (talkmedia-3-2).
    static func originFootnote(_ origin: TranscriptOrigin) -> String? {
        switch origin {
        case .nativeFrench:
            return nil
        case .providerTranslated:
            return "Auto-translated French subtitles — not the French spoken in this video."
        case .translatedFromEnglish:
            return "French translated from this video's English captions — not the French spoken in it."
        }
    }

    /// Header pill when every line can be looked up.
    static let tapHint = "Tap a word to save"
    /// Header pill while some lines are English: lookup is French-only.
    static let frenchOnlyTapHint = "Tap a word on French lines"
    /// Footnote action for a coverage that a retry could improve.
    static let retryTranslation = "Try again"
}

// MARK: - Contextual source selection

nonisolated enum ContextualCaptureScope: Codable, Hashable, Sendable {
    case personal
    case classroom(id: String)
    case synthetic

    fileprivate var isValid: Bool {
        if case .classroom(let id) = self { return !id.isEmpty }
        return true
    }

    fileprivate var allowsSourcePage: Bool {
        switch self {
        case .personal, .synthetic: return true
        case .classroom: return false
        }
    }
}

/// The original publisher's revision and logical grapheme range travel with each cue.
/// Ranges are half-open offsets into the unmodified source text.
nonisolated struct ContextualCaptureSpan: Codable, Hashable, Sendable {
    let cueID: String
    let revision: String
    let sourceText: String
    let range: Range<Int>
    let timestamp: Double?
    var reviewedReference: ReviewedSourceAnalysis.Reference? = nil

    var selectedText: String? {
        guard !cueID.isEmpty, !revision.isEmpty,
              timestamp.map({ $0.isFinite && $0 >= 0 }) ?? true,
              range.lowerBound >= 0, !range.isEmpty,
              let start = sourceText.index(sourceText.startIndex, offsetBy: range.lowerBound,
                                           limitedBy: sourceText.endIndex),
              let end = sourceText.index(start, offsetBy: range.count, limitedBy: sourceText.endIndex)
        else { return nil }
        return String(sourceText[start..<end])
    }
}

/// Selection provenance contains no learner-authored text. Personal save permission
/// remains the responsibility of the current policy at the point of capture.
nonisolated struct ContextualCaptureSelection: Codable, Hashable, Sendable {
    let scope: ContextualCaptureScope
    let targetLanguageCode: String
    let itemID: String
    let attributionID: String?
    let spans: [ContextualCaptureSpan]
    /// A trusted host can offer the current source page using this reference.
    /// The attribution ID survives even when the page is unavailable.
    var sourcePageRef: SourceRef? = nil
    var reviewedRoute: ReviewedScriptRoute? = nil

    var isValid: Bool {
        scope.isValid && !targetLanguageCode.isEmpty && !itemID.isEmpty
            && (sourcePageRef.map { scope.allowsSourcePage && !$0.id.isEmpty } ?? true)
            && !spans.isEmpty && Set(spans.map(\.cueID)).count == spans.count
            && spans.allSatisfy { $0.selectedText?.contains(where: { $0.isLetter }) == true }
    }

    var surfaceForm: String {
        spans.compactMap(\.selectedText).joined(separator: " ")
    }

    /// Wire identities and original text must survive normalization unchanged.
    func exactlyMatches(_ other: ContextualCaptureSelection) -> Bool {
        guard self == other,
              itemID.utf8.elementsEqual(other.itemID.utf8),
              targetLanguageCode.utf8.elementsEqual(other.targetLanguageCode.utf8)
        else { return false }
        if let reviewedRoute, let otherRoute = other.reviewedRoute, !reviewedRoute.exactlyMatches(otherRoute) { return false }
        if case let (.classroom(id), .classroom(otherID)) = (scope, other.scope),
           !id.utf8.elementsEqual(otherID.utf8) { return false }
        if let attributionID, let otherID = other.attributionID,
           !attributionID.utf8.elementsEqual(otherID.utf8) { return false }
        if let sourcePageRef, let otherRef = other.sourcePageRef,
           !sourcePageRef.id.utf8.elementsEqual(otherRef.id.utf8) { return false }
        return zip(spans, other.spans).allSatisfy { span, otherSpan in
            span.cueID.utf8.elementsEqual(otherSpan.cueID.utf8)
                && span.revision.utf8.elementsEqual(otherSpan.revision.utf8)
                && span.sourceText.utf8.elementsEqual(otherSpan.sourceText.utf8)
        }
    }

}

/// A source supplied by the host once the content and caption policy allow selection.
/// The ranges come from the source's segmentation, including for scripts without spaces.
nonisolated struct ContextualCaptureSource: Hashable, Sendable {
    struct Cue: Hashable, Sendable, Identifiable {
        let id: String
        let revision: String
        let text: String
        let timestamp: Double?
        let tokenRanges: [Range<Int>]
        var reviewedReference: ReviewedSourceAnalysis.Reference? = nil

        func span(_ range: Range<Int>) -> ContextualCaptureSpan {
            ContextualCaptureSpan(cueID: id, revision: revision, sourceText: text,
                                  range: range, timestamp: timestamp, reviewedReference: reviewedReference)
        }
    }

    struct ReviewedCue: Sendable {
        let source: SourceTextCue
        let timestamp: Double?
        let tokenSpans: [SourceTextSpan]
    }

    struct Token: Hashable, Sendable {
        let cueID: String
        let index: Int
    }

    let scope: ContextualCaptureScope
    let targetLanguageCode: String
    let itemID: String
    let attributionID: String?
    let sourcePageRef: SourceRef?
    let cues: [Cue]
    let allowsCrossCueSelection: Bool
    let reviewedRoute: ReviewedScriptRoute?

    init?(scope: ContextualCaptureScope, targetLanguageCode: String, itemID: String,
          attributionID: String?, cues: [Cue], allowsCrossCueSelection: Bool,
          sourcePageRef: SourceRef? = nil, allowsDisplayOnlyCues: Bool = false,
          reviewedRoute: ReviewedScriptRoute? = nil) {
        guard scope.isValid, !targetLanguageCode.isEmpty, !itemID.isEmpty,
              sourcePageRef?.id.isEmpty != true,
              !cues.isEmpty, cues.contains(where: { !$0.tokenRanges.isEmpty }),
              Set(cues.map(\.id)).count == cues.count else { return nil }
        for cue in cues {
            guard !cue.tokenRanges.isEmpty || allowsDisplayOnlyCues else { return nil }
            var end = 0
            for range in cue.tokenRanges {
                guard range.lowerBound >= end,
                      let text = cue.span(range).selectedText,
                      text.contains(where: { $0.isLetter }) else { return nil }
                end = range.upperBound
            }
        }
        self.scope = scope
        self.targetLanguageCode = targetLanguageCode
        self.itemID = itemID
        self.attributionID = attributionID
        self.sourcePageRef = scope.allowsSourcePage ? sourcePageRef : nil
        self.cues = cues
        self.allowsCrossCueSelection = allowsCrossCueSelection
        self.reviewedRoute = reviewedRoute
    }

    /// Accept token boundaries from the reviewed publisher track in their wire unit.
    /// Translation or a different revision never inherits the original segmentation.
    init?(scope: ContextualCaptureScope, targetLanguageCode: String, itemID: String,
          attributionID: String?, reviewedCues: [ReviewedCue], allowsCrossCueSelection: Bool,
          sourcePageRef: SourceRef? = nil) {
        var cues: [Cue] = []
        for reviewed in reviewedCues {
            let reference = reviewed.source.reference
            guard reference.targetLanguage.utf8.elementsEqual(targetLanguageCode.utf8),
                  reference.sourceLanguage.utf8.elementsEqual(targetLanguageCode.utf8),
                  reference.itemId.utf8.elementsEqual(itemID.utf8) else { return nil }
            let ranges = reviewed.tokenSpans.compactMap { $0.characterRange(in: reviewed.source) }
            guard ranges.count == reviewed.tokenSpans.count else { return nil }
            cues.append(Cue(id: reference.cueId, revision: reference.textRevision,
                            text: reviewed.source.text, timestamp: reviewed.timestamp, tokenRanges: ranges))
        }
        self.init(scope: scope, targetLanguageCode: targetLanguageCode, itemID: itemID,
                  attributionID: attributionID, cues: cues, allowsCrossCueSelection: allowsCrossCueSelection,
                  sourcePageRef: sourcePageRef)
    }

    func exactlyMatches(_ other: Self) -> Bool {
        if let reviewedRoute, let otherRoute = other.reviewedRoute, !reviewedRoute.exactlyMatches(otherRoute) { return false }
        return self == other && refreshStrings.elementsEqual(other.refreshStrings) { $0.utf8.elementsEqual($1.utf8) }
    }

    var revisionIdentity: [[UInt8]] { refreshStrings.map { Array($0.utf8) } }

    fileprivate var refreshStrings: [String] {
        var identifiers = [itemID, targetLanguageCode, attributionID, sourcePageRef?.id].compactMap { $0 }
        if case .classroom(let id) = scope { identifiers.append(id) }
        return identifiers + cues.flatMap { cue in
            var values = [cue.id, cue.revision, cue.text]
            if let reference = cue.reviewedReference {
                values += [reference.sourceLanguage, reference.variety, reference.packVersion, reference.sourceEdition]
            }
            return values
        }
    }

    /// Normalizes reverse drags into the original cue and text order.
    func select(from anchor: Token, through focus: Token) -> ContextualCaptureSelection? {
        guard let a = cues.firstIndex(where: { $0.id.utf8.elementsEqual(anchor.cueID.utf8) }),
              let b = cues.firstIndex(where: { $0.id.utf8.elementsEqual(focus.cueID.utf8) }),
              cues[a].tokenRanges.indices.contains(anchor.index),
              cues[b].tokenRanges.indices.contains(focus.index),
              a == b || allowsCrossCueSelection else { return nil }
        let forward = a < b || (a == b && anchor.index <= focus.index)
        let first = forward ? anchor : focus
        let last = forward ? focus : anchor
        var spans: [ContextualCaptureSpan] = []
        var tokenCount = 0
        for i in min(a, b)...max(a, b) {
            let cue = cues[i]
            guard !cue.tokenRanges.isEmpty else { return nil }
            let start = cue.id == first.cueID ? first.index : 0
            let end = cue.id == last.cueID ? last.index : cue.tokenRanges.count - 1
            tokenCount += end - start + 1
            guard tokenCount <= Tuning.maxCaptureWords else { return nil }
            let range = cue.tokenRanges[start].lowerBound..<cue.tokenRanges[end].upperBound
            spans.append(cue.span(range))
        }
        return ContextualCaptureSelection(scope: scope, targetLanguageCode: targetLanguageCode,
                                          itemID: itemID, attributionID: attributionID, spans: spans,
                                          sourcePageRef: sourcePageRef, reviewedRoute: reviewedRoute)
    }

    /// Replaying both endpoints enforces current scope, revision, ordering and
    /// segmentation. Source identifiers and text are compared byte for byte.
    func validates(_ selection: ContextualCaptureSelection) -> Bool {
        guard selection.isValid,
              let first = selection.spans.first, let last = selection.spans.last,
              let a = cues.first(where: { $0.id == first.cueID })?
                  .tokenRanges.firstIndex(where: { $0.lowerBound == first.range.lowerBound }),
              let b = cues.first(where: { $0.id == last.cueID })?
                  .tokenRanges.firstIndex(where: { $0.upperBound == last.range.upperBound })
        else { return false }
        let current = select(from: Token(cueID: first.cueID, index: a),
                             through: Token(cueID: last.cueID, index: b))
        return current?.exactlyMatches(selection) == true
    }
}

// MARK: - Capturing a word from a transcript

/// Binds an in-flight phrase to the source that was visible at its start.
nonisolated struct ContextualCaptureGesture {
    let source: ContextualCaptureSource
    let anchor: ContextualCaptureSource.Token

    func select(through focus: ContextualCaptureSource.Token, current: ContextualCaptureSource) -> ContextualCaptureSelection? {
        guard source.exactlyMatches(current) else { return nil }
        return current.select(from: anchor, through: focus)
    }
}

/// A current caption clearance from the host. Annotation rights and reviewed
/// segmentation are separate, so this track is display-only.
nonisolated struct ReviewedWatchDisplayTrack: Equatable, Sendable {
    let scope: ContextualCaptureScope
    let itemID: String
    let itemRevision: String
    let targetLanguageCode: String
    let segments: [TranscriptSegment]
}

/// Identifies the captions a Watch load is allowed to publish. Swift's string
/// equality alone would retain a loaded track after an opaque ID is replaced.
nonisolated struct WatchTranscriptLoadKey: Equatable {
    let attempt: Int
    let language: String
    let itemID: String?
    let reviewedSource: ContextualCaptureSource?
    let reviewedTranscript: [TranscriptSegment]?
    let reviewedDisplayTrack: ReviewedWatchDisplayTrack?
    var reviewedOnly = false

    static func == (lhs: Self, rhs: Self) -> Bool {
        guard lhs.attempt == rhs.attempt, lhs.language == rhs.language, lhs.itemID == rhs.itemID,
              lhs.reviewedSource == rhs.reviewedSource, lhs.reviewedTranscript == rhs.reviewedTranscript,
              lhs.reviewedDisplayTrack == rhs.reviewedDisplayTrack, lhs.reviewedOnly == rhs.reviewedOnly else { return false }
        return lhs.refreshStrings.elementsEqual(rhs.refreshStrings) { $0.utf8.elementsEqual($1.utf8) }
    }

    private var refreshStrings: [String] {
        var values = [language, itemID].compactMap { $0 }
        values += reviewedSource?.refreshStrings ?? []
        values += reviewedTranscript?.flatMap { [$0.id, $0.text, $0.language.code] } ?? []
        if let track = reviewedDisplayTrack {
            values += [track.itemID, track.itemRevision, track.targetLanguageCode]
            values += track.segments.flatMap { [$0.id, $0.text, $0.language.code] }
        }
        return values
    }
}

/// How a word tapped in a Watch transcript becomes a deck card.
///
/// Only the video's own French captions are French someone actually said, so
/// only they may be quoted on the card as the sentence the word was met in. A
/// machine-translated line — the platform's auto-translation, or the app's own
/// English → French pass — is French the app produced seconds earlier: filing
/// it as "seen in the wild", or (when the lookup fails) promoting it to the
/// card's own example sentence, would teach a generated sentence as real
/// French (talkmedia-7-1). Those captures keep the word and name its source in
/// a note instead of quoting the line.
nonisolated enum TranscriptCapture {
    /// The surface stamped on the capture (`OriginalContext.sourceTab`).
    static let sourceTab = "watch"

    /// Show the original reviewed captions even when annotation is unavailable.
    static func approvedDisplayTranscript(_ track: ReviewedWatchDisplayTrack, itemID: String?,
                                          targetLanguageCode: String) -> TranscriptResult {
        guard let itemID, track.scope == .personal,
              !itemID.isEmpty, !track.itemRevision.isEmpty,
              track.itemID.utf8.elementsEqual(itemID.utf8),
              track.targetLanguageCode.utf8.elementsEqual(targetLanguageCode.utf8),
              isDisplayable(track.segments, targetLanguageCode: targetLanguageCode)
        else { return .noCaptions }
        return .segments(track.segments, language: .target(code: targetLanguageCode), origin: .nativeFrench)
    }

    private static func isDisplayable(_ segments: [TranscriptSegment], targetLanguageCode: String) -> Bool {
        guard !targetLanguageCode.isEmpty, !segments.isEmpty,
              Set(segments.map(\.id)).count == segments.count else { return false }
        let language = TranscriptLanguage.target(code: targetLanguageCode)
        return segments.allSatisfy {
            !$0.id.isEmpty && !$0.text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
                && $0.language == language && $0.start.isFinite && $0.start >= 0
                && $0.duration > 0 && ($0.start + $0.duration).isFinite
        } && zip(segments, segments.dropFirst()).allSatisfy { $0.start <= $1.start }
    }

    /// A trusted host may supply a reviewed caption track with its canonical
    /// cue IDs. The Watch player still establishes current playback availability.
    static func approvedWatchTranscript(_ segments: [TranscriptSegment], source: ContextualCaptureSource?,
                                        itemID: String?, targetLanguageCode: String) -> TranscriptResult {
        guard let source, let itemID, source.scope == .personal,
              isDisplayable(segments, targetLanguageCode: targetLanguageCode),
              matchingSource(source, itemID: itemID, targetLanguageCode: targetLanguageCode,
                             segments: segments, origin: .nativeFrench) != nil else { return .noCaptions }
        return .segments(segments, language: .target(code: targetLanguageCode), origin: .nativeFrench)
    }

    /// Binds approved cue data to the actual text on the Watch surface. Provider
    /// translations and changed captions cannot inherit the original ranges.
    static func matchingSource(_ source: ContextualCaptureSource, itemID: String,
                               targetLanguageCode: String, segments: [TranscriptSegment],
                               origin: TranscriptOrigin) -> ContextualCaptureSource? {
        guard origin.isNativeFrench, source.itemID.utf8.elementsEqual(itemID.utf8),
              source.targetLanguageCode.utf8.elementsEqual(targetLanguageCode.utf8),
              source.cues.count == segments.count,
              zip(source.cues, segments).allSatisfy({ cue, segment in
                  cue.id.utf8.elementsEqual(segment.id.utf8) && cue.timestamp == segment.start
                      && segment.language == .target(code: targetLanguageCode)
                      && cue.text.utf8.elementsEqual(segment.text.utf8)
              }) else { return nil }
        return source
    }

    /// The words of a transcript line as the panel lays them out, one tap target each.
    static func tokens(of line: String) -> [String] {
        line.split(separator: " ").map(String.init)
    }

    /// The headword a tap on `tokens(of: line)[index]` looks up and saves: the
    /// reader's rule (read-5-1), so "l'école" in a video and "école" in an
    /// article are ONE card, an elided "qu'il" is never a card of its own, and
    /// a capital that only opens a sentence comes off (talkmedia-10-4). A line's
    /// first word, or a word after a sentence end, opens a sentence.
    static func headword(tokenAt index: Int, in line: String) -> String {
        let words = tokens(of: line)
        guard words.indices.contains(index) else { return "" }
        let opensSentence: Bool
        if index == 0 {
            opensSentence = true
        } else {
            let previous = words[index - 1].trimmingCharacters(in: CharacterSet(charactersIn: "\"'»”)"))
            opensSentence = previous.last.map { ".!?…".contains($0) } ?? false
        }
        return KeyVocabulary.headword(for: words[index], opensSentence: opensSentence)
    }

    /// Whether a transcript token can be looked up at all: it has a letter, the
    /// reader's rule (`ReaderView.isLookupable`). "2024" or "15" is text the
    /// panel shows, not a word: a tap on it paused the video and opened a sheet
    /// whose save button refused it as "Too long to save as a card", a reason
    /// that was false (talkmedia-11-6).
    static func isLookupable(_ headword: String) -> Bool {
        headword.contains { $0.isLetter }
    }

    /// Whether the transcript marks this headword as already in the deck.
    /// `savedKeys` holds `AppStore.captureKey` spellings: the deck's headwords
    /// (`AppStore.savedHeadwordKeys()`) and the words saved in this session, so a
    /// word saved in an earlier session is highlighted the first time it is met —
    /// a session-only set offered it as new. Only the word's own key: before a tap
    /// there is no meaning to tell the deck's "l'été" (summer) from "été" (been),
    /// so an article form is left to the word sheet (talkmedia-11-1, read-11-5).
    static func isHighlighted(_ headword: String, savedKeys: Set<String>) -> Bool {
        isLookupable(headword) && KeyVocabulary.isSaved(headword, in: savedKeys)
    }

    /// Whether the word sheet offers a tapped word as already saved. Since
    /// talkmedia-10-4 a tap on "L'eau" looks up and saves "eau", and the deck
    /// keeps Foundation's headwords with their article ("l'eau", "la vie", "le
    /// temps"), so the exact-key test offered "eau" as new and saved a second card
    /// beside "l'eau" — which then sat in one lesson where the second right meaning
    /// was graded wrong. The read-10-5 rule, applied to Watch: saved under the
    /// word's own key, or under an article form the deck holds WITH THE SAME
    /// MEANING once the gloss is known ("vie" is "la vie"; "été", "been", is not
    /// "l'été", "summer" — read-11-5). `savedMeanings` is
    /// `AppStore.savedHeadwordMeanings()` (talkmedia-11-1).
    static func isAlreadySaved(_ word: String, gloss: WordGloss?, savedMeanings: [String: String]) -> Bool {
        if let own = KeyVocabulary.deckKeys(for: word).first, savedMeanings[own] != nil { return true }
        guard let gloss else { return false }
        // The card would be saved under the gloss's own term, so ask about both.
        return [word, gloss.term].contains {
            KeyVocabulary.isSaved($0, meaning: gloss.translation, in: savedMeanings)
        }
    }

    /// The sentence the card may quote: the video's own French, nothing else.
    static func quotedContext(_ sentence: String, origin: TranscriptOrigin) -> String {
        origin.isNativeFrench ? sentence : ""
    }

    /// The note a card carries when its word was met in generated French. nil
    /// for the video's own captions — there is nothing to qualify.
    static func note(for origin: TranscriptOrigin) -> String? {
        switch origin {
        case .nativeFrench:
            return nil
        case .providerTranslated:
            return "Met in this video's auto-translated French subtitles, not in the French spoken in it."
        case .translatedFromEnglish:
            return "Met in a French line translated from this video's English captions."
        }
    }

    /// A card for a transcript word the lookup could explain.
    static func draft(gloss: WordGloss, context: String, origin: TranscriptOrigin) -> CaptureDraft {
        CaptureDraft(gloss: gloss, sourceType: .listening, sourceTab: sourceTab,
                     contextSentence: quotedContext(context, origin: origin),
                     note: note(for: origin) ?? "")
    }

    /// A card for a transcript word the lookup could not explain (offline, no
    /// key, service down): the word waits for a meaning, but its provenance is
    /// recorded now.
    static func draft(word: String, context: String, origin: TranscriptOrigin) -> CaptureDraft {
        CaptureDraft(untranslated: word, sourceType: .listening, sourceTab: sourceTab,
                     contextSentence: quotedContext(context, origin: origin),
                     note: note(for: origin) ?? "")
    }
}

// MARK: - Results

/// The language a transcript line is in. `.target(code)` lines are in the
/// language the fetch asked for: the learner's active target language (wave 5:
/// the fetch is keyed by `TargetLanguageConfig.code`, never French by
/// assumption). English lines come from the last stage of the waterfall
/// (English captions) and are translated afterwards, line by line; a line that
/// could not be translated stays `.english` so the panel can say so and word
/// lookup can skip it (E26).
nonisolated enum TranscriptLanguage: Hashable, Sendable {
    /// Lines in the target language with this ISO 639-1 code (lowercased primary subtag).
    case target(String)
    /// English caption lines still to be translated into the target language.
    case english

    /// The target language of a code or tag ("FR", "fr-CA" → `.target("fr")`).
    static func target(code: String) -> TranscriptLanguage {
        let primary = code.trimmingCharacters(in: .whitespaces).lowercased()
            .split(whereSeparator: { $0 == "-" || $0 == "_" }).first.map(String.init) ?? ""
        return .target(primary)
    }

    /// French lines: the first configured language, for French call sites and fixtures.
    static let french: TranscriptLanguage = .target("fr")

    /// ISO 639-1 code, compared with `TargetLanguageConfig.code` (FE-21).
    var code: String {
        switch self {
        case .target(let code): return code
        case .english: return "en"
        }
    }

    /// True for lines in the language the fetch asked for (the ones a word can be looked up on).
    var isTarget: Bool {
        if case .target = self { return true }
        return false
    }
}

/// The language a caption transport says it actually returned, checked against
/// the language that was asked for. Both transports fall back to another
/// language when the requested one is missing (the backend retries with the
/// first available language; the provider returns its first available track),
/// so a French request for a video with only English captions comes back with
/// English lines. Those must never be tagged the video's own French
/// (talkmedia-10-1): a line is accepted for a stage only when its reported
/// language is the one the stage asked for. An unreported language is
/// unverified, and is refused.
nonisolated enum CaptionLanguage {
    /// Whether a reported language code ("fr", "fr-CA", "en-US") is `requested`.
    static func matches(_ reported: String?, requested: String) -> Bool {
        guard let reported = primary(reported), let wanted = primary(requested) else { return false }
        return reported == wanted
    }

    /// The tag after the colon of the backend's `source` field ("supadata:fr" →
    /// "fr", "supadata_translate:fr-FR" → "fr-FR"); nil for "none" or a missing
    /// field. A marker such as "supadata:empty" comes back as itself and
    /// matches no language.
    static func fromBackendSource(_ source: String?) -> String? {
        guard let source, let colon = source.lastIndex(of: ":") else { return nil }
        let code = String(source[source.index(after: colon)...]).trimmingCharacters(in: .whitespaces)
        return primary(code) == nil ? nil : code
    }

    /// The primary subtag, lowercased: "fr-CA" → "fr", "EN_us" → "en".
    private static func primary(_ code: String?) -> String? {
        guard let code else { return nil }
        let head = code.trimmingCharacters(in: .whitespaces).lowercased()
            .split(whereSeparator: { $0 == "-" || $0 == "_" }).first.map(String.init) ?? ""
        return head.isEmpty ? nil : head
    }
}

/// What a transcript fetch resolved to. `.noCaptions` is a real answer (the
/// service worked, the video has nothing), distinct from a failure. Lines come
/// back tagged with their language: `.english` means the captions still need
/// translating (see `TranscriptTranslation`), which happens OUTSIDE the fetch
/// budget so a long English transcript never turns into a false failure.
nonisolated enum TranscriptResult: Equatable, Sendable {
    case segments([TranscriptSegment], language: TranscriptLanguage, origin: TranscriptOrigin)
    case noCaptions
    case unavailable(MediaServiceFailure)
}

/// Where the French on screen came from. Only `.nativeFrench` is the French the
/// video actually contains; the other two are a machine translation of speech
/// that was not French, and the panel says so for as long as they are on screen
/// (talkmedia-3-2). Provenance is a property of the fetch, not of the lines, so
/// it survives the English → French pass that retags every line `.french`.
nonisolated enum TranscriptOrigin: Equatable, Sendable {
    /// The video's own French captions.
    case nativeFrench
    /// French captions the video platform produced by machine-translating another language.
    case providerTranslated
    /// English captions this app translated into French.
    case translatedFromEnglish

    /// True only for the video's own French words.
    var isNativeFrench: Bool { self == .nativeFrench }
}

/// One time-coded transcript line.
nonisolated struct TranscriptSegment: Identifiable, Hashable, Sendable {
    let id: String
    let text: String
    let start: Double
    let duration: Double
    var language: TranscriptLanguage = .french

    /// Word lookup is offered on target-language lines only — tapping a word in
    /// an English caption must never save it to the deck as the target language
    /// (EM-2). Every transcript surface asks this instead of re-deriving the rule.
    var allowsWordLookup: Bool { language.isTarget }

    /// The same line with new text in the target language (the translation pass).
    func translated(_ text: String, into target: TranscriptLanguage) -> TranscriptSegment {
        TranscriptSegment(id: id, text: text, start: start, duration: duration, language: target)
    }

    /// The same line tagged with the language it is in.
    func tagged(_ language: TranscriptLanguage) -> TranscriptSegment {
        TranscriptSegment(id: id, text: text, start: start, duration: duration, language: language)
    }
}

/// Why an English → French translation pass stopped short of every line.
nonisolated enum TranscriptTranslationStop: Equatable, Sendable {
    /// The translation service could not be used (no key, offline, or it kept failing).
    case failed(MediaServiceFailure)
    /// The pass reached its time or batch budget.
    case outOfTime

    /// Whether trying again can plausibly translate more lines.
    var isRetryable: Bool {
        if case .failed(let f) = self { return f.isRetryable }
        return true
    }
}

/// How much of the transcript on screen is French. The panel renders a footnote
/// for every case but `.french`, so English captions are never passed off as a
/// French transcript (E26).
nonisolated enum TranscriptCoverage: Equatable, Sendable {
    /// Every line is French (native, provider-translated, or fully AI-translated).
    case french
    /// English captions are being translated; lines flip to French as batches land.
    case translating(done: Int, total: Int)
    /// Some lines are still English after the pass stopped.
    case partlyEnglish(englishLines: Int, stop: TranscriptTranslationStop)
    /// Nothing was translated: the transcript is English captions.
    case english(TranscriptTranslationStop)

    var isFrench: Bool { self == .french }

    var isTranslating: Bool {
        if case .translating = self { return true }
        return false
    }

    /// Whether a "try again" can plausibly translate more lines.
    var isRetryable: Bool {
        switch self {
        case .french, .translating: return false
        case .partlyEnglish(_, let stop), .english(let stop): return stop.isRetryable
        }
    }

    /// The coverage of `segments` at a moment: finished or not, and why it stopped.
    static func of(_ segments: [TranscriptSegment], finished: Bool, stop: TranscriptTranslationStop?) -> TranscriptCoverage {
        let english = segments.filter { $0.language == .english }.count
        if english == 0 { return .french }
        if !finished { return .translating(done: segments.count - english, total: segments.count) }
        let reason = stop ?? .outOfTime
        return english == segments.count ? .english(reason) : .partlyEnglish(englishLines: english, stop: reason)
    }
}

/// One snapshot of a translation pass: the lines as they stand and how far
/// along the pass is. The last snapshot of a pass is its final answer.
nonisolated struct TranscriptTranslationProgress: Equatable, Sendable {
    let segments: [TranscriptSegment]
    let coverage: TranscriptCoverage
}

// MARK: - English → French translation pass (EM-1 / EM-2)

/// Translates English caption lines into French in numbered batches through an
/// injected translator, streaming a snapshot after every batch so the panel can
/// show lines as they arrive. Pure orchestration: the caller supplies the
/// network call. The pass is bounded by a batch cap and a time budget, stops on
/// a failure that cannot resolve (no key, offline) or after repeated service
/// failures, and ALWAYS leaves untranslated lines in place tagged `.english` —
/// it never turns fetched captions into a failure.
nonisolated enum TranscriptTranslation {
    /// One numbered batch in → the service's numbered reply, or why it gave none.
    typealias Translator = @Sendable (String) async -> Result<String, MediaServiceFailure>

    /// Index ranges of the lines still in English, in order, `size` at a time.
    static func batches(of segments: [TranscriptSegment], size: Int) -> [[Int]] {
        let pending = segments.indices.filter { segments[$0].language == .english }
        let step = max(1, size)
        return stride(from: 0, to: pending.count, by: step).map { Array(pending[$0..<min($0 + step, pending.count)]) }
    }

    /// The prompt body for a batch: "[index] text" per line, indexes into `segments`.
    static func numbered(_ segments: [TranscriptSegment], indices: [Int]) -> String {
        indices.map { "[\($0)] \(segments[$0].text)" }.joined(separator: "\n")
    }

    /// Applies a numbered reply to the batch's lines only, tagging them `target`.
    /// Returns how many lines were translated; a reply in the wrong shape translates nothing.
    static func apply(reply: String, to segments: inout [TranscriptSegment], indices: [Int], target: TranscriptLanguage) -> Int {
        let allowed = Set(indices)
        var count = 0
        for line in reply.split(separator: "\n") {
            guard let match = TranscriptText.parseNumberedLine(String(line)),
                  allowed.contains(match.index), match.index >= 0, match.index < segments.count,
                  segments[match.index].language == .english
            else { continue }
            segments[match.index] = segments[match.index].translated(match.text, into: target)
            count += 1
        }
        return count
    }

    /// Runs the pass as a stream. Snapshots arrive after every batch; the stream
    /// finishes with the final snapshot. Cancelling the consumer stops the pass.
    static func stream(
        _ segments: [TranscriptSegment],
        target: TranscriptLanguage,
        batchSize: Int,
        maxBatches: Int,
        budget: TimeInterval,
        maxConsecutiveFailures: Int,
        translator: @escaping Translator,
        now: @escaping @Sendable () -> Date = { Date() }
    ) -> AsyncStream<TranscriptTranslationProgress> {
        AsyncStream { continuation in
            let task = Task {
                let final = await run(
                    segments, target: target, batchSize: batchSize, maxBatches: maxBatches, budget: budget,
                    maxConsecutiveFailures: maxConsecutiveFailures, translator: translator, now: now
                ) { continuation.yield($0) }
                continuation.yield(final)
                continuation.finish()
            }
            continuation.onTermination = { _ in task.cancel() }
        }
    }

    /// The pass as a plain async function: `progress` is called after every
    /// batch that changed something; the return value is the final snapshot.
    /// `now` is the clock the budget is measured with (injectable for tests).
    static func run(
        _ segments: [TranscriptSegment],
        target: TranscriptLanguage,
        batchSize: Int,
        maxBatches: Int,
        budget: TimeInterval,
        maxConsecutiveFailures: Int,
        translator: Translator,
        now: @Sendable () -> Date = { Date() },
        progress: @Sendable (TranscriptTranslationProgress) -> Void = { _ in }
    ) async -> TranscriptTranslationProgress {
        var lines = segments
        let started = now()
        var consecutiveFailures = 0
        var lastFailure: MediaServiceFailure? = nil
        var stop: TranscriptTranslationStop? = nil
        let all = self.batches(of: lines, size: batchSize)
        let batches = Array(all.prefix(max(0, maxBatches)))
        let capped = batches.count < all.count
        let failureCap = max(1, maxConsecutiveFailures)

        for indices in batches {
            if Task.isCancelled || now().timeIntervalSince(started) >= budget { stop = .outOfTime; break }
            switch await translator(numbered(lines, indices: indices)) {
            case .success(let reply):
                let translated = apply(reply: reply, to: &lines, indices: indices, target: target)
                if translated > 0 {
                    consecutiveFailures = 0
                    progress(TranscriptTranslationProgress(segments: lines, coverage: .of(lines, finished: false, stop: nil)))
                } else {
                    // An answer in the wrong shape is a service failure, not silence.
                    consecutiveFailures += 1
                    lastFailure = .serviceError
                    if consecutiveFailures >= failureCap { stop = .failed(.serviceError) }
                }
            case .failure(let failure):
                consecutiveFailures += 1
                lastFailure = failure
                // A missing key never resolves and offline will not within the pass;
                // a service error gets a second chance before the pass gives up.
                if !failure.isRetryable || failure == .offline || consecutiveFailures >= failureCap {
                    stop = .failed(failure)
                }
            }
            if stop != nil { break }
        }
        if stop == nil {
            // Every batch was attempted: lines still English are down to the cap
            // or to a batch the service failed on.
            if capped { stop = .outOfTime } else if let lastFailure { stop = .failed(lastFailure) }
        }
        return TranscriptTranslationProgress(segments: lines, coverage: .of(lines, finished: true, stop: stop))
    }
}

/// What a trending-feed request resolved to: live videos, or the curated list
/// with the reason live results are missing (so the section can say so).
nonisolated enum VideoFeedResult: Equatable, Sendable {
    case live([YTVideo])
    case curated([YTVideo], reason: MediaServiceFailure)

    var videos: [YTVideo] {
        switch self {
        case .live(let v): return v
        case .curated(let v, _): return v
        }
    }

    var failure: MediaServiceFailure? {
        if case .curated(_, let reason) = self { return reason }
        return nil
    }
}

/// The whole trending feed, one request per category in parallel, so the wait is
/// bounded by ONE `Tuning.videoFeedTimeout` rather than one per category (EM-7).
nonisolated enum TrendingFeed {
    /// Every category's feed in `categories` order, and the reason live results
    /// are missing (a missing key wins, since it explains every section).
    struct Loaded: Equatable, Sendable {
        var feeds: [VideoFeedResult]
        var failure: MediaServiceFailure?
    }

    /// nil when the load was cancelled. Opening a video before the feed arrived
    /// covers Watch, which cancels its load: every request then failed with
    /// `URLError.cancelled`, classified as the service not answering, and the
    /// feed stored the curated shelf under "Couldn't load videos — the video
    /// service didn't answer" — a failure the app caused — and never reloaded,
    /// because its sections were no longer empty (talkmedia-11-9). A cancelled
    /// load publishes nothing, so the next appearance loads again.
    static func load(categories: [YTCategory],
                     fetch: @escaping @Sendable (String) async -> VideoFeedResult) async -> Loaded? {
        let byId: [String: VideoFeedResult] = await withTaskGroup(of: (String, VideoFeedResult).self) { group in
            for category in categories {
                let id = category.id
                group.addTask { (id, await fetch(id)) }
            }
            var byId: [String: VideoFeedResult] = [:]
            for await (id, feed) in group { byId[id] = feed }
            return byId
        }
        guard !Task.isCancelled else { return nil }
        var loaded = Loaded(feeds: [], failure: nil)
        for category in categories {
            let feed = byId[category.id] ?? .curated(WatchCatalog.curated(for: category.id), reason: .serviceError)
            if let f = feed.failure, loaded.failure == nil || f == .noKey { loaded.failure = f }
            loaded.feeds.append(feed)
        }
        return loaded
    }
}

/// What a search resolved to. There is no curated substitute for a search: an
/// empty list means the service answered with nothing.
nonisolated enum VideoSearchResult: Equatable, Sendable {
    case results([YTVideo])
    case unavailable(MediaServiceFailure)
}

/// What a natural-voice fetch resolved to.
nonisolated enum NaturalVoiceFetch: Equatable, Sendable {
    case audio(Data)
    case unavailable(MediaServiceFailure)
}

// MARK: - Bounded wait

/// Runs an async operation with a deadline: the operation's value, or nil when
/// the deadline passed first (the operation is cancelled). Every media spinner
/// waits through this so none runs unbounded (E26).
///
/// The answer is returned the moment the race is decided, WITHOUT waiting for
/// the loser. A task group cannot do that — it awaits every child before it
/// returns — so an operation that ignores cancellation (the natural-voice fetch
/// awaits an unstructured download task) held the spinner for the whole
/// request, however short the deadline (talkmedia-11-7). The loser is cancelled
/// and left to finish on its own; its result is dropped. Cancelling the caller
/// ends the wait at once, with nil.
nonisolated enum Deadline {
    static func run<T: Sendable>(seconds: TimeInterval, operation: @escaping @Sendable () async -> T) async -> T? {
        let clamped = max(Tuning.deadlineMinimumSeconds, seconds)
        let race = DeadlineRace<T>()
        return await withTaskCancellationHandler {
            await withCheckedContinuation { (continuation: CheckedContinuation<T?, Never>) in
                race.install(continuation)
                // Detached, so neither racer waits for the caller's actor: a busy
                // main actor must not hold back the deadline it is bounded by.
                let priority = Task.currentPriority
                race.track(Task.detached(priority: priority) { race.finish(await operation()) })
                race.track(Task.detached(priority: priority) {
                    try? await Task.sleep(nanoseconds: UInt64(clamped * 1_000_000_000))
                    race.finish(nil)
                })
            }
        } onCancel: {
            race.finish(nil)
        }
    }
}

/// The one-shot rendezvous behind `Deadline.run`: the first `finish` resumes the
/// waiting caller and cancels every tracked task; later calls do nothing. A
/// finish that arrives before the caller is waiting (an already-cancelled
/// caller) is held and handed over on `install`.
private nonisolated final class DeadlineRace<T: Sendable>: @unchecked Sendable {
    private let lock = NSLock()
    private var continuation: CheckedContinuation<T?, Never>?
    private var tasks: [Task<Void, Never>] = []
    private var isDone = false
    private var early: T?? = nil

    func install(_ continuation: CheckedContinuation<T?, Never>) {
        lock.lock()
        if let value = early {
            early = nil
            lock.unlock()
            continuation.resume(returning: value)
            return
        }
        self.continuation = continuation
        lock.unlock()
    }

    func track(_ task: Task<Void, Never>) {
        lock.lock()
        if isDone {
            lock.unlock()
            task.cancel()
            return
        }
        tasks.append(task)
        lock.unlock()
    }

    func finish(_ value: T?) {
        lock.lock()
        guard !isDone else { lock.unlock(); return }
        isDone = true
        let waiting = continuation
        continuation = nil
        if waiting == nil { early = .some(value) }
        let losers = tasks
        tasks = []
        lock.unlock()
        for task in losers { task.cancel() }
        waiting?.resume(returning: value)
    }
}

// MARK: - Listening capture (E8)

/// One dialogue line the learner is about to save: the turn's own French and
/// its own English, never a joined passage.
nonisolated struct ListeningCaptureSpec: Hashable, Identifiable {
    let turnIndex: Int
    let speaker: String
    let french: String
    let english: String
    var id: Int { turnIndex }

    /// True when the deck can hold the line — the same rule every other capture
    /// surface applies (`CaptureBuilder.isAcceptableHeadword`): a whole utterance
    /// of at most `Tuning.maxCardWords` words. A dialogue turn IS a card, even a
    /// long one or one made of two short sentences; what a long line must never
    /// become is a question the learner has to type out, and the scheduler enforces
    /// that separately (`LessonScheduler.isProducible`). Requiring a line to be
    /// typeable before it could be saved refused half the shipped dialogue
    /// (talkmedia-6-1 / talkmedia-5-1).
    var isCardSized: Bool { CaptureBuilder.isAcceptableHeadword(french) }
}

nonisolated enum ListeningCapture {
    /// The lines a hold-to-capture gesture selected, one per turn, in dialogue
    /// order. The range is normalised (either end may come first) and clamped to
    /// the dialogue; turns with no French are skipped, and a line repeated inside
    /// the selection appears once.
    static func specs(for item: ListeningItem, from start: Int, to end: Int) -> [ListeningCaptureSpec] {
        guard !item.turns.isEmpty else { return [] }
        let lo = max(0, min(start, end))
        let hi = min(item.turns.count - 1, max(start, end))
        guard lo <= hi else { return [] }
        var seen: Set<String> = []
        var result: [ListeningCaptureSpec] = []
        for index in lo...hi {
            let turn = item.turns[index]
            let french = turn.french.trimmingCharacters(in: .whitespacesAndNewlines)
            guard !french.isEmpty else { continue }
            let key = french.lowercased()
            guard seen.insert(key).inserted else { continue }
            result.append(ListeningCaptureSpec(
                turnIndex: index,
                speaker: turn.speaker,
                french: french,
                english: turn.english.trimmingCharacters(in: .whitespacesAndNewlines)
            ))
        }
        return result
    }

    /// The explanation stored on a captured line, naming the dialogue it came from.
    static func explanation(for item: ListeningItem) -> String {
        "Line from “\(item.title)” (\(item.titleEnglish))."
    }
}

// MARK: - Level-aware listening shelf

/// How a dialogue's band sits against the learner's level.
nonisolated enum ListeningFit: String, CaseIterable {
    case atLevel = "Your level"
    case easy = "Easy"
    case stretch = "Stretch"
}

nonisolated enum ListeningShelf {
    /// The band a learner at `level` is best served by.
    static func recommendedDifficulty(for level: CEFRLevel) -> ListeningDifficulty {
        ListeningDifficulty.allCases.first { $0.cefrLevels.contains(level) } ?? .beginner
    }

    static func fit(_ difficulty: ListeningDifficulty, learnerLevel: CEFRLevel) -> ListeningFit {
        let recommended = recommendedDifficulty(for: learnerLevel)
        if difficulty == recommended { return .atLevel }
        let bands = ListeningDifficulty.allCases
        let mine = bands.firstIndex(of: recommended) ?? 0
        let theirs = bands.firstIndex(of: difficulty) ?? 0
        return theirs < mine ? .easy : .stretch
    }

    /// Dialogues ordered for the learner: their band first, then easier ones to
    /// consolidate, then stretch material. Order within a group is preserved.
    static func ordered(_ items: [ListeningItem], learnerLevel: CEFRLevel) -> [ListeningItem] {
        let rank: [ListeningFit: Int] = [.atLevel: 0, .easy: 1, .stretch: 2]
        return items.enumerated().sorted { a, b in
            let ra = rank[fit(a.element.difficulty, learnerLevel: learnerLevel)] ?? 0
            let rb = rank[fit(b.element.difficulty, learnerLevel: learnerLevel)] ?? 0
            if ra != rb { return ra < rb }
            return a.offset < b.offset
        }.map(\.element)
    }
}

// MARK: - Transcript text helpers

nonisolated enum TranscriptText {
    /// Strips tags and the common HTML entities caption feeds carry.
    static func cleanHTML(_ raw: String) -> String {
        var text = raw.replacingOccurrences(of: "<[^>]*>", with: "", options: .regularExpression)
        let entities: [(String, String)] = [
            ("&amp;", "&"), ("&lt;", "<"), ("&gt;", ">"), ("&quot;", "\""),
            ("&#39;", "'"), ("&#x27;", "'"), ("&#x2F;", "/"), ("&apos;", "'"), ("&nbsp;", " "),
        ]
        for (entity, replacement) in entities {
            text = text.replacingOccurrences(of: entity, with: replacement)
        }
        text = text.replacingOccurrences(of: "\n", with: " ")
        return text.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    /// Parses "[12] Some text" → (12, "Some text"); nil for anything else.
    static func parseNumberedLine(_ line: String) -> (index: Int, text: String)? {
        guard let open = line.firstIndex(of: "["), let close = line.firstIndex(of: "]"), open < close else { return nil }
        let numStr = line[line.index(after: open)..<close]
        guard let idx = Int(numStr) else { return nil }
        let text = line[line.index(after: close)...].trimmingCharacters(in: .whitespaces)
        guard !text.isEmpty else { return nil }
        return (idx, text)
    }

    /// The transcript line playing at `time`: the last segment that has started.
    static func activeIndex(in segments: [TranscriptSegment], at time: Double) -> Int {
        var newIndex = -1
        for i in stride(from: segments.count - 1, through: 0, by: -1) where time >= segments[i].start {
            newIndex = i
            break
        }
        return newIndex
    }
}

// MARK: - Authorized direct playback

/// Supplied by a trusted media resolver. A provider video ID and catalogue
/// artwork say nothing about direct stream, offline, or caption clearance.
nonisolated struct NativePlaybackClearance: Hashable, Sendable {
    let target: MediaReturnTarget
    let revision: String
    let targetLanguage: String
    let assetURL: URL
    let allowsOfflinePlayback: Bool

    func playbackURL(config: RemoteConfig, currentTarget: String, stillAuthorized: Bool) -> URL? {
        guard !config.storeMode, stillAuthorized, target.isValid, !revision.isEmpty,
              !targetLanguage.isEmpty, targetLanguage == currentTarget else { return nil }
        if assetURL.isFileURL { return allowsOfflinePlayback ? assetURL : nil }
        guard assetURL.scheme?.lowercased() == "https", assetURL.host?.isEmpty == false,
              assetURL.user == nil, assetURL.password == nil else { return nil }
        return assetURL
    }
}
