//
//  LiveEndedView.swift
//  LiveTalksTV
//
//  Created by Jaloliddin Esonboyev on 15/12/2026.
//

import Foundation
import Observation

struct EventStat: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let value: String
}

@MainActor
@Observable
final class LiveEndedViewModel {
    let illustrationName = "illustration1"
    let title = "Live stream was ended"
    let endedAtSubtitle = "Live stream ended at 18:03"
    let sectionTitle = "Events stats"

    let stats: [EventStat] = [
        EventStat(title: "Duration:", value: "18:23 min"),
        EventStat(title: "Max participants:", value: "84"),
        EventStat(title: "Guests on stage:", value: "23"),
        EventStat(title: "Video recording", value: "On")
    ]
}
