//
//  MeetingsView.swift
//  LiveTalksTV
//
//  Created by Jaloliddin Esonboyev on 23/08/2026.
//

import SwiftUI

struct MeetingsView: View {
    @State private var viewModel = MeetingsViewModel()
    
    var body: some View {
        NavigationStack {
            VStack (spacing: 0) {
                Picker("Meetings tab", selection: $viewModel.selectedTab) {
                    ForEach(MeetingsViewModel.Tab.allCases) { tab in
                        Text(tab.rawValue).tag(tab)
                    }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)
                .padding(.bottom, 16)
                
                ScrollView {
                    LazyVStack(spacing: 16){
                        ForEach(viewModel.displayedMeetings) { meeting in
                            NavigationLink(destination: LiveStreamView()) {
                                MeetingCardView(meeting: meeting)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.horizontal)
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
