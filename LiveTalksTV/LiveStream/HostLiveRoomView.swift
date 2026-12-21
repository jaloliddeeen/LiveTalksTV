//
//  HostLiveRoomView.swift
//  LiveTalksTV
//
//  Created by Jaloliddin Esonboyev on 18/12/2026.
//

import SwiftUI

struct HostLiveRoomView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var viewModel: LiveStreamViewModel

    private let darkGrayColor = Color(red: 40/255, green: 40/255, blue: 40/255)
    
    init(
        topic: String = "",
        startWithMic: Bool = true,
        startWithCamera: Bool = false
    ) {
        _viewModel = State(
            initialValue: LiveStreamViewModel(
                role: .host,
                topic: topic,
                startWithMic: startWithMic,
                startWithCamera: startWithCamera
            )
        )
    }

    var body: some View {
        ZStack {
            Color.black
                .ignoresSafeArea()
            
            videoStage
                .padding(.horizontal, 12)
                .padding(.bottom, 8)
                .safeAreaInset(edge: .top) {
                    headerBar
                        .padding(.horizontal, 16)
                        .padding(.vertical, 12)
                        .background(darkGrayColor.ignoresSafeArea(edges: .top))
                }
            
                .safeAreaInset(edge: .bottom) {
                    inviteOthersButton
                        .padding(.horizontal, 16)
                        .padding(.vertical, 12)
                        .background(darkGrayColor.ignoresSafeArea(edges: .bottom))
                }
        }
        .navigationBarBackButtonHidden(true)
        .toolbar(.hidden, for: .navigationBar)
        .toolbar(.hidden, for: .tabBar)
        .confirmationDialog(
            "End live stream?",
            isPresented: $viewModel.showLeaveAlert,
            titleVisibility: .visible
        ) {
            Button("End live stream", role: .destructive) {
                viewModel.confirmLeaveSession()
            }
            Button("Cancel", role: .cancel) {}
        }
        .sheet(isPresented: $viewModel.showInviteSheet) {
            InviteMembersSheet()
                .presentationDetents([.medium, .large])
                .preferredColorScheme(.dark)
        }
        .fullScreenCover(
            isPresented: $viewModel.showEndedView,
            onDismiss: { dismiss() }
        ) {
            LiveEndedView()
        }
    }

    private var headerBar: some View {
        HStack(alignment: .center, spacing: 12) {
            VStack(alignment: .leading, spacing: 2) {
                Text(viewModel.roomTitle)
                    .font(.headline.weight(.semibold))
                    .foregroundStyle(.white)
                    .lineLimit(1)

                Text(viewModel.participantCountText)
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.65))
            }

            Spacer()

            Button {
                viewModel.showSettingsSheet = true
            } label: {
                Image(systemName: "gearshape")
                    .font(.body.weight(.semibold))
                    .foregroundStyle(.black)
                    .frame(width: 40, height: 40)
                    .background(.white, in: Circle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Room settings")
        }
    }

    private var videoStage: some View {
        GeometryReader { proxy in
            ZStack(alignment: .bottom) {
                ZStack(alignment: .topLeading) {
                    Color(white: 0.14)

                    if viewModel.isCameraEnabled {
                        Image(viewModel.mainSpeakerImage)
                            .resizable()
                            .scaledToFill()
                            .frame(width: proxy.size.width, height: proxy.size.height)
                            .clipped()
                    } else {
                        VStack(spacing: 10) {
                            Image(systemName: "video.slash.fill")
                                .font(.largeTitle)
                                .foregroundStyle(.white.opacity(0.65))
                            Text("Camera is off")
                                .font(.subheadline.weight(.medium))
                                .foregroundStyle(.white.opacity(0.65))
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                    }

                    Text(viewModel.mainSpeakerName)
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 8)
                        .background(.black.opacity(0.55), in: Capsule())
                        .padding(14)
                }
                .frame(width: proxy.size.width, height: proxy.size.height)
                .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
                .animation(nil, value: viewModel.isCameraEnabled)

                controlDock
                    .padding(.bottom, 22)
            }
        }
    }

    private var controlDock: some View {
        HStack(spacing: 20) {
            CircleControlButton(
                systemImage: viewModel.isCameraEnabled ? "video" : "video.slash",
                fillColor: .white,
                iconColor: .black,
                accessibilityLabel: viewModel.isCameraEnabled ? "Turn camera off" : "Turn camera on",
                action: viewModel.toggleCamera
            )

            CircleControlButton(
                systemImage: viewModel.isMicrophoneEnabled ? "mic" : "mic.slash",
                fillColor: .white,
                iconColor: .black,
                accessibilityLabel: viewModel.isMicrophoneEnabled ? "Mute microphone" : "Unmute microphone",
                action: viewModel.toggleMicrophone
            )

            CircleControlButton(
                systemImage: "xmark",
                fillColor: Color(red: 0.96, green: 0.33, blue: 0.31),
                iconColor: .white,
                accessibilityLabel: "End live stream",
                action: viewModel.requestLeaveSession
            )
        }
    }


    private var inviteOthersButton: some View {
        Button {
            viewModel.showInviteSheet = true
        } label: {
            HStack(spacing: 10) {
                Image(systemName: "doc.on.doc")
                    .font(.body.weight(.medium))
                Text("Invite others")
                    .font(.body.weight(.medium))
            }
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .frame(height: 54)
            .overlay {
                RoundedRectangle(cornerRadius: 6, style: .continuous)
                    .stroke(.white.opacity(0.65), lineWidth: 1)
            }
        }
        .buttonStyle(.plain)
    }
}

private struct CircleControlButton: View {
    let systemImage: String
    let fillColor: Color
    let iconColor: Color
    var borderColor: Color = .clear
    let accessibilityLabel: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: systemImage)
                .font(.title3.weight(.medium))
                .foregroundStyle(iconColor)
                .frame(width: 60, height: 60)
                .background(fillColor, in: Circle())
                .overlay {
                    Circle()
                        .stroke(borderColor, lineWidth: 1)
                }
        }
        .buttonStyle(.plain)
        .accessibilityLabel(accessibilityLabel)
    }
}


#Preview {
    NavigationStack {
        HostLiveRoomView(
            topic: "“TATU’dan Microsoft’gacha bo‘lga...”",
            startWithMic: true,
            startWithCamera: true
        )
    }
}
