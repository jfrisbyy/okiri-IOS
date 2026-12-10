import Foundation
import SwiftUI

enum NativeClassroomSocialSection: String {
    case polls, messages, shares

    var title: String {
        switch self {
        case .polls: "Class polls"
        case .messages: "School messages"
        case .shares: "Sent items"
        }
    }
}

struct NativeClassroomSocialActionsView: View {
    let client: ClassroomSocialClient
    let section: NativeClassroomSocialSection
    @Environment(\.dismiss) private var dismiss
    @State private var polls: [Poll] = []
    @State private var threads: [Thread] = []
    @State private var messages: [Message] = []
    @State private var shares: [Share] = []
    @State private var library: [ClassroomLibraryItem] = []
    @State private var recipients: [Recipient] = []
    @State private var settings: Settings?
    @State private var threadID: UUID?
    @State private var recipientID: UUID?
    @State private var itemID: String?
    @State private var receivesShares: Bool?
    @State private var loading = true
    @State private var status: String?
    @State private var task: Task<Void, Never>?
    @State private var operationID = UUID()
    @State private var question = ""
    @State private var options = [DraftOption(), DraftOption()]
    @State private var closesAt = Date().addingTimeInterval(24 * 3_600)
    @State private var messageText = ""
    @State private var failedSubmission = false

    private var staff: Bool { client.membership.isStaff }
    private var editing: Bool { task != nil || failedSubmission }
    private var selectedThread: Thread? { threads.first { $0.id == threadID } }

