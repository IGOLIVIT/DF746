//
//  PatternGlowGameView.swift
//  DF746
//

import SwiftUI
import Combine

struct PatternGlowGameView: View {
    let difficulty: DifficultyLevel
    @StateObject private var viewModel: PatternGlowViewModel
    @Environment(\.dismiss) private var dismiss
    @State private var navigateToSummary = false
    @State private var showExitConfirmation = false
    
    init(difficulty: DifficultyLevel = .medium) {
        self.difficulty = difficulty
        _viewModel = StateObject(wrappedValue: PatternGlowViewModel(difficulty: difficulty))
    }
    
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
            
            VStack(spacing: 32) {
                // Header with controls
                VStack(spacing: 12) {
                    // Control buttons
                    if viewModel.gameStarted && !viewModel.gameEnded {
                        HStack(spacing: 12) {
                            Button(action: {
                                showExitConfirmation = true
                            }) {
                                HStack(spacing: 6) {
                                    Image(systemName: "arrow.left")
                                        .font(.system(size: 14, weight: .semibold))
                                    Text("Exit")
                                        .font(.system(size: 14, weight: .semibold))
                                }
                                .foregroundColor(Color("TextPrimary"))
                                .padding(.horizontal, 16)
                                .padding(.vertical, 8)
                                .background(
                                    RoundedRectangle(cornerRadius: 10)
                                        .fill(Color("CardBackground"))
                                )
                            }
                            
                            Spacer()
                            
                            Button(action: {
                                viewModel.togglePause()
                            }) {
                                HStack(spacing: 6) {
                                    Image(systemName: viewModel.isPaused ? "play.fill" : "pause.fill")
                                        .font(.system(size: 14, weight: .semibold))
                                    Text(viewModel.isPaused ? "Resume" : "Pause")
                                        .font(.system(size: 14, weight: .semibold))
                                }
                                .foregroundColor(Color("TextPrimary"))
                                .padding(.horizontal, 16)
                                .padding(.vertical, 8)
                                .background(
                                    RoundedRectangle(cornerRadius: 10)
                                        .fill(Color("PrimaryAccent"))
                                )
                            }
                            
                            Button(action: {
                                viewModel.stopGame()
                            }) {
                                HStack(spacing: 6) {
                                    Image(systemName: "stop.fill")
                                        .font(.system(size: 14, weight: .semibold))
                                    Text("Stop")
                                        .font(.system(size: 14, weight: .semibold))
                                }
                                .foregroundColor(Color("TextPrimary"))
                                .padding(.horizontal, 16)
                                .padding(.vertical, 8)
                                .background(
                                    RoundedRectangle(cornerRadius: 10)
                                        .fill(Color("SecondaryAccent"))
                                )
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.top, 12)
                    }
                    
                    // Score display
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Score")
                                .font(.system(size: 14))
                                .foregroundColor(Color("TextSecondary"))
                            Text("\(viewModel.score)")
                                .font(.system(size: 24, weight: .bold))
                                .foregroundColor(Color("TextPrimary"))
                        }
                        
                        Spacer()
                        
                        VStack(alignment: .center, spacing: 4) {
                            Text("Round")
                                .font(.system(size: 14))
                                .foregroundColor(Color("TextSecondary"))
                            Text("\(viewModel.currentRound)")
                                .font(.system(size: 24, weight: .bold))
                                .foregroundColor(Color("PrimaryAccent"))
                        }
                        
                        Spacer()
                        
                        VStack(alignment: .trailing, spacing: 4) {
                            Text("Pattern")
                                .font(.system(size: 14))
                                .foregroundColor(Color("TextSecondary"))
                            Text("\(viewModel.sequenceLength)")
                                .font(.system(size: 24, weight: .bold))
                                .foregroundColor(Color("SuccessAccent"))
                        }
                    }
                    .padding(.horizontal, 20)
                }
                .padding(.top, 8)
                
                Spacer()
                
