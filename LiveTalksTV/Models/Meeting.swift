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
