import Foundation
import Testing
@testable import Okiri

@MainActor
struct StrokeTracingTests {
    // S05.4 synthetic engineering fixture. Original geometry authored for this test,
    // revision synthetic-1, repository test use only. The simulated approval is test-only.
    private let glyphID = "\u{E000}"
    private let reference = StrokeAssetReference(targetCode: "xx", assetID: "strokes-synthetic",
                                                 reviewedRevision: "synthetic-1")

    private func approval(for document: String, licence: String = "Repository test fixture") -> StrokeAssetApproval {
        StrokeAssetApproval(script: "Zyyy", source: "S05.4 authored engineering fixture",
                            sourceVersion: "synthetic-1", licence: licence, attribution: "Okiri S05.4",
                            reviewedGlyphSHA256: [glyphID: SHA256Hex.hex(Array(document.utf8))])
    }

    private var document: String {
        """
        {"script":"Zyyy","medians":[[[180,280],[800,280]],[[180,500],[800,500]],[[180,740],[800,740]]],
        "altOrders":[[1,0,2]]}
        """
    }

    private func installedFile(_ document: String) throws -> URL {
        let file = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        try Data(document.utf8).write(to: file)
        return file
    }

    private func stroke(_ y: Double) -> [TracePoint] {
        [TracePoint(x: 180, y: y), TracePoint(x: 490, y: y), TracePoint(x: 800, y: y)]
    }

    @Test func scoresCanonicalAndAlternativeOrdersOffline() throws {
        let file = try installedFile(document)
        defer { try? FileManager.default.removeItem(at: file) }
        let adapter = StrokeAssetAdapter(files: [reference: [glyphID: file]],
                                         approvals: [reference: approval(for: document)])
        let glyph = try #require(adapter.resolve(activeTargetCode: "xx", reference: reference, glyph: glyphID).glyph)
        #expect(glyph.approval.sourceVersion == "synthetic-1")
        let top = stroke(280)
        let middle = stroke(500)
        let bottom = stroke(740)
        #expect(StrokeTracing.score([top, middle, bottom], against: glyph) == .accepted)
        #expect(StrokeTracing.score([middle, top, bottom], against: glyph) == .accepted)
        #expect(StrokeTracing.score([bottom, middle, top], against: glyph) == .order)
        #expect(StrokeTracing.score([Array(top.reversed()), middle, bottom], against: glyph) == .direction)
        #expect(StrokeTracing.score([top, middle], against: glyph) == .strokeCount)
        #expect(StrokeTracing.score([stroke(70), middle, bottom], against: glyph) == .shape)

        // Fixed offsets representing jitter on both axes, including 4%-to-6% excursions.
        let jittered = [top, middle, bottom].map { stroke in
            zip(stroke, [(42.0, -53.0), (-39, 58), (61, -41)]).map { point, offset in
                TracePoint(x: point.x + offset.0, y: point.y + offset.1)
            }
        }
        #expect(StrokeTracing.score(jittered, against: glyph) == .accepted)
    }

    @Test func restrictsTracingToTheExactApprovedTargetAndRevision() throws {
        let file = try installedFile(document)
        defer { try? FileManager.default.removeItem(at: file) }
        let korean = StrokeAssetReference(targetCode: "ko", assetID: reference.assetID,
                                          reviewedRevision: reference.reviewedRevision)
        let stale = StrokeAssetReference(targetCode: reference.targetCode, assetID: reference.assetID,
                                         reviewedRevision: "synthetic-0")
        let adapter = StrokeAssetAdapter(files: [reference: [glyphID: file], stale: [glyphID: file]],
                                         approvals: [reference: approval(for: document),
                                                     stale: approval(for: document, licence: "")])

        #expect(adapter.resolve(activeTargetCode: "xx", reference: reference, glyph: glyphID).glyph != nil)
        guard case .unavailable(.differentTarget) =
            adapter.resolve(activeTargetCode: "ko", reference: reference, glyph: glyphID)
        else { Issue.record("A stale exercise from xx must close after switching to ko"); return }
        guard case .unavailable(.missingApproval) =
            adapter.resolve(activeTargetCode: "ko", reference: korean, glyph: glyphID)
        else { Issue.record("Korean lookup borrowed a different target's approval"); return }
        guard case .unavailable(.missingApproval) =
            adapter.resolve(activeTargetCode: "xx", reference: stale, glyph: glyphID)
        else { Issue.record("An unlicensed revision became available"); return }
        guard case .unavailable(.unconfigured) =
            adapter.resolve(activeTargetCode: "xx", reference: nil, glyph: glyphID)
        else { Issue.record("Tracing requires a configured reference"); return }

        let missingFile = StrokeAssetAdapter(files: [:], approvals: [reference: approval(for: document)])
        guard case .unavailable(.missingLocalAsset) =
            missingFile.resolve(activeTargetCode: "xx", reference: reference, glyph: glyphID)
        else { Issue.record("An uninstalled asset became available"); return }
        try Data(document.replacingOccurrences(of: "800", with: "810").utf8).write(to: file)
        guard case .unavailable(.checksumMismatch) =
            adapter.resolve(activeTargetCode: "xx", reference: reference, glyph: glyphID)
        else { Issue.record("A valid JSON file with modified medians retained approval"); return }
    }

