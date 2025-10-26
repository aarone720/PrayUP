import Foundation
import SwiftData

/// SwiftData model representing a prayer post.
///
/// ## Purpose
/// Represents a prayer post in the PrayUP app. Stores prayer content, metadata, and interaction counts.
///
/// ## Include
/// - Prayer ID and author information
/// - Prayer content and creation date
/// - Interaction counts (boosts, reprays)
/// - User's personal interaction state with the prayer
///
/// ## Don't Include
/// - UI state
/// - Network state
/// - Transient view flags
///
/// ## Lifecycle & Usage
/// Created when users post prayers; fetched for feed display; updated when receiving boosts/reprays.
///
@Model
final class Prayer {
  // MARK: - Identity

  /// Unique identifier for the prayer
  @Attribute(.unique) var id: UUID

  /// ID of the user who posted this prayer
  var authorId: UUID

  /// Display name of the prayer author
  var authorName: String

  // MARK: - Content

  /// The prayer text content
  var content: String

  /// Date when the prayer was posted
  var createdAt: Date

  // MARK: - Interactions

  /// Number of boosts this prayer has received
  var boostCount: Int

  /// Number of reprays this prayer has received
  var reprayCount: Int

  /// List of user IDs who have boosted this prayer (for tracking)
  var boostedBy: [UUID]

  /// List of user IDs who have reprayed this prayer (for tracking)
  var reprayedBy: [UUID]

  // MARK: - Initialization

  init(
    id: UUID = UUID(),
    authorId: UUID,
    authorName: String,
    content: String,
    createdAt: Date = Date(),
    boostCount: Int = 0,
    reprayCount: Int = 0,
    boostedBy: [UUID] = [],
    reprayedBy: [UUID] = []
  ) {
    self.id = id
    self.authorId = authorId
    self.authorName = authorName
    self.content = content
    self.createdAt = createdAt
    self.boostCount = boostCount
    self.reprayCount = reprayCount
    self.boostedBy = boostedBy
    self.reprayedBy = reprayedBy
  }
}

// MARK: - Convenience Methods

extension Prayer {
  /// Check if the current user has boosted this prayer
  func hasBeenBoostedBy(_ userId: UUID) -> Bool {
    boostedBy.contains(userId)
  }

  /// Check if the current user has reprayed this prayer
  func hasBeenReprayedBy(_ userId: UUID) -> Bool {
    reprayedBy.contains(userId)
  }

  /// Add a boost from a user
  func addBoost(from userId: UUID) {
    if !boostedBy.contains(userId) {
      boostedBy.append(userId)
      boostCount += 1
    }
  }

  /// Remove a boost from a user
  func removeBoost(from userId: UUID) {
    if boostedBy.contains(userId) {
      boostedBy.removeAll { $0 == userId }
      boostCount = max(0, boostCount - 1)
    }
  }

  /// Add a repray from a user
  func addRepray(from userId: UUID) {
    if !reprayedBy.contains(userId) {
      reprayedBy.append(userId)
      reprayCount += 1
    }
  }

  /// Remove a repray from a user
  func removeRepray(from userId: UUID) {
    if reprayedBy.contains(userId) {
      reprayedBy.removeAll { $0 == userId }
      reprayCount = max(0, reprayCount - 1)
    }
  }
}
