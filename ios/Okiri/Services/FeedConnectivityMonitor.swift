//
//  FeedConnectivityMonitor.swift
//  Okiri
//
//  Context signals (wave 4): the connection as the feed reads it — unmetered, metered
//  (cellular), constrained (Low Data Mode) or offline — from the system's network path.
//  Only this coarse label is used (`FeedConnectivity`); nothing leaves the device.
//

import Foundation
import Network
import Observation

@MainActor
@Observable
final class FeedConnectivityMonitor {
    static let shared = FeedConnectivityMonitor()

    private(set) var connectivity: FeedConnectivity = .unknown
    private let monitor = NWPathMonitor()
    private var started = false

    private init() {}

    /// Start observing (idempotent); the first reading is the current path.
    func start() {
        guard !started else { return }
        started = true
        connectivity = Self.label(monitor.currentPath)
        monitor.pathUpdateHandler = { path in
            let label = FeedConnectivityMonitor.label(path)
            Task { @MainActor in FeedConnectivityMonitor.shared.connectivity = label }
        }
        monitor.start(queue: DispatchQueue(label: "ff.feed-connectivity"))
    }

    nonisolated static func label(_ path: NWPath) -> FeedConnectivity {
        guard path.status == .satisfied else { return .offline }
        if path.isConstrained { return .constrained }
        return path.isExpensive ? .metered : .unmetered
    }
}
