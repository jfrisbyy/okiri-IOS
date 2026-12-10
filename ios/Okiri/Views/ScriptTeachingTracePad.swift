import SwiftUI

/// The approved guide and the learner's touch paths share the asset's coordinate space.
struct ScriptTeachingTracePad: View {
    let glyph: TraceGlyph
    let showsGuide: Bool
    @Binding var paths: [[TracePoint]]
    @State private var stroke: [TracePoint] = []
    @State private var interrupted = false

    private let size = StrokeTracing.canvasSize
    private let descent = 124.0
    private let maximumSamples = 256

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(showsGuide ? "Follow the guide from the starting dots." : "Draw the shape one stroke at a time.")
                .font(.callout)
            GeometryReader { geometry in
                Canvas { context, canvas in
                    if showsGuide {
                        for guide in glyph.guideStrokes {
                            draw(guide, in: canvas, context: context,
                                 color: Theme.textSecondary.opacity(0.55), width: 5, markStart: true)
                        }
                    }
                    for path in paths + [stroke] {
                        draw(path, in: canvas, context: context,
                             color: Theme.primaryText, width: 5, markStart: false)
                    }
                }
                .background(Theme.card, in: RoundedRectangle(cornerRadius: 16))
                .contentShape(Rectangle())
                .gesture(DragGesture(minimumDistance: 0)
                    .onChanged { value in
                        if stroke.isEmpty { append(value.startLocation, in: geometry.size) }
                        append(value.location, in: geometry.size)
                    }
                    .onEnded { value in
                        append(value.location, in: geometry.size)
                        if !interrupted && !stroke.isEmpty { paths.append(stroke) }
                        stroke.removeAll(keepingCapacity: true)
                        interrupted = false
                    })
                .accessibilityElement(children: .ignore)
                .accessibilityLabel("Tracing area for \(glyph.glyph)")
                .accessibilityIdentifier("script-teaching.trace.canvas")
            }
            .aspectRatio(CGFloat(size / (size + descent)), contentMode: .fit)
            .frame(maxHeight: 280)

            Button("Undo last stroke") { if !paths.isEmpty { paths.removeLast() } }
                .disabled(paths.isEmpty)
                .accessibilityIdentifier("script-teaching.trace.undo")
        }
    }

    private func append(_ position: CGPoint, in canvas: CGSize) {
        guard canvas.width > 0, canvas.height > 0,
              (0...canvas.width).contains(position.x), (0...canvas.height).contains(position.y) else {
            interrupted = true
            return
        }
        let point = TracePoint(x: Double(position.x / canvas.width) * size,
                               y: size - Double(position.y / canvas.height) * (size + descent))
        guard stroke.last != point else { return }
        if stroke.count == maximumSamples {
            stroke[maximumSamples - 1] = point
        } else {
            stroke.append(point)
        }
    }

    private func draw(_ points: [TracePoint], in canvas: CGSize, context: GraphicsContext,
                      color: Color, width: CGFloat, markStart: Bool) {
        guard let start = points.first else { return }
        let first = canvasPoint(start, in: canvas)
        var line = Path()
        line.move(to: first)
        for point in points.dropFirst() { line.addLine(to: canvasPoint(point, in: canvas)) }
        context.stroke(line, with: .color(color), style: StrokeStyle(lineWidth: width, lineCap: .round, lineJoin: .round))
        if markStart || points.count == 1 {
            let radius: CGFloat = markStart ? 5 : 3
            let dot = CGRect(x: first.x - radius, y: first.y - radius, width: radius * 2, height: radius * 2)
            context.fill(Path(ellipseIn: dot), with: .color(color))
        }
    }

    private func canvasPoint(_ point: TracePoint, in canvas: CGSize) -> CGPoint {
        CGPoint(x: CGFloat(point.x / size) * canvas.width,
                y: CGFloat((size - point.y) / (size + descent)) * canvas.height)
    }
}
