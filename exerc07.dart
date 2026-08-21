import 'dart:io';

void main(){


  print('Digite a 1° nota:');
  int? num1 = int.parse(stdin.readLineSync()?? "0");


  print('Digite a 2° nota: ');
  int? num2 = int.parse(stdin.readLineSync()?? "0");


  print('Digite a 3° nota:');
  int? num3 = int.parse(stdin.readLineSync()?? "0");


  print('Digite a 4° nota: ');
  int? num4 = int.parse(stdin.readLineSync()?? "0");

 double media = num1 + num2 + num3 + num4 / 4;

if (media >=7){
  print('Aprovado');

}else{
  print('Reprovado');
}









}