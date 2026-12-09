import Foundation
import SwiftUI

struct NativeClassroomFeed: View {
    let membership: FeedClassMembership
    let grant: WorkspaceGrant
    let onProgress: () -> Void

    @State private var page: ClassroomDiscussionPage?
    @State private var posts: [ClassroomDiscussionPost] = []
    @State private var cursor: String?
    @State private var notice: String?
    @State private var loadFailure: String?
    @State private var busy = false
    @State private var adultSocialAllowed: Bool?
    @State private var actionTask: Task<Void, Never>?
    @State private var destination: Route?
    @State private var selectedAttachment: ClassroomAttachmentSelection?
    @State private var confirmation: Confirmation?

    private var client: ClassroomSocialClient { ClassroomSocialClient(membership: membership, grant: grant) }
    private var staff: Bool { membership.isStaff }
    private var policy: ClassroomDiscussionPolicy? { page?.policy }
    private var canContribute: Bool {
        page?.muted != true && policy?.canContribute(asStaff: staff) == true
    }

    var body: some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: Space.lg) {
                header
                if let notice {
                    Text(notice).font(.callout).foregroundStyle(Theme.feedForest)
                        .accessibilityIdentifier("class.discussion.status")
                }
                if adultSocialAllowed == false {
                    Text("Class discussion is unavailable in this workspace.").foregroundStyle(Theme.feedForest)
                } else if let loadFailure {
                    VStack(alignment: .leading, spacing: Space.sm) {
                        Text(loadFailure).foregroundStyle(Theme.feedForest)
                        Button("Retry discussion") { perform { await load() } }
                            .frame(minHeight: 44)
                    }
                } else if let page {
                    feed(page)
                } else {
                    ProgressView("Checking class discussion")
                        .accessibilityIdentifier("class.discussion.loading")
                }
            }
            .padding(.horizontal, Space.xl)
            .padding(.top, 84)
            .padding(.bottom, Space.xl)
            .frame(maxWidth: 600, alignment: .leading)
            .frame(maxWidth: .infinity)
        }
        .foregroundStyle(Theme.feedInk)
        .tint(Theme.feedForest)
        .background(Theme.feedPaper.ignoresSafeArea())
        .accessibilityIdentifier("home.classroom")
        .task { await load() }
        .refreshable { await load() }
        .onDisappear { actionTask?.cancel() }
        .sheet(item: $destination) { route in
            switch route {
            case .compose(let request):
                if let policy {
                    NativeClassroomComposer(client: client, policy: policy, request: request) { message in
                        notice = message
                        perform { await load() }
                    }
                }
            case .controls:
                NativeClassroomControlsView(client: client) {
                    perform { await load() }
                }
            case .moderation:
                NativeClassroomModerationView(client: client) {
                    perform { await load() }
                }
            case .uploads:
                NativeClassroomUploadsView(client: client) {
                    perform { await load() }
                }
            case .social(let section):
                NativeClassroomSocialActionsView(client: client, section: section)
            }
        }
        .sheet(item: $selectedAttachment) { selection in
            NativeClassroomAttachmentView(client: client, selection: selection)
        }
        .confirmationDialog(confirmation?.title ?? "", isPresented: Binding(
            get: { confirmation != nil },
            set: { if !$0 { confirmation = nil } }
        ), titleVisibility: .visible) {
            if let confirmation {
                Button(confirmation.button, role: .destructive) {
                    perform {
                        let _: ClassroomSocialResult<Bool> = try await client.call("class-moderation", confirmation.action, confirmation.fields)
                        notice = confirmation.success
                        await load()
                    }
                }
                Button("Cancel", role: .cancel) {}
            }
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            Text(membership.title)
                .font(.largeTitle.weight(.semibold))
                .accessibilityAddTraits(.isHeader)
            Text(staff ? "\(membership.targetName) · Class staff" : membership.targetName)
                .font(.headline)
                .foregroundStyle(Theme.feedForest)
            HStack(alignment: .top) {
                if !staff {
                    Button("My class progress", action: onProgress)
                        .frame(minHeight: 44)
                }
                Spacer()
                if adultSocialAllowed == true {
                    classActions
                }
            }
            Divider()
        }
    }

    private var classActions: some View {
        Menu {
            Button("Polls", systemImage: "chart.bar.xaxis") { destination = .social(.polls) }
            Button("School messages", systemImage: "envelope") { destination = .social(.messages) }
            Button("Sent items", systemImage: "tray") { destination = .social(.shares) }
            Button("Uploads", systemImage: "arrow.up.circle") { destination = .uploads }
            if staff {
                Button("Discussion controls", systemImage: "slider.horizontal.3") { destination = .controls }
                Button("Review queue", systemImage: "checkmark.shield") { destination = .moderation }
            }
        } label: {
            Label("Class actions", systemImage: "ellipsis.circle")
                .frame(minHeight: 44)
        }
        .accessibilityIdentifier("class.discussion.actions")
    }

    @ViewBuilder private func feed(_ page: ClassroomDiscussionPage) -> some View {
        ViewThatFits(in: .horizontal) {
            HStack { feedTitle; Spacer(); composeButton }
            VStack(alignment: .leading) { feedTitle; composeButton }
        }
        if page.policy.closed {
            Label("Discussion is closed to new contributions", systemImage: "lock")
                .font(.callout)
        } else if !staff && page.muted == true {
            Label("Your posting access is paused", systemImage: "clock")
                .font(.callout)
        } else if !staff && page.policy.studentPosting == "off" {
            Text("Student contributions are turned off.").font(.callout)
        } else if !page.policy.canContribute(asStaff: staff) && page.policy.postingWindow != nil {
            Text("The class posting window is closed.").font(.callout)
        }
        if let own = page.ownPosts, !own.isEmpty {
            DisclosureGroup("My unpublished contributions") {
                ForEach(own) { post in
                    VStack(alignment: .leading, spacing: Space.xs) {
                        Text(post.state == "held" ? "Held for review" : "Declined")
                            .font(.callout.weight(.semibold))
                        if let text = post.text { Text(text) }
                        Button("Delete contribution", role: .destructive) { confirmDelete(post) }
                            .frame(minHeight: 44)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.vertical, Space.xs)
                }
            }
            .accessibilityIdentifier("class.discussion.mine")
        }
        if let blocked = page.blockedMemberIds, !blocked.isEmpty {
            DisclosureGroup("Blocked class members") {
                ForEach(Array(blocked.enumerated()), id: \.element) { index, memberID in
                    Button("Unblock class member \(index + 1)") {
                        updateBlock("unblock", memberID)
                    }
                    .frame(minHeight: 44)
                }
            }
        }
        if posts.isEmpty {
            ContentUnavailableView("No published discussion yet", systemImage: "bubble.left.and.bubble.right")
        }
        let roots = Set(posts.filter { $0.parentId == nil }.map(\.id))
        ForEach(posts.filter { $0.parentId == nil || !roots.contains($0.threadId) }) { post in
            VStack(alignment: .leading, spacing: Space.sm) {
                postCard(post)
                if post.parentId == nil {
                    ForEach(posts.filter { $0.parentId == post.id }.reversed()) { reply in
                        postCard(reply).padding(.leading, Space.lg)
                    }
                }
            }
        }
        if let cursor {
            Button("Load older posts") { perform { await load(cursor: cursor) } }
                .disabled(busy)
                .frame(minHeight: 44)
                .accessibilityIdentifier("class.discussion.more")
        }
    }

    private var feedTitle: some View {
        Text("Class discussion")
            .font(.title2.weight(.semibold))
            .accessibilityAddTraits(.isHeader)
    }

    @ViewBuilder private var composeButton: some View {
        if canContribute && (staff || policy?.studentsMayStart == true) {
            Menu {
                if staff && policy?.allowedMedia.text == true {
                    Button("Announcement", systemImage: "megaphone") { compose("announcement") }
                }
                if staff {
                    Button("Discussion prompt", systemImage: "bubble.left") { compose("prompt") }
                }
                Button("Post", systemImage: "square.and.pencil") { compose("post") }
                Button("Share a class item", systemImage: "arrowshape.turn.up.right") { compose("share") }
            } label: {
                Label("New contribution", systemImage: "plus.circle.fill")
                    .frame(minHeight: 44)
            }
            .accessibilityIdentifier("class.discussion.compose")
        }
    }

    private func postCard(_ post: ClassroomDiscussionPost) -> some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            ViewThatFits(in: .horizontal) {
                HStack { postIdentity(post); Spacer(); postMenu(post) }
                VStack(alignment: .leading) { postIdentity(post); postMenu(post) }
            }
            if post.pinned == true { Label("Pinned announcement", systemImage: "pin.fill").font(.caption.weight(.semibold)) }
            if post.locked { Label("Replies locked", systemImage: "lock").font(.caption) }
            if let text = post.text { Text(text).textSelection(.enabled) }
            if post.kind == "share" {
                if post.itemId != nil {
                    Label(post.itemTitle ?? "Shared class item", systemImage: "books.vertical")
                } else {
                    Text("Shared item is unavailable.").font(.callout)
                }
            }
            if let media = post.media {
                Button {
                    selectedAttachment = ClassroomAttachmentSelection(post: post, media: media)
                } label: {
                    Label(media.kind == .photo ? "View photo" : "Play video", systemImage: media.kind == .photo ? "photo" : "play.circle")
                        .frame(minHeight: 44)
                }
                .accessibilityHint(post.description ?? "")
            }
            ViewThatFits(in: .horizontal) {
                HStack { replyButton(post); reactionMenu(post) }
                VStack(alignment: .leading) { replyButton(post); reactionMenu(post) }
            }
        }
        .padding(Space.md)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.white.opacity(0.66), in: RoundedRectangle(cornerRadius: 14))
        .accessibilityIdentifier("class.discussion.post.\(post.id.lowercase)")
    }

    private func postIdentity(_ post: ClassroomDiscussionPost) -> some View {
        VStack(alignment: .leading, spacing: Space.xs) {
            Text(post.authorName).font(.headline)
            if let date = post.publishedAt.flatMap(ClassroomSocialClient.date) {
                Text(date, format: .dateTime.month().day().hour().minute())
                    .font(.caption)
                    .foregroundStyle(Theme.feedForest)
            }
        }
    }

    @ViewBuilder private func replyButton(_ post: ClassroomDiscussionPost) -> some View {
        if post.parentId == nil && !post.locked && canContribute && policy?.comments == true {
            Button("Reply", systemImage: "arrowshape.turn.up.left") { compose("reply", parent: post) }
                .frame(minHeight: 44)
        }
    }

    @ViewBuilder private func reactionMenu(_ post: ClassroomDiscussionPost) -> some View {
        let parentIsLocked = posts.first { $0.id == post.parentId }?.locked == true
        if canContribute && policy?.reactionsEnabled != false && !post.locked && !parentIsLocked {
            Menu {
                ForEach(["like", "celebrate", "thanks"], id: \.self) { reaction in
                    Button(reaction.capitalized) { react(post, reaction) }
                }
                if post.myReaction != nil {
                    Button("Remove reaction") { react(post, nil) }
                }
            } label: {
                Label(post.myReaction?.capitalized ?? "React", systemImage: "hand.thumbsup")
                    .frame(minHeight: 44)
            }
            .disabled(actionTask != nil)
        }
        if let counts = post.reactionCounts {
            let summary = ["like", "celebrate", "thanks"].compactMap { name in
                (counts[name] ?? 0) > 0 ? "\(name.capitalized) \(counts[name, default: 0])" : nil
            }.joined(separator: " · ")
            if !summary.isEmpty { Text(summary).font(.caption) }
        }
    }

    @ViewBuilder private func postMenu(_ post: ClassroomDiscussionPost) -> some View {
        if page != nil {
            Menu {
                if staff {
                    if post.kind == "announcement" {
                        Button(post.pinned == true ? "Unpin" : "Pin announcement", systemImage: "pin") {
                            mutate("pin", post, ["pinned": post.pinned != true])
                        }
                    }
                    if post.parentId == nil {
                        Button(post.locked ? "Unlock replies" : "Lock replies", systemImage: "lock") {
                            mutate("lock", post, ["locked": !post.locked])
                        }
                    }
                    if post.authorRole == "student" {
                        Button("Mute author for a day") { mute(post, duration: "day") }
                        Button("Mute author until term ends") { mute(post, duration: "term") }
                        Button("Unmute author") { mute(post, duration: "off") }
                    }
                    Button(role: .destructive) {
                        confirmation = .init(title: "Remove this contribution?", button: "Remove", action: "remove",
                                             fields: ["postId": post.id.lowercase, "reason": "violates_class_rules"],
                                             success: "Contribution removed.")
                    } label: {
                        Label("Remove post", systemImage: "trash")
                    }
                } else if post.authorId != membership.accountID {
                    Menu("Report contribution") {
                        ForEach(["bullying", "unsafe", "privacy", "other"], id: \.self) { reason in
                            Button(reason.capitalized) {
                                perform {
                                    let _: ClassroomSocialResult<Bool> = try await client.call("class-moderation", "report", [
                                        "postId": post.id.lowercase, "reason": reason
                                    ])
                                    notice = "Report sent to school staff."
                                    await load()
                                }
                            }
                        }
                    }
                    if post.authorRole == "student" {
                        Button("Block author", role: .destructive) {
                            confirmation = .init(title: "Block this class member?", button: "Block", action: "block",
                                                 fields: ["memberId": post.authorId.lowercase], success: "Class member blocked.")
                        }
                    }
                }
                if post.authorId == membership.accountID {
                    Button(role: .destructive) { confirmDelete(post) } label: {
                        Label("Delete my contribution", systemImage: "trash")
                    }
                }
            } label: {
                Image(systemName: "ellipsis").frame(minWidth: 44, minHeight: 44)
                    .accessibilityLabel("Contribution actions")
            }
        }
    }

    private func load(cursor requestedCursor: String? = nil) async {
        guard !busy else { return }
        busy = true
        defer { busy = false }
        do {
            if requestedCursor == nil {
                let allowed = try await FeedClassroomClient().permitsAdultSocial(membership, grant: grant)
                try Task.checkCancellation()
                adultSocialAllowed = allowed
                guard allowed else {
                    clearFeed(message: "Class discussion is unavailable in this workspace.")
                    destination = nil
                    return
                }
            }
            let next = try await client.list(cursor: requestedCursor)
            try Task.checkCancellation()
            if requestedCursor == nil { posts = next.posts }
            else {
                let known = Set(posts.map(\.id))
                posts += next.posts.filter { !known.contains($0.id) }
            }
            page = next
            cursor = next.nextCursor
            loadFailure = nil
        } catch is CancellationError {
        } catch {
            if requestedCursor == nil {
                clearFeed(message: error.localizedDescription)
            } else {
                notice = error.localizedDescription
                if (error as? ClassroomSocialError)?.lostAccess == true { clearFeed(message: error.localizedDescription) }
            }
        }
    }

    private func clearFeed(message: String) {
        page = nil
        posts = []
        cursor = nil
        selectedAttachment = nil
        loadFailure = message
    }

    private func perform(_ operation: @escaping () async throws -> Void) {
        guard actionTask == nil else { return }
        actionTask = Task {
            defer { actionTask = nil }
            do { try await operation() }
            catch is CancellationError {}
            catch {
                if (error as? ClassroomSocialError)?.lostAccess == true { clearFeed(message: error.localizedDescription) }
                else { notice = error.localizedDescription }
            }
        }
    }

    private func compose(_ kind: String, parent: ClassroomDiscussionPost? = nil) {
        destination = .compose(.init(kind: kind, parentID: parent?.id, parentAuthor: parent?.authorName))
    }

    private func react(_ post: ClassroomDiscussionPost, _ reaction: String?) {
        perform {
            let value: Any = reaction.map { $0 as Any } ?? NSNull()
            let _: ClassroomSocialClient.Ack = try await client.discussion("react", ["postId": post.id.lowercase, "reaction": value])
            await load()
        }
    }

    private func mutate(_ action: String, _ post: ClassroomDiscussionPost, _ fields: [String: Any]) {
        perform {
            var input = fields
            input["postId"] = post.id.lowercase
            let _: ClassroomSocialClient.Ack = try await client.discussion(action, input)
            await load()
        }
    }

    private func mute(_ post: ClassroomDiscussionPost, duration: String) {
        perform {
            let _: ClassroomSocialClient.Ack = try await client.discussion("mute", ["memberId": post.authorId.lowercase, "duration": duration])
            notice = duration == "off" ? "Posting access restored." : "Posting access paused."
            await load()
        }
    }

    private func updateBlock(_ action: String, _ memberID: UUID) {
        perform {
            let _: ClassroomSocialResult<Bool> = try await client.call("class-moderation", action, ["memberId": memberID.lowercase])
            await load()
        }
    }

    private func confirmDelete(_ post: ClassroomDiscussionPost) {
        confirmation = .init(title: "Delete your contribution?", button: "Delete", action: "delete",
                             fields: ["postId": post.id.lowercase], success: "Contribution deleted.")
    }

    private enum Route: Identifiable {
        case compose(ClassroomComposeRequest), controls, moderation, uploads, social(NativeClassroomSocialSection)
        var id: String {
            switch self {
            case .compose(let request): request.id.lowercase
            case .controls: "controls"
            case .moderation: "moderation"
            case .uploads: "uploads"
            case .social(let section): section.rawValue
            }
        }
    }

    private struct Confirmation {
        let title: String
        let button: String
        let action: String
        let fields: [String: Any]
        let success: String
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
