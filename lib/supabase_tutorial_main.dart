// ============================================================
// SUPABASE TUTORIAL - MAIN APP ENTRY POINT
// ============================================================
// This is the complete example showing how to integrate all
// the Supabase components into a working Flutter app
//
// WHAT THIS FILE DOES:
// 1. Initializes Supabase when app starts
// 2. Sets up Flutter framework
// 3. Determines if user is logged in
// 4. Shows appropriate screen (Login vs Todos)
//
// TO RUN THIS TUTORIAL:
// 1. Update SUPABASE_URL and SUPABASE_ANON_KEY in services/supabase_service.dart
// 2. Set up database table (see SQL below)
// 3. Run: flutter run (or change main.dart to point to this file)
//
// ============================================================

import 'package:flutter/material.dart';
import 'services/supabase_service.dart';
import 'services/auth_service.dart';
import 'screens/login_screen.dart';
import 'screens/todos_screen.dart';

// ============================================================
// MAIN FUNCTION - ENTRY POINT OF THE APP
// ============================================================
// This is THE FIRST function that runs when your app starts
//
// IMPORTANT: main() must be async because we need to wait for
// Supabase to initialize before showing any UI
// ============================================================

void main() async {
  // ============================================================
  // STEP 1: ENSURE FLUTTER IS INITIALIZED
  // ============================================================
  // WidgetsFlutterBinding.ensureInitialized() MUST be called
  // before any async operations in main()
  //
  // WHY?
  // Flutter needs to set up its internal systems before you can
  // use things like Supabase, SharedPreferences, etc.
  //
  // RULE: If your main() is async, call this first!
  // ============================================================
  WidgetsFlutterBinding.ensureInitialized();

  // ============================================================
  // STEP 2: INITIALIZE SUPABASE
  // ============================================================
  // This connects your app to your Supabase project
  // It MUST complete before we show any UI that uses Supabase
  //
  // await = Wait for this to finish before continuing
  // ============================================================
  await SupabaseService.initialize();

  print('✅ Supabase initialized successfully!');
  print('📱 Starting app...');

  // ============================================================
  // STEP 3: RUN THE FLUTTER APP
  // ============================================================
  // runApp() is Flutter's function that starts your app
  // It takes a Widget (our SupabaseTutorialApp) and displays it
  // ============================================================
  runApp(const SupabaseTutorialApp());
}

// ============================================================
// APP WIDGET - ROOT OF YOUR APP
// ============================================================
// This is the top-level widget that contains your entire app
// It's a StatelessWidget because app-level settings don't change
// ============================================================

class SupabaseTutorialApp extends StatelessWidget {
  const SupabaseTutorialApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // ============================================================
      // APP CONFIGURATION
      // ============================================================

      // App title (shown in task switcher on Android/iOS)
      title: 'Supabase Todo App',

      // Remove debug banner in top-right corner
      debugShowCheckedModeBanner: false,

      // ============================================================
      // THEME - APP COLORS AND STYLES
      // ============================================================
      theme: ThemeData(
        // Primary color (app bar, buttons, etc.)
        primarySwatch: Colors.blue,

        // Use Material 3 design (modern, updated look)
        useMaterial3: true,

        // Input decoration theme (how text fields look)
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(),
          filled: true,
        ),

        // Button shapes
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ),

      // ============================================================
      // HOME SCREEN - WHICH SCREEN TO SHOW FIRST?
      // ============================================================
      // We use AuthChecker to determine:
      // - If user is logged in → Show TodosScreen
      // - If user is NOT logged in → Show LoginScreen
      // ============================================================
      home: const AuthChecker(),
    );
  }
}

// ============================================================
// AUTH CHECKER - DETERMINE INITIAL SCREEN
// ============================================================
// This widget checks if a user is logged in and shows the
// appropriate screen
//
// WHY A SEPARATE WIDGET?
// We could do this check in SupabaseTutorialApp.build(), but
// separating it makes the code cleaner and easier to understand
// ============================================================

class AuthChecker extends StatelessWidget {
  const AuthChecker({super.key});

