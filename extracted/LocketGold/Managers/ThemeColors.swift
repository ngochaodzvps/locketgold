import SwiftUI

extension Color {
    static let goldAccent = Color(red: 0.91, green: 0.72, blue: 0.34)
    static let appBackground = Color(uiColor: UIColor { traits in
        traits.userInterfaceStyle == .dark
            ? UIColor(red: 0.055, green: 0.058, blue: 0.065, alpha: 1)
            : UIColor(red: 0.965, green: 0.961, blue: 0.945, alpha: 1)
    })
    static let cardBackground = Color(uiColor: UIColor { traits in
        traits.userInterfaceStyle == .dark
            ? UIColor(red: 0.105, green: 0.11, blue: 0.12, alpha: 1)
            : UIColor.white
    })
    static let cardBorder = Color.primary.opacity(0.07)
}

extension LinearGradient {
    static let gold = LinearGradient(
        colors: [
            Color(red: 0.96, green: 0.82, blue: 0.49),
            Color(red: 0.86, green: 0.65, blue: 0.25),
            Color(red: 0.97, green: 0.86, blue: 0.59)
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
}
