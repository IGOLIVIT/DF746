//
//  SwipeZoneGameView.swift
//  DF746
//

import SwiftUI
import Combine

enum SwipeDirection: CaseIterable {
    case up, down, left, right
    
    var iconName: String {
        switch self {
        case .up: return "arrow.up"
        case .down: return "arrow.down"
        case .left: return "arrow.left"
        case .right: return "arrow.right"
        }
    }
}

struct SwipeZoneGameView: View {
    let difficulty: DifficultyLevel
    @StateObject private var viewModel: SwipeZoneViewModel
    @Environment(\.dismiss) private var dismiss
    @State private var navigateToSummary = false
    @State private var showExitConfirmation = false
    
    init(difficulty: DifficultyLevel = .medium) {
        self.difficulty = difficulty
        _viewModel = StateObject(wrappedValue: SwipeZoneViewModel(difficulty: difficulty))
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
                            Text("Speed")
                                .font(.system(size: 14))
                                .foregroundColor(Color("TextSecondary"))
                            Text("x\(String(format: "%.1f", viewModel.speedMultiplier))")
                                .font(.system(size: 24, weight: .bold))
                                .foregroundColor(Color("PrimaryAccent"))
                        }
                        
                        Spacer()
                        
                        VStack(alignment: .trailing, spacing: 4) {
                            Text("Lives")
                                .font(.system(size: 14))
                                .foregroundColor(Color("TextSecondary"))
                            HStack(spacing: 4) {
                                ForEach(0..<viewModel.livesRemaining, id: \.self) { _ in
                                    Circle()
                                        .fill(Color("SecondaryAccent"))
                                        .frame(width: 10, height: 10)
                                }
                                ForEach(0..<(3 - viewModel.livesRemaining), id: \.self) { _ in
                                    Circle()
                                        .fill(Color("TextSecondary").opacity(0.3))
                                        .frame(width: 10, height: 10)
                                }
                            }
                        }
                    }
                    .padding(.horizontal, 20)
                }
                .padding(.top, 8)
                
                Spacer()
                
                if !viewModel.gameStarted {
                    // Start screen
                    VStack(spacing: 24) {
                        Text("Swipe in the direction\nof the arrow")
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
                        
                        NavigationLink(destination: GameSummaryView(gameType: .swipeZone, score: viewModel.score), isActive: $navigateToSummary) {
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
                        // Timer bar
                        GeometryReader { geometry in
                            ZStack(alignment: .leading) {
                                RoundedRectangle(cornerRadius: 8)
                                    .fill(Color("CardBackground"))
                                    .frame(height: 16)
                                
                                RoundedRectangle(cornerRadius: 8)
                                    .fill(
                                        LinearGradient(
                                            colors: [
                                                viewModel.timeProgress > 0.5 ? Color("SuccessAccent") :
                                                viewModel.timeProgress > 0.25 ? Color("WarningAccent") :
                                                Color("SecondaryAccent"),
                                                Color("PrimaryAccent")
                                            ],
                                            startPoint: .leading,
                                            endPoint: .trailing
                                        )
                                    )
                                    .frame(width: geometry.size.width * viewModel.timeProgress, height: 16)
                            }
                        }
                        .frame(height: 16)
                        .padding(.horizontal, 20)
                        
                        // Arrow display
                        if let direction = viewModel.currentDirection {
                            ZStack {
                                Circle()
                                    .fill(
                                        RadialGradient(
                                            colors: [
                                                Color("PrimaryAccent").opacity(0.3),
                                                Color.clear
                                            ],
                                            center: .center,
                                            startRadius: 10,
                                            endRadius: 120
                                        )
                                    )
                                    .frame(width: 240, height: 240)
                                    .blur(radius: 20)
                                
                                Circle()
                                    .fill(Color("CardBackground"))
                                    .frame(width: 180, height: 180)
                                    .overlay(
                                        Circle()
                                            .stroke(Color("PrimaryAccent"), lineWidth: 4)
                                    )
                                
                                Image(systemName: direction.iconName)
                                    .font(.system(size: 80, weight: .bold))
                                    .foregroundColor(Color("PrimaryAccent"))
                            }
                            .scaleEffect(viewModel.arrowScale)
                            .opacity(viewModel.arrowOpacity)
                        }
                        
                        // Score feedback
                        if let feedback = viewModel.scoreFeedback {
                            Text(feedback)
                                .font(.system(size: 24, weight: .bold))
                                .foregroundColor(Color("SuccessAccent"))
                                .transition(.scale.combined(with: .opacity))
                        }
                    }
                }
                
                Spacer()
            }
            .gesture(
                DragGesture(minimumDistance: 50)
                    .onEnded { gesture in
                        viewModel.handleSwipe(gesture)
                    }
            )
            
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

