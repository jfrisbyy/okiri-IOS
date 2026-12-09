import Foundation
import PhotosUI
import SwiftUI

struct ClassroomComposeRequest {
    let id = UUID()
    let kind: String
    let parentID: UUID?
    let parentAuthor: String?
}

struct NativeClassroomComposer: View {
    let client: ClassroomSocialClient
    let policy: ClassroomDiscussionPolicy
    let request: ClassroomComposeRequest
    let onFinish: (String) -> Void

    @Environment(\.dismiss) private var dismiss
    @State private var text = ""
    @State private var description = ""
    @State private var hideReplies = false
    @State private var library: [ClassroomLibraryItem] = []
    @State private var itemID: String?
    @State private var photo: PhotosPickerItem?
    @State private var movie: PhotosPickerItem?
    @State private var media: ClassroomPreparedMedia?
    @State private var draft: ClassroomDiscussionPost?
    @State private var reservation: UUID?
    @State private var uploaded = false
    @State private var lockedDraft = false
    @State private var task: Task<Void, Never>?
    @State private var progress: String?
    @State private var status: String?
    @State private var preparing = false

    private var staff: Bool { client.membership.isStaff }
    private var maxText: Int { staff ? 4_000 : 280 }
    private var textLength: Int { staff ? text.utf16.count : text.unicodeScalars.count }
    private var allowsMedia: Bool { request.kind != "announcement" && request.kind != "share" }
    private var maySubmit: Bool {
        guard task == nil, !preparing, textLength <= maxText,
              description.utf16.count <= 500 else { return false }
        if request.kind == "share" { return itemID != nil }
        if media != nil { return !description.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }
        return policy.allowedMedia.text && !text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    var body: some View {
        NavigationStack {
            Form {
                if let parent = request.parentAuthor { Text("Replying to \(parent)").font(.headline) }
                if request.kind == "share" {
                    if library.isEmpty {
                        Text("No class items are currently available to share.")
                    } else {
                        Picker("Class item", selection: $itemID) {
                            Text("Choose an item").tag(Optional<String>.none)
                            ForEach(library) { item in Text(item.title).tag(Optional(item.id)) }
                        }
                        .disabled(lockedDraft)
                    }
                }
                if request.kind == "prompt" && staff {
                    Toggle("Hide other replies until a learner responds", isOn: Binding(
                        get: { hideReplies || policy.hideRepliesUntilResponse == true },
                        set: { hideReplies = $0 }
                    ))
                    .disabled(lockedDraft || policy.hideRepliesUntilResponse == true)
                }
                if policy.allowedMedia.text {
                    Section("Text") {
                        TextEditor(text: $text)
                            .frame(minHeight: 106)
                            .accessibilityLabel("Contribution text")
                            .accessibilityIdentifier("class.discussion.composer.text")
                            .disabled(lockedDraft)
                        Text("\(textLength) of \(maxText) characters").font(.caption).foregroundStyle(.secondary)
                    }
                }
                if allowsMedia && (policy.allowedMedia.photo || policy.allowedMedia.video) {
                    Section("Attachment") {
                        if policy.allowedMedia.photo {
                            PhotosPicker(selection: $photo, matching: .images) { Label("Choose photo", systemImage: "photo") }
                                .disabled(lockedDraft)
                        }
                        if policy.allowedMedia.video {
                            PhotosPicker(selection: $movie, matching: .videos) { Label("Choose recorded video", systemImage: "video") }
                                .disabled(lockedDraft)
                        }
                        if preparing { ProgressView("Preparing attachment") }
                        if let media {
                            Text(media.kind == .photo ? "Photo selected" : "Video selected")
                            TextField("Describe the attachment", text: $description, axis: .vertical)
                                .disabled(lockedDraft)
                                .accessibilityIdentifier("class.discussion.composer.description")
                            if !lockedDraft {
                                Button("Remove selected attachment", role: .destructive) {
                                    self.media = nil
                                    photo = nil
                                    movie = nil
                                }
                            }
                        }
                    }
                }
                if let progress { ProgressView(progress) }
                if let status {
                    Text(status).accessibilityIdentifier("class.discussion.composer.status")
                }
                Button(lockedDraft ? "Retry contribution" : "Submit contribution") {
                    task = Task { await submit() }
                }
                .disabled(!maySubmit)
                .accessibilityIdentifier("class.discussion.composer.submit")
                if reservation != nil && task == nil {
                    Button("Cancel upload", role: .destructive) {
                        task = Task { await cancelUpload() }
                    }
                }
            }
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(reservation == nil ? "Close" : "Finish later") { dismiss() }
                }
            }
            .task(id: photo) { if let photo { await prepare(photo, kind: .photo) } }
            .task(id: movie) { if let movie { await prepare(movie, kind: .video) } }
            .task {
                guard request.kind == "share" else { return }
                do {
                    let response: ClassroomSocialClient.Library = try await client.discussion("items")
                    library = response.items
                } catch is CancellationError {
                } catch {
                    status = error.localizedDescription
                }
            }
        }
        .onDisappear { task?.cancel() }
    }

    private var title: String {
        switch request.kind {
        case "announcement": "New announcement"
        case "prompt": "New discussion prompt"
        case "reply": "New reply"
        case "share": "Share a class item"
        default: "New class post"
        }
    }

    private func prepare(_ item: PhotosPickerItem, kind: ClassroomMediaKind) async {
        guard !lockedDraft else { return }
        if kind == .photo { movie = nil } else { photo = nil }
        preparing = true
        media = nil
        status = nil
        defer { if !Task.isCancelled { preparing = false } }
        do {
            let prepared = try await ClassroomPreparedMedia.prepare(item, kind: kind)
            try Task.checkCancellation()
            media = prepared
        } catch is CancellationError {
        } catch {
            if !Task.isCancelled { status = ClassroomSocialError.invalidAttachment.localizedDescription }
        }
    }

    private func submit() async {
        defer { task = nil; progress = nil }
        status = nil
        do {
            lockedDraft = true
            if draft == nil {
                progress = "Saving draft"
                var fields: [String: Any] = ["kind": request.kind, "operationId": request.id.lowercase]
                if !text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty { fields["text"] = text }
                if request.kind == "prompt" && staff && hideReplies { fields["hideRepliesUntilResponse"] = true }
                if let parent = request.parentID { fields["parentId"] = parent.lowercase }
                if let item = library.first(where: { $0.id == itemID }) {
                    fields["itemId"] = item.id
                    fields["itemRevision"] = item.revision
                }
                if let media {
                    fields["reserveMedia"] = media.kind.rawValue
                    fields["description"] = description
                }
                draft = try await client.write("compose", fields)
            }
            guard let draft else { throw ClassroomSocialError.invalidResponse }
            var fields = ["draftId": draft.id.lowercase]
            if let media {
                let id = try await prepareUpload(media, draft: draft)
                progress = "Checking media and class review"
                let result = try await client.media("finalize", threadID: draft.threadId, mediaID: id)
                if result.status == "held" {
                    status = "Attachment held for school checks or approval. Check Uploads for its status."
                    return
                }
                guard result.status == "ready" else { throw ClassroomSocialError.invalidResponse }
                fields["mediaId"] = id.lowercase
            }
            progress = "Submitting contribution"
            let post = try await client.write("submit", fields)
            guard post.id == draft.id, post.authorId == client.membership.accountID else {
                throw ClassroomSocialError.invalidResponse
            }
            try Task.checkCancellation()
            onFinish(post.state == "published" ? "Contribution published." : "Contribution held for review.")
            dismiss()
        } catch is CancellationError {
        } catch {
            if !Task.isCancelled { status = error.localizedDescription }
        }
    }

    private func prepareUpload(_ media: ClassroomPreparedMedia, draft: ClassroomDiscussionPost) async throws -> UUID {
        if reservation == nil {
            progress = "Reserving class upload"
            let envelope = try await client.media("reserve", threadID: draft.threadId, fields: [
                "input": [
                    "kind": media.kind.rawValue, "contentType": media.kind.contentType,
                    "byteLength": media.bytes.count, "description": description,
                    "draftId": draft.id.lowercase, "operationId": request.id.lowercase
                ] as [String: Any]
            ])
            reservation = envelope.mediaId
        }
        guard let id = reservation else { throw ClassroomSocialError.invalidResponse }
        if !uploaded {
            progress = "Uploading attachment"
            try await client.upload(media.bytes, kind: media.kind, threadID: draft.threadId, mediaID: id)
            uploaded = true
        }
        return id
    }

    private func cancelUpload() async {
        defer { task = nil; progress = nil }
        guard let draft, let reservation else { return }
        do {
            progress = "Cancelling upload"
            let _: ClassroomMediaResult = try await client.media("cancel", threadID: draft.threadId, mediaID: reservation)
            onFinish("Upload cancelled.")
            dismiss()
        } catch is CancellationError {
        } catch {
            status = error.localizedDescription
        }
    }
}
