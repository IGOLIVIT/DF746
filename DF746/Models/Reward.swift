//
//  Reward.swift
//  DF746
//

import Foundation

enum RewardType: String, Codable {
    case badge
    case emblem
    case shard
}

struct Reward: Codable, Identifiable {
    let id: String
    let name: String
    let type: RewardType
    let description: String
    let unlockCondition: Int
    let unlockType: UnlockType
    
    enum UnlockType: String, Codable {
        case totalScore
        case runCount
        case dayStreak
        case specificGameScore
    }
}

extension Reward {
    static let allRewards: [Reward] = [
        Reward(id: "badge_starter", name: "Arena Starter", type: .badge, description: "Complete your first run", unlockCondition: 1, unlockType: .runCount),
        Reward(id: "badge_focused", name: "Focus Seeker", type: .badge, description: "Reach 500 total score", unlockCondition: 500, unlockType: .totalScore),
        Reward(id: "badge_dedicated", name: "Arena Regular", type: .badge, description: "Complete 10 runs", unlockCondition: 10, unlockType: .runCount),
        Reward(id: "badge_master", name: "Focus Master", type: .badge, description: "Reach 2000 total score", unlockCondition: 2000, unlockType: .totalScore),
        Reward(id: "emblem_streak3", name: "3-Day Streak", type: .emblem, description: "Maintain a 3-day streak", unlockCondition: 3, unlockType: .dayStreak),
        Reward(id: "emblem_streak7", name: "Weekly Champion", type: .emblem, description: "Maintain a 7-day streak", unlockCondition: 7, unlockType: .dayStreak),
        Reward(id: "emblem_streak14", name: "Fortnight Focus", type: .emblem, description: "Maintain a 14-day streak", unlockCondition: 14, unlockType: .dayStreak),
        Reward(id: "shard_neon", name: "Neon Shard", type: .shard, description: "Score 300 in any run", unlockCondition: 300, unlockType: .totalScore),
        Reward(id: "shard_velocity", name: "Velocity Shard", type: .shard, description: "Complete 25 runs", unlockCondition: 25, unlockType: .runCount),
        Reward(id: "shard_precision", name: "Precision Shard", type: .shard, description: "Reach 5000 total score", unlockCondition: 5000, unlockType: .totalScore),
    ]
}

