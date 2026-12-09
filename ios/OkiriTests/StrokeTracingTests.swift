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

    private var approval: StrokeAssetApproval {
        StrokeAssetApproval(script: "Zyyy", source: "S05.4 authored engineering fixture",
                            sourceVersion: "synthetic-1", licence: "Repository test fixture",
                            attribution: "Okiri S05.4", reviewedGlyphs: [glyphID])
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
                                         approvals: [reference: approval])
        let glyph = try #require(adapter.load(reference, glyph: glyphID))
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
        let unlicensed = StrokeAssetApproval(script: "Zyyy", source: approval.source,
                                             sourceVersion: approval.sourceVersion, licence: "",
                                             attribution: approval.attribution, reviewedGlyphs: [glyphID])
        let adapter = StrokeAssetAdapter(files: [reference: [glyphID: file], stale: [glyphID: file]],
                                         approvals: [reference: approval, stale: unlicensed])

        #expect(adapter.load(reference, glyph: glyphID) != nil)
        #expect(adapter.load(korean, glyph: glyphID) == nil)
        #expect(adapter.load(stale, glyph: glyphID) == nil)
        #expect(adapter.load(nil, glyph: glyphID) == nil)
        #expect(adapter.load(reference, glyph: "other") == nil)

        let missingFile = StrokeAssetAdapter(files: [:], approvals: [reference: approval])
        #expect(missingFile.load(reference, glyph: glyphID) == nil)
        let unreviewed = StrokeAssetAdapter(files: [reference: [glyphID: file]], approvals: [:])
        #expect(unreviewed.load(reference, glyph: glyphID) == nil)
    }

    @Test func rejectsMalformedOrdersAndRecognizesShortDirectedMedians() throws {
        let malformed = try installedFile("""
            {"medians":[[[180,-50],[220,-50]],[[180,500],[800,500]]],"altOrders":[[0,0]]}
            """)
        defer { try? FileManager.default.removeItem(at: malformed) }
        let valid = try installedFile("""
            {"medians":[[[180,-50],[220,-50]]]}
            """)
        defer { try? FileManager.default.removeItem(at: valid) }

        let malformedAdapter = StrokeAssetAdapter(files: [reference: [glyphID: malformed]],
                                                  approvals: [reference: approval])
        #expect(malformedAdapter.load(reference, glyph: glyphID) == nil)
        let validAdapter = StrokeAssetAdapter(files: [reference: [glyphID: valid]],
                                              approvals: [reference: approval])
        let glyph = try #require(validAdapter.load(reference, glyph: glyphID))
        let points = [TracePoint(x: 180, y: -50), TracePoint(x: 220, y: -50)]
        #expect(StrokeTracing.score([points], against: glyph) == .accepted)
        #expect(StrokeTracing.score([Array(points.reversed())], against: glyph) == .direction)
    }

    @Test func enforcesFinalDotAndHeadlineRules() throws {
        let dotFile = try installedFile("""
            {"medians":[[[180,280],[800,280]]],"rules":["dotsLast"],
             "dots":[{"at":[460,660],"count":1}]}
            """)
        defer { try? FileManager.default.removeItem(at: dotFile) }
        let headlineFile = try installedFile("""
            {"medians":[[[180,280],[800,280]],[[180,500],[800,500]]],"rules":["headlineLast"]}
            """)
        defer { try? FileManager.default.removeItem(at: headlineFile) }
        let dotAdapter = StrokeAssetAdapter(files: [reference: [glyphID: dotFile]],
                                            approvals: [reference: approval])
        let headlineAdapter = StrokeAssetAdapter(files: [reference: [glyphID: headlineFile]],
                                                 approvals: [reference: approval])
        let dotGlyph = try #require(dotAdapter.load(reference, glyph: glyphID))
        let headlineGlyph = try #require(headlineAdapter.load(reference, glyph: glyphID))
        let dot = [TracePoint(x: 465, y: 655)]
        #expect(StrokeTracing.score([stroke(280), dot], against: dotGlyph) == .accepted)
        #expect(StrokeTracing.score([dot, stroke(280)], against: dotGlyph) == .dotsLast)
        #expect(StrokeTracing.score([stroke(500), stroke(280)], against: headlineGlyph) == .headlineLast)
    }
}
