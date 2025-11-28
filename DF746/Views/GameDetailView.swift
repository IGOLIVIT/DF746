//
//  GameDetailView.swift
//  DF746
//

import SwiftUI

struct GameDetailView: View {
    let gameType: GameType
    @ObservedObject private var dataManager = DataManager.shared
    @State private var showHowItWorks = false
    @State private var navigateToGame = false
    @State private var selectedDifficulty: DifficultyLevel = .medium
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
            
            ScrollView {
                VStack(spacing: 24) {
                    // Game icon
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
                                    endRadius: 80
                                )
                            )
                            .frame(width: 160, height: 160)
                            .blur(radius: 20)
                        
                        Circle()
                            .fill(Color("CardBackground"))
                            .frame(width: 120, height: 120)
                            .overlay(
                                Circle()
                                    .stroke(Color("PrimaryAccent"), lineWidth: 3)
                            )
                        
                        Image(systemName: iconForGame(gameType))
                            .font(.system(size: 50))
                            .foregroundColor(Color("PrimaryAccent"))
                    }
                    .padding(.top, 20)
                    
                    // Game title
                    Text(gameType.displayName)
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(Color("TextPrimary"))
                        .multilineTextAlignment(.center)
                    
                    Text(gameType.description)
                        .font(.system(size: 16))
                        .foregroundColor(Color("TextSecondary"))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 32)
                    
                    // Scores
                    HStack(spacing: 20) {
                        VStack(spacing: 6) {
                            Text("Last Score")
                                .font(.system(size: 14))
                                .foregroundColor(Color("TextSecondary"))
                            Text("\(dataManager.lastScores[gameType] ?? 0)")
                                .font(.system(size: 24, weight: .bold))
                                .foregroundColor(Color("TextPrimary"))
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(
                            RoundedRectangle(cornerRadius: 14)
                                .fill(Color("CardBackground"))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 14)
                                        .stroke(Color("SecondaryAccent").opacity(0.3), lineWidth: 1)
                                )
                        )
                        
                        VStack(spacing: 6) {
                            Text("Best Score")
                                .font(.system(size: 14))
                                .foregroundColor(Color("TextSecondary"))
                            Text("\(dataManager.bestScores[gameType] ?? 0)")
                                .font(.system(size: 24, weight: .bold))
                                .foregroundColor(Color("SuccessAccent"))
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(
                            RoundedRectangle(cornerRadius: 14)
                                .fill(Color("CardBackground"))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 14)
                                        .stroke(Color("SuccessAccent").opacity(0.3), lineWidth: 1)
                                )
                        )
                    }
                    .padding(.horizontal, 20)
                    
                    // Difficulty selector
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Difficulty Level")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(Color("TextPrimary"))
                        
                        HStack(spacing: 12) {
                            ForEach(DifficultyLevel.allCases, id: \.self) { difficulty in
                                Button(action: {
                                    withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                                        selectedDifficulty = difficulty
                                    }
                                }) {
                                    VStack(spacing: 8) {
                                        Text(difficulty.displayName)
                                            .font(.system(size: 15, weight: .semibold))
                                            .foregroundColor(selectedDifficulty == difficulty ? Color("TextPrimary") : Color("TextSecondary"))
                                        
                                        if selectedDifficulty == difficulty {
                                            Text("x\(String(format: "%.1f", difficulty.scoreMultiplier))")
                                                .font(.system(size: 12, weight: .medium))
                                                .foregroundColor(Color("SuccessAccent"))
                                        }
                                    }
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 14)
                                    .background(
                                        RoundedRectangle(cornerRadius: 12)
                                            .fill(selectedDifficulty == difficulty ? Color("PrimaryAccent") : Color("CardBackground"))
                                            .overlay(
                                                RoundedRectangle(cornerRadius: 12)
                                                    .stroke(
                                                        selectedDifficulty == difficulty ? Color("PrimaryAccent") : Color("TextSecondary").opacity(0.3),
                                                        lineWidth: selectedDifficulty == difficulty ? 0 : 1
                                                    )
                                            )
                                    )
                                }
                                .buttonStyle(ScaleButtonStyle())
                            }
                        }
                        
                        Text(selectedDifficulty.description)
                            .font(.system(size: 13))
                            .foregroundColor(Color("TextSecondary"))
                            .padding(.top, 4)
                    }
                    .padding(.horizontal, 20)
                    
                    // How it works
                    VStack(alignment: .leading, spacing: 12) {
                        Button(action: {
                            withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
                                showHowItWorks.toggle()
                            }
                        }) {
                            HStack {
                                Text("How it works")
                                    .font(.system(size: 18, weight: .semibold))
                                    .foregroundColor(Color("TextPrimary"))
                                
                                Spacer()
                                
                                Image(systemName: showHowItWorks ? "chevron.up" : "chevron.down")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(Color("PrimaryAccent"))
                            }
                        }
                        
                        if showHowItWorks {
                            Text(gameType.howItWorks)
                                .font(.system(size: 15))
                                .foregroundColor(Color("TextSecondary"))
                                .lineSpacing(4)
                                .transition(.opacity.combined(with: .move(edge: .top)))
                        }
                    }
                    .padding(16)
                    .background(
                        RoundedRectangle(cornerRadius: 14)
                            .fill(Color("CardBackground"))
                            .overlay(
                                RoundedRectangle(cornerRadius: 14)
                                    .stroke(Color("PrimaryAccent").opacity(0.2), lineWidth: 1)
                            )
                    )
                    .padding(.horizontal, 20)
                    
                    // Play button
                    NavigationLink(destination: gameView(for: gameType, difficulty: selectedDifficulty), isActive: $navigateToGame) {
                        EmptyView()
                    }
                    .hidden()
                    
                    Button(action: {
                        navigateToGame = true
                    }) {
                        HStack(spacing: 12) {
                            Image(systemName: "play.fill")
                                .font(.system(size: 20))
                            Text("Play Now")
                                .font(.system(size: 20, weight: .bold))
                        }
                        .foregroundColor(Color("TextPrimary"))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 18)
                        .background(
                            RoundedRectangle(cornerRadius: 18)
                                .fill(Color("PrimaryAccent"))
                                .shadow(color: Color("PrimaryAccent").opacity(0.4), radius: 12, x: 0, y: 4)
                        )
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 8)
                    
                    Spacer()
                        .frame(height: 32)
                }
            }
        }
        .navigationBarTitleDisplayMode(.inline)
    }
    
    private func iconForGame(_ gameType: GameType) -> String {
        switch gameType {
        case .pulseTiming: return "waveform.path"
        case .patternGlow: return "square.grid.3x3.fill"
        case .swipeZone: return "arrow.up.arrow.down.circle.fill"
        }
    }
    
    @ViewBuilder
    private func gameView(for gameType: GameType, difficulty: DifficultyLevel) -> some View {
        switch gameType {
        case .pulseTiming:
            PulseTimingGameView(difficulty: difficulty)
        case .patternGlow:
            PatternGlowGameView(difficulty: difficulty)
        case .swipeZone:
            SwipeZoneGameView(difficulty: difficulty)
        }
    }
}

