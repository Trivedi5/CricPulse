//
//  ContentView.swift
//  CricPulse
//
//  Created by Maharshi Trivedi  
//

import SwiftUI

struct ContentView: View {

    @StateObject private var viewModel = HomeViewModel()
    @EnvironmentObject var favorites: FavoritesStore

    @State private var searchText: String = ""

    private var filteredMatches: [Match] {
        if searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            return viewModel.liveMatches
        } else {
            let query = searchText.lowercased()
            return viewModel.liveMatches.filter { match in
                match.teamA.lowercased().contains(query) ||
                match.teamB.lowercased().contains(query) ||
                match.seriesName.lowercased().contains(query)
            }
        }
    }

    var body: some View {
        NavigationView {
            Group {
                if viewModel.isLoading {
                    ProgressView("Loading Live Matches...")
                } else if let error = viewModel.errorMessage {
                    Text(error)
                        .foregroundColor(.red)
                } else {
                    List(filteredMatches) { match in
                        NavigationLink(destination: MatchDetailView(match: match)) {
                            MatchRowView(match: match)
                        }
                        .listRowSeparator(.hidden)
                        .listRowBackground(Color.clear)
                    }
                    .listStyle(.plain)
                }
            }
            .padding(.horizontal, 8)
            .navigationTitle("Live Matches")
            .searchable(text: $searchText,
                        placement: .navigationBarDrawer(displayMode: .automatic),
                        prompt: "Search by team or series")
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(FavoritesStore())
}

