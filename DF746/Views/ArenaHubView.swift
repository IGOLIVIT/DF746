//
//  ArenaHubView.swift
//  DF746
//

import SwiftUI

struct ArenaHubView: View {
    @ObservedObject private var dataManager = DataManager.shared
    @State private var navigateToFocusRun = false
    @State private var pulseAnimation = false
    
    var body: some View {
        NavigationStack {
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
                        // Top section
                        VStack(spacing: 12) {
                            Text("Tune your focus tonight")
                                .font(.system(size: 17))
                                .foregroundColor(Color("TextSecondary"))
                            
                            HStack(spacing: 8) {
                                Image(systemName: "flame.fill")
                                    .foregroundColor(Color("PrimaryAccent"))
                                Text("Current streak: \(dataManager.currentDayStreak) days")
                                    .font(.system(size: 20, weight: .semibold))
                                    .foregroundColor(Color("TextPrimary"))
                            }
                            .padding(.horizontal, 20)
                            .padding(.vertical, 12)
                            .background(
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(Color("CardBackground"))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 12)
                                            .stroke(Color("PrimaryAccent").opacity(0.3), lineWidth: 1)
                                    )
                            )
                        }
                        .padding(.top, 20)
                        
                        // Mini-games grid
                        VStack(spacing: 16) {
                            ForEach(GameType.allCases, id: \.self) { gameType in
                                NavigationLink(destination: GameDetailView(gameType: gameType)) {
                                    GameCard(gameType: gameType)
                                }
                                .buttonStyle(ScaleButtonStyle())
                            }
                        }
                        .padding(.horizontal, 20)
                        
                        // Start Focus Run button
                        NavigationLink(destination: FocusRunView(), isActive: $navigateToFocusRun) {
                            EmptyView()
                        }
                        .hidden()
                        
                        Button(action: {
                            navigateToFocusRun = true
                        }) {
                            HStack(spacing: 12) {
                                Image(systemName: "play.circle.fill")
                                    .font(.system(size: 24))
                                Text("Start Focus Run")
                                    .font(.system(size: 20, weight: .bold))
                            }
                            .foregroundColor(Color("TextPrimary"))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 18)
                            .background(
                                RoundedRectangle(cornerRadius: 18)
                                    .fill(Color("PrimaryAccent"))
                                    .shadow(color: Color("PrimaryAccent").opacity(pulseAnimation ? 0.6 : 0.3), radius: pulseAnimation ? 20 : 10, x: 0, y: 4)
                            )
                        }
                        .padding(.horizontal, 20)
                        .padding(.top, 12)
                        .onAppear {
                            withAnimation(.easeInOut(duration: 1.5).repeatForever(autoreverses: true)) {
                                pulseAnimation = true
                            }
                        }
                        
                        // Navigation to other screens
                        HStack(spacing: 16) {
                            NavigationLink(destination: RewardsView()) {
                                HStack(spacing: 8) {
                                    Image(systemName: "star.circle.fill")
                                        .font(.system(size: 20))
                                    Text("Rewards")
                                        .font(.system(size: 16, weight: .medium))
                                }
                                .foregroundColor(Color("TextPrimary"))
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 14)
                                .background(
                                    RoundedRectangle(cornerRadius: 14)
                                        .fill(Color("CardBackground"))
                                )
                            }
                            
                            NavigationLink(destination: SettingsStatsView()) {
                                HStack(spacing: 8) {
                                    Image(systemName: "chart.bar.fill")
                                        .font(.system(size: 20))
                                    Text("Stats")
                                        .font(.system(size: 16, weight: .medium))
                                }
                                .foregroundColor(Color("TextPrimary"))
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 14)
                                .background(
                                    RoundedRectangle(cornerRadius: 14)
                                        .fill(Color("CardBackground"))
                                )
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.bottom, 32)
                    }
                }
            }
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

struct GameCard: View {
    let gameType: GameType
    @ObservedObject private var dataManager = DataManager.shared
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 6) {
                    Text(gameType.displayName)
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(Color("TextPrimary"))
                    
                    Text(gameType.description)
                        .font(.system(size: 14))
                        .foregroundColor(Color("TextSecondary"))
                }
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(Color("PrimaryAccent"))
            }
            
            HStack {
                HStack(spacing: 4) {
                    Image(systemName: "star.fill")
                        .font(.system(size: 12))
                        .foregroundColor(Color("SuccessAccent"))
                    Text("Best: \(dataManager.bestScores[gameType] ?? 0)")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(Color("TextSecondary"))
                }
                
                Spacer()
                
                Text(gameType.difficulty)
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundColor(
                        gameType.difficulty == "Easy" ? Color("SuccessAccent") :
                        gameType.difficulty == "Medium" ? Color("WarningAccent") :
                        Color("SecondaryAccent")
                    )
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .fill(Color("SoftBackground"))
                    )
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color("CardBackground"))
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(
                            LinearGradient(
                                colors: [
                                    Color("PrimaryAccent").opacity(0.3),
                                    Color("SecondaryAccent").opacity(0.3)
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            lineWidth: 1
                        )
                )
        )
    }
}

struct ScaleButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.97 : 1.0)
            .animation(.spring(response: 0.3, dampingFraction: 0.6), value: configuration.isPressed)
    }
}

