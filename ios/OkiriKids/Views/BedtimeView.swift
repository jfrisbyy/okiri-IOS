//
//  BedtimeView.swift
//  OkiriKids
//
//  Bedtime (docs/okiri-kids-spec.md §5.7), started by a grown-up from the parent area: a dimmed,
//  slow screen; one song or tale read slowly in the target language; no games, no rewards, no
//  sounds after it ends. The fox curls up to sleep at the end. A sleep timer (about 10 minutes)
//  makes sure everything is quiet after that, whatever happens. The play clock does not run here.
//

import SwiftUI

struct BedtimeView: View {
    let model: KidsAppModel
    let rhymeId: String?

    @Environment(\.dismiss) private var dismiss
    @State private var rhyme: KidsRhyme?
    @State private var current: Int?
    @State private var asleep = false
    @State private var quiet = false

    /// After this, the screen stays quiet whatever happens.
    private static let sleepTimerSeconds: Double = 10 * 60

    var body: some View {
        ZStack {
            LinearGradient(colors: [KidsStyle.night, Color.black], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            VStack(spacing: 24) {
                HStack {
                    Spacer()
                    Button {
                        model.audio.stop()
                        dismiss()
                    } label: {
                        Image(systemName: "xmark")
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundStyle(Color.white.opacity(0.35))
                            .frame(width: KidsStyle.minTap, height: KidsStyle.minTap)
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("Close bedtime")
                }
                .padding(.horizontal, 12)
                if asleep {
                    Spacer()
                    FoxView(pose: .sleep, size: 220)
                        .opacity(quiet ? 0.45 : 0.75)
                    Spacer()
                } else if let rhyme {
                    lines(rhyme)
                    FoxView(pose: .wink, size: 110, bobbing: false)
                        .opacity(0.6)
                        .padding(.bottom, 24)
                } else {
                    Spacer()
                    FoxView(pose: .sleep, size: 200)
                        .opacity(0.6)
                    Spacer()
                }
            }
        }
        .statusBarHidden()
        .animation(.easeInOut(duration: 3), value: asleep)
        .animation(.easeInOut(duration: 2), value: quiet)
        .task { await bedtime() }
        .task { await sleepTimer() }
        .onAppear { model.pauseClock() }
        .onDisappear {
            model.audio.stop()
            if model.isGameShowing { model.resumeClock() }
        }
    }

    private func lines(_ rhyme: KidsRhyme) -> some View {
        ScrollViewReader { proxy in
            ScrollView {
                VStack(spacing: 18) {
                    Text(rhyme.title)
                        .font(KidsStyle.heading)
                        .foregroundStyle(KidsStyle.sun.opacity(0.6))
                        .multilineTextAlignment(.center)
                        .padding(.bottom, 8)
                    ForEach(Array(rhyme.lines.enumerated()), id: \.offset) { i, line in
                        Text(line.text)
                            .font(KidsStyle.body)
                            .foregroundStyle(Color.white.opacity(current == i ? 0.85 : 0.35))
                            .multilineTextAlignment(.center)
                            .frame(maxWidth: .infinity)
                            .id(i)
                    }
                }
                .padding(24)
            }
            .onChange(of: current) { _, line in
                guard let line else { return }
                withAnimation(.easeInOut(duration: 1.2)) { proxy.scrollTo(line, anchor: .center) }
            }
        }
        .animation(.easeInOut(duration: 1.2), value: current)
    }

    // MARK: Flow

    private func bedtime() async {
        let language = model.activeProfile?.language ?? model.profiles.first?.language
            ?? model.pack?.language ?? KidsAppModel.availableLanguages.first?.code ?? "en"
        let pack = (model.pack?.language == language) ? model.pack : KidsAppModel.bundledPack(language)
        let band = model.activeProfile?.band ?? model.profiles.first?.band ?? .early
        let chosen = Self.pick(rhymeId, in: pack, band: band)
        rhyme = chosen
        guard let chosen else {
            asleep = true
            return
        }
        await model.pause(2.0)
        if quiet || Task.isCancelled { return }
        await model.perform(chosen, language: language, slow: true, lineGap: 1.2) { current = $0 }
        if Task.isCancelled { return }
        await model.pause(1.5)
        asleep = true
    }

    private func sleepTimer() async {
        try? await Task.sleep(for: .seconds(Self.sleepTimerSeconds))
        if Task.isCancelled { return }
        model.audio.stop()
        asleep = true
        quiet = true
    }

    /// The asked-for rhyme; else a tale, else a song, that suits the child's band.
    private static func pick(_ id: String?, in pack: KidsContentPack?, band: KidsAgeBand) -> KidsRhyme? {
        guard let pack else { return nil }
        if let id, let r = pack.rhyme(id: id) { return r }
        let fitting = pack.fitting(band).rhymes
        return fitting.first { $0.kind == KidsTuning.storyKind } ?? fitting.first ?? pack.rhymes.first
    }
}
