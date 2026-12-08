//
//  NewsPreferencesView.swift
//  Okiri
//
//  FE-14: "News" in Feed preferences (Profile and the feed's settings sheet).
//  The learner sets how much International, My country and My interests news
//  they want (Less · Normal · More) and which country "My country" means; the
//  outlets they follow are in "Following". Every change goes through
//  `NewsPreferenceStore`; this view only draws and calls it. All copy is
//  English UI text; country names come from the system.
//

import Foundation
import SwiftUI

struct NewsPreferencesSection: View {
    @Environment(AppStore.self) private var store

    private var code: String { store.currentTargetLanguage.code }
    private var prefs: NewsPreferences { store.newsPreferences.preferences(language: code) }
    private var deviceRegion: String? { Locale.current.region?.identifier }

    var body: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            Text("News")
                .scaledFont(20, weight: .semibold)
                .foregroundStyle(Theme.text)
            VStack(alignment: .leading, spacing: Space.lg) {
                ForEach(NewsMixBucket.allCases) { bucket in
                    VStack(alignment: .leading, spacing: Space.sm) {
                        Text(bucket.label)
                            .scaledFont(15, weight: .semibold)
                            .foregroundStyle(Theme.text)
                        Picker(bucket.label, selection: emphasisBinding(bucket)) {
                            ForEach(NewsEmphasis.allCases) { Text($0.label).tag($0) }
                        }
                        .pickerStyle(.segmented)
                    }
                }
                countryRow
            }
            .padding(Space.lg)
            .glassSurface(in: RoundedRectangle(cornerRadius: NewsPreferencesLayout.radius, style: .continuous))
            Text("Every story is Okiri's own summary at your level, with a link to the original. The feed also learns from what you read and skip.")
                .scaledFont(14)
                .foregroundStyle(Theme.textMuted)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    private var countryRow: some View {
        HStack(spacing: Space.md) {
            Text("My country")
                .scaledFont(15, weight: .semibold)
                .foregroundStyle(Theme.text)
            Spacer(minLength: Space.sm)
            Picker("My country", selection: countryBinding) {
                Text(deviceLabel).tag(String?.none)
                ForEach(NewsPreferencesLayout.regions, id: \.self) { code in
                    Text(NewsPreferencesLayout.name(code)).tag(String?.some(code))
                }
            }
            .pickerStyle(.menu)
            .tint(Theme.primary)
        }
    }

    private var deviceLabel: String {
        guard let region = deviceRegion, NewsPreferences.isCountryCode(region.uppercased()) else { return "This device's region" }
        return "This device (\(NewsPreferencesLayout.name(region.uppercased())))"
    }

    private func emphasisBinding(_ bucket: NewsMixBucket) -> Binding<NewsEmphasis> {
        Binding(get: { prefs.emphasis(for: bucket) },
                set: { value in
                    Haptics.select()
                    store.newsPreferences.update(language: code) { $0.setEmphasis(value, for: bucket) }
                })
    }

    private var countryBinding: Binding<String?> {
        Binding(get: { prefs.countryOverride },
                set: { value in
                    Haptics.select()
                    store.newsPreferences.update(language: code) { $0.countryOverride = value }
                })
    }
}

/// Drawing values and the region list (design tokens and system data, not engine constants).
private enum NewsPreferencesLayout {
    static let radius: CGFloat = 24

    /// Two-letter ISO regions, sorted by their name in the learner's own locale.
    static let regions: [String] = Locale.Region.isoRegions
        .map(\.identifier)
        .filter { NewsPreferences.isCountryCode($0) }
        .sorted { name($0).localizedCaseInsensitiveCompare(name($1)) == .orderedAscending }

    static func name(_ code: String) -> String {
        Locale.current.localizedString(forRegionCode: code) ?? code
    }
}
