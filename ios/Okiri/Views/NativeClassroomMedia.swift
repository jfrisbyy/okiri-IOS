@preconcurrency import AVFoundation
import AVKit
import CoreTransferable
import Foundation
import ImageIO
import PhotosUI
import SwiftUI
import UIKit
import UniformTypeIdentifiers

struct ClassroomPreparedMedia {
    let kind: ClassroomMediaKind
    let bytes: Data

    static func prepare(_ item: PhotosPickerItem, kind: ClassroomMediaKind) async throws -> Self {
        switch kind {
        case .photo:
            guard let input = try await item.loadTransferable(type: Data.self),
                  let source = CGImageSourceCreateWithData(input as CFData, nil) else {
                throw ClassroomSocialError.invalidAttachment
            }
            let options: [CFString: Any] = [
                kCGImageSourceCreateThumbnailFromImageAlways: true,
                kCGImageSourceCreateThumbnailWithTransform: true,
                kCGImageSourceThumbnailMaxPixelSize: 1_200,
                kCGImageSourceShouldCacheImmediately: true
            ]
            guard let image = CGImageSourceCreateThumbnailAtIndex(source, 0, options as CFDictionary),
                  let bytes = UIImage(cgImage: image).pngData(), bytes.count <= kind.maxBytes else {
                throw ClassroomSocialError.invalidAttachment
            }
            return Self(kind: .photo, bytes: bytes)
        case .video:
            guard let input = try await item.loadTransferable(type: ClassroomImportedMovie.self) else {
                throw ClassroomSocialError.invalidAttachment
            }
            defer { try? FileManager.default.removeItem(at: input.url) }
            let asset = AVURLAsset(url: input.url)
            let duration = try await asset.load(.duration).seconds
            guard duration.isFinite, duration > 0, duration <= 30,
                  let export = AVAssetExportSession(asset: asset, presetName: AVAssetExportPreset640x480),
                  export.supportedFileTypes.contains(.mp4) else {
                throw ClassroomSocialError.invalidAttachment
            }
            let output = ClassroomImportedMovie.temporaryFile(extension: "mp4")
            defer { try? FileManager.default.removeItem(at: output) }
            export.shouldOptimizeForNetworkUse = true
            export.metadata = []
            try await export.export(to: output, as: .mp4)
            let size = try output.resourceValues(forKeys: [.fileSizeKey]).fileSize ?? 0
            guard size > 0, size <= kind.maxBytes else { throw ClassroomSocialError.invalidAttachment }
            return Self(kind: .video, bytes: try Data(contentsOf: output))
        }
    }
}

private nonisolated struct ClassroomImportedMovie: Transferable, Sendable {
    let url: URL

    static var transferRepresentation: some TransferRepresentation {
        FileRepresentation(importedContentType: .movie) { input in
            let file = temporaryFile(extension: input.file.pathExtension)
            do {
                let size = try input.file.resourceValues(forKeys: [.fileSizeKey]).fileSize ?? 0
                guard size > 0, size <= 120 * 1_024 * 1_024 else { throw ClassroomSocialError.invalidAttachment }
                try FileManager.default.copyItem(at: input.file, to: file)
                try FileManager.default.setAttributes([.protectionKey: FileProtectionType.complete], ofItemAtPath: file.path)
                return Self(url: file)
            } catch {
                try? FileManager.default.removeItem(at: file)
                throw error
            }
        }
    }

    nonisolated static func temporaryFile(extension fileExtension: String) -> URL {
        FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString).appendingPathExtension(fileExtension)
    }
}

struct ClassroomAttachmentSelection: Identifiable {
    let post: ClassroomDiscussionPost
    let media: ClassroomDiscussionPost.Media
    var id: UUID { media.id }
}

