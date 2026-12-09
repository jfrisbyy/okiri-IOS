//
//  ParentGateView.swift
//  OkiriKids
//
//  The Apple-style parental gate (docs/okiri-kids-spec.md §1.2): an adult task from `ParentalGate`
//  answered on our own digit keypad (no system keyboard), a fresh task after a wrong answer, and a
//  calm one-minute pause after three. A pre-reader hears "please ask a grown-up". When a parent PIN
//  is set it is asked for next; with no PIN, the first entry offers to set one (optional).
//

import Foundation
import SwiftUI

struct ParentGateView: View {
    let model: KidsAppModel
    let onPass: () -> Void
    let onCancel: () -> Void

    private enum Stage { case challenge, pin, offerPin, newPin }

    @State private var gate = ParentalGate()
    @State private var stage: Stage = .challenge
    @State private var input = ""
    @State private var message: String?
    @State private var pinFailures = 0
    @AppStorage("kids.parent.pinOffered") private var pinOffered = false

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                switch stage {
                case .challenge: challengeStage
                case .pin: pinStage
                case .offerPin: offerPinStage
                case .newPin:
                    ParentPinSetupView(model: model, onDone: onPass)
                }
            }
            .padding()
            .frame(maxWidth: 420)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close", action: onCancel)
                }
            }
        }
        .onAppear {
            model.audio.say(ParentalGateChallenge.spokenPrompt, language: "en")
        }
        .onDisappear {
            model.audio.stop()
        }
    }

    // MARK: Challenge

    private var challengeStage: some View {
        TimelineView(.periodic(from: .now, by: 1)) { context in
            if gate.isLocked(at: context.date) {
                lockedView
            } else {
                VStack(spacing: 20) {
                    Text("For grown-ups")
                        .font(.title2.bold())
                    Text(gate.challenge.prompt)
                        .font(.title3)
                        .multilineTextAlignment(.center)
                    ParentDigitDisplay(text: input, length: 2, secure: false)
                    if let message {
                        Text(message)
                            .font(.callout)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    ParentDigitKeypad(
                        onDigit: { d in if input.count < 2 { input.append(d) } },
                        onDelete: { if !input.isEmpty { input.removeLast() } },
                        onSubmit: submitChallenge,
                        canSubmit: !input.isEmpty)
                }
            }
        }
    }

    private var lockedView: some View {
        VStack(spacing: 16) {
            Image(systemName: "moon.zzz")
                .font(.system(size: 48))
                .foregroundStyle(.secondary)
            Text("Let's take a short break")
                .font(.title3.bold())
            Text("Please try again in a minute.")
                .foregroundStyle(.secondary)
        }
        .multilineTextAlignment(.center)
    }

    private func submitChallenge() {
        let result = gate.submit(input, at: Date())
        input = ""
        switch result {
        case .passed:
            message = nil
            if model.hasPin {
                stage = .pin
            } else if !pinOffered {
                stage = .offerPin
            } else {
                onPass()
            }
        case .wrong(let attemptsLeft):
            let tries = attemptsLeft == 1 ? "1 try" : "\(attemptsLeft) tries"
            message = "Not quite. Here's a new one (\(tries) left)."
        case .locked:
            message = nil
        }
    }

    // MARK: PIN

    private var pinStage: some View {
        VStack(spacing: 20) {
            Text("Enter your PIN")
                .font(.title2.bold())
            ParentDigitDisplay(text: input, length: KidsTuning.pinLength, secure: true)
            if let message {
                Text(message)
                    .font(.callout)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
            ParentDigitKeypad(
                onDigit: { d in
                    guard input.count < KidsTuning.pinLength else { return }
                    input.append(d)
                    if input.count == KidsTuning.pinLength { checkPin() }
                },
                onDelete: { if !input.isEmpty { input.removeLast() } },
                onSubmit: checkPin,
                canSubmit: input.count == KidsTuning.pinLength)
            Text("Forgot your PIN? Deleting and reinstalling Okiri Kids resets it, along with the progress kept on this device.")
                .font(.footnote)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
    }

    private func checkPin() {
        let ok = model.verifyPin(input)
        input = ""
        if ok {
            message = nil
            onPass()
            return
        }
        pinFailures += 1
        if pinFailures >= KidsTuning.gateMaxFailures {
            // Back to a fresh adult task after a few wrong PINs.
            pinFailures = 0
            gate.newChallenge()
            message = "That PIN didn't match. Please answer a new question first."
            stage = .challenge
        } else {
            message = "That PIN didn't match. Please try again."
        }
    }

    // MARK: First entry: offer a PIN

    private var offerPinStage: some View {
        VStack(spacing: 20) {
            Image(systemName: "lock.shield")
                .font(.system(size: 44))
                .foregroundStyle(.secondary)
            Text("Add a parent PIN?")
                .font(.title2.bold())
            Text("A 4-digit PIN adds a second step before this area opens. It's optional, and you can add or change it later.")
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
            Button("Set a PIN") {
                pinOffered = true
                stage = .newPin
            }
            .buttonStyle(.borderedProminent)
            Button("Not now") {
                pinOffered = true
                onPass()
            }
        }
    }
}

// MARK: - PIN setup (also used from the parent area)

struct ParentPinSetupView: View {
    let model: KidsAppModel
    let onDone: () -> Void

    @State private var first: String?
    @State private var input = ""
    @State private var message: String?

    var body: some View {
        VStack(spacing: 20) {
            Text(first == nil ? "Choose a 4-digit PIN" : "Enter it again to confirm")
                .font(.title2.bold())
                .multilineTextAlignment(.center)
            ParentDigitDisplay(text: input, length: KidsTuning.pinLength, secure: true)
            if let message {
                Text(message)
                    .font(.callout)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
            ParentDigitKeypad(
                onDigit: { d in
                    guard input.count < KidsTuning.pinLength else { return }
                    input.append(d)
                    if input.count == KidsTuning.pinLength { next() }
                },
                onDelete: { if !input.isEmpty { input.removeLast() } },
                onSubmit: next,
                canSubmit: input.count == KidsTuning.pinLength)
            Text("Pick something your children won't guess. The PIN stays on this device.")
                .font(.footnote)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
    }

    private func next() {
        guard input.count == KidsTuning.pinLength else { return }
        if let first {
            if first == input, model.setPin(input) {
                onDone()
            } else {
                message = "The two PINs didn't match. Let's start again."
                self.first = nil
            }
        } else {
            first = input
            message = nil
        }
        input = ""
    }
}

/// A sheet wrapper for setting or changing the PIN from the parent area.
struct ParentPinSheet: View {
    let model: KidsAppModel
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ParentPinSetupView(model: model) { dismiss() }
                .padding()
                .frame(maxWidth: 420)
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Cancel") { dismiss() }
                    }
                }
        }
    }
}

