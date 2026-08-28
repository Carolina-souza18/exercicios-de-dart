import 'dart:io';

void main() {
  stdout.write('Digite um número inteiro: ');
  String? entrada = stdin.readLineSync();

  if (entrada != null && int.tryParse(entrada) != null) {
    int numero = int.parse(entrada);

    if (numero < 0) {
      print('Não existe fatorial para números negativos.');
      return;
    }

    int fatorial = 1;
    for (int i = 1; i <= numero; i++) {
      fatorial *= i;
    }
    print('$numero! = $fatorial');
  } else {
    print('Valor inválido. Digite apenas números inteiros.');
  }
}
