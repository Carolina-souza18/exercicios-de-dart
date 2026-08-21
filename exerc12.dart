import 'dart:io';

void main(){

print('Digite seu número: ');
int? num = int.parse(stdin.readLineSync()?? "0");

if (num >= 0){
  print('$num é positivo');
}else{
  print('$num é Negativo');
}



















}