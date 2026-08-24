//
//  HomeViewModel.swift
//  Lawyer Seeker
//

import Foundation
import Combine

final class HomeViewModel: ObservableObject {
    @Published var practiceAreas: [PracticeArea] = []
    @Published var featuredLawyers: [Lawyer] = []
    @Published var topRatedLawyers: [Lawyer] = []
    @Published var isLoading: Bool = false

    init() {
        loadDummyData()
    }

    func loadHomeData() {
        isLoading = true
        // TODO: replace with real API calls, e.g.
        // LawyerEndPointsCaller.getHomeFeed { [weak self] result in ... }
        loadDummyData()
        isLoading = false
    }

    private func loadDummyData() {
        practiceAreas = PracticeArea.dummyList
        let lawyers = Lawyer.dummyList
        featuredLawyers = Array(lawyers.prefix(4))
        topRatedLawyers = lawyers.sorted { $0.rating > $1.rating }
    }
}
