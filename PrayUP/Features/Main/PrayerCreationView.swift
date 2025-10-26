import SwiftUI
import SwiftData

/// View for composing and posting a new prayer.
///
/// ## Purpose
/// Allows users to write and post prayers to the community feed.
///
/// ## Include
/// - Prayer text input
/// - Character count display
/// - Posting logic
/// - Analytics tracking
///
/// ## Don't Include
/// - Network operations
/// - Complex state management
///
/// ## Lifecycle & Usage
/// Presented as a sheet from MainView when user taps create button.
///
struct PrayerCreationView: View {
  @Binding var isPresented: Bool
  let user: User

  @Environment(\.modelContext) private var modelContext
  @State private var prayerText = ""
  @State private var isPosting = false

  private var characterCount: Int {
    prayerText.count
  }

  private var isValidLength: Bool {
    characterCount >= 10 && characterCount <= 500
  }

  private var canPost: Bool {
    isValidLength && !isPosting
  }

  var body: some View {
    NavigationStack {
      VStack(spacing: 16) {
        // Header
        VStack(alignment: .leading, spacing: 8) {
          Text("Share Your Prayer")
            .font(Theme.Typography.title2)

          Text("Let your community know how they can support you through prayer")
            .font(Theme.Typography.caption)
            .foregroundStyle(Theme.Colors.secondaryText)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)

        // Text Input
        TextEditor(text: $prayerText)
          .font(Theme.Typography.body)
          .frame(minHeight: 120)
          .padding(12)
          .background(Theme.Colors.secondaryBackground)
          .clipShape(RoundedRectangle(cornerRadius: 12))
          .padding(.horizontal, 16)
          .overlay(alignment: .topLeading) {
            if prayerText.isEmpty {
              Text("What's on your heart?")
                .font(Theme.Typography.body)
                .foregroundStyle(Theme.Colors.secondaryText)
                .padding(20)
                .allowsHitTesting(false)
            }
          }

        // Character Count
        HStack {
          Spacer()
          Text("\(characterCount)/500")
            .font(Theme.Typography.caption)
            .foregroundStyle(
              characterCount > 500 ? .red :
              characterCount < 10 ? Theme.Colors.secondaryText :
              Theme.Colors.primary
            )
        }
        .padding(.horizontal, 16)

        // Validation Message
        if !prayerText.isEmpty && !isValidLength {
          HStack(spacing: 8) {
            Image(systemName: "exclamationmark.circle.fill")
            Text(
              characterCount < 10 ?
              "Prayer must be at least 10 characters" :
              "Prayer must be less than 500 characters"
            )
            .font(Theme.Typography.caption)
          }
          .foregroundStyle(.orange)
          .padding(12)
          .background(Color.orange.opacity(0.1))
          .clipShape(RoundedRectangle(cornerRadius: 8))
          .padding(.horizontal, 16)
        }

        Spacer()

        // Action Buttons
        VStack(spacing: 12) {
          PrimaryButton(
            title: isPosting ? "Posting..." : "Post Prayer",
            action: { postPrayer() },
            isDisabled: !canPost
          )

          Button(action: { isPresented = false }) {
            Text("Cancel")
              .font(Theme.Typography.body)
              .frame(maxWidth: .infinity)
              .padding(12)
              .foregroundStyle(Theme.Colors.secondaryText)
              .background(Theme.Colors.secondaryBackground)
              .clipShape(RoundedRectangle(cornerRadius: 8))
          }
          .disabled(isPosting)
        }
        .padding(16)
      }
      .background(Theme.Colors.background)
      .navigationBarTitleDisplayMode(.inline)
    }
  }

  // MARK: - Actions

  private func postPrayer() {
    let trimmedText = prayerText.trimmingCharacters(in: .whitespaces)

    guard isValidLength else { return }

    isPosting = true

    // Create the prayer
    let prayer = Prayer(
      authorId: user.id,
      authorName: user.displayName ?? "Anonymous",
      content: trimmedText
    )

    // Insert into SwiftData
    modelContext.insert(prayer)

    // Update user stats
    user.totalPrayersPosted += 1
    user.logUsage()

    // Save
    try? modelContext.save()

    // Track analytics
    Analytics.track(
      event: .prayerPosted,
      properties: [
        "character_count": trimmedText.count,
        "total_prayers_posted": user.totalPrayersPosted
      ]
    )

    // Sync to analytics
    user.syncToAnalytics()

    // Close the sheet
    DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
      isPresented = false
    }
  }
}

#Preview {
  @State var isPresented = true
  
  return PrayerCreationView(
    isPresented: $isPresented,
    user: User(hasCompletedOnboarding: true, displayName: "John Doe")
  )
  .modelContainer(for: Prayer.self, inMemory: true)
}
