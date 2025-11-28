//
//  RunResultsView.swift
//  DF746
//

import SwiftUI

struct RunResultsView: View {
    let sessionResult: SessionResult
    @ObservedObject private var dataManager = DataManager.shared
    @Environment(\.dismiss) private var dismiss
    @State private var showDetails = false
    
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
                    Spacer()
                        .frame(height: 40)
                    
                    // Success icon with animation
                    ZStack {
                        Circle()
                            .fill(
                                RadialGradient(
                                    colors: [
                                        Color("SuccessAccent").opacity(0.3),
                                        Color.clear
                                    ],
                                    center: .center,
                                    startRadius: 10,
                                    endRadius: 100
                                )
                            )
                            .frame(width: 200, height: 200)
                            .blur(radius: 20)
                        
                        Circle()
                            .stroke(Color("SuccessAccent"), lineWidth: 4)
                            .frame(width: 120, height: 120)
                        
                        Image(systemName: "flame.fill")
                            .font(.system(size: 60))
                            .foregroundColor(Color("PrimaryAccent"))
                    }
                    
                    VStack(spacing: 12) {
                        Text("Focus Run Complete!")
                            .font(.system(size: 28, weight: .bold))
                            .foregroundColor(Color("TextPrimary"))
                        
                        Text("You extended your arena streak")
                            .font(.system(size: 16))
                            .foregroundColor(Color("TextSecondary"))
                    }
                    
