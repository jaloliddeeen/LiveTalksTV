//
//  MeetingCardView.swift
//  LiveTalksTV
//
//  Created by Jaloliddin Esonboyev on 23/08/2026.
//

import SwiftUI

struct MeetingCardView: View {
    let meeting: Meeting
    
    var body: some View {
        HStack(alignment: .top, spacing: 16) {
            ZStack(alignment: .bottomLeading) {
                Image(meeting.imageName)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 80, height: 120)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                
                Color.black.opacity(0.3)
                    .frame(width: 80, height: 120)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                
                Image(systemName: "play.circle.fill")
                    .resizable()
                    .frame(width: 24, height: 24)
                    .foregroundColor(.white)
                    .offset(x: 28, y: -44)
                
                if meeting.isLive {
                    Text("Live")
                        .font(.caption)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .padding(.horizontal, 6)
                        .padding(.vertical, 2)
                        .background(Color.red)
                        .cornerRadius(4)
                        .padding(6)                 }
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(meeting.title)
                    .font(.headline)
                    .fontWeight(.bold)
                    .lineLimit(2)
                    .foregroundColor(.primary)
                
                HStack(spacing: 4) {
                    Image(systemName: "calendar")
                    Text(meeting.dateString)
                }
                .font(.body)
                .foregroundColor(.gray)
                
                HStack(spacing: 4) {
                    Image(systemName: "mic")
                    Text(meeting.speaker)
                }
                .font(.body)
                .foregroundColor(.gray)
                
                Text(meeting.isLive ? "Join now →" : "Watch now →")
                    .font(.body)
                    .fontWeight(.bold)
                    .foregroundColor(.blue)
                    .padding(.top, 4)
            }
            
            Spacer()
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .background (
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.gray.opacity(0.3), lineWidth: 1)
        )
        .padding(.horizontal)
    }
}

#Preview {
    ScrollView {
        VStack(spacing: 16) {
            MeetingCardView(meeting: Meeting.mockData[0])
            
            MeetingCardView(meeting: Meeting.mockData[1])
        }
        .padding(.vertical)
    }
}
