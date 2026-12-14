//
//  HomeView.swift
//  LiveTalksTV
//
//  Created by Jaloliddin Esonboyev on 23/08/2026.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Start wonderful events")
                            .font(.title)
                            .fontWeight(.bold)
                            .foregroundColor(.primary)
                        
                        Text("LiveTalks.TV provides a collaboration space where individuals, hybrid teams, and remote teams can come together, brainstorm, and learn.")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding(.horizontal)
                    .padding(.top, 24)
                    
                    Image("illustration")
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: .infinity)
                        .padding(.horizontal)
                    
                    Button(action: {
                        //
                    }) {
                        HStack {
                            Image(systemName: "video.fill")
                            Text("Start new meeting")
                        }
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)
                        .background(Color.appGreen)
                        .cornerRadius(12)
                    }
                    .padding()
                    
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Ongoing meetings")
                            .font(.title2)
                            .fontWeight(.bold)
                            .padding(.horizontal)
                        
                        
                        ScrollView {
                            LazyVStack(spacing: 16) {
                                ForEach(Meeting.mockData.filter { $0.isLive }) { meeting in
                                    NavigationLink(destination: LiveStreamView()) {
                                        MeetingCardView(meeting: meeting)
                                    }
                                    .buttonStyle(PlainButtonStyle())
                                }
                            }
                        }
                    }
                    Spacer(minLength: 40)
                }
            }
        }
    }
}

#Preview {
    HomeView()
}
