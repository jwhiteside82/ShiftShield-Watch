import SwiftUI

enum AppColors {
    // Primary safety blue
    static let primary = Color(red: 0.25, green: 0.52, blue: 0.96)
    // Alert/urgent orange
    static let alert = Color(red: 0.96, green: 0.55, blue: 0.25)
    // Safe green
    static let safe = Color(red: 0.30, green: 0.78, blue: 0.47)
    // Warning red
    static let danger = Color(red: 0.92, green: 0.30, blue: 0.30)
    // Subtle background
    static let cardBackground = Color.white.opacity(0.08)
    // Muted text
    static let secondaryText = Color.white.opacity(0.6)
    // Accent gradient
    static let primaryGradient = LinearGradient(
        colors: [primary, Color(red: 0.40, green: 0.35, blue: 0.95)],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    // Voice note gradient
    static let voiceGradient = LinearGradient(
        colors: [alert, Color(red: 0.96, green: 0.35, blue: 0.40)],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
}
