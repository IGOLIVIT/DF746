//
//  PulseTimingGameView.swift
//  DF746
//

import SwiftUI
import Combine

struct PulseTimingGameView: View {
    let difficulty: DifficultyLevel
    @StateObject private var viewModel: PulseTimingViewModel
    @Environment(\.dismiss) private var dismiss
    @State private var navigateToSummary = false
    @State private var showExitConfirmation = false
    
    init(difficulty: DifficultyLevel = .medium) {
        self.difficulty = difficulty
        _viewModel = StateObject(wrappedValue: PulseTimingViewModel(difficulty: difficulty))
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
                            Text("Combo")
                                .font(.system(size: 14))
                                .foregroundColor(Color("TextSecondary"))
                            Text("x\(viewModel.combo)")
                                .font(.system(size: 24, weight: .bold))
                                .foregroundColor(Color("PrimaryAccent"))
                        }
                        
                        Spacer()
                        
                        VStack(alignment: .trailing, spacing: 4) {
                            Text("Time")
                                .font(.system(size: 14))
                                .foregroundColor(Color("TextSecondary"))
                            Text("\(viewModel.timeRemaining)")
                                .font(.system(size: 24, weight: .bold))
                                .foregroundColor(viewModel.timeRemaining <= 10 ? Color("WarningAccent") : Color("TextPrimary"))
                        }
                    }
                    .padding(.horizontal, 20)
                }
                .padding(.top, 8)
                
                Spacer()
                
                if !viewModel.gameStarted {
                    // Start screen
                    VStack(spacing: 24) {
                        Text("Tap when the indicator\nenters a target zone")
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
                        
                        NavigationLink(destination: GameSummaryView(gameType: .pulseTiming, score: viewModel.score), isActive: $navigateToSummary) {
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
                    VStack(spacing: 40) {
                        // Score popup
                        if let popup = viewModel.scorePopup {
                            Text(popup)
                                .font(.system(size: 28, weight: .bold))
                                .foregroundColor(Color("SuccessAccent"))
                                .transition(.scale.combined(with: .opacity))
                        }
                        
                        // Pulse bar
                        GeometryReader { geometry in
                            ZStack(alignment: .leading) {
                                // Background bar
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(Color("CardBackground"))
                                    .frame(height: 80)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 12)
                                            .stroke(Color("TextSecondary").opacity(0.3), lineWidth: 2)
                                    )
                                
                                // Target zones
                                ForEach(viewModel.targetZones, id: \.self) { zone in
                                    RoundedRectangle(cornerRadius: 8)
                                        .fill(Color("PrimaryAccent").opacity(0.4))
                                        .frame(width: geometry.size.width * 0.15, height: 70)
                                        .offset(x: geometry.size.width * zone)
                                }
                                
                                // Moving indicator
                                Circle()
                                    .fill(
                                        RadialGradient(
                                            colors: [
                                                Color("SecondaryAccent"),
                                                Color("SecondaryAccent").opacity(0.6)
                                            ],
                                            center: .center,
                                            startRadius: 5,
                                            endRadius: 20
                                        )
                                    )
                                    .frame(width: 40, height: 40)
                                    .shadow(color: Color("SecondaryAccent").opacity(0.8), radius: 10)
                                    .offset(x: geometry.size.width * viewModel.indicatorPosition - 20)
                            }
                        }
                        .frame(height: 80)
                        .padding(.horizontal, 20)
                        
                        // Tap button
                        Button(action: {
                            viewModel.handleTap()
                        }) {
                            Text("TAP")
                                .font(.system(size: 32, weight: .bold))
                                .foregroundColor(Color("TextPrimary"))
                                .frame(width: 200, height: 200)
                                .background(
                                    Circle()
                                        .fill(Color("CardBackground"))
                                        .overlay(
                                            Circle()
                                                .stroke(Color("PrimaryAccent"), lineWidth: 4)
                                        )
                                        .shadow(color: Color("PrimaryAccent").opacity(0.3), radius: 20)
                                )
                        }
                        .scaleEffect(viewModel.tapButtonScale)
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

class PulseTimingViewModel: ObservableObject {
    @Published var score = 0
    @Published var combo = 1
    @Published var timeRemaining = 35
    @Published var indicatorPosition: CGFloat = 0.0
    @Published var targetZones: [CGFloat] = [0.15, 0.45, 0.75]
    @Published var gameStarted = false
    @Published var gameEnded = false
    @Published var scorePopup: String? = nil
    @Published var tapButtonScale: CGFloat = 1.0
    @Published var isPaused = false
    
    private var timer: Timer?
    private var indicatorTimer: Timer?
    private var movingRight = true
    private var indicatorSpeed: CGFloat = 0.008
    private let difficulty: DifficultyLevel
    
    init(difficulty: DifficultyLevel) {
        self.difficulty = difficulty
        
        // Adjust parameters based on difficulty
        switch difficulty {
        case .easy:
            self.indicatorSpeed = 0.005
            self.timeRemaining = 45
        case .medium:
            self.indicatorSpeed = 0.008
            self.timeRemaining = 35
        case .hard:
            self.indicatorSpeed = 0.012
            self.timeRemaining = 25
        }
    }
    
    func startGame() {
        gameStarted = true
        score = 0
        combo = 1
        
        // Set time based on difficulty
        switch difficulty {
        case .easy:
            timeRemaining = 45
        case .medium:
            timeRemaining = 35
        case .hard:
            timeRemaining = 25
        }
        
        indicatorPosition = 0.0
        
        // Start countdown timer
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            guard let self = self else { return }
            if !self.isPaused {
                self.timeRemaining -= 1
                if self.timeRemaining <= 0 {
                    self.endGame()
                }
            }
        }
        
        // Start indicator movement
        indicatorTimer = Timer.scheduledTimer(withTimeInterval: 0.016, repeats: true) { [weak self] _ in
            guard let self = self else { return }
            if !self.isPaused {
                if self.movingRight {
                    self.indicatorPosition += self.indicatorSpeed
                    if self.indicatorPosition >= 1.0 {
                        self.movingRight = false
                    }
                } else {
                    self.indicatorPosition -= self.indicatorSpeed
                    if self.indicatorPosition <= 0.0 {
                        self.movingRight = true
                    }
                }
            }
        }
    }
    
    func togglePause() {
        isPaused.toggle()
    }
    
    func stopGame() {
        timer?.invalidate()
        indicatorTimer?.invalidate()
        gameEnded = true
        DataManager.shared.saveScore(gameType: .pulseTiming, score: score)
    }
    
    func handleTap() {
        guard gameStarted && !gameEnded && !isPaused else { return }
        
        // Check if indicator is in any target zone
        var hitTarget = false
        for zone in targetZones {
            let zoneStart = zone
            let zoneEnd = zone + 0.15
            if indicatorPosition >= zoneStart && indicatorPosition <= zoneEnd {
                hitTarget = true
                break
            }
        }
        
        if hitTarget {
            let basePoints = 10 * combo
            let points = Int(Double(basePoints) * difficulty.scoreMultiplier)
            score += points
            combo = min(combo + 1, 10)
            
            // Show popup
            withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                scorePopup = "+\(points)"
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                withAnimation {
                    self.scorePopup = nil
                }
            }
            
            // Button animation
            withAnimation(.spring(response: 0.2, dampingFraction: 0.5)) {
                tapButtonScale = 1.2
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                    self.tapButtonScale = 1.0
                }
            }
        } else {
            combo = 1
            
            // Shake animation
            withAnimation(.spring(response: 0.2, dampingFraction: 0.3)) {
                tapButtonScale = 0.9
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                    self.tapButtonScale = 1.0
                }
            }
        }
    }
    
    func endGame() {
        timer?.invalidate()
        indicatorTimer?.invalidate()
        gameEnded = true
        
        // Save score
        DataManager.shared.saveScore(gameType: .pulseTiming, score: score)
    }
    
    deinit {
        timer?.invalidate()
        indicatorTimer?.invalidate()
    }
}

