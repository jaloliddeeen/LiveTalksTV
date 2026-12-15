//
//  InviteMembersViewModel.swift
//  LiveTalksTV
//
//  Created by Jaloliddin Esonboyev on 15/12/2026.
//

import Foundation
import Observation

struct InviteMember: Identifiable, Hashable {
    let id: UUID
    let name: String
    let email: String
    var isInvited: Bool

    init(id: UUID = UUID(), name: String, email: String, isInvited: Bool) {
        self.id = id
        self.name = name
        self.email = email
        self.isInvited = isInvited
    }

    var initial: String {
        String(name.prefix(1)).uppercased()
    }
}

@MainActor
@Observable
final class InviteMembersViewModel {
    var members: [InviteMember] = [
        InviteMember(name: "Jane Cooper", email: "jessica.hanson@example.com", isInvited: false),
        InviteMember(name: "Arlene McCoy", email: "georgia.young@example.com", isInvited: false),
        InviteMember(name: "Eleanor Pena", email: "nathan.roberts@example.com", isInvited: false),
        InviteMember(name: "Robert Fox", email: "dolores.cham@example.com", isInvited: true),
        InviteMember(name: "Leslie Alexander", email: "debbie.baker@example.com", isInvited: true)
    ]

    func toggleInvite(for memberID: InviteMember.ID) {
        guard let index = members.firstIndex(where: { $0.id == memberID }) else { return }
        members[index].isInvited.toggle()
    }

    func addMember() {
        // Hook up add-member form/sheet or append a new InviteMember here
    }
}
