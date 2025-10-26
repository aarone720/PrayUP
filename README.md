# 🙏 PrayUP - Community Prayer App

A beautiful, modern iOS app for sharing prayers, supporting others through prayer (boosts), and building a compassionate spiritual community.

## Overview

PrayUP is a Twitter-like social prayer app that allows users to post prayers, boost prayers from their community, and repray alongside others. The app includes a freemium model with premium features for boosting prayers to the top of feeds.

## Features

### Core Features
- **📖 Share Prayers** - Post heartfelt prayers to the community
- **⬆️ Boost Prayers** - Uplift prayers you want to support (free)
- **🙏 Repray** - Let others know you're praying alongside them
- **👥 Community Feed** - Discover and interact with prayers
- **⭐ Premium Boost** - Paid feature to push prayers to top of feeds

### Personalization
- **5-Step Onboarding** - Spiritual background, interests, notifications
- **Prayer Focus Areas** - Choose what matters to you
- **Theme Customization** - Light/dark/system theme support
- **User Settings** - Manage profile and preferences

### Architecture Highlights
- **Offline-First** - Local-first with SwiftData persistence
- **Cloud Sync** - Firebase real-time synchronization (setup guide included)
- **Modern SwiftUI** - @Observable, @Bindable, NavigationStack
- **Premium Model** - Freemium subscription with in-app purchases
- **Analytics Ready** - Event tracking for engagement insights

## Project Structure

```
PrayUP/
├── PrayUP/
│   ├── App/
│   │   ├── PrayUPApp.swift       # App entry point & Firebase init
│   │   ├── RootView.swift        # Root navigation logic
│   │   └── Router.swift          # Navigation routing
│   │
│   ├── Persistence/
│   │   ├── User.swift            # User profile & preferences
│   │   └── Prayer.swift          # Prayer model
│   │
│   ├── Features/
│   │   ├── Onboarding/           # 5-step onboarding flow
│   │   ├── Main/                 # Prayer feed (main feature)
│   │   │   ├── MainView.swift
│   │   │   └── PrayerCreationView.swift
│   │   ├── Premium/              # Upgrade & subscription
│   │   └── UserSettings/         # Profile management
│   │
│   ├── Services/
│   │   ├── NetworkClient.swift
│   │   ├── FeatureServices/
│   │   │   ├── PremiumService.swift
│   │   │   ├── FirestoreService.swift    # Cloud sync
│   │   │   ├── FirebaseAuthService.swift # Authentication
│   │   │   └── ExampleService.swift
│   │   └── Analytics/
│   │       └── Analytics.swift
│   │
│   ├── Shared/
│   │   ├── Components/
│   │   │   ├── PrayerCard.swift  # Prayer display
│   │   │   ├── PrimaryButton.swift
│   │   │   └── (other reusable components)
│   │   ├── Theme.swift           # Design tokens
│   │   ├── Styles/
│   │   └── Extensions.swift
│   │
│   └── Configuration/
│       ├── AppConfig.swift
│       └── FirebaseConfig.swift  # Firebase setup
│
├── project.yml                   # XcodeGen project spec
├── .gitignore
├── FIREBASE_SETUP.md            # Firebase integration guide
├── GITHUB_SETUP.md              # GitHub setup instructions
├── CLAUDE.md                    # Architecture guidelines
└── README.md                    # This file
```

## Getting Started

### Quick Start (5 minutes)

1. **Clone & Open:**
   ```bash
   git clone https://github.com/YOUR_USERNAME/PrayUP.git
   open PrayUP/PrayUP.xcodeproj
   ```

2. **Run in Simulator:**
   - Select iPhone 15 simulator
   - Press Cmd+R

3. **Explore:**
   - Complete onboarding (spiritual background, prayer focus areas)
   - Post a prayer
   - Boost/repray prayers
   - Check Settings

### Integration Setup

#### Firebase (Optional but Recommended)

Follow [FIREBASE_SETUP.md](FIREBASE_SETUP.md) to:
- Create Firebase project
- Download `GoogleService-Info.plist`
- Add Firebase to Xcode
- Enable Firestore, Auth, Analytics

#### GitHub

Follow [GITHUB_SETUP.md](GITHUB_SETUP.md) to:
- Initialize git repository
- Create GitHub repository
- Push your code

### Key Customization Points

#### 1. Onboarding Fields
Customize in `Persistence/User.swift`:

```swift
// Update spiritual background options
static let spiritualBackgroundOptions = [
  "Christian",
  "Muslim",
  // Add more...
]

// Update prayer focus areas
static let prayerFocusAreaOptions = [
  Interest("Health & Wellness", icon: "heart.fill"),
  // Add more areas...
]
```

#### 2. Theme
Customize in `Shared/Theme.swift`:

```swift
enum Colors {
  static let primary = Color.accentColor // Your brand color
  // Customize other colors
}
```

#### 3. Analytics
Connect your provider in `Services/Analytics/Analytics.swift`:

```swift
static func track(event: AnalyticsEvent, properties: [String: Any]? = nil) {
  // Connect to Mixpanel, Amplitude, etc.
  // FirebaseAnalytics.track(event: event.rawValue)
}
```

## Common Tasks

### Adding a new feature
1. Create a new folder in `Features/`
2. Add views and logic specific to that feature
3. Register navigation routes in `App/Router.swift`
4. Update Analytics.swift with new events

### Customizing onboarding
1. Update options in `Persistence/User.swift`
   - Add to `spiritualBackgroundOptions`
   - Add to `prayerFocusAreaOptions`
2. Modify steps in `Features/Onboarding/OnboardingView.swift`
3. Update `totalSteps` count
4. Update `trackStepCompletion()` and `trackStepView()`

### Adding prayer filters
1. Update `MainView.swift` to add filter logic
2. Update `@Query` to filter based on focus areas
3. Add filter UI buttons to the feed

### Modifying the User model
1. Edit `Persistence/User.swift`
2. Add new @Model properties
3. Update initializer with new parameters
4. SwiftData handles migrations automatically

### Connecting to Firebase
1. Follow [FIREBASE_SETUP.md](FIREBASE_SETUP.md)
2. Uncomment Firebase imports in files
3. Implement actual Firestore calls (marked with TODO comments)
4. Test sync by posting prayers