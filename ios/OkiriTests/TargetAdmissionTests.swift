import Foundation
import Testing
@testable import Okiri

@MainActor
struct TargetAdmissionTests {
    /// Engineering evidence only. No Korean curriculum, enrolment or provider has been reviewed.
    private func profile(withPack: Bool, analyzerID: String? = nil,
                         missingObservation: TargetSurface? = nil) throws -> TargetLanguageConfig {
        let raw = """
        {
          "code": "ko",
          "displayName": "Korean (synthetic fixture)",
          "configVersion": "synthetic-config-v1",
          \(withPack ? #""packVersion": "synthetic-pack-v1","# : "")
          "provenance": "synthetic",
          "textLanguageTag": "ko",
          "rightToLeft": false,
          "capabilities": [],
          "surfaces": {
            "placement": {"status": "ready", "reason": "Synthetic probe"},
            "content": {"status": "ready", "reason": "Synthetic cue"},
            "sourceSelection": {"status": "ready", "reason": "Synthetic exact UTF-16 source range"},
            "imeTiles": {"status": "ready", "reason": "Synthetic input contract"},
            "grading": {"status": "ready", "reason": "Synthetic comparison"},
            "layout": {"status": "ready", "reason": "Synthetic logical rendering"},
            "review": {"status": "ready", "reason": "Synthetic review record"},
            "speak": {"status": "ready", "reason": "Synthetic route observation"}
          }
        }
        """
        var object = try #require(JSONSerialization.jsonObject(with: Data(raw.utf8)) as? [String: Any])
        object["analyzerID"] = analyzerID
        if let missingObservation {
            var surfaces = try #require(object["surfaces"] as? [String: Any])
            surfaces.removeValue(forKey: missingObservation.rawValue)
            object["surfaces"] = surfaces
        }
        let encoded = try JSONSerialization.data(withJSONObject: object)
        let profile = try JSONDecoder().decode(TargetLanguageProfile.self, from: encoded)
        return try #require(TargetLanguageConfig(profile: profile))
    }

    @Test func bothPickerModelsDisableTheIncompleteProfileAndKeepFrench() throws {
        let config = try profile(withPack: false)
        let store = AppStore(persistence: nil, languageRegistry: [.french, config], allowsSyntheticLanguages: true)
        let firstRow = try #require(store.firstLaunchTargetOptions(native: .english).first { $0.code == "ko" })
        let addRow = try #require(store.addLanguageOptions.first { $0.code == "ko" })
        #expect(firstRow == addRow)
        #expect(firstRow.admission.configured && !firstRow.isSelectable)
        #expect(firstRow.statusDetail == "Reviewed content pack is missing")
        let before = store.learnerLanguages
        #expect(!store.chooseLanguages(native: .english, targetCode: "ko"))
        #expect(!store.switchTargetLanguage(to: "ko"))
        #expect(store.learnerLanguages == before)
        #expect(store.targetAdmission(code: "fr").available)
        #expect(store.currentTargetLanguage == .french)
    }

