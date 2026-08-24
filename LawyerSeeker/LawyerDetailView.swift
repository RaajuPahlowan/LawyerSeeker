//
//  LawyerDetailView.swift
//  Lawyer Seeker
//

import SwiftUI

struct LawyerDetailView: View {
    @ObservedObject var viewModel: LawyerDetailViewModel

    var body: some View {
        ZStack(alignment: .bottom) {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 24) {
                    heroSection
                    statsSection
                    bioSection
                    languagesSection
                    reviewsSection
                }
                .padding(.bottom, 100) // room for the sticky CTA below
            }
            .background(LawyerSeekerTheme.background.ignoresSafeArea())

            bookButton
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: { viewModel.toggleSaved() }) {
                    Image(systemName: viewModel.isSaved ? "bookmark.fill" : "bookmark")
                        .foregroundColor(LawyerSeekerTheme.navy)
                }
            }
        }
        .onAppear { viewModel.loadDetail() }
    }

    private var heroSection: some View {
        VStack(spacing: 14) {
            AvatarView(name: viewModel.lawyer.name, size: 96)
                .padding(.top, 20)

            VStack(spacing: 4) {
                HStack(spacing: 6) {
                    Text(viewModel.lawyer.name)
                        .font(LawyerSeekerTheme.displayFont(22, weight: .bold))
                        .foregroundColor(LawyerSeekerTheme.textPrimary)
                    if viewModel.lawyer.isVerified {
                        Image(systemName: "checkmark.seal.fill")
                            .foregroundColor(LawyerSeekerTheme.success)
                    }
                }
                Text(viewModel.lawyer.primarySpecialty)
                    .font(LawyerSeekerTheme.bodyFont(14))
                    .foregroundColor(LawyerSeekerTheme.textSecondary)
            }

            HStack(spacing: 16) {
                RatingBadgeView(rating: viewModel.lawyer.rating, reviewCount: viewModel.lawyer.reviewCount)
                Label(viewModel.lawyer.location, systemImage: "mappin.and.ellipse")
                    .font(LawyerSeekerTheme.bodyFont(13))
                    .foregroundColor(LawyerSeekerTheme.textSecondary)
            }

            HStack(spacing: 8) {
                ForEach(viewModel.lawyer.practiceAreas, id: \.self) { area in
                    Text(area)
                        .font(LawyerSeekerTheme.bodyFont(11, weight: .medium))
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .background(Capsule().fill(LawyerSeekerTheme.navy.opacity(0.08)))
                        .foregroundColor(LawyerSeekerTheme.navy)
                }
            }
        }
        .frame(maxWidth: .infinity)
    }

    private var statsSection: some View {
        HStack(spacing: 0) {
            statItem(value: "\(viewModel.lawyer.yearsOfExperience)+", label: "Years Exp.")
            Divider().frame(height: 36)
            statItem(value: "\(viewModel.lawyer.casesWon)", label: "Cases Won")
            Divider().frame(height: 36)
            statItem(value: viewModel.lawyer.hourlyRate, label: "Per Hour")
        }
        .padding(.vertical, 16)
        .background(
            RoundedRectangle(cornerRadius: 18)
                .fill(LawyerSeekerTheme.cardBackground)
                .shadow(color: LawyerSeekerTheme.cardShadow, radius: 8, x: 0, y: 3)
        )
        .padding(.horizontal, LawyerSeekerTheme.screenPadding)
    }

    private func statItem(value: String, label: String) -> some View {
        VStack(spacing: 4) {
            Text(value)
                .font(LawyerSeekerTheme.displayFont(16, weight: .bold))
                .foregroundColor(LawyerSeekerTheme.navy)
            Text(label)
                .font(LawyerSeekerTheme.bodyFont(11))
                .foregroundColor(LawyerSeekerTheme.textSecondary)
        }
        .frame(maxWidth: .infinity)
    }

    private var bioSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("About")
                .font(LawyerSeekerTheme.displayFont(17, weight: .semibold))
                .foregroundColor(LawyerSeekerTheme.textPrimary)
            Text(viewModel.lawyer.bio)
                .font(LawyerSeekerTheme.bodyFont(14))
                .foregroundColor(LawyerSeekerTheme.textSecondary)
                .lineSpacing(4)
        }
        .padding(.horizontal, LawyerSeekerTheme.screenPadding)
    }

    private var languagesSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Languages")
                .font(LawyerSeekerTheme.displayFont(17, weight: .semibold))
                .foregroundColor(LawyerSeekerTheme.textPrimary)
            HStack(spacing: 8) {
                ForEach(viewModel.lawyer.languages, id: \.self) { language in
                    Text(language)
                        .font(LawyerSeekerTheme.bodyFont(12, weight: .medium))
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(Capsule().fill(LawyerSeekerTheme.background))
                        .overlay(Capsule().stroke(LawyerSeekerTheme.navy.opacity(0.15), lineWidth: 1))
                        .foregroundColor(LawyerSeekerTheme.textPrimary)
                }
            }
        }
        .padding(.horizontal, LawyerSeekerTheme.screenPadding)
    }

    private var reviewsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Reviews")
                .font(LawyerSeekerTheme.displayFont(17, weight: .semibold))
                .foregroundColor(LawyerSeekerTheme.textPrimary)
                .padding(.horizontal, LawyerSeekerTheme.screenPadding)

            VStack(spacing: 12) {
                ForEach(viewModel.reviews) { review in
                    ReviewCardView(review: review)
                }
            }
            .padding(.horizontal, LawyerSeekerTheme.screenPadding)
        }
    }

    private var bookButton: some View {
        Button(action: {
            // TODO: navigate to the consultation-booking flow.
        }) {
            Text("Book Consultation")
                .font(LawyerSeekerTheme.bodyFont(16, weight: .semibold))
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .fill(LawyerSeekerTheme.navy)
                )
        }
        .padding(.horizontal, LawyerSeekerTheme.screenPadding)
        .padding(.bottom, 16)
        .padding(.top, 12)
        .background(
            LinearGradient(
                colors: [LawyerSeekerTheme.background.opacity(0), LawyerSeekerTheme.background],
                startPoint: .top, endPoint: .bottom
            )
            .allowsHitTesting(false)
        )
    }
}

#Preview {
    NavigationStack {
        LawyerDetailView(viewModel: LawyerDetailViewModel(lawyer: Lawyer.dummyList[0]))
    }
}
