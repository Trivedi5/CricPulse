//
//  MatchRowView.swift
//  CricPulse
//
//  Created by Maharshi Trivedi 
//


import SwiftUI

struct MatchRowView: View {

    let match: Match
    @EnvironmentObject var favorites: FavoritesStore

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {

            
            HStack {
                Text(match.seriesName)
                    .font(.caption)
                    .foregroundStyle(.secondary)

                Spacer()

                if favorites.isFavorite(match: match) {
                    Image(systemName: "star.fill")
                        .foregroundColor(.yellow)
                        .padding(.trailing, 4)
                }

                Text(statusText)
                    .font(.caption2)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(statusColor.opacity(0.15))
                    .foregroundStyle(statusColor)
                    .clipShape(Capsule())
            }

    
            HStack(alignment: .firstTextBaseline, spacing: 12) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("\(flag(for: match.teamA)) \(match.teamA)")
                        .font(.headline)

                    Text("\(flag(for: match.teamB)) \(match.teamB)")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                Spacer()

                VStack(alignment: .trailing, spacing: 4) {
                    Text(match.scoreA.isEmpty ? "-" : match.scoreA)
                        .font(.headline)

                    Text(match.scoreB.isEmpty ? "-" : match.scoreB)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    Text("Overs: \(match.overs.isEmpty ? "-" : match.overs)")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }

        
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text(match.venue)
                        .font(.caption)
                        .foregroundStyle(.secondary)

                    if !match.resultText.isEmpty {
                        Text(match.resultText)
                            .font(.caption)
                            .foregroundStyle(.green)
                    }
                }

                Spacer()
            }
        }
        .padding(12)
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(Color(.systemBackground))
                .shadow(color: Color.black.opacity(0.06), radius: 4, x: 0, y: 2)
        )
        .padding(.vertical, 4)
    }

    

    private var statusText: String {
        switch match.status {
        case .live:     return "LIVE"
        case .upcoming: return "UPCOMING"
        case .result:   return "RESULT"
        }
    }

    private var statusColor: Color {
        switch match.status {
        case .live:     return .red
        case .upcoming: return .blue
        case .result:   return .green
        }
    }

    private func flag(for team: String) -> String {
        let lower = team.lowercased()

        if lower.contains("india")      { return "🇮🇳" }
        if lower.contains("australia")  { return "🇦🇺" }
        if lower.contains("england")    { return "🏴󠁧󠁢󠁥󠁮󠁧󠁿" }    
        if lower.contains("pakistan")   { return "🇵🇰" }
        if lower.contains("sri lanka")  { return "🇱🇰" }
        if lower.contains("bangladesh") { return "🇧🇩" }
        if lower.contains("new zealand"){ return "🇳🇿" }
        if lower.contains("south africa"){ return "🇿🇦" }
        if lower.contains("zimbabwe")   { return "🇿🇼" }

        return "🏏"
    }
}

#Preview {
    MatchRowView(
        match: Match(
            id: "sample",
            seriesName: "AUS vs ENG ODI Series",
            teamA: "Australia",
            teamB: "England",
            status: .result,
            startTime: "Yesterday 14:00",
            venue: "Melbourne",
            scoreA: "310/7",
            scoreB: "307/9",
            overs: "50",
            resultText: "Australia won by 3 runs"
        )
    )
    .environmentObject(FavoritesStore())
}

