//
//  FeedPostChrome.swift
//  Okiri
//
//  The native kit's post chrome (design/native-kit/, references/navigation/menus.jpg and
//  references/motion/swipe.html): what travels with every post in the feed.
//   • `FeedPostCaption`: the post's line, large, with an optional gloss under it;
//   • `FeedPostByline`: the creator's mark and name (opens the creator's page) and Follow;
//   • `FeedPostActions`: bookmark and "Show again later" on the right, plain glyphs, no counts;
//   • `FeedPostDeck`: the three together, pinned to the bottom of a post;
//   • `FeedPostKicker`: the small line naming what a post is ("News · <outlet>").
//
//  The fixed toolbar (avatar, feed selector, Search) belongs to `AppHomeView`; these move with
//  their own post. Nothing here decides anything: following goes through `FeedModel`, saving and
//  "Show again" through the feed screen's `FeedCardActions`. All text is English UI copy or the
//  post's own (the creator's name, the title); no target-language text is authored here.
//

import Foundation
import SwiftUI

private enum Layout {
    static let captionLarge: CGFloat = 28
    static let captionMedium: CGFloat = 23
    static let captionSmall: CGFloat = 19
    static let captionGap: CGFloat = 6
    static let glossSize: CGFloat = 16
    static let bylineGap: CGFloat = 7
    static let bylineSize: CGFloat = 14
    static let followSize: CGFloat = 12
    static let followRadius: CGFloat = 8
    static let actionGlyph: CGFloat = 21
    /// The two 44 pt action targets overlap by this much, as in the kit (33 pt apart).
    static let actionOverlap: CGFloat = 11
    static let kickerSize: CGFloat = 12
    static let deckSpacing: CGFloat = 9
}

// MARK: - Tone

/// What a post's chrome is drawn over.
enum FeedPostTone {
    /// A picture or a dark ground: white text with a soft shadow.
    case picture
    /// Paper: ink text, no shadow.
    case paper

    var primary: Color {
        switch self {
        case .picture: return .white
        case .paper: return Theme.kitInk
        }
    }

    var secondary: Color {
        switch self {
        case .picture: return Color(hex: "FFF9EC")
        case .paper: return Theme.kitSoft
        }
    }

    var shadow: Color {
        switch self {
        case .picture: return Color(hex: "162B22").opacity(0.5)
        case .paper: return .clear
        }
    }

    var hairline: Color {
        switch self {
        case .picture: return Color.white.opacity(0.8)
        case .paper: return Theme.kitInk.opacity(0.7)
        }
    }
}

// MARK: - Kicker

/// The small line naming what a post is, parts joined by a dot ("News · Le Monde").
struct FeedPostKicker: View {
    let parts: [String]
    var tone: FeedPostTone = .picture

    var body: some View {
        let shown = parts.map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }.filter { !$0.isEmpty }
        if !shown.isEmpty {
            Text(shown.joined(separator: "  ·  "))
                .kitSans(Layout.kickerSize, weight: .semibold)
                .foregroundStyle(tone.secondary)
                .shadow(color: tone.shadow, radius: 4, y: 1)
                .lineLimit(1)
                .accessibilityLabel(shown.joined(separator: ", "))
        }
    }
}

// MARK: - Caption

/// A post's own line, large, and an optional gloss under it. Tapping it opens the post's details.
struct FeedPostCaption: View {
    let title: String
    var gloss: String? = nil
    var tone: FeedPostTone = .picture
    var onTap: (() -> Void)? = nil

    private var size: CGFloat {
        if title.count <= Tuning.feedPostCaptionLargeMaxCharacters { return Layout.captionLarge }
        if title.count <= Tuning.feedPostCaptionMediumMaxCharacters { return Layout.captionMedium }
        return Layout.captionSmall
    }

