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
            ZStack {
                Color(uiColor: .systemGroupedBackground)
                    .ignoresSafeArea()

                VStack(spacing: -8) {
                    Picker("Meetings tab", selection: $viewModel.selectedTab) {
                        ForEach(MeetingsViewModel.Tab.allCases) { tab in
                            Text(tab.rawValue).tag(tab)
                        }
                    }
                    .pickerStyle(.segmented)
                    .padding(.horizontal)
                    .padding(.bottom, 16)

                    ScrollView {
                        LazyVStack(spacing: 8) {
                            ForEach(viewModel.displayedMeetings) { meeting in
                                NavigationLink(value: meeting) {
                                    MeetingCardView(meeting: meeting)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding(.horizontal)
                        .padding(.vertical, 8)
                    }
                    .navigationDestination(for: Meeting.self) { _ in
                        LiveStreamView()
                    }

                }
            }
            .navigationTitle("Meetings")
        }
    }
}

#Preview {
    MeetingsView()
}
