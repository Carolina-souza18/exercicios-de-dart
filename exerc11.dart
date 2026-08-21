import 'dart:io';

void main(){

print('Digite seu número: ');
int? num = int.parse(stdin.readLineSync()?? "0");

if (num % 2 == 0){
  print('Seu número é par');
}else{
  print('Seu número é impar');
}












}