struct NativeClassroomAttachmentView: View {
    let client: ClassroomSocialClient
    let selection: ClassroomAttachmentSelection
    @Environment(\.dismiss) private var dismiss
    @Environment(\.scenePhase) private var scenePhase
    @State private var image: UIImage?
    @State private var player: AVPlayer?
    @State private var loader: ClassroomVideoLoader?
    @State private var attachment: ClassroomMediaAttachment?
    @State private var unavailable = false
    @State private var captions: [ClassroomCaption] = []
    @State private var captionsOn = true

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: Space.md) {
                    if unavailable {
                        ContentUnavailableView("Attachment unavailable", systemImage: "lock")
                    } else if let attachment {
                        Text(attachment.description).font(.body)
                        if let image {
                            Image(uiImage: image)
                                .resizable()
                                .scaledToFit()
                                .accessibilityLabel(attachment.description)
                        }
                        if let player {
                            VideoPlayer(player: player)
                                .aspectRatio(16 / 9, contentMode: .fit)
                                .accessibilityLabel(attachment.description)
                            if !captions.isEmpty {
                                Toggle("Captions", isOn: $captionsOn)
                                if captionsOn {
                                    TimelineView(.periodic(from: .now, by: 0.25)) { _ in
                                        let time = player.currentTime().seconds
                                        let caption = captions.first { $0.start <= time && time < $0.end }
                                        Text(caption?.body ?? " ").font(.callout)
                                    }
                                }
                                DisclosureGroup("Transcript") {
                                    Text(captions.map(\.body).joined(separator: "\n"))
                                }
                            }
                        }
                    } else {
                        ProgressView("Checking attachment access")
                    }
                }
                .padding(Space.lg)
            }
            .navigationTitle(selection.media.kind == .photo ? "Class photo" : "Class video")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Close") { dismiss() } }
            }
            .background(Theme.feedPaper.ignoresSafeArea())
        }
        .task { await open() }
        .onChange(of: scenePhase) { _, phase in if phase != .active { revoke(); dismiss() } }
        .onDisappear { revoke() }
    }

    private func open() async {
        do {
            let media = selection.media
            let thread = selection.post.threadId
            let result = try await client.media("attachment", threadID: thread, mediaID: media.id)
            guard result.status == "ready", let reference = result.attachment,
                  reference.classId == client.membership.classID, reference.threadId == thread,
                  reference.mediaId == media.id, reference.kind == media.kind else {
                throw ClassroomSocialError.invalidResponse
            }
            if media.kind == .photo {
                let (data, _) = try await client.mediaBytes(threadID: thread, mediaID: media.id, variant: "display")
                guard let decoded = UIImage(data: data) else { throw ClassroomSocialError.invalidResponse }
                image = decoded
            } else {
                let video = ClassroomVideoLoader(client: client, threadID: thread, mediaID: media.id) { revoke() }
                let item = video.playerItem()
                loader = video
                player = AVPlayer(playerItem: item)
                if reference.variants.contains("captions") {
                    if let (data, _) = try? await client.mediaBytes(threadID: thread, mediaID: media.id, variant: "captions") {
                        captions = ClassroomCaption.parse(data)
                    }
                }
            }
            try Task.checkCancellation()
            attachment = reference
            while !Task.isCancelled {
                try await Task.sleep(for: .seconds(5))
                let current = try await client.media("attachment", threadID: thread, mediaID: media.id)
                guard current.status == "ready", current.attachment?.mediaId == media.id else {
                    throw ClassroomSocialError.invalidResponse
                }
            }
        } catch is CancellationError {
        } catch {
            if !Task.isCancelled { revoke() }
        }
    }

    private func revoke() {
        player?.pause()
        player?.replaceCurrentItem(with: nil)
        loader?.cancel()
        loader = nil
        player = nil
        captions = []
        image = nil
        attachment = nil
        unavailable = true
    }
}

/// AVFoundation uses a private scheme so each byte-range request is freshly
/// signed, even after token refresh. The asset never receives a reusable URL.
private final class ClassroomVideoLoader: NSObject, @preconcurrency AVAssetResourceLoaderDelegate {
    private let client: ClassroomSocialClient
    private let threadID: UUID
    private let mediaID: UUID
    private let onDenied: () -> Void
    private var requests: [ObjectIdentifier: Task<Void, Never>] = [:]

