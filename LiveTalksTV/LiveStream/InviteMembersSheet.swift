//
//  InviteMembersSheet.swift
//  LiveTalksTV
//
//  Created by Jaloliddin Esonboyev on 25/08/2026.
//

import SwiftUI

struct InviteMembersSheet: View {
    @State private var viewModel = InviteMembersViewModel()
    
    var body: some View {
        NavigationStack {
            List {
                Section {
                    ForEach(viewModel.members) { member in
                        InviteRow(member: member) {
                            viewModel.toggleInvite(for: member.id)
                        }
                    }
                }
                .listSectionSeparator(.hidden)
            }
            .listStyle(.plain)
            .navigationTitle("Invite members")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: viewModel.addMember) {
                        Image(systemName: "person.badge.plus")
                            .foregroundColor(.white)
                    }
                    .accessibilityLabel("Add member")
                }
            }
        }
    }
}

struct InviteRow: View {
    let member: InviteMember
    let onToggleInvite: () -> Void
    
    var body: some View {
        HStack(spacing: 12) {
            Circle()
                .fill(Color.blue.opacity(0.5))
                .frame(width: 40, height: 40)
                .overlay {
                    Text(member.initial)
                        .font(.subheadline.weight(.semibold))
                                                .foregroundStyle(.white)
                }
                .accessibilityHidden(true)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(member.name)
                    .font(.headline)
                    .foregroundColor(.white)
                Text(member.email)
                    .font(.body)
                    .foregroundColor(.gray)
            }
            
            Spacer(minLength: 0)
            
            Button(action: onToggleInvite) {
                Image(systemName: member.isInvited ? "person.crop.circle.badge.xmark" : "person.crop.circle.badge.checkmark")
                    .foregroundStyle(member.isInvited ? .red : .green)
                    .font(.title3)
            }
            .buttonStyle(.borderless)
            .accessibilityLabel(member.isInvited ? "Remove invite for \(member.name)" : "Invite \(member.name)")
        }
        .padding(.vertical, 4)
        .listRowBackground(Color.clear)
    }
}

#Preview {
    InviteMembersSheet()
        .preferredColorScheme(.dark)
}
