import 'dart:io';

void main() {
  
  List<double> notas = [];
  
  for (int i = 1; i <= 4; i++) {
    print('Digite a nota $i (com casas decimais):');
    
    String? entrada = stdin.readLineSync();
    
    if (entrada == null || entrada.isEmpty) {
      print('Erro: Entrada vazia! Tente novamente.\n');
      i--;
      continue;
    }
    
    double? nota = double.tryParse(entrada);
    
    if (nota == null) {
      print('Erro: Digite um número válido! Tente novamente.\n');
      i--;
      continue;
    }
    
    notas.add(nota);
  }
  
  double media = calcularMedia(notas);
  
  print('\n' + '='*50);
  print('RESULTADO');
  print('='*50);
  print('\nNotas armazenadas: ${notas.map((n) => n.toStringAsFixed(2)).join(', ')}');
  print('\nMédia das notas: ${media.toStringAsFixed(2)}');
  
  List<double> notasMaiores = [];
  for (double nota in notas) {
    if (nota > media) {
      notasMaiores.add(nota);
    }
  }
  
  print('\nNotas maiores que a média:');
  if (notasMaiores.isEmpty) {
    print('  Nenhuma nota é maior que a média.');
  } else {
    for (int i = 0; i < notasMaiores.length; i++) {
      print('  ${i + 1}. ${notasMaiores[i].toStringAsFixed(2)}');
    }
  }
  
  print('\nTotal de notas acima da média: ${notasMaiores.length}');
}

double calcularMedia(List<double> notas) {
  double soma = 0;
  for (double nota in notas) {
    soma += nota;
  }
  return soma / notas.length;
}