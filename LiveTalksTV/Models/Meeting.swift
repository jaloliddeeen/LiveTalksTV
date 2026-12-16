//
//  MeetingModel.swift
//  LiveTalksTV
//
//  Created by Jaloliddin Esonboyev on 23/08/2026.
//

import Foundation

struct Meeting: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let dateString: String
    let speaker: String
    let imageName: String
    let isLive: Bool
}

extension Meeting {
    static let mockData: [Meeting] = [
        Meeting(title: "Destination from Uber to Google",
            dateString: "July 23, 8pm (PST)",
            speaker: "@developers",
            imageName: "uber",
            isLive: true),
        
        Meeting(title: "Being an only one developer in a company",
            dateString: "July 19, 8pm (PST)",
            speaker: "@developers",
            imageName: "google",
            isLive: true),
        
        Meeting(title: "Working as a Staff SE in Amazon",
            dateString: "July 29, 8pm (PST)",
            speaker: "@developers",
            imageName: "amazon",
            isLive: false)
    ]
}


struct Channel: Identifiable, Hashable {
    let id: UUID
    let title: String
    let meetingsCount: Int
    let imageName: String
    var isSubscribed: Bool

    init(
        id: UUID = UUID(),
        title: String,
        meetingsCount: Int,
        imageName: String,
        isSubscribed: Bool
    ) {
        self.id = id
        self.title = title
        self.meetingsCount = meetingsCount
        self.imageName = imageName
        self.isSubscribed = isSubscribed
    }

    var meetingsCountText: String {
        "\(meetingsCount) meetings"
    }
}

struct InterestingTopic: Identifiable, Hashable {
    let id: UUID
    let title: String
    let dateString: String
    let speaker: String
    let imageName: String

    init(
        id: UUID = UUID(),
        title: String,
        dateString: String,
        speaker: String,
        imageName: String
    ) {
        self.id = id
        self.title = title
        self.dateString = dateString
        self.speaker = speaker
        self.imageName = imageName
    }
}

extension Channel {
    static let mockData: [Channel] = [
        Channel(title: "Dasturchilar", meetingsCount: 28, imageName: "channel1", isSubscribed: false),
        Channel(title: "Personal blog", meetingsCount: 112, imageName: "channel2", isSubscribed: true)
    ]
}

extension InterestingTopic {
    static let mockData: [InterestingTopic] = [
        InterestingTopic(
            title: "Winter jam",
            dateString: "July 23, 8pm (PST)",
            speaker: "@all_about_family",
            imageName: "topic1"
        ),
        InterestingTopic(
            title: "Big Caves in the...",
            dateString: "Aug 11, 3.30pm...",
            speaker: "Natureandwe",
            imageName: "topic2"
        ),
        InterestingTopic(
            title: "Kayaking lakes",
            dateString: "Aug 19, 6pm (PST)",
            speaker: "@outdoors",
            imageName: "topic1"
        )
    ]
}

