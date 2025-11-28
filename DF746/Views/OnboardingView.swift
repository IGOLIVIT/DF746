//
//  OnboardingView.swift
//  DF746
//

import SwiftUI

struct OnboardingView: View {
    @State private var currentPage = 0
    @StateObject private var dataManager = DataManager.shared
    
    var body: some View {
        ZStack {
            // Background gradient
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
            
            TabView(selection: $currentPage) {
                OnboardingPage1()
                    .tag(0)
                OnboardingPage2()
                    .tag(1)
                OnboardingPage3()
                    .tag(2)
            }
            .tabViewStyle(.page(indexDisplayMode: .always))
            .indexViewStyle(.page(backgroundDisplayMode: .always))
        }
    }
}

struct OnboardingPage1: View {
    @State private var animateContent = false
    
    var body: some View {
        ScrollView {
            VStack(spacing: 32) {
                Spacer()
                    .frame(height: 60)
                
                // Illustration
                ZStack {
                    Circle()
                        .fill(
                            RadialGradient(
                                colors: [
                                    Color("SecondaryAccent").opacity(0.3),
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
                        .stroke(Color("PrimaryAccent"), lineWidth: 4)
                        .frame(width: 140, height: 140)
                    
                    Circle()
                        .stroke(Color("SecondaryAccent"), lineWidth: 3)
                        .frame(width: 100, height: 100)
                    
                    Circle()
                        .fill(Color("SuccessAccent"))
                        .frame(width: 24, height: 24)
                }
                .scaleEffect(animateContent ? 1.0 : 0.8)
                .opacity(animateContent ? 1.0 : 0.0)
                .padding(.bottom, 20)
                
                VStack(spacing: 16) {
                    Text("Short Neon Trials")
                        .font(.system(size: 32, weight: .bold))
                        .foregroundColor(Color("TextPrimary"))
                        .multilineTextAlignment(.center)
                    
                    Text("Sharpen your focus through quick arcade challenges designed to train reaction and decision-making")
                        .font(.system(size: 17))
                        .foregroundColor(Color("TextSecondary"))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 32)
                }
                .opacity(animateContent ? 1.0 : 0.0)
                .offset(y: animateContent ? 0 : 20)
                
                Spacer()
            }
            .frame(maxWidth: .infinity)
        }
        .onAppear {
            withAnimation(.spring(response: 0.8, dampingFraction: 0.7).delay(0.2)) {
                animateContent = true
            }
        }
    }
}

struct OnboardingPage2: View {
    @State private var animateContent = false
    
    var body: some View {
        ScrollView {
            VStack(spacing: 32) {
                Spacer()
                    .frame(height: 60)
                
                // Illustration
                HStack(spacing: 20) {
                    ForEach(0..<3) { index in
                        RoundedRectangle(cornerRadius: 16)
                            .fill(
                                LinearGradient(
                                    colors: [
                                        Color("CardBackground"),
                                        Color("PrimaryBackground")
                                    ],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .overlay(
                                RoundedRectangle(cornerRadius: 16)
                                    .stroke(Color("PrimaryAccent"), lineWidth: 2)
                            )
                            .frame(width: 80, height: 100)
                            .scaleEffect(animateContent ? 1.0 : 0.8)
                            .opacity(animateContent ? 1.0 : 0.0)
                            .animation(.spring(response: 0.6, dampingFraction: 0.7).delay(Double(index) * 0.1), value: animateContent)
                    }
                }
                .padding(.bottom, 20)
                
                VStack(spacing: 16) {
                    Text("Multiple Mini-Games")
                        .font(.system(size: 32, weight: .bold))
                        .foregroundColor(Color("TextPrimary"))
                        .multilineTextAlignment(.center)
                    
                    Text("Experience a variety of fast-paced challenges. Build streaks by completing runs and improving your scores")
                        .font(.system(size: 17))
                        .foregroundColor(Color("TextSecondary"))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 32)
                }
                .opacity(animateContent ? 1.0 : 0.0)
                .offset(y: animateContent ? 0 : 20)
                
                Spacer()
            }
            .frame(maxWidth: .infinity)
        }
        .onAppear {
            withAnimation(.spring(response: 0.8, dampingFraction: 0.7).delay(0.2)) {
                animateContent = true
            }
        }
    }
}

struct OnboardingPage3: View {
    @State private var animateContent = false
    @StateObject private var dataManager = DataManager.shared
    
    var body: some View {
        ScrollView {
            VStack(spacing: 32) {
                Spacer()
                    .frame(height: 60)
                
                // Illustration
                HStack(spacing: 16) {
                    ForEach(0..<3) { index in
                        ZStack {
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color("CardBackground"))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(
                                            index == 0 ? Color("SuccessAccent") :
                                            index == 1 ? Color("PrimaryAccent") :
                                            Color("SecondaryAccent"),
                                            lineWidth: 2
                                        )
                                )
                                .frame(width: 70, height: 70)
                            
                            Image(systemName: index == 0 ? "star.fill" : (index == 1 ? "diamond.fill" : "hexagon.fill"))
                                .font(.system(size: 30))
                                .foregroundColor(
                                    index == 0 ? Color("SuccessAccent") :
                                    index == 1 ? Color("PrimaryAccent") :
                                    Color("SecondaryAccent")
                                )
                        }
                        .scaleEffect(animateContent ? 1.0 : 0.8)
                        .opacity(animateContent ? 1.0 : 0.0)
                        .animation(.spring(response: 0.6, dampingFraction: 0.7).delay(Double(index) * 0.15), value: animateContent)
                    }
                }
                .padding(.bottom, 20)
                
                VStack(spacing: 16) {
                    Text("Unlock Rewards")
                        .font(.system(size: 32, weight: .bold))
                        .foregroundColor(Color("TextPrimary"))
                        .multilineTextAlignment(.center)
                    
                    Text("Collect neon badges, focus shards and streak emblems as you progress through the arena")
                        .font(.system(size: 17))
                        .foregroundColor(Color("TextSecondary"))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 32)
                }
                .opacity(animateContent ? 1.0 : 0.0)
                .offset(y: animateContent ? 0 : 20)
                
                Button(action: {
                    withAnimation {
                        dataManager.completeOnboarding()
                    }
                }) {
                    Text("Enter the Arena")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(Color("TextPrimary"))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(
                            RoundedRectangle(cornerRadius: 16)
                                .fill(Color("PrimaryAccent"))
                                .shadow(color: Color("PrimaryAccent").opacity(0.4), radius: 10, x: 0, y: 4)
                        )
                }
                .padding(.horizontal, 32)
                .padding(.top, 20)
                .opacity(animateContent ? 1.0 : 0.0)
                
                Spacer()
            }
            .frame(maxWidth: .infinity)
        }
        .onAppear {
            withAnimation(.spring(response: 0.8, dampingFraction: 0.7).delay(0.2)) {
                animateContent = true
            }
        }
    }
}

