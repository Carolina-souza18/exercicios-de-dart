import 'dart:io';

void main() {
  int pares = 0;
  int impares = 0;

  while (true) {
    print('Digite um número inteiro (ou um número negativo para sair):');
    String? entrada = stdin.readLineSync();

    int? numero = int.tryParse(entrada ?? '');

    if (numero == null) {
      print('Por favor, digite um número válido.');
      continue;
    }

    if (numero < 0) {
      break;
    }

    if (numero % 2 == 0) {
      pares++;
    } else {
      impares++;
    }
  }
  print('\n--- Resultado Final ---');
  print('Quantidade de números pares: $pares');
  print('Quantidade de números ímpares: $impares');
}
