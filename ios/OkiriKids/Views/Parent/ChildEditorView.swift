//
//  ChildEditorView.swift
//  OkiriKids
//
//  Add or edit a child profile (docs/okiri-kids-spec.md §2.3): a nickname typed by the parent, an
//  avatar from our set, an age band and a language. Nothing else: no full name, no birthday, no photo.
//

import Foundation
import SwiftUI

struct ChildEditorView: View {
    let model: KidsAppModel
    /// nil adds a new child.
    let profile: KidProfile?

    @Environment(\.dismiss) private var dismiss
    @State private var nickname: String
    @State private var avatar: String
    @State private var band: KidsAgeBand
    @State private var language: String
    @State private var languages: [(code: String, name: String)]
    @State private var problem: String?

    private static let maxNickname = 24

    init(model: KidsAppModel, profile: KidProfile?) {
        self.model = model
        self.profile = profile
        let langs = KidsAppModel.availableLanguages
        _languages = State(initialValue: langs)
        _nickname = State(initialValue: profile?.nickname ?? "")
        _avatar = State(initialValue: profile?.avatar ?? KidsAvatars.all.first ?? "🦊")
        _band = State(initialValue: profile?.band ?? .early)
        _language = State(initialValue: profile?.language ?? langs.first?.code ?? "fr")
    }

    private var trimmed: String { nickname.trimmingCharacters(in: .whitespacesAndNewlines) }

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Nickname", text: $nickname)
                        .textInputAutocapitalization(.words)
                        .autocorrectionDisabled()
                        .onChange(of: nickname) { _, newValue in
                            if newValue.count > Self.maxNickname {
                                nickname = String(newValue.prefix(Self.maxNickname))
                            }
                        }
                } header: {
                    Text("Nickname")
                } footer: {
                    Text("Use a nickname — no full names. It stays on this device.")
                }

                Section("Picture") {
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 4), spacing: 12) {
                        ForEach(KidsAvatars.all, id: \.self) { a in
                            Button {
                                avatar = a
                            } label: {
                                Text(a)
                                    .font(.system(size: 36))
                                    .frame(width: 60, height: 60)
                                    .background(
                                        Circle().fill(a == avatar ? Color.accentColor.opacity(0.25) : Color.clear))
                                    .overlay(
                                        Circle().stroke(a == avatar ? Color.accentColor : Color.clear, lineWidth: 2))
                            }
                            .buttonStyle(.plain)
                            .accessibilityAddTraits(a == avatar ? .isSelected : [])
                        }
                    }
                    .padding(.vertical, 4)
                }

                Section {
                    Picker("Age group", selection: $band) {
                        ForEach(KidsAgeBand.allCases, id: \.self) { b in
                            Text(b.parentTitle).tag(b)
                        }
                    }
                    .pickerStyle(.segmented)
                    Text(band.parentExplanation)
                        .font(.callout)
                        .foregroundStyle(.secondary)
                } header: {
                    Text("Age group")
                } footer: {
                    Text("This sets the games and the daily time. We never ask for a birthday.")
                }

                Section("Language to learn") {
                    if languages.isEmpty {
                        Text("No language packs are in this build.")
                            .foregroundStyle(.secondary)
                    } else {
                        Picker("Language", selection: $language) {
                            ForEach(languages, id: \.code) { l in
                                Text(l.name).tag(l.code)
                            }
                        }
                    }
                }

                if let problem {
                    Section {
                        Text(problem)
                            .foregroundStyle(.red)
                    }
                }
            }
            .navigationTitle(profile == nil ? "Add a child" : "Edit child")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save", action: save)
                        .disabled(trimmed.isEmpty)
                }
            }
        }
    }

    private func save() {
        if var existing = profile {
            existing.nickname = String(trimmed.prefix(Self.maxNickname))
            existing.avatar = avatar
            existing.band = band
            existing.language = language
            model.updateChild(existing)
            dismiss()
        } else if model.addChild(nickname: trimmed, avatar: avatar, band: band, language: language) {
            dismiss()
        } else {
            problem = "Couldn't add this child. Okiri Kids holds up to \(KidsTuning.maxProfiles) children on one device."
        }
    }
}

// MARK: - Plain-language band labels for parents

extension KidsAgeBand {
    var parentTitle: String {
        switch self {
        case .early: return "4–6"
        case .middle: return "7–9"
        case .older: return "10–12"
        }
    }

    var parentExplanation: String {
        switch self {
        case .early: return "Ages 4–6: listens and taps pictures. No reading needed; everything is spoken."
        case .middle: return "Ages 7–9: early readers. Words appear under the pictures."
        case .older: return "Ages 10–12: readers. Short sentences to build and a few more words a day."
        }
    }
}
