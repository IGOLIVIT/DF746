//
//  FocusRunView.swift
//  DF746
//

import SwiftUI
import Combine

struct FocusRunView: View {
    @StateObject private var viewModel = FocusRunViewModel()
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ZStack {
            // Background
            LinearGradient(
                colors: [
                    Color("SoftBackground"),
                    Color("PrimaryBackground"),
                    Color("SoftBackground")
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            if viewModel.currentGameIndex < viewModel.gameSequence.count {
                // Show current game
                VStack {
                    // Progress indicator
                    HStack(spacing: 12) {
                        ForEach(0..<viewModel.gameSequence.count, id: \.self) { index in
                            RoundedRectangle(cornerRadius: 4)
                                .fill(
                                    index < viewModel.currentGameIndex ? Color("SuccessAccent") :
                                    index == viewModel.currentGameIndex ? Color("PrimaryAccent") :
                                    Color("TextSecondary").opacity(0.3)
                                )
                                .frame(height: 6)
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 20)
                    
                    Text("Game \(viewModel.currentGameIndex + 1) of \(viewModel.gameSequence.count)")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(Color("TextSecondary"))
                        .padding(.top, 8)
                    
                    // Current game view
                    gameViewForType(viewModel.gameSequence[viewModel.currentGameIndex])
                }
            } else {
                // All games completed - show summary
                RunResultsView(sessionResult: viewModel.sessionResult!)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(viewModel.currentGameIndex > 0 || viewModel.sessionResult != nil)
    }
    
    @ViewBuilder
    private func gameViewForType(_ gameType: GameType) -> some View {
        switch gameType {
        case .pulseTiming:
            FocusRunGameWrapper(gameType: .pulseTiming) { score in
                viewModel.recordScore(score: score)
            } content: {
                PulseTimingGameView(difficulty: .medium)
            }
        case .patternGlow:
            FocusRunGameWrapper(gameType: .patternGlow) { score in
                viewModel.recordScore(score: score)
            } content: {
                PatternGlowGameView(difficulty: .medium)
            }
        case .swipeZone:
            FocusRunGameWrapper(gameType: .swipeZone) { score in
                viewModel.recordScore(score: score)
            } content: {
                SwipeZoneGameView(difficulty: .medium)
            }
        }
    }
}

struct FocusRunGameWrapper<Content: View>: View {
    let gameType: GameType
    let onComplete: (Int) -> Void
    @ViewBuilder let content: () -> Content
    @ObservedObject private var dataManager = DataManager.shared
    @State private var hasRecorded = false
    
    var body: some View {
        content()
            .onChange(of: dataManager.lastScores[gameType]) { newScore in
                if !hasRecorded, let score = newScore {
                    hasRecorded = true
                    // Delay to allow game summary to be seen
                    DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                        onComplete(score)
                    }
                }
            }
    }
}

class FocusRunViewModel: ObservableObject {
    @Published var gameSequence: [GameType] = []
    @Published var currentGameIndex = 0
    @Published var gameScores: [GameScore] = []
    @Published var sessionResult: SessionResult? = nil
    
    init() {
        setupGameSequence()
    }
    
    func setupGameSequence() {
        gameSequence = GameType.allCases.shuffled()
    }
    
    func recordScore(score: Int) {
        let gameType = gameSequence[currentGameIndex]
        let gameScore = GameScore(gameType: gameType, score: score)
        gameScores.append(gameScore)
        
        if currentGameIndex < gameSequence.count - 1 {
            // Move to next game
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                self.currentGameIndex += 1
            }
        } else {
            // All games completed
            completeRun()
        }
    }
    
    func completeRun() {
        let newRewards = DataManager.shared.getNewlyUnlockedRewards(afterSessionScore: gameScores.reduce(0) { $0 + $1.score })
        let result = SessionResult(gameScores: gameScores, newRewardsUnlocked: newRewards)
        DataManager.shared.saveSessionResult(result)
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            self.sessionResult = result
        }
    }
}

