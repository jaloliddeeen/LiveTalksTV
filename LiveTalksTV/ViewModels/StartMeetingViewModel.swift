//
//  StartMeetingViewModel.swift
//  LiveTalksTV
//
//  Created by Jaloliddin Esonboyev on 16/12/2026.
//

import Foundation
import Observation
import SwiftUI
import PhotosUI
import UIKit

@MainActor
@Observable
final class StartMeetingViewModel {
    var topic: String = ""
    var isMembersOnly: Bool = false
    var isRecordingEnabled: Bool = true
    var isScheduled: Bool = false
    var scheduledDate: Date = .now.addingTimeInterval(3600)
    var startWithMic: Bool = true
    var startWithCamera: Bool = false

    var selectedPhotoItem: PhotosPickerItem?
    var selectedImage: Image?
    var isLinkCopied: Bool = false
    var navigateToLiveStream: Bool = false

    let meetingURLString = "https://livetalks.tv/live/room-\(Int.random(in: 1000...9999))"
    
    func loadSelectedPhoto() async {
        guard let selectedPhotoItem else {
            selectedImage = nil
            return
        }
        
        if let data = try? await selectedPhotoItem.loadTransferable(type: Data.self),
           let uiImage = UIImage(data: data) {
            selectedImage = Image(uiImage: uiImage)
        }
    }
    
    func removeSelectedPhoto() {
        selectedPhotoItem = nil
        selectedImage = nil
    }
    
    func copyMeetingURL() {
        UIPasteboard.general.string = meetingURLString
        isLinkCopied = true
        
        Task {
            try? await Task.sleep(for: .seconds(2))
            isLinkCopied = false
        }
    }
    
    func continueToMeeting() {
        navigateToLiveStream = true
    }
}
