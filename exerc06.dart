import 'dart:io';

void main (){

  print('Digite o 1° número:');
  int? num1 = int.parse(stdin.readLineSync()?? "0");


  print('Digite o 2° número: ');
  int? num2 = int.parse(stdin.readLineSync()?? "0");

  int soma = num1 + num2;

  int subtrair = num1 - num2;

  print('Deseja somar + ou subtrair - ? ');
  String? operacao = stdin.readLineSync();
  if(operacao == "+"){
    print('O resultado é: $operacao');
  }else{
    print('O resultado é: $subtrair');
  }

}