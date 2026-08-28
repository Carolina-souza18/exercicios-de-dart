import 'dart:io';
void decomporNumero(int numero) {
  if (numero <= 0 || numero >= 1000) {
    print('$numero = número inválido (deve ser entre 1 e 999)');
    return;
  }

  int c = numero ~/ 100;
  int d = (numero % 100) ~/ 10;
  int u = numero % 10;

  List<String> partes = [];

  if (c > 0) {
    partes.add('$c centena${c > 1 ? 's' : ''}');
  }
  if (d > 0) {
    partes.add('$d dezena${d > 1 ? 's' : ''}');
  }
  if (u > 0) {
    partes.add('$u unidade${u > 1 ? 's' : ''}');
  }

  String resultado = '';
  if (partes.length == 1) {
    resultado = partes[0];
  } else if (partes.length == 2) {
    resultado = '${partes[0]} e ${partes[1]}';
  } else if (partes.length == 3) {
    resultado = '${partes[0]}, ${partes[1]} e ${partes[2]}';
  }

  print('$numero = $resultado');
}
