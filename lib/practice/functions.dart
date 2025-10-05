// Simple function
void sayHello() {
  print('Hello!');
}

// Function with parameters and return value
int addNumbers(int a, int b) {
  return a + b;
}

// Arrow syntax for one-liners
double multiply(double x, double y) => x * y;

void main() {
  sayHello();
  print(addNumbers(5, 3));
  print(multiply(4, 2.5));
}