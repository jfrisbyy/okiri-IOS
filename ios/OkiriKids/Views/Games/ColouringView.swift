//
//  ColouringView.swift
//  OkiriKids
//
//  Colouring pages (KidsColouring): tap a colour (the fox says the colour word), then tap a part of
//  the picture (the fox says the thing, then the colour: two separate pack words). Practice only;
//  no score, no timer. The finished page lives only in this view's state: nothing is saved or sent.
//
//  The line art is ours, drawn here in code in a paper cut-out style (`ColouringArt`): simple shapes,
//  no photos, no people. Regions are drawn back to front in the page's order, so the topmost part
//  under a finger is the one that gets painted.
//

import SwiftUI

struct ColouringView: View {
    let model: KidsAppModel
    let step: AdventureStep

    @State private var game: ColouringGame?
    @State private var finished = false
    @State private var speaking: Task<Void, Never>?

    init(model: KidsAppModel, step: AdventureStep) {
        self.model = model
        self.step = step
        let built = model.pack.flatMap { KidsColouring.game(step: step, pack: $0, band: model.playBand) }
        _game = State(initialValue: built)
    }

    var body: some View {
        VStack(spacing: 16) {
            if let game {
                canvas(game)
                    .padding(.horizontal, 16)
                palette(game)
                doneButton(game)
            }
            Spacer(minLength: 0)
        }
        .padding(.top, 8)
        .animation(.easeInOut(duration: 0.25), value: game)
        .task {
            if game == nil { await end() }
        }
        .onChange(of: game?.isComplete ?? false) { _, complete in
            guard complete else { return }
            Task {
                await model.pause(0.8)
                await end()
            }
        }
        .onDisappear { speaking?.cancel() }
    }

    // MARK: The picture

    private func canvas(_ game: ColouringGame) -> some View {
        ZStack {
            ForEach(game.page.regions) { region in
                regionView(region, game: game)
            }
            ColouringDecor(pageId: game.page.id)
                .stroke(KidsStyle.ink.opacity(0.85), style: StrokeStyle(lineWidth: 3, lineCap: .round, lineJoin: .round))
                .allowsHitTesting(false)
            if finished {
                FoxView(pose: .cheer, size: 96, bobbing: false)
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomTrailing)
                    .padding(8)
                    .transition(.scale.combined(with: .opacity))
            }
        }
        .aspectRatio(1, contentMode: .fit)
        .clipShape(RoundedRectangle(cornerRadius: KidsStyle.corner, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: KidsStyle.corner, style: .continuous)
                .strokeBorder(Color.white, lineWidth: 6)
        )
        .shadow(color: KidsStyle.ink.opacity(0.18), radius: 10, y: 5)
        .accessibilityElement(children: .contain)
        .accessibilityLabel(game.page.title)
    }

    private func regionView(_ region: ColouringRegion, game: ColouringGame) -> some View {
        let shape = ColouringRegionShape(pageId: game.page.id, regionId: region.id)
        let colour = game.colour(of: region.id)
        return shape
            .fill(colour.flatMap(KidsColouring.swatch(for:)).map(Self.color) ?? KidsStyle.card)
            .overlay(shape.stroke(KidsStyle.ink, style: StrokeStyle(lineWidth: 3, lineJoin: .round)))
            .contentShape(shape)
            .onTapGesture { paint(region) }
            .accessibilityElement()
            .accessibilityLabel(regionLabel(region, game: game, colour: colour))
            .accessibilityAddTraits(.isButton)
    }

    private func regionLabel(_ region: ColouringRegion, game: ColouringGame, colour: KidsWord?) -> String {
        let name = game.objects[region.id]?.english ?? region.id
        guard let colour else { return "\(name), not coloured yet" }
        return "\(name), \(colour.english)"
    }

    // MARK: The palette (colour words from the pack)

    private func palette(_ game: ColouringGame) -> some View {
        FlowLayout(spacing: 12) {
            ForEach(game.palette) { word in
                swatch(word, selected: word.id == game.selectedColourId)
            }
        }
        .padding(.horizontal, 16)
    }

    private func swatch(_ word: KidsWord, selected: Bool) -> some View {
        let rgb = KidsColouring.swatch(for: word) ?? KidsRGB(1, 1, 1)
        return Button {
            choose(word)
        } label: {
            VStack(spacing: 4) {
                Circle()
                    .fill(Self.color(rgb))
                    .frame(width: KidsStyle.minTap, height: KidsStyle.minTap)
                    .overlay(Circle().strokeBorder(KidsStyle.ink.opacity(0.35), lineWidth: 2))
                    .overlay(Circle().strokeBorder(selected ? KidsStyle.accent : Color.clear, lineWidth: 5).padding(-6))
                    .scaleEffect(selected ? 1.1 : 1)
                ReaderText(text: word.target, band: model.playBand, font: KidsStyle.caption)
            }
            .padding(6)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Colour: \(word.english)")
        .accessibilityAddTraits(selected ? .isSelected : [])
    }

    private func doneButton(_ game: ColouringGame) -> some View {
        Button {
            Task { await end() }
        } label: {
            Label("All done!", systemImage: "checkmark")
                .font(KidsStyle.body)
        }
        .buttonStyle(KidsButtonStyle(color: KidsStyle.leaf))
        .disabled(game.filledCount == 0 || finished)
        .opacity(game.filledCount == 0 ? 0.5 : 1)
        .accessibilityLabel("All done")
    }

    // MARK: Actions

    private func choose(_ word: KidsWord) {
        guard !finished, game?.select(colourId: word.id) != nil else { return }
        say { await model.sayWord(word) }
    }

    private func paint(_ region: ColouringRegion) {
        guard !finished, let fill = game?.fill(regionId: region.id) else { return }
        say {
            // The thing, then the colour: two separate pack words, never one generated phrase.
            if let object = fill.object {
                await model.sayWord(object)
                await model.pause(0.15)
            }
            if !Task.isCancelled { await model.sayWord(fill.colour) }
        }
    }

    private func say(_ work: @escaping @Sendable @MainActor () async -> Void) {
        speaking?.cancel()
        speaking = Task { await work() }
    }

    private func end() async {
        guard !finished else { return }
        finished = true
        speaking?.cancel()
        let evidence = game?.evidence(day: model.today) ?? []
        await model.finishGame(step, evidence: evidence, line: "colouring.done")
    }

    private static func color(_ rgb: KidsRGB) -> Color {
        Color(red: rgb.red, green: rgb.green, blue: rgb.blue)
    }
}

