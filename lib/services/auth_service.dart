// ============================================================
// AUTH SERVICE - USER LOGIN & SIGNUP
// ============================================================
// This file handles everything related to user authentication:
// - Sign up (create new account)
// - Sign in (login with existing account)
// - Sign out (logout)
// - Check login status
//
// Think of this as the "security guard" of your app!

import 'package:supabase_flutter/supabase_flutter.dart';
import 'supabase_service.dart';

class AuthService {
  // ============================================================
  // SIGN UP - CREATE A NEW ACCOUNT
  // ============================================================
  // Creates a new user account with email and password
  //
  // HOW IT WORKS:
  // 1. User enters email and password
  // 2. Supabase creates account in auth.users table
  // 3. Supabase sends confirmation email (if email confirmation is enabled)
  // 4. Returns AuthResponse with user info or error
  //
  // PARAMETERS:
  // - email: User's email address (must be valid format)
  // - password: User's password (min 6 characters by default)
  //
  // RETURNS:
  // - AuthResponse: Contains user data if successful, or error if failed

  static Future<AuthResponse> signUp({
    required String email,
    required String password,
  }) async {
    try {
      final response = await SupabaseService.client.auth.signUp(
        email: email,
        password: password,
      );

      // TIP: Check if email confirmation is required
      // If response.user != null but session == null, email confirmation needed
      return response;
    } catch (e) {
      // Re-throw the error so the UI can show it to the user
      rethrow;
    }
  }

  // Alias for signUp (for backward compatibility)
  static Future<AuthResponse> signUpWithEmail({
    required String email,
    required String password,
  }) =>
      signUp(email: email, password: password);

  // ============================================================
  // SIGN IN - LOGIN WITH EXISTING ACCOUNT
  // ============================================================
  // Logs in a user who already has an account
  //
  // HOW IT WORKS:
  // 1. User enters email and password
  // 2. Supabase checks if credentials match
  // 3. If correct, creates a session (user is now logged in)
  // 4. Returns AuthResponse with session token
  //
  // PARAMETERS:
  // - email: User's email address
  // - password: User's password
  //
  // RETURNS:
  // - AuthResponse: Contains session if successful, or error if failed
  //
  // COMMON ERRORS:
  // - "Invalid login credentials" = wrong email or password
  // - "Email not confirmed" = user hasn't verified their email yet

  static Future<AuthResponse> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final response = await SupabaseService.client.auth.signInWithPassword(
        email: email,
        password: password,
      );

