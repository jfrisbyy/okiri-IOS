import Foundation
import SwiftUI
import UIKit

struct LiveClassRoom: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.scenePhase) private var scenePhase
    @State private var model: LiveClassRoomModel
    @State private var endConfirmation = false
    @State private var answerRevision = 0
    @State private var hostAction: HostAction?
    @State private var announcedPairing = false
    let title: String
    let showsCountdown: Bool

    private struct HostActionTrigger: Equatable {
        let id: UUID?
        let active: Bool
    }

    private struct HostAction: Equatable, Identifiable {
        let id = UUID()
        let action: String
    }

    init(scope: LiveClassScope, sessionID: UUID, title: String, showsCountdown: Bool = true) {
        self.title = title
        self.showsCountdown = showsCountdown
        _model = State(initialValue: LiveClassRoomModel(scope: scope, sessionID: sessionID))
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    if let state = model.state, scenePhase == .active {
                        activity(state)
                        if model.scope.role == .host { hostControls(state) }
                    } else {
                        ProgressView(model.polling ? "Checking for updates" : "Connecting to live class")
                    }
                    if let status = model.status {
                        Text(status).foregroundStyle(.secondary)
                    }
                }
                .frame(maxWidth: 600, alignment: .leading)
                .padding(24)
                .frame(maxWidth: .infinity)
            }
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(model.scope.role == .host ? "Back" : "Leave") { dismiss() }
                        .keyboardShortcut(.cancelAction)
                        .accessibilityIdentifier("live-class-leave")
                }
            }
            .confirmationDialog("End live class?", isPresented: $endConfirmation, titleVisibility: .visible) {
                Button("End live class", role: .destructive) { hostAction = HostAction(action: "end") }
            }
        }
        .task(id: scenePhase) {
            if scenePhase == .active { await model.follow() }
            else {
                hostAction = nil
                model.suspend()
            }
        }
        .task(id: answerRevision) {
            if scenePhase == .active { await model.deliverPendingAnswer() }
        }
        .task(id: HostActionTrigger(id: hostAction?.id, active: scenePhase == .active)) {
            guard let hostAction, scenePhase == .active else { return }
            switch hostAction.action {
            case "pair": await model.pairDisplay()
            case "retry": await model.retryHostCommand()
            default: await model.command(hostAction.action)
            }
        }
        .onChange(of: model.retired) { _, retired in
            if retired { dismiss() }
        }
    }

    @ViewBuilder private func activity(_ state: LiveClassSnapshot) -> some View {
        if let step = state.step {
            Text(step.kind.title).font(.headline)
            if step.unavailable == true {
                ContentUnavailableView("Card unavailable", systemImage: "rectangle.slash")
            } else {
                if let prompt = step.prompt {
                    Text(prompt).font(.largeTitle.bold()).accessibilityAddTraits(.isHeader)
                }
                if let caption = step.caption, !caption.isEmpty {
                    Text(caption).font(.title3)
                }
                if state.phase == .open {
                    TimelineView(.periodic(from: .now, by: 1)) { _ in
                        if showsCountdown, step.showCountdown != false, let seconds = model.secondsRemaining {
                            Text(seconds == 0 ? "Answer window closed" : "\(seconds) seconds left")
                                .font(.headline.monospacedDigit())
                        }
                        choices(state)
                    }
                } else {
                    choices(state)
                }
                if state.phase == .closed { Text("Answers are closed. Waiting for the reveal.") }
                if state.phase == .revealed, let learner = state.learner, step.kind.checksAnswer {
                    LabeledContent("Your points", value: learner.points.formatted())
                    if let rank = learner.rank { LabeledContent("Your rank", value: rank.formatted()) }
                }
                if state.phase == .revealed, let board = state.board {
                    Text(board.mode == "teams" ? "Team standings" : "Top players").font(.headline)
                    ForEach(Array(board.leaders.enumerated()), id: \.offset) { _, leader in
                        LabeledContent("\(leader.rank). \(leader.name)", value: "\(leader.points) points")
                    }
                }
            }
        } else {
            Text("Waiting for the next activity").font(.title2.bold())
        }
    }

    @ViewBuilder private func choices(_ state: LiveClassSnapshot) -> some View {
        ForEach(model.options) { option in
            if state.role == .student && state.phase == .open && !model.answered {
                Button {
                    model.answer(option)
                    answerRevision += 1
                } label: {
                    Text(option.text).frame(maxWidth: .infinity, alignment: .leading)
                }
                .buttonStyle(.bordered)
                .controlSize(.large)
                .disabled(!model.canAnswer)
            } else if state.phase == .revealed, let result = state.result {
                let count = result.counts[option.id].map { "\($0) \($0 == 1 ? "response" : "responses")" }
                let correctness = result.correctOptionID == option.id ? "Correct answer" : nil
                let details = [count, correctness].compactMap { $0 }.joined(separator: " · ")
                if details.isEmpty { Text(option.text) }
                else { LabeledContent(option.text, value: details) }
            } else {
                Text(option.text)
            }
        }
    }

    @ViewBuilder private func hostControls(_ state: LiveClassSnapshot) -> some View {
        if model.hasPendingHostCommand {
            Button("Retry command") { hostAction = HostAction(action: "retry") }
        } else {
            switch state.phase {
            case .lobby: hostButton("Open activity", action: "open")
            case .open: hostButton("Close answers", action: "close")
            case .closed:
                if state.step?.kind == .card { hostButton("Next activity", action: "advance") }
                else { hostButton("Reveal results", action: "reveal") }
            case .revealed: hostButton("Next activity", action: "advance")
            case .idle, .ended: EmptyView()
            }
        }
        Button("Pair projector") { hostAction = HostAction(action: "pair") }
            .disabled(model.busy)
        if let pair = model.pairing {
            Text("On the projector, open /teacher/live/display on your school’s Okiri site and paste the pairing code.")
            Text("Expires \(pair.expiresAt.formatted(date: .omitted, time: .shortened))").font(.caption)
            Button(announcedPairing ? "Copy code again" : "Copy pairing code") {
                UIPasteboard.general.setItems([["public.utf8-plain-text": "\(model.sessionID.uuidString.lowercased()).\(pair.displayToken)"]],
                                             options: [.localOnly: true, .expirationDate: pair.expiresAt])
                announcedPairing = true
            }
        }
        Button("Disconnect projector") { hostAction = HostAction(action: "revokeDisplay") }
            .disabled(model.busy || model.hasPendingHostCommand)
        Button("End live class", role: .destructive) { endConfirmation = true }
            .disabled(model.busy || model.hasPendingHostCommand)
    }

    private func hostButton(_ label: String, action: String) -> some View {
        Button(label) { hostAction = HostAction(action: action) }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .keyboardShortcut(.defaultAction)
            .disabled(model.busy)
    }
}
