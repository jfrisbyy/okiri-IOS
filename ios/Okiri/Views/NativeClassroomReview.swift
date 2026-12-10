import Foundation
import SwiftUI

struct NativeClassroomControlsView: View {
    let client: ClassroomSocialClient
    let onChange: () -> Void
    @Environment(\.dismiss) private var dismiss
    @State private var form: ClassroomDiscussionPolicy?
    @State private var effective: ClassroomDiscussionPolicy?
    @State private var windowEnabled = false
    @State private var opensAt = Date()
    @State private var closesAt = Date().addingTimeInterval(3_600)
    @State private var status: String?
    @State private var task: Task<Void, Never>?

    private nonisolated struct Settings: Decodable, Sendable {
        let policy: ClassroomDiscussionPolicy
        let configuredPolicy: ClassroomDiscussionPolicy
        let grantId: UUID
    }

    var body: some View {
        NavigationStack {
            Form {
                if let editing = Binding($form) {
                    Section("Student contributions") {
                        Picker("Posting mode", selection: editing.studentPosting) {
                            Text("Off").tag("off")
                            Text("Staff approval").tag("approval")
                            Text("Direct after school checks").tag("direct")
                        }
                        Toggle("Students may start discussions", isOn: editing.studentsMayStart)
                        Toggle("Text", isOn: editing.allowedMedia.text)
                        Toggle("Photos", isOn: editing.allowedMedia.photo)
                        Toggle("Videos", isOn: editing.allowedMedia.video)
                        if let effective {
                            Text("Effective student mode: \(mode(effective.studentPosting)). Text \(availability(effective.allowedMedia.text)), photo \(availability(effective.allowedMedia.photo)), video \(availability(effective.allowedMedia.video)).")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                    Section("Thread controls") {
                        Toggle("Replies", isOn: editing.comments)
                        Toggle("Hide other replies until a learner responds", isOn: bool(editing.hideRepliesUntilResponse, fallback: false))
                        Toggle("Reactions", isOn: bool(editing.reactionsEnabled, fallback: true))
                        Toggle("Show reaction counts to students", isOn: bool(editing.showStudentReactionCounts, fallback: false))
                        LabeledContent("Slow mode seconds") {
                            TextField("Seconds", value: seconds(editing.slowModeSeconds), format: .number)
                                .keyboardType(.numberPad)
                                .multilineTextAlignment(.trailing)
                                .accessibilityLabel("Slow mode seconds")
                        }
                    }
                    Section("Availability") {
                        Toggle("Use a posting window", isOn: $windowEnabled)
                        if windowEnabled {
                            DatePicker("Opens", selection: $opensAt)
                            DatePicker("Closes", selection: $closesAt)
                        }
                        Toggle("Close discussion", isOn: editing.closed)
                        Picker("When closed, visible to", selection: editing.closedRead) {
                            Text("Members").tag("members")
                            Text("Staff").tag("teachers")
                            Text("Nobody").tag("none")
                        }
                    }
                    Button("Save discussion controls") { perform(save) }
                        .disabled(task != nil || windowEnabled && closesAt <= opensAt)
                        .accessibilityIdentifier("class.controls.save")
                } else if status == nil {
                    ProgressView("Checking class controls")
                } else {
                    Button("Retry") { perform(load) }
                }
                if let status { Text(status) }
            }
            .navigationTitle("Discussion controls")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar { ToolbarItem(placement: .cancellationAction) { Button("Close") { dismiss() } } }
        }
        .task { await load() }
        .onDisappear { task?.cancel() }
    }

    private func load() async {
        do {
            let settings: Settings = try await client.discussion("settings")
            guard settings.grantId == client.membership.grantID else { throw ClassroomSocialError.invalidResponse }
            form = settings.configuredPolicy
            effective = settings.policy
            if let window = form?.postingWindow, let opening = ClassroomSocialClient.date(window.opensAt),
               let closing = ClassroomSocialClient.date(window.closesAt) {
                windowEnabled = true
                opensAt = opening
                closesAt = closing
            } else {
                windowEnabled = false
            }
            status = nil
        } catch is CancellationError {
        } catch {
            status = error.localizedDescription
        }
    }

    private func save() async {
        guard var policy = form else { return }
        do {
            let date = ISO8601DateFormatter()
            policy.postingWindow = windowEnabled ? .init(opensAt: date.string(from: opensAt), closesAt: date.string(from: closesAt)) : nil
            let data = try JSONEncoder().encode(policy)
            guard var fields = try JSONSerialization.jsonObject(with: data) as? [String: Any] else {
                throw ClassroomSocialError.invalidResponse
            }
            if !windowEnabled { fields["postingWindow"] = NSNull() }
            let _: ClassroomSocialClient.Ack = try await client.discussion("controls", ["policy": fields])
            await load()
            if status == nil { status = "Controls saved." }
            onChange()
        } catch is CancellationError {
        } catch {
            status = error.localizedDescription
        }
    }

    private func perform(_ work: @escaping () async -> Void) {
        guard task == nil else { return }
        task = Task { defer { task = nil }; await work() }
    }

    private func mode(_ value: String) -> String {
        switch value {
        case "approval": "approval"
        case "direct": "direct"
        default: "off"
        }
    }

    private func availability(_ enabled: Bool) -> String { enabled ? "allowed" : "off" }

    private func bool(_ value: Binding<Bool?>, fallback: Bool) -> Binding<Bool> {
        Binding(get: { value.wrappedValue ?? fallback }, set: { value.wrappedValue = $0 })
    }

    private func seconds(_ value: Binding<Int?>) -> Binding<Int> {
        Binding(get: { value.wrappedValue ?? 0 }, set: { value.wrappedValue = min(86_400, max(0, $0)) })
    }
}

struct NativeClassroomModerationView: View {
    let client: ClassroomSocialClient
    let onChange: () -> Void
    @Environment(\.dismiss) private var dismiss
    @State private var items: [ClassroomModerationQueue.Item]?
    @State private var media: [ClassroomPendingMedia] = []
    @State private var mediaCursor: String?
    @State private var task: Task<Void, Never>?
    @State private var status: String?
    @State private var removeID: UUID?

    var body: some View {
        NavigationStack {
            List {
                if let status { Text(status) }
                Section("Discussion reports and held posts") {
                    if let items {
                        if items.isEmpty { Text("No contributions to review.") }
                        ForEach(items) { item in
                            VStack(alignment: .leading, spacing: Space.sm) {
                                Text(item.state == "held" ? "Held contribution" : "Reported contribution").font(.headline)
                                if let text = item.text { Text(text) }
                                ForEach(Array(item.reports.enumerated()), id: \.offset) { _, report in
                                    Text(report.reason.capitalized).font(.caption)
                                }
                                Button("Approve contribution") {
                                    review(item.id, action: "approve", reason: "consistent_with_class_rules")
                                }
                                .disabled(task != nil)
                                Button("Remove contribution", role: .destructive) { removeID = item.id }
                                    .disabled(task != nil)
                            }
                            .padding(.vertical, Space.xs)
                        }
                    } else if status == nil { ProgressView("Checking moderation queue") }
                }
                Section("Attachments awaiting approval") {
                    if media.isEmpty { Text("No attachments are waiting.") }
                    ForEach(media) { item in
                        VStack(alignment: .leading, spacing: Space.sm) {
                            Text(item.kind == .photo ? "Photo" : "Video").font(.headline)
                            Text(item.description)
                            Button("Approve upload for school checks") {
                                perform {
                                    let _: ClassroomMediaResult = try await client.media("approve", threadID: item.threadId, mediaID: item.id)
                                    await load()
                                    onChange()
                                }
                            }
                            .disabled(task != nil)
                        }
                        .padding(.vertical, Space.xs)
                    }
                    if let mediaCursor {
                        Button("Load more attachments") { perform { try await loadMedia(cursor: mediaCursor) } }
                            .disabled(task != nil)
                    }
                }
            }
            .navigationTitle("Class review queue")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Close") { dismiss() } }
                ToolbarItem(placement: .primaryAction) { Button("Refresh") { perform { await load() } } }
            }
            .confirmationDialog("Remove this contribution?", isPresented: Binding(
                get: { removeID != nil }, set: { if !$0 { removeID = nil } }
            ), titleVisibility: .visible) {
                if let removeID {
                    Button("Remove", role: .destructive) {
                        review(removeID, action: "remove", reason: "violates_class_rules")
                    }
                }
            }
        }
        .task { await load() }
        .onDisappear { task?.cancel() }
    }

    private func load() async {
        do {
            let queue: ClassroomSocialResult<ClassroomModerationQueue> = try await client.call("class-moderation", "queue")
            guard queue.result.items.allSatisfy({ $0.classId == client.membership.classID }) else {
                throw ClassroomSocialError.invalidResponse
            }
            items = queue.result.items
            try await loadMedia(cursor: nil)
            status = nil
        } catch is CancellationError {
        } catch {
            status = error.localizedDescription
        }
    }

    private func loadMedia(cursor: String?) async throws {
        let fields = cursor.map { ["cursor": $0] } ?? [:]
        let response: ClassroomMediaQueue = try await client.call("class-media", "queue", fields)
        if cursor == nil { media = response.items }
        else { media += response.items }
        mediaCursor = response.nextCursor
    }

    private func review(_ id: UUID, action: String, reason: String) {
        perform {
            let _: ClassroomSocialResult<Bool> = try await client.call("class-moderation", action, [
                "postId": id.lowercase, "reason": reason
            ])
            await load()
            onChange()
        }
    }

    private func perform(_ operation: @escaping () async throws -> Void) {
        guard task == nil else { return }
        task = Task {
            defer { task = nil }
            do { try await operation() }
            catch is CancellationError {}
            catch { status = error.localizedDescription }
        }
    }
}

struct NativeClassroomUploadsView: View {
    let client: ClassroomSocialClient
    let onChange: () -> Void
    @Environment(\.dismiss) private var dismiss
    @State private var items: [ClassroomPendingMedia]?
    @State private var cursor: String?
    @State private var task: Task<Void, Never>?
    @State private var status: String?
    @State private var cancellation: ClassroomPendingMedia?

