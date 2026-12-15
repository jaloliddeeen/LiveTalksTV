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

@MainActor
@Observable
final class LiveStreamViewModel {
    let roomTitle = "Destination from Uber to Google"
    let participantCount = 32
    let overflowCount = 28

    let mainSpeakerName = "Zlatan Ibrahimovic"
    let mainSpeakerImage = "pic3"

    let gridParticipants: [StreamParticipant] = [
        StreamParticipant(name: "John", imageName: "pic1"),
        StreamParticipant(name: "Mesut", imageName: "pic5"),
        StreamParticipant(name: "Karim", imageName: "pic4"),
        StreamParticipant(name: "Selena", imageName: "pic3"),
        StreamParticipant(name: "Edward", imageName: "pic2")
    ]

    let bottomAvatars = ["live_pic1", "live_pic2", "live_pic3", "live_pic4"]

    var isCameraEnabled = true
    var isMicrophoneEnabled = true

    var showLeaveAlert = false
    var showInviteSheet = false
    var showEndedView = false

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