    var body: some View {
        NavigationStack {
            Form {
                if loading {
                    ProgressView("Checking \(section.title.lowercased())")
                } else {
                    switch section {
                    case .polls: pollContent
                    case .messages: messageContent
                    case .shares: shareContent
                    }
                }
                if let status { Text(status).accessibilityIdentifier("class.social.status") }
                if task != nil { ProgressView() }
            }
            .navigationTitle(section.title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Close") { dismiss() } }
                ToolbarItem(placement: .primaryAction) {
                    Button("Refresh") { perform { try await load() } }
                        .disabled(task != nil)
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

    @ViewBuilder private var pollContent: some View {
        Section("Class polls") {
            if polls.isEmpty { Text("No class polls yet.") }
            ForEach(polls) { poll in
                VStack(alignment: .leading, spacing: Space.sm) {
                    Text(poll.question).font(.headline)
                    if let closes = ClassroomSocialClient.date(poll.closesAt) {
                        if poll.closed { Text("Closed").font(.caption) }
                        else { LabeledContent("Closes", value: closes.formatted(date: .abbreviated, time: .shortened)) }
                    }
                    ForEach(poll.options) { option in
                        HStack {
                            if !staff && !poll.closed && poll.myOptionId == nil {
                                Button(option.label) { vote(poll, option: option) }
                                    .buttonStyle(.borderless)
                                    .disabled(task != nil)
                            } else {
                                Text(option.label)
                            }
                            if poll.myOptionId == option.id {
                                Label("Your vote", systemImage: "checkmark.circle").font(.caption)
                            }
                            Spacer()
                            if let votes = option.votes { Text(votes.formatted()).accessibilityLabel("\(votes) votes") }
                        }
                        .frame(minHeight: 44)
                    }
                }
                .padding(.vertical, Space.xs)
            }
        }
        if staff && settings?.pollsAllowed == true {
            Section("New poll") {
                TextField("Question", text: $question, axis: .vertical).disabled(editing)
                ForEach($options) { $option in
                    TextField("Option", text: $option.label).disabled(editing)
                }
                if options.count < 4 {
                    Button("Add option") { options.append(DraftOption()) }.disabled(editing)
                }
                if options.count > 2 {
                    Button("Remove last option") { options.removeLast() }.disabled(editing)
                }
                DatePicker("Closes", selection: $closesAt, in: Date()...).disabled(editing)
                Button(failedSubmission ? "Retry poll" : "Publish poll") { createPoll() }
                    .disabled(task != nil || question.isEmpty || options.contains { $0.label.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty })
                abandonment
            }
        }
    }

    @ViewBuilder private var messageContent: some View {
        Text("Messages with your teacher are visible to your school.")
            .font(.callout)
        if staff, let settings {
            Toggle("Allow school messages", isOn: Binding(
                get: { settings.messagingEnabled },
                set: { enabled in configure(["messagingEnabled": enabled]) }
            ))
            .disabled(task != nil || !settings.canEnableMessaging)
        }
        if settings?.messagingEnabled == false {
            Text("School messages are turned off for this class.")
        } else {
            Section("Conversations") {
                if threads.isEmpty { Text("No conversations yet.") }
                ForEach(threads) { thread in
                    Button(staff ? thread.studentLabel : "Class staff") {
                        perform {
                            threadID = thread.id
                            messages = []
                            try await loadMessages(thread.id)
                        }
                    }
                    .disabled(editing)
                }
            }
            if let thread = selectedThread {
                Section(staff ? thread.studentLabel : "Class staff") {
                    ForEach(messages) { message in
                        VStack(alignment: .leading, spacing: Space.xs) {
                            Text(message.fromStaff ? "Class staff" : "Student").font(.headline)
                            if let text = message.text { Text(text) }
                            if let item = message.attachment { Label(item.title, systemImage: "books.vertical") }
                            if message.state != "published" && message.state != "live" {
                                Text(messageStatus(message.state)).font(.caption)
                            }
                            if !staff && message.fromStaff && message.text != nil {
                                Button("Report message", role: .destructive) {
                                    perform {
                                        let _: ClassroomSocialClient.Ack = try await client.call("class-social", "reportMessage", [
                                            "messageId": message.id.lowercase
                                        ])
                                        status = "Report sent to your school."
                                    }
                                }
                                .disabled(task != nil)
                            }
                        }
                    }
                    messageComposer(thread: thread.id)
                }
            } else if staff && !recipients.isEmpty {
                Section("Start a conversation") {
                    recipientPicker.disabled(editing)
                    messageComposer(thread: nil)
                }
            }
        }
    }

    @ViewBuilder private var shareContent: some View {
        if staff, let settings {
            Picker("Who can send items", selection: Binding(
                get: { settings.sharesMode },
                set: { mode in configure(["sharesMode": mode]) }
            )) {
                Text("Nobody").tag("off")
                Text("Recipient and teachers").tag("staff")
                Text("Class-visible").tag("class")
            }
            .disabled(task != nil || !settings.canEnableShares)
        }
        if !staff, let receivesShares {
            Toggle("Receive items from this class", isOn: Binding(get: { receivesShares }, set: { enabled in
                perform {
                    let _: ClassroomSocialClient.Ack = try await client.call("class-social", "receiveShares", ["enabled": enabled])
                    try await load()
                }
            }))
            .disabled(task != nil)
        }
        Section("Items") {
            if shares.isEmpty { Text("No class items have been sent or received.") }
            ForEach(shares) { share in
                VStack(alignment: .leading, spacing: Space.xs) {
                    Text(share.title).font(.headline)
                    if share.senderId == client.membership.accountID {
                        Text("Sent to \(share.recipientLabel)")
                    } else if share.recipientId == client.membership.accountID {
                        Text("Received from \(share.senderLabel)")
                    } else {
                        Text("\(share.senderLabel) sent to \(share.recipientLabel)")
                    }
                }
            }
        }
        if !library.isEmpty && !recipients.isEmpty {
            Section("Send a class item") {
                recipientPicker.disabled(editing)
                Picker("Class item", selection: $itemID) {
                    Text("Choose an item").tag(Optional<String>.none)
                    ForEach(library) { item in Text(item.title).tag(Optional(item.id)) }
                }
                .disabled(editing)
                Button(failedSubmission ? "Retry sending" : "Send item") { sendItem() }
                    .disabled(task != nil || itemID == nil || recipientID == nil)
                abandonment
            }
        }
    }

    private var recipientPicker: some View {
        Picker("Student", selection: $recipientID) {
            Text("Choose a student").tag(Optional<UUID>.none)
            ForEach(recipients) { recipient in Text(recipient.label).tag(Optional(recipient.id)) }
        }
    }

    private func messageComposer(thread: UUID?) -> some View {
        Group {
            if settings?.allowsItemAttachments == true && !library.isEmpty {
                Picker("Class item", selection: $itemID) {
                    Text("No attachment").tag(Optional<String>.none)
                    ForEach(library) { item in Text(item.title).tag(Optional(item.id)) }
                }
                .disabled(editing)
            }
            TextField("Message", text: $messageText, axis: .vertical)
                .disabled(editing)
                .accessibilityIdentifier("class.social.message.text")
            Button(failedSubmission ? "Retry message" : "Send message") { sendMessage(thread: thread) }
                .disabled(task != nil || (thread == nil && recipientID == nil)
                          || messageText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            abandonment
        }
    }

    @ViewBuilder private var abandonment: some View {
        if failedSubmission {
            Button("Discard draft", role: .destructive) { resetDraft() }.disabled(task != nil)
        }
    }

    private func load() async throws {
        defer { loading = false }
        status = nil
        switch section {
        case .polls:
            settings = try await client.call("class-social", "settings")
            guard settings?.pollsAllowed == true else { polls = []; return }
            let response: Polls = try await client.call("class-social", "listPolls")
            polls = response.polls
        case .messages:
            settings = try await client.call("class-social", "settings")
            if settings?.messagingEnabled == true {
                let response: Threads = try await client.call("class-social", "listThreads")
                threads = response.threads
                if staff {
                    let response: Recipients = try await client.call("class-social", "recipients")
                    recipients = response.recipients
                }
                if settings?.allowsItemAttachments == true {
                    let response: ClassroomSocialClient.Library = try await client.call("class-social", "sendableItems")
                    library = response.items
                } else {
                    library = []
                }
                if let selectedThread { try await loadMessages(selectedThread.id) }
                else { messages = []; threadID = nil }
            } else {
                threads = []
                messages = []
                recipients = []
                threadID = nil
            }
        case .shares:
            settings = try await client.call("class-social", "settings")
            let shelf: Shelf = try await client.call("class-social", "shelf")
            shares = shelf.shares
            receivesShares = shelf.receiving
            if settings?.sharesMode == "class" || settings?.sharesMode == "staff" {
                let response: Recipients = try await client.call("class-social", "recipients")
                let approved: ClassroomSocialClient.Library = try await client.call("class-social", "sendableItems")
                recipients = response.recipients
                library = approved.items
            } else {
                library = []
                recipients = []
            }
        }
    }

    private func loadMessages(_ thread: UUID) async throws {
        let response: Messages = try await client.call("class-social", "listMessages", ["threadId": thread.lowercase])
        if threadID == thread { messages = response.messages }
    }

    private func messageStatus(_ state: String) -> String {
        switch state {
        case "held": "Held for school review"
        case "queued": "Queued until school messaging hours"
        case "declined": "Declined"
        default: "Unavailable"
        }
    }

    private func vote(_ poll: Poll, option: Poll.Option) {
        perform {
            let _: ClassroomSocialClient.Ack = try await client.call("class-social", "vote", [
                "pollId": poll.id.lowercase, "optionId": option.id.lowercase
            ])
            try await load()
        }
    }

    private func createPoll() {
        submit("createPoll", [
            "question": question,
            "options": options.map { ["id": $0.id.lowercase, "label": $0.label] },
            "closesAt": ISO8601DateFormatter().string(from: closesAt)
        ], done: "Poll published.")
    }

    private func sendMessage(thread: UUID?) {
        var fields = ["text": messageText]
        if let item = library.first(where: { $0.id == itemID }) {
            fields["itemId"] = item.id
            fields["revision"] = item.revision
        }
        let action: String
        if let thread {
            action = "reply"
            fields["threadId"] = thread.lowercase
        } else if let recipientID {
            action = "startThread"
            fields["studentId"] = recipientID.lowercase
        } else {
            return
        }
        fields["id"] = operationID.lowercase
        perform {
            let response: MessageSubmission
            do {
                response = try await client.call("class-social", action, fields)
                resetDraft()
                threadID = response.threadId
            } catch {
                failedSubmission = true
                throw error
            }
            try await load()
            status = response.state == "published" ? "Message sent." : messageStatus(response.state)
        }
    }

    private func sendItem() {
        guard let recipientID, let item = library.first(where: { $0.id == itemID }) else { return }
        submit("sendItem", ["studentId": recipientID.lowercase, "itemId": item.id, "revision": item.revision], done: "Item sent.")
    }

    private func configure(_ fields: [String: Any]) {
        guard let settings else { return }
        var input: [String: Any] = ["messagingEnabled": settings.messagingEnabled, "sharesMode": settings.sharesMode]
        for (key, value) in fields { input[key] = value }
        perform {
            let _: ClassroomSocialClient.Ack = try await client.call("class-social", "configure", input)
            try await load()
        }
    }

    private func submit(_ action: String, _ fields: [String: Any], done: String) {
        var payload = fields
        payload["id"] = operationID.lowercase
        perform {
            do {
                let _: ClassroomSocialClient.Ack = try await client.call("class-social", action, payload)
                resetDraft()
            } catch {
                failedSubmission = true
                throw error
            }
            try await load()
            status = done
        }
    }

    private func resetDraft() {
        operationID = UUID()
        failedSubmission = false
        question = ""
        options = [DraftOption(), DraftOption()]
        messageText = ""
        itemID = nil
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

    private struct DraftOption: Identifiable {
        let id = UUID()
        var label = ""
    }

    private nonisolated struct Poll: Decodable, Identifiable, Sendable {
        struct Option: Decodable, Identifiable, Sendable {
            let id: UUID
            let label: String
            let votes: Int?
        }
        let id: UUID
        let question: String
        let options: [Option]
        let closesAt: String
        let myOptionId: UUID?
        let closed: Bool
    }

    private nonisolated struct Thread: Decodable, Identifiable, Sendable {
        let id: UUID
        let studentId: UUID
        let studentLabel: String
    }

    private nonisolated struct Message: Decodable, Identifiable, Sendable {
        let id: UUID
        let text: String?
        let fromStaff: Bool
        let state: String
        let attachment: ClassroomLibraryItem?
    }

    private nonisolated struct MessageSubmission: Decodable, Sendable {
        let threadId: UUID
        let state: String
    }

    private nonisolated struct Recipient: Decodable, Identifiable, Sendable {
        let id: UUID
        let label: String
    }

    private nonisolated struct Share: Decodable, Identifiable, Sendable {
        let id: UUID
        let title: String
        let senderId: UUID
        let recipientId: UUID
        let senderLabel: String
        let recipientLabel: String
    }

    private nonisolated struct Settings: Decodable, Sendable {
        let messagingEnabled: Bool
        let sharesMode: String
        let canEnableMessaging: Bool
        let canEnableShares: Bool
        let pollsAllowed: Bool
        let allowsItemAttachments: Bool
    }

    private nonisolated struct Polls: Decodable, Sendable { let polls: [Poll] }
    private nonisolated struct Threads: Decodable, Sendable { let threads: [Thread] }
    private nonisolated struct Messages: Decodable, Sendable { let messages: [Message] }
    private nonisolated struct Recipients: Decodable, Sendable { let recipients: [Recipient] }
    private nonisolated struct Shelf: Decodable, Sendable { let shares: [Share]; let receiving: Bool }
}
