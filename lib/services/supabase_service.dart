// ============================================================
// SUPABASE SERVICE - YOUR BACKEND CONNECTION
// ============================================================
// This file sets up the connection between your Flutter app and Supabase
// Think of Supabase as a "backend in a box" - it gives you:
// - Database (to store data)
// - Authentication (user login/signup)
// - Storage (to save files/images)
// - Real-time updates (data changes instantly across devices)
//
// All of this WITHOUT writing backend code yourself!

import 'package:supabase_flutter/supabase_flutter.dart';

// ============================================================
// WHAT IS A SINGLETON PATTERN?
// ============================================================
// We use "Singleton" here, which means only ONE instance of this
// service exists in your entire app. This prevents creating multiple
// connections to Supabase (which would waste resources).
//
// Think of it like having ONE phone line to call Supabase,
// instead of opening multiple phone lines for each call.

class SupabaseService {
  // STEP 1: Create a private static instance (the "one and only" instance)
  static final SupabaseService _instance = SupabaseService._internal();

  // STEP 2: Factory constructor - returns the same instance every time
  // When you call SupabaseService(), you always get _instance
  factory SupabaseService() => _instance;

  // STEP 3: Private constructor - prevents creating new instances from outside
  // The underscore _ makes it private
  SupabaseService._internal();

  // ============================================================
  // SUPABASE CLIENT - YOUR MAIN CONNECTION
  // ============================================================
  // This is the object you'll use to talk to Supabase
  // You'll use it for database queries, authentication, storage, etc.
  static SupabaseClient get client => Supabase.instance.client;

  // ============================================================
  // INITIALIZE SUPABASE - CONNECT TO YOUR BACKEND
  // ============================================================
  // This function MUST be called when your app starts (in main.dart)
  // It establishes the connection to your Supabase project
  //
  // IMPORTANT: Replace the placeholder values with YOUR actual values!
  // Get them from: https://supabase.com → Your Project → Settings → API

  static Future<void> initialize() async {
    await Supabase.initialize(
      // YOUR SUPABASE URL
      // Example: 'https://abcdefghijklm.supabase.co'
      // Find it at: Supabase Dashboard → Settings → API → Project URL
      url: 'YOUR_SUPABASE_URL', // ← REPLACE THIS!

      // YOUR ANON PUBLIC KEY
      // This is a PUBLIC key (safe to use in your app)
      // It has limited permissions - users can only access their own data
      // Find it at: Supabase Dashboard → Settings → API → Project API keys → anon public
      anonKey: 'YOUR_ANON_KEY', // ← REPLACE THIS!
    );
  }

  // ============================================================
  // HELPER: CHECK IF USER IS LOGGED IN
  // ============================================================
  // Quick way to check if someone is currently signed in
  // Returns true if user is logged in, false otherwise

  static bool get isUserLoggedIn {
    return client.auth.currentUser != null;
  }

  // ============================================================
  // HELPER: GET CURRENT USER
  // ============================================================
  // Returns the currently logged-in user's information
  // Returns null if no one is logged in
  //
  // User object contains:
  // - id: Unique user ID
  // - email: User's email address
  // - created_at: When the account was created

  static User? get currentUser {
    return client.auth.currentUser;
  }

  // ============================================================
  // HELPER: GET USER ID
  // ============================================================
  // Shortcut to get just the user's ID (most commonly needed)
  // Returns null if no one is logged in

  static String? get userId {
    return client.auth.currentUser?.id;
  }
}

// ============================================================
// HOW TO USE THIS SERVICE
// ============================================================
//
// STEP 1: Initialize in main.dart (before running the app):
//   await SupabaseService.initialize();
//
// STEP 2: Use the client anywhere in your app:
//   SupabaseService.client.from('todos').select();
//
// STEP 3: Check if user is logged in:
//   if (SupabaseService.isUserLoggedIn) {
//     // User is logged in
//   }
//
// STEP 4: Get current user info:
//   final user = SupabaseService.currentUser;
//   print('User email: ${user?.email}');
//
// ============================================================
// NEXT STEPS
// ============================================================
//
// 1. Go to https://supabase.com and create a FREE account
// 2. Create a new project (takes 2 minutes to set up)
// 3. Get your URL and anon key from Settings → API
// 4. Replace 'YOUR_SUPABASE_URL' and 'YOUR_ANON_KEY' above
// 5. Initialize this service in main.dart
//
// Then you're ready to use authentication and database!
//
// ============================================================
