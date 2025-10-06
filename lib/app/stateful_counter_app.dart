// ============================================================
// STATEFUL WIDGET TUTORIAL - INTERACTIVE COUNTER APP
// ============================================================
// This tutorial teaches you about STATE MANAGEMENT - how Flutter
// handles data that CHANGES over time (like a counter that goes up/down)
//
// KEY CONCEPT: StatefulWidget vs StatelessWidget
// - StatelessWidget = UI that NEVER changes (static/immutable)
// - StatefulWidget = UI that CAN change (dynamic/mutable)
// ============================================================

import 'package:flutter/material.dart';

// ============================================================
// PART 1: THE STATEFUL WIDGET CLASS
// ============================================================
// This is the "shell" or "container" for your widget
// It doesn't hold the state itself - it creates a State object that does!
//
// Think of it like this:
// - StatefulWidget = The blueprint for a house
// - State = The actual house that can be modified

class StatefulCounterApp extends StatefulWidget {
  const StatefulCounterApp({super.key});

  // createState() method MUST be implemented
  // It creates and returns the State object that manages this widget's data
  @override
  State<StatefulCounterApp> createState() => _StatefulCounterAppState();
}

// ============================================================
// PART 2: THE STATE CLASS
// ============================================================
// This is where the MAGIC happens!
// - Stores mutable data (variables that can change)
// - Has the build() method to create UI
// - Can call setState() to rebuild UI when data changes
//
// The underscore (_) makes this class PRIVATE (only accessible in this file)

class _StatefulCounterAppState extends State<StatefulCounterApp> {

  // ============================================================
  // STATE VARIABLES - The data that can CHANGE!
  // ============================================================
  // These variables are the "state" of your widget
  // When they change, the UI will update automatically (via setState)

  int _counter = 0;  // Stores the current count (starts at 0)

  // ============================================================
  // STATE MODIFICATION METHODS
  // ============================================================
  // These methods CHANGE the state variables
  // They MUST call setState() to tell Flutter to rebuild the UI!

  /// Increases the counter by 1
  /// setState() tells Flutter: "Hey, the state changed, rebuild the UI!"
  void _incrementCounter() {
    setState(() {
      // Everything inside setState() runs first,
      // THEN Flutter rebuilds the UI with the new values
      _counter++;  // Same as: _counter = _counter + 1
    });
  }

  /// Decreases the counter by 1
  /// We use an if statement to prevent going below 0
  void _decrementCounter() {
    setState(() {
      if (_counter > 0) {
        _counter--;  // Same as: _counter = _counter - 1
      }
    });
  }

  /// Resets the counter back to 0
  void _resetCounter() {
    setState(() {
      _counter = 0;
    });
  }

  // ============================================================
  // BUILD METHOD - Creates the UI
  // ============================================================
  // This method is called:
  // 1. When the widget is first created
  // 2. Every time setState() is called
  // 3. When the parent widget rebuilds

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // App title (shown in task switcher on some devices)
      title: 'Stateful Counter Demo',

      // Theme for the entire app
      theme: ThemeData(
        primarySwatch: Colors.blue,  // Main color scheme
        useMaterial3: true,           // Use latest Material Design
      ),

