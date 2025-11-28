//
//  GameScore.swift
//  DF746
//

import Foundation

struct GameScore: Codable {
    let gameType: GameType
    let score: Int
    let date: Date
    
    init(gameType: GameType, score: Int, date: Date = Date()) {
        self.gameType = gameType
        self.score = score
        self.date = date
    }
}

