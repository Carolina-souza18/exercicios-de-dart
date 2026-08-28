import 'dart:io';

void main() {
  print('=== Problema FizzBuzz ===\n');
  print('Digite um número inteiro positivo:');
  
  String? entrada = stdin.readLineSync();
  
  if (entrada == null || entrada.isEmpty) {
    print('Erro: Entrada vazia!');
    return;
  }
  
  int? numero = int.tryParse(entrada);
  
  if (numero == null || numero <= 0) {
    print('Erro: Digite um número inteiro positivo válido!');
    return;
  }
  
  print('\nResultado FizzBuzz de 1 até $numero:\n');
  executarFizzBuzz(numero);
}

void executarFizzBuzz(int n) {
  for (int i = 1; i <= n; i++) {
    print(fizzbuzz(i));
  }
}

String fizzbuzz(int numero) {
  if (numero % 3 == 0 && numero % 5 == 0) {
    return 'FizzBuzz';
  } else if (numero % 3 == 0) {
    return 'Fizz';
  } else if (numero % 5 == 0) {
    return 'Buzz';
  } else {
    return numero.toString();
  }
}