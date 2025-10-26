# Firebase Setup Guide for PrayUP

This guide walks you through setting up Firebase for the PrayUP app.

## Prerequisites

- Apple Developer Account
- Firebase Account (free tier available at [firebase.google.com](https://firebase.google.com))
- Xcode 15+
- CocoaPods or SPM (we'll use SPM)

## Step 1: Create a Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com)
2. Click "Add project"
3. Name it "PrayUP" (or your preferred name)
4. Accept Firebase terms and click "Create project"
5. Wait for project creation to complete

## Step 2: Register iOS App in Firebase

1. In the Firebase Console, click the iOS icon
2. Enter your Bundle ID: `com.supervibes.PrayUP`
3. Click "Register app"
4. **Download GoogleService-Info.plist** - Save this file (don't commit to git!)
5. Follow the next steps but skip the CocoaPods/SPM setup (we'll do it manually)

## Step 3: Add GoogleService-Info.plist to Xcode

1. In Xcode, right-click your project
2. Select "Add Files to PrayUP"
3. Navigate to and select the downloaded `GoogleService-Info.plist`
4. Make sure "Copy items if needed" is checked
5. Add it to the "PrayUP" target
6. **IMPORTANT:** Add to `.gitignore` to prevent committing secrets

## Step 4: Add Firebase via SPM

1. In Xcode, go to **File > Add Packages**
2. Enter: `https://github.com/firebase/firebase-ios-sdk.git`
3. Select version: `10.0.0` or later
4. Click "Add Package"
5. Select these Firebase products:
   - [ ] FirebaseCore
   - [ ] FirebaseAuth
   - [ ] FirebaseFirestore
   - [ ] FirebaseAnalytics
   - [ ] FirebaseCrashlytics
6. Click "Add to PrayUP" target
7. Click "Add Package"

## Step 5: Initialize Firebase in PrayUPApp

Add Firebase initialization to `PrayUPApp.swift`:

```swift
import SwiftUI
import SwiftData
import FirebaseCore

@main
struct PrayUPApp: App {
  init() {
    FirebaseApp.configure()
  }
  
  // ... rest of your code
}
```

## Step 6: Enable Firestore in Firebase Console

1. In Firebase Console, go to **Firestore Database**
2. Click "Create database"
3. Start in **test mode** (for development)
4. Choose a location (e.g., us-central1)
5. Click "Enable"

### Firestore Test Mode Rules

For development, use these rules:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if request.auth != null;
    }
  }
}
```

**⚠️ Important:** Update these rules before deploying to production!

## Step 7: Enable Firebase Authentication

1. In Firebase Console, go to **Authentication**
2. Click "Get started"
3. Enable **Email/Password** under Sign-in methods
4. Enable **Anonymous** (optional, for testing)

## Step 8: Enable Firebase Analytics

1. In Firebase Console, go to **Analytics**
2. Click "Get started" 
3. Analytics will automatically collect basic events

## Step 9: Set Up GitHub Integration (Optional)

### Initialize Git Repository

```bash
cd /Users/Aaron/Documents/Supervibes/PrayUP
git init
git config user.name "Your Name"
git config user.email "your.email@example.com"
git add .
git commit -m "Initial commit: PrayUP prayer app with Firebase setup"
```

### Push to GitHub

1. Create a new repository on [GitHub.com](https://github.com/new)
2. Name it `PrayUP`
3. Run these commands:

```bash
git remote add origin https://github.com/YOUR_USERNAME/PrayUP.git
git branch -M main
git push -u origin main
```

## Step 10: Configure Environment

Add these to your `.env` file (if using environment variables):

```env
FIREBASE_PROJECT_ID=your-project-id
FIREBASE_STORAGE_BUCKET=your-storage-bucket
FIREBASE_API_KEY=your-api-key
```

## Next Steps

### Implement Firestore Operations

The following services are ready for implementation:

1. **FirestoreService** - Prayer CRUD and real-time sync
2. **FirebaseAuthService** - User authentication
3. Both have TODO comments showing where to add actual SDK calls

### Test Firebase

1. Run the app in the simulator
2. Try posting a prayer (it will save locally)
3. Check Firebase Console > Firestore to see data sync progress

### Production Setup

Before deploying to App Store:

1. Update Firestore security rules
2. Enable Firebase Authentication methods you need
3. Configure Firebase Crashlytics
4. Set up Firebase Cloud Functions for server-side logic
5. Review all Firebase pricing and usage

## Common Issues

### GoogleService-Info.plist not found
- Make sure it's added to the correct target
- Verify the file exists in Finder

### Firebase module not found
- Run `File > Packages > Reset Package Caches`
- Delete DerivedData: `rm -rf ~/Library/Developer/Xcode/DerivedData`
- Rebuild the project

### Firestore permission denied
- Check your Firestore rules
- Verify user is authenticated (if rules require it)
- Check Firebase Console > Usage for errors

## Security Considerations

1. **Never commit GoogleService-Info.plist** - It's already in .gitignore
2. **Update Firestore rules before production** - Current rules allow all authenticated reads/writes
3. **Use Firebase Security Rules** - Don't rely only on client-side checks
4. **Enable App Check** - Prevents API abuse

## Resources

- [Firebase Documentation](https://firebase.google.com/docs)
- [Firestore Documentation](https://firebase.google.com/docs/firestore)
- [Firebase iOS SDK](https://github.com/firebase/firebase-ios-sdk)
- [Firebase Security Rules](https://firebase.google.com/docs/rules)

## Support

For Firebase issues:
1. Check [Firebase Status Dashboard](https://status.firebase.google.com)
2. Review [Firebase Console Logs](https://console.firebase.google.com)
3. Check Xcode console for Firebase debug messages
