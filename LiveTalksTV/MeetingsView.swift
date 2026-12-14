//
//  MeetingsView.swift
//  LiveTalksTV
//
//  Created by Jaloliddin Esonboyev on 23/08/2026.
//

import SwiftUI

struct MeetingsView: View {
    @State private var selectedTab: Tab = .upcoming
    
    enum Tab: String, CaseIterable {
        case upcoming = "Upcoming"
        case past  = "Past"
    }
    
    var body: some View {
        NavigationStack {
            VStack (spacing: 0) {
                Picker("Meetings tab", selection: $selectedTab) {
                    ForEach(Tab.allCases, id: \.self) { tab in
                        Text(tab.rawValue).tag(tab)
                    }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)
                .padding(.bottom, 16)
                
                ScrollView {
                    LazyVStack(spacing: 16){
                        ForEach(Meeting.mockData.filter { $0.isLive }) { meeting in
                            MeetingCardView(meeting: meeting)
                        }
                    }
                    .padding(.vertical, 8)
                }
            }
            .navigationTitle("Meetings")
        }
    }
}

#Preview {
    MeetingsView()
}
