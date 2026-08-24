//
//  SearchBarView.swift
//  Lawyer Seeker
//

import SwiftUI

struct SearchBarView: View {
    @Binding var text: String
    var placeholder: String = "Search"

    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: "magnifyingglass")
                .foregroundColor(LawyerSeekerTheme.textSecondary)
            TextField(placeholder, text: $text)
                .font(LawyerSeekerTheme.bodyFont(15))
            if !text.isEmpty {
                Button(action: { text = "" }) {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(LawyerSeekerTheme.textSecondary)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(LawyerSeekerTheme.cardBackground)
                .shadow(color: LawyerSeekerTheme.cardShadow, radius: 10, x: 0, y: 4)
        )
    }
}
