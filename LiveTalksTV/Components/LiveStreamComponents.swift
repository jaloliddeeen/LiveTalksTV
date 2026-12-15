//
//  LiveStreamComponents.swift
//  LiveTalksTV
//
//  Created by Jaloliddin Esonboyev on 15/12/2026.
//

import SwiftUI

struct LiveStreamHeaderView: View {
    let title: String
    let participantCountText: String
    let onBack: () -> Void

    var body: some View {
        HStack(spacing: 12) {
            Button(action: onBack) {
                Image(systemName: "chevron.left")
                    .font(.title3.weight(.semibold))
                    .foregroundStyle(.white)
                    .frame(width: 44, height: 44)
                    .background(.white.opacity(0.1))
                    .clipShape(Circle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Back")

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)
                    .foregroundStyle(.white)
                    .lineLimit(1)

                Text(participantCountText)
                    .font(.subheadline)
                    .foregroundStyle(.gray)
            }

            Spacer(minLength: 0)
        }
        .padding(.top, 8)
    }
}

struct MainSpeakerCardView: View {
    let speakerName: String
    let imageName: String
    let isCameraEnabled: Bool
    let isMicrophoneEnabled: Bool
    let onToggleCamera: () -> Void
    let onToggleMicrophone: () -> Void
    let onEndCall: () -> Void

    var body: some View {
        ZStack {
            Image(imageName)
                .resizable()
                .scaledToFill()
                .frame(height: 300)
                .frame(maxWidth: .infinity)
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))

            VStack {
                HStack {
                    Text(speakerName)
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(.black.opacity(0.5))
                        .clipShape(.capsule)

                    Spacer(minLength: 0)
                }

                Spacer(minLength: 0)

                HStack(spacing: 20) {
                    ControlButton(
                        icon: isCameraEnabled ? "video" : "video.slash",
                        accessibilityTitle: isCameraEnabled ? "Turn camera off" : "Turn camera on",
                        isRed: false,
                        action: onToggleCamera
                    )
                    ControlButton(
                        icon: isMicrophoneEnabled ? "mic" : "mic.slash",
                        accessibilityTitle: isMicrophoneEnabled ? "Mute microphone" : "Unmute microphone",
                        isRed: false,
                        action: onToggleMicrophone
                    )
                    ControlButton(
                        icon: "phone.down.fill",
                        accessibilityTitle: "Leave call",
                        isRed: true,
                        action: onEndCall
                    )
                }
                .padding(.bottom, 16)
            }
            .padding(12)
        }
    }
}

struct BottomParticipantRowView: View {
    let avatars: [String]
    let overflowText: String
    let onInviteTap: () -> Void

    var body: some View {
        HStack {
            HStack(spacing: 22) {
                ForEach(avatars, id: \.self) { avatarImage in
                    Image(avatarImage)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 55, height: 55)
                        .clipShape(Circle())
                        .overlay(alignment: .bottomTrailing) {
                            Image(systemName: "mic.slash.fill")
                                .font(.system(size: 12, weight: .bold))
                                .foregroundStyle(.black)
                                .padding(6)
                                .background(.white)
                                .clipShape(Circle())
                                .overlay(Circle().stroke(.black, lineWidth: 2))
                                .offset(x: 4, y: 4)
                        }
                        .accessibilityHidden(true)
                }
            }

            Spacer(minLength: 0)

            Button(action: onInviteTap) {
                Text(overflowText)
                    .font(.headline)
                    .foregroundStyle(.black)
                    .frame(width: 55, height: 55)
                    .background(.white)
                    .clipShape(Circle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Invite more participants, \(overflowText) more")
        }
    }
}

struct ParticipantGridCard: View {
    let participant: StreamParticipant
    let onSelectAction: (ParticipantModerationAction) -> Void

    var body: some View {
        ZStack {
            Image(participant.imageName)
                .resizable()
                .scaledToFill()
                .frame(height: 140)
                .frame(maxWidth: .infinity)
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))

            VStack {
                HStack {
                    Text(participant.name)
                        .font(.caption)
                        .foregroundStyle(.white)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(.black.opacity(0.5))
                        .clipShape(.capsule)

                    Spacer(minLength: 0)
                }

                Spacer(minLength: 0)

                HStack {
                    Menu {
                        Button(action: { onSelectAction(.muteAudio) }) {
                            Label("Mute audio", systemImage: "mic.slash")
                        }
                        Button(action: { onSelectAction(.stopVideo) }) {
                            Label("Stop video", systemImage: "video.slash")
                        }
                        Button(role: .destructive, action: { onSelectAction(.remove) }) {
                            Label("Remove", systemImage: "person.crop.circle.badge.minus")
                        }
                    } label: {
                        Image(systemName: "ellipsis")
                            .foregroundStyle(.white)
                            .frame(width: 44, height: 44)
                            .background(.black.opacity(0.5))
                            .clipShape(Circle())
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("Options for \(participant.name)")

                    Spacer(minLength: 0)
                }
            }
            .padding(8)
        }
    }
}

struct ControlButton: View {
    let icon: String
    let accessibilityTitle: String
    let isRed: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundStyle(isRed ? .white : .black)
                .frame(width: 50, height: 50)
                .background(isRed ? Color.red : Color.white)
                .clipShape(Circle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(accessibilityTitle)
    }
}
