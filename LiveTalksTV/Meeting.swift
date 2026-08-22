//
//  MeetingModel.swift
//  LiveTalksTV
//
//  Created by Jaloliddin Esonboyev on 23/08/2026.
//

import Foundation

struct MeetingModel: Identifiable {
    let id = UUID()
    let title: String
    let dataString: String
    let speaker: String
    let imageName: String
    let isLive: Bool
}

extension MeetingModel {
    static let mockData: [MeetingModel] = [
        
    ]
}
