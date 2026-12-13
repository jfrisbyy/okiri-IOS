//
//  LegalLinks.swift
//  Okiri
//
//  Settings → Legal and the first screen's agreement line (docs/app-store-submission-kit.md §7 Y1/Y2,
//  package AS-3): Okiri's Privacy Policy and Terms, YouTube's Terms of Service, Google's Privacy
//  Policy, support, and the app version. The URLs live in `Tuning` (placeholders on okiri.app until the
//  owner buys the domain). English UI copy only; view-free.
//

import Foundation

nonisolated struct LegalLink: Identifiable, Hashable, Sendable {
    enum Kind: String, CaseIterable, Sendable {
        case privacy, terms, youTubeTerms, googlePrivacy, support
    }

    let kind: Kind
    let title: String
    let subtitle: String
    let url: URL
    var id: String { kind.rawValue }
}

nonisolated enum LegalLinks {
    /// Every link Settings → Legal lists, in order. A URL that does not parse is left out (never a dead row).
    static var all: [LegalLink] {
        Kind.allCases.compactMap(link)
    }

    private typealias Kind = LegalLink.Kind

    static func link(_ kind: LegalLink.Kind) -> LegalLink? {
        let (title, subtitle, raw): (String, String, String)
        switch kind {
        case .privacy: (title, subtitle, raw) = ("Privacy Policy", "What we collect and why", Tuning.legalPrivacyPolicyURL)
        case .terms: (title, subtitle, raw) = ("Terms of Service", "The rules for using Okiri", Tuning.legalTermsURL)
        case .youTubeTerms: (title, subtitle, raw) = ("YouTube Terms of Service", "Videos play in YouTube's player", Tuning.legalYouTubeTermsURL)
        case .googlePrivacy: (title, subtitle, raw) = ("Google Privacy Policy", "How Google handles video playback data", Tuning.legalGooglePrivacyURL)
        case .support: (title, subtitle, raw) = ("Help and support", "Questions, problems, feedback", Tuning.legalSupportURL)
        }
        guard let url = URL(string: raw), url.scheme == "https", url.host != nil else { return nil }
        return LegalLink(kind: kind, title: title, subtitle: subtitle, url: url)
    }

    /// Okiri is 18+ (owner rule; under-18s use Okiri Kids). Shown on the first screen, the sign-in screen and the
    /// account ask, so every way into an account states it (App Store age rating 18+).
    static let ageStatement = "Okiri is for adults 18 and over."

    /// The first screen's agreement line as Markdown (SwiftUI `Text` renders the links). Choosing a
    /// language is the "continue" it names; `PrivacyStore.acceptLegal()` records it.
    static var agreementMarkdown: String {
        "\(ageStatement) By continuing you confirm you're 18 or older and agree to Okiri's [Terms](\(Tuning.legalTermsURL)) and [Privacy Policy](\(Tuning.legalPrivacyPolicyURL)). "
            + "Okiri uses YouTube API Services: see [YouTube's Terms](\(Tuning.legalYouTubeTermsURL)) "
            + "and [Google's Privacy Policy](\(Tuning.legalGooglePrivacyURL))."
    }

    /// The same line without links, for VoiceOver.
    static let agreementSpoken = "\(ageStatement) By continuing you confirm you're 18 or older and agree to Okiri's Terms and Privacy Policy. Okiri uses YouTube API Services, under YouTube's Terms and Google's Privacy Policy."

    /// The version row: "Version 1.2 (34)", or a plain fallback when the bundle names none.
    static func versionLine(info: [String: Any]? = Bundle.main.infoDictionary) -> String {
        AppVersion.line(info: info) ?? "Version unknown"
    }
}

/// Settings → Privacy: the words for the AI consent (kit §4.6). English UI copy.
nonisolated enum AIConsentCopy {
    static let title = "Allow online AI for practice?"
    static let body = "For replies, safety checks, translations and practice, Okiri sends messages, answers, selected words and sentences, and learning context such as your level and saved words through OpenRouter to OpenAI. If you use Kiri’s memory, this can include facts you’ve shared."
    static let journalProcessing = "ElevenLabs receives recordings to transcribe and text to read aloud. Okiri’s speech service may also transcribe audio. For speaking hints and recaps, Okiri sends transcripts, language and level through OpenRouter to Google Gemini."
    static let journalStorage = "Saved journals stay on this device. Saving audio is optional. This permission doesn’t enable speech training or web search."
    static let choice = "You can turn this off in Profile → Privacy and legal. Browsing and saved practice remain available. If you allow it, retry your action."
    static let allow = "Allow AI processing"
    static let notNow = "Not now"
    static let learnMore = "Learn more in our Privacy Policy"
    static let settingsToggle = "Allow online AI for practice"
    static let settingsOnFooter = "You allow OpenRouter, OpenAI, Google Gemini and ElevenLabs to process text or audio for practice. Turn this off to stop new requests from this device."
    static let settingsOffFooter = "Online replies, translations and speech processing need permission. Browsing and saved practice remain available."
    static let settingsGuestFooter = "Sign in to allow online AI for practice. You can browse and practice saved words as a guest."

}

/// Kept in sheet state only. Preview and share use the same text, with no logs or identifiers.
nonisolated struct SupportDraft: Sendable {
    enum Category: String, CaseIterable, Sendable {
        case bug = "Something went wrong"
        case language = "Language correction"
        case safety = "Safety"
        case idea = "Suggestion"
    }

    static let limit = 1_000
    var category: Category = .bug
    var text = ""

    var report: String? {
        let body = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !body.isEmpty, text.count <= Self.limit else { return nil }
        return "Okiri • \(category.rawValue)\n\(LegalLinks.versionLine())\n\n\(body)"
    }
}
