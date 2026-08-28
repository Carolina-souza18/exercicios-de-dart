import 'dart:io';

void main() {
  stdout.write('Digite a primeira string (A): ');
  String a = stdin.readLineSync() ?? '';

  stdout.write('Digite a segunda string (B): ');
  String b = stdin.readLineSync() ?? '';

  if (a.length >= 2 && b.length >= 2) {
    // Troca os 2 primeiros caracteres
    String novaA = b.substring(0, 2) + a.substring(2);
    String novaB = a.substring(0, 2) + b.substring(2);

    String resultado = '$novaA $novaB';

    print('Resultado: $resultado');
  } else {
    print('Ambas as strings devem ter tamanho 2 ou maior.');
  }
}