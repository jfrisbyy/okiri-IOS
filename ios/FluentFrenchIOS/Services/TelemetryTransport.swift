//
//  TelemetryTransport.swift
//  FluentFrenchIOS
//
//  FE-2: the one network call telemetry makes — a batch POSTed to the `events`
//  Edge Function through the shared Supabase client, which attaches the signed-in
//  learner's session token (the server takes the user id from it, never from the
//  body) or the anon key before sign-in. No logic beyond mapping the answer to a
//  `TelemetrySendOutcome`; the queue, retries and privacy rules are `Telemetry`'s,
//  and tests inject their own transport, so they never touch the network.
//

import Foundation
import Supabase

enum TelemetryTransport {
    /// The Edge Function that stores events (backend/supabase/functions/events).
    static let functionName = "events"

    /// Send one batch. An answer means every event in it is done (stored or rejected
    /// by index); a non-2xx status or a network failure maps to retry or discard.
    static func send(_ batch: TelemetryBatch) async -> TelemetrySendOutcome {
        guard let client = SupabaseManager.client else { return .notConfigured }
        do {
            let reply: TelemetryReply = try await client.functions.invoke(
                functionName,
                options: FunctionInvokeOptions(body: batch)
            )
            return .delivered(rejected: reply.rejected.map(\.index))
        } catch FunctionsError.httpError(let code, _) {
            return TelemetrySendOutcome.forHTTPStatus(code)
        } catch {
            return .retryLater
        }
    }
}
