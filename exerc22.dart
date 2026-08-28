import 'dart:io';
import 'dart:math';

void main() {
  print('--- CALCULADORA DE EQUAÇÃO DO 2º GRAU ---');
  stdout.write('Digite o valor de a: ');
  double? a = double.tryParse(stdin.readLineSync() ?? '');

  if (a == null) {
    print('Valor inválido.');
    return;
  }

  if (a == 0) {
    print(
      'O coeficiente "a" não pode ser igual a zero. Não é uma equação do 2º grau.',
    );
    print('Programa encerrado.');
    return;
  }

  stdout.write('Digite o valor de b: ');
  double? b = double.tryParse(stdin.readLineSync() ?? '');

  stdout.write('Digite o valor de c: ');
  double? c = double.tryParse(stdin.readLineSync() ?? '');

  if (b == null || c == null) {
    print('Valores inválidos.');
    return;
  }

  if (b == 0 || c == 0) {
    print(
      'A equação é incompleta (b ou c é igual a zero). Este programa resolve apenas equações completas.',
    );
    print('Programa encerrado.');
    return;
  }

  double delta = (b * b) - (4 * a * c);
  print('\nValor de Delta: $delta');

  if (delta < 0) {
    print('O delta é negativo ($delta). A equação não possui raízes reais.');
    print('Programa encerrado.');
  } else if (delta == 0) {
    double x = -b / (2 * a);
    print('O delta é igual a zero. A equação possui apenas uma raiz real.');
    print('Raiz x = $x');
  } else {
    double x1 = (-b + sqrt(delta)) / (2 * a);
    double x2 = (-b - sqrt(delta)) / (2 * a);
    print('O delta é positivo. A equação possui duas raízes reais.');
    print('Raiz x1 = $x1');
    print('Raiz x2 = $x2');
  }
}
