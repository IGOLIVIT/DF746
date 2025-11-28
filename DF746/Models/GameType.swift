//
//  GameType.swift
//  DF746
//

import Foundation

enum GameType: String, CaseIterable, Codable {
    case pulseTiming = "pulse_timing"
    case patternGlow = "pattern_glow"
    case swipeZone = "swipe_zone"
    
    var displayName: String {
        switch self {
        case .pulseTiming: return "Pulse Timing Dash"
        case .patternGlow: return "Pattern Glow Repeat"
        case .swipeZone: return "Swipe Zone Reaction"
        }
    }
    
    var description: String {
        switch self {
        case .pulseTiming: return "Tap with perfect timing as the indicator moves"
        case .patternGlow: return "Remember and repeat the glowing pattern"
        case .swipeZone: return "React fast with directional swipes"
        }
    }
    
    var howItWorks: String {
        switch self {
        case .pulseTiming:
            return "Watch the glowing indicator move across the bar. Tap when it enters a target zone for maximum points. Perfect timing builds your combo multiplier!"
        case .patternGlow:
            return "Watch carefully as tiles light up in sequence. When the pattern ends, tap the tiles in the exact same order. Sequences get longer as you succeed!"
        case .swipeZone:
            return "Arrows will appear on screen. Swipe in the matching direction before time runs out. Speed increases as your score grows!"
        }
    }
    
    var difficulty: String {
        switch self {
        case .pulseTiming: return "Medium"
        case .patternGlow: return "Medium"
        case .swipeZone: return "Hard"
        }
    }
}

