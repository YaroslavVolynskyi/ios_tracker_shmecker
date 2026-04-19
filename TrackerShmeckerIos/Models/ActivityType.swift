import SwiftUI

enum ActivityType: String, Codable, CaseIterable, Identifiable {
    case gym
    case tennis
    case pool
    case dayOff

    var id: String { rawValue }

    var label: String {
        switch self {
        case .gym: "Gym"
        case .tennis: "Tennis"
        case .pool: "Pool"
        case .dayOff: "Day Off"
        }
    }

    var emoji: String {
        switch self {
        case .gym: "💪"
        case .tennis: "🎾"
        case .pool: "🏊"
        case .dayOff: "😴"
        }
    }

    var cellColor: Color {
        switch self {
        case .gym: Color(hex: 0xAA30C8)
        case .tennis: Color(hex: 0x3DBF2E)
        case .pool: Color(hex: 0x007FDB)
        case .dayOff: Color(hex: 0xD4AAA0, alpha: 0.55)
        }
    }

    var cellForeground: Color {
        switch self {
        case .gym: .white
        case .tennis: .white
        case .pool: .white
        case .dayOff: Color(hex: 0x4A4032)
        }
    }

    var buttonBackground: Color {
        switch self {
        case .gym: Color(hex: 0xAA30C8, alpha: 0.15)
        case .tennis: Color(hex: 0x3DBF2E, alpha: 0.15)
        case .pool: Color(hex: 0x007FDB, alpha: 0.15)
        case .dayOff: Color(hex: 0xD4AAA0, alpha: 0.15)
        }
    }

    var buttonForeground: Color {
        switch self {
        case .gym: Color(hex: 0xAA30C8)
        case .tennis: Color(hex: 0x3DBF2E)
        case .pool: Color(hex: 0x007FDB)
        case .dayOff: Color(hex: 0xD4AAA0)
        }
    }

    var buttonBorder: Color {
        switch self {
        case .gym: Color(hex: 0xAA30C8, alpha: 0.4)
        case .tennis: Color(hex: 0x3DBF2E, alpha: 0.4)
        case .pool: Color(hex: 0x007FDB, alpha: 0.4)
        case .dayOff: Color(hex: 0xD4AAA0, alpha: 0.4)
        }
    }

    var dotColor: Color {
        switch self {
        case .gym: Color(hex: 0xAA30C8)
        case .tennis: Color(hex: 0x3DBF2E)
        case .pool: Color(hex: 0x007FDB)
        case .dayOff: Color(hex: 0xD4AAA0)
        }
    }

    var borderColor: Color {
        switch self {
        case .gym: Color(hex: 0x7B1FA2)
        case .tennis: Color(hex: 0x2E7D32)
        case .pool: Color(hex: 0x0056A3)
        case .dayOff: Color(hex: 0xA07060)
        }
    }
}
