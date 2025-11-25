//
//  Match.swift
//  CricPulse
//
//  Created by Maharshi Trivedi 
//

import Foundation

enum MatchStatus: String, Codable {
    case live
    case upcoming
    case result
}

struct Match: Identifiable, Codable {
    
    let id: String
    let seriesName: String
    let teamA: String
    let teamB: String
    let status: MatchStatus
    let startTime: String      
    let venue: String
    let scoreA: String
    let scoreB: String
    let overs: String
    let resultText: String
}
