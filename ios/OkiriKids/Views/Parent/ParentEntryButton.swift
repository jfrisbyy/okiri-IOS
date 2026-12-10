//
//  ParentEntryButton.swift
//  OkiriKids
//
//  The way into the grown-ups area (docs/okiri-kids-spec.md §1.2, §5.9). A small, low-key icon in the
//  child's screens; `prominent` is the larger labelled button for first run. Tapping it opens the
//  parental gate full screen; passing the gate shows the parent area in the same cover, so there is
//  never a moment where the child sees the area without the gate.
//

import SwiftUI

struct ParentEntryButton: View {
    let model: KidsAppModel
    var prominent: Bool = false

    @State private var isOpen = false

    var body: some View {
        Button {
            isOpen = true
        } label: {
            if prominent {
                Label("For grown-ups", systemImage: "lock.fill")
                    .font(.headline)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 12)
                    .background(Capsule().fill(Color.secondary.opacity(0.15)))
            } else {
                Image(systemName: "lock.fill")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .padding(10)
                    .background(Circle().fill(Color.secondary.opacity(0.12)))
            }
        }
        .buttonStyle(.plain)
        .accessibilityLabel("For grown-ups")
        .fullScreenCover(isPresented: $isOpen) {
            ParentFlowView(model: model) { isOpen = false }
        }
    }
}

/// Gate first, then the parent area, inside one full-screen cover.
private struct ParentFlowView: View {
    let model: KidsAppModel
    let close: () -> Void

    @State private var passed = false

    var body: some View {
        Group {
            if passed {
                ParentAreaView(model: model, onClose: close)
            } else {
                ParentGateView(model: model, onPass: { passed = true }, onCancel: close)
            }
        }
        .onAppear {
            // The play clock only counts while a game is on screen.
            model.pauseClock()
        }
        .onDisappear {
            model.audio.stop()
            if let phase = model.session?.phase, case .playing = phase {
                model.resumeClock()
            }
            // Settings a parent just changed reach the family account straight away (only once linked).
            model.sync.syncIfDue(force: true)
        }
    }
}
