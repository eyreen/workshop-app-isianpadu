// ============================================================
// SIGNUP SCREEN - USER REGISTRATION UI
// ============================================================
// This screen allows new users to create an account
//
// SIMILAR TO LoginScreen, but with:
// 1. Confirm password field (must match password)
// 2. Different validation rules
// 3. Creates new account instead of logging in
//
// ============================================================

import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'todos_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  // ============================================================
  // STATE VARIABLES
  // ============================================================

  final _formKey = GlobalKey<FormState>();

  // Text controllers for form fields
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController(); // NEW: Confirm password

  bool _isLoading = false;
  String? _errorMessage;

  // ============================================================
  // CLEANUP
  // ============================================================
  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose(); // Don't forget this!
    super.dispose();
  }

  // ============================================================
  // SIGNUP METHOD - HANDLE SIGNUP BUTTON PRESS
  // ============================================================
  Future<void> _handleSignup() async {
    // Validate form
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // Start loading
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      // Try to create account
      await AuthService.signUpWithEmail(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );

      // Success! Navigate to todos screen
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const TodosScreen()),
        );
      }
    } catch (e) {
      // Failed! Show error
      if (mounted) {
        setState(() {
          _isLoading = false;
          _errorMessage = e.toString();
        });
      }
    }
  }

  // ============================================================
  // BUILD UI
  // ============================================================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sign Up'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // ============================================================
                  // HEADER ICON & TEXT
                  // ============================================================
                  const Icon(
                    Icons.person_add_outlined,
                    size: 80,
                    color: Colors.blue,
                  ),

                  const SizedBox(height: 32),

                  const Text(
                    'Create Account',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Sign up to get started',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 32),

                  // ============================================================
                  // EMAIL FIELD
                  // ============================================================
                  TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    autocorrect: false,
                    textCapitalization: TextCapitalization.none,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      hintText: 'Enter your email',
                      prefixIcon: Icon(Icons.email_outlined),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your email';
                      }

                      // BETTER EMAIL VALIDATION
                      // Check for basic email pattern: something@something.something
                      final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
                      if (!emailRegex.hasMatch(value)) {
                        return 'Please enter a valid email address';
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 16),

                  // ============================================================
                  // PASSWORD FIELD
                  // ============================================================
                  TextFormField(
                    controller: _passwordController,
                    obscureText: true,
                    autocorrect: false,
                    decoration: const InputDecoration(
                      labelText: 'Password',
                      hintText: 'Enter your password',
                      prefixIcon: Icon(Icons.lock_outlined),
                      border: OutlineInputBorder(),
                      // Helper text gives the user guidance
                      helperText: 'Must be at least 6 characters',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a password';
                      }

                      // Check minimum length
                      if (value.length < 6) {
                        return 'Password must be at least 6 characters';
                      }

                      // OPTIONAL: Add more password rules
                      // Uncomment to require uppercase + lowercase + number
                      // if (!value.contains(RegExp(r'[A-Z]'))) {
                      //   return 'Password must contain an uppercase letter';
                      // }
                      // if (!value.contains(RegExp(r'[a-z]'))) {
                      //   return 'Password must contain a lowercase letter';
                      // }
                      // if (!value.contains(RegExp(r'[0-9]'))) {
                      //   return 'Password must contain a number';
                      // }

                      return null;
                    },
                  ),

                  const SizedBox(height: 16),

                  // ============================================================
                  // CONFIRM PASSWORD FIELD
                  // ============================================================
                  // This field ensures the user typed their password correctly
                  // Common mistake: User types password wrong, then can't log in!
                  // Solution: Make them type it twice
                  TextFormField(
                    controller: _confirmPasswordController,
                    obscureText: true,
                    autocorrect: false,
                    decoration: const InputDecoration(
                      labelText: 'Confirm Password',
                      hintText: 'Re-enter your password',
                      prefixIcon: Icon(Icons.lock_outlined),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please confirm your password';
                      }

                      // IMPORTANT: Check if passwords match
                      // Compare with the value in _passwordController
                      if (value != _passwordController.text) {
                        return 'Passwords do not match';
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 24),

                  // ============================================================
                  // ERROR MESSAGE
                  // ============================================================
                  if (_errorMessage != null)
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.red.shade50,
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
                  // SIGNUP BUTTON
                  // ============================================================
                  ElevatedButton(
                    onPressed: _isLoading ? null : _handleSignup,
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
                            'Sign Up',
                            style: TextStyle(fontSize: 16),
                          ),
                  ),

                  const SizedBox(height: 16),

                  // ============================================================
                  // LOGIN LINK
                  // ============================================================
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('Already have an account? '),
                      TextButton(
                        onPressed: () {
                          // Go back to login screen
                          // pop() removes current screen and returns to previous
                          Navigator.pop(context);
                        },
                        child: const Text('Login'),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // ============================================================
                  // TERMS & PRIVACY NOTICE
                  // ============================================================
                  // Good practice: Tell users about terms of service
                  Text(
                    'By signing up, you agree to our Terms of Service and Privacy Policy',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                    ),
                    textAlign: TextAlign.center,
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
// SIGNUP FLOW DIAGRAM
// ============================================================
//
// 1. User navigates from LoginScreen to SignupScreen
//
// 2. User fills in:
//    - Email (validated for format)
//    - Password (minimum 6 characters)
//    - Confirm Password (must match password)
//
// 3. User presses "Sign Up"
//    └─> Validates all fields
//
// 4. If validation passes:
//    └─> Calls AuthService.signUpWithEmail()
//        ├─> Success?
//        │   └─> Creates user in Supabase Auth
//        │       └─> Automatically logs them in
//        │           └─> Navigate to TodosScreen
//        │
//        └─> Failed?
//            └─> Show error (e.g., "Email already in use")
//
// ============================================================

// ============================================================
// COMMON SIGNUP ERRORS
// ============================================================
//
// ERROR: "Email already in use"
// MEANING: Someone already signed up with this email
// SOLUTION: Tell user to login instead or use different email
//
// ERROR: "Invalid email"
// MEANING: Email format is wrong (e.g., missing @)
// SOLUTION: Our validator should catch this before submission!
//
// ERROR: "Password too weak"
// MEANING: Supabase requires minimum 6 characters
// SOLUTION: Our validator should catch this before submission!
//
// ERROR: "Network error"
// MEANING: No internet connection
// SOLUTION: Show user-friendly message, add retry button
//
// ============================================================

// ============================================================
// DIFFERENCES FROM LOGIN SCREEN
// ============================================================
//
// 1. EXTRA FIELD: Confirm password
//    - Ensures user typed password correctly
//    - Must match password field exactly
//
// 2. DIFFERENT METHOD: signUpWithEmail() vs signInWithEmail()
//    - Creates new account vs logging into existing account
//
// 3. DIFFERENT ERRORS: "Email in use" vs "Wrong password"
//    - Signup errors: Email taken, weak password
//    - Login errors: Wrong credentials, account doesn't exist
//
// 4. BUTTON TEXT: "Sign Up" vs "Login"
//
// 5. NAVIGATION LINK: Goes back to login (pop) vs to signup (push)
//
// ============================================================

// ============================================================
// ENHANCEMENTS YOU CAN ADD
// ============================================================
//
// 1. NAME FIELD - Ask for user's name
//    - Add to Supabase user metadata
//    - Display in app (e.g., "Welcome, John!")
//
// 2. PROFILE PICTURE - Upload avatar during signup
//    - Use Supabase Storage
//    - Show in TodosScreen app bar
//
// 3. EMAIL VERIFICATION - Require email confirmation
//    - Supabase sends verification email
//    - User must click link before using app
//    - Check: AuthService.currentUser?.emailConfirmedAt
//
// 4. PASSWORD STRENGTH METER - Visual feedback
//    - Show red/yellow/green bar under password field
//    - Calculate: weak/medium/strong
//
// 5. TERMS OF SERVICE CHECKBOX - Legal requirement
//    - Add checkbox: "I agree to Terms of Service"
//    - Disable signup until checked
//
// 6. REFERRAL CODE - Track who invited user
//    - Optional text field for referral code
//    - Save to user metadata
//
// ============================================================