    init(client: ClassroomSocialClient, threadID: UUID, mediaID: UUID, onDenied: @escaping () -> Void) {
        self.client = client
        self.threadID = threadID
        self.mediaID = mediaID
        self.onDenied = onDenied
    }

    func playerItem() -> AVPlayerItem {
        let url = URL(string: "okiri-class-media://video/\(mediaID.lowercase).mp4")!
        let asset = AVURLAsset(url: url)
        asset.resourceLoader.setDelegate(self, queue: .main)
        return AVPlayerItem(asset: asset)
    }

    func resourceLoader(_ resourceLoader: AVAssetResourceLoader, shouldWaitForLoadingOfRequestedResource request: AVAssetResourceLoadingRequest) -> Bool {
        let key = ObjectIdentifier(request)
        requests[key] = Task {
            defer { requests[key] = nil }
            do {
                let bytes = request.dataRequest
                let begin = max(bytes?.currentOffset ?? 0, bytes?.requestedOffset ?? 0)
                let count = Int64(bytes?.requestedLength ?? 2)
                let last = min(begin + max(1, count) - 1, begin + 512 * 1_024 - 1)
                // Cap each request so a long seek cannot prefetch an entire clip.
                var start = begin
                repeat {
                    let end = min(last + start - begin, begin + max(1, count) - 1)
                    let (data, response) = try await client.mediaBytes(
                        threadID: threadID, mediaID: mediaID, variant: "playback", range: "bytes=\(start)-\(end)"
                    )
                    let contentRange = response.value(forHTTPHeaderField: "Content-Range")
                    guard response.statusCode == 206,
                          let total = contentRange?.split(separator: "/").last.flatMap({ Int64($0) }),
                          total <= Int64(ClassroomMediaKind.video.maxBytes), !data.isEmpty else {
                        throw ClassroomSocialError.invalidResponse
                    }
                    try Task.checkCancellation()
                    if let info = request.contentInformationRequest {
                        info.contentType = UTType.mpeg4Movie.identifier
                        info.contentLength = total
                        info.isByteRangeAccessSupported = true
                    }
                    bytes?.respond(with: data)
                    start += Int64(data.count)
                    if start >= total { break }
                } while bytes != nil && start < begin + count
                request.finishLoading()
            } catch is CancellationError {
            } catch {
                request.finishLoading(with: error)
                if !Task.isCancelled { onDenied() }
            }
        }
        return true
    }

    func resourceLoader(_ resourceLoader: AVAssetResourceLoader, didCancel request: AVAssetResourceLoadingRequest) {
        requests.removeValue(forKey: ObjectIdentifier(request))?.cancel()
    }

    func cancel() {
        requests.values.forEach { $0.cancel() }
        requests.removeAll()
    }
}

private struct ClassroomCaption {
    let start: Double
    let end: Double
    let body: String

    static func parse(_ data: Data) -> [Self] {
        guard let source = String(data: data, encoding: .utf8) else { return [] }
        return source.replacingOccurrences(of: "\r\n", with: "\n").components(separatedBy: "\n\n").compactMap { block in
            let lines = block.components(separatedBy: "\n")
            guard let index = lines.firstIndex(where: { $0.contains(" --> ") }) else { return nil }
            let times = lines[index].components(separatedBy: " --> ")
            guard times.count == 2, let start = seconds(times[0]), let end = seconds(times[1]), start < end else { return nil }
            return Self(start: start, end: end, body: lines.dropFirst(index + 1).joined(separator: "\n"))
        }
    }

    private static func seconds(_ time: String) -> Double? {
        let pieces = time.split(separator: ":")
        guard (2...3).contains(pieces.count) else { return nil }
        let numbers = pieces.compactMap { Double($0) }
        guard numbers.count == pieces.count else { return nil }
        return numbers.reduce(0) { $0 * 60 + $1 }
    }
}
