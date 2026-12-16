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
                        MeetingCard(meeting: meeting)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal)
        }
    }
}


struct SeeAllView: View {
    let title: String
    var actionTitle: String? = "See all"
    var onAction: (() -> Void)? = nil
    
    var body: some View {
        HStack(alignment: .firstTextBaseline) {
            Text(title)
                .font(.title2.bold())
                .foregroundStyle(.primary)
            
            Spacer(minLength: 8)
            
            if let actionTitle, let onAction {
                Button(actionTitle, action: onAction)
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(.blue)
            }
        }
        .padding(.horizontal)
    }
}

struct ChannelCard: View {
    let channel: Channel
    let onToggleSubscribe: () -> Void
    
    var body: some View {
        HStack(spacing: 16) {
            Image(channel.imageName)
                .resizable()
                .scaledToFill()
                .frame(width: 80, height: 110)
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            
            VStack(alignment: .leading, spacing: 20) {
                VStack(alignment: .leading, spacing: 8) {
                    Text(channel.title)
                        .font(.headline.bold())
                        .lineLimit(1)
                        .foregroundStyle(.primary)
                    
                    Label(channel.meetingsCountText, systemImage: "video")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                
                VStack {
                    Button(action: onToggleSubscribe) {
                        Text(channel.isSubscribed ? "Subscribed" : "Subscribe now")
                            .font(.subheadline.weight(.semibold))
                            .italic(channel.isSubscribed)
                            .foregroundStyle(channel.isSubscribed ? Color.appGreen : Color.appBlue)
                    }
                    .buttonStyle(.plain)
                    .padding(.top, 2)
                }
            }
            Spacer(minLength: 0)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .background(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(Color(uiColor: .secondarySystemGroupedBackground))
        )
    }
}

struct TopicCard: View {
    let topic: InterestingTopic

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Image(topic.imageName)
                .resizable()
                .scaledToFill()
                .frame(width: 148, height: 96)
                .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))

            VStack(alignment: .leading, spacing: 4) {
                Text(topic.title)
                    .font(.headline.bold())
                    .lineLimit(1)
                    .foregroundStyle(.primary)

                Label(topic.dateString, systemImage: "calendar")
                    .font(.subheadline)
                    .lineLimit(1)
                    .foregroundStyle(.secondary)

                Label(topic.speaker, systemImage: "mic")
                    .font(.subheadline)
                    .lineLimit(1)
                    .foregroundStyle(.secondary)

                Text("Check now →")
                    .font(.subheadline.bold())
                    .foregroundStyle(Color.appBlue)
                    .padding(.top, 4)
            }
        }
        .padding(10)
        .frame(width: 168, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(Color(uiColor: .secondarySystemGroupedBackground))
        )
    }
}

///////////////////////////////////

struct ExploreChannelsSection: View {
    let channels: [Channel]
    let onSeeAll: () -> Void
    let onToggleSubscribe: (Channel.ID) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            SeeAllView(title: "Explore channels", onAction: onSeeAll)

            LazyVStack(spacing: 12) {
                ForEach(channels) { channel in
                    ChannelCard(channel: channel) {
                        onToggleSubscribe(channel.id)
                    }
                }
            }
            .padding(.horizontal)
        }
    }
}

struct InterestingTopicsSection: View {
    let topics: [InterestingTopic]
    let onSeeAll: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            SeeAllView(title: "Interesting topics", onAction: onSeeAll)

            ScrollView(.horizontal, showsIndicators: false) {
                LazyHStack(spacing: 12) {
                    ForEach(topics) { topic in
                        NavigationLink(destination: LiveStreamView()) {
                            TopicCard(topic: topic)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal)
            }
        }
    }
}


#Preview("Home Sections") {
    NavigationStack {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                HomeHeroSection(
                    title: "Start wonderful events",
                    subtitle: "LiveTalks.TV provides a collaboration space where individuals, hybrid teams, and remote teams can come together, brainstorm, and learn.",
                    imageName: "illustration",
                    onStartMeeting: {}
                )

                OngoingMeetingsSection(
                    meetings: Meeting.mockData.filter { $0.isLive }
                )

                VStack(alignment: .leading, spacing: 12) {
                    SeeAllView(title: "Explore channels", onAction: {})

                    VStack(spacing: 12) {
                        ForEach(Channel.mockData) { channel in
                            ChannelCard(channel: channel, onToggleSubscribe: {})
                        }
                    }
                    .padding(.horizontal)
                }

                VStack(alignment: .leading, spacing: 12) {
                    SeeAllView(title: "Interesting topics", onAction: {})

                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            ForEach(InterestingTopic.mockData) { topic in
                                TopicCard(topic: topic)
                            }
                        }
                        .padding(.horizontal)
                    }
                }
            }
            .padding(.bottom, 24)
        }
        .background(Color(uiColor: .systemGroupedBackground))
    }
}


