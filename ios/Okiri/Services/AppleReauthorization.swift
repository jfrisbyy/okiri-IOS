//
//  AppleReauthorization.swift
//  Okiri
//
//  AS-1b: before deleting a Sign in with Apple account, the learner sees Apple's sheet once more so
//  the app gets a fresh authorization code; the server exchanges it and revokes the token
//  (`_shared/apple_auth.ts`, App Store 5.1.1(v)). Cancelling returns nil and deletion goes ahead
//  without revocation (docs/app-store-submission-kit.md §5.5 step 4).
//
//  Uses AuthenticationServices and Supabase, so it is outside the Linux harness (parse-checked only);
//  the decisions it feeds are in `AccountDeletionFlow`.
//

import Foundation
import AuthenticationServices
import UIKit
import Supabase

@MainActor
final class AppleReauthorizer: NSObject, ASAuthorizationControllerDelegate, ASAuthorizationControllerPresentationContextProviding {
    private var continuation: CheckedContinuation<String?, Never>?
    private var controller: ASAuthorizationController?

    /// Shows Apple's sheet and returns the new authorization code, or nil when cancelled or unavailable.
    func authorizationCode() async -> String? {
        await withCheckedContinuation { (continuation: CheckedContinuation<String?, Never>) in
            self.continuation = continuation
            let request = ASAuthorizationAppleIDProvider().createRequest()
            request.requestedScopes = []
            let controller = ASAuthorizationController(authorizationRequests: [request])
            controller.delegate = self
            controller.presentationContextProvider = self
            self.controller = controller
            controller.performRequests()
        }
    }

    private func finish(_ code: String?) {
        continuation?.resume(returning: code)
        continuation = nil
        controller = nil
    }

    nonisolated func authorizationController(controller: ASAuthorizationController,
                                             didCompleteWithAuthorization authorization: ASAuthorization) {
        let code = (authorization.credential as? ASAuthorizationAppleIDCredential)?.authorizationCode
            .flatMap { String(data: $0, encoding: .utf8) }
        Task { @MainActor in self.finish(code) }
    }

    nonisolated func authorizationController(controller: ASAuthorizationController, didCompleteWithError error: Error) {
        Task { @MainActor in self.finish(nil) }
    }

    nonisolated func presentationAnchor(for controller: ASAuthorizationController) -> ASPresentationAnchor {
        MainActor.assumeIsolated {
            let scenes = UIApplication.shared.connectedScenes.compactMap { $0 as? UIWindowScene }
            return scenes.flatMap(\.windows).first(where: \.isKeyWindow) ?? ASPresentationAnchor()
        }
    }
}

extension AuthManager {
    /// Whether the signed-in account uses Sign in with Apple (its identities or its provider list).
    var signedInWithApple: Bool {
        guard user != nil, let current = SupabaseManager.client?.auth.currentUser else { return false }
        if current.identities?.contains(where: { $0.provider == "apple" }) == true { return true }
        if current.appMetadata["provider"]?.stringValue == "apple" { return true }
        if case .array(let providers)? = current.appMetadata["providers"] {
            return providers.contains { $0.stringValue == "apple" }
        }
        return false
    }
}