                if !viewModel.gameStarted {
                    // Start screen
                    VStack(spacing: 24) {
                        Text("Watch the pattern,\nthen repeat it")
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundColor(Color("TextPrimary"))
                            .multilineTextAlignment(.center)
                        
                        Button(action: {
                            viewModel.startGame()
                        }) {
                            Text("Start")
                                .font(.system(size: 18, weight: .bold))
                                .foregroundColor(Color("TextPrimary"))
                                .frame(width: 160)
                                .padding(.vertical, 16)
                                .background(
                                    RoundedRectangle(cornerRadius: 16)
                                        .fill(Color("PrimaryAccent"))
                                )
                        }
                    }
                } else if viewModel.gameEnded {
                    // Game ended
                    VStack(spacing: 24) {
                        Text("Round Complete!")
                            .font(.system(size: 28, weight: .bold))
                            .foregroundColor(Color("TextPrimary"))
                        
                        VStack(spacing: 12) {
                            Text("Final Score")
                                .font(.system(size: 16))
                                .foregroundColor(Color("TextSecondary"))
                            Text("\(viewModel.score)")
                                .font(.system(size: 48, weight: .bold))
                                .foregroundColor(Color("SuccessAccent"))
                        }
                        
                        NavigationLink(destination: GameSummaryView(gameType: .patternGlow, score: viewModel.score), isActive: $navigateToSummary) {
                            EmptyView()
                        }
                        .hidden()
                        
                        Button(action: {
                            navigateToSummary = true
                        }) {
                            Text("Continue")
                                .font(.system(size: 18, weight: .bold))
                                .foregroundColor(Color("TextPrimary"))
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 16)
                                .background(
                                    RoundedRectangle(cornerRadius: 16)
                                        .fill(Color("PrimaryAccent"))
                                )
                        }
                        .padding(.horizontal, 40)
                    }
                } else {
                    // Active game
                    VStack(spacing: 32) {
                        // Status text
                        Text(viewModel.statusMessage)
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(Color("TextPrimary"))
                            .frame(height: 30)
                        
                        // Grid
                        VStack(spacing: 16) {
                            ForEach(0..<3) { row in
                                HStack(spacing: 16) {
                                    ForEach(0..<3) { col in
                                        let index = row * 3 + col
                                        PatternTile(
                                            isHighlighted: viewModel.highlightedTile == index,
                                            isError: viewModel.errorTile == index
                                        )
                                        .onTapGesture {
                                            viewModel.handleTileTap(index)
                                        }
                                    }
                                }
                            }
                        }
                        .padding(.horizontal, 20)
                    }
                }
                
                Spacer()
            }
            
            // Pause overlay
            if viewModel.isPaused && viewModel.gameStarted && !viewModel.gameEnded {
                ZStack {
                    Color.black.opacity(0.7)
                        .ignoresSafeArea()
                    
                    VStack(spacing: 24) {
                        Text("PAUSED")
                            .font(.system(size: 36, weight: .bold))
                            .foregroundColor(Color("TextPrimary"))
                        
                        Text("Tap Resume to continue")
                            .font(.system(size: 16))
                            .foregroundColor(Color("TextSecondary"))
                    }
                }
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(viewModel.gameStarted && !viewModel.gameEnded)
        .alert("Exit Game?", isPresented: $showExitConfirmation) {
            Button("Cancel", role: .cancel) { }
            Button("Exit", role: .destructive) {
                viewModel.stopGame()
                dismiss()
            }
        } message: {
            Text("Your current progress will be lost if you exit now.")
        }
    }
}

struct PatternTile: View {
    let isHighlighted: Bool
    let isError: Bool
    
    var body: some View {
        RoundedRectangle(cornerRadius: 16)
            .fill(Color("CardBackground"))
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(
                        isError ? Color("SecondaryAccent") :
                        isHighlighted ? Color("SuccessAccent") :
                        Color("TextSecondary").opacity(0.3),
                        lineWidth: isHighlighted || isError ? 4 : 2
                    )
            )
            .shadow(
                color: isHighlighted ? Color("SuccessAccent").opacity(0.6) : Color.clear,
                radius: isHighlighted ? 15 : 0
            )
            .frame(maxWidth: .infinity)
            .aspectRatio(1.0, contentMode: .fit)
            .scaleEffect(isHighlighted ? 1.05 : (isError ? 0.95 : 1.0))
            .animation(.spring(response: 0.3, dampingFraction: 0.6), value: isHighlighted)
            .animation(.spring(response: 0.2, dampingFraction: 0.4), value: isError)
    }
}

