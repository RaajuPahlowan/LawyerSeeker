//
//  HomeView.swift
//  Lawyer Seeker
//

import SwiftUI

struct HomeView: View {
    @ObservedObject var viewModel: HomeViewModel
    @State private var searchText: String = ""

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 28) {
                header

                SearchBarView(text: $searchText, placeholder: "Search lawyers, specialties...")
                    .padding(.horizontal, LawyerSeekerTheme.screenPadding)
                    .padding(.top, -28)
                    .zIndex(1)

                practiceAreasSection
                featuredSection
                topRatedSection
            }
            .padding(.bottom, 40)
        }
        .background(LawyerSeekerTheme.background.ignoresSafeArea())
        .navigationBarHidden(true)
        .onAppear { viewModel.loadHomeData() }
    }

    private var header: some View {
        ZStack(alignment: .topLeading) {
            LinearGradient(
                colors: [LawyerSeekerTheme.navy, LawyerSeekerTheme.navyLight],
                startPoint: .topLeading, endPoint: .bottomTrailing
            )
            .frame(height: 168)
            .clipShape(RoundedCorner(radius: 28, corners: [.bottomLeft, .bottomRight]))

            VStack(alignment: .leading, spacing: 4) {
                Text("Good day 👋")
                    .font(LawyerSeekerTheme.bodyFont(14))
                    .foregroundColor(.white.opacity(0.7))
                Text("Find the right\nLegal Expert")
                    .font(LawyerSeekerTheme.displayFont(28))
                    .foregroundColor(.white)
                    .lineSpacing(2)
            }
            .padding(.horizontal, LawyerSeekerTheme.screenPadding)
            .padding(.top, 60)
        }
    }

    private var practiceAreasSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Practice Areas")
                .font(LawyerSeekerTheme.displayFont(18, weight: .semibold))
                .foregroundColor(LawyerSeekerTheme.textPrimary)
                .padding(.horizontal, LawyerSeekerTheme.screenPadding)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 18) {
                    ForEach(viewModel.practiceAreas) { area in
                        NavigationLink {
                            LawyerListView(viewModel: LawyerListViewModel(preselected: area))
                        } label: {
                            CategoryChipView(area: area, style: .icon)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, LawyerSeekerTheme.screenPadding)
            }
        }
    }

    private var featuredSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Featured Lawyers")
                .font(LawyerSeekerTheme.displayFont(18, weight: .semibold))
                .foregroundColor(LawyerSeekerTheme.textPrimary)
                .padding(.horizontal, LawyerSeekerTheme.screenPadding)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16) {
                    ForEach(viewModel.featuredLawyers) { lawyer in
                        NavigationLink {
                            LawyerDetailView(viewModel: LawyerDetailViewModel(lawyer: lawyer))
                        } label: {
                            FeaturedLawyerCardView(lawyer: lawyer)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, LawyerSeekerTheme.screenPadding)
            }
        }
    }

    private var topRatedSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                Text("Top Rated")
                    .font(LawyerSeekerTheme.displayFont(18, weight: .semibold))
                    .foregroundColor(LawyerSeekerTheme.textPrimary)
                Spacer()
                NavigationLink {
                    LawyerListView(viewModel: LawyerListViewModel())
                } label: {
                    Text("See all")
                        .font(LawyerSeekerTheme.bodyFont(13, weight: .semibold))
                        .foregroundColor(LawyerSeekerTheme.gold)
                }
            }
            .padding(.horizontal, LawyerSeekerTheme.screenPadding)

            VStack(spacing: 12) {
                ForEach(viewModel.topRatedLawyers.prefix(5)) { lawyer in
                    NavigationLink {
                        LawyerDetailView(viewModel: LawyerDetailViewModel(lawyer: lawyer))
                    } label: {
                        LawyerRowView(lawyer: lawyer)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, LawyerSeekerTheme.screenPadding)
        }
    }
}

#Preview {
    NavigationStack {
        HomeView(viewModel: HomeViewModel())
    }
}
