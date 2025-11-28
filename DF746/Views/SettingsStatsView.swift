//
//  SettingsStatsView.swift
//  DF746
//

import SwiftUI

struct SettingsStatsView: View {
    @ObservedObject private var dataManager = DataManager.shared
    @State private var showResetAlert = false
    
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
                VStack(spacing: 32) {
                    // Header
                    VStack(spacing: 8) {
                        Text("Statistics")
                            .font(.system(size: 28, weight: .bold))
                            .foregroundColor(Color("TextPrimary"))
                    }
                    .padding(.top, 20)
                    
                    // Stats grid
                    VStack(spacing: 16) {
                        HStack(spacing: 16) {
                            StatCard(
                                title: "Total Runs",
                                value: "\(dataManager.totalRunsCompleted)",
                                icon: "play.circle.fill",
                                color: Color("PrimaryAccent")
                            )
                            
                            StatCard(
                                title: "Day Streak",
                                value: "\(dataManager.currentDayStreak)",
                                icon: "flame.fill",
                                color: Color("SecondaryAccent")
                            )
                        }
                        
                        HStack(spacing: 16) {
                            StatCard(
                                title: "Best Run",
                                value: "\(dataManager.getBestRunScore())",
                                icon: "star.fill",
                                color: Color("SuccessAccent")
                            )
                            
                            StatCard(
                                title: "Total Score",
                                value: "\(dataManager.getTotalScore())",
                                icon: "chart.bar.fill",
                                color: Color("WarningAccent")
                            )
                        }
                        
                        HStack(spacing: 16) {
                            StatCard(
                                title: "Rewards",
                                value: "\(dataManager.unlockedRewards.count)/\(Reward.allRewards.count)",
                                icon: "gift.fill",
                                color: Color("SuccessAccent")
                            )
                            
                            StatCard(
                                title: "Avg Games",
                                value: "\(dataManager.getAverageSessionLength())",
                                icon: "clock.fill",
                                color: Color("PrimaryAccent")
                            )
                        }
                    }
                    .padding(.horizontal, 20)
                    
                    // Best scores by game
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Best Scores by Game")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(Color("TextPrimary"))
                            .padding(.horizontal, 20)
                        
                        VStack(spacing: 12) {
                            ForEach(GameType.allCases, id: \.self) { gameType in
                                HStack {
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text(gameType.displayName)
                                            .font(.system(size: 16, weight: .medium))
                                            .foregroundColor(Color("TextPrimary"))
                                        
                                        Text(gameType.description)
                                            .font(.system(size: 13))
                                            .foregroundColor(Color("TextSecondary"))
                                    }
                                    
                                    Spacer()
                                    
                                    Text("\(dataManager.bestScores[gameType] ?? 0)")
                                        .font(.system(size: 24, weight: .bold))
                                        .foregroundColor(Color("PrimaryAccent"))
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
                            }
                        }
                        .padding(.horizontal, 20)
                    }
                    
                    // Controls
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Controls")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(Color("TextPrimary"))
                            .padding(.horizontal, 20)
                        
                        Button(action: {
                            showResetAlert = true
                        }) {
                            HStack {
                                Image(systemName: "arrow.counterclockwise.circle.fill")
                                    .font(.system(size: 20))
                                Text("Reset All Progress")
                                    .font(.system(size: 17, weight: .semibold))
                            }
                            .foregroundColor(Color("TextPrimary"))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(
                                RoundedRectangle(cornerRadius: 16)
                                    .fill(Color("SecondaryAccent"))
                                    .shadow(color: Color("SecondaryAccent").opacity(0.3), radius: 8, x: 0, y: 4)
                            )
                        }
                        .padding(.horizontal, 20)
                    }
                    
                    Spacer()
                        .frame(height: 32)
                }
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .alert("Reset All Progress", isPresented: $showResetAlert) {
            Button("Cancel", role: .cancel) { }
            Button("Reset", role: .destructive) {
                dataManager.resetAllProgress()
            }
        } message: {
            Text("Are you sure you want to reset all your progress? This will delete all scores, streaks, and unlocked rewards. This action cannot be undone.")
        }
    }
}

struct StatCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 28))
                .foregroundColor(color)
            
            VStack(spacing: 4) {
                Text(value)
                    .font(.system(size: 24, weight: .bold))
                    .foregroundColor(Color("TextPrimary"))
                
                Text(title)
                    .font(.system(size: 13))
                    .foregroundColor(Color("TextSecondary"))
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 20)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color("CardBackground"))
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(color.opacity(0.3), lineWidth: 1)
                )
        )
    }
}

