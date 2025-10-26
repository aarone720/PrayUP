import SwiftUI

/// Reusable view modifiers and extensions.
///
/// ## Purpose
/// Common view modifiers and extensions for consistent styling.
///
/// ## Include
/// - TextField styling
/// - Common view modifiers
/// - Reusable styling patterns
///
/// ## Don't Include
/// - Business logic
/// - Navigation logic
/// - Data handling
///
/// ## Lifecycle & Usage
/// Used throughout the app for consistent styling.
///
extension View {
  /// Standard text field styling
  func standardTextField() -> some View {
    self
      .font(Theme.Typography.body)
      .padding(16)
      .background(Theme.Colors.secondaryBackground)
      .overlay(
        RoundedRectangle(cornerRadius: 12)
          .stroke(Theme.Colors.border, lineWidth: 1)
      )
      .clipShape(RoundedRectangle(cornerRadius: 12))
  }
}