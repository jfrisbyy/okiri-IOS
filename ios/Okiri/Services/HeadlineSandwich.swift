//
//  HeadlineSandwich.swift
//  Okiri
//
//  The headline sandwich on news, story and discover cards (owner, 8 December 2026,
//  "Native-language help: decided"): the headline in the learner's native language,
//  a short A1 target-language line under it, and "Read it in <language>". It flips as
//  the learner progresses:
//   1. `nativeFirst`  — native headline big, the short target line under it;
//   2. `targetFirst`  — the target headline big; the native headline only while the
//                       learner long-presses it;
//   3. `targetOnly`   — the target headline alone.
//  The stage comes from the learner's level (`Tuning.feedHeadlineTargetFirstLevel`,
//  `Tuning.feedHeadlineTargetOnlyLevel`).
//
//  Data (v2 contract, optional item fields): `nativeHeadline` (the headline in the
//  learner's native language) and `targetLine` (one short A1 line in the target
//  language), both written by the news pipeline. The item's `title` is the target
//  headline at the item's level. When a field is missing the sandwich degrades: no
//  native headline means the target headline leads at every stage (nothing is ever
//  translated or invented on the device); no target line means the target headline
//  sits under the native one.
//
//  Pure and view-free. The only copy here is English UI ("Read it in …"); the
//  language name comes from the language config, never hard-coded.
//

import Foundation

/// Where the learner is on the native → target flip.
nonisolated enum HeadlineStage: String, Codable, Hashable, Sendable, CaseIterable {
    case nativeFirst
    case targetFirst
    case targetOnly

    /// The stage for a learner at `level`.
    static func stage(level: CEFRLevel,
                      targetFirstFrom: CEFRLevel = Tuning.feedHeadlineTargetFirstLevel,
                      targetOnlyFrom: CEFRLevel = Tuning.feedHeadlineTargetOnlyLevel) -> HeadlineStage {
        if level.order >= targetOnlyFrom.order { return .targetOnly }
        if level.order >= targetFirstFrom.order { return .targetFirst }
        return .nativeFirst
    }
}

/// What a news, story or discover card prints as its headline block.
nonisolated struct HeadlineSandwich: Hashable, Sendable {
    /// The stage this block was built for (after degrading for missing data).
    let stage: HeadlineStage
    /// The big line.
    let primary: String
    /// True when `primary` is target-language text (tappable language, serif accent off).
    let primaryIsTarget: Bool
    /// The line under it: the short target line in `nativeFirst`; nil otherwise.
    let secondary: String?
    /// What a long-press shows in place of `primary` (the native headline in `targetFirst`).
    let revealOnHold: String?
    /// "Read it in French": the call to action (English UI copy, the language's config name).
    let readLabel: String

    /// True when a long-press has something to show.
    var hasHoldReveal: Bool { revealOnHold != nil }

    /// True when the card also prints the article's opening (its target-language summary
    /// line): not for a beginner on the native headline, whose card stays one easy line.
    var showsSummary: Bool { stage != .nativeFirst }

    /// The call to action for a language ("Read it in French").
    static func readLabel(languageName: String) -> String {
        let name = languageName.trimmingCharacters(in: .whitespacesAndNewlines)
        return name.isEmpty ? "Read it" : "Read it in \(name)"
    }

    /// The accessibility hint for the long-press reveal ("Shows the headline in English").
    static func revealHint(nativeLanguageName: String) -> String {
        let name = nativeLanguageName.trimmingCharacters(in: .whitespacesAndNewlines)
        return name.isEmpty ? "Shows the headline in your language" : "Shows the headline in \(name)"
    }

    /// The block for one card.
    /// - Parameters:
    ///   - title: the item's target-language headline (its own title).
    ///   - nativeHeadline: the headline in the learner's native language, when the server sent one.
    ///   - targetLine: one short A1 target-language line, when the server sent one.
    ///   - stage: the learner's stage (`HeadlineStage.stage(level:)`).
    ///   - languageName: the target language's English name, from its config.
    static func make(title: String, nativeHeadline: String?, targetLine: String?,
                     stage: HeadlineStage, languageName: String) -> HeadlineSandwich {
        let target = clean(title) ?? ""
        let native = clean(nativeHeadline).flatMap { $0 == target ? nil : $0 }
        let line = clean(targetLine)
        let read = readLabel(languageName: languageName)
        switch stage {
        case .nativeFirst:
            guard let native else {
                // Nothing in the native language: the target headline leads, nothing to reveal.
                return HeadlineSandwich(stage: .targetOnly, primary: target, primaryIsTarget: true,
                                        secondary: nil, revealOnHold: nil, readLabel: read)
            }
            let under = line ?? (target.isEmpty ? nil : target)
            return HeadlineSandwich(stage: .nativeFirst, primary: native, primaryIsTarget: false,
                                    secondary: under, revealOnHold: nil, readLabel: read)
        case .targetFirst:
            return HeadlineSandwich(stage: native == nil ? .targetOnly : .targetFirst, primary: target,
                                    primaryIsTarget: true, secondary: nil, revealOnHold: native, readLabel: read)
        case .targetOnly:
            return HeadlineSandwich(stage: .targetOnly, primary: target, primaryIsTarget: true,
                                    secondary: nil, revealOnHold: nil, readLabel: read)
        }
    }

    /// The block for a feed card (its title and the v2 fields).
    static func make(for item: FeedItem, stage: HeadlineStage, languageName: String) -> HeadlineSandwich {
        make(title: item.title, nativeHeadline: item.nativeHeadline, targetLine: item.targetLine,
             stage: stage, languageName: languageName)
    }

    /// Trimmed, or nil when empty.
    private static func clean(_ text: String?) -> String? {
        guard let t = text?.trimmingCharacters(in: .whitespacesAndNewlines), !t.isEmpty else { return nil }
        return t
    }
}

/// Reading the sandwich fields off the wire (`PoolFeedDecoding`).
nonisolated enum HeadlineSandwichWire {
    /// Trimmed text within `max` characters; nil when absent, empty or too long (dropped, never cut:
    /// half a headline would read as a different one).
    static func clean(_ text: String?, max: Int) -> String? {
        guard let t = text?.trimmingCharacters(in: .whitespacesAndNewlines), !t.isEmpty, t.count <= max else { return nil }
        return t
    }
}
