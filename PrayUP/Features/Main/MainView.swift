import SwiftUI
import Pow
import SwiftData

/// Main prayer feed view - displays prayers from the community.
///
/// ## Purpose
/// Primary app surface; displays prayer feed and enables prayer interactions (boost/repray).
///
/// ## Include
/// - Prayer feed display
/// - Boost/repray interactions
/// - Prayer creation navigation
/// - User stats
///
/// ## Don't Include
/// - Data fetching services
/// - Navigation to other features (Router is for that)
/// - Complex state management
///
/// ## Lifecycle & Usage
/// Main screen after onboarding; displays prayers and handles interactions.
///
struct MainView: View {
  @Bindable var user: User
  @Environment(Router.self) private var router
  @Environment(\.modelContext) private var modelContext

  @Query var prayers: [Prayer]
  @State private var isCreatingPrayer = false
  @State private var showPremiumUpgrade = false
  @State private var premiumService = PremiumService()

  var body: some View {
    NavigationStack {
      if prayers.isEmpty {
        emptyStateView
      } else {
        prayerFeed
      }
    }
    .navigationBarTitleDisplayMode(.inline)
    .toolbar {
      ToolbarItem(placement: .principal) {
        Text("Pray Up")
          .font(Theme.Typography.title2)
      }

      ToolbarItemGroup(placement: .topBarTrailing) {
        Button {
          isCreatingPrayer = true
        } label: {
          Image(systemName: "plus.circle.fill")
        }

        Button {
          router.navigate(to: .settings)
        } label: {
          Image(systemName: "gearshape.fill")
        }
      }
    }
    .sheet(isPresented: $isCreatingPrayer) {
      PrayerCreationView(isPresented: $isCreatingPrayer, user: user)
    }
    .sheet(isPresented: $showPremiumUpgrade) {
      PremiumUpgradeView(isPresented: $showPremiumUpgrade, user: user)
    }
  }

  // MARK: - Views

  private var prayerFeed: some View {
    ScrollView {
      VStack(spacing: 12) {
        // Prayers
        ForEach(prayers.sorted { $0.createdAt > $1.createdAt }) { prayer in
          PrayerCard(
            prayer: prayer,
            currentUserId: user.id,
            onBoost: { boostPrayer($0) },
            onRepray: { reprayPrayer($0) }
          )
        }
      }
      .padding(12)
    }
    .background(Theme.Colors.background)
  }

  private var emptyStateView: some View {
    VStack(spacing: 16) {
      Image(systemName: "hands.praying.fill")
        .font(.system(size: 48))
        .foregroundStyle(Theme.Colors.primary)

      Text("No prayers yet")
        .font(Theme.Typography.title2)

      Text("Be the first to share a prayer with the community")
        .font(Theme.Typography.body)
        .foregroundStyle(Theme.Colors.secondaryText)
        .multilineTextAlignment(.center)

      PrimaryButton(title: "Post a Prayer") {
        isCreatingPrayer = true
      }
      .padding(.top, 16)

      Spacer()
    }
    .padding(32)
    .frame(maxHeight: .infinity)
    .background(Theme.Colors.background)
  }

  // MARK: - Actions

  private func boostPrayer(_ prayer: Prayer) {
    // Track the boost attempt
    Analytics.track(
      event: .premiumUpgradeViewed,
      properties: ["triggered_by": "boost_attempt"]
    )

    if prayer.hasBeenBoostedBy(user.id) {
      // Remove boost
      prayer.removeBoost(from: user.id)
      Analytics.track(
        event: .prayerInteraction,
        properties: ["action": "unboosted"]
      )
    } else {
      // Add boost
      prayer.addBoost(from: user.id)
      user.totalBoostsReceived = user.prayerFocusAreas.count // Track engagement
      Analytics.track(
        event: .prayerInteraction,
        properties: ["action": "boosted"]
      )
    }

    try? modelContext.save()
    user.logUsage()
    user.syncToAnalytics()
  }

  private func reprayPrayer(_ prayer: Prayer) {
    if prayer.hasBeenReprayedBy(user.id) {
      // Remove repray
      prayer.removeRepray(from: user.id)
      Analytics.track(
        event: .prayerInteraction,
        properties: ["action": "unrepray"]
      )
    } else {
      // Add repray
      prayer.addRepray(from: user.id)
      Analytics.track(
        event: .prayerInteraction,
        properties: ["action": "reprayed"]
      )
    }

    try? modelContext.save()
    user.logUsage()
    user.syncToAnalytics()
  }
}

#Preview {
  NavigationStack {
    MainView(user: User(hasCompletedOnboarding: true, displayName: "John"))
  }
  .modelContainer(for: [User.self, Prayer.self], inMemory: true)
  .environment(Router())
}
