//
//  Theme.swift
//  Lawyer Seeker
//
//  Central design tokens — colors, type, spacing. Every screen pulls
//  from here instead of hardcoding values, so the whole app updates
//  from one place.
//

import SwiftUI

enum LawyerSeekerTheme {

    // MARK: - Colors

    static let navy = Color(red: 0.043, green: 0.098, blue: 0.192)
    static let navyLight = Color(red: 0.098, green: 0.180, blue: 0.310)
    static let gold = Color(red: 0.788, green: 0.639, blue: 0.153)
    static let background = Color(red: 0.973, green: 0.965, blue: 0.949)
    static let cardBackground = Color.white
    static let textPrimary = Color(red: 0.11, green: 0.11, blue: 0.13)
    static let textSecondary = Color(red: 0.45, green: 0.45, blue: 0.49)
    static let success = Color(red: 0.20, green: 0.55, blue: 0.35)
    static let cardShadow = Color.black.opacity(0.08)

    // MARK: - Typography
    // Serif for names/headlines (evokes authority/trust), rounded sans for body.

    static func displayFont(_ size: CGFloat, weight: Font.Weight = .bold) -> Font {
        .system(size: size, weight: weight, design: .serif)
    }

    static func bodyFont(_ size: CGFloat, weight: Font.Weight = .regular) -> Font {
        .system(size: size, weight: weight, design: .rounded)
    }

    // MARK: - Layout

    static let cardCornerRadius: CGFloat = 20
    static let screenPadding: CGFloat = 20
}
