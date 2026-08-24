//
//  ProfileView.swift
//  Lawyer Seeker
//
//  Placeholder tab — wire up to real auth/profile data once available.
//

import SwiftUI

struct ProfileView: View {
    var body: some View {
        VStack(spacing: 16) {
            AvatarView(name: "Guest User", size: 80)
            Text("Guest User")
                .font(LawyerSeekerTheme.displayFont(18, weight: .semibold))
                .foregroundColor(LawyerSeekerTheme.textPrimary)
            Text("Sign in to manage your bookings and profile")
                .font(LawyerSeekerTheme.bodyFont(13))
                .foregroundColor(LawyerSeekerTheme.textSecondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(LawyerSeekerTheme.background.ignoresSafeArea())
        .navigationTitle("Profile")
    }
}

#Preview {
    NavigationStack { ProfileView() }
}
