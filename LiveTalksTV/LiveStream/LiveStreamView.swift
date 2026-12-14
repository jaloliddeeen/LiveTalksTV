//
//  LiveStreamView.swift
//  LiveTalksTV
//
//  Created by Jaloliddin Esonboyev on 25/08/2026.
//

import SwiftUI

struct LiveStreamView: View {
    @Environment(\.dismiss) var dismiss
    @State private var showLeaveAlert = false
    @State private var showInviteSheet = false
    @State private var showEndedView = false
    
    private let darkGrayColor = Color(red: 40/255, green: 40/255, blue: 40/255)
    
    let participants = [
        (name: "John", image: "pic1"),
        (name: "Mesut", image: "pic5"),
        (name: "Karim", image: "pic4"),
        (name: "Selena", image: "pic3"),
        (name: "Edward", image: "pic2")
    ]
    
    let bottomAvatars = ["live_pic1", "live_pic2", "live_pic3", "live_pic4"]
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            ScrollView(showsIndicators: false) {
                VStack(spacing: 8) {
                    
                    mainSpeakerCard
                    
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 8) {
                        ForEach(participants, id: \.name) { participant in
                            ParticipantGridCard(
                                name: participant.name,
                                imageName: participant.image,
                                showLeaveAlert: $showLeaveAlert
                            )
                        }
                    }
                }
                .padding(.horizontal)
                .padding(.top, 8)
            }
            .safeAreaInset(edge: .top) {
                headerView
                    .padding(.horizontal)
                    .padding(.vertical, 12)
                    .background(darkGrayColor)
            }
            
            .safeAreaInset(edge: .bottom) {
                bottomParticipantRow
                    .padding(.horizontal)
                    .padding(.vertical)
                    .background(darkGrayColor)
            }
            
        }
        .alert("Are you sure you want to leave?", isPresented: $showLeaveAlert) {
            Button("Cancel", role: .cancel) {}
            Button("Leave", role: .destructive) {
                showEndedView = true
            }
        }
        .fullScreenCover(isPresented: $showEndedView, onDismiss: {
            dismiss()
        }) {
            LiveEndedView()
        }
        .sheet(isPresented: $showInviteSheet) {
            InviteMembersSheet()
                .presentationDetents([.medium, .large])
                .preferredColorScheme(.dark)
        }
        .navigationBarHidden(true)
        .toolbar(.hidden, for: .tabBar)
    }
    
    
    
    private var headerView: some View {
        HStack(spacing: 12) {
            Button(action: {
                dismiss()
            }) {
                Image(systemName: "chevron.left")
                    .font(.title3)
                    .foregroundColor(.white)
                    .padding(14)
                    .background(Color.white.opacity(0.1))
                    .clipShape(Circle())
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text("Destination from Uber to Google")
                    .font(.headline)
                    .foregroundColor(.white)
                
                Text("32 participants")
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
            Spacer()
            
            
        }
        .padding(.top, 8)
    }
    
    
    
    private var mainSpeakerCard: some View {
        ZStack {
            Image("pic3")
                .resizable()
                .scaledToFill()
                .frame(height: 300)
                .frame(maxWidth: .infinity)
                .clipShape(RoundedRectangle(cornerRadius: 16))
            
            VStack {
                HStack {
                    Text("Zlatan Ibrahimovic")
                        .font(.caption)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(Color.black.opacity(0.5))
                        .clipShape(.capsule)
                    
                    Spacer()
                }
                
                Spacer()
                
                HStack(spacing: 20) {
                    ControlButton(icon: "video", isRed: false) {}
                    ControlButton(icon: "mic", isRed: false) {}
                    ControlButton(icon: "phone.down.fill", isRed: true) {
                        showLeaveAlert = true
                    }
                }
                .padding(.bottom, 16)
            }
            .padding(12)
        }
    }
    
    
    
    private var bottomParticipantRow: some View {
        HStack {
            HStack(spacing: 22) {
                ForEach(bottomAvatars, id: \.self) { avatarImage in
                    Image(avatarImage)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 55, height: 55)
                        .clipShape(Circle())
                    
                        .overlay(alignment: .bottomTrailing) {
                            Image(systemName: "mic.slash.fill")
                                .font(.system(size: 12, weight: .bold))
                                .foregroundColor(.black)
                                .padding(6)
                                .background(Color.white)
                                .clipShape(Circle())
                                .overlay(Circle().stroke(Color.black, lineWidth: 2))
                                .offset(x: 4, y: 4)
                        }
                }
            }
            
            Spacer()
            
            Button(action: {
                showInviteSheet = true
            }) {
                Text("+28")
                    .font(.headline)
                    .foregroundColor(.black)
                    .frame(width: 55, height: 55)
                    .background(Color.white)
                    .clipShape(Circle())
            }
        }
    }
}



struct ParticipantGridCard: View {
    var name: String
    var imageName: String
    @Binding var showLeaveAlert: Bool
    
    var body: some View {
        ZStack {
            Image(imageName)
                .resizable()
                .scaledToFill()
                .frame(height: 140)
                .frame(maxWidth: .infinity)
                .clipShape(RoundedRectangle(cornerRadius: 12))
            
            VStack {
                HStack {
                    Text(name)
                        .font(.caption)
                        .foregroundColor(.white)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color.black.opacity(0.5))
                        .clipShape(.capsule)
                    Spacer()
                }
                Spacer()
                
                HStack {
                    Menu {
                        Button(action: {}) { Label("Mute audio", systemImage: "mic.slash")}
                        Button(action: {}) { Label("Stop video", systemImage: "video.slash")}
                        Button(role: .destructive, action: { showLeaveAlert = true }) { Label("Remove", systemImage: "person.crop.circle.badge.minus")
                        }
                    } label: {
                        Image(systemName: "ellipsis")
                            .foregroundColor(.white)
                            .padding(12)
                            .background(Color.black.opacity(0.5))
                            .clipShape(Circle())
                    }
                    Spacer()
                }
            }
            .padding(8)
        }
    }
}

struct ControlButton: View {
    var icon: String
    var isRed: Bool
    var action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundColor(isRed ? .white : .black)
                .frame(width: 50, height: 50)
                .background(isRed ? Color.red : Color.white)
                .clipShape(Circle())
        }
    }
}

#Preview {
    LiveStreamView()
}
