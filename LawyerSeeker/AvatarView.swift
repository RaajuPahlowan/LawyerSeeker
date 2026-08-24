//
//  AvatarView.swift
//  Lawyer Seeker
//
//  Initials avatar in a gradient circle — used everywhere in place of
//  a real profile photo until actual photo URLs come from the API.
//

import SwiftUI

struct AvatarView: View {
    let name: String
    var size: CGFloat = 56
    var gradient: [Color] = [LawyerSeekerTheme.navy, LawyerSeekerTheme.navyLight]

    private var initials: String {
        let parts = name.split(separator: " ")
        let letters = parts.prefix(2).compactMap { $0.first }
        return String(letters).uppercased()
    }

    var body: some View {
        ZStack {
            Circle()
                .fill(LinearGradient(colors: gradient, startPoint: .topLeading, endPoint: .bottomTrailing))
            Text(initials)
                .font(.system(size: size * 0.38, weight: .bold, design: .serif))
                .foregroundColor(.white)
        }
        .frame(width: size, height: size)
    }
}
