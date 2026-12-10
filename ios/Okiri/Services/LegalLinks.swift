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
    static let title = "Kiri and speaking use AI services"
    static let body = "To reply to you, check your answers and understand your voice, Okiri sends your messages and recordings to our AI providers: OpenRouter (which passes them to an AI model) and ElevenLabs (voice and speech recognition). They process it to give you an answer. We don't sell it, and we don't use it for advertising."
    static let journalProcessing = "For speaking journals, Okiri may send audio for speech recognition and transcript text for hints and recaps. These services process it to provide those features."
    static let journalStorage = "Your saved journal stays on this device. Private backup and speech training require separate permissions."
    static let allow = "Allow and continue"
    static let notNow = "Not now"
    static let learnMore = "Learn more in our Privacy Policy"
    static let settingsToggle = "Use AI services for Kiri and speaking"
    static let settingsOnFooter = "Online AI processing applies when you use Kiri, a scene, the translator or speaking practice."
    static let settingsOffFooter = "Kiri, scenes, the translator and speaking practice will ask again before anything is sent. Videos, captions and lessons work as before."
}
