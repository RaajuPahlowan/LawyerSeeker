//
//  SavedLawyersView.swift
//  Lawyer Seeker
//
//  Placeholder tab — wire up to a real "saved lawyers" store once the
//  save/unsave API exists (see LawyerDetailViewModel.toggleSaved).
//

import SwiftUI

struct SavedLawyersView: View {
    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: "bookmark")
                .font(.system(size: 40))
                .foregroundColor(LawyerSeekerTheme.textSecondary)
            Text("Saved lawyers you bookmark will show up here")
                .font(LawyerSeekerTheme.bodyFont(14))
                .foregroundColor(LawyerSeekerTheme.textSecondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(LawyerSeekerTheme.background.ignoresSafeArea())
        .navigationTitle("Saved")
    }
}

#Preview {
    NavigationStack { SavedLawyersView() }
}
