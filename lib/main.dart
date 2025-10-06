// ============================================================
// MAIN.DART - THE ENTRY POINT OF YOUR FLUTTER APP
// ============================================================
// This is where your Flutter app starts!
// The main() function runs first, then runApp() displays your widget
//
// HOW TO USE THIS FILE:
// 1. Uncomment the import for the lesson you want to learn
// 2. Uncomment the corresponding runApp() line in main()
// 3. Save the file and your app will hot reload!
// ============================================================

import 'package:flutter/material.dart';

// ============================================================
// LESSON IMPORTS - Uncomment ONE at a time
// ============================================================

// LESSON 1: Basic Flutter App Structure
// Learn: StatelessWidget, MaterialApp, Scaffold, basic widgets
// import 'app/my_app.dart';

// LESSON 2: Widget Tree & Layouts
// Learn: Container, Column, Row, Stack, Buttons, TextFields, Images
import 'app/widget_tree_demo.dart';

// LESSON 3: Stateful Widgets & State Management
// Learn: StatefulWidget, setState(), interactive UI, state variables
// import 'app/stateful_counter_app.dart';

// LESSON 4: Forms & Validation
// Learn: Form widgets, TextEditingController, validation, input handling
// import 'app/form_validation_app.dart';

// LESSON 5: ListView & Data Display
// Learn: ListView.builder, List operations, Dismissible, data models
// import 'app/list_view_app.dart';

// LESSON 6: Supabase Full-Stack App
// Learn: Backend integration, authentication, database operations
// import 'supabase_tutorial_main.dart' as supabase_tutorial;

// ============================================================

void main() {
  // ============================================================
  // STEP 1: Choose which widget to run
  // ============================================================
  // Uncomment the runApp() line for the lesson you're learning
  // Make sure to comment out the others!

  // ============================================================
  // LESSON 1: BASIC FLUTTER APP (CURRENT)
  // ============================================================
  // Simple app with StatelessWidget
  // Topics: MaterialApp, Scaffold, AppBar, Text, Center
  // runApp(const MyApp());

  // ============================================================
  // LESSON 2: WIDGET TREE & LAYOUTS
  // ============================================================
  // Uncomment ONE of these to learn different layout concepts:

  // Step 1: Basic widget tree structure
  // runApp(const WidgetTreeBasic());

  // Step 2: Container widget (styling, padding, margins, decoration)
  // runApp(const ContainerDemo());

  // Step 3: Column widget (vertical layout)
  runApp(const ColumnDemo());

  // Step 4: Row widget (horizontal layout)
  // runApp(const RowDemo());

  // Step 5: Stack widget (layered/overlapping widgets)
  // runApp(const StackDemo());

  // Step 6a: Interactive widgets - Buttons
  // runApp(const ButtonDemo());

  // Step 6b: Interactive widgets - Text Input
  // runApp(const TextFieldDemo());

  // Step 6c: Display images from internet
  // runApp(const ImageDemo());

  // Step 7: Complete example - Profile Card (combines all concepts)
  // runApp(const ProfileCardDemo());

  // ============================================================
  // LESSON 3: STATEFUL WIDGETS (Interactive Counter App)
  // ============================================================
  // Learn how to create UI that changes based on user interaction
  // Topics: StatefulWidget, setState(), state variables, methods
  // runApp(const StatefulCounterApp());

  // ============================================================
  // LESSON 4: FORMS & VALIDATION (Registration Form)
  // ============================================================
  // Learn how to collect and validate user input
  // Topics: Form, TextEditingController, validators, Dropdown, Checkbox
  // runApp(const FormValidationApp());

  // ============================================================
  // LESSON 5: LISTVIEW & DATA (Task Manager)
  // ============================================================
  // Learn how to display and manage lists of data
  // Topics: ListView.builder, data models, List operations, Dismissible
  // runApp(const ListViewApp());

  // ============================================================
  // LESSON 6: SUPABASE FULL-STACK APP (Todo App with Backend)
  // ============================================================
  // Learn how to connect to a backend database
  // Topics: Supabase, authentication, CRUD operations, real-time updates
  // supabase_tutorial.main();
}

