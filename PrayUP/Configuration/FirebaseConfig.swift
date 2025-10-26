import Foundation
import FirebaseCore

/// Firebase configuration and initialization.
///
/// ## Purpose
/// Centralizes Firebase setup and initialization for the app.
///
/// ## Include
/// - Firebase initialization
/// - Configuration constants
/// - Feature flags for Firebase services
///
/// ## Don't Include
/// - Business logic
/// - API credentials (use GoogleService-Info.plist)
///
/// ## Lifecycle & Usage
/// Called once during app startup in PrayUPApp.
///
struct FirebaseConfig {
  /// Initialize Firebase services
  static func initialize() {
    #if DEBUG
    print("[Firebase] Initializing Firebase...")
    #endif
    
    // Configure Firebase
    FirebaseApp.configure()
    
    #if DEBUG
    print("[Firebase] Firebase initialized successfully")
    #endif
  }
}
