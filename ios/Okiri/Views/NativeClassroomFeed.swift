import Foundation
import SwiftUI

/// The class workspace's feed in the native kit's look ("Inside a classroom"): a dark band behind the
/// Home toolbar, the class identity on paper, then the class discussion as hairline rows (media posts
/// as paper cards). Reachable only in the school configuration (see FeedClassroomClient).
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

    private enum Layout {
        /// The dark band behind the Home toolbar's white glyphs, below the status bar.
        static let headerBand: CGFloat = 60
        static let maxContentWidth: CGFloat = 600
        static let identityMinHeight: CGFloat = 84
        static let identitySpacing: CGFloat = 12
        static let sectionTop: CGFloat = 17
        static let sectionBottom: CGFloat = 9
        static let replyIndent: CGFloat = 16
    }

    private var client: ClassroomSocialClient { ClassroomSocialClient(membership: membership, grant: grant) }
    private var staff: Bool { membership.isStaff }
    private var policy: ClassroomDiscussionPolicy? { page?.policy }
    private var canContribute: Bool {
        page?.muted != true && policy?.canContribute(asStaff: staff) == true
    }

    var body: some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: 0) {
                header
                if let notice {
                    Text(notice)
                        .kitSans(13)
                        .foregroundStyle(Theme.kitTeal)
                        .padding(.top, Space.md)
                        .accessibilityIdentifier("class.discussion.status")
                }
                stateContent
            }
            .padding(.horizontal, KitMetrics.pageMargin)
            .padding(.bottom, Space.xl)
            .frame(maxWidth: Layout.maxContentWidth, alignment: .leading)
            .frame(maxWidth: .infinity)
        }
        .safeAreaInset(edge: .top, spacing: 0) { headerBand }
        .foregroundStyle(Theme.kitInk)
        .tint(Theme.kitTeal)
        .background(Theme.kitPaper.ignoresSafeArea())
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

    // MARK: Header

    /// Keeps the Home toolbar's white glyphs on a dark ground; runs under the status bar.
    private var headerBand: some View {
        Color.clear
            .frame(maxWidth: .infinity)
            .frame(height: Layout.headerBand)
            .background(Theme.kitForest.ignoresSafeArea(edges: .top))
            .accessibilityHidden(true)
    }

    private var header: some View {
        HStack(spacing: Layout.identitySpacing) {
            ClassroomGlyph()
            VStack(alignment: .leading, spacing: 3) {
                Text(membership.title)
                    .kitSans(24, weight: .semibold, tight: true)
                    .accessibilityAddTraits(.isHeader)
                Text(staff ? "\(membership.targetName) · Class staff" : membership.targetName)
                    .kitSans(12)
                    .foregroundStyle(Theme.kitSoft)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            headerActions
        }
        .frame(minHeight: Layout.identityMinHeight)
        .kitRuleBelow()
    }

    @ViewBuilder private var headerActions: some View {
        if !staff {
            Button(action: onProgress) {
                ClassroomCircleGlyph(systemImage: "chart.bar")
            }
            .buttonStyle(.plain)
            .accessibilityLabel("My class progress")
        }
        if adultSocialAllowed == true {
            classActions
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
            ClassroomCircleGlyph(systemImage: "ellipsis")
                .accessibilityLabel("Class actions")
        }
        .accessibilityIdentifier("class.discussion.actions")
    }

    // MARK: States

    @ViewBuilder private var stateContent: some View {
        if adultSocialAllowed == false {
            statusBlock("Class discussion is unavailable in this workspace.")
        } else if let loadFailure {
            VStack(alignment: .leading, spacing: Space.md) {
                statusBlock(loadFailure)
                Button("Retry discussion") { perform { await load() } }
                    .buttonStyle(KitOutlineButtonStyle())
            }
            .padding(.top, Space.xl)
        } else if let page {
            feed(page)
        } else {
            ProgressView("Checking class discussion")
                .tint(Theme.kitTeal)
                .kitSans(13)
                .foregroundStyle(Theme.kitSoft)
                .frame(maxWidth: .infinity)
                .padding(.top, Space.xxl)
                .accessibilityIdentifier("class.discussion.loading")
        }
    }

    private func statusBlock(_ title: String, detail: String? = nil) -> some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            Text(title)
                .kitDisplay(28)
                .foregroundStyle(Theme.kitInk)
                .fixedSize(horizontal: false, vertical: true)
            if let detail {
                Text(detail)
                    .kitSans(15)
                    .foregroundStyle(Theme.kitSoft)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.top, Space.xl)
    }

    // MARK: Feed

    @ViewBuilder private func feed(_ page: ClassroomDiscussionPage) -> some View {
        ViewThatFits(in: .horizontal) {
            HStack(alignment: .center) { feedTitle; Spacer(); composeButton }
            VStack(alignment: .leading, spacing: Space.sm) { feedTitle; composeButton }
        }
        .padding(.top, Layout.sectionTop)
        .padding(.bottom, Layout.sectionBottom)
        policyNote(page)
        ownContributions(page)
        blockedMembers(page)
        if posts.isEmpty {
            statusBlock("No published discussion yet")
        }
        let roots = Set(posts.filter { $0.parentId == nil }.map(\.id))
        ForEach(posts.filter { $0.parentId == nil || !roots.contains($0.threadId) }) { post in
            VStack(alignment: .leading, spacing: 0) {
                postCard(post)
                if post.parentId == nil {
                    ForEach(posts.filter { $0.parentId == post.id }.reversed()) { reply in
                        postCard(reply).padding(.leading, Layout.replyIndent)
                    }
                }
            }
        }
        if let cursor {
            Button("Load older posts") { perform { await load(cursor: cursor) } }
                .buttonStyle(KitOutlineButtonStyle())
                .disabled(busy)
                .padding(.top, Space.lg)
                .accessibilityIdentifier("class.discussion.more")
        }
    }

    @ViewBuilder private func policyNote(_ page: ClassroomDiscussionPage) -> some View {
        Group {
            if page.policy.closed {
                Label("Discussion is closed to new contributions", systemImage: "lock")
            } else if !staff && page.muted == true {
                Label("Your posting access is paused", systemImage: "clock")
            } else if !staff && page.policy.studentPosting == "off" {
                Text("Student contributions are turned off.")
            } else if !page.policy.canContribute(asStaff: staff) && page.policy.postingWindow != nil {
                Text("The class posting window is closed.")
            }
        }
        .kitSans(13)
        .foregroundStyle(Theme.kitSoft)
        .padding(.bottom, Space.sm)
    }

    @ViewBuilder private func ownContributions(_ page: ClassroomDiscussionPage) -> some View {
        if let own = page.ownPosts, !own.isEmpty {
            DisclosureGroup {
                ForEach(own) { post in
                    ownContribution(post)
                }
            } label: {
                Text("My unpublished contributions")
                    .kitSans(15, weight: .semibold, tight: true)
                    .foregroundStyle(Theme.kitInk)
            }
            .padding(.vertical, Space.sm)
            .kitRuleBelow()
            .accessibilityIdentifier("class.discussion.mine")
        }
    }

    private func ownContribution(_ post: ClassroomDiscussionPost) -> some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            Text(post.state == "held" ? "Held for review" : "Declined")
                .kitSans(12, weight: .semibold)
                .foregroundStyle(Theme.kitAmberText)
            if let text = post.text {
                Text(text).kitSans(16).foregroundStyle(Theme.kitInk)
            }
            Button("Delete contribution", role: .destructive) { confirmDelete(post) }
                .buttonStyle(KitOutlineButtonStyle(tint: Theme.kitAmberText))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.vertical, Space.sm)
        .overlay(alignment: .top) { KitRule() }
    }

    @ViewBuilder private func blockedMembers(_ page: ClassroomDiscussionPage) -> some View {
        if let blocked = page.blockedMemberIds, !blocked.isEmpty {
            DisclosureGroup {
                ForEach(Array(blocked.enumerated()), id: \.element) { index, memberID in
                    Button("Unblock class member \(index + 1)") {
                        updateBlock("unblock", memberID)
                    }
                    .kitSans(14, weight: .medium)
                    .foregroundStyle(Theme.kitTeal)
                    .frame(minHeight: Theme.minimumHitTarget)
                }
            } label: {
                Text("Blocked class members")
                    .kitSans(15, weight: .semibold, tight: true)
                    .foregroundStyle(Theme.kitInk)
            }
            .padding(.vertical, Space.sm)
            .kitRuleBelow()
        }
    }

    private var feedTitle: some View {
        Text("Class discussion")
            .kitSans(17, weight: .semibold, tight: true)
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
                Label("New contribution", systemImage: "plus")
                    .kitSans(14, weight: .semibold)
                    .foregroundStyle(Theme.kitMenuPaper)
                    .padding(.horizontal, Space.lg)
                    .frame(minHeight: Theme.minimumHitTarget)
                    .background(Theme.kitTeal, in: Capsule())
            }
            .accessibilityIdentifier("class.discussion.compose")
        }
    }

    // MARK: Posts

    private func postCard(_ post: ClassroomDiscussionPost) -> some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            ViewThatFits(in: .horizontal) {
                HStack(alignment: .top) { postIdentity(post); Spacer(); postMenu(post) }
                VStack(alignment: .leading) { postIdentity(post); postMenu(post) }
            }
            postChips(post)
            if let text = post.text {
                Text(text)
                    .kitSans(16)
                    .foregroundStyle(Theme.kitInk)
                    .fixedSize(horizontal: false, vertical: true)
                    .textSelection(.enabled)
            }
            if post.kind == "share" {
                sharedItem(post)
            }
            if let media = post.media {
                Button {
                    selectedAttachment = ClassroomAttachmentSelection(post: post, media: media)
                } label: {
                    Label(media.kind == .photo ? "View photo" : "Play video", systemImage: media.kind == .photo ? "photo" : "play.circle")
                }
                .buttonStyle(KitOutlineButtonStyle())
                .accessibilityHint(post.description ?? "")
            }
            ViewThatFits(in: .horizontal) {
                HStack(spacing: Space.lg) { replyButton(post); reactionMenu(post) }
                VStack(alignment: .leading) { replyButton(post); reactionMenu(post) }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .modifier(ClassroomPostSurface(card: post.media != nil))
        .accessibilityIdentifier("class.discussion.post.\(post.id.lowercase)")
    }

    @ViewBuilder private func postChips(_ post: ClassroomDiscussionPost) -> some View {
        if post.pinned == true || post.locked {
            HStack(spacing: Space.sm) {
                if post.pinned == true { ClassroomChip(title: "Pinned announcement", systemImage: "pin.fill") }
                if post.locked { ClassroomChip(title: "Replies locked", systemImage: "lock") }
            }
        }
    }

    @ViewBuilder private func sharedItem(_ post: ClassroomDiscussionPost) -> some View {
        if post.itemId != nil {
            HStack(alignment: .firstTextBaseline, spacing: Space.sm) {
                Image(systemName: "books.vertical")
                    .font(.system(size: 14))
                    .foregroundStyle(Theme.kitMoss)
                    .accessibilityHidden(true)
                Text(post.itemTitle ?? "Shared class item")
                    .kitDisplay(24)
                    .foregroundStyle(Theme.kitInk)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .accessibilityElement(children: .combine)
        } else {
            Text("Shared item is unavailable.")
                .kitSans(13)
                .foregroundStyle(Theme.kitSoft)
        }
    }

    private func postIdentity(_ post: ClassroomDiscussionPost) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(post.authorName)
                .kitSans(12, weight: .semibold)
                .foregroundStyle(Theme.kitSoft)
            if let date = post.publishedAt.flatMap(ClassroomSocialClient.date) {
                Text(date, format: .dateTime.month().day().hour().minute())
                    .kitSans(11)
                    .foregroundStyle(Theme.kitSoft)
            }
        }
    }

    @ViewBuilder private func replyButton(_ post: ClassroomDiscussionPost) -> some View {
        if post.parentId == nil && !post.locked && canContribute && policy?.comments == true {
            Button("Reply", systemImage: "arrowshape.turn.up.left") { compose("reply", parent: post) }
                .kitSans(13, weight: .semibold)
                .foregroundStyle(Theme.kitTeal)
                .frame(minHeight: Theme.minimumHitTarget)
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
                    .kitSans(13, weight: .semibold)
                    .foregroundStyle(Theme.kitTeal)
                    .frame(minHeight: Theme.minimumHitTarget)
            }
            .disabled(actionTask != nil)
        }
        if let counts = post.reactionCounts {
            let summary = ["like", "celebrate", "thanks"].compactMap { name in
                (counts[name] ?? 0) > 0 ? "\(name.capitalized) \(counts[name, default: 0])" : nil
            }.joined(separator: " · ")
            if !summary.isEmpty {
                Text(summary).kitSans(11).foregroundStyle(Theme.kitSoft)
            }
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
                Image(systemName: "ellipsis")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(Theme.kitSoft)
                    .frame(minWidth: 44, minHeight: 44)
                    .accessibilityLabel("Contribution actions")
            }
        }
    }

    // MARK: Actions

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

