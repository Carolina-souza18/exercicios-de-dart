import 'dartg:io'; 
import 'dart:io';

void main() {
  List<String> alunos = [];
  List<List<double>> matrizNotas = [];

  for (int i = 0; i < 4; i++) {
    stdout.write('Digite o nome do aluno ${i + 1}: ');
    String nome = stdin.readLineSync() ?? '';
    alunos.add(nome);

    List<double> linhaAluno = [];
    double soma = 0;

    for (int j = 0; j < 4; j++) {
      stdout.write('  Digite a nota ${j + 1} de $nome: ');
      double nota = double.parse(stdin.readLineSync() ?? '0');
      linhaAluno.add(nota);
      soma += nota;
    }

    double media = soma / 4;
    linhaAluno.add(media);

    matrizNotas.add(linhaAluno);
  }

  print('\n--- TABELA DE NOTAS E MÉDIAS ---');
  for (int i = 0; i < 4; i++) {
    String nome = alunos[i];
    List<double> notas = matrizNotas[i].sublist(0, 4);
    double media = matrizNotas[i][4];

    print('Aluno: $nome | Notas: $notas | Média: ${media.toStringAsFixed(2)}');
  }
}