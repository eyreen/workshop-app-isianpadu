// Define a class
class User {
  // Properties (like data a widget holds)
  String name;
  int age;
  String email;

  // Constructor (how you create an instance of this class/widget)
  User(this.name, this.age, this.email);

  // Method (like a function attached to a widget)
  void introduce() {
    print('Hello, I\'m $name and I\'m $age years old');
  }
}

void main() {
  // Create an object/instance of the User class
  User user1 = User('Alice', 30, 'alice@email.com');
  user1.introduce(); // Call the method
}