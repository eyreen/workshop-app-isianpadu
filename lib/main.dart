// STEP 1: IMPORT STATEMENT
// This line gives you access to all Flutter widgets and Material Design components
import 'package:flutter/material.dart';

// STEP 2: MAIN FUNCTION
// The entry point of every Flutter app
// runApp() takes your root widget and displays it on the screen
void main() {
  runApp(const MyApp());
}

// STEP 3: ROOT WIDGET (StatelessWidget)
// StatelessWidget = UI that doesn't change over time
// No internal state, just displays what you give it (no changing data)
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // STEP 4: BUILD METHOD
  // This method describes what your UI looks like
  // It returns a Widget tree that Flutter renders on screen
  @override
  Widget build(BuildContext context) { // Returns UI
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('My First App'),
          backgroundColor: Colors.purple,
        ),
        body: const Center(
          child: Text('Hello World!'),
        ),
      ),
    );
  }
}

// STEP 5: UNDERSTANDING THE WIDGET TREE
// Your app's structure looks like this:
//
// MyApp
//  └── MaterialApp (provides Material Design structure)
//       └── Scaffold (basic page layout)
//            ├── AppBar (top bar)
//            │    └── Text ('My First App')
//            └── Center (centers child widget)
//                 └── Text ('Hello World!')

// STEP 6: EXPERIMENT - Change AppBar Color
// Uncomment the code below to see how to customize the AppBar:
/*
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('My First App'),
          backgroundColor: Colors.purple,
        ),
        body: const Center(
          child: Text('Hello World!'),
        ),
      ),
    );
  }
}
*/

// STEP 7: EXPERIMENT - Style the Text
// Uncomment to change text appearance:
/*
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('My First App'),
        ),
        body: const Center(
          child: Text(
            'Hello World!',
            style: TextStyle(
              fontSize: 28,
              color: Colors.blue,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
*/

// STEP 8: EXPERIMENT - Add Multiple Widgets with Column
// Uncomment to display multiple widgets vertically:
/*
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('My First App'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Hello World!',
                style: TextStyle(fontSize: 24),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  print('Button clicked!');
                },
                child: const Text('Click Me'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
*/

// STEP 9: EXPERIMENT - Create a Custom Reusable Widget
// Uncomment to create and use your own widget:
/*
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('My First App'),
        ),
        body: const Center(
          child: UserCard(
            name: 'Alice Johnson',
            role: 'Flutter Developer',
          ),
        ),
      ),
    );
  }
}

class UserCard extends StatelessWidget {
  final String name;
  final String role;

  const UserCard({
    super.key,
    required this.name,
    required this.role,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          name,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          role,
          style: const TextStyle(
            fontSize: 16,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}
*/

// KEY CONCEPTS SUMMARY:
// 1. Every Flutter app starts with main() → runApp()
// 2. StatelessWidget = immutable UI (doesn't change)
// 3. build() method returns your UI structure
// 4. Widgets are nested to create complex layouts
// 5. MaterialApp provides Material Design foundation
// 6. Scaffold gives you basic page structure (AppBar, Body, etc.)
