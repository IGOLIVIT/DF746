//
//  RewardsView.swift
//  DF746
//

import SwiftUI

struct RewardsView: View {
    @ObservedObject private var dataManager = DataManager.shared
    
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
                    // Header
                    VStack(spacing: 12) {
                        Text("Your Collection")
                            .font(.system(size: 28, weight: .bold))
                            .foregroundColor(Color("TextPrimary"))
                        
                        Text("Rewards show your consistency and growth in the arena")
                            .font(.system(size: 15))
                            .foregroundColor(Color("TextSecondary"))
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 32)
                    }
                    .padding(.top, 20)
                    
                    // Stats summary
                    HStack(spacing: 16) {
                        VStack(spacing: 6) {
                            Text("\(dataManager.unlockedRewards.count)")
                                .font(.system(size: 28, weight: .bold))
                                .foregroundColor(Color("SuccessAccent"))
                            Text("Unlocked")
                                .font(.system(size: 13))
                                .foregroundColor(Color("TextSecondary"))
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color("CardBackground"))
                        )
                        
                        VStack(spacing: 6) {
                            Text("\(Reward.allRewards.count - dataManager.unlockedRewards.count)")
                                .font(.system(size: 28, weight: .bold))
                                .foregroundColor(Color("TextSecondary"))
                            Text("Locked")
                                .font(.system(size: 13))
                                .foregroundColor(Color("TextSecondary"))
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color("CardBackground"))
                        )
                    }
                    .padding(.horizontal, 20)
                    
                    // Rewards by type
                    VStack(spacing: 24) {
                        rewardSection(type: .badge, title: "Neon Badges")
                        rewardSection(type: .emblem, title: "Streak Emblems")
                        rewardSection(type: .shard, title: "Focus Shards")
                    }
                    .padding(.horizontal, 20)
                    
                    Spacer()
                        .frame(height: 32)
                }
            }
        }
        .navigationBarTitleDisplayMode(.inline)
    }
    
    @ViewBuilder
    private func rewardSection(type: RewardType, title: String) -> some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(title)
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(Color("TextPrimary"))
            
            let rewards = Reward.allRewards.filter { $0.type == type }
            
            LazyVGrid(columns: [
                GridItem(.flexible()),
                GridItem(.flexible())
            ], spacing: 16) {
                ForEach(rewards, id: \.id) { reward in
                    RewardCard(reward: reward, isUnlocked: dataManager.unlockedRewards.contains(reward.id))
                }
            }
        }
    }
}

struct RewardCard: View {
    let reward: Reward
    let isUnlocked: Bool
    
    var body: some View {
        VStack(spacing: 12) {
            ZStack {
                Circle()
                    .fill(Color("CardBackground"))
                    .frame(width: 80, height: 80)
                    .overlay(
                        Circle()
                            .stroke(
                                isUnlocked ? colorForType(reward.type) : Color("TextSecondary").opacity(0.3),
                                lineWidth: 3
                            )
                    )
                    .shadow(
                        color: isUnlocked ? colorForType(reward.type).opacity(0.5) : Color.clear,
                        radius: isUnlocked ? 12 : 0
                    )
                
                Image(systemName: iconForType(reward.type))
                    .font(.system(size: 36))
                    .foregroundColor(isUnlocked ? colorForType(reward.type) : Color("TextSecondary").opacity(0.4))
            }
            
            VStack(spacing: 4) {
                Text(reward.name)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(isUnlocked ? Color("TextPrimary") : Color("TextSecondary").opacity(0.6))
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
                
                if !isUnlocked {
                    Text(unlockText(for: reward))
                        .font(.system(size: 11))
                        .foregroundColor(Color("TextSecondary").opacity(0.8))
                        .multilineTextAlignment(.center)
                        .lineLimit(2)
                }
            }
            .frame(height: 40)
        }
        .padding(12)
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color("CardBackground"))
                .opacity(isUnlocked ? 1.0 : 0.6)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(
                    isUnlocked ? colorForType(reward.type).opacity(0.3) : Color("TextSecondary").opacity(0.2),
                    lineWidth: 1
                )
        )
    }
    
    private func iconForType(_ type: RewardType) -> String {
        switch type {
        case .badge: return "star.fill"
        case .emblem: return "hexagon.fill"
        case .shard: return "diamond.fill"
        }
    }
    
    private func colorForType(_ type: RewardType) -> Color {
        switch type {
        case .badge: return Color("SuccessAccent")
        case .emblem: return Color("PrimaryAccent")
        case .shard: return Color("SecondaryAccent")
        }
    }
    
    private func unlockText(for reward: Reward) -> String {
        switch reward.unlockType {
        case .totalScore:
            return "Reach \(reward.unlockCondition) total"
        case .runCount:
            return "\(reward.unlockCondition) runs"
        case .dayStreak:
            return "\(reward.unlockCondition) day streak"
        case .specificGameScore:
            return "\(reward.unlockCondition) in any game"
        }
    }
}