  @override
  Widget build(BuildContext context) {
    // ============================================================
    // CHECK AUTHENTICATION STATE
    // ============================================================
    // AuthService.currentUser returns:
    // - User object if someone is logged in
    // - null if nobody is logged in
    //
    // We can check this immediately (no await needed) because
    // Supabase keeps the session in memory after initialization
    // ============================================================

    final currentUser = AuthService.currentUser;

    // ============================================================
    // SHOW APPROPRIATE SCREEN
    // ============================================================

    if (currentUser != null) {
      // User IS logged in → Show main app (todos screen)
      print('✅ User logged in: ${currentUser.email}');
      return const TodosScreen();
    } else {
      // User is NOT logged in → Show login screen
      print('🔓 No user logged in, showing login screen');
      return const LoginScreen();
    }
  }
}

// ============================================================
// APP STARTUP FLOW DIAGRAM
// ============================================================
//
// 1. main() starts
//    └─> WidgetsFlutterBinding.ensureInitialized()
//        └─> Flutter framework ready ✓
//
// 2. await SupabaseService.initialize()
//    └─> Connects to Supabase
//    └─> Loads saved session (if user was logged in before)
//    └─> Supabase ready ✓
//
// 3. runApp(SupabaseTutorialApp())
//    └─> Creates MaterialApp
//        └─> Sets up theme, routes, etc.
//        └─> Shows home widget (AuthChecker)
//
// 4. AuthChecker.build()
//    └─> Checks: AuthService.currentUser
//        ├─> Not null? Show TodosScreen (user logged in)
//        └─> Null? Show LoginScreen (not logged in)
//
// ============================================================

// ============================================================
// DATABASE SETUP - RUN THIS SQL IN SUPABASE
// ============================================================
// Before you can use this app, you need to create the 'todos'
// table in your Supabase project
//
// HOW TO RUN THIS:
// 1. Go to your Supabase dashboard: https://app.supabase.com
// 2. Select your project
// 3. Click "SQL Editor" in the left sidebar
// 4. Copy and paste the SQL below
// 5. Click "Run"
//
// ============================================================
/*

-- ============================================================
-- CREATE TODOS TABLE
-- ============================================================
CREATE TABLE todos (
  id BIGSERIAL PRIMARY KEY,
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  title TEXT NOT NULL,
  is_complete BOOLEAN NOT NULL DEFAULT false,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- ============================================================
-- CREATE INDEX FOR FASTER QUERIES
-- ============================================================
-- This makes queries like "get all todos for user X" faster
CREATE INDEX todos_user_id_idx ON todos(user_id);

-- ============================================================
-- ENABLE ROW LEVEL SECURITY (RLS)
-- ============================================================
-- This prevents users from seeing each other's todos!
ALTER TABLE todos ENABLE ROW LEVEL SECURITY;

-- ============================================================
-- POLICY: Users can view their own todos
-- ============================================================
CREATE POLICY "Users can view own todos"
ON todos FOR SELECT
USING (auth.uid() = user_id);

-- ============================================================
-- POLICY: Users can create their own todos
-- ============================================================
CREATE POLICY "Users can create own todos"
ON todos FOR INSERT
WITH CHECK (auth.uid() = user_id);

-- ============================================================
-- POLICY: Users can update their own todos
-- ============================================================
CREATE POLICY "Users can update own todos"
ON todos FOR UPDATE
USING (auth.uid() = user_id);

-- ============================================================
-- POLICY: Users can delete their own todos
-- ============================================================
CREATE POLICY "Users can delete own todos"
ON todos FOR DELETE
USING (auth.uid() = user_id);

-- ============================================================
-- ENABLE REAL-TIME (OPTIONAL)
-- ============================================================
-- This allows your app to receive instant updates when todos change
-- Comment out if you don't need real-time features
ALTER PUBLICATION supabase_realtime ADD TABLE todos;

*/

// ============================================================
// WHAT IS ROW LEVEL SECURITY (RLS)?
// ============================================================
//
// RLS is a security feature that controls WHO can access WHICH rows
//
// WITHOUT RLS:
// - User A can see User B's todos (BAD! Security breach!)
// - Anyone can delete anyone's todos (DISASTER!)
//
// WITH RLS:
// - User A can ONLY see their own todos ✓
// - User A can ONLY modify their own todos ✓
// - Database enforces this automatically ✓
//
// HOW IT WORKS:
// When User A queries: SELECT * FROM todos
// Supabase automatically adds: WHERE user_id = 'User A's ID'
//
// IMPORTANT: ALWAYS enable RLS on tables with user data!
//
// ============================================================

