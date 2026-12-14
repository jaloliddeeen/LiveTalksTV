//
//  LiveEndedView.swift
//  LiveTalksTV
//
//  Created by Jaloliddin Esonboyev on 26/08/2026.
//

import SwiftUI

struct LiveEndedView: View {
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack(spacing: 0) {
            Image("illustration1")
                .resizable()
                .scaledToFit()
                .frame(maxHeight: 180)
                .padding(.top, 24)
            
            VStack(spacing: 6) {
                Text("Live stream was ended")
                    .font(.title2.bold())
                    .foregroundColor(.primary)
                
                Text("Live stream ended at 18:03")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            .padding(.top, 16)
            
            Spacer()
            Spacer()
            
            Form {
                Section(header: Text("Events stats")) {
                    StatRow(title: "Duration:", value: "18:23 min")
                    StatRow(title: "Max participants:", value: "84")
                    StatRow(title: "Guests on stage:", value: "23")
                    StatRow(title: "Video recording", value: "On")
                }
            }
            .scrollContentBackground(.hidden)
            
            Button(action: {
                dismiss()
            }) {
                Text("Back to home")
                    .font(.body.weight(.semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 52)
                    .background(Color.black)
                    .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            }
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
