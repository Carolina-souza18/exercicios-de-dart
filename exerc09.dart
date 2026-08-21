import 'dart:io';

void main(){

print('Digite seu número: ');
int? num = int.parse(stdin.readLineSync()?? "0");

if (num % 5 == 0 ){
  print('$num é multiplo de 5');
}else{
  print('$num não é multiplo de 5');
}










}