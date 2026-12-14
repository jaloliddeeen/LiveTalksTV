//
//  MainTabView.swift
//  LiveTalksTV
//
//  Created by Jaloliddin Esonboyev on 23/08/2026.
//

import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
            
            MeetingsView()
                .tabItem {
                    Label("Meetings", systemImage: "video.fill")
                }
            
            MoreView()
                .tabItem {
                    Label("More", systemImage: "square.grid.2x2.fill")
                }
        }
        .accentColor(.primary)
    }
}

#Preview {
    MainTabView()
}
