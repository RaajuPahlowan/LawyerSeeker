//
//  LawyerListViewModel.swift
//  Lawyer Seeker
//

import Foundation
import Combine

final class LawyerListViewModel: ObservableObject {
    @Published var searchText: String = ""
    @Published var selectedPracticeArea: PracticeArea?
    @Published var isLoading: Bool = false

    private let allLawyers: [Lawyer]

    init(preselected practiceArea: PracticeArea? = nil, lawyers: [Lawyer] = Lawyer.dummyList) {
        self.allLawyers = lawyers
        self.selectedPracticeArea = practiceArea
    }

    /// Computed, not stored — recalculates automatically whenever
    /// `searchText` or `selectedPracticeArea` changes, since SwiftUI
    /// re-evaluates the view body on any @Published change.
    var filteredLawyers: [Lawyer] {
        allLawyers.filter { lawyer in
            let matchesArea = selectedPracticeArea == nil
                || lawyer.practiceAreas.contains(selectedPracticeArea!.name)
            let matchesSearch = searchText.isEmpty
                || lawyer.name.localizedCaseInsensitiveContains(searchText)
                || lawyer.primarySpecialty.localizedCaseInsensitiveContains(searchText)
            return matchesArea && matchesSearch
        }
    }

    func selectPracticeArea(_ area: PracticeArea?) {
        selectedPracticeArea = (selectedPracticeArea == area) ? nil : area
    }

    func loadLawyers() {
        isLoading = true
        // TODO: replace with a real search/list API call once available.
        isLoading = false
    }
}
