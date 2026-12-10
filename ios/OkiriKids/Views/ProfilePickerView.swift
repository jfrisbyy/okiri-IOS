//
//  ProfilePickerView.swift
//  OkiriKids
//
//  "Who's playing?" Big avatar tiles with the nickname a grown-up typed; one tap starts Today's
//  adventure. The child is never asked anything here. The grown-up entry sits in a corner.
//

import SwiftUI

struct ProfilePickerView: View {
    let model: KidsAppModel

    private let columns = [GridItem(.adaptive(minimum: 150, maximum: 240), spacing: 20)]

    var body: some View {
        ZStack(alignment: .topTrailing) {
            ScrollView {
                VStack(spacing: 24) {
                    FoxView(pose: .wave, size: 130)
                        .padding(.top, 36)
                    Text("Who's playing?")
                        .font(KidsStyle.title)
                        .foregroundStyle(KidsStyle.ink)
                    LazyVGrid(columns: columns, spacing: 20) {
                        ForEach(model.profiles) { profile in
                            ProfileTile(profile: profile) {
                                model.audio.stop()
                                model.choose(profile.id)
                            }
                        }
                    }
                    .padding(.horizontal, 24)
                }
                .padding(.bottom, 40)
            }
            ParentEntryButton(model: model)
                .padding(16)
        }
        .kidsBackground()
    }
}

private struct ProfileTile: View {
    let profile: KidProfile
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 10) {
                PictureView(picture: profile.avatar, size: 84)
                Text(profile.nickname)
                    .font(KidsStyle.heading)
                    .foregroundStyle(KidsStyle.ink)
                    .lineLimit(1)
                    .minimumScaleFactor(0.6)
            }
            .padding(20)
            .frame(maxWidth: .infinity, minHeight: 170)
        }
        .buttonStyle(KidsTileStyle(border: KidsStyle.sun))
        .accessibilityLabel("Play as \(profile.nickname)")
    }
}
