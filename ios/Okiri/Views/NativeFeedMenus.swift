import Foundation
import SwiftUI

// The two floating menus over the feed, in the native kit's look (design/native-kit/references/
// navigation/menus.jpg and classroom.jpg; prototype rules `.okm-*`): the account menu the avatar
// opens and the feed picker the title opens. The caller places them over a shade.

private enum Layout {
    static let accountWidth: CGFloat = 289
    static let feedWidth: CGFloat = 345
    static let accountAvatar: CGFloat = 47
    static let closeSize: CGFloat = 44
    static let routeMinHeight: CGFloat = 45
    static let routeInset: CGFloat = 18
    static let routeSpacing: CGFloat = 13
    static let routeSymbolWidth: CGFloat = 20
    static let languageTrackRadius: CGFloat = 12
    static let languageOptionRadius: CGFloat = 9
    static let languageOptionHeight: CGFloat = 44
    static let classLanguageInset: CGFloat = 24
    static let scopeTrackRadius: CGFloat = 13
    static let scopeRadius: CGFloat = 9
    static let scopeMinHeight: CGFloat = 52
    static let formatRadius: CGFloat = 11
    static let formatSpacing: CGFloat = 5
    static let applyRadius: CGFloat = 14
    static let applyMinHeight: CGFloat = 46
    static let applyArrowInset: CGFloat = 14
    static let streamUnderline: CGFloat = 2
}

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
                placeholder
            }
        }
        .frame(width: size, height: size)
        .clipShape(Circle())
        .overlay(Circle().strokeBorder(Theme.kitMenuPaper.opacity(0.72), lineWidth: 1))
        .accessibilityHidden(true)
    }

    private var placeholder: some View {
        ZStack {
            Theme.kitForest
            if identity.isGuest {
                Image(systemName: "person.fill")
                    .font(.system(size: size * 0.42, weight: .medium))
            } else {
                Text(identity.initials)
                    .font(.system(size: size * 0.33, weight: .semibold))
            }
        }
        .foregroundStyle(Theme.kitMenuPaper)
    }
}

struct NativeAccountAction: Identifiable {
    let title: String
    let symbol: String
    /// A trailing value shown before the chevron (a saved count), when the caller has a real one.
    let detail: String?
    let action: () -> Void

    init(title: String, symbol: String, detail: String? = nil, action: @escaping () -> Void) {
        self.title = title
        self.symbol = symbol
        self.detail = detail
        self.action = action
    }

    var id: String { title }
}

// MARK: - Account menu

struct NativeAccountMenu: View {
    let identity: NativeAccountIdentity
    let context: String
    let target: String
    let actions: [NativeAccountAction]
    let languages: [LanguageSwitcherRow]
    let onLanguage: (String) -> Void
    let onClose: () -> Void

    @Environment(\.dynamicTypeSize) private var typeSize

    var body: some View {
        ViewThatFits(in: .vertical) {
            content
                .fixedSize(horizontal: false, vertical: true)
            ScrollView {
                content
            }
            .scrollBounceBehavior(.basedOnSize)
        }
        .modifier(KitMenuCard(maxWidth: Layout.accountWidth))
        .accessibilityIdentifier("home.accountMenu")
    }

    private var content: some View {
        VStack(alignment: .leading, spacing: 0) {
            head
            routes
            languageBlock
        }
    }

