void main() {
  print('=== Números Ímpares até 100 ===\n');
  
  List<int> impares = [];
  
  for (int i = 1; i <= 100; i++) {
    if (i % 2 != 0) {
      impares.add(i);
    }
  }
  
  print('Números ímpares encontrados: ${impares.length}\n');
  print('Lista: ${impares.join(', ')}\n');
  
  // Exibir estatísticas
  print('='*50);
  print('ESTATÍSTICAS');
  print('='*50);
  print('Quantidade de números ímpares: ${impares.length}');
  print('Primeiro número ímpar: ${impares.first}');
  print('Último número ímpar: ${impares.last}');
  print('Soma de todos os ímpares: ${calcularSoma(impares)}');
  print('Média dos números ímpares: ${calcularMedia(impares).toStringAsFixed(2)}');
}

int calcularSoma(List<int> numeros) {
  int soma = 0;
  for (int num in numeros) {
    soma += num;
  }
  return soma;
}

double calcularMedia(List<int> numeros) {
  int soma = calcularSoma(numeros);
  return soma / numeros.length;
}
