//
//  FixturesViewModel.swift
//  CricPulse
//
//  Created by Maharshi Trivedi
//

import Foundation

@MainActor
final class FixturesViewModel: ObservableObject {

    @Published var fixtures: [Match] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    private let service = MatchService()

    init() {
        fetchFixtures()
    }

    func fetchFixtures() {
        isLoading = true
        errorMessage = nil

        let matches = service.loadFixtures()
        self.fixtures = matches
        self.isLoading = false

        if matches.isEmpty {
            self.errorMessage = "No fixtures found."
        }
    }
}
