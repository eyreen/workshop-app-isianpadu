// ============================================================
// LOGIN SCREEN - USER AUTHENTICATION UI
// ============================================================
// This screen allows users to log in to your app
//
// WHAT YOU'LL LEARN:
// 1. Building forms with TextFormField
// 2. Form validation (checking if email/password are valid)
// 3. Managing loading states (showing spinner while logging in)
// 4. Error handling (showing error messages to user)
// 5. Navigation (going to other screens)
// 6. Async operations (waiting for login to complete)
//
// ============================================================

import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'signup_screen.dart';
import 'todos_screen.dart';

// ============================================================
// WHAT IS A STATEFUL WIDGET?
// ============================================================
// A StatefulWidget is a widget that can CHANGE over time
//
// In this screen, things that change:
// - Text in email/password fields (as user types)
// - Loading state (false → true when logging in → false when done)
// - Error messages (null → "Invalid email" → null)
//
// Contrast with StatelessWidget (doesn't change after built)
// ============================================================

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // ============================================================
  // STATE VARIABLES - DATA THAT CAN CHANGE
  // ============================================================

  // FORM KEY - Used to identify and validate the form
  // Think of it like a name tag that Flutter uses to track this form
  // We use it to call formKey.currentState!.validate() to check all fields
  final _formKey = GlobalKey<FormState>();

  // TEXT CONTROLLERS - Listen to what user types
  // These controllers are connected to TextFormField widgets
  // They let us:
  // 1. Read what the user typed: _emailController.text
  // 2. Set default text: _emailController.text = "example@email.com"
  // 3. Clear the field: _emailController.clear()
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  // LOADING STATE - Are we currently logging in?
  // true = Show loading spinner, disable buttons
  // false = Normal state, buttons enabled
  bool _isLoading = false;

  // ERROR MESSAGE - What error to show user (if any)
  // null = No error, don't show anything
  // "Invalid email" = Show this error message to user
  String? _errorMessage;

  // ============================================================
  // LIFECYCLE METHOD - CLEANUP
  // ============================================================
  // dispose() is called when this screen is removed from the widget tree
  // We MUST dispose controllers to prevent memory leaks!
  //
  // WHY?
  // Controllers keep listening to text changes. If we don't dispose them,
  // they keep using memory even after the screen is closed!
  //
  // RULE: If you create a controller, you must dispose it!
  // ============================================================

  @override
  void dispose() {
    // Clean up controllers when screen is removed
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose(); // Always call super.dispose() last
  }

  // ============================================================
  // LOGIN METHOD - HANDLE LOGIN BUTTON PRESS
  // ============================================================
  // This is an async method (returns Future<void>)
  // because logging in takes time (network request to Supabase)
  //
  // FLOW:
  // 1. Validate form (check email/password format)
  // 2. If valid, try to log in
  // 3. If successful, navigate to todos screen
  // 4. If failed, show error message
  // ============================================================

  Future<void> _handleLogin() async {
    // STEP 1: Validate form
    // This calls the validator function on each TextFormField
    // If all validators return null, form is valid
    if (!_formKey.currentState!.validate()) {
      return; // Stop here if form is invalid
    }

    // STEP 2: Update UI to show loading state
    // setState() tells Flutter: "Hey, something changed, rebuild the UI!"
    setState(() {
      _isLoading = true; // Show spinner
      _errorMessage = null; // Clear any previous errors
    });

    try {
      // STEP 3: Try to log in
      // await = Wait for this to complete before continuing
      // This sends email/password to Supabase
      await AuthService.signInWithEmail(
        email: _emailController.text.trim(), // Remove spaces from email
        password: _passwordController.text,
      );

      // STEP 4: Login successful! Navigate to todos screen
      // mounted check: Is this widget still in the tree?
      // (User might have pressed back button while logging in)
      if (mounted) {
        // Navigator.pushReplacement = Go to new screen AND remove login screen
        // Why replace? User shouldn't be able to press "back" to login screen
        // after they're already logged in!
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const TodosScreen()),
        );
      }
    } catch (e) {
      // STEP 5: Login failed! Show error to user
      if (mounted) {
        setState(() {
          _isLoading = false; // Hide spinner
          _errorMessage = e.toString(); // Show error message
        });
      }
    }
  }

  // ============================================================
  // BUILD METHOD - CREATES THE UI
  // ============================================================
  // This method is called:
  // 1. When screen is first shown
  // 2. Every time setState() is called
  // 3. When parent widget rebuilds
  //
  // It returns a Widget tree that describes what should be on screen
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ============================================================
      // SCAFFOLD - THE SCREEN CONTAINER
      // ============================================================
      // Scaffold provides the basic screen structure:
      // - AppBar (top bar)
      // - Body (main content)
      // - FloatingActionButton (optional)
      // - BottomNavigationBar (optional)
      // - etc.
      // ============================================================

      appBar: AppBar(
        // Top bar of the screen
        title: const Text('Login'),
        centerTitle: true, // Center the title text
      ),

      body: SafeArea(
        // SafeArea ensures content doesn't go under:
        // - Status bar (top)
        // - Notch (on iPhones)
        // - Home indicator (bottom)
        child: Center(
          // Center the content horizontally and vertically
          child: SingleChildScrollView(
            // Makes content scrollable if keyboard appears
            // Without this, text fields might be hidden by keyboard!
            padding: const EdgeInsets.all(24.0), // Add padding around content
            child: Form(
              // ============================================================
              // FORM WIDGET - GROUPS FORM FIELDS TOGETHER
              // ============================================================
              // Form widget lets us:
              // 1. Validate all fields at once
              // 2. Save all field values at once
              // 3. Reset all fields at once
              //
              // We give it our _formKey so we can control it
              // ============================================================
              key: _formKey,

              child: Column(
                // Column stacks widgets vertically
                mainAxisSize: MainAxisSize.min, // Don't take more space than needed
                crossAxisAlignment: CrossAxisAlignment.stretch, // Make children full width
                children: [
                  // ============================================================
                  // APP LOGO/ICON
                  // ============================================================
                  const Icon(
                    Icons.lock_outline, // Padlock icon
                    size: 80,
                    color: Colors.blue,
                  ),

                  const SizedBox(height: 32), // Add spacing

                  // ============================================================
                  // WELCOME TEXT
                  // ============================================================
                  const Text(
                    'Welcome Back!',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Sign in to continue',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 32),

                  // ============================================================
                  // EMAIL TEXT FIELD
                  // ============================================================
                  TextFormField(
                    // Connect this field to the email controller
                    // Now we can read the email with: _emailController.text
                    controller: _emailController,

                    // What type of keyboard to show
                    // emailAddress = Shows '@' and '.' easily accessible
                    keyboardType: TextInputType.emailAddress,

                    // Disable autocorrect for email (emails don't need spelling fixes!)
                    autocorrect: false,

                    // Disable automatic capitalization (emails are lowercase)
                    textCapitalization: TextCapitalization.none,

                    // Decoration = How the field looks
                    decoration: const InputDecoration(
                      labelText: 'Email', // Floating label
                      hintText: 'Enter your email', // Placeholder text
                      prefixIcon: Icon(Icons.email_outlined), // Icon at start
                      border: OutlineInputBorder(), // Box border around field
                    ),

                    // VALIDATOR - CHECK IF EMAIL IS VALID
                    // This function is called when we call _formKey.currentState!.validate()
                    // - Return null = field is valid ✓
                    // - Return string = field is invalid, show this error message ✗
                    validator: (value) {
                      // Check if field is empty
                      if (value == null || value.isEmpty) {
                        return 'Please enter your email';
                      }

                      // Check if email has @ symbol (basic validation)
                      // For production, use a better email regex
                      if (!value.contains('@')) {
                        return 'Please enter a valid email';
                      }

                      return null; // Email is valid!
                    },
                  ),

                  const SizedBox(height: 16), // Spacing between fields

                  // ============================================================
                  // PASSWORD TEXT FIELD
                  // ============================================================
                  TextFormField(
                    controller: _passwordController,

                    // IMPORTANT: obscureText hides the password!
                    // Shows dots (•••) instead of actual text
                    obscureText: true,

                    // Enable autocorrect for passwords (they might not be words)
                    autocorrect: false,

                    decoration: const InputDecoration(
                      labelText: 'Password',
                      hintText: 'Enter your password',
                      prefixIcon: Icon(Icons.lock_outlined),
                      border: OutlineInputBorder(),
                    ),

                    validator: (value) {
                      // Check if password is empty
                      if (value == null || value.isEmpty) {
                        return 'Please enter your password';
                      }

                      // Check minimum length (Supabase requires 6+ characters)
                      if (value.length < 6) {
                        return 'Password must be at least 6 characters';
                      }

                      return null; // Password is valid!
                    },
                  ),

                  const SizedBox(height: 24),

                  // ============================================================
                  // ERROR MESSAGE (IF ANY)
                  // ============================================================
                  // Only show if _errorMessage is not null
                  if (_errorMessage != null)
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.red.shade50, // Light red background
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.red.shade200),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.error_outline, color: Colors.red.shade700),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              _errorMessage!,
                              style: TextStyle(color: Colors.red.shade700),
                            ),
                          ),
                        ],
                      ),
                    ),

                  if (_errorMessage != null) const SizedBox(height: 16),

                  // ============================================================
                  // LOGIN BUTTON
                  // ============================================================
                  ElevatedButton(
                    // When button is pressed, call _handleLogin
                    // If _isLoading is true, disable button (onPressed = null)
                    onPressed: _isLoading ? null : _handleLogin,

                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),

                    child: _isLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Text(
                            'Login',
                            style: TextStyle(fontSize: 16),
                          ),
                  ),

                  const SizedBox(height: 16),

                  // ============================================================
                  // SIGN UP LINK
                  // ============================================================
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Don't have an account? "),
                      TextButton(
                        onPressed: () {
                          // Navigate to signup screen
                          // push = Add new screen on top (can press back to return)
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SignupScreen(),
                            ),
                          );
                        },
                        child: const Text('Sign Up'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================
// COMPLETE FLOW DIAGRAM
// ============================================================
//
// 1. User opens app → Shows LoginScreen
//
// 2. User types email and password
//    └─> TextEditingController captures the text
//
// 3. User presses "Login" button
//    └─> Calls _handleLogin()
//
// 4. _handleLogin validates form
//    ├─> Invalid? Show error under field, stop here
//    └─> Valid? Continue...
//
// 5. Set _isLoading = true
//    └─> UI rebuilds, shows spinner in button
//
// 6. Call AuthService.signInWithEmail()
//    ├─> Success? Navigate to TodosScreen
//    └─> Failed? Set _errorMessage, show to user
//
// 7. Set _isLoading = false
//    └─> UI rebuilds, hides spinner
//
// ============================================================

// ============================================================
// COMMON ISSUES & SOLUTIONS
// ============================================================
//
// ISSUE: "Null check operator used on a null value"
// FIX: Always check if form is valid before accessing controllers:
//      if (_formKey.currentState!.validate()) { ... }
//
// ISSUE: Text fields don't clear after login
// FIX: Call controller.clear() after successful login
//
// ISSUE: Keyboard covers text fields
// FIX: Wrap in SingleChildScrollView (we already do this!)
//
// ISSUE: Error message doesn't show
// FIX: Make sure you're calling setState() when setting _errorMessage
//
// ISSUE: Can't type in text fields
// FIX: Make sure controllers are initialized in state, not in build()
//
// ============================================================

// ============================================================
// ENHANCEMENTS YOU CAN ADD
// ============================================================
//
// 1. REMEMBER ME - Save email for next time
//    - Use SharedPreferences to store email
//    - Load it in initState()
//
// 2. PASSWORD VISIBILITY TOGGLE - Show/hide password
//    - Add suffix icon to password field
//    - Toggle obscureText on tap
//
// 3. FORGOT PASSWORD - Reset password link
//    - Add TextButton below password field
//    - Call AuthService.resetPassword()
//
// 4. SOCIAL LOGIN - Login with Google/Apple
//    - Add icon buttons above form
//    - Call AuthService.signInWithGoogle()
//
// 5. BETTER ERROR MESSAGES - More specific errors
//    - Parse error type (wrong password vs. no internet)
//    - Show appropriate message
//
// 6. LOADING OVERLAY - Prevent interaction while loading
//    - Show full-screen overlay with spinner
//    - Disable all buttons
//
// ============================================================
