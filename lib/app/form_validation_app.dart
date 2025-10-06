// ============================================================
// FORM & VALIDATION TUTORIAL - USER REGISTRATION APP
// ============================================================
// This tutorial teaches you about:
// - Form widgets and validation
// - TextEditingController (controlling input fields)
// - Form state management
// - User input handling and validation logic
// - Displaying error messages and success feedback
// ============================================================

import 'package:flutter/material.dart';

// ============================================================
// MAIN FORM APP WIDGET
// ============================================================
// This is a StatefulWidget because the form data changes as
// the user types and interacts with it

class FormValidationApp extends StatefulWidget {
  const FormValidationApp({super.key});

  @override
  State<FormValidationApp> createState() => _FormValidationAppState();
}

// ============================================================
// STATE CLASS - Manages form data and validation
// ============================================================

class _FormValidationAppState extends State<FormValidationApp> {

  // ============================================================
  // FORM KEY - Used to identify and validate the form
  // ============================================================
  // GlobalKey<FormState> is a special key that gives us access
  // to the form's validation methods
  final _formKey = GlobalKey<FormState>();

  // ============================================================
  // TEXT EDITING CONTROLLERS
  // ============================================================
  // Controllers give us READ and WRITE access to TextField values
  // They're like TV remotes - you can check what's on AND change the channel!
  //
  // WHY use controllers?
  // - Get the current text value at any time
  // - Set/change the text programmatically
  // - Select text, move cursor, etc.
  // - Must be disposed when done to prevent memory leaks!

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  // ============================================================
  // STATE VARIABLES
  // ============================================================

  bool _isPasswordVisible = false;        // Show/hide password
  bool _isConfirmPasswordVisible = false; // Show/hide confirm password
  bool _agreedToTerms = false;            // Checkbox state
  String _selectedCountry = 'United States'; // Dropdown selection

  // List of countries for the dropdown
  final List<String> _countries = [
    'United States',
    'Canada',
    'United Kingdom',
    'Australia',
    'Germany',
    'France',
    'Japan',
    'Other',
  ];

  // ============================================================
  // DISPOSE METHOD - Clean up controllers
  // ============================================================
  // CRITICAL: Controllers must be disposed to prevent memory leaks!
  // This runs when the widget is removed from the widget tree
  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  // ============================================================
  // VALIDATION METHODS
  // ============================================================
  // These methods check if the input is valid
  // Return null if valid, return error message if invalid

