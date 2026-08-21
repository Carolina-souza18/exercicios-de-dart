import 'dart:io';

void main(){

 
print('Digite o 1° número:');
int? num1 = int.parse(stdin.readLineSync()?? "0");


print('Digite o 2° número: ');
int? num2 = int.parse(stdin.readLineSync()?? "0");


if (num1 > num2){
  print('$num1 é maior que $num2');

}else{ 
  print('$num2 é maior que $num1');

}


}













