//
//  SessionResult.swift
//  DF746
//

import Foundation

struct SessionResult: Codable {
    let gameScores: [GameScore]
    let totalScore: Int
    let date: Date
    let newRewardsUnlocked: [String]
    
    init(gameScores: [GameScore], newRewardsUnlocked: [String] = [], date: Date = Date()) {
        self.gameScores = gameScores
        self.totalScore = gameScores.reduce(0) { $0 + $1.score }
        self.date = date
        self.newRewardsUnlocked = newRewardsUnlocked
    }
}