  /// Validates the name field
  /// Rules: Cannot be empty, must be at least 2 characters
  String? _validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your name';
    }
    if (value.length < 2) {
      return 'Name must be at least 2 characters';
    }
    return null;  // null = validation passed!
  }

  /// Validates the email field
  /// Rules: Cannot be empty, must contain @ and .
  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your email';
    }

    // Regular expression to check email format
    // Must contain: text + @ + text + . + text
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

    if (!emailRegex.hasMatch(value)) {
      return 'Please enter a valid email';
    }
    return null;
  }

  /// Validates the password field
  /// Rules: At least 8 characters, contains letter and number
  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter a password';
    }
    if (value.length < 8) {
      return 'Password must be at least 8 characters';
    }

    // Check if password contains at least one letter
    if (!value.contains(RegExp(r'[A-Za-z]'))) {
      return 'Password must contain at least one letter';
    }

    // Check if password contains at least one number
    if (!value.contains(RegExp(r'[0-9]'))) {
      return 'Password must contain at least one number';
    }

    return null;
  }

  /// Validates the confirm password field
  /// Rules: Must match the password field
  String? _validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please confirm your password';
    }
    if (value != _passwordController.text) {
      return 'Passwords do not match';
    }
    return null;
  }

  // ============================================================
  // FORM SUBMISSION METHOD
  // ============================================================
  // This runs when the user presses the Submit button
  void _submitForm() {
    // Validate the form using the form key
    // currentState!.validate() returns true if ALL validators return null
    if (_formKey.currentState!.validate()) {
      // Check if user agreed to terms
      if (!_agreedToTerms) {
        // Show error message if terms not agreed
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please agree to the terms and conditions'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      // All validation passed! Process the form
      // In a real app, you would send this data to a server

      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Welcome, ${_nameController.text}! Registration successful!'),
          backgroundColor: Colors.green,
          duration: const Duration(seconds: 3),
        ),
      );

      // Print form data to console (for debugging)
      print('=== REGISTRATION DATA ===');
      print('Name: ${_nameController.text}');
      print('Email: ${_emailController.text}');
      print('Country: $_selectedCountry');
      print('Agreed to Terms: $_agreedToTerms');
      print('========================');

      // Clear the form after successful submission
      _clearForm();
    }
  }

  /// Clears all form fields
  void _clearForm() {
    setState(() {
      _nameController.clear();
      _emailController.clear();
      _passwordController.clear();
      _confirmPasswordController.clear();
      _agreedToTerms = false;
      _selectedCountry = 'United States';
      _isPasswordVisible = false;
      _isConfirmPasswordVisible = false;
    });
  }

  // ============================================================
  // BUILD METHOD - Creates the UI
  // ============================================================
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Form Validation Demo',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        useMaterial3: true,
      ),
      home: Scaffold(
        // ============================================================
        // APP BAR
        // ============================================================
        appBar: AppBar(
          title: const Text('User Registration Form'),
          centerTitle: true,
          backgroundColor: Colors.indigo,
        ),

        // ============================================================
        // BODY - Scrollable form
        // ============================================================
        // SingleChildScrollView makes the content scrollable
        // This prevents keyboard from covering input fields
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            // Assign the form key to access validation methods
            key: _formKey,

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // ============================================================
                // HEADER SECTION
                // ============================================================
                const Icon(
                  Icons.person_add,
                  size: 80,
                  color: Colors.indigo,
                ),
                const SizedBox(height: 16),

                const Text(
                  'Create Your Account',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 8),

                const Text(
                  'Fill in the details below to register',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 32),

                // ============================================================
                // NAME INPUT FIELD
                // ============================================================
                // TextFormField is like TextField but with built-in validation
                TextFormField(
                  controller: _nameController,  // Links to the controller
                  decoration: const InputDecoration(
                    labelText: 'Full Name',
                    hintText: 'Enter your full name',
                    prefixIcon: Icon(Icons.person),
                    border: OutlineInputBorder(),
                  ),
                  validator: _validateName,  // Validation function
                  textCapitalization: TextCapitalization.words,  // Capitalize each word
                ),

                const SizedBox(height: 16),

                // ============================================================
                // EMAIL INPUT FIELD
                // ============================================================
                TextFormField(
                  controller: _emailController,
                  decoration: const InputDecoration(
                    labelText: 'Email Address',
                    hintText: 'example@email.com',
                    prefixIcon: Icon(Icons.email),
                    border: OutlineInputBorder(),
                  ),
                  validator: _validateEmail,
                  keyboardType: TextInputType.emailAddress,  // Shows @ on keyboard
                ),

                const SizedBox(height: 16),

                // ============================================================
                // COUNTRY DROPDOWN
                // ============================================================
                DropdownButtonFormField<String>(
                  value: _selectedCountry,
                  decoration: const InputDecoration(
                    labelText: 'Country',
                    prefixIcon: Icon(Icons.flag),
                    border: OutlineInputBorder(),
                  ),
                  items: _countries.map((String country) {
                    // Map each country string to a DropdownMenuItem
                    return DropdownMenuItem<String>(
                      value: country,
                      child: Text(country),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    // Update selected country when user picks one
                    setState(() {
                      _selectedCountry = newValue!;
                    });
                  },
                ),

                const SizedBox(height: 16),

                // ============================================================
                // PASSWORD INPUT FIELD
                // ============================================================
                TextFormField(
                  controller: _passwordController,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    hintText: 'At least 8 characters',
                    prefixIcon: const Icon(Icons.lock),
                    border: const OutlineInputBorder(),

                    // Toggle visibility button
                    suffixIcon: IconButton(
                      icon: Icon(
                        _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                      ),
                      onPressed: () {
                        setState(() {
                          _isPasswordVisible = !_isPasswordVisible;
                        });
                      },
                    ),
                  ),
                  validator: _validatePassword,
                  obscureText: !_isPasswordVisible,  // Hide text if not visible
                ),

                const SizedBox(height: 16),

                // ============================================================
                // CONFIRM PASSWORD INPUT FIELD
                // ============================================================
                TextFormField(
                  controller: _confirmPasswordController,
                  decoration: InputDecoration(
                    labelText: 'Confirm Password',
                    hintText: 'Re-enter your password',
                    prefixIcon: const Icon(Icons.lock_outline),
                    border: const OutlineInputBorder(),

                    // Toggle visibility button
                    suffixIcon: IconButton(
                      icon: Icon(
                        _isConfirmPasswordVisible ? Icons.visibility : Icons.visibility_off,
                      ),
                      onPressed: () {
                        setState(() {
                          _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
                        });
                      },
                    ),
                  ),
                  validator: _validateConfirmPassword,
                  obscureText: !_isConfirmPasswordVisible,
                ),

                const SizedBox(height: 24),

                // ============================================================
                // TERMS AND CONDITIONS CHECKBOX
                // ============================================================
                Row(
                  children: [
                    Checkbox(
                      value: _agreedToTerms,
                      onChanged: (bool? value) {
                        setState(() {
                          _agreedToTerms = value ?? false;
                        });
                      },
                    ),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          // Tapping the text also toggles checkbox
                          setState(() {
                            _agreedToTerms = !_agreedToTerms;
                          });
                        },
                        child: const Text(
                          'I agree to the Terms and Conditions',
                          style: TextStyle(fontSize: 14),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // ============================================================
                // SUBMIT BUTTON
                // ============================================================
                ElevatedButton(
                  onPressed: _submitForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'REGISTER',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                // ============================================================
                // CLEAR FORM BUTTON
                // ============================================================
                OutlinedButton(
                  onPressed: _clearForm,
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'CLEAR FORM',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // ============================================================
                // FOOTER TEXT
                // ============================================================
                const Text(
                  'Already have an account? Login here',
                  style: TextStyle(
                    color: Colors.indigo,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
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
// 1. FORM WIDGET:
//    - Wraps all form fields
//    - Uses GlobalKey<FormState> for validation
//    - Validates all fields with currentState!.validate()
//
// 2. TEXT EDITING CONTROLLER:
//    - Controls TextField/TextFormField
//    - Read: controller.text
//    - Write: controller.text = 'new value'
//    - Clear: controller.clear()
//    - MUST dispose: controller.dispose() in dispose()
//
// 3. VALIDATION:
//    - validator function on TextFormField
//    - Return null if valid
//    - Return error message string if invalid
//    - Automatically shows error below field
//
// 4. INPUT DECORATIONS:
//    - labelText: Floating label
//    - hintText: Placeholder text
//    - prefixIcon: Icon before input
//    - suffixIcon: Icon after input
//    - border: Outline style
//
// 5. PASSWORD FIELDS:
//    - obscureText: true hides characters
//    - Toggle with suffixIcon button
//    - Use state variable to track visibility
//
// 6. DROPDOWN:
//    - DropdownButtonFormField for forms
//    - items: List of DropdownMenuItem
//    - onChanged: Update state when selection changes
//
// 7. CHECKBOX:
//    - value: Current checked state (true/false)
//    - onChanged: Callback when toggled
//    - Wrap in Row with Text for label
//
// 8. SNACKBAR:
//    - Shows temporary message at bottom
//    - ScaffoldMessenger.of(context).showSnackBar()
//    - Great for success/error messages
//
// ============================================================
// VALIDATION PATTERNS (Regular Expressions)
// ============================================================
//
// EMAIL: r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$'
//   - Start with word characters, dash, or dot
//   - Contains @
//   - Contains domain with dot
//   - Ends with 2-4 letter extension
//
// PASSWORD (letter): r'[A-Za-z]'
//   - Contains at least one uppercase or lowercase letter
//
// PASSWORD (number): r'[0-9]'
//   - Contains at least one digit
//
// PHONE: r'^[0-9]{10}$'
//   - Exactly 10 digits
//
// ============================================================
// PRACTICE EXERCISES
// ============================================================
//
// BEGINNER:
// 1. Add a phone number field with validation
// 2. Add an age field (must be 18+)
// 3. Change the color scheme
//
// INTERMEDIATE:
// 4. Add a "Show password requirements" hint text
// 5. Add a gender selection radio button group
// 6. Add a date picker for birthday
//
// ADVANCED:
// 7. Show password strength indicator (weak/medium/strong)
// 8. Add real-time validation as user types
// 9. Save form data locally and restore on app restart
// 10. Create a multi-step registration form (Step 1, 2, 3)
//
// ============================================================
