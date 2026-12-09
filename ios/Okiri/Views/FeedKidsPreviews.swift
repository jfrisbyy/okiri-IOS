#if DEBUG
import SwiftUI

/// Design preview with sample content. It has no account, catalogue, or network entry.
private struct KidsReadingPreview: View {
    let hasApprovedSample: Bool
    @State private var reading = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Space.lg) {
                Label("Reading", systemImage: "book")
                    .font(.headline)
                    .foregroundStyle(Theme.feedForest)
                    .accessibilityAddTraits(.isHeader)
                FeedPaperPanel {
                    VStack(alignment: .leading, spacing: Space.lg) {
                        if hasApprovedSample {
                            if reading {
                                Text("A little seed sleeps beneath the soil. After the rain, a green leaf reaches toward the light.")
                                    .font(.title3)
                                Button("Back to the cover") { reading = false }
                                    .minimumHitTarget()
                            } else {
                                Image(systemName: "leaf.circle")
                                    .font(.system(size: 64, weight: .light))
                                    .foregroundStyle(Theme.feedForest)
                                    .accessibilityHidden(true)
                                Text("The Little Seed")
                                    .scaledSerifDisplay(36, weight: .semibold)
                                    .accessibilityAddTraits(.isHeader)
                                Button {
                                    reading = true
                                } label: {
                                    Text("Read the story")
                                        .font(.headline)
                                        .frame(maxWidth: .infinity, minHeight: 56)
                                        .foregroundStyle(Theme.feedPaper)
                                        .background(Theme.feedForest, in: Capsule())
                                }
                                .buttonStyle(.plain)
                            }
                        } else {
                            Label("There are no stories to open yet", systemImage: "book.closed")
                                .font(.title3)
                        }
                    }
                }
            }
            .padding(Space.xl)
        }
        .background(Theme.feedPeach)
    }
}

#Preview("Kids · approved sample") {
    KidsReadingPreview(hasApprovedSample: true)
}

#Preview("Kids · no approved inventory") {
    KidsReadingPreview(hasApprovedSample: false)
}
#endif