// MARK: - The line art (our own, simple shapes in a unit square)

/// One fillable part of a page.
nonisolated struct ColouringRegionShape: Shape {
    let pageId: String
    let regionId: String

    func path(in rect: CGRect) -> Path {
        ColouringArt.region(pageId: pageId, regionId: regionId, in: rect)
    }
}

/// Lines drawn on top of a page that are not parts to colour (stems, window bars, an eye).
nonisolated struct ColouringDecor: Shape {
    let pageId: String

    func path(in rect: CGRect) -> Path {
        ColouringArt.decor(pageId: pageId, in: rect)
    }
}

/// Pages are drawn in a 0…1 square scaled to the canvas. Unknown ids draw nothing.
nonisolated enum ColouringArt {
    fileprivate nonisolated struct Pen {
        let rect: CGRect
        func p(_ x: CGFloat, _ y: CGFloat) -> CGPoint {
            CGPoint(x: rect.minX + x * rect.width, y: rect.minY + y * rect.height)
        }
        func r(_ x: CGFloat, _ y: CGFloat, _ w: CGFloat, _ h: CGFloat) -> CGRect {
            CGRect(x: rect.minX + x * rect.width, y: rect.minY + y * rect.height, width: w * rect.width, height: h * rect.height)
        }
        func circle(_ x: CGFloat, _ y: CGFloat, _ radius: CGFloat) -> CGRect {
            r(x - radius, y - radius, radius * 2, radius * 2)
        }
        func polygon(_ points: [(CGFloat, CGFloat)]) -> Path {
            var path = Path()
            path.addLines(points.map { p($0.0, $0.1) })
            path.closeSubpath()
            return path
        }
        /// A rectangle from `top` down to the bottom of the page, whose top edge is a soft wave.
        func ground(top: CGFloat, wave: CGFloat, bumps: Int = 2) -> Path {
            var path = Path()
            path.move(to: p(0, top))
            let step = 1 / CGFloat(bumps)
            for i in 0..<bumps {
                let x0 = CGFloat(i) * step
                path.addQuadCurve(to: p(x0 + step, top), control: p(x0 + step / 2, top - wave))
            }
            path.addLine(to: p(1, 1))
            path.addLine(to: p(0, 1))
            path.closeSubpath()
            return path
        }
        /// A sun disc with short triangular rays.
        func sun(_ x: CGFloat, _ y: CGFloat, _ radius: CGFloat) -> Path {
            var path = Path(ellipseIn: circle(x, y, radius))
            for i in 0..<8 {
                let a = CGFloat(i) * .pi / 4
                let tip = p(x + cos(a) * radius * 1.6, y + sin(a) * radius * 1.6)
                let left = p(x + cos(a - 0.22) * radius * 1.15, y + sin(a - 0.22) * radius * 1.15)
                let right = p(x + cos(a + 0.22) * radius * 1.15, y + sin(a + 0.22) * radius * 1.15)
                path.addLines([left, tip, right])
                path.closeSubpath()
            }
            return path
        }
        /// Five round petals and a middle.
        func flower(_ x: CGFloat, _ y: CGFloat, _ size: CGFloat) -> Path {
            var path = Path()
            for i in 0..<5 {
                let a = CGFloat(i) * 2 * .pi / 5 - .pi / 2
                path.addEllipse(in: circle(x + cos(a) * size, y + sin(a) * size, size * 0.8))
            }
            path.addEllipse(in: circle(x, y, size * 0.6))
            return path
        }
        /// A fish body facing left with a tail on the right.
        func fish(_ x: CGFloat, _ y: CGFloat, _ w: CGFloat, _ h: CGFloat) -> Path {
            var path = Path(ellipseIn: r(x - w / 2, y - h / 2, w, h))
            path.move(to: p(x + w * 0.42, y))
            path.addLine(to: p(x + w * 0.78, y - h * 0.55))
            path.addLine(to: p(x + w * 0.78, y + h * 0.55))
            path.closeSubpath()
            return path
        }
    }

    static func region(pageId: String, regionId: String, in rect: CGRect) -> Path {
        let pen = Pen(rect: rect)
        switch (pageId, regionId) {
        // A sunny garden
        case ("garden", "sky"): return Path(pen.r(0, 0, 1, 0.66))
        case ("garden", "grass"): return pen.ground(top: 0.64, wave: 0.06)
        case ("garden", "sun"): return pen.sun(0.2, 0.2, 0.09)
        case ("garden", "cloud"): return cloud(pen, x: 0.62, y: 0.2, scale: 1)
        case ("garden", "flowerLeft"): return pen.flower(0.3, 0.68, 0.055)
        case ("garden", "flowerRight"): return pen.flower(0.72, 0.74, 0.055)
        // A little house
        case ("house", "sky"): return Path(pen.r(0, 0, 1, 0.74))
        case ("house", "grass"): return pen.ground(top: 0.8, wave: 0.04, bumps: 3)
        case ("house", "sun"): return pen.sun(0.84, 0.16, 0.07)
        case ("house", "walls"): return Path(pen.r(0.22, 0.44, 0.5, 0.42))
        case ("house", "roof"): return pen.polygon([(0.15, 0.46), (0.47, 0.16), (0.79, 0.46)])
        case ("house", "door"):
            return Path(roundedRect: pen.r(0.41, 0.62, 0.13, 0.24), cornerSize: CGSize(width: rect.width * 0.03, height: rect.width * 0.03))
        case ("house", "window"):
            var path = Path(pen.r(0.27, 0.52, 0.1, 0.1))
            path.addRect(pen.r(0.58, 0.52, 0.1, 0.1))
            return path
        // A day at the sea
        case ("seaside", "sky"): return Path(pen.r(0, 0, 1, 0.56))
        case ("seaside", "sun"): return pen.sun(0.18, 0.16, 0.07)
        case ("seaside", "sea"): return pen.ground(top: 0.54, wave: 0.04, bumps: 4)
        case ("seaside", "sand"): return pen.ground(top: 0.82, wave: -0.05)
        case ("seaside", "hull"): return pen.polygon([(0.28, 0.48), (0.66, 0.48), (0.58, 0.6), (0.35, 0.6)])
        case ("seaside", "sail"): return pen.polygon([(0.47, 0.16), (0.47, 0.45), (0.64, 0.45)])
        case ("seaside", "fish"): return pen.fish(0.6, 0.7, 0.14, 0.07)
        // A fish bowl
        case ("fishBowl", "wall"): return Path(pen.r(0, 0, 1, 0.74))
        case ("fishBowl", "table"): return Path(pen.r(0, 0.72, 1, 0.28))
        case ("fishBowl", "water"): return Path(ellipseIn: pen.r(0.2, 0.22, 0.6, 0.56))
        case ("fishBowl", "plant"):
            var path = Path()
            for (x, top) in [(0.36 as CGFloat, 0.5 as CGFloat), (0.43, 0.56), (0.5, 0.52)] {
                path.move(to: pen.p(x - 0.03, 0.75))
                path.addQuadCurve(to: pen.p(x, top), control: pen.p(x - 0.06, (0.75 + top) / 2))
                path.addQuadCurve(to: pen.p(x + 0.03, 0.75), control: pen.p(x + 0.04, (0.75 + top) / 2))
                path.closeSubpath()
            }
            return path
        case ("fishBowl", "fish"): return pen.fish(0.58, 0.44, 0.17, 0.1)
        default: return Path()
        }
    }

    static func decor(pageId: String, in rect: CGRect) -> Path {
        let pen = Pen(rect: rect)
        var path = Path()
        switch pageId {
        case "garden":
            for (x, y) in [(0.3 as CGFloat, 0.68 as CGFloat), (0.72, 0.74)] {
                path.move(to: pen.p(x, y + 0.1))
                path.addQuadCurve(to: pen.p(x, 0.98), control: pen.p(x + 0.03, 0.9))
            }
        case "house":
            for x in [0.27 as CGFloat, 0.58] {
                path.move(to: pen.p(x + 0.05, 0.52))
                path.addLine(to: pen.p(x + 0.05, 0.62))
                path.move(to: pen.p(x, 0.57))
                path.addLine(to: pen.p(x + 0.1, 0.57))
            }
            path.addEllipse(in: pen.circle(0.51, 0.75, 0.008))
        case "seaside":
            path.move(to: pen.p(0.46, 0.14))
            path.addLine(to: pen.p(0.46, 0.48))
            path.addEllipse(in: pen.circle(0.565, 0.69, 0.007))
        case "fishBowl":
            path.addEllipse(in: pen.r(0.33, 0.19, 0.34, 0.06))
            path.addEllipse(in: pen.circle(0.53, 0.43, 0.008))
            for (x, y, s) in [(0.46 as CGFloat, 0.36 as CGFloat, 0.015 as CGFloat), (0.43, 0.3, 0.011), (0.45, 0.26, 0.008)] {
                path.addEllipse(in: pen.circle(x, y, s))
            }
        default:
            break
        }
        return path
    }

    /// A puffy cloud outline (one closed curve, so its outline has no inner lines).
    fileprivate static func cloud(_ pen: Pen, x: CGFloat, y: CGFloat, scale s: CGFloat) -> Path {
        var path = Path()
        path.move(to: pen.p(x - 0.16 * s, y + 0.08 * s))
        path.addQuadCurve(to: pen.p(x - 0.09 * s, y - 0.03 * s), control: pen.p(x - 0.2 * s, y - 0.04 * s))
        path.addQuadCurve(to: pen.p(x + 0.06 * s, y - 0.06 * s), control: pen.p(x - 0.02 * s, y - 0.14 * s))
        path.addQuadCurve(to: pen.p(x + 0.16 * s, y + 0.02 * s), control: pen.p(x + 0.17 * s, y - 0.1 * s))
        path.addQuadCurve(to: pen.p(x + 0.14 * s, y + 0.08 * s), control: pen.p(x + 0.22 * s, y + 0.07 * s))
        path.closeSubpath()
        return path
    }
}