    var body: some View {
        VStack(alignment: .leading, spacing: Layout.captionGap) {
            Text(title)
                .kitSans(size, weight: .semibold, tight: true)
                .foregroundStyle(tone.primary)
                .lineLimit(Tuning.feedPostCaptionMaxLines)
                .minimumScaleFactor(0.85)
                .fixedSize(horizontal: false, vertical: true)
                .accessibilityAddTraits(.isHeader)
            if let gloss, !gloss.isEmpty {
                Text(gloss)
                    .kitSans(Layout.glossSize)
                    .foregroundStyle(tone.secondary)
                    .lineLimit(2)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .shadow(color: tone.shadow, radius: 5, y: 1)
        .multilineTextAlignment(.leading)
        .frame(maxWidth: .infinity, alignment: .leading)
        .contentShape(Rectangle())
        .onTapGesture { onTap?() }
        .accessibilityElement(children: .combine)
        .accessibilityHint(onTap == nil ? "" : "Shows details about this post")
        .accessibilityAction(named: Text("More about this post")) { onTap?() }
    }
}

// MARK: - Creator mark

/// A creator's round mark: their initial in the kit's italic serif on cream.
struct FeedCreatorMark: View {
    let monogram: String
    var size: CGFloat = KitMetrics.bylineAvatar
    var tone: FeedPostTone = .picture

    var body: some View {
        Text(monogram.lowercased())
            .font(.system(size: size * 0.6, weight: .regular, design: .serif).italic())
            .foregroundStyle(Theme.kitTeal)
            .frame(width: size, height: size)
            .background(Theme.kitCream, in: Circle())
            .overlay(Circle().strokeBorder(tone == .picture ? Color.white.opacity(0.5) : Theme.kitRule, lineWidth: 1))
            .accessibilityHidden(true)
    }
}

// MARK: - Byline

/// The creator's mark and name. The whole row is one button: it opens the creator's page, or the
/// post's details when the post has no page to open.
struct FeedPostByline: View {
    let line: FeedCreatorLine
    var tone: FeedPostTone = .picture
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: Layout.bylineGap) {
                FeedCreatorMark(monogram: line.monogram, tone: tone)
                Text(line.name)
                    .kitSans(Layout.bylineSize, weight: .semibold)
                    .foregroundStyle(tone.primary)
                    .lineLimit(1)
                if line.isOfficial {
                    Image(systemName: "checkmark.seal.fill")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundStyle(tone == .picture ? Theme.kitPeach : Theme.kitAmberText)
                        .accessibilityHidden(true)
                }
            }
            .shadow(color: tone.shadow, radius: 4, y: 1)
            .frame(minHeight: Theme.minimumHitTarget)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(line.accessibilityLabel)
        .accessibilityHint(line.accessibilityHint)
        .accessibilityAddTraits(.isButton)
        .accessibilityIdentifier("feed-post-creator")
    }
}

// MARK: - Follow

/// Follow or Following for the post's own channel or outlet, in the kit's small outlined box.
/// A channel is checked with the account first, as in the details sheet; when the answer is an
/// offer (another language's creator), the details sheet takes over.
struct FeedPostFollowButton: View {
    let model: FeedModel
    let item: FeedItem
    let handle: FeedFollowHandle
    var tone: FeedPostTone = .picture
    /// The follow needs the details sheet's fuller choices.
    let onNeedsDetails: () -> Void

    @Environment(AppStore.self) private var store
    @State private var checking = false

    private var following: Bool { model.isFollowing(handle) }

    private var name: String { handle.label.isEmpty ? "this creator" : handle.label }

    var body: some View {
        Button(action: toggle) {
            label
                .kitSans(Layout.followSize, weight: .medium)
                .foregroundStyle(tone.primary)
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(followingFill, in: RoundedRectangle(cornerRadius: Layout.followRadius, style: .continuous))
                .overlay(RoundedRectangle(cornerRadius: Layout.followRadius, style: .continuous)
                    .strokeBorder(tone.hairline, lineWidth: 1))
                .shadow(color: tone.shadow, radius: 4, y: 1)
                .frame(minWidth: Theme.minimumHitTarget, minHeight: Theme.minimumHitTarget)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .disabled(checking)
        .accessibilityLabel(following ? "Unfollow \(name)" : "Follow \(name)")
        .accessibilityAddTraits(following ? .isSelected : [])
        .accessibilityIdentifier("feed-post-follow")
    }

    @ViewBuilder
    private var label: some View {
        if checking {
            ProgressView().controlSize(.mini).tint(tone.primary)
        } else if following {
            Text("Following")
        } else {
            Text("Follow")
        }
    }

    private var followingFill: Color {
        guard following else { return .clear }
        return tone == .picture ? Color.white.opacity(0.18) : Theme.kitSelectedFill
    }

    private func toggle() {
        Haptics.select()
        if following {
            model.unfollow(handle, on: item)
            return
        }
        guard handle.kind == .channel else {
            finish(model.follow(handle, on: item))
            return
        }
        checking = true
        Task {
            let check = await store.follows.check(channelId: handle.ref, language: model.language.code)
            checking = false
            let plan = FollowSheetPlan.plan(for: handle, check: check, tree: model.tasteTree)
            if case .follow(let target) = plan {
                finish(model.follow(target, on: item))
            } else {
                onNeedsDetails()
            }
        }
    }

    /// A follow the list could not take (the limit, an invalid handle) is explained in the details sheet.
    private func finish(_ outcome: FollowOutcome) {
        switch outcome {
        case .followed, .alreadyFollowing:
            break
        case .limitReached, .invalid:
            onNeedsDetails()
        }
    }
}

// MARK: - Actions

/// Bookmark and "Show again later", stacked at the trailing edge: plain glyphs, never a count.
struct FeedPostActions: View {
    let isSaved: Bool
    let allowsSave: Bool
    /// nil when this post cannot be asked for again.
    let showAgainRequested: Bool?
    var tone: FeedPostTone = .picture
    let onSave: () -> Void
    let onShowAgain: () -> Void

