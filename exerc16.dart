import 'dart:io';

void main(){

print('Digite seu salário: ');
double? salario = double.parse(stdin.readLineSync()?? "0");

print('Digite seu aumento: ');
double? taxa_aumento = double.parse(stdin.readLineSync()?? "0");


double aumento = salario * taxa_aumento;

print('Seu salário atual é de: $aumento');






}