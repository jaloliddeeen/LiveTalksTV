//
//  HomeView.swift
//  LiveTalksTV
//
//  Created by Jaloliddin Esonboyev on 23/08/2026.
//

import SwiftUI

struct HomeView: View {
    @State private var viewModel = HomeViewModel()
    @Binding var isStartMeetingPresented: Bool
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(uiColor: .systemGroupedBackground)
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 32) {
                        HomeHeroSection(
                            title: viewModel.heroTitle,
                            subtitle: viewModel.heroSubtitle,
                            imageName: viewModel.heroImageName,
                            onStartMeeting: viewModel.startNewMeeting
                        )
                        
                        OngoingMeetingsSection(meetings: viewModel.ongoingMeetings)
                        
                        ExploreChannelsSection(
                            channels: viewModel.channels,
                            onSeeAll: viewModel.seeAllChannels,
                            onToggleSubscribe: viewModel.toggleChannelSubscription
                        )
                        
                        InterestingTopicsSection(
                            topics: viewModel.interestingTopics,
                            onSeeAll: viewModel.seeAllTopics
                        )
                    }
                    .padding(.bottom, 40)
                }
            }
            .fullScreenCover(isPresented: $viewModel.showStartMeeting) {
                NavigationStack {
                    StartMeetingView()
                        .toolbar {
                            ToolbarItem(placement: .topBarLeading) {
                                Button {
                                    viewModel.showStartMeeting = false
                                } label: {
                                    Image(systemName: "chevron.left")
                                }
                            }
                        }
                }
            }

            .onChange(of: viewModel.showStartMeeting) { _, isPresented in
                isStartMeetingPresented = isPresented
            }
        }
    }
}

#Preview {
    HomeView(isStartMeetingPresented: .constant(false))
}
