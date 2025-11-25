//
//  MatchDetailView.swift
//  CricPulse
//
//  Created by Maharshi Trivedi
//

import SwiftUI

struct MatchDetailView: View {
    let match: Match
    @EnvironmentObject var favorites: FavoritesStore

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {

            
                HStack(alignment: .center) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(match.seriesName)
                            .font(.caption)
                            .foregroundStyle(.secondary)

                        Text("\(flag(for: match.teamA))  \(match.teamA) vs \(flag(for: match.teamB))  \(match.teamB)")
                            .font(.headline)
                    }

                    Spacer()

                    Text(statusText)
                        .font(.caption2)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(statusColor.opacity(0.15))
                        .foregroundStyle(statusColor)
                        .clipShape(Capsule())
                }

          
                ZStack {
                    RoundedRectangle(cornerRadius: 18)
                        .fill(Color(.systemBackground))
                        .shadow(color: Color.black.opacity(0.1), radius: 4, x: 0, y: 2)

                    VStack(spacing: 12) {
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(match.teamA)
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                                Text(match.scoreA.isEmpty ? "-" : match.scoreA)
                                    .font(.title2)
                                    .bold()
                            }

                            Spacer()

                            VStack(alignment: .trailing, spacing: 4) {
                                Text(match.teamB)
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                                Text(match.scoreB.isEmpty ? "-" : match.scoreB)
                                    .font(.title3)
                            }
                        }

                        Divider()

                        HStack {
                            Image(systemName: "clock")
                            Text(match.resultText.isEmpty ? match.startTime : match.resultText)
                            Spacer()
                        }
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    }
                    .padding(16)
                }

              
                VStack(alignment: .leading, spacing: 8) {
                    Text("Venue")
                        .font(.headline)

                    HStack {
                        Image(systemName: "mappin.and.ellipse")
                        Text(match.venue)
                        Spacer()
                    }
                    .font(.subheadline)
                }

            
                VStack(alignment: .leading, spacing: 8) {
                    Text("Match Summary")
                        .font(.headline)

                    Text(summaryText)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

      
                VStack(alignment: .leading, spacing: 8) {
                    Text("Scorecard")
                        .font(.headline)

                    if battingTeamA.isEmpty && battingTeamB.isEmpty {
                        Text("Detailed scorecard not available for this match.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    } else {
                      
                        if !battingTeamA.isEmpty {
                            Text("\(match.teamA) Batting")
                                .font(.subheadline)
                                .bold()
                                .padding(.top, 4)

                            VStack(spacing: 4) {
                                scorecardHeaderRow()
                                ForEach(battingTeamA) { player in
                                    battingRow(player)
                                }
                            }
                            .padding(8)
                            .background(Color(.secondarySystemBackground))
                            .cornerRadius(10)
                        }

                       
                        if !battingTeamB.isEmpty {
                            Text("\(match.teamB) Batting")
                                .font(.subheadline)
                                .bold()
                                .padding(.top, 8)

                            VStack(spacing: 4) {
                                scorecardHeaderRow()
                                ForEach(battingTeamB) { player in
                                    battingRow(player)
                                }
                            }
                            .padding(8)
                            .background(Color(.secondarySystemBackground))
                            .cornerRadius(10)
                        }

               
                        if !bowlingFigures.isEmpty {
                            Text("Top Bowlers")
                                .font(.subheadline)
                                .bold()
                                .padding(.top, 8)

                            VStack(spacing: 4) {
                                bowlingHeaderRow()
                                ForEach(bowlingFigures) { fig in
                                    bowlingRow(fig)
                                }
                            }
                            .padding(8)
                            .background(Color(.secondarySystemBackground))
                            .cornerRadius(10)
                        }
                    }
                }

                Spacer()
            }
            .padding()
        }
        .navigationTitle("Match Details")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: {
                    favorites.toggleFavorite(match: match)
                }) {
                    Image(systemName: favorites.isFavorite(match: match) ? "star.fill" : "star")
                        .foregroundColor(.yellow)
                }
            }
        }
    }

    

    private var statusText: String {
        switch match.status {
        case .live: return "LIVE"
        case .upcoming: return "UPCOMING"
        case .result: return "RESULT"
        }
    }

    private var statusColor: Color {
        switch match.status {
        case .live: return .red
        case .upcoming: return .orange
        case .result: return .green
        }
    }

    private func flag(for team: String) -> String {
        let lower = team.lowercased()
        if lower.contains("india")      { return "🇮🇳" }
        if lower.contains("australia")  { return "🇦🇺" }
        if lower.contains("england")    { return "🏴󠁧󠁢󠁥󠁮󠁧󠁿" }
        if lower.contains("pakistan")   { return "🇵🇰" }
        if lower.contains("south africa"){ return "🇿🇦" }
        if lower.contains("new zealand"){ return "🇳🇿" }
        if lower.contains("sri lanka")  { return "🇱🇰" }
        if lower.contains("bangladesh") { return "🇧🇩" }
        if lower.contains("zimbabwe")   { return "🇿🇼" }
        return "🏏"
    }

    private var summaryText: String {
        if !match.resultText.isEmpty {
            return match.resultText
        } else if match.status == .live {
            return "Match is currently in progress. \(match.teamA) are \(match.scoreA.isEmpty ? "-" : match.scoreA) in \(match.overs.isEmpty ? "-" : match.overs) overs."
        } else {
            return "Match scheduled at \(match.startTime) in \(match.venue)."
        }
    }

 

    struct PlayerInnings: Identifiable {
        let id = UUID()
        let name: String
        let runs: Int
        let balls: Int
    }

    struct BowlingFigure: Identifiable {
        let id = UUID()
        let name: String
        let overs: Double
        let wickets: Int
        let runs: Int
    }

  

    private var battingTeamA: [PlayerInnings] {
        switch match.id {
        case "live1":
            return [
                PlayerInnings(name: "Rohit Sharma", runs: 52, balls: 34),
                PlayerInnings(name: "Shubman Gill", runs: 41, balls: 29),
                PlayerInnings(name: "Virat Kohli", runs: 100, balls: 44),
                PlayerInnings(name: "Suryakumar Yadav", runs: 22, balls: 15)
            ]
        case "res1":
            return [
                PlayerInnings(name: "KL Rahul", runs: 89, balls: 92),
                PlayerInnings(name: "Shreyas Iyer", runs: 71, balls: 80),
                PlayerInnings(name: "Hardik Pandya", runs: 32, balls: 24)
            ]
        default:
            return []
        }
    }

    private var battingTeamB: [PlayerInnings] {
        switch match.id {
        case "live1":
            return [
                PlayerInnings(name: "David Warner", runs: 47, balls: 30),
                PlayerInnings(name: "Travis Head", runs: 38, balls: 27),
                PlayerInnings(name: "Steve Smith", runs: 29, balls: 25)
            ]
        case "res1":
            return [
                PlayerInnings(name: "Marnus Labuschagne", runs: 55, balls: 70),
                PlayerInnings(name: "Glenn Maxwell", runs: 44, balls: 33)
            ]
        default:
            return []
        }
    }

    private var bowlingFigures: [BowlingFigure] {
        switch match.id {
        case "live1":
            return [
                BowlingFigure(name: "Jasprit Bumrah", overs: 3.0, wickets: 1, runs: 17),
                BowlingFigure(name: "Mohammed Shami", overs: 3.0, wickets: 2, runs: 22),
                BowlingFigure(name: "Kuldeep Yadav", overs: 4.0, wickets: 1, runs: 29)
            ]
        case "res1":
            return [
                BowlingFigure(name: "Mohammed Siraj", overs: 8.0, wickets: 3, runs: 38),
                BowlingFigure(name: "Ravindra Jadeja", overs: 10.0, wickets: 2, runs: 41)
            ]
        default:
            return []
        }
    }

  

    @ViewBuilder
    private func scorecardHeaderRow() -> some View {
        HStack {
            Text("Batsman")
                .font(.caption)
                .frame(maxWidth: .infinity, alignment: .leading)
            Text("R")
                .font(.caption)
                .frame(width: 30, alignment: .trailing)
            Text("B")
                .font(.caption)
                .frame(width: 30, alignment: .trailing)
        }
        .foregroundStyle(.secondary)
    }

    @ViewBuilder
    private func battingRow(_ player: PlayerInnings) -> some View {
        HStack {
            Text(player.name)
                .font(.subheadline)
                .frame(maxWidth: .infinity, alignment: .leading)
            Text("\(player.runs)")
                .font(.subheadline)
                .frame(width: 30, alignment: .trailing)
            Text("\(player.balls)")
                .font(.subheadline)
                .frame(width: 30, alignment: .trailing)
        }
    }

    @ViewBuilder
    private func bowlingHeaderRow() -> some View {
        HStack {
            Text("Bowler")
                .font(.caption)
                .frame(maxWidth: .infinity, alignment: .leading)
            Text("O")
                .font(.caption)
                .frame(width: 30, alignment: .trailing)
            Text("R")
                .font(.caption)
                .frame(width: 30, alignment: .trailing)
            Text("W")
                .font(.caption)
                .frame(width: 30, alignment: .trailing)
        }
        .foregroundStyle(.secondary)
    }

    @ViewBuilder
    private func bowlingRow(_ fig: BowlingFigure) -> some View {
        HStack {
            Text(fig.name)
                .font(.subheadline)
                .frame(maxWidth: .infinity, alignment: .leading)
            Text(String(format: "%.1f", fig.overs))
                .font(.subheadline)
                .frame(width: 30, alignment: .trailing)
            Text("\(fig.runs)")
                .font(.subheadline)
                .frame(width: 30, alignment: .trailing)
            Text("\(fig.wickets)")
                .font(.subheadline)
                .frame(width: 30, alignment: .trailing)
        }
    }
}

#Preview {
    NavigationView {
        MatchDetailView(
            match: Match(
                id: "live1",
                seriesName: "IND vs AUS T20 Series",
                teamA: "India",
                teamB: "Australia",
                status: .live,
                startTime: "Today 19:30",
                venue: "Mumbai",
                scoreA: "142/3",
                scoreB: "138/9",
                overs: "18.2",
                resultText: ""
            )
        )
        .environmentObject(FavoritesStore())
    }
}
