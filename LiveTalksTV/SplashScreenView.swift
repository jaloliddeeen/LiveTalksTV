//
//  SplashScreenView.swift
//  LiveTalksTV
//
//  Created by Jaloliddin Esonboyev on 22/08/2026.
//

import SwiftUI

struct SplashScreenView: View {
    var body: some View {
        ZStack {
            Color.white.ignoresSafeArea()
            
            VStack {
                Spacer()
                
                Image("logo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 150)
                
                Spacer()
            }
        }
    }
}

#Preview {
    SplashScreenView()
}
