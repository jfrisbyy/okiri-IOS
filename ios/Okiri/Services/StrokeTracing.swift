import Foundation

/// An exact lookup key. A script shared by two targets cannot imply fallback between them.
nonisolated struct StrokeAssetReference: Hashable, Sendable {
    let targetCode: String
    let assetID: String
    let reviewedRevision: String
}

/// Supplied by the trusted review and licence inventory, separately from the downloaded JSON.
nonisolated struct StrokeAssetApproval: Sendable {
    let script: String
    let source: String
    let sourceVersion: String
    let licence: String
    let attribution: String
    /// Expected lowercase SHA-256 of each reviewed glyph document.
    let reviewedGlyphSHA256: [String: String]

    fileprivate var hasProvenance: Bool {
        [script, source, sourceVersion, licence, attribution].allSatisfy {
            !$0.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        }
    }
}

nonisolated struct TracePoint: Equatable, Sendable {
    let x: Double
    let y: Double

    fileprivate var isOnCanvas: Bool {
        // Raw Hanzi Writer coordinates can descend below y = 0.
        (0...StrokeTracing.canvasSize).contains(x) && (-124...StrokeTracing.canvasSize).contains(y)
    }

    fileprivate func distance(to other: Self) -> Double {
        hypot(other.x - x, other.y - y)
    }
}

nonisolated struct TraceGlyph: Sendable {
    let glyph: String
    let script: String
    let approval: StrokeAssetApproval
    fileprivate let medians: [[TracePoint]]
    fileprivate let orders: [[Int]]
    fileprivate let lastRule: StrokeTracing.Result?
    fileprivate let finalStrokes: Set<Int>

    var guideStrokes: [[TracePoint]] { medians }
}

/// The caller supplies locally installed files and trusted approvals from the same asset inventory.
/// Each reference indexes glyph JSON documents using the Hanzi Writer median format.
nonisolated struct StrokeAssetAdapter {
    let files: [StrokeAssetReference: [String: URL]]
    let approvals: [StrokeAssetReference: StrokeAssetApproval]

    enum Resolution: Sendable {
        case ready(TraceGlyph)
        case unavailable(UnavailableReason)

        var glyph: TraceGlyph? {
            if case let .ready(glyph) = self { return glyph }
            return nil
        }
    }

    enum UnavailableReason: String, Sendable {
        case unconfigured, differentTarget, missingApproval, missingLocalAsset
        case checksumMismatch, invalidDocument
    }

    /// Pass the learner's current target independently of the reference carried by the exercise.
    /// The caller must discard any previously resolved glyph when that context changes.
    func resolve(activeTargetCode: String, reference: StrokeAssetReference?, glyph: String) -> Resolution {
        guard let reference else { return .unavailable(.unconfigured) }
        guard reference.targetCode == activeTargetCode else { return .unavailable(.differentTarget) }
        guard let approval = approvals[reference], approval.hasProvenance,
              let expectedSHA256 = approval.reviewedGlyphSHA256[glyph]
        else { return .unavailable(.missingApproval) }
        guard let file = files[reference]?[glyph], file.isFileURL,
              let data = try? Data(contentsOf: file)
        else { return .unavailable(.missingLocalAsset) }
        guard SHA256Hex.hex(Array(data)) == expectedSHA256 else { return .unavailable(.checksumMismatch) }
        guard let payload = try? JSONDecoder().decode(MedianDocument.self, from: data),
              payload.glyph == nil || payload.glyph == glyph,
              payload.script == nil || payload.script == approval.script,
              payload.source == nil || payload.source == approval.source,
              payload.licence == nil || payload.licence == approval.licence,
              let prepared = payload.prepare(glyph: glyph, approval: approval)
        else { return .unavailable(.invalidDocument) }
        return .ready(prepared)
    }

    private struct MedianDocument: Decodable {
        let glyph: String?
        let script: String?
        let source: String?
        let licence: String?
        let medians: [[[Double]]]
        /// Each alternative is a full zero-based permutation of the canonical stroke indices.
        let altOrders: [[Int]]?
        let rules: [Rule]?
        let dots: [Dot]?

        enum Rule: String, Decodable {
            case dotsLast, headlineLast, rightToLeft
        }

        struct Dot: Decodable {
            let at: [Double]
            let count: Int
        }

        func prepare(glyph: String, approval: StrokeAssetApproval) -> TraceGlyph? {
            let strokes = medians.compactMap { median -> [TracePoint]? in
                let points = median.compactMap(Self.point)
                guard points.count == median.count, let first = points.first,
                      points.contains(where: { $0 != first }) else { return nil }
                return points
            }
            let dots = dots ?? []
            let dotStrokes = dots.compactMap { dot -> [TracePoint]? in
                guard dot.count == 1, let point = Self.point(dot.at) else { return nil }
                return [point]
            }
            guard !strokes.isEmpty, strokes.count == medians.count,
                  dotStrokes.count == dots.count else { return nil }

            // Dot indices follow the line medians in the canonical order.
            let medians = strokes + dotStrokes
            let canonical = Array(medians.indices)
            let orders = [canonical] + (altOrders ?? [])
            let rules = rules ?? []
            let lastRule: StrokeTracing.Result?
            let finalStrokes: Set<Int>
            if rules.contains(.dotsLast) {
                guard !dots.isEmpty, !rules.contains(.headlineLast) else { return nil }
                lastRule = .dotsLast
                finalStrokes = Set(strokes.count..<medians.count)
            } else if rules.contains(.headlineLast) {
                guard let headline = strokes.indices.last, dots.isEmpty else { return nil }
                lastRule = .headlineLast
                finalStrokes = [headline]
            } else {
                lastRule = nil
                finalStrokes = []
            }
            guard orders.allSatisfy({ order in
                order.sorted() == canonical && Set(order.suffix(finalStrokes.count)) == finalStrokes
            }) else { return nil }

            return TraceGlyph(glyph: glyph, script: approval.script, approval: approval,
                              medians: medians, orders: orders, lastRule: lastRule, finalStrokes: finalStrokes)
        }

        private static func point(_ pair: [Double]) -> TracePoint? {
            guard pair.count == 2 else { return nil }
            let point = TracePoint(x: pair[0], y: pair[1])
            return point.isOnCanvas ? point : nil
        }
    }
}

