//
//  LawyerDetailViewModel.swift
//  Lawyer Seeker
//

import Foundation
import Combine

final class LawyerDetailViewModel: ObservableObject {
    @Published var lawyer: Lawyer
    @Published var reviews: [Review] = []
    @Published var isSaved: Bool = false
    @Published var isLoading: Bool = false

    init(lawyer: Lawyer) {
        self.lawyer = lawyer
    }

    func loadDetail() {
        isLoading = true
        // TODO: fetch the full profile + reviews from the real API and
        // reassign `lawyer` / `reviews` from the response.
        reviews = Review.dummyList
        isLoading = false
    }

    func toggleSaved() {
        isSaved.toggle()
        // TODO: call the real save/unsave endpoint here.
    }
}