/// The learner's class progress in the kit's "Class progress" look: the class identity, the last seven
/// days, and the three counts the class dashboard returns. The service reports no per-day records,
/// minutes, practice mix, level or assignment title, so those board elements are not drawn (the
/// week's days are hatched as "no record").
struct NativeClassProgressView: View {
    let membership: FeedClassMembership
    let grant: WorkspaceGrant
    @Environment(\.dismiss) private var dismiss
    @Environment(\.scenePhase) private var scenePhase
    @Environment(\.dynamicTypeSize) private var typeSize
    @State private var status: Status = .loading
    @State private var retry = 0

    private enum Status {
        case loading, ready(FeedClassProgress, WorkspaceGrant), unavailable
    }

    private enum Layout {
        static let maxContentWidth: CGFloat = 630
        static let identityMinHeight: CGFloat = 84
        static let identitySpacing: CGFloat = 12
        static let sectionTop: CGFloat = 17
        static let sectionBottom: CGFloat = 9
        static let weekSpacing: CGFloat = 10
        static let weekInset: CGFloat = 6
        static let weekBottom: CGFloat = 7
        static let barArea: CGFloat = 45
        static let barMaxWidth: CGFloat = 30
        static let hatchHeight: CGFloat = 10
        static let metricInset: CGFloat = 14
        static let metricPadding: CGFloat = 9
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
                content
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, KitMetrics.pageMargin)
                    .padding(.bottom, Space.xl)
                    .frame(maxWidth: Layout.maxContentWidth)
                    .frame(maxWidth: .infinity)
            }
            .navigationTitle("My class progress")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(Theme.kitPaper, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarColorScheme(.light, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Close", systemImage: "chevron.left") { dismiss() }
                        .labelStyle(.iconOnly)
                        .tint(Theme.kitInk)
                }
            }
            .foregroundStyle(Theme.kitInk)
            .tint(Theme.kitTeal)
            .background(Theme.kitPaper.ignoresSafeArea())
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

    private var content: some View {
        VStack(alignment: .leading, spacing: 0) {
            identity
            statusContent
        }
    }

    // MARK: Identity

    private var identity: some View {
        HStack(spacing: Layout.identitySpacing) {
            ClassroomGlyph()
            VStack(alignment: .leading, spacing: 3) {
                Text(membership.title)
                    .kitSans(27, weight: .semibold, tight: true)
                    .accessibilityAddTraits(.isHeader)
                Text("\(membership.targetName) classroom")
                    .kitSans(12)
                    .foregroundStyle(Theme.kitSoft)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .frame(minHeight: Layout.identityMinHeight)
    }

    @ViewBuilder private var statusContent: some View {
        switch currentStatus {
        case .loading:
            ProgressView("Checking class progress")
                .tint(Theme.kitTeal)
                .kitSans(13)
                .foregroundStyle(Theme.kitSoft)
                .frame(maxWidth: .infinity)
                .padding(.top, Space.xl)
        case .ready(let progress, _):
            week(attempts: progress.attempts)
            counts(progress)
        case .unavailable:
            unavailable
        }
    }

    private var unavailable: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            Text("Class progress is unavailable.")
                .kitDisplay(28)
                .fixedSize(horizontal: false, vertical: true)
            Text("Check your enrollment and try again.")
                .kitSans(15)
                .foregroundStyle(Theme.kitSoft)
                .fixedSize(horizontal: false, vertical: true)
            Button("Retry") { retry += 1 }
                .buttonStyle(KitOutlineButtonStyle())
                .padding(.top, Space.sm)
        }
        .padding(.top, Space.md)
    }

    private func sectionHeader(_ title: String) -> some View {
        Text(title)
            .kitSans(17, weight: .semibold, tight: true)
            .accessibilityAddTraits(.isHeader)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.top, Layout.sectionTop)
            .padding(.bottom, Layout.sectionBottom)
    }

    // MARK: Last seven days

    /// The service counts attempts for the whole window, never per day, so every day is hatched.
    private var recentDays: [Date] {
        let now = Date()
        return (0..<7).reversed().compactMap { Calendar.current.date(byAdding: .day, value: -$0, to: now) }
    }

    private func week(attempts: Int) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(alignment: .firstTextBaseline, spacing: 10) {
                sectionHeader("Last seven days")
                HStack(alignment: .firstTextBaseline, spacing: 0) {
                    Text(attempts.formatted()).kitSans(17, tight: true)
                    Text(attempts == 1 ? " attempt" : " attempts").kitSans(10).foregroundStyle(Theme.kitSoft)
                }
                .fixedSize()
                .accessibilityElement(children: .combine)
            }
            HStack(alignment: .bottom, spacing: Layout.weekSpacing) {
                ForEach(recentDays, id: \.self) { day in
                    hatchedDay(day)
                }
            }
            .padding(.horizontal, Layout.weekInset)
            .padding(.bottom, Layout.weekBottom)
            .accessibilityHidden(true)
            KitRule()
            Text("Hatched days have no record. Attempts are counted for the whole week.")
                .kitSans(10)
                .foregroundStyle(Theme.kitSoft)
                .fixedSize(horizontal: false, vertical: true)
                .padding(.top, 4)
        }
    }

    private func hatchedDay(_ day: Date) -> some View {
        VStack(spacing: 5) {
            ZStack(alignment: .bottom) {
                Color.clear
                ClassroomHatch()
                    .frame(maxWidth: Layout.barMaxWidth)
                    .frame(height: Layout.hatchHeight)
            }
            .frame(maxWidth: .infinity)
            .frame(height: Layout.barArea)
            Text(day.formatted(.dateTime.weekday(.narrow)))
                .kitSans(10)
                .foregroundStyle(Theme.kitSoft)
        }
        .frame(maxWidth: .infinity)
    }

    // MARK: Class progress

    private func counts(_ progress: FeedClassProgress) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            sectionHeader("Class progress")
            KitRule()
            metrics(progress)
                .padding(.vertical, Layout.metricPadding)
            KitRule()
        }
    }

    @ViewBuilder private func metrics(_ progress: FeedClassProgress) -> some View {
        if typeSize >= .xxLarge {
            VStack(alignment: .leading, spacing: Layout.metricPadding) {
                metric("Assignments", value: progress.assignments)
                metric("Completed", value: progress.completedAssignments)
                metric("Attempts in the last 7 days", value: progress.attempts)
            }
        } else {
            HStack(alignment: .top, spacing: 0) {
                metric("Assignments", value: progress.assignments)
                    .frame(maxWidth: .infinity, alignment: .leading)
                dividedMetric(metric("Completed", value: progress.completedAssignments))
                dividedMetric(metric("Attempts in the last 7 days", value: progress.attempts))
            }
            .fixedSize(horizontal: false, vertical: true)
        }
    }

    private func dividedMetric(_ view: some View) -> some View {
        view
            .padding(.leading, Layout.metricInset)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            .overlay(alignment: .leading) {
                Rectangle().fill(Theme.kitRule).frame(width: KitMetrics.rule).accessibilityHidden(true)
            }
    }

    private func metric(_ title: String, value: Int) -> some View {
        VStack(alignment: .leading, spacing: 5) {
            Text(value.formatted())
                .kitDisplay(29)
            Text(title)
                .kitSans(11)
                .foregroundStyle(Theme.kitSoft)
                .fixedSize(horizontal: false, vertical: true)
        }
        .accessibilityElement(children: .combine)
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

// MARK: - Shared drawing

/// The class glyph: a 46 pt sage disc with two people in forest green.
private struct ClassroomGlyph: View {
    @ScaledMetric(relativeTo: .title2) private var size: CGFloat = 46

    var body: some View {
        Image(systemName: "person.2")
            .font(.system(size: size * 0.38, weight: .medium))
            .foregroundStyle(Theme.kitForest)
            .frame(width: size, height: size)
            .background(Theme.kitSelectedFill, in: Circle())
            .accessibilityHidden(true)
    }
}

/// A 34 pt hairline circle with a glyph, inside a 44 pt hit target.
private struct ClassroomCircleGlyph: View {
    let systemImage: String

    var body: some View {
        Image(systemName: systemImage)
            .font(.system(size: 14))
            .foregroundStyle(Theme.kitSoft)
            .frame(width: 34, height: 34)
            .overlay { Circle().stroke(Theme.kitRule, lineWidth: KitMetrics.rule) }
            .frame(width: Theme.minimumHitTarget, height: Theme.minimumHitTarget)
            .contentShape(Rectangle())
    }
}

/// A hairline capsule chip ("Pinned announcement", "Replies locked").
private struct ClassroomChip: View {
    let title: String
    let systemImage: String

    var body: some View {
        Label(title, systemImage: systemImage)
            .kitSans(12, weight: .medium)
            .foregroundStyle(Theme.kitSoft)
            .padding(.horizontal, 10)
            .padding(.vertical, 5)
            .overlay(Capsule().strokeBorder(Theme.kitBorder, lineWidth: KitMetrics.rule))
    }
}

/// A discussion item's ground: a hairline row on paper, or a paper card for a media post.
private struct ClassroomPostSurface: ViewModifier {
    let card: Bool

    @ViewBuilder func body(content: Content) -> some View {
        if card {
            content
                .padding(Space.md)
                .background(Theme.kitMenuPaper, in: RoundedRectangle(cornerRadius: 12, style: .continuous))
                .overlay {
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .strokeBorder(Theme.kitBorder, lineWidth: KitMetrics.rule)
                }
                .padding(.vertical, Space.sm)
        } else {
            content
                .padding(.vertical, Space.md)
                .overlay(alignment: .top) { KitRule() }
        }
    }
}

/// A day with no record: three thin diagonal hairlines in the bar's slot.
private struct ClassroomHatch: View {
    var body: some View {
        Canvas { context, size in
            for index in 0..<3 {
                let x = size.width * CGFloat(index + 1) / 4
                var path = Path()
                path.move(to: CGPoint(x: x - size.height * 0.4, y: size.height))
                path.addLine(to: CGPoint(x: x + size.height * 0.4, y: 0))
                context.stroke(path, with: .color(Theme.kitRule), lineWidth: 1)
            }
        }
    }
}
