import Foundation
import FirebaseFirestore

/// Service for Firestore database operations.
///
/// ## Purpose
/// Manages Firestore syncing for prayers, users, and interactions.
///
/// ## Include
/// - Prayer CRUD operations
/// - Real-time prayer feed fetching
/// - Interaction syncing
///
/// ## Don't Include
/// - UI state management
/// - Local caching logic
/// - Network error handling beyond logging
///
/// ## Lifecycle & Usage
/// Injected as environment or called from views needing cloud sync.
///
@Observable
class FirestoreService {
  // MARK: - Configuration

  private let db = Firestore.firestore()

  // MARK: - Prayer Operations

  /// Post a prayer to Firestore
  /// - Parameters:
  ///   - prayer: The prayer to post
  ///   - userId: The user posting the prayer
  func postPrayer(_ prayer: Prayer, userId: UUID) async throws {
    let prayerData: [String: Any] = [
      "id": prayer.id.uuidString,
      "authorId": prayer.authorId.uuidString,
      "authorName": prayer.authorName,
      "content": prayer.content,
      "createdAt": Timestamp(date: prayer.createdAt),
      "boostCount": prayer.boostCount,
      "reprayCount": prayer.reprayCount,
      "boostedBy": prayer.boostedBy.map { $0.uuidString },
      "reprayedBy": prayer.reprayedBy.map { $0.uuidString }
    ]

    do {
      try await db.collection("prayers").document(prayer.id.uuidString).setData(prayerData)
      #if DEBUG
      print("[Firestore] Prayer posted successfully: \(prayer.id)")
      #endif
    } catch {
      #if DEBUG
      print("[Firestore] Failed to post prayer: \(error)")
      #endif
      throw error
    }
  }

  /// Fetch prayers from Firestore
  /// - Returns: Array of prayers from the cloud
  func fetchPrayers() async throws -> [Prayer] {
    do {
      let snapshot = try await db.collection("prayers")
        .order(by: "createdAt", descending: true)
        .getDocuments()
      
      let prayers = snapshot.documents.compactMap { document -> Prayer? in
        let data = document.data()
        
        guard let idString = data["id"] as? String,
              let id = UUID(uuidString: idString),
              let authorIdString = data["authorId"] as? String,
              let authorId = UUID(uuidString: authorIdString),
              let authorName = data["authorName"] as? String,
              let content = data["content"] as? String,
              let timestamp = data["createdAt"] as? Timestamp else {
          return nil
        }
        
        let createdAt = timestamp.dateValue()
        let boostCount = data["boostCount"] as? Int ?? 0
        let reprayCount = data["reprayCount"] as? Int ?? 0
        let boostedByStrings = data["boostedBy"] as? [String] ?? []
        let reprayedByStrings = data["reprayedBy"] as? [String] ?? []
        
        let boostedBy = boostedByStrings.compactMap { UUID(uuidString: $0) }
        let reprayedBy = reprayedByStrings.compactMap { UUID(uuidString: $0) }
        
        return Prayer(
          id: id,
          authorId: authorId,
          authorName: authorName,
          content: content,
          createdAt: createdAt,
          boostCount: boostCount,
          reprayCount: reprayCount,
          boostedBy: boostedBy,
          reprayedBy: reprayedBy
        )
      }
      
      #if DEBUG
      print("[Firestore] Fetched \(prayers.count) prayers")
      #endif
      
      return prayers
    } catch {
      #if DEBUG
      print("[Firestore] Failed to fetch prayers: \(error)")
      #endif
      throw error
    }
  }

