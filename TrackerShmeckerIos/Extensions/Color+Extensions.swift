import SwiftUI

extension Color {
    init(hex: UInt, alpha: Double = 1.0) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255.0,
            green: Double((hex >> 8) & 0xFF) / 255.0,
            blue: Double(hex & 0xFF) / 255.0,
            opacity: alpha
        )
    }
}

enum AppColors {
    static let background = Color(hex: 0xF2EFE7)
    static let emptyCell = Color(hex: 0xE9E5DA)
    static let todayRing = Color(hex: 0x2A2212)
    static let selectedRing = Color(hex: 0xB6B0A0)
    static let textPrimary = Color(hex: 0x2A2212)
    static let textSecondary = Color(hex: 0x4A4032)
    static let textMuted = Color(hex: 0x8B8B84)
    static let divider = Color(hex: 0xE4E0D3)
    static let card = Color.white
}
