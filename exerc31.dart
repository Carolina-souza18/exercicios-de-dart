import 'dart:io';

void main() {
  print('=== Encontrador de Números Primos ===\n');
  print('Digite um número inteiro N:');
  
  String? entrada = stdin.readLineSync();
  
  if (entrada == null || entrada.isEmpty) {
    print('Erro: Entrada vazia!');
    return;
  }
  
  int? n = int.tryParse(entrada);
  
  if (n == null) {
    print('Erro: Digite um número inteiro válido!');
    return;
  }
  
  if (n < 2) {
    print('Não existem números primos menores que 2.');
    return;
  }
  
  List<int> primos = encontrarPrimos(n);
  
  print('\nNúmeros primos entre 1 e $n:');
  print(primos.join(', '));
  print('\nTotal de primos encontrados: ${primos.length}');
}

List<int> encontrarPrimos(int n) {
  List<int> primos = [];
  
  for (int num = 2; num <= n; num++) {
    if (ehPrimo(num)) {
      primos.add(num);
    }
  }
  
  return primos;
}

bool ehPrimo(int numero) {
  if (numero < 2) {
    return false;
  }
  
  if (numero == 2) {
    return true;
  }
  
  if (numero % 2 == 0) {
    return false;
  }
  
  for (int i = 3; i * i <= numero; i += 2) {
    if (numero % i == 0) {
      return false;
    }
  }
  
  return true;
}