    private var head: some View {
        HStack(alignment: .center, spacing: 11) {
            NativeAccountAvatar(identity: identity, size: Layout.accountAvatar)
            VStack(alignment: .leading, spacing: 3) {
                Text(identity.displayName)
                    .kitSans(21, weight: .bold, tight: true)
                    .lineLimit(typeSize.isAccessibilitySize ? nil : 1)
                    .accessibilityAddTraits(.isHeader)
                    .accessibilityIdentifier("home-account-name")
                Text("\(target) · \(context)")
                    .kitSans(12)
                    .foregroundStyle(Theme.kitSoft)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            KitMenuCloseButton(onClose: onClose)
        }
        .padding(.top, 16)
        .padding(.leading, 15)
        .padding(.trailing, 7)
        .padding(.bottom, 15)
    }

    private var routes: some View {
        VStack(spacing: 0) {
            KitRule(color: Theme.kitBorder)
            VStack(spacing: 0) {
                ForEach(actions) { action in
                    AccountRouteButton(action: action)
                }
            }
            .padding(.vertical, 6)
            KitRule(color: Theme.kitBorder)
        }
    }

    private var languageBlock: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(spacing: 8) {
                Image(systemName: "translate")
                    .kitSans(14)
                    .frame(width: 16)
                    .accessibilityHidden(true)
                Text("Learning language")
                    .kitSans(12, weight: .semibold)
            }
            .foregroundStyle(Theme.kitSoft)
            .accessibilityElement(children: .combine)
            .accessibilityAddTraits(.isHeader)
            if languages.isEmpty {
                Text(target)
                    .kitSans(15, weight: .semibold)
                    .padding(.leading, Layout.classLanguageInset)
                    .padding(.top, 7)
            } else {
                LanguageSegments(languages: languages, onLanguage: onLanguage)
                    .padding(.top, 9)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.top, 13)
        .padding(.horizontal, 16)
        .padding(.bottom, 15)
    }
}

private struct AccountRouteButton: View {
    let action: NativeAccountAction

    var body: some View {
        Button {
            action.action()
        } label: {
            HStack(spacing: Layout.routeSpacing) {
                Image(systemName: action.symbol)
                    .kitSans(17)
                    .foregroundStyle(Theme.kitSoft)
                    .frame(width: Layout.routeSymbolWidth)
                    .accessibilityHidden(true)
                Text(action.title)
                    .kitSans(15, weight: .semibold)
                    .foregroundStyle(Theme.kitInk)
                    .multilineTextAlignment(.leading)
                Spacer(minLength: 8)
                if let detail = action.detail {
                    Text(detail)
                        .kitSans(13, weight: .medium)
                        .foregroundStyle(Theme.kitSoft)
                }
                Image(systemName: "chevron.right")
                    .kitSans(11, weight: .semibold)
                    .foregroundStyle(Theme.kitSoft)
                    .accessibilityHidden(true)
            }
            .padding(.horizontal, Layout.routeInset)
            .padding(.vertical, 2)
            .frame(maxWidth: .infinity, minHeight: Layout.routeMinHeight, alignment: .leading)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(action.title)
        .accessibilityValue(action.detail ?? "")
    }
}

/// The learner's languages as a segmented control (rows when there are many or the text is large).
private struct LanguageSegments: View {
    let languages: [LanguageSwitcherRow]
    let onLanguage: (String) -> Void

    @Environment(\.dynamicTypeSize) private var typeSize

    var body: some View {
        options
            .padding(2)
            .background(Theme.kitSegment,
                        in: RoundedRectangle(cornerRadius: Layout.languageTrackRadius, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: Layout.languageTrackRadius, style: .continuous)
                .strokeBorder(Theme.kitBorder, lineWidth: 1))
    }

    @ViewBuilder
    private var options: some View {
        if typeSize.isAccessibilitySize || languages.count > 3 {
            let columns = Array(repeating: GridItem(.flexible(), spacing: 2),
                                count: typeSize.isAccessibilitySize ? 1 : 2)
            LazyVGrid(columns: columns, spacing: 2) {
                ForEach(languages) { row in
                    option(row)
                }
            }
        } else {
            HStack(spacing: 2) {
                ForEach(languages) { row in
                    option(row)
                }
            }
        }
    }

