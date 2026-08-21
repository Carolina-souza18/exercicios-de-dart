
import 'dart:io';

void main(){

print('Digite seu salário: ');
double? salario = double.parse(stdin.readLineSync()?? "0");

double aumento = salario * 1.25;

print('Este é seu salário com o aumento: $aumento');




}