// ============================================================
// 📚 HOW TO SWITCH BETWEEN LESSONS
// ============================================================
//
// STEP 1: Comment out the current import (add // in front):
//   // import 'app/my_app.dart';
//
// STEP 2: Uncomment the new lesson import (remove //):
//   import 'app/stateful_counter_app.dart';
//
// STEP 3: Comment out the current runApp():
//   // runApp(const MyApp());
//
// STEP 4: Uncomment the new runApp():
//   runApp(const StatefulCounterApp());
//
// STEP 5: Save the file (Ctrl+S or Cmd+S)
//   - Your app will hot reload automatically!
//
// ============================================================
// 📖 LESSON ROADMAP - SUGGESTED ORDER
// ============================================================
//
// 1️⃣ LESSON 1: Basic Flutter App (my_app.dart)
//    ✓ Learn the foundation of every Flutter app
//    ✓ Understand StatelessWidget, MaterialApp, Scaffold
//    ✓ Duration: 15-20 minutes
//
// 2️⃣ LESSON 2: Widget Tree & Layouts (widget_tree_demo.dart)
//    ✓ Master layout widgets: Container, Column, Row, Stack
//    ✓ Learn about the widget tree structure
//    ✓ Build a complete profile card
//    ✓ Duration: 45-60 minutes
//
// 3️⃣ LESSON 3: Stateful Widgets (stateful_counter_app.dart)
//    ✓ Understand state management with setState()
//    ✓ Create interactive, dynamic UIs
//    ✓ Build a counter app with buttons
//    ✓ Duration: 30-40 minutes
//
// 4️⃣ LESSON 4: Forms & Validation (form_validation_app.dart)
//    ✓ Work with user input and forms
//    ✓ Implement validation logic
//    ✓ Use TextEditingController
//    ✓ Duration: 45-60 minutes
//
// 5️⃣ LESSON 5: ListView & Data (list_view_app.dart)
//    ✓ Display scrollable lists of data
//    ✓ Create data models
//    ✓ Implement swipe-to-delete
//    ✓ Duration: 40-50 minutes
//
// 6️⃣ LESSON 6: Supabase Full-Stack (supabase_tutorial_main.dart)
//    ✓ Connect to a real backend
//    ✓ Implement authentication
//    ✓ Perform CRUD operations
//    ✓ Duration: 60-90 minutes
//
// ============================================================
// 💡 EXAMPLE: Switching to Counter App (Lesson 3)
// ============================================================
/*
// At the top of this file:
import 'package:flutter/material.dart';
// import 'app/my_app.dart';                    // ← COMMENTED OUT
import 'app/stateful_counter_app.dart';         // ← UNCOMMENTED

void main() {
  // runApp(const MyApp());                     // ← COMMENTED OUT
  runApp(const StatefulCounterApp());           // ← UNCOMMENTED
}
*/
//
// ============================================================
// 🎯 QUICK TIPS FOR LEARNING
// ============================================================
//
// 1. READ THE COMMENTS: Every file has detailed explanations
//    - Understand WHAT the code does
//    - Understand WHY it's written that way
//    - Understand HOW it works step-by-step
//
// 2. EXPERIMENT: Try the practice exercises at the end of each file
//    - Change values and see what happens
//    - Break things on purpose to learn
//    - Build small variations of the examples
//
// 3. USE HOT RELOAD: Save your changes to see updates instantly
//    - Press 'r' in the terminal, OR
//    - Save the file (Ctrl+S / Cmd+S)
//    - No need to restart the app!
//
// 4. CHECK THE CONSOLE: Look for print() statements
//    - They show what's happening behind the scenes
//    - Great for debugging and understanding flow
//
// 5. ONE CONCEPT AT A TIME: Don't rush!
//    - Master each lesson before moving on
//    - It's okay to spend extra time on difficult topics
//    - Come back and review previous lessons
//
// ============================================================
// 🐛 TROUBLESHOOTING
// ============================================================
//
// ERROR: "Undefined name 'WidgetTreeBasic'"
// FIX: Make sure you uncommented the import at the top!
//
// ERROR: "Expected to find '}'"
// FIX: Check that you have matching braces {} and parentheses ()
//
// ERROR: Red squiggly lines under code
// FIX: Save the file and wait a moment for analysis to complete
//
// APP NOT UPDATING: Changes not showing?
// FIX: Try hot restart - press 'R' (capital R) in terminal
//
// ============================================================
// 🚀 WHAT'S IN EACH FILE
// ============================================================
//
// 📄 app/my_app.dart
//    - Basic Flutter app structure
//    - StatelessWidget example
//    - Simple text display
//
// 📄 app/widget_tree_demo.dart
//    - 7 complete examples of layout widgets
//    - Container, Column, Row, Stack demos
//    - Interactive widgets (buttons, text fields, images)
//    - Final project: Profile Card
//
// 📄 app/stateful_counter_app.dart
//    - StatefulWidget explained in detail
//    - setState() method and how it works
//    - Interactive counter with increment/decrement
//    - Conditional UI rendering
//
// 📄 app/form_validation_app.dart
//    - Complete registration form
//    - TextEditingController usage
//    - Form validation with custom validators
//    - Dropdown, checkbox, password visibility
//
// 📄 app/list_view_app.dart
//    - Task manager app
//    - ListView.builder for efficient lists
//    - Data models and List operations
//    - Swipe-to-delete with undo
//    - Empty state handling
//
// 📄 supabase_tutorial_main.dart
//    - Full-stack todo app
//    - Supabase backend integration
//    - User authentication (login/signup)
//    - CRUD operations with real database
//
// ============================================================
// 📝 PRACTICE PROJECT IDEAS
// ============================================================
//
// After completing the lessons, try building:
//
// BEGINNER PROJECTS:
// 1. Tip Calculator - Calculate tips at restaurants
// 2. BMI Calculator - Calculate body mass index
// 3. Dice Roller - Random number generator with animation
// 4. Quote of the Day - Display random inspirational quotes
// 5. Color Picker - Choose colors and see hex codes
//
// INTERMEDIATE PROJECTS:
// 6. Weather App - Fetch and display weather data
// 7. Notes App - Create, edit, delete notes
// 8. Recipe Book - Browse and save recipes
// 9. Expense Tracker - Track income and expenses
// 10. Pomodoro Timer - Productivity timer app
//
// ADVANCED PROJECTS:
// 11. Chat App - Real-time messaging
// 12. E-commerce App - Product catalog with cart
// 13. Social Media Feed - Posts, likes, comments
// 14. Fitness Tracker - Log workouts and progress
// 15. Music Player - Play audio files with playlists
//
// ============================================================
// 🎓 ADDITIONAL RESOURCES
// ============================================================
//
// OFFICIAL DOCS:
// - https://docs.flutter.dev - Flutter documentation
// - https://api.flutter.dev - API reference
// - https://dartpad.dev - Try Dart/Flutter in browser
//
// VIDEO TUTORIALS:
// - Flutter's official YouTube channel
// - The Net Ninja Flutter series
// - Reso Coder's Flutter tutorials
//
// COMMUNITY:
// - r/FlutterDev on Reddit
// - Flutter Community on Discord
// - Stack Overflow (tag: flutter)
//
// ============================================================
// 🎉 HAPPY CODING!
// ============================================================
// You're on an exciting journey to becoming a Flutter developer!
// Take your time, experiment often, and don't be afraid to make
// mistakes - that's how we learn best!
//
// Remember: Every expert was once a beginner. You've got this! 💪
// ============================================================
