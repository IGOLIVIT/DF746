//
//  GameSummaryView.swift
//  DF746
//

import SwiftUI

struct GameSummaryView: View {
    let gameType: GameType
    let score: Int
    @ObservedObject private var dataManager = DataManager.shared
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
                VStack(spacing: 32) {
                    Spacer()
                        .frame(height: 40)
                    
                    // Success icon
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
                                    endRadius: 80
                                )
                            )
                            .frame(width: 160, height: 160)
                            .blur(radius: 20)
                        
                        Circle()
                            .fill(Color("CardBackground"))
                            .frame(width: 100, height: 100)
                            .overlay(
                                Circle()
                                    .stroke(Color("SuccessAccent"), lineWidth: 4)
                            )
                        
                        Image(systemName: "checkmark")
                            .font(.system(size: 50, weight: .bold))
                            .foregroundColor(Color("SuccessAccent"))
                    }
                    
                    VStack(spacing: 12) {
                        Text("Great Focus!")
                            .font(.system(size: 28, weight: .bold))
                            .foregroundColor(Color("TextPrimary"))
                        
                        Text(gameType.displayName)
                            .font(.system(size: 17))
                            .foregroundColor(Color("TextSecondary"))
                    }
                    
                    // Score comparison
                    VStack(spacing: 16) {
                        HStack {
                            VStack(alignment: .leading, spacing: 6) {
                                Text("Your Score")
                                    .font(.system(size: 14))
                                    .foregroundColor(Color("TextSecondary"))
                                Text("\(score)")
                                    .font(.system(size: 32, weight: .bold))
                                    .foregroundColor(Color("TextPrimary"))
                            }
                            
                            Spacer()
                            
                            VStack(alignment: .trailing, spacing: 6) {
                                Text("Best Score")
                                    .font(.system(size: 14))
                                    .foregroundColor(Color("TextSecondary"))
                                Text("\(dataManager.bestScores[gameType] ?? 0)")
                                    .font(.system(size: 32, weight: .bold))
                                    .foregroundColor(Color("SuccessAccent"))
                            }
                        }
                        .padding(20)
                        .background(
                            RoundedRectangle(cornerRadius: 16)
                                .fill(Color("CardBackground"))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 16)
                                        .stroke(Color("PrimaryAccent").opacity(0.3), lineWidth: 1)
                                )
                        )
                        
                        if score == dataManager.bestScores[gameType] && score > 0 {
                            HStack(spacing: 8) {
                                Image(systemName: "star.fill")
                                    .foregroundColor(Color("SuccessAccent"))
                                Text("New Best Score!")
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundColor(Color("SuccessAccent"))
                            }
                            .padding(.horizontal, 16)
                            .padding(.vertical, 10)
                            .background(
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(Color("CardBackground"))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 12)
                                            .stroke(Color("SuccessAccent").opacity(0.5), lineWidth: 2)
                                    )
                            )
                        }
                    }
                    .padding(.horizontal, 20)
                    
                    // Action buttons
                    VStack(spacing: 16) {
                        Button(action: {
                            dismiss()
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
                            // Navigate back to hub (dismiss all)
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
}

