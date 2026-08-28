import 'dart:io';

void main() {
  print('Digite um número inteiro:');

  String? entrada = stdin.readLineSync();
  int? numero = int.tryParse(entrada ?? '');

  if (numero == null) {
    print('Por favor, digite um número inteiro válido.');
    return;
  }
  if (numero <= 1) {
    print('O número $numero não é primo.');
    return;
  }
  bool ehPrimo = true;

  for (int i = 2; i <= numero ~/ 2; i++) {
    if (numero % i == 0) {
      ehPrimo = false;
      break;
    }
  }
  if (ehPrimo) {
    print('O número $numero é primo.');
  } else {
    print('O número $numero não é primo.');
  }
}
