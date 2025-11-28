//
//  DataManager.swift
//  DF746
//

import Foundation
import Combine

class DataManager: ObservableObject {
    static let shared = DataManager()
    
    @Published var hasCompletedOnboarding: Bool
    @Published var bestScores: [GameType: Int]
    @Published var lastScores: [GameType: Int]
    @Published var sessionHistory: [SessionResult]
    @Published var unlockedRewards: Set<String>
    @Published var currentDayStreak: Int
    @Published var lastPlayDate: Date?
    @Published var totalRunsCompleted: Int
    
    private let defaults = UserDefaults.standard
    
    private init() {
        // Load persisted data
        self.hasCompletedOnboarding = defaults.bool(forKey: "hasCompletedOnboarding")
        
        // Best scores
        var loadedBestScores: [GameType: Int] = [:]
        for gameType in GameType.allCases {
            let score = defaults.integer(forKey: "bestScore_\(gameType.rawValue)")
            if score > 0 {
                loadedBestScores[gameType] = score
            }
        }
        self.bestScores = loadedBestScores
        
        // Last scores
        var loadedLastScores: [GameType: Int] = [:]
        for gameType in GameType.allCases {
            let score = defaults.integer(forKey: "lastScore_\(gameType.rawValue)")
            if score > 0 {
                loadedLastScores[gameType] = score
            }
        }
        self.lastScores = loadedLastScores
        
        // Session history
        if let data = defaults.data(forKey: "sessionHistory"),
           let decoded = try? JSONDecoder().decode([SessionResult].self, from: data) {
            self.sessionHistory = decoded
        } else {
            self.sessionHistory = []
        }
        
        // Unlocked rewards
        if let rewardIds = defaults.stringArray(forKey: "unlockedRewards") {
            self.unlockedRewards = Set(rewardIds)
        } else {
            self.unlockedRewards = []
        }
        
        // Streak
        self.currentDayStreak = defaults.integer(forKey: "currentDayStreak")
        self.lastPlayDate = defaults.object(forKey: "lastPlayDate") as? Date
        
        // Total runs
        self.totalRunsCompleted = defaults.integer(forKey: "totalRunsCompleted")
        
        // Update streak if needed
        if lastPlayDate != nil {
            updateStreak()
        }
    }
    
    func completeOnboarding() {
        hasCompletedOnboarding = true
        defaults.set(true, forKey: "hasCompletedOnboarding")
    }
    
    func saveScore(gameType: GameType, score: Int) {
        lastScores[gameType] = score
        defaults.set(score, forKey: "lastScore_\(gameType.rawValue)")
        
        if score > (bestScores[gameType] ?? 0) {
            bestScores[gameType] = score
            defaults.set(score, forKey: "bestScore_\(gameType.rawValue)")
        }
        
        // Create a single-game session result
        let gameScore = GameScore(gameType: gameType, score: score)
        let singleGameResult = SessionResult(gameScores: [gameScore])
        
        // Save as session to update all statistics
        sessionHistory.insert(singleGameResult, at: 0)
        
        // Keep only last 50 sessions
        if sessionHistory.count > 50 {
            sessionHistory = Array(sessionHistory.prefix(50))
        }
        
        if let encoded = try? JSONEncoder().encode(sessionHistory) {
            defaults.set(encoded, forKey: "sessionHistory")
        }
        
        // Update total runs (individual games count as runs too)
        totalRunsCompleted += 1
        defaults.set(totalRunsCompleted, forKey: "totalRunsCompleted")
        
        // Update streak and check for rewards
        updateStreak()
        checkAndUnlockRewards()
    }
    
    func saveSessionResult(_ result: SessionResult) {
        sessionHistory.insert(result, at: 0)
        
        // Keep only last 50 sessions
        if sessionHistory.count > 50 {
            sessionHistory = Array(sessionHistory.prefix(50))
        }
        
        if let encoded = try? JSONEncoder().encode(sessionHistory) {
            defaults.set(encoded, forKey: "sessionHistory")
        }
        
        totalRunsCompleted += 1
        defaults.set(totalRunsCompleted, forKey: "totalRunsCompleted")
        
        updateStreak()
        checkAndUnlockRewards()
    }
    
    private func updateStreak() {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())
        
        if let lastPlay = lastPlayDate {
            let lastPlayDay = calendar.startOfDay(for: lastPlay)
            let daysDifference = calendar.dateComponents([.day], from: lastPlayDay, to: today).day ?? 0
            
            if daysDifference == 0 {
                // Same day, no change to streak
            } else if daysDifference == 1 {
                // Next day, increment streak
                currentDayStreak += 1
                defaults.set(currentDayStreak, forKey: "currentDayStreak")
            } else {
                // Streak broken, reset to 1
                currentDayStreak = 1
                defaults.set(1, forKey: "currentDayStreak")
            }
        } else {
            // First play
            currentDayStreak = 1
            defaults.set(1, forKey: "currentDayStreak")
        }
        
        lastPlayDate = Date()
        defaults.set(Date(), forKey: "lastPlayDate")
    }
    
    private func checkAndUnlockRewards() {
        for reward in Reward.allRewards {
            if !unlockedRewards.contains(reward.id) {
                if shouldUnlockReward(reward) {
                    unlockedRewards.insert(reward.id)
                }
            }
        }
        
        defaults.set(Array(unlockedRewards), forKey: "unlockedRewards")
    }
    
    private func shouldUnlockReward(_ reward: Reward) -> Bool {
        switch reward.unlockType {
        case .totalScore:
            let totalScore = sessionHistory.reduce(0) { $0 + $1.totalScore }
            return totalScore >= reward.unlockCondition
        case .runCount:
            return totalRunsCompleted >= reward.unlockCondition
        case .dayStreak:
            return currentDayStreak >= reward.unlockCondition
        case .specificGameScore:
            return bestScores.values.contains { $0 >= reward.unlockCondition }
        }
    }
    
    func getNewlyUnlockedRewards(afterSessionScore: Int) -> [String] {
        var newRewards: [String] = []
        
        for reward in Reward.allRewards {
            if !unlockedRewards.contains(reward.id) {
                let wouldUnlock = shouldUnlockReward(reward)
                if wouldUnlock {
                    newRewards.append(reward.id)
                }
            }
        }
        
        return newRewards
    }
    
    func getTotalScore() -> Int {
        return sessionHistory.reduce(0) { $0 + $1.totalScore }
    }
    
    func getBestRunScore() -> Int {
        return sessionHistory.map { $0.totalScore }.max() ?? 0
    }
    
    func getAverageSessionLength() -> Int {
        guard !sessionHistory.isEmpty else { return 0 }
        let totalGames = sessionHistory.reduce(0) { $0 + $1.gameScores.count }
        return totalGames / sessionHistory.count
    }
    
    func resetAllProgress() {
        hasCompletedOnboarding = true // Keep onboarding completed
        bestScores = [:]
        lastScores = [:]
        sessionHistory = []
        unlockedRewards = []
        currentDayStreak = 0
        lastPlayDate = nil
        totalRunsCompleted = 0
        
        // Clear UserDefaults
        for gameType in GameType.allCases {
            defaults.removeObject(forKey: "bestScore_\(gameType.rawValue)")
            defaults.removeObject(forKey: "lastScore_\(gameType.rawValue)")
        }
        defaults.removeObject(forKey: "sessionHistory")
        defaults.removeObject(forKey: "unlockedRewards")
        defaults.removeObject(forKey: "currentDayStreak")
        defaults.removeObject(forKey: "lastPlayDate")
        defaults.removeObject(forKey: "totalRunsCompleted")
    }
}