    @Test func rejectsMalformedOrdersAndRecognizesShortDirectedMedians() throws {
        let malformedDocument = """
            {"medians":[[[180,-50],[220,-50]],[[180,500],[800,500]]],"altOrders":[[0,0]]}
            """
        let malformed = try installedFile(malformedDocument)
        defer { try? FileManager.default.removeItem(at: malformed) }
        let validDocument = """
            {"medians":[[[180,-50],[220,-50]]]}
            """
        let valid = try installedFile(validDocument)
        defer { try? FileManager.default.removeItem(at: valid) }

        let malformedAdapter = StrokeAssetAdapter(files: [reference: [glyphID: malformed]],
                                                  approvals: [reference: approval(for: malformedDocument)])
        #expect(malformedAdapter.resolve(activeTargetCode: "xx", reference: reference, glyph: glyphID).glyph == nil)
        let validAdapter = StrokeAssetAdapter(files: [reference: [glyphID: valid]],
                                              approvals: [reference: approval(for: validDocument)])
        let glyph = try #require(validAdapter.resolve(activeTargetCode: "xx", reference: reference, glyph: glyphID).glyph)
        let points = [TracePoint(x: 180, y: -50), TracePoint(x: 220, y: -50)]
        #expect(StrokeTracing.score([points], against: glyph) == .accepted)
        #expect(StrokeTracing.score([Array(points.reversed())], against: glyph) == .direction)
        let stationary = TracePoint(x: 200, y: -50)
        #expect(StrokeTracing.score([[stationary]], against: glyph) == .shape)
        #expect(StrokeTracing.score([[stationary, stationary]], against: glyph) == .shape)
    }

    @Test func approvedLocalDocumentWithoutMediansDisablesTracing() throws {
        for document in [#"{"script":"Zyyy"}"#, #"{"script":"Zyyy","medians":[]}"#,
                         #"{"script":"Zyyy","medians":[[]]}"#] {
            let file = try installedFile(document)
            defer { try? FileManager.default.removeItem(at: file) }
            let adapter = StrokeAssetAdapter(files: [reference: [glyphID: file]],
                                             approvals: [reference: approval(for: document)])
            let resolution = adapter.resolve(activeTargetCode: "xx", reference: reference, glyph: glyphID)
            guard case .unavailable(.invalidDocument) = resolution else {
                Issue.record("An approved local document without medians enabled tracing")
                continue
            }
        }
    }

    @Test func enforcesFinalDotAndHeadlineRules() throws {
        let dotDocument = """
            {"medians":[[[180,280],[800,280]]],"rules":["dotsLast"],
             "dots":[{"at":[460,660],"count":1}]}
            """
        let dotFile = try installedFile(dotDocument)
        defer { try? FileManager.default.removeItem(at: dotFile) }
        let headlineDocument = """
            {"medians":[[[180,280],[800,280]],[[180,500],[800,500]]],"rules":["headlineLast"]}
            """
        let headlineFile = try installedFile(headlineDocument)
        defer { try? FileManager.default.removeItem(at: headlineFile) }
        let dotAdapter = StrokeAssetAdapter(files: [reference: [glyphID: dotFile]],
                                            approvals: [reference: approval(for: dotDocument)])
        let headlineAdapter = StrokeAssetAdapter(files: [reference: [glyphID: headlineFile]],
                                                 approvals: [reference: approval(for: headlineDocument)])
        let dotGlyph = try #require(dotAdapter.resolve(activeTargetCode: "xx", reference: reference, glyph: glyphID).glyph)
        let headlineGlyph = try #require(headlineAdapter.resolve(activeTargetCode: "xx", reference: reference, glyph: glyphID).glyph)
        let dot = [TracePoint(x: 465, y: 655)]
        #expect(StrokeTracing.score([stroke(280), dot], against: dotGlyph) == .accepted)
        #expect(StrokeTracing.score([dot, stroke(280)], against: dotGlyph) == .dotsLast)
        #expect(StrokeTracing.score([stroke(500), stroke(280)], against: headlineGlyph) == .headlineLast)
    }
}
