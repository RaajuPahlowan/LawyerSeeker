//
//  ReviewCardView.swift
//  Lawyer Seeker
//

import SwiftUI

struct ReviewCardView: View {
    let review: Review

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                AvatarView(
                    name: review.clientName,
                    size: 32,
                    gradient: [LawyerSeekerTheme.gold, LawyerSeekerTheme.gold.opacity(0.7)]
                )
                VStack(alignment: .leading, spacing: 1) {
                    Text(review.clientName)
                        .font(LawyerSeekerTheme.bodyFont(13, weight: .semibold))
                        .foregroundColor(LawyerSeekerTheme.textPrimary)
                    Text(review.date)
                        .font(LawyerSeekerTheme.bodyFont(11))
                        .foregroundColor(LawyerSeekerTheme.textSecondary)
                }
                Spacer()
                RatingBadgeView(rating: review.rating)
            }
            Text(review.comment)
                .font(LawyerSeekerTheme.bodyFont(13))
                .foregroundColor(LawyerSeekerTheme.textSecondary)
                .lineSpacing(3)
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(LawyerSeekerTheme.cardBackground)
                .shadow(color: LawyerSeekerTheme.cardShadow, radius: 6, x: 0, y: 2)
        )
    }
}
