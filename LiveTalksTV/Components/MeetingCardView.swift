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
            thumbnailView

            VStack(alignment: .leading, spacing: 4) {
                Text(meeting.title)
                    .font(.headline.bold())
                    .lineLimit(2)
                    .foregroundStyle(.primary)

                Label(meeting.dateString, systemImage: "calendar")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Label(meeting.speaker, systemImage: "mic")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Text(meeting.isLive ? "Join now →" : "Watch now →")
                    .font(.subheadline.bold())
                    .foregroundStyle(Color.appBlue)
                    .padding(.top, 4)
            }

            Spacer(minLength: 0)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        
        .background(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(Color(uiColor: .secondarySystemGroupedBackground)) // or .fill(.white)
        )
        
    }

    private var thumbnailView: some View {
        ZStack(alignment: .bottomLeading) {
            ZStack {
                Image(meeting.imageName)
                    .resizable()
                    .scaledToFill()

                Color.black.opacity(0.3)

                Image(systemName: "play.circle.fill")
                    .font(.system(size: 24))
                    .foregroundStyle(.white)
            }
            .frame(width: 80, height: 120)
            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))

            if meeting.isLive {
                Text("Live")
                    .font(.caption.bold())
                    .foregroundStyle(.white)
                    .padding(.horizontal, 6)
                    .padding(.vertical, 2)
                    .background(.red)
                    .clipShape(RoundedRectangle(cornerRadius: 4, style: .continuous))
                    .padding(6)
            }
        }
    }
}

#Preview {
    ScrollView {
        VStack(spacing: 16) {
            MeetingCardView(meeting: Meeting.mockData[0])
            MeetingCardView(meeting: Meeting.mockData[1])
        }
        .padding()
    }
}