    private func option(_ row: LanguageSwitcherRow) -> some View {
        Button {
            onLanguage(row.code)
        } label: {
            HStack(spacing: 6) {
                Text(row.label)
                    .kitSans(14, weight: .semibold)
                    .lineLimit(1)
                    .minimumScaleFactor(0.85)
                if row.isActive {
                    Image(systemName: "checkmark")
                        .kitSans(11, weight: .bold)
                        .accessibilityHidden(true)
                }
            }
            .padding(.horizontal, 6)
            .frame(maxWidth: .infinity, minHeight: Layout.languageOptionHeight)
            .foregroundStyle(row.isActive ? Theme.kitTeal : Theme.kitInk)
            .background {
                if row.isActive {
                    RoundedRectangle(cornerRadius: Layout.languageOptionRadius, style: .continuous)
                        .fill(Theme.kitMenuPaper)
                        .shadow(color: .black.opacity(0.12), radius: 1.5, y: 1)
                }
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(row.accessibilityLabel)
        .accessibilityAddTraits(row.isActive ? .isSelected : [])
    }
}

// MARK: - Feed picker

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
        ViewThatFits(in: .vertical) {
            VStack(spacing: 0) {
                head
                middle
                foot
            }
            .fixedSize(horizontal: false, vertical: true)
            VStack(spacing: 0) {
                head
                ScrollView {
                    middle
                }
                .scrollBounceBehavior(.basedOnSize)
                foot
            }
        }
        .modifier(KitMenuCard(maxWidth: Layout.feedWidth))
        .accessibilityIdentifier("home.feedPicker")
    }

    // MARK: Head and foot

    private var head: some View {
        HStack(spacing: Space.sm) {
            Text("Your feed")
                .kitSans(23, weight: .semibold, tight: true)
                .accessibilityAddTraits(.isHeader)
                .accessibilityIdentifier("home-feed-picker-title")
                .frame(maxWidth: .infinity, alignment: .leading)
            KitMenuCloseButton(onClose: onClose)
        }
        .padding(.top, 6)
        .padding(.leading, 17)
        .padding(.trailing, 6)
    }

    private var applyDisabled: Bool {
        classroom.map { picked in !classes.memberships.contains(picked) } ?? false
    }