    var body: some View {
        NavigationStack {
            List {
                if let status { Text(status) }
                if let items {
                    if items.isEmpty { Text("You have no unfinished class uploads.") }
                    ForEach(items) { item in
                        VStack(alignment: .leading, spacing: Space.sm) {
                            Text(item.description).font(.headline)
                            Text(stateLabel(item.state)).font(.callout)
                            if ["approved", "ready", "pending_scan", "awaiting_approval"].contains(item.state) && item.draftId != nil {
                                Button("Retry contribution") { perform { try await resume(item) } }
                                    .disabled(task != nil)
                            }
                            Button("Cancel upload", role: .destructive) { cancellation = item }
                                .disabled(task != nil)
                        }
                        .padding(.vertical, Space.xs)
                    }
                    if let cursor { Button("Load more uploads") { perform { try await load(cursor: cursor) } } }
                } else if status == nil {
                    ProgressView("Checking class uploads")
                }
            }
            .navigationTitle("My class uploads")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Close") { dismiss() } }
                ToolbarItem(placement: .primaryAction) { Button("Refresh") { perform { try await load() } } }
            }
            .confirmationDialog("Cancel this upload?", isPresented: Binding(
                get: { cancellation != nil }, set: { if !$0 { cancellation = nil } }
            ), titleVisibility: .visible) {
                if let cancellation {
                    Button("Cancel upload", role: .destructive) {
                        perform {
                            let _: ClassroomMediaResult = try await client.media("cancel", threadID: cancellation.threadId, mediaID: cancellation.id)
                            try await load()
                            status = "Upload cancelled."
                        }
                    }
                }
            }
        }
        .task {
            do { try await load() }
            catch is CancellationError {}
            catch { status = error.localizedDescription }
        }
        .onDisappear { task?.cancel() }
    }

