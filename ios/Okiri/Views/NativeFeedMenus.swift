import Foundation
import SwiftUI

struct NativeAccountIdentity {
    let name: String?
    let avatarURL: String?
    let isGuest: Bool

    var displayName: String {
        if isGuest { return "Guest learner" }
        let name = name?.trimmingCharacters(in: .whitespacesAndNewlines)
        return name.flatMap { $0.isEmpty ? nil : $0 } ?? "Learner"
    }

    var initials: String {
        String(displayName.split(separator: " ").prefix(2).compactMap(\.first))
    }

    var photo: URL? {
        guard let avatarURL, let url = URL(string: avatarURL), url.scheme == "https" else { return nil }
        return url
    }
}

struct NativeAccountAvatar: View {
    let identity: NativeAccountIdentity
    var size: CGFloat = 44

    var body: some View {
        AsyncImage(url: identity.photo) { phase in
            if let image = phase.image {
                image.resizable().scaledToFill()
            } else {
                ZStack {
                    Theme.feedForest
                    if identity.isGuest {
                        Image(systemName: "person.fill")
                    } else {
                        Text(identity.initials)
                            .font(.system(size: size * 0.33, weight: .semibold))
                    }
                }
                .foregroundStyle(Theme.feedPaper)
            }
        }
        .frame(width: size, height: size)
        .clipShape(Circle())
        .overlay(Circle().strokeBorder(Theme.feedPaper.opacity(0.72), lineWidth: 1))
        .accessibilityHidden(true)
    }
}

struct NativeAccountAction: Identifiable {
    let title: String
    let symbol: String
    let action: () -> Void

    var id: String { title }
}

struct NativeAccountMenu: View {
    let identity: NativeAccountIdentity
    let context: String
    let target: String
    let actions: [NativeAccountAction]
    let languages: [LanguageSwitcherRow]
    let onLanguage: (String) -> Void
    let onClose: () -> Void

    var body: some View {
        NativeFeedPanel(maxWidth: 334) {
            VStack(alignment: .leading, spacing: Space.md) {
                HStack(alignment: .center, spacing: Space.md) {
                    NativeAccountAvatar(identity: identity)
                    VStack(alignment: .leading, spacing: Space.xs) {
                        Text(identity.displayName)
                            .font(.title3.weight(.semibold))
                            .accessibilityAddTraits(.isHeader)
                            .accessibilityIdentifier("home-account-name")
                        Text("\(target) · \(context)")
                            .font(.subheadline)
                            .foregroundStyle(Theme.feedForest)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    NativeFeedMenuClose(onClose: onClose)
                }
                Divider()
                VStack(spacing: 2) {
                    ForEach(actions) { action in
                        Button {
                            action.action()
                        } label: {
                            HStack(spacing: Space.md) {
                                Image(systemName: action.symbol)
                                    .frame(width: 22)
                                    .accessibilityHidden(true)
                                Text(action.title)
                                    .font(.body.weight(.semibold))
                                Spacer(minLength: Space.sm)
                                Image(systemName: "chevron.right")
                                    .font(.caption.weight(.semibold))
                                    .accessibilityHidden(true)
                            }
                            .frame(minHeight: 44)
                            .contentShape(Rectangle())
                        }
                        .buttonStyle(.plain)
                    }
                }
                if !languages.isEmpty {
                    Divider()
                    Text("Learning language")
                        .font(.subheadline.weight(.semibold))
                        .accessibilityAddTraits(.isHeader)
                    ForEach(languages) { row in
                        NativeFeedChoice(row.label, symbol: "globe", selected: row.isActive) { onLanguage(row.code) }
                            .accessibilityLabel(row.accessibilityLabel)
                    }
                }
            }
        }
        .accessibilityIdentifier("home.accountMenu")
    }
}

struct NativeFeedPicker: View {
    let classes: FeedClassDirectoryState
    let formats: [FeedFormat]
    let onApply: (FeedSelection, FeedClassMembership?) -> Void
    let onRetry: () -> Void
    let onClose: () -> Void

    @State private var draft: FeedSelection
    @State private var classroom: FeedClassMembership?
    @Environment(\.dynamicTypeSize) private var typeSize

    init(selection: FeedSelection, activeClass: FeedClassMembership?, classes: FeedClassDirectoryState,
         formats: [FeedFormat] = FeedFormat.allCases, onApply: @escaping (FeedSelection, FeedClassMembership?) -> Void,
         onRetry: @escaping () -> Void, onClose: @escaping () -> Void) {
        self.classes = classes
        self.formats = formats
        self.onApply = onApply
        self.onRetry = onRetry
        self.onClose = onClose
        _draft = State(initialValue: selection)
        _classroom = State(initialValue: activeClass)
    }

