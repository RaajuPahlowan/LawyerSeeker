//
//  RootTabView.swift
//  Lawyer Seeker
//
//  App root — 4-tab layout: Home, Search, Saved, Profile.
//

import SwiftUI

struct RootTabView: View {
    var body: some View {
        TabView {
            NavigationStack {
                HomeView(viewModel: HomeViewModel())
            }
            .tabItem { Label("Home", systemImage: "house.fill") }

            NavigationStack {
                LawyerListView(viewModel: LawyerListViewModel())
            }
            .tabItem { Label("Search", systemImage: "magnifyingglass") }

            NavigationStack {
                SavedLawyersView()
            }
            .tabItem { Label("Saved", systemImage: "bookmark.fill") }

            NavigationStack {
                ProfileView()
            }
            .tabItem { Label("Profile", systemImage: "person.fill") }
        }
        .tint(LawyerSeekerTheme.gold)
    }
}

#Preview {
    RootTabView()
}