    private var foot: some View {
        Button {
            apply()
        } label: {
            Text("Show posts")
                .kitSans(15, weight: .semibold)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
                .padding(.vertical, 6)
                .frame(maxWidth: .infinity, minHeight: Layout.applyMinHeight)
                .overlay(alignment: .trailing) {
                    Image(systemName: "arrow.right")
                        .kitSans(14, weight: .semibold)
                        .padding(.trailing, Layout.applyArrowInset)
                        .accessibilityHidden(true)
                }
                .foregroundStyle(Theme.kitMenuPaper)
                .background(Theme.kitTeal,
                            in: RoundedRectangle(cornerRadius: Layout.applyRadius, style: .continuous))
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .disabled(applyDisabled)
        .opacity(applyDisabled ? 0.45 : 1)
        .accessibilityIdentifier("home.feedPicker.apply")
        .padding(.top, 12)
        .padding(.horizontal, 15)
        .padding(.bottom, 15)
    }

    private func apply() {
        onApply(classroom == nil ? draft : FeedSelection(), classroom)
    }

    // MARK: Middle

    private var middle: some View {
        VStack(alignment: .leading, spacing: 0) {
            sectionTitle("Workspace")
                .padding(.top, 3)
                .padding(.bottom, 9)
            scopes
            directoryStatus
            if classroom == nil {
                streams
                sectionTitle("Formats")
                    .padding(.top, 16)
                    .padding(.bottom, 9)
                formatGrid
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.top, 3)
        .padding(.horizontal, 15)
        .padding(.bottom, 2)
    }

    private func sectionTitle(_ title: String) -> some View {
        Text(title)
            .kitSans(13, weight: .semibold)
            .foregroundStyle(Theme.kitSoft)
            .accessibilityAddTraits(.isHeader)
    }

    // MARK: Workspace scopes

    private var scopes: some View {
        let columns = Array(repeating: GridItem(.flexible(), spacing: 3),
                            count: typeSize.isAccessibilitySize ? 1 : 3)
        return LazyVGrid(columns: columns, spacing: 3) {
            FeedScopeButton(title: "Personal", symbol: "person", detail: nil,
                            selected: classroom == nil, stacked: !typeSize.isAccessibilitySize) {
                classroom = nil
            }
            ForEach(classes.memberships) { membership in
                scopeButton(membership)
            }
        }
        .padding(3)
        .background(Theme.kitSegment,
                    in: RoundedRectangle(cornerRadius: Layout.scopeTrackRadius, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: Layout.scopeTrackRadius, style: .continuous)
            .strokeBorder(Theme.kitBorder, lineWidth: 1))
    }

    private func scopeButton(_ membership: FeedClassMembership) -> some View {
        FeedScopeButton(title: membership.title,
                        symbol: membership.isStaff ? "person.2" : "graduationcap",
                        detail: membership.isStaff ? "\(membership.targetName), Staff" : membership.targetName,
                        selected: classroom == membership,
                        stacked: !typeSize.isAccessibilitySize) {
            classroom = membership
        }
    }

    @ViewBuilder
    private var directoryStatus: some View {
        switch classes {
        case .loading:
            ProgressView("Checking classrooms")
                .tint(Theme.kitTeal)
                .kitSans(13)
                .foregroundStyle(Theme.kitSoft)
                .padding(.top, Space.sm)
        case .unavailable:
            Button("Retry classroom lookup", action: onRetry)
                .kitSans(14, weight: .semibold)
                .foregroundStyle(Theme.kitTeal)
                .frame(minHeight: 44)
                .padding(.top, Space.xs)
        case .disabled, .available:
            EmptyView()
        }
    }

    // MARK: Streams and formats

    private var streams: some View {
        HStack(spacing: 0) {
            ForEach(FeedStream.allCases) { stream in
                FeedStreamTab(title: stream.title, selected: draft.stream == stream) {
                    draft.selectStream(stream)
                }
            }
        }
        .background(alignment: .bottom) {
            KitRule(color: Theme.kitBorder)
        }
        .padding(.top, Space.sm)
    }

    private var formatGrid: some View {
        let columns = Array(repeating: GridItem(.flexible(), spacing: Layout.formatSpacing),
                            count: typeSize.isAccessibilitySize ? 1 : 2)
        return LazyVGrid(columns: columns, spacing: Layout.formatSpacing) {
            FeedFormatButton(title: "All formats", symbol: "square.grid.2x2", selected: draft.formats.isEmpty) {
                draft.formats.removeAll()
            }
            .accessibilityIdentifier("home.feedPicker.allFormats")
            ForEach(FeedFormat.available(for: draft.stream).filter(formats.contains)) { format in
                FeedFormatButton(title: format.title, symbol: format.symbol,
                                 selected: draft.formats.contains(format)) {
                    draft.toggle(format)
                }
            }
        }
    }
}

/// One workspace in the picker's scope track: Personal or a class.
private struct FeedScopeButton: View {
    let title: String
    let symbol: String
    let detail: String?
    let selected: Bool
    /// Symbol above the title (the 3-column track); false lays them side by side (accessibility sizes).
    let stacked: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            label
                .padding(.horizontal, stacked ? 4 : Space.md)
                .padding(.vertical, 3)
                .frame(maxWidth: .infinity, minHeight: Layout.scopeMinHeight,
                       alignment: stacked ? .center : .leading)
                .foregroundStyle(selected ? Theme.kitTeal : Theme.kitInk)
                .background {
                    if selected {
                        RoundedRectangle(cornerRadius: Layout.scopeRadius, style: .continuous)
                            .fill(Theme.kitMenuPaper)
                            .shadow(color: .black.opacity(0.12), radius: 1.5, y: 1)
                    }
                }
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(title)
        .accessibilityValue(detail ?? "")
        .accessibilityAddTraits(selected ? .isSelected : [])
    }

    @ViewBuilder
    private var label: some View {
        if stacked {
            VStack(spacing: 4) {
                symbolImage
                titleText
            }
        } else {
            HStack(spacing: Space.sm) {
                symbolImage
                titleText
                Spacer(minLength: 0)
            }
        }
    }

    private var symbolImage: some View {
        Image(systemName: symbol)
            .kitSans(16)
            .accessibilityHidden(true)
    }

    private var titleText: some View {
        Text(title)
            .kitSans(11.5, weight: .semibold)
            .lineLimit(1)
            .truncationMode(.middle)
            .minimumScaleFactor(0.85)
    }
}

/// "For you" / "Following": the selected tab's text is teal with an underline as wide as the text.
private struct FeedStreamTab: View {
    let title: String
    let selected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .kitSans(14, weight: .semibold)
                .multilineTextAlignment(.center)
                .padding(.vertical, 12)
                .overlay(alignment: .bottom) {
                    if selected {
                        RoundedRectangle(cornerRadius: 1)
                            .fill(Theme.kitTeal)
                            .frame(height: Layout.streamUnderline)
                    }
                }
                .foregroundStyle(selected ? Theme.kitTeal : Theme.kitSoft)
                .frame(maxWidth: .infinity, minHeight: 44, alignment: .bottom)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(title)
        .accessibilityAddTraits(selected ? .isSelected : [])
    }
}

/// One format tile ("All formats", "Videos", …).
private struct FeedFormatButton: View {
    let title: String
    let symbol: String
    let selected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 7) {
                Image(systemName: symbol)
                    .kitSans(14)
                    .accessibilityHidden(true)
                Text(title)
                    .kitSans(13, weight: .medium)
                    .multilineTextAlignment(.leading)
                Spacer(minLength: 0)
            }
            .padding(.horizontal, 9)
            .padding(.vertical, 4)
            .frame(maxWidth: .infinity, minHeight: 44, alignment: .leading)
            .foregroundStyle(selected ? Theme.kitTeal : Theme.kitInk)
            .background(selected ? Theme.kitSelectedFill : Color.clear,
                        in: RoundedRectangle(cornerRadius: Layout.formatRadius, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: Layout.formatRadius, style: .continuous)
                .strokeBorder(selected ? Theme.kitSelectedStroke : Theme.kitBorder, lineWidth: 1))
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(title)
        .accessibilityAddTraits(selected ? .isSelected : [])
    }
}

