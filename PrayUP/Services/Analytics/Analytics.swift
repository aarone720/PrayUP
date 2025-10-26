import Foundation
import FirebaseAnalytics

/// Analytics service for tracking user events and properties.
///
/// ## Purpose
/// Single entry point for analytics events/traits. Uses Firebase Analytics for cloud tracking.
///
/// ## Include
/// - Event keys/enums
/// - Firebase Analytics integration
/// - User identification and properties
///
/// ## Don't Include
/// - PII bundling
/// - Blocking work
/// - Feature-specific business logic
///
/// ## Lifecycle & Usage
/// Called by views upon user actions. Events are sent to Firebase Analytics.
///
struct Analytics {
  // MARK: - Events

  /// Track an analytics event
  /// - Parameters:
  ///   - event: The event name
  ///   - properties: Optional event properties
  static func track(event: AnalyticsEvent, properties: [String: Any]? = nil) {
    guard AppConfig.analyticsEnabled else { return }

    if AppConfig.debugLoggingEnabled {
      print("[Analytics] Event: \(event.rawValue), Properties: \(properties ?? [:])")
    }

    // Convert properties to Firebase format if provided
    var analyticsProperties: [String: Any] = [:]
    if let properties = properties {
      for (key, value) in properties {
        switch value {
        case let stringValue as String:
          analyticsProperties[key] = stringValue
        case let intValue as Int:
          analyticsProperties[key] = intValue
        case let doubleValue as Double:
          analyticsProperties[key] = doubleValue
        case let boolValue as Bool:
          analyticsProperties[key] = boolValue ? "true" : "false"
        default:
          analyticsProperties[key] = String(describing: value)
        }
      }
    }

    // Send to Firebase Analytics
    FirebaseAnalytics.Analytics.logEvent(event.firebaseEventName, parameters: analyticsProperties)
  }

  /// Identify the current user
  /// - Parameters:
  ///   - userId: The unique user identifier
  ///   - traits: Optional user traits/properties
  static func identify(userId: String, traits: [String: Any]? = nil) {
    guard AppConfig.analyticsEnabled else { return }

    if AppConfig.debugLoggingEnabled {
      print("[Analytics] Identify: \(userId), Traits: \(traits ?? [:])")
    }

    // Set user ID in Firebase Analytics
    FirebaseAnalytics.Analytics.setUserID(userId)
    
    // Set user properties if provided
    if let traits = traits {
      setUserProperties(traits)
    }
  }

  /// Set user properties
  /// - Parameter properties: User properties to set
  static func setUserProperties(_ properties: [String: Any]) {
    guard AppConfig.analyticsEnabled else { return }

    if AppConfig.debugLoggingEnabled {
      print("[Analytics] Set User Properties: \(properties)")
    }

    // Set user properties in Firebase Analytics
    for (key, value) in properties {
      let propertyValue: String
      
      switch value {
      case let stringValue as String:
        propertyValue = stringValue
      case let intValue as Int:
        propertyValue = String(intValue)
      case let doubleValue as Double:
        propertyValue = String(doubleValue)
      case let boolValue as Bool:
        propertyValue = boolValue ? "true" : "false"
      default:
        propertyValue = String(describing: value)
      }
      
      FirebaseAnalytics.Analytics.setUserProperty(propertyValue, forName: key)
    }
  }

  /// Reset analytics (clear user identity and data)
  static func reset() {
    if AppConfig.debugLoggingEnabled {
      print("[Analytics] Reset: Clearing all analytics data")
    }

    // Reset Firebase Analytics user ID
    FirebaseAnalytics.Analytics.setUserID(nil)
  }
}

// MARK: - Analytics Events

/// Predefined analytics events
enum AnalyticsEvent: String {
  // Onboarding
  case onboardingStarted = "Onboarding Started"
  case onboardingStepViewed = "Onboarding Step Viewed"
  case onboardingStepCompleted = "Onboarding Step Completed"
  case onboardingStepSkipped = "Onboarding Step Skipped"
  case onboardingCompleted = "Onboarding Completed"

  // Feature Usage - Prayer App
  case prayerPosted = "Prayer Posted"
  case prayerInteraction = "Prayer Interaction"
  case premiumUpgradeViewed = "Premium Upgrade Viewed"
  case premiumUpgradePurchased = "Premium Upgrade Purchased"

  // Settings
  case themeChanged = "Theme Changed"
  case settingsViewed = "Settings Viewed"
  case appReset = "App Reset"
  
  /// Firebase Analytics event name (converting to snake_case as recommended)
  var firebaseEventName: String {
    switch self {
    case .onboardingStarted:
      return "onboarding_started"
    case .onboardingStepViewed:
      return "onboarding_step_viewed"
    case .onboardingStepCompleted:
      return "onboarding_step_completed"
    case .onboardingStepSkipped:
      return "onboarding_step_skipped"
    case .onboardingCompleted:
      return "onboarding_completed"
    case .prayerPosted:
      return "prayer_posted"
    case .prayerInteraction:
      return "prayer_interaction"
    case .premiumUpgradeViewed:
      return "premium_upgrade_viewed"
    case .premiumUpgradePurchased:
      return "premium_upgrade_purchased"
    case .themeChanged:
      return "theme_changed"
    case .settingsViewed:
      return "settings_viewed"
    case .appReset:
      return "app_reset"
    }
  }
}
