//
//  Lawyer.swift
//  Lawyer Seeker
//
//  DUMMY MODELS — shaped to be easy to swap for real API-backed types
//  later without touching the Views/ViewModels that consume them.
//

import Foundation

struct PracticeArea: Identifiable, Hashable {
    let id: String
    let name: String
    let iconName: String   // SF Symbol name
}

struct Review: Identifiable {
    let id: String
    let clientName: String
    let rating: Double
    let comment: String
    let date: String
}

struct Lawyer: Identifiable, Hashable {
    let id: String
    let name: String
    let photoName: String?          // nil -> falls back to an initials avatar
    let practiceAreas: [String]     // matches PracticeArea.name values
    let primarySpecialty: String
    let rating: Double
    let reviewCount: Int
    let yearsOfExperience: Int
    let location: String
    let hourlyRate: String
    let bio: String
    let isVerified: Bool
    let languages: [String]
    let casesWon: Int

    static func == (lhs: Lawyer, rhs: Lawyer) -> Bool { lhs.id == rhs.id }
    func hash(into hasher: inout Hasher) { hasher.combine(id) }
}
