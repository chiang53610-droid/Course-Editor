import SwiftUI

/// Central theme configuration for the app.
enum Theme {
    // MARK: - Colors

    /// Primary brand color (#0066CC)
    static let primary = Color(red: 0, green: 0.4, blue: 0.8)

    /// Secondary accent
    static let secondary = Color(red: 0.2, green: 0.6, blue: 1.0)

    /// Card background (adapts to dark mode)
    static let cardBackground = Color(.secondarySystemGroupedBackground)

    /// Page background
    static let pageBackground = Color(.systemGroupedBackground)

    // MARK: - Layout

    static let cornerRadius: CGFloat = 12
    static let cardPadding: CGFloat = 16
    static let spacing: CGFloat = 12
}
