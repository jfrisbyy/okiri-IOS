//
//  SmartSearchLauncher.swift
//  Okiri
//
//  The middle of For you's top bar (docs/redesign-pass3-notes.md, "Decided: smart
//  search"): a single, label-free glass search icon between the level ring and the
//  avatar. Tapping it opens the search screen WITHOUT the system's slide-up: the
//  screen starts with its field the size of this icon, in the same place, widens it
//  into the search field (a short width animation; none under Reduce Motion) and
//  fades its page in over the feed.
//
//  The owner of the top bar keeps one `Bool` (`isOpen`) so the feed can pause its
//  player while search is up; everything else lives here and in SmartSearchView.
//

import Foundation
import SwiftUI

/// Drawing values shared by the launcher and the screen's field (design tokens).
enum SmartSearchChrome {
    /// The icon's size: the level ring's and the avatar's (FeedView `Layout.ringButton`).
    static let iconSize: CGFloat = 46
    /// The field's corner (a capsule at the icon's height).
    static let fieldHeight: CGFloat = 46
}

/// The glass search icon. Presents the search screen over whatever holds it.
struct SmartSearchTopButton: View {
    @Binding var isOpen: Bool
    @Environment(AppStore.self) private var store

    var body: some View {
        GlassCircleButton(systemImage: "magnifyingglass", accessibilityLabel: "Search",
                          size: SmartSearchChrome.iconSize) {
            Haptics.tap()
            SmartSearchPresentation.set($isOpen, true)
        }
        .accessibilityHint("Search videos, web pages, news, lessons and your Library")
        .fullScreenCover(isPresented: $isOpen) {
            SmartSearchView(onClosed: { SmartSearchPresentation.set($isOpen, false) })
                .environment(store)
                .presentationBackground(.clear)
        }
    }
}

/// The cover comes and goes without the system's slide: the screen animates itself.
enum SmartSearchPresentation {
    static func set(_ binding: Binding<Bool>, _ value: Bool) {
        var transaction = Transaction()
        transaction.disablesAnimations = true
        withTransaction(transaction) { binding.wrappedValue = value }
    }
}
