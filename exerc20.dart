import 'dart:io';

void main() {
  print('Em que turno você estuda?');
  print('Digite M (Matutino), V (Vespertino) ou N (Noturno): ');
  
  
  String turno = (stdin.readLineSync() ?? "").toUpperCase();

  if (turno == 'M') {
    print('Bom Dia!');
  } else if (turno == 'V') {
    print('Boa Tarde!');
  } else if (turno == 'N') {
    print('Boa Noite!');
  } else {
    print('Valor Inválido!');
  }
}