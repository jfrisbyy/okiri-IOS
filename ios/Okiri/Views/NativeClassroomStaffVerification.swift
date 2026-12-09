import Foundation
import Supabase
import SwiftUI

struct NativeClassroomStaffVerification: View {
    let accountID: String?
    let onVerified: () -> Void
    @Environment(\.dismiss) private var dismiss
    @State private var factors: [Factor] = []
    @State private var factorID: String?
    @State private var code = ""
    @State private var loading = true
    @State private var verification: Task<Void, Never>?
    @State private var error: String?

    var body: some View {
        NavigationStack {
            Form {
                if loading {
                    ProgressView("Checking authenticator access")
                } else if factors.isEmpty {
                    Text("A verified authenticator is required for school staff access.")
                } else {
                    if factors.count > 1 {
                        Picker("Authenticator", selection: $factorID) {
                            ForEach(Array(factors.enumerated()), id: \.element.id) { index, factor in
                                Text(factor.friendlyName ?? "Authenticator \(index + 1)").tag(Optional(factor.id))
                            }
                        }
                    }
                    TextField("Six-digit authenticator code", text: $code)
                        .textContentType(.oneTimeCode)
                        .keyboardType(.numberPad)
                        .accessibilityIdentifier("class.staff.verification.code")
                    Button("Verify") {
                        verification = Task { await verify() }
                    }
                    .disabled(code.count != 6 || !code.utf8.allSatisfy({ (48...57).contains($0) }) || verification != nil)
                    if verification != nil { ProgressView() }
                }
                if let error { Text(error).foregroundStyle(.secondary) }
            }
            .navigationTitle("Verify staff access")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Close") { dismiss() } }
            }
        }
        .task { await loadFactors() }
        .onDisappear {
            verification?.cancel()
            code = ""
        }
    }

    private func loadFactors() async {
        defer { loading = false }
        guard let auth = SupabaseManager.client?.auth,
              let accountID, (try? await auth.session.user.id.uuidString) == accountID else { return }
        do {
            let response = try await auth.mfa.listFactors()
            try Task.checkCancellation()
            factors = response.totp
            factorID = factors.first?.id
        } catch is CancellationError {
        } catch {
            self.error = "Authenticator access could not be checked. Close and try again."
        }
    }

    private func verify() async {
        defer { verification = nil }
        guard let auth = SupabaseManager.client?.auth, let factorID,
              let accountID, (try? await auth.session.user.id.uuidString) == accountID else { return }
        error = nil
        do {
            try Task.checkCancellation()
            let session = try await auth.mfa.challengeAndVerify(params: .init(factorId: factorID, code: code))
            try Task.checkCancellation()
            guard session.user.id.uuidString == accountID else { return }
            onVerified()
        } catch is CancellationError {
        } catch {
            self.error = "Verification failed. Enter a current code from your authenticator."
        }
    }
}
