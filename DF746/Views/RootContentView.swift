//
//  RootContentView.swift
//  DF746
//

import SwiftUI

struct RootContentView: View {
    @StateObject private var dataManager = DataManager.shared
    
    var body: some View {
        if dataManager.hasCompletedOnboarding {
            ArenaHubView()
        } else {
            OnboardingView()
        }
    }
}

