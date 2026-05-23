import SwiftUI

struct Theme {
    static let saffron = Color(hex: "E06A3F")
    static let gold = Color(hex: "E0A93F")
    static let templeDark = Color(hex: "100906")
    static let templeDarkSecondary = Color(hex: "1F120A")
    static let textLight = Color(hex: "F8F5F2")
    static let textMuted = Color(hex: "BFA595")
    
    static var backgroundGradient: LinearGradient {
        LinearGradient(
            colors: [templeDark, templeDarkSecondary, templeDark],
            startPoint: .top,
            endPoint: .bottom
        )
    }
    
    static var accentGradient: LinearGradient {
        LinearGradient(
            colors: [saffron, gold],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (1, 1, 1, 0)
        }
        
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

struct GlassmorphicCard: ViewModifier {
    var cornerRadius: CGFloat = 16
    
    func body(content: Content) -> some View {
        content
            .background(
                RoundedRectangle(cornerRadius: cornerRadius)
                    .fill(Color.white.opacity(0.06))
                    .overlay(
                        RoundedRectangle(cornerRadius: cornerRadius)
                            .stroke(
                                LinearGradient(
                                    colors: [.white.opacity(0.12), .white.opacity(0.02)],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ),
                                lineWidth: 1
                            )
                    )
            )
            .shadow(color: Color.black.opacity(0.4), radius: 12, x: 0, y: 6)
    }
}

extension View {
    func glassmorphicCard(cornerRadius: CGFloat = 16) -> some View {
        modifier(GlassmorphicCard(cornerRadius: cornerRadius))
    }
}
