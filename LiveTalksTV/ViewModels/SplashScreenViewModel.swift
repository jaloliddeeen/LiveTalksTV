//
//  SplashScreenViewModel.swift
//  LiveTalksTV
//
//  Created by Jaloliddin Esonboyev on 14/12/2026.
//

import Foundation
import Observation
import SwiftUI

@MainActor
@Observable
final class SplashScreenViewModel {
    var isActive: Bool = false
    var scale: CGFloat = 0.8
    var opacity: Double = 0.5

    private var transitionTask: Task<Void, Never>?

    func startSplashSequence() {
        transitionTask?.cancel()

        withAnimation(.easeIn(duration: 1.2)) {
            scale = 1.0
            opacity = 1.0
        }

        transitionTask = Task {
            try? await Task.sleep(for: .seconds(1.5))
            guard !Task.isCancelled else { return }

            withAnimation(.easeInOut(duration: 0.4)) {
                isActive = true
            }
        }
    }

    func cancelSplashSequence() {
        transitionTask?.cancel()
        transitionTask = nil
    }
}
