import Foundation
import SwiftUI

struct NativeClassroomFeed: View {
    let membership: FeedClassMembership
    let grant: WorkspaceGrant
    let onProgress: () -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Space.lg) {
                Image(systemName: "graduationcap")
                    .font(.title)
                    .accessibilityHidden(true)
                Text(membership.title)
                    .font(.largeTitle.weight(.semibold))
                    .accessibilityAddTraits(.isHeader)
                Text(membership.targetName)
                    .font(.headline)
                Divider()
                Text("Class Library")
                    .font(.title3.weight(.semibold))
                    .accessibilityAddTraits(.isHeader)
                Text("This classroom has no verified media available here.")
                    .foregroundStyle(Theme.feedForest)
                Button("My class progress", action: onProgress)
                    .font(.body.weight(.semibold))
                    .frame(minHeight: 44)
            }
            .padding(.horizontal, Space.xxl)
            .padding(.top, 84)
            .padding(.bottom, Space.xl)
            .frame(maxWidth: 600, alignment: .leading)
            .frame(maxWidth: .infinity)
        }
        .foregroundStyle(Theme.feedInk)
        .tint(Theme.feedForest)
        .background(Theme.feedPaper.ignoresSafeArea())
        .accessibilityIdentifier("home.classroom")
    }
}

struct NativeClassProgressView: View {
    let membership: FeedClassMembership
    let grant: WorkspaceGrant
    @Environment(\.dismiss) private var dismiss
    @Environment(\.scenePhase) private var scenePhase
    @State private var status: Status = .loading
    @State private var retry = 0

    private enum Status {
        case loading, ready(FeedClassProgress, WorkspaceGrant), unavailable
    }

    private var currentStatus: Status {
        guard membership.permits(grant) else { return .unavailable }
        if scenePhase != .active { return .loading }
        if case .ready(_, let authorized) = status, authorized != grant { return .loading }
        return status
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: Space.lg) {
                    Text(membership.title)
                        .font(.title2.weight(.semibold))
                        .accessibilityAddTraits(.isHeader)
                    Text(membership.targetName)
                        .font(.headline)
                    switch currentStatus {
                    case .loading:
                        ProgressView("Checking class progress")
                    case .ready(let progress, _):
                        LabeledContent("Assignments", value: progress.assignments.formatted())
                        LabeledContent("Completed", value: progress.completedAssignments.formatted())
                        LabeledContent("Attempts in the last 7 days", value: progress.attempts.formatted())
                    case .unavailable:
                        Text("Class progress is unavailable. Check your enrollment and try again.")
                        Button("Retry") { retry += 1 }
                            .frame(minHeight: 44)
                    }
                }
                .padding(Space.xl)
                .frame(maxWidth: 600, alignment: .leading)
                .frame(maxWidth: .infinity)
            }
            .navigationTitle("My class progress")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Close") { dismiss() }
                }
            }
            .foregroundStyle(Theme.feedInk)
            .tint(Theme.feedForest)
            .background(Theme.feedPaper.ignoresSafeArea())
            .preferredColorScheme(.light)
        }
        .task(id: LoadTrigger(phase: scenePhase, retry: retry, grant: grant)) {
            if scenePhase == .active { await load() }
            else { status = .loading }
        }
        .task(id: grant) {
            do {
                try await Task.sleep(for: .seconds(max(0, grant.expiresAt.timeIntervalSinceNow)))
            } catch {
                return
            }
            status = .unavailable
        }
    }

    private struct LoadTrigger: Equatable {
        let phase: ScenePhase
        let retry: Int
        let grant: WorkspaceGrant
    }

    private func load() async {
        guard scenePhase == .active, membership.permits(grant) else {
            status = .unavailable
            return
        }
        status = .loading
        let progress = await FeedClassroomClient().progress(for: membership, grant: grant)
        guard !Task.isCancelled, scenePhase == .active, membership.permits(grant) else { return }
        status = progress.map { .ready($0, grant) } ?? .unavailable
    }
}
