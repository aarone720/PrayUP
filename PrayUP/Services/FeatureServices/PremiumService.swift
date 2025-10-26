import Foundation

/// Service for managing premium/subscription features.
///
/// ## Purpose
/// Manages premium feature gates and subscription state.
///
/// ## Include
/// - Premium feature checks
/// - Boost-to-top feature gate
/// - Premium status management
///
/// ## Don't Include
/// - IAP implementation details
/// - Subscription validation with Apple servers
/// - Network calls
///
/// ## Lifecycle & Usage
/// Injected as environment object; views use it to check premium status.
///
@Observable
class PremiumService {
  // MARK: - Premium Feature Checks

  /// Check if user can boost a prayer to the top of all feeds
  func canBoostToTop(user: User) -> Bool {
    user.isPremium
  }

  /// Get the upgrade message if user is not premium
  func getUpgradePromptMessage(for feature: PremiumFeature) -> String {
    switch feature {
    case .boostToTop:
      return "Upgrade to Premium to boost your prayers to the top of all feeds"
    }
  }

  /// Handle attempting to use a premium feature
  func handlePremiumFeatureAttempt(
    feature: PremiumFeature,
    user: User,
    onPremiumRequired: () -> Void
  ) {
    if !user.isPremium {
      onPremiumRequired()
    }
  }
}

// MARK: - Premium Features

/// Enum representing available premium features
enum PremiumFeature {
  case boostToTop
}
