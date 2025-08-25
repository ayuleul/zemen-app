//
//  EthiopianColors.swift
//  zemen
//
//  Created by Leul Ayalew on 25/08/2025.
//

import SwiftUI

// MARK: - Ethiopian Flag Colors & Gradients
extension Color {
    // Ethiopian Flag Colors
    static let ethiopianGreen = Color(red: 0/255, green: 158/255, blue: 96/255)
    static let ethiopianYellow = Color(red: 252/255, green: 221/255, blue: 9/255)
    static let ethiopianRed = Color(red: 218/255, green: 41/255, blue: 28/255)
    static let ethiopianBlue = Color(red: 65/255, green: 105/255, blue: 225/255)
    
    // Complementary colors for UI
    static let ethiopianGold = Color(red: 255/255, green: 215/255, blue: 0/255)
    static let ethiopianCream = Color(red: 255/255, green: 253/255, blue: 240/255)
    static let ethiopianBrown = Color(red: 139/255, green: 69/255, blue: 19/255)
    
    // UI Colors
    static let calendarBackground = Color(red: 248/255, green: 249/255, blue: 250/255)
    static let calendarCard = Color.white
    static let calendarShadow = Color.black.opacity(0.1)
    static let calendarText = Color(red: 44/255, green: 62/255, blue: 80/255)
    static let calendarSecondary = Color(red: 113/255, green: 128/255, blue: 150/255)
}

// MARK: - Ethiopian Gradients
struct EthiopianGradients {
    static let flagGradient = LinearGradient(
        colors: [.ethiopianGreen, .ethiopianYellow, .ethiopianRed],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    static let sunsetGradient = LinearGradient(
        colors: [.ethiopianYellow, .ethiopianGold, .ethiopianRed],
        startPoint: .top,
        endPoint: .bottom
    )
    
    static let forestGradient = LinearGradient(
        colors: [.ethiopianGreen.opacity(0.8), .ethiopianGreen],
        startPoint: .top,
        endPoint: .bottom
    )
    
    static let skyGradient = LinearGradient(
        colors: [.ethiopianBlue.opacity(0.3), .ethiopianBlue.opacity(0.1)],
        startPoint: .top,
        endPoint: .bottom
    )
    
    static let cardGradient = LinearGradient(
        colors: [.white, .ethiopianCream.opacity(0.3)],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    static let todayGradient = RadialGradient(
        colors: [.ethiopianYellow, .ethiopianGold],
        center: .center,
        startRadius: 0,
        endRadius: 30
    )
    
    static let selectedGradient = LinearGradient(
        colors: [.ethiopianGreen, .ethiopianBlue],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    static let holidayGradient = LinearGradient(
        colors: [.ethiopianRed.opacity(0.7), .ethiopianYellow.opacity(0.7)],
        startPoint: .leading,
        endPoint: .trailing
    )
}

// MARK: - View Modifiers
struct EthiopianCardStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .background(EthiopianGradients.cardGradient)
            .cornerRadius(16)
            .shadow(color: .calendarShadow, radius: 8, x: 0, y: 4)
    }
}

struct EthiopianButtonStyle: ViewModifier {
    let isSelected: Bool
    
    func body(content: Content) -> some View {
        content
            .foregroundColor(isSelected ? .white : .calendarText)
            .background(
                Group {
                    if isSelected {
                        EthiopianGradients.selectedGradient
                    } else {
                        Color.clear
                    }
                }
            )
            .cornerRadius(8)
            .scaleEffect(isSelected ? 1.05 : 1.0)
            .animation(.spring(response: 0.3), value: isSelected)
    }
}

extension View {
    func ethiopianCard() -> some View {
        self.modifier(EthiopianCardStyle())
    }
    
    func ethiopianButton(isSelected: Bool = false) -> some View {
        self.modifier(EthiopianButtonStyle(isSelected: isSelected))
    }
}
