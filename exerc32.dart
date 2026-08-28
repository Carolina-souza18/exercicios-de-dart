import 'dart:io';
void main() {

  
  double populacaoA = 80000;
  double populacaoB = 200000;
  double taxaA = 0.03; // 3%
  double taxaB = 0.015; // 1.5%
  int anos = 0;
  
  print('População inicial do país A: ${populacaoA.toStringAsFixed(0)} habitantes');
  print('População inicial do país B: ${populacaoB.toStringAsFixed(0)} habitantes');
  print('Taxa de crescimento A: ${taxaA * 100}%');
  print('Taxa de crescimento B: ${taxaB * 100}%\n');
  print('Simulando crescimento ano a ano:\n');
  
  // Estrutura de repetição - enquanto A < B
  while (populacaoA < populacaoB) {
    anos++;
    populacaoA = populacaoA * (1 + taxaA);
    populacaoB = populacaoB * (1 + taxaB);
    
    print('Ano $anos:');
    print('  País A: ${populacaoA.toStringAsFixed(2)} habitantes');
    print('  País B: ${populacaoB.toStringAsFixed(2)} habitantes');
  }
  
  print('\n' + '='*50);
  print('RESULTADO FINAL');
  print('='*50);
  print('Anos necessários: $anos');
  print('População final do país A: ${populacaoA.toStringAsFixed(2)} habitantes');
  print('Population final do país B: ${populacaoB.toStringAsFixed(2)} habitantes');
  print('A população de A finalmente ultrapassou B!');
}