      return response;
    } catch (e) {
      rethrow;
    }
  }

  // Alias for signIn (for backward compatibility)
  static Future<AuthResponse> signInWithEmail({
    required String email,
    required String password,
  }) =>
      signIn(email: email, password: password);

  // ============================================================
  // SIGN OUT - LOGOUT CURRENT USER
  // ============================================================
  // Logs out the currently logged-in user
  //
  // HOW IT WORKS:
  // 1. Clears the user's session (login token)
  // 2. User is no longer authenticated
  // 3. Future requests will require login again
  //
  // IMPORTANT: After sign out, navigate user to login screen!

  static Future<void> signOut() async {
    try {
      await SupabaseService.client.auth.signOut();
    } catch (e) {
      rethrow;
    }
  }

  // ============================================================
  // CHECK IF USER IS LOGGED IN
  // ============================================================
  // Quick check to see if someone is currently signed in
  //
  // RETURNS:
  // - true: User is logged in
  // - false: No one is logged in (show login screen)
  //
  // USE CASE:
  // Decide which screen to show when app starts:
  // if (AuthService.isLoggedIn()) {
  //   // Show home screen
  // } else {
  //   // Show login screen
  // }

  static bool isLoggedIn() {
    return SupabaseService.client.auth.currentUser != null;
  }

  // ============================================================
  // GET CURRENT USER INFORMATION
  // ============================================================
  // Returns full user object with all information
  //
  // RETURNS:
  // - User object if logged in (contains id, email, created_at, etc.)
  // - null if no one is logged in
  //
  // EXAMPLE USAGE:
  // final user = AuthService.getCurrentUser();
  // print('Logged in as: ${user?.email}');
  // print('User ID: ${user?.id}');

  static User? getCurrentUser() {
    return SupabaseService.client.auth.currentUser;
  }

  // Getter alias for getCurrentUser (for convenience)
  static User? get currentUser => getCurrentUser();

  // ============================================================
  // GET CURRENT USER EMAIL
  // ============================================================
  // Shortcut to get just the user's email
  //
  // RETURNS:
  // - Email string if logged in
  // - null if no one is logged in

  static String? getCurrentUserEmail() {
    return SupabaseService.client.auth.currentUser?.email;
  }

  // ============================================================
  // GET CURRENT USER ID
  // ============================================================
  // Shortcut to get just the user's ID (UUID format)
  // This is the most commonly used user property!
  //
  // RETURNS:
  // - User ID string if logged in
  // - null if no one is logged in
  //
  // USE CASE:
  // When saving data to database, attach user_id:
  // 'user_id': AuthService.getCurrentUserId()

  static String? getCurrentUserId() {
    return SupabaseService.client.auth.currentUser?.id;
  }

  // ============================================================
  // RESET PASSWORD (Send reset email)
  // ============================================================
  // Sends password reset email to user's email address
  //
  // HOW IT WORKS:
  // 1. User clicks "Forgot Password?"
  // 2. Enters their email
  // 3. Supabase sends reset link to email
  // 4. User clicks link and sets new password
  //
  // PARAMETERS:
  // - email: Email address to send reset link to

  static Future<void> resetPassword(String email) async {
    try {
      await SupabaseService.client.auth.resetPasswordForEmail(email);
    } catch (e) {
      rethrow;
    }
  }

  // ============================================================
  // UPDATE USER EMAIL
  // ============================================================
  // Changes the user's email address
  //
  // IMPORTANT: User must be logged in!
  // Supabase will send confirmation to NEW email
  //
  // PARAMETERS:
  // - newEmail: The new email address

  static Future<UserResponse> updateEmail(String newEmail) async {
    try {
      final response = await SupabaseService.client.auth.updateUser(
        UserAttributes(email: newEmail),
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  // ============================================================
  // UPDATE USER PASSWORD
  // ============================================================
  // Changes the user's password
  //
  // IMPORTANT: User must be logged in!
  //
  // PARAMETERS:
  // - newPassword: The new password (min 6 characters)

  static Future<UserResponse> updatePassword(String newPassword) async {
    try {
      final response = await SupabaseService.client.auth.updateUser(
        UserAttributes(password: newPassword),
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }
}

// ============================================================
// HOW TO USE THIS SERVICE - COMPLETE EXAMPLE
// ============================================================
//
// 1. SIGN UP NEW USER:
//   try {
//     final response = await AuthService.signUp(
//       email: 'user@example.com',
//       password: 'secure123',
//     );
//     if (response.user != null) {
//       print('Account created!');
//     }
//   } catch (e) {
//     print('Error: $e');
//   }
//
// 2. SIGN IN EXISTING USER:
//   try {
//     final response = await AuthService.signIn(
//       email: 'user@example.com',
//       password: 'secure123',
//     );
//     if (response.session != null) {
//       print('Logged in successfully!');
//       // Navigate to home screen
//     }
//   } catch (e) {
//     print('Login failed: $e');
//   }
//
// 3. SIGN OUT:
//   await AuthService.signOut();
//   // Navigate to login screen
//
// 4. CHECK LOGIN STATUS:
//   if (AuthService.isLoggedIn()) {
//     final user = AuthService.getCurrentUser();
//     print('Welcome back, ${user?.email}');
//   }
//
// ============================================================
// ERROR HANDLING TIPS
// ============================================================
//
// Common errors you'll encounter:
//
// 1. "User already registered"
//    → Email is already in use, suggest login instead
//
// 2. "Invalid login credentials"
//    → Wrong email or password, ask user to try again
//
// 3. "Email not confirmed"
//    → User needs to check their email and click confirmation link
//
// 4. "Password should be at least 6 characters"
//    → Password too short, ask for longer password
//
// Always wrap auth calls in try-catch and show user-friendly messages!
//
// ============================================================