class PatternGlowViewModel: ObservableObject {
    @Published var score = 0
    @Published var currentRound = 1
    @Published var sequenceLength = 3
    @Published var gameStarted = false
    @Published var gameEnded = false
    @Published var highlightedTile: Int? = nil
    @Published var errorTile: Int? = nil
    @Published var statusMessage = "Watch carefully..."
    @Published var isPaused = false
    
    private var sequence: [Int] = []
    private var playerInput: [Int] = []
    private var isShowingSequence = false
    private var sequenceIndex = 0
    private let difficulty: DifficultyLevel
    private var showDelay: Double = 0.5
    private var highlightDuration: Double = 0.6
    
    init(difficulty: DifficultyLevel) {
        self.difficulty = difficulty
        
        // Adjust parameters based on difficulty
        switch difficulty {
        case .easy:
            self.sequenceLength = 2
            self.showDelay = 0.7
            self.highlightDuration = 0.8
        case .medium:
            self.sequenceLength = 3
            self.showDelay = 0.5
            self.highlightDuration = 0.6
        case .hard:
            self.sequenceLength = 4
            self.showDelay = 0.3
            self.highlightDuration = 0.4
        }
    }
    
    func startGame() {
        gameStarted = true
        score = 0
        currentRound = 1
        
        // Set initial sequence length based on difficulty
        switch difficulty {
        case .easy:
            sequenceLength = 2
        case .medium:
            sequenceLength = 3
        case .hard:
            sequenceLength = 4
        }
        
        startNewRound()
    }
    
    func togglePause() {
        isPaused.toggle()
    }
    
    func stopGame() {
        gameEnded = true
        DataManager.shared.saveScore(gameType: .patternGlow, score: score)
    }
    
    func startNewRound() {
        playerInput = []
        sequence = (0..<sequenceLength).map { _ in Int.random(in: 0..<9) }
        statusMessage = "Watch carefully..."
        showSequence()
    }
    
    func showSequence() {
        isShowingSequence = true
        sequenceIndex = 0
        showNextTileInSequence()
    }
    
    func showNextTileInSequence() {
        guard sequenceIndex < sequence.count else {
            isShowingSequence = false
            statusMessage = "Your turn!"
            return
        }
        
        guard !isPaused else {
            // If paused, retry after a delay
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                self.showNextTileInSequence()
            }
            return
        }
        
        let tileIndex = sequence[sequenceIndex]
        
        DispatchQueue.main.asyncAfter(deadline: .now() + showDelay) {
            guard !self.isPaused else {
                self.showNextTileInSequence()
                return
            }
            
            withAnimation {
                self.highlightedTile = tileIndex
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + self.highlightDuration) {
                guard !self.isPaused else {
                    withAnimation {
                        self.highlightedTile = nil
                    }
                    self.showNextTileInSequence()
                    return
                }
                
                withAnimation {
                    self.highlightedTile = nil
                }
                
                self.sequenceIndex += 1
                self.showNextTileInSequence()
            }
        }
    }
    
    func handleTileTap(_ index: Int) {
        guard !isShowingSequence && !gameEnded && !isPaused else { return }
        
        playerInput.append(index)
        
        // Check if this tap is correct
        let currentPosition = playerInput.count - 1
        if sequence[currentPosition] != index {
            // Wrong tile
            withAnimation {
                errorTile = index
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                withAnimation {
                    self.errorTile = nil
                }
                self.endGame()
            }
            return
        }
        
        // Flash the tile
        withAnimation {
            highlightedTile = index
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            withAnimation {
                self.highlightedTile = nil
            }
        }
        
        // Check if player completed the sequence
        if playerInput.count == sequence.count {
            // Completed successfully
            let basePoints = sequenceLength * 10
            let points = Int(Double(basePoints) * difficulty.scoreMultiplier)
            score += points
            currentRound += 1
            
            let maxRounds = difficulty == .hard ? 10 : 8
            if currentRound <= maxRounds {
                let maxLength = difficulty == .easy ? 6 : (difficulty == .medium ? 7 : 8)
                sequenceLength = min(sequenceLength + 1, maxLength)
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                    self.startNewRound()
                }
            } else {
                // Max rounds reached
                endGame()
            }
        }
    }
    
    func endGame() {
        gameEnded = true
        DataManager.shared.saveScore(gameType: .patternGlow, score: score)
    }
}