  /// Update prayer interactions (boosts, reprays)
  /// - Parameters:
  ///   - prayerId: The prayer to update
  ///   - interaction: Type of interaction (boost/repray)
  ///   - userId: User performing the interaction
  func updatePrayerInteraction(
    prayerId: UUID,
    interaction: String,
    userId: UUID,
    isAdding: Bool
  ) async throws {
    let prayerRef = db.collection("prayers").document(prayerId.uuidString)
    let userIdString = userId.uuidString
    
    do {
      if isAdding {
        try await prayerRef.updateData([
          "\(interaction)dBy": FieldValue.arrayUnion([userIdString]),
          "\(interaction)Count": FieldValue.increment(Int64(1))
        ])
      } else {
        try await prayerRef.updateData([
          "\(interaction)dBy": FieldValue.arrayRemove([userIdString]),
          "\(interaction)Count": FieldValue.increment(Int64(-1))
        ])
      }
      
      #if DEBUG
      print("[Firestore] Updated \(interaction) interaction for prayer \(prayerId)")
      #endif
    } catch {
      #if DEBUG
      print("[Firestore] Failed to update prayer interaction: \(error)")
      #endif
      throw error
    }
  }

  // MARK: - User Operations

  /// Sync user profile to Firestore
  /// - Parameter user: The user to sync
  func syncUserProfile(_ user: User) async throws {
    let userData: [String: Any] = [
      "id": user.id.uuidString,
      "displayName": user.displayName ?? "",
      "ageGroup": user.ageGroup ?? "",
      "interests": user.interests,
      "spiritualBackground": user.spiritualBackground ?? "",
      "prayerFocusAreas": user.prayerFocusAreas,
      "isPremium": user.isPremium,
      "wantsNotifications": user.wantsNotifications,
      "totalPrayersPosted": user.totalPrayersPosted,
      "totalBoostsReceived": user.totalBoostsReceived,
      "totalRepraysReceived": user.totalRepraysReceived,
      "lastActivityDate": Timestamp(date: user.lastActivityDate)
    ]

    do {
      try await db.collection("users").document(user.id.uuidString).setData(userData, merge: true)
      #if DEBUG
      print("[Firestore] User profile synced: \(user.id)")
      #endif
    } catch {
      #if DEBUG
      print("[Firestore] Failed to sync user profile: \(error)")
      #endif
      throw error
    }
  }

  /// Fetch user profile from Firestore
  /// - Parameter userId: The user ID to fetch
  /// - Returns: User profile from cloud
  func fetchUserProfile(userId: UUID) async throws -> User? {
    do {
      let document = try await db.collection("users").document(userId.uuidString).getDocument()
      
      guard let data = document.data() else {
        #if DEBUG
        print("[Firestore] User not found: \(userId)")
        #endif
        return nil
      }
      
      // Parse user data and create User object
      let displayName = data["displayName"] as? String
      let ageGroup = data["ageGroup"] as? String
      let interests = data["interests"] as? [String] ?? []
      let spiritualBackground = data["spiritualBackground"] as? String
      let prayerFocusAreas = data["prayerFocusAreas"] as? [String] ?? []
      let isPremium = data["isPremium"] as? Bool ?? false
      let wantsNotifications = data["wantsNotifications"] as? Bool ?? true
      let totalPrayersPosted = data["totalPrayersPosted"] as? Int ?? 0
      let totalBoostsReceived = data["totalBoostsReceived"] as? Int ?? 0
      let totalRepraysReceived = data["totalRepraysReceived"] as? Int ?? 0
      
      // Create and return User object
      let user = User(
        id: userId,
        hasCompletedOnboarding: true,
        displayName: displayName?.isEmpty == false ? displayName : nil,
        ageGroup: ageGroup?.isEmpty == false ? ageGroup : nil,
        interests: interests,
        spiritualBackground: spiritualBackground?.isEmpty == false ? spiritualBackground : nil,
        prayerFocusAreas: prayerFocusAreas,
        isPremium: isPremium,
        wantsNotifications: wantsNotifications,
        totalPrayersPosted: totalPrayersPosted,
        totalBoostsReceived: totalBoostsReceived,
        totalRepraysReceived: totalRepraysReceived
      )
      
      #if DEBUG
      print("[Firestore] User profile fetched: \(userId)")
      #endif
      
      return user
    } catch {
      #if DEBUG
      print("[Firestore] Failed to fetch user profile: \(error)")
      #endif
      throw error
    }
  }
}