      // The home page of the app
      home: Scaffold(
        // ============================================================
        // APP BAR (Top navigation bar)
        // ============================================================
        appBar: AppBar(
          title: const Text('Counter App - StatefulWidget'),
          centerTitle: true,  // Centers the title
          backgroundColor: Colors.blue,
        ),

        // ============================================================
        // BODY (Main content area)
        // ============================================================
        body: Center(
          child: Column(
            // Center everything vertically
            mainAxisAlignment: MainAxisAlignment.center,

            // Center everything horizontally
            crossAxisAlignment: CrossAxisAlignment.center,

            children: [
              // ============================================================
              // INSTRUCTION TEXT
              // ============================================================
              const Text(
                'You have pushed the button this many times:',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 20),  // Vertical spacing

              // ============================================================
              // COUNTER DISPLAY
              // ============================================================
              // This shows the CURRENT VALUE of _counter
              // It automatically updates when setState() is called!
              Text(
                '$_counter',  // $ converts the number to a string for display
                style: const TextStyle(
                  fontSize: 72,           // Large font size
                  fontWeight: FontWeight.bold,  // Bold text
                  color: Colors.blue,
                ),
              ),

              const SizedBox(height: 40),  // Vertical spacing

              // ============================================================
              // BUTTON ROW (Increment, Decrement, Reset)
              // ============================================================
              Row(
                // Spread buttons evenly across the screen
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                children: [
                  // DECREMENT BUTTON (Minus)
                  ElevatedButton.icon(
                    onPressed: _decrementCounter,  // Calls the method when pressed
                    icon: const Icon(Icons.remove),  // Minus icon
                    label: const Text('Decrease'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,     // Background color
                      foregroundColor: Colors.white,   // Text/icon color
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 15,
                      ),
                    ),
                  ),

                  // RESET BUTTON
                  ElevatedButton.icon(
                    onPressed: _resetCounter,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Reset'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 15,
                      ),
                    ),
                  ),

                  // INCREMENT BUTTON (Plus)
                  ElevatedButton.icon(
                    onPressed: _incrementCounter,
                    icon: const Icon(Icons.add),
                    label: const Text('Increase'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 15,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 40),

              // ============================================================
              // STATUS MESSAGE (shows counter state)
              // ============================================================
              // This demonstrates CONDITIONAL RENDERING
              // Different UI based on the current state value
              Container(
                padding: const EdgeInsets.all(16),
                margin: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: _getStatusColor(),  // Color based on counter value
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  _getStatusMessage(),  // Message based on counter value
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),

        // ============================================================
        // FLOATING ACTION BUTTON (FAB)
        // ============================================================
        // The circular button that floats in the corner
        // Common for primary actions in Material Design
        floatingActionButton: FloatingActionButton(
          onPressed: _incrementCounter,
          tooltip: 'Increment',  // Shows when long-pressed
          child: const Icon(Icons.add),
        ),
      ),
    );
  }

  // ============================================================
  // HELPER METHODS (for conditional UI)
  // ============================================================
  // These methods help create dynamic UI based on state

  /// Returns a status message based on the counter value
  String _getStatusMessage() {
    if (_counter == 0) {
      return 'Get started by pressing a button!';
    } else if (_counter < 5) {
      return 'Keep going! You\'re doing great!';
    } else if (_counter < 10) {
      return 'Wow, you\'re on a roll!';
    } else if (_counter < 20) {
      return 'Amazing! You\'ve reached $_counter!';
    } else {
      return 'Incredible! You\'re a clicking champion!';
    }
  }

  /// Returns a color based on the counter value
  Color _getStatusColor() {
    if (_counter == 0) {
      return Colors.grey;
    } else if (_counter < 5) {
      return Colors.blue;
    } else if (_counter < 10) {
      return Colors.green;
    } else if (_counter < 20) {
      return Colors.orange;
    } else {
      return Colors.purple;
    }
  }
}

// ============================================================
// KEY CONCEPTS RECAP
// ============================================================
//
// 1. STATEFUL WIDGET STRUCTURE:
//    - StatefulWidget class (immutable, creates State)
//    - State class (mutable, holds data & build method)
//
// 2. STATE MANAGEMENT:
//    - State variables hold data that can change
//    - setState() triggers UI rebuild
//    - Everything inside setState() runs BEFORE rebuild
//
// 3. UI UPDATES:
//    - build() is called when widget first created
//    - build() is called again every time setState() runs
//    - Only widgets affected by state changes are rebuilt (efficient!)
//
// 4. METHODS IN STATE CLASS:
//    - Private methods start with _ (like _incrementCounter)
//    - void methods don't return anything
//    - Methods can call setState() to update UI
//
// 5. CONDITIONAL UI:
//    - Use if/else in helper methods
//    - Return different values based on state
//    - Makes UI dynamic and responsive to data
//
// ============================================================
// HOW setState() WORKS (Step by Step)
// ============================================================
//
// 1. User presses a button
// 2. Button's onPressed calls a method (like _incrementCounter)
// 3. Method calls setState(() { ... })
// 4. Code inside setState() runs (changes state variables)
// 5. Flutter marks this widget as "dirty" (needs rebuilding)
// 6. Flutter calls build() method again
// 7. build() returns a new UI tree with updated values
// 8. Flutter compares new tree to old tree
// 9. Flutter updates ONLY the parts that changed (efficient!)
// 10. User sees the updated UI on screen
//
// ============================================================
// PRACTICE EXERCISES
// ============================================================
//
// BEGINNER:
// 1. Add a button that increases counter by 5
// 2. Add a button that doubles the counter
// 3. Change the colors and text styles
//
// INTERMEDIATE:
// 4. Add a second counter for a different value
// 5. Create a "multiply by 2" and "divide by 2" button
// 6. Show different icons based on counter value
//
// ADVANCED:
// 7. Add a TextField to set counter to a specific number
// 8. Save counter value and restore it when app restarts
// 9. Add animation when counter changes
// 10. Create a history list of all counter values
//
// ============================================================
