//
//  LiveStreamViewModel.swift
//  LiveTalksTV
//
//  Created by Jaloliddin Esonboyev on 15/12/2026.
//

import Foundation
import Observation

struct StreamParticipant: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let imageName: String
}

enum ParticipantModerationAction {
    case muteAudio
    case stopVideo
    case remove
}

enum LiveRoomRole: Hashable {
    case viewer
    case host
}

@MainActor
@Observable
final class LiveStreamViewModel {
    let role: LiveRoomRole
    let roomTitle: String
    var participantCount: Int
    let overflowCount: Int

    let mainSpeakerName: String
    let mainSpeakerImage: String

    let gridParticipants: [StreamParticipant] = [
        StreamParticipant(name: "John", imageName: "pic1"),
        StreamParticipant(name: "Mesut", imageName: "pic5"),
        StreamParticipant(name: "Karim", imageName: "pic4"),
        StreamParticipant(name: "Mour", imageName: "pic3"),
        StreamParticipant(name: "Edward", imageName: "pic2")
    ]

    let bottomAvatars = ["live_pic1", "live_pic2", "live_pic3", "live_pic4"]

    var isCameraEnabled: Bool
    var isMicrophoneEnabled: Bool

    var showLeaveAlert = false
    var showInviteSheet = false
    var showSettingsSheet = false
    var showEndedView = false

    init(
        role: LiveRoomRole = .viewer,
        topic: String? = nil,
        participantCount: Int = 32,
        overflowCount: Int = 28,
        mainSpeakerName: String? = nil,
        mainSpeakerImage: String? = nil,
        startWithMic: Bool = true,
        startWithCamera: Bool = true
    ) {
        self.role = role
        let trimmed = topic?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        if !trimmed.isEmpty {
            self.roomTitle = trimmed
        } else {
            self.roomTitle = role == .host
                ? "“TATU’dan Microsoft’gacha bo‘lga...”"
                : "Destination from Uber to Google"
        }

        self.participantCount = participantCount
        self.overflowCount = overflowCount
        self.mainSpeakerName = mainSpeakerName ?? (role == .host ? "Jaloliddin Esonboyev" : "Zlatan I.")
        self.mainSpeakerImage = mainSpeakerImage ?? (role == .host ? "pic7" : "pic6")
        self.isMicrophoneEnabled = startWithMic
        self.isCameraEnabled = startWithCamera
    }

    var participantCountText: String {
        "\(participantCount) participants"
    }

    var overflowCountText: String {
        "+\(overflowCount)"
    }

    func toggleCamera() {
        isCameraEnabled.toggle()
    }

    func toggleMicrophone() {
        isMicrophoneEnabled.toggle()
    }

    func requestLeaveSession() {
        showLeaveAlert = true
    }

    func confirmLeaveSession() {
        showLeaveAlert = false
        showEndedView = true
    }

    func openInviteSheet() {
        showInviteSheet = true
    }

    func handleModeration(_ action: ParticipantModerationAction, for participant: StreamParticipant) {
        switch action {
        case .muteAudio:
            break
        case .stopVideo:
            break
        case .remove:
            showLeaveAlert = true
        }
    }
}