    var body: some View {
        NativeFeedPanel(maxWidth: 430) {
            VStack(alignment: .leading, spacing: Space.md) {
                HStack {
                    Text("Your feed")
                        .font(.title2.weight(.semibold))
                        .accessibilityAddTraits(.isHeader)
                        .accessibilityIdentifier("home-feed-picker-title")
                    Spacer()
                    NativeFeedMenuClose(onClose: onClose)
                }
                workspaceChoices
                if classroom == nil {
                    streamChoices
                    formatChoices
                } else {
                    Text("Class material appears when your classroom provides eligible content.")
                        .font(.subheadline)
                        .foregroundStyle(Theme.feedForest)
                }
                Button {
                    onApply(classroom == nil ? draft : FeedSelection(), classroom)
                } label: {
                    HStack {
                        Spacer(minLength: 0)
                        Text("Apply")
                            .font(.body.weight(.semibold))
                        Spacer(minLength: 0)
                        Image(systemName: "arrow.right")
                            .accessibilityHidden(true)
                    }
                    .padding(.horizontal, Space.lg)
                    .frame(minHeight: 48)
                    .background(Theme.feedForest, in: RoundedRectangle(cornerRadius: 14))
                    .foregroundStyle(Theme.feedPaper)
                }
                .buttonStyle(.plain)
                .disabled(classroom.map { picked in !classes.memberships.contains(picked) } ?? false)
                .accessibilityIdentifier("home.feedPicker.apply")
            }
        }
        .accessibilityIdentifier("home.feedPicker")
    }

    private var workspaceChoices: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            Text("Workspace")
                .font(.subheadline.weight(.semibold))
                .accessibilityAddTraits(.isHeader)
            NativeFeedChoice("Personal", symbol: "person", selected: classroom == nil) { classroom = nil }
            ForEach(classes.memberships) { membership in
                NativeFeedChoice(membership.title, symbol: "graduationcap", selected: classroom == membership,
                                 detail: membership.targetName) { classroom = membership }
            }
            switch classes {
            case .loading:
                ProgressView("Checking classrooms")
                    .tint(Theme.feedForest)
            case .unavailable:
                Button("Retry classroom lookup", action: onRetry)
                    .font(.subheadline.weight(.semibold))
                    .frame(minHeight: 44)
            case .disabled, .available:
                EmptyView()
            }
        }
    }

    private var streamChoices: some View {
        HStack(spacing: Space.sm) {
            ForEach(FeedStream.allCases) { stream in
                NativeFeedChoice(stream.title, selected: draft.stream == stream) { draft.selectStream(stream) }
            }
        }
    }

    private var formatChoices: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            Text("Formats")
                .font(.subheadline.weight(.semibold))
                .accessibilityAddTraits(.isHeader)
            let columns = Array(repeating: GridItem(.flexible(), spacing: Space.sm),
                                count: typeSize.isAccessibilitySize ? 1 : 2)
            LazyVGrid(columns: columns, spacing: Space.sm) {
                NativeFeedChoice("All formats", symbol: "square.grid.2x2", selected: draft.formats.isEmpty) {
                    draft.formats.removeAll()
                }
                ForEach(FeedFormat.available(for: draft.stream).filter(formats.contains)) { format in
                    NativeFeedChoice(format.title, symbol: format.symbol, selected: draft.formats.contains(format)) {
                        draft.toggle(format)
                    }
                }
            }
        }
    }
}

private struct NativeFeedChoice: View {
    let title: String
    var symbol: String?
    let selected: Bool
    var detail: String?
    let action: () -> Void

    init(_ title: String, symbol: String? = nil, selected: Bool, detail: String? = nil, action: @escaping () -> Void) {
        self.title = title
        self.symbol = symbol
        self.selected = selected
        self.detail = detail
        self.action = action
    }

    var body: some View {
        Button(action: action) {
            HStack(spacing: Space.sm) {
                if let symbol {
                    Image(systemName: symbol)
                        .accessibilityHidden(true)
                }
                VStack(alignment: .leading, spacing: Space.xs) {
                    Text(title)
                        .font(.subheadline.weight(.semibold))
                    if let detail {
                        Text(detail)
                            .font(.footnote)
                    }
                }
                Spacer(minLength: 0)
                if selected {
                    Image(systemName: "checkmark")
                        .font(.caption.weight(.semibold))
                        .accessibilityHidden(true)
                }
            }
            .multilineTextAlignment(.leading)
            .padding(.horizontal, Space.md)
            .padding(.vertical, Space.sm)
            .frame(minHeight: 44)
            .background(selected ? Theme.feedPeach : Theme.feedForest.opacity(0.06),
                        in: RoundedRectangle(cornerRadius: 12))
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(selected ? .isSelected : [])
    }
}

private struct NativeFeedMenuClose: View {
    let onClose: () -> Void

    var body: some View {
        Button(action: onClose) {
            Image(systemName: "xmark")
                .font(.subheadline.weight(.semibold))
                .frame(width: 44, height: 44)
                .background(Theme.feedForest.opacity(0.06), in: Circle())
        }
        .buttonStyle(.plain)
        .keyboardShortcut(.cancelAction)
        .accessibilityLabel("Close")
        .accessibilityIdentifier("home-menu-close")
    }
}

private struct NativeFeedPanel<Content: View>: View {
    let maxWidth: CGFloat
    @ViewBuilder let content: Content

    var body: some View {
        ViewThatFits(in: .vertical) {
            content
                .fixedSize(horizontal: false, vertical: true)
            ScrollView {
                content
            }
            .scrollBounceBehavior(.basedOnSize)
        }
        .padding(Space.lg)
        .frame(maxWidth: maxWidth)
        .foregroundStyle(Theme.feedInk)
        .background(Theme.feedPaper, in: RoundedRectangle(cornerRadius: 24, style: .continuous))
        .shadow(color: .black.opacity(0.25), radius: 24, y: 6)
        .accessibilityElement(children: .contain)
        .accessibilityAddTraits(.isModal)
    }
}
