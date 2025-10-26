import Foundation
import FirebaseAuth

/// Service for Firebase Authentication.
///
/// ## Purpose
/// Manages user authentication via Firebase Auth.
///
/// ## Include
/// - Sign up / Sign in
/// - Sign out
/// - User session management
///
/// ## Don't Include
/// - UI state
/// - Navigation logic
///
/// ## Lifecycle & Usage
/// Injected as environment; called from auth-related views.
///
@Observable
class FirebaseAuthService {
  // MARK: - State

  var currentUserId: String?
  var isAuthenticated: Bool { currentUserId != nil }

  // MARK: - Initialization
  
  init() {
    // Check initial auth state
    checkAuthStatus()
  }

  // MARK: - Authentication Methods

  /// Sign up with email and password
  /// - Parameters:
  ///   - email: User's email
  ///   - password: User's password
  /// - Returns: User ID if successful
  func signUp(email: String, password: String) async throws -> String {
    do {
      let result = try await Auth.auth().createUser(withEmail: email, password: password)
      self.currentUserId = result.user.uid
      
      #if DEBUG
      print("[FirebaseAuth] User signed up successfully: \(result.user.uid)")
      #endif
      
      return result.user.uid
    } catch {
      #if DEBUG
      print("[FirebaseAuth] Sign up failed: \(error)")
      #endif
      throw mapFirebaseError(error)
    }
  }

  /// Sign in with email and password
  /// - Parameters:
  ///   - email: User's email
  ///   - password: User's password
  /// - Returns: User ID if successful
  func signIn(email: String, password: String) async throws -> String {
    do {
      let result = try await Auth.auth().signIn(withEmail: email, password: password)
      self.currentUserId = result.user.uid
      
      #if DEBUG
      print("[FirebaseAuth] User signed in successfully: \(result.user.uid)")
      #endif
      
      return result.user.uid
    } catch {
      #if DEBUG
      print("[FirebaseAuth] Sign in failed: \(error)")
      #endif
      throw mapFirebaseError(error)
    }
  }

  /// Sign out current user
  func signOut() throws {
    do {
      try Auth.auth().signOut()
      self.currentUserId = nil
      
      #if DEBUG
      print("[FirebaseAuth] User signed out successfully")
      #endif
    } catch {
      #if DEBUG
      print("[FirebaseAuth] Sign out failed: \(error)")
      #endif
      throw error
    }
  }

  /// Check if user is currently authenticated
  func checkAuthStatus() {
    if let user = Auth.auth().currentUser {
      self.currentUserId = user.uid
      #if DEBUG
      print("[FirebaseAuth] User is authenticated: \(user.uid)")
      #endif
    } else {
      self.currentUserId = nil
      #if DEBUG
      print("[FirebaseAuth] No authenticated user")
      #endif
    }
  }
  
  // MARK: - Private Helpers
  
  /// Map Firebase Auth errors to our custom error types
  private func mapFirebaseError(_ error: Error) -> AuthError {
    guard let authError = error as NSError? else {
      return .networkError
    }
    
    switch authError.code {
    case AuthErrorCode.invalidEmail.rawValue,
         AuthErrorCode.wrongPassword.rawValue:
      return .invalidCredentials
    case AuthErrorCode.userNotFound.rawValue:
      return .userNotFound
    case AuthErrorCode.weakPassword.rawValue:
      return .weakPassword
    case AuthErrorCode.networkError.rawValue:
      return .networkError
    default:
      return .networkError
    }
  }
}

// MARK: - Error Handling

enum AuthError: LocalizedError {
  case authDisabled
  case notImplemented
  case invalidCredentials
  case userNotFound
  case weakPassword
  case networkError

  var errorDescription: String? {
    switch self {
    case .authDisabled:
      return "Authentication is disabled"
    case .notImplemented:
      return "This feature is not yet implemented"
    case .invalidCredentials:
      return "Invalid email or password"
    case .userNotFound:
      return "User not found"
    case .weakPassword:
      return "Password is too weak"
    case .networkError:
      return "Network error occurred"
    }
  }
}