// MARK: - Keypad (no system keyboard, so a child can't type freely)

struct ParentDigitDisplay: View {
    let text: String
    let length: Int
    let secure: Bool

    var body: some View {
        HStack(spacing: 12) {
            ForEach(0..<length, id: \.self) { i in
                ZStack {
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.secondary.opacity(0.4), lineWidth: 1.5)
                        .frame(width: 48, height: 56)
                    Text(character(at: i))
                        .font(.title.monospacedDigit())
                }
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(text.count) of \(length) digits entered")
    }

    private func character(at i: Int) -> String {
        guard i < text.count else { return "" }
        if secure { return "•" }
        return String(Array(text)[i])
    }
}

struct ParentDigitKeypad: View {
    let onDigit: (String) -> Void
    let onDelete: () -> Void
    let onSubmit: () -> Void
    var canSubmit: Bool = true

    private let rows = [["1", "2", "3"], ["4", "5", "6"], ["7", "8", "9"]]

    var body: some View {
        VStack(spacing: 10) {
            ForEach(rows, id: \.self) { row in
                HStack(spacing: 10) {
                    ForEach(row, id: \.self) { d in digitButton(d) }
                }
            }
            HStack(spacing: 10) {
                Button(action: onDelete) {
                    Image(systemName: "delete.left")
                        .font(.title2)
                        .frame(width: 76, height: 56)
                }
                .buttonStyle(.bordered)
                .accessibilityLabel("Delete")
                digitButton("0")
                Button(action: onSubmit) {
                    Text("OK")
                        .font(.title3.bold())
                        .frame(width: 76, height: 56)
                }
                .buttonStyle(.borderedProminent)
                .disabled(!canSubmit)
            }
        }
    }

    private func digitButton(_ d: String) -> some View {
        Button {
            onDigit(d)
        } label: {
            Text(d)
                .font(.title2.monospacedDigit())
                .frame(width: 76, height: 56)
        }
        .buttonStyle(.bordered)
    }
}