// MARK: - Shared pieces

private struct KitMenuCloseButton: View {
    let onClose: () -> Void

    var body: some View {
        Button(action: onClose) {
            Image(systemName: "xmark")
                .kitSans(14, weight: .semibold)
                .foregroundStyle(Theme.kitSoft)
                .frame(width: Layout.closeSize, height: Layout.closeSize)
                .contentShape(Circle())
        }
        .buttonStyle(.plain)
        .keyboardShortcut(.cancelAction)
        .accessibilityLabel("Close")
        .accessibilityIdentifier("home-menu-close")
    }
}

/// A floating card of menu paper: hairline light edge, two-layer shadow, contents clipped to the corner.
private struct KitMenuCard: ViewModifier {
    let maxWidth: CGFloat

    func body(content: Content) -> some View {
        let shape = RoundedRectangle(cornerRadius: KitMetrics.menuRadius, style: .continuous)
        return content
            .frame(maxWidth: maxWidth)
            .foregroundStyle(Theme.kitInk)
            .background(Theme.kitMenuPaper)
            .clipShape(shape)
            .overlay(shape.strokeBorder(Color.white.opacity(0.7), lineWidth: 1))
            .shadow(color: .black.opacity(0.25), radius: 22, y: 12)
            .shadow(color: .black.opacity(0.12), radius: 4, y: 2)
            .environment(\.colorScheme, .light)
            .accessibilityElement(children: .contain)
            .accessibilityAddTraits(.isModal)
    }
}
