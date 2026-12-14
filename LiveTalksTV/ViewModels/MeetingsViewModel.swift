//
//  MeetingsViewModel.swift
//  LiveTalksTV
//
//  Created by Jaloliddin Esonboyev on 14/12/2026.
//

import Foundation
import Observation

@MainActor
@Observable
final class MeetingsViewModel {
    enum Tab: String, CaseIterable, Identifiable {
        case upcoming = "Upcoming"
        case past = "Past"

        var id: String { rawValue }
    }

    var selectedTab: Tab = .upcoming
    private(set) var allMeetings: [Meeting] = []

    init(meetings: [Meeting] = Meeting.mockData) {
        self.allMeetings = meetings
    }

    var displayedMeetings: [Meeting] {
        switch selectedTab {
        case .upcoming:
            return allMeetings.filter { $0.isLive }
        case .past:
            return allMeetings.filter { !$0.isLive }
        }
    }

    func updateMeetings(_ meetings: [Meeting]) {
        allMeetings = meetings
    }
}
