//
//  HomeSections.swift
//  LiveTalksTV
//
//  Created by Jaloliddin Esonboyev on 14/12/2026.
//

import SwiftUI

struct HomeHeroSection: View {
    let title: String
    let subtitle: String
    let imageName: String
    let onStartMeeting: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            VStack(alignment: .leading, spacing: 8) {
                Text(title)
                    .font(.title.bold())
                    .foregroundStyle(.primary)

                Text(subtitle)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            .padding(.horizontal)
            .padding(.top, 24)

            Image(imageName)
                .resizable()
                .scaledToFit()
                .frame(maxWidth: .infinity)
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                .padding(.horizontal)

            PrimaryActionButton(
                title: "Start new meeting",
                systemImage: "video.fill",
                backgroundColor: .appGreen,
                action: onStartMeeting
            )
            .padding(.horizontal)

        }
    }
}

struct OngoingMeetingsSection: View {
    let meetings: [Meeting]

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Ongoing meetings")
                .font(.title2.bold())
                .padding(.horizontal)

            LazyVStack(spacing: 8) {
                ForEach(meetings) { meeting in
                    NavigationLink(destination: LiveStreamView()) {
                        MeetingCardView(meeting: meeting)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal)
        }
    }
}
