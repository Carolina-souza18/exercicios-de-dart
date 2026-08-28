import 'dart:io';

void main() {
  print('Digite o primeiro número inteiro:');
  int num1 = int.parse(stdin.readLineSync()!);

  print('Digite o segundo número inteiro:');
  int num2 = int.parse(stdin.readLineSync()!);

  print('Números no intervalo:');
  if (num1 <= num2) {
    for (int i = num1; i <= num2; i++) {
      print(i);
    }
  } else {
    for (int i = num1; i >= num2; i--) {
      print(i);
    }
  }
}
