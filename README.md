# Neon Focus Streak Arena

A SwiftUI iOS application focused on training focus, reaction, and decision-making through short neon arcade challenges.

## Overview

Neon Focus Streak Arena is a mini-games hub that combines multiple fast-paced arcade challenges into a cohesive focus-training experience. Users can play individual games or complete "Focus Runs" that chain multiple games together, earning rewards and building streaks along the way.

## Features

### 🎮 Three Mini-Games

1. **Pulse Timing Dash** - Tap with precise timing as a glowing indicator passes through target zones. Build combos for higher scores.

2. **Pattern Glow Repeat** - Watch and memorize sequences of glowing tiles, then repeat them in the correct order. Sequences get progressively longer.

3. **Swipe Zone Reaction** - React quickly by swiping in the direction shown on screen before time runs out. Speed increases with your score.

**Game Controls:**
- **Exit** - Return to the previous screen (with confirmation)
- **Pause/Resume** - Pause and resume gameplay
- **Stop** - End the current game and save your score

**Difficulty Levels:**
- **Easy** - Relaxed pace, more time, more lives (1.0x score multiplier)
- **Medium** - Balanced challenge for focused play (1.5x score multiplier)
- **Hard** - Maximum speed, less time, fewer lives (2.0x score multiplier)

### 🎯 Game Modes

- **Individual Games** - Practice any mini-game with adjustable difficulty and try to beat your best score
- **Focus Runs** - Play all three games in sequence (Medium difficulty) for a combined score and rewards

### ⚙️ Difficulty System

Each mini-game can be played at three different difficulty levels:

**Easy:**
- Pulse Timing: Slower indicator (45 seconds)
- Pattern Glow: Shorter sequences starting at 2 tiles, slower display
- Swipe Zone: More time per swipe (3 seconds), 5 lives
- Score multiplier: 1.0x

**Medium:**
- Pulse Timing: Normal speed (35 seconds)
- Pattern Glow: Medium sequences starting at 3 tiles
- Swipe Zone: Standard time (2 seconds), 3 lives
- Score multiplier: 1.5x

**Hard:**
- Pulse Timing: Fast indicator (25 seconds)
- Pattern Glow: Longer sequences starting at 4 tiles, faster display
- Swipe Zone: Quick reactions needed (1.5 seconds), 2 lives
- Score multiplier: 2.0x

### 🏆 Progression System

- **Day Streaks** - Maintain daily play streaks
- **Rewards** - Unlock neon badges, focus shards, and streak emblems
- **Statistics** - Track your total runs, best scores, and average performance
- **Best Scores** - Individual and combined high scores are saved

### 📱 Screens

1. **Onboarding** - Three-page introduction with animations
2. **Arena Hub** - Main menu with game cards and streak information
3. **Game Detail** - Individual game information, scores, and play button
4. **Active Game Screens** - Fully interactive gameplay for each mini-game
5. **Game Summary** - Score breakdown after individual games
6. **Run Results** - Comprehensive summary after completing a Focus Run
7. **Rewards Collection** - View unlocked and locked rewards
8. **Statistics & Settings** - View stats and reset progress

## Technical Details

### Requirements

- iOS 16.0+
- Xcode 15.0+
- Swift 5.0+

### Architecture

- **MVVM Pattern** - Clean separation between views, view models, and models
- **Local Data Persistence** - UserDefaults for scores, streaks, and progress
- **No Dependencies** - Pure SwiftUI, no third-party libraries
- **No Networking** - Completely offline application

### Project Structure

```
DF746/
├── Assets.xcassets/           # Color assets and app icons
│   ├── PrimaryBackground.colorset/
│   ├── PrimaryAccent.colorset/
│   ├── SecondaryAccent.colorset/
│   └── ... (9 named colors total)
├── Models/
│   ├── GameType.swift         # Game type enum
│   ├── GameScore.swift        # Score model
│   ├── Reward.swift           # Reward system
│   ├── SessionResult.swift    # Session results
│   └── DifficultyLevel.swift  # Difficulty levels
├── Services/
│   └── DataManager.swift      # Data persistence and management
├── Views/
│   ├── RootContentView.swift  # Root view (entry point)
│   ├── OnboardingView.swift   # Onboarding flow
│   ├── ArenaHubView.swift     # Main hub
│   ├── GameDetailView.swift   # Game details
│   ├── GameSummaryView.swift  # Individual game results
│   ├── FocusRunView.swift     # Multi-game session
│   ├── RunResultsView.swift   # Session results
│   ├── RewardsView.swift      # Rewards collection
│   ├── SettingsStatsView.swift # Stats and settings
│   └── Games/
│       ├── PulseTimingGameView.swift
│       ├── PatternGlowGameView.swift
│       └── SwipeZoneGameView.swift
├── ContentView.swift          # SwiftUI entry wrapper
└── DF746App.swift             # App definition
```

### Color System

The app uses a neon sports aesthetic with a deep blue background and vibrant accent colors:

- **PrimaryBackground** - #003091 (Deep night blue)
- **PrimaryAccent** - #FF6B1A (Vivid warm orange)
- **SecondaryAccent** - #E6335D (Neon coral/pink)
- **CardBackground** - #051642 (Slightly lighter blue)
- **SoftBackground** - #02071A (Very dark blue-black)
- **TextPrimary** - #F9FAFF (Almost white)
- **TextSecondary** - #A7B4D9 (Soft desaturated blue-gray)
- **SuccessAccent** - #00C8A8 (Teal)
- **WarningAccent** - #FFC857 (Amber)

All colors are defined in Assets.xcassets and referenced by name throughout the code.

### Design Principles

1. **Consistent Visual Language** - Uniform corner radii, spacing, and padding
2. **Rich Backgrounds** - Gradients and glows instead of flat colors
3. **Smooth Animations** - Spring animations for interactions
4. **Responsive Layout** - Adapts to different iPhone sizes using ScrollView and GeometryReader
5. **Clear Feedback** - Visual and animated feedback for all user actions
6. **Complete Game Control** - All games include pause, stop, and exit functionality

### Data Persistence

All data is stored locally using UserDefaults and updates in real-time:
- Best scores per game
- Last scores per game
- Session history (last 50 sessions)
- Unlocked rewards
- Current day streak
- Last play date
- Total runs completed

**Real-time Statistics:** All views use `@ObservedObject` to observe the singleton `DataManager`, ensuring statistics update immediately across all screens without requiring app restart or screen refresh.

### Reward System

Rewards unlock automatically based on achievements:
- **Total Score** - Unlock badges by reaching cumulative score milestones
- **Run Count** - Unlock rewards by completing a certain number of runs
- **Day Streak** - Unlock emblems by maintaining consecutive daily play
- **Specific Game Score** - Unlock rewards by achieving high scores in any game

## Building and Running

1. Open `DF746.xcodeproj` in Xcode
2. Select an iPhone simulator (iPhone 15 recommended)
3. Press Cmd+R to build and run

No additional configuration or setup is required.

## App Store Compliance

This app:
- ✅ Contains no gambling or real money mechanics
- ✅ Does not use slot or betting terminology
- ✅ Requires no permissions (location, camera, notifications, etc.)
- ✅ Has no user accounts or social features
- ✅ Contains no in-app purchases or ads
- ✅ Works completely offline
- ✅ Uses abstract rewards (badges, shards, emblems) instead of currency

## Future Enhancements (Not Implemented)

Possible future features:
- Additional mini-games
- Difficulty levels for each game
- Custom themes
- Achievement system
- iCloud sync
- Game Center integration

## License

This is a demonstration project created for educational purposes.

---

**Created with SwiftUI for iOS 16+**

