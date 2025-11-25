//
//  ResultsViewModel.swift
//  CricPulse
//
//  Created by Maharshi Trivedi
//
import Foundation

@MainActor
final class ResultsViewModel: ObservableObject {

    @Published var results: [Match] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    private let service = MatchService()

    init() {
        fetchResults()
    }

    func fetchResults() {
        isLoading = true
        errorMessage = nil

        let matches = service.loadResults()
        self.results = matches
        self.isLoading = false

        if matches.isEmpty {
            self.errorMessage = "No results found."
        }
    }
}