                    // Total score
                    VStack(spacing: 8) {
                        Text("Total Score")
                            .font(.system(size: 16))
                            .foregroundColor(Color("TextSecondary"))
                        Text("\(sessionResult.totalScore)")
                            .font(.system(size: 56, weight: .bold))
                            .foregroundColor(Color("SuccessAccent"))
                    }
                    .padding(.vertical, 24)
                    .frame(maxWidth: .infinity)
                    .background(
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color("CardBackground"))
                            .overlay(
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(
                                        LinearGradient(
                                            colors: [
                                                Color("SuccessAccent").opacity(0.5),
                                                Color("PrimaryAccent").opacity(0.5)
                                            ],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        ),
                                        lineWidth: 2
                                    )
                            )
                    )
                    .padding(.horizontal, 20)
                    
                    // Individual game scores
                    VStack(alignment: .leading, spacing: 16) {
                        HStack {
                            Text("Game Breakdown")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(Color("TextPrimary"))
                            
                            Spacer()
                            
                            Button(action: {
                                withAnimation {
                                    showDetails.toggle()
                                }
                            }) {
                                Image(systemName: showDetails ? "chevron.up" : "chevron.down")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(Color("PrimaryAccent"))
                            }
                        }
                        
                        if showDetails {
                            VStack(spacing: 12) {
                                ForEach(sessionResult.gameScores, id: \.gameType) { gameScore in
                                    HStack {
                                        VStack(alignment: .leading, spacing: 4) {
                                            Text(gameScore.gameType.displayName)
                                                .font(.system(size: 15, weight: .medium))
                                                .foregroundColor(Color("TextPrimary"))
                                            
                                            Text("Best: \(dataManager.bestScores[gameScore.gameType] ?? 0)")
                                                .font(.system(size: 13))
                                                .foregroundColor(Color("TextSecondary"))
                                        }
                                        
                                        Spacer()
                                        
                                        Text("\(gameScore.score)")
                                            .font(.system(size: 24, weight: .bold))
                                            .foregroundColor(Color("PrimaryAccent"))
                                    }
                                    .padding(12)
                                    .background(
                                        RoundedRectangle(cornerRadius: 12)
                                            .fill(Color("SoftBackground"))
                                    )
                                }
                            }
                        }
                    }
                    .padding(16)
                    .background(
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Color("CardBackground"))
                            .overlay(
                                RoundedRectangle(cornerRadius: 16)
                                    .stroke(Color("PrimaryAccent").opacity(0.2), lineWidth: 1)
                            )
                    )
                    .padding(.horizontal, 20)
                    
                    // New rewards
                    if !sessionResult.newRewardsUnlocked.isEmpty {
                        VStack(spacing: 12) {
                            HStack(spacing: 8) {
                                Image(systemName: "star.fill")
                                    .foregroundColor(Color("SuccessAccent"))
                                Text("New Rewards Unlocked!")
                                    .font(.system(size: 18, weight: .semibold))
                                    .foregroundColor(Color("TextPrimary"))
                            }
                            
                            ForEach(sessionResult.newRewardsUnlocked, id: \.self) { rewardId in
                                if let reward = Reward.allRewards.first(where: { $0.id == rewardId }) {
                                    HStack(spacing: 12) {
                                        Image(systemName: iconForRewardType(reward.type))
                                            .font(.system(size: 24))
                                            .foregroundColor(colorForRewardType(reward.type))
                                        
                                        VStack(alignment: .leading, spacing: 2) {
                                            Text(reward.name)
                                                .font(.system(size: 15, weight: .semibold))
                                                .foregroundColor(Color("TextPrimary"))
                                            Text(reward.description)
                                                .font(.system(size: 13))
                                                .foregroundColor(Color("TextSecondary"))
                                        }
                                        
                                        Spacer()
                                    }
                                    .padding(12)
                                    .background(
                                        RoundedRectangle(cornerRadius: 12)
                                            .fill(Color("CardBackground"))
                                            .overlay(
                                                RoundedRectangle(cornerRadius: 12)
                                                    .stroke(colorForRewardType(reward.type).opacity(0.5), lineWidth: 2)
                                            )
                                    )
                                }
                            }
                        }
                        .padding(16)
                        .background(
                            RoundedRectangle(cornerRadius: 16)
                                .fill(Color("SoftBackground"))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 16)
                                        .stroke(Color("SuccessAccent").opacity(0.3), lineWidth: 1)
                                )
                        )
                        .padding(.horizontal, 20)
                    }
                    
                    // Streak info
                    HStack(spacing: 8) {
                        Image(systemName: "flame.fill")
                            .foregroundColor(Color("PrimaryAccent"))
                        Text("Current streak: \(dataManager.currentDayStreak) days")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundColor(Color("TextPrimary"))
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 12)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color("CardBackground"))
                    )
                    
                    // Action buttons
                    VStack(spacing: 16) {
                        Button(action: {
                            // Reset for new run
                            if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
                               let window = windowScene.windows.first,
                               let rootVC = window.rootViewController {
                                var currentVC = rootVC
                                while let presented = currentVC.presentedViewController {
                                    currentVC = presented
                                }
                                if let navController = currentVC as? UINavigationController {
                                    navController.popToRootViewController(animated: true)
                                }
                            }
                        }) {
                            Text("Play Again")
                                .font(.system(size: 18, weight: .bold))
                                .foregroundColor(Color("TextPrimary"))
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 16)
                                .background(
                                    RoundedRectangle(cornerRadius: 16)
                                        .fill(Color("PrimaryAccent"))
                                        .shadow(color: Color("PrimaryAccent").opacity(0.3), radius: 10, x: 0, y: 4)
                                )
                        }
                        
                        Button(action: {
                            if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
                               let window = windowScene.windows.first,
                               let rootVC = window.rootViewController {
                                var currentVC = rootVC
                                while let presented = currentVC.presentedViewController {
                                    currentVC = presented
                                }
                                if let navController = currentVC as? UINavigationController {
                                    navController.popToRootViewController(animated: true)
                                }
                            }
                        }) {
                            Text("Back to Hub")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(Color("TextSecondary"))
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 16)
                                .background(
                                    RoundedRectangle(cornerRadius: 16)
                                        .fill(Color("CardBackground"))
                                )
                        }
                    }
                    .padding(.horizontal, 20)
                    
                    Spacer()
                        .frame(height: 32)
                }
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
    }
    
    private func iconForRewardType(_ type: RewardType) -> String {
        switch type {
        case .badge: return "star.fill"
        case .emblem: return "hexagon.fill"
        case .shard: return "diamond.fill"
        }
    }
    
    private func colorForRewardType(_ type: RewardType) -> Color {
        switch type {
        case .badge: return Color("SuccessAccent")
        case .emblem: return Color("PrimaryAccent")
        case .shard: return Color("SecondaryAccent")
        }
    }
}

