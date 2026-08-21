import 'dart:io';

void main(){

print('Digite o 1° do triângulo: ');
int? l1 = int.parse(stdin.readLineSync()?? "0");

print('Digite o 2° do triângulo: ');
int? l2 = int.parse(stdin.readLineSync()?? "0");

print('Digite o 3° do triângulo: ');
int? l3 = int.parse(stdin.readLineSync()?? "0");


if (l1 + l2 > l3 && l1 + l3 > l2 && l2 + l3 >l1){
  print('Triângulo Válido!');
  if (l1 == l2 && l1 == l3){
    print('Equilátero');
  }
  else if (l1 != l2 && l1 != l3 && l2 != l3){
    print('Escaleno');
  }
  else{
    print('Isóceles');
  }
}
else {
  print('Não são informações de um triângulo válido!');
}













}