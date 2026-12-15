//
//  PrimaryButton.swift
//  LiveTalksTV
//
//  Created by Jaloliddin Esonboyev on 15/12/2026.
//

import SwiftUI

struct PrimaryActionButton: View {
    let title: String
    let systemImage: String?
    let backgroundColor: Color
    let foregroundColor: Color
    let action: () -> Void

    init(
        title: String,
        systemImage: String? = nil,
        backgroundColor: Color = .appGreen,
        foregroundColor: Color = .white,
        action: @escaping () -> Void
    ) {
        self.title = title
        self.systemImage = systemImage
        self.backgroundColor = backgroundColor
        self.foregroundColor = foregroundColor
        self.action = action
    }

    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                if let systemImage {
                    Image(systemName: systemImage)
                }
                Text(title)
            }
            .font(.headline)
            .foregroundStyle(foregroundColor)
            .frame(maxWidth: .infinity)
            .frame(height: 50)
            .background(backgroundColor)
            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
        }
        .buttonStyle(.plain)
    }
}
