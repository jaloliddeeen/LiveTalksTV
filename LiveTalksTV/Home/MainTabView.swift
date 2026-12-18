//
//  MainTabView.swift
//  LiveTalksTV
//
//  Created by Jaloliddin Esonboyev on 23/08/2026.
//

import SwiftUI

struct MainTabView: View {
    @State private var selectedTab: Tab = .home
    @State private var isStartMeetingPresented = false

    enum Tab: Hashable {
        case home
        case meetings
        case more
    }
    
    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView(isStartMeetingPresented: $isStartMeetingPresented)
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
                .tag(Tab.home)
            
            MeetingsView()
                .tabItem {
                    Label("Meetings", systemImage: "video.fill")
                }
                .tag(Tab.meetings)
            
            MoreView()
                .tabItem {
                    Label("More", systemImage: "square.grid.2x2.fill")
                }
                .tag(Tab.more)
        }
    }
}

#Preview {
    MainTabView()
}