    @Test func qualifiedFixtureUsesBothEntryPathsWithoutAnEnumCase() throws {
        let config = try profile(withPack: true)
        let scratch = ScratchDefaults()
        let registry: [TargetLanguageConfig] = [.french, config]
        let policy = AppStore(persistence: nil, languageRegistry: registry)
        let hidden = policy.targetAdmission(code: "ko")
        #expect(!hidden.available, "synthetic evidence is test-only")
        #expect(policy.firstLaunchTargetOptions(native: .english).first { $0.code == "ko" }?.isSelectable == false)
        #expect(policy.addLanguageOptions.first { $0.code == "ko" }?.isSelectable == false)
        #expect(!policy.chooseLanguages(native: .english, targetCode: "ko"))
        #expect(!policy.switchTargetLanguage(to: "ko"))
        let measured = try #require(hidden.surfaces.first { $0.surface == .speak })
        #expect(measured.measured.status == .ready)
        #expect(!measured.access(releaseSelected: true, authorityGranted: true).allowed)

        let store = AppStore(persistence: scratch.defaults, languageRegistry: registry, allowsSyntheticLanguages: true)
        #expect(store.firstLaunchTargetOptions(native: .english).first { $0.code == "ko" }?.isSelectable == true)
        #expect(store.addLanguageOptions.first { $0.code == "ko" }?.isSelectable == true)
        #expect(store.chooseLanguages(native: .english, targetCode: "ko"))
        #expect(store.currentLanguagePair.targetCode == "ko")
        #expect(store.currentTargetLanguage == config)
        store.flush()

        let restored = AppStore(persistence: scratch.defaults, languageRegistry: registry, allowsSyntheticLanguages: true)
        #expect(restored.currentLanguagePair.targetCode == "ko")
        #expect(restored.currentTargetLanguage.code == "ko")

        let add = AppStore(persistence: nil, languageRegistry: registry, allowsSyntheticLanguages: true)
        let account = "synthetic-language-admission-account"
        add.beginSession(userId: account)
        add.hasCompletedAssessment = true
        add.assessedLevel = .B1
        #expect(route(for: add, account: account) == .app)

        let addRow = try #require(add.addLanguageOptions.first { $0.code == "ko" && $0.isSelectable })
        #expect(add.switchTargetLanguage(to: addRow.code))
        #expect(add.currentLanguagePair.targetCode == "ko")
        #expect(!add.hasCompletedAssessment)
        #expect(route(for: add, account: account) == .placementChoice)
        add.placeAsDeclaredBeginner(now: EngineFixtures.now)
        #expect(add.hasCompletedAssessment && add.assessedLevel == .A1)
        #expect(route(for: add, account: account) == .app)

        #expect(add.switchTargetLanguage(to: "fr"))
        #expect(add.hasCompletedAssessment && add.assessedLevel == .B1)
        #expect(route(for: add, account: account) == .app)
    }

    private func route(for store: AppStore, account: String) -> AppEntryRoute {
        AppEntry.route(for: AppEntryState(
            signedInUserId: account, isGuest: store.isGuest,
            hasChosenLanguages: store.hasChosenLanguages, needsPlacementChoice: store.needsPlacementChoice
        ))
    }

    @Test func optionalEvidenceAndFeedRequirementsStaySeparateFromActivation() throws {
        let config = try profile(withPack: true, analyzerID: "  ")
        let admission = TargetAdmission.check(code: "ko", config: config, allowsSynthetic: true)
        #expect(admission.available)
        #expect(config.tokenizerId == "neutral-whitespace-v1")
        #expect(admission.surfaces.first { $0.surface == .segmentation }?.measured.status == .limited)
        #expect(admission.surfaces.first { $0.surface == .sourceSelection }?.measured.status == .ready)
        #expect(admission.surfaces.first { $0.surface == .tracing }?.measured.status == .unverified)
        #expect(admission.surfaces.first { $0.surface == .feed }?.measured.status == .blocked)
        let text = "e\u{0301}😀 한글"
        let range = try #require(Range(NSRange(location: 5, length: 4), in: text))
        #expect(String(text[range]) == "한글")
    }

