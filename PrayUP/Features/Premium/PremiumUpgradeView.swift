import SwiftUI

/// View for displaying premium upgrade options.
///
/// ## Purpose
/// Presents premium subscription options and benefits to users.
///
/// ## Include
/// - Premium benefit descriptions
/// - Purchase/upgrade buttons
/// - Feature comparison
///
/// ## Don't Include
/// - Actual IAP implementation
/// - Payment processing
///
/// ## Lifecycle & Usage
/// Presented as a sheet when user tries to access premium features.
///
struct PremiumUpgradeView: View {
  @Binding var isPresented: Bool
  let user: User

  @State private var selectedPlan: PremiumPlan = .monthly
  @State private var isProcessingPurchase = false

  var body: some View {
    NavigationStack {
      ScrollView {
        VStack(spacing: 32) {
          // Header
          VStack(spacing: 12) {
            Image(systemName: "star.fill")
              .font(.system(size: 48))
              .foregroundStyle(Theme.Colors.primary)

            Text("Unlock Premium")
              .font(Theme.Typography.title1)

            Text("Get the most out of your prayer community")
              .font(Theme.Typography.body)
              .foregroundStyle(Theme.Colors.secondaryText)
              .multilineTextAlignment(.center)
          }
          .padding(.horizontal, 32)
          .padding(.top, 32)

          // Benefits
          VStack(spacing: 16) {
            PremiumBenefitRow(
              icon: "arrow.up.circle.fill",
              title: "Boost Prayers",
              description: "Push your prayers to the top of all feeds"
            )

            PremiumBenefitRow(
              icon: "sparkles",
              title: "Priority Visibility",
              description: "Your prayers get more visibility in the community"
            )

            PremiumBenefitRow(
              icon: "bell.badge.fill",
              title: "Notification Preferences",
              description: "Customize how you get notified about community updates"
            )

            PremiumBenefitRow(
              icon: "shield.fill",
              title: "Private Prayers",
              description: "Keep certain prayers visible only to you"
            )
          }
          .padding(.horizontal, 32)

          // Plan Selection
          VStack(spacing: 12) {
            Text("Choose Your Plan")
              .font(Theme.Typography.title3)
              .frame(maxWidth: .infinity, alignment: .leading)

            ForEach(PremiumPlan.allCases, id: \.self) { plan in
              PlanCard(
                plan: plan,
                isSelected: selectedPlan == plan,
                onSelect: { selectedPlan = plan }
              )
            }
          }
          .padding(.horizontal, 32)

          // Action Button
          PrimaryButton(
            title: isProcessingPurchase ? "Processing..." : "Start Free Trial",
            action: { purchasePremium() },
            isDisabled: isProcessingPurchase
          )
          .padding(.horizontal, 32)
          .padding(.bottom, 32)
        }
      }
      .background(Theme.Colors.background)
      .navigationBarTitleDisplayMode(.inline)
      .toolbar {
        ToolbarItem(placement: .topBarTrailing) {
          Button {
            isPresented = false
          } label: {
            Image(systemName: "xmark.circle.fill")
              .foregroundStyle(Theme.Colors.secondaryText)
          }
        }
      }
    }
  }

  // MARK: - Actions

  private func purchasePremium() {
    isProcessingPurchase = true

    // TODO: Integrate with StoreKit2 or your IAP provider
    // For now, this is a placeholder that simulates the purchase flow

    DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
      isProcessingPurchase = false
      isPresented = false

      // Track analytics
      Analytics.track(
        event: .premiumUpgradePurchased,
        properties: ["plan": selectedPlan.rawValue]
      )
    }
  }
}

// MARK: - Premium Plan

enum PremiumPlan: String, CaseIterable {
  case monthly = "monthly"
  case yearly = "yearly"

  var displayName: String {
    switch self {
    case .monthly: return "Monthly"
    case .yearly: return "Yearly"
    }
  }

  var price: String {
    switch self {
    case .monthly: return "$4.99"
    case .yearly: return "$49.99"
    }
  }

  var savingsText: String? {
    switch self {
    case .yearly: return "Save 17%"
    case .monthly: return nil
    }
  }
}

// MARK: - Plan Card

private struct PlanCard: View {
  let plan: PremiumPlan
  let isSelected: Bool
  let onSelect: () -> Void

  var body: some View {
    Button(action: onSelect) {
      VStack(alignment: .leading, spacing: 8) {
        HStack {
          VStack(alignment: .leading, spacing: 4) {
            Text(plan.displayName)
              .font(Theme.Typography.body)
              .fontWeight(.semibold)

            Text(plan.price + "/month")
              .font(Theme.Typography.caption)
              .foregroundStyle(Theme.Colors.secondaryText)
          }

          Spacer()

          Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
            .font(.title3)
            .foregroundStyle(isSelected ? Theme.Colors.primary : Theme.Colors.secondaryText)
        }

        if let savings = plan.savingsText {
          Text(savings)
            .font(Theme.Typography.caption)
            .foregroundStyle(.green)
            .fontWeight(.semibold)
        }
      }
      .frame(maxWidth: .infinity, alignment: .leading)
      .padding(16)
      .background(isSelected ? Theme.Colors.primary.opacity(0.1) : Theme.Colors.secondaryBackground)
      .clipShape(RoundedRectangle(cornerRadius: 12))
      .overlay(
        RoundedRectangle(cornerRadius: 12)
          .stroke(isSelected ? Theme.Colors.primary : Color.clear, lineWidth: 2)
      )
    }
  }
}

// MARK: - Premium Benefit Row

private struct PremiumBenefitRow: View {
  let icon: String
  let title: String
  let description: String

  var body: some View {
    HStack(spacing: 12) {
      Image(systemName: icon)
        .font(.title3)
        .foregroundStyle(Theme.Colors.primary)
        .frame(width: 32, alignment: .center)

      VStack(alignment: .leading, spacing: 2) {
        Text(title)
          .font(Theme.Typography.body)
          .fontWeight(.semibold)

        Text(description)
          .font(Theme.Typography.caption)
          .foregroundStyle(Theme.Colors.secondaryText)
      }

      Spacer()
    }
    .padding(12)
    .background(Theme.Colors.secondaryBackground)
    .clipShape(RoundedRectangle(cornerRadius: 8))
  }
}

#Preview {
  @State var isPresented = true

  return PremiumUpgradeView(
    isPresented: $isPresented,
    user: User(hasCompletedOnboarding: true, displayName: "John")
  )
}
