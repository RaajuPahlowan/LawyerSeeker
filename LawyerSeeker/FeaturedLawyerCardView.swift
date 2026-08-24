//
//  FeaturedLawyerCardView.swift
//  Lawyer Seeker
//
//  Wide card used in the horizontal "Featured Lawyers" rail on Home.
//

import SwiftUI

struct FeaturedLawyerCardView: View {
    let lawyer: Lawyer

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                AvatarView(name: lawyer.name, size: 48)
                Spacer()
                if lawyer.isVerified {
                    Image(systemName: "checkmark.seal.fill")
                        .foregroundColor(LawyerSeekerTheme.success)
                }
            }

            VStack(alignment: .leading, spacing: 2) {
                Text(lawyer.name)
                    .font(LawyerSeekerTheme.displayFont(16, weight: .semibold))
                    .foregroundColor(LawyerSeekerTheme.textPrimary)
                    .lineLimit(1)
                Text(lawyer.primarySpecialty)
                    .font(LawyerSeekerTheme.bodyFont(13))
                    .foregroundColor(LawyerSeekerTheme.textSecondary)
                    .lineLimit(1)
            }

            HStack {
                RatingBadgeView(rating: lawyer.rating, reviewCount: lawyer.reviewCount)
                Spacer()
                Text(lawyer.hourlyRate)
                    .font(LawyerSeekerTheme.bodyFont(12, weight: .semibold))
                    .foregroundColor(LawyerSeekerTheme.navy)
            }
        }
        .padding(16)
        .frame(width: 220)
        .background(
            RoundedRectangle(cornerRadius: LawyerSeekerTheme.cardCornerRadius)
                .fill(LawyerSeekerTheme.cardBackground)
                .shadow(color: LawyerSeekerTheme.cardShadow, radius: 12, x: 0, y: 6)
        )
    }
}
