// ============================================================
// FLUTTER WIDGET TREE TUTORIAL
// Learn how widgets are organized like a family tree!
// ============================================================

import 'package:flutter/material.dart';

// ============================================================
// STEP 1: BASIC WIDGET TREE STRUCTURE
// ============================================================
// This is the simplest widget tree you can create
// Think of it like a family tree - MaterialApp is the grandparent,
// Scaffold is the parent, and AppBar + Center are the children

class WidgetTreeBasic extends StatelessWidget {
  const WidgetTreeBasic({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Widget Tree Demo',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('My Widget Tree'),
        ),
        body: const Center(
          child: Text('Hello World!'),
        ),
      ),
    );
  }
}

// WIDGET TREE VISUALIZATION:
// MaterialApp (root/grandparent)
// └── Scaffold (page structure/parent)
//     ├── AppBar (top bar/child)
//     │   └── Text('My Widget Tree')
//     └── Center (body content/child)
//         └── Text('Hello World!')

// ============================================================
// STEP 2: CONTAINER WIDGET - YOUR SWISS ARMY KNIFE
// ============================================================
// Container is like a box you can style however you want!
// It can have:
// - margin (space OUTSIDE the box)
// - padding (space INSIDE the box)
// - width and height (size of the box)
// - decoration (colors, borders, shadows, rounded corners)

class ContainerDemo extends StatelessWidget {
  const ContainerDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Container Demo',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Container Widget'),
        ),
        body: Center(
          child: Container(
            // MARGIN: Space OUTSIDE the container (pushes other widgets away)
            margin: const EdgeInsets.all(20.0),

            // PADDING: Space INSIDE the container (pushes content away from edges)
            padding: const EdgeInsets.all(30.0),

            // SIZE: How big the box should be
            width: 250,
            height: 150,

            // ALIGNMENT: Where the child should sit inside the container
            alignment: Alignment.center,

            // DECORATION: Make it pretty! (colors, borders, shadows, etc.)
            decoration: BoxDecoration(
              // Background color
              color: Colors.blue[100],

              // Rounded corners (15 pixels radius)
              borderRadius: BorderRadius.circular(15.0),

              // Border (outline around the box)
              border: Border.all(color: Colors.blue, width: 2.0),

              // Shadow (makes it look like it's floating)
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5), // Semi-transparent grey
                  blurRadius: 5.0,                      // How soft/blurry the shadow is
                  offset: const Offset(2, 2),           // Shadow position (x, y)
                ),
              ],
            ),

            // CHILD: What goes inside the container
            child: const Text(
              'Styled Container!',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================
// STEP 3: COLUMN WIDGET - VERTICAL STACKING
// ============================================================
// Column arranges widgets VERTICALLY (top to bottom)
// Like stacking books on top of each other!
//
// mainAxisAlignment = How widgets are spaced VERTICALLY
// crossAxisAlignment = How widgets are aligned HORIZONTALLY

class ColumnDemo extends StatelessWidget {
  const ColumnDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Column Demo',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Column Widget - Vertical Layout'),
        ),
        body: Column(
          // MAIN AXIS (Vertical) - How to space the children vertically
          // spaceEvenly = Equal space between, above, and below all items
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,

          // CROSS AXIS (Horizontal) - How to align children horizontally
          // center = All items centered horizontally
          crossAxisAlignment: CrossAxisAlignment.center,

          // CHILDREN: List of widgets to stack vertically
          children: [
            // First item (top)
            Container(
              color: Colors.red,
              height: 60,
              width: 200,
              child: const Center(child: Text('Top Item')),
            ),

            // Second item (middle)
            Container(
              color: Colors.green,
              height: 60,
              width: 200,
              child: const Center(child: Text('Middle Item')),
            ),

            // Third item (bottom)
            Container(
              color: Colors.blue,
              height: 60,
              width: 200,
              child: const Center(child: Text('Bottom Item')),
            ),
          ],
        ),
      ),
    );
  }
}

// TRY CHANGING mainAxisAlignment to:
// - MainAxisAlignment.start (items at top)
// - MainAxisAlignment.end (items at bottom)
// - MainAxisAlignment.center (items in middle)
// - MainAxisAlignment.spaceBetween (space only between items)
// - MainAxisAlignment.spaceAround (space around each item)

// ============================================================
// STEP 4: ROW WIDGET - HORIZONTAL ARRANGEMENT
// ============================================================
// Row arranges widgets HORIZONTALLY (left to right)
// Like placing toys in a line on a shelf!
//
// mainAxisAlignment = How widgets are spaced HORIZONTALLY
// crossAxisAlignment = How widgets are aligned VERTICALLY