    private func stateLabel(_ state: String) -> String {
        switch state {
        case "awaiting_upload": "Upload incomplete"
        case "awaiting_approval": "Held for staff approval"
        case "approved", "pending_scan": "Held for school checks"
        case "ready": "Ready to submit"
        case "rejected": "Declined"
        default: "Status unavailable"
        }
    }

    private func load(cursor requested: String? = nil) async throws {
        let fields = requested.map { ["cursor": $0] } ?? [:]
        let response: ClassroomMediaQueue = try await client.call("class-media", "mine", fields)
        items = (requested == nil ? [] : items ?? []) + response.items
        cursor = response.nextCursor
        status = nil
    }

    private func resume(_ item: ClassroomPendingMedia) async throws {
        guard let draft = item.draftId else { throw ClassroomSocialError.invalidResponse }
        let result = try await client.media("finalize", threadID: item.threadId, mediaID: item.mediaId)
        if result.status == "held" {
            try await load()
            status = "Attachment is still held for school checks or approval."
            return
        }
        guard result.status == "ready" else { throw ClassroomSocialError.invalidResponse }
        let post = try await client.write("submit", ["draftId": draft.lowercase, "mediaId": item.id.lowercase])
        guard post.id == draft, post.authorId == client.membership.accountID else {
            throw ClassroomSocialError.invalidResponse
        }
        try await load()
        status = post.state == "published" ? "Contribution published." : "Contribution held for review."
        onChange()
    }

    private func perform(_ operation: @escaping () async throws -> Void) {
        guard task == nil else { return }
        task = Task {
            defer { task = nil }
            do { try await operation() }
            catch is CancellationError {}
            catch { status = error.localizedDescription }
        }
    }
}
