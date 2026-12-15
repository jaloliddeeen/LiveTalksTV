//
//  MoreView.swift
//  LiveTalksTV
//
//  Created by Jaloliddin Esonboyev on 23/08/2026.
//

import SwiftUI

struct MoreView: View {
    var body: some View {
        NavigationStack {
            List {
                Section {
                    HStack(spacing: 16) {
                        Text("AJ")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .frame(width: 60, height: 60)
                            .background(Color.orange.opacity(0.6))
                            .clipShape(Circle())
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Adam Johnson")
                                .font(.headline)
                            
                            Text("adamjohnson@gmail.com")
                                .font(.subheadline)
                                .foregroundColor(.appBlue)
                        }
                        
                        Spacer()
                        
                        Button(action: {} ) {
                            Image(systemName: "pencil")
                                .foregroundColor(.blue)
                        }
                        .buttonStyle(BorderlessButtonStyle())
                    }
                    .padding(.vertical, 4)
                }
                
                Section {
                    NavigationLink(destination: Text("My meetings")) {
                        Label("My meetings", systemImage: "video")
                    }
                    
                    NavigationLink(destination: Text("Channels")) {
                        Label("Channels", systemImage: "calendar")
                    }
                    
                    NavigationLink(destination: Text("About us")) {
                        Label("About us", systemImage: "info.circle")
                    }
                    
                    NavigationLink(destination: Text("Plans")) {
                        Label("Plans", systemImage: "checkmark.circle")
                    }
                }
                .listItemTint(.appBlue)
            }
            .navigationTitle("More")
            .listSectionSpacing(.compact)
        }
    }
}

#Preview {
    MoreView()
}
