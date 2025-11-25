//
//  MatchService.swift
//  CricPulse
//
//  Created by Maharshi Trivedi
//

import Foundation

protocol MatchProviding {
    func loadLive() -> [Match]
    func loadFixtures() -> [Match]
    func loadResults() -> [Match]
}

final class MatchService: MatchProviding {

    private func loadJSON(named fileName: String) -> [Match] {
        guard let url = Bundle.main.url(forResource: fileName, withExtension: "json") else {
            print("Could not find file:", fileName)
            return []
        }

        do {
            let data = try Data(contentsOf: url)
            let decoder = JSONDecoder()
            let matches = try decoder.decode([Match].self, from: data)
            return matches
        } catch {
            print("Failed to decode \(fileName):", error)
            return []
        }
    }

    func loadLive() -> [Match] {
        loadJSON(named: "matches_live")
    }

    func loadFixtures() -> [Match] {
        loadJSON(named: "matche_fixtures")
    }

    func loadResults() -> [Match] {
        loadJSON(named: "matches_results")
    }
}
