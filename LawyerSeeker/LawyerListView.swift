//
//  LawyerListView.swift
//  Lawyer Seeker
//
//  Doubles as both the "Search" tab root and the destination for a
//  practice-area tap from Home (via the `preselected` ViewModel init).
//

import SwiftUI

struct LawyerListView: View {
    @ObservedObject var viewModel: LawyerListViewModel

    var body: some View {
        VStack(spacing: 0) {
            SearchBarView(text: $viewModel.searchText, placeholder: "Search lawyers, specialties...")
                .padding(.horizontal, LawyerSeekerTheme.screenPadding)
                .padding(.top, 12)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    CategoryChipView(
                        area: PracticeArea(id: "all", name: "All", iconName: "square.grid.2x2"),
                        isSelected: viewModel.selectedPracticeArea == nil,
                        style: .filter
                    )
                    .onTapGesture { viewModel.selectPracticeArea(nil) }

                    ForEach(PracticeArea.dummyList) { area in
                        CategoryChipView(
                            area: area,
                            isSelected: viewModel.selectedPracticeArea == area,
                            style: .filter
                        )
                        .onTapGesture { viewModel.selectPracticeArea(area) }
                    }
                }
                .padding(.horizontal, LawyerSeekerTheme.screenPadding)
                .padding(.vertical, 14)
            }

            if viewModel.filteredLawyers.isEmpty {
                Spacer()
                VStack(spacing: 8) {
                    Image(systemName: "person.crop.circle.badge.questionmark")
                        .font(.system(size: 36))
                        .foregroundColor(LawyerSeekerTheme.textSecondary)
                    Text("No lawyers found")
                        .font(LawyerSeekerTheme.bodyFont(15))
                        .foregroundColor(LawyerSeekerTheme.textSecondary)
                }
                Spacer()
            } else {
                ScrollView {
                    VStack(spacing: 12) {
                        ForEach(viewModel.filteredLawyers) { lawyer in
                            NavigationLink {
                                LawyerDetailView(viewModel: LawyerDetailViewModel(lawyer: lawyer))
                            } label: {
                                LawyerRowView(lawyer: lawyer)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.horizontal, LawyerSeekerTheme.screenPadding)
                    .padding(.bottom, 24)
                }
            }
        }
        .background(LawyerSeekerTheme.background.ignoresSafeArea())
        .navigationTitle("Find Lawyers")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear { viewModel.loadLawyers() }
    }
}

#Preview {
    NavigationStack {
        LawyerListView(viewModel: LawyerListViewModel())
    }
}
