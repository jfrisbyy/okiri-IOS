//
//  FeedModel+Reverse.swift
//  Okiri
//
//  Wave 5, reverse videos: the `FeedModel` side (`ReverseVideos.swift` holds the rules). The learner's
//  reverse share goes with every pool request, caps and tops up each compose, and learns from the
//  learner's likes, completed watches and fast skips on reverse cards. A reverse card's subtitles are
//  the server's checked AI subtitles in the feed language (`prepareClip`), never native lines.
//  View-free.
//

import Foundation

extension FeedModel {
    /// Apply the same per-language rollouts as the card's caption overlay.
    var allowsReverseVideos: Bool {
        let context = RemoteConfigState.context(language: language.code)
        return RemoteKillSwitches.allowsReverse(config: remoteConfig().resolved(for: context))
    }

    /// The learner's reverse memory for this language (device only; small, read when needed).
    var reverseMemory: ReverseMemory {
        guard let defaults = profilingStore.feedCache.defaults else { return ReverseMemory() }
        return ReverseMemory.load(language: language.code, defaults: defaults)
    }

    /// The share a request built from `inputs` asks for (its level, its first-open stage, this learner).
    func reverseShare(for inputs: PoolFeedInputs) -> Double {
        guard allowsReverseVideos else { return 0 }
        return ReverseMix.targetShare(level: inputs.level, firstOpenStage: inputs.starter ? inputs.starterStage : nil,
                                      memory: reverseMemory, nativeCode: inputs.nativeLanguageCode, targetCode: inputs.language.code)
    }

    /// The share the next compose applies on the device.
    var composeReverseShare: Double {
        guard allowsReverseVideos else { return 0 }
        let store = profilingStore
        let stage = FirstOpen.stage(seenContent: store.feedTaste.recentlySeen.count)
        return ReverseMix.targetShare(level: store.learnerLevel, firstOpenStage: stage, memory: reverseMemory,
                                      nativeCode: store.currentLanguagePair.native.code, targetCode: language.code)
    }

    /// A signal on a reverse card moves the learner's reverse share (likes, completed watches, fast skips).
    func reverseSignal(_ signal: FeedSignal, for item: FeedItem) {
        guard ReverseVideo.isReverse(item), let defaults = profilingStore.feedCache.defaults else { return }
        var memory = ReverseMemory.load(language: language.code, defaults: defaults)
        let before = memory
        memory.record(signal)
        if memory != before { memory.save(language: language.code, defaults: defaults) }
    }

    /// "Reset what it learned" also forgets the reverse adjustment.
    func resetReverseMemory() {
        guard let defaults = profilingStore.feedCache.defaults else { return }
        ReverseMemory.reset(language: language.code, defaults: defaults)
    }
}