    var body: some View {
        VStack(spacing: -Layout.actionOverlap) {
            if allowsSave {
                glyph(isSaved ? "bookmark.fill" : "bookmark", tint: tone.primary, action: onSave)
                    .accessibilityLabel(isSaved ? "Remove from saved" : "Save")
                    .accessibilityAddTraits(isSaved ? .isSelected : [])
                    .accessibilityIdentifier("feed-post-save")
            }
            if let showAgainRequested {
                glyph("clock.arrow.circlepath", tint: showAgainRequested ? onTint : tone.primary, action: onShowAgain)
                    .accessibilityLabel(showAgainRequested ? "Cancel show again later" : "Show again later")
                    .accessibilityHint("Asks the feed to bring this post back another time")
                    .accessibilityAddTraits(showAgainRequested ? .isSelected : [])
                    .accessibilityIdentifier("feed-post-show-again")
            }
        }
    }

    private var onTint: Color {
        switch tone {
        case .picture: return Theme.kitPeach
        case .paper: return Theme.kitAmberText
        }
    }

    private func glyph(_ systemImage: String, tint: Color, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: systemImage)
                .font(.system(size: Layout.actionGlyph, weight: .regular))
                .foregroundStyle(tint)
                .shadow(color: tone.shadow, radius: 4, y: 1)
                .frame(width: Theme.minimumHitTarget, height: Theme.minimumHitTarget)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}

/// The single quiet "more" control a practice post keeps where a picture post has its actions.
struct FeedPostMoreButton: View {
    var tone: FeedPostTone = .picture
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: "ellipsis")
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(tone.primary.opacity(0.9))
                .shadow(color: tone.shadow, radius: 4, y: 1)
                .frame(width: Theme.minimumHitTarget, height: Theme.minimumHitTarget)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel("More about this card")
        .accessibilityIdentifier("feed-post-more")
    }
}

// MARK: - Deck

/// What sits at the bottom of a post and travels with it: the caption (when the post does not draw
/// its own headline), the creator's byline with Follow, and the actions at the trailing edge.
struct FeedPostDeck: View {
    let item: FeedItem
    let model: FeedModel
    let actions: FeedCardActions
    /// The caption, for a post whose picture fills the page; nil where the post prints its own headline.
    var title: String? = nil
    var gloss: String? = nil
    var tone: FeedPostTone = .picture

    private var line: FeedCreatorLine { FeedCreatorLine.of(item) }

    /// The channel or outlet this post lets the learner follow (never a topic: the byline names a creator).
    private var followHandle: FeedFollowHandle? {
        model.followHandles(for: item).first { $0.kind != .topic }
    }

    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            VStack(alignment: .leading, spacing: Layout.deckSpacing) {
                if let title, !title.isEmpty {
                    FeedPostCaption(title: title, gloss: gloss, tone: tone, onTap: { actions.showDetails(item) })
                        .padding(.trailing, KitMetrics.actionClearance - 14)
                }
                bylineRow
            }
            trailing
                .offset(x: 11)
        }
        .padding(.leading, KitMetrics.deckLeading)
        .padding(.trailing, KitMetrics.deckTrailing)
    }

    @ViewBuilder
    private var bylineRow: some View {
        if item.kind.isContent, !line.name.isEmpty {
            HStack(spacing: 6) {
                FeedPostByline(line: line, tone: tone, onTap: openCreator)
                if let followHandle {
                    FeedPostFollowButton(model: model, item: item, handle: followHandle, tone: tone,
                                         onNeedsDetails: { actions.showDetails(item) })
                }
                Spacer(minLength: 0)
            }
            .padding(.trailing, KitMetrics.actionClearance)
        } else {
            Color.clear
                .frame(height: Theme.minimumHitTarget)
                .allowsHitTesting(false)
                .accessibilityHidden(true)
        }
    }

    @ViewBuilder
    private var trailing: some View {
        if item.kind.isContent {
            FeedPostActions(
                isSaved: model.isSaved(item),
                allowsSave: FeedChromeRules.allowsSave(item.kind) && model.canSaveCurrentMaterial(item),
                showAgainRequested: actions.showAgainState(item),
                tone: tone,
                onSave: { actions.toggleSave(item) },
                onShowAgain: { actions.showAgain(item) }
            )
        } else {
            FeedPostMoreButton(tone: tone) { actions.showDetails(item) }
        }
    }

    /// The creator's name: its source page when the post has one and the page is routed, else the
    /// details sheet.
    private func openCreator() {
        if let source = SourceRef.of(item), let open = actions.onOpenSource {
            Haptics.tap()
            open(source)
        } else {
            actions.showDetails(item)
        }
    }
}
