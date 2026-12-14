//
//  LiveTalksTVApp.swift
//  LiveTalksTV
//
//  Created by Jaloliddin Esonboyev on 22/08/2026.
//

import SwiftUI

@main
struct LiveTalksTVApp: App {
    @State private var isSplashFinished = false
    
    var body: some Scene {
        WindowGroup {
            if isSplashFinished {
                MainTabView()
            } else {
                SplashScreenView()
            }
        }
    }
}
