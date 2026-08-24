//
//  RatingBadgeView.swift
//  Lawyer Seeker
//

import SwiftUI

struct RatingBadgeView: View {
    let rating: Double
    var reviewCount: Int? = nil

    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: "star.fill")
                .font(.system(size: 12))
                .foregroundColor(LawyerSeekerTheme.gold)
            Text(String(format: "%.1f", rating))
                .font(LawyerSeekerTheme.bodyFont(13, weight: .semibold))
                .foregroundColor(LawyerSeekerTheme.textPrimary)
            if let reviewCount {
                Text("(\(reviewCount))")
                    .font(LawyerSeekerTheme.bodyFont(12))
                    .foregroundColor(LawyerSeekerTheme.textSecondary)
            }
        }
    }
}
