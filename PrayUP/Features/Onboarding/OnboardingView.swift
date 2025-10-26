import SwiftUI
import SwiftData

/// Onboarding flow for new users.
///
/// ## Purpose
/// Main onboarding flow container that orchestrates multi-step profile collection.
///
/// ## Include
/// - Navigation state
/// - Step progression logic
/// - Bindings to User model
/// - Completion handling
/// - Field definitions (inline, declarative)
///
/// ## Don't Include
/// - Global state management
/// - Heavy data access layers
///
/// ## Lifecycle & Usage
/// Mounted for new users; navigates through steps defined inline; marks onboarding complete on User model.
///
/// ## Customization
/// To customize onboarding:
/// 1. Add/remove/reorder steps in the switch statement
/// 2. Modify step titles, subtitles, icons, and options inline
/// 3. Add corresponding @State variables for new fields
/// 4. Update completeOnboarding() to save new field data
///
struct OnboardingView: View {
  @Bindable var user: User
  @Environment(\.modelContext) private var modelContext

  // MARK: - Navigation State

  @State private var currentStep = 0

  // MARK: - Form Data
  // TODO: Add/modify state variables for your onboarding fields

  @State private var name = ""
  @State private var selectedSpiritualBackground: String?
  @State private var selectedPrayerFocusAreas: Set<String> = []
  @State private var wantsNotifications = true

  // MARK: - Constants

  private var totalSteps: Int { 5 } // Update this when adding/removing steps

  // MARK: - Body

  var body: some View {
    NavigationStack {
      Group {
        switch currentStep {
        case 0:
          // Welcome Screen
          WelcomeStepView {
            nextStep()
          }

        case 1:
          // Name Step
          TextFieldStepView(
            title: "What should we call you?",
            subtitle: "Help us personalize your experience",
            icon: "person.fill",
            placeholder: "Your name",
            value: $name,
            isRequired: true,
            onContinue: {
              nextStep()
            }
          )

        case 2:
          // Spiritual Background Step
          SingleSelectionStepView(
            title: "What's your spiritual background?",
            subtitle: "This helps us serve you better",
            icon: "star.fill",
            options: User.spiritualBackgroundOptions,
            selectedValue: $selectedSpiritualBackground,
            isRequired: true,
            onContinue: {
              nextStep()
            }
          )

        case 3:
          // Prayer Focus Areas Step
          MultiSelectionStepView(
            title: "What do you pray about?",
            subtitle: "Select all that apply",
            icon: "hands.praying.fill",
            options: User.prayerFocusAreaOptions.map { ($0.title, $0.icon) },
            selectedValues: $selectedPrayerFocusAreas,
            onComplete: {
              nextStep()
            }
          )

        case 4:
          // Notifications Step
          VStack(spacing: 32) {
            VStack(spacing: 12) {
              Image(systemName: "bell.fill")
                .font(.system(size: 48))
                .foregroundStyle(Theme.Colors.primary)

              Text("Stay Connected")
                .font(Theme.Typography.title1)

              Text("Get reminders to pray and see prayers from your community")
                .font(Theme.Typography.body)
                .foregroundStyle(Theme.Colors.secondaryText)
                .multilineTextAlignment(.center)
            }
            .padding(.horizontal, 32)
            .padding(.top, 32)

            VStack(spacing: 16) {
              Toggle("Enable Prayer Reminders", isOn: $wantsNotifications)
                .font(Theme.Typography.body)
                .padding(16)
                .background(Theme.Colors.secondaryBackground)
                .clipShape(RoundedRectangle(cornerRadius: 12))

              if wantsNotifications {
                Text("We'll send you gentle reminders to pray and connect with your community")
                  .font(Theme.Typography.caption)
                  .foregroundStyle(Theme.Colors.secondaryText)
                  .padding(.horizontal, 16)
              }
            }
            .padding(.horizontal, 32)

            Spacer()

            PrimaryButton(title: "Get Started") {
              completeOnboarding()
            }
            .padding(.horizontal, 32)
            .padding(.bottom, 32)
          }
          .background(Theme.Colors.background)

        default:
          EmptyView()
        }
      }
      .toolbar {
        // Progress bar (show for steps 1+)
        ToolbarItem(placement: .principal) {
          if currentStep > 0 {
            ProgressBar(
              current: currentStep,
              total: totalSteps
            )
          }
        }

        // Skip button (show for optional steps only)
        ToolbarItem(placement: .topBarTrailing) {
          if currentStep == 3 { // Prayer focus areas is optional
            Button("Skip") {
              nextStep()
            }
            .font(Theme.Typography.body)
          }
        }
      }
    }
    .onAppear {
      // Track onboarding start
      Analytics.track(event: .onboardingStarted)
    }
  }

  // MARK: - Navigation

  private func nextStep() {
    // Track step completion
    trackStepCompletion(currentStep)

    // Move to next step
    currentStep += 1

    // Track step view
    trackStepView(currentStep)

    // Complete onboarding if we've gone past the last step
    if currentStep > totalSteps {
      completeOnboarding()
    }
  }

  // MARK: - Analytics

  private func trackStepCompletion(_ step: Int) {
    let stepName: String
    switch step {
    case 1: stepName = "name"
    case 2: stepName = "spiritual_background"
    case 3: stepName = "prayer_focus_areas"
    case 4: stepName = "notifications"
    default: return
    }

    Analytics.track(
      event: .onboardingStepCompleted,
      properties: ["step": stepName]
    )
  }

  private func trackStepView(_ step: Int) {
    let stepName: String
    switch step {
    case 1: stepName = "name"
    case 2: stepName = "spiritual_background"
    case 3: stepName = "prayer_focus_areas"
    case 4: stepName = "notifications"
    default: return
    }

    Analytics.track(
      event: .onboardingStepViewed,
      properties: ["step": stepName]
    )
  }

  // MARK: - Actions

  private func completeOnboarding() {
    // Update user record with collected data
    user.displayName = name.trimmingCharacters(in: .whitespaces).isEmpty ? nil : name
    user.spiritualBackground = selectedSpiritualBackground
    user.prayerFocusAreas = Array(selectedPrayerFocusAreas)
    user.wantsNotifications = wantsNotifications
    user.completeOnboarding()

    // Save context
    try? modelContext.save()

    // Sync to analytics
    user.syncToAnalytics()

    // Track analytics
    Analytics.track(
      event: .onboardingCompleted,
      properties: [
        "has_name": user.displayName != nil,
        "spiritual_background": user.spiritualBackground ?? "not_set",
        "prayer_focus_areas_count": user.prayerFocusAreas.count,
        "wants_notifications": wantsNotifications
      ]
    )
  }

}

#Preview {
  OnboardingView(user: User())
    .modelContainer(for: User.self, inMemory: true)
}
