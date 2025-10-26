# 🚀 PrayUP Quick Reference Guide

Keep this handy for common development tasks!

## File Locations Cheat Sheet

| Feature | File | Purpose |
|---------|------|---------|
| Prayer Data | `Persistence/Prayer.swift` | Prayer model definition |
| User Data | `Persistence/User.swift` | User profile & preferences |
| Prayer Feed | `Features/Main/MainView.swift` | Main app screen |
| Post Prayer | `Features/Main/PrayerCreationView.swift` | Prayer creation UI |
| Onboarding | `Features/Onboarding/OnboardingView.swift` | 5-step setup flow |
| Premium Screen | `Features/Premium/PremiumUpgradeView.swift` | Subscription UI |
| Settings | `Features/UserSettings/UserSettingsView.swift` | User profile mgmt |
| Styling | `Shared/Theme.swift` | Colors & fonts |
| Analytics | `Services/Analytics/Analytics.swift` | Event tracking |
| Firebase | `Configuration/FirebaseConfig.swift` | Firebase setup |

## Common Code Snippets

### Post a Prayer
```swift
let prayer = Prayer(
  authorId: user.id,
  authorName: user.displayName ?? "Anonymous",
  content: "Your prayer text here"
)
modelContext.insert(prayer)
try? modelContext.save()
```

### Boost a Prayer
```swift
if prayer.hasBeenBoostedBy(user.id) {
  prayer.removeBoost(from: user.id)
} else {
  prayer.addBoost(from: user.id)
}
try? modelContext.save()
```

### Track Analytics
```swift
Analytics.track(event: .prayerPosted, properties: [
  "character_count": content.count,
  "total_prayers": user.totalPrayersPosted
])
```

### Update User Profile
```swift
user.displayName = "New Name"
user.spiritualBackground = "Christian"
user.prayerFocusAreas = ["Health", "Family"]
try? modelContext.save()
```

## Customization Quick Edits

### Add Prayer Focus Area
**File:** `Persistence/User.swift`
```swift
static let prayerFocusAreaOptions = [
  // ... existing options
  Interest("New Area", icon: "icon.name"), // Add this
]
```

### Add Spiritual Background
**File:** `Persistence/User.swift`
```swift
static let spiritualBackgroundOptions = [
  // ... existing options
  "New Tradition", // Add this
]
```

### Change Brand Color
**File:** `Shared/Theme.swift`
```swift
static let primary = Color.blue // Change this
```

### Change App Name in Toolbar
**File:** `Features/Main/MainView.swift`
```swift
Text("Your App Name") // Change this
```

### Add New Analytics Event
**File:** `Services/Analytics/Analytics.swift`
```swift
case myNewEvent = "My New Event" // Add to enum
```

## Building & Running

### Open Project
```bash
open /Users/Aaron/Documents/Supervibes/PrayUP/PrayUP.xcodeproj
```

### Build for Simulator
```bash
xcodebuild -scheme PrayUP -destination 'platform=iOS Simulator,name=iPhone 15'
```

### Clean Build
```bash
xcodebuild clean -scheme PrayUP
xcodebuild -scheme PrayUP
```

### Delete DerivedData
```bash
rm -rf ~/Library/Developer/Xcode/DerivedData
```

## Git Quick Commands

### Initial Setup
```bash
cd /Users/Aaron/Documents/Supervibes/PrayUP
git init
git config user.name "Your Name"
git config user.email "your@email.com"
```

### Daily Workflow
```bash
# Check what changed
git status

# Stage all changes
git add .

# Commit
git commit -m "feat: add new feature"

# Push
git push
```

### Create Feature Branch
```bash
git checkout -b feature/my-feature
# Make changes
git add .
git commit -m "feat: add my feature"
git push -u origin feature/my-feature
```

## Firebase Setup Checklist

- [ ] Create Firebase project
- [ ] Create iOS app in Firebase
- [ ] Download GoogleService-Info.plist
- [ ] Add to Xcode (not to git!)
- [ ] Add Firebase SDK via SPM
- [ ] Uncomment Firebase imports
- [ ] Initialize in PrayUPApp.swift
- [ ] Enable Firestore
- [ ] Enable Authentication
- [ ] Enable Analytics
- [ ] Test sync

## Testing Checklist

- [ ] Run in simulator
- [ ] Complete onboarding flow
- [ ] Post a prayer
- [ ] Boost a prayer
- [ ] Repray a prayer
- [ ] Check user settings
- [ ] Check analytics events
- [ ] Test theme switching
- [ ] Test different text lengths

## Deployment Checklist

- [ ] Update version in `project.yml`
- [ ] All tests passing
- [ ] No console warnings/errors
- [ ] Tested on real device
- [ ] GitHub repo up to date
- [ ] Firebase production rules set
- [ ] Analytics implemented
- [ ] Privacy policy written
- [ ] Screenshots prepared
- [ ] App description written

## Environment Setup

### Required
- Xcode 15+
- macOS 12+
- iOS 18+ deployment target
- Apple Developer Account

### Optional
- GitHub account (for version control)
- Firebase account (for backend)
- App Store Connect account (for deployment)

## Key Keyboard Shortcuts

| Shortcut | Action |
|----------|--------|
| Cmd+B | Build |
| Cmd+R | Build & Run |
| Cmd+U | Run Tests |
| Cmd+Shift+K | Clean Build Folder |
| Cmd+. | Stop Build |
| Cmd+, | Open Preferences |
| Cmd+Shift+Y | Toggle Debug Area |
| Cmd+Option+P | Resume Program |

## Preview Shortcuts

### Update Previews
```swift
#Preview {
  MyView()
    .modelContainer(for: Prayer.self, inMemory: true)
    .environment(Router())
}
```

### Preview Multiple Devices
```swift
#Preview("iPhone 15") {
  MyView()
}

#Preview("iPhone 15 Pro Max") {
  MyView()
}
```

## Common Error Solutions

| Error | Solution |
|-------|----------|
| "Module not found" | Delete DerivedData & restart Xcode |
| "Permission denied" | Check Firebase rules in Console |
| "View refresh issues" | Use `.id()` on list items |
| "Data not saving" | Check `try? modelContext.save()` |
| "Xcode hangs" | Kill Xcode: `killall Xcode` |
| "Git permission denied" | Set up SSH key or use HTTPS |

## Resources

- **Documentation**: Check `README.md`, `FIREBASE_SETUP.md`, `GITHUB_SETUP.md`
- **Architecture**: Read `CLAUDE.md` for guidelines
- **SwiftUI**: [Apple's SwiftUI docs](https://developer.apple.com/xcode/swiftui/)
- **Firebase**: [firebase.google.com/docs](https://firebase.google.com/docs)
- **Git**: [git-scm.com/docs](https://git-scm.com/docs)

## Support

1. Check relevant documentation file first
2. Review TODO comments in code
3. Search GitHub issues
4. Check Firebase Console for errors
5. Review Xcode build logs

---

**Pro Tip:** Bookmark this document for quick reference during development! 📌
