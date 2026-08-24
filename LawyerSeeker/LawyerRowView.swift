//
//  LawyerRowView.swift
//  Lawyer Seeker
//
//  Full-width row used in "Top Rated" on Home and throughout the
//  search/list screen.
//

import SwiftUI

struct LawyerRowView: View {
    let lawyer: Lawyer

    var body: some View {
        HStack(spacing: 14) {
            AvatarView(name: lawyer.name, size: 56)

            VStack(alignment: .leading, spacing: 4) {
                HStack(spacing: 4) {
                    Text(lawyer.name)
                        .font(LawyerSeekerTheme.displayFont(16, weight: .semibold))
                        .foregroundColor(LawyerSeekerTheme.textPrimary)
                        .lineLimit(1)
                    if lawyer.isVerified {
                        Image(systemName: "checkmark.seal.fill")
                            .font(.system(size: 12))
                            .foregroundColor(LawyerSeekerTheme.success)
                    }
                }
                Text(lawyer.primarySpecialty)
                    .font(LawyerSeekerTheme.bodyFont(13))
                    .foregroundColor(LawyerSeekerTheme.textSecondary)
                    .lineLimit(1)

                HStack(spacing: 10) {
                    RatingBadgeView(rating: lawyer.rating, reviewCount: lawyer.reviewCount)
                    Label(lawyer.location, systemImage: "mappin.and.ellipse")
                        .font(LawyerSeekerTheme.bodyFont(11))
                        .foregroundColor(LawyerSeekerTheme.textSecondary)
                }
            }

            Spacer()

            Text(lawyer.hourlyRate)
                .font(LawyerSeekerTheme.bodyFont(12, weight: .semibold))
                .foregroundColor(LawyerSeekerTheme.navy)
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 18)
                .fill(LawyerSeekerTheme.cardBackground)
                .shadow(color: LawyerSeekerTheme.cardShadow, radius: 8, x: 0, y: 3)
        )
    }
}