// ============================================================
// COMPLETE TUTORIAL CHECKLIST
// ============================================================
//
// ☐ 1. Create Supabase project at https://app.supabase.com
//      └─> Note your URL and anon key
//
// ☐ 2. Update supabase_service.dart with your credentials
//      └─> Replace SUPABASE_URL and SUPABASE_ANON_KEY
//
// ☐ 3. Run the SQL above to create 'todos' table
//      └─> In Supabase Dashboard → SQL Editor
//
// ☐ 4. Add dependencies to pubspec.yaml
//      └─> supabase_flutter: ^latest_version
//
// ☐ 5. Run: flutter pub get
//
// ☐ 6. Run the app: flutter run
//      └─> Or change main.dart to run this file
//
// ☐ 7. Test the app:
//      ├─> Sign up with email/password
//      ├─> Add some todos
//      ├─> Mark todos as complete
//      ├─> Edit a todo
//      ├─> Delete a todo
//      └─> Logout and login again (todos should persist!)
//
// ☐ 8. (Optional) Test real-time updates:
//      ├─> Open app on two devices/emulators
//      ├─> Login with same account on both
//      └─> Add todo on one device, see it appear on the other!
//
// ============================================================

// ============================================================
// TROUBLESHOOTING COMMON ISSUES
// ============================================================
//
// ISSUE: "Invalid API key"
// FIX: Check that SUPABASE_ANON_KEY is correct in supabase_service.dart
//
// ISSUE: "Table 'todos' does not exist"
// FIX: Run the SQL setup code in Supabase Dashboard
//
// ISSUE: "Row Level Security policy violation"
// FIX: Make sure you ran ALL the RLS policy SQL commands
//
// ISSUE: Can't sign up/login
// FIX: Check Supabase Dashboard → Authentication → Settings
//      Make sure "Enable email signups" is ON
//
// ISSUE: Todos don't appear after creating them
// FIX: Check RLS policies are set up correctly
//      Try: SELECT * FROM todos; in SQL Editor to see if data exists
//
// ISSUE: "User not logged in" error
// FIX: Make sure you're calling AuthService functions AFTER login
//      Check: AuthService.currentUser should not be null
//
// ============================================================

// ============================================================
// NEXT STEPS - ENHANCE YOUR APP
// ============================================================
//
// Now that you have a working Supabase app, try adding:
//
// 1. CATEGORIES - Organize todos by category
//    - Add 'category' column to todos table
//    - Add category filter in UI
//
// 2. DUE DATES - Set deadlines for todos
//    - Add 'due_date' column
//    - Sort by due date
//    - Show overdue todos in red
//
// 3. PRIORITIES - Mark important todos
//    - Add 'priority' column (low/medium/high)
//    - Sort by priority
//
// 4. SUBTASKS - Break down todos into smaller tasks
//    - Create 'subtasks' table
//    - Link to parent todo via 'parent_todo_id'
//
// 5. SHARING - Share todos with other users
//    - Create 'shared_todos' table
//    - Add user_id and todo_id columns
//    - Update RLS policies to allow shared access
//
// 6. ATTACHMENTS - Add images/files to todos
//    - Use Supabase Storage
//    - Store file URLs in 'attachments' column
//
// 7. NOTIFICATIONS - Remind users about todos
//    - Use Flutter local notifications
//    - Trigger based on due dates
//
// 8. OFFLINE SUPPORT - Work without internet
//    - Use local database (SQLite/Hive)
//    - Sync when connection returns
//
// ============================================================

// ============================================================
// RESOURCES FOR LEARNING MORE
// ============================================================
//
// Supabase Documentation:
// - https://supabase.com/docs
//
// Flutter Documentation:
// - https://flutter.dev/docs
//
// Supabase Flutter Package:
// - https://pub.dev/packages/supabase_flutter
//
// Video Tutorials:
// - Supabase YouTube channel
// - Flutter YouTube channel
//
// Community:
// - Supabase Discord: https://discord.supabase.com
// - Flutter Discord: https://discord.gg/flutter
//
// ============================================================

// ============================================================
// FINAL NOTES
// ============================================================
//
// Congratulations! You now have a complete understanding of:
// ✓ How to set up Supabase in Flutter
// ✓ User authentication (signup, login, logout)
// ✓ Database CRUD operations (Create, Read, Update, Delete)
// ✓ Real-time data synchronization
// ✓ Row Level Security for data protection
// ✓ Building responsive UIs with Flutter
//
// This tutorial covers the fundamentals. From here, you can:
// - Build more complex apps
// - Add advanced features
// - Deploy to production
// - Scale to thousands of users
//
// Keep coding and have fun building amazing apps! 🚀
//
// ============================================================
