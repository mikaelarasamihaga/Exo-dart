import 'dart:io';

void fibonacci(int n) {
  int a = 0, b = 1;

  for (int i = 0; i < n; i++) {
    print(a);
    int temp = a + b;
    a = b;
    b = temp;
  }
}

void main() {
  print("Entrer n : ");
  int n = int.parse(stdin.readLineSync()!);

  fibonacci(n);
}