class RowDemo extends StatelessWidget {
  const RowDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Row Demo',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Row Widget - Horizontal Layout'),
        ),
        body: Row(
          // MAIN AXIS (Horizontal) - How to space the children horizontally
          // spaceAround = Space around each item
          mainAxisAlignment: MainAxisAlignment.spaceAround,

          // CROSS AXIS (Vertical) - How to align children vertically
          // center = All items centered vertically
          crossAxisAlignment: CrossAxisAlignment.center,

          // CHILDREN: List of widgets to arrange horizontally
          children: [
            // First item (left)
            Container(
              color: Colors.orange,
              width: 80,
              height: 100,
              child: const Center(child: Text('Left')),
            ),

            // Second item (center)
            Container(
              color: Colors.purple,
              width: 80,
              height: 100,
              child: const Center(child: Text('Center')),
            ),

            // Third item (right)
            Container(
              color: Colors.teal,
              width: 80,
              height: 100,
              child: const Center(child: Text('Right')),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// STEP 5: STACK WIDGET - LAYERED/OVERLAPPING LAYOUT
// ============================================================
// Stack lets you layer widgets ON TOP of each other!
// Like stacking transparent sheets - you can see through to layers below
// First child = Bottom layer, Last child = Top layer
//
// Use Positioned widget to control exactly where each layer sits

class StackDemo extends StatelessWidget {
  const StackDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Stack Demo',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Stack Widget - Overlapping Layers'),
        ),
        body: Center(
          child: Stack(
            // How to align children that are NOT positioned
            alignment: Alignment.center,

            children: [
              // LAYER 1 (Bottom) - Blue background
              Container(
                width: 200,
                height: 200,
                color: Colors.blue,
              ),

              // LAYER 2 (Middle) - Green box positioned from top-left
              Positioned(
                top: 30,   // 30 pixels from the top
                left: 30,  // 30 pixels from the left
                child: Container(
                  width: 140,
                  height: 140,
                  color: Colors.green,
                ),
              ),

              // LAYER 3 (Top) - Red box with text
              Positioned(
                top: 60,   // 60 pixels from the top
                left: 60,  // 60 pixels from the left
                child: Container(
                  width: 80,
                  height: 80,
                  color: Colors.red,
                  child: const Center(
                    child: Text(
                      'TOP',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// TIP: Think of Stack like playing cards - each card is a layer!
// Use Positioned to place cards exactly where you want them

// ============================================================
// STEP 6A: INTERACTIVE WIDGETS - BUTTONS
// ============================================================
// Buttons respond to user taps!
// onPressed is a FUNCTION that runs when the button is tapped
// You can write the function inline with () {} or call a separate function

class ButtonDemo extends StatelessWidget {
  const ButtonDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Button Demo',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Interactive Buttons'),
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // METHOD 1: Direct Action (inline function)
            // The code inside {} runs immediately when button is pressed
            ElevatedButton(
              onPressed: () {
                print('Button clicked!'); // This prints to console/debug log
              },
              child: const Text('Click Me'),
            ),

            const SizedBox(height: 20), // Adds vertical space between buttons

            // METHOD 2: Function Call (separate function)
            // Calls a function defined elsewhere (see below)
            ElevatedButton(
              onPressed: handleSubmit, // No () needed - just the function name
              child: const Text('Submit'),
            ),
          ],
        ),
      ),
    );
  }

  // This function can be called by any button
  // It's separate from the button definition for cleaner code
  void handleSubmit() {
    print('Form submitted!');
  }
}

// BUTTON TYPES IN FLUTTER:
// - ElevatedButton: Raised button with shadow (most common)
// - TextButton: Flat button with just text (for less important actions)
// - OutlinedButton: Button with border outline
// - IconButton: Just an icon, no text

// ============================================================
// STEP 6B: INTERACTIVE WIDGETS - TEXT INPUT
// ============================================================
// TextField lets users TYPE text into your app!
// onChanged fires every time the user types a letter
// TextEditingController gives you full control over the text

class TextFieldDemo extends StatelessWidget {
  const TextFieldDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TextField Demo',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Text Input Demo'),
        ),
        body: Padding(
          padding: const EdgeInsets.all(20.0), // Space around everything
          child: Column(
            children: [
              // TEXT INPUT FIELD
              TextField(
                // DECORATION: Makes the input field look nice
                decoration: const InputDecoration(
                  labelText: 'Enter your name',        // Label above field
                  hintText: 'John Doe',                // Placeholder text (greyed out)
                  prefixIcon: Icon(Icons.person),      // Icon before text
                  border: OutlineInputBorder(),        // Box outline around field
                ),

                // onChanged: Runs EVERY TIME user types a character
                onChanged: (text) {
                  print('User typed: $text'); // $text puts the variable inside the string
                },
              ),

              const SizedBox(height: 20),

              // SAVE BUTTON
              ElevatedButton(
                onPressed: () {
                  print('Save button pressed!');
                },
                child: const Text('Save'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// COMMON TEXTFIELD PROPERTIES:
// - keyboardType: Set to email, number, phone, etc.
// - obscureText: true (hides text for passwords)
// - maxLines: How many lines of text allowed
// - enabled: false (makes it read-only)

// ============================================================
// STEP 6C: DISPLAY IMAGES FROM INTERNET
// ============================================================
// Image.network downloads and displays images from the web
// Perfect for showing photos, avatars, etc.

class ImageDemo extends StatelessWidget {
  const ImageDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Image Demo',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Network Image Demo'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // NETWORK IMAGE
              // Automatically downloads from the URL and displays it
              Image.network(
                'https://picsum.photos/200/300', // Random image from Lorem Picsum
                width: 200,                      // Width in pixels
                height: 150,                     // Height in pixels
                fit: BoxFit.cover,               // How image fills the space (cover = crop to fill)
              ),

              const SizedBox(height: 20),

              const Text('Image from Internet'),
            ],
          ),
        ),
      ),
    );
  }
}

// OTHER IMAGE SOURCES:
// - Image.asset('assets/image.png') - From your app's files
// - Image.file(File('path/to/file')) - From device storage
// - Image.memory(bytes) - From raw bytes

// BoxFit OPTIONS:
// - cover: Fills space, crops if needed
// - contain: Fits inside space, may have empty areas
// - fill: Stretches to fill (may distort)
// - fitWidth: Fits width, crops height if needed

// ============================================================
// STEP 7: PUTTING IT ALL TOGETHER - PROFILE CARD
// ============================================================
// This combines EVERYTHING you learned:
// - Container (styling)
// - Column (vertical layout)
// - Row (horizontal layout)
// - Stack (layered elements)
// - Buttons (interaction)

class ProfileCardDemo extends StatelessWidget {
  const ProfileCardDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profile Card',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Profile Card - All Concepts!'),
        ),
        body: Center(
          // MAIN CARD CONTAINER
          child: Container(
            width: 300,
            padding: const EdgeInsets.all(20),

            // CARD STYLING
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 5), // Shadow below the card
                ),
              ],
            ),

            // VERTICAL LAYOUT for card contents
            child: Column(
              mainAxisSize: MainAxisSize.min, // Only as tall as needed
              children: [
                // PROFILE PICTURE with ONLINE STATUS BADGE
                // Using STACK to layer badge on top of avatar
                Stack(
                  alignment: Alignment.bottomRight, // Badge in bottom-right corner
                  children: [
                    // AVATAR (bottom layer)
                    Container(
                      width: 100,
                      height: 100,
                      decoration: const BoxDecoration(
                        color: Colors.blue,
                        shape: BoxShape.circle, // Makes it round!
                      ),
                      child: const Icon(Icons.person, size: 50, color: Colors.white),
                    ),

                    // ONLINE STATUS BADGE (top layer)
                    Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: Colors.green,        // Green = online
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // NAME
                const Text(
                  'John Doe',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),

                // JOB TITLE
                const Text(
                  'Flutter Developer',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),

                const SizedBox(height: 20),

                // ACTION BUTTONS (in a horizontal row)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // FOLLOW BUTTON
                    ElevatedButton(
                      onPressed: () => print('Follow clicked'),
                      child: const Text('Follow'),
                    ),

                    // MESSAGE BUTTON
                    TextButton(
                      onPressed: () => print('Message clicked'),
                      child: const Text('Message'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================
// KEY CONCEPTS SUMMARY
// ============================================================
//
// 1. WIDGET TREE = How Flutter organizes your UI (like a family tree)
//    - Parent widgets contain child widgets
//    - MaterialApp → Scaffold → Body is the most common structure
//
// 2. CONTAINER = Swiss army knife for styling
//    - margin (outside space), padding (inside space)
//    - decoration (colors, borders, shadows, rounded corners)
//
// 3. COLUMN = Vertical stacking (top to bottom)
//    - mainAxisAlignment = vertical spacing
//    - crossAxisAlignment = horizontal alignment
//
// 4. ROW = Horizontal arrangement (left to right)
//    - mainAxisAlignment = horizontal spacing
//    - crossAxisAlignment = vertical alignment
//
// 5. STACK = Layered widgets (overlapping)
//    - First child = bottom layer
//    - Last child = top layer
//    - Use Positioned to control exact placement
//
// 6. INTERACTIVE WIDGETS
//    - ElevatedButton + onPressed = respond to taps
//    - TextField + onChanged = capture user input
//    - Image.network = display images from internet
//
// 7. COMBINING WIDGETS = Real-world UIs
//    - Nest widgets inside each other
//    - Use Column/Row for layout
//    - Use Container for styling
//    - Use Stack for overlays
//
// ============================================================
// PRACTICE EXERCISES
// ============================================================
//
// BEGINNER:
// 1. Change the Container colors, padding, and borders
// 2. Add more items to the Column and Row
// 3. Try different mainAxisAlignment values
//
// INTERMEDIATE:
// 4. Create a Stack with 4 overlapping containers
// 5. Make a button that prints TextField content
// 6. Display 3 images in a Column
//
// ADVANCED:
// 7. Build a "Contact Card" with name, email, phone, and photo
// 8. Create a "Product Card" with image, title, price, and buy button
// 9. Make a "Login Screen" with 2 TextFields and a submit button
//
// ============================================================
