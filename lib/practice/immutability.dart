void main() {
  // Use `final` for a variable set once at runtime
  final String username = 'alice123';
  // username = 'bob'; // ERROR: Can't change a final variable

  // Use `const` for a compile-time constant
  const double pi = 3.14159;
  // pi = 3.14; // ERROR: Can't change a const variable

  print('$username, $pi');
}