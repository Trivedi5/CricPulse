//
//  FixtureView.swift
//  CricPulse
//
//  Created by Maharshi Trivedi
//

import SwiftUI

struct FixtureView: View {

    @StateObject private var viewModel = FixturesViewModel()
    @State private var searchText: String = ""

    private var filteredMatches: [Match] {
        if searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            return viewModel.fixtures
        } else {
            let query = searchText.lowercased()
            return viewModel.fixtures.filter { match in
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
                    ProgressView("Loading Fixtures...")
                        .padding()

                } else if let error = viewModel.errorMessage {
                    Text(error)
                        .foregroundColor(.red)
                        .padding()

                } else if filteredMatches.isEmpty {
                    Text("No fixtures found.")
                        .foregroundColor(.secondary)
                        .padding()
                } else {
                    List(filteredMatches) { match in
                        NavigationLink(
                            destination: MatchDetailView(match: match)
                        ) {
                            MatchRowView(match: match)
                        }
                    }
                    .listStyle(.plain)
                    .background(Color(.systemGroupedBackground))
                }
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Fixtures")
        }
        .searchable(
            text: $searchText,
            placement: .navigationBarDrawer(displayMode: .always),
            prompt: "Search by team or series"
        )
    }
}

#Preview {
    FixtureView()
        .environmentObject(FavoritesStore())
}