    @Test func missingCoreObservationBlocksBothPickersAndKeepsSignedInFrench() throws {
        let config = try profile(withPack: true, missingObservation: .grading)
        let store = AppStore(persistence: nil, languageRegistry: [.french, config], allowsSyntheticLanguages: true)
        let account = "synthetic-adult-french-account"
        store.beginSession(userId: account)
        #expect(store.chooseLanguages(native: .english, targetCode: "fr"))
        store.hasCompletedAssessment = true
        store.assessedLevel = .B1
        let before = store.learnerLanguages

        let first = try #require(store.firstLaunchTargetOptions(native: .english).first { $0.code == "ko" })
        let add = try #require(store.addLanguageOptions.first { $0.code == "ko" })
        #expect(first == add && !first.isSelectable)
        #expect(first.statusDetail == "grading evidence is missing")
        let grading = try #require(first.admission.surfaces.first { $0.surface == .grading })
        #expect(grading.measured.status == .unverified && !grading.qualifiesAsEvidence)
        #expect(!grading.access(releaseSelected: true, authorityGranted: true).allowed)
        #expect(!store.chooseLanguages(native: .english, targetCode: "ko"))
        #expect(!store.switchTargetLanguage(to: "ko"))

        let french = try #require(store.firstLaunchTargetOptions(native: .english).first { $0.code == "fr" })
        let frenchGrading = try #require(french.admission.surfaces.first { $0.surface == .grading })
        #expect(french.isSelectable && frenchGrading.access(releaseSelected: true, authorityGranted: true).allowed)
        #expect(store.currentTargetLanguage == .french && store.learnerLanguages == before)
        #expect(store.hasCompletedAssessment && store.assessedLevel == .B1)
        #expect(route(for: store, account: account) == .app)
    }

    @Test func missingOptionalObservationDeniesOnlyThatSurface() throws {
        let config = try profile(withPack: true, missingObservation: .speak)
        let admission = TargetAdmission.check(code: config.code, config: config, effectiveConfig: .defaults,
                                              allowsSynthetic: true)
        let speak = try #require(admission.surfaces.first { $0.surface == .speak })
        let source = try #require(admission.surfaces.first { $0.surface == .sourceSelection })
        #expect(admission.available && admission.reasons.isEmpty)
        #expect(speak.measured.status == .unverified && !speak.qualifiesAsEvidence)
        #expect(!speak.disabledBySwitch && !speak.access(releaseSelected: true, authorityGranted: true).allowed)
        #expect(source.access(releaseSelected: true, authorityGranted: true).allowed)
    }

    @Test func unrelatedEvidenceCannotAdmitAnotherTarget() throws {
        let config = try profile(withPack: true)
        let otherTarget = TargetAdmission.check(code: "am", config: config, allowsSynthetic: true)
        #expect(!otherTarget.available)
        let speaking = try #require(otherTarget.surfaces.first { $0.surface == .speak })
        #expect(!speaking.access(releaseSelected: true, authorityGranted: true).allowed)
    }

    @Test func effectiveSpeechSwitchAndExternalDecisionsLeaveEnrollmentIntact() async throws {
        let config = try profile(withPack: true)
        let store = AppStore(persistence: nil, languageRegistry: [.french, config], allowsSyntheticLanguages: true)
        #expect(store.switchTargetLanguage(to: "ko"))
        let before = store.learnerLanguages
        let replies = RemoteReplies([
            Data(#"{"v":1,"version":3,"switches":{"speech":true}}"#.utf8),
            Data(#"{"v":1,"version":4,"switches":{"speech":false}}"#.utf8),
        ])
        let remote = RemoteConfigStore(defaults: nil, transport: replies, channel: .testFlight, publishes: false)
        #expect(await remote.refresh(force: true))
        #expect(remote.current.version == 3 && remote.isOn(.speech))
        let on = store.targetAdmission(code: "ko", effectiveConfig: remote.current)
        #expect(await remote.refresh(force: true))
        #expect(remote.current.version == 4 && !remote.isOn(.speech))
        let off = store.targetAdmission(code: "ko", effectiveConfig: remote.current)
        let live = try #require(on.surfaces.first { $0.surface == .speak })
        let switchedOff = try #require(off.surfaces.first { $0.surface == .speak })
        #expect(live.measured == switchedOff.measured && switchedOff.disableControl == .speech)
        #expect(live.access(releaseSelected: true, authorityGranted: true).allowed)
        #expect(!switchedOff.access(releaseSelected: true, authorityGranted: true).allowed)
        #expect(!live.access(releaseSelected: false, authorityGranted: true).allowed)
        #expect(!live.access(releaseSelected: true, authorityGranted: false).allowed)
        #expect(on.available && off.available && store.learnerLanguages == before)
    }
}
