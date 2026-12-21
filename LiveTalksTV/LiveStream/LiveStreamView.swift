//
//  LiveStreamView.swift
//  LiveTalksTV
//
//  Created by Jaloliddin Esonboyev on 25/08/2026.
//

import SwiftUI

struct LiveStreamView: View {
    @Environment(\.dismiss) var dismiss
    @State private var viewModel = LiveStreamViewModel()
    
    private let darkGrayColor = Color(red: 40/255, green: 40/255, blue: 40/255)
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            ScrollView(showsIndicators: false) {
                VStack(spacing: 8) {
                    
                    MainSpeakerCardView(
                        speakerName: viewModel.mainSpeakerName,
                        imageName: viewModel.mainSpeakerImage,
                        isCameraEnabled: viewModel.isCameraEnabled,
                        isMicrophoneEnabled: viewModel.isMicrophoneEnabled,
                        onToggleCamera: viewModel.toggleCamera,
                        onToggleMicrophone: viewModel.toggleMicrophone,
                        onEndCall: viewModel.requestLeaveSession
                    )
                    
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 8) {
                        ForEach(viewModel.gridParticipants) { participant in
                            ParticipantGridCard(participant: participant) { action in
                                viewModel.handleModeration(action, for: participant)
                            }
                        }
                    }
                }
                .padding(.horizontal)
                .padding(.top, 8)
            }
            .safeAreaInset(edge: .top) {
                LiveStreamHeaderView(
                    title: viewModel.roomTitle,
                    participantCountText: viewModel.participantCountText,
                )
                .padding(.horizontal)
                .padding(.vertical, 12)
                .background(darkGrayColor.ignoresSafeArea(edges: .top))
            }
            .safeAreaInset(edge: .bottom) {
                BottomParticipantRowView(
                    avatars: viewModel.bottomAvatars,
                    overflowText: viewModel.overflowCountText,
                    onInviteTap: viewModel.openInviteSheet
                )
                .padding(.horizontal)
                .padding(.vertical)
                .background(darkGrayColor.ignoresSafeArea(edges: .bottom))
            }

            
        }
        .alert("Are you sure you want to leave?", isPresented: $viewModel.showLeaveAlert) {
            Button("Cancel", role: .cancel) {}
            Button("Leave", role: .destructive) {
                viewModel.confirmLeaveSession()
            }
        }
        .fullScreenCover(isPresented: $viewModel.showEndedView, onDismiss: {
            dismiss()
        }) {
            LiveEndedView()
        }
        .sheet(isPresented: $viewModel.showInviteSheet) {
            InviteMembersSheet()
                .presentationDetents([.medium, .large])
                .preferredColorScheme(.dark)
        }
        .navigationBarBackButtonHidden(true)
        .toolbar(.hidden, for: .navigationBar)
        .toolbar(.hidden, for: .tabBar)
    }
}

#Preview {
    LiveStreamView()
}
