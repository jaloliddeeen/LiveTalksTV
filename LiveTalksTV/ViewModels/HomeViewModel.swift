//
//  HomeViewModel.swift
//  LiveTalksTV
//
//  Created by Jaloliddin Esonboyev on 14/12/2026.
//

import Foundation
import Observation

@MainActor
@Observable
final class HomeViewModel {
    let heroTitle = "Start wonderful events"
    let heroSubtitle = "LiveTalks.TV provides a collaboration space where individuals, hybrid teams, and remote teams can come together, brainstorm, and learn."
    let heroImageName = "illustration"

    private(set) var ongoingMeetings: [Meeting] = []
    var channels: [Channel] = Channel.mockData
    private(set) var interestingTopics: [InterestingTopic] = InterestingTopic.mockData

    init(meetings: [Meeting] = Meeting.mockData) {
        loadOngoingMeetings(from: meetings)
    }

    func loadOngoingMeetings(from meetings: [Meeting] = Meeting.mockData) {
        ongoingMeetings = meetings.filter { $0.isLive }
    }

    func toggleChannelSubscription(for channelID: Channel.ID) {
        guard let index = channels.firstIndex(where: { $0.id == channelID }) else { return }
        channels[index].isSubscribed.toggle()
    }

    var showStartMeeting: Bool = false

    func startNewMeeting() {
        showStartMeeting = true
    }

    func seeAllChannels() {
        //
    }

    func seeAllTopics() {
        //
    }
}

