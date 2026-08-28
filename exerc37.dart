import 'dart:io';

void main() {
  stdout.write('Digite a quantidade de alunos na sala: ');
  int quantidade = int.parse(stdin.readLineSync() ?? '0');

  List<String> alunos = [];

  for (int i = 0; i < quantidade; i++) {
    stdout.write('Digite o nome do aluno ${i + 1}: ');
    String nome = stdin.readLineSync() ?? '';
    alunos.add(nome);
  }

  alunos.sort();

  print('\nLista de alunos ordenada:');
  for (int i = 0; i < alunos.length; i++) {
    print('${i + 1}. ${alunos[i]}');
  }
}