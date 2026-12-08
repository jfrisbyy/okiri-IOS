//
//  FollowViews.swift
//  Okiri
//
//  FE-22: the follow surfaces, kept minimal and in the design system.
//   • `FeedFollowSection`: in a card's details sheet (the ⋯ button), Follow /
//     Following for the card's channel or outlet and its topics. Following a
//     channel first asks the account whether it is a channel in the target
//     language; for another language's creator it offers their linked channel or
//     the topics instead (`FollowSheetPlan`).
//   • `FollowingSection`: Profile → Feed preferences (and the feed's settings
//     sheet), the follow list with Unfollow.
//   • `FeedUnfollowAskModifier`: "Not interested" on a followed creator asks
//     "Unfollow?" (the model decides, never silently over a follow).
//
//  Every change goes through `FeedModel`; these views only draw and call it. All
//  copy is English UI text; channel, outlet and topic names come from the server
//  and the topic tree.
//

import SwiftUI

private enum FollowLayout {
    static let radius: CGFloat = 24
    static let rowMinHeight: CGFloat = 52
    static let shownHandles = 3
}

private func followIcon(_ kind: FeedFollowHandle.Kind) -> String {
    switch kind {
    case .channel: return "play.rectangle"
    case .outlet: return "newspaper"
    case .topic: return "number"
    }
}

private func followName(_ handle: FeedFollowHandle) -> String {
    if !handle.label.isEmpty { return handle.label }
    switch handle.kind {
    case .channel: return "This channel"
    case .outlet: return "This outlet"
    case .topic: return "This topic"
    }
}

// MARK: - A card's follow rows

/// Follow / Following for what a card comes from (its channel or outlet, then its topics).
struct FeedFollowSection: View {
    let model: FeedModel
    let item: FeedItem

    @Environment(AppStore.self) private var store
    /// The sheet's offer for a channel in another language (nil: none pending).
    @State private var offer: FollowSheetPlan? = nil
    @State private var offerFor: FeedFollowHandle? = nil
    @State private var checking: String? = nil
    @State private var notice: String? = nil

