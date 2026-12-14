//
//  SplashScreenView.swift
//  LiveTalksTV
//
//  Created by Jaloliddin Esonboyev on 22/08/2026.
//

import SwiftUI

struct SplashScreenView: View {
    @State private var viewModel = SplashScreenViewModel()

    var body: some View {
        if viewModel.isActive {
            MainTabView()
        } else {
            ZStack {
                Color.white.ignoresSafeArea()

                Image("logo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 150)
                    .scaleEffect(viewModel.scale)
                    .opacity(viewModel.opacity)
            }
            .onAppear {
                viewModel.startSplashSequence()
            }
            .onDisappear {
                viewModel.cancelSplashSequence()
            }
        }
    }
}

#Preview {
    SplashScreenView()
}
