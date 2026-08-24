//
//  DummyData.swift
//  Lawyer Seeker
//
//  Seed data so the app runs end-to-end with no backend. Delete/replace
//  these extensions once real endpoints exist — nothing else in the
//  app needs to change, since ViewModels only reference these static
//  lists in their placeholder-loading methods.
//

import Foundation

extension PracticeArea {
    static let dummyList: [PracticeArea] = [
        PracticeArea(id: "family", name: "Family Law", iconName: "figure.2.and.child.holdinghands"),
        PracticeArea(id: "criminal", name: "Criminal", iconName: "shield.lefthalf.filled"),
        PracticeArea(id: "corporate", name: "Corporate", iconName: "building.2.fill"),
        PracticeArea(id: "realestate", name: "Real Estate", iconName: "house.fill"),
        PracticeArea(id: "immigration", name: "Immigration", iconName: "airplane"),
        PracticeArea(id: "tax", name: "Tax", iconName: "banknote.fill"),
        PracticeArea(id: "labor", name: "Labor", iconName: "briefcase.fill"),
        PracticeArea(id: "ip", name: "IP Law", iconName: "lightbulb.fill")
    ]
}

extension Lawyer {
    static let dummyList: [Lawyer] = [
        Lawyer(
            id: "1",
            name: "Barrister Farhana Islam",
            photoName: nil,
            practiceAreas: ["Family Law", "Immigration"],
            primarySpecialty: "Family & Immigration Law",
            rating: 4.9,
            reviewCount: 128,
            yearsOfExperience: 12,
            location: "Gulshan, Dhaka",
            hourlyRate: "৳3,500/hr",
            bio: "Barrister Farhana specializes in family law and immigration cases, with over a decade of experience representing clients before the High Court Division. Known for a compassionate, client-first approach to sensitive matters.",
            isVerified: true,
            languages: ["English", "Bengali"],
            casesWon: 210
        ),
        Lawyer(
            id: "2",
            name: "Advocate Kamal Hossain",
            photoName: nil,
            practiceAreas: ["Corporate", "Tax"],
            primarySpecialty: "Corporate & Tax Law",
            rating: 4.8,
            reviewCount: 96,
            yearsOfExperience: 18,
            location: "Motijheel, Dhaka",
            hourlyRate: "৳5,000/hr",
            bio: "Advocate Kamal has advised leading conglomerates on mergers, acquisitions, and tax compliance for over 18 years, and regularly appears before the Appellate Division on corporate disputes.",
            isVerified: true,
            languages: ["English", "Bengali"],
            casesWon: 340
        ),
        Lawyer(
            id: "3",
            name: "Advocate Nusrat Jahan",
            photoName: nil,
            practiceAreas: ["Criminal"],
            primarySpecialty: "Criminal Defense",
            rating: 4.7,
            reviewCount: 74,
            yearsOfExperience: 9,
            location: "Dhanmondi, Dhaka",
            hourlyRate: "৳2,800/hr",
            bio: "Nusrat is a dedicated criminal defense attorney known for meticulous case preparation and strong courtroom advocacy in both trial and appellate courts.",
            isVerified: false,
            languages: ["Bengali", "Hindi"],
            casesWon: 88
        ),
        Lawyer(
            id: "4",
            name: "Barrister Imran Chowdhury",
            photoName: nil,
            practiceAreas: ["Real Estate", "Corporate"],
            primarySpecialty: "Real Estate & Property Law",
            rating: 4.6,
            reviewCount: 52,
            yearsOfExperience: 7,
            location: "Banani, Dhaka",
            hourlyRate: "৳3,000/hr",
            bio: "Barrister Imran helps individuals and developers navigate land disputes, property registration, and real estate transactions across Bangladesh.",
            isVerified: true,
            languages: ["English", "Bengali"],
            casesWon: 65
        ),
        Lawyer(
            id: "5",
            name: "Advocate Shirin Akter",
            photoName: nil,
            practiceAreas: ["Labor", "Family Law"],
            primarySpecialty: "Labor & Employment Law",
            rating: 4.5,
            reviewCount: 41,
            yearsOfExperience: 6,
            location: "Uttara, Dhaka",
            hourlyRate: "৳2,200/hr",
            bio: "Shirin represents both employers and employees in workplace disputes, wrongful termination claims, and labor court proceedings.",
            isVerified: false,
            languages: ["Bengali"],
            casesWon: 47
        ),
        Lawyer(
            id: "6",
            name: "Barrister Rafiul Karim",
            photoName: nil,
            practiceAreas: ["IP Law", "Corporate"],
            primarySpecialty: "Intellectual Property Law",
            rating: 4.9,
            reviewCount: 33,
            yearsOfExperience: 10,
            location: "Baridhara, Dhaka",
            hourlyRate: "৳4,200/hr",
            bio: "Rafiul advises startups and established brands on trademark registration, patent filing, and IP litigation across South Asia.",
            isVerified: true,
            languages: ["English", "Bengali"],
            casesWon: 58
        )
    ]
}

extension Review {
    static let dummyList: [Review] = [
        Review(id: "r1", clientName: "Tanvir Ahmed", rating: 5.0, comment: "Extremely professional and responsive. Helped me resolve a complex family matter with great care.", date: "Aug 2026"),
        Review(id: "r2", clientName: "Mahin Rahman", rating: 4.5, comment: "Very knowledgeable and explained everything clearly. Highly recommend for immigration cases.", date: "Jul 2026"),
        Review(id: "r3", clientName: "Sadia Islam", rating: 5.0, comment: "Went above and beyond to make sure I understood every step of the process.", date: "Jun 2026")
    ]
}
