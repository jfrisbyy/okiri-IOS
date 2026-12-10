//
//  OkiriKidsApp.swift
//  OkiriKids
//
//  The Okiri Kids app: one `KidsAppModel` for the whole app, shown by `KidsRootView`.
//  The play clock only counts while a game is on screen and the app is active: it pauses when the
//  scene goes inactive or to the background, and resumes when the app is active again with a game
//  showing. The only network use is the parent sync, which is off until a parent links the family.
//

import SwiftUI

@main
struct OkiriKidsApp: App {
    @State private var model = KidsAppModel()
    @Environment(\.scenePhase) private var scenePhase

    var body: some Scene {
        WindowGroup {
            KidsRootView(model: model)
        }
        .onChange(of: scenePhase) { _, phase in
            switch phase {
            case .active:
                if model.isGameShowing { model.resumeClock() }
                // Parent sync, only once a parent has linked the family; at most every 15 minutes.
                model.sync.syncIfDue()
            default:
                model.pauseClock()
                model.audio.stop()
                model.speech.stop()
            }
        }
    }
}
