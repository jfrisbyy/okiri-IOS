import Foundation
import SwiftUI

// The SwiftUI environment entry for the Talk call audio. It lives with the views so that
// `Services/TalkCallAudio.swift` stays view-free (audit codex-school-0912; roadmap §10.3).
private struct TalkCallAudioKey: EnvironmentKey {
    static let defaultValue: TalkCallAudio? = nil
}

extension EnvironmentValues {
    var talkCallAudio: TalkCallAudio? {
        get { self[TalkCallAudioKey.self] }
        set { self[TalkCallAudioKey.self] = newValue }
    }
}
