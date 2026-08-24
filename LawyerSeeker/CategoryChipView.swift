//
//  CategoryChipView.swift
//  Lawyer Seeker
//
//  Two looks from one component: `.icon` for the round icon+label chips
//  on Home, `.filter` for the pill-shaped selectable chips on the list/
//  search screen.
//

import SwiftUI

struct CategoryChipView: View {
    enum Style { case icon, filter }

    let area: PracticeArea
    var isSelected: Bool = false
    var style: Style = .icon

    var body: some View {
        switch style {
        case .icon:
            VStack(spacing: 8) {
                ZStack {
                    Circle()
                        .fill(LawyerSeekerTheme.navy.opacity(0.08))
                        .frame(width: 56, height: 56)
                    Image(systemName: area.iconName)
                        .font(.system(size: 22, weight: .medium))
                        .foregroundColor(LawyerSeekerTheme.navy)
                }
                Text(area.name)
                    .font(LawyerSeekerTheme.bodyFont(12, weight: .medium))
                    .foregroundColor(LawyerSeekerTheme.textPrimary)
                    .lineLimit(1)
            }
            .frame(width: 72)

        case .filter:
            Text(area.name)
                .font(LawyerSeekerTheme.bodyFont(14, weight: .semibold))
                .padding(.horizontal, 16)
                .padding(.vertical, 9)
                .background(
                    Capsule().fill(isSelected ? LawyerSeekerTheme.navy : LawyerSeekerTheme.cardBackground)
                )
                .foregroundColor(isSelected ? .white : LawyerSeekerTheme.textPrimary)
                .overlay(
                    Capsule().stroke(LawyerSeekerTheme.navy.opacity(isSelected ? 0 : 0.15), lineWidth: 1)
                )
        }
    }
}
