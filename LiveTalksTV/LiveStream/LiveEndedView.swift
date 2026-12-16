//
//  LiveEndedView.swift
//  LiveTalksTV
//
//  Created by Jaloliddin Esonboyev on 26/08/2026.
//

import SwiftUI

struct LiveEndedView: View {
    @Environment(\.dismiss) var dismiss
    @State private var viewModel = LiveEndedViewModel()
    
    var body: some View {
        VStack(spacing: 0) {
            Image(viewModel.illustrationName)
                .resizable()
                .scaledToFit()
                .frame(maxHeight: 180)
                .padding(.top, 24)
            
            VStack(spacing: 6) {
                Text(viewModel.title)
                    .font(.title2.bold())
                    .foregroundColor(.primary)
                
                Text(viewModel.endedAtSubtitle)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            .padding(.top, 16)
            
            Spacer()
            Spacer()
            
            Form {
                Section(viewModel.sectionTitle) {
                    ForEach(viewModel.stats) { stat in
                        StatRow(title: stat.title, value: stat.value)
                    }
                }
            }
            .scrollContentBackground(.hidden)
            
            PrimaryActionButton(
                title: "Back to home",
                backgroundColor: .appGreen,
                foregroundColor: .white,
                action: { dismiss() }
            )
            .padding(.horizontal, 20)
            .padding(.bottom, 16)
        }
        .background(Color(uiColor: .systemGroupedBackground).ignoresSafeArea())
    }
}


struct StatRow: View {
    let title: String
    let value: String
    
    var body: some View {
        HStack {
            Text(title)
                .foregroundColor(.primary)
            
            Spacer()
            
            Text(value)
                .foregroundColor(.secondary)
        }
        .font(.body)
    }
}

#Preview {
    LiveEndedView()
}