nonisolated enum StrokeTracing {
    /// Touch paths must use the same 1024-unit coordinate space and axis orientation as the asset.
    static let canvasSize = 1024.0

    enum Result: Equatable, Sendable {
        case accepted, strokeCount, order, direction, shape, dotsLast, headlineLast
    }

    static func score(_ paths: [[TracePoint]], against glyph: TraceGlyph) -> Result {
        guard paths.count == glyph.medians.count else { return .strokeCount }
        guard paths.allSatisfy({ !$0.isEmpty && $0.allSatisfy(\.isOnCanvas) }) else { return .shape }

        let samples = paths.map { path in
            (points: resample(path), moved: path.dropFirst().contains { $0 != path[0] })
        }
        let medians = glyph.medians.map { (points: resample($0), directed: $0.count > 1) }
        let matches = samples.map { stroke in
            medians.map { median -> Result in
                // A tap carries no direction. Dot medians are explicitly represented by one point.
                guard stroke.moved || !median.directed else { return .shape }
                let forward = shapeError(stroke.points, median.points)
                let reverse = shapeError(stroke.points, Array(median.points.reversed()))
                if let reverse, reverse < (forward ?? .infinity) { return .direction }
                return forward == nil ? .shape : .accepted
            }
        }

        for order in glyph.orders {
            if order.enumerated().allSatisfy({ matches[$0.offset][$0.element] == .accepted }) {
                return .accepted
            }
        }
        for order in glyph.orders {
            let results = order.enumerated().map { matches[$0.offset][$0.element] }
            if results.contains(.direction) && !results.contains(.shape) { return .direction }
        }
        guard matches.allSatisfy({ $0.contains(.accepted) }) else { return .shape }
        if let rule = glyph.lastRule,
           !glyph.finalStrokes.allSatisfy({ final in
               matches.suffix(glyph.finalStrokes.count).contains { $0[final] == .accepted }
           }) {
            return rule
        }
        return .order
    }

    private static func shapeError(_ stroke: [TracePoint], _ median: [TracePoint]) -> Double? {
        guard stroke[0].distance(to: median[0]) <= canvasSize * 0.14,
              stroke[stroke.count - 1].distance(to: median[median.count - 1]) <= canvasSize * 0.14
        else { return nil }
        let mean = zip(stroke, median).reduce(0.0) { $0 + $1.0.distance(to: $1.1) } / Double(stroke.count)
        return mean <= canvasSize * 0.09 ? mean : nil
    }

    /// Compare comparable arc-length positions regardless of the touch sampling rate.
    private static func resample(_ stroke: [TracePoint]) -> [TracePoint] {
        let sampleCount = 16
        let first = stroke[0]
        var lengths = [0.0]
        for (start, end) in zip(stroke, stroke.dropFirst()) {
            lengths.append(lengths[lengths.count - 1] + start.distance(to: end))
        }
        let total = lengths[lengths.count - 1]
        guard total > 0 else { return Array(repeating: first, count: sampleCount) }

        var segment = 1
        return (0..<sampleCount).map { index in
            let distance = total * Double(index) / Double(sampleCount - 1)
            while segment < lengths.count - 1 && lengths[segment] < distance { segment += 1 }
            let start = stroke[segment - 1]
            let end = stroke[segment]
            let length = lengths[segment] - lengths[segment - 1]
            guard length > 0 else { return start }
            let fraction = (distance - lengths[segment - 1]) / length
            return TracePoint(x: start.x + (end.x - start.x) * fraction,
                              y: start.y + (end.y - start.y) * fraction)
        }
    }
}