class SwipeZoneViewModel: ObservableObject {
    @Published var score = 0
    @Published var speedMultiplier: Double = 1.0
    @Published var livesRemaining = 3
    @Published var gameStarted = false
    @Published var gameEnded = false
    @Published var currentDirection: SwipeDirection? = nil
    @Published var timeProgress: CGFloat = 1.0
    @Published var arrowScale: CGFloat = 1.0
    @Published var arrowOpacity: Double = 1.0
    @Published var scoreFeedback: String? = nil
    @Published var isPaused = false
    
    private var timer: Timer?
    private var baseTimeLimit: Double = 2.0
    private var currentTimeLimit: Double = 2.0
    private var elapsedTime: Double = 0
    private let difficulty: DifficultyLevel
    
    init(difficulty: DifficultyLevel) {
        self.difficulty = difficulty
        
        // Adjust parameters based on difficulty
        switch difficulty {
        case .easy:
            self.baseTimeLimit = 3.0
            self.livesRemaining = 5
        case .medium:
            self.baseTimeLimit = 2.0
            self.livesRemaining = 3
        case .hard:
            self.baseTimeLimit = 1.5
            self.livesRemaining = 2
        }
    }
    
    func togglePause() {
        isPaused.toggle()
    }
    
    func stopGame() {
        timer?.invalidate()
        gameEnded = true
        DataManager.shared.saveScore(gameType: .swipeZone, score: score)
    }
    
    func startGame() {
        gameStarted = true
        score = 0
        speedMultiplier = 1.0
        
        // Set lives based on difficulty
        switch difficulty {
        case .easy:
            livesRemaining = 5
        case .medium:
            livesRemaining = 3
        case .hard:
            livesRemaining = 2
        }
        
        showNextDirection()
    }
    
    func showNextDirection() {
        guard !gameEnded else { return }
        
        currentDirection = SwipeDirection.allCases.randomElement()
        timeProgress = 1.0
        elapsedTime = 0
        
        // Update speed and time limit based on score
        speedMultiplier = 1.0 + Double(score) / 200.0
        currentTimeLimit = max(0.8, baseTimeLimit / speedMultiplier)
        
        // Arrow entrance animation
        withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
            arrowScale = 1.0
            arrowOpacity = 1.0
        }
        
        // Start countdown
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: 0.05, repeats: true) { [weak self] _ in
            guard let self = self else { return }
            if !self.isPaused {
                self.elapsedTime += 0.05
                self.timeProgress = max(0, CGFloat(1.0 - (self.elapsedTime / self.currentTimeLimit)))
                
                if self.elapsedTime >= self.currentTimeLimit {
                    self.handleTimeout()
                }
            }
        }
    }
    
    func handleSwipe(_ gesture: DragGesture.Value) {
        guard gameStarted && !gameEnded && !isPaused, let targetDirection = currentDirection else { return }
        
        let horizontalAmount = gesture.translation.width
        let verticalAmount = gesture.translation.height
        
        var swipedDirection: SwipeDirection?
        
        if abs(horizontalAmount) > abs(verticalAmount) {
            swipedDirection = horizontalAmount > 0 ? .right : .left
        } else {
            swipedDirection = verticalAmount > 0 ? .down : .up
        }
        
        if swipedDirection == targetDirection {
            handleCorrectSwipe()
        } else {
            handleIncorrectSwipe()
        }
    }
    
    func handleCorrectSwipe() {
        timer?.invalidate()
        
        let basePoints = Int(10 * speedMultiplier)
        let points = Int(Double(basePoints) * difficulty.scoreMultiplier)
        score += points
        
        // Show feedback
        withAnimation {
            scoreFeedback = "+\(points)"
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            withAnimation {
                self.scoreFeedback = nil
            }
        }
        
        // Arrow exit animation
        withAnimation(.easeOut(duration: 0.2)) {
            arrowScale = 1.3
            arrowOpacity = 0.0
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            self.showNextDirection()
        }
    }
    
    func handleIncorrectSwipe() {
        timer?.invalidate()
        
        livesRemaining -= 1
        
        // Arrow shake/error animation
        withAnimation(.spring(response: 0.2, dampingFraction: 0.3)) {
            arrowScale = 0.8
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                self.arrowScale = 1.0
            }
        }
        
        if livesRemaining <= 0 {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                self.endGame()
            }
        } else {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                self.showNextDirection()
            }
        }
    }
    
    func handleTimeout() {
        timer?.invalidate()
        
        livesRemaining -= 1
        
        // Arrow fade out
        withAnimation(.easeOut(duration: 0.3)) {
            arrowOpacity = 0.3
        }
        
        if livesRemaining <= 0 {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                self.endGame()
            }
        } else {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                self.showNextDirection()
            }
        }
    }
    
    func endGame() {
        stopGame()
    }
    
    deinit {
        timer?.invalidate()
    }
}

