//
//  colorScheme.swift
//  LiveTalksTV
//
//  Created by Jaloliddin Esonboyev on 22/08/2026.
//

import SwiftUI

extension Color {
    static let appGreen = Color(red: 92/255, green: 175/255, blue: 89/255)
    
    static let appBlue = Color(red: 0/255, green: 122/255, blue: 255/255)
    
    static let appTextFieldBackground = Color(red: 242/255, green: 242/255, blue: 247/255)
    static let appTextFieldPlaceholder = Color(red: 174/255, green: 174/255, blue: 178/255)
}

struct GreenContinueButton: View {
    var title: String
    var action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.headline)
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .frame(height: 50)
                .background(Color.appGreen)
                .cornerRadius(12)
                .padding(.horizontal, 24)
        }
    }
}
