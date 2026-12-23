import SwiftUI

extension Color {
    init(hex: UInt) {
        self.init(red: Double((hex >> 16) & 0xFF) / 255,
                  green: Double((hex >> 8) & 0xFF) / 255,
                  blue: Double(hex & 0xFF) / 255)
    }
    static let teal3A = Color(hex: 0x3A7B7F)
}

extension View {
    func softShadow() -> some View {
        shadow(color: .black.opacity(0.06), radius: 8, y: 4)
    }
}
