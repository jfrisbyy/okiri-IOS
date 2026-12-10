//
//  StickerBookView.swift
//  OkiriKids
//
//  The sticker book (docs/okiri-kids-spec.md §5.6): every sticker the child earned, for an
//  adventure, a song learned or a story finished. Empty spots are plain and neutral, never a
//  "missing" mark. Nothing here can be bought.
//

import SwiftUI

struct StickerBookView: View {
    let model: KidsAppModel
    @Environment(\.dismiss) private var dismiss

    private let columns = [GridItem(.adaptive(minimum: 84, maximum: 130), spacing: 14)]

    private var stickers: [KidsSticker] { model.activeRecord?.rewards.stickers ?? [] }

    /// Room for a few more after the last sticker, in whole rows of four.
    private var emptySlots: Int {
        let total = max(8, ((stickers.count + 4 + 3) / 4) * 4)
        return total - stickers.count
    }

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text("Sticker book")
                    .font(KidsStyle.title)
                    .foregroundStyle(KidsStyle.ink)
                    .accessibilityAddTraits(.isHeader)
                Spacer()
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "xmark")
                        .font(.system(size: 22, weight: .bold))
                        .foregroundStyle(KidsStyle.softInk)
                        .frame(width: KidsStyle.minTap, height: KidsStyle.minTap)
                        .background(Circle().fill(KidsStyle.card))
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Close")
            }
            .padding(20)
            ScrollView {
                LazyVGrid(columns: columns, spacing: 14) {
                    ForEach(stickers) { sticker in
                        StickerSlot(sticker: sticker)
                    }
                    ForEach(0..<emptySlots, id: \.self) { _ in
                        StickerSlot(sticker: nil)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 32)
            }
        }
        .kidsBackground()
    }
}

private struct StickerSlot: View {
    let sticker: KidsSticker?

    private var label: String {
        guard let sticker else { return "A space for a sticker" }
        switch sticker.reason {
        case .adventure: return "Sticker for an adventure"
        case .song: return "Sticker for a song"
        case .story: return "Sticker for a story"
        }
    }

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .fill(sticker == nil ? KidsStyle.neutralSlot.opacity(0.35) : KidsStyle.card)
                .shadow(color: KidsStyle.ink.opacity(sticker == nil ? 0 : 0.10), radius: 5, y: 2)
            if let sticker {
                PictureView(picture: sticker.art, size: 52)
            }
        }
        .aspectRatio(1, contentMode: .fit)
        .frame(minWidth: KidsStyle.minTap, minHeight: KidsStyle.minTap)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(label)
    }
}
