# Firebase SDK Integration Guide

## What's Been Updated

Your PrayUP app now includes full Firebase SDK integration with the following services:

### 1. Firebase Core
- **File**: `FirebaseConfig.swift`
- **Features**: App initialization, service configuration
- **Status**: ✅ Implemented

### 2. Firebase Authentication  
- **File**: `FirebaseAuthService.swift`
- **Features**: Email/password sign up, sign in, sign out
- **Status**: ✅ Implemented

### 3. Cloud Firestore
- **File**: `FirestoreService.swift`  
- **Features**: Prayer CRUD, user profiles, real-time sync
- **Status**: ✅ Implemented

### 4. Firebase Analytics
- **File**: `Analytics.swift`
- **Features**: Event tracking, user properties
- **Status**: ✅ Implemented

### 5. Firebase Crashlytics
- **File**: `FirebaseConfig.swift`
- **Features**: Crash reporting (auto-configured)
- **Status**: ✅ Implemented

## Firebase Packages Added

Make sure these Firebase products are added in Xcode:

```
- FirebaseCore (required)
- FirebaseAuth  
- FirebaseFirestore
- FirebaseAnalytics
- FirebaseCrashlytics
```

## Next Steps

1. **Add your GoogleService-Info.plist file** to your Xcode project
2. **Configure Firestore security rules** in the Firebase Console
3. **Set up Authentication providers** if needed
4. **Test the integration** with debug logging enabled

## Usage Examples

### Authentication
```swift
// Access via environment
@Environment(ServiceEnvironment.self) private var services

// Sign up
try await services.firebaseAuth.signUp(email: "user@example.com", password: "password")

// Sign in  
try await services.firebaseAuth.signIn(email: "user@example.com", password: "password")

// Sign out
try services.firebaseAuth.signOut()
```

### Firestore Operations
```swift
// Post a prayer
try await services.firestoreService.postPrayer(prayer, userId: user.id)

// Fetch prayers
let prayers = try await services.firestoreService.fetchPrayers()

// Sync user profile
try await services.firestoreService.syncUserProfile(user)
```

### Analytics
```swift
// Track events (automatically uses Firebase Analytics)
Analytics.track(event: .prayerPosted, properties: ["character_count": 150])

// Set user properties
Analytics.identify(userId: user.id.uuidString, traits: user.userAttributes)
```

## Debug Information

- Debug logging is enabled in DEBUG builds
- Check the Xcode console for Firebase initialization and operation logs
- All services respect the feature flags in `FirebaseConfig.swift`

## Security Notes

- Make sure to configure Firestore security rules for your data protection needs
- User authentication is required for most Firestore operations
- Analytics data follows Firebase's privacy guidelines

Your app is now fully integrated with Firebase! 🎉