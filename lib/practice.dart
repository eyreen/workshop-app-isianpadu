import 'package:flutter/material.dart';

// main() - The entry point
void main() {
  runApp(); // We'll simulate this for now
  printProfile();
}

// A function to simulate our app running
void printProfile() {
  // Create a user object
  User currentUser = User('Alice Johnson', 28, true);

  // Call methods
  print(currentUser.getGreeting());
  print('Age: ${currentUser.userAge}');
  print('Status: ${currentUser.getStatus()}');
  print('Hobbies:');
  for (var hobby in currentUser.hobbies) {
    print(' - $hobby');
  }
}

// Class for the User
class User {
  // Properties (Variables)
  final String userName; // final because it won't change
  final int userAge;
  final bool isOnline;
  final List<String> hobbies = [ // const is implied here for the list contents
    'Reading', 'Hiking', 'Photography'
  ];

  // Constructor
  User(this.userName, this.userAge, this.isOnline);

  // Methods (Functions)
  String getGreeting() {
    return 'Hello, I\'m $userName';
  }

  String getStatus() {
    return isOnline ? 'Online now' : 'Offline';
  }
}