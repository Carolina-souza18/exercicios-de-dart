import 'dart:io';

void main (){

print('Digite sua medida: ');
int? m1 = int.parse(stdin.readLineSync()?? "0");

var transformacao = m1 * 100;

print('Sua medida em cm é de: $transformacao');


























}