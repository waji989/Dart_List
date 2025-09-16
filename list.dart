import 'dart:io';

void main() {
  List<int> numbers = [];

  print("Enter 6 integers:");

  // Loop to take 6 numbers from user
  for (int i = 0; i < 6; i++) {
    stdout.write("Enter number ${i + 1}: ");
    int? num = int.tryParse(stdin.readLineSync()!);
    if (num != null) {
      numbers.add(num);
    } else {
      print("Invalid input, please enter an integer.");
      i--; // retry the same index
    }
  }

  // Sum of odd numbers
  int sumOfOdds =
      numbers.where((n) => n.isOdd).fold(0, (sum, n) => sum + n);

  // Smallest number
  int smallest = numbers.reduce((a, b) => a < b ? a : b);

  print("\nResults:");
  print("Numbers entered: $numbers");
  print("Sum of odd numbers: $sumOfOdds");
  print("Smallest number: $smallest");
}
