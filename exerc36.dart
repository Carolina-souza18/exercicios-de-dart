import 'dart:io';

void main() {
  stdout.write('Digite uma palavra: ');
  String palavra = stdin.readLineSync() ?? '';

  List<String> consoantes = [];
  String vogais = 'aeiouAEIOU';

  for (int i = 0; i < palavra.length; i++) {
    String caractere = palavra[i];
    
    // Verifica se é uma letra (A-Z ou a-z) e se não é uma vogal
    bool isLetra = (caractere.codeUnitAt(0) >= 65 && caractere.codeUnitAt(0) <= 90) ||
                   (caractere.codeUnitAt(0) >= 97 && caractere.codeUnitAt(0) <= 122);

    if (isLetra && !vogais.contains(caractere)) {
      consoantes.add(caractere);
    }
  }

  print('Consoantes encontradas: $consoantes');
}