    var body: some View {
        let handles = Array(model.followHandles(for: item).prefix(FollowLayout.shownHandles))
        if !handles.isEmpty {
            VStack(alignment: .leading, spacing: Space.md) {
                Text("Follow")
                    .scaledFont(20, weight: .semibold)
                    .foregroundStyle(Theme.text)
                VStack(spacing: 0) {
                    ForEach(handles) { handle in
                        row(handle)
                        if handle.id != handles.last?.id {
                            Divider().overlay(Theme.border).padding(.leading, Space.lg)
                        }
                    }
                }
                .glassSurface(in: RoundedRectangle(cornerRadius: FollowLayout.radius, style: .continuous))
                if let offer, let offerFor { offerView(offer, for: offerFor) }
                if let notice {
                    Text(notice)
                        .scaledFont(14)
                        .foregroundStyle(Theme.textSecondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                Text("Only you see what you follow. The feed keeps a share for it.")
                    .scaledFont(14)
                    .foregroundStyle(Theme.textMuted)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }

    private func row(_ handle: FeedFollowHandle) -> some View {
        let following = model.isFollowing(handle)
        return HStack(spacing: Space.md) {
            Label(followName(handle), systemImage: followIcon(handle.kind))
                .scaledFont(16, weight: .semibold)
                .foregroundStyle(Theme.text)
                .lineLimit(1)
            Spacer(minLength: Space.sm)
            Button {
                Haptics.select()
                if following {
                    model.unfollow(handle, on: item)
                } else {
                    follow(handle)
                }
            } label: {
                if checking == handle.id {
                    ProgressView()
                } else {
                    Text(following ? "Following" : "Follow")
                }
            }
            .buttonStyle(GlassCapsuleButtonStyle(tint: following ? nil : Theme.primary))
            .disabled(checking != nil)
            .accessibilityLabel(following ? "Unfollow \(followName(handle))" : "Follow \(followName(handle))")
        }
        .frame(minHeight: FollowLayout.rowMinHeight)
        .padding(.horizontal, Space.lg)
    }

    /// A channel is checked first (another language's creator gets an offer instead);
    /// an outlet or a topic is followed at once.
    private func follow(_ handle: FeedFollowHandle) {
        notice = nil
        guard handle.kind == .channel else {
            finish(model.follow(handle, on: item))
            return
        }
        checking = handle.id
        Task {
            let check = await store.follows.check(channelId: handle.ref, language: model.language.code)
            checking = nil
            let plan = FollowSheetPlan.plan(for: handle, check: check, tree: model.tasteTree)
            if case .follow(let target) = plan {
                finish(model.follow(target, on: item))
            } else {
                offer = plan
                offerFor = handle
            }
        }
    }

    private func finish(_ outcome: FollowOutcome) {
        switch outcome {
        case .followed, .alreadyFollowing: notice = nil
        case .limitReached: notice = "You follow as many as Okiri keeps for one language. Unfollow something in Feed preferences first."
        case .invalid: notice = "This can't be followed."
        }
    }

    @ViewBuilder
    private func offerView(_ plan: FollowSheetPlan, for handle: FeedFollowHandle) -> some View {
        let alternatives: [FeedFollowHandle] = {
            switch plan {
            case .follow: return []
            case .otherLanguage(let linked, let topics): return (linked.map { [$0] } ?? []) + topics
            case .unavailable(let topics): return topics
            }
        }()
        VStack(alignment: .leading, spacing: Space.sm) {
            if let message = plan.message(channel: followName(handle), languageName: model.language.displayName) {
                Text(message)
                    .scaledFont(15)
                    .foregroundStyle(Theme.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            ForEach(alternatives) { alt in
                Button {
                    Haptics.select()
                    finish(model.follow(alt, on: alt.kind == .topic ? nil : item))
                    offer = nil
                    offerFor = nil
                } label: {
                    Label("Follow \(followName(alt))", systemImage: followIcon(alt.kind))
                }
                .buttonStyle(GlassCapsuleButtonStyle(tint: Theme.primary, fullWidth: true))
                .disabled(model.isFollowing(alt))
            }
        }
        .padding(Space.lg)
        .glassSurface(in: RoundedRectangle(cornerRadius: FollowLayout.radius, style: .continuous))
    }
}

// MARK: - Profile → Feed preferences

/// The follow list, with Unfollow (Profile → Feed preferences, and the feed's settings sheet).
struct FollowingSection: View {
    let model: FeedModel

    var body: some View {
        let follows = model.followList.active
        VStack(alignment: .leading, spacing: Space.md) {
            Text("Following")
                .scaledFont(20, weight: .semibold)
                .foregroundStyle(Theme.text)
            if follows.isEmpty {
                Text("Follow a channel, an outlet or a topic from a card's ⋯ button, and the feed keeps a share for it. Only you see what you follow.")
                    .scaledFont(15)
                    .foregroundStyle(Theme.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
            } else {
                VStack(spacing: 0) {
                    ForEach(follows, id: \.key) { entry in
                        row(entry.handle)
                        if entry.key != follows.last?.key {
                            Divider().overlay(Theme.border).padding(.leading, Space.lg)
                        }
                    }
                }
                .glassSurface(in: RoundedRectangle(cornerRadius: FollowLayout.radius, style: .continuous))
            }
        }
        .task { model.syncFollows() }
    }

    private func row(_ handle: FeedFollowHandle) -> some View {
        HStack(spacing: Space.md) {
            Label(followName(handle), systemImage: followIcon(handle.kind))
                .scaledFont(16, weight: .semibold)
                .foregroundStyle(Theme.text)
                .lineLimit(1)
            Spacer(minLength: Space.sm)
            Button("Unfollow") {
                Haptics.select()
                model.unfollow(handle, surface: .settings)
            }
            .buttonStyle(GlassCapsuleButtonStyle())
            .accessibilityLabel("Unfollow \(followName(handle))")
        }
        .frame(minHeight: FollowLayout.rowMinHeight)
        .padding(.horizontal, Space.lg)
    }
}

// MARK: - "Unfollow?"

/// "Not interested" on a card from a followed channel or outlet asks first.
struct FeedUnfollowAskModifier: ViewModifier {
    let model: FeedModel

    func body(content: Content) -> some View {
        let name = model.unfollowAsk.map { followName($0.handle) } ?? ""
        content
            .confirmationDialog("Unfollow \(name)?",
                                isPresented: Binding(get: { model.unfollowAsk != nil }, set: { _ in }),
                                titleVisibility: .visible) {
                Button("Unfollow", role: .destructive) {
                    Haptics.tap()
                    model.answerUnfollowAsk(unfollow: true)
                }
                Button("Keep following", role: .cancel) {
                    model.answerUnfollowAsk(unfollow: false)
                }
            } message: {
                Text("You follow \(name). Unfollow to see less like this.")
            }
    }
}
