import SwiftUI
import Pow

/// A card displaying a single prayer with interaction buttons.
///
/// ## Purpose
/// Displays prayer content and provides boost/repray interaction buttons.
///
/// ## Include
/// - Prayer content display
/// - Author information
/// - Boost and repray buttons with counts
/// - Interaction states and animations
///
/// ## Don't Include
/// - Data fetching
/// - Navigation
/// - Complex state management
///
/// ## Lifecycle & Usage
/// Used in prayer feeds; passed prayer data and interaction callbacks.
///
struct PrayerCard: View {
  let prayer: Prayer
  let currentUserId: UUID
  let onBoost: (Prayer) -> Void
  let onRepray: (Prayer) -> Void

  private var hasUserBoosted: Bool {
    prayer.hasBeenBoostedBy(currentUserId)
  }

  private var hasUserReprayed: Bool {
    prayer.hasBeenReprayedBy(currentUserId)
  }

  var body: some View {
    VStack(alignment: .leading, spacing: 12) {
      // Author Header
      HStack(spacing: 12) {
        // Avatar placeholder
        Circle()
          .fill(Theme.Colors.primary.opacity(0.2))
          .frame(width: 40, height: 40)
          .overlay {
            Text(String(prayer.authorName.prefix(1)))
              .font(Theme.Typography.title3)
              .foregroundStyle(Theme.Colors.primary)
          }

        VStack(alignment: .leading, spacing: 2) {
          Text(prayer.authorName)
            .font(Theme.Typography.body)
            .fontWeight(.semibold)

          Text(prayer.createdAt.formatted(date: .abbreviated, time: .shortened))
            .font(Theme.Typography.caption)
            .foregroundStyle(Theme.Colors.secondaryText)
        }

        Spacer()
      }

      // Prayer Content
      Text(prayer.content)
        .font(Theme.Typography.body)
        .lineLimit(nil)

      // Interaction Stats
      HStack(spacing: 16) {
        HStack(spacing: 6) {
          Image(systemName: "arrow.up.circle")
          Text(prayer.boostCount.formatted())
        }
        .font(Theme.Typography.caption)
        .foregroundStyle(Theme.Colors.secondaryText)

        HStack(spacing: 6) {
          Image(systemName: "repeat")
          Text(prayer.reprayCount.formatted())
        }
        .font(Theme.Typography.caption)
        .foregroundStyle(Theme.Colors.secondaryText)

        Spacer()
      }

      // Action Buttons
      HStack(spacing: 12) {
        // Boost Button
        Button(action: { onBoost(prayer) }) {
          HStack(spacing: 8) {
            Image(systemName: hasUserBoosted ? "arrow.up.circle.fill" : "arrow.up.circle")
            Text("Boost")
          }
          .font(Theme.Typography.caption)
          .frame(maxWidth: .infinity)
          .padding(10)
          .foregroundStyle(hasUserBoosted ? Theme.Colors.primary : Theme.Colors.secondaryText)
          .background(hasUserBoosted ? Theme.Colors.primary.opacity(0.1) : Theme.Colors.secondaryBackground)
          .clipShape(RoundedRectangle(cornerRadius: 8))
        }
        .buttonStyle(PressableButtonStyle())
        .changeEffect(
          .spray(origin: .center) {
            Image(systemName: "arrow.up.circle.fill")
              .foregroundStyle(Theme.Colors.primary)
          },
          value: hasUserBoosted
        )

        // Repray Button
        Button(action: { onRepray(prayer) }) {
          HStack(spacing: 8) {
            Image(systemName: hasUserReprayed ? "repeat.circle.fill" : "repeat.circle")
            Text("Repray")
          }
          .font(Theme.Typography.caption)
          .frame(maxWidth: .infinity)
          .padding(10)
          .foregroundStyle(hasUserReprayed ? Theme.Colors.primary : Theme.Colors.secondaryText)
          .background(hasUserReprayed ? Theme.Colors.primary.opacity(0.1) : Theme.Colors.secondaryBackground)
          .clipShape(RoundedRectangle(cornerRadius: 8))
        }
        .buttonStyle(PressableButtonStyle())
        .changeEffect(
          .spray(origin: .center) {
            Image(systemName: "repeat.circle.fill")
              .foregroundStyle(Theme.Colors.primary)
          },
          value: hasUserReprayed
        )
      }
    }
    .padding(16)
    .background(Theme.Colors.secondaryBackground)
    .clipShape(RoundedRectangle(cornerRadius: 12))
  }
}

// MARK: - Pressable Button Style

private struct PressableButtonStyle: ButtonStyle {
  func makeBody(configuration: Configuration) -> some View {
    configuration.label
      .conditionalEffect(.pushDown, condition: configuration.isPressed)
      .opacity(configuration.isPressed ? 0.8 : 1)
  }
}

#Preview {
  let prayer = Prayer(
    authorId: UUID(),
    authorName: "John Doe",
    content: "Please pray for my family's health and wellbeing during this challenging time. We need strength and compassion.",
    boostCount: 42,
    reprayCount: 23
  )

  VStack(spacing: 16) {
    PrayerCard(
      prayer: prayer,
      currentUserId: UUID(),
      onBoost: { _ in },
      onRepray: { _ in }
    )

    Spacer()
  }
  .padding(16)
  .background(Theme.Colors.background)
}
