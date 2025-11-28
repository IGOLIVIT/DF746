//
//  DifficultyLevel.swift
//  DF746
//

import Foundation

enum DifficultyLevel: String, CaseIterable, Codable {
    case easy = "easy"
    case medium = "medium"
    case hard = "hard"
    
    var displayName: String {
        switch self {
        case .easy: return "Easy"
        case .medium: return "Medium"
        case .hard: return "Hard"
        }
    }
    
    var description: String {
        switch self {
        case .easy: return "Relaxed pace, perfect for learning"
        case .medium: return "Balanced challenge for focused play"
        case .hard: return "Maximum speed, test your limits"
        }
    }
    
    var scoreMultiplier: Double {
        switch self {
        case .easy: return 1.0
        case .medium: return 1.5
        case .hard: return 2.0
        }
    }
}

