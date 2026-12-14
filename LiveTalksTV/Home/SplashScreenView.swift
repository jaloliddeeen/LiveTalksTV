//
//  SplashScreenView.swift
//  LiveTalksTV
//
//  Created by Jaloliddin Esonboyev on 22/08/2026.
//

import SwiftUI

struct SplashScreenView: View {
    @State private var isActive: Bool = false
    @State private var size = 0.8
    @State private var opacity = 0.5
    
    var body: some View {
        if isActive {
            MainTabView()
        } else {
            ZStack {
                Color.white.ignoresSafeArea()
                
                ZStack {
                    Color.white.ignoresSafeArea()
                    
                    Image("logo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 150)
                        .scaleEffect(size)
                        .opacity(opacity)
                }
                .onAppear {
                    withAnimation(.easeIn(duration: 1.2)) {
                        size = 1.0
                        opacity = 1.0
                    }
                    
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                        withAnimation(.easeInOut(duration: 0.4)) {
                            self.isActive = true
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    SplashScreenView()
}
