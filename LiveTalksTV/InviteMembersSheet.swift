//
//  InviteMembersSheet.swift
//  LiveTalksTV
//
//  Created by Jaloliddin Esonboyev on 25/08/2026.
//

import SwiftUI

struct InviteMembersSheet: View {
    var body: some View {
        NavigationStack {
            List {
                Section {
                    InviteRow(name: "Jane Cooper", email: "jessica.hanson@example.com", isInvited: false)
                    InviteRow(name: "Arlene McCoy", email: "georgia.young@example.com", isInvited: false)
                    InviteRow(name: "Eleanor Pena", email: "nathan.roberts@example.com", isInvited: false)
                    InviteRow(name: "Robert Fox", email: "dolores.cham@example.com", isInvited: true)
                    InviteRow(name: "Leslie Alexander", email: "debbie.baker@example.com", isInvited: true)
                }
                .listSectionSeparator(.hidden)
            }
            .listStyle(.plain)
            .navigationTitle("Invite members")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: {} ) {
                        Image(systemName: "person.badge.plus")
                            .foregroundColor(.white)
                    }
                }
            }
        }
    }
}

struct InviteRow: View {
    var name: String
    var email: String
    var isInvited: Bool
    
    var body: some View {
        HStack(spacing: 12) {
            Circle()
                .fill(Color.blue.opacity(0.5))
                .frame(width: 40, height: 40)
                .overlay(Text(String(name.prefix(1))).foregroundColor(.white))
            
            VStack(alignment: .leading, spacing: 2) {
                Text(name)
                    .font(.headline)
                    .foregroundColor(.white)
                Text(email)
                    .font(.body)
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            Button(action: {} ) {
                Image(systemName: isInvited ? "person.crop.circle.badge.xmark" : "person.crop.circle.badge.checkmark")
                    .foregroundColor(isInvited ? .red : .green)
                    .font(.title3)
            }
            .buttonStyle(BorderlessButtonStyle())
        }
        .padding(.vertical, 4)
        .listRowBackground(Color.clear)
    }
}

#Preview {
    LiveStreamView()
}
