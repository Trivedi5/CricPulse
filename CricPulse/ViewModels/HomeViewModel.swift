//
//  HomeViewModel.swift
//  CricPulse
//
//  Created by Maharshi Trivedi 
//

import Foundation

@MainActor
final class HomeViewModel: ObservableObject {

    @Published var liveMatches: [Match] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    private let service = MatchService()

    init() {
        loadLiveMatches()
    }

    func loadLiveMatches() {
        isLoading = true
        errorMessage = nil

        let matches = service.loadLive()
        self.liveMatches = matches
        self.isLoading = false

        if matches.isEmpty {
            self.errorMessage = "No live matches found."
        }